# Dowker subspaces

Can a normal Hausdorff space that fails countable paracompactness embed in
an Eberlein compactum, a Corson compactum, or a proximal space? The classes
are [nested in this order](README.md#a-dowker-subspace-in-one-of-three-ambient-classes).
**None of the three unrestricted questions is settled here.** The most
general obstruction below applies even when the ambient space is noncompact.

| Ambient space | Additional condition ruling out a Dowker subspace $Y$ | Hypothesis |
| --- | --- | --- |
| Proximal | $Y$ has countable extent | ZFC |
| Proximal | $Y$ is locally compact with a countable scattered rank | ZFC |
| Corson compact | The ambient space is scattered | ZFC |
| Corson compact | $Y$ is locally compact and scattered | ZFC |
| Corson compact | $Y$ is locally compact and has weight at most $\aleph_1$ | $\diamondsuit^*$ |

There are also obstructions involving the representation, including one for
punctured hereditary families with **no bound on the sizes of supports**.
The [examples](examples.md#covering-properties-in-eberlein-compacta) explain
why it is important to check normality separately.

## Literature

I searched zbMATH Open, Crossref, OpenAlex and arXiv for Dowker spaces
in connection with proximality, Corson and Eberlein compactifications,
subspaces and covering properties. I found the following relevant results
but no direct answer to the three embedding questions.

* Almontashery and Szeptycki, [*Semi-proximal spaces and normality*](https://arxiv.org/abs/2311.00539),
  §2, give a consistent de Caux example and ask in Problem 1 whether a
  semi-proximal Dowker space can exist. That question concerns a game
  on the space itself. Here the winning strategy is on an ambient space,
  and a play may converge outside the subspace.
* Kemoto asked whether $\omega_1^\omega$ contains a Dowker subspace. This
  is recorded as TBE-OP-1294 in the [catalogue](../open-problems-survey/RANKED_OPEN_PROBLEMS.md).
  The space $\omega_1$ is proximal, and
  [countable products of proximal spaces are proximal](https://zbmath.org/1301.54041),
  so a positive answer would also answer the proximal question. The results
  on $\omega_1^\omega$ below are partial and leave the problem open.
* Dimov, [*An internal topological characterization of the subspaces of
  Eberlein compacts and related compacts – I*](https://arxiv.org/abs/1207.6802),
  Theorem 3.6 and Corollaries 3.15(a) and 3.22, gives characterizations by
  almost subbases, the locally compact one-point compactification result
  and hereditary covering properties. Gruenhage, [*A note on D-spaces*](https://arxiv.org/abs/math/0503275),
  Theorem 3.4, proves that Corson compacta are hereditarily D.
* Meta-Lindelöfness alone leaves room for Dowker spaces. K. P. Hart's
  [review](https://zbmath.org/0977.54028) of Balogh's
  [*Dowker spaces and paracompactness questions*](https://doi.org/10.1016/S0166-8641(00)00027-4)
  reports a hereditarily meta-Lindelöf, hereditarily collectionwise normal,
  hereditarily realcompact example.

## What the proximal game gives

Let $Y$ be a $T_1$ subspace of a proximal space. For every closed $F$ in
$Y$, [the game gives open expansions](../../lean/TopologyByExample/Theorems/Subspaces/Proximal.lean)
$V_F(t)\supseteq F$ indexed by finite lists in $Y$, with

$$
y\in\overline A\setminus F
\quad\Longrightarrow\quad
y\notin\overline{V_F(t)}\quad\text{for some finite list }t\text{ in }A.
$$

Use the ambient strategy to choose a uniform neighbourhood of $F$ at
each history, small enough for the current and preceding moves. Replay the
list, replacing alternate moves by nearby points of $F$ when possible.
If $y$ belonged to the closure of every expansion indexed by a list in
$A$, these replacements could be kept close enough to $y$ for a legal
play with $y$ in every prescribed ball. Choose the original moves
in $A$ using the $W$-strategy at $y$. They converge to $y$. The played
sequence must converge in the ambient space, and its unchanged subsequence
forces the whole sequence to converge to $y$ as well. The alternate
subsequence in $F$ contradicts closedness in $Y$.

Now let $F_n$ be decreasing closed sets with empty intersection. For
each list $t$ put $O(t)=\bigcup_n(Y\setminus\overline{V_{F_n}(t)})$.
The sets $O(t)$ for lists in $A$ cover $\overline A$. If no countable
$A$ suffices to cover a prescribed $S\subseteq Y$, recursively choose
$x_\alpha\in S$ for $\alpha<\omega_1$ outside every $O(t)$ from earlier
choices. The points are distinct. If there is an accumulation point,
take the shortest initial segment accumulating there. Some $O(t)$ from
that segment contains the point. The empty list cannot work since its
open set misses all the chosen points. Now $O(t)$ misses all points after
the largest index appearing in $t$. Removing the point at that index
preserves accumulation by $T_1$, contradicting minimality.

Thus if $S$ contains no uncountable subset closed and discrete in $Y$,
countably many lists suffice. Enumerate their expansions over all $n$ and
at step $k$ take the first $k+1$ entries and intersect those whose
closed-set indices are at most $k$. This gives
open $G_k\supseteq F_k$ with $S\cap\bigcap_k\overline{G_k}=\varnothing$.
Taking $S=Y$ proves countable paracompactness for countable extent,
without any normality hypothesis.

### A test for ladder systems

Let $\kappa$ be regular uncountable. Suppose any two closed sets in $Y$
of size at least $\kappa$ meet. Then **every sequence of such closed
sets has nonempty intersection**. Indeed, a closed discrete set
of size $\kappa$ would split into two disjoint large closed sets. For a
family with empty intersection the same recursion, of length $\kappa$,
would therefore stop with fewer than $\kappa$ points. The complements
of their open expansions cover $Y$. Each is closed and disjoint from a
large closed set, so regularity of $\kappa$ gives $|Y|<\kappa$.

Two applications use hypotheses verified in the papers. In §2 of
Almontashery and Szeptycki the sets $\omega_1\times [n,\omega)$ are
uncountable closed sets with empty intersection, and disjoint closed sets
cannot both be uncountable. For the spaces in the appendix of Rinot,
Shalev and Todorčević, [*A new small Dowker space*](https://arxiv.org/abs/2209.10504),
Claim A.1.1(4) gives a common limit point for any two sets of size
$\kappa$, at arbitrarily high levels. The unions of the first finitely
many levels are open by the ladder rule, and their complements have
size $\kappa$ and empty total intersection. These configurations exclude
even a proximal ambient space. The formal statement
`large_closed_inter_of_proximal` takes the closed-set hypotheses as inputs.

## Finite supports and scattered spaces

In a product of pointed metric spaces, every normal subspace consisting
of points of [finite support](../../lean/TopologyByExample/Theorems/Subspaces/FiniteSupport.lean)
is countably paracompact. The points of support size at most $k$ form a
closed set. Suppose the common intersection of the closures of the open
expansions already misses all smaller supports. In that intersection the
points of support size $k$ form a closed set $S$. Around each point of
$S\cap F_n$ require all its active coordinates to stay active and within
$1/(n+1)$ of their values. On $S$ this forces equality of supports. A
point of $S$ meeting these unions for every $n$ would be the limit of
witnesses in $F_n$, which is impossible. Normality now lets us tighten
the expansions to miss the rest of $S$ in their common closure intersection.
Diagonal finite intersections handle all $k$.

There are two useful sources of such representations.

* In a [scattered Corson compactum](../../lean/TopologyByExample/Theorems/Subspaces/Scattered.lean)
  one can choose a point-finite separating family of clopen sets. Call a
  clopen piece good if it admits such a family. If the good pieces do not
  cover the compactum, isolate a point of their closed complement in a
  clopen neighbourhood. The remainder of that neighbourhood has a
  point-countable clopen cover obtained by testing differences from the
  isolated point in Corson coordinates. Apply [Alster's refinement
  argument](../../content/theorems/corson-compact-scattered-implies-eberlein-compact.md).
  Each resulting clopen is good by compactness, and point-finiteness lets
  the families be combined, a contradiction. Take the indicators.
* In a locally compact Hausdorff subspace of a proximal space, suppose
  there is a rank into a countable well-order such that near each point
  every other point has smaller rank. [The game](../../lean/TopologyByExample/Theorems/Subspaces/ProximalHull.lean)
  gives countably many choices per finite set whose stable sets are
  closed, using the relatively discrete rank levels. A [cardinal
  induction](../../lean/TopologyByExample/Theorems/Subspaces/RankRefinement.lean)
  shrinks compact clopen neighbourhoods of the points to a point-finite
  family. Its indicators [give an embedding](../../lean/TopologyByExample/Theorems/Subspaces/ProximalRanks.lean).
  The rank condition separates points and compactness of each neighbourhood
  recovers the topology.

For the local version of the first result, an open cover of a subspace
of a Corson compactum admits a [refinement by ambient cozero sets](../../lean/TopologyByExample/Theorems/Subspaces/SupportRefinement.lean)
whose closures still refine the cover on the subspace. These sets are
point-countable throughout the compactum. In the Eberlein case one can
use countably many point-finite layers. For locally compact $Y$, apply
this to relatively compact neighbourhoods. On $Y$ the resulting cozero
sets have compact closure. Multiply each original coordinate, and also
the constant $1$, by a continuous function positive precisely on one
of these sets. All products extend by zero at infinity. They recover
the original coordinates wherever a multiplier is nonzero. Bounding
the multipliers in layer $n$ by $1/(n+1)$ preserves the Eberlein
condition. This proves [the one-point compactification result](../../lean/TopologyByExample/Theorems/Subspaces/OnePointSupport.lean)
in both classes. If $Y$ is scattered, so is its one-point compactification,
which gives the asserted countable paracompactness when $Y$ is normal.

## Singletons and pairs

View a family of nonempty subsets of $\Gamma$ as a subspace of $2^\Gamma$.
Suppose that for each member all its singletons and pairs also belong to
the family. If the family is normal, [every subspace is ultraparacompact](../../lean/TopologyByExample/Theorems/Subspaces/Pairs.lean),
meaning that every open cover has a disjoint open refinement. In particular,
deleting the empty set from an adequate compactum cannot give a Dowker
space. No compactness or heredity above pairs is needed for the theorem.

Join two vertices of $\Gamma$ when they occur together. For any partition
of the vertices, the two corresponding sets of singletons are closed and
disjoint. Separate them by open sets, choosing at each singleton a basic
neighbourhood specified by its vertex and finitely many exclusions.
For each crossing edge, one endpoint must exclude the other, since the
pair itself belongs to the space. This orients the cut with finite
outdegree.

The [graph lemma](../../lean/TopologyByExample/Theorems/Subspaces/FiniteCuts.lean)
turns these separate orientations into a well-order in which every vertex
has finitely many earlier neighbours. Here are the main steps of the
cardinal induction giving a single orientation of finite outdegree.

* For a countable graph simply orient towards earlier vertices in an
  enumeration. At a regular uncountable cardinal, colour the vertices in
  their initial well-order. Make a vertex black if some earlier initial segment contains
  infinitely many neighbours but only finitely many black neighbours.
  Nestedness of initial segments ensures that whenever such a segment has
  infinitely many neighbours, infinitely many are opposite in colour to
  the vertex. In an initial segment closed under outgoing edges of this
  cut, any outside vertex has only finitely many neighbours. Split along
  these segments and apply induction within each block.
* At a singular cardinal of uncountable cofinality take a cofinal sequence
  of smaller initial segments. Close smaller pieces under all their inductive
  orientations. Infinitely many earlier neighbours would give countably
  many, lying together with the vertex in one of the initial segments.
* At countable cofinality exhaust the vertices by increasing smaller
  sets $M_n$, including in $M_{n+1}$ the outgoing targets from $M_n$ in
  an orientation of its cut. A vertex first appearing at $n+2$ has only
  finitely many neighbours in $M_n$. Orient those edges backwards and
  use the inductive orientations for the same and adjacent layers.

Close each singleton under the resulting outgoing edges. Order vertices
by the first such countable set containing them, enumerating each block
in natural number order. Across blocks the only earlier neighbours are
outgoing targets.

Now the [cone of supports starting with a given finite segment](../../lean/TopologyByExample/Theorems/Subspaces/SupportCones.lean)
is clopen, since only finitely many earlier neighbours need checking.
At an infinite support these cones form a local base. Indeed, a prescribed
absent vertex has only finitely many possible predecessors in the support
if it is to occur in an extension. Use the whole cone whenever it refines
the cover. Otherwise, if its finite segment is itself a member, choose a
clopen neighbourhood of that member inside the cone refining the cover.
Removing the choices for shorter initial segments gives a disjoint open
refinement. The ordering still works on an arbitrary subspace.

## Tails in a countable power

Write $A(D)$ for the one-point compactification of a discrete set $D$.
A pure tail of height $j$ in $A(D)^\omega$ starts with $j$ copies of
$\infty$ and then takes all its values in $D$. Suppose $D$ is uncountable,
the constant infinity point is missing and [every pure tail is present](../../lean/TopologyByExample/Theorems/Subspaces/FullTails.lean).
The [Baire argument](examples.md#covering-properties-in-eberlein-compacta)
proves failure of countable metacompactness. There is a separate
[finite-prefix obstruction](../../lean/TopologyByExample/Theorems/Subspaces/PureTails.lean)
to normality.

Take the closed family of constant paths with values in $D$ and the
closed set where the zeroth coordinate is $\infty$. In a proposed
separation, uncountably many constant paths admit the same length of
prefix forcing membership in the first open set. At a tail of greater
height the other open set forbids just finitely many letters on the
blank positions. Choose one of those constant paths avoiding all the
exclusions and splice its beginning onto the tail. This meets both open
sets. More generally one may use specified sets of letters at each
coordinate. One needs uncountably many height-zero paths in those sets,
pairwise distinct at every coordinate, realisations of all mixed finite
prefixes from those sets, and compatible tails of arbitrarily large
height. The theorem `not_normalSpace_of_boxes` gives sufficient conditions
using free countably complete ultrafilters closed also under intersections
indexed by all earlier prefixes. Such ultrafilters exist only if there is a
measurable cardinal.

## Cutting at countable ordinals

Fix a decreasing sequence of closed sets $F_n$ with empty intersection.
Say that $S$ is covered by a shrinking if closed $K_n\subseteq Y\setminus F_n$
cover $S$. Such sets form a $\sigma$-ideal and in a normal space they
have open neighbourhoods covered by shrinkings. The aim is to cover $Y$.

**Bounded supports in ZFC.** Suppose $Y$ is normal and embeds in a
product of pointed second-countable regular Hausdorff spaces indexed by
$\omega_1$. Suppose all supports have order type strictly below a fixed
countable ordinal. At a cut $\alpha$ replace all coordinates from $\alpha$
on by their distinguished values. If on a club of cuts every projection
with nonempty support belongs to the image, then
[$Y$ is countably paracompact](../../lean/TopologyByExample/Theorems/Subspaces/BoundedSupportProjections.lean).
This applies when adjoining the distinguished point makes the image
closed, in particular to a normal punctured compactum with this bound
when the puncture is the distinguished point.

Indeed, on a [club of cuts](../../lean/TopologyByExample/Theorems/Subspaces/BoundedSupportBasis.lean)
the projections lie in the ambient closure, by closing the cuts under the
supports of witnesses for finite basic tests. This works afresh for a
closed remainder. Induct on the support order type, removing an open
neighbourhood covered by a shrinking of all smaller types. A surviving
support of the current type cannot straddle a club cut, since its nonempty
proper initial segment would survive too. Group the supports confined to
one club interval by that interval. Away from the empty support an active
coordinate gives local finiteness, and the bounded coordinates within each
group allow a countable base. The common bound makes the induction
countable.

**What diamond-star adds.** The [hypothesis $\diamondsuit^*$](../../lean/TopologyByExample/Theorems/Subspaces/DiamondStar.lean)
supplies countably many guesses at each countable ordinal $\alpha$. For
every $A\subseteq\omega_1$ the lists include $A\cap\alpha$ on a club.
It is an explicit assumption in the following results.

* With the same bound on support order types, [the projection hypothesis
  can be dropped](../../lean/TopologyByExample/Theorems/Subspaces/BoundedSupport.lean).
  Code basic boxes by countable ordinals. For an open $V$ take initial
  unions of boxes whose closed enlargements lie in $V\setminus F_n$ for
  some $n$. Between club cuts a point entering the union must have a
  support coordinate in the intervening interval. Guesses for the boxes
  of a later open set allow representatives of failed inclusions to be
  selected in advance and removed by shrinkings. Iterating along the
  proposed bound forces the first cuts for the surviving points to
  increase, giving a strictly increasing sequence of support coordinates
  of the forbidden order type.
* A normal Hausdorff meta-Lindelöf space of weight at most $\aleph_1$
  covered by open sets with Lindelöf closures is countably paracompact.
  This gives the locally compact Corson subspace case in the table. In
  this proof the guesses make initial unions of a point-countable
  refinement clopen on a closed remainder at club many cuts. The
  differences split it into Lindelöf pieces.
* The same conclusion holds for a normal Hausdorff space of weight at
  most $\aleph_1$ with a [$\sigma$-locally countable base](../../lean/TopologyByExample/Theorems/Subspaces/LocalBase.lean).
  For layer $n$ use basic sets meeting only countably many members of that
  layer. [Control of this cover on $F_n$](../../lean/TopologyByExample/Theorems/Subspaces/LocalBaseCuts.lean)
  suffices.
* Let $Y$ be a normal subspace of a Corson compactum with $w(Y)\le\aleph_1$.
  Given countably many open covers of $Y$, there is a [single closed
  remainder](../../lean/TopologyByExample/Theorems/Subspaces/LocalBaseRefinement.lean)
  on which each has a locally countable open refinement. Its complement
  is covered by a shrinking. For one cover, two applications of the
  guessing argument suffice. Intersect the resulting closed sets for
  a sequence of covers, restrict the refinements and use the $\sigma$-ideal
  property on the complements. The remainder can depend on both the
  prescribed covers and $(F_n)$. This gives no simultaneous locally
  countable base.
* For a normal subspace of $\omega_1^\omega$ with the product of order
  topologies, [use the set of coordinate values](../../lean/TopologyByExample/Theorems/Subspaces/OrdinalPowerBasis.lean)
  in place of the support. A uniform countable bound on its order type
  is needed [only at points attaining a maximum](../../lean/TopologyByExample/Theorems/Subspaces/OrdinalPower.lean).
  In particular there is no bound to check if no point attains a
  maximum. Independently of diamond-star, a cover given by comparisons
  $f_i(y)<a(y)$ for continuous ordinal-valued $f_i$ has a
  [closed shrinking](../../lean/TopologyByExample/Theorems/Subspaces/OrdinalComparison.lean).
  Take the closed sets where $f_i$ attains the pointwise minimum.

The distinction between countable supports and a uniform countable
bound on their order types remains important. The Corson and Eberlein
definitions alone supply no such bound for a given ordering. The
proximal argument also leaves open what happens in the presence of
uncountable closed discrete sets without the large-closed-set hypothesis.

This note was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
