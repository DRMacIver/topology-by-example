---
name: Compact Hausdorff spaces have connected quasicomponents
kind: implication
hypotheses:
- compact
- t2
conclusion: connected-quasicomponents
status: lean
lean: TopologyByExample.ConnectedQuasicomponents.of_compact
cross_ids:
  pi-base:
  - T000933
---
## Statement

Compact Hausdorff spaces have connected quasicomponents.

## Proof

Let $Q$ be the quasicomponent of $x$. If $Q$ were disconnected, it would be the disjoint union of two nonempty closed sets, which are closed also in the ambient space. By normality they have disjoint open neighbourhoods $U,V$ with $x\in U$. The compact complement of $U\cup V$ is covered by the complements of clopen neighbourhoods of $x$, so finitely many suffice. Intersecting those finitely many clopen neighbourhoods gives a clopen $W$ with $Q\subseteq W\subseteq U\cup V$. Now $W\cap U$ is clopen and contains $x$ but misses part of $Q$, a contradiction. $\blacksquare$
