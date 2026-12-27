---
name: 'Normality on the new successors'
order: 23
status: lean
lean: TopologyByExample.GammaTowers.Chain.stretch_normal
---
## Statement

Suppose the branches of a [stretched chain](stretch.md) have
the following property. For each set $A$ of positions there
is a set $Z$ of finite binary words such that for each
position $(i,m)$, eventually
$$
 r_{i,m}\upharpoonright n\in Z
 \quad\Longleftrightarrow\quad (i,m)\in A.
$$
Then the successor subspace of the stretched chain is normal.

## Proof

For each $A$, take the codes of pairs whose word belongs to
$Z$. In $S_{i,m}$ there is only one word of any given length,
and its second coordinate is $m$. Thus the chosen codes almost
contain the increments indexed by $A$ and meet each of the others
only finitely. Apply the
[partitioner test](../../psi-spaces/results/normality.md)
to the [successor subspace](successors.md). $\blacksquare$
