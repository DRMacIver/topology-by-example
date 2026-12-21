/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.MonographQuestions
import TopologyByExample.Spaces.SeqCompactTychonoffCorkscrew
import TopologyByExample.Spaces.DeletedTychonoffCorkscrew
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Cutting the ordinal square corkscrew in half

The closed upper half retains countable compactness. Ordinary points have
compact scattered neighbourhoods, as in the deleted Tychonoff corkscrew, so
clopens separate them from every other point. A continuous function constant
on the middle level extends by that constant to the lower half. It must take
the same value at the upper end.

This file was written by Codex (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

open Set Filter Topology OnePoint

namespace TopologyByExample.OpenProblems.Resolved.OrdinalSquareHalfCorkscrew

open DoubleJones Solutions.RegularNotCompletelyRegular.SquareCorkscrew

private noncomputable def upper : Set Corkscrew := gluing.quotient '' Raw.upper 0
private noncomputable def lower : Set Corkscrew := gluing.quotient '' Raw.lower 0

private theorem closedUpper : IsClosed upper :=
  gluing.isClosedMap _ (Raw.isClopen_upper 0).1

private theorem closedLower : IsClosed lower :=
  gluing.isClosedMap _ (Raw.isClopen_lower 0).1

private theorem halves : upper ∪ lower = univ := by
  refine eq_univ_of_forall fun x ↦ ?_
  obtain ⟨p, rfl⟩ := gluing.surjective_quotient x
  cases p with
  | neg => exact Or.inr ⟨.neg, trivial, rfl⟩
  | pos => exact Or.inl ⟨.pos, trivial, rfl⟩
  | layer n y =>
    rcases le_total 0 n with h | h
    · exact Or.inl ⟨.layer n y, h, rfl⟩
    · exact Or.inr ⟨.layer n y, h, rfl⟩

private theorem neg_out : (Space.neg : Corkscrew) ∉ upper := by
  rintro ⟨(_ | _ | ⟨n, y⟩), h, e⟩
  · exact h
  · cases e
  · cases e

private theorem pos_out : (Space.pos : Corkscrew) ∉ lower := by
  rintro ⟨(_ | _ | ⟨n, y⟩), h, e⟩
  · cases e
  · exact h
  · cases e

private theorem not_completelyRegular : ¬CompletelyRegularSpace upper := by
  classical
  intro hr
  let p : upper := ⟨.pos, ⟨.pos, trivial, rfl⟩⟩
  obtain ⟨f, hf, hp, hsep⟩ := hr.completely_regular_isOpen p
    (Subtype.val ⁻¹' lowerᶜ) (closedLower.isOpen_compl.preimage continuous_subtypeVal) pos_out
  let F (x : Corkscrew) : unitInterval := if hx : x ∈ upper then f ⟨x, hx⟩ else 1
  have hF (x : upper) : F x.val = f x := by simp [F, x.property]
  have h₁ : ContinuousOn F upper := by
    rw [continuousOn_iff_continuous_domRestrict]
    exact hf.congr fun x ↦ (hF x).symm
  have h₂ : EqOn F 1 lower := by
    intro x hx
    by_cases hu : x ∈ upper
    · exact (hF ⟨x, hu⟩).trans (hsep (fun h ↦ h hx))
    · simp [F, hu]
  have hc : Continuous F := by
    rw [← continuousOn_univ, ← halves]
    exact h₁.union_of_isClosed ((continuousOn_congr h₂).mpr continuousOn_const)
      closedUpper closedLower
  have he := ideal_values_eq hc
  rw [show F .neg = 1 by simp [F, neg_out], show F .pos = 0 from (hF p).trans hp] at he
  exact one_ne_zero he

private theorem compact_nhds (n : ℤ) (y : Plank) :
    ∃ K : Set Corkscrew, IsCompact K ∧ K ∈ 𝓝 (gluing.chart n y) := by
  have : LocallyCompactSpace Plank :=
    (isClosed_singleton (x := ((∞, ∞) : OnePoint OmegaOne × OnePoint OmegaOne))).isOpen_compl
      |>.locallyCompactSpace
  obtain ⟨C, hc, hy⟩ := exists_compact_mem_nhds y
  let I := Finset.Icc (n - 1) (n + 1)
  let O := ⋃ m ∈ I, Raw.layer m '' interior C
  have ho : IsOpen O := isOpen_biUnion fun m _ ↦ Raw.isOpenMap_layer m _ isOpen_interior
  have hf : gluing.chart n y ∈ kernImage gluing.quotient O := by
    rintro (_ | _ | ⟨m, z⟩) hh <;> try contradiction
    obtain ⟨hs, rfl⟩ := Space.point.inj hh
    exact mem_iUnion₂.mpr ⟨m, Finset.mem_Icc.mpr (gluing.nearby hs.symm),
      mem_image_of_mem _ (mem_interior_iff_mem_nhds.mpr hy)⟩
  refine ⟨⋃ m ∈ I, gluing.chart m '' C, I.isCompact_biUnion (fun m _ ↦
    hc.image (gluing.continuous_chart m)), mem_of_superset
      ((isClosedMap_iff_kernImage.mp gluing.isClosedMap ho).mem_nhds hf) ?_⟩
  intro x hx
  obtain ⟨z, rfl⟩ := gluing.surjective_quotient x
  obtain ⟨m, hm, u, hu, rfl⟩ := mem_iUnion₂.mp (hx (show gluing.quotient z = _ from rfl))
  exact mem_iUnion₂.mpr ⟨m, hm, mem_image_of_mem _ (interior_subset hu)⟩

private theorem clopen (n : ℤ) (y : Plank) (z : Corkscrew) (hne : gluing.chart n y ≠ z) :
    ∃ V : Set Corkscrew, IsClopen V ∧ gluing.chart n y ∈ V ∧ z ∉ V := by
  have : ScatteredSpace OmegaOne := OmegaOne.scatteredSpace
  have : ScatteredSpace Plank := .of_injective Subtype.val_injective continuous_subtypeVal
  have : ScatteredSpace Corkscrew := gluing.scatteredSpace
  obtain ⟨K, hk, hx⟩ := compact_nhds n y
  have : CompactSpace K := isCompact_iff_compactSpace.mp hk
  let O := interior K ∩ {z}ᶜ
  have ho : IsOpen O := isOpen_interior.inter isOpen_compl_singleton
  have hxO : gluing.chart n y ∈ O := ⟨mem_interior_iff_mem_nhds.mpr hx, hne⟩
  let x : K := ⟨gluing.chart n y, interior_subset hxO.1⟩
  obtain ⟨V, hV, hmem, hsub⟩ := exists_isClopen_mem_of_isOpen
    (ho.preimage (continuous_subtypeVal (p := (· ∈ K)))) (show x ∈ _ from hxO)
  refine ⟨Subtype.val '' V, ⟨hk.isClosed.isClosedEmbedding_subtypeVal.isClosedMap _ hV.1, ?_⟩,
    ⟨x, hmem, rfl⟩, ?_⟩
  · obtain ⟨W, hw, he⟩ := isOpen_induced_iff.mp hV.2
    have eq : Subtype.val '' V = W ∩ O := by
      rw [← he, Subtype.image_preimage_coe]
      exact Set.Subset.antisymm (fun u hu ↦
        ⟨hu.2, hsub (show (⟨u, hu.1⟩ : K) ∈ V from he ▸ hu.2)⟩)
        fun _ hu ↦ ⟨interior_subset hu.2.1, hu.1⟩
    exact eq ▸ hw.inter ho
  · rintro ⟨w, hw, rfl⟩
    exact (hsub hw).2 rfl

private theorem separated : TotallySeparatedSpace upper := by
  have aux (x z : upper) (hx : x.val ≠ .pos) (hne : x ≠ z) :
      ∃ V : Set upper, IsClopen V ∧ x ∈ V ∧ z ∉ V := by
    obtain ⟨w, hw⟩ := gluing.surjective_quotient x.val
    cases w with
    | neg => exact (neg_out (show gluing.quotient Raw.neg ∈ upper from hw.symm ▸ x.property)).elim
    | pos => exact (hx hw.symm).elim
    | layer n y =>
      obtain ⟨A, hA, hmem, hz⟩ := clopen n y z.val
        (fun he ↦ hne (Subtype.ext (hw.symm.trans he)))
      exact ⟨Subtype.val ⁻¹' A, hA.preimage continuous_subtypeVal,
        (show x.val ∈ A from hw ▸ hmem), hz⟩
  apply totallySeparatedSpace_iff_exists_isClopen.mpr
  intro x z h
  by_cases hx : x.val = .pos
  · obtain ⟨V, hV, hz, hxV⟩ := aux z x (fun he ↦ h (Subtype.ext (hx.trans he.symm))) h.symm
    exact ⟨Vᶜ, hV.compl, hxV, fun hv ↦ hv hz⟩
  exact aux x z hx h

/-- The closed upper half of the ordinal square corkscrew answers TBE-OP-11714. -/
public theorem op11714 : FrontierMined.GeneralObstructionRowMUA11714 :=
  ⟨upper, inferInstance, inferInstance, not_completelyRegular, separated,
    isCountablyCompact_iff_countablyCompactSpace.mp closedUpper.isCountablyCompact⟩

assert_standard_axioms op11714

end TopologyByExample.OpenProblems.Resolved.OrdinalSquareHalfCorkscrew
