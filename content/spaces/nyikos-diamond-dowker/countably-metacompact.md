---
value: false
status: lean
lean: TopologyByExample.NyikosDowker.physical_not_countablyMetacompactSpace
lean_proof: 'by exact TopologyByExample.NyikosDowker.physical_not_countablyMetacompactSpace _ _'
references:
- {source: nyikos-1999-dowker, locator: "Section 1, pp. 264–271"}
---
## Proof

Every basic neighbourhood $V_r(\alpha, q)$ contains only points of height at
most $q$, so the increasing finite-height subspaces $H_n$ ($n \in \mathbb{N}$)
form a countable open cover of $X$. Every closed subset $F \subseteq H_n$ is
countable: if $F$ were uncountable, its closure (which is $F$ itself) would
contain an [upper-right rectangle](results/ladder-closure.md) $R(\lambda, k)$,
which contains points of height at least $n$, contradicting $F \subseteq H_n$.

If $X$ were countably metacompact, the
[decreasing-closed-set criterion](../../theorems/countably-metacompact-decreasing-closed-sets.md)
would yield closed sets $F_n \subseteq H_n$ ($n \in \mathbb{N}$) whose union is
$X$. Each $F_n$ would be countable, making $X$ countable and contradicting
$|X| = \aleph_1$. $\blacksquare$
