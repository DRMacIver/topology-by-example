---
value: false
status: lean
lean: TopologyByExample.CollapsedBernstein.not_compactSpace
---
## Proof

Let $B$ be Bernstein’s connected set, $D \subseteq B$ the collapsed closed discrete set, $q : B \to B/D$ the quotient map and $d$ the Euclidean metric. Since $B$ is [Lindelöf](../../theorems/second-countable-implies-lindelof.md), being [second countable](../bernstein-connected-set/second-countable.md), its closed discrete subset $D$ is [countable](../../theorems/lindelof-implies-countable-extent.md).

Suppose that $B/D$ is compact. For $n \ge 1$ let $F_n = \{x \in B : d(x, D) \ge 1/n\}$. This set is closed in $B$ and misses $D$, so $q^{-1}(q(F_n)) = F_n$ and $q(F_n)$ is closed in $B/D$, hence compact. On the open set $B \setminus D$ the map $q$ is a homeomorphism onto the open set $(B/D) \setminus \{q(D)\}$, which contains $q(F_n)$. Therefore $F_n$ is compact. Because $D$ is closed, every point of $B \setminus D$ has positive distance from $D$, so $B = D \cup \bigcup_{n \ge 1} F_n$ is a countable union of compact sets ($D$ being countable). This contradicts the fact that $B$ [is not σ-compact](../bernstein-connected-set/sigma-compact.md). $\blacksquare$
