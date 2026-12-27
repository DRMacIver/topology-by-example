---
property: contains-cantor-set
value: true
status: lean
lean: TopologyByExample.MartinPower.cantor_power
lean_proof: 'TopologyByExample.MartinPower.cantor_power A I'
---
Take a countable dense $D\subseteq C$. By the
[$\lambda^\prime$ property](../index.md), countably many closed
sets missing $D$ cover $Y\setminus D$. Each has empty interior.
Deleting them and $D$ leaves a dense $G_\delta$ set $Z$
disjoint from $Y$. It is uncountable by the Baire theorem,
since deleting any further countably many points still leaves
a dense set.

The Polish space $Z$ contains a copy $K$ of the Cantor set by
the perfect set theorem. The base map takes $b^{-1}(K)$
continuously and bijectively onto $K$, hence homeomorphically by
[compactness](compact.md) and the Hausdorff property of $K$.
Embed this copy in $X^I$ by constant tuples. $\blacksquare$
