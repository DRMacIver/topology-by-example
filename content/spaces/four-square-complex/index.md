---
name: Four-square complex
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: TopologyByExample.CWFrame.positive_nonempty}
lean:
  type: TopologyByExample.CWFrame.Positive
  module: TopologyByExample.Spaces.CWFrameFixed
forms:
  subject: the four-square complex
---
## Definition

For a finite partially ordered set $B$, let $|B|$ be the space of functions
$t\colon B\to[0,1]$ with $\sum_{b\in B}t(b)=1$ whose positive coordinates
form a chain. Thus any two points of the support are comparable. Give $|B|$
the subspace topology from the cube $[0,1]^B$. This is the *order complex*
of $B$ with its geometric realisation. The four-square complex is $X=|P|$
for the following order $P$.

*Double cylinders.* Given order-preserving maps $f\colon C\to U$ and
$g\colon C\to V$, form $D(f,g)$ from disjoint copies of $U,V,C$. Keep
their internal orders. The only comparisons between copies are
$$
u<c \ \Longleftrightarrow\ u\le f(c),\qquad
v<c \ \Longleftrightarrow\ v\le g(c)
\quad (u\in U,\ v\in V,\ c\in C).
$$
These comparisons are transitive by monotonicity. Call $U,V$ the left
and right copies.

*The sphere maps.* Use orders $S,Y$ with the following layers, listed
from bottom to top. Points in the same layer are incomparable when
distinct, and every point of an earlier layer is below every point
of a later layer.
$$
\begin{aligned}
S&\qquad \{0,1\},\quad\{2,3\},\quad\{4,5\},\\
Y&\qquad \{0,1,2,3,4\},\quad\{5,6\},\quad\{7,8\}.
\end{aligned}
$$
Fix $o=5$ in $S$. For $0\le i\le 4$, let $E_i\colon S\to Y$ take
$0,1$ to $i,i+1$ modulo $5$ and send $x$ to $x+3$ on the upper two layers.

Let $A=D(o,o)$, where both maps send a singleton to $o$ in $S$.
For maps $f,g\colon S\to B$ agreeing at $o$, write $[f,g]\colon A\to B$
for the map acting by $f,g$ on the left and right copies and sending the
extra point to $f(o)=g(o)$. Form
$$
 Z=D\bigl([E_3,E_4],[\mathrm{id}_S,\mathrm{id}_S]\bigr).
$$
Keep the four maps $u_i\colon S\to Z$ given by $E_i$ followed by the
left inclusion, for $i=0,1,2,3$.

*Adjoining the four squares.* Order $S\times S$ coordinatewise. Let
$\alpha(x)=(x,o)$ and $\beta(x)=(o,x)$. Start with $B=Z$. For
$i=3,2,1,0$ in that order, replace $B$ by
$$
D\bigl([\alpha,\beta],[u_i,u_i]\bigr)
$$
and follow every $u_j$ by the right inclusion of the old $B$. The last
order is $P$. Write $\mu_i\colon S\times S\to P$ for the left inclusion
at step $i$ followed by all subsequent right inclusions. The order $A$
has $13$ points and $Z$ has $9+6+13=28$. Thus $P$ has
$28+4(36+13)=224$ points.

## Description

This [simply connected](simply-connected.md) [finite CW-complex](cw-complex.md)
has [Euler characteristic $8$](euler-characteristic-zero.md).
Its four copies of the product of two spheres give
[four classes in degree four](torsion-free-homology.md). Evaluating cup
squares on these classes restricts the action of every continuous self-map
on homology enough to [force a fixed point](fixed-point-property.md).
