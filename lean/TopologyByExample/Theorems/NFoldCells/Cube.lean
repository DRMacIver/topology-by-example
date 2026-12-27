/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.NFoldCells.Reduction
public import TopologyByExample.Theorems.NFoldCells.Localization
public import TopologyByExample.Theorems.PolishSpacesBrouwerDim
public import TopologyByExample.Theorems.Connectedness
public import Mathlib.Topology.UnitInterval

/-!
# Cube tests for finite-component families

Opposite faces provide the essential family of closed pairs. A contraction
of the whole cube into an arbitrary nonempty open part allows the components
of the varying compact set to be labelled throughout the parameter cube.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.NFoldCells

/-- The m-dimensional unit cube. -/
abbrev Cube (m : ℕ) := Fin m → unitInterval

/-- The pairs of opposite faces witness the required partition obstruction. -/
theorem cube_not_thin (m : ℕ) : ¬ Thin (univ : Set (Cube m)) m := by
  let A (i : Fin m) := {x : Cube m | x i = 0}
  let B (i : Fin m) := {x : Cube m | x i = 1}
  have ht : Tests A B := fun i ↦
    ⟨isClosed_eq (continuous_apply i) continuous_const,
      isClosed_eq (continuous_apply i) continuous_const,
      disjoint_left.mpr fun _ hx hy ↦ zero_ne_one ((Eq.symm hx).trans hy)⟩
  intro h
  obtain ⟨U, V, he, hc⟩ := h A B ht
  let L (i : Fin m) := (U i ∪ V i)ᶜ
  have hp (i) : IsPartitionBetween (L i) (A i) (B i) :=
    ⟨((he i).1.union (he i).2.1).isClosed_compl, U i, V i,
      (he i).1, (he i).2.1, (he i).2.2.2.2, (he i).2.2.1, (he i).2.2.2.1,
      (compl_compl _).symm⟩
  obtain ⟨x, hx⟩ := PolishSpaces.cube_partition_nonempty_iInter m L hp
  obtain ⟨i, hi⟩ := mem_iUnion.mp (hc (mem_univ x))
  exact mem_iInter.mp hx i hi

/-- Every nonempty relatively open part of the cube contains another copy
obtained by an affine contraction toward a point. -/
theorem shrink_cube {m : ℕ} {W : Set (Cube m)} (ho : IsOpen W) (hne : W.Nonempty) :
    ∃ g : Cube m → Cube m, Continuous g ∧ Injective g ∧ ∀ p, g p ∈ W := by
  obtain ⟨a, ha⟩ := hne
  let f (z : unitInterval × Cube m) (i : Fin m) := Icc.convexComb (a i) (z.2 i) z.1
  have hf : Continuous f := by
    apply continuous_pi
    intro i
    have hc : Continuous (fun z : unitInterval × Cube m ↦ (a i, z.2 i, z.1)) := by fun_prop
    exact Icc.continuous_convexComb_prod.comp hc
  have hs : ({0} ×ˢ univ) ⊆ f ⁻¹' W := by
    rintro ⟨t, x⟩ ⟨ht, -⟩
    change t = 0 at ht
    have he : f (t, x) = a := funext fun i ↦ by simp only [f, ht, Icc.convexComb_zero]
    exact show f (t, x) ∈ W from he.symm ▸ ha
  obtain ⟨U, V, hu, -, hz, hv, h⟩ :=
    generalized_tube_lemma isCompact_singleton isCompact_univ (ho.preimage hf) hs
  obtain ⟨t, ht, ht'⟩ : ∃ t ∈ U, t ≠ 0 := by
    by_contra! hc
    have he : U = {0} := Subset.antisymm (fun x hx ↦ hc x hx) hz
    have hall := IsClopen.eq_univ (show IsClopen U from
      ⟨by rw [he]; exact isClosed_singleton, hu⟩) ⟨0, hz rfl⟩
    exact one_ne_zero (hc 1 (hall.symm ▸ mem_univ _))
  refine ⟨fun x ↦ f (t, x), hf.comp (continuous_const.prodMk continuous_id),
    ?_, fun p ↦ h ⟨ht, hv (mem_univ p)⟩⟩
  intro x y e
  have ht0 : (t : ℝ) ≠ 0 := fun he ↦ ht' (Subtype.ext he)
  ext i
  have he := congrArg Subtype.val (congrFun e i)
  simp only [f, Icc.coe_convexComb] at he
  exact mul_left_cancel₀ ht0 (add_left_cancel he)

variable {X : Type*} [TopologicalSpace X] [CompactSpace X] [T2Space X] {m n : ℕ}

/-- A cube of compact sets with bounded component count has a subcube on
which disjoint ordered components vary continuously and distinguish points. -/
theorem cube_families {F : Cube m → Set X} (hv : Varies F) (hi : Injective F)
    (hc : ∀ p, IsClosed (F p)) (hne : ∀ p, (F p).Nonempty)
    (hn : 1 ≤ n) (hcov : ∀ p, Covered (F p) n) :
    ∃ k ≤ n, ∃ (H : Fin k → Set X) (G : Fin k → Cube m → Set X),
      Pairwise (fun i j ↦ Disjoint (H i) (H j)) ∧ (∀ i, Family (G i)) ∧
      (∀ i, Control univ (H i) (G i)) ∧
      (∀ x y, (∀ i, G i x = G i y) → x = y) := by
  have : LocallyConnectedSpace unitInterval := locallyConnectedSpace_of_orderTopology
  obtain ⟨k, hk, U, W, ho, hw, he⟩ := hv.localize hc hne hn hcov
  obtain ⟨g, hg, hg', hW⟩ := shrink_cube ho hw
  have h := he g hW
  let G (i : Fin k) (p : Cube m) := F (g p) ∩ closure (U i)
  have hf (i) : Family (G i) := h.family (hv.comp hg) i
  exact ⟨k, hk, fun i ↦ closure (U i), G, h.disjoint, hf,
    fun i ↦ (hf i).control fun _ ↦ inter_subset_right, h.distinguish (hi.comp hg')⟩

end TopologyByExample.NFoldCells
