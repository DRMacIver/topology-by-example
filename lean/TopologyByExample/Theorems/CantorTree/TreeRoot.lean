/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CantorTree.TreeBundle

/-!
# Starting the tree and adding pins

The root has a translated Cantor set of heights. In each open window a fresh
composant gives a new pin while preserving independence of the countable core.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace

namespace TopologyByExample.MetricZFC

open MillerPlane Conj5Carrier

attribute [local instance] cc td pe ne

/-- A product with translated Cantor fibres supplies the root. -/
theorem exists_root :
    ∃ B : Bundle, IsNowhereDense ((Subtype.val : carrier → ℝ × ℝ) ⁻¹' B.plane) := by
  let B : Bundle := {
    h := ⟨fun p ↦ p.2.val - 1 / 2, by fun_prop⟩
    band := by
      intro p
      obtain ⟨hl, hu⟩ := cantorSet_subset_unitInterval p.2.property
      change -1 < p.2.val - 1 / 2 ∧ p.2.val - 1 / 2 < 1
      constructor <;> linarith
    inj := fun _ _ _ he ↦ Subtype.ext (sub_left_inj.mp he) }
  refine ⟨B, (B.compact.isClosed.preimage continuous_subtypeVal).isNowhereDense_iff.mpr ?_⟩
  apply Set.eq_empty_iff_forall_notMem.mpr
  intro p hp
  obtain ⟨⟨x, t⟩, he⟩ : p ∈ Subtype.val ⁻¹' B.plane := interior_subset hp
  obtain ⟨O, hO, hOeq⟩ := isOpen_induced_iff.mp
    (isOpen_interior (s := (Subtype.val : carrier → ℝ × ℝ) ⁻¹' B.plane))
  have hpO : p.val ∈ O := by
    change p ∈ Subtype.val ⁻¹' O
    rw [hOeq]
    exact hp
  have hd : Dense cantorSetᶜ :=
    (isClosed_isNowhereDense_iff_compl.mp ⟨isClosed_cantorSet,
      BernsteinMeagreReservoir.nowhereDense_of_closed_totallyDisconnected
        isClosed_cantorSet BernsteinMeagreReservoir.totallyDisconnected_cantorSet⟩).2
  let W := (fun u : ℝ ↦ (x.val, u - 1 / 2)) ⁻¹' O ∩
    (fun u : ℝ ↦ u - 1 / 2) ⁻¹' Ioo (-1 : ℝ) 1
  have hW : IsOpen W := (hO.preimage (by fun_prop)).inter (isOpen_Ioo.preimage (by fun_prop))
  have ht : t.val ∈ W := ⟨show B.pt (x, t) ∈ O from he.symm ▸ hpO, B.band (x, t)⟩
  obtain ⟨u, hu, huO, hband⟩ := hd.exists_mem_open hW ⟨_, ht⟩
  let q := verticalPoint x ⟨u - 1 / 2, hband.1.le, hband.2.le⟩
  have hq : q ∈ interior ((Subtype.val : carrier → ℝ × ℝ) ⁻¹' B.plane) := by
    rw [← hOeq]
    exact huO
  obtain ⟨z, hz⟩ := (B.mem (x := x) (y := u - 1 / 2)).mp
    (show q ∈ Subtype.val ⁻¹' B.plane from interior_subset hq)
  exact hu ((show z.val = u from sub_left_inj.mp hz) ▸ z.property : u ∈ cantorSet)

/-- Every bundle point has a different height available on the same fibre. -/
theorem Bundle.thick (B : Bundle) (p : ℝ × ℝ) (hp : p ∈ B.plane) :
    ∃ y : ℝ, (p.1, y) ∈ B.plane ∧ y ≠ p.2 := by
  obtain ⟨⟨x, t⟩, rfl⟩ := hp
  obtain ⟨z, _, hz⟩ := Conj5CantorCenters.exists_cantor_point_avoiding_countable
    (countable_singleton t) isOpen_univ univ_nonempty
  exact ⟨B.h (x, z), ⟨(x, z), rfl⟩, fun he ↦ hz (B.inj x he)⟩

/-- Two pins on one vertical fibre must coincide. -/
theorem Bundle.pin_inj (B : Bundle) (D : Core) :
    InjOn Prod.fst (B.plane ∩ pins D) := by
  rintro _ ⟨⟨⟨x, t⟩, rfl⟩, p, hp, he⟩ _ ⟨⟨⟨y, u⟩, rfl⟩, q, hq, hf⟩ h
  have hxy : x = y := Subtype.ext h
  subst y
  let v (z : cantorSet) : VerticalHeight :=
    ⟨B.h (x, z), (B.band (x, z)).1.le, (B.band (x, z)).2.le⟩
  have hpt : p = verticalPoint x (v t) := Subtype.ext he
  have hqu : q = verticalPoint x (v u) := Subtype.ext hf
  have heq := D.independent p hp q hq (by
    rw [hpt, hqu]
    exact verticalPoint_mem_composant x _ _)
  exact he.symm.trans ((congrArg Subtype.val heq).trans hf)

/-- Extend the countable core with a fresh pin in any nonempty open window. -/
theorem Bundle.add_pin (B : Bundle) (D : Core) {U : Set cantorSet}
    (hU : IsOpen U) (hNe : U.Nonempty) :
    ∃ E : Core, D.points ⊆ E.points ∧ ∃ x ∈ U, ∃ y : ℝ, (x.val, y) ∈ B.plane ∩ pins E := by
  obtain ⟨x, hx, hf⟩ := exists_vertical_fibre_avoiding_composants
    (D.countable.union countable_exceptionalSeed) hU hNe
  let v : VerticalHeight := ⟨B.h (x, x), (B.band (x, x)).1.le, (B.band (x, x)).2.le⟩
  let p := verticalPoint x v
  let E : Core := {
    points := insert p D.points
    countable := D.countable.insert p
    dense := D.dense.mono (subset_insert _ _)
    independent := D.independent.insert fun z hz ↦ hf z (Or.inl hz) v
    avoids := by
      rintro z (rfl | hz) y hy
      · exact hf y (Or.inr hy) v
      · exact D.avoids z hz y hy }
  exact ⟨E, subset_insert _ _, x, hx, B.h (x, x), ⟨(x, x), rfl⟩, p, mem_insert _ _, rfl⟩

end TopologyByExample.MetricZFC
