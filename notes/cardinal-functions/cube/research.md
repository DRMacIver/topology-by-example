# A candidate for the ccc Lindelöf gap

Proposed proof, pending independent review and Lean verification.
The literature index search for Lindelöf spaces with large density or spread
and the ccc gave no construction used here. The starting point is the
verified singular construction in Cardinals/SpacesGchFrontier, replacing
the compact pieces by images of finite-support subspaces.

Assume CH. Take a well ordered set I of type ω₁ and all branches B = 2^I.
For each α in I the map pα sends a branch to its restriction below α.
Inside the cube 2^B let F consist of the finite-support points. Let Fα
consist of the pullbacks along pα of the finite-support points on the
level 2^[0,α). Set Y = F ∪ ⋃α Fα.

Both F and each Fα are σ-compact, since finite-support points are the
union over n of the closed sets of points with support of size at most n,
and pullback is continuous. Given an open cover of Y, cover F by countably
many basic cylinders refining it. They mention only countably many branches.
Choose β beyond a separating coordinate for every pair of those branches.
At every α ≥ β the mentioned branches have distinct restrictions, so
every point of Fα restricts on them to a finite-support point. Thus these
cylinders cover all such Fα. The remaining countably many levels have
countable subcovers. This proves Lindelöfness.

The union of levels is dense in the full cube by the same argument on
finitely many branches. Each level has size at most the continuum, hence
d(Y) ≤ 𝔠. For a countable dense subset the coordinate projections restricted
to that subset would be distinct, yielding 2^ℵ₁ ≤ 𝔠, contrary to CH.
Thus d(Y) = 𝔠. Density in the cube gives ccc. Also |Y| = |B| = 2^𝔠,
and the singleton supports form a discrete subspace of that size.
Applying the verified IndepTailApex operator gives exactly the desired
(c,d,w,L,χ,|X|) = (ℵ₀,𝔠,2^(2^𝔠),ℵ₀,2^(2^𝔠),2^𝔠)
under CH. In particular this handles the outstanding GCH candidate
(0,1,3,0,3,2) if verification succeeds. These inequalities need no GCH
above the continuum.

This note was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.

## Strengthening to a ZFC rank, proposed

Replace ω₁ by the least cardinal λ with κ < 2^λ, for any infinite κ.
Then λ ≤ κ. Let K have size κ and I have order type λ. Take
B = K × (I → Bool), and at every cut a ∈ I ∪ {∞} record the K-label as
well as the restriction to coordinates below a. Use all finite-support
pullbacks at every cut, including ∞.

For each a the union through a is Lindelöf by well-founded induction.
Cover the level at a by countably many cylinders as before. For each pair
of mentioned branches with the same label but distinct images at a choose
one coordinate i < a distinguishing them. The unions through each such i
have countable subcovers by induction. For any remaining level b ≤ a
the partitions on the mentioned branches agree at b and a, so each point
on level b can be matched there by a point on level a. This proves the claim
also at limits of arbitrary cofinality. Only the proper levels are needed
for density, since finitely many coordinates have a strict upper bound in I.
Every proper level has size ≤ κ by minimality of λ. Density is at least κ
since each point has nonzero coordinates in only finitely many K-labels,
and a dense family must meet each label. Thus d = κ, |Y| = 2^λ > κ.
The resulting rank with κ = 𝔠 has the required strict inequalities in
ZFC even when 2^λ < 2^𝔠. Under GCH the numerical values follow as before.

This addendum was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
