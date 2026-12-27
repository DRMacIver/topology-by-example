---
name: 'Countable partitions into closed sets'
order: 18
when: [hereditarily-lindelof, t1]
status: lean
lean: TopologyByExample.CountableDeletion.sigma_connected_iff
---
## Statement

For a hereditarily Lindelöf $T_1$ space $X$, the refinement $X'$ is
[$\sigma$-connected](../../../properties/sigma-connected.md) if and
only if $X$ is $\sigma$-connected.

## Proof

*From $X$ to $X'$.* Given a countable partition into closed sets $F_n$
of $X'$, apply the [open-set description](open-difference.md) to their
complements. Each $F_n$ contains a set $K_n$ closed in $X$ with
$F_n\setminus K_n$ countable. Keep the nonempty $K_n$ and put every
point left over in a singleton. These sets form a countable partition
of $X$ into closed sets. If $X$ is $\sigma$-connected, this finer
partition is trivial, so the given one is too.

*From $X'$ to $X$.* Every partition into closed sets of $X$ is still
a partition into closed sets of $X'$. $\blacksquare$
