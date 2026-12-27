---
name: 'Countable dense homogeneity of powers under Martin’s axiom'
kind: general
concerns: {properties: [compact, t2, countable-dense-homogeneous]}
status: lean
lean: TopologyByExample.MartinPower.cdh
references:
  - source: hart-van-mill-simon-2014-recent-progress-iii
    locator: 'Arhangel’skii and van Mill, Topological Homogeneity, §15, pp. 53–54 of the author version, especially after Corollary 15.4'
    note: 'The authors credit Steprāns and Zhou for the first uncountable Cantor cube under Martin’s axiom. The proof here also treats factors with uncountable weight.'
---
## Statement

Suppose $X$ is compact Hausdorff with a family $(b_j)_{j\in J}$
of continuous binary tests separating its points. Suppose that for
every countable $S\subseteq X$ there are $H\supseteq S$ and a
function $t:J\to\mathbb N$ satisfying the following conditions.

* Homeomorphisms of $X$ preserving $H$ act transitively on $H$.
* Each $x\in H$ has arbitrarily small clopen neighbourhoods $V$
  in which each point of $V\cap H$ is the image of $x$ under such
  a homeomorphism fixing the complement of $V$ pointwise.
* At every $x\in H$ and each $n$, all tests with $t(j)<n$ are
  constant on a common neighbourhood of $x$ in $X$.

Let $\kappa$ be infinite. Assume [Martin’s axiom for
$\sigma$-centred orders](../axioms/martins-axiom-sigma-centred.md)
for families of at most $\kappa$ dense sets. If
$|I|\leq\min(\kappa,\mathfrak c)$, then $X^I$ is
[countable dense homogeneous](../properties/countable-dense-homogeneous.md).

## Proof

Let $D,E$ be countable dense subsets of $X^I$. Choose a countable
$A\subseteq I$ separating $D\cup E$, taking one distinguishing
coordinate for each pair of distinct points. Write $M=X^A$ and
$B=I\setminus A$, so $X^I=M\times X^B$. Denote the $M$-coordinate
of $x$ by $x_*$ and the remaining coordinates by $x_i$.

*The maps to approximate.* Seek a homeomorphism $h$ of $M$ and,
for each $i\in B$, a homeomorphism $v_i$ of $M\times X$ fixing
the first coordinate. To pair $d$ with $e$ require
\[
h(d_*)=e_*,\qquad v_i(d_*,d_i)=(d_*,e_i).
\]
Using the original $d_*$ on both sides lets us adjust each $v_i$
independently of $h$.

For the countable power $M$ use the
[product construction](split-powers-matching.md) to obtain
a set $H_*$ containing the two projected dense sets, with local
moves and a schedule of tests. For each $i$ apply the hypotheses
to the countably many $i$-th entries, obtaining $H_i$ and its own
schedule. Throughout the approximation require $h$ to preserve
$H_*$ and $v_i$ to preserve $M\times H_i$. At level $n$ protect
all tests of time less than $n$, using the tests of $H_i$ on the
second coordinate for $v_i$. Agreement means equality on these
tests after applying the maps, and also after applying the
inverses, at every point.

*Extending a match.* Suppose we have matched finitely many pairs,
using only $h$ and finitely many $v_i$. Given an unmatched $d$,
take a neighbourhood of $h(d_*)$ missing the old targets,
small enough that all protected tests are constant there and on
its inverse image. Local moves allow any sufficiently close
$e_*\in H_*$ as new target, keeping the old matches and agreement.

For a vertical map $v=v_i$ consider $p=(m,z)$ with $z\in H_i$
and $m$ distinct from the old source projections. About $v(p)$
take a rectangle $U\times V$ on which the protected tests are
constant, also after applying $v^{-1}$. We can take $U$ clopen
and disjoint from the old source projections, since the binary
tests embed $M$ in a Cantor cube. Inside $V$ any two sufficiently
nearby points of $H_i$ can be carried to one another by moving
through the centre, fixing the exterior of $V$. Apply that move
above $U$ and the identity elsewhere. Thus, writing $v(p)=(m,w)$,
we can adjust $v$ to send $(m',z')$ to $(m',w')$ whenever
$(m',z',w')$ is close enough to $(m,z,w)$ and $z',w'\in H_i$.
The rectangle ensures agreement in both directions.

Apply this at $(d_*,d_i)$ in each active coordinate. Density of
$E$ gives one $e$ meeting all the requirements. Conversely, for
an unmatched $e$, set $m=h^{-1}(e_*)$ and use the inverse maps.
Apply the vertical construction to $v_i^{-1}$ at $(m,e_i)$, letting
the first coordinate vary to $d_*$. Density of $D$ gives a suitable
$d$. Inverting the adjusted maps gives the required equations.

A fresh coordinate can also be activated. Distinct matched pairs
have distinct source projections, by injectivity of the projections
on $D,E$ and the equation for $h$. Choose disjoint clopen
neighbourhoods of these finitely many projections, apply a global
move from $d_i$ to $e_i$ above each corresponding neighbourhood,
and use the identity elsewhere.

*The order.* At each coordinate, including $*$, countably many
maps suffice. Start with the identity. Given a map already chosen,
a level and a finite set of pairs, choose one admissible map
agreeing at that level and realising those pairs if possible.
Finite lists of these instructions give countably many codes.
Use level zero for a new coordinate.

A condition consists of a finite set of active coordinates including
$*$, a finite matching, a code realising that matching at each active
coordinate and a level. Extend by enlarging the sets, increasing
the level and respecting agreement on old coordinates at the old
level. For fixed matching, level and total code assignment, the
conditions using restrictions of that assignment are centred.
Take the union of their active sets. By
[separability of powers](powers-countable-prefix-density.md)
countably many total assignments suffice, since the product of the
discrete code spaces has at most continuum many factors.

Thus the order is $\sigma$-centred. The requirements to match
each point on each side, activate each coordinate and attain each
level are upward closed and dense by the extension argument.
There are at most $\kappa$ of them, so take a filter meeting all.

*Passing to the limit.* At each coordinate choose, for each $n$,
a condition in the filter using that coordinate at level at least
$n$. By directedness all later choices agree at level $n$.
Uniform stabilisation of the binary tests in both directions gives
[limiting homeomorphisms](split-powers-matching.md). Every pair
matched anywhere in the filter satisfies every limiting equation.
Indeed a common extension with the condition matching that pair
gives the required value at each protected test.

Finally send $(m,x)$ to $(h(m),y)$, where $v_i(m,x_i)=(m,y_i)$.
Recover $m$ by $h^{-1}$, then recover $x_i$ by $v_i^{-1}$ at
$(m,y_i)$. Both maps are continuous by the product topology.
The matched pairs cover both dense sets. $\blacksquare$
