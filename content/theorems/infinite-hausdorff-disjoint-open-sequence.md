---
name: Disjoint infinite open sets in an infinite Hausdorff space
kind: general
status: lean
lean: exists_seq_infinite_isOpen_pairwise_disjoint
concerns:
  properties: [t2]
---
## Statement

Every infinite [Hausdorff](../properties/t2.md) space contains a sequence of
pairwise disjoint infinite open subsets.

## Proof

We first construct a sequence $(V_n)_{n \in \mathbb{N}}$ of pairwise disjoint
nonempty open sets. If $X$ is discrete, choose a sequence of distinct points
and take their singletons. Otherwise, fix a nonisolated point $x \in X$ and
construct $V_n$ recursively so that $x \notin \overline{V_i}$ for all $i$.
Given $V_0, \dots, V_{n-1}$, the set
$W = X \setminus \bigcup_{i < n} \overline{V_i}$ is an open neighbourhood of
$x$ (taking $W = X$ when $n = 0$). Because $x$ is not isolated, $W \setminus \{x\}$
is nonempty; choose $y \in W \setminus \{x\}$, and by Hausdorffness pick
disjoint open neighbourhoods $P$ of $y$ and $Q$ of $x$. Then $V_n = P \cap W$
is an open neighbourhood of $y$ (hence nonempty), is disjoint from every
$V_i$ ($i < n$), and misses the open neighbourhood $Q$ of $x$, so
$x \notin \overline{V_n}$.

Now partition $\mathbb{N}$ into countably many pairwise disjoint infinite
subsets $(J_n)_{n \in \mathbb{N}}$, and put $U_n = \bigcup_{i \in J_n} V_i$.
The sets $U_n$ are open and pairwise disjoint, and each $U_n$ is infinite
because it contains infinitely many pairwise disjoint nonempty subsets $V_i$.
$\blacksquare$
