---
name: Tagged level compactum
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.TaggedLevels.Compactum
  module: TopologyByExample.Spaces.TransversalLevels
forms:
  subject: the tagged level compactum
---
## Definition

Take $\mathbb N$, one point $p_f$ for each $f$ in the family $S$ below,
and one more point $\infty$. Use the same codes and family as for
the [tagged level space](../tagged-level-space/index.md). The codes are
distinct positive integers for triples $(r,s,k)$ with $r\in\{1,2\}$,
$s$ a finite binary word and $k\in\mathbb N$, leaving infinitely many
unused. The family $S$ consists of strictly increasing functions
$\mathbb N\to\mathbb N$ and has size
[$\mathfrak b$](../../theorems/bounding-dominating-splitting-numbers.md).
It is [unbounded and admits eventually different selections](../../theorems/unbounded-family-different-selections.md).

Adjoin all eventually zero binary sequences to the characteristic
functions of the sets $f[\mathbb N]$ with $f\in S$. The resulting
set $T$ has size $\mathfrak b$, since each range determines the
increasing enumeration and there are only countably many added sequences.
Use the same bijection $e:S\to T$ as for the tagged level space. Write
$w_f(n)$ for the first $n$ bits of $e(f)$ and put
$$
C_f=\{(1,w_f(n),f(n))\mid n\in\mathbb N\}
\cup\{(2,w_f(n),k)\mid n\in\mathbb N,\ 0\le k\le f(n)\}.
$$
Distinct labels $e(f)$ have only finitely many common prefixes. Each $C_f$ is
infinite and contributes only finitely many points at each length.
Thus distinct traces have finite intersection.

Form the [Ψ-space](../../families/psi-spaces/index.md) $Y$ of these
traces. Every natural number is isolated, including $0$. Basic
neighbourhoods of the *tip* $p_f$ consist of $p_f$ and all but finitely
many points of $C_f$. Take the
[one-point compactification](../../operators/one-point-compactification.md)
$X=Y\cup\{\infty\}$, with complements of compact closed subsets of $Y$
as basic neighbourhoods of $\infty$.

## Description

This [separable](separable.md) [compact](compact.md)
[Hausdorff](t2.md) space is [strongly Fréchet–Urysohn](strongly-frechet-urysohn.md).
It satisfies [$\alpha_3$ and the partial transversal dichotomy](alpha-3.md)
and [fails $\alpha_2$](alpha-2.md).
The [full transversal dichotomy fails precisely at $\infty$](results/derivatives.md),
the only point of the second derivative.
Including the eventually zero labels ensures that $Y$ fails normality,
so $X$ is [not completely normal](completely-normal.md).

The subspace consisting of $\infty$ and the positive integers is the
[tagged level space](../tagged-level-space/results/embedding.md).
The [compactum](results/character.md) and that
[subspace](../tagged-level-space/results/character.md) both have
character and weight $\mathfrak b$.
