---
name: Countable-dimensional hereditarily paracompact ccc spaces of countable π-character have weight at most the continuum
kind: implication
hypotheses: [countable-chain-condition, countable-dimensional, countable-pi-character, hereditarily-paracompact]
conclusion: weight-at-most-c
status: lean
lean: TopologyByExample.QuotientImplications.weightAtMostContinuum_of_countableDimensional
---
## Statement

Every [countable-dimensional](../properties/countable-dimensional.md) [hereditarily paracompact](../properties/hereditarily-paracompact.md) space of [countable π-character](../properties/countable-pi-character.md) with the [countable chain condition](../properties/countable-chain-condition.md) has [weight at most $\mathfrak c$](../properties/weight-at-most-c.md).

## Proof

Let $X_0$ be the [Kolmogorov quotient](../operators/kolmogorov-quotient.md) of $X$. Like $X$, the quotient [satisfies the countable chain condition](kolmogorov-quotient-countable-chain-condition.md), [is countable-dimensional](kolmogorov-quotient-countable-dimensional.md), [has countable $\pi$-character](kolmogorov-quotient-countable-pi-character.md) and [is hereditarily paracompact](kolmogorov-quotient-hereditarily-paracompact.md).

The quotient $X_0$ is [T₀](kolmogorov-quotient-t0.md). A hereditarily paracompact space with the countable chain condition is [hereditarily Lindelöf](ccc-hereditarily-paracompact-implies-hereditarily-lindelof.md), and a countable-dimensional hereditarily Lindelöf T₀ space [has at most $\mathfrak c$ points](countable-dimensional-hereditarily-lindelof-t0-continuum.md). So $X_0$ has at most $\mathfrak c$ points, and together with its other properties this gives it [weight at most $\mathfrak c$](hereditarily-paracompact-countable-dimension-weight.md). Finally the conclusion [passes back from $X_0$ to $X$](kolmogorov-quotient-weight-at-most-c.md). $\blacksquare$
