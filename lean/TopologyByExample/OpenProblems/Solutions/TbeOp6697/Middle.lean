/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp6697
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard01
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard02
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard03
import TopologyByExample.Theorems.CountableChainCondition
import TopologyByExample.Theorems.EngelkingIntegration

/-!
# Further properties of the realcompact rigid tree

This file was written by Codex (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions.TbeOp6697.Middle

open FrontierMined LargeRigidTree

private abbrev Index := ℝ × Set ℝ
private abbrev X := Space Index
private theorem no_lindelof : ¬LindelofSpace X := not_lindelof Index
private theorem no_ccc :
    ¬∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  not_ccc Index
private theorem tree_size : Cardinal.mk X = 2 ^ Cardinal.continuum := by
  rw [cardinality]
  unfold Index
  rw [Cardinal.mk_prod, Cardinal.mk_set, Cardinal.mk_real]
  rw [Cardinal.lift_id, Cardinal.lift_id]
  exact Cardinal.mul_eq_right (Cardinal.aleph0_lt_continuum.le.trans (Cardinal.cantor _).le)
    (Cardinal.cantor _).le (Cardinal.aleph0_pos.trans Cardinal.aleph0_lt_continuum).ne'

private theorem tree_realcompact : RealcompactSpace X :=
  realcompactSpace_of_submetrizableSpace_of_completelyRegularSpace_of_mk_le_two_pow_continuum
    tree_size.le

private theorem no_small_weight : ¬WeightAtMostContinuum X := by
  intro h
  obtain ⟨B, hb, hc⟩ := h.out
  let f : Set ℝ → X := fun s ↦ [(((0 : ℝ), s), ((0 : ℝ), s), 0)]
  let S := Set.range f
  have hrow : ∀ x ∈ S, row x ≤ 1 := by rintro _ ⟨s, rfl⟩; exact Nat.le_refl 1
  have choose_basic (s : Set ℝ) : ∃ V ∈ B, f s ∈ V ∧ V ⊆ (S \ {f s})ᶜ :=
    hb.exists_subset_of_mem_open (by simp)
      (isClosed_of_bounded 1 (S := S \ {f s}) fun x hx ↦ hrow x hx.1).isOpen_compl
  choose V hv hm hsub using choose_basic
  have hi : Function.Injective (fun s ↦ (⟨V s, hv s⟩ : B)) := by
    intro s t e
    have e' : V s = V t := congrArg Subtype.val e
    have eq : f s = f t := by
      by_contra ne
      exact hsub t (e' ▸ hm s) ⟨Set.mem_range_self _, ne⟩
    exact congrArg (fun x : Index × Index × ℕ ↦ x.1.2) (List.cons.inj eq).1
  have hh := (Cardinal.mk_le_of_injective hi).trans hc
  rw [Cardinal.mk_set, Cardinal.mk_real] at hh
  exact (Cardinal.cantor _).not_ge hh

private theorem has_rigid : RigidSpace X := inferInstance

private theorem no_separable : ¬(SeparableSpace X) := by
  intro h
  apply no_ccc
  exact countableChainCondition_of_separableSpace

/-- TBE-OP-7201 follows from the realcompact rigid tree. -/
theorem op7201 : Curated100Frontier7201 :=
  ⟨X, inferInstance, tree_realcompact, has_rigid, no_separable⟩

/-- TBE-OP-7256 follows from the realcompact rigid tree. -/
theorem op7256 : Curated100Frontier7256 :=
  ⟨X, inferInstance, tree_realcompact, has_rigid, no_small_weight⟩

/-- TBE-OP-7369 follows from the realcompact rigid tree. -/
theorem op7369 : Curated100Frontier7369 :=
  ⟨X, inferInstance, tree_realcompact, has_rigid, no_ccc⟩

/-- TBE-OP-8253 follows from the realcompact rigid tree. -/
theorem op8253 : Curated100Frontier8253 :=
  ⟨X, inferInstance, tree_realcompact, has_rigid, no_lindelof⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp6697.Middle
