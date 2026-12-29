# First-countable separation and Corson compacta

Suppose every normal first-countable $T_1$ space is
$\aleph_1$-collectionwise Hausdorff. Then every completely normal Corson
compactum is hereditarily paracompact. This is one of the two proved implications
in the [table of fourteen properties](pairs.md).

[The implication $F ⇒ Hp$](../../../lean/TopologyByExample/OpenProblems/Resolved/UniverseProperties/PunctureRules.lean)
holds without further hypotheses. The proof uses the bounding number
$\mathfrak b$ in two different ways.

## Large bounding number

Suppose $\mathfrak b>\aleph_1$.
By the [prediction result](../../../lean/TopologyByExample/OpenProblems/Resolved/UniverseProperties/ConeRules.lean),
failure of $Hp$ supplies a stationary $S\subseteq\omega_1$ of nonzero
ordinals and a relation $Q$. Each $A\subseteq S$ has functions $r,h$ on
$\omega_1$ such that at each $e\in S$ closed under $h$,
$$
e\in A\quad\Longleftrightarrow\quad
\exists n\ \forall m>n\ \exists a<e\quad Q(e,m,a,r(a)).
$$

Enumerate the ordinals below each $e\in S$. Its [word of length $k$](../../../lean/TopologyByExample/Theorems/UniverseProperties/PrefixWords.lean)
records the first $k$ terms and the table of $Q$ at $e$ for $m<k$ and
arguments among those terms. Call a predicate on $S$ readable if one
function on words eventually returns its correct value at each $e$.
[Readability is preserved by countable Boolean operations](../../../lean/TopologyByExample/Theorems/UniverseProperties/PrefixRead.lean).
Indeed, for a countable intersection, each $e$ gives a sequence of lengths
by which the respective readings have settled. Take a common eventual
upper bound for these $\aleph_1$ sequences. At length $k$ check each index
below $k$ whose corresponding bound is at most $k$. Each predicate is eventually checked, and at each
height only finitely many predicates can ever be checked too early.

[Every $A$ is readable](../../../lean/TopologyByExample/Theorems/UniverseProperties/PrefixCodes.lean).
Whether $e$ is closed under $r,h$ can be checked by comparing images
of entries with all entries. For such $e$ the displayed test now uses
only countable operations. Otherwise some image bounds $e$ from above.
Enumerate the countably many candidates below or equal to that image.
Comparison with each candidate's enumeration identifies the height, and
its membership in $A$ is known.

[Attach the heights to the isolated words](../../../lean/TopologyByExample/OpenProblems/Resolved/LindelofCones/Uniformisation.lean)
using tails of their word sequences as punctured neighbourhood bases.
Readability of each binary partition of the heights gives normality.
By $F$, the heights admit disjoint neighbourhoods. This would select a
different nonempty word at each height. Pressing down the largest ordinal entry
gives uncountably many such words over one countable alphabet, impossible.

## Small bounding number

Suppose $\mathfrak b=\aleph_1$. An open
subspace of a completely normal Corson compactum is normal, locally
compact and [meta-Lindelöf](../../../lean/TopologyByExample/Theorems/Subspaces/Compacta.lean).
By [Gruenhage and Koszmider](../../../lean/TopologyByExample/OpenProblems/Resolved/CoherentNormality/AlephOneParacompact.lean)
it suffices to give disjoint open neighbourhoods to the members of each
closed discrete set of size at most $\aleph_1$. The [retraction argument](../../../lean/TopologyByExample/Theorems/CompactHausdorffBatch12GruenhageKoszmider.lean)
reduces this to an open subspace $X$ of such a compactum embedded in
the product of $\aleph_1$ real lines, with countable supports.

A [test](../../../lean/TopologyByExample/Theorems/UniverseProperties/Punctures/Tests.lean)
at $d$ is a decreasing sequence of sets missing $d$ and eventually
contained in each neighbourhood of $d$. Given one test at each point of
a closed discrete set $D$ of size at most $\aleph_1$ in a normal $T_1$ space,
we may select one term per test so the selected sets are disjoint.
Indeed, take a discrete copy of the space and attach one new point per
test, using that test as its punctured neighbourhood base. The resulting
space is normal by separation of complementary subsets of $D$ in the
original space. Apply $F$. Two tests per point can be handled together
by taking unions termwise. In particular [points of countable character](../../../lean/TopologyByExample/Theorems/UniverseProperties/Punctures/Character.lean)
can be given disjoint open neighbourhoods, by testing punctured local
bases and excluding all other members of $D$. These can be made locally
finite by intersecting with an open neighbourhood of $D$ whose closure
lies in their union.

## Splitting a puncture

Fix compact $B\subset X$ and $t\in B$.
In $Y=B\setminus\{t\}$ let $V_a$ consist of the points differing from $t$
before coordinate $a<\omega_1$. This is open in $B$ and $\sigma$-compact.
We will [split $Y$](../../../lean/TopologyByExample/Theorems/UniverseProperties/Punctures/Decomposition.lean)
into a relatively closed part and its complement, each partitioned into
at most $\aleph_1$ relatively clopen pieces, each piece inside some $V_a$.

A [useful observation](../../../lean/TopologyByExample/Theorems/UniverseProperties/Punctures/Fronts.lean)
concerns points $d_a$ in a compact $Z\subseteq B$ that differ from $t$
but agree with it before $a$. Suppose each $d_a$ has countable character
in $Z$ and lies in the closure of $Z\cap\bigcup_{b<a} L_b$, with each
$L_b\subset Y$ $\sigma$-compact. Then their indices miss a club.
Otherwise thin to a stationary set on which the supports relative to $t$
are pairwise disjoint, by closing under bounds for earlier supports.
Thus these points form a closed discrete set in $Z\setminus\{t\}$.
Give them locally finite open expansions there. By pressing down,
uncountably many meet one $Z\cap L_b$, an impossibility.

In $Z$ we may [fix countably many coordinates](../../../lean/TopologyByExample/Theorems/UniverseProperties/Punctures/Steps.lean)
to the values of a given point and still choose a point of countable
character. Indeed the resulting closed $G_\delta$ contains a point
[maximal for extension of nonzero coordinates](../../../lean/TopologyByExample/OpenProblems/Resolved/CorsonPiBase.lean)
by compactness. Fixing its countably many nonzero coordinates as well
singles it out.

For each $a$ choose $g(a)$ with
$\operatorname{cl}_Y V_a\subseteq V_{g(a)}$. [Such a bound exists](../../../lean/TopologyByExample/Theorems/UniverseProperties/Punctures/Bounds.lean)
by the observation applied in $Z=\operatorname{cl}_B V_a$, with every
$L_b=V_a$. Indeed if the bound failed we could choose a point of
countable character agreeing with $t$ on any prescribed initial segment
and differing on one specified later coordinate.

At each ordinal $a$ closed under $g$ take the [boundary](../../../lean/TopologyByExample/Theorems/UniverseProperties/Punctures/Stages.lean)
$W_a=\operatorname{cl}_Y V_a\setminus V_a$. Let $W$ be their union.
Successive cuts $a<a'$ give disjoint open gaps
$V_{a'}\setminus\operatorname{cl}_Y V_a$. These cover $Y\setminus W$ by
bracketing the first differing coordinate between successive cuts.
Thus $W$ is relatively closed.

At [club many cuts](../../../lean/TopologyByExample/Theorems/UniverseProperties/Punctures/Boundary.lean),
$W_a$ misses the closure of the earlier boundaries. Otherwise colour
the cuts recursively with two colours, so that whenever $W_a$ meets
that closure, it meets the closure of the earlier boundaries of the
opposite colour. This is possible by preservation of finite unions
under closure. On a stationary set of such cuts of one colour, take
$Z=\operatorname{cl}_B H$ where $H$ is the union of the opposite
boundaries. For each chosen $a$ take $x\in Z\cap W_a$. In $Z$ preserve
agreement with $t$ before $a$ and a difference witnessed before the next
cut $a'$, obtaining a point $d_a$ of countable character. This point is
in $V_{a'}$, so it lies in the closure of $H\cap V_{a'}$. Only strictly
earlier boundaries contribute there, contradicting the observation with
$L_b=V_{b'}$ for cuts $b$ and $L_b=\varnothing$ elsewhere.

At these club many cuts, $W\cap V_a$ is relatively clopen in $W$.
Indeed any extra limit point would belong to $W_a$. The initial
segment and consecutive differences give the required pieces of $W$.

## Unavoidable intersections

Let $D=\{d_i\}$ be a closed discrete set of
size at most $\aleph_1$ in $X$. Choose compact neighbourhoods $B_i$
meeting $D$ only at $d_i$, and put $Y_i=B_i\setminus\{d_i\}$. If $D$
cannot be separated, there are [fixed tests](../../../lean/TopologyByExample/Theorems/UniverseProperties/Punctures/Projections.lean)
$T_j$ such that any countable colouring, neighbourhoods $U_i$ and
cutoffs $p_j$ leave some contact
$$
Y_i\cap U_i\cap T_j(p_j)\ne\varnothing
$$
for different indices of the same colour.

To see this, number the indices and a base by countable ordinals.
At $d_j$ take a [closed trace](../../../lean/TopologyByExample/Theorems/UniverseProperties/Punctures/Trace.lean)
on countably many coordinates including its support. Close these coordinates
under supports of points witnessing finite rational demands in each
earlier basic set. Thus for each neighbourhood of $d_j$, every earlier
basic set meeting a sufficiently small neighbourhood meets the given
one on the trace. On the trace a continuous function cuts out $d_j$,
for instance distance to its projection. Extend its reciprocal
[by Tietze on $Y_j$](../../../lean/TopologyByExample/Theorems/UniverseProperties/Punctures/Annuli.lean).
Its superlevel sets give the test, containing all sufficiently near
trace points except $d_j$ itself.

Given the proposed neighbourhoods, take a basic neighbourhood at each $i$
inside $U_i\cap B_i$. [Refine the colouring](../../../lean/TopologyByExample/Theorems/UniverseProperties/Punctures/Color.lean)
so the basic neighbourhood chosen at each earlier member of a colour
precedes every later member. Use intervals between closure points of the
function sending each index to its chosen base index, numbering the
members of each interval separately. Shrink the basic neighbourhoods
further for the trace tests at the given cutoffs. Some two of the same
colour must overlap, since normality combines separation on countably
many parts. The earlier basic neighbourhood then meets the later test by
the trace property, away from both centres.

## Excluding all contacts

Call a family of open sets $G_i$
[protected](../../../lean/TopologyByExample/Theorems/UniverseProperties/Punctures/Patch.lean)
if there are neighbourhoods $U_i$ and cutoffs $p_j$ excluding
$Y_i\cap G_i\cap U_i\cap T_j(p_j)$ for every $i\ne j$. Families of
compact sets missing the respective centres have protected open
expansions. For tests with terms relatively open in $Y_i$, take simultaneous cutoffs
with $T_j$. Lifting the selected terms to open sets of $X$ gives
protected families.

On the closed parts of the punctures, label the clopen pieces by functions
in $\omega^\omega$ such that every pointwise bounded collection of labels
comes from only countably many pieces in each puncture. An [increasing unbounded scale](../../../lean/TopologyByExample/Theorems/UniverseProperties/Punctures/Scale.lean)
of length $\mathfrak b=\aleph_1$ suffices. For each coordinate, extend the
label continuously over $Y_i$ by Tietze. Its superlevel sets form a test
by compactness away from $d_i$. [After taking cutoffs](../../../lean/TopologyByExample/Theorems/UniverseProperties/Punctures/Layers.lean),
the countably many protected families thus obtained leave uncovered only
pointwise bounded labels on the closed parts. Their pieces are covered by
countably many compact sets missing the centre, hence by countably many
more protected families. The remainder is now relatively closed and lies
in the second part. Restrict the second partition there and [repeat](../../../lean/TopologyByExample/Theorems/UniverseProperties/Punctures/Filtration.lean).

This gives a countable cover by protected families. The [successive
remainders](../../../lean/TopologyByExample/Theorems/UniverseProperties/Punctures/Cover.lean)
are themselves tests by compactness. Obtain cutoffs $q_i$ making these
remainders miss the other selected tests. Colour by $q_i$. Within each
colour any remaining contact must lie in one of the same finitely many
protected families. Intersect the corresponding neighbourhoods and
increase the cutoffs to cover those finitely many protections. This
excludes every contact within a colour, a contradiction.

This note was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
