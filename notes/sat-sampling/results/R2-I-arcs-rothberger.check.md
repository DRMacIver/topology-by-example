# Referee report: R2-I-arcs-rothberger.md

Definitions checked against `content/properties/` (embedded-arc-connected, arc-connected, rothberger,
strategically-rothberger, weak-hausdorff, and the pages of every other property in the ledger). No
property here carries a separation axiom; the file uses the definitions on the pages.

## General lemmas

**Lemma E1 (embedded arcs give T₁).** Correct. For an ordered pair x ≠ y the Hausdorff arc gives a
relatively open set containing x and missing y, which is the trace of an open set of X.

**Lemma E2 (absorption topologies).** τ is a topology. A union that contains z, or meets D, does so
through one member, and that member already satisfies the condition. Finite intersections: finite
unions of finite sets are finite. The arc lemma is correct, with one small correction. In each case the
file says U ∩ C = C ∖ K, but U also removes D ∪ {z} (or part of it), so in general only
U ∩ C ⊆ C ∖ K = B_C(c, ε) holds. That inclusion is all the argument needs: it shows that every
Euclidean-open subset of C is a union of traces of τ-open sets, and τ ⊆ the E-topology gives the reverse
inclusion. C ∩ D is finite because a compact set meets a closed discrete set in finitely many points.
The remarks after the lemma are correct: points outside D ∪ {z} keep their E-neighbourhood base, and τ
induces the cofinite topology on D.

## Claim 0: arc connected + Rothberger + weak Hausdorff ⇒ at most one point. Confirmed (ZFC)

Let γ be an injective path. For closed F ⊆ [0,1], γ|F is a continuous map from a compact Hausdorff
space, so γ(F) is closed by the page's definition of weak Hausdorff. So γ is a closed continuous
injection, hence an embedding onto a closed set A ≅ [0,1].

A closed subspace of a Rothberger space is Rothberger. Extend each relatively open member of the n-th
cover of A to an open set of X and add X ∖ A. When the selection in X picks X ∖ A, pick any member of
the cover of A instead (covers are nonempty). The other selections cover A.

[0,1] is not Rothberger. Take as the n-th cover the relatively open intervals of length 2⁻ⁿ⁻², for
n ≥ 0. Any selection has total length at most 1/2.

I tried to break it with finite, indiscrete, cofinite and particular-point spaces. None of them is both
arc connected and nondegenerate unless it has at least 𝔠 points. The cofinite topology on a set of size
𝔠 is arc connected (any injection is continuous) but not weak Hausdorff. So nothing breaks the claim.

## Claim 1: embedded-arc-connected ⇒ T₁. Confirmed (ZFC)

This is Lemma E1.

## Claim 2: the space A_∞. Confirmed with repairs (ZFC)

**Topology.** U is open iff it is weakly open and, for every n ≥ 1, z_n ∈ U implies that Δⁿ⁻¹ ∖ U is
finite. This is a topology, by the same argument as in Lemma E2. Z is closed in τ: its complement is
weakly open and contains no vertex.

**Embedded arcs.** The proof is correct (again with ⊆ in place of =).
- If c ∉ Z, take U = X ∖ (K ∪ Z).
- If c = z_n, take U = X ∖ (K ∪ (Z ∖ {z_n})). This set is weakly open, because Z ∖ {z_n} is closed
  discrete and K is compact in a Δᴺ, hence weakly closed. Then Δⁿ⁻¹ ∖ U ⊆ (C ∩ Δⁿ⁻¹) ∪ {z₀, …, z_{n−1}},
  which is finite.

The arc C = [x, z_{N+1}] ∪ [z_{N+1}, y] is checked as follows.
- Its two segments meet only at the apex. Compare the z_{N+1}-coordinates: s = t, and then
  (1−s)x = (1−s)y.
- C ∩ Δᴺ = {x, y}.
- Vertices z_m with m > N+1 are not in Δᴺ⁺¹. If x = z_m with m ≤ N, then C ∩ Δᵐ⁻¹ ⊆ {y}: a point of the
  edge [z_m, z_{N+1}] would need both of its nonzero coordinates to vanish.

So A_∞ is connected by embedded arcs, and hence arc connected, path connected and connected.

**Strategically Rothberger.** The strategy is correct.
- On turn 2k, pick a member containing z_{k+1}. It contains Δᵏ ∖ F_k with F_k finite.
- On odd turns, cover the points of F₀, F₁, … in lexicographic order, each by a member of the current
  cover that contains it. Every point has finitely many predecessors in this order, and F_k is known
  after turn 2k, so every point is covered on some odd turn.
- A point x lies in Δᵏ for all large k. If x is not in the even-turn choice for such a k, then
  x ∈ F_k.

This gives Rothberger, Menger and Lindelöf.

**Values checked:**
- **T₁:** from Lemma E1.
- **Not T₂:** for n ≥ 2, z_n and any y ∈ Δⁿ⁻¹. A τ-neighbourhood of y meets Δⁿ⁻¹ in a nonempty
  Euclidean-open set, which is infinite. For n = 1 the condition is vacuous, so use n ≥ 2.
- **Not R₁:** T₁ + R₁ ⇒ T₂.
- **Not regular:** regular + T₁ ⇒ T₂.
- **Not locally Hausdorff:** inside any neighbourhood of z_n, n ≥ 2.
- **Not first countable at z_n:** the diagonal argument is correct. V = X ∖ ({y} ∪ (Z ∖ {z_n})) is
  τ-open, because Δⁿ⁻¹ ∖ V ⊆ {y, z₀, …, z_{n−1}}.
- **Not KC, not weak Hausdorff, not CGWH:** correct. The inclusion of Euclidean Δⁿ⁻¹ is continuous,
  because τ is coarser, and its image has z_n in its closure. Repair to a parenthetical:
  "Δⁿ⁻¹ … is a compact Hausdorff subspace" is false for n ≥ 3. The τ-subspace topology on Δ² is not
  Hausdorff, since z₂ absorbs Δ¹. Use n = 2: Δ¹ is the edge [z₀, z₁], and the condition at z₁ is
  vacuous there, so its subspace topology is Euclidean. Or simply use the continuous map from Euclidean
  Δⁿ⁻¹, which is all that weak Hausdorff and KC need. The conclusions are unaffected.
- **Not extremally disconnected: the proof as written is wrong.** "a small open Euclidean ball …
  in the interior of Δ²" is not weakly open: a subset of Δ² has empty interior in Δ³, so U ∉ τ.

  *Repair.* Let tᵢ be the barycentric coordinates, which are weakly continuous. Let
  U = {t₀ > 1/4, t₁ > 1/4, t₂ > 1/4}.
  - U is weakly open and contains no vertex, so U ∈ τ, and U ∩ Δ² is an infinite open triangle.
  - cl_weak U ⊆ {t₀, t₁, t₂ ≥ 1/4}, which contains no vertex. So
    cl_τ U ⊆ {t₀, t₁, t₂ ≥ 1/4} ∪ Z.
  - z₃ ∈ cl_τ U, because every τ-neighbourhood of z₃ contains all but finitely many points of Δ².
  - If cl_τ U were open, it would contain all but finitely many points of Δ². But it misses the
    infinitely many non-vertex points of the edge t₂ = 0.

  So A_∞ is not extremally disconnected.
- **Does not embed in a W-group:** correct. A topological group is regular with no T₀ assumption, by
  the standard argument. Regularity is hereditary, and T₁ + regular ⇒ T₂.
- **Has a nontrivial convergent sequence; nondegenerate; at least three points; not finite;
  cardinality 𝔠:** correct.
- **Separable:** correct. Rational points are weakly dense, and τ is coarser.
- **σ-compact and hemicompact:** correct. Δⁿ is compact. Given a compact K not inside any Δⁿ, the
  τ-open cover by X ∖ (S ∪ Z), U_i and W_z has no finite subcover: each contains at most one vertex
  z_m, and Δᵐ⁻¹ ∩ (S ∪ Z) is finite. Each x_i lies only in U_i.
- **Not compact:** correct. For example take N_n = {t₀ + … + t_n > 1/2}, which is weakly open,
  contains Δⁿ and misses every z_m with m > n. The sets N_n ∖ (Z ∖ {z_n}) are τ-open and cover X, and
  any finitely many of them miss z_m for large m.

All 27 JSON literals are verified. Repairs: the extremally disconnected argument, and the n ≥ 3
parenthetical.

## Claims 3–7: arc connected + locally countable. Confirmed (ZFC)

If O is a countable open neighbourhood of x and y ≠ x, then for an injective path γ from x the set
γ([0, ε)) is an uncountable subset of O. So the space has at most one point. Such a space has a unique
path class: vacuously if empty, and via constant paths and constant homotopies if it has one point. Its
homeomorphism group is trivial, hence finite, countable and abelian. Each listed combination is
therefore impossible.

## Claim 8: the space X_ℓ (ℓ² with co-countable norm-open sets). Confirmed (ZFC)

**Topology.** A finite intersection of nonempty members is nonempty, since ℓ² is uncountable. Unions
are fine.

**Separation and arcs.**
- **T₁ and hyperconnected:** correct, so not T₂.
- **Not connected by embedded arcs:** an arc has 𝔠 points, and in the subspace topology any two
  nonempty traces meet, so it would not be Hausdorff.

**Strategically Rothberger.** Explicit strategy:
- Turn 0: pick a nonempty member. One exists, since the cover's union is ℓ². Let its countable
  complement be {c₁, c₂, …}, padded if finite.
- Turn k ≥ 1: pick a member containing c_k.

The chosen sets cover ℓ².

**Arc connected and locally arc connected.** The Fact is correct. Take w_s = midpoint + s·v, with v a
unit vector in the plane orthogonal to q − p. The polygonal paths p → w_s → q are injective. Distinct
values of s give paths that meet only in {p, q}: the two halves lie on opposite sides of the bisector,
and segments from p in different directions meet only at p. For small s the paths lie in the open
convex set W. Each point of the countable set C lies on at most one path, so some path misses C.

Every nonempty open set is ℓ² ∖ C with C countable, so it is arc connected, and the open sets
containing x form a base of arc connected sets.

**Compact sets.** A τ-compact K contains no countably infinite norm-closed discrete set, by the stated
cover. Hence every sequence in K has a subsequence converging in ℓ². Then K is totally bounded and
cl_E K is compact, hence nowhere dense in ℓ² (Riesz).

**Covering properties.**
- **Not σ-compact:** by Baire.
- **Not hemicompact, not k_{ω,1}, not σ-locally compact:** each of these implies σ-compact (see the
  pages).
- **Not weakly locally compact:** a compact neighbourhood contains a dense co-countable set, so its norm
  closure is the whole of ℓ², which is not compact.

All 14 literals are verified.

## Claim 9: the space X_q. Confirmed (ZFC)

**Topology.** It is a topology (take the minimum of the δ's), coarser than the Euclidean topology, and
T₁: remove a point y, choosing δ < y − p_n when needed.

The pairs [3⁻ⁿ, 2·3⁻ⁿ] are pairwise disjoint.

**Closures.** cl_τ S = cl_E S ∪ {m_n : S accumulates at p_n from the right}. The added m's
accumulate only at 0, and 0 is already in cl_E S when infinitely many are added, so this set is
closed.

**Semi-Hausdorff.** I checked all three cases, including y = p_n.
- J with x ∉ M ∪ {0}: cl_τ J adds at most one point outside cl_E J, which contributes no interior.
- (−η, η) with 2·3^{−N−1} < η < 3^{−N}: this set contains exactly the pairs with n > N, and
  p_N > η.
- At m_n: cl_τ U = [m_n − ε, m_n + ε] ∪ [p_n, p_n + δ], whose Euclidean interior is U.

τ-interiors lie inside Euclidean interiors, so each of these sets is regular open.

**Locally arc connected.** The listed neighbourhood bases are correct, and every τ-open W ∋ m_n
contains such a U. In U, the path from u ∈ (p_n, p_n + δ) runs down towards p_n on [0, ½), jumps to m_n
at ½, and then runs Euclidean to v. It is injective. It is τ-continuous at ½, because each
τ-neighbourhood of m_n contains some (p_n, p_n + δ′), and γ(t) → p_n⁺ as t → ½⁻.

**Arc connected.** Straight Euclidean paths are τ-continuous.

**Not connected by embedded arcs.** I checked every step.
- a = 0.9·3⁻ⁿ and b = 2.1·3⁻ⁿ isolate p_n and m_n from the other special points.
- L = [−1, m_n) and R = (m_n, 1] are τ-open, so m_n is an interior point of any arc from a to b. The
  "endpoint" case is vacuous.
- C₁ ⊆ L, and m_n ∈ cl_τ C₁. So C₁ accumulates at m_n from the left, or at p_n from the right.
- The splittings [−1, c) / (c, m_n) and [−1, c′) / (c′, m_n) are τ-open, since neither piece
  contains a point of M without its tail. They give [a, p_n] ⊆ C₁, and show that C₁ meets every
  (p_n, p_n + δ).
- So p_n and m_n are not separated inside A, a contradiction.

**Not locally connected by embedded arcs.** Every neighbourhood of 0 contains such an [a, b] for
large n. An embedded arc of a subspace is an embedded arc of X_q.

**Not T₂:** p_n and m_n cannot be separated.

All 7 literals are verified.

## Claims 10–12: Y_D(S¹), Y_D(G_∞), Y_{D,z}(S¹). Confirmed with one small repair (ZFC)

**Construction.**
- D = {(0, n) : n ≥ 2} is closed discrete and lies in the interior of H.
- B = [1, 2] × {0} is closed, and z = (3/2, 1).
- D, B and {z} are pairwise disjoint, so Lemma E2 applies.

**Embedded arcs.** All E-arcs avoiding z are embedded arcs. From z, take:
- the straight segment to b ∈ B, which meets B only at b;
- arcs in H ∖ B, which is arc connected, to the other points of H;
- the segment to the origin, which meets y = 0 only at (0, 0) ∉ B, followed by an arc in G.

Concatenations meet only at their junction point (G ∩ H = {g}). E is metric, so injective paths are
E-arcs.

**Retraction** (this is the key point for item (c)).
- The map r: Y → G that is the identity on G and the constant g on H is E-continuous.
- It is τ-continuous. If g ∉ V, then r⁻¹(V) = V ⊆ G, which misses D and z. If g ∈ V, then r⁻¹(V)
  contains H ⊇ B ∪ D, so both conditions hold.
- The subspace topology of G is its own. τ is coarser, and V ∖ (D ∪ {z}) is τ-open with the same
  trace on G.

So the inclusion i: G → Y is continuous and r ∘ i = id_G, in the topology τ itself. Singular homology
and π₁ are functors on all spaces, so H_k(G) is a direct summand of H_k(Y), and π₁(G, g) is a retract
of π₁(Y, g).

**Homology and homotopy.**
- **S¹: not acyclic, not simply connected, no unique path class.** These follow from H₁ and π₁ of S¹
  (Y is nonempty).
- **S¹: not contractible.** If H is a contraction of Y, then r ∘ H ∘ (i × id) contracts S¹.
- **G_∞: not finitely generated homology, not acyclic.** G_∞ is a locally finite graph homotopy
  equivalent to a countable wedge of circles, so H₁(G_∞) is free of infinite rank. A direct summand of
  a finitely generated abelian group is finitely generated.

**Hausdorff-type failures.** These come from τ|D being the cofinite topology on an infinite set.
- **Not T₂, not R₁ (Y is T₁ by E1), not locally Hausdorff, not k₁-Hausdorff:** D is compact and not
  Hausdorff.
- **Not KC:** D ∖ {d₁} is compact but not closed.
- **Not sober:** D is closed (in Y_{D,z} as well, since B ∩ D = ∅), irreducible, and has no generic
  point.
- **Not weak Hausdorff, not CGWH: repair.** The justification "an open set missing d₁ misses D" is
  false: E ∖ {d₁} is τ-open and contains D ∖ {d₁}. Continuity of f still holds. The preimage of an open
  set containing d₁ contains 0 and all but finitely many 1/k, because f is injective on the sequence and
  the set is cofinite on D. Any subset of K not containing 0 is open in K. The image D ∖ {d₂} has d₂ in
  its closure.
- **Not k₂-Hausdorff:** the same reasoning applies to f and g (both injective into D). The coincidence
  set {1/k} is not closed.

**First countability.**
- **Not first countable at d₁:** the diagonal argument is correct, after shrinking the radii so that
  ρ ≤ 1/4. Points of D are 1 apart, and the radius-1/2 balls miss z.
- **Points of G ∖ {g} are first countable**, so Y is not homogeneous, hence not bihomogeneous.

**Semiregular (Y_D).**
- Closed sets are the E-closed F with D ⊆ F or F ∩ D finite.
- Case x ∉ D: correct.
- Case x ∈ D: the disjoint closed balls form a locally finite family, so their union is E-closed.
  cl_τ V = cl_E V ∪ (D ∖ W), and D ∖ W is a finite set of interior points of H lying outside the
  closed set cl_E V. So it adds no E-interior, and int_τ cl_τ V ⊆ int_E cl_E V ⊆ W.

**Y_{D,z}.**
- **Not G_δ at z:** countably many neighbourhoods of z all contain B minus a countable set.
- **Not first countable:** T₁ + first countable ⇒ G_δ points.
- **No G_δ-diagonal:** a G_δ-diagonal gives G_δ points, by taking sections.
- B is Euclidean in τ and has z in its closure.

All literals of claims 10, 11 and 12 are verified.

## Claim 13 (embedded arcs + closed retracts + not T₂): open. The partial lemma is confirmed

If r: X → A is a retraction and p ∈ cl A ∖ A, then disjoint neighbourhoods U ∋ p and V ∋ r(p) are
impossible: U ∩ r⁻¹(V) meets A at some a = r(a) ∈ U ∩ V. Correct.

I spot-checked the whisker example in Y_D. The fold retraction is τ-continuous: preimages of open sets
meet D cofinitely or not at all. Its image is not closed. So that remark is also right.

## Claim 14 (Rothberger + not strategically Rothberger): open. The partial statements are confirmed

- **Theorem G** (ROUND1.md, line 24: strategically Rothberger + G_δ points ⇒ countable) is usable as
  established.
- **special-luzin-set** is recorded as Rothberger under CH (`content/spaces/special-luzin-set/rothberger.md`).
- **Sets of reals of size < cov(M) are Rothberger.** The proof is correct once the covers are made
  countable (sets of reals are hereditarily Lindelöf), so that selections range over the Baire space
  ℕ^ℕ. For each x, the selections covering x infinitely often form a dense G_δ, and fewer than cov(M)
  meagre sets do not cover ℕ^ℕ.
- The Moore L-space remark is flagged in the file as resting on a citation. It is not used.

```json
[
  {"index": 0, "verdict": "confirmed", "note": "Injective path is a closed embedding by weak Hausdorff; closed subspaces of Rothberger spaces are Rothberger; [0,1] is not (lengths 2^-n-2).", "zfc": true},
  {"index": 1, "verdict": "confirmed", "note": "Lemma E1: the Hausdorff arc separates the ordered pair.", "zfc": true},
  {"index": 2, "verdict": "repaired", "note": "A_infinity: topology, embedded arcs, strategy and all values check. The extremally-disconnected proof used a ball in Delta^2, which is not weakly open; repaired with U={t0,t1,t2>1/4}. 'Delta^{n-1} is a compact Hausdorff subspace' is false for n>=3; use n=2 or the map from Euclidean Delta^{n-1}. Lemma E2's 'U∩C = C\\K' should be '⊆'.", "zfc": true},
  {"index": 3, "verdict": "confirmed", "note": "The image of [0,ε) under an injective path is an uncountable subset of a countable neighbourhood.", "zfc": true},
  {"index": 4, "verdict": "confirmed", "note": "At most one point implies a unique path class.", "zfc": true},
  {"index": 5, "verdict": "confirmed", "note": "Trivial homeomorphism group.", "zfc": true},
  {"index": 6, "verdict": "confirmed", "note": "Trivial homeomorphism group.", "zfc": true},
  {"index": 7, "verdict": "confirmed", "note": "Trivial homeomorphism group.", "zfc": true},
  {"index": 8, "verdict": "confirmed", "note": "X_l: co-countable norm-open topology; explicit strategy; polygonal arcs avoid countable sets; compact sets have norm-compact closure, so Baire gives not sigma-compact.", "zfc": true},
  {"index": 9, "verdict": "confirmed", "note": "X_q: regular-open sets checked in all cases; the injective path through m_n is tau-continuous; the no-embedded-arc argument via L, R and splittings is correct.", "zfc": true},
  {"index": 10, "verdict": "repaired", "note": "Y_D(S^1): the retraction r is tau-continuous and G carries its own topology, so H_1 and pi_1 of S^1 are retracts. Semiregularity checks. Repair: in the weak-Hausdorff map, 'an open set missing d1 misses D' is false, but continuity holds because subsets not containing 0 are open in K.", "zfc": true},
  {"index": 11, "verdict": "repaired", "note": "Y_D(G_infinity): H_1(G_infinity) free of infinite rank is a summand of H_1(Y). Same small repair as index 10.", "zfc": true},
  {"index": 12, "verdict": "repaired", "note": "Y_{D,z}(S^1): retraction still continuous (preimages containing g contain H ⊇ B ∪ D); z is not G_delta, hence no G_delta diagonal. Same small repair as index 10.", "zfc": true},
  {"index": 13, "verdict": "confirmed", "note": "Open; the partial lemma (p in cl A \\ A is inseparable from r(p)) is correct.", "zfc": true},
  {"index": 14, "verdict": "confirmed", "note": "Open; partial results (Theorem G, CH special Luzin set, sets of size < cov(M) are Rothberger) are correct; the consistency side needs CH or aleph_1 < cov(M).", "zfc": false}
]
```


This note was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver,
who reviews it and is responsible for it.
