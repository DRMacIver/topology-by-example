# When connected thin deletions acquire a dispersion point

This informal argument concerns the first alternative of the
[uniform colouring argument](two-core-uniform-colours.md).
It has not been formalized in Lean.

Let $X$ be a nontrivial Polish biconnected space without a dispersion
point, called a candidate. Suppose $A$ is a closed countable dispersion
set and $e$ embeds $A$ in Cantor space. Call a set thin for a map
if its image has countable closure. Assume $X\setminus S$ is connected
for every $S\subseteq A$ thin for $e$. We can refine $e$ by including
countably many more continuous binary coordinates, keeping its old
bits. Thinness for the refinement implies thinness for each of the
old projections, by compactness.

Either a refinement makes **every thin deletion a candidate**, or
there is a point $p\notin A$ with the following properties in
$Y=X\setminus\{p\}$.

* For every continuous Cantor labelling of $A$, there are infinitely
  many pairwise disjoint closed dispersion sets in $A$ thin for
  that labelling. Even on any nondegenerate connected subspace of
  $Y$ whose trace on $A$ is closed off a compact set, no continuous
  labelling of the inherited $A$ gives uncountable image closure
  to every separator in it.
* Every nondegenerate connected subspace of $Y$ with such a trace
  has **no dispersion point**.
* Every closed countable dispersion set of $Y$ meeting $A$ in a compact set
  contains infinitely many pairwise disjoint closed dispersion
  sets of $Y$.

For the trace condition we require that $(C\cap A)\setminus J$
be closed in $A\setminus J$ for some compact $J\subseteq A$.
This includes every $C$ closed after finitely many punctures of
$Y$. It includes **all** connected subsets if the set of nonisolated
points of $A$ is compact, in particular if $A$ is discrete. The puncture $Y$
is itself a candidate by [finite removal](../../../lean/TopologyByExample/Theorems/CompactBiconnectedObstructions.lean#L508).

## A common point and closed cuts

Assume the refinement fails. A thin deletion leaves a nontrivial
Polish biconnected space by countability and the assumption, so
failure means a dispersion point occurs. All such dispersion points
for $e$ agree. Indeed the union of two thin sets is thin, so deleting
both leaves a nondegenerate connected subset of both restorations.
It must contain and be dispersed by both points, which coincide by
[uniqueness](../../../lean/TopologyByExample/Theorems/ConnectedCuts/Conj5CounterexampleObstruction.lean#L61).
This common $p$ is outside $A$, since otherwise it too could be
deleted while retaining connectedness.

Given any additional continuous labelling, combine it with $e$.
There is a thin $S$ for the combined map such that $X\setminus S$
has dispersion point $p$. Thus $Y\setminus S$ is totally disconnected.
Take a nontrivial separation there. The side closures in $Y$ cover
$Y$ by density and their intersection $L$ is a closed separator
contained in $S$. In particular it is thin for the combined map.

For **any** closed separator $L\subseteq A$ of $Y$ thin for $e$,
the connected space $X\setminus L$ has dispersion point $p$.
Indeed removing $p$ disconnects it, so this follows from finite
removal applied contrapositively and the fact that any other
dispersion point is impossible. For the latter, a side of the
separation missing that other point would remain connected with
$p$ restored. In fact every nonempty clopen $H$ of $T=Y\setminus L$
gives a connected $H\cup\{p\}$, since a clopen side missing $p$
would be clopen in $X\setminus L$.

Consequently **every nondegenerate connected $C$ in $Y$ meets
every nonempty clopen of $T$**, by biconnectedness in $X$. For
a proper such $H$, its closure $F$ in $Y$ is totally disconnected
since it misses the opposite clopen with $p$ restored.

## Avoiding compact sets and extending tests

Split $F$ into infinitely many pairwise disjoint nonempty clopen
pieces, allowing a remainder. This is possible by repeated binary
splitting since every nonempty clopen meets the dense open $H$ and
is uncountable. For each piece $Q$, the open set $Q\cap H$ has
closure $Q$ and boundary $Q\cap L$ in $Y$. This boundary separates
it from the exterior of $Q$, so is a closed separator thin for
the combined map. It disperses $Y$ by the preceding paragraph.
This proves the disjointness assertion. We can also avoid
a given compact $J\subseteq A$. By the
[compact countable transversal theorem](../../../lean/TopologyByExample/Wip/Conj5CompactCountableTransversal.lean),
$J\cap F$ misses a nonempty clopen of $F$, since $F$ is uncountable,
metrizable and totally disconnected. Start the splitting in that
clopen.

More generally let $E$ be closed in $A\setminus J$ for compact
$J\subseteq A$, and $f$ a continuous Cantor labelling of $E$.
There is a closed separator $L\subseteq A$ of $Y$ thin for $e$,
missing $J$, with $L\cap E$ thin for $f$. Indeed, on each part
of $E$ at distance at least $1/n$ from $J$ in a compatible metric
of $Y$, extend the bits of $f$ to $A$. These parts are closed in
$A$, so separate the two closed fibres of each bit by a distance
ratio with threshold missed on the countable space $A$, using a
constant for an empty fibre. If $J$ is empty use $E$ itself.
Apply the preceding construction with all these extra bits and
choose a resulting separator avoiding $J$. Since $J$ is compact
and $L$ closed, a single one of the distance bounds suffices on
all of $L\cap E$.

For $C$ nondegenerate connected with the trace condition,
take $E=(A\cap C)\setminus J$. The restriction $L\cap C$ disperses $C$ and
is a separator there, since deleting a countable set leaves more
than one point. This proves the statement about inherited tests.

## Excluding a dispersion point on the subspace

Suppose $q$ disperses this $C$. Apply the
[binary tree test](two-core-boundary-orders.md#testing-small-boundaries-against-a-totally-disconnected-space)
to $Z=C\setminus\{q\}$ and $E=(Z\cap A)\setminus J$. Use its labelling
as $f$ in the preceding extension argument with $J\cup(A\cap\{q\})$.
Obtain $L$ as above with $L\cap E$ thin for that test.

Take a nonempty proper clopen $H$ of $Y\setminus L$. The open
part $V=C\cap H$ is nonempty and proper in $C$ because $C$ meets
both clopens. Its relative boundary lies in $C\cap L$. Its closure
in $C$ must contain $q$, since otherwise the closure lies in $Z$
and the tree test forbids such a boundary. The same holds for
the opposite clopen. But $q\notin L$ and the two open sides are
relatively closed off $L$, a contradiction.

## Splitting the opposite core

Let $B$ be a closed countable dispersion set of $Y$ with
$J=A\cap B$ compact. Take the test on $Y\setminus B$ retaining
points of $A\setminus J$, and use the extension argument to choose
$L$ missing $J$ and thin for this test and $e$. For any nondegenerate
connected $C$ in $Y$ and any nonempty proper clopen $H$ of
$Y\setminus L$, again $V=C\cap H$ is nonempty and proper.
Its boundary is contained in $L$, so its relative closure must
meet $B$ by the test. Since $L$ misses $B$, this meeting lies
inside $V$. Thus $B\cap H$ disperses $Y$ and is clopen in $B$.
Use infinitely many disjoint nonempty clopens of the crowded
totally disconnected open set $Y\setminus L$.

In particular under a finite bound on disjoint countable dispersion
sets across subcandidates, the separator test can always be refined
to preserve candidacy under thin deletions. This still leaves open
whether that strengthened test, or the exceptional configuration
without a finite bound, is possible.

This note was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
