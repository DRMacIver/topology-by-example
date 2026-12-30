---
name: Tails of binary graphs on the real line
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.BinaryGraphTails.Space
  module: TopologyByExample.Spaces.BinaryGraphTails
forms:
  subject: the space of tails of binary graphs
---
## Definition

Take a discrete set $D=\mathbb N\times\mathbb R\times\{0,1\}$.
For each function $f\colon\mathbb R\to\{0,1\}$ add one point $p_f$.
Keep every point of $D$ isolated and give $p_f$ the neighbourhood base
$$
B(f,k)=\{p_f\}\cup\{(n,x,f(x)):n\geq k,\ x\in\mathbb R\},
\qquad k\in\mathbb N.
$$
Thus a neighbourhood of $p_f$ contains the entire graph of $f$
at every sufficiently late level.

## Description

The [countable local bases](first-countable.md) consist of
[regular open sets](semiregular.md). Together with the [$T_1$ property](t1.md)
this gives [semi-Hausdorff separation](../../theorems/t1-semiregular-implies-semi-hausdorff.md).
The isolated levels provide a [dense set of size $\mathfrak c$](density-at-most-c.md),
while the [cardinality of the space exceeds $\mathfrak c$](cardinality-at-most-c.md).
