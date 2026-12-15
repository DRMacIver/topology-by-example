# Referee check: G-lpc-gdelta.md

I checked every proof against the definitions in `content/properties/<id>.md`. The recorded space values
came from `python -m topology_by_example.remaining <space>` (every value used below is `[lean]` unless it
says otherwise). I tried each theorem stated without separation axioms on indiscrete and finite spaces.

## Recorded values used (all confirmed)

- niemytzki-plane: pseudocompact F (asserted), normal F, collectionwise-normal F, completely-normal F,
  pseudonormal F (asserted), homogeneous F, open-orbits F, sigma-locally-finite-base F,
  sigma-locally-finite-k-network F (asserted), first-countable T, Fréchet T, sequential T, T2 T.
- arens-fort-space: pseudocompact F, first-countable F, Fréchet F, sequential F (asserted), radial F,
  w-space F, weakly-first-countable F, well-based F.
- stone-cech-naturals: compact T, sequentially-compact F, first-countable F, Fréchet F, sequential F,
  radial F, w-space F, countable-tightness F.
- knaster-kuratowski-fan: metrizable T, Lindelöf T, completely regular T, connected T, T1 T, WLC F, LRC F;
  strongly-paracompact and ultraparacompact are unknown (π-Base predicts T and F respectively).
- sorgenfrey-line: GO-space T, separable T, G_δ-diagonal T, no isolated point; linearly-orderable unknown
  (π-Base: F).
- circle: compact T, T2 T, connected T, k3 T; go-space unknown (π-Base: F); linearly-orderable F;
  ultraparacompact unknown.

## Claim 0: I2 × Niemytzki. Confirmed with repair

- LPC: the proof is correct. For (i,y) ∈ A, every neighbourhood of (1−i,y) contains (i,y).
- Pseudocompact F, normal F, CWN F, pseudonormal F: correct. Closed sets of P are exactly I2×F;
  discreteness and countability correspond; disjoint open sets I2×W, I2×W' give disjoint W, W'.
- Completely normal F, σ-LF base F, σ-LF k-network F: correct. All three are hereditary (traces of
  locally finite families are locally finite; traces of a k-network form a k-network of a subspace).
  Y ≅ {0}×Y.
- Homogeneous F, open orbits F. There is a gap in the general lemma. Indistinguishability classes in P
  are I2×(class in Y), and these are the fibres only when Y is T0. As stated "for every space Y", the
  step "classes are the fibres I2×{y}" is false for non-T0 Y. **Repair:** state the transfer for T0 Y
  (it is still true in general, through the T0 quotient and the doubled class cardinalities, but that is
  not proved). The Niemytzki plane is T2, so the claim stands. ĥ is continuous as π∘h∘s, with
  s(y) = (0,y).
- First countable T, Fréchet T, sequential T: the file gives no argument. **Repair:** {I2×B_n} is a
  countable neighbourhood base at (i,y) when {B_n} is one at y. Fréchet and sequential follow.

## Claim 1: I2 × Arens–Fort. Confirmed with repair

- LPC and pseudocompact F: as in claim 0.
- First countable, Fréchet, radial, W and well-based (all F) are hereditary, and the heredity arguments
  are right. A W-strategy restricts by playing U_n ∩ Z, and the traces of a well-ordered base form a
  well-ordered base, since the definition allows non-strict inclusion. Weakly first countable F: the
  direct argument with V_n(y) = π(V_n(0,y)) ∪ π(V_n(1,y)) is correct in both directions.
- **Sequential F appears in the JSON but is never proved.** {0}×Y is dense in P, not closed, so
  closed-heredity does not apply. **Repair:** if B ⊆ Y is sequentially closed and not closed, then I2×B
  is sequentially closed in P, because (i_k,y_k) → (i,y) iff y_k → y. I2×B is not closed, so P is not
  sequential.

## Claim 2: I2 × βℕ. Confirmed with repair

Compactness and failure of T1 are correct. The proof that P is not sequentially compact uses "(0,n) has no
convergent subsequence", which depends on the unproved fact that (n) has no convergent subsequence in βℕ.
The recorded value only says βℕ is not sequentially compact. **Repair:** take any sequence (y_k) in βℕ
with no convergent subsequence (one exists, since βℕ is recorded not sequentially compact). Then
(0,y_k) has none either. The alternative βℕ ⊕ I2 is also correct.

## Claim 3: G_δ-diagonal + T2 + not strongly KC is impossible. Confirmed

Chaber's theorem is proved in full in the file, and I checked it line by line.

- The Zorn step is valid: a finite subfamily of a union of a chain lies in one member.
- The countable-subcover contradiction in (a) is valid, and so is the cluster-point argument in (b). It
  uses the sequence form of countable compactness from the property page, and closed subsets inherit it.
- No separation axiom is used.

The corollary is correct: the subspace C has Δ_C = Δ_X ∩ C², so a countably compact C is compact, hence
closed in a Hausdorff X. The Vural citation is only attribution, since the proof is in the file. The
side claims are not in the JSON, but I spot-checked them: a G_δ-diagonal gives T1, and each of the ten
thirds gives T2 together with T1. This includes the k_{ω,3} extension argument and the
weakly-infinite-dimensional case, which uses the pair ({x},{y}). All are correct. Test cases: an
indiscrete space with at least 2 points has no G_δ-diagonal, and finite spaces are compact.

## Claim 4: G_δ-diagonal + k2 + not sequential is impossible. Confirmed

The pseudometric construction is correct. If d_n(s,t) < 1, every |φ_i(s) − φ_i(t)| < 1/2, so (s,t) ∈ E_n.
d(a,b) = 0 forces f(a) = f(b). The quotient q onto compact metric K_d is closed, hence a quotient map,
and g is continuous. Sequentially closed sets pull back to closed sets, so X is sequential. Sequential
implies countable tightness, and that argument is right too. k3 ⇒ k2 holds: inclusions of compact
Hausdorff subspaces are among the test maps, so the k2 hypothesis implies the k3 hypothesis. CGWH ⇒ k2
holds by definition. Test case: the indiscrete pair is k2 but has no G_δ-diagonal, so there is no
conflict.

## Claim 5: βℕ × ℕ. Confirmed

- σ-compact plus WLC is the definition of σ-locally compact.
- Hemicompact: a compact set meets finitely many of the disjoint open slices.
- Not pseudocompact: the projection to ℕ is unbounded.
- Not LPC: {(0,n)} is infinite, closed and discrete.
- The six failures pass from the clopen slice βℕ×{0}. First countable, Fréchet, radial, W and countable
  tightness are hereditary. For sequential, a sequentially closed subset of a closed subspace is
  sequentially closed in Z.
- All βℕ values are recorded.

## Claim 6: countable spread + σ-LF network + not HS is impossible. Confirmed

The Δ-system recursion is correct. Choose the uncountable A so that it misses the root R. Each α_η lies
in at most one r_α, so the second exclusion removes countably many indices. As a result, α_η ∉ f(α_ξ)
for all η ≠ ξ, and the x_{α_ξ} form an uncountable discrete set. A countable network passes to subspaces
and gives a dense set. The Δ-system lemma (indexed version) is a standard ZFC lemma used without proof.
That is acceptable; it is not an open citation. No separation axiom is used.

## Claim 7: countable spread + locally countable + not HS is impossible. Confirmed with trivial repair

The left-separated recursion is correct. {y_β : β < α} is Z-closed because each y_γ with γ ≥ α lies
outside cl{y_β : β < γ}. Local countability passes to Z. **Minor repair:** choose
α_ξ > sup(⋃_{η<ξ} f(α_η) ∪ {α_η}). As written, α_ξ > sup ⋃ f(α_η) does not ensure α_ξ > α_η when some
f(α_η) is empty, and the next line uses α_η < α_ξ.

## Claim 8: ccc + hereditarily paracompact + not countable spread is impossible. Confirmed

The lemma is correct. Maximality makes ⋃𝒱 dense: a nonempty open G missing it would contain a smaller
open set that meets finitely many members of 𝒰. The theorem is also correct. Y = ⋃O_α is open, so it is
ccc and paracompact (paracompactness here carries no Hausdorff condition). Each V_α ∋ d_α lies inside
O_α, and the V_α are distinct. Only open subspaces are used.

## Claim 9: Knaster–Kuratowski fan. Confirmed

The Smirnov theorem is proved in the file and is correct. f = min(1, 2g) gives f = 1 on {g > 1/2} and
{f > 0} ⊆ U. ψ is continuous because it is locally a finite minimum. Every x has ψ(x) ∈ [j, j+1) with
j = ⌊ψ(x)⌋ ≥ 1 and some n ≤ j with f_n(x) > 0. L_j ∩ L_k = ∅ for |j − k| ≥ 2, so the refinement is
star-finite. No T1 is needed.

Theorem 2 is correct: the members of a disjoint open cover are clopen. Use the cover {X∖{a}, X∖{b}}.

The fan is recorded metrizable (hence completely regular), Lindelöf, connected, T1, not WLC and not LRC.
So strongly paracompact T and ultraparacompact F follow, and they agree with π-Base. The "about 20 other
spaces" and the circle remark are not in the JSON and were not checked one by one. Each of them needs
connected + T1 + at least 2 points + Lindelöf + completely regular, and nothing more.

## Claim 10: Sorgenfrey line, not linearly orderable. Confirmed

The theorem is correct.

- The convex refinement of G_n is possible because convex open sets form a base in a LOTS.
- In a jump (a,x), the point a is neither the minimum nor a non-left-limit, since otherwise it would be
  isolated.
- C ⊆ (←, a] holds by convexity, and d < a exists.
- Two jumps with the same (n,d) give a, x ∈ [d, a'] ⊆ C', a contradiction.
- Points that are not two-sided are countably many (min, max, jump endpoints).
- The intervals (d,e) with d, e ∈ D form a countable base on the two-sided points.

The hypotheses are topological (no isolated points, separable, G_δ-diagonal), so they hold for any
order that might induce the Sorgenfrey topology. The argument that no uncountable subspace of the
Sorgenfrey line is second countable (y ↦ B_y with min B_y = y) is correct. The G_δ-diagonal argument
through the finer square topology is correct, and the value is recorded anyway.

**Citation flag:** the Michael-line remark rests on Lutzer's theorem, which is not proved here. It is not
in the JSON.

## Claim 11: circle, not a GO-space. Confirmed

The ray lemma is correct with the page's definition (T1 + a convex neighbourhood base, where the
neighbourhoods need not be open). A convex neighbourhood of x < b inside X∖{b} lies in {< b}. A linear
order on at least 3 points has a middle point, so the space would have a cut point. S¹ minus a point is
connected. k3 holds because X is itself a compact Hausdorff subspace. The other values are recorded.

## Citation flags (summary)

- Chaber/Vural (G2) and Smirnov (G10): attribution only; full proofs are in the file.
- Δ-system lemma (G8): standard ZFC lemma, not proved.
- Niemytzki not pseudonormal via "the standard Baire-category argument" (G6): not proved, but the value
  is recorded (asserted, Lean).
- Lutzer's theorem (G11a, Michael line): unproved citation, not in the JSON.

```json
[
 {"index": 0, "verdict": "repaired", "note": "Homogeneity/open-orbits transfer assumes Y is T0 (classes = fibres); fine for Niemytzki. First countable/Frechet/sequential true not argued: I2xB_n is a countable base."},
 {"index": 1, "verdict": "repaired", "note": "sequential=false not proved ({0}xY is not closed); repair: I2xB is sequentially closed and not closed for B sequentially closed, not closed in Arens-Fort."},
 {"index": 2, "verdict": "repaired", "note": "Uses unproved 'no subsequence of (n) converges in betaN'; repair: lift any sequence of betaN with no convergent subsequence."},
 {"index": 3, "verdict": "confirmed", "note": "Chaber's theorem fully proved in the file without separation axioms; the corollary is correct."},
 {"index": 4, "verdict": "confirmed", "note": "The factorisation through a compact metric quotient is correct; k3=>k2 and cgwh=>k2 hold."},
 {"index": 5, "verdict": "confirmed", "note": "All values check; betaN values recorded; heredity to the clopen slice is valid."},
 {"index": 6, "verdict": "confirmed", "note": "Delta-system argument correct; the standard Delta-system lemma is used without proof."},
 {"index": 7, "verdict": "repaired", "note": "Choose alpha_xi > sup(union f(alpha_eta) and alpha_eta) so that alpha_eta < alpha_xi is guaranteed."},
 {"index": 8, "verdict": "confirmed", "note": "Lemma and theorem correct; only open subspaces are used."},
 {"index": 9, "verdict": "confirmed", "note": "Smirnov's proof verified; connected T1 with >=2 points gives not ultraparacompact; recorded values match."},
 {"index": 10, "verdict": "confirmed", "note": "Theorem on separable LOTS with G_delta-diagonal verified; Sorgenfrey has no uncountable second countable subspace."},
 {"index": 11, "verdict": "confirmed", "note": "In a GO-space the rays are open, so a middle point is a cut point; the circle has none; k3 since compact Hausdorff."}
]
```


This note was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver,
who reviews it and is responsible for it.
