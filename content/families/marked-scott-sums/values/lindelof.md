---
property: lindelof
value: true
when: [admissible]
status: lean
lean: TopologyByExample.MarkedScottSum.IsMarking.lindelof
---
Suppose $A$ admits simultaneous local constancy. The
[Smyth summand is second countable](../../../theorems/smyth-powerdomain-second-countable.md),
hence [Lindelöf](../../../theorems/second-countable-implies-lindelof.md).
By the [sum theorem](../../../theorems/sum-lindelof.md) it suffices to
cover $P_A$.

Fix an open cover $\mathcal U$ of $P_A$. At each depth $n$ we show that
countably many members cover the supports represented by
[valid parameters](../results/valid.md) of that depth. Taking the union
over $n$ suffices by [representation](../results/representation.md).

*Removing the parts already countably covered.* Call a subset of
$B=C\times C^{\mathbb N}$ small if the supports of its valid parameters
are covered by a countable subfamily of $\mathcal U$. Let $W$ be the
union of the small open subsets of $B$. Since $W$ is second countable
it is [Lindelöf](../../../theorems/second-countable-implies-lindelof.md).
It is a countable union of small opens and is therefore small.

Suppose $K=B\setminus W$ is nonempty. Every relative neighbourhood
in $K$ of each $p\in K$ contains a valid parameter whose support lies
outside any one prescribed $U\in\mathcal U$. Indeed, if some open neighbourhood
$V$ of $p$ in $B$ failed this test on $V\cap K$, adding $U$ to a
countable family witnessing smallness of $W$ would witness smallness
of $V$. This would put $p$ in $W$.

*Using simultaneous local constancy.* Apply the hypothesis on compact
$K$ to the countably many continuous maps $(x,d)\mapsto f_{n,i}(x)$
and $(x,d)\mapsto d_i$, where the $f_{n,i}$ are the
[leaf maps](../results/leaves.md), which are
[continuous](../results/closed-graph.md). At the resulting point $p$ all
coordinates taking marked values are locally constant. Take a sequence
of valid parameters in $K$ converging to $p$, using first countability
and the neighbourhood property just proved. The
[limit result](../results/limit.md) shows that the limiting support
belongs to $P_A$.

Choose $U\in\mathcal U$ containing that support. The same neighbourhood
property gives another sequence of valid parameters in $K$ tending to
$p$, now with every support outside $U$. The limit result forces one
of these supports into $U$, a contradiction. Thus $W=B$, completing
the countable cover at depth $n$. $\blacksquare$
