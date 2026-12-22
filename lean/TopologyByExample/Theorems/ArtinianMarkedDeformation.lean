/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ArtinianDeformationUnit
import all TopologyByExample.Theorems.ArtinianHomotopyAgreement
import Mathlib.Tactic.TypeStar

/-!
# Relative homotopy models without a separation assumption

Lift the deformation of the Kolmogorov quotient, retaining all the marked
points even when several are indistinguishable. The only indistinguishable
pairs that need to occur in the finite model are those already marked.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set SeparationQuotient
open ContinuousMap (HomotopicRel)
open scoped ContinuousMap unitInterval

namespace TopologyByExample.ArtinianSpace

variable {X : Type*} [TopologicalSpace X] {D : Set X}

private theorem section_on_marks (D : Set X) :
    ∃ j : SeparationQuotient X → X, (∀ u, mk (j u) = u) ∧ ∀ x ∈ D, j (mk x) ∈ D := by
  have h (u : SeparationQuotient X) : ∃ x, mk x = u ∧ (u ∈ mk '' D → x ∈ D) := by
    by_cases hu : u ∈ mk '' D
    · obtain ⟨x, hx, rfl⟩ := hu
      exact ⟨x, rfl, fun _ ↦ hx⟩
    obtain ⟨x, hx⟩ := surjective_mk u
    exact ⟨x, hx, fun h ↦ (hu h).elim⟩
  choose j he hd using h
  exact ⟨j, he, fun x hx ↦ hd _ (mem_image_of_mem _ hx)⟩

private theorem lift_deformation {K : Set (SeparationQuotient X)}
    (f : C(SeparationQuotient X, K)) (hf : ∀ y : K, f y.val = y)
    (H : (ContinuousMap.id _).HomotopyRel ((ContinuousMap.subtypeVal K).comp f) (mk '' D))
    {j : SeparationQuotient X → X} (hj : ∀ u, mk (j u) = u) :
    ∃ r : C(X, ↥(D ∪ j '' K)), (∀ s, r s.val = s) ∧
      (∀ x, mk (r x).val = (f (mk x)).val) ∧
      HomotopicRel (ContinuousMap.id X) ((ContinuousMap.subtypeVal _).comp r) D := by
  classical
  let S := D ∪ j '' K
  let p (x : X) : S := if hx : x ∈ D then ⟨x, Or.inl hx⟩
    else ⟨j (f (mk x)).val, Or.inr (mem_image_of_mem j (f (mk x)).property)⟩
  have hp (x : X) (hx : x ∈ D) : (p x).val = x := by simp [p, hx]
  have hq (x : X) : mk (p x).val = (f (mk x)).val := by
    by_cases hx : x ∈ D
    · rw [hp x hx]
      exact (H.eq_fst 1 (mem_image_of_mem mk hx)).symm.trans (H.apply_one _)
    simp [p, hx, hj]
  have hc : Continuous fun x ↦ (p x).val := by
    apply isInducing_mk.continuous_iff.mpr
    rw [show (mk ∘ fun x ↦ (p x).val) = Subtype.val ∘ f ∘ mk from funext hq]
    exact continuous_subtypeVal.comp (f.continuous.comp continuous_mk)
  let r : C(X, S) := ⟨p, hc.subtype_mk _⟩
  refine ⟨r, ?_, hq, ?_⟩
  · rintro ⟨x, hx⟩
    apply Subtype.ext
    change (p x).val = x
    by_cases hd : x ∈ D
    · exact hp x hd
    obtain ⟨y, hy, rfl⟩ := hx.resolve_left hd
    simp only [p, dite_eq_right hd, hj]
    exact congrArg j (congrArg Subtype.val (hf ⟨y, hy⟩))
  let L (z : I × X) := if z.1 = 0 ∨ z.2 ∈ D then z.2 else j (H (z.1, mk z.2))
  have hL (z : I × X) : mk (L z) = H (z.1, mk z.2) := by
    unfold L
    split
    · rename_i hz
      rcases hz with hz | hz
      · rw [hz, H.apply_zero]; rfl
      exact (H.eq_fst _ (mem_image_of_mem mk hz)).symm
    exact hj _
  have hcL : Continuous L := by
    apply isInducing_mk.continuous_iff.mpr
    rw [show mk ∘ L = fun z ↦ H (z.1, mk z.2) from funext hL]
    exact H.continuous.comp (continuous_fst.prodMk (continuous_mk.comp continuous_snd))
  refine ⟨{ toFun := L, continuous_toFun := hcL, map_zero_left := fun x ↦ by simp [L]
            map_one_left := ?_, prop' := fun t x hx ↦ by simp [L, hx] }⟩
  intro x
  change L (1, x) = (p x).val
  by_cases hx : x ∈ D <;> simp [L, hx, p, H.apply_one]

/-- Any finite set of marks in an Artinian space is contained in a finite retract
homotopy equivalent to the space relative to the marks. Only marked points can
occur in distinct indistinguishable pairs in the retract. Each principal open
has ultraconnected preimage, and all covering dimension bounds agree. -/
theorem finite_marked_model [ha : ArtinianSpace X] (hD : D.Finite) :
    ∃ S : Set X, S.Finite ∧ D ⊆ S ∧
      (∀ x ∈ S, ∀ y ∈ S, Inseparable x y → x = y ∨ x ∈ D ∧ y ∈ D) ∧
      (T0Space D → T0Space S) ∧ ∃ r : C(X, S), (∀ y : S, r y.val = y) ∧
      (∀ y : S, UltraconnectedSpace (r ⁻¹' nhdsKer {y})) ∧
      HomotopicRel (ContinuousMap.id X) ((ContinuousMap.subtypeVal S).comp r) D ∧
      ∀ n, CoveringDimLe X n ↔ CoveringDimLe S n := by
  have := separationQuotient_iff.mpr ha
  obtain ⟨K, hK, -, f, hf, hu, ⟨H⟩⟩ := finite_deformation (hD.image mk)
  obtain ⟨j, hj, hd⟩ := section_on_marks D
  obtain ⟨r, hr, hq, hh⟩ := lift_deformation f hf H hj
  let S := D ∪ j '' K
  have hs : S.Finite := hD.union (hK.image j)
  have rep (x : X) (hx : x ∈ S) (hn : x ∉ D) : j (mk x) = x := by
    obtain ⟨y, -, rfl⟩ := hx.resolve_left hn
    rw [hj]
  have sep (x : X) (hx : x ∈ S) (y : X) (hy : y ∈ S) (he : Inseparable x y) :
      x = y ∨ x ∈ D ∧ y ∈ D := by
    have heq := mk_eq_mk.mpr he
    by_cases hxd : x ∈ D
    · refine Or.inr ⟨hxd, ?_⟩
      by_contra hn
      have h := hd x hxd
      rw [heq, rep y hy hn] at h
      exact hn h
    have hyn : y ∉ D := by
      intro hyd
      have h := hd y hyd
      rw [← heq, rep x hx hxd] at h
      exact hxd h
    exact Or.inl ((rep x hx hxd).symm.trans ((congrArg j heq).trans (rep y hy hyn)))
  have ht (h : T0Space D) : T0Space S := by
    refine (t0Space_iff_inseparable _).mpr fun x y he ↦ Subtype.ext ?_
    have hi := (subtype_inseparable_iff _ _).mp he
    rcases sep _ x.property _ y.property hi with heq | ⟨hx, hy⟩
    · exact heq
    have heq := ((subtype_inseparable_iff (⟨x.val, hx⟩ : D) ⟨y.val, hy⟩).mpr hi).eq
    exact congrArg (fun z : D ↦ z.val) heq
  have hU (s : S) : UltraconnectedSpace (r ⁻¹' nhdsKer {s}) := by
    let y := f (mk s.val)
    have hy : mk s.val = y.val := by simpa only [hr] using hq s.val
    have he : r ⁻¹' nhdsKer {s} = mk ⁻¹' (f ⁻¹' nhdsKer {y}) := by
      ext x
      rw [mem_preimage, mem_nhdsKer_singleton, subtype_specializes_iff,
        ← isInducing_mk.specializes_iff, hq, hy, mem_preimage, mem_preimage,
        mem_nhdsKer_singleton, subtype_specializes_iff]
    rw [he]
    have := hu y
    exact directed_preimage isInducing_mk surjective_mk
  have : Finite S := hs
  exact ⟨S, hs, subset_union_left, sep, ht, r, hr, hU, hh,
    dimension_iff r (ContinuousMap.subtypeVal S) hr hU⟩

/-- With no points prescribed the finite model can always be taken to be T₀. -/
theorem finite_t0_model [ArtinianSpace X] :
    ∃ S : Set X, S.Finite ∧ T0Space S ∧ (∀ n, CoveringDimLe X n ↔ CoveringDimLe S n) ∧
      ∃ e : X ≃ₕ S, ∀ y : S, e.symm y = y.val := by
  obtain ⟨S, hs, -, -, ht, r, hr, -, hh, hd⟩ :=
    finite_marked_model (finite_empty (α := X))
  let i := ContinuousMap.subtypeVal S
  let e : X ≃ₕ S := ⟨r, i, hh.homotopic.symm, by
    rw [show r.comp i = ContinuousMap.id S from ContinuousMap.ext hr]⟩
  exact ⟨S, hs, ht inferInstance, hd, e, fun _ ↦ rfl⟩

/-- A relative homotopy makes pointed contractions at marked points
equivalent on the retract and the original space. -/
theorem marked_contraction_iff {S : Set X} (r : C(X, S)) (hr : ∀ y : S, r y.val = y)
    (hh : HomotopicRel (ContinuousMap.id X) ((ContinuousMap.subtypeVal S).comp r) D)
    (s : S) (hs : s.val ∈ D) :
    HomotopicRel (ContinuousMap.id X) (ContinuousMap.const X s.val) {s.val} ↔
      HomotopicRel (ContinuousMap.id S) (ContinuousMap.const S s) {s} :=
  ⟨PointedContractions.of_retract (ContinuousMap.subtypeVal S) r hr s,
    lift_pointed r (ContinuousMap.subtypeVal S) hr hh s hs⟩

end TopologyByExample.ArtinianSpace
