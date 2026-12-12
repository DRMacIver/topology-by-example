# The two-core question is equivalent to the Polish existence question

This is an informal proof. It uses the [countable graph](two-core-countable-graph.md)
and a simplified version of the [carrier construction](two-core-carrier-shift.md).
The countable dispersion and Polish intersection theorems, finite
removal and parts of the strip construction have Lean proofs. The
equivalence and the graph and shift arguments here do not.

Call a nontrivial Polish biconnected space without a dispersion
point a candidate. The following existence statements are equivalent.

1. There is a candidate.
2. There is a candidate with two disjoint closed countable dispersion
   sets.
3. There is a candidate with two disjoint closed discrete dispersion
   sets.

Only the passage from 1 to 3 needs proof. A discrete subspace of
a second-countable space is countable. The argument can change
the space. It does not assert that any given candidate has two
such sets in its own topology. Neither existence nor impossibility
is established here.

## First try to find two countable sets

Start with a candidate $X$. If any Polish subcandidate has two
disjoint countable dispersion sets, apply the countable graph
theorem there to their union. Its finer topology is Polish and
connected and the two sets are closed discrete. Connected sets
in the finer topology remain connected in the original one, so
biconnectedness and both dispersion properties persist. Each
original single puncture is connected by [finite removal](../../../lean/TopologyByExample/Theorems/CompactBiconnectedObstructions.lean#L508)
and Polish, hence still connected. This excludes dispersion points.

Otherwise take a countable dispersion set $T$ of $X$ by the
[countable dispersion theorem](../conjecture-5-impossibility-route.md#2-every-polish-biconnected-space-has-a-countable-dispersion-set).
Every two Polish subcandidates meet on $T$. Otherwise their
intersection contains a countable dispersion set for one of
them by the [Polish intersection theorem](../conjecture-5-impossibility-route.md#16-a-countable-dispersion-set-inside-a-polish-intersection),
disjoint from the dispersion set inherited from $T$.

Here are details upgrading this to arbitrary connected subsets,
the one-set case of [finite packing](two-core-finite-packing.md).
Call a subset of $T$ positive if it contains the trace of some
Polish subcandidate. Inside any subcandidate and for each partition
of $T$ into two parts, a further subcandidate has trace in one
part. Otherwise deleting either part leaves at most one nondegenerate
component, necessarily with a dispersion point since this component
is closed in a Polish space. Puncture the subcandidate at those
at most two points. Both parts then disperse the punctured candidate,
contrary to the case assumption.

Exactly one of complementary parts is positive, by intersection
on $T$. Inside any witness for one positive set we may therefore
restrict to any other positive set. Thus positive sets form an
ultrafilter. For each nonpositive $P$ consider $X\setminus(T\setminus P)$.
These spaces are directed by inclusion, and any nondegenerate
component of one has a dispersion point by nonpositivity. All
such components have the same dispersion point if any exist,
since each pair lies in a common larger component whose dispersion
point disperses both. Use [uniqueness](two-core-restoration.md#testing-one-core).
Puncture once there if necessary. In the resulting candidate all
nondegenerate connected sets have positive trace, so every two
such sets intersect on the marked set.

Apply the countable graph theorem to make the remaining marked
set closed discrete. Write $Y,T$ for the resulting candidate
and marked set. The marked intersection property persists since
every new connected set was connected before. It remains to
build two disjoint cores over this carrier.

## An open presentation of the carrier

There is a continuous open surjection $p:R\to Y$ from a closed
subspace of Baire space, with singleton fibres over $T$ and
noncompact fibres elsewhere. To see this, cover $Y$ recursively
by a tree of nonempty open sets, starting with $Y$. Use a
compatible complete metric. At depth $n>0$ take sets of diameter
at most $2^{-n}$ with closure inside their parent. In each parent
give each marked point there one small open child containing no
other marked point. Also cover the part outside $T$ by countably
many open children missing $T$, repeating each infinitely often.
This is possible since $T$ is closed discrete. Take $R$ to be
the branch space. The nested closures give exactly one point
per branch and each cylinder maps onto its assigned open set.
Marked points have unique branches. At every other point already
the first symbol takes infinitely many values on its fibre.

Let $V$ consist of all bilateral sequences in $R$ lying over
one point of $Y$. This is closed in $R^{\mathbb Z}$. The common
projection $q:V\to Y$ is open since the image of a nonempty
basic cylinder is the intersection of the images of the finitely
many coordinate restrictions. Use the shift $h$ on $V$.
Every nonempty cylinder lies over uncountably many points off
$T$ in the sense that its image contains that many. At a fixed
one of them, an unrestricted coordinate ranges over a noncompact
closed fibre, so the cylinder cannot have compact closure. Thus
$V$ is homeomorphic to Baire space by the
[clopen partition argument](two-core-carrier-shift.md#two-kinds-of-shifts).

Choose countably many infinite shift orbits of each of two types,
dense for each type, using distinct points of $Y\setminus T$ for
all the orbits. Schedule each basic cylinder for each type, choosing
a fresh point downstairs and completing the finite prescription
with different constant tails. Include also the fixed configurations
over $T$ as marked labels.

## Two copies of the strip

Use the [thin seed](../conjecture-5-countable-carriers.md#1-seed-data)
with this Baire space as reflection and the selected countable
dense collection as port labels, by the
[change of coordinates](two-core-shift.md#a-concrete-choice).
We need only the finite-deletion version of the seed property.
A continuous binary function after finite deletion factors through
a continuous binary function on the reflection minus precisely the
deleted port labels. Over each port label the fibre is a singleton.
For the factorization use [finite-deletion crossing](archive/p2.md#2-the-thin-seed-has-a-noncompact-split-cantor-reflection)
and the one-sided neighbourhoods at the surviving ports. The
[formalization index](../conjecture-5-formalization.md) records
the scope of the Lean strip results.

Use the [two-copy metric gluing](two-core-shift.md#how-to-get-two-dispersion-sets).
Match by identity on type zero and the marked labels, and by
$h$ on type one. This gives a Polish space $Z$ with the two
sets of moving ports closed discrete and disjoint. Deleting
either leaves a totally disconnected space. Indeed the remaining
matching uses one rule throughout since both rules fix the marked
labels. The two projections to $V$ agree after adjusting the right
one by the inverse rule. Each fibre is a singleton or consists
of two disjoint relatively closed totally disconnected pieces.

The common projection $Z\to Y$ through $q$ has totally disconnected
fibres since at each point downstairs at most one moving type
occurs. It has singleton fibres over $T$. Thus any two nondegenerate
connected sets in $Z$ have nondegenerate connected images meeting
on $T$, forcing an intersection upstairs.

Finally $Z$ stays connected after any finite deletion, including
the empty deletion. Omit from $Y$ the finite set of deleted marked
labels downstairs, obtaining $Y'$. In $q^{-1}(Y')$ take the two
closures of colour classes of each seed factor of a continuous
binary colouring. The ordered pairs of closures agree by agreement
on the surviving dense identity labels. Indeed every colour class
is relatively open and these labels are dense in each domain.
The dense type one labels give invariance of the pair under the
shift. Its two sets cover $q^{-1}(Y')$ and their intersection is
contained in finitely many deleted moving labels by continuity.
Invariance and infinitude of each moving orbit make it empty.
This gives one continuous invariant binary function. On each
full shift over $y\in Y'$ it is constant since any two nonempty
basic cylinders meet after translation. The projection restricted
over $Y'$ is still open, so the resulting function downstairs is
continuous. It is constant by connectedness of $Y'$. Thus every
colouring was constant. This proves connectedness and excludes
dispersion points, finishing the reduction.

This note was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
