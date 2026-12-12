# Which separations survive every countable prohibition?

This informal argument addresses the
[disjoint-family alternative](archive/n-universal-separators.md).
It applies to a crowded Polish space $X$. For the applications a
candidate means a nontrivial Polish biconnected space without a
dispersion point.

Use ordered cuts $(U,V)$ consisting of two disjoint nonempty open sets
with countable remainder $S=X\setminus(U\cup V)$. Say a cut avoids a
set when its remainder misses the set. Say $x\sim y$ if **some**
countable subset of $X$ meets the remainder of every cut placing $x$
in $U$ and $y$ in $V$. The empty set suffices when there is no such cut.

There is one countable set $M$ that works simultaneously for every
related pair. The relation is a closed equivalence relation. Furthermore,
there are pairwise disjoint countable sets $D_i$ outside $M$ such that
for any countable $D$ with
$$
D_i\subseteq D\subseteq X\setminus M
$$
the quasicomponents of $X\setminus D$ are precisely the nonempty
traces of the equivalence classes. One can prescribe any countable
subset of $M$ in advance, for instance both original dispersion sets
in the two-core problem.

## A countable choice of cuts

Use codes listing basic opens for both sides, with the subspace topology
from two copies of the binary sequence space. For each basic set of
codes for which some countable set meets every remainder, choose one
such set. Let $M$ be their union together with the prescribed points.

Every basic neighbourhood of a cut avoiding $M$ thus contains a cut
avoiding any given countable set. In particular, if such a cut separates
$x,y$, fix one listed open about each point in the code. The pair can
be separated while avoiding any countable set. This proves the assertion
about $M$ and shows that the complement of the relation is open.
Symmetry and reflexivity are immediate. If $x$ and $z$ are unrelated,
use a separating cut avoiding $M\cup\{y\}$. It separates $y$ from one
of them, proving transitivity.

For each $i$ take one cut in each basic set of codes having no countable
transversal, avoiding $M$ and all previously chosen remainders. Only
countably many choices are required. Take their union of remainders for
$D_i$. For any unrelated pair surviving deletion of $D$, the basic
neighbourhood fixing its two listed opens supplies a separating cut
whose remainder lies in $D_i$.

Conversely, a clopen partition of $X\setminus D$ gives a cut avoiding
$M$ by taking the complements of the opposite ambient side closures.
Those closures cover $X$ by density and meet only in $D$. This proves
the quasicomponent assertion. In fact it holds in any subspace $Y$
containing $M$, missing $D_i$ and meeting every uncountable closed set
of $X$. Such a subspace is dense and the two ambient side closures
again have countable intersection.

The relation is universal exactly when all countable closed separators
have a countable transversal. Otherwise each $D_i$ contains a closed
separator, and the construction can even be repeated for all countable
ordinals since each step still has only countably many predecessors.

## Separating entire classes by closed countable deletions

For distinct classes $C,E$, one can find open neighbourhoods of the
**whole classes** with disjoint closures and with both boundaries
contained in one closed countable set avoiding any prescribed countable
set $B$.

Choose representatives and three cuts separating them in the same
order, with pairwise disjoint remainders avoiding $B\cup M$. For each
cut no point of $C$ lies on the second side and no point of $E$ on
the first. Each point is missing from at most one partition. Thus the
open sets where at least two first sides, respectively two second
sides, occur are disjoint and contain $C,E$ respectively. Their
boundaries lie in the union of the three remainders. Repeat with
three fresh cuts avoiding those remainders too. Intersect the two
first neighbourhoods and likewise the two second ones. The closures
are disjoint since a common point would have to belong to both
disjoint triples of remainders.

This argument also separates the saturations of compact sets $K,L$
with no related pair across them. For fixed $x\in K$, use finitely
many of the neighbourhoods on the second side to cover $L$, taking
their union and the intersection on the first side. To ensure coverage
of the whole saturation, use the following choice of neighbourhoods.
For each triple select the open set where **all three** second sides
occur as the smaller neighbourhood of the chosen representative in
$L$, and require this for both triples. Every class meeting this
smaller neighbourhood lies in the larger majority neighbourhood.
Use the same smaller neighbourhoods on the first side about $x$.
Now take a finite subcover of $K$ by the resulting smaller first
neighbourhoods and combine the larger pairs by union on the first
side and intersection on the second. Finite unions and intersections
preserve the boundary bound and the required disjointness of closures.

## Approximating a cut with a closed countable union of remainders

Fix a cut $(U,V)$ avoiding $M$. Suppose its remainder $S$ is the common
boundary, as can be arranged by taking complements of the opposite
closures. Take cuts $(U_n,V_n)$ converging in code to it with disjoint
remainders $S_n$ avoiding $M$, $S$ and any prescribed countable set.
Indeed at each step require agreement on a longer initial segment of
the code and avoid the earlier remainders too.

The set $S\cup\bigcup_n S_n$ is closed countable. Off $S$ each point
has a neighbourhood lying on the correct side for all sufficiently
late cuts, by a listed open in the limit code. Only finitely many
other closed sets need be avoided locally.

Pass to a subsequence so that at every $d\in S$ the chosen side of
$d$ is eventually constant, by countability. Call it the assigned side.
After a further subsequence the increasing open exhaustions
$$
U^m=U\cap\bigcap_{n\ge m}U_n,\qquad
V^m=V\cap\bigcap_{n\ge m}V_n
$$
satisfy
$$
\bigcup_m\overline{U^m}=U\cup\{d\in S:\text{assigned first}\},
\qquad
\bigcup_m\overline{V^m}=V\cup\{d\in S:\text{assigned second}\}.
$$
In particular **all** opposite stage closures are disjoint, and
together the stage closures cover $X$. Their open stages have boundaries
in the displayed closed countable union. Openness and exhaustion use
the same eventual neighbourhood property off $S$. A boundary point
of a stage belongs to the closure of every factor and misses at least
one factor. The wrong assignment is excluded from a stage closure by
a sufficiently late opposite open side.

For the reverse inclusion, enumerate $S$. After choosing the first
$k$ cuts of the further subsequence, consider each of the first $k$
points $d$ of $S$. Take a witness within $1/k$ of $d$ on its assigned
side of the **limit** cut, also on that side of every one of the
$k$ cuts placing $d$ there. This is possible since the latter are
finitely many open conditions at a common boundary point of the
limit cut. Require all future cuts to keep these witnesses on their
assigned sides, possible by eventual agreement off $S$. For each
$d$ all sufficiently late witnesses then lie in one fixed stage,
starting after its last exceptional cut. This proves the equalities.

In contrast with the [finite-intersection exhaustions](two-core-traces.md),
this requires avoidance of $M$ and allows new boundary points. It also
controls the location of the old boundary. If the class of $d$ meets
$U$ or $V$, the assignment must be to that side, since the approximating
cuts avoid $M$ and eventually place any one such representative there.

## Consequences for a candidate

The [first derivative](two-core-rank.md), if nonempty, lies in one
class. Indeed two points of it in different classes would have
neighbourhoods with countable boundaries and disjoint closures.
By definition both closures contain nondegenerate connected sets.

If some class contains a nondegenerate connected subset without a
dispersion point, its closure is a closed candidate inside the class.
There is only one such class by biconnectedness. In fact every other
class has an open neighbourhood with countable boundary and totally
disconnected closure, by separating it from this class as above.
Thus the first derivative lies in this particular class.

Otherwise, after at most one puncture **all** classes are totally
disconnected. Indeed only one class can have a nondegenerate component,
only one such component can occur there, and it has a dispersion point.
Remove that point if necessary. In this case every $D_i$ restricted
to the punctured space disperses it, since each connected subset of
its complement was confined to one original class. The same applies
to any countable enlargement avoiding $M$ before the puncture.

In a widely connected candidate with no countable transversal the
classes are proper closed sets, hence already totally disconnected.
Even each individual closed separator in the construction disperses
the space, since a connected subset avoiding it misses an open side.
The simultaneous assertion about quasicomponents still uses the
unions $D_i$, which need not be closed.

These results leave open both the case of a countable transversal
and the possibility of many disjoint deletions inducing the same
quasicomponents. In particular the two unions of stage closures
above need not be open. They give no separation of the connected
space itself.

This note was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
