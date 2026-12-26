---
name: Countable supports for the homology of Alexandrov T₀ spaces
kind: general
concerns: {properties: [alexandrov, t0, countable, acyclic, rationally-acyclic]}
status: lean
lean: TopologyByExample.countable_homology_support_of_alexandrov
---
## Statement

Let $X$ be [Alexandrov](../properties/alexandrov.md) and
[$T_0$](../properties/t0.md). For every commutative ring $R$
and $n\geq0$, each [singular homology](../glossary/singular-homology.md)
class in $H_n(X;R)$ comes from $H_n(S;R)$ by inclusion for
some [countable](../properties/countable.md) subspace $S\subseteq X$.

## Proof

The ray projection has the
[relative lifting property](ray-space-lifting.md). Thus every
continuous map from a compact metrizable space to $X$ has
[countable image](ray-space-lifting-countable-range.md).
Apply the [homology support criterion](homology-range-support.md)
to the collection of countable subsets of $X$. $\blacksquare$
