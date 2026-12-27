---
name: 'Preserving closed sets under retraction'
status: lean
lean: TopologyByExample.HomogeneousSigma.preserves
order: 15
when: [second-countable]
---
## Statement

Suppose $X$ is second countable. For every countable family of
closed subsets of $S(X,I)$ some retraction $e_Ep_E$ onto a
[countable sector](sectors.md) maps each of those sets into itself.

## Proof

Apply [closure reflection](closure-reflection.md) starting with
the empty set. For a closed member $D$ the inverse image
$e_E^{-1}(D)$ is already closed, so $p_E(D)\subseteq e_E^{-1}(D)$. $\blacksquare$
