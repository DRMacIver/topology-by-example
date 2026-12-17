---
name: The fuzzy Franklin compactum
aliases: []
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: TopologyByExample.FuzzyFranklin.Space
  module: TopologyByExample.Spaces.FuzzyFranklin
forms:
  subject: the fuzzy Franklin compactum
---
## Definition

Let $\mathcal{A}$ be the maximal almost disjoint (MAD) family of infinite subsets of $\mathbb{N}$
used in the [Franklin compactum](../franklin-compact/index.md). For every finitely supported
nonnegative function $f : \mathbb{N} \to [0, 1]$ with $\sum_{n \in \mathbb{N}} f(n) \le 1$, define
a point $\Phi(f) \in [0, 1]^{\mathbb{N} \sqcup \mathcal{A}}$ by
$$
\Phi(f)(n) = f(n) \quad (n \in \mathbb{N}), \qquad
\Phi(f)(A) = \sum_{n \in A} f(n) \quad (A \in \mathcal{A}).
$$
The **fuzzy Franklin compactum** $X$ is the closure of $\{\Phi(f)\}$ in the product cube
$[0, 1]^{\mathbb{N} \sqcup \mathcal{A}}$.

## Description

As a closed convex subset of $[0, 1]^{\mathbb{N} \sqcup \mathcal{A}}$, $X$ is
[compact](compact.md), [Hausdorff](t2.md), [arc connected](arc-connected.md), and
[locally arc connected](locally-arc-connected.md). The rational-valued finitely supported functions
in the simplex form a countable dense subset, so $X$ is [separable](separable.md). Every point
$x \in X$ satisfies $\sum_{n \in \mathbb{N}} x(n) + \sum_{A \in \mathcal{A}} e(x, A) \le 1$, where
the excess $e(x, A) = x(A) - \sum_{n \in A} x(n) \ge 0$ is strictly positive on at most countably
many $A \in \mathcal{A}$; this implies that $X$ has [cardinality continuum](cardinality-c.md), is
[sequentially compact](sequentially-compact.md), and is [sequential](sequential.md). On the other
hand, the indicator points of singletons and of members of $\mathcal{A}$ together with the zero
point form a closed copy of the [Franklin compactum](../franklin-compact/index.md) inside $X$, so
$X$ is [not Fréchet–Urysohn](frechet-urysohn.md) and
[not completely normal](completely-normal.md).
