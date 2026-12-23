---
name: Rigid line space with isolated sequences
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: "⟨TopologyByExample.Rows.tip true⟩"}
lean:
  type: TopologyByExample.RigidLineRows.Space
  module: TopologyByExample.Spaces.RigidLineRows
forms:
  subject: the rigid line space with isolated sequences
---
## Definition

Let $J$ be the [rigid space of countable lines](../rigid-line-space/index.md). It is an uncountable [Noetherian](../rigid-line-space/noetherian.md)
[T₁](../rigid-line-space/t1.md) space, and its proper closed subsets are countable. The underlying set is
$$
X=J\cup D\cup\{\infty_0,\infty_1\},\qquad D=J\times\mathbb N\times\{0,1\},
$$
where the three sets are disjoint. For $a\in J$ and $i\in\{0,1\}$ the set $\{(a,n,i):n\in\mathbb N\}$ is called the
*row of $a$ of index $i$*. A set $U\subseteq X$ is open if the following hold.

- The set $U\cap J$ is open in $J$.
- If $a\in U\cap J$, then $U$ contains all but finitely many points of each of the two rows of $a$.
- If $\infty_i\in U$, then $U$ contains all but finitely many of the rows of index $i$.

These sets are closed under finite intersections and arbitrary unions. The points of $D$ are isolated, and the subspace
topology of $J$ is the given one.

*Closed limits.* The following sets $T\subseteq D$ converge to a point $x$, in the sense that every open set containing
$x$ contains all but finitely many points of $T$, and $T\cup\{x\}$ is closed.

1. $T$ is an infinite subset of a row of $a$, and $x=a$.
2. $T$ is an infinite set of points of index $i$ with at most one point in each row, and $x=\infty_i$.

Every infinite subset of $D$ contains a set of one of these two kinds. For if it meets every row in a finite set, then
for some $i$ it meets infinitely many rows of index $i$.

## Description

The space is [compact](compact.md), [coherent](coherent.md), [semiregular](semiregular.md),
[sequential](sequential.md) and [strongly Choquet](strongly-choquet.md). The set $J$ makes it
[not well-filtered](well-filtered.md) and [not KC](kc-space.md). It is [not core-compact](core-compact.md), and
[all its retracts are closed](closed-retracts.md).
