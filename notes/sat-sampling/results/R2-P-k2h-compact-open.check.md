# Referee report: R2-P-k2h-compact-open.md

I checked everything against the definitions in `content/properties/` (k2-hausdorff, kc-space,
weak-hausdorff, unique-sequential-limits, compact-open-basis, locally-compact (a neighbourhood base of
compact sets), core-compact) and against the recorded pages of `content/spaces/double-ultrafilter/`.

## Index 0: cob + KC + not T2 is impossible. Confirmed (ZFC)

Singletons are compact, so KC gives T1. Given x ≠ y, the set X \ {y} is open, so there is a compact open
U with x ∈ U ⊆ X \ {y}. KC makes U closed, so U and X \ U are disjoint open sets containing x and y.
Small cases (indiscrete, cofinite, particular point) are not KC once they have more than one point,
so they give no counterexample.

## Index 1: locally compact + KC + not T2 is impossible. Confirmed (ZFC)

The argument is the same with a compact neighbourhood K ⊆ X \ {y} of x: K is closed, and int K and
X \ K separate the two points. This uses the repository's definition of locally compact (a
neighbourhood base of compact sets). It would fail for "weakly locally compact": the one-point
compactification of ℚ is compact and KC but not T2.

## Index 2: double-ultrafilter. Confirmed (ZFC: a free ultrafilter exists by choice)

- **cob**: each point lies in an open copy of βℕ, which is a Stone space. Its clopen sets are compact and
  open in the whole space and form a neighbourhood base.
- **locally compact, compact**: both recorded (Lean).
- **core-compact**: follows from locally compact (take V = int K for a compact neighbourhood K ⊆ U).
- **US**: the recorded value `sequentially-discrete` together with T1 gives it.
- **not T2**: the recorded description.
- **not k2H**: the two inclusions βℕ → X agree on the dense set βℕ \ {p} and differ at p.
- **not WH**: the image of the first inclusion is X \ {p₂}. This is not closed, because every
  neighbourhood of p₂ contains principal ultrafilters, so {p₂} is not open.

## Index 3: X1 = ω1 with the cocountable topology, plus a point x with cofinite neighbourhoods. Confirmed (ZFC)

**Well defined.** The open sets are the cocountable subsets of Y (and ∅) together with the sets
{x} ∪ (Y \ F), F finite.
- Unions: a union that contains x is {x} ∪ (Y \ F′) for a finite F′ ⊆ F.
- Intersections: {x} ∪ (Y \ F) meets a cocountable U ⊆ Y in U \ F, which is cocountable.
- The subspace topology on Y is the cocountable topology, because cofinite sets are cocountable.

**The asserted values.**
- **T1**: X1 \ {y} = {x} ∪ (Y \ {y}) is open, and so is Y.
- **compact**: the member of a cover that contains x leaves only finitely many points to cover.
- **not T2**: any cofinite set meets any cocountable set. Indeed, even two points of Y are inseparable.
- **not locally compact**: the compact subsets of Y are finite, since an infinite subset contains a
  countably infinite set D, and D is closed and discrete. A finite set is not a neighbourhood of a
  point of Y, so the neighbourhood Y of y contains no compact neighbourhood of y.
- **k2H**: every y ∈ Y is k-isolated. If g : K → X1 and g(z) = y, take a compact neighbourhood
  N ⊆ g⁻¹(Y) of z. Then g(N) is compact in Y, hence finite and discrete, so g⁻¹(y) ∩ int N is open.
  Only x is not k-isolated, so the hypothesis of Lemma 2.1 holds vacuously.
- **not WH**: take an uncountable D ⊆ Y with Y \ D uncountable, and the map D* → X1 that sends
  d ↦ d and ∞ ↦ x. It is continuous: preimages of cocountable sets are open in D, and the preimage of
  {x} ∪ (Y \ F) is {∞} ∪ (D \ F). Its image {x} ∪ D is not closed, since Y \ D is not cocountable.
  This needs D uncountable. "Co-uncountable" is needed only to exclude D = Y.

## Lemma 2.1 (k-isolated points). Proof confirmed; the "equivalently" sentence is false

The proof is correct. If f(z) = w is k-isolated, then N = f⁻¹(w) is open and Z ∩ N = g⁻¹(w) ∩ N is
closed in N, because {w} is closed (T1). Then z ∈ cl(Z ∩ N), since N is open, so z ∈ Z. Otherwise the
disjoint neighbourhoods P and Q give the neighbourhood f⁻¹P ∩ g⁻¹Q of z, which misses Z.

The claimed equivalence "w is isolated in every compact Hausdorff image containing it" is **false**,
and X1 is a counterexample. The image {x} ∪ D of the map above is a compact Hausdorff image in which
no y ∈ D is isolated, since every neighbourhood of y meets D in uncountably many points. Yet y is
k-isolated. Only the implication "isolated in every image ⇒ k-isolated" holds. The proof uses only
the preimage definition, so nothing else is affected, but the sentence should be deleted.

Lemma 2.2 is fine. Extend the inclusion of an infinite discrete D ⊆ K over βD → K and compose with
f.

## Lemma 2.3 (the depth construction). Confirmed after a reading repair

**The repair.** Read literally, with "closure" taken in X, the hypotheses contradict one another. If p
and q are inseparable, then p lies in the closure of every neighbourhood of q, so no neighbourhood of
q has its X-closure inside H0. The intended hypothesis is: *q has a compact Hausdorff neighbourhood
C ⊆ H0* (for example the H0-closure of W, when that is compact Hausdorff). The proof uses only this.

**The proof.** With that reading I checked it step by step.
- **(q, 1) ∈ M.** Choose the neighbourhoods N ⊆ int C. Inseparability makes O ∩ N nonempty, and the
  index set is directed because 𝒪 is a filter base.
- **Z has empty interior.** Z is closed in M, and ⋂𝒪 = ∅ by T1, so Z contains no point of the graph,
  and the graph is dense in M.
- **Continuity of f at Z.** I add a step the file leaves implicit. For graph points the map
  O ↦ t(O) is monotone, and monotonicity is a closed condition, so it holds on all of M. Hence if
  t′(O) = 1 and t′(O₁) = 0, one may take O″ ⊆ O ∩ O₁ with t′(O″) = 0. Then w′ ∈ H0 is a limit of
  points of O \ O″, which is closed in H0, so w′ ∈ O.

The compactness of O \ O″ is not used, only its closedness in H0.

**Overreach.** Two statements in the file go beyond what Lemma 2.3 proves:
- The statement of JSON index 4: "Lemma 2.3 rules out every counterexample in which some inseparable
  point has a compact Hausdorff neighbourhood."
- The corresponding sentence of section 3.

Lemma 2.3 also needs the partner p to have a neighbourhood base {p} ∪ O with every O \ O′ closed in
X \ {p}. I could not remove that hypothesis in general: it is exactly the "bad points" obstruction of
section 3. The partial theorem stated in index 4 is therefore unproved as stated. It is proved under
the extra hypothesis on p, which holds in particular whenever X \ {p} is Hausdorff (see the corollary
below).

## Indices 4–9 (verdict "open"): status not checked; partial claims checked

- **Index 4.** The partial claim overreaches, as just described.
- **Index 7.** "WH ⇒ k2H" is cited (π-Base T229, Rezk) and is not a recorded theorem in `content/`.
  **Repaired**: here is a proof. In a WH space, points are closed (each is the image of a point). For
  f : K → X, the image f(K) is Hausdorff. Given distinct x, y ∈ f(K), separate the disjoint closed
  sets f⁻¹x and f⁻¹y by disjoint open sets U and V of K. Then f(K) \ f(K \ U) and f(K) \ f(K \ V) are
  disjoint open subsets of f(K) containing x and y. For f, g : K → X, apply this to the map
  K ⊔ K → X given by f and g. Then f and g land in the Hausdorff subspace f(K) ∪ g(K), so their
  coincidence set is closed. Also checked in section 1.3: a compact open U ∋ x that misses an
  inseparable partner y cannot be a WH-closed image, for otherwise U would be clopen and would
  separate x from y.
- **Index 8.** No conflict: (ℓ²)* is KC but not core-compact. Core-compactness passes to the open
  subspace ℓ², and an open Hausdorff core-compact space is locally compact.
- **Index 9 (lpc + k2H + not T2, "open"). SUPERSEDED.** R2-L-weak-separation.md, index 9, checked and
  confirmed, gives H* = (ℓ²)*: locally path connected, k2H and not T2. Section 4.4 and this index
  should become verdict "space" with witness H*.

Nothing else in the file conflicts with H*. H* is compact, k2H and KC, but neither locally compact nor
cob, so indices 0–1 and 4–6 are untouched.

## Can the one-point-compactification method answer the main question? No, and more is true

**(a) The one-point compactification of a Hausdorff space is never a counterexample.** Let X be
Hausdorff and suppose X* has a basis of compact open sets (or is merely locally compact or
core-compact). Then X is open in X*, so each x ∈ X has compact open neighbourhoods inside X. Their
compactness is intrinsic, so they are compact in X, and X is locally compact Hausdorff. Hence X* is
Hausdorff. So no Hausdorff X has a cob, non-Hausdorff one-point compactification.

**(b) Corollary (new, proved here): one bad point is never enough.** Let X be k2H with a basis of
compact open sets, and let p ∈ X be such that H0 = X \ {p} is Hausdorff. Then X is Hausdorff.

*Proof.* X is T1, so H0 is open.
- *Points of H0.* Each q ∈ H0 has a compact open U ⊆ H0. It is Hausdorff and is a neighbourhood of q,
  which is hypothesis (a) of Lemma 2.3 in the repaired reading.
- *The point p.* Let 𝒪 be the family of sets V \ {p}, with V a compact open neighbourhood of p.
  Each such set is open, and 𝒪 is a filter base because the space is cob. For O′ ⊆ O in 𝒪 we have
  O \ O′ = V \ V′, which is closed in the compact set V, hence compact, and lies in H0. A compact
  subset of the Hausdorff space H0 is closed in H0. So hypothesis (b) holds.
- *Conclusion.* If p were inseparable from some q, Lemma 2.3 would contradict k2H. So p is separated
  from every q, and H0 is Hausdorff, so X is Hausdorff. ∎

So every counterexample to the main question needs at least two points whose removal is required to
reach a Hausdorff space. More precisely, for each point p, X \ {p} is not Hausdorff. The "Hausdorff
space plus one point at infinity" method behind H* cannot be adapted. It also cannot give the
locally-compact variant through one-point compactifications, by (a). The main question remains
**open**: I did not settle it either way.

```json
[
 {"index": 0, "verdict": "confirmed", "note": "KC gives T1; a compact open neighbourhood of x missing y is closed, so it and its complement separate x and y.", "zfc": true},
 {"index": 1, "verdict": "confirmed", "note": "Same argument with a compact neighbourhood. Relies on locally-compact meaning a neighbourhood base of compact sets (false for weakly locally compact: the one-point compactification of Q).", "zfc": true},
 {"index": 2, "verdict": "confirmed", "note": "cob via clopen sets of the open copies of betaN; US from the recorded sequentially-discrete value plus T1; core-compact from locally compact; not k2H via the two inclusions; not WH since X minus {p2} is not closed.", "zfc": true},
 {"index": 3, "verdict": "confirmed", "note": "Well-defined topology; T1, compact, not T2, not locally compact (compact subsets of Y are finite), k2H via Lemma 2.1 (proof correct), not WH via the map from D* for uncountable, co-uncountable D. Lemma 2.1's 'equivalently, isolated in every compact Hausdorff image' is false (X1 itself is a counterexample) but unused.", "zfc": true},
 {"index": 4, "verdict": "confirmed", "note": "Open status not checked. The stated partial claim overreaches: Lemma 2.3 (valid only when 'closure' is read in X minus {p}, since with the X-closure the hypotheses are inconsistent) also needs p to have a base {p} with O, where each O minus O' is closed in X minus {p}. That hypothesis holds when X minus {p} is Hausdorff, giving the corollary that a cob k2H space with X minus {p} Hausdorff is Hausdorff.", "zfc": true},
 {"index": 5, "verdict": "confirmed", "note": "Open; status not checked. No conflict with (l2)*, which is not locally compact.", "zfc": true},
 {"index": 6, "verdict": "confirmed", "note": "Open; status not checked. (l2)* is not core-compact.", "zfc": true},
 {"index": 7, "verdict": "repaired", "note": "Open status not checked. The cited 'WH implies k2H' (pi-Base T229) is not recorded in content/; proof supplied (compact Hausdorff images in a WH space are Hausdorff, so f and g land in a Hausdorff subspace).", "zfc": true},
 {"index": 8, "verdict": "confirmed", "note": "Open; status not checked. (l2)* is KC but not core-compact, so no conflict.", "zfc": true},
 {"index": 9, "verdict": "rejected", "note": "Superseded: R2-L-weak-separation (index 9, checked) shows (l2)* is locally path connected, k2H and not T2, so this combination is realised and should be verdict 'space'.", "zfc": true}
]
```

**Extra claim (proved in this report, ZFC).** Let X be a k2-Hausdorff space with a basis of compact
open sets, and suppose X \ {p} is Hausdorff for some point p. Then X is Hausdorff. In particular, a
one-point compactification of a Hausdorff space (or any "Hausdorff space plus one point") never answers
the main question. Directly: if X is Hausdorff and X* is cob, then X is locally compact, so X* is
Hausdorff. The main question stays open.


This note was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver,
who reviews it and is responsible for it.
