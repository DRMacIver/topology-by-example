---
name: Five-letter surface bundle
construction: base
conditions:
  - condition: nonempty
    status: lean
    lean: TopologyByExample.FiveLetters.nontrivial
    lean_proof: "@Nontrivial.to_nonempty _ TopologyByExample.FiveLetters.nontrivial"
  - {condition: nontrivial, status: lean, lean: TopologyByExample.FiveLetters.nontrivial}
lean:
  type: TopologyByExample.FiveLetters.Space
  module: TopologyByExample.Spaces.FiveLetters.Witness
forms:
  subject: the five-letter surface bundle
---
## Definition

Use the [octagon of pages](../octagon-of-pages/index.md) $X$ and
its notation. Write $o$ for the initial vertex of the first graph
in the surface $F$ and $d$ for the corresponding point in the common
face of the double $D$. Project $X$ to $D$ by
$$
 P(x,y)=\text{the image of }y\text{ on forgetting the copy numbers in }B
 \qquad ((x,y)\in F\times B).
$$
On each cylinder and its final end retain just the $D$ coordinate.
These formulas agree on the seams, since forgetting copy numbers
undoes each $s_j$. The map $z\mapsto(o,s_{00}(z))$ is a section.
Use $x_0=(o,s_{00}(d))$ as basepoint.

*Five letters.* Let $L=\{0,1,2,3,4\}$. Compose permutations
right to left and put
$$
 e=(0\,2\,4),\qquad h=(0\,1)(2\,3),\qquad r=eh.
$$
Give $D$ the five-sheeted covering with
permutations around the core circles of $K_0,K_1$ respectively
$$
 (g_{00},g_{01},g_{02})=(1,h,e),\qquad
 (g_{10},g_{11},g_{12})=(h,1,r).
$$
More precisely, the graph and its three collars in $K_b$ lift to
five copies labelled by $s\in L$. Over core $i$ take
$(\mathbb R\times L)/((t+1,s)\sim(t,g_{bi}s))$, projecting by
$t\bmod 1$. Attach collar $i$ of copy $s$ at angle $x$ to
$[p_i^b x,s]$, using any real representative of $x$. Use the
induced covering on each page, gluing along the common face by
matching labels on the first graph. The
[monodromy calculation](results/monodromy.md) verifies these
attachments and specifies the matching on the rest of the face.

Let $U$ be the universal cover of $X$ in the model of homotopy
classes of paths from $x_0$ with endpoints fixed. Let $\Gamma$
be the group acting on $U$ by prepending based loops. For
$g\in\Gamma$, project its loop by $P$ and let $\rho(g)$ be the
inverse of the permutation of $L$ obtained by lifting the projected
loop from the five points over $d$. The inverse makes $\rho$
a homomorphism, since prepending a loop puts it first in the
order of traversal.

*The fibre and action.* For each three-element subset $A$ of $L$
take a copy $F_A$ of $F$, choosing a bijection between its three
indices and $A$. The product $Y=\prod_A F_A$ has ten factors.
A permutation $k$ of $L$ transports the factor $F_A$ to $F_{kA}$,
taking the edges in both graphs and the annuli to the ones with
the corresponding letters. Edge parameters and annulus heights
are unchanged. On each annulus carry the two semicircles to the
semicircles for the corresponding edges, keeping their edge
parameters. In angle coordinates this is $x\mapsto x$ or
$x\mapsto -x$. The maps agree at the ends of the annuli, and
successive relabellings compose according to the permutations.

The **five-letter surface bundle** is the orbit space
$$
 E=(U\times Y)/\Gamma,\qquad
 g\cdot(u,y)=(gu,\rho(g)y)
$$
with the quotient topology.

## Description

This [compact](compact.md), [path connected](path-connected.md)
[CW complex](cw-complex.md) is [aspherical](aspherical.md) and
[homogeneous](homogeneous.md), with
[Euclidean charts of dimension 26](locally-n-euclidean.md).
The monodromy makes [first homology vanish](trivial-first-homology.md)
and gives a [class of order two in second homology](results/second-torsion.md).
The [Euler characteristic is $-4096$](euler-characteristic-zero.md),
and a [free involution](homeomorphism-fixed-point-property.md)
covers the half-turn of $X$.
