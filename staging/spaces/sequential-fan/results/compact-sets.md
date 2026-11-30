---
name: Compact subsets meet finitely many spines
status: lean
lean: TopologyByExample.SequentialFan.exists_spine_bound_of_isCompact
order: 1
---
## Statement

For every compact set $K \subseteq X$ there is $N \in \mathbb{N}$ such that $K$
meets no spine $S_m$ with $m \ge N$.

## Proof

Suppose not. Then the set $M$ of the $m$ such that $K$ meets $S_m$ is infinite. For
each $m \in M$ choose $n_m$ with $(m, n_m) \in K$, and let
$D = \{(m, n_m) : m \in M\}$. Its complement contains $v$ and misses at most one
point of each spine, so it is open and $D$ is closed. Being a closed subset of the
compact set $K$, the set $D$ is compact. But every point of $D$ is isolated, so the
singletons $\{d\}$, $d \in D$, form an open cover of $D$ with no finite subcover,
since $D$ is infinite. This contradiction proves the statement. $\blacksquare$

Conversely, for every $N$ the set $\{v\} \cup S_0 \cup \dots \cup S_{N-1}$ is
compact: in an open cover, a member containing $v$ contains all but finitely many
points of each of these spines, and finitely many further members cover the rest.
