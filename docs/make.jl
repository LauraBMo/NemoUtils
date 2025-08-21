using NemoUtils
using Documenter

DocMeta.setdocmeta!(NemoUtils, :DocTestSetup, :(using NemoUtils); recursive=true)

makedocs(;
    modules=[NemoUtils],
    authors="LauBMo <laurea987@gmail.com> and contributors",
    sitename="NemoUtils.jl",
    format=Documenter.HTML(;
        canonical="https://LauraBMo.github.io/NemoUtils.jl",
        edit_link="main",
        assets=String[],
    ),
    pages=[
        "Home" => "index.md",
    ],
)

deploydocs(;
    repo="github.com/LauraBMo/NemoUtils.jl",
    devbranch="main",
)
