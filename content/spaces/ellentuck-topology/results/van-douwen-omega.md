---
name: Countable metacompactness and van Douwen's space
status: lean
lean: TopologyByExample.VanDouwenOmega.countablyMetacompactSpace_iff
references:
  - {source: daniels-1982, locator: 'pp. 208–210', note: 'The description of van Douwen’s $\Omega$ on the full powerset of the natural numbers.'}
---
## Statement

The Ellentuck space is [countably metacompact](../../../properties/countably-metacompact.md) if and only if van Douwen's space $\Omega$ is countably metacompact. Here $\Omega$ consists of all subsets of $\mathbb{N}$, with basic neighbourhoods at each $A \subseteq \mathbb{N}$ given by
$$
U(A, F) = \{B \subseteq \mathbb{N} : A \subseteq B \subseteq \mathbb{N} \setminus F\},
\qquad F \subseteq \mathbb{N} \setminus A \text{ finite}.
$$

## Proof

We embed each space as a closed subspace of the other.

*The Ellentuck space embeds as a closed subspace of $\Omega$.* Send each infinite set $X \subseteq \mathbb{N}$ to its complement $c(X) = \mathbb{N} \setminus X \in \Omega$. The map $c$ is injective. For any infinite $X \subseteq \mathbb{N}$ and finite $s \subseteq X$, we have $c(B) \in U(\mathbb{N} \setminus X, s)$ if and only if $\mathbb{N} \setminus X \subseteq \mathbb{N} \setminus B \subseteq \mathbb{N} \setminus s$, which is equivalent to $s \subseteq B \subseteq X$; thus $c^{-1}(U(\mathbb{N} \setminus X, s)) = [s, X]$, so $c$ is an embedding. Its image consists of all subsets of $\mathbb{N}$ with infinite complement. This image is closed in $\Omega$: if $A \subseteq \mathbb{N}$ is cofinite, then every $B \in U(A, \emptyset)$ satisfies $A \subseteq B$ and is therefore also cofinite.

*$\Omega$ embeds as a closed subspace of the Ellentuck space.* Let $E$ be the set of even natural numbers and define $e$ on $\Omega$ by
$$
e(A) = E \cup \{2n + 1 : n \notin A\}.
$$
Every $e(A)$ contains $E$ and is therefore infinite, and $e$ is injective because $n \in A$ if and only if $2n + 1 \notin e(A)$. The image of $e$ consists of all infinite subsets of $\mathbb{N}$ containing $E$, which is closed in the Ellentuck space: any infinite set $B$ omitting an even number has neighbourhood $[\emptyset, B]$ disjoint from the image.

For any $A \in \Omega$ and finite $s \subseteq e(A)$, we have $e(B) \in [s, e(A)]$ if and only if $s \subseteq e(B) \subseteq e(A)$, which holds if and only if $A \subseteq B$ and $n \notin B$ whenever $2n + 1 \in s$; thus $e^{-1}([s, e(A)]) = U(A, \{n \in \mathbb{N} : 2n + 1 \in s\})$. Every finite $F \subseteq \mathbb{N} \setminus A$ arises in this way by taking $s = \{2n + 1 : n \in F\}$, so $e$ is an embedding.

Since [countable metacompactness passes to closed subspaces](../../../theorems/closed-subspace-countably-metacompact.md), each closed embedding gives one implication. $\blacksquare$
