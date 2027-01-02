---
name: Coherent ordered line
aliases: []
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: "TopologyByExample.CoherentContinuum"
  module: TopologyByExample.Spaces.CoherentLine.Space
forms:
  subject: the coherent ordered line
---
## Definition

*A coherent sequence.* There are functions $e_\delta:\delta\to\mathbb N$, for $\delta<\omega_1$, such that

- each $e_\delta$ takes every value only finitely often;
- for $\mu<\delta$ there are only finitely many $\xi<\mu$ with $e_\mu(\xi)\ne e_\delta(\xi)$.

To construct them, choose for each $\delta$ with $0<\delta<\omega_1$ a surjection $s_\delta:\mathbb N\to\delta$. For $\xi<\delta$ let $j$ be the least
number with $\xi\le s_\delta(j)$ and $\nu=s_\delta(j)$. By recursion on $\delta$ define $e_\delta(\xi)=\max(j,e_\nu(\xi))$ if $\xi<\nu$, and
$e_\delta(\xi)=j$ if $\xi=\nu$.

We verify the two properties by induction on $\delta$. If $e_\delta(\xi)\le n$, then $j\le n$, and $\xi=s_\delta(j)$ or
$e_{s_\delta(j)}(\xi)\le n$. This leaves only finitely many $\xi$. Now let $\mu<\delta$, and choose $k$ with $s_\delta(k)=\mu$. For $\xi<\mu$
the number $j$ is at most $k$. So it suffices to consider the finitely many $j\le k$ separately. Let $\nu=s_\delta(j)$. Apart from $\xi=\nu$, the places with this
number $j$ satisfy $\xi<\min(\mu,\nu)$. For them $e_\delta(\xi)=\max(j,e_\nu(\xi))$, which differs from $e_\nu(\xi)$ only finitely often, as
$e_\nu$ is finite-to-one. And $e_\nu$ and $e_\mu$ differ only finitely often below $\min(\mu,\nu)$ by the induction hypothesis.

*Nodes.* Fix such a sequence. A *node of level $\delta$* is a function $t:\omega_1\to\mathbb Q$ that differs from $e_\delta$ at only finitely many
$\xi<\delta$ and vanishes at all $\xi\ge\delta$. A function can be a node of several levels. We say that it has level at least $\delta$ if it is a node of some level $\eta\ge\delta$.
Let $N_\delta$ be the set of nodes of level $\delta$, and let $B$ be the set of the nodes of all levels,
ordered lexicographically: $a<b$ if $a(\xi)<b(\xi)$ for the least $\xi$ with $a(\xi)\ne b(\xi)$. For $a\in B$ let $a|\delta$ be the function that
agrees with $a$ below $\delta$ and vanishes from $\delta$ on. By coherence, if $a$ has level at least $\delta$, then $a|\delta\in N_\delta$.

Changing one value of a node at a place $\xi<\delta$ gives a node of the same level $\delta$. Changing the value of a node of level
$\delta$ at $\delta$ gives a node of level $\delta+1$.

*The orders.* Each $N_\delta$ is countable, since its members arise from one function by changing finitely many values, at places below $\delta$.
The ordered sets $B$ and $N_\delta$ for $\delta>0$ have no end points, since the value of a node at $0$ can be increased and decreased. They are
densely ordered. Indeed, let $a<b$ be nodes and $i$ the least place where they differ. One of them is a node of a level greater than $i$, since
otherwise $a(i)=b(i)=0$. Changing its value at $i$ to a rational number strictly between $a(i)$ and $b(i)$ gives a node strictly between $a$ and
$b$. If $a,b\in N_\delta$, then $i<\delta$, and the new node belongs to $N_\delta$.

*The space.* A *cut* is a nonempty proper lower set $p\subseteq B$ without a greatest element. Let $X$ be the set of cuts, ordered by inclusion,
with the order topology.

## Description

The space is [linearly orderable](linearly-orderable.md), [connected](connected.md) and
[strongly locally homogeneous](strongly-locally-homogeneous.md), so
[it is homogeneous](../../theorems/open-orbits-connected-implies-homogeneous.md), as strongly locally homogeneous spaces
[have open homeomorphism orbits](../../theorems/slh-implies-open-orbits.md). It behaves in this respect like the real
line, but [no homeomorphism exchanges two points](bihomogeneous.md): all homeomorphisms are increasing. Since
[strongly 2-homogeneous spaces are bihomogeneous](../../theorems/strongly-2-homogeneous-implies-bihomogeneous.md), the space is
not strongly 2-homogeneous. There is [a homeomorphism without fixed points](homeomorphism-fixed-point-property.md).

The automorphisms of the countable order $N_\delta$ give many increasing homeomorphisms, by acting on initial segments of nodes. A
decreasing homeomorphism would have to reverse the order at uncountably many levels at once, which the coherence of the nodes
prevents.
