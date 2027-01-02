---
name: 'Escaping contact topologies of group actions'
parameters: 'a countable group $G$ with a transitive action on a countable set $X$ that escapes at some point, such that some infinite subset of $X$ contains only finitely many fixed points of each nonidentity element'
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
  binders: '(G X : Type) [Group G] [MulAction G X] [TopologyByExample.ContactRigid.EscapingAction G X]'
  space: 'TopologyByExample.ContactRigid.EscapingContact G X'
  module: TopologyByExample.Spaces.ContactRigid.EscapingSpace
forms:
  subject: 'an escaping contact topology of a group action'
---
## Definition

Let $G$ be a countable group acting transitively on a countable set $X$.
Suppose some infinite set $D\subseteq X$ contains only finitely many fixed
points of each $g\ne1$. An action with these properties is called *sparse*.
Suppose also that the action
[escapes](../../theorems/escaping-colour-sequence.md) at some point
$z\in X$. This means that for all finite sets $A\subseteq G$ and
$E,S\subseteq X$ there is $g\in G$ such that

* $g^{-1}z\notin S$,
* $agx\notin S$ and $agx\ne g^{-1}z$ for all $a\in A$ and $x\in E$, and
* if $agx=bgy$ with $a,b\in A$ and $x,y\in E$, then $ax=by$.

In particular $X$ is infinite and $G$ acts faithfully.

Fix a colouring $c=(t,m):X\to\{0,1,2\}^2$ and a sequence $(u_n)$ in $G$ as in
the [theorem on escaping actions](../../theorems/escaping-colour-sequence.md).
So $c$ is rich on $D$ and separating, and $c(z)=(0,0)$. Give $X$ the
[coarse topology](../../theorems/rich-colouring-closures.md), with subbase
$$
\{x:t(gx)=i\}\qquad(g\in G,\ i\in\{0,1\}).
$$
The sequence has the following properties.

* $c(u_n^{-1}z)=(2,2)$ for all $n$.
* For each $x$ the sequence $(u_nx)$ is injective from some index on and
  converges to $x$ in the coarse topology.
* For all $a\in G$ and $x\in X$ we have $m(au_nx)=0$ for all large $n$.

Let $p$ be a
[marked ultrafilter](../../theorems/rich-colouring-marked-ultrafilter.md) at
$z$. It is free, converges to $z$ in the coarse topology, contains
$\{m=1\}$, and contains $\{x:m(gx)=0\}$ for each $g\ne1$. Let $q$ be a free
ultrafilter on $\mathbb N$ such that, for every $f:\mathbb N\to X$ injective
from some index on, the image $f_*q$ is free and is
[not an image of $p$ under any map $X\to X$](../../theorems/ultrafilter-independent-of-pushforwards.md).
Let $F$ consist of the ultrafilters $g_*p$ for $g\in G$, and the images
$q_{a,x}$ of $q$ under $n\mapsto au_nx$ for $a\in G$ and $x\in X$.

The *escaping contact topology* on $X$ is the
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
[connected](values/connected.md) and
[homogeneous](values/homogeneous.md), with a
[countable homeomorphism group](values/countable-group.md). Its
[compact subsets are finite](values/anticompact.md). Along $q$ the
homeomorphisms $u_n$ tend to the identity in the compact-open topology while
their inverses do not, so the homeomorphism group is
[not a topological group](values/compact-open.md) in this topology. For the
[affine group of a field](results/affine-composition.md) and for the
[projective group of a line](results/projective-composition.md) composition is
discontinuous as well, since otherwise addition on the field would be
continuous. The
[marked contact topologies](../marked-contact-topologies/index.md) realise
sparse actions with a discrete homeomorphism group instead.
