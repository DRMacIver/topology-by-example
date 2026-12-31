---
name: Affine neighbourhoods at the contacts of an edge with a hyperplane
kind: general
concerns: {properties: [compact, locally-n-euclidean]}
status: lean
lean: TopologyByExample.FixedPointIndex.Sweep.LocalIsolation.affine_contacts
---
## Statement

In $E=\mathbb R^m\times\mathbb R$ with the maximum norm let
$P=\mathbb R^m\times\{0\}$. Let $K$ be a
[compact](../properties/compact.md) subset of a line segment
in $P$, let $F$ be a compactly supported homeomorphism of $E$
and let $O$ be an open set containing $F(K)$.

Suppose that each $x\in K$ with $F(x)\in P$ has a neighbourhood
on which $F$ takes its values from finitely many affine formulas.
That is, there are affine maps $a_1,\ldots,a_k$ such that
$F(y)\in\{a_1(y),\ldots,a_k(y)\}$ throughout the neighbourhood.

For every $\varepsilon>0$ there is a homeomorphism $L$ supported
in a compact subset of $O$ moving every point by less than
$\varepsilon$ such that $LF$ is affine near each $x\in K$
with $LF(x)\in P$.

## Proof

By compactness a single finite list of distinct formulas suffices
on an open set $U$ containing $K\cap F^{-1}(P)$. Write $\pi$ for
projection on the last coordinate. For all sufficiently small
$v\in E$ and $c\in\mathbb R$,
$$
 x\in K,\qquad \pi F(x+v)+c=0\quad\Longrightarrow\quad x+v\in U.
$$
Otherwise take a sequence of exceptions with $(v,c)$ tending to
zero. A convergent subsequence of the corresponding points in $K$
would give a point of $K\cap F^{-1}(P)$ outside $U$.

Write the segment as $p+td$ for $0\le t\le1$. Choose $v$
arbitrarily small so that the formulas all have distinct
values at $p+v$. This excludes only finitely many proper affine
subspaces. On the translated line each pair of formulas can
therefore agree for at most one parameter. At any other parameter
with $p+v+td\in U$ the map $F$ is affine on a neighbourhood in
$E$, since continuity excludes every formula except the one in
use. Now choose $c$ arbitrarily small avoiding the finitely many
values $-\pi F(p+v+td)$ at the exceptional parameters.

To realise both translations choose an open $W$ containing $F(K)$
with compact closure in $O$. Translate by $v$ near $K$ with support
compactly contained in $F^{-1}(W)$, and by $(0,c)$ near
$\overline W$ with support compactly contained in $O$. In each
case take the translation vector times a cutoff which is one up
to distance $r$ from the compact set and decreases linearly to
zero at $2r$. Fix $r>0$ small enough for the required support
before choosing the shifts. For a shift of norm less than $r$ the
added term is a strict contraction, so this gives a homeomorphism.
The case $K=\varnothing$ needs only the identity.

Call these two homeomorphisms $g$ and $h$. Since $g$ preserves
$F^{-1}(W)$, near each $x\in K$ one has
$$
 hFg(y)=F(y+v)+(0,c).
$$
Take $L=hFgF^{-1}$. Its support lies in a compact subset of $O$.
Uniform continuity of $F$ makes the displacement of $FgF^{-1}$
less than $\varepsilon/2$ for sufficiently small $v$, and we can
also take $|c|<\varepsilon/2$. The displayed formula gives the
required affine neighbourhoods. $\blacksquare$
