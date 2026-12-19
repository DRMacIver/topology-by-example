# Compact lifts, limits of fibres and the Cantor obstruction

**Research note, 18 December 2026.** This continues
[the second-countable crossing argument](second-countable-crossings.md).
The [Lean proofs](volume-one/crossings/research.md) cover the compact
lift lemma in §1 and the Suslinian-fibre theorem in §4, with some
changes to the arguments. The other deductions here are informal.
No general exclusion or change to the Volume 1 table is claimed.

Assume OCA and $\mathsf{MA}_{\aleph_1}$. Let $X$ be a locally connected
perfectly normal compact Hausdorff space. Call it *rim-metrizable* if
it has a base of open sets with metrizable boundaries.

**Results.** A continuous map to a metric space with Suslinian fibres
suffices for local path connectedness (§4). A Suslinian continuum
contains no uncountable family of pairwise disjoint nondegenerate
subcontinua. Section 6 extends this argument to metrizable fibres
with a uniform finite bound on repeated splitting into continuum
many disjoint subcontinua. Neither result needs a boundary hypothesis.

In the rim-metrizable case, or under the iterated boundary condition
of §5, either of the following additional hypotheses suffices.

* There is a continuous map to a metrizable space with metrizable
  fibres. A more general version allows fibres all of whose
  subcontinua contain dense connected second-countable subspaces.
* Every continuum of convergence in $X$ is metrizable. Here a
  continuum of convergence is the limit in the Vietoris topology
  of a sequence of continua each missing the limit. It suffices
  that every such limit have a dense connected second-countable
  subspace.

The second condition is inspired by [Daniel and Kennaugh,
*Concerning Metrizable Continua of Convergence*, Definition 2.2
and Theorem 4.2](https://topology.nipissingu.ca/tp/reprints/v27/tp27109.pdf).
They study a decomposition using separable subcontinua. In our
setting all subspaces are separable. We use a different relation,
joining points by connected second-countable subspaces.

More generally a counterexample must defeat at least one of two
operations at each suitable projection. One is finding compact
metrizable sets which together meet its nontrivial fibres. The other
is connecting points **within one fibre** by witnesses allowed to
range throughout the given neighbourhood. Section 7 gives precise
alternatives, including a necessary condition over a fixed arc when
all fibres are metrizable. Section 8 treats open restrictions via
continuous selections. Section 9 discusses the limits of these tests.

## 1. What is needed from an arc

Fix a connected open $W\subseteq X$. Write $x\equiv y$ if $x,y$
lie in a connected second-countable subspace of $W$. As in
[§1 of the preceding note](second-countable-crossings.md), the classes
are closed in $W$, and a countable union of second-countable subspaces
of $X$ is second countable. In particular if a continuum $K\subseteq W$
has a dense connected second-countable subspace, its whole point set
lies in one class.

Let $p:X\to Y$ be a continuous surjection onto a compact metric space
with connected fibres $F_y$. Take an arc $L\subseteq Y$ with
$p^{-1}(L)\subseteq W$. Suppose

1. each $F_y$ for $y\in L$ lies in one class, allowing a different
   class at every $y$,
2. there are countably many compact metrizable $K_n\subseteq X$
   such that every non-singleton $F_y$ over $L$ meets some $K_n$.

**Compact lift lemma.** Every prescribed countable subset of
$p^{-1}(L)$ lies in a connected second-countable subspace of $W$.

We need only that the $K_n$ meet the fibres. Neither a continuous
choice of representatives nor containment of the fibres in the
$K_n$ is assumed. This differs from the earlier construction, which
could handle only countably many classes outside a common
second-countable subspace.

**Construction.** Intersect each $K_n$ with $p^{-1}(L)$, and write
$A_n=p[K_n]$. Take as a starting subspace the union of the $K_n$,
the whole lift of $L\setminus\bigcup_n A_n$ and the prescribed
points. The lift here has singleton fibres and embeds into $Y$ by
closedness. Thus the starting subspace is second countable. We will
add countably many connected second-countable witnesses using 1.

* For each pair $n,m$, including $n=m$, choose a countable dense
  subset of
  $$
  \{(x,x')\in K_n\times K_m:p(x)=p(x')\}.
  $$
  Join each selected pair by a witness in $W$.
* For each prescribed point over $\bigcup_n A_n$ join it to one
  representative already in a $K_n$ over its image.
* Identify $L$ with $[0,1]$. For each endpoint $a\in A_n$ of a gap
  $J$ of $L\setminus A_n$, take a sequence of points in $J$ tending
  to $a$ and choose one point of the starting subspace over each
  term. Pass to a convergent subsequence in $X$, possible by compactness
  and first countability. Join its limit in $F_a$ to a point of
  $K_n\cap F_a$ by another witness. There are only countably many
  such instructions.

Call the union $T$. It is second countable and lies in $W$.

**Connectedness.** Any continuous map $T\to\{0,1\}$ takes equal
values at the two coordinates of every selected pair. Equality is
closed, so density gives equality on every pair in the displayed
sets. Thus the colouring of the starting subspace descends to a
function $c:L\to\{0,1\}$. Its restriction to each $A_n$ is continuous
by the compact quotient $K_n\to A_n$. It is continuous at every
point outside the union, even along sequences from the union, by
closedness of $p$ and uniqueness of the lift there.

The intersection $D$ of the closures of the two colours is compact
and contained in $\bigcup_n A_n$. If nonempty, Baire gives a relatively
open interval $I$ in $L$ meeting $D$ with $I\cap D\subseteq A_n$ for
some $n$. Shrink $I$ about one such point so $c$ is constant on
$I\cap A_n$. Each component of $I\setminus A_n$ has constant colour
since it misses $D$. At least one of its ends lies in $I\cap A_n$.
The subsequence chosen at that gap end is eventually over this
component and the added connection forces its colour to equal the
colour at the end. All of $I$ has one colour, a contradiction.

Hence $D$ is empty and $c$ is constant. Every added witness meets
the starting subspace, so the colouring was constant on $T$.

**Two refinements.** The same proof ties the prescribed points by
quasi-components if 1 only asserts weak equivalence. Use witnesses
in which clopens cannot separate the marked pair. The colour on
additional unmarked points need not be controlled. The countable
assembly argument in [§5 of the preceding note](second-countable-crossings.md)
then applies when the construction works for all pairs in $W$.

Also, the assertion about $L$ works for a compact connected locally
connected metric space in place of the arc. Use a countable base of
connected open sets $I$. Whenever $I$ meets $A_n$, each component
of $I\setminus A_n$ has relative closure meeting $I\cap A_n$. The
components are open and there are only countably many. Use a sequence
from each component at one such contact, and in the Baire argument
choose $I$ basic.

## 2. Supplying the compact lifts

Use the [monotone projections](locally-connected-separating-fibres.md)
$p_\alpha:X\to Y_\alpha$ with increasing singleton loci $S_\alpha$.
We may prescribe countably many initial real coordinates, saturate
$W$ and give two marked points inside it singleton fibres. The
projection of a countable dense set of singleton points is dense
at each stage. Write $E_\alpha$ for the exceptional centres.

By the [three-patch theorem](../lean/TopologyByExample/Theorems/OpenColouringFibres.lean)
there is a countable cover of $E_\alpha$ by overlaps
$p_\alpha[A]\cap p_\alpha[B]$ for disjoint closed sets $A,B$ in $X$.
For each such pair, cover $A$ by finitely many basic open sets with
closures missing $B$. Any connected fibre meeting both patches
meets one of the boundaries. For rim-metrizable $X$ these boundaries
are precisely the compact metrizable sets required in §1.

More generally it suffices that the boundaries be countable unions
of compact metrizable pieces. In the present setting a compact
space of this form is itself metrizable by the countable network
argument. One may instead check the compact lift condition only
over particular arcs, without any global assumption on boundaries.

## 3. Controlling the fibres

### Metrizable fibres

Given a map to a metrizable space, its image is compact metric.
Include coordinates for this map in the initial projection. Every
new fibre is a subcontinuum of one original fibre. Thus if the
original fibres are metrizable, condition 1 holds on every arc
inside $p_\alpha[W]$ by saturation of $W$. The same reasoning applies
under the more general first hypothesis in the introduction.

### Continua of convergence

Suppose every continuum of convergence in $X$ has a dense connected
second-countable subspace. For **each** of these projections $p$ there
are only countably many centres $y\in p[W]$ whose fibres meet more
than one class in $W$.

First take $a,b\in F_y$ in different classes. There are closed
neighbourhoods $A,B$ of $a,b$ with
$$
p[A]\cap p[B]=\{y\}.
$$
Otherwise take shrinking neighbourhood bases at $a,b$ inside $W$,
also restricting the $n$-th neighbourhoods to project within
$1/n$ of $y$. We obtain other centres $y_n\to y$ whose fibres meet
both neighbourhoods. We may take the centres distinct. In the
Vietoris hyperspace pass to a convergent subsequence of $F_{y_n}$.
Indeed this hyperspace is compact, and first countable since every
closed set in $X$ has a countable outer base and a countable dense
set. Its limit is a continuum $K\subseteq F_y$ containing $a,b$.
It misses every $F_{y_n}$, so is a continuum of convergence. Our
assumption would place $a,b$ in the same class, a contradiction.

Every fibre meeting more than one class meets at least three, since
the classes are relatively closed and the fibre is connected. Take
three representatives. At each representative intersect the two
neighbourhoods just obtained for the corresponding pairs, refining
to pairwise disjoint closed neighbourhoods. All pairwise projected
overlaps are singletons. Apply the open-colouring theorem
for countable overlaps to these centres to obtain the countability
assertion.

### Finishing both arguments

At a stage on the club from [the individual cut argument](locally-connected-separating-fibres.md),
none of the exceptional centres locally separates the image.
In the second case avoid the countable list of centres just obtained
by the path approximation and Baire argument there. In the first
case there is no list to avoid. In either case take an arc in the
image of the resulting path between the distinct marked points.
Now §§1–2 give the required connected second-countable subspace
inside $W$. Since $W$ and the marked points were arbitrary, the
[earlier crossing criterion](collective-separation.md) gives local
path connectedness.

## 4. A projection with Suslinian fibres suffices

**Theorem.** Suppose there is a continuous map from $X$ to a metric
space such that no one fibre contains an uncountable disjoint family
of nondegenerate subcontinua. Then $X$ is locally path connected.
There is no boundary hypothesis here. The size restriction is imposed
separately inside each fibre, even if there are continuum many fibres.

Include this map in the initial coordinates. Every nontrivial fibre
of each $p_\alpha$ is now a Suslinian continuum, hence metrizable by
[Banakh, Fedorchuk, Nikiel and Tuncali, Corollary 4](https://arxiv.org/pdf/0903.0813#page=6)
since $\mathsf{MA}_{\aleph_1}$ implies the Suslin Hypothesis. This
supplies condition 1 of §1. We construct the compact sets for 2.

Fix $p=p_\alpha$ and a path $\gamma:I\to p[W]$ joining the images of
the marked points, where $I=[0,1]$. We can require that every rational
time maps outside $E_\alpha$. Indeed for each closed overlap and each
given interior time, missing the overlap there is open dense in the
Polish space of paths with these endpoints. In a small connected open
neighbourhood of the value, replace a short segment by a path through
a point off the nowhere dense overlap, scheduling that visit at the
given time. Apply Baire. The endpoints are already singleton centres.

For one of the countably many overlaps take
$$
 C=\gamma^{-1}(p[A]\cap p[B]).
$$
This is a compact nowhere dense set of times, hence zero-dimensional.
Choose a continuous $h:X\to I$ equal to zero on $A$ and one on $B$.
Each $F_{\gamma(t)}$ for $t\in C$ maps onto $I$ by connectedness. Go
to a stage $\beta>\alpha$ at which $h$ factors through $p_\beta$ and put
$$
 R_\beta=X\setminus S_\beta,\qquad
 D_\beta=\{(t,r)\in C\times I:\exists x\in R_\beta,\
 p(x)=\gamma(t),\ h(x)=r\}.
$$
This is $F_\sigma$ by compactness on the closed pieces of $R_\beta$.
For each fixed $t$ its vertical section is countable. Indeed each
height present gives a nontrivial connected $p_\beta$-fibre contained
in $F_{\gamma(t)}$ at that height, disjoint from those at other heights.

**Choosing the heights.** More generally, meagre vertical sections
suffice. For a closed piece $D$ of $D_\beta$ the maps $g\in C(C,I)$
whose graphs miss $D$ form an open dense set in the uniform topology.
For density, at each time choose a nearby value outside the closed
section of $D$. This constant choice still works and stays close to the
original map on a small clopen neighbourhood. Use a finite disjoint
clopen refinement. Baire gives a continuous $g$ avoiding all the pieces.
We can even require its range to lie in any given nonempty open
subinterval, by starting in that open set of maps.

Now take
$$
 K=\{x\in X:\exists t\in C,\ p(x)=\gamma(t),\ h(x)=g(t)\}.
$$
It is compact, meets every required fibre and lies in $S_\beta$, hence
is metrizable. Repeating for the countable overlap cover gives 2 along
an arc between the endpoints in the path image. The zero-dimensional
sets in this proof were sets of **times**. We did not assume that the
arc itself meets the exceptional set in a zero-dimensional set.
The conclusion follows by §1 and the crossing criterion.

## 5. Iterating the boundary construction

There is a different way to dispense with rim-metrizability in §2.
It requires no bound on the number of disjoint subcontinua in a fibre.

**Theorem.** In either of the two results at the start of this note
we can replace rim-metrizability by the following recursive condition.
Allow a compact set to have rank zero if it is metrizable. At ordinal
rank $\xi>0$ allow compact sets with a relative open base whose
relative boundaries have ranks strictly below $\xi$. Require that
$X$ have some rank. In particular it suffices to have finite small
inductive dimension, or the corresponding transfinite inductive
dimension. We use only the indicated base condition.

The construction also works if just $p^{-1}(L)$ has such a rank,
for an arc satisfying condition 1 of §1. Write $K_\varnothing=p^{-1}(L)$.
Build a countable tree of compact sets $K_v$, with children contained
in their parent and of strictly smaller rank. Write $A_v=p[K_v]$.
At node $v$ take a stage $\beta_v\geq\alpha$ saturating $K_v$,
so every $p_{\beta_v}$-fibre through $K_v$ is contained in $K_v$.
At rank zero choose it also making every point there singleton.
Include in the starting subspace the set
$$
 T_v=K_v\cap S_{\beta_v}.
$$
For positive rank take the countable closed overlap cover for
$p_{\beta_v}$. For each disjoint pair of patches use the finite
boundary construction of §2 **inside** $K_v$, restricting both
patches to $K_v$. Use the resulting nonempty boundaries as children.
Thus each nontrivial $p_{\beta_v}$-fibre in $K_v$ meets a child.
This uses saturation and connectedness. In particular
$$
 y\in A_v\setminus\bigcup_{w\text{ child of }v} A_w
 \quad\Longrightarrow\quad
 \varnothing\ne K_v\cap F_y\subseteq T_v.
 \tag{1}
$$

There is no infinite branch since ordinals cannot decrease forever.
Consequently $T_v^*$, the union of the $T_u$ over the subtree rooted
at $v$ including $v$, maps onto $A_v$. The whole starting subspace
$T_\varnothing^*$ together with the prescribed points is second
countable. Join a countable dense set of pairs with equal $p$-image
in its square using 1 of §1. For every gap end of every $A_v$ make
the same subsequence attachment as in §1, joining the limit to a
representative in $T_v^*$ at that end. All additions are countable
in number.

As before a clopen colouring descends on the starting subspace to
a function $c$ on $L$. At every $y$ as in (1) its restriction to
$A_v$ is continuous at $y$. Otherwise representatives of the opposite
colour in $T_v^*$ would accumulate in $K_v\cap F_y$, all of which
is present and has colour $c(y)$. Compactness of $K_v$ gives the
accumulation point.

Suppose the common boundary $D$ of the colours is nonempty. Among
nodes for which some open interval $J$ satisfies
$\varnothing\ne J\cap D\subseteq A_v$, choose one of least rank.
The root is eligible. The closed images of the children cannot cover
$J\cap D$, since Baire would give an eligible child. Choose a point
of $J\cap D$ outside all those images. By (1) shrink $J$ about it
so that $c$ is constant on $J\cap A_v$. The attachments for $A_v$
force the same colour throughout $J$, a contradiction as in §1.

This argument needs continuity on a closed image only at a point
outside the images of its children. Requiring a compact metrizable
lift at every node would miss that possibility.

## 6. Iterating the height construction

In fact §4 works over a whole compact set of centres, in any dimension.
Parametrize that set by a continuous image of Cantor space. One way to
do this is to subdivide it recursively into finite closed covers of
shrinking mesh and to index each cover inside the corresponding clopen
piece of Cantor space by a finite clopen partition. The nested images
at each branch determine the required surjection. Repeated visits to
the same centre cause no problem since we seek a compact set meeting
the fibres. We can therefore use the graph argument at each of several
successive stages.

For a continuum $F$, define the following tests for finite $j$.

* $H_0(F)$ means that $F$ is nondegenerate.
* $H_{j+1}(F)$ means that $F$ contains continuum many pairwise disjoint
  subcontinua satisfying $H_j$.

Each test passes up to larger continua. Failure of $H_1$ allows the
use of the cardinal bound from §4 for the height sections, since an
uncountable $F_\sigma$ subset of the interval contains a Cantor set.
For higher tests we need to keep track of closed pieces explicitly.

**Theorem.** Suppose there is a continuous map to a metrizable space with
metrizable fibres, and some finite $n\geq 1$ such that no subcontinuum
of any fibre satisfies $H_n$. Then $X$ is locally path connected.
The metrizability assumption here supplies condition 1 of §1. The
construction of the tree of representatives below does not require it.

### A finite sequence of exceptional sets

Start at a projection $p_0$ incorporating the given map. In this
section the subscripts $0,\ldots,n$ indicate a finite subsequence
of stages of the tower. At each $i<n$ choose the countable compact
overlaps $O_{ik}$ covering $E_i$ and a height $h_{ik}:X\to I$ separating
the two patches of each overlap as in §4. Take $p_{i+1}$ sufficiently
late that all these heights factor through it. Write $q_i:Y_{i+1}\to Y_i$
for the bonding map and $u_{ik}$ for the height on $Y_{i+1}$.

Set $B_n=E_n$. Working backwards, put
$$
 M_{ik}=\{(q_i(z),u_{ik}(z)):z\in B_{i+1}\}.
$$
Include $y$ in $B_i$ if for some $k$ with $y\in O_{ik}$ the vertical
section $M_{ik}(y)$ is nonmeagre in $I$. All these sets $B_i$ and
$M_{ik}$ are $F_\sigma$. Indeed continuous images preserve this
property here by compactness. For a countable union of compact pieces,
a section is nonmeagre exactly when some one piece contains a whole
nondegenerate closed rational interval in that section. For a fixed
piece and interval this is a closed condition on $y$.

Induction gives
$$
 y\in B_i \quad\Longrightarrow\quad
 H_{n-i}(p_i^{-1}(y)).
 \tag{2}
$$
For each of continuum many different heights choose one witnessing
$z\in B_{i+1}$. Its fibre satisfies the preceding test and distinct
heights give disjoint fibres. In particular the continua at every
level of this finite construction can be taken to be actual projection
fibres, with each group of siblings witnessed by a single height.

### What happens outside these sets

For every compact $P\subseteq Y_i\setminus B_i$ we can build the
tree of §5 starting at $K_v=p_i^{-1}(P)$, using $p_i$ at this node
and with at most $n-i$ more generations. For $i=n$ the whole of
$K_v$ is already in $S_n$, so the tree has just one node.

Suppose this has been shown at $i+1$. For each $k$ parametrize the
nonempty compact $P\cap O_{ik}$ by a map $a$ from Cantor space.
Apply §4 to the pullback of $M_{ik}$ by $a$ in the first coordinate.
This gives a continuous $g$ with $(a(t),g(t))\notin M_{ik}$ everywhere.
The compact set
$$
 Q=\{z\in Y_{i+1}:\exists t,\ q_i(z)=a(t),\ u_{ik}(z)=g(t)\}
$$
maps onto $P\cap O_{ik}$ and misses $B_{i+1}$. Apply the assertion
at $i+1$ to $Q$.

Use these $p_{i+1}^{-1}(Q)$ as children of $K_v$. They are contained
in it, and every nontrivial $p_i$-fibre in $K_v$ meets a child. This
gives (1) with respect to the original $p_0$, which is all that §5
requires. In particular the singleton fibres over $Q$ are dealt with
at the child itself. Their union need not be compact, so one cannot
simply claim a compact metrizable lift at the end of the induction.

By (2) and the hypothesis of the theorem $B_0$ is empty. Apply the
construction to an arc $P=L$ between the projected endpoints in
$p_0[W]$. Section 5 now gives the connection. The result follows as
before.

For instance the hypothesis with $n=2$ permits the product of a
Cantor set and an interval as an original fibre, since each of its
subcontinua lies in one interval. Even a connected example exhibiting
the distinction is the cone on the Cantor set. Continuum many disjoint
shortened rays witness $H_1$, but a subcontinuum witnessing $H_1$
must contain the vertex, since the punctured cone projects to the
Cantor set with interval fibres.

## 7. What a failure would have to look like

Suppose $s,t$ belong to different classes in $W$. In particular we
can take **any two distinct points** of a Cantor set that retracts
from every second-countable subspace of $W$ containing it. Indeed
adjoining the Cantor set to a putative connection would still give
a second-countable subspace, and the retraction would send the
connection to a connected subset of the Cantor set containing both
points. We may even put the entire Cantor set in the initial
singleton locus. Fix any projection
$p=p_0$ from the club in §3 with the specified initial data. Put
$V=p[W]$. Call a centre in $V$ mixed if its fibre meets more than one
class. There are two possibilities.

### More than $\aleph_1$ mixed centres

Except at countably many mixed centres, $F_y$ contains a continuum
of convergence meeting different classes. Indeed the singleton
overlap proof of §3 works at each centre where no such limit exists,
and the three-patch lemma applies to just those centres.

Each such limit meets more than $\aleph_1$ classes. Otherwise the
[closed cover argument and Sierpiński's theorem](second-countable-crossings.md)
would give a countable partition of a continuum into at least two
nonempty closed sets. It is nonmetrizable by the definition of the
classes. We obtain more than $\aleph_1$ pairwise disjoint such
continua of convergence in distinct fibres.

### At most $\aleph_1$ mixed centres

Take an arc $L$ joining the projected endpoints in $V$ and missing
all mixed centres. This is possible by the individual nonseparation
property and $\mathsf{MA}_{\aleph_1}$ applied in the Polish path
space, as in [§3 of the crossing argument](second-countable-crossings.md).
We first isolate a compact subset of this **one arc** which works
for all later stages.

Say a compact $P\subseteq L$ admits a tree if there is a countable
well-founded tree as in §5, with compact root mapping onto $P$, all
children contained in their parent and (1) holding at every node
for some stage at that node. Ranks can be assigned by taking the
supremum of the child ranks plus one for each child, starting with
zero at the leaves. The proof of §5 used only these properties.
In particular every compact metrizable lift gives a one-node tree.
The property passes to compact subsets of $P$ by intersecting every
node with their full preimage and discarding empty nodes.

If $E_0\cap L$ could be covered by countably many such compact sets,
we could hang their trees below a root $p^{-1}(L)$ using $p$ there.
Condition (1) holds at this root because all the nontrivial fibres
are accounted for. This contradicts the choice of $s,t$.

Consequently one compact overlap in $L$ cannot be covered this way.
Delete the union of the relatively open parts of that overlap which
can be so covered. The deleted union still has such a cover by second
countability. What remains is a nonempty compact $P$ with no nonempty
relatively open part admitting such a cover. Singletons have lifts,
so $P$ is perfect. It is nowhere dense in $L$ if the overlap has no
interval there. We need no such assumption. By closed cover compression
on compact pieces, even $\aleph_1$ compact sets admitting trees cannot
cover a nonempty open part of $P$.

Two consequences follow already.

* For every finite sequence of projections as in §6, $B_0$ is dense
  in $P$. Otherwise a compact relative neighbourhood in $P$ missing
  $B_0$ admits a tree. In particular (2) gives arbitrarily deep
  finite families of disjoint continua in fibres above every open
  part of $P$.
* A minimal closed $K\subseteq p^{-1}(P)$ mapping onto $P$ has no
  nonempty relatively open metrizable subspace. Otherwise a compact
  metrizable neighbourhood in $K$ would project onto a set containing
  a nonempty open part of $P$, by minimality. Such a $K$ exists by
  compactness applied to decreasing chains. This is compatible with
  finding a second-countable lift on a comeagre part of $P$, as in
  [the Cantor tests, §4](cantor-crossing-tests.md).

### Uniformity inside the fibres

There is a stronger conclusion if the fibres over $L$ are metrizable.
Fix any continuous $h:X\to I$ separating the patches of the chosen
overlap. In §6 use just this overlap and this height at the first
step, since we are working over $P$. Fix any nonempty open interval
$J\subseteq(0,1)$. At step zero only count the nonmeagreness of
$M_{0}(y)\cap J$. In the proof outside $B_0$ we can require the
graph to take values in $J$, so the argument is unchanged on $P$.

For **every** $n\geq 1$, every such choice of stages and heights,
and every nonempty relatively open $U\subseteq P$, there exist a
Cantor set $C\subseteq U$, a closed nondegenerate interval $J'\subset J$
and a single compact piece $D\subseteq B_1$ such that
$$
 C\times J'\subseteq\{(q_0(z),u_0(z)):z\in D\}.
 \tag{3}
$$
In particular at each $(y,r)$ in this rectangle there is an entire
nontrivial $p_1$-fibre over $y$ at height $r$ satisfying $H_{n-1}$.
For $n=1$ we can use one of the original overlaps at stage 1 as $D$,
so all the fibres meet the same two disjoint closed patches.

To prove this, $B_0\cap U$ must be uncountable. If it were countable,
pass to one further stage $\lambda$ making every point of the
corresponding countably many metrizable $p$-fibres singleton. In
the backwards induction replace the last set $E_n$ by
$p_n[R_\lambda]\subseteq E_n$. This is still $F_\sigma$. At the
leaf over a compact set missing this replacement, take $S_\lambda$
instead of $S_n$, which again includes the whole leaf. The sets in
the recursion only shrink. No point over any of the listed centres
can remain at the last stage of the recursion, hence none of the
listed centres remain in the revised $B_0$. A compact relative
neighbourhood in $U$ now admits a tree, a contradiction.

Exhaust $U$ by compact sets and $B_1$ by countably many compact
pieces. For each piece and rational closed subinterval of $J$ the
rectangle condition on a single $y$ is closed. The resulting countably
many compact sets of centres cover $B_0\cap U$ and are contained in it
when restricted to $U$ in this way. One is uncountable, giving (3)
by the perfect set theorem.

The quantifiers in (3) matter. The arc, $P$ and the original overlap
stay fixed. The Cantor subset and interval may change with the stages.
Indeed for each fixed $y$ the entire metrizable fibre $F_y$ eventually
lies in a singleton locus. No single $y$ can work at every sufficiently
late first step.

## 8. Trying continuous selections instead

For the obstruction $P$ of §7 we can still ask for a closed subspace
$Z\subseteq p^{-1}(P)$ such that $f=p|Z$ maps openly onto $P$.
One can use any nonempty relatively open compact piece in place of
$P$. Here is an exact test for a uniform supply of representatives
in the open case. The test in fact works for any compact metric
target $P$ and closed $Z\subseteq X$ with an open continuous
surjection $f:Z\to P$.

Order the open sets $U\subseteq Z$ with $f[U]=P$ by inclusion,
smaller meaning stronger. Two are compatible if their intersection
still maps onto $P$. Under our standing assumptions these are
equivalent.

1. This order has the countable chain condition.
2. At one stage $\beta$, $S_\beta\cap Z$ is dense in **every** fibre
   of $f$, meaning that its intersection with that fibre is dense there.
3. Every such $U$ contains a compact metrizable set mapping onto $P$,
   and a countable family of these compact sets suffices for all $U$.

**1 implies existence in 3.** First suppose $P$ is zero-dimensional.
For each real coordinate of the tower and each positive integer $m$,
it is dense to require oscillation at most $1/m$ on each fibre in
the closure of the condition. Indeed, inside $U$ take small open
sets with closures in $U$ and small coordinate oscillation on their
closures. Their images cover $P$ by open sets. Use a finite disjoint
clopen refinement, restricting one chosen small open set to the
preimage of each clopen cell and taking the union. There are at most
$\aleph_1$ dense requirements. Apply Martin's axiom below an initial
condition with closure in $U$, available by the same refinement.
Intersect the closures from the filter. Compactness in each fibre
gives a lift, and separation by the coordinates makes the lift
one-to-one, hence a section.

**A countable family of conditions below all conditions.** For any
compact metric $P$, take the Vietoris closure of the family of minimal
closed lifts in the compact hyperspace of $Z$. Every nonempty open
set in this closure contains one of the form
$$
 \{K:K\subseteq U\}
$$
relative to the closure, for a condition $U$. Indeed, at a minimal
lift each of finitely many prescribed hits contains its entire fibre
*within that lift* over some point of $P$, by minimality. From the
upper neighbourhood remove the closed parts of those fibres outside
the respective hit sets. Any lift inside the result makes all the
required hits. Every condition contains a compact lift by openness
of $f$ and finite subcovering with small open sets whose closures
stay inside the condition. It then contains a minimal lift.

Thus the closure is ccc by 1, since compatible conditions admit a
common minimal lift in their intersection. It is compact first
countable as in §3, hence separable by
[Todorčević, Theorem 2.2](https://www.math.utoronto.ca/~stevo/Todorcevic_Structure5.pdf#page=3).
Take countable outer bases in $Z$ at a countable dense family of
lifts. These give a countable family of conditions such that every
condition contains one of them. This already gives the countable
assertion of 3 once we have existence in every condition.

**Passing to general $P$.** The ccc hypothesis passes to the
restriction over every nonempty closed subset of $P$. Extend a relative
condition by adding all fibres outside the subset, preserving
incompatibility. Hence the countable family just obtained is available
on each such restriction.

Take a surjection $a$ from Cantor space onto $P$ and pull the open
map $f$ back along $a$. The new projection to Cantor space is open.
Its domain is closed in the product of Cantor space and $Z$, so
at most $\aleph_1$ continuous real coordinates still suffice to
separate points. Its order of conditions is ccc. Indeed refine each
condition to the union, on a finite clopen partition, of relative
rectangles with one open set of $Z$ on each piece. This follows by
openness and the clopen refinement argument. For each partition
cell $D$, the corresponding open set must cover $a[D]$ under $f$.
Refine it on $f^{-1}(a[D])$ using the countable family there. There
are only countably many clopen partitions, so this gives countably
many refinements sufficient for all conditions.

The zero-dimensional argument now supplies a section in the pullback
of any original condition. Its projection into $Z$ is compact
metrizable and maps onto $P$. This proves 3.

**3 implies 2.** Pass to a common stage making all points of the
countable family of compact lifts singleton. For each relative open
set meeting a particular fibre, adjoin the complement of that fibre
to get a condition. One of the lifts lies inside it and must meet
the given open set in that fibre.

**2 implies 1.** The trace of each condition on the common
second-countable subspace still maps onto $P$. The restriction of
$f$ to this subspace is open, since the image of each relative open
trace equals the original open image by fibrewise density. Finitely
many members of a countable base inside the trace suffice to map
onto $P$. Equal finite choices force compatibility.

Consequently if we have an open restriction onto the $P$ in §7,
its order must have an uncountable antichain. The same is true over
any compact relative neighbourhood there. Incompatibility here means
that two opens have disjoint traces on **some** fibre which can
depend on the pair. Countable spread of $X$ only rules out much
more direct configurations. Openness by itself is also too weak
without the other assumptions, as the
[ternary example](cantor-crossing-tests.md) demonstrates.

## 9. Further reading and limits of the constructions

The following are the points of contact with the literature that
mattered in trying to remove the extra hypotheses.

* Daniel and Kennaugh, cited above, distinguish rim-metrizability
  from the metrizability of continua of convergence, with examples
  in both directions in §3. The two hypotheses play separate roles
  here. [Grispolakis, Nikiel, Simone and Tymchatyn, Theorem 1](https://www.cambridge.org/core/services/aop-cambridge-core/content/view/F15D82205ABE1D8B8222EBF18184ADEF/S0008439500012613a.pdf/div-class-title-separators-in-continuous-images-of-ordered-continua-and-hereditarily-locally-connected-continua-div.pdf)
  prove metrizability of irreducible separators for images of ordered
  continua. We have no such representation of $X$. The distinction
  between ordered arcs and ordinary paths also matters in this use
  of the literature.
* There is a simple product check. If $Z$ were a nonmetrizable
  connected example in the original class of spaces, $Z\times I$
  would still be in that class. Indeed any open set in the product
  is a countable union of open rectangles by grouping them according
  to a countable base in $I$, hence is $F_\sigma$. The slices at
  $1/n$ converge to the nonmetrizable slice at zero. Also the product
  could not be rim-metrizable. Finitely many basic open sets covering
  the bottom and missing the top even in closure would have boundaries
  whose union projects onto $Z$ by connectedness of each vertical
  interval. This would make $Z$ metrizable. Local path connectedness
  of the product would imply it for $Z$ by open projection.
* A one-dimensional metrizable fibre can pass **every** finite test
  $H_n$. Use the continuous decomposition of a pseudo-arc into
  pseudo-arcs with pseudo-arc quotient in
  [Smith, *On non-metric pseudo-arcs*, p. 386, Example 1, using
  Lewis's results](https://topology.nipissingu.ca/tp/reprints/v10/tp10211.pdf#page=3).
  Iterate inside each piece. Thus even a bound on the covering
  dimension of the individual fibres does not give the finite
  termination used in §6. The boundary assumption of §5 concerns
  the topology of a whole compact set across the fibres.
* The [zero-dimensional selection theorem of Michael, as presented
  by Repovš and Semenov](https://repovs.splet.arnes.si/files/2022/09/Continuous-Selections-of-Multivalued-Mappings-1998.pdf#page=55)
  applies to lower semicontinuous closed-valued maps into a completely
  metrizable space. It gives another proof of the existence of the
  lifts in §8 under condition 2, using the Polish trace of $U$ and
  parametrizing the target by Cantor space. A closed projection by
  itself gives upper semicontinuity of its inverse fibres. Even
  between compact metric spaces there need not be a section over
  Cantor space with connected fibres. For example, alternately assign
  the heights zero and one to the clopen shells around a fixed
  Cantor point according to the first digit where they differ from it.
  Above the point itself include the whole interval. The resulting
  closed subset of the product projects onto Cantor space and no
  choice is continuous at that point. A compact lift is still possible
  in this example, which is why §1 asks for so little.
* [The Hausdorff gap construction](hausdorff-gap-projections.md)
  gives a simultaneous test of the forcing and retraction arguments.
  The rectangle condition can hold to every finite depth along
  one tower, even with a fixed arc and the same initial overlap.
  In particular neither a compactness argument on the changing
  rectangles nor the individual retractions on the Polish stages
  suffice. The example fails eventual saturation of closed sets.
  [The two sphere constructions](cantor-crossing-tests.md) test
  the stronger retraction property and the passage from connected
  second-countable witnesses to paths separately.

The unresolved question even for metrizable fibres is how to use
eventual saturation to obtain representatives over a whole compact
set of centres, possibly via a well-founded tree. A direct countable
limit of §6 encounters an additional issue. The intersection of
countably many decreasing $F_\sigma$ sets need not be $F_\sigma$,
and meagre sections alone do not imply continuous graph avoidance
for more complicated relations. Indeed choose a copy of Baire space
inside Cantor space by taking the sequences with infinitely many
ones. This is a $G_\delta$ set $G$. Take a continuous surjection
$e:G\to C(2^{\mathbb N},I)$, available for every nonempty Polish
target by indexing nested countable open covers of shrinking diameter
with closures inside their parents. The graph of $t\mapsto e(t)(t)$
on $G$ is relatively closed in $G\times I$, hence $G_\delta$ in the
full product. Its sections are empty or singletons, yet it meets the
graph of every continuous map on Cantor space. Thus a limit argument
would have to use more of the structure of the actual projections.

Without the hypothesis on fibres there is the separate possibility
of many disjoint continua of convergence spanning different classes
in §7. None of these tests rules out that case in general.

This note was written by Codex (OpenAI's AI model) working under the
direction of David R. MacIver.
