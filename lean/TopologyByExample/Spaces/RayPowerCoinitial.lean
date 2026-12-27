/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.RayPowerDensity
public import TopologyByExample.Spaces.RayPowerSecond
public import Mathlib.Topology.Compactness.Lindelof

/-!
# Coinitial suborders in powers of closed rays

On countable powers a countable coinitial suborder supplies a
second countable subspace whose open covers suffice.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.RayPowers

open Set Topology TopologicalSpace WithUpperSet

variable {I A : Type} [LinearOrder A]

/-- An order with a countable coinitial subset. -/
def SmallCoinit (A : Type) [LinearOrder A] : Prop :=
  ∃ s : Set A, s.Countable ∧ ∀ a, ∃ b ∈ s, b ≤ a

theorem coinitial_of_lindelof [Nonempty I] (h : LindelofSpace (Space I A)) :
    SmallCoinit A := by
  obtain ⟨i⟩ := ‹Nonempty I›
  let U (a : A) := {x : Space I A | toUpperSet a ≤ x i}
  obtain ⟨D, hd, hc⟩ := h.isLindelof_univ.elim_countable_subcover U
    (fun a ↦ coordinate i _) (fun x _ ↦ mem_iUnion.mpr ⟨ofUpperSet (x i), le_rfl⟩)
  refine ⟨D, hd, fun a ↦ ?_⟩
  obtain ⟨b, hb, hba⟩ := mem_iUnion₂.mp (hc (mem_univ fun _ ↦ toUpperSet a))
  exact ⟨b, hb, hba⟩

theorem lindelof_of_coinitial [Countable I] (h : SmallCoinit A) :
    LindelofSpace (Space I A) := by
  classical
  obtain ⟨D, hd, hf⟩ := h
  have := hd.to_subtype
  let _ := second (I := I) (A := D)
  let f (y : Space I D) (i : I) := toUpperSet (ofUpperSet (y i)).val
  have hc : Continuous f := by
    refine continuous_pi fun i ↦ Continuous.comp (g := fun a : WithUpperSet D ↦
      toUpperSet (ofUpperSet a).val) ?_ (continuous_apply i)
    refine continuous_def.mpr fun V hv ↦ Topology.IsUpperSet.isOpen_iff_isUpperSet.mpr ?_
    exact fun a b hab ha ↦ Topology.IsUpperSet.isOpen_iff_isUpperSet.mp hv
      (show toUpperSet (ofUpperSet a).val ≤ toUpperSet (ofUpperSet b).val from hab) ha
  refine ⟨isLindelof_iff_countable_subcover.mpr fun U ho hu ↦ ?_⟩
  obtain ⟨s, hs, hs'⟩ := (isLindelof_univ.image hc).elim_countable_subcover U ho
    (fun _ _ ↦ hu trivial)
  refine ⟨s, hs, fun x _ ↦ ?_⟩
  choose d hd hdx using fun i ↦ hf (ofUpperSet (x i))
  let y (i : I) := toUpperSet (⟨d i, hd i⟩ : D)
  obtain ⟨j, hj, hy⟩ := mem_iUnion₂.mp (hs' (mem_image_of_mem _ (mem_univ y)))
  exact mem_iUnion₂.mpr ⟨j, hj, upper (ho j) hdx hy⟩

theorem lower_sequence [Nonempty A] (h : SmallCoinit A) :
    ∃ a : ℕ → A, ∀ b, ∃ n, ∀ m ≥ n, a m ≤ b := by
  obtain ⟨s, hs, hf⟩ := h
  obtain ⟨b, hb, -⟩ := hf (Classical.arbitrary A)
  obtain ⟨f, he⟩ := hs.exists_eq_range ⟨b, hb⟩
  choose a ha using fun n ↦ ((finite_Iic n).image f).bddBelow
  refine ⟨a, fun b ↦ ?_⟩
  obtain ⟨c, hc, hcb⟩ := hf b
  obtain ⟨n, rfl⟩ := (he ▸ hc : c ∈ range f)
  exact ⟨n, fun m hm ↦ (ha m (mem_image_of_mem _ hm)).trans hcb⟩

end TopologyByExample.RayPowers
