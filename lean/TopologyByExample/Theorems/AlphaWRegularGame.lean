/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaWRegularTrace
public import TopologyByExample.Theorems.AlphaTypeOneAvoid
import all TopologyByExample.Theorems.AlphaTypeOneAvoid
import all TopologyByExample.Theorems.PointGames

/-!
# The W-game at infinity

The game at ordinary points takes place in the open copy of the original
space. At infinity use a point-countable open cover with compact
closures. To construct the strategy,
schedule the tests for all members containing an earlier reply.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace OnePoint

namespace TopologyByExample.WSpace

variable {X : Type*} [TopologicalSpace X]

/-- The ordinary subspace inherits neighbourhood strategies. -/
theorem of_onePoint [WSpace (OnePoint X)] : WSpace X :=
  of_inducing isOpenEmbedding_coe.isInducing

variable [h : WSpace X]

/-- A strategy at infinity suffices. -/
theorem onePoint_of_strategy (U : (n : ℕ) → (Fin n → OnePoint X) → Set (OnePoint X))
    (hu : ∀ n t, U n t ∈ 𝓝 ∞)
    (hw : ∀ s : ℕ → OnePoint X, (∀ n, s n ∈ U n (past s n)) → Tendsto s atTop (𝓝 ∞)) :
    WSpace (OnePoint X) := by
  constructor
  intro y
  induction y using OnePoint.rec with
  | infty => exact ⟨U, hu, hw⟩
  | coe x =>
    let f : OnePoint X → X := fun z ↦ Option.getD z x
    obtain ⟨V, hv, hw⟩ := h.out x
    refine ⟨fun n t ↦ (↑) '' V n (f ∘ t), fun n t ↦
      isOpenEmbedding_coe.isOpenMap.image_mem_nhds (hv n _), fun s hs ↦ ?_⟩
    have ht : Tendsto (f ∘ s) atTop (𝓝 x) := by
      apply hw
      intro n
      obtain ⟨z, hz, he⟩ := hs n
      change f (s n) ∈ V n (f ∘ past s n)
      rw [← he]
      exact hz
    refine ((OnePoint.continuous_coe.tendsto x).comp ht).congr
      (fun n ↦ ?_)
    obtain ⟨z, -, he⟩ := hs n
    change (↑(f (s n)) : OnePoint X) = s n
    rw [← he]
    rfl

/-- Each earlier reply contributes a countable list of tests, one
for each relatively compact open set of the refinement containing it. -/
theorem onePoint_meta [LocallyRelativelyCompactSpace X] [MetaLindelofSpace X] :
    WSpace (OnePoint X) := by
  obtain ⟨V, hv, hc, hp⟩ := Alpha.point_countable_cover (X := X)
  choose E he hm using fun x : OnePoint X ↦ Alpha.enumerate_hits hv hp (countable_singleton x)
  let U (n : ℕ) (t : Fin n → OnePoint X) :=
    ⋂ j : Fin n × Fin (n + 1), E (t j.1) j.2
  refine onePoint_of_strategy U (fun _ _ ↦ iInter_mem.mpr fun _ ↦ he _ _) fun s hs ↦ ?_
  have avoid (A : Set X) (ha : A ∈ V) : ∀ᶠ n in atTop, s n ∉ (↑) '' A := by
    by_cases hm' : ∃ i, s i ∈ (↑) '' A
    · obtain ⟨i, hi⟩ := hm'
      obtain ⟨k, hk⟩ := hm (s i) A ha ⟨_, rfl, hi⟩
      filter_upwards [eventually_gt_atTop i, eventually_ge_atTop k] with n hi' hk'
      exact hk (mem_iInter.mp (hs n) (⟨i, hi'⟩, ⟨k, Nat.lt_succ_of_le hk'⟩))
    exact Eventually.of_forall fun i h ↦ hm' ⟨i, h⟩
  refine tendsto_def.mpr fun W hw ↦ ?_
  obtain ⟨K, hk, hK⟩ := hasBasis_nhds_infty.mem_iff.mp hw
  rw [sUnion_eq_biUnion] at hc
  obtain ⟨F, hf, hfin, hcover⟩ := hk.2.elim_finite_subcover_image (fun A hA ↦ (hv A hA).1)
    (hc ▸ subset_univ K)
  have h : (⋂ A ∈ F, {n | s n ∉ (↑) '' A}) ∈ atTop :=
    (biInter_mem hfin).mpr fun A ha ↦ avoid A (hf ha)
  filter_upwards [h] with n hn
  apply hK
  cases e : s n with
  | infty => exact .inr rfl
  | coe x =>
    refine .inl ⟨x, fun hx ↦ ?_, rfl⟩
    obtain ⟨A, ha, hxa⟩ := mem_iUnion₂.mp (hcover hx)
    exact mem_iInter₂.mp hn A ha ⟨x, hxa, e.symm⟩

end TopologyByExample.WSpace
