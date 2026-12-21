---
value: true
status: lean
lean: TopologyByExample.TaggedChain.pseudo
---
## Proof

Suppose $C$ contains every limit of every well-ordered net of its
points. The same holds for its traces on $K$ and $T$. On $T$ this
implies closedness because each point has a countable neighbourhood
base. On $K$ it follows from [pseudoradiality of the ordinal layers](../ordinal-layers/pseudoradial.md).
Indeed, adjoining the complement of $K$ in the ordinal layers to
$C\cap K$ gives a radially closed set, since every net converging
into the open subspace $K$ is eventually there.

Constant sequences show that if $x\in C\cap K$ then $a_x\in C$,
and if $a_y\in C$ then $b_x\in C$ for every $x\ge y$. Also if $C$
meets $T$ it contains $L$. Thus the complement of $C$ satisfies all
the [openness conditions](index.md). $\blacksquare$
