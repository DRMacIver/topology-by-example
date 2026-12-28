---
name: 'Counting clopen sets by continuous self-maps'
kind: implication
hypotheses: [countable-endomorphisms]
conclusion: countably-many-clopen-sets
status: lean
lean: TopologyByExample.CountablyManyClopenSets.of_endomorphisms
---
## Statement

If there are [countably many continuous self-maps](../properties/countable-endomorphisms.md)
of a space $X$, then $X$ has
[countably many clopen sets](../properties/countably-many-clopen-sets.md).

## Proof

A space with at most one point has at most two subsets. Otherwise fix
two distinct points $a,b$. To each clopen set $U$ assign the self-map
equal to $a$ on $U$ and $b$ elsewhere. This map is locally constant
and hence continuous. The assignment is injective, since $U$ is the
inverse image of $\{a\}$. $\blacksquare$
