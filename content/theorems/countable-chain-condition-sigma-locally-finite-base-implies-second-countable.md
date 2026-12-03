---
name: A σ-locally finite base in a space with the countable chain condition is countable
kind: implication
hypotheses: [countable-chain-condition, sigma-locally-finite-base]
conclusion: second-countable
status: lean
lean: TopologyByExample.secondCountableTopology_of_sigmaLocallyFiniteBase_of_ccc
---
## Statement

A space that satisfies the [countable chain condition](../properties/countable-chain-condition.md)
and has a [σ-locally finite base](../properties/sigma-locally-finite-base.md) is
[second countable](../properties/second-countable.md).

## Proof

Let $X$ be such a space, and write its base as $\bigcup_{n \in \mathbb{N}} \mathcal{B}_n$, where each $\mathcal{B}_n$ is locally finite. Discarding $\emptyset$ from every $\mathcal{B}_n$ leaves a base of nonempty open sets (since $\emptyset$ is the empty union of basic sets).

Fix $n \in \mathbb{N}$. By local finiteness of $\mathcal{B}_n$, every point of $X$ has an open neighbourhood meeting only finitely many members of $\mathcal{B}_n$; hence every nonempty open subset of $X$ contains a nonempty open subset with this property. Consider the collection of all pairwise disjoint families of nonempty open sets, each meeting only finitely many members of $\mathcal{B}_n$, ordered by inclusion. The union of any chain of such families is again such a family, so Zorn's lemma provides a maximal family $\mathcal{U}_n$.

The union $\bigcup \mathcal{U}_n$ is dense in $X$: any nonempty open set disjoint from $\bigcup \mathcal{U}_n$ would contain a nonempty open subset meeting only finitely many members of $\mathcal{B}_n$, which could be adjoined to $\mathcal{U}_n$, contradicting maximality. By the countable chain condition, $\mathcal{U}_n$ is countable. Every $B \in \mathcal{B}_n$ is nonempty and open, so it meets $\bigcup \mathcal{U}_n$ and hence meets some $U \in \mathcal{U}_n$. Because each $U \in \mathcal{U}_n$ meets only finitely many members of $\mathcal{B}_n$, the family $\mathcal{B}_n$ is countable. Thus $\bigcup_{n \in \mathbb{N}} \mathcal{B}_n$ is a countable base for $X$. $\blacksquare$

In particular, a separable space with a σ-locally finite base is second countable,
since [separability implies the countable chain condition](separable-implies-countable-chain-condition.md).
