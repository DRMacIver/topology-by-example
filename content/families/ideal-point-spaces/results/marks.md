---
name: 'A convergent sequence of marked labels'
order: 16
status: lean
lean: TopologyByExample.IdealPoint.Ranked.tends
---
## Statement

In the [ranked example](../../../spaces/ranked-ideal-point/index.md)
there are distinct labels $t_i$ of rank one with the same support
whose sequence converges to the extra point.

## Proof

Give the root a single child in position $i$, the same leaf for
all $i$. These labels are distinct, but their characteristic
functions of supports coincide. A piece sparse below a bound
$\theta\le 1$ contains none of the labels. When $\theta>1$,
test sparsity at $t_0$. Every neighbourhood of its characteristic
function contains those of all the $t_i$, so only finitely many
can lie in the piece. Each small set is covered by finitely many
pieces. Hence the sequence eventually avoids every small set. $\blacksquare$
