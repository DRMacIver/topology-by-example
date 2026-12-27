---
name: An obstruction to lifting maps of the spoked circle
kind: general
concerns:
  properties: [compact, metrizable, path-connected]
status: lean
lean: TopologyByExample.SpokedCircle.no_lift_of_surjective
---
## Statement

Write $I=[0,1]$, $J=[1/4,3/4]$ and $A=\mathbb R/\mathbb Z$, with
$[s]$ denoting the residue of $s$ in $A$. For $r\in J$ let
$E_r\colon I\to\mathbb R$ be linear on each third of $I$, with successive
values $0,r,r-1,0$ at $0,1/3,2/3,1$. Put

$$
D=\{(r,c)\in J\times\{0,1\}^{\mathbb Q} :
       \forall q\in\mathbb Q,\ c_q=1\ \Longrightarrow\ r=q\}.
$$

The *spoked circle* $X$ is the image of the map

$$
\Phi\colon D\times I\to A\times I^{\mathbb Q},\qquad
\Phi((r,c),t)=\bigl([E_r(t)],(c_qt)_{q\in\mathbb Q}\bigr)
$$

with the subspace topology. Write $\pi\colon X\to A$ for the first
projection. A *lift* of a map $h\colon X\to A$ is a continuous
$L\colon X\to\mathbb R$ such that $[L(x)]=h(x)$ for every $x\in X$.

For every continuous surjection $g\colon X\to X$, the map $\pi\circ g$
has no lift.

## Proof

Suppose that $L$ is such a lift. We show that the paths
$F_d(t)=L(\Phi(d,t))$ attain uncountably many different pairs of
extreme values on subintervals, then use the geometry of $X$ to rule
this out.

*The circle and the attached arcs.* All the paths $\Phi(d,\cdot)$ start
at $o=([0],0)$. An index $(r,c)$ with $c=0$ gives a path on the circle
$A\times\{0\}$, covering it during the middle third. For each
$q\in J\cap\mathbb Q$ there is just one index with $c_q=1$. Its path
is an arc whose $q$-coordinate equals $t$. Everywhere else in $X$ this
coordinate is zero. Thus at any point where the $q$-coordinate is
$m>0$, the first projection is $[E_q(m)]$.

*A closed set of heights.* Say that $r\in J$ is attained if on some
interval $[a,b]\subseteq I$ one of the paths $F_d$ has equal endpoint
values $k\in\mathbb Z$, maximum $k+r$ and minimum $k+r-1$.
These conditions are closed in the parameters
$(r,d,a,b,u,v)\in J\times D\times I^4$, where $u,v\in[a,b]$ are the
times of the maximum and minimum. Indeed $\Phi$ is continuous, since
the three linear formulas agree at the joins and the other coordinates
are continuous. The endpoint value $k=F_d(a)$ must belong to the closed
set $\mathbb Z$. Besides the equalities specifying the values at
$b,u,v$, the bounds require, for each fixed $t\in I$,

$$
t\le a\quad\text{or}\quad b\le t\quad\text{or}\quad
F_d(v)\le F_d(t)\le F_d(u).
$$

The set $D$ is compact, since its defining conditions are closed in a
compact product. Projecting the compact set of witnesses onto $J$ gives
a closed set of attained heights.

*Surjectivity forces every height.* Fix $q\in J\cap\mathbb Q$ for which
the $q$-coordinate of $g(o)$ is zero. This excludes at most one rational.
Choose $d,b$ so that $g(\Phi(d,b))$ is the tip of the arc labelled $q$.
The $q$-coordinate $m(t)$ of $g(\Phi(d,t))$ starts at zero and equals
one at $b$. Let $a$ be its last zero before $b$. On $(a,b]$ the
difference $F_d(t)-E_q(m(t))$ is integer-valued. By continuity it is a
single integer $k$ throughout $[a,b]$. Since $m$ takes every value in
$I$ there, the endpoint values of $F_d$ are both $k$ and its extremes
are $k+q$ and $k+q-1$. Thus $q$ is attained. These rationals are dense
in $J$, so every $r\in J$ is attained.

*Only countably many heights are possible.* For an attained $r$, the
times $u,v$ are interior to $[a,b]$ since $0<r<1$. Both corresponding
local extremal values have residue $[r]$. The paths $F_d$ with $c\ne0$
are countably many, and each has
[only countably many local extremal values](countable-local-extremal-values.md).

For the remaining paths put $G(s)=L(([s],0))$. Each is $G\circ E_w$
for some $w\in J$. If either $u$ or $v$ lies off the two turns of
$E_w$, the linear formula there has nonzero slope. Thus $G$ has a
local extremal value of residue $[r]$. Both times cannot be turns,
since $G(w)=G(w-1)$ and the two extreme values differ by one.
The function $G$ too has
[only countably many local extremal values](countable-local-extremal-values.md).
This allows only countably many residues $[r]$, whereas distinct
members of the uncountable interval $J$ have distinct residues.
$\blacksquare$
