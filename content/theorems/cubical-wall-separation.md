---
name: Separation by a cubical wall with an odd ray count
kind: general
concerns: {properties: [compact, connected]}
status: lean
lean: TopologyByExample.FixedPointIndex.Cubical.Sphere.separates
---
## Statement

Let $S\subseteq\mathbb R^3$ be a
[cubical wall of Euler characteristic two](cubical-wall-cuts.md).
Suppose $a\in\mathbb R^3$ has all coordinates irrational and
the ray $\{(a_1,a_2,t):t\ge a_3\}$ meets $S$ an odd number of
times. For all sufficiently large $t$, every connected subset
of $\mathbb R^3$ containing $a$ and $(a_1,a_2,t)$ meets $S$.

## Proof

Use the closed selected side $V$ near $S$ from the
[local wall models](cubical-wall-cuts.md). Its indicator $b$ is
locally constant off $S$ in a neighbourhood of $S$. Take an open
set $U$ containing $S$ with closure in this neighbourhood.
Extend $b$ by zero where it is undefined. For $x,y\in\mathbb R^3$
put $d(x,y)=b(x)+b(y)$ modulo two if $x\in U$, and put $d(x,y)=0$
otherwise. Each point has a ball on which
$$
d(x,y)+d(y,z)=d(x,z)
$$
for every triple of points. At the frontier of $U$ this holds
because $b$ is locally constant there.

Define $F(x)$ by summing $d$ along successive subdivision points
of the segment from zero to $x$, with each subsegment in such
a ball. A finite subdivision suffices by compactness, and the
sum is independent of subdivision by the displayed equation and
common refinement. For $y$ sufficiently close to $x$ the same
subdivision parameters work for the segment to $y$, with
corresponding subsegments in the same balls. Sum the equation
around the resulting quadrilaterals. The intermediate sides
cancel, giving $F(x)+F(y)=d(x,y)$.

Thus $F$ is locally constant off $S$, and near each wall point
it agrees with $b$ up to an additive constant. On the test ray
only the third axis can be active by rationality of the levels.
The ray starts off $S$ and each meeting crosses one horizontal
face, changing the value of $F$. Above all meetings the value
therefore differs from $F(a)$. A connected set missing $S$
can have only one value of $F$, proving the assertion.
$\blacksquare$
