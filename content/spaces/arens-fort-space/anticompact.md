---
value: true
status: lean
lean: TopologyByExample.ArensFort.finite_of_isCompact
lean_proof: "⟨fun _ h ↦ TopologyByExample.ArensFort.finite_of_isCompact h⟩"
---
## Proof

Let $K$ be compact. Every subset of $K \setminus \{p\}$ meeting all but finitely many
columns in finite sets is closed, since its complement is open at $p$. Such a subset
is compact and discrete, hence finite.

For each $m$, the set $(K \setminus \{p\}) \cap C_m$ meets only one column, so it
is finite. Thus $K \setminus \{p\}$ itself meets every column in a finite set.
Applying the same argument to it shows that $K$ is finite. $\blacksquare$

Since the Arens–Fort space is also [scattered](scattered.md), it
[has a compact-open topological homeomorphism group](../../theorems/scattered-anticompact-implies-compact-open-homeo-group.md).
