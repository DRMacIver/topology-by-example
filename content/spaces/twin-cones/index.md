---
name: Two cones on a disk of approach directions
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: TopologyByExample.TwinCone.Space
  module: TopologyByExample.Spaces.TwinCone
forms:
  subject: the two cones on a disk of approach directions
---
## Definition

Let $D$ be the closed unit disk in $\mathbb C$, let $S^1$ be its
boundary and put $L=\{p:0<|p|<1\}$. Replace every point $p\in L$
by a circle recording directions of approach. More precisely, take
the subspace
$$
F=\{(z,u)\in D\times(S^1)^L:
       |z-p|u(p)=z-p\text{ for all }p\in L\}.
$$
Write $\pi(z,u)=z$. Each direction $u(p)$ is determined by $z$
unless $z=p$, when it is arbitrary. Thus the fibre at each point of
$L$ is a circle. The remaining fibres are singletons. Write $o$ for
the point over zero.

In $F$ a neighbourhood base at an unsplit point consists of inverse
images of relative open disks about its projection. Over $p\in L$ use
the sectors given by $|z-p|<\epsilon$ and $u(p)\in A$ for open arcs
$A$ about the chosen direction. These suffice since a basic open set
restricts only finitely many directions, and each direction other
than the one at the projection varies continuously with $z$ nearby.

Form the cone $K$ by collapsing $F\times\{0\}$ in $F\times[0,1]$
to a single tip $v$. Write $q$ for the quotient map and let
$b=q(o,1)$. Join two copies of $K$ at $b$ by taking
$$
X=(K\times\{b\})\cup(\{b\}\times K)\subseteq K\times K.
$$
The two central segments are the copies of $\{q(o,t):0\le t\le1\}$.

## Description

The space is [compact](compact.md), [Hausdorff](t2.md),
[first countable](first-countable.md) and [locally connected](locally-connected.md).
No path in $F$ starting at $o$ can leave $o$. Within a cone this
forces a path from the central segment to any point off it to
pass through the tip. Every [map from a sphere contracts](weakly-contractible.md),
yet [no neighbourhood of the meeting point contracts in $X$](semilocally-contractible.md).
