---
property: sequential
value: true
status: lean
lean: TopologyByExample.MarkedScottSum.sequential
---
*Directed suprema in the tower.* Suppose a nonempty directed family
$\mathcal D\subseteq P_A$ has supremum $S$. Then $S=\bigcap\mathcal D$.
The inclusion from left to right follows from the order, and if $a$
belongs to the intersection then $\{a\}$ is an upper bound, so $a\in S$.

Start with $D_0\in\mathcal D$ and [list its branches](../results/leaves.md)
as $a_0,a_1,\ldots$, allowing repetitions. If $a_i\notin S$, some
member of $\mathcal D$ omits $a_i$. By directedness choose $D_{i+1}$
in $\mathcal D$ contained in both this member and $D_i$. If $a_i\in S$,
take $D_{i+1}=D_i$. Thus $\bigcap_i D_i=S$. The sequence converges
to $S$ in the Scott topology, since every open set containing its
supremum meets the sequence and contains all subsequent terms.

*Sequentially closed sets.* A sequentially closed set in $P_A$ is
lower in the specialisation order by considering constant sequences.
The construction above shows that it also contains every existing
supremum of its nonempty directed subsets. Its complement is therefore
Scott open.

The [second countable](../../../theorems/smyth-powerdomain-second-countable.md)
summand $Q_A$ is [first countable](../../../theorems/second-countable-implies-first-countable.md),
hence [weakly first countable](../../../theorems/first-countable-implies-weakly-first-countable.md)
and [sequential](../../../theorems/weakly-first-countable-implies-sequential.md).
Now apply the [sum theorem](../../../theorems/sum-sequential.md).
$\blacksquare$
