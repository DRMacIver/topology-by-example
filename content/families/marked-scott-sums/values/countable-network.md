---
property: countable-network
value: true
when: [countable]
status: lean
lean: TopologyByExample.MarkedScottSum.countable_network
---
For each $n$, enlarge the [valid parameter](../results/valid.md)
$(x,d)$ by a bit $b(i,a)$ for every $i\in\mathbb N$ and $a\in A$,
requiring
$$
b(i,a)=1\quad\Longleftrightarrow\quad f_{n,i}(x)=a.
$$
Use the subspace topology from
$C\times C^{\mathbb N}\times 2^{\mathbb N\times A}$.
This is second countable since $A$ is countable.

On this subspace, each leaf with value $a\in A$ is locally constant
because the corresponding bit is $1$ on an open neighbourhood.
Hence the map taking the enlarged parameter to $L_n(x)$ is
[continuous](../results/continuity.md). Together these maps cover
$P_A$ by [simultaneous local constancy for countable sets](../results/countable-marks.md)
and the [representation result](../results/representation.md).

Take the images of the members of a countable base in each domain.
For any point of $P_A$ in an open set $U$, choose a preimage of the
point and then a basic neighbourhood of that preimage mapping into
$U$. Its image is a network member between the point and $U$.
Adjoining a [countable base of $Q_A$](../../../theorems/smyth-powerdomain-second-countable.md)
gives a countable network for $X_A$. $\blacksquare$
