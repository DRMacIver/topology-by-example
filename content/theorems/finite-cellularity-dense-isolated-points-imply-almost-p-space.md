---
name: Nonempty Gδ sets under finite cellularity and density of isolated points
kind: implication
hypotheses: [countably-many-regular-open-sets, dense-isolated-points]
conclusion: almost-p-space
status: lean
lean: TopologyByExample.CountablyManyRegularOpenSets.almostP
---
## Statement

A space with [countably many regular open sets](../properties/countably-many-regular-open-sets.md)
and [dense isolated points](../properties/dense-isolated-points.md)
is an [almost P-space](../properties/almost-p-space.md).

## Proof

The isolated points form a finite set $D$ because their singletons
are [pairwise disjoint and open](finite-regular-open-algebra.md).
Hence $X=\overline D=\bigcup_{d\in D}\overline{\{d\}}$.
For $x$ in a nonempty $G_\delta$ set $A$ take $d\in D$ with
$x\in\overline{\{d\}}$. Every open set containing $x$ contains
$d$, so $d\in A$. The open singleton $\{d\}$ lies in the interior
of $A$. $\blacksquare$
