---
name: 'Weak bases on the Kolmogorov quotient with a countable dispersion set'
kind: transfer
operator: kolmogorov-quotient
clauses:
  - [~arg1.weakly-first-countable, ~arg1.has-countable-dispersion-set, ~arg1.alpha-4, ~arg1.r0, ~arg1.finite-dimensional, result.weakly-first-countable]
  - [~arg1.weakly-first-countable, ~arg1.has-countable-dispersion-set, ~arg1.alpha-4, ~arg1.r0, ~arg1.coherent, result.weakly-first-countable]
status: lean
lean: TopologyByExample.KolmogorovQuotient.weak_dispersion_clauses
---
## Statement

Suppose $X$ is [weakly first countable](../properties/weakly-first-countable.md)
and [$R_0$](../properties/r0.md), has
[$\alpha_4$](../properties/alpha-4.md) and has a
[countable dispersion set](../properties/has-countable-dispersion-set.md).
If $X$ is either [finite-dimensional](../properties/finite-dimensional.md)
or [coherent](../properties/coherent.md), the
[Kolmogorov quotient](../operators/kolmogorov-quotient.md) $Q$ is
weakly first countable.

## Proof

Each fibre is indiscrete. Its part outside a countable dispersion
set has at most one point, since any two points in the fibre form
a connected set. Thus the fibres are countable. Also $Q$ is
[$T_1$](kolmogorov-quotient-r0.md).

*Finite dimension.* The quotient [remains finite-dimensional](kolmogorov-quotient-finite-dimensional.md).
It therefore has a [finite bound on simultaneous limits](finite-dimension-simultaneous-limits.md),
which gives [countable $cs^*$-character](weak-quotient-bounded-limits.md).

*Coherence.* The quotient retains [coherence](kolmogorov-quotient-coherent.md)
and a [countable dispersion set](kolmogorov-quotient-has-countable-dispersion-set.md).
Thus the [coherent quotient theorem](weak-quotient-coherent-dispersion.md)
gives countable $cs^*$-character.

In either case $Q$ has [$\alpha_4$](kolmogorov-quotient-alpha-4.md).
It is [sequential](kolmogorov-quotient-sequential.md), since
[weak first countability gives sequentiality](weakly-first-countable-implies-sequential.md)
in $X$. The [countable $cs^*$-character theorem](alpha-4-countable-cs-star.md)
now supplies a weak base in $Q$. $\blacksquare$
