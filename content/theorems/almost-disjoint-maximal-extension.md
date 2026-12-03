---
name: Every almost-disjoint family extends to a maximal one
kind: general
status: lean
lean: TopologyByExample.IsAlmostDisjointFamily.exists_maximal_extension
references:
- source: gillman-jerison
  locator: Problem 5I.1, p. 79
concerns:
  spaces:
  - mad-psi-space
---
## Statement

An *almost-disjoint family* on $\mathbb{N}$ is a collection of infinite subsets of $\mathbb{N}$ whose distinct members have finite intersection. Every almost-disjoint family $\mathcal{S}$ on $\mathbb{N}$ is contained in an almost-disjoint family $\mathcal{A}$ on $\mathbb{N}$ that is maximal in the sense that every infinite subset of $\mathbb{N}$ has infinite intersection with some member of $\mathcal{A}$.

## Proof

Order the collection of all almost-disjoint families on $\mathbb{N}$ by inclusion; this collection contains $\mathcal{S}$. The union $\bigcup \mathcal{C}$ of any nonempty chain $\mathcal{C}$ of almost-disjoint families is again an almost-disjoint family: each member belongs to some family in $\mathcal{C}$ and is therefore infinite, and any two distinct members lie together in a single family in $\mathcal{C}$ (since $\mathcal{C}$ is linearly ordered by inclusion), so their intersection is finite.

By Zorn's lemma, there is an inclusion-maximal almost-disjoint family $\mathcal{A}$ containing $\mathcal{S}$. Let $B \subseteq \mathbb{N}$ be infinite. If $A \cap B$ were finite for every $A \in \mathcal{A}$, then $\mathcal{A} \cup \{B\}$ would be an almost-disjoint family containing $\mathcal{A}$. Maximality of $\mathcal{A}$ would then force $B \in \mathcal{A}$, contradicting the finiteness of $B \cap B = B$. Hence $A \cap B$ is infinite for some $A \in \mathcal{A}$. $\blacksquare$
