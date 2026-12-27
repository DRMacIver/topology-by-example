---
name: 'Realising permutations by reindexing a power'
kind: general
concerns:
  properties: [nondegenerate, countable-homeomorphism-group, abelian-homeomorphism-group, torsion-homeomorphism-group]
status: lean
lean: TopologyByExample.FullPermutationActions.power
---
## Statement

For any set $I$ and any [nondegenerate](../properties/nondegenerate.md)
space $X$, there are distinct points $(p_i)_{i\in I}$ of $X^I$ on which
every permutation of $I$ is realised by a homeomorphism of $X^I$.

## Proof

Choose distinct $a,b\in X$ and take $p_i$ to have value $a$ at $i$
and value $b$ everywhere else. For a permutation $\sigma$, the map
$x\mapsto x\circ\sigma^{-1}$ sends $p_i$ to $p_{\sigma(i)}$. It and
its inverse are continuous, since all their coordinates are projections. $\blacksquare$
