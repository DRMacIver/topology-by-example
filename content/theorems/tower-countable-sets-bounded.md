---
name: Every countable set of indices of a tower is bounded
kind: general
status: lean
lean: TopologyByExample.IsTower.exists_forall_lt_of_countable
references:
  - {source: handbook-set-theoretic-topology, locator: "ch. 3 (van Douwen), §3, p. 115", note: "towers"}
---
## Statement

Let $(T_i)_{i \in L}$ be infinite subsets of $\mathbb{N}$, indexed by a linearly
ordered set $L$, such that $T_j \subseteq^* T_i$ and $T_i \setminus T_j$ is
infinite for $i < j$, and such that the family has no infinite
pseudo-intersection (for instance a
[tower](../axioms/tower-number-aleph-one.md)). Then for every countable
$C \subseteq L$ there is $i \in L$ with $j < i$ for every $j \in C$.

## Proof

Suppose not: some countable $C \subseteq L$ has no element of $L$ strictly above
all its members. Since $L$ is linearly ordered, for every $i \in L$ there is then
$j \in C$ with $i \le j$. The family $(T_j)_{j \in C}$ is countable, any two of its
indices have a common upper bound in $C$ since $C$ is linearly ordered, and
$T_k \subseteq^* T_j$ for $j \le k$ in $C$. By the theorem that
[a countable directed almost decreasing family of infinite subsets of ℕ has an infinite pseudo-intersection](diagonal-pseudo-intersection.md),
there is an infinite pseudo-intersection $S$ of this subfamily. For every
$i \in L$, choose $j \in C$ with $i \le j$; then
$S \setminus T_i \subseteq (S \setminus T_j) \cup (T_j \setminus T_i)$ is finite, so
$S \subseteq^* T_i$. Thus $S$ is an infinite pseudo-intersection of the whole
family, contrary to hypothesis. $\blacksquare$
