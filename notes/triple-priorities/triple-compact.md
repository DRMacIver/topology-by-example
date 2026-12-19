# Compact tests and closed retracts

These are informal arguments. The paths parcel also treats ranks 6 and 7.
The reference index for the Encyclopedia, section d-4, gave the lead of
adjoining a cocountable point to a line for rank 12. The argument below
changes the base space and supplies the compactness argument separately.
A search of the local index for closed retracts and the numbered compact
tests did not identify an answer for ranks 3 or 4.

## Rank 3

Let $Y$ be the [Noetherian space of a maximal almost disjoint family](../../content/spaces/noetherian-mad/index.md).
This is a compact countable $T_1$ space that fails sequentiality. Its
points are $G_\delta$ by countability and $T_1$, so it cannot be compactly
generated [by the sequentiality theorem](../../content/theorems/gdelta-points-k2-space-implies-sequential.md).

Equip $Y\times\mathbb Q$ with the topology in which a set is open if its
intersection with every compact subspace of the ordinary product is
relatively open there. Write $X$ for the resulting compactly coherent
space. Both projections remain continuous. The slices from $Y$ and from
$\mathbb Q$ are continuous because their respective domains are compactly
coherent and each compact set maps into a compact set of the ordinary
product.

Thus $Y$ is a retract of $X$. If a set $A\subseteq Y$ passes all compact
Hausdorff map tests, its preimage under the first projection passes these
tests on $X$ by composition. If $X$ were compactly generated, this preimage
would be closed, and the continuous slice at zero would make $A$ closed.
This contradicts the failure of compact generation on $Y$.

Finally, if a compact set in $X$ contained a neighbourhood of $(y,q)$,
its projection to $\mathbb Q$ would be a compact set containing a
neighbourhood of $q$, by continuity of the slice at $y$. This is impossible.

## Rank 4

Partition the positive integers into infinite sets $B_i$ indexed by
$i\in\mathbb N$. Adjoin a countably infinite set $E=\{e_i:i\in\mathbb N\}$
of endpoints to the usual open ray $[0,\infty)$. For each finite
$F\subset\mathbb N$ and $a\ge0$, use the basic neighbourhood
$$
 U(F,a)=\{e_i:i\notin F\}\cup
 \left((a,\infty)\setminus\bigcup_{j\in F}B_j\right)
$$
at each of its endpoints. The ray intersections are open and the
displayed sets are closed under binary intersection. The space is
$T_1$ and first countable, hence compactly generated. In fact it is
compact. A finite collection of basic neighbourhoods covering the
cofinite endpoint set covers an entire tail of the ray because the
finite sets of omitted indices have empty intersection.

The closed subspace $E$ has the cofinite topology, so every Hausdorff
subspace meets $E$ only finitely. Every subset of $E$ therefore passes
all compact Hausdorff subspace tests, though an infinite proper subset
is not closed. This proves failure of the $k_3$ property.

Let $r$ be a retraction with image $A$ and let $c$ be the continuous
projection to $[0,\infty]$ taking every endpoint to $\infty$. The
equalizer of $c\circ r$ and $c$ is closed and contains $A$. Consequently
every finite point of $\overline A$ is fixed. If $A$ misses $E$, the
equalizer misses $E$ as well, proving closedness. If $A\subseteq E$,
the restriction of $r$ to each compact interval in the ray is constant
by Sierpiński's theorem on countable closed partitions of a continuum.
Density of the ray and closedness of singletons force $r$ to be constant.

In the remaining case $A$ meets both the ray and $E$. The ray is dense
and connected, so $c(A)$ is connected and contains a finite point and
$\infty$. Thus $A$ contains a whole ray tail. Every $e_i$ belongs to
$\overline A$ and hence $r(e_i)\in E$. The increasing enumeration of
$B_i$ converges to $e_i$ and to no other endpoint, since $U(\{i\},0)$
misses $B_i$ entirely. This enumeration is eventually fixed by $r$.
Continuity therefore gives $r(e_i)=e_i$. This proves closedness in the
remaining case.

## Rank 12

Adjoin $p$ to the Sorgenfrey line $Y$, keeping $Y$ open. Take as the
neighbourhoods in a base at $p$ the complements of countable closed
subsets of $Y$. The space is countably tight by hereditary separability
of $Y$ and first countability on $Y$. Indeed a countable dense subset of
$A\subseteq Y$ has the same closure as $A$ in the extension. For
pseudoradiality, a missing limit in $Y$ is detected by an ordinary
sequence. A subset closed in $Y$ that accumulates at $p$ is uncountable.
An injective sequence of length $\omega_1$ in it tends to $p$, since
each countable set of indices is bounded.

Take a compact subset $K$ of the extension. The closure $C$ in $Y$ of
$K\cap Y$ is compact. Otherwise, by the Lindelöf property, take an
increasing countable open cover $U_n$ of $C$ with no finite subcover.
By regularity of $C$ and the Lindelöf property there is a
countable open cover $V_n$ of $C$ such that $\overline{V_n}\subseteq
U_{m(n)}$ in $C$. Choose $x_n\in K\cap Y$ outside
$\bigcup_{i\le n}\overline{V_i}$ by density. The range is infinite
and each point of $C$ has a neighbourhood meeting it only finitely, so
it is closed discrete in $Y$. This countable set is closed in the
extension as well, contradicting compactness of $K$.

All compact subspaces of $Y$ are countable, for example by comparing
the induced topology on a compact subspace with the usual real topology
and using the right half-open neighbourhoods. In detail, the comparison
is a homeomorphism from a compact space onto a Hausdorff space, so every
point has a nonempty open interval to its left missing the compact
subspace. These intervals are pairwise disjoint. Thus $C$ is countable,
and the complement of $C$ separates $p$ from $K\cap Y$. Hence
$Y\cap K$ is closed in $K$ for all compact $K$, whereas $Y$ is not
closed in the extension. This refutes compact coherence.

## Rank 73

Every pseudoradial $\sigma$-compact space $X$ is compactly coherent.
Let $A$ meet each compact subset in a relatively closed set. Suppose a
transfinite sequence $(y_i)$ in $A$ converges to $x\notin A$. For each
compact set $K$, relative closedness in $K\cup\{x\}$ gives an open
neighbourhood of $x$ disjoint from $A\cap K$. Thus the sequence
eventually misses each compact set.

Write $X=\bigcup_n K_n$ with $K_n$ compact and increasing. Choose $i_n$
so that $y_j\notin K_n$ for every $j\ge i_n$. For each given index $j$,
the point $y_j$ belongs to all sufficiently late $K_n$, so $i_n>j$
eventually. Consequently $y_{i_n}\to x$. These countably many terms
together with $x$ form a compact set, contradicting the eventual avoidance
of this same set by the original sequence. Hence $A$ is radially closed,
and pseudoradiality makes it closed.

## Ranks 68, 125, 129, 143, 159, 218, 300, 331, 438, 442, 633, 696, 707, 758, 762, 773 and 847

Start with the cocountable hedgehog used in the
[one-point compactification of a product](../../content/spaces/one-point-compactification-l2-cocountable-hedgehog/index.md).
Take an uncountable index set $I$ and let the arms be copies of
$[0,\infty)$ with the origins identified at $p$. On the open positive
arms use their usual topology. A basic neighbourhood of $p$ contains
whole arms except on a countable set of indices, on which it contains
independently chosen initial intervals $[0,\epsilon_i)$.
For ranks 68, 143, 159, 300 and 707 the original bounded arms $[0,1]$
and $I=\omega_1$ work as well.

* The space is Hausdorff, since a single arm can be shortened to
  separate $p$ from any specified positive point. It is arc connected
  and locally arc connected by paths within one or two arms.
  The basic neighbourhoods of $p$ contract to $p$ by multiplying
  the coordinate by $1-t$. At the centre the initial intervals are
  invariant throughout, which gives continuity there. Elsewhere the
  contraction is continuous within the relevant arm. This gives $LC^1$.
* For radiality only the centre needs checking. If $A$ misses $p$
  and meets uncountably many arms, an $\omega_1$-sequence with terms in
  distinct arms tends to $p$. If $A$ meets countably many arms and
  accumulates at $p$, some single arm must have points of $A$ arbitrarily
  near zero, since otherwise the independent initial intervals separate
  $p$ from $A$. An ordinary sequence then suffices.
* Every compact subset meets only finitely many positive arms. Otherwise
  choose points on countably many distinct arms. They form a closed
  discrete set by shortening just those arms at $p$, contradicting
  compactness. The points at height one therefore have finite
  intersection with every compact set. Their closure contains $p$,
  which is outside the closure of every countable subset. This gives
  failure of compact coherence, countable tightness and sequentiality.
  Nevertheless open intervals $(0,1/n)$ in one fixed arm form a countable
  local $\pi$-base at $p$.
* The space is strongly Choquet. As long as the marked point is $p$,
  return the given open set. On a positive arm return a relatively
  compact open neighbourhood there with closure inside the given open
  set. After such a move compactness and nesting give a common point.
* No countable union of compact sets can meet every arm. For a sequence
  of $k$-covers there is a winning strategy selecting one member each
  turn. At turn $n$ consider the countable lists of arms incompletely
  covered by previous selections. Require the new selection to contain
  $p$ and the initial compact intervals through height $n$ in the first
  $n$ entries of each previous list, using the whole list when shorter.
  Every compact set has bounded height on each of the finitely many
  arms it meets, by continuous projection onto that arm collapsing
  the others to zero. Each of these arms either appears on a list
  and is eventually covered up to the required height, or is always
  entirely covered. This proves strategic $k$-Rothberger, so in particular
  $k$-Menger. For $\omega$-Menger use the analogous argument with
  $\omega$-covers. Given the finitely many compact intervals required
  on turn $n$, cover the $n$th power of their union with $\{U^n\}$
  using the current cover and select a finite subcover. Include $p$
  in the compact union, require all selected members to contain $p$,
  and use $n\ge1$. Record the union of the countably many omitted arm
  lists. Every finite subset is eventually contained in one selection,
  using the same argument for its finitely many occupied arms.
* Neither Markov Menger nor Markov $k$-Menger holds. At each turn, at
  most finitely many height-one points can be covered for every legal
  current cover. Indeed take any countable infinite set $D$ of such
  points. The proper opens $X\setminus(D\setminus F)$ for finite
  $F\subset D$ form a $k$-cover, and a finite selection misses all but
  finitely many points of $D$. Thus some height-one point is never
  guaranteed. Choose a cover on each turn making the strategy miss it.
* The space is Lindelöf since one neighbourhood of $p$ leaves at most
  countably many second-countable arms. The positive arms witness the
  failure of hereditary Lindelöfness. Deleting a countable set leaves
  an entire positive arm, precluding total disconnectedness.
* With unbounded arms all points are cut points, since each positive
  point separates its upper ray from the remainder, while deleting $p$
  separates all arms. Every homeomorphism fixes $p$, the unique point
  whose deletion leaves more than two components. Use $2^{\mathfrak c}$
  arms for rank 442.
* For rank 696 allow at most $\mathfrak c$ omitted arms at the centre,
  still with $2^{\mathfrak c}$ arms in total. A set of $\mathfrak c$
  points at height one on different arms is closed discrete. The closed
  singleton $\{p\}$ is not a $G_\delta$, since even countably many
  neighbourhoods contain a common whole arm.

## Ranks 288 and 822

Adjoin a copy of $[0,\infty)$ at each point of the Noetherian MAD space
$Y$ by identifying the origin with that point. Use the final topology
from the base and the individual rays. This is a connected space because
$Y$ is [hyperconnected](../../content/spaces/noetherian-mad/hyperconnected.md).
Every positive ray point cuts off its upper tail. Each base point
separates the attached positive ray from the rest since its singleton
is closed in $Y$. Compact tests detect closed sets by testing the base
and all initial compact intervals on the rays. Collapsing each ray to
its attachment point retracts onto $Y$, so compact generation is
impossible by the same argument as in rank 3. This gives rank 288.

For rank 822 attach just one ray. The attachment point is a cut point.
For local compactness, a neighbourhood of this point contains a
neighbourhood comprising an open part of $Y$ together with a closed
initial interval on the ray. This is compact since every subset of $Y$
is compact. Elsewhere use the usual compact neighbourhoods on the
positive ray or the open subspace obtained from $Y$ by deleting the
attachment point. The same retraction still rules out compact generation.

## Rank 228

A pseudoradial $G_\delta$ space is sequential. If $A$ is sequentially
closed and $x\notin A$, then $A$ misses $\overline{\{x\}}$. Indeed every
$G_\delta$ space is $R_0$, so any point of $A$ in that closure would
yield a constant sequence in $A$ converging to $x$. A transfinite
sequence in $A$ converging to $x$ would eventually lie in each of a
countable family of open sets $U_n$ cutting out $\overline{\{x\}}$.
Choose a threshold $i_n$ beyond which it lies in the first $n+1$ sets.
For any fixed index $j$, its term misses some $U_m$, so $i_n>j$ for
$n\ge m$. The subsequence indexed by the thresholds is an ordinary
sequence converging to $x$, a contradiction. Thus pseudoradiality makes
$A$ closed.

## Ranks 196 and 596

Take a point $p$, a countably infinite set of points $b_n$, and uncountable
sets $T$ and $S_n$, all pairwise disjoint. Declare $U$ open when

* if $p\in U$ then $T\setminus U$ and all $S_n\setminus U$ are countable;
* if $b_n\in U$ then $\{p\}\cup T\cup S_n\subseteq U$.

These rules are stable under arbitrary unions and countable intersections,
giving a $P$-space. Each $K_n=\{b_n,p\}\cup T\cup S_n$ is compact since
every open set containing $b_n$ covers it. A subset relatively open
on every $K_n$ satisfies both rules, proving compact coherence.

Every neighbourhood of $p$ contains uncountably many points of each
$S_n$. If it omits $b_n$, a countably infinite subset of these points
is relatively closed discrete by the defining rules. Thus a compact
neighbourhood would have to contain all the $b_n$, themselves an infinite
closed discrete set. This proves failure of weak local compactness.

Likewise a connected neighbourhood of $p$ must contain all the $b_n$,
since omitting $b_n$ leaves isolated points of $S_n$ clopen in the
neighbourhood.

Choose $t\in T$ in a connected neighbourhood of $p$. The four points
$F=\{p,t,b_0,b_1\}$ form a retract of the neighbourhood. Collapse all
other $b_n$ to $b_0$ and all other upper points to $p$. This is
continuous since the inverse images of $\{p\},\{t\}$ and
$\{p,t,b_i\}$ for $i=0,1$ are relatively open.

The identity of $F$ cannot be homotopic to a constant. At any time
when the map is the identity, nearby maps fix both $p,t$ since their
singletons are open. They also send $b_i$ into $\{p,t,b_i\}$. Continuity
then forces each $b_i$ to stay fixed, since every neighbourhood of $b_i$
contains both upper points. Conversely, a self-map fixing both lower
points must send each upper point to an upper point. A changed upper value
lies in an open singleton missing the original point. If a lower point moves, the new value
likewise lies in an open set missing that lower point. Hence the times
when the map is the identity are both open and closed. Thus $F$ is
noncontractible, and so is every connected neighbourhood of $p$.

## Rank 843

Attach one ray at each point of the
[gated βℕ-fan](../../content/spaces/gated-beta-fan/index.md),
as in rank 288. The base is connected and $T_1$, so all points of the
resulting space are cut points. The positive rays are disjoint open
Baire subspaces with dense union, hence the whole space is Baire.

The closed base contains a closed copy of $\beta\mathbb N$ by
Hausdorffness and compactness. In this copy the countable dense subset
$\mathbb N$ is radially closed. Indeed any well-ordered net of naturals converging to a point
outside $\mathbb N$ eventually avoids each natural number. Choose a
threshold for each natural. The thresholds are cofinal, since the term at
any index is avoided past some threshold. An ordinary cofinal subsequence
with pairwise distinct terms would therefore converge to the same point. That is impossible since its even and odd subsequences lie
in complementary clopen sets, as seen by extending the characteristic
function of the even-indexed terms. This gives a radially closed
nonclosed set in the whole space.

## Rank 926

Suppose $X$ is compactly coherent and $R_1$. If $A$ passes the compact
Hausdorff map tests, then by composition its trace on every two-point
subspace passes them too. Such a subspace is first countable, hence
compactly generated. Thus $A$ is saturated under indistinguishability.

For each compact $K\subseteq X$, the Kolmogorov quotient $q:K\to Q$
is compact Hausdorff. A section $s:Q\to K$ is continuous since every
open subset of $K$ is saturated. Hence $s^{-1}(A\cap K)$ is closed.
Its preimage under $q$ is $A\cap K$, which is therefore closed in $K$.
Compact coherence gives closedness in $X$, proving compact generation.

## Rank 763

The [continuum power of the Sierpiński space](../../content/spaces/sierpinski-continuum-power/index.md)
has a generic point, namely the element with all coordinates equal to one.
This gives density one. It is already known to be pseudoradial and to
contain a copy of $\beta\mathbb N$.

## Rank 365 under the continuum hypothesis

Use the subspace of the continuum power of the Sierpiński space
consisting of all ultrafilters on $\mathbb N$ and all countably
generated proper filters on $\mathbb N$, viewed as subsets of
$\mathcal P(\mathbb N)$. At a filter $F$, a base is given by sets
$U_A=\{G:A\in G\}$ for $A\in F$. In particular the subspace of
ultrafilters is $\beta\mathbb N$.

Every countably generated filter is a first countability point and
therefore satisfies $\alpha_4$ by choosing a diagonal of distinct
terms from a decreasing neighbourhood base. No sequence of distinct
filters converges to an ultrafilter $p$. Otherwise extend each term
other than $p$ to some ultrafilter different from $p$, possible since
a proper filter is the intersection of its ultrafilter extensions.
These ultrafilters would still converge to $p$. Passing to a subsequence,
choose pairwise disjoint clopen neighbourhoods of its terms avoiding
$p$, at each stage using convergence to avoid all earlier neighbourhoods.
The closures of the unions of the even and odd clopen sets are disjoint
in $\beta\mathbb N$, since these unions have disjoint traces on $\mathbb N$
and the characteristic function of either trace extends continuously.
This contradicts convergence. Hence $\alpha_4$ holds also at every
ultrafilter.

If $B$ is radially closed, every countably generated point of its closure
lies in $B$ by first countability. Given an ultrafilter $p$ in the
closure, every countably generated subfilter of $p$ is in the closure
by the neighbourhood description, hence is in $B$. Under CH enumerate
$p$ in order type $\omega_1$. The filters generated by successive
countable initial segments belong to $B$ and converge to $p$.
Deleting repetitions gives a well-ordered subset with the same limit.
Thus $B$ is closed, proving pseudoradiality. Without CH this argument
can require intermediate filters with uncountable bases, for which
the proof of $\alpha_4$ does not apply.

## Ranks 81 and 518

Every hereditarily Lindelöf or hereditarily paracompact $k_3$-space
is sequential. Its compact Hausdorff subspaces are hereditarily
paracompact, using regularity and hereditary Lindelöfness in the
first case. Hence each is
[Fréchet–Urysohn](../../content/theorems/compact-t2-hereditarily-paracompact-implies-frechet-urysohn.md).
A sequentially closed set has sequentially closed trace on each such
subspace, and therefore closed trace. The $k_3$ property gives closedness.

## Rank 188

Every $k_3$-space of countable spread is countably tight. Fix $A$
and let $B$ be the union of the closures of all countable subsets
of $A$. Then $B$ contains the closure of each countable subset of
itself, since a countable union of countable sets is countable.

Every compact Hausdorff subspace inherits countable spread, so
[is countably tight](../../content/theorems/weakly-locally-compact-regular-countable-spread-implies-countable-tightness.md).
The trace of $B$ is therefore closed in each such subspace, so $B$
is closed. Thus $B=\overline A$, as required.

## Ranks 41, 105 and 750

Use a countable space $Y$ with endpoints $e_i$, $i\in\mathbb N$,
and isolated points $s_{i,m}$, $i,m\in\mathbb N$. Call $e_i$ together
with all $s_{i,m}$ the $i$th spine. A basic neighbourhood of $e_i$
contains $e_i$, a tail of the isolated points in its spine, and all
but finitely many other spines in full, with nothing in the omitted
spines. This gives a first countable topology, and hence both weak
first countability and the Fréchet–Urysohn property.

The basic neighbourhoods are regular open. Taking the closure adds
at most endpoints of omitted spines, and these are outside the
interior since their isolated tails are still missing. The isolated
singletons are clopen, so the $T_1$ space $Y$ is semi-Hausdorff.
The closed subspace of endpoints has the cofinite topology. Every
Hausdorff subspace therefore meets it only finitely. An infinite
proper subset of the endpoints passes all compact Hausdorff subspace
tests without being closed.

For symmetrizability, take a symmetric distance zero on the diagonal,
one between distinct isolated points, and put
$$
d(e_i,e_j)=1/(i+j+1)\quad(i\ne j),\qquad
d(e_i,s_{j,m})=
\begin{cases}1/(m+1)&i=j,\\1/(j+1)&i\ne j.\end{cases}
$$
The balls form neighbourhood bases. In particular, each ball about an
endpoint contains a basic neighbourhood since it misses parts of at
most finitely many spines. Conversely, one can choose the radius small
enough to miss each excluded spine and the finitely many excluded
points of the distinguished spine.

Take $Y\times\mathbb Q$ for rank 750, using the maximum of this distance
and the usual rational metric. The balls are products, so again form
neighbourhood bases. The closed cofinite subspace persists at height
zero. Every compact subset projects to a compact subset of the
rationals with empty interior, so has empty interior itself.

## Ranks 53 and 298

Let $Y=\mathbb R\times[0,\infty)$ and add a point $p$, keeping $Y$
open with its usual topology. Use as basic neighbourhoods of $p$ the
complements of finite unions of closed Euclidean disks contained in
$Y$ and tangent to the boundary line. The resulting space is
hereditarily Lindelöf and has a countable network, by adjoining
$\{p\}$ to a countable base of $Y$. The point $p$ is not $G_\delta$
since each neighbourhood misses only finitely many boundary points.

The space is semi-Hausdorff. For ordinary points, small bounded open
balls in $Y$ are regular open in the extension, since their closures
do not contain a neighbourhood of $p$. To exclude an ordinary point
from a regular open neighbourhood of $p$, take the complement of a
closed tangent disk containing it. Each such disk is the closure
of its interior.

To check the $k_3$ property, suppose $A$ is not closed. A missing
limit inside $Y$ is detected by a compact convergent sequence in $Y$.
Otherwise $A$ is closed in $Y$, omits $p$, and is contained in no
finite union of tangent disks. If $A$ is unbounded, a sequence
escaping to infinity detects $p$. If it has infinitely many boundary
points, choose a convergent sequence of distinct such points,
omitting its limit.

In the remaining case $A$ is compact in $Y$ and has only finitely many
boundary points. For each positive integer $n$ choose a point of $A$
outside the union of the disks of radius $n$ tangent at each of these
boundary points. If there are no boundary points, a single sufficiently
large disk covers $A$, which is impossible. The chosen points avoid the
boundary, and their heights tend to zero by boundedness. Pass to a
subsequence converging to a boundary point $b$ in $A$, taking the terms
pairwise distinct. This subsequence eventually misses every fixed disk
tangent at $b$ by construction, and every other tangent disk by
convergence to $b$ in $Y$.

Each sequence just constructed is discrete as a subspace of $Y$, and
converges to $p$ in the extension. Together with $p$ it forms a compact
Hausdorff subspace in which the trace of $A$ is not closed.

## Ranks 339, 366 and 856

Again let $Y=\mathbb R\times[0,\infty)$ and set $A=\mathbb Q\times\{0\}$.
Use one point over each element of $A$ and two labelled points over
each element of $Y\setminus A$. Let $\pi$ project onto $Y$. For each
label, make its copy of $Y\setminus A$ open with the subspace topology.
At a point over $A$, use the full preimages of neighbourhoods in $Y$.

This is second countable by taking the corresponding three families
from a countable base of $Y$. It is Hausdorff by the projection and the
disjointness of the labelled copies. Thus points are $G_\delta$,
convergent sequences with their limits give the $k_3$ property, and
a countable base is a countable $k$-network.

In either labelled copy, intersections with small open balls of $Y$
are arc connected. Any two points can be joined via a noncollinear
interior point of the ball by two straight segments which avoid the
boundary except at their endpoints. At a point over $A$, use full
preimages of small balls centred at its projection. Within each label
and all the common points the same polygonal paths still work, since
the interiors of the segments avoid $A$. Points with different labels
can be joined through the centre, the two pieces meeting only there.
This proves local arc connectedness.

If $W$ is open in the square and contains the diagonal, every point
over $A$ has a neighbourhood $\pi^{-1}(V)$ whose square lies in $W$.
Taking the union of the open sets $V$ gives an open set $G_W$ of $Y$
containing $A$, such that every pair above any point of $G_W$ lies in
$W$. If the diagonal were $\bigcap_n W_n$, we would have
$A=\bigcap_n G_{W_n}$. Restricting to the boundary contradicts the
Baire theorem, since the rationals are not $G_\delta$ in the line.

## Rank 149

Put the cocompact topology on $Y=[0,\omega_1)$, so the nonempty
open sets of the resulting space $X$ are the complements of compact
subsets of the usual ordinal space. Every bounded closed initial
segment has its usual topology, since its closed subsets are compact.
Every ordinary sequence together with any two proposed limits lies
in such a segment. Hence sequential limits are unique in $X$.

A set $A$ passing compact Hausdorff map tests is ordinarily closed,
by testing all closed initial segments. For each $x\in X$ there is
a continuous map $[0,\omega_1]\to X$ equal to the identity below
$\omega_1$ and sending $\omega_1$ to $x$. Indeed each nonempty
open in $X$ is ordinarily open and contains a final segment. If
$A$ is unbounded, closedness of its preimage under this map implies
$x\in A$. Thus $A$ is either the whole space or ordinarily compact,
and is closed in $X$. This proves compact generation.

Every unbounded subspace is hyperconnected since any two nonempty
relatively open sets contain a common tail. Hence Hausdorff subspaces
are bounded. The ordinary closed ray $[1,\omega_1)$ has closed trace
on every bounded subspace and is not closed in $X$, refuting $k_3$.

## Ranks 185, 327, 452, 612, 693, 866, 870, 930 and 973

Start with a crowded metric space $Y$, and let $D$ be a closed nowhere
dense set in $Y$, usually empty. For every pair $a,b$ of distinct points
of $Y$ add a point $p_{ab}$. Additional copies of any such point are
allowed. Keep $Y$ open. At each new point use neighbourhoods consisting
of that point together with
$$
   (U\cup V)\setminus (D\cup\{a,b\}),
$$
for open neighbourhoods $U,V$ of $a,b$ respectively. These traces are
open in $Y$, so the neighbourhoods define a topology. Call the set of
new points $P$. Each subset of $P$ is closed, and $P$ is discrete.
The whole space is first countable and $T_1$. Every neighbourhood of
$p_{ab}$ meets every neighbourhood of either $a$ or $b$, so a continuous
real function takes the same value at all three. Thus the space is
strongly connected.

* For 870 take $Y=\mathbb R$. A sufficiently small neighbourhood of
  $p_{ab}$ is Hausdorff, since a point in its ordinary trace can be
  separated from $p_{ab}$ by shrinking both intervals. The same ordinary
  sequence of distinct points tending to $a$ also tends to $p_{ab}$.
* For 612 take $Y=\mathbb R\sqcup\mathbb Q$. The open copy of the real
  line precludes meagreness of the whole space. The complement of
  the rational summand together with the singletons of that summand
  gives a nontrivial countable partition into closed sets.
* For 327 take $Y=\mathbb Q$, repeating one added point in continuum
  many copies. Every subset of the extension is a countable union
  of closed sets, since this holds on the countable ordinary part and
  every subset of $P$ is closed. Yet separability and a $\sigma$-locally
  finite network would give a countable network, contradicting the
  uncountable discrete subspace $P$. For 693, the space is a union of
  countably many closed discrete sets, including a closed discrete set of
  cardinality continuum. For any open cover and any one such layer,
  choose a refining neighbourhood of each point containing no other
  point of its layer. Cover the remainder by the original members
  minus the layer. The resulting sequence of open covers proves
  subparacompactness.
* For 930 and 973 take $Y$ to be the disjoint sum of $2^{\mathfrak c}$
  copies of $\mathbb Q$, indexed by a discrete set of that size. This
  open subspace ensures nonseparability. For each rational $r$ the set
  of its copies is closed discrete even in the whole space. Indeed a
  neighbourhood of $p_{ab}$ can avoid that set, since it meets at most
  two summands and omits the endpoints. Thus the whole space is again
  a countable union of closed discrete sets, making every subset
  $F_\sigma$ and $G_\delta$. For the $G_\delta$ diagonal, on turn $n$
  take all open metric balls in $Y$ of radius $1/(n+1)$, and a basic
  neighbourhood of each added point avoiding the first $n$ ordinary
  layers. The unions of the squares of these cover members intersect
  in the diagonal. Distinct added points never share a cover member,
  and an ordinary point eventually lies only in the small balls.
* For 452 one may drop metrizability and use the first countable
  Hausdorff space $Y=[0,\omega_1)\times\mathbb Q$ with
  $D=[0,\omega_1)\times\{0\}$. The argument for strong connectedness
  and $G_\delta$ points still applies. The closed subspace $D$ is
  countably compact and noncompact. It cannot be a D-space, since
  every closed discrete subset is finite, and D-spaces pass to closed
  subspaces by extending a neighbourhood assignment and giving outside
  points neighbourhoods disjoint from the closed subspace.
* For 185 and 866 start with the unit circle. Modify the neighbourhoods
  of $p_{ab}$ by replacing the punctured intervals on each side by
  tails of a fixed sequence of disjoint small open arcs separated by
  positive gaps and converging to the relevant endpoint. Use disjoint
  families near $a$ and $b$. The nonseparation argument still works.
  In the resulting basic neighbourhood each arc is relatively clopen,
  so the connected component of the added point is a singleton. A
  path hitting any added point is locally constant there, hence has a
  nonempty clopen fibre and is constant. Consequently the unit circle
  remains a path component and retains its infinite fundamental group.
  Its singular chain complex is a direct summand, since every singular
  simplex is path connected. Thus the first homology is nontrivial.

## Ranks 243 and 989

Let $Y$ be a cube $[0,1]^I$ with $|I|=2^{\mathfrak c}$. Add two points
$p,q$, each with a neighbourhood base comprising itself together with a
cofinite subset of $Y$, which is open in the extension. Neither can be separated from any
ordinary point. Hence the space is strongly connected. Collapsing $q$
onto $p$ gives a retraction onto the nonclosed subspace $Y\cup\{p\}$.

The cube is compact Hausdorff, so the only possible missing limits after
testing it are $p$ and $q$. A set accumulating at an omitted $p$ must
contain infinitely many ordinary points. Every infinite Hausdorff space
has a countably infinite discrete subspace. Indeed either there are
infinitely many isolated points, or after deleting the finitely many
isolated points one can recursively split a nonempty open set into two
disjoint nonempty open subsets, retaining one and splitting the other.
Such a discrete sequence together with $p$ is a compact Hausdorff
subspace detecting that missing limit. The same applies to $q$,
proving the $k_3$ property.

## Rank 312

Adjoin $p$ to the open interval $Y=(0,1)$, with basic neighbourhoods
of $p$ obtained by deleting any relatively closed nowhere dense subset
of $Y$. No ordinary point can be separated from $p$, giving strong
connectedness. No sequence from $Y$ tends to $p$, since each has a
subsequence converging in $[0,1]$, whose closure in $Y$ is nowhere dense.
Thus a path hitting $p$ has a clopen fibre there, so is constant.
There are exactly two contractible path components. The integral homology
is $\mathbb Z^2$ in degree zero and vanishes in positive degrees.

## Ranks 266 and 827

Take the construction for 870, and at every point attach another copy
of it, identifying a fixed point of the new copy with that point.
Repeat at every newly created point, and use the final topology for
the copies in the countable union of stages. Continuous real functions
are constant by agreement on successive intersections. The space is
$T_1$, so each point separates the branch attached to it from the
rest after deletion. Indeed the two pieces have relatively open trace
on each copy. The initial ordinary line contains a nontrivial compact
interval, which stays compact by continuity of the inclusion.

A Markov Rothberger strategy can guarantee covering at most one point
on a given turn. For two distinct points the pair of their singleton
complements is an open cover with no member containing both. Thus some
point of this uncountable space is never guaranteed. Choose a cover
on each turn making the strategy miss it.

## Ranks 212, 275 and 771

Take the product of the
[line with two origins](../../content/spaces/line-two-origins/index.md)
and $\mathbb R^{\mathbb N}$. Each point has an open chart homeomorphic
to $\mathbb R\times\mathbb R^{\mathbb N}$, so the space is locally
arc connected and locally Hausdorff. First countability in the chart
detects every missing limit by a compact Hausdorff convergent sequence,
proving $k_3$. No compact set has interior, since a basic open box
projects onto the whole line in some coordinate. Collapsing one origin
onto the other in the first factor is a retraction with nonclosed image.

Every regular open containing a point over one origin contains its twin.
In fact each basic neighbourhood of the point is dense in a neighbourhood
of the twin. This gives failure of semi-Hausdorffness.

## Rank 403

The two ordinary charts of the line with two origins cover it and
intersect in two contractible components. The reduced Mayer–Vietoris
sequence therefore gives $H_1=\mathbb Z$, with all higher groups zero.
The space is connected, so its Euler characteristic is zero. It is
$T_1$ and collapsing one origin onto the other gives a nonclosed retract.

## Ranks 414, 911 and 937

Double every point of the real line. At $(x,i)$ for $i\in\{0,1\}$ use
as neighbourhoods the inverse images of open intervals containing $x$
under the projection, with the twin $(x,1-i)$ removed. Reflections in
the real line and independent swaps of the copies over each point give
bihomogeneity. The twins cannot be separated but are distinguishable,
so $R_1$ fails. Every regular open set contains the twins of all its
points, ruling out both semiregularity and semi-Hausdorffness.

The space is sober. An irreducible closed subset projects to an
irreducible subset of the line, necessarily a singleton. Within one
fibre the topology is discrete, so the irreducible set is a singleton
and has a unique generic point.

Given a finite open cover, take for each $x$ an open interval about it
whose full preimage is covered by two original members, one for each
twin. Group these intervals by their pair of members, giving a finite
open cover of the line. Use dimension one of the line to shrink the
grouped cover to order at most two. Over each shrunken set, intersect
its full preimage with the two assigned members. Grouping the resulting
sets by their original members gives an open shrinking of order at most
four, proving finite dimensionality.

## Rank 445

Take two copies of $\beta\mathbb N$ with the copies of $\mathbb N$
identified, giving two open Hausdorff charts. Collapsing onto one chart
is a retraction with nonclosed image. The space is even extremally
disconnected. If $U$ is open, $U\cap\mathbb N$ is dense in $U$, and
the closure of this trace in either chart is open by extremal
disconnectedness of $\beta\mathbb N$. Thus the closure of $U$ is open
in the whole space, proving basic disconnectedness.

## Rank 675

Return to the product $Y\times\mathbb Q$ for rank 750. Products of
regular open sets are regular open, so this product is semi-Hausdorff.
Map each spine of $Y$ to its endpoint. This is continuous onto the
cofinite endpoint subspace, since a union of cofinitely many entire
spines is open. On the endpoints map $e_{2i+1}$ to $e_{2i}$ while
fixing the even indices. The latter map is continuous by finiteness of
its fibres. Their composition in the first factor gives a retraction
onto the even endpoints times $\mathbb Q$, a nonclosed subset.

## Rank 978

On $\mathbb R$ let
$$
 E=\bigcup_{n\ge1}\bigl([4^{-n},2\cdot4^{-n}]
          \cup[-2\cdot4^{-n},-4^{-n}]\bigr).
$$
At $x$ take the neighbourhood base
$U(x,r)=(x-r,x+r)\setminus(x+E)$ for $r>0$. These sets are ordinarily
open away from their centres, giving a topology finer than the usual
one. Reflections about arbitrary midpoints exchange any two specified
points, giving bihomogeneity.

Each $U(x,r)$ is regular open. The interior of every deleted interval
misses the closure, and every neighbourhood of an endpoint meets that
interior, since it has points arbitrarily close on either side. The
same argument with the outside rays excludes the two endpoints of the
ambient interval from the interior of the closure. Nevertheless no
neighbourhood of $x$ has closure contained in $U(x,r)$. Every smaller
basic neighbourhood has in its closure endpoints of deleted intervals
sufficiently near $x$, since ordinary open gaps approach them from one
side and each of their neighbourhoods meets those gaps. Thus regularity
fails.

## Ranks 38, 183 and 381

A space of countable extent with a $G_\delta$ diagonal has cardinality
at most $\mathfrak c$. To see this, write the diagonal as the intersection
of open sets $W_n$ in the square, replacing each by its intersection
with its transpose. Colour each unordered pair of distinct points by the
least $n$ with the pair outside $W_n$. If the cardinality exceeds
$\mathfrak c$, the Erdős–Rado partition relation
$(2^{\aleph_0})^+\to(\aleph_1)^2_{\aleph_0}$ gives an uncountable
homogeneous set $H$ of colour $n$. Each point has a neighbourhood whose
square lies in $W_n$, meeting $H$ in at most one point. Because points
are closed, by shrinking once to delete that point when necessary,
$H$ has no accumulation point, contradicting countable extent.

For 183 there is also a direct argument. For each $n$ choose a countable
open cover by sets whose squares lie in $W_n$, using the Lindelöf
property. Coding a point by the first member containing it at each
stage gives an injection into $\mathbb N^{\mathbb N}$.

## Ranks 45, 75, 113, 314, 371, 699, 907 and 959

Take $\kappa>2^{\mathfrak c}$ and $Y=[\kappa]^{<\omega}$, with basic
neighbourhoods
$$
   U(F,n)=\{F\}\cup\{G:F\subseteq G,\ |G|\ge n\},\qquad n>|F|.
$$
Any two nonempty opens intersect, by taking a sufficiently large finite
superset of the two marked points. Thus $Y$ has the countable chain
condition, is weakly Lindelöf, and has only constant real functions,
hence is pseudocompact. Every dense set has union $\kappa$, forcing
density $\kappa$.

For each integer $m$ the sets of size at most $m$ form a closed discrete
subspace. Thus the singletons of each such layer form a locally finite
family, giving a $\sigma$-locally finite network. Every subset of $Y$ is therefore $F_\sigma$ and $G_\delta$.
The covers consisting of $U(F,\max(n,|F|+1))$ for all $F$ separate
every two points once $n$ exceeds both their sizes, giving a $G_\delta$
diagonal. For symmetry, put $G\in B_n(F)$ when $F=G$ or one of $F,G$
contains the other and the larger set has size at least $n$. For
$n>|F|$ the set $B_n(F)$ equals $U(F,n)$, so these symmetric decreasing
families witness symmetrizability.

## Rank 845

Use the real plane with $2^{\mathfrak c}$ origins. Each origin has
its usual chart with all the other origins omitted. Distinct origins
can be joined by travelling once around a circle through the ordinary
origin, assigning different copies to its endpoints. All other pairs
are joined by ordinary arcs in a single chart. For the $G_\delta$
diagonal, take open covers by balls of radius $1/n$ within all charts.
No member ever contains two different origins, and distinct projected
points are separated by the covers for large $n$.

## Ranks 119, 729 and 868

Take a set of $\mathfrak c$ roots and attach countably infinitely many
children to every root, then to each child and so on. Add a point $z$.
Call a set open if, whenever it contains a node $v$ or contains $z$,
it contains all but finitely many children of $v$. This defines a $T_1$
topology, and the roots form a closed discrete subspace, since arbitrary
sets of roots are closed. The children of any node converge both to
that node and to $z$, so every continuous real function is constant.
In particular this space is pseudocompact.

To shrink a finite open cover, designate one index $i$ covering $z$.
Assign just this index to $z$. At each root assign $i$ when available,
and otherwise a single index covering that root. Inductively assign
to each child the indices assigned at its parent and the index $i$,
retaining only those which cover the child. If none remain assign a
single available index instead. At all stages there are at most two
indices at a point, with at most one other than $i$. Each assigned
index at a node is present at cofinitely many of its children by
openness, and likewise $i$ is present at cofinitely many children
of every node because it covers $z$. Thus the sets of points assigned
each index are open and give a shrinking of order at most two.

## Rank 488

Take a countable first countable $T_1$ strongly connected space $Y$
with at least two points, for example the construction for 327 with
just one added point per pair. In $Y^{\omega_1}$ use the subspace of
functions differing from a fixed constant in at most countably many
coordinates. Varying just one coordinate shows that real continuous
functions are constant on the dense finite-support part, hence
everywhere.

At a point $x$ the first player lists the support of $x$ and then
the support of every reply. On turn $n$, impose the $n$th basic
neighbourhood of the corresponding coordinate of $x$ on the first
$n$ entries of the earlier lists and the list for $x$, using decreasing
bases. All coordinates ever used converge to their targets, and the
remaining ones are constant. Hence this is a $W$-space.

Suppose a countable weak base exists.
For each coordinate $i$ the open condition that the value at $i$ is
different from a fixed nonbasepoint value contains the zero-support
point, and therefore contains some weak base member there. Some one
member excludes that value on uncountably many coordinates. Pick a
sequence of distinct such coordinates and place the nonbasepoint value
at just one of them in each term. The terms converge to the zero-support
point and have no other cluster point in the product, since they are
eventually constant in every coordinate and $Y$ is $T_1$. Hence the
complement of their range contains an ordinary neighbourhood of each
of its points other than the zero-support point, and contains a weak
base member there as well. It would be open, contradicting convergence.

## Ranks 74, 363 and 703

In a strongly Choquet space where every point closure is $G_\delta$,
take a nonempty irreducible closed set $D$ and $x\in D$. Write
$C=\overline{\{x\}}=\bigcap_n U_n$ with $U_n$ open. Then the sets
$C\cup(X\setminus U_n)$ form a countable closed cover. One member
must contain a nonempty relatively open subset of $D$. Otherwise,
against a winning strategy keep marking points in $D$, on round $n$
avoiding that cover member inside the previous reply. This would
give a play with empty intersection.

The relatively open subset meets $U_n$ by irreducibility. Hence $C$
contains a nonempty relatively open part of $D$, which is dense in
$D$, so $D=C$. This proves quasi-sobriety, which implies
well-filteredness. This applies to all $G_\delta$ spaces and in
particular whenever singletons are $G_\delta$, since then points
are closed. In that latter case the space is sober. A $G_\delta$
diagonal suffices by taking sections.

## Ranks 152, 153, 175, 180, 211, 248, 311, 347, 497, 513, 515, 532, 561, 573, 613, 659 and 857

For a compact metric space $Y$ take $X=Y\times\mathbb N$ with basic
neighbourhoods of $(y,n)$
$$
   (V\times\{n\})\cup (Y\times\{m:m\ge k\}),
   \qquad y\in V\text{ open},\quad k>n .
$$
All nonempty open sets meet, so every continuous real function is
constant. Consequently this space is basically disconnected, strongly
zero-dimensional, and an F-space under either definition.

Each layer $Y\times\{n\}$ is closed with the original metric topology.
Every open subset of $X$ is a countable union of closed sets, by taking
such representations on the individual layers. The complement of the
diagonal is likewise $F_\sigma$, by considering pairs of layers. A
symmetric distance uses the metric within a layer and
$1/(1+\max(m,n))$ between points of different layers $m,n$.
Small balls are neighbourhoods forming a base.

The space is subparacompact. On each layer choose a countable family of
closed subsets covering it and refining a given open cover, using
metrizability and compactness. For each such closed subset take one
open cover member containing it together with all other members minus
that subset. These countably many open refinements cover every point
exactly once in at least one refinement.

Every path lies in one layer by the theorem on countable closed
partitions of an interval. Consequently the fundamental groups and
higher homotopy groups in each layer persist in $X$, since the relevant
parameter spaces are path connected. Likewise the singular chain
complex splits as the direct sum of the layer complexes.

* Use the circle for 152, 175, 248, 311, 515, 561, 573 and 659.
* Use the real projective plane for 153, 211, 513, 613 and 857.
* Use the figure eight for 180 and 532.
* Use the two-sphere for 347 and 497.

## Rank 393

Points in a hereditarily Lindelöf locally Hausdorff space are
$G_\delta$. Work in an open Hausdorff neighbourhood $U$ of $x$.
For each $y\in U\setminus\{x\}$ choose disjoint open sets about $y$
and $x$. Countably many of the first sets cover $U\setminus\{x\}$.
Intersecting $U$ and the corresponding second sets gives $\{x\}$.

## Rank 394

Coherent $k_3$-spaces are KC, so have unique sequential limits.
In fact, they are $T_1$ and therefore all subsets are saturated.
Each compact $A$ meets each compact Hausdorff $K$ in a compact set
by coherence. This makes the trace closed in $K$, as required.

## Ranks 60, 163, 241, 364, 594, 965 and 979

Use disjoint uncountable sets $D_i$, for $i$ running over an
uncountable index set. Each point of their union $D$ is isolated.
Add two points $a,b$ with the following basic neighbourhoods.

* At $a$, adjoin to $a$ a cofinite subset of each $D_i$, chosen
  independently.
* At $b$, adjoin to $b$ the union of all but finitely many $D_i$.

The space $Y$ is compact. Any two neighbourhoods of $a,b$ together
miss only finitely many isolated points. Each subspace is
paracompact, since one can choose a cover member for each of the
at most two nonisolated points and add the remaining singletons.
The same refinement is point finite.

A subset missing $a$ accumulates there exactly when it meets some
$D_i$ in an infinite set. A subset missing $b$ accumulates there
exactly when it meets infinitely many $D_i$. Each failure of
closedness thus has a compact Hausdorff witness consisting of the
missing limit and a sequence of distinct isolated points, either in
one set or in pairwise distinct sets. This proves the $k_3$ property.

All compact subsets are closed. A compact subset missing $a$ meets
each closed discrete $D_i$ in the space with $a$ deleted in only
finitely many points. A compact subset missing $b$ meets just
finitely many $D_i$, since otherwise picking one point per occupied
set gives an infinite closed discrete subset in the space with $b$
deleted. Thus $Y$ is KC, whence weak Hausdorff. It has closed
retracts since every retract of a compact space is compact. It is
also $k_2$-Hausdorff. Indeed the image of a compact Hausdorff test
map is Hausdorff, since the map is closed onto its image and
distinct fibres can be separated by disjoint opens. Apply this to
the disjoint union of two test maps on the same domain.
The space is compactly generated by the compact Hausdorff subspace
tests. The two strategic $k$-cover conditions hold vacuously by
compactness.

The two special points can be distinguished in either direction by
regular open sets. The complement of $\{a\}\cup D_i$ is one such
set. Another is the complement of $\{b\}\cup T$ for a transversal
$T$ containing one point of each $D_i$. Indeed the two deleted sets
are closures of open sets. Isolated singletons are clopen.

For an $\omega$-cover select a member containing both special
points. Its complement is finite. For a sequence of such covers,
after each selection keep a list of all finite subsets of the union
of the complements seen so far. Schedule every listed set at some
later turn, for example by enumerating pairs consisting of a stage
and a position on its finite list with each pair scheduled after its
stage. Choose a member containing the scheduled set and both special
points. For any finite $F$, the subset of $F$ ever omitted lies on
some list, so a later choice contains all of $F$. This proves
$\omega$-Rothberger.

Finally use the cover by the complements of the two special points.
For each of countably many open refinements, choose one member at
$a$ and one at $b$. They must be distinct. Some $D_i$ is included
in every chosen member at $b$. The chosen members at $a$ include
all but countably many of that $D_i$ in common. Hence a single
point belongs to at least two members of every refinement. This
disproves subparacompactness.

## Ranks 319, 475, 585 and 774

Take the countable version of $Y$ in rank 60, with countably
infinitely many countably infinite sets $D_i$. The arguments for
compactness, the KC property, and the compact Hausdorff subspace
tests still work. The points $a,b$ are inseparable, so $Y$ is
non-Hausdorff. For 585 take the disjoint union $Z$ of two copies
of this $Y$, and for the other ranks set $Z=Y$.

Adjoin $p$ to $Z$ with basic neighbourhoods the complements of
compact Hausdorff subsets of $Z$, keeping $Z$ open. Such subsets are
closed, and finite unions are compact Hausdorff by the closed gluing
lemma. For the latter assertion, take the quotient of the compact
Hausdorff disjoint union onto the union in $Z$. This is a closed map
with compact fibres, so disjoint open sets around distinct fibres
give disjoint open neighbourhoods in the image. In particular $p$
is adherent to $Z$, producing a nonclosed compact subset in the
extension $X$.

For a continuous map $f$ from a compact Hausdorff space to $X$,
if the image misses $p$ it is compact Hausdorff in $Z$ by the KC
argument for rank 60, and therefore closed in $X$. Otherwise let
$K$ be any compact Hausdorff subspace of $Z$. This is closed in $X$,
so the intersection of the image with $K$ is the image of a compact
set and is closed in $K$. The compact Hausdorff subspace tests on $Z$
give closedness of the image in $X$. This proves weak Hausdorffness.
The extension is hereditarily paracompact since it has only finitely
many nonisolated points.

For semi-Hausdorffness in the two-copy version, regular open sets
from the argument at rank 60 stay regular open in $X$. No open set
within one copy has $p$ in its closure's interior, since every
neighbourhood of $p$ meets the other open copy. Conversely each point
of $Z$ lies in a compact Hausdorff subset which is the closure in $X$
of an open set. Use a singleton, $\{a\}\cup D_i$ or
$\{b\}\cup T$ as appropriate. Its complement is regular open and
contains $p$.

In the one-copy version the map fixing $Z$ and sending $p$ to $a$
is continuous. A closed subset of $Z$ missing $a$ is compact Hausdorff,
since $Z\setminus\{a\}$ is Hausdorff. Hence there is a nonclosed
retract. For 319 and 774 take the cone over $X$. This is contractible,
and the cone over $Z$ is still a nonclosed retract. The cone is weak
Hausdorff. For an image of a compact Hausdorff space the height
coordinate detects closedness at the vertex if it is missing. On
a closed slab bounded away from the vertex the image is again an
image of a compact Hausdorff space and lies in the product of $X$
with a compact interval. Projecting to $X$ gives a compact Hausdorff
subspace by the closed-map argument, which here applies by weak
Hausdorffness. The image is thus closed in the product of that
closed subspace with the interval, hence in the slab.

## Rank 408

Let $Y=[0,\omega_1)\times[0,1]$. Keep it open and adjoin $p$ with
neighbourhood base
$$
 \{p\}\cup\bigl((\beta,\omega_1)\times(0,1/n)\bigr),
 \qquad \beta<\omega_1,\quad n\ge1.
$$
All points are $G_\delta$, using first countability on the open
subspace $Y$ and letting $n$ tend to infinity at $p$. The dense
proper subspace $Y$ is countably compact because each countable
subset is contained in a compact initial block.

For any compact $K$ intersect it with the complements of the displayed
neighbourhoods for $\beta=0$. These intersections are compact subsets
of $Y$ and cover $K\cap Y$. Each has bounded ordinal projection,
so $K\cap Y$ lies in a single bounded initial block. Such a block is
closed even in the extension. Thus $K\cap Y$ is compact, hence closed
in the block and in the extension. As $\{p\}$ is closed too, this
proves the KC property.

## Ranks 202 and 792

Let $Y$ be the countable-support subspace of $[0,1]^{\omega_1}$
and give it the cocompact topology, producing $X$. Any countable
subset of $Y$ is contained in an ordinary compact subcube on
countably many coordinates. On each such subcube the topology is
unchanged, since ordinary closed subsets of that subcube are
compact. Thus a sequence has at most one limit, by considering a
subcube containing the terms and both proposed limits.

The map from $[0,\omega_1]$ to the full cube sending $\alpha$ to
the characteristic function of $[0,\alpha)$ is continuous by
coordinate inspection. Its final value is outside $Y$, so every
compact subset of $Y$ is eventually avoided. With target $X$ one
may therefore give the final point any prescribed value, retaining
continuity. Two extensions with different final values violate the
$k_2$-Hausdorff condition.

Every nonempty open set in $X$ is path connected. Given an ordinary
compact $K\subseteq Y$ and $x,y\in Y\setminus K$, choose basic
neighbourhoods in the full cube of $x$ and $y$ disjoint from $K$.
Outside the finite coordinates specified in either one there is
a finite set $F$ such that no point of $K$ is identically one on
$F$. Otherwise compactness would give a point of $K$ equal to one
on uncountably many coordinates. Move each of $x,y$ linearly to
value one on $F$, staying inside its chosen neighbourhood, and
use a straight segment between the resulting points. All these
ordinary paths have countable support and avoid $K$.

For 792 take the cone on $X$. This is contractible, still fails
the coincidence-set condition on its base, and has unique sequential
limits. The continuous height function forces any two proposed limits
to have the same height. At positive heights the projection to $X$
then identifies them.

## Rank 354

Use $X=Y\times\mathbb Q$, with $Y$ the compact non-Hausdorff KC space
in rank 60. Compact subsets have empty interior by projection to the
rational factor. The diagonal of a copy of $Y$ at height zero is
compact and fails to be closed in $X^2$.

Let $(y,q)\in\overline K$ for compact $K\subseteq X$. For each closed
neighbourhood $V$ of $q$ the projection of $K\cap(Y\times V)$ to $Y$
is compact and hence closed, so contains $y$. Thus $q$ is in the
closure of the set of heights attained by $K$ over $y$. This set
of heights is compact since $\{y\}$ is closed, so $(y,q)\in K$.

## Ranks 464 and 671

Take an uncountable subset $B$ of the real line containing no
uncountable compact set. For example enumerate all nonempty perfect
sets in order type $\mathfrak c$, at each step choosing two previously
unused points and retaining just the first for $B$. Each perfect set
has cardinality $\mathfrak c$, and every uncountable closed subset
of the line contains a nonempty perfect set.

Let $Y$ consist of $B\times\{0\}$ and the grids
$2^{-n}\mathbb Z\times\{2^{-n}\}$ for $n\ge1$, with the usual plane
subspace topology. Every compact subset of $Y$ is countable, and
every nonisolated point is a limit of a sequence of distinct isolated
points. Adjoin $p$ as in rank 12 with neighbourhoods the complements
of countable closed subsets of $Y$. This point is not $G_\delta$.

As in rank 12, the closure in $Y$ of the trace of any compact set
$K$ of the extension is compact. Indeed, otherwise that trace would
contain an infinite closed discrete sequence, still closed in the
extension. The closure is consequently countable, so $p$ is isolated
in $K$ whenever present. Thus $K\cap Y$ is compact and countable,
hence closed in the extension. The space is KC and therefore weak
Hausdorff. A countable base of $Y$ together with $\{p\}$ gives a
countable $k$-network by covering $K\cap Y$ with finitely many base
members. In particular it is a $\sigma$-locally finite network.

Each point of $Y$ lies in a countable regular closed subset of the
extension, using an isolated singleton or an isolated sequence with
its limit. Its complement is regular open, containing $p$ and missing
the chosen point. In the other direction choose an open set about
the chosen point in $Y$ whose closure there misses an uncountable
open subset of $Y$. Such a choice works because an uncountable
second countable metric space has uncountably many points at which
all neighbourhoods are uncountable. Taking the interior of the
closure in the extension gives a regular open set missing $p$.
Points of $Y$ are distinguished from one another by regularising
disjoint neighbourhoods. This proves semi-Hausdorffness.

## Rank 702

Use the [Fortissimo space](../../content/spaces/fortissimo-uncountable/index.md)
with the nonisolated point doubled, making each of the two copies
an open chart. The space is locally Hausdorff and $T_1$. The two
special points cannot be separated, so $R_1$ fails. A compact subset
is finite, since infinitely many isolated points would give a
countably infinite closed discrete subset. Thus all compact
subspaces are Hausdorff.

## Ranks 453, 830 and 999

Let $M$ be the finite-support subspace of $[0,1]^{\mathbb N}$. Adjoin
$\infty$ using complements of compact subsets of $M$ as basic
neighbourhoods at $\infty$, keeping $M$ open, and call the resulting
space $Y$. It is compact. No point of $M$ has a compact neighbourhood,
since the closure of any basic neighbourhood in the full cube includes
points of infinite support. Thus $\infty$ cannot be separated from
any point of $M$.

Nevertheless $Y$ is KC. Each compact $C\subseteq M$ is closed in $Y$.
For compact $A$ containing $\infty$, the intersection $A\cap C$ is
compact and hence closed in $C$. It follows that $A\cap M$ is
closed in $M$, by the convergent sequence tests in this metric space.
Thus $A$ is closed in $Y$.

The complement in $M$ of each compact set is path connected by the
finite-coordinate argument in rank 202, now taking a point of infinite
support outside any finitely many coordinates. There is a path to
$\infty$ within the corresponding neighbourhood, by raising successive
coordinates to one in time intervals exhausting $[0,1)$, starting with
the prescribed finite blocking set already at value one. This path
tends to the all-ones point in the full cube, so eventually avoids
each compact subset of $M$. This proves that $Y$ is path connected
and locally path connected.

Take a countably infinite dense subset $B\subseteq M$ and put
$I=B^{\mathbb N}$ and $P=Y^I$. The product is compact, path connected
and locally path connected. Every compact Hausdorff test map into $P$
has closed Hausdorff image. Each coordinate image is compact Hausdorff
by the KC property and the closed-map argument of rank 60. Hence the
whole image sits in a closed Hausdorff subproduct, where it is
compact and therefore closed.

Define $d_n\in P$ by $d_n(i)=i(n)$, and let $D=\{d_n:n\in\mathbb N\}$.
This is an infinite discrete subspace by looking at individual binary
valued coordinates distinguishing a single $n$ from all other indices.
Every compact Hausdorff subspace $H$ of $P$ meets $D$ in just finitely
many points. Otherwise there is some $i\in I$ mapping the corresponding
infinite set of indices onto $B$. Then the coordinate projection of
$H$ is closed and Hausdorff in $Y$ and contains $B$. As $B$ is dense
in $Y$, this contradicts non-Hausdorffness.

Identify the two copies of $D$ in the disjoint union of two copies
of $P$ and take the quotient $X$. Both copies of $P$ embed by the
continuous folding map $r:X\to P$. The two compact copies intersect
in the noncompact discrete set $D$. Singletons are closed by the
quotient definition, so this violates coherence. The space is path
connected, so it has open path components and is $\sigma$-connected
by the countable closed partition theorem for an interval. It is
locally connected as a quotient of a locally connected space. Indeed
the preimage of each component of an open subset is a union of open
components of the preimage of that subset.

For any two compact Hausdorff test maps into $X$, their images project
under $r$ into a single closed compact Hausdorff subspace $H$ of $P$,
using the disjoint union of the test domains. Then $r^{-1}(H)$ is
closed and Hausdorff. It is the quotient of two copies of $H$ with
a finite set identified point by point, since restricting a quotient
to the preimage of a closed subset gives a quotient. Hence the two
maps have closed coincidence set, and each has closed image. This
establishes both $k_2$-Hausdorffness and weak Hausdorffness.

## Rank 839

In a space with a $\sigma$-locally finite network every countably
compact subspace has a countable network, since each locally finite
layer restricts to finitely many nonempty members. Hence each such
subspace is hereditarily Lindelöf, compact, and
[sequentially compact](../../content/theorems/compact-hereditarily-lindelof-implies-sequentially-compact.md).
If sequential limits are unique, any sequence in the intersection
of two compact sets has a subsequence converging in the first and a
further subsequence converging in the second to the same point.
The intersection is sequentially compact and thus compact. This
proves coherence.

## Ranks 627 and 667

Take the cone on the countable version of the compact KC space $Y$
from rank 60. This is contractible and contains the non-Hausdorff
compact base. Thus compact subspaces need not be Hausdorff, and the
diagonal of the base is a nonclosed compact subset of the square.

Every subspace of the cone is Lindelöf, being a countable union of
subspaces of intervals along the individual rays. Thus every countably
compact subset is compact. Such a subset is closed away from the
vertex by restriction to closed slabs of positive heights, which are
KC by the product proof of rank 354 with the interval in place of the
rationals. If the vertex is missing, the compact set of heights misses
a neighbourhood of zero. This proves the strongly KC condition.

## Rank 954 under diamond

Take the [one-point compactification of Ostaszewski's space](../../content/spaces/ostaszewski-compactification/index.md).
The compactification is Hausdorff and hereditarily separable, giving
the KC property and countable spread. The original space is a
nonclosed countably compact subspace. Indeed it is sequentially closed
in the sequentially compact compactification. This gives a conditional
witness under the diamond principle.

## Ranks 525, 548, 879 and 949

The contractible cone of ranks 627 and 667 is also CGWH. The KC
property implies weak Hausdorffness. The base $Y$ satisfies the
compact Hausdorff subspace tests for closedness, and so does
$Y\times[0,1]$. Indeed let $A$ pass these tests on the product. For
every closed interval $J$ the projection of $A\cap(Y\times J)$ to
$Y$ is closed. Its trace on each compact Hausdorff subspace $K$
is the projection of the closed subset $A\cap(K\times J)$ of
$K\times J$, hence closed in $K$. For $(y,t)\notin A$ take $J$
a neighbourhood of $t$ missing the closed fibre of $A$ over $y$.
The product of the complement of the projection with $J$ gives a
neighbourhood missing $A$.

Compact Hausdorff map tests descend to the quotient cone by
composition with the quotient map. The cone is path connected,
has finitely generated total homology and is semilocally contractible
and weakly locally simply connected. It is $T_1$ and fails $R_1$
because the base is non-Hausdorff. No neighbourhood of the vertex
is Hausdorff, since it contains an entire positive-height copy of
$Y$ by compactness of $Y$.

## Ranks 86, 101, 292 and 950

Take countably many disjoint copies $G_j$ of the uncountable
construction of rank 60. Adjoin $c$ with neighbourhoods consisting
of $c$ and all but finitely many whole copies. The result $Z$ is
compact and KC. Compact sets have closed traces in each clopen
copy and meet only finitely many copies if they miss $c$. Compact
Hausdorff subspace tests detect closedness within each copy and
at $c$, using a sequence from distinct copies in the latter case.

Now adjoin countably many points $p_n$, with basic neighbourhoods
$$
  \{p_n\}\cup\bigl(Z\setminus(G_n\cup K)\bigr)
$$
for compact Hausdorff $K\subseteq Z$. Compact subsets meet the
closed discrete set of new points in a finite set, so the compact
sets $Z\cup\{p_j:j\le n\}$ are cofinal among compact subsets.
Thus the space $X$ is $\sigma$-compact and $k$-Rothberger by selecting
a member covering the corresponding compact set at each stage.

For weak Hausdorffness first work in $Z\cup\{p_n\}$. Here $G_n$ is
clopen and the rest is the one-point extension of $Z\setminus G_n$
as in rank 585. Thus any image of a compact Hausdorff domain in this
open chart is closed there and Hausdorff. Its intersection with $Z$
is closed in $Z$, hence compact, and is Hausdorff as a subspace of
the image. Such a compact Hausdorff subset is closed in $X$ and
$p_n$ is closed too. For a general map take the open cover of the
compact Hausdorff domain by preimages of these charts. By regularity
and compactness choose finitely many closed sets covering the domain
and subordinate to this cover. Their images are closed in $X$ by
the chart argument. This proves weak Hausdorffness and hence
$k_2$-Hausdorffness.

Regular open sets within each $G_j$ remain regular open in $X$,
since every neighbourhood of $c$ or of a new point meets some
other copy in an open set. To distinguish $c$ from $p_n$, use an
ordinary neighbourhood of $c$ omitting a copy $G_j$, $j\ne n$,
and take the interior of its closure. Every neighbourhood of $p_n$
meets that omitted copy, since no compact Hausdorff set contains
$G_j$. This also distinguishes $c$ from points of any chosen
omitted copy. Similarly a basic neighbourhood of $p_n$ misses
$G_n$, so its regularisation misses the other new points, whose
neighbourhoods all meet $G_n$. Finally every point of $Z$ lies in
a compact Hausdorff regular closed subset of $X$. Within a copy
use the sets at rank 585, and for $c$ take isolated points from
distinct copies together with their limit $c$. The complements of
these sets are regular open and contain all new points. Thus $X$
is semi-Hausdorff.

Every point has a compact neighbourhood. At $a$ in $G_0$, every
neighbourhood has closure in $G_0$ containing both $a$ and $b$.
No compact Hausdorff subset of $Z$ contains this neighbourhood,
since within its closure $a$ and $b$ are still inseparable.
Consequently the closure in $X$ contains every $p_n$ for $n>0$,
so cannot be compact.

A compact Hausdorff subset of $G_0$ meets only finitely many $D_i$
in infinite sets. Otherwise both $a,b$ belong to the subset by
closedness and they cannot be separated there. Thus countably
many compact Hausdorff subsets of $Z$ cannot cover $G_0$.

Use the countable cover by $Z\cup\{p_n\}$. For any sequence of open
refinements of this cover take one member at each $p_n$, $n>0$, in
each refinement. All these countably many choices have a common
point in $G_0$, by the preceding paragraph. Within each refinement
the chosen members are distinct, so the common point belongs to
infinitely many members in every refinement. This disproves
submetacompactness and rules out a point-finite refinement of this
countable cover.

## Ranks 483, 559, 716 and 882

Let $L$ be the finite-support subspace of $[0,1]^{\mathbb N}$ with
the final topology for the sequence of finite cubes $L_n$ supported
in the first $n$ coordinates. Let $K$ be the product of the Hawaiian
earring with $[0,1]^I$, where $|I|>\mathfrak c$. Take $X=L\times K$.
The sequence $L_n\times K$ is cofinal among compact subsets. Indeed
any compact projection to $L$ escaping the stages would contain
an infinite sequence meeting each stage in only finitely many
points. All subsets of that sequence are closed in $L$, impossible
by compactness. No $L_n$ has interior, by looking inside the next
cube, so $X$ is nowhere locally compact.

The product topology is final for the stages. For any subset with
closed trace on each stage and any closed $C\subseteq K$, the
projection of its intersection with $L\times C$ to $L$ has closed
trace on each finite cube by compactness and is therefore closed.
For a point outside the subset, choose a closed neighbourhood in
$K$ of its second coordinate missing the closed fibre above its
first. Taking the complement of the corresponding projection in
the first coordinate gives a product neighbourhood avoiding the
subset. Thus $X$ is a $k_{\omega,1}$-space. The compact stages also
supply a Markov $k$-Rothberger strategy by covering the $n$th stage
in turn $n$, and hence give $k$-Mengerness.

The cube in $K$ has uncountable tightness. The all-ones point is
adherent to the finite-support points yet not to any countable
subset of them. This also precludes a countable network. Its weight
exceeds $\mathfrak c$, since a local base at zero requires basic
refinements mentioning every coordinate. Finally each neighbourhood
at a point projecting to the common point of the Hawaiian earring
contains an entire small circle in the corresponding copy of the
earring. Projecting onto the earring and retracting onto that
circle shows the loop cannot contract in $X$.

## Rank 863

Take a copy of $[0,\infty)$ and attach countably many copies of the
closed unit disk, putting the centre of disk $n$ at the integer $n$
and identifying all disks pointwise off their centres. Use the
quotient topology. Each disk embeds, since its ordinary open sets
extend by allowing a small interval on the ray about its centre
when necessary, and the ray embeds since its opens extend by
including all noncentral disk points. The initial ray segments
together with finitely many disks give an increasing sequence of
compact stages detecting closedness by the quotient definition.

Two points of the ray or two noncentral points can be joined by
ordinary arcs. For a noncentral point and a point of the ray,
follow a radius into an integer and then a ray segment with no other
integer on it. This arc is embedded, since on the union of one disk
and such a segment the topology is the ordinary wedge topology.
Indeed opens on this finite wedge extend by prescribing the same
noncentral part in the other disks and restricting the ray extension
to miss all other integers.

Use the open cover consisting of all noncentral points together
with a varying open interval of the ray of length less than one.
An open refinement must have distinct members for the different
integers. Any two such members meet in the punctured disk, so the
refinement cannot be star finite.

## Ranks 282 and 487

Use a metric hedgehog with $2^{\mathfrak c}$ copies of $[0,1]$
identified at zero and the path metric. It has the required
cardinality and a $G_\delta$ diagonal. The radial contraction is
continuous, giving finitely generated total homology, and the
paths along one or two arms give arcs.

For a finite open cover, fix a member about the vertex and a
radius $r>0$ such that the ball of radius $3r$ is contained in it.
On each arm independently subdivide into equal intervals of mesh
less than $r$ and less than half a Lebesgue number for the restricted
cover. Assign each vertex of the subdivision to a cover member
containing its open star, using the fixed member for all vertices
at height at most $r$. The unions of stars with the same assignment
give an open shrinking of order at most two. At the vertex the fixed
member's union contains the whole ball of radius $r$, as required
for openness there.

## Rank 961

Modify a metric hedgehog with uncountably many arms. At the vertex
allow a uniform initial interval on all arms with countably many
exceptions, on which arbitrarily shorter positive initial intervals
may be chosen. The result still has a $G_\delta$ diagonal since the
identity to the metric hedgehog is continuous and injective.
The radial contraction works in every basic neighbourhood of the
vertex, since each smaller basic neighbourhood is invariant under
all the contraction maps. Together with the ordinary positive arms
this gives $LC^1$.

Partition the arms into countably many uncountable classes, indexed
by $n\ge 1$. Take one point per arm, at height $1/n$ in class $n$.
Every vertex neighbourhood meets this set by choosing a large $n$
and avoiding the exceptional arms. But every countable subset can
be excluded by shortening just its occupied arms.

## Rank 367

Wedge uncountably many countably infinite cofinite spaces at one
point $p$, using the final topology for the inclusions. Distinct
arms with $p$ removed are disjoint nonempty open sets. Every real
function continuous on the wedge is constant, since it is constant
on each hyperconnected arm and these constants agree at $p$.
Enumerate the points other than $p$ in each arm. Every subset of
the layer of $n$th points is closed, by restriction to each arm.
Thus every subset is $F_\sigma$ and hence also $G_\delta$.

## Ranks 382, 748 and 875

Let $T$ be the tree of finite binary strings. Adjoin one point $p$,
keeping all strings isolated. The neighbourhoods of $p$ have
complements meeting every infinite branch in just finitely many
strings. This gives a countable Hausdorff space $Y$. For each
branch, its strings together with $p$ form a compact subset.

Every compact subset of $Y$ meets $T$ in a set covered by finitely
many branches. Otherwise the trace has an infinite antichain, which
is closed discrete in $Y$. To find such an antichain, start at
the root and always pass to a child below which the trace still
cannot be covered by finitely many branches. The other child has a
descendant in the trace at infinitely many steps, counting the child
itself as a descendant. Otherwise a tail of the chosen branch alone
would cover the trace below some node. These side choices give the
antichain.

For a finite nonempty family $F$ of infinite branches let $A_F$ be
the set of minimal strings outside their union. It is an antichain.
Thus $Y\setminus A_F$ is open, and these proper opens form a
$k$-cover by the compactness argument above. The only branches they
contain in full are those belonging to $F$, because a branch outside
$F$ has a first prefix outside the union. No countable subfamily
can therefore cover all compact subsets in the required sense.

For 748 take $Y\times\mathbb Q$. It is countable, so enumerating
the points and covering one per turn gives the strategy. It is
nowhere locally compact by projection to $\mathbb Q$. The pullback
of the $k$-cover along the first projection still has no countable
$k$-subcover, by considering one horizontal copy of $Y$.

For 382 and 875 take $Y$ times the indiscrete space of cardinality
$2^{\mathfrak c}$. The same pullback works. This space has a
countable network of fibres, so is hereditarily Lindelöf, and is
$\omega$-Rothberger. Enumerate the finite subsets of $Y$ and on
each turn choose a cover member containing one representative of
each fibre listed at that turn. It then contains each such fibre
in full.

## Rank 814

Give a regular cardinal $\kappa>\mathfrak c$ its topology of upper
sets, and take its product with the rationals. Every dense subset
must project to a cofinal subset of $\kappa$, and every compact
subset has empty interior by projection to the rationals. A discrete
subspace has at most one point at each rational height, because
two distinct ordinals are comparable. Thus the spread is countable.

## Rank 901

In a locally countable space of weight at most $\mathfrak c$, the
countable members of a basis of size at most $\mathfrak c$ cover
the whole space, by refining a countable neighbourhood of each
point. Hence the cardinality is at most $\mathfrak c$, strictly
less than $2^{\mathfrak c}$.

## Rank 213

Use a root $p$, pairs $x_n,y_n$ for $n\ge1$ and isolated points
$z_{nm}$ for $n,m\ge1$. For a symmetric distance prescribe
$$
 d(p,x_n)=d(p,y_n)=1/n,\qquad
 d(x_n,z_{nm})=d(y_n,z_{nm})=1/m,
$$
and distance one for all remaining distinct pairs. Give the set
the topology testing openness by these balls at each included
point. A set containing $p$ must contain all but finitely many
pairs, and whenever it contains either member of a pair it must
contain the corresponding row of isolated points cofinitely.
These conditions suffice for openness.

Every neighbourhood of the root contains both members of some
pair, inseparable there because of the shared convergent sequence.
For a finite open cover choose an index at $p$ and assign it to
both members of all sufficiently late pairs. Assign one available
index to each remaining member. On the $n$th row of isolated
points assign both corresponding indices for all sufficiently
large $m$, and otherwise any one available index. This gives an
open shrinking of order at most two.

## Rank 972

Use the tree of finite strings of positive integers. Give a parent
and its $n$th child symmetric distance $1/n$, with all remaining
distinct pairs at distance one. Use the topology defined by these
balls. A set is open exactly when for each of its nodes it contains
all but finitely many children of that node. Thus every parent
together with its children is a compact Hausdorff convergent
sequence, and these subspaces detect closedness.

Given any sequence $(U_i)$ of nonempty open sets, inductively
choose distinct nodes $v_i\in U_i$, possible since every nonempty
open set is infinite. Then choose a child $w_i$ of $v_i$ in $U_i$.
The complement of the set of all $w_i$ contains the root and
is open, since each node loses at most one child. None of the
$U_i$ lies in it. Thus the root has uncountable $\pi$-character.

## Ranks 507 and 782

Take the quotient of three copies $A,B,C$ of $[0,1]$. Identify
$A$ and $B$ pointwise at positive coordinates, leaving the zeroes
$a,b$ distinct. Attach the endpoints of $C$ to $a,b$, respectively.
As at rank 863 the three intervals embed. For example an open
neighbourhood of $a$ in $A$ extends by its positive part in $B$
and a short initial segment in $C$. The subspace $C$ embeds by
extending its opens to include every positive point of $A$.
Any two points are joined by an arc. To join a common positive
point to an interior point of $C$, use a subinterval of $A$
followed by a segment of $C$ missing $b$. The resulting topology
on that union is the ordinary interval topology, by extension of
opens in the same way.

The two compact intervals $A,B$ meet in the noncompact subspace
$(0,1]$. Singletons are closed, so this refutes coherence.
The two parametrisations of $A,B$ have nonclosed coincidence
set $(0,1]$, refuting $k_2$-Hausdorffness.

The interval $C$ and the common closed subintervals $[1/n,1]$ of
$A,B$ are closed in the whole space by the quotient definition.
They give a countable cover by compact metric subspaces. Refining
a cover on each of these by finitely many relatively closed sets
gives a countable closed refinement, hence subparacompactness by
the argument at rank 152.

For a finite open cover choose members containing $a$ and $b$.
Keep these two members unchanged. On their closed complement, a
compact set within the open sum of two ordinary intervals, it
suffices to cover two compact subintervals avoiding the endpoints
$a,b$. On those subintervals use a subdivision fine enough that
each open star fits inside a single original cover member, extending
the end stars slightly within the ambient open intervals. These
open sets have order at most two. Taking unions according to the
assigned cover members and including the original two chosen sets
gives an open shrinking of order at most four. Thus the dimension
is finite.

## Rank 198

Every locally countable space with open path components is basically
disconnected. Indeed a path has compact image, so finitely many
countable neighbourhoods cover it. Under any continuous real function
its image is then a countable connected real set and hence a singleton.
Thus the real function is constant on each path component. Every
cozero set and its complement are unions of open path components,
making the cozero set clopen.

## Rank 932

Take the cone on the Sorgenfrey line. It is contractible. It is also
hereditarily Lindelöf, since this property descends under continuous
surjections and holds for the product of a hereditarily Lindelöf
space with a second countable space. For the product, cover an open
set by rectangles refining its given open cover. For each fixed basic
second factor, extract countably many first factors covering their
union. These countably many collections together suffice.

The Sorgenfrey line, a closed subspace of the cone at height one,
fails the $\omega$-Lindelöf property. Take all opens $U$ whose
square meets the antidiagonal in only finitely many points. These
form an $\omega$-cover. For a finite set of centres take right
half-open intervals sufficiently short that no pair of intervals
about centres with negative sum contains a pair with zero sum.
For centres with nonnegative sum the only possible pairs with zero
sum are the centres themselves. No countable family of such squares
covers the antidiagonal. Extending each $U$ by the whole complement
of the closed subspace gives the same failure on the cone.

## Remaining obstacles

These observations give restrictions on potential examples. They do
not decide the indicated questions.

* For 87, 103 and 274, replacing compact Hausdorff map tests by
  compact Hausdorff subspace tests would force sequentiality by the
  smallness assumptions on the compact subspaces. For map tests the
  problem is that an image can be non-Hausdorff. In particular a
  weak Hausdorff candidate is ruled out, since then the closed-map
  argument in rank 60 restores Hausdorffness of the images.
* For 390 a compact KC space failing the compact Hausdorff subspace
  tests would suffice. The two-point construction at rank 60 always
  has enough convergent sequences to pass these tests. The product
  at rank 453 has a subset invisible to them, but it fails the KC
  condition, as seen by imposing equality in two of its coordinates.
  Indeed this equality defines a compact nonclosed subset.
* For 514 the product at rank 453 uses uncountably many coordinates
  to obstruct every infinite subsequence via an appropriate projection.
  This loses the $G_\delta$ point condition, since each countable
  family of basic neighbourhoods leaves some coordinate unrestricted.
  Using only countably many factors from the countable version of
  rank 60 instead gives a countable network, where 839 rules out
  the desired combination.
* For 918 the failure of subparacompactness at rank 60 relies on
  countably many neighbourhoods at both special points retaining
  a common isolated point. That particular obstruction cannot survive
  when the special points are $G_\delta$. A similar attempt with
  two special points for 456 also fails, since a $G_\delta$ diagonal
  gives $G_\delta$ singletons. More generally a space with only two
  nonisolated points, both $G_\delta$ and closed, is subparacompact.
  Shrink their neighbourhoods on countably many rounds within
  designated cover members, avoiding the other special point.
  On each round add the singletons still uncovered. Every isolated
  point eventually lies outside both decreasing neighbourhoods.
* For 936 the two-copy quotient at rank 453 has an immediate
  obstruction to closed retracts. Folding onto one copy is a
  retraction, and that copy is not closed since its inverse image
  in the other summand is the infinite discrete nonclosed set $D$.
  The bridge at rank 507 also admits a folding retraction. One can
  collapse the bridge to $a$ and map the two overlapping intervals
  onto the one beginning at $a$.
* For 184, 557 and 876 the weak bases present a different obstacle.
  A countable local base in a $T_1$ space immediately gives
  $G_\delta$ points. In 557 this would bound the cardinality by
  $\mathfrak c^{\aleph_0}=\mathfrak c$ by coding each singleton
  using countably many members of the given basis. The weak base
  sets are not required to be neighbourhoods, so this coding
  argument needs an additional step.

This note was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
