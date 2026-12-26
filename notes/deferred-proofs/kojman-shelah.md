# The Kojman–Shelah scale and Dowker space

I follow the construction of Kojman and Shelah, arXiv:math/9512202, with the
exact upper bound argument of Kojman, arXiv:math/9512201, sections on
approachability and exact bounds. The proof below replaces models and
stationary sets by explicit closure under functions. It does not assume an
inequality between the continuum and any finite or countable aleph.

## Special chains

Write μ for ℵ_ω and L for the initial ordinal of its successor. For each
natural m put K = ω_(m+1), J = ω_(m+2) and T = ω_(m+3). They are regular,
as is L. Orders in the proof can be realized in Type.

First, there is a family of at most |T| strictly increasing maps K → T whose
ranges guess every club of T, in the sense that some range is contained in
the club. Fix a strictly increasing cofinal map dδ from K to δ for each δ < T
where this is possible. For each club E and δ project each dδ(i) down to the
last member of E below or equal to it when defined. The resulting set is
cofinal below δ when E contains a cofinal subset there. If it contains the
range of a strictly increasing K-sequence, choose one such sequence. Otherwise
use any strictly increasing K-sequence in T.

Suppose every family of |T| maps failed. Recursively for j < J take Eⱼ to be
the intersection of all clubs Fᵢ chosen before j. Choose Fⱼ to avoid containing
any of the T ranges just specified for Eⱼ. The common intersection E of the
Fⱼ is club. Choose a strictly increasing K-sequence e in E, of supremum δ < T.
For each i < K with some y in E below or equal to dδ(i), the projections for
Eⱼ exist, are nonincreasing and stabilize by well-foundedness. Their eventual
value belongs to E. For all remaining i there is also a stabilization if we
use a bottom convention for empty projections, but an easier version is to
restrict attention throughout to clubs containing 0. Then every projection
exists and we can require the increasing sequences to consist of positive
elements, so inserting 0 into a club never affects the conclusion. By
regularity of J, a single j suffices for all i. The projected set for Eⱼ at
δ is now contained in E, and cofinal below δ by comparison with e. This set
has a positive strictly increasing K-sequence, inductively choosing above
all previous choices using regularity of K and the cofinal map e. This
contradicts the choice of Fⱼ.

Fix such a guessing family c_t indexed by t < T. For each δ < L choose a
strictly increasing gδ : T → L with supremum δ when one exists. Put
Gδ(ξ) = sup {gδ(η) | η < ξ}. Consider the profiles
p = (m,i,τ) with τ(j) = Gδ(c_t(min(j,i))) for some δ,t and i < K. For all m
combined there are at most |L| profiles. Give each such profile a distinct
code q(p) < L larger than τ(i). This is possible by transfinite recursion
or by coding the parameter tuple with an extra dummy L-parameter, and
picking a large code from its |L| possible codes. Extend q arbitrarily to
other profiles. Every profile has restriction p|j for j < i by truncating
at j. At each code α remember the set Pα of all codes of its restrictions
less than α. This has at most ℵ_(m+1) elements for a code of level m.

For every b : L → L and every m there is a K-sequence of codes αᵢ with
αᵢ, b(αᵢ) < αⱼ and αᵢ ∈ P(αⱼ) for i < j. Build a strictly increasing
f : T → L. At stage ξ write F(x) = sup {f(η) | η < x} for x ≤ ξ. Choose
f(ξ) above earlier values and also above both q(p) and b(q(p)) for every
p = (m,i,j ↦ F(c_t(min(j,i)))) with c_t(i) = ξ. There are fewer than |L|
requirements. Put δ = sup ran f. The two strictly increasing sequences f
and gδ are mutually cofinal. The club of ordinals ξ < T closed under the
two maps witnessing this cofinality satisfies F(ξ) = Gδ(ξ). To see it is
club, take the diagonal intersection of the final segments requiring ξ
to exceed both images of each η < ξ. Choose c_t with range in that club.
Now use codes of the specified profiles for that t. At stage c_t(i) we have
f(c_t(i)) larger than αᵢ and b(αᵢ), and it is at most Gδ(c_t(j)) for j > i,
giving the required inequalities and restriction identities.

Build by recursion a sequence fα in ∏_n ω_(n+1), α < L, strictly increasing
modulo finite sets. For this, inject each initial segment of L into μ. At
stage α choose the nth coordinate strictly above all earlier values indexed
below ℵ_n under this injection, and also above all values from Pα if the
code is of level m < n. Regularity gives these bounds. Every predecessor
is considered eventually. For each m and each b : L → L the preceding
paragraph gives indices αᵢ increasing faster than b, on which all coordinates
n > m increase strictly.

## Exact upper bounds

For sets S(n) of ordinals of cardinal at most ℵ_m containing ω_(n+1),
round each fα(n) up to the least member of S(n) at least as large. The
rounded sequence hα stabilizes modulo finite. Otherwise choose b(α) > α
where h_b(α) differs from hα infinitely often. Pick the sequence of fast
indices αᵢ above. Then for each i < K there is n > m with
h_(αᵢ)(n) < h_(α_(i+1))(n). Assign to i the pair (n,h_(αᵢ)(n)). This is
injective by pointwise monotonicity of rounding on the chosen chain,
contradicting that the disjoint union of the S(n) has size at most ℵ_m.

At a stabilization index the rounded function is an upper bound of all
the fα modulo finite, and is no larger modulo finite than any upper bound
taking values in S(n). If there were no unrestricted least upper bound,
construct ω₁ upper bounds uᵢ by recursion. Let Sᵢ(n) contain ω_(n+1) and
every uⱼ(n) for j < i. Choose a stabilization index αᵢ and choose uᵢ so
that rounding f_(αᵢ) into Sᵢ is not below uᵢ modulo finite. Fix α beyond
all αᵢ. Round fα using all ω₁ bounds. There are only countably many indices
needed for these minima, so for some i the resulting roundings already
equal those into Sᵢ. Consequently rounding f_(αᵢ) into Sᵢ gives a value
at most uᵢ modulo finite, a contradiction.

Fix a least upper bound h, capped at ω_(n+1). If v <* h, rounding with
sets {v(n),ω_(n+1)} gives an upper bound at a stabilization index. It must
be at least h modulo finite. Thus v <* fα at that index, proving exactness.
For every m, cof(h(n)) > ℵ_m infinitely often. Otherwise take S(n) consisting
of a cofinal set below h(n) of size at most ℵ_m, plus the endpoint ω_(n+1)
(and the endpoint alone for the finitely many exceptions). Again a stabilized
rounding would bound all fα from above, but now be below h modulo finite.

Pick increasing n_i so that cof(h(n_i)) = ℵ_(k_i+1) are strictly increasing
with k_i ≥ 1. Use strictly increasing cofinal sequences E_i : ω_(k_i+1) →
h(n_i). Map fα(n_i) up to the first index for E_i at least as large, or 0
if no such index exists. The resulting family on S = {k_i} is cofinal for
strict domination modulo finite by exactness, and nondecreasing modulo
finite. Thin it recursively to a strictly increasing cofinal scale by
choosing the next member strictly above the preceding family and the
current member of the original sequence. Directedness follows from the
same initial-segment argument as before. In particular no claim is made
that S contains every sufficiently large natural.

## The closed subspace

Normalize a scale on S by recursion. At a rank δ of uncountable cofinality
take a least upper bound modulo finite if one exists. At all other stages
pick a strict upper bound of all previous ranks, the old scale up to this
stage, and increase its coordinates by ω₁. This stays below the endpoints
on S, and guarantees admissible values of cofinality ℵ₁ at all successor
ranks. The new scale is cofinal, since each old member is exceeded at the
next successor. Whenever a sequence of ranks of regular uncountable length
is strictly increasing and its representatives are increasing pointwise
on S above a uniform cutoff, its coordinatewise supremum there agrees
eventually with the scale at the supremum of the ranks. Indeed it is a
least upper bound. For any purported upper bound, a cofinal subset of the
representatives lies below it with uniform cutoff by uncountable regularity.

Within Rudin's space let Y consist of points eventually equal on S to some
scale value. Suppose t lies in the closure of Y but outside Y. Any y in Y
below t is strictly below it eventually on S. For otherwise use as a lower
box bound y where it is strictly smaller and zero elsewhere. A point in the
box from Y has greater rank because y and t differ on infinitely many
coordinates of S. Its eventual strict domination of y proves the assertion.
There is a uniform N such that every box ending at t contains some y in Y
strictly below t on S above N. If not, take a countable intersection of boxes
witnessing failure, which is again a neighbourhood in Rudin's P-space.

Let m be least such that cof(t(n)) = ℵ_(m+1) infinitely often on S. This
exists by the finite cofinality bound. Increase N past m and all exceptions
to cof(t(n)) ≥ ℵ_(m+1). For each equality coordinate choose a strict
cofinal sequence of length ω_(m+1). Recursively choose points of Y in
the indicated boxes, increasing strictly on S above N, there below t and
on equality coordinates above the corresponding cofinal sequence. This
is possible since fewer than ℵ_(m+1) lower requirements have been imposed
at any stage. The pointwise supremum on this tail has cofinality ℵ_(m+1),
hence lies strictly below the endpoints there. Fill in the remaining
coordinates from t. This is a point of Y by normalization since the ranks
increase strictly and have supremum below L. It agrees with t infinitely
often on S, a contradiction. This proves closedness.

Let X be the closed subspace of Y in which coordinates off S are fixed at
ω₁. The retraction setting these coordinates to ω₁ is continuous. The size
of X is |L|. Successor ranks are realized and different ranks give distinct
points. For any rank only finitely many coordinates may vary, giving at
most μ choices. Collectionwise normality is inherited from Rudin's space.

To disprove countable paracompactness, use the decreasing closed tails of
Rudin restricted to X. Given open enlargements inside X, pull them back
to Y under the retraction and add the complement of Y. These open subsets
of Rudin contain, for the nth enlargement, every point of stratum (m+1)
where m ∈ S is any index ≥ n. The Rudin cone lemma gives a final cone in
stratum 1 for each. Bound the countably many cones simultaneously. There
is a point of Y in stratum 1 above the common bound by cofinality of the
scale, choosing a successor rank and adjusting the finitely many exceptions
and all omitted coordinates. Its retraction to X is in every enlargement.
The closed tails have empty intersection, which completes the proof.

## Refinements in the proof

The formal proof uses the supremum of the empty projection
equal to zero and only uses positive projection values. It also simplifies
the rounding argument. One only needs that some rounded member bounds the
chain. Given the contrary, let b(α) witness failure of the bound. The fast
sequence gives n where the current rounded value lies strictly below the
next original value, enough for the injection. In the recursion pick a rank
above the chosen ranks. The rounding there with all allowed values uses
only countably many of them. This dominates the rounding at the earlier
chosen rank for any stage past those countably many values.

In transferring to cofinality coordinates, it suffices to take *any* cofinal
family of size at most |L|. The later recursion for normalization can put it
below the successor stages directly. For each selected coordinate and rank,
choose any index of the fundamental sequence above the original value if
possible. The argument works even without separately thinning the
transferred family. At all limit ranks whenever a least upper bound exists
in the product, use it. This harmlessly strengthens the normalization.

## Cardinal invariants

Use the project's
standard cardinal invariants, floored at aleph-zero. For each point a local
base is indexed by one cofinal index per cofinality class, of which there
are only finitely many. For a given prescribed lower box, a single index
in each class bounds all countably many constraints of that class by
uncountable regularity. Thus the character is at most μ.

If n belongs to the support, finite modification realizes a point x with
nth coordinate ω_(n+1). The set A of points with strictly smaller nth
coordinate accumulates at x. Given a lower box use its nth lower bound
plus ω₁ as a replacement for x(n). This is still below ω_(n+1), since
n is positive. A subset of A smaller than ℵ_(n+1) is bounded below
ω_(n+1) at that coordinate, hence not adherent to x. Thus tightness is
at least every ℵ_(n+1) on the support. Hence tightness and character
are both μ.

The same endpoint x witnesses local π-character and pseudocharacter at
least ℵ_(n+1). Indeed, the set A is dense. Choose a point of A in every
member of a local π-base. Those points must accumulate at x. For
pseudocharacter take fewer than ℵ_(n+1) open neighbourhoods of x and
shrink them to boxes. Regularity bounds all their nth lower endpoints by
one ordinal below the endpoint. Adding ω₁ to that ordinal leaves it
strictly below the endpoint and gives cofinality ℵ₁. Changing only the
nth coordinate to this value gives a second point in every neighbourhood.
Both invariants are bounded above by character, so both are exactly μ.

Each reproduced rank α gives an open set consisting of points bounded
by its representative, and all their ranks are at most α. These open
sets cover the space, so any subcover must have cofinally many ranks,
making the Lindelöf degree |L|. For any rank γ we can find an open set
whose ranks lie in (γ,β] for some β > γ. Use as upper box bound a
realized representative x above the scale value at γ, and as lower bound
that scale value wherever strictly below x and zero elsewhere. Recursively
choose |L| such intervals with lower endpoint above every previous upper
endpoint. The associated nonempty open sets are pairwise disjoint. Thus
cellularity and density are |L| and the weight is |L| by the standard
bound max(cardinality, character).

This note was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
