---
name: A strict generalisation along a homeomorphism gives a sequence converging to each of its terms
kind: general
concerns:
  properties: [r0, has-nontrivial-convergent-sequence]
status: lean
lean: TopologyByExample.OrbitSequences.chain
---
## Statement

Suppose $h$ is a homeomorphism of $X$ onto itself and
$x\in\overline{\{h(x)\}}$ while $h(x)\notin\overline{\{x\}}$.
Then the sequence $x_n=h^n(x)$ is injective, the closures
$\overline{\{x_n\}}$ are strictly increasing, and $x_n$ converges
to every one of its terms.

## Proof

The assumptions give $\overline{\{x\}}\subsetneq\overline{\{h(x)\}}$.
Applying $h^n$ gives strict inclusion at every step, so the terms are
distinct. For $m\ge n$ we have $x_n\in\overline{\{x_m\}}$. Thus every
open neighbourhood of $x_n$ contains the whole tail starting at $n$. $\blacksquare$
