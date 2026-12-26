/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Opit2Ch18To37
import TopologyByExample.Spaces.CWCircleBase
import TopologyByExample.Theorems.SymmetricSquareCircle

/-!
# A noncontractible continuum with a distinguished retract in its second symmetric product

The circle supplies a counterexample to the implication in TBE-OP-3624.
Its distinguished copy in the second symmetric product is a strong deformation
retract, while the circle has infinite cyclic fundamental group.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set Function Topology TopologicalSpace
open scoped unitInterval

namespace TopologyByExample.OpenProblems.Resolved

namespace SymmetricSquare

variable {X : Type*} [TopologicalSpace X] [T1Space X]

private theorem vietoris_t2 [NormalSpace X] : T2Space (VietorisHyperspace X) := by
  have sep {A B : VietorisHyperspace X} (h : ¬ A.val ⊆ B.val) :
      Disjoint (𝓝 A) (𝓝 B) := by
    obtain ⟨x, hx, hn⟩ := not_subset.mp h
    obtain ⟨U, V, hu, hv, hxu, hbv, hd⟩ :=
      normal_separation isClosed_singleton B.property.1 (disjoint_singleton_left.mpr hn)
    have hu' : IsOpen {F : VietorisHyperspace X | (F.val ∩ U).Nonempty} :=
      isOpen_generateFrom_of_mem (Or.inr ⟨U, hu, rfl⟩)
    have hv' : IsOpen {F : VietorisHyperspace X | F.val ⊆ V} :=
      isOpen_generateFrom_of_mem (Or.inl ⟨V, hv, rfl⟩)
    refine Filter.disjoint_iff.mpr ⟨_, hu'.mem_nhds (show (A.val ∩ U).Nonempty from
      ⟨x, hx, hxu rfl⟩), _, hv'.mem_nhds hbv, Set.disjoint_left.mpr ?_⟩
    rintro F ⟨z, hz, hzu⟩ hfv
    exact Set.disjoint_left.mp hd hzu (hfv hz)
  refine t2Space_iff_disjoint_nhds.mpr fun A B h ↦ ?_
  by_cases hab : A.val ⊆ B.val
  · exact (sep (fun hba ↦ h (Subtype.ext (hab.antisymm hba)))).symm
  exact sep hab

private def pair (p : X × X) : SymmetricProductSpace X 2 :=
  let hf := (finite_singleton p.2).insert p.1
  ⟨⟨{p.1, p.2}, hf.isClosed, insert_nonempty _ _⟩, hf,
    (ncard_insert_le _ _).trans (by rw [ncard_singleton])⟩

private theorem continuous_pair : Continuous (pair (X := X)) := by
  suffices Continuous fun p : X × X ↦ (pair p).val from this.subtype_mk _
  apply continuous_generateFrom_iff.mpr
  rintro _ (⟨U, hu, rfl⟩ | ⟨U, hu, rfl⟩)
  · change IsOpen {p : X × X | {p.1, p.2} ⊆ U}
    simp only [pair_subset_iff]
    exact (hu.preimage continuous_fst).inter (hu.preimage continuous_snd)
  · change IsOpen {p : X × X | (({p.1, p.2} : Set X) ∩ U).Nonempty}
    simp only [← not_disjoint_iff_nonempty_inter, disjoint_insert_left,
      disjoint_singleton_left, ← not_or, not_not]
    exact (hu.preimage continuous_fst).union (hu.preimage continuous_snd)

private theorem surjective_pair : Surjective (pair (X := X)) := by
  intro F
  have hp := (ncard_pos F.property.1).mpr F.val.property.2
  have hl := F.property.2
  have hc : F.val.val.ncard = 1 ∨ F.val.val.ncard = 2 := by omega
  rcases hc with h | h
  · obtain ⟨x, hx⟩ := ncard_eq_one.mp h
    exact ⟨(x, x), Subtype.ext (Subtype.ext ((pair_eq_singleton _).trans hx.symm))⟩
  · obtain ⟨x, y, -, hxy⟩ := ncard_eq_two.mp h
    exact ⟨(x, y), Subtype.ext (Subtype.ext hxy.symm)⟩

/-- The strong deformation retraction in the Vietoris model of the symmetric square. -/
theorem circle_deformation :
    ∃ (p : Circle) (H : SymmetricProductSpace Circle 2 × I → SymmetricProductSpace Circle 2),
      Continuous H ∧ (∀ z, H (z, 0) = z) ∧ (∀ z, ∃ x, (H (z, 1)).val.val = {p, x}) ∧
      ∀ F : SymmetricProductSpace Circle 2, (∃ x, F.val.val = {p, x}) → ∀ t, H (F, t) = F := by
  let _ : T2Space (VietorisHyperspace Circle) := vietoris_t2
  let _ : T2Space (SymmetricProductSpace Circle 2) := inferInstanceAs
    (T2Space {K : VietorisHyperspace Circle // K.val.Finite ∧ K.val.ncard ≤ 2})
  have he (F : SymmetricProductSpace Circle 2) (x y : Circle) :
      F = pair (x, y) ↔ F.val.val = {x, y} :=
    ⟨fun h ↦ h ▸ rfl, fun h ↦ Subtype.ext (Subtype.ext h)⟩
  obtain ⟨p, H, hH, h₀, h₁, hf⟩ := Circle.symmetricSquare_deformation pair
    continuous_pair surjective_pair (fun _ _ z w ↦ he _ z w)
  refine ⟨p, H, hH, h₀, fun z ↦ ?_, fun F h t ↦ ?_⟩
  · obtain ⟨x, hx⟩ := h₁ z
    exact ⟨x, (he _ _ _).mp hx⟩
  · obtain ⟨x, hx⟩ := h
    rw [(he _ _ _).mpr hx, hf]

end SymmetricSquare

/-- TBE-OP-3624 fails for the circle. -/
theorem not_pellicerCovarrubiasDeformationRetractInF2ImpliesContractible :
    ¬ Opit2Ch18To37.PellicerCovarrubiasDeformationRetractInF2ImpliesContractible := by
  intro h
  obtain ⟨p, H, hH, h₀, h₁, hf⟩ := SymmetricSquare.circle_deformation
  have hc : IsMetricContinuum Circle := by
    exact ⟨⟨⟨1, -1, Circle.one_ne_neg_one⟩, inferInstance, inferInstance, inferInstance⟩,
      inferInstance⟩
  obtain ⟨z, G, hG, hz, ho⟩ := h Circle p hc ⟨H, hH, h₀, h₁, hf⟩
  apply CWManifolds.circle_not_contractible
  exact (contractible_iff_id_nullhomotopic Circle).mpr ⟨z, ⟨{
    toFun := fun w ↦ G (w.2, w.1)
    continuous_toFun := hG.comp continuous_swap
    map_zero_left := hz
    map_one_left := ho }⟩⟩

end TopologyByExample.OpenProblems.Resolved
