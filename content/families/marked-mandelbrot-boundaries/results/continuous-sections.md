---
name: 'Frontiers for continuous markings'
status: lean
lean: TopologyByExample.curveGroups_frontier_quadraticSectionLocus
order: 17
---
## Statement

Let $g:\mathbb C\to\mathbb C$ be continuous and
$L_g=\{c:g(c)\in K_c\}$. The fundamental groups and integral homology
of $\partial L_g$ are torsion-free. Its homotopy and integral homology
groups vanish in all degrees at least two.

## Proof

The locus $L_g$ is closed as the preimage of the closed
[filled Julia graph](../../../spaces/filled-quadratic-julia-graph/index.md)
under $c\mapsto(c,g(c))$. Its boundary has empty interior, so
apply the [plane theorem](../../../theorems/thin-plane-groups.md). $\blacksquare$
