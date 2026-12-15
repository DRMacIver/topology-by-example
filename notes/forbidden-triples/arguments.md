# Arguments for the triple search

Each line of [rules.txt](rules.txt) gives a forbidden conjunction, with the
argument label first. These auxiliary facts range from two to five literals.
Only [the selection](triples.csv) is restricted to three. These are informal
arguments in ZFC except for M2 and M3. The [canonical definitions](../../content/properties/)
matter especially for non-Hausdorff spaces, the empty space and the games.
The letters and numbers are stable lookup keys.

## Paths and local structure

**A2.** A nullhomotopic neighbourhood inclusion joins all points of the
neighbourhood by paths in the whole space. Having one at each point makes
the path components open. A partition into open singletons gives discreteness,
whether these are components or path components. Connectedness precludes
two or more open path components if all are open. The empty space counts as
path connected here.

**A5.** In a locally orderable, locally path connected space take the open
path component of a point in a small open subset inside an order chart. It is
convex in that chart. Choose bounds $a,b$ in that component on either side
of the point, using the point itself if it is an endpoint. Then $[a,b]$
is a neighbourhood of the point. If $a=b$ this suffices. Otherwise a path
from $a$ to $b$ contains an arc between them. Its image contains $[a,b]$
by connectedness. A smaller open path connected neighbourhood contained in
$[a,b]$ is therefore homeomorphic to an interval and is contractible.
For $LC$, a contraction inside any open $U$ puts a neighbourhood of each
point inside its path component in $U$. Thus these components are open.
Shrinking to an open path connected neighbourhood inside the domain of
the contraction kills all its loops in $U$, giving $LC^1$.

**A6.** In a locally countable Hausdorff space a path is locally constant.
Work on small closed subintervals. A nondegenerate compact connected
Hausdorff image would map onto $[0,1]$ by normality. In the Rothberger
case the entire path image is closed and inherits Rothberger by adding
the open complement to each cover. Its continuous images inherit the
property by pullback. But on $[0,1]$ use covers by intervals of lengths
less than $2^{-n-2}$ at turn $n\ge0$. No single choices cover.

**A8.** The specialization preorder in a hereditarily connected space
is total, since an incomparable pair would be discrete. In a nonempty
such space fix $a$. Set $H(x,0)=x$, $H(x,1)=a$, and
$H(x,t)=\max(x,a)$ for $0<t<1$, fixing $a$ and breaking other ties
arbitrarily. For an open upper set $U$ the preimage is $U\times[0,1)$
together with $X\times(0,1]$ if $a\in U$. Thus this contracts the space
relative to $a$, so constant multiplication at $a$ works for the H-space
condition. Apply the same argument to each nonempty open subspace.

**A11.** Every Euclidean or half-space chart has an open convex basis and
smaller closed balls intersected with the model give compact neighbourhoods.
This only uses compactness inside the chart. Dimension zero works as well.

**A12.** The zero-sphere consists of two isolated points. Map them to any
two points of a weakly contractible space. A homotopy to a constant gives
paths from both points to the same endpoint. Concatenate one with the
reverse of the other. Nonemptiness belongs to the definition here.

## Cardinal bounds and networks

**C1.** Apply trichotomy to the cardinal of the space and $2^{\mathfrak c}$.

**C2.** Pick a point from each nonempty basic open set to bound density by
weight. The union of countable local $\pi$-bases at the members of a countable
dense set is a countable $\pi$-base.

**C7.** A regular $T_0$ space with countable network is normal Hausdorff
by Lindelöfness. For each pair of network sets with disjoint closures take
a continuous $[0,1]$-valued function separating the closures. These countably
many functions separate points, by shrinking disjoint neighbourhoods first.
Pull back the topology of the countable cube under this injection.

**C10.** Membership in the elements of a countable network distinguishes
points of a $T_0$ space. This gives a binary sequence per point.

**C13.** Take a dense set of size at most $\mathfrak c$. In a first
countable space each point is the limit of a sequence in that set, by
choosing from each member of a decreasing neighbourhood base.
Hausdorffness gives at most one limit per sequence, so the size of the
space is at most $\mathfrak c^{\aleph_0}=\mathfrak c$.

## Separation, compact sets and convergence

**F1.** Suppose $x_n\to x$ with $x_n\ne x$ after passing to a subsequence.
Choose continuous $f_n:X\to[0,1]$ vanishing at $x$ and positive at $x_n$
by functional Hausdorffness. The uniformly convergent sum
$\sum_n 2^{-n-1}f_n$ has positive values tending to zero there. Take a
strictly decreasing subsequence of values and disjoint open intervals
around them. The preimages of the unions of the even and odd intervals
are disjoint cozero sets with $x$ in both closures.

**F2.** For disjoint zero sets normalize their defining functions in
absolute value by the sum to obtain a continuous function which is zero
on the first and one on the second. The closure of its sublevel $f<1/2$
is clopen by basic disconnectedness and separates them.

**F7.** Refine the cover by complements of two disjoint closed sets to a
disjoint open cover. The union of members meeting the first closed set
is clopen and misses the other.

**F8.** In a regular Lindelöf space, for an open cover choose countably
many opens $U_i$ covering $X$ with $\overline U_i$ contained in respective
cover members $V_i$. Write $W_n$ for the union of the first $n$
sets $V_i$, indexing from one and repeating sets if necessary.
Take the increasing closed cover $F_n=\bigcup_{i\le n}\overline U_i$
inside $W_n$. By normality insert
increasing opens $G_n$ with
$F_n\cup\overline G_{n-1}\subseteq G_n\subseteq\overline G_n\subseteq W_n$,
starting with empty nonpositive levels. The bands
$G_n\setminus\overline G_{n-2}$ cover and meet only adjacent bands.
Intersect band $n$ with each of $V_1,\ldots,V_n$ to get the star-finite
refinement.

**F9.** A pseudocompact space with a compatible uniformity is totally
bounded in it. Otherwise some uniformly continuous pseudometric admits
an infinite $\epsilon$-separated sequence, using the generating
pseudometrics of a uniformity and a finite maximum. Bumps of heights $n$
and radii $\epsilon/4$ around its points give an unbounded continuous
function by local finiteness. In a complete totally bounded uniformity
each ultrafilter is Cauchy and converges, giving compactness even without
separation.

**F11.** Pass to the metric quotient by distance zero. Every open or
closed set is saturated. Pull back perfect normality, locally finite open
refinements and a $\sigma$-locally finite base from the metric space.
The last can be obtained by taking locally finite open refinements of the
ball covers of radii $1/n$. Apply the refinement argument in every subspace
using the restricted pseudometric.

**F14.** Countable tightness expresses a closure as the union of closures
of countable subsets. If countable sets are closed this gives the original
set, so the space is discrete.

**F15.** In a weak Hausdorff space the image of any compact Hausdorff
source is Hausdorff. The surjection onto the image is closed by applying
the hypothesis to closed subsets, and fibres are closed since points
are closed. Separate two fibres by disjoint open sets and use closedness
to get disjoint image neighbourhoods. Apply this to the disjoint sum of
the sources of two maps. Both maps land in one Hausdorff subspace, so
their coincidence set is closed.

**F16–F17.** A $k_{\omega,1}$ exhaustion is a countable compact cover.
In a $k_1$-Hausdorff space any compact neighbourhood is a Hausdorff
neighbourhood.

**F18–F19.** For a retraction $r:X\to X$ the retract is the equalizer
of $r$ and the identity. In the $k_1$ case test on compact $K$ and use
Hausdorffness of $K\cup r(K)$. In the $k_2$ case precompose both maps
with each test map from a compact Hausdorff space. The respective
closedness test gives the conclusion.

**F20.** In a $k_{\omega,3}$ exhaustion the compact Hausdorff stages are
closed in all later stages. Singletons are closed by the test. Given
disjoint closed sets $A,B$, build a continuous $[0,1]$-valued function
stage by stage, zero on $A$ and one on $B$. On each new stage prescribe
these values on the closed traces and the previous function on the old
stage. Closed pasting and Tietze extension apply. The union is continuous
by the closedness test, giving normality and Hausdorffness.

**R3.** Let $V_n(x)$ be the decreasing sets testing openness in a weakly
first countable space with unique sequential limits. Every convergent
sequence to $x$ is eventually in each $V_n(x)$. Otherwise by $T_1$ take
a subsequence of distinct points outside one such set. Its range has
open complement by the weak test. At $x$ use that set. At any other
point $y$ outside the range, if every $V_m(y)$ met the range, choose
points from these intersections. They converge to $y$ by the test and
eventually avoid each finite part by $T_1$, so also converge to $x$.
This proves openness, contradicting convergence to $x$ of the subsequence
entirely outside this neighbourhood. In a Fréchet–Urysohn space the eventual membership just proved makes
each $V_n(x)$ a neighbourhood by applying the sequence criterion to its
complement. They form a countable base at $x$.

**R5.** For a transfinite sequence converging outside its range, countable
cofinality yields a convergent ordinary subsequence. A last term can be
repeated. At uncountable cofinality a $G_\delta$ limit point would force
a whole tail to equal it. Alternatively, for a countable space, one value
occurs cofinally and its constant sequence converges to the limit. Thus
in either case every sequentially closed set is radially closed and hence
closed by pseudoradiality. In an almost discrete space the only possible
missing closure point is the nonisolated point. Pseudoradiality therefore
supplies the specific limit needed for radiality.

**R6.** A convergent sequence failing eventual equality has a subsequence
avoiding its limit. The range of this subsequence cannot be closed.

**R7.** If the square is KC, the diagonal image of any compact set is
closed, making that set Hausdorff. Conversely, if all compact subspaces
are Hausdorff, they are closed by adjoining one outside point at a time.
A compact set in the square is closed inside the product of its two
compact Hausdorff projections, itself closed.

## Selection principles and games

Throughout, a $k$-cover or $\omega$-cover consists of proper opens and
contains a single member covering any given compact or finite set,
respectively. On compact spaces there are no $k$-covers. A point cover
is nonempty, including on the empty space.

**K1.** A cofinal sequence of compact sets gives a Markov $k$-Rothberger
strategy by covering the $n$th compact on turn $n$. Conversely, on a
noncompact space let $S_n$ be the intersection of all possible responses on
turn $n$. Every compact lies in some $S_n$, since otherwise it could be
missed at each turn. Each $S_n$ lies in some compact. Indeed the saturation
of a compact $K$ is compact since any finite union of opens covering $K$
covers the saturation. If $S_n$ escaped every compact, every $K$ would have
an open superset missing some point of $S_n$. All such opens give a
$k$-cover on which the strategy cannot respond on turn $n$.

**K2–K4.** Finite unions from a cover without finite subcover give both
types of cover. A countable subfamily covering the space uses only
countably many original sets. In a countable space enumerate the finite
subsets for $\omega$-Rothberger. For $k$-Lindelöfness with countable base,
choose one cover member for each finite union of basic opens contained in
some member. Compactness puts each compact in such a union.

**K5.** Choose the assigned neighbourhoods from an arbitrary cover.
Countable extent makes the closed discrete kernel countable.

**K6.** Fix a neighbourhood assignment $N$ on a $T_1$ Menger space.
Repeating a point cover gives Lindelöfness. Construct a tree indexed by
finite sequences of natural numbers. At $s$,
keep the open union already obtained. Cover the remaining points by
their own assigned opens, keeping a countable list by Lindelöfness.
Write $U(s,k)$ for the previous union together with the first $k$ opens
on the list, using all if fewer. Child $k$ adds those centres and keeps
this union.

Let $f_x(m)$ be the least $k$ with $x\in U(s,k)$ for every $s$ of length
and entries at most $m$. This finite list makes $f_x$ well-defined,
nondecreasing in $m$ and with open sublevels in $x$. Put $g_x(0)=0$ and
$g_x(n+1)=f_x(g_x(n))$. Its sublevels are open too, since
$g_x(n+1)\le k$ iff for some integer $m$ both $g_x(n)\le m$ and
$f_x(m)\le k$. Apply Menger to the increasing covers by
$\{x:g_x(n)\le k\}$, one cover for each $n\ge1$. Taking upper bounds of
the finite choices and enlarging them gives a strictly increasing $h$
with $h(0)=0$ such that every $x$ has $g_x(n)\le h(n)$ for some positive $n$.
Follow children $h(1),h(2),\ldots$. A missed $x$ would have
$f_x(h(j))>h(j+1)$ for every $j$, forcing $g_x(n)>h(n)$ by induction
for all positive $n$. The chosen opens therefore cover. Each meets
only finitely many centres since later stages avoid the previous union.
Local finiteness and $T_1$ give a closed discrete kernel.

**K7–K8.** In the Menger game at each finite history intersect the closures
of the unions of responses over all next covers. In a regular space the
resulting closed $K$ is compact. For a cover of $X$, play a cover with
closures refining it, obtaining a finite subfamily of the original cover
covering $K$. For a Markov strategy these compacta depend only on the
turn. They cover, or some point could be avoided at every turn. For a full
strategy in a hereditarily Lindelöf space, cover each $X\setminus K$ by
countably many complements of response closures. Keep those moves as
children of the history. The countably many $K$ on this tree cover $X$,
or one branch misses a point.

**K9–K10.** For a winning Rothberger strategy on a nonempty space, each
position has a point $p$ such that within every open neighbourhood of $p$
there is a possible response. Otherwise a cover by one bad neighbourhood
per point is impossible to answer. For $G_\delta$ points branch on moves
giving responses inside countably many neighbourhoods intersecting in
$\{p\}$. A point missing the countably many such pivots can be avoided
forever. For a Markov strategy on a $T_1$ space, the intersection of all
possible choices on one turn contains at most one point, by playing the
complements of any two distinct singletons. These intersections cover.

**K11.** In a pseudometric space suppose some point has no compact
neighbourhood. Each closed ball of radius $1/(n+1)$ there is noncompact.
Take an open cover of $X$ with no finite subfamily covering that ball.
Its finite unions form a $k$-cover. For any finite choices at each turn,
choose $x_n$ in the ball missed by all choices at turn $n$. The convergent
sequence with its limit is compact and lies in no selection. Thus
$k$-Menger implies weak local compactness here. Repeating any one $k$-cover
gives $k$-Lindelöfness and hence Lindelöfness by K2. Take a countable cover
by interiors of compact neighbourhoods. Their cumulative finite unions
give hemicompactness.

**K12.** In a van Douwen D-space each $x$ has a closed point in the
closure of $\{x\}$. Otherwise assign every closed point the complement
of that closure and assign the others the entire space. Every member of
a closed discrete kernel is closed, so $x$ is missed. Under $R_0$ this
closed point must equal $x$, and homogeneity separately transports one
closed point to every point in a nonempty space. In discrete spaces the
entire set is a kernel.

**K13.** On anticompact spaces $k$-covers and $\omega$-covers coincide.
For the passage from $\omega$-Rothberger to Rothberger split the point
covers into infinitely many infinite blocks. In each block form finite
unions using one choice per index from finitely many distinct indices.
These cover every finite set in a single member. A union equal to $X$
finishes the job immediately. Otherwise apply $\omega$-Rothberger to
these block covers and fill unused choices arbitrarily.

**K14.** Fix an $\omega$-cover, a compact set $K$ and a finite set $F$.
For each $n$ there is an open $V\supseteq K$ and a finite selection
from the cover such that every $G\subseteq V$ of size at most $n$ has
$F\cup G$ inside one selected member. At $n=0$ take a single member
covering $F$. For the induction step apply the preceding statement for
each $x$ to $F\cup\{x\}$ and obtain $V_x$ and a finite selection $W_x$.
Intersect the members of $W_x$ containing $x$ to form $B_x$. Finitely
many $B_x$ cover $K$. Take their union intersected with the corresponding
$V_x$'s as $V$, and combine the corresponding $W_x$'s with a member
covering $F$. For nonempty $G$ pick $y\in G\cap B_x$ for one of the
chosen indices. Some member of $W_x$ covers $F\cup\{x\}\cup(G\setminus
\{y\})$. It contains $B_x$, so also covers $y$.

Partition the turns into infinite blocks indexed by positive $n$. Within
block $n$, apply this construction with $F=\varnothing$. If a resulting
$V$ is the whole space its finite selection suffices for this block.
Otherwise the resulting neighbourhoods form a $k$-cover on each turn.
Use $k$-Menger and return to the associated finite selections. Each set
of at most $n$ points is compact and hence lies in a single selected
neighbourhood on some turn. Combining the blocks gives $\omega$-Menger.

## Symmetry

**S1.** In a strongly 2-homogeneous space transport a point inside and a
point outside a proper nonempty open set to any ordered distinct pair.
This gives $T_1$. Likewise transport points of disjoint nonempty open
sets for Hausdorff separation.

**S2.** If two points are indistinguishable, all maps into that pair
are continuous. An infinite domain gives uncountably many self-maps.
Swapping the pair fixes every third point, impossible under unique
homogeneity.

**S7.** Homogeneity transports a closed singleton to every point.

**S11–S12.** Every permutation preserves the cofinite topology. For at least
two points use a cycle in the finite case or partition an infinite set into
pairs and swap. If there are infinitely many open orbits, assign arbitrarily
large integer constants on distinct orbits to obtain an unbounded continuous
real function.

## Manifolds and size $\aleph_1$

**M1.** In a totally disconnected manifold with boundary no chart can have
positive dimension. Thus it is discrete and second countability makes it
countable. Discrete spaces are strongly locally homogeneous.

**M2 (only under $\neg\mathrm{CH}$).** A manifold with boundary of cardinality
$\aleph_1$ cannot have dimension zero by M1. A positive-dimensional chart
already has size $\mathfrak c$, impossible in this regime. The extra
`below-measurable` literal in T004 plays no role in this argument. See
[the selection rationale](README.md) for the quantifiers.

**M3 (only under $\neg\mathrm{CH}$).** Since $\aleph_1\le\mathfrak c$,
failure of equality implies $\aleph_1<\mathfrak c$. In a Hausdorff space
of that size every path is constant, by the compact image argument of A6.
In particular every loop is constant, the higher homotopy groups vanish,
and any inclusion of an open neighbourhood kills all loops.
Every singular simplex is constant too, so the chains split as a direct
sum of point complexes. Positive homology vanishes and degree zero is free.
These implications explain the different algebraic conclusions indexed
by M3.

## Supplementary examples

Here are the inputs in [examples.txt](examples.txt). A named space keeps its
ordinary grid facts. Each additional fact has its own Lean proof.

* In the Cantor cube of weight $\aleph_1$, choose a basic cylinder inside each
  member of a proposed countable local $\pi$-base. A neighbourhood fixing an
  unused coordinate at the point contains none of those cylinders.
* The line and the singleton have convex bases giving all listed local
  properties. Both are manifolds with boundary, with the line using charts
  in the interior of the half-line and the singleton using dimension zero.
* The discrete reals are D by K12. The Sierpiński space has the closed point
  as a kernel since its only neighbourhood is the space. The indiscrete pair
  has no closed point and is uniquely homogeneous by the action of $S_2$.
  The rationals have no compact neighbourhood at zero since compact subsets
  are closed in the line. Use K11.
* In the Fortissimo space of size $\aleph_1$ every compact set is finite.
  Indeed a countable infinite subset of ordinary points is closed discrete.
  At turn $n$ of the $k$-Rothberger game choose a member containing the
  distinguished point and the first $n$ points of each previously enumerated
  complement, then enumerate its countable complement. Use all points of a
  shorter list. Each point belongs to every sufficiently late choice, so
  every finite set is covered in one choice.
* For the witnesses carrying `@ch` use the space's proof of cardinality
  $\mathfrak c$ and CH to obtain cardinality $\aleph_1$. The same argument
  applies to all eleven full examples under CH, including the real line
  for T666.

This note was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
