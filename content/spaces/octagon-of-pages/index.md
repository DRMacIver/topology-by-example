---
name: Octagon of pages
construction: base
conditions:
  - condition: nonempty
    status: lean
    lean: TopologyByExample.CWOctagon.Octagon.nontrivial
    lean_proof: "@Nontrivial.to_nonempty _ TopologyByExample.CWOctagon.Octagon.nontrivial"
  - {condition: nontrivial, status: lean, lean: TopologyByExample.CWOctagon.Octagon.nontrivial}
lean:
  type: TopologyByExample.CWOctagon.Octagon
  module: TopologyByExample.Spaces.Octagon.Witness
forms:
  subject: the octagon of pages
---
## Definition

Let $I=[0,1]$ and $T=\mathbb R/\mathbb Z$, with angles measured
in turns. Use the quotient topology for all identifications below.
For maps $f\colon A\to U$ and $g\colon A\to V$, their *double mapping
cylinder* consists of $U$, $I\times A$ and $V$, with $(0,x)$ identified
with $f(x)$ and $(1,x)$ with $g(x)$.

*The surface.* Let $\Theta$ be two vertices joined by three edges
labelled $0,1,2$, each parametrised from the first vertex to the
second. Indices on these edges are taken modulo three. For each $i$,
the circuit $\gamma_i\colon T\to\Theta$ traverses edge $i+1$
forwards on the first half-turn and edge $i+2$ backwards on the
second, both at constant speed. Write $\gamma$ for the resulting
map from three disjoint copies of $T$.

Let $F$ be the double mapping cylinder of $\gamma$ and $\gamma$.
Thus two copies of $\Theta$ are joined by three annuli, with coordinates
$(i,t,x)$ for $t\in I$ and $x\in T$. Let $\tau$ exchange the graphs,
taking edge $i$ to edge $-i$ with reversed parameter. On the annuli put
$$
\tau(i,t,x)=(-i,1-t,x+\tfrac12).
$$
Indeed a half-turn exchanges the two semicircles and reverses the
edge parameter after reflection of the labels. These formulas agree
at the ends and give an involution.

*Two types of page.* Put
$$
p^0=(3,4,3),\qquad p^1=(4,5,5),\qquad q=(-1,1,-1).
$$
For $b=0,1$ let $K_b$ be the double mapping cylinder of $\gamma$
and the map $(i,x)\mapsto(i,p_i^b x)$ to three *core circles*.
Write $[i,s,x]_b$ for a point on the cylinder from the graph to
core $i$, at distance parameter $s\in I$ from the graph.

The map $a_b\colon F\to K_b$ identifies both copies of the graph
with the graph in $K_b$. For $u\in I$, its values on the annuli are
$$
\begin{aligned}
a_b(i,u/3,x)&=[i,u,x]_b,\\
a_b(i,(1+u)/3,x)&=\text{the point }p_i^b x+q_i u\text{ of core }i,\\
a_b(i,1-u/3,x)&=[i,u,x]_b.
\end{aligned}
$$
The formulas agree where the thirds meet since $q_i$ is an integer.
The *page* $W_b$ is the double mapping cylinder of the identity of $F$
and $a_b$. Call the copy of $F$ at the initial end its *face*.

*The octagon.* Use labels $j=(b,c)$ with $b,c\in\{0,1\}$. Addition
in these labels is modulo two. The *book* $B$ consists of four pages
$R_{bc}=W_b$ with all their faces identified by the identity.
Let $D$ consist of one page of each type joined in the same way.
For $j=(b,c)$ the inclusion $s_j\colon D\to B$ uses the two pages
$R_{0c}$ and $R_{1,b+c}$.

Start with $F\times B$. For every $j=(b,c)$ join this space to
$K_b\times D$ by a cylinder on $F\times D$ using the two maps
$$
(x,z)\longmapsto(x,s_j(z)),\qquad
(x,z)\longmapsto(a_b(\tau^c x),z)
$$
at its initial and final ends respectively. The resulting quotient
is the **octagon of pages** $X$.

## Description

The eight products of a left and a right page meet cyclically
around $F\times F$. This [compact](compact.md),
[path connected](path-connected.md) [CW-complex](cw-complex.md)
has [six-dimensional Euclidean charts](locally-n-euclidean.md)
and is [homogeneous](homogeneous.md).
It is [aspherical](aspherical.md) with
[vanishing first integral homology](trivial-first-homology.md)
and [torsion-free homology](torsion-free-homology.md) in all degrees.
Its [Euler characteristic is $-4$](euler-characteristic-zero.md).
A [half-turn of the octagon](homeomorphism-fixed-point-property.md)
moves every point.
