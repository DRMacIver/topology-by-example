---
name: 'The $\Delta$ property of private co-countable extensions'
kind: transfer
operator: private-cocountable-extension
conditions: [arg1.nonempty]
rule: iff-all
property: delta-set-space
status: lean
lean: TopologyByExample.PrivateCocountableExtension.deltaSet_iff
forward_lean: TopologyByExample.PrivateCocountableExtension.deltaSet
---
## Statement

The [private co-countable extension](../operators/private-cocountable-extension.md)
$P(X,N)$ of two [$\Delta$-spaces](../properties/delta-set-space.md)
is a $\Delta$-space. When $X$ is nonempty, the converse holds too.

## Proof

Given $u\colon P(X,N)\to\mathbb N$, take
[majorants](delta-set-space-majorants.md) with closed sublevel sets
of its restrictions to $X$ and to each added copy of $N$.
Write $g$ for the majorant on $X$ and $w_j$ for the majorant on
the copy $N_j$ belonging to $x_j\in X$.

Let $v$ agree with $g$ on $X$ and with $\max\{g(x_j),w_j\}$ on
$N_j$. Then $v\ge u$. Each $\{v>n\}$ is the union of the inverse
image of $\{g>n\}$ under the retraction and the sets $\{w_j>n\}$
in the open copies. It is therefore open.

For the converse, when $X$ is nonempty both spaces are
[subspaces](delta-set-space-continuous-injections.md) of the extension.
$\blacksquare$
