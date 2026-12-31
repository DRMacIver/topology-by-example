---
name: 'Convergent labels strengthen $\alpha_{1.5}$ in a wedge of copies'
kind: transfer
operator: wedge-of-copies
clauses:
  - [~result.alpha-1-5, ~arg2.has-nontrivial-convergent-sequence, arg1.alpha-1]
conditions: [arg1.nonempty]
status: lean
lean: TopologyByExample.Alpha.one_of_half_copies
---
## Statement

Let $X$ be nonempty. If its
[wedge of copies](../operators/wedge-of-copies.md) $X\bowtie L$
has [$\alpha_{1.5}$](../properties/alpha-1-5.md) and $L$ has a
[convergent sequence of distinct points](../properties/has-nontrivial-convergent-sequence.md),
then $X$ has [$\alpha_1$](../properties/alpha-1.md).

## Proof

Use the natural continuous map $f:X\times L\to X\bowtie L$ and
the continuous projection $r:X\bowtie L\to X$. We have $r(f(x,l))=x$
and the labels over each $x$ other than the base point are distinct.
Apply the [labelled copies theorem](alpha-1-5-labelled-copies.md).
$\blacksquare$
