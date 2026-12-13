---
name: Locally finite spaces are Alexandrov
kind: implication
hypotheses: [locally-finite]
conclusion: alexandrov
status: lean
lean: TopologyByExample.LocallyFiniteSpace.alexandrov
---
## Statement

Locally finite spaces are Alexandrov.

## Proof

Let $x$ lie in the intersection of a family of open sets. Choose a finite open
neighbourhood $U$ of $x$ by taking the interior of a finite neighbourhood.
The intersections of the members of the family with $U$ are open, contain
$x$ and take only finitely many distinct values. Their intersection is
therefore an open neighbourhood of $x$ contained in the original intersection. $\blacksquare$
