---
name: An unbounded sequence with upper bounds for all its finite subsets
order: 4
status: lean
lean: TopologyByExample.SupportScott.unboundedWithFiniteBounds
---
## Statement

In the [Scott space of trees with nested supports](../index.md) there
is a sequence $(q_i)$ converging to every point, with a common lower
bound and no upper bound, such that every finite set of terms has
an upper bound.

## Proof

The [positive atoms](../well-filtered.md) $z_j=a_{j+1}$ converge
to every point, but no two distinct ones have a common upper bound.
We replace them by trees whose supports contain tails of the sequence
of atoms.

For each $i$ the trees $g_k(z_i,z)$ are admissible since $z_j$
converges to $z_i$. Use the [chain limit](chain-limit.md) to choose
$k_i$ with
$$
q_i=g_{k_i}(z_i,z),\qquad c_i(q_i)=c_i(z_i).
$$
At every fixed depth $m$, for $i\ge m+1$ we therefore have
$c_{m+1}(q_i)=c_{m+1}(z_i)$. In particular
$A_m(q_i)=A_m(z_i)$. Thus the sequence $(q_i)$ too converges to
every point.

By the [order formula](order.md), $z_j$ bounds $q_i$ from above
whenever $j\ge k_i$. A single sufficiently large $j$ works for
any finite set of indices. The tree $g_0(q_0,q)$ is admissible
by convergence to $q_0$, and it lies below every $q_i$.

Finally an upper bound of the sequence would have a closed principal
ideal containing all the limits of the sequence. It would therefore
be greatest, which is impossible since the positive atoms are distinct
maximal points. $\blacksquare$

These finite upper bounds allow the sequence to be used in a
[product with large compact antichains](../../../theorems/scott-sequence-hypotheses.md).
