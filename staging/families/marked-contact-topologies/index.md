---
name: 'Marked contact topologies of group actions'
parameters: 'a countable group $G$ acting transitively on a countable set $X$, such that some infinite subset of $X$ contains only finitely many fixed points of each nonidentity element'
conditions:
  - id: infinite-order
    statement: 'some element of $G$ has infinite order'
    lean: '(∃ g : G, ∀ n : ℕ, 0 < n → g ^ n ≠ 1)'
  - id: periodic
    statement: 'every element of $G$ has finite order'
    lean: '(∀ g : G, ∃ n : ℕ, 0 < n ∧ g ^ n = 1)'
  - id: doubly-transitive
    statement: '$G$ is transitive on ordered pairs of distinct points'
    lean: '(∀ x y u v : X, x ≠ y → u ≠ v → ∃ g : G, g • x = u ∧ g • y = v)'
  - id: not-doubly-transitive
    statement: '$G$ is not transitive on ordered pairs of distinct points'
    lean: '(∃ x y u v : X, x ≠ y ∧ u ≠ v ∧ ∀ g : G, g • x = u → g • y ≠ v)'
  - id: interchanging
    statement: 'any two points are interchanged by an element of $G$'
    lean: '(∀ x y : X, ∃ g : G, g • x = y ∧ g • y = x)'
  - id: not-interchanging
    statement: 'some two points are not interchanged by any element of $G$'
    lean: '(∃ x y : X, ∀ g : G, g • x = y → g • y ≠ x)'
  - id: fixing
    statement: 'every element of $G$ fixes a point'
    lean: '(∀ g : G, ∃ x : X, g • x = x)'
  - id: free
    statement: 'some element of $G$ moves every point'
    lean: '(∃ g : G, ∀ x : X, g • x ≠ x)'
lean:
  binders: '(G X : Type) [Group G] [MulAction G X] [TopologyByExample.ContactRigid.SparseAction G X]'
  space: 'TopologyByExample.ContactRigid.MarkedContact G X'
  module: TopologyByExample.Spaces.ContactRigid.MarkedSpace
forms:
  subject: 'a marked contact topology of a group action'
---
## Definition

Let $G$ be a countable group acting transitively on a countable set $X$.
Suppose some infinite set $D\subseteq X$ contains only finitely many fixed
points of each $g\ne1$. An action with these properties is called *sparse*. In
particular $X$ is infinite and $G$ acts faithfully.

Fix a colouring $c=(t,m):X\to\{0,1,2\}^2$ that is
[rich on $D$ and separating, with $c(x_0)=(0,0)$](../../theorems/rich-colourings.md)
for some $x_0\in X$. Give $X$ its
[coarse topology](../../theorems/rich-colouring-closures.md), with subbase
$$
\{x:t(gx)=i\}\qquad(g\in G,\ i\in\{0,1\}).
$$

*The sequence.* List the elements of $G$ without repetition as
$g_0,g_1,\dots$. For each $n$ with $g_n\ne1$ use richness to choose
$y_n\in X$ with

* $m(y_n)=0$ and $m(g_ny_n)=2$, and
* $t(g_ky_n)=t(g_kx_0)$ and $m(g_ky_n)=0$ for all $k<n$.

Let $S$ be the set of these points $y_n$.

*The ultrafilters.* Let $p$ be a
[marked ultrafilter](../../theorems/rich-colouring-marked-ultrafilter.md) at
$x_0$. It is free, converges to $x_0$ in the coarse topology, contains
$\{m=1\}$, and contains $\{x:m(gx)=0\}$ for each $g\ne1$. Let $F$ consist of
the images $g_*q$, where $g\in G$ and $q$ is either $p$ or any free
ultrafilter containing $S$.

The *marked contact topology* on $X$ is the
[refinement](../../theorems/ultrafilter-refinement-closures.md) of the coarse
topology by $F$. Its basic open sets are the intersections $V\cap L$, where
$V$ is open in the coarse topology and $L$ belongs to every member of $F$.
The topology depends on the choices made, which are fixed for each action.

## Description

The homeomorphisms are [exactly the elements of $G$](results/homeomorphisms.md).
So the action decides whether the space is
[strongly 2-homogeneous](values/strongly-two.md),
[bihomogeneous](values/bihomogeneous.md) or has the
[homeomorphism fixed point property](values/fixed-point.md), and whether its
homeomorphism group is [torsion](values/torsion.md).

Every such space is [Hausdorff](values/hausdorff.md),
[connected](values/connected.md), [infinite](values/infinite.md) and
[homogeneous](values/homogeneous.md), with a
[countable homeomorphism group](values/countable-group.md). This group is
[discrete in the compact-open topology](values/compact-open.md), since the
points $y_n$ together with $x_0$ form a compact set that detects every
nonidentity element. The
[escaping contact topologies](../escaping-contact-topologies/index.md) realise
actions that escape, with discontinuous inversion.
