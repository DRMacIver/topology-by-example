/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Iteration.Iterand.Mix
public import TopologyByExample.Forcing.NoNewReals.ClosedStep

/-!
# Mixing tree stages and directed unions

Use Jensen's tree poset off a set of coordinates. On that set it suffices to
give chain masters and a union argument at the heights in one stationary set.
The two orders may use different names for their largest conditions.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

universe u

namespace TopologyByExample.Forcing.NoNewReals

open TransitiveModel ProperIteration CaptureIteration TreePoset

variable {M : CTM.{u}} {κ I T a b : ZFSet.{u}} {A B : CSIterSpec M κ}

/-- A table of top names for two types of stages, each with a constant name. -/
theorem topName_mix (hI : I ∈ M.carrier) (ha : a ∈ M.carrier) (hb : b ∈ M.carrier)
    (hA : ∀ ξ ∈ κ, ∀ P L, A.stageQone ξ P L = a)
    (hB : ∀ ξ ∈ κ, ∀ P L, B.stageQone ξ P L = b) :
    TopName (mix A B hI) (ZFSet.prod I {a} ∪ ZFSet.prod (κ \ I) {b}) := by
  have hor {x y} (h : ZFSet.pair x y ∈ ZFSet.prod I {a} ∪ ZFSet.prod (κ \ I) {b}) :
      (x ∈ I ∧ y = a) ∨ (x ∉ I ∧ y = b) := by
    simp only [ZFSet.mem_union, ZFSet.pair_mem_prod, ZFSet.mem_singleton, ZFSet.mem_sdiff] at h
    exact h.imp id fun h ↦ ⟨h.1.2, h.2⟩
  refine ⟨union_mem (prod_mem hI (singleton_mem ha))
    (prod_mem (sdiff_mem A.κ_mem hI) (singleton_mem hb)), ⟨?_, ?_⟩, ?_⟩
  · intro z hz
    rcases ZFSet.mem_union.mp hz with hz | hz <;>
      obtain ⟨x, -, y, -, he⟩ := ZFSet.mem_prod.mp hz <;> exact ⟨x, y, he⟩
  · intro x y z hy hz
    rcases hor hy with ⟨hi, rfl⟩ | ⟨hi, rfl⟩ <;>
      rcases hor hz with ⟨hj, rfl⟩ | ⟨hj, rfl⟩
    exacts [rfl, (hj hi).elim, (hi hj).elim, rfl]
  · intro ξ hξ
    rw [csIterStageQ_Qone, ZFSet.mem_union]
    by_cases h : ξ ∈ I
    · simp only [mix, ite_eq_left h, hA ξ hξ]
      exact .inl (ZFSet.pair_mem_prod.mpr ⟨h, ZFSet.mem_singleton.mpr rfl⟩)
    · simp only [mix, ite_eq_right h, hB ξ hξ]
      exact .inr (ZFSet.pair_mem_prod.mpr
        ⟨ZFSet.mem_sdiff.mpr ⟨hξ, h⟩, ZFSet.mem_singleton.mpr rfl⟩)

/-- The mixed iteration adds no countable subsets of ground sets. For each
non-tree coordinate the local proofs may use the original stage definitions. -/
theorem noNew_mix_tree (A : CSIterSpec M κ) (hI : I ∈ M.carrier)
    (ha : a ∈ M.carrier) (hA : ∀ ξ ∈ κ, ∀ P L, A.stageQone ξ P L = a)
    (hT : IsStationaryIn M.carrier T) (R : Requirement.{u}) :
    let S := mix A (iterSpec M A.κ_mem A.κ_ord) hI
    CSIterAllProper M S →
    (∀ ξ (hξ : ξ ∈ κ), SameStage S A ξ → S.stageB ξ = A.stageB ξ →
      UnionStage S R T hξ ∧ ∀ G (hG : IsGeneric (before S hξ) G),
        ChainProper ((csIterStageQ M S hξ).eval hG)) → NoNew (full S) := by
  intro S hp hu
  let o := ZFSet.prod I {a} ∪ ZFSet.prod (κ \ I) {stageOne}
  have ht : TopName S o := topName_mix hI ha stageOne_mem hA (fun _ _ _ _ ↦ rfl)
  have hstage (ξ) (hξ : ξ ∈ κ) :
      (∀ G (hG : IsGeneric (before S hξ) G), ChainProper ((csIterStageQ M S hξ).eval hG)) ∧
      ((∀ θ K, ExtendsFilters S o θ K hξ) ∨ UnionStage S R T hξ) := by
    by_cases h : ξ ∈ I
    · obtain ⟨hs, hc⟩ := hu ξ hξ (.mix_left hI h) (by simp only [S, mix, ite_eq_left h])
      exact ⟨hc, .inr hs⟩
    · have htree : TreeStage S o ξ := by
        refine ⟨ht, hp, fun hx G hG ↦ ?_⟩
        have he := mix_of_notMem hI (supplies_treePoset A.κ_mem A.κ_ord) hx h hG
        rwa [← aleph1_stage hp _ hG, orderPoset_aleph1] at he
      refine ⟨fun G hG ↦ ?_, .inl fun _ _ ↦ htree.extendsFilters hξ⟩
      rw [htree.eval hξ G hG]
      exact chainProper_treePoset
  have hc : ChainIter S o :=
    ⟨ht, hp, fun ξ hξ G hG ↦ ChainMasters.withParams ((hstage ξ hξ).1 G hG).masters⟩
  exact (hc.fusion_of_unions hT R fun ξ hξ ↦ (hstage ξ hξ).2).noNew (ZFSet.mem_insert _ _)

end TopologyByExample.Forcing.NoNewReals
