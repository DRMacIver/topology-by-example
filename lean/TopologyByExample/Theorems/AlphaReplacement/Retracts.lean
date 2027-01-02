/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaReplacement.Sums

/-!
# Retractions between compactified sums

Retain any collection of summands and collapse the rest to
infinity. This gives a continuous retraction regardless of the
number of summands retained or discarded.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology OnePoint

namespace TopologyByExample.Alpha.CompactSum

variable {I : Type*} (K : I → Type*) [∀ i, TopologicalSpace (K i)] (V : Set I)

/-- Keep the selected summands in the original sum. -/
def keep : (Σ i : V, K i.val) → Σ i, K i := Sigma.map Subtype.val (fun _ ↦ id)

/-- The sub-sum is closed in the sum. -/
theorem closed_keep : IsClosedEmbedding (keep K V) := by
  have he : IsEmbedding (keep K V) :=
    (isEmbedding_sigmaMap Subtype.val_injective).mpr fun _ ↦ .id
  refine ⟨he, ?_⟩
  have hr : range (keep K V) = Sigma.fst ⁻¹' V := by
    ext ⟨i, x⟩
    exact ⟨by rintro ⟨⟨j, y⟩, he⟩; rw [← he]; exact j.property,
      fun h ↦ ⟨⟨⟨i, h⟩, x⟩, rfl⟩⟩
  rw [hr, ← isOpen_compl_iff, ← preimage_compl]
  exact isOpen_sigma_fst_preimage _

open Classical in
/-- Send each discarded summand to infinity. -/
def collapse : SumSpace K → SumSpace (fun i : V ↦ K i.val)
  | ∞ => ∞
  | OnePoint.some ⟨i, x⟩ => if h : i ∈ V then incl ⟨i, h⟩ x else ∞

omit [∀ i, TopologicalSpace (K i)] in
/-- Inclusion followed by collapse fixes every retained point. -/
theorem collapse_keep : LeftInverse (collapse K V) (OnePoint.map (keep K V)) := by
  rintro (_ | ⟨⟨i, hi⟩, x⟩)
  · rfl
  change collapse K V (↑(⟨i, x⟩ : Σ i, K i)) = _
  simp only [collapse, dite_eq_left hi]
  rfl

/-- The complement of an open neighbourhood at infinity in the
smaller space is simply included into the larger one. -/
theorem continuous_collapse : Continuous (collapse K V) := by
  apply continuous_def.mpr
  intro U hu
  apply OnePoint.isOpen_def.mpr
  constructor
  · intro hm
    let D := ((↑) ⁻¹' U : Set (Σ i : V, K i.val))ᶜ
    have hd : IsCompact D := (OnePoint.isOpen_def.mp hu).1 hm
    have he : ((↑) ⁻¹' (collapse K V ⁻¹' U) : Set (Σ i, K i))ᶜ = keep K V '' D := by
      ext ⟨i, x⟩
      constructor
      · intro h
        by_cases hi : i ∈ V
        · refine ⟨⟨⟨i, hi⟩, x⟩, fun e ↦ h ?_, rfl⟩
          change collapse K V (↑(⟨i, x⟩ : Σ i, K i)) ∈ U
          simp only [collapse, dite_eq_left hi]
          exact e
        apply False.elim
        apply h
        change collapse K V (↑(⟨i, x⟩ : Σ i, K i)) ∈ U
        simp only [collapse, dite_eq_right hi]
        exact hm
      rintro ⟨v, hv, he⟩ hh
      apply hv
      have he' : collapse K V (↑(keep K V v)) ∈ U := by rw [he]; exact hh
      change (↑v : SumSpace (fun i : V ↦ K i.val)) ∈ U
      rw [← collapse_keep K V (↑v)]
      exact he'
    rw [he]
    exact hd.image (closed_keep K V).continuous
  apply isOpen_sigma_iff.mpr
  intro i
  change IsOpen ((fun x : K i ↦ collapse K V (↑(⟨i, x⟩ : Σ i, K i))) ⁻¹' U)
  apply hu.preimage
  by_cases hi : i ∈ V
  · simpa only [collapse, dite_eq_left hi] using
      (embedding (K := fun j : V ↦ K j.val) ⟨i, hi⟩).continuous
  simp only [collapse, dite_eq_right hi, continuous_const]

/-- The smaller compactification is a closed retract of the larger. -/
theorem retract [∀ i, CompactSpace (K i)] [∀ i, T2Space (K i)] :
    ∃ (e : SumSpace (fun i : V ↦ K i.val) → SumSpace K)
      (r : SumSpace K → SumSpace (fun i : V ↦ K i.val)),
      IsClosedEmbedding e ∧ Continuous r ∧ LeftInverse r e := by
  have hf := closed_keep K V
  have hc : Continuous (OnePoint.map (keep K V)) := by
    apply OnePoint.continuous_map hf.continuous
    rw [coclosedCompact_eq_cocompact, coclosedCompact_eq_cocompact]
    exact hf.tendsto_cocompact
  exact ⟨_, _, hc.isClosedEmbedding (collapse_keep K V).injective,
    continuous_collapse K V, collapse_keep K V⟩

end TopologyByExample.Alpha.CompactSum
