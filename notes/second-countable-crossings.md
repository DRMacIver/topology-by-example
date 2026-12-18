# Constructing connected second-countable crossings

**Research note, 18 December 2026.** This continues the
[fixed open sets argument](collective-separation.md). The proofs below
are informal. They give a construction under a covering hypothesis and
a necessary condition for its failure. The general problem and the
eleven Volume 1 classifications remain unresolved here.

Let $X$ be a locally connected perfectly normal compact Hausdorff space.
Assume OCA and $\mathsf{MA}_{\aleph_1}$. Fix a nonempty connected open
set $W\subseteq X$. We want to join points of $W$ by connected
second-countable subspaces lying inside $W$.

**A dichotomy.** Exactly one of the following happens.

1. Every countable subset of $W$ lies in a connected second-countable
   subspace dense in $W$.
2. There is a Cantor set $H\subseteq W$ which is a retract of every
   second-countable $T$ with $H\subseteq T\subseteq W$.

In case 2 no connected second-countable subspace of $W$ can meet $H$
twice. Conversely, it suffices to connect just **two distinct points
of each Cantor set** to get case 1. Section 5 proves the dichotomy.
The unresolved issue is whether case 2 is possible under the hypotheses.

The main construction is in §2. Take an arc in a metrizable quotient.
Mark certain closed subsets of the arc. Off the marked sets keep the
whole lift, which in the basic application consists of singleton fibres.
On the marked sets we use **countably many connected subspaces**, each
of which may serve uncountably many fibres. What makes this work is
the choice of attachment points at the ends of gaps in the arc.
Simply taking a dense subset of each of the connected subspaces would
leave a continuity problem at those ends.

Here are four consequences.

* A crossing exists if the nontrivial fibres along the arc can be
  covered by at most $\aleph_1$ closed reachability classes in $W$,
  as defined below. There is also a version allowing an arbitrary
  family of fibres lying in a common second-countable subspace.
* If local path connectedness fails at a point, every neighbourhood
  of it contains continuum many disjoint nondegenerate subcontinua
  consisting entirely of points where local path connectedness fails.
* More precisely, a failure gives a compact set in $W$ over a single
  projected overlap. Every nonempty relatively open piece of this
  compact set meets more than $\aleph_1$ classes and projects onto a
  set containing a compact local separator. See §4 for the quantifiers.
* For the problem throughout $W$ one can start with disconnected
  second-countable witnesses, provided no clopen set in the witness
  separates the designated pair. A failure gives a Cantor set of
  pairwise distinct classes even for this weaker test (§5).

## 1. The closed sets we can already traverse

Call two points of $W$ equivalent when some connected second-countable
subspace of $W$ contains them both. Use the term *reachability class*,
or just *class*, for this relation, always relative to $W$.
All witnesses to equivalence must stay in $W$.

We will repeatedly use two elementary consequences of the hypotheses.

1. $X$ is hereditarily separable, as in [§1 of the preceding
   note](collective-separation.md). In particular we may take a countable
   dense subset of any subspace. The set-theoretic input here is
   [Todorčević's Theorem 2.2](https://www.math.utoronto.ca/~stevo/Todorcevic_Structure5.pdf#page=3).
2. Any countable union of second-countable subspaces of $X$ is
   second countable. To see this, unite their countable bases to
   obtain a countable network in the union. More directly, a countable
   family of continuous real functions on $X$ can distinguish each
   point of the union from **every other point of $X$**. For each
   network member $N$ include a function with zero set its closure
   in $X$, using perfect normality. Given a point of the union and a
   different point of $X$, take a neighbourhood of the first whose
   closure misses the second, then a network member containing the
   first inside it. The diagonal map into a countable cube has singleton
   fibres at the points of the union. Closedness makes its restriction
   to the union an embedding.

In particular the relation is transitive by taking a union of two
witnesses with a common point. Each class $C$ is connected and closed
in $W$. To see closedness, take a sequence in $C$ converging to a
point of $W$, using first countability. Join its terms to a fixed
member of $C$ by countably many witnesses. Their union together with
the limit is connected and second countable.

There is a useful stronger form. For **any** countable list of
points of $C$, there is a connected second-countable $T_C\subseteq C$
containing the list and dense in $C$. Simply include a countable dense
set among the points to be joined to the fixed member. We can prescribe
the list after seeing how other pieces of a construction approach $C$.

## 2. Lifting an arc using countably many classes

Let $p:X\to Y$ be a continuous closed surjection onto a compact metric
space with connected fibres. Suppose $L\subseteq Y$ is an arc with
$K=p^{-1}(L)\subseteq W$. Write $F_y=p^{-1}(y)$. We allow the following
two kinds of fibres over $L$.

* A fibre contained in one of a prescribed countable family of
  distinct classes $C_n$.
* A fibre entirely contained in a single second-countable subspace
  $M\subseteq X$ common to the construction.

Every fibre is to be of at least one of these kinds. In the basic
application $M$ is the locus of singleton fibres, which embeds into
$Y$. The hypothesis only concerns the fibres over $L$.

**Claim.** Given any countable set of prescribed points of $K$, one
can construct a connected second-countable subspace of $W$ containing
them. In particular we can join prescribed points over the ends of
the arc. The constructed subspace may leave $K$.

### Making the attachments

Identify $L$ with $[0,1]$. Put
$$
A_n=p[K\cap C_n].
$$
These sets are closed in $L$ since $K$ is compact and $C_n$ is
relatively closed in $W$. They are disjoint, and the whole fibre over
any point of $A_n$ lies in $C_n$. Indeed a fibre in $M$ is itself a
connected second-countable subspace, so it too lies in a single class.

For every $n$ make the following countable list in $C_n$.

1. Include any prescribed points in $C_n$ and a countable dense subset
   of $K\cap C_n$.
2. For every component $J$ of $L\setminus A_n$ and every endpoint
   $a\in\overline J\cap A_n$, choose one point of
   $$
   F_a\cap\overline{p^{-1}(J)}.
   $$
   The set is nonempty by compactness, since the image of the closure
   is closed and contains $J$. There are only countably many gaps.

Use §1 to obtain $T_n\subseteq C_n$ connected and second countable
containing the list. We may discard empty $A_n$. Our subspace is
$$
T=p^{-1}\left(L\setminus\bigcup_n A_n\right)\ \cup\ \bigcup_n T_n.
$$
The first term lies in $M$, so $T$ is second countable. It contains
the prescribed points.

### Why the result is connected

Suppose $T$ has a continuous colouring into the discrete set
$\{0,1\}$. It induces a colouring $c$ of $L$. Give $A_n$ the colour
of $T_n$ and each remaining $y$ the colour of $F_y$. For $i=0,1$
let $T^i$ be the corresponding part of $T$. The dense sets included
in step 1 give the crucial inclusion
$$
p^{-1}(c^{-1}(i))\ \subseteq\ \overline{T^i}
\qquad(i=0,1).
\tag{1}
$$
All closures on the right are in $X$.

The function $c$ is continuous off $\bigcup_n A_n$, even when
approached from inside that union. If $y$ there were approached by
the opposite colour $i$, the closed set $p[\overline{T^i}]$ would
contain $y$ by (1). This contradicts the fact that $F_y$ lies entirely
in the other relatively open colour of $T$.

Let $D$ be the common boundary of the colours on $L$, the intersection
of their closures. If nonempty, $D$ is compact and covered by the
countably many closed $A_n$. By Baire there are an $n$ and a relatively
open interval $I$ in $L$ with
$$
\varnothing\ne D\cap I\subseteq A_n.
$$
Every component of $I\setminus A_n$ is monochromatic since it misses
$D$. Each has an end in $I\cap A_n$, which is also an endpoint of
the corresponding gap of $L\setminus A_n$. By step 2 there is a
point of $T_n$ in the closure of the lift of this component. Indeed
the chosen endpoint lies in $I$, so restricting the gap to $I$ leaves
the chosen point in that closure. By (1) its colour has to agree with
the colour on the component. Consequently all of $I$ has the colour
of $T_n$, contradicting $D\cap I\ne\varnothing$.

Thus $c$ is continuous everywhere and is constant by connectedness of
$L$. Every part of $T$ contributed to its definition, so the original
colouring was constant too. This proves the claim. No local connectedness
of $K$ or lifting of the original parametrisation was needed.

### Two variants

The argument works for any nonempty compact connected locally connected
metric $L$. Fix a countable connected open base. For each $n$ and
each basic $I$ meeting $A_n$, take all components $J$ of
$I\setminus A_n$. These are open and countable in number. Each has
relative closure in $I$ meeting $A_n$, since otherwise it would be
clopen in $I$. Choose one attachment over such a point for each $J$.
In the Baire step take $I$ from this base. The same argument applies.

When finitely or countably many connected second-countable subspaces
of $W$ are already available, one can use their relative closures
to cover the exceptional fibres in §2. Each closure lies in one class.
This version avoids having to identify whole classes before beginning.

## 3. Getting the covering hypothesis

Use the [continuous system of monotone metric projections](locally-connected-separating-fibres.md)
$p_\alpha:X\to Y_\alpha$ for $\alpha<\omega_1$. Start with $W$
saturated and the two prescribed endpoints $s,t\in W$ in singleton
fibres. Write $E_\alpha$ for the set of centres of nontrivial fibres
and $S_\alpha=X\setminus p_\alpha^{-1}(E_\alpha)$. We use the following
facts from that argument.

* $S_\alpha$ is second countable, the loci increase and every
  second-countable subspace eventually lies in one of them. The last
  assertion also follows from the countable list of zero tests in §1,
  since every continuous real function on $X$ factors at some stage.
* $E_\alpha$ is a countable union of compact overlaps of images of
  disjoint closed patches. This uses the
  [open-colouring lemma](../lean/TopologyByExample/Theorems/OpenColouringFibres.lean).
* At a closed unbounded set of stages, no individual member of
  $E_\alpha$ disconnects any connected open subset of $Y_\alpha$.
  We use these stages when avoiding individual centres.

### Compressing a cover

In any compact subspace $P$ of $X$, a cover by at most $\aleph_1$
closed sets has a countable subcover under $\mathsf{MA}_{\aleph_1}$.
Here is a version of the argument of [Dow, Hart, van Mill and Vermeer,
Proposition 4.2](https://arxiv.org/pdf/2307.07223#page=8), using only
the indicated fragment of Martin's axiom.
Take the union $O$ of relatively open sets covered by countably many
members. It too has a countable subcover by hereditary Lindelöfness.
If $P\setminus O$ is nonempty, each covering set is nowhere dense
there by the definition of $O$. This contradicts Martin's axiom on
the compact remainder, which has the countable chain condition by
hereditary Lindelöfness. For the latter step order nonempty relative
opens by inclusion and refine closures off each of the covering sets.
Compactness gives a common point of the closures from a filter meeting
the dense requirements.

Apply this to countably many compact pieces of
$p_\alpha^{-1}(L\cap E_\alpha)$. If all those exceptional fibres
are contained in the union of at most $\aleph_1$ classes, countably
many classes cover them. Each fibre then lies in **one** of these
classes by [Sierpiński's theorem](https://www.math.wustl.edu/~freiwald/ch5.pdf#page=17)
that a continuum has no countable partition into two or more
nonempty closed sets. Now §2 applies
with $M=S_\alpha$.

One can also allow a later stage $\beta\geq\alpha$ and take
$M=S_\beta$. It suffices that for each $y\in L$ the fibre $F_y$
either lies entirely in $S_\beta$ or lies in a member of a fixed
family of at most $\aleph_1$ classes. Indeed the set of centres
of the latter fibres that need attention is
$$
L\cap p_\alpha[X\setminus S_\beta].
$$
It is a countable union of compact sets. Compress the cover of its
full preimage just as before. Partial containment in $S_\beta$ by
itself does not justify discarding a fibre.

### Finding the arc

Fix a stage $\alpha$ from the club above and put $p=p_\alpha$,
$V=p[W]$. Given at most $\aleph_1$ classes, suppose every exceptional
fibre over $V$ is covered by their union, except possibly over a set
contained in at most $\aleph_1$ relatively closed nowhere dense
subsets of $V$ which do not locally separate $V$ and miss the projected
endpoints. Then there is a connected second-countable subspace of
$W$ containing $s,t$.

Indeed the paths between $p(s),p(t)$ in $V$ form a nonempty Polish
space. Avoiding any one of the listed sets is dense open. Subdivide
a path into small connected open sets, move intermediate vertices
off the forbidden set and join them in the connected open complements.
Martin's axiom gives a path avoiding the entire list, by taking
basic open sets of paths ordered by inclusion and requiring arbitrarily
small diameters in a complete compatible metric. For distinct endpoints
take an arc in its image joining them. Apply the construction to
this arc. In particular, up to $\aleph_1$ individual exceptional
centres can be put on the avoidance list.

### A size bound confined to the obstruction

Define the relatively closed set
$$
B_W=W\setminus\bigcup_C\operatorname{int}_W C
$$
where $C$ runs over the classes in $W$. Only countably many classes
have nonempty interior. The set $B_W$ is saturated at all sufficiently
late stages, since it is relatively closed in $W$. Take such a stage
from the club. Each fibre inside $W$ missing $B_W$ lies in a single
one of the countably many classes with interior, by connectedness.

If $B_W$ contains no continuum-sized family of pairwise disjoint
nondegenerate subcontinua, then the exceptional centres over $B_W$
form a countable set. Indeed $p[B_W]\cap E_\alpha$ is a countable
union of compact sets, using that $B_W$ is a countable union of
compact sets in $X$. If uncountable it would contain a Cantor set,
and its fibres would give the forbidden family. Avoid those centres
and use the countably many classes with interior for all other
exceptional fibres. This constructs a connected second-countable
subspace through any prescribed pair in $W$.

For an application independent of the definition of the classes, let
$B$ be the set of points of $X$ at which local path connectedness
fails. Then $B_W\subseteq B\cap W$. A path connected open
neighbourhood inside $W$ lies in a single class since path images
are compact metrizable. Hence if $B$ alone contains no such disjoint
family, the construction works for every $W$ and the
[second-countable crossing criterion](collective-separation.md)
gives local path connectedness throughout $X$. The same proof works
locally. If an open neighbourhood $U$ had no such family in
$B\cap U$, apply the construction to every connected open
$W\subseteq U$. The crossing criterion makes $U$ locally path
connected, so $U$ misses $B$ entirely.

## 4. What is left if the construction fails?

Suppose $s,t$ are in different classes in $W$. Fix **any** projection
$p=p_\alpha$ as above from the club with no exceptional local cut
points. Write $V=p[W]$ and $E=E_\alpha\cap V$. Call a compact set
$H\subseteq E$ avoidable when deleting it leaves every connected open
subset of $V$ connected. Every singleton in $E$ is avoidable. All
such sets are nowhere dense since the projections of a countable
dense set with singleton fibres miss $E$.

**Claim.** There are disjoint closed patches $A,B$ in $X$ and a
nonempty compact set
$$
P\subseteq B_W\cap p^{-1}(p[A]\cap p[B])
$$
with the following property. No nonempty relatively open subset of $P$
can be covered by at most $\aleph_1$ sets of the following two kinds,
even allowing both kinds in the same cover.

* A class in $W$.
* The preimage of an avoidable compact set.

In particular **every** such open piece meets more than $\aleph_1$
classes. Its projection contains a compact set locally separating
$V$. The two patches are common to all the pieces. The claim concerns
local separation somewhere in $V$. It does not require every piece
to separate the original two endpoints.

**Proof.** Call a subset of $W$ small if it is covered by countably
many sets of the two kinds. If $p^{-1}(E)$ were small we could use
the avoidance list from a cover, followed by the class construction
on the remaining fibres, to join $s,t$. Hence $p^{-1}(E)$ is not
small. The countable closed overlap cover and a compact exhaustion
of $V$ give a compact set $P_0$ which is not small over one overlap
inside $V$.

Delete from $P_0$ the union of all relatively open small sets.
This union is small by hereditary Lindelöfness. The remaining compact
$P$ is nonempty and has no nonempty relatively open small subset.
Indeed any such open subset would come from an open subset already
deleted, since the part outside $P$ is small. In particular $P$ misses
the interior of each class. Every relatively open subset of $P$ is
a countable union of compact sets. Since the covering sets are closed
relative to $W$, the compression argument in §3 rules out covers of
size at most $\aleph_1$ as well.

Finally, if the projection of a nonempty relatively open piece
contained no compact local separator, the images of the compact sets
in its exhaustion would all be avoidable. This would make the piece
small, a contradiction.

### A simultaneous choice on a Cantor set

Inside any nonempty relatively open part of $P$ one can actually
choose a **compact metrizable Cantor set** on which $p$ is injective,
missing any previously specified family of at most $\aleph_1$ sets
of the two kinds.

Take a later projection saturating $P$ and making a countable dense
subset of $P$ singleton. Its singleton locus meets $P$ in a dense
Polish subspace $Z$, by the open-colouring lemma and closedness of
$P$. Each forbidden set is closed nowhere dense on $P$ by the claim,
so its trace on $Z$ is closed nowhere dense. The same holds for
each individual $p$-fibre meeting $P$, since a singleton centre is
avoidable.

Use a countable base for a complete compatible metric on $Z$. Build
finite binary trees of nonempty basic opens ordered by end extension,
starting inside the prescribed part. Require the closures of children
in $Z$ to lie inside their parent, diameters at level $n$ at most
$2^{-n}$, and the images of siblings to have disjoint closures in $Y_\alpha$.
Each leaf can be split since no open subset of $Z$ lies in a single
$p$-fibre. The poset is countable. Besides growing the height, it is
dense to arrange that all new leaf closures miss any one specified
forbidden set. Apply $\mathsf{MA}_{\aleph_1}$. Nested closures along
each branch have a unique common point by completeness. The resulting
continuous map of Cantor space into $Z$ is injective even after
composition with $p$. Its image has the required properties.

This selection gives one point in each of continuum many distinct
nontrivial fibres. It gives no connection between the selected points.

## 5. A weaker way to construct a connected subspace

Let $x\sim y$ mean that there is a second-countable subspace
$T\subseteq W$ containing $x,y$ in which **no clopen subset
separates them**. In other words they lie in the same quasi-component
of $T$. The witness $T$ can be disconnected. Call the resulting
classes weak classes.

**Countable assembly.** This is an equivalence relation with relatively
closed classes. Uniting two witnesses with a common marked point proves
transitivity, since a clopen colouring on the union restricts to one
on each witness. If $x_n\sim x$ and $x_n\to y\in W$, take the union
of the witnesses and add $y$. It is second countable by §1 and every
continuous two-colouring gives $y$ the colour of $x$, by continuity.

If $W$ is one weak class, then for any prescribed countable set in $W$
there exists a **connected second-countable** subspace containing the
set and dense in $W$. Take a countable dense set, add the prescribed
points and fix one member. For each other member take a witness to
weak equivalence with the fixed one. Unite them, including all the
listed points. Every clopen colouring of the union is constant on the
list, hence constant everywhere by density. Thus $W$ is one class in
the original sense as well. This argument is for the whole $W$.
The witnesses to weak equivalence need not lie inside a single weak
class, so applying it within one weak class would require justification.

**Only the lifting of colours is needed.** In §2 replace the marked
classes by weak classes. For each $n$ join the points on the
attachment list to a fixed member of the list by witnesses to weak
equivalence, taking their union for $T_n$ and including the list
itself. Although $T_n$ may have additional points of either colour,
all the listed points have a common colour. Use that colour on $A_n$.
The dense points on the list give (1) and the attachment points give
the same contradiction at the ends of gaps. The conclusion now is
that the **prescribed points** all have the same colour in any clopen
colouring of the constructed subspace. In particular the endpoints
are weakly equivalent. Applying this to a fixed member of a countable
dense list and every other member gives a connected witness by
countable assembly.

The compression and avoidance arguments in §3 only used closedness
of the classes, connectedness of fibres and the conclusion about the
endpoints. Thus if $W$ is not one class, we may choose a pair of
**weakly inequivalent** endpoints and form $P$ in §4 with weak classes
in place of the original ones.

### A Cantor set of mutually separated points

For this choice of $P$, the Cantor set in §4 can be chosen so that
**no two of its points are weakly equivalent**. In fact the Cantor
set is a retract of every second-countable subspace of $W$ containing it.

Use the same dense Polish $Z\subseteq P$ as in §4. Fix $\beta$
with $Z\subseteq S_\beta$. For each $\gamma\geq\beta$ let
$R_\gamma$ be the relation on $Z$ of lying in the same quasi-component
of $S_\gamma\cap W$. Each $R_\gamma$ is closed in $Z^2$, since a
clopen set distinguishing a pair distinguishes an open rectangle
of pairs. Also
$$
\{(x,y)\in Z^2:x\sim y\} =
\bigcup_{\beta\leq\gamma<\omega_1} R_\gamma.
$$
Indeed every witness lies in some $S_\gamma$, and enlarging it
preserves failure of clopen separation. Conversely $S_\gamma\cap W$
itself is an allowed witness. Each $R_\gamma$ is nowhere dense.
A nonempty open rectangle inside it would put a nonempty open subset
of $Z$ inside a single weak class, impossible by density, closedness
of that class in $W$, and the property of $P$.

In the tree construction in §4 impose one more dense requirement
for each $\gamma$. At some level, products of closures of distinct
leaves must miss $R_\gamma$. To achieve this first split all leaves,
then shrink the new opens for the finitely many pairs in turn,
using the open dense complement of the relation. This is possible
at arbitrarily high levels. The requirements for a fixed $\gamma$
are preserved for descendants of distinct leaves. To handle two
branches that split later, require such a level **above each given
integer** for each $\gamma$. There are still only $\aleph_1$ requirements.
The resulting Cantor set has the stated property.

For the retraction, write this Cantor set as $H$ and take any
second-countable $T$ with $H\subseteq T\subseteq W$. Each clopen
subset $A$ of $H$ is the trace of a clopen subset of $T$. For each
$x\in A$, separate it by clopens in $T$ from each point of
$H\setminus A$, then take a finite intersection by compactness of
$H\setminus A$. A finite union of the resulting neighbourhoods covers
$A$ by its compactness and has the required trace. Extend each binary
coordinate of a homeomorphism $H\to 2^{\mathbb N}$ this way. Their
product followed by the inverse homeomorphism gives the retraction.
These retractions cannot all be chosen compatibly. Compatible choices
would give a map on $W$ continuous on every convergent sequence with
its limit, since we could add that countable set to $H$. First
countability would give a retraction of the connected $W$ onto $H$.

### The dichotomy and the local path question

If $W$ is one weak class, countable assembly gives alternative 1.
Otherwise the last construction gives alternative 2. They are
exclusive. If a connected second-countable $D\subseteq W$ met $H$
in two distinct points, the retraction on $D\cup H$ would map $D$
onto a connected subset of $H$ containing both, which is impossible.

Consequently $X$ is locally path connected if and only if for every
connected open $W$ and every Cantor set $H$ in $W$, **some two
distinct members of $H$ can be joined inside $W$ by a connected
second-countable subspace**. For sufficiency, the dichotomy gives
alternative 1 on each $W$, and [the earlier crossing argument](collective-separation.md)
then gives local path connectedness. For necessity use path images.
One may even ask only that some two points of each $H$ fail to be
separated by clopens in some second-countable subspace of $W$
containing the pair. Adding $H$ would preserve the failure of
separation and contradict any retraction in alternative 2.

### A version without open colouring

The dichotomy itself holds under $\mathsf{MA}_{\aleph_1}$ if one
assumes $w(X)\leq\aleph_1$. Here is a direct proof that does not
locate $H$ over a separating overlap.

Suppose there are two weakly inequivalent points. Take a continuum
in $W$ joining them, using a finite overlapping chain of connected
open sets with closures in $W$. It cannot be covered by countably
many weak classes, by Sierpiński's theorem. Delete the union of
the relatively open sets covered by countably many weak classes.
As in §4 a nonempty compact $P$ remains, on which each weak class
is nowhere dense.

Enumerate a separating family of continuous real functions on $X$
of size at most $\aleph_1$ along an increasing sequence of countable
coordinate families. Start by saturating $P$ and isolating a countable
dense subset of $P$ in singleton fibres. Write $p_0$ for this first
projection and $M=p_0[P]$. The singleton locus in $M$ is dense,
and its complement is covered by at most $\aleph_1$ closed nowhere
dense sets. Indeed take the overlaps of images of closures of pairs
of basic open sets with disjoint closures. As in §1, every
second-countable subspace lies in the singleton locus at some later
stage. Each real function used in the zero tests depends on countably
many coordinates of the compact embedding.

Identify the singleton locus in $M$ with its lift $Z\subseteq P$.
The relations $R_\gamma$ above are closed nowhere dense on $Z^2$,
so their closures are nowhere dense on $M^2$ by density of $Z$.
Run the binary tree construction in the compact metric space $M$,
avoiding both the closed sets covering the exceptional points and
the closures of the relations on pairs. There are no isolated points
in $M$, since an isolated point would have a singleton fibre open
in $P$ and lie in a weak class. Martin's axiom gives the desired
Cantor set, which lifts homeomorphically into $P$ over the singleton
locus. The retraction argument is unchanged.

## 6. The gap

For a fixed arc the proof needs a common second-countable subspace on
the unmarked fibres and countably many classes for the marked ones.
Having a separately chosen metrizable space for each of uncountably
many fibres gives no common bound on the stages needed to capture them.
The attachment list is countable **per class** and the proof needs
their combined list to fit into one stage. The obstruction in §4 leaves
open whether every possible choice of quotient and arc can defeat
both the avoidance argument and the attachment construction.

This note was written by Codex (OpenAI's AI model) working under the
direction of David R. MacIver.
