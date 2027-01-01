using Documenter
using Turing

using DocumenterInterLinks
using Random

links = InterLinks(
    "DynamicPPL" => "https://turinglang.org/DynamicPPL.jl/stable/",
    "AbstractPPL" => "https://turinglang.org/AbstractPPL.jl/stable/",
    "Libtask" => "https://turinglang.org/Libtask.jl/stable/",
    "LinearAlgebra" => "https://docs.julialang.org/en/v1/",
    "AbstractMCMC" => "https://turinglang.org/AbstractMCMC.jl/stable/",
    "ADTypes" => "https://sciml.github.io/ADTypes.jl/stable/",
    "AdvancedVI" => "https://turinglang.org/AdvancedVI.jl/stable/",
    "FlexiChains" => "https://pysm.dev/FlexiChains.jl/stable/",
    "OrderedCollections" => "https://juliacollections.github.io/OrderedCollections.jl/stable/",
    "Distributions" => "https://juliastats.org/Distributions.jl/stable/",
)

# Doctest setup
DocMeta.setdocmeta!(Turing, :DocTestSetup, :(using Turing); recursive=true)

Turing.setprogress!(false)

# Some pages sample without setting a seed, and a rebuild should give the same results.
Random.seed!(0)

makedocs(;
    sitename="Turing",
    modules=[Turing],
    format=Documenter.HTML(; mathengine=Documenter.MathJax3()),
    pages=[
        "Home" => "index.md",
        "getting-started/index.md",
        "core-functionality/index.md",
        "User Guide" => [
            "usage/automatic-differentiation/index.md",
            "usage/sampling-options/index.md",
            "usage/submodels/index.md",
            "usage/custom-distribution/index.md",
            "usage/probability-interface/index.md",
            "usage/modifying-logprob/index.md",
            "usage/external-likelihoods/index.md",
            "usage/tracking-extra-quantities/index.md",
            "usage/predictive-distributions/index.md",
            "usage/mode-estimation/index.md",
            "usage/threadsafe-evaluation/index.md",
            "usage/performance-tips/index.md",
            "usage/sampler-visualisation/index.md",
            "usage/dynamichmc/index.md",
            "usage/varnamedtuple/index.md",
            "usage/vectorisation/index.md",
            "usage/external-samplers/index.md",
            "usage/debugging/index.md",
            "usage/troubleshooting/index.md",
        ],
        "Tutorials" => [
            "tutorials/coin-flipping/index.md",
            "tutorials/gaussian-mixture-models/index.md",
            "tutorials/bayesian-logistic-regression/index.md",
            "tutorials/bayesian-neural-networks/index.md",
            "tutorials/hidden-markov-models/index.md",
            "tutorials/bayesian-linear-regression/index.md",
            "tutorials/infinite-mixture-models/index.md",
            "tutorials/bayesian-poisson-regression/index.md",
            "tutorials/multinomial-logistic-regression/index.md",
            "tutorials/variational-inference/index.md",
            "tutorials/bayesian-differential-equations/index.md",
            "tutorials/probabilistic-pca/index.md",
            "tutorials/bayesian-time-series-analysis/index.md",
            "tutorials/gaussian-processes-introduction/index.md",
            "tutorials/gaussian-process-latent-variable-models/index.md",
        ],
        "Contributing" => [
            "contributing/start-contributing/index.md",
            "contributing/documentation/index.md",
            "contributing/tests/index.md",
            "contributing/code-formatting/index.md",
            "contributing/pull-requests/index.md",
            "contributing/core-developers/index.md",
        ],
        "Developers" => [
            "DynamicPPL Contexts" =>
                ["developers/contexts/submodel-condition/index.md"],
            "Variable Transformations" => [
                "developers/transforms/distributions/index.md",
                "developers/transforms/bijectors/index.md",
            ],
            "Inference in Detail" => [
                "developers/inference/variational-inference/index.md",
                "developers/inference/implementing-samplers/index.md",
            ],
        ],
        "faq/index.md",
        "API" => "api.md",
        "Submodule APIs" => [
            "Inference" => "api/Inference.md",
            "Optimisation" => "api/Optimisation.md",
            "Variational " => "api/Variational.md",
            "Random measures" => "api/RandomMeasures.md",
        ],
    ],
    checkdocs=:exports,
    doctest=false,
    warnonly=Documenter.except(:eval_block, :example_block, :setup_block),
    plugins=[links],
)

@info "Peak memory use" gib = Sys.maxrss() / 2^30
