# Descriptive complexity and Lipham's Polish question

## The result and its scope

[Lipham's Question 1](https://doi.org/10.4064/fm378-3-2017) asks whether
every nondegenerate Polish biconnected space has a dispersion point.
Call a counterexample a *candidate*. We use the existence convention of
TBE-OP-0169, so a positive existence result gives a negative answer to
Lipham's original formulation.

**There is a set-theoretic obstruction to the known Polish construction.**
Write $\operatorname{cov}(\mathcal M)$ for the least size of a cover of
Cantor space by meagre sets. The following two existence statements hold
under $V=L$ and fail whenever $\operatorname{cov}(\mathcal M)>\aleph_1$.

1. There is a candidate with the localized cuts defined below.
2. There is an analytic subset of the odometer suspension containing
   the marks and satisfying the mixing and monochromatic graph conditions
   of the [Polish construction][J2].

The second statement concerns a step **before** the construction of
the Polish space. Even a completely different choice of the analytic
set for that step would face the same obstruction. The large covering
number holds, for example, after adding $\aleph_2$ Cohen reals over a
model of CH, and follows from $\mathrm{MA}_{\aleph_1}$. Equality
$\operatorname{cov}(\mathcal M)=\aleph_1$ is a necessary condition here.
Sufficiency is a separate question.

Both statements also force $\mathfrak r=\aleph_1$, where $\mathfrak r$
is the reaping number, and the existence of a $\mathbf\Delta^1_2$
set without the Baire property. The [stronger bounds](#two-stronger-bounds)
concern the supply of witnesses to the cuts.

The [moving separator theorem](moving-separators.md) drops the fixed
countable set of marks. The eligible points of each pair of anchors
may form an arbitrary analytic set with finitely many points in each
quasicomponent of the remaining region. Under $\aleph_1<\mathfrak p$,
any candidate must have a countably infinite closed separator containing
no cut from any proposed list of fewer than $\mathfrak p$ such regions.
The version requiring a countable stock to supply a monochromatic cut
for every colouring is also relatively independent.

**The argument leaves the unrestricted question open.** Its extra
hypothesis controls where the two sides of a cut are allowed to vary.
The known countable dispersion theorem alone supplies no such control.
There is a [ZFC counterexample to countable splitting](countable-separators.md)
even for locally compact Polish spaces connected after every finite
deletion. That example contains disjoint nondegenerate connected sets,
so biconnectedness remains an important additional hypothesis.

The Lean modules are in [LiphamComplexity][Lean].
[Split.lean][Split] gives `localizedPolishSplit` and
`analyticMixingSplit`. These are `SplitByConsistentHypotheses`
certificates. They combine Lean implications with the repository's
model certificates for $V=L$ and $\operatorname{cov}(\mathcal M)\ne\aleph_1$.
The ordinary mathematical argument for relative independence of the
two variants is given here. The formalization does not translate the
two topological statements themselves into first-order set theory.

## Which space is being measured?

Fix a compact metrizable ambient space, for example the Hilbert cube.
By *analytic space* we mean a continuous image of a Polish space.
For a subspace this agrees with analyticity as a subset of the ambient
space. A dispersion point is a point whose deletion leaves a totally
disconnected space. Biconnectedness rules out a partition of a connected
space into two nondegenerate connected sets.

| Object | Assumption used for existence | Descriptive complexity |
| --- | --- | --- |
| Planar space `MetricZFC.Planar` of [the ZFC construction][J75] | ZFC | Neither analytic nor coanalytic in any Hilbert cube presentation |
| Complete metric amalgam `MetricZFC.Amalgam` | ZFC | Nonseparable, so no Hilbert cube presentation and no Polish parametrization |
| Intermediate carrier $M_0$ of [the Polish construction][J2] | $V=L$ suffices | Analytic by construction. It can be chosen properly analytic |
| Final Polish example $X_L$ | $V=L$ suffices | Proper $G_\delta$ in every Hilbert cube presentation |
| Any candidate | Conditional on existence | Proper $G_\delta$ in every Hilbert cube presentation |

In particular CH is unnecessary for a separable metrizable example.
The ZFC complete example has a different topology from that planar space.
The earlier CH complete construction is also nonseparable.

### The Borel bound is absolute

A nontrivial metrizable biconnected space has no nonempty open set
covered by countably many compact subsets of the space. Indeed, each
compact subset is totally disconnected. Given such a sequence $(K_n)$,
bounded continuous real functions avoiding zero on their union are dense
for the uniform metric, by compact zero-dimensional approximation and
the Baire theorem on the function space.

For $a\in U$ open and $b\ne a$, choose a continuous function equal to
$-1/2$ at $a$ and $1/2$ on $(X\setminus U)\cup\{b\}$, with values between
these bounds. Approximate it within $1/4$ by a function avoiding zero on
all $K_n$. Connectedness forces a zero. It lies in
$U\setminus\bigcup_n K_n$. See [Borel.lean][Borel].

An $F_\sigma$ subset of a compact space is $\sigma$-compact. A completely
metrizable subspace of a metrizable space is $G_\delta$. Thus every
candidate is exactly $\boldsymbol\Pi^0_2\setminus\boldsymbol\Sigma^0_2$
in the cube. Raising a lower bound on *all* candidates above that class
in ZFC would contradict the example in $L$. In a particular model,
ruling out analytic examples would of course suffice.

### Why the planar carrier is so complicated

Here the ambient continuum $K$ is the bucket handle. The Lean choice
of the planar carrier $M$ is dense, is Baire in its own topology, and
meets every composant in only countably many points. The Baire condition
is part of [the selected plan][Plan]. It matters for this argument.

Suppose $M$ has the Baire property in $K$, so it agrees with an open
set $U$ on a residual set $R$. Residual sets of $K$ restrict to residual
sets in $M$ by density. Hence $M\cap R$ is dense in $M$, and $U$ is
dense in $K$. Thus $M$ contains a dense $G_\delta$ of $K$. But such
a set has an uncountable section in an open product chart of the bucket
handle, by the category theorem for sections. That section lies in one
composant, a contradiction. This is a failure of the Baire property
**relative to $K$**. It must not be transferred indiscriminately to a
larger ambient space where $K$ is nowhere dense.

Analytic and coanalytic subsets have the Baire property. To check
coanalyticity in a different embedding, suppose $e:M\to B\subseteq Y$
is a homeomorphism onto its image with $Y$ compact Hausdorff.
Let $G$ be the closure of the graph in $K\times Y$. Its first
projection is all of $K$ by compactness and density. Continuity of
$e$ and its inverse gives
$$
K\setminus M=\pi_1\big(G\cap(K\times(Y\setminus B))\big).
$$
An analytic $Y\setminus B$ would make the right side analytic. Analyticity
of $B$ itself would transfer by composing a parametrization with $e^{-1}$.
This proves the assertion about every copy. See [Carrier.lean][Carrier].

## The covering number argument

Let $X$ be Hausdorff, second countable and analytic. Fix a sequence
$d=(d_i)_{i\in\mathbb N}$ of points. Assume $X\setminus F$ is connected
whenever $F$ is a finite subset of the range of $d$. Miller's
[finite deletion theorem][Finite] gives this for any candidate.
For $c\in 2^{\mathbb N}$, a *monochromatic cut* consists of disjoint
nonempty open sets $U,V$ and a bit $b$ with
$$
X\setminus(U\cup V)\subseteq \{d_i:c(i)=b\}.
$$

A pair of **anchors** consists of disjoint nonempty open sets $L,R$.
Put $W=X\setminus(L\cup R)$. Require that each quasicomponent of $W$
contain only finitely many indices of the marked points in $W$. Points
are in the same quasicomponent when no relatively clopen set separates
them. A continuous map on $W$ to a totally separated space taking
distinct values on its marks suffices.

Equivalently, for every $m$ there is a $k\ge m$ such that for every
finite $\ell\ge k$ a clopen subset of $W$ contains all its marks with
index below $m$ and none with index in $[k,\ell)$. For the forward
direction use finite unions and intersections of clopen separators.
For the reverse direction take $m=i+1$ for a given index $i$.
This finite formulation is `SplitMarks` in [Fusion.lean][Fusion].

We say $X$ has *localized cuts* for $d$ if a **countable** list of
such pairs suffices so that every colouring has a monochromatic cut
with $L\subseteq U$, $R\subseteq V$ for one pair on the list. The
choice of pair and of bit may depend on the colouring.

### Step 1. An analytic family of witnesses accounts for meagrely many colourings

Fix the anchors and the bit $b$. Suppose $p:\mathbb N^{\mathbb N}\to
2^{\mathbb N}$ is continuous and the cuts $U_z,V_z$ for $p(z)$ have
jointly open sides. This means that $\{(z,x):x\in U_z\}$ and its
analogue for $V_z$ are open. Suppose the range of $p$ is nonmeagre.

We construct a continuous $f:W\to\mathbb N^{\mathbb N}$ and an $m_0$
such that
$$
p(f(d_i))(i)=1-b\quad\text{whenever }i\ge m_0\text{ and }d_i\in W.
$$
Here is the fusion. At each node retain a cylinder of parameters and
a word of colours of length $m$, with the image in that word's cylinder
nonmeagre in every nonempty relatively open piece. At the root the
parameter cylinder is the whole space. The required colour cylinder
exists by removing the union of all basic opens on which the image
is meagre.

One may prescribe any finite extension of the word, lengthen the
parameter prefix, and extend the word further while retaining the same
condition. Indeed the preimage of the prescribed cylinder is open by
continuity, so it is covered by countably many sufficiently long
parameter cylinders inside it. One has nonmeagre image, and this image
is everywhere nonmeagre on some smaller colour cylinder.

First choose one child of colour length $m'>m$. Take $k$ for $m'$ in
the clopen condition. Make a second child of length $\ell\ge k$ by
prescribing the safe bit $1-b$ on $[m,k)$ before refining. On the clopen
set separating the marks below $m'$ from those in $[k,\ell)$ choose
the second child. Outside it choose the first. In either case every
newly decided index at the current point has the safe bit if it marks
that point. Iterate. Finite choices are locally constant, parameter
prefixes lengthen, and the resulting branch is continuous in the point.

Now keep $L$ and $R$ on their fixed sides. At $x\in W$ use the cut
at $f(x)$. The assembled sides are open. At a point of $W$ on the first
side, continuity gives a relative neighbourhood on that side. Intersect
an ambient extension of it with $U_{f(x)}$ to avoid $R$. The other
side is symmetric. The sides are disjoint and cover everything except
possibly the marks of $W$ with index below $m_0$. Removing just those
marks contradicts the finite deletion hypothesis. See [Cuts.lean][Cuts].

### Step 2. Count the analytic families

Code the colouring and each open side by binary sequences, using a
countable basis. Membership in a coded open set is jointly open in
the code and the point. Failure of the cut conditions has a single
point witness, either an anchor violation, an overlap, or an uncovered
point of the wrong kind. With a continuous parametrization of $X$ this
is an existential quantifier over a real applied to a Borel predicate.
Therefore the valid triples form a coanalytic set.

A coanalytic subset of a Polish space is a union of $\aleph_1$ Borel
sets by the usual well-founded tree rank, implemented in
[Ranks.lean][Ranks]. For each nonempty piece take a continuous
parametrization by Baire space. Step 1 says the projection to colourings
is meagre. Union over the countably many pairs of anchors and the two bits
at each rank. If every colouring is covered we obtain
$$
\operatorname{cov}(\mathcal M)=\aleph_1.
$$
Equivalently, under a larger covering number a single colouring splits
every cut witnessed by that list of anchors. See [Codes.lean][Codes]
and [Bound.lean][Bound]. The projection before taking ranks need only
be $\boldsymbol\Sigma^1_2$. No regularity of arbitrary sets at that
level is assumed.

### Step 3. How compactness of the target supplies the countable list

Let $f:X\to K$ be continuous with $K$ second countable. Take a chart
$O\subseteq K$ with compact complement. Assume the marks in
$f^{-1}(O)$ are clopen-separable there as above. Suppose all required
cuts come by pulling back disjoint open sides $U,V$ in $K$ that meet
$f(X)$ and cover $K\setminus O$.

Write $C=K\setminus O$. The compact set $C\setminus V$ lies in $U$.
Adjoin one point of $U\cap f(X)$ and cover by finitely many basic
open sets inside $U$. Do the same on the other side with $C\setminus U$.
The two finite unions cover $C$. Their preimages give nonempty anchors
whose remaining region lies in $f^{-1}(O)$. Only countably many pairs
of finite unions occur. See [Charts.lean][Charts].

### Step 4. The odometer suspension

In [Rodrigues's construction][J2], $K$ is the suspension of the binary
odometer. The open chart is $2^\mathbb N\times(0,1)$. Its marked
points $d_n$ have pairwise distinct first coordinates. Two continuous
graphs $g_0<g_1$ over the same nonempty clopen cylinder in the first
coordinate give a compact separator $J$. The region strictly between
the graphs and the exterior of the closed band give the two sides.
The complement of the chart is on the exterior side.

The two requirements on $M\subseteq K$ containing the dense marks are

* For every finite set $F$ of indices and every two-colouring using
  both colours off $F$, the closures of the two remaining colour
  classes meet in $M\setminus\{d_i:i\in F\}$.
* For every colouring there are two admissible graphs as above whose
  union meets $M$ only in marks of one colour.

The first condition gives connectedness after any finite deletion of
marks. The surviving marks are dense, and any separation would colour
the marks with disjoint relative closures. The second gives the cuts
for the inclusion $M\hookrightarrow K$. Projection to the first
coordinate separates marks on the chart. This proves the lower bound
for the intermediate set. See [Odometer.lean][Odometer] and
[Mixing.lean][Mixing].

On the final space $X_L$ the continuous map $\pi_X:X_L\to K$ has image
in $M$ containing every mark, with just one preimage per mark. Thus
the same sides pull back to cuts and the chart coordinate still
separates the marks. This proves the positive implication for the
localized Polish question and the obstruction to any realization of
the test-family data. See [Examples.lean][Examples].

## Two stronger bounds

### Refining an analytic family

For one pair of anchors, map $W$ continuously by $q$ into the compact
zero-dimensional cube $Y$ on all its clopens, recording membership.
The fibres are the quasicomponents. In one jointly open family of
witnesses from Step 2, with colourings $p(z)$ and fixed bit $b$, put
$$
T(z)=\{q(d_i):d_i\in W,\ p(z)(i)=b\},\qquad z\in\mathbb N^\mathbb N.
$$
There is a countable family of infinite subsets of $Y$ such that
each $T(z)$ contains a member.

Call a parameter set small if this conclusion holds on that set.
Small sets form a $\sigma$-ideal. In a nonsmall set $P$, call $y$
forced if the parameters in $P$ avoiding $y$ form a small set.
Only finitely many positions are forced. Otherwise discard the
exceptional sets for countably infinitely many such positions.
The remaining parameters all contain this same infinite set of positions.

Suppose the full parameter set is nonsmall. Each $T(z)$ is the union
of the values at $z$ of countably many closed partial graphs, one per
index. At stage $n$, for each $y\in Y$, refine the current nonsmall
set $P$ to a nonsmall $Q$ within a cylinder of length $n+1$.
Do this so that near $y$ every position forced in $Q$ was already
forced in $P$, and the $n$th graph above $\overline Q$ takes only
old forced values in that neighbourhood.

Indeed, if $y$ is unforced, first restrict to parameters avoiding it.
Closedness gives a neighbourhood of each such parameter whose closure,
paired with a neighbourhood of $y$, misses the graph. Second countability
gives a countable cover, so some choice preserves nonsmallness.
The position $y$ is still unforced, and we may shrink its neighbourhood
off the finitely many newly forced positions. If $y$ is forced, restrict
to the parameters where the graph takes value $y$ if these are nonsmall.
Single-valuedness and closedness give the graph condition. Otherwise
discard those parameters and use the same neighbourhood argument.

Take a disjoint finite clopen refinement in $Y$ at each step. Along
each branch the nested cylinders determine a parameter $f(y)$ lying
in the closure of every choice on the branch. The map $f$ is continuous.
If $y\in T(f(y))$, the stage for the witnessing graph forces $y$
at the parent, hence at the root. This leaves finitely many
coincidences. Pasting the cuts using $f\circ q$ as in Step 1 would omit
only finitely many marks, a contradiction.

### The reaping number

The least size of a family of infinite subsets of $\mathbb N$ that
no single set splits into two infinite parts on every member is
$\mathfrak r$. Replace each position in the preceding refinement by
the least index of a mark there, discarding unused sets. For each
anchor pair $a$, fix a bound $g_a(i)$ strictly above every index at
the position of mark $i$, with arbitrary bounds outside $W$.
By Step 2 there are at most $\aleph_1$ infinite sets $A$ of indices
in total. Every colouring admitting a cut for $a,b$ has some such
$A$ for which every $i\in A$ has a $j\in[i,g_a(i))$ of colour $b$.

Suppose $\mathfrak r>\aleph_1$. Choose consecutive finite intervals
partitioning $\mathbb N$, making the end of each next interval large
enough that $[i,g_a(i))$ lies in the current and next interval for
every $i$ in the current interval and the first $n$ anchor pairs at
stage $n$. Each $A$ meets infinitely many intervals. Colour the
intervals so that for each such infinite set of interval numbers and
each bit, infinitely often a number in the set and its successor
both get that bit. First split all the sets of even members of these
adjacent pairs. Then for each desired bit keep the pairs whose even
member has that bit, and split all the remaining sets of odd members.
Both steps concern at most $\aleph_1$ infinite sets. Giving each
mark the colour of its interval now rules out every possible $a,b$,
a contradiction.

The proofs are in [Infinite][Inf], [Diagonal][Diag], [Positions][Pos],
[Adjacent][Adj] and [Reaping][Reap].

### A failure of the Baire property

Code the pair of anchors and the bit by a natural number, and encode
it and the two open sides by one real. The relation $Q$ between a
colouring and a valid witness is coanalytic and total. Every analytic
subrelation has meagre projection by Step 1, separating out the countably
many tags. A Borel rule for choosing witnesses succeeds on a coanalytic
set. If this set were nonmeagre, it would contain a nonmeagre Borel
subset, contradicting the projection bound on the graph over that subset.
A rule whose individual bits have the Baire property agrees with a Borel
rule on a comeagre set, so it too succeeds only on a meagre set.

Kondo uniformization gives a total choice with coanalytic graph. For
each output bit, the sets of inputs giving zero and one are both
$\mathbf\Sigma^1_2$, by projection. Thus at least one
$\mathbf\Delta^1_2$ bit lacks the Baire property. This obstruction
concerns choosing the cuts, even when the underlying space is Polish.
See [Uniformization][Uni] and [Witnesses][Wit].

## Making the intermediate set properly analytic

The upper bound on $M_0$ in [J2] can be achieved strictly. The argument
below selects one version of the construction. It does not rule out a
Borel carrier with the same mixing and graph properties in $L$.

Vidnyánszky's induction supplies a coanalytic set $S$ of reals coding
the graph pairs $J_a$. Each stage must allow an arbitrary real to be
recorded on an arithmetic progression of the new code. Use this spare
coding capacity to interleave the arbitrary real with a list of all
earlier codes. Require only that each listed code be recoverable by one
of countably many fixed coordinate selections $r_i$. This extra stage
requirement is Borel. Interleaving leaves a progression available for
the arbitrary real, so the induction hypothesis still applies. Include
the identity among the $r_i$. Now for every two $a,a'\in S$,
$$
(\exists i\ r_i(a)=a')\quad\text{or}\quad
(\exists i\ r_i(a')=a).
$$
The set $S$ is uncountable since the tasks it decodes cover an
uncountable parameter space. See [History.lean][History].

We use the following observation. If a Borel relation has countable
forward sections and covers at least one orientation of every pair
from $A$, every analytic subset of $A$ is countable. Otherwise take
a continuous parametrization of an uncountable analytic subset.
Discard all basic open subsets of the parameter space having countable
image. The remaining closed Polish space is nonempty and every nonempty
relatively open subset still has uncountable image. In particular each
point fibre is nowhere dense. Pulling back the relation gives a Borel
relation with meagre sections. By Kuratowski–Ulam it and its transpose
are meagre, so they cannot cover the square. See [Thin.lean][Thin].

This applies to $S$. It also applies to the vertical sections of
$$
E=\bigcup_{a\in S}(J_a\setminus D),\qquad M_0=K\setminus E.
$$
Indeed a deleted height $t$ has a countable list of possible originating
codes $\delta_j(t)$ by the height decoders in [J2]. At longitude $x$
put $t\,R_x\,u$ if for some $i,j$ the point $(x,u)$ belongs to the
graph pair coded by $r_i(\delta_j(t))$. The relation is Borel by
measurability of the decoders and of graph membership. Its forward
sections are countable, since each pair contributes at most two heights.
Comparability of the original codes gives one orientation of every
pair of deleted heights.

Uncountably many codes use the same cylinder. Above every longitude
of that cylinder outside the countable set of marked longitudes, all
those codes contribute a deleted height. Each height accounts for at
most countably many codes, so the section is uncountable. It follows
that $E$ is nonanalytic, since otherwise the continuous preimage along
each vertical embedding would be analytic. In fact those uncountable
sections are coanalytic with no perfect subset.

The deletion rule is unchanged. The countable decoder test still shows
$M_0$ is analytic, the mixing points still survive, and the graph
requirements still hold. The resulting $M_0$ thus works in the
test-family step that produces the Polish space.
See [Sections.lean][Sections] and [Strict.lean][Strict], especially
`History.exists_strict_data`.

## What would bridge the gap?

The [countable dispersion theorem][Dispersion] yields a countable $D$
meeting every nondegenerate connected set. A stronger hypothesis would
make **the intersection of every two** such sets meet $D$. Under this
stronger hypothesis a colouring of $D$ must give a monochromatic cut.
Indeed, deleting either colour leaves a dense nondegenerate space.
If both were connected they would have disjoint traces on $D$. A
separation after one deletion gives the required cut by taking the
complements of the closures of the opposite sides in $X$.

Even with that stronger hypothesis, one needs the countable list of
anchors. Disjoint neighbourhoods of individual points of a countable
closed cut need not yield a common pair of open sides for a whole
family of cuts. Nor does total disconnectedness guarantee separation
by clopen sets in a noncompact space.

Thus a route to full independence would be to show that the existence
of any candidate entails the existence of one with localized cuts,
possibly after changing the space. Another route would be a
splitting theorem using biconnectedness in place of localization.
The [alternating rows example](countable-separators.md) rules out
using just connectedness after finite deletions.
Simply counting codes gives $\aleph_1$ analytic families whose
projections can be large unless the selection argument applies.

[Inf]: ../../lean/TopologyByExample/Wip/LiphamComplexity/Infinite.lean
[Diag]: ../../lean/TopologyByExample/Wip/LiphamComplexity/Diagonal.lean
[Pos]: ../../lean/TopologyByExample/Wip/LiphamComplexity/Positions.lean
[Adj]: ../../lean/TopologyByExample/Wip/LiphamComplexity/Adjacent.lean
[Reap]: ../../lean/TopologyByExample/Wip/LiphamComplexity/Reaping.lean
[Uni]: ../../lean/TopologyByExample/Wip/LiphamComplexity/Uniformization.lean
[Wit]: ../../lean/TopologyByExample/Wip/LiphamComplexity/Witnesses.lean
[J2]: https://topologybyexample.com/journal/00002/
[J75]: https://topologybyexample.com/journal/00075/
[Plan]: ../../lean/TopologyByExample/Spaces/CantorTreeBiconnected.lean
[Dispersion]: ../../lean/TopologyByExample/Theorems/PolishBiconnectedDispersion.lean
[Finite]: ../../lean/TopologyByExample/Theorems/BiconnectedFiniteRemoval.lean
[Lean]: ../../lean/TopologyByExample/Wip/LiphamComplexity/
[Borel]: ../../lean/TopologyByExample/Wip/LiphamComplexity/Borel.lean
[Carrier]: ../../lean/TopologyByExample/Wip/LiphamComplexity/Carrier.lean
[Fusion]: ../../lean/TopologyByExample/Wip/LiphamComplexity/Fusion.lean
[Cuts]: ../../lean/TopologyByExample/Wip/LiphamComplexity/Cuts.lean
[Ranks]: ../../lean/TopologyByExample/Wip/LiphamComplexity/Ranks.lean
[Codes]: ../../lean/TopologyByExample/Wip/LiphamComplexity/Codes.lean
[Bound]: ../../lean/TopologyByExample/Wip/LiphamComplexity/Bound.lean
[Charts]: ../../lean/TopologyByExample/Wip/LiphamComplexity/Charts.lean
[Odometer]: ../../lean/TopologyByExample/Wip/LiphamComplexity/Odometer.lean
[Mixing]: ../../lean/TopologyByExample/Wip/LiphamComplexity/Mixing.lean
[Examples]: ../../lean/TopologyByExample/Wip/LiphamComplexity/Examples.lean
[History]: ../../lean/TopologyByExample/Wip/LiphamComplexity/History.lean
[Thin]: ../../lean/TopologyByExample/Wip/LiphamComplexity/Thin.lean
[Sections]: ../../lean/TopologyByExample/Wip/LiphamComplexity/Sections.lean
[Strict]: ../../lean/TopologyByExample/Wip/LiphamComplexity/Strict.lean
[Split]: ../../lean/TopologyByExample/Wip/LiphamComplexity/Split.lean

This note was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
