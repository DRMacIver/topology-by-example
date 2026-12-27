# Unitary subgroups, quotients and free topological groups

## Verified quotient construction

Fix a separable group with compatible left invariant metric and let Γ be
the free group on the natural numbers. At stage n work on the subgroup
on the first n letters, with unitary action π, unit vector v and target
homomorphism τ. Require the coefficient ⟨v, π(w)v⟩ to vanish at infinity
on this subgroup. Say that (g,x) approximates (h,y) if some 0 ≤ r ≤ 1
satisfies

    ‖x − r y‖ ≤ (1 − r)/2,      r d(g,h) ≤ 1 − r.

The estimates compose by multiplying the factors. Require every
(τ(w),⟨v,π(w)v⟩) to approximate (1,1). Thus values of the coefficient
near one force small target displacement.

At step n create a test operator for a prescribed finite set of words
from the current subgroup. Start with zero. At each of n steps add the
projection onto the span of those orbit vectors and the orbit vectors
where the preceding sum has norm at least one. This set is finite by
decay of the coefficients on the orbit span. On the enlarged finite
set the added projection fixes the vector, so the scalar approximating
the sum increases by one. Off that set the new norm is at most two.
Thus the error is bounded by two. Divide by n + 4. The resulting T
has finite rank, is symmetric and has norm at most c = n/(n+4).
On the prescribed vectors it acts as c. Everywhere it agrees with some
multiple by r in [0,c] up to (1 − c)/2.

Choose a neighborhood U of the target identity so that (bτ(w),Tπ(w)v)
approximates (τ(w),π(w)v) for b in U or its inverse. Only the finitely
many images of norm at least one half constrain U, since otherwise we
can take r = 0. The initial U is the whole group.

Use any earlier or current test for the next generator and assign it
any target in its U. Dilate the old generators and the test simultaneously.
The Gram kernel on the free tree uses products of contractions along
the reduced paths. Positivity follows by removing a leaf, transferring
its vector to the adjacent vertex by a contraction and retaining a
nonnegative squared norm difference. Left translation then gives the
unitaries. Compression recovers each reduced product. Norm preservation
identifies old orbit vectors exactly. Reading words from right to left
gives an approximation to an old vector, by the test property for new
letters and left invariance for old ones. This proves the coefficient
condition and allows all earlier tests to be extended by zero without
changing their neighborhoods.

A large coefficient bounds the number of new letters by strict
contractivity. For a word starting with old prefix u and then a new
letter, move the prefix and that letter to the left vector x of the
inner product. The result is Tπ(u)⁻¹x. Only finitely many u can give
a large norm. Induction on the number of new letters proves decay.

Exhaust the words by the finite test sets. Schedule every test and
every entry of a dense sequence of its U by natural number pairing.
The stabilized coefficients give a positive kernel since every finite
Gram matrix already occurs at some stage. Its cyclic space is separable.
The generators from late tests tend strongly to the identity uniformly
in the sample index by their inner products with the tested vectors.
Consequently the targets of elements of each identity neighborhood
are dense on a neighborhood and the full target range is dense.

For a Polish target take the closure of the joint range. Projection to
the unitary group embeds this closed group by the coefficient estimate.
The other projection is nearly open. A continuous nearly open
homomorphism out of a completely metrizable group is open. Indeed match
its image with a nearby translate of itself, starting near the identity
on both sides. Alternately adjust one argument so its image belongs to
the closure of the opposite local image, using radii decreasing by a
factor of two. The two arguments converge and the images agree in the
limit. Division gives the required preimage. This argument also proves
that completely metrizable subgroups are closed by applying it to the
inclusion in their closure. The dense open image is the whole group.

This is the proof in `Banach/Unitary`, `NearlyOpen`, `MatchImages`,
`NearlyOpenGroup`, `ClosedHom`, `JointClosure` and `JointQuotient`.
The adapter checks TBE-OP-0165 and TBE-OP-0227.

## Verified continuous section

To lift the generators continuously after averaging, take the multimap
of fibers of the open quotient. It is lower hemicontinuous with nonempty
closed values. For any such multimap from a metrizable space to a
complete separable metric space, approximate a selection with a parameter
t in [0,1]. With radius r, choose a point of a fixed countable dense
sequence whose r-ball meets the fiber. If refining, insist that the
new center be within the preceding radius of the old center. The
admissible base points for a ball form an open set. Express that set
as the positive set of a continuous real function, take all positive
integer multiples and use the first admissible test exceeding 1 + t.
At each base point this rule is locally constant in both arguments
except at countably many thresholds. Halve the radius repeatedly.
Uniform convergence gives an actual selection continuous at each base
point for all but countably many parameters.

Use the resulting family of unitary operators at each point to act by
multiplication on the Hilbert space of square integrable paths. The
action on the generators is continuous in the strong topology by
dominated convergence. A finite list of tests on constant paths controls
the target for every word in the generators. Indeed, small mean square
displacements give one parameter for which all displacements are small.
The target is independent of that parameter. Pass to the closure of the
joint range of the free group as before. The generators provide a
continuous section, so the quotient is onto and open. This is proved in
`RandomSelection`, `RandomAction` and `JointSection`.

## Verified free group applications

For each identity neighborhood of a Hausdorff group generated by a
space with separable metric images, choose a bounded uniformly continuous function separating
the identity from the complement. Its translates span a separable
Banach space. For each vector the generator orbit is the continuous
image of the generating space in a metric space. Proceeding one letter at
a time preserves separability. The strong isometry group of the closed
span is Polish, so the preceding theorem gives a quotient from a closed
unitary subgroup onto it.

Lift the generators continuously using the section just constructed.
Apply the universal property and combine the representations for all
neighborhoods in a Hilbert direct sum. The compact cases are TBE-OP-1445,
TBE-OP-0675 and TBE-OP-2298. The proofs are in `Banach/FreeGroup`
and `Banach/Unitary/{DirectSum,Detect}`. The latter modules treat
ℓᵖ sums of arbitrary families of representations for 1 ≤ p < ∞.

For completely regular spaces the condition on metric images is
equivalent to countability of locally finite families of nonempty
open sets. One direction uses a σ-locally finite base in the image.
For the other, choose a continuous bump on each open set taking value
one at a chosen point and vanishing off the set. The bumps together
give a continuous map into the real Hilbert sum. A countable dense
subset of the image detects every nonzero coordinate. Each of its
vectors has finite support. Thus the criterion applies in particular
to weakly Lindelöf and pseudocompact spaces and to T₁ spaces of
countable extent. The canonical free topological group is covered by
`FreeTopGroup.exists_unitary_embedding`.

This note was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
