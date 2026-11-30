---
name: Countably compact paracompact spaces are compact
kind: implication
hypotheses: [paracompact, countably-compact]
conclusion: compact
status: lean
lean: TopologyByExample.compactSpace_of_paracompactSpace_of_countablyCompactSpace
cross_ids:
  pi-base: [T000014, T000107, T000586]
references:
  - {source: steen-seebach-2e, locator: "p. 23", note: "statement"}
---
## Statement

Every [paracompact](../properties/paracompact.md)
[countably compact](../properties/countably-compact.md) space is
[compact](../properties/compact.md).

## Proof

Let $X$ be paracompact and countably compact. We show first that a locally
finite family $\mathcal{V}$ of subsets of $X$ has only finitely many nonempty
members, and then deduce compactness.

*Finitely many nonempty members.* Suppose that infinitely many members of
$\mathcal{V}$ are nonempty, choose distinct nonempty members $V_0, V_1, \dots$,
and choose $x_n \in V_n$ for each $n$. By the characterisation of
[countable compactness](../properties/countably-compact.md) by cluster points of
sequences, the sequence $(x_n)$ has a cluster point $y$. Since $\mathcal{V}$ is
locally finite, $y$ has a neighbourhood $N$ meeting only finitely many members of
$\mathcal{V}$. But $N$ contains $x_n$ for infinitely many $n$, so it meets $V_n$
for infinitely many $n$, and these are infinitely many distinct members of
$\mathcal{V}$: a contradiction.

*Compactness.* Let $\mathcal{U}$ be an open cover of $X$, and let $\mathcal{V}$
be a locally finite open refinement of it covering $X$. By the first part only
finitely many members $V_1, \dots, V_k$ of $\mathcal{V}$ are nonempty, and they
cover $X$, since the empty members cover nothing. Choose $U_i \in \mathcal{U}$
with $V_i \subseteq U_i$. Then $U_1, \dots, U_k$ cover $X$. $\blacksquare$
