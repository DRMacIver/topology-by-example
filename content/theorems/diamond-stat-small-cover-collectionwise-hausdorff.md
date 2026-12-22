---
name: Under $\diamondsuit_{\mathrm{stat}}$, small density and a point-countable refinement give collectionwise Hausdorffness
kind: implication
hypotheses: [normal, weakly-locally-compact, meta-lindelof, density-at-most-c]
conclusion: collectionwise-hausdorff
axioms: [diamond-for-stationary-systems]
status: lean
lean: TopologyByExample.DiamondStatUnivBridge.smallCoverCwh_collectionwiseHausdorff
---
## Statement

Assume [diamond for stationary systems](../axioms/diamond-for-stationary-systems.md).
Every [normal](../properties/normal.md),
[weakly locally compact](../properties/weakly-locally-compact.md),
[meta-Lindelöf](../properties/meta-lindelof.md) space of
[density at most the continuum](../properties/density-at-most-c.md)
is [collectionwise Hausdorff](../properties/collectionwise-hausdorff.md).

## Proof

Write $D$ for a closed discrete subset of $X$. Every subset of $D$ is
closed in $X$. The closure of any singleton meets $D$ in at most one
point, since two distinct points of $D$ have disjoint open neighbourhoods.
For each $x\in X$, use normality to give $\overline{\{x\}}$ an open
neighbourhood whose closure misses $D\setminus\overline{\{x\}}$.

Take a point-countable open refinement of this cover. Discard empty
members. Each remaining member contains a point of a fixed dense set
of size at most $\mathfrak c$, so there are at most $\mathfrak c$
members. Diamond for stationary systems implies
$\mathfrak c=\aleph_1$. Indeed, on $\omega_1$ take the constant system
with value $\omega_1$. Every binary sequence is the restriction of a
guessed function at some stage above $\omega$. Write the refinement as
$\mathcal V$. Each $\overline V$ for $V\in\mathcal V$ meets $D$ in at
most one point, so $|D|\le\aleph_1$ as well.

For each $d\in D$ choose a compact neighbourhood $K_d$. For every
$V\in\mathcal V$ choose a continuous function $f_{d,V}:X\to[0,1]$
which vanishes at $d$ and equals one outside $\operatorname{int}K_d$.
When $d\notin\overline V$, require it also to equal one on
$\overline V$. [Urysohn's lemma](urysohns-lemma.md) gives these functions. Put
$$
C_d=\bigcap_{V\in\mathcal V} f_{d,V}^{-1}(0).
$$
These closed sets contain their respective points and form a discrete
family. Indeed, if $C_d$ meets $V$, then $d\in\overline V$.
Each $C_d$ has an outer neighbourhood base of size at most $\aleph_1$.
Intersect $\operatorname{int}K_d$ with finitely many sets of the form
$\{f_{d,V}<1/n\}$ for positive integers $n$. Given an open $O$ containing
$C_d$, the sets $\{f_{d,V}>1/n\}$ cover $K_d\setminus O$. Finitely
many suffice, and the corresponding intersection lies in $O$.

Apply the stationary system separation argument to this family.
Index it by $\omega_1$, padding with empty sets, and write
$N_{\beta,\xi}$ for an enumeration of the open neighbourhood base of
$C_\beta$. For $p:\omega_1\to\omega_1$ put
$$
S_p=\left\{\alpha:
\overline{\bigcup_{\beta<\alpha}N_{\beta,p(\beta)}}
\cap\bigcup_{\gamma\ge\alpha}C_\gamma\ne\varnothing\right\}.
$$
Membership at $\alpha$ depends only on $p$ below $\alpha$.

If all $S_p$ are [stationary](../glossary/club-and-stationary-sets.md),
use diamond to guess these initial segments.
At each stage where the guessed union has closure meeting a later
$C_\gamma$, choose such a $\gamma\ge\alpha$. Construct a club $E$ and
a two-colouring of the indices. Whenever such a meeting occurs at an
$\alpha\in E$, the chosen $\gamma$ must have the opposite colour to
a subfamily of the guessed neighbourhoods whose union has closure
meeting $C_\gamma$. To do this, start at zero and colour
successive intervals. At the left endpoint $\alpha$ all earlier colours
are known. The closure of the guessed union is the union of the two
closures, one for each colour. Choose a colour witnessing the meeting
and give the interval through $\gamma$ the other colour. When there is
no meeting, colour $\alpha$ arbitrarily and advance by one. Take
suprema at limits, so the interval endpoints form the desired club.

The two unions of closed sets of each colour are closed by discreteness.
Separate them by disjoint open sets and choose $p$ so that each
$N_{\beta,p(\beta)}$ lies in the open set of its colour. A correct guess
in $S_p$ at an interval endpoint contradicts the colouring.

Thus for some $p$ a club misses $S_p$. Split the indices into countable
intervals at this club, including the initial segment before its first
point. Within each interval enumerate the closed sets and give each
an open neighbourhood whose closure misses all the others, using
normality and discreteness. Subtract the finitely many earlier closures
from each neighbourhood to make them disjoint. Intersect these sets with
the chosen $N_{\beta,p(\beta)}$ and remove the closure of the union of
those chosen before the interval. This misses no designated closed set
in the interval and separates the intervals from one another. The
resulting disjoint open neighbourhoods contain the points of $D$ as
required. $\blacksquare$
