---
name: 'A convergent sequence in the discrete tail extension'
kind: transfer
operator: discrete-tail-extension
conditions: [arg1.nonempty]
clauses:
  - [result.has-nontrivial-convergent-sequence]
status: lean
lean: TopologyByExample.DiscreteTailExtension.hasSequence
---
## Statement

For nonempty $X$, the [discrete tail extension](../operators/discrete-tail-extension.md)
$D_\omega(X)$ has a [nontrivial convergent sequence](../properties/has-nontrivial-convergent-sequence.md).

## Proof

Fix $x\in X$. The sequence $d(x,n)$ is injective and converges to the
root $x$, since each basic neighbourhood of $x$ contains a tail of it. $\blacksquare$
