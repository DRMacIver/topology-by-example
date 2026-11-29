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
ordered set $L$, such that for $i < j$ the set $T_j \setminus T_i$ is finite and
$T_i \setminus T_j$ is infinite, and such that no infinite $S \subseteq \mathbb{N}$
has $S \setminus T_i$ finite for every $i \in L$ (for instance a
[tower](../axioms/tower-number-aleph-one.md)). Then for every countable
$C \subseteq L$ there is $i \in L$ with $j < i$ for every $j \in C$.

## Proof

Suppose not: some countable $C \subseteq L$ has no element of $L$ strictly above
all its members. Since $L$ is linearly ordered, for every $i \in L$ there is then
$j \in C$ with $i \le j$. The family $(T_j)_{j \in C}$ is countable, its index set
$C$ is linearly ordered, so any two indices have a common upper bound, and
$T_k \setminus T_j$ is finite for $j \le k$ in $C$. By the theorem that
[a countable directed almost decreasing family of infinite subsets of ℕ has an infinite pseudo-intersection](diagonal-pseudo-intersection.md),
there is an infinite $S \subseteq \mathbb{N}$ with $S \setminus T_j$ finite for
every $j \in C$. For every $i \in L$, choose $j \in C$ with $i \le j$; then
$S \setminus T_i \subseteq (S \setminus T_j) \cup (T_j \setminus T_i)$ is finite.
This contradicts the hypothesis on the family. $\blacksquare$
