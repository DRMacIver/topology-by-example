---
name: A separable space with a closed discrete subspace of size continuum is not countably paracompact
kind: general
status: lean
lean: IsClosed.not_countablyParacompactSpace_of_continuum_le_mk
concerns:
  properties: [countably-paracompact, separable]
references:
  - {source: engelking, locator: "Exercise 5.2.C(b), p. 320", note: "the statement, as an exercise credited to Fleissner, with a more general bound in terms of the density"}
---
## Statement

Let $X$ be a [separable](../properties/separable.md) space and let
$C \subseteq X$ be a closed set that is discrete as a subspace, with
$|C| \ge \mathfrak{c}$. Then $X$ is not
[countably paracompact](../properties/countably-paracompact.md).

## Proof

Suppose that $X$ is countably paracompact, and let $D$ be a countable dense
subset of $X$. Every subset of $C$ is closed in $X$: it is closed in $C$, since
$C$ is discrete, and $C$ is closed in $X$.

*Coding by traces.* For an open set $G \subseteq X$ we have
$\overline{G} = \overline{G \cap D}$: the inclusion $\supseteq$ is clear, and if
$x \in \overline{G}$ and $N$ is an open neighbourhood of $x$, then $N \cap G$ is
a nonempty open set, so it meets the dense set $D$. Let $\mathcal{P}$ be the set
of all subsets of $\mathbb{N} \times D$. For $A \in \mathcal{P}$ and
$n \in \mathbb{N}$ put $T_A(n) = \{y \in D : (n, y) \in A\}$, and for $z \in X$
let $\psi_A(z)$ be the least $n$ with $z \notin \overline{T_A(n)}$, or $0$ if
there is no such $n$. Since $\mathbb{N} \times D$ is countable,
$|\mathcal{P}| \le 2^{\aleph_0} = \mathfrak{c} \le |C|$, so there is an injection
$\iota : \mathcal{P} \to C$.

*A diagonal function.* Define $\varphi : C \to \mathbb{N}$ by
$\varphi(\iota(A)) = \psi_A(\iota(A))$ for $A \in \mathcal{P}$, and
$\varphi(z) = 0$ for $z$ not in the image of $\iota$; this is well defined since
$\iota$ is injective. Put $F_n = \{z \in C : \varphi(z) \ge n\}$. These sets are
closed in $X$, as subsets of $C$; they decrease; and their intersection is
empty, since $z \notin F_{\varphi(z) + 1}$. By the theorem on
[decreasing closed sets in a countably paracompact space](countably-paracompact-decreasing-closed-sets.md)
there are open sets $G_n \supseteq F_n$ with
$\bigcap_n \overline{G_n} = \emptyset$.

*The contradiction.* Let $A = \{(n, y) \in \mathbb{N} \times D : y \in G_n\}$.
Then $T_A(n) = G_n \cap D$, so $\overline{T_A(n)} = \overline{G_n}$ for every $n$.
Let $z = \iota(A)$. Since $\bigcap_n \overline{G_n} = \emptyset$, there is an $n$
with $z \notin \overline{G_n}$; let $k$ be the least one, so that
$\psi_A(z) = k$ and $\varphi(z) = k$. Then $z \in F_k \subseteq G_k \subseteq
\overline{G_k}$, contradicting the choice of $k$. $\blacksquare$

Under the same hypotheses $X$ is not normal either:
[a separable space with a closed discrete set of cardinality at least the continuum is not normal](jones-lemma.md).
