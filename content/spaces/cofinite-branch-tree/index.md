---
name: Tree of cofinite branches
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.CofiniteBranchTree.Space
  module: TopologyByExample.Spaces.CofiniteBranchTree
forms:
  subject: the tree of cofinite branches
---
## Definition

Take the finite words in pairs of natural numbers, including the
empty word. The children of $x$ are the words $(n,j)x$ formed
by adding one letter on the left. For each $n$ write
$$
R(x,n)=\{x\}\cup\{(n,j)x:j\in\mathbb N\},
\qquad
B(x,n)=\{w(n,j)x:j\in\mathbb N,\ w\text{ a finite word}\}.
$$
Call $R(x,n)$ a row and $B(x,n)$ a branch.

A set $U$ is open if it satisfies both conditions below.

- In each row that it meets, $U$ contains all but finitely many points.
- For each $x\in U$, the set $U$ contains $B(x,n)$ for all sufficiently large $n$.

Each condition passes to arbitrary unions and finite intersections.

Every branch $B(x,n)$ is open. A row meeting it has all its children
in it, and all descendants of any point in the branch stay in it.
Also $B(x,n)\cup\{x\}$ is closed. Indeed a row meeting the complement
can lose at most the point $x$. At any vertex in the complement,
a branch meeting $B(x,n)\cup\{x\}$ must pass through $x$, so at
most one branch there is lost.

## Description

This [countable](countable.md) [$T_1$](t1.md) space is
[quasi-regular](quasi-regular.md), and
[every point is a cut point](cut-point-space.md).
