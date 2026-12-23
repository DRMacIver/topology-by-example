/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CaptureTheta.RegularOpen
public import TopologyByExample.Forcing.CaptureTheta.FanTower

/-!
# Quotient link on regular-open completions via generic-tuple evaluation

We formalize the clean Boolean-algebraic reduction of `FullThetaTower.quotient`
on `roPoset P → roPoset Q` (for any `CompleteEmbedding i : P → Q`):

1. `IsRegular.inter`: the intersection of two regular subsets of `Q.P` is regular.
2. `ro_quotient_compat_iff_inter`: in `quotientPoset (roPoset P) (roPoset Q)
   (roProjGraph i) _ H`, two elements `A, B` are compatible iff `A ∩ B` belongs
   to `quotientCarrier`.
3. `quotient_of_ro_map`: packages any internal map
   `positives W X k → quotientCarrier` whose binary intersections stay in
   `quotientCarrier` only for positive intersections into the exact
   `FullThetaTower.quotient` conclusion.
4. `evalSet Q sat`: the regular-open truth value
   `roClose Q { q ∈ Q.P | ∀ G, IsGeneric Q G → q ∈ G → sat G }` of any generic
   property `sat`, with exact meet law `evalSet Q sat₁ ∩ evalSet Q sat₂ =
   evalSet Q (fun G ↦ sat₁ G ∧ sat₂ G)`.
5. `quotient_of_evalSet`: reduces `FullThetaTower.quotient` for any
   `CompleteEmbedding i : P → Q` directly to the two semantic facts:
   - positivity in `W` puts `evalSet Q (fun G ↦ sat A G)` into `quotientCarrier`;
   - non-positivity of `A ∩ B` prevents `evalSet Q (fun G ↦ sat A G ∧ sat B G)`
     from lying in `quotientCarrier`.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureTheta

open TransitiveModel CaptureVertices CaptureTraces CaptureStart

variable {M : CTM.{u}} {P Q : ForcingPoset M.carrier} {H : Set ZFSet.{u}}
  {X A B C : ZFSet.{u}} {k : ℕ}

/-- The intersection of two regular subsets of `Q.P` is regular. -/
theorem IsRegular.inter {A B : ZFSet.{u}} (hA : IsRegular Q A) (hB : IsRegular Q B) :
    IsRegular Q (A ∩ B) := by
  intro q hq hd
  refine ZFSet.mem_inter.mpr ⟨hA q hq fun q' hq' hle ↦ ?_, hB q hq fun q' hq' hle ↦ ?_⟩
  · obtain ⟨c, hc, hcomp⟩ := hd q' hq' hle
    exact ⟨c, (ZFSet.mem_inter.mp hc).1, hcomp⟩
  · obtain ⟨c, hc, hcomp⟩ := hd q' hq' hle
    exact ⟨c, (ZFSet.mem_inter.mp hc).2, hcomp⟩

/-- Two conditions `A, B ∈ quotientCarrier (roPoset P) (roPoset Q) (roProjGraph i) H`
are compatible in the quotient poset iff `A ∩ B` belongs to `quotientCarrier`. -/
theorem ro_quotient_compat_iff_inter (i : CompleteEmbedding P Q)
    (hH : IsGeneric (roPoset P) H)
    (hA : A ∈ quotientCarrier (roPoset P) (roPoset Q) (roProjGraph i) H)
    (hB : B ∈ quotientCarrier (roPoset P) (roPoset Q) (roProjGraph i) H) :
    (quotientPoset (roPoset P) (roPoset Q) (roProjGraph i) (hasProjection_roProj i) hH).Compat
      A B ↔ A ∩ B ∈ quotientCarrier (roPoset P) (roPoset Q) (roProjGraph i) H := by
  let hπ := hasProjection_roProj i
  have hAro : A ∈ roCarrier Q := ((mem_quotientCarrier (hπ := hπ) hH).mp hA).1
  have hBro : B ∈ roCarrier Q := ((mem_quotientCarrier (hπ := hπ) hH).mp hB).1
  constructor
  · rintro ⟨C, hC, hCA, hCB⟩
    obtain ⟨hCro, hCH⟩ := (mem_quotientCarrier (hπ := hπ) hH).mp hC
    have hCsubA := (roPoset_le.mp ((quotientPoset_le (hπ := hπ) hH).mp hCA).1).2.2
    have hCsubB := (roPoset_le.mp ((quotientPoset_le (hπ := hπ) hH).mp hCB).1).2.2
    have hCsub : C ⊆ A ∩ B := fun q hq ↦ ZFSet.mem_inter.mpr ⟨hCsubA hq, hCsubB hq⟩
    have hABne : A ∩ B ≠ ∅ := by
      intro hemp
      obtain ⟨_, _, hCne, -⟩ := mem_roCarrier.mp hCro
      exact hCne (ZFSet.ext fun q ↦
        ⟨fun hq ↦ (ZFSet.notMem_empty q (hemp ▸ hCsub hq)).elim,
         fun hq ↦ (ZFSet.notMem_empty q hq).elim⟩)
    have hABro : A ∩ B ∈ roCarrier Q :=
      mem_roCarrier.mpr
        ⟨inter_mem (mem_roCarrier.mp hAro).1 (mem_roCarrier.mp hBro).1,
         fun q hq ↦ (mem_roCarrier.mp hAro).2.1 (ZFSet.mem_inter.mp hq).1,
         hABne,
         (mem_roCarrier.mp hAro).2.2.2.inter (mem_roCarrier.mp hBro).2.2.2⟩
    have hle := hπ.mono C hCro (A ∩ B) hABro (roPoset_le.mpr ⟨hCro, hABro, hCsub⟩)
    exact (mem_quotientCarrier (hπ := hπ) hH).mpr
      ⟨hABro, hH.upward hCH (apply_mem_codomain hπ.func hABro) hle⟩
  · intro hAB
    have hABro : A ∩ B ∈ roCarrier Q := ((mem_quotientCarrier (hπ := hπ) hH).mp hAB).1
    exact ⟨A ∩ B, hAB,
      (quotientPoset_le (hπ := hπ) hH).mpr
        ⟨roPoset_le.mpr ⟨hABro, hAro, fun _ h ↦ (ZFSet.mem_inter.mp h).1⟩, hAB, hA⟩,
      (quotientPoset_le (hπ := hπ) hH).mpr
        ⟨roPoset_le.mpr ⟨hABro, hBro, fun _ h ↦ (ZFSet.mem_inter.mp h).2⟩, hAB, hB⟩⟩

/-- Reduction of `FullThetaTower.quotient` on `roPoset P → roPoset Q` to an
internal map sending positive sets to `quotientCarrier` elements whose
intersections reflect positivity. -/
theorem quotient_of_ro_map (i : CompleteEmbedding P Q) (hH : IsGeneric (roPoset P) H)
    (e : ZFSet.{u}) (hem : e ∈ (M.extend (roPoset P) hH).carrier)
    (hef : ZFSet.IsFunc (positives (M.extend (roPoset P) hH).carrier X (zfNat k))
      (quotientCarrier (roPoset P) (roPoset Q) (roProjGraph i) H) e)
    (hpos : ∀ A ∈ positives (M.extend (roPoset P) hH).carrier X (zfNat k),
      ∀ B ∈ positives (M.extend (roPoset P) hH).carrier X (zfNat k),
        apply e A ∩ apply e B ∈ quotientCarrier (roPoset P) (roPoset Q) (roProjGraph i) H →
        Positive (M.extend (roPoset P) hH).carrier X (zfNat k) (A ∩ B)) :
    ∃ e' ∈ (M.extend (roPoset P) hH).carrier,
      ZFSet.IsFunc (positives (M.extend (roPoset P) hH).carrier X (zfNat k))
        (quotientCarrier (roPoset P) (roPoset Q) (roProjGraph i) H) e' ∧
      ∀ A ∈ positives (M.extend (roPoset P) hH).carrier X (zfNat k),
        ∀ B ∈ positives (M.extend (roPoset P) hH).carrier X (zfNat k),
          (quotientPoset (roPoset P) (roPoset Q) (roProjGraph i) (hasProjection_roProj i) hH).Compat
            (apply e' A) (apply e' B) →
          Positive (M.extend (roPoset P) hH).carrier X (zfNat k) (A ∩ B) :=
  ⟨e, hem, hef, fun A hA B hB hcompat ↦
    hpos A hA B hB ((ro_quotient_compat_iff_inter i hH
      (apply_mem_codomain hef hA) (apply_mem_codomain hef hB)).mp hcompat)⟩

/-- The regular-open Boolean truth value in `Q` of a generic property `sat`. -/
def evalSet (Q : ForcingPoset M.carrier) (sat : Set ZFSet.{u} → Prop) : ZFSet.{u} :=
  ZFSet.sep (fun q ↦ ∀ G, IsGeneric Q G → q ∈ G → sat G) Q.P

/-- Membership in `evalSet Q sat`. -/
theorem mem_evalSet {sat : Set ZFSet.{u} → Prop} {q : ZFSet.{u}} :
    q ∈ evalSet Q sat ↔ q ∈ Q.P ∧ ∀ G, IsGeneric Q G → q ∈ G → sat G :=
  ZFSet.mem_sep

/-- Regular-open Boolean truth value using `roClose`, guaranteed regular for
every predicate `sat` with zero definability assumptions. -/
def evalRO (Q : ForcingPoset M.carrier) (sat : Set ZFSet.{u} → Prop) : ZFSet.{u} :=
  roClose Q (evalSet Q sat)

/-- `evalRO Q sat` is always regular. -/
theorem evalRO_regular (sat : Set ZFSet.{u} → Prop) : IsRegular Q (evalRO Q sat) :=
  roClose_regular

/-- Exact meet law for `evalRO`: `evalRO Q sat₁ ∩ evalRO Q sat₂ =
evalRO Q (fun G ↦ sat₁ G ∧ sat₂ G)`. -/
theorem evalRO_inter (sat₁ sat₂ : Set ZFSet.{u} → Prop) :
    evalRO Q sat₁ ∩ evalRO Q sat₂ = evalRO Q (fun G ↦ sat₁ G ∧ sat₂ G) := by
  ext q
  simp only [ZFSet.mem_inter, evalRO, mem_roClose, mem_evalSet]
  constructor
  · rintro ⟨⟨hq, h1⟩, ⟨-, h2⟩⟩
    refine ⟨hq, fun q' hq' hq'q ↦ ?_⟩
    obtain ⟨a₁, ⟨ha₁, hsa₁⟩, r₁, hr₁, hr₁q', hr₁a₁⟩ := h1 q' hq' hq'q
    obtain ⟨a₂, ⟨ha₂, hsa₂⟩, r₂, hr₂, hr₂r₁, hr₂a₂⟩ := h2 r₁ hr₁ (hr₁q'.trans hq'q)
    refine ⟨r₂, ⟨hr₂, fun G hG hr₂G ↦
      ⟨hsa₁ G hG (hG.upward hr₂G ha₁ (hr₂r₁.trans hr₁a₁)),
       hsa₂ G hG (hG.upward hr₂G ha₂ hr₂a₂)⟩⟩,
      r₂, hr₂, hr₂r₁.trans hr₁q', Q.le_refl r₂ hr₂⟩
  · rintro ⟨hq, h⟩
    refine ⟨⟨hq, fun q' hq' hq'q ↦ ?_⟩, ⟨hq, fun q' hq' hq'q ↦ ?_⟩⟩
    · obtain ⟨a, ⟨ha, hsa⟩, hc⟩ := h q' hq' hq'q
      exact ⟨a, ⟨ha, fun G hG haG ↦ (hsa G hG haG).1⟩, hc⟩
    · obtain ⟨a, ⟨ha, hsa⟩, hc⟩ := h q' hq' hq'q
      exact ⟨a, ⟨ha, fun G hG haG ↦ (hsa G hG haG).2⟩, hc⟩

/-- If `evalRO Q sat` belongs to `M.carrier` and is nonempty, it belongs to `roCarrier Q`. -/
theorem evalRO_mem_ro {sat : Set ZFSet.{u} → Prop}
    (hm : evalRO Q sat ∈ M.carrier) (hne : ∃ q ∈ Q.P, q ∈ evalRO Q sat) :
    evalRO Q sat ∈ roCarrier Q := by
  obtain ⟨q, -, hq⟩ := hne
  exact mem_roCarrier.mpr ⟨hm, roClose_sub,
    fun he ↦ ZFSet.notMem_empty q (he ▸ hq), evalRO_regular sat⟩

/-- Master semantic reduction of `FullThetaTower.quotient` on
`roPoset P → roPoset Q` using `evalRO`:
given a predicate `sat A G` for each positive set `A` such that:
1. `evalRO Q (sat A)` belongs to `quotientCarrier` for every positive `A`,
2. the assignment `A ↦ evalRO Q (sat A)` is internal in `M[H]`, and
3. if `A ∩ B` is not positive in `M[H]`, then `evalRO Q (fun G ↦ sat A G ∧ sat B G)`
   does not belong to `quotientCarrier`,
then the full `quotient` link holds. -/
theorem quotient_of_evalRO (i : CompleteEmbedding P Q) (hH : IsGeneric (roPoset P) H)
    (sat : ZFSet.{u} → Set ZFSet.{u} → Prop)
    (hmem_e : ∃ e ∈ (M.extend (roPoset P) hH).carrier,
      ZFSet.IsFunc (positives (M.extend (roPoset P) hH).carrier X (zfNat k))
        (quotientCarrier (roPoset P) (roPoset Q) (roProjGraph i) H) e ∧
      ∀ A ∈ positives (M.extend (roPoset P) hH).carrier X (zfNat k),
        apply e A = evalRO Q (sat A))
    (hreflect : ∀ A ∈ positives (M.extend (roPoset P) hH).carrier X (zfNat k),
      ∀ B ∈ positives (M.extend (roPoset P) hH).carrier X (zfNat k),
        evalRO Q (fun G ↦ sat A G ∧ sat B G) ∈
          quotientCarrier (roPoset P) (roPoset Q) (roProjGraph i) H →
        Positive (M.extend (roPoset P) hH).carrier X (zfNat k) (A ∩ B)) :
    ∃ e ∈ (M.extend (roPoset P) hH).carrier,
      ZFSet.IsFunc (positives (M.extend (roPoset P) hH).carrier X (zfNat k))
        (quotientCarrier (roPoset P) (roPoset Q) (roProjGraph i) H) e ∧
      ∀ A ∈ positives (M.extend (roPoset P) hH).carrier X (zfNat k),
        ∀ B ∈ positives (M.extend (roPoset P) hH).carrier X (zfNat k),
          (quotientPoset (roPoset P) (roPoset Q) (roProjGraph i) (hasProjection_roProj i) hH).Compat
            (apply e A) (apply e B) →
          Positive (M.extend (roPoset P) hH).carrier X (zfNat k) (A ∩ B) := by
  obtain ⟨e, hem, hef, heq⟩ := hmem_e
  refine quotient_of_ro_map i hH e hem hef fun A hA B hB hAB ↦ ?_
  rw [heq A hA, heq B hB, evalRO_inter] at hAB
  exact hreflect A hA B hB hAB

end TopologyByExample.Forcing.CaptureTheta
