---
name: Prime filters of open sets
arity: 1
lean: "TopologyByExample.OpenSpectrum {arg1}"
notation: '\operatorname{Spec}\mathcal{O}({arg1})'
phrase: "the space of prime filters of open sets of {arg1}"
---
## Definition

A **prime filter of open sets** of $X$ is a family $p$ of open subsets of
$X$ containing $X$ and omitting $\varnothing$, such that for open $U,V$
$$
U\cap V\in p\iff U\in p\text{ and }V\in p,\qquad
U\cup V\in p\iff U\in p\text{ or }V\in p.
$$
The first equivalence entails upward closure among open sets.

The space $\operatorname{Spec}\mathcal O(X)$ consists of these prime
filters, with basic open sets $D(U)=\{p:U\in p\}$ indexed by the open
subsets $U$ of $X$. They form a basis since $D(X)$ is the whole space
and $D(U)\cap D(V)=D(U\cap V)$.

## Notes

This space is [spectral](../theorems/prime-open-filters-spectral.md).
When $X$ is compact Hausdorff, the map taking each point to its family
of open neighbourhoods makes $X$ a
[retract](../theorems/prime-open-filters-retraction.md) of the spectrum.
