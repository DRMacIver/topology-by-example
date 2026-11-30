---
name: A refinement of the real line with an open set that is dense and codense is not σ-compact and has only constant paths
kind: general
status: lean
lean: TopologyByExample.not_sigmaCompactSpace_and_totallyPathDisconnectedSpace
concerns:
  properties: [sigma-compact, totally-path-disconnected]
references:
  - {source: steen-seebach-2e, locator: "Examples 66–69, items 6–8 and 10, pp. 89–90", note: "the argument, for the indiscrete and pointed extensions of the real line"}
---
## Statement

Let $X$ be a space, $f : X \to \mathbb{R}$ a continuous bijection onto the real line, and
$D \subseteq X$ an open set such that $f(D)$ and $f(X \setminus D)$ are both dense in
$\mathbb{R}$. Then $X$ is not [σ-compact](../properties/sigma-compact.md), and $X$ is
[totally path disconnected](../properties/totally-path-disconnected.md).

## Proof

We first show that *for every compact set $K \subseteq X$, the set $f(K)$ has empty interior in
$\mathbb{R}$.* The set $K \setminus D$ is closed in $K$, since $D$ is open, so it is compact, and
its image $f(K \setminus D)$ is a compact, hence closed, subset of $\mathbb{R}$. Suppose that
$V = \operatorname{int} f(K)$ is nonempty. Every point of $V \cap f(X \setminus D)$ is $f(a)$ for
some $a \notin D$ and is $f(b)$ for some $b \in K$; as $f$ is injective, $a = b$, so the point lies
in $f(K \setminus D)$. Since $f(X \setminus D)$ is dense and $V$ is open, $V$ lies in the closure
of $V \cap f(X \setminus D)$, hence in the closed set $f(K \setminus D)$. But $V$ is a nonempty
open set and $f(D)$ is dense, so $V$ contains a point $f(d)$ with $d \in D$. Then
$f(d) = f(c)$ for some $c \in K \setminus D$, and $d = c$ by injectivity, which is impossible since
$d \in D$ and $c \notin D$.

*Not σ-compact.* Suppose that $X = \bigcup_n K_n$ with each $K_n$ compact. Since $f$ is
surjective, $\mathbb{R} = \bigcup_n f(K_n)$, a countable union of closed sets (compact subsets of
$\mathbb{R}$ are closed), each with empty interior by the claim. This contradicts the Baire
category theorem for the complete metric space $\mathbb{R}$, by which one of them has nonempty
interior.

*Totally path disconnected.* Let $\gamma : [0, 1] \to X$ be a path from $x$ to $y$, and suppose
that $x \ne y$, so that $f(x) \ne f(y)$. The set $C = \gamma([0, 1])$ is compact. Its image
$f(C) = (f \circ \gamma)([0, 1])$ is connected, as $f \circ \gamma$ is continuous, so it is an
interval of $\mathbb{R}$ containing $f(x)$ and $f(y)$, and so it contains the open interval
between them, which is nonempty. This contradicts the claim. So $x = y$: only equal points are
joined by a path. $\blacksquare$
