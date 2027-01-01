# External Likelihoods

Sometimes a model's likelihood is not expressed directly as a distribution over observed data, but is instead computed by an external algorithm.
A common example is **state-space models**, where a filtering algorithm (e.g. a Kalman filter or a particle filter) marginalises out the latent states and returns the marginal log-likelihood of the observations given the model parameters.

In this setting Turing only needs to sample the model parameters; the likelihood contribution is injected into the model with the [`@addlogprob!`](../modifying-logprob/index.md) macro.

## Minimal example

The function below stands in for an external filtering algorithm — for instance one provided by [`SSMProblems.jl`](https://github.com/TuringLang/SSMProblems.jl) or [`GeneralisedFilters.jl`](https://github.com/TuringLang/GeneralisedFilters.jl).
Here we simply compute the log-likelihood of a Gaussian with unit variance, which is sufficient to demonstrate the integration pattern.

```@example 1
using Turing

# Mock filter — computes the Gaussian log-likelihood (constant terms
# omitted as they do not affect MCMC).
function run_external_filter(data, θ)
    return -0.5 * sum((data .- θ) .^ 2)
end

@model function external_likelihood_demo(data)
    θ ~ Normal(0, 1)
    @addlogprob! run_external_filter(data, θ)
end
```

We can now sample from this model in the usual way:

```@example 1
data = randn(100)
model = external_likelihood_demo(data)
chain = sample(model, NUTS(), 100)
```

Because the mock filter computes a Gaussian log-likelihood with unit variance, the posterior for `θ` should concentrate around the sample mean of `data`.

## When to use this pattern

Use `@addlogprob!` whenever the likelihood of your observations is computed by code that lives outside Turing's `~` syntax. Typical cases include:

  - **State-space filtering** — packages such as `SSMProblems.jl` and `GeneralisedFilters.jl` evaluate the marginal likelihood via Kalman or particle filters.
  - **Hidden Markov Models** — the [HMM tutorial](../../tutorials/hidden-markov-models/index.md#Efficient-Inference-With-The-Forward-Algorithm) shows the same pattern using `HiddenMarkovModels.jl` and `logdensityof`.
  - **Any domain-specific likelihood** — whenever you have a function that returns a log-probability, you can plug it in with `@addlogprob!`.

For more details on the macro itself, see [Modifying the Log Probability](../modifying-logprob/index.md).
