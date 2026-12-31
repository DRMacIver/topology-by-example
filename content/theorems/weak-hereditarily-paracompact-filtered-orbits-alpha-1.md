---
name: 'Open orbits and $\alpha_{1.5}$ under hereditary paracompactness and well-filteredness'
kind: implication
hypotheses: [hereditarily-paracompact, well-filtered, r0, weakly-first-countable, open-orbits, alpha-1-5]
conclusion: alpha-1
status: lean
lean: TopologyByExample.KolmogorovQuotient.alpha_of_open_orbits_finite
lean_proof: >-
  @TopologyByExample.KolmogorovQuotient.alpha_of_open_orbits_finite X t h4 h3 h5 h6
  (@TopologyByExample.WeakLimits.finiteLimits_quotient X t h1 h2 h3)
---
## Statement

Let $X$ be [hereditarily paracompact](../properties/hereditarily-paracompact.md),
[well-filtered](../properties/well-filtered.md),
[$R_0$](../properties/r0.md) and
[weakly first countable](../properties/weakly-first-countable.md).
If $X$ has [open homeomorphism orbits](../properties/open-orbits.md)
and [$\alpha_{1.5}$](../properties/alpha-1-5.md), it has
[$\alpha_1$](../properties/alpha-1.md).

## Proof

The Kolmogorov quotient $Q$ is
[$T_1$](kolmogorov-quotient-r0.md),
[hereditarily paracompact](kolmogorov-quotient-hereditarily-paracompact.md)
and [well-filtered](kolmogorov-quotient-well-filtered.md).
Hence each infinite subset of $Q$ has
[finitely many limits](hereditarily-paracompact-finite-filter-limits.md).

As in the [finite-dimensional case](weak-open-orbits-finite-dimensional-alpha-1-5-implies-alpha-1.md),
work on each open orbit separately. If the indistinguishability
classes there are infinite,
[indistinguishable copies](alpha-1-5-infinite-fibres.md) give $\alpha_1$.
Otherwise its quotient is weakly first countable and embeds in $Q$,
so the [finite limit argument](weak-indexed-finite-limits.md) applies.
The resulting [amalgamation](weak-hereditarily-paracompact-filtered-alpha-1.md)
lifts to the orbit. At any given point each converging set is almost
contained in the orbit, so this proves $\alpha_1$ in $X$. $\blacksquare$
