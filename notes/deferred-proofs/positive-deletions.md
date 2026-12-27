# Positive deletions and connectedness

The [weighted removal argument](../connectedness-separation-study/working-notes/two-core-weighted-removal.md)
works for any Fσ P-ideal containing all finite sets. We can use the
two prescribed open sides of the infinite removal proof to avoid
any choice of uncountably many cuts.

Let X be second countable and completely normal, and let A be a positive
subset of X. If X \ D is connected for every small D ⊆ A, then some
countable positive B ⊆ A leaves X \ B connected. Only connectedness is
asserted. The versions in the linked note that retain a biconnected space
without a dispersion point are not proved here for general ideals.

A positive set has a finite witness at every level. For an Fσ ideal
write the codes of small sets in the binary cube as a countable union
of closed sets. A positive set has no superset coded by a point of
any one of these closed sets. By compactness some finite subset
already has this property. Conversely a small set has no such witness
at a level containing its own code. This argument also gives positive
pseudointersections of decreasing positive sequences. Choose a witness
at level n inside the nth term. The union is positive, countable and
almost contained in every term.

## Stabilizing two open sides

Take a countable basis closed under finite unions. For each ordered
pair U,V ask which deletions admit disjoint open sides containing
U and V that together cover the complement of the deletion. This
test is upward closed. Keep a finite initial segment and a positive
reservoir. At step n, shrink the reservoir to a positive subset so
the test fails after adding the initial segment, if possible. Add
a finite witness at level n from the new reservoir to the initial
segment. Their union B is countable and positive. Each successful
test on B still succeeds on every positive subset of B after
restoring its corresponding finite initial segment to the deletion.

Suppose the complement of B has disjoint nonempty open sides P,R
covering it. Exhaust P by increasing finite unions Uₙ of basic open
sets, starting with a nonempty one. Fix a nonempty basic V inside R.
Split B into two disjoint positive parts by choosing disjoint pairs
of witnesses at successive levels. Apply stability to Uₙ and V on
the two parts. The resulting cuts disagree somewhere, since otherwise
their unions would cut the space after just a finite deletion.
Their disagreement is a nonempty open side missing Wₙ = Uₙ ∪ V,
and the agreeing side contains Wₙ.

Call points of B bad at n if no cut on B puts the point opposite
Wₙ. Take a basic open set in the disagreement and stabilize it
opposite Wₙ. If the bad points were positive, split them into
two disjoint positive sets. Intersecting the first sides of the two
corresponding cuts and taking the union of the other sides would cut
the space after a finite deletion. Indeed each of the bad points
is excluded from any such first side. Thus each bad set is small.

## Combining the cuts

By the P-ideal property choose a single small subset J of B almost
containing each bad set. Include the whole first bad set. Index the
points of B outside J by distinct natural numbers. For the point
indexed by i take the largest n ≤ i for which it can be separated
from Wₙ. Only finitely many chosen levels are below any given bound.

Remove the first sides of those cuts from P, retaining the intersection
with all their opposite sides. This intersection within P is open by
local finiteness, and still contains U₀. Add the removed sides to R.
The two resulting disjoint nonempty opens cover the complement of J,
contradicting connectedness after small deletions. Thus some positive
deletion leaves a connected complement.

## Finite weights

For nonnegative finite point weights the tests can simply ask that
a finite sum exceed n. A small set has finite total weight. From
the nth set in a sequence of small sets remove finitely many points
to leave weight less than 2⁻ⁿ. The union of these remainders has
finite weight and contains each original set modulo finitely many
points. This gives the required P-ideal bound.

The finite-set ideal uses cardinality as its test. Taking that ideal
recovers the original infinite removal theorem.

This note was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
