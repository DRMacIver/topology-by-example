---
name: Countably compact regular countably tight spaces have countable fan tightness
kind: implication
hypotheses:
  - countably-compact
  - regular
  - countable-tightness
conclusion: countable-fan-tightness
status: lean
lean: TopologyByExample.countableFanTightness_of_countablyCompact_regular_countablyTight
---
## Statement

Every [countably compact](../properties/countably-compact.md), [regular](../properties/regular.md), [countably tight](../properties/countable-tightness.md) space has [countable fan tightness](../properties/countable-fan-tightness.md).

## Proof

Let $x \in X$ and let $(S_n)_{n \in \mathbb{N}}$ be a sequence of subsets of $X$ with $x \in \overline{S_n}$ for all $n$. Define $T$ to be the set of all points $y \in X$ for which there exists a sequence $(a_n)_{n \in \mathbb{N}}$ with $a_n \in S_n$ for every $n$ having $y$ as a cluster point.

We first show that $x \in \overline{T}$. Let $U$ be an open neighbourhood of $x$. By regularity, choose an open neighbourhood $V$ of $x$ with $\overline{V} \subseteq U$. For each $n$, since $x \in \overline{S_n}$, pick a point $a_n \in V \cap S_n$. By countable compactness, the sequence $(a_n)_{n \in \mathbb{N}}$ has a cluster point $y \in X$. Since $a_n \in V$ for all $n$, we have $y \in \overline{V} \subseteq U$, and by definition $y \in T$. Thus $U \cap T \ne \emptyset$.

By countable tightness, choose a countable subset $C \subseteq T$ with $x \in \overline{C}$. Since $x \in \overline{C}$, the set $C$ is nonempty, so enumerate it (with repetitions if finite) as $(c_k)_{k \in \mathbb{N}}$. For each $k \in \mathbb{N}$, fix a sequence $(a_{k,n})_{n \in \mathbb{N}}$ with $a_{k,n} \in S_n$ for all $n$ such that $c_k$ is a cluster point of $(a_{k,n})_{n \in \mathbb{N}}$.

For each $n \in \mathbb{N}$, set $B_n = \{a_{k,n} : k \le n\}$. Then each $B_n$ is a finite subset of $S_n$. For any $k \in \mathbb{N}$, since $c_k$ is a cluster point of $(a_{k,n})_{n \in \mathbb{N}}$, it lies in the closure of the tail $\{a_{k,n} : n \ge k\} \subseteq \bigcup_{n \in \mathbb{N}} B_n$. Hence $C \subseteq \overline{\bigcup_{n \in \mathbb{N}} B_n}$, and therefore $x \in \overline{C} \subseteq \overline{\bigcup_{n \in \mathbb{N}} B_n}$. $\blacksquare$
