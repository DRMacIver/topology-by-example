/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Cardinals.Inequalities
public import TopologyByExample.OpenProblems.EncyclopediaAndHandbook
public import TopologyByExample.OpenProblems.Resolved.Helpers.GeneralLayer010
public import TopologyByExample.Theorems.SparseTwin022

/-!
# Closure cardinality in cleavable spaces under GCH

Code a subset of a closure by its image under a cleaving map and the restriction of
the map to the original set. The restriction determines the map on the closure,
where membership is recovered from the image.

This file was written by GPT-6.3 Astra (OpenAI's AI model) via Codex working under
the direction of Deklan Webster.
-/

public section

namespace TopologyByExample.OpenProblems.Resolved.CleavableGCH

open Set TopologicalSpace EncyclopediaAndHandbook
open scoped Cardinal

/-- A bound on the number of subsets of a closure using maps to a Hausdorff target. -/
theorem codes {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y] [T2Space Y]
    (h : IsCleavableOver X Y) (A : Set X) :
    (2 : Cardinal) ^ #(closure A) ≤ #(↥A → Y) * #(Set Y) := by
  choose f hf he using fun S : Set (closure A) => h (Subtype.val '' S)
  let code (S : Set (closure A)) : (↥A → Y) × Set Y :=
    (fun x => f S x, f S '' (Subtype.val '' S))
  have test (S : Set (closure A)) (x : closure A) : x ∈ S ↔ f S x ∈ (code S).2 := by
    change x ∈ S ↔ x.val ∈ f S ⁻¹' (f S '' (Subtype.val '' S))
    rw [he S]
    exact ⟨fun hx => ⟨x, hx, rfl⟩, fun ⟨_, hy, e⟩ => Subtype.val_injective e ▸ hy⟩
  rw [← Cardinal.mk_set, Cardinal.mul_def]
  apply Cardinal.mk_le_of_injective (f := code)
  intro S T e
  have agree : EqOn (f S) (f T) A := fun x hx =>
    congrFun (congrArg Prod.fst e) ⟨x, hx⟩
  ext x
  rw [test S, test T, e, agree.closure (hf S) (hf T) x.property]

/-- GCH bounds the cardinality of the closure of a set of size at most κ, where
κ also bounds the size of the target. -/
theorem closure_bound (hg : Cardinals.GCH.{0}) {X Y : Type} [TopologicalSpace X]
    [TopologicalSpace Y] [T2Space Y] (h : IsCleavableOver X Y) {A : Set X} {κ : Cardinal}
    (hi : ℵ₀ ≤ κ) (hy : #Y ≤ κ) (ha : #A ≤ κ) : #(closure A) ≤ κ := by
  have hfun : #(↥A → Y) ≤ (2 : Cardinal) ^ κ := by
    rw [← Cardinal.power_def]
    calc
      _ ≤ ((2 : Cardinal) ^ κ) ^ #A :=
        Cardinal.power_le_power_right (hy.trans (Cardinal.cantor κ).le)
      _ ≤ ((2 : Cardinal) ^ κ) ^ κ :=
        Cardinal.power_le_power_left (Cardinal.power_ne_zero _ two_ne_zero) ha
      _ = _ := by rw [← Cardinal.power_mul, Cardinal.mul_eq_self hi]
  have hset : #(Set Y) ≤ (2 : Cardinal) ^ κ := by
    rw [Cardinal.mk_set]
    exact Cardinal.power_le_power_left two_ne_zero hy
  have hlt := (Cardinal.cantor #(closure A)).trans_le
    ((codes h A).trans (mul_le_mul' hfun hset))
  rw [Cardinal.mul_eq_self (hi.trans (Cardinal.cantor κ).le), hg κ hi] at hlt
  exact Order.lt_succ_iff.mp hlt

/-- TBE-OP-4063 holds under GCH. -/
theorem small_closure (hg : Cardinals.GCH.{0}) : CleavableOverSeparableMetricClosureSizeC := by
  intro X Y _ _ _ _ _ h A ha
  let : MetricSpace Y := TopologicalSpace.metrizableSpaceMetric Y
  exact closure_bound hg h Cardinal.aleph0_le_continuum
    cardinal_mk_le_continuum_of_secondCountable_t0 ha

/-- TBE-OP-4062 holds under GCH. -/
theorem density_eq (hg : Cardinals.GCH.{0}) :
    CleavableOverSeparableMetricCardGeTwoPowCDensity := by
  intro X Y _ _ _ _ _ h hx
  let : MetricSpace Y := TopologicalSpace.metrizableSpaceMetric Y
  obtain ⟨D, hd, he⟩ := Solutions.TbeOp4715.exists_dense_mk_eq_topDensity X
  have hb := closure_bound hg h (Cardinal.aleph0_le_continuum.trans (le_max_left 𝔠 #D))
    (cardinal_mk_le_continuum_of_secondCountable_t0.trans (le_max_left _ _))
    (le_max_right _ #D)
  rw [hd.closure_eq, Cardinal.mk_univ] at hb
  rw [← he]
  exact le_antisymm ((le_max_iff.mp hb).resolve_left
    ((Cardinal.cantor _).trans_le hx).not_ge) (Cardinal.mk_subtype_le _)

end TopologyByExample.OpenProblems.Resolved.CleavableGCH
