/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.LeafBundle001
import all TopologyByExample.Spaces.LeafBundle001
import TopologyByExample.Theorems.SparseTwin031

/-!
# Torsion-free integral homology of a countable wedge

Each finite stage is covered by open sets homotopy equivalent to the previous
stage and one further copy of the space. Their overlap is contractible.
Mayer–Vietoris preserves torsion-freeness at each step. Each singular homology
class comes from some finite stage, and each such stage is a retract.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

namespace TopologyByExample.IndependentProjection

open CWComplexes CountableWedge

private theorem torsionFree_union {Y : Type} [TopologicalSpace Y] {U V : Set Y}
    (hu : IsOpen U) (hv : IsOpen V) (hc : U ∪ V = Set.univ)
    (ha : TorsionFreeHomologySpace U) (hb : TorsionFreeHomologySpace V)
    [ContractibleSpace (U ∩ V : Set Y)] : TorsionFreeHomologySpace Y := by
  have := contractible_acyclic (X := (U ∩ V : Set Y))
  have hi := acyclic_torsionFreeHomology (X := (U ∩ V : Set Y))
  refine ⟨fun n x k hk he ↦ ?_⟩
  cases n with
  | zero => exact singularHomology_zero_torsionFree x k hk he
  | succ m =>
    have hz : mayerVietorisBoundary ℤ hu hv hc m x = 0 :=
      hi.out _ _ k hk (by rw [← map_nsmul, he, map_zero])
    obtain ⟨y, rfl⟩ := (mayerVietoris_exact_right ℤ hu hv hc m x).mp hz
    have hy : k • y = 0 := by
      obtain ⟨z, hz⟩ := (mayerVietoris_exact_mid ℤ hu hv hc (m + 1) (k • y)).mp
        (by rw [map_nsmul, he])
      have := contractible_singularHomology_subsingleton ℤ (X := (U ∩ V : Set Y))
        (Nat.succ_pos m)
      rw [← hz, Subsingleton.elim z 0, map_zero]
    have hy' : y = 0 := Prod.ext (ha.out _ _ k hk (congrArg Prod.fst hy))
      (hb.out _ _ k hk (congrArg Prod.snd hy))
    rw [hy', map_zero]

variable {X : Type} [TopologicalSpace X] {b : X}

private theorem torsionFree_stage (gb : GoodBasepoint X b) (h : TorsionFreeHomologySpace X)
    (N : ℕ) : TorsionFreeHomologySpace (stage (x₀ := b) N) := by
  induction N with
  | zero =>
    have : Subsingleton (stage (x₀ := b) 0) := by
      have glue (w : stage (x₀ := b) 0) : w.val = .glue := by
        obtain ⟨_ | ⟨n, y⟩, hw⟩ := w
        · rfl
        exact (Nat.not_lt_zero n hw).elim
      exact ⟨fun x y ↦ Subtype.ext ((glue x).trans (glue y).symm)⟩
    exact subsingleton_torsionFreeHomology
  | succ N ih =>
    have := stageUV_contractible gb N
    exact torsionFree_union (isOpen_stageU gb N) (isOpen_stageV gb N) (stageU_union_stageV gb N)
      ((torsionFreeHomologySpace_iff_of_homotopyEquiv (stageUHomotopyEquiv gb N)).mpr ih)
      ((torsionFreeHomologySpace_iff_of_homotopyEquiv (stageVHomotopyEquiv gb N)).mpr h)

/-- A countable wedge at a point with a strongly contractible open neighbourhood
preserves torsion-free integral homology. -/
theorem torsionFree_countableWedge [T1Space X] (gb : GoodBasepoint X b)
    (h : TorsionFreeHomologySpace X) : TorsionFreeHomologySpace (CountableWedge X b) := by
  refine ⟨fun n x k hk he ↦ ?_⟩
  cases n with
  | zero => exact singularHomology_zero_torsionFree x k hk he
  | succ m =>
    obtain ⟨N, y, hy⟩ := exists_stage_preimage ℤ m x
    let s : C(stage (x₀ := b) N, CountableWedge X b) := ⟨Subtype.val, continuous_subtypeVal⟩
    let r : C(CountableWedge X b, stage (x₀ := b) N) :=
      ⟨stageRetract N, continuous_stageRetract N⟩
    have hrs : r.comp s = ContinuousMap.id _ := by
      apply ContinuousMap.ext
      rintro ⟨w, hw⟩
      change stageRetract N w = _
      cases w with
      | glue => rfl
      | branch n a =>
        have hn : n < N := hw
        simp only [stageRetract, hn, ↓reduceDIte, ContinuousMap.id_apply]
    have hx : singularHomologyMap ℤ r (m + 1) x = y := by
      have hh := congrArg (fun f ↦ f y) (singularHomologyMap_comp ℤ r s (m + 1))
      rw [hrs, singularHomologyMap_id] at hh
      rw [← hy]
      exact hh.symm
    have hy0 := (torsionFree_stage gb h N).out _ y k hk (by rw [← hx, ← map_nsmul, he, map_zero])
    rw [← hy, hy0, map_zero]

end TopologyByExample.IndependentProjection
