/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Definability.Uniform
public import TopologyByExample.Forcing.TreePoset.Poset

/-!
# A uniform definition of the poset

One first-order formula without parameters defines the order of the tree poset in every
transitive model. So the poset can be evaluated over the successive models of an iteration.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.TreePoset

open TransitiveModel

/-- The set of nodes is uniformly definable. -/
theorem uniform_nodes : Uniform.{u} fun V _ ρ ↦ ρ 0 = nodes V := by
  refine .eq_value (fun _ ↦ nodes_mem) ((uniform_tree.and (.bounded (.bex 0
    (PureDelta0.isPair 1 0 2)))).ex.of_iff fun V _ ρ _ ↦ ?_)
  rw [mem_nodes]
  constructor
  · rintro ⟨T, hT, h, x, hx, he⟩
    exact ⟨T, mem_trees.mpr ⟨hT, h⟩, x, hx, he⟩
  · rintro ⟨T, hT, x, hx, he⟩
    exact ⟨T, (mem_trees.mp hT).1, (mem_trees.mp hT).2, x, hx, he⟩

/-- The set of finite sets of nodes is uniformly definable. -/
theorem uniform_fins : Uniform.{u} fun V _ ρ ↦ ρ 0 = fins V := by
  refine .eq_value (fun _ ↦ fins_mem) ((Uniform.subst (fun _ ↦ nodes_mem) uniform_nodes
    ((Uniform.bounded (PureDelta0.subset 1 0)).and
      (uniform_finite.reindex (fun _ ↦ 1)))).of_iff fun V _ ρ hρ ↦ ?_)
  rw [fins, mem_b3FinSubsetsIn nodes_mem]
  exact ⟨fun h ↦ ⟨hρ 0, h⟩, fun h ↦ h.2⟩

/-- The set of promises is uniformly definable. -/
theorem uniform_proms : Uniform.{u} fun V _ ρ ↦ ρ 0 = proms V := by
  have h : PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦ (∀ z ∈ ρ 2, ∃ β ∈ ρ 0, ∃ s ∈ ρ 1,
      z = ZFSet.pair β s) ∧ ∀ β ∈ ρ 0, ∀ s ∈ ρ 1, ZFSet.pair β s ∈ ρ 2 → (∀ c ∈ s, Lev c β) ∧
        ∀ γ ∈ ρ 0, β ⊆ γ → ∃ t ∈ ρ 1, ZFSet.pair γ t ∈ ρ 2 ∧ Above t s) :=
    (PureDelta0.ball 2 (.bex 1 (.bex 3 (PureDelta0.isPair 1 0 2)))).and
      (pureDelta0_isPromise 0 1 2)
  refine .eq_value (fun _ ↦ proms_mem) ((Uniform.subst (fun _ ↦ fins_mem) uniform_fins
    (Uniform.subst (fun _ ↦ aleph1In_mem) uniform_aleph1 (.bounded h))).of_iff fun V _ ρ hρ ↦ ?_)
  rw [mem_proms]
  refine ⟨fun ⟨h₁, h₂⟩ ↦ ⟨hρ 0, fun z hz ↦ ZFSet.mem_prod.mpr (h₁ z hz), h₂⟩,
    fun ⟨_, h₁, h₂⟩ ↦ ⟨fun z hz ↦ ZFSet.mem_prod.mp (h₁ hz), h₂⟩⟩

/-- The set of conditions is uniformly definable. -/
theorem uniform_conds : Uniform.{u} fun V _ ρ ↦ ρ 0 = conds V := by
  have h : PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦ ρ 6 = ZFSet.pair (ρ 1) (ρ 0) ∧
      ρ 1 ⊆ ρ 5 ∧ ρ 0 ⊆ ρ 4 ∧
      (∀ c ∈ ρ 1, ∀ d ∈ ρ 1, NodeLe c d → c = d) ∧ (∀ c ∈ ρ 1, ∃ Z ∈ ρ 0, Watches Z c) ∧
      ∃ α ∈ ρ 2, (∀ c ∈ ρ 1, LevLe c α) ∧ ∀ Z ∈ ρ 0, ∀ E ∈ ρ 3, ∃ s ∈ ρ 3,
        ZFSet.pair α s ∈ Z ∧ (∀ c ∈ s, c ∉ E) ∧ Free s (ρ 1)) :=
    (PureDelta0.isPair 1 0 6).and ((PureDelta0.subset 1 5).and ((PureDelta0.subset 0 4).and
      ((PureDelta0.ball 1 (PureDelta0.ball 2 ((pureDelta0_nodeLe 1 0).imp
        (PureDelta0.eq 1 0)))).and ((PureDelta0.ball 1 (PureDelta0.bex 1
          (pureDelta0_watches 0 1))).and (PureDelta0.bex 2 ((PureDelta0.ball 2
            (pureDelta0_levLe 0 1)).and (pureDelta0_spread 4 2 1 0)))))))
  refine .eq_value (fun _ ↦ conds_mem) ((Uniform.subst (fun _ ↦ nodes_mem) uniform_nodes
    (Uniform.subst (fun _ ↦ proms_mem) uniform_proms (Uniform.subst (fun _ ↦ fins_mem) uniform_fins
      (Uniform.subst (fun _ ↦ aleph1In_mem) uniform_aleph1 (((uniform_countable.reindex
        (fun _ ↦ 1)).and (uniform_countable.and (.bounded h))).ex.ex))))).of_iff fun V _ ρ _ ↦ ?_)
  constructor
  · rintro ⟨a, ha, F, hF, hac, hFc, he, han, hFp, h⟩
    rw [show ρ 0 = ZFSet.pair a F from he]
    exact pair_mem_conds.mpr ⟨⟨ha, han, hac⟩, ⟨hF, hFp, hFc⟩, h⟩
  · intro hp
    obtain ⟨a, F, he⟩ := exists_of_mem_conds hp
    obtain ⟨⟨ha, han, hac⟩, ⟨hF, hFp, hFc⟩, h⟩ := pair_mem_conds.mp (he ▸ hp)
    exact ⟨a, ha, F, hF, hac, hFc, he, han, hFp, h⟩

/-- **Uniform definability.** One formula without parameters defines the order of the poset in
every transitive model. -/
theorem uniform_le : Uniform.{u} fun V _ ρ ↦ (treePoset V).Le (ρ 0) (ρ 1) :=
  (Uniform.subst (fun _ ↦ conds_mem) uniform_conds (.bounded ((PureDelta0.mem 1 0).and
    ((PureDelta0.mem 2 0).and (pureDelta0_condLe 1 2))))).of_iff fun _ _ _ _ ↦ le_iff.symm

end TopologyByExample.Forcing.TreePoset
