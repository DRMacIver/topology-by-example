---
name: 'Continuous images of the Sorgenfrey line are D-spaces under the first separation axiom'
kind: general
concerns:
  properties: [t1, van-douwen-d-space]
  spaces: [sorgenfrey-line]
status: lean
lean: TopologyByExample.VanDouwenDSpace.sorgenfrey_image
---
## Statement

Every [$T_1$](../properties/t1.md) continuous image of the
[Sorgenfrey line](../spaces/sorgenfrey-line/index.md) is a
[D-space](../properties/van-douwen-d-space.md).

## Proof

Let $p$ map the Sorgenfrey line continuously onto $X$. Give each
$y\in X$ an open neighbourhood $N_y$. For each rational $b$ put
$$
A_b=\{t\in(b-1,b): p([t,b))\subseteq N_{p(t)}\}.
$$
The sets $A_b$ cover the line because $p^{-1}[N_{p(t)}]$ contains a
right interval at $t$. We shall cover $p[A_b]$ in a single step
using at most two new centres.

Process the rationals in a sequence. At the step for $b$, let $U$
be the open union of all neighbourhoods selected so far. If
$B=A_b\setminus p^{-1}[U]$ is empty, do nothing. Otherwise put
$c=\inf B$. Then $p(c)\notin U$, since a right interval at $c$ in
$p^{-1}[U]$ would have to meet $B$. Choose $d>c$ such that
$p([c,d))\subseteq N_{p(c)}$ and take $t\in B$ with $t<d$.
Select $p(c)$ and $p(t)$ together. Both lie outside $U$, and
their assigned neighbourhoods cover $p[B]$, since
$[c,d)\cup[t,b)$ contains $B$.

The selected neighbourhoods cover $X$. Once a point is covered,
the open union at that stage contains only finitely many selected
centres and never receives another. Thus every point has a
neighbourhood meeting the set of centres in finitely many points.
Since singletons are closed, the set of centres is closed discrete.
$\blacksquare$
