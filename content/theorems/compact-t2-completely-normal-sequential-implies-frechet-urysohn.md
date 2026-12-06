---
name: Compact Hausdorff completely normal sequential spaces are Fréchet–Urysohn
kind: implication
hypotheses: [compact, t2, completely-normal, sequential]
conclusion: frechet-urysohn
status: lean
lean: TopologyByExample.CompactHausdorff.compact_t2_completelyNormal_sequential_frechetUrysohn
---
## Statement

Every [compact](../properties/compact.md) [Hausdorff](../properties/t2.md) [completely normal](../properties/completely-normal.md) [sequential](../properties/sequential.md) space is [Fréchet–Urysohn](../properties/frechet-urysohn.md).

## Proof

Suppose $x \in \overline{A}$ is not the limit of any sequence in $A$. The set $A_1$ of all sequential limits of sequences in $A$ is not closed, so by sequentiality there exist $y \notin A_1$ and a sequence $(y_n)$ in $A_1 \setminus A$ of distinct points converging to $y$. Choose pairwise disjoint open neighbourhoods $U_n \ni y_n$ with $y \notin \overline{U_n}$ and sequences $(a_{n,k})_k$ in $A \cap U_n$ converging to $y_n$. Writing $P = \{y_n\}$ and $B = \{a_{n,k}\}$, the sets $P$ and $F = \overline{B} \setminus (B \cup P \cup \{y\})$ are separated, hence admit disjoint open neighbourhoods $G \supseteq P$ and $H \supseteq F$. Picking $a_{n, f(n)} \in G$ for each $n$ produces a sequence in $A \cap G$ that cannot converge to $y$, so by compactness it has a cluster point $z \neq y$ outside every $U_m$. Then $z \in F \cap \overline{G}$, contradicting $G \cap H = \emptyset$. $\blacksquare$
