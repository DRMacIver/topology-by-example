---
value: false
status: lean
lean: TopologyByExample.CodedLeftRay.not_countableDimensional
---
Let $A$ be any zero-dimensional subspace. Take a
[countable dense set](hereditarily-separable.md) $S$ in $A$ and choose
a [countable ordinal bound](../omega-one/results/countable-sets-bounded.md)
$\gamma$ for $S$.

For each $\alpha\in A$ above $\gamma$, choose a clopen neighbourhood
$U$ of $\alpha$ in $A$ contained in $[0,\alpha]$. Take an interval
$B$ with rational endpoints containing $q(\alpha)$ such that
$A\cap[0,\alpha]\cap q^{-1}(B)\subseteq U$. Then $S\cap q^{-1}(B)$
lies in $U$ because $S$ is bounded by $\gamma$. It is dense in the
relatively open set $A\cap q^{-1}(B)$, so closedness of $U$ gives
$A\cap q^{-1}(B)\subseteq U$.

Thus $\alpha$ is the greatest element of $A\cap q^{-1}(B)$. Only
countably many intervals $B$ are available, so $A$ has only countably
many points above $\gamma$. Hence $A$ is countable. Countably many
such subspaces cannot cover the [whole space](cardinality-aleph-one.md).
$\blacksquare$
