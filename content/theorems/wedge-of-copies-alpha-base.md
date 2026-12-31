---
name: 'The base inherits the $\alpha$-properties of a wedge of copies'
kind: transfer
operator: wedge-of-copies
clauses:
  - [~result.alpha-1, arg1.alpha-1]
  - [~result.alpha-1-5, arg1.alpha-1-5]
  - [~result.alpha-2, arg1.alpha-2]
  - [~result.alpha-3, arg1.alpha-3]
  - [~result.alpha-4, arg1.alpha-4]
conditions: [arg1.nonempty, arg2.nonempty]
status: lean
lean: TopologyByExample.Alpha.of_copies_left
lean_proof: >-
  ⟨TopologyByExample.Alpha.of_copies_left (k := .one),
   TopologyByExample.Alpha.of_copies_left (k := .half),
   TopologyByExample.Alpha.of_copies_left (k := .two),
   TopologyByExample.Alpha.of_copies_left (k := .three),
   TopologyByExample.Alpha.of_copies_left (k := .four)⟩
---
## Statement

Let $X,L$ be nonempty spaces. Each of [$\alpha_1$](../properties/alpha-1.md),
[$\alpha_{1.5}$](../properties/alpha-1-5.md),
[$\alpha_2$](../properties/alpha-2.md), [$\alpha_3$](../properties/alpha-3.md)
and [$\alpha_4$](../properties/alpha-4.md)
passes from the [wedge of copies](../operators/wedge-of-copies.md)
$X\bowtie L$ to $X$.

## Proof

Fix a label $l\in L$. The map $x\mapsto[x,l]$ is continuous, being
the restriction of the natural continuous map from $X\times L$.
Projection to $X$ is its continuous left inverse. Thus $X$ embeds,
and the result follows by [heredity](alpha-properties-hereditary.md).
$\blacksquare$
