---
value: false
status: lean
lean: TopologyByExample.ArensFort.not_weaklyLocallyCompactSpace
---
## Proof

We show that $p$ has no compact neighbourhood. Let $N$ be a neighbourhood of $p$.
It contains all but finitely many points of each of all but finitely many
columns, so we can choose integers $1 \le m_1 < m_2 < \cdots$ and points
$x_k \in N \cap C_{m_k}$. Let $D = \{x_1, x_2, \dots\}$. We show that $D$ is an
infinite closed subset of $N$ that is not compact.

*$D$ is closed.* Its complement contains $p$ and misses at most one point of each
column, so it is open.

*$D$ is discrete.* Every point of $D$ differs from $p$ and so is isolated.

The open cover of $D$ by the singletons $\{x_k\}$, which are open in $D$, has no
finite subcover, so $D$ is not compact. A closed subset of a compact set is
compact, so $N$ is not compact. $\blacksquare$

Since [compact spaces are weakly locally compact](../../theorems/compact-implies-weakly-locally-compact.md),
the space is not compact. It is countable, hence Lindelöf, since
[countable spaces are Lindelöf](../../theorems/countable-implies-lindelof.md),
so it is not countably compact, since
[countably compact Lindelöf spaces are compact](../../theorems/lindelof-countably-compact-implies-compact.md).
