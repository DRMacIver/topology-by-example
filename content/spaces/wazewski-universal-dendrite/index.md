---
name: Ważewski's universal dendrite
aliases: [universal dendrite, '$D_\omega$']
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.UniversalDendriteConstruction.Space
  module: TopologyByExample.Spaces.UniversalDendriteProperties
references:
  - {source: nadler-continuum-theory, locator: "10.37, pp. 181–185; characterization on p. 185"}
forms:
  subject: the universal dendrite
---
## Definition

A *dendrite* is a nonempty compact connected metrizable locally connected
space containing no simple closed curve. A *branch point* of a dendrite is
a point whose removal leaves more than two connected components.

Put $I=[0,1]$ and choose a sequence $q:\mathbb N\to I$ whose range is
exactly $\mathbb Q\cap I$. To schedule the attachments, use the bijection
$$\pi(a,b)=
\begin{cases}b^2+a,&a<b,\\a^2+a+b,&b\le a\end{cases}$$
from $\mathbb N^2$ to $\mathbb N$.
Start with $X_0=I$ and $q_0=q$. At stage $n$, write
$n=\pi(k,\pi(i,j))$ and set $p_n=q_n(2^{n-k}i)$; the pairing guarantees
$k\le n$. Attach an interval at this point by setting
$$X_{n+1}=\{(x,t)\in X_n\times I:t=0\text{ or }x=p_n\},$$
with its product subspace topology. Retain and enlarge the port sequence by
$$q_{n+1}(2r)=(q_n(r),0),\qquad
q_{n+1}(2r+1)=(p_n,q(r)).$$
Let $f_n:X_{n+1}\to X_n$ be the first-coordinate projection.

The *universal dendrite* is the inverse limit
$$D_\omega=\{(x_n)\in\prod_{n\ge0}X_n:
 f_n(x_{n+1})=x_n\text{ for every }n\},$$
with the product subspace topology. The inclusion $x\mapsto(x,0)$ at each
step gives a retained copy $\iota_n:X_n\to D_\omega$.
Write
$$P=\bigcup_{n\ge0}\{\iota_n(q_n(i)):i\in\mathbb N\}.$$
Every port is used for another attachment at arbitrarily late stages.

## Description

The space is a nondegenerate [dendrite](results/dendrite.md).
It contains an [embedded copy of every dendrite](results/universal.md)
and has a [closed embedding in the plane](results/planar.md).
Its branch points are [exactly the points of $P$](results/branch-points.md).
They form a countable set meeting
[every nondegenerate subcontinuum](results/branch-points-continuumwise-dense.md).
Every branch point has
[countably infinite neighbourhood-boundary order](results/branch-point-order.md).

The space is [arc connected](arc-connected.md) and
[locally arc connected](locally-arc-connected.md), and it is
[not biconnected](biconnected.md).
