# ----------------------------
# Utility Functions for CalciumField related stuff
# see https://nemocas.github.io/Nemo.jl/stable/exact/
# ----------------------------

export calcium_to_complex, complex_angle, get_uroots, Mobius_uroots

function calcium_to_complex(z::CalciumFieldElem)
    CC = AcbField(64)
    return convert(ComplexF64, CC(z))
end

function calcium_to_complex(m::MT.MobiusTransformation{CalciumFieldElem})
    MT.MobiusTransformation(calcium_to_complex.(Matrix(m)))
end


## At today (20 Augost 2025); Calcium has no function to compute
## the roots of unity. See https://fredrikj.net/calcium/index.html
## So, Nemo has no method for CalciumField either.
# julia> methods(Nemo.root_of_unity)
# # 5 methods for generic function "root_of_unity" from Nemo:
#  [1] root_of_unity(C::QQBarField, n::Int64, k::Int64)
#      @ ~/.julia/packages/Nemo/eEII3/src/calcium/qqbar.jl:933
#  [2] root_of_unity(C::QQBarField, n::Int64)
#      @ ~/.julia/packages/Nemo/eEII3/src/calcium/qqbar.jl:933
#  [3] root_of_unity(C::ComplexField, k::Int64, prec::Int64)
#      @ ~/.julia/packages/Nemo/eEII3/src/arb/Complex.jl:707
#  [4] root_of_unity(C::ComplexField, k::Int64)
#      @ ~/.julia/packages/Nemo/eEII3/src/arb/Complex.jl:707
#  [5] root_of_unity(C::AcbField, k::Int64)
#      @ ~/.julia/packages/Nemo/eEII3/src/arb/acb.jl:717
complex_angle(C::CalciumField, θ) = exp(2 * onei(C) * const_pi(C) * θ)
Nemo.root_of_unity(C::CalciumField, N, k=1) = complex_angle(C, k // N)

function get_uroots(C::CalciumField, d::Int, indices)
    ζ(i) = root_of_unity(C, d, i)
    return ζ.(indices)
end

# Product iteration is much faster than direct exponentiation.
# Benchmarks done, see.
function get_uroots(C::CalciumField, d::Int)
    ζ = root_of_unity(C, d)
    return [one(C), cumprod(fill(ζ, d - 1))...]
end
get_uroots(d::Int) = get_roots(CalciumField(), d)

function Mobius_uroots(C::CalciumField, d::Int, inds, imgs)
    source = get_uroots(C, d, inds)
    target = get_uroots(C, d, imgs)

    return MT.Mobius(source, target)
end
Mobius_uroots(d::Int, inds, imgs) =
    Mobius_uroots(CalciumField(), d, inds, imgs)
