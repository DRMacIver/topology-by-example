---
name: 'Nodec spaces with the Scott topology are Alexandrov'
kind: implication
hypotheses: [scott, nodec]
conclusion: alexandrov
status: lean
lean: TopologyByExample.NodecSpace.alexandrov_of_scott
---
## Statement

A [nodec](../properties/nodec.md) space that has the
[Scott topology](../properties/scott.md) is
[Alexandrov](../properties/alexandrov.md).

## Proof

An arbitrary intersection $W$ of open sets is upward closed.
Suppose a nonempty directed set $D$ has a least upper bound $s\in W$.
Take a [greatest element](nodec-directed-greatest.md) $x$ of $D$.
As $s\leq_\tau x$, the point $x$ also belongs to $W$. Hence $W$
is Scott-open, and by hypothesis it is open. $\blacksquare$
