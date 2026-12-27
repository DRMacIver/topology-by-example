/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.TransversalFanUniform
public import TopologyByExample.Spaces.TransversalFanCovering

/-!
# A cutoff criterion for weakly uniform bases

Finite incidence at pairs of nodes, after trimming, suffices. Any
weakly uniform basis gives such cutoffs on the original fan.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.TransversalFans.Data

open Set Function TopologicalSpace Space

variable {K : Type} (M : Data K)

/-- A cutoff leaving each pair of nodes with only finitely many common tips. -/
def PairCuts : Prop :=
  ∃ f, ∀ u v : M.Node, u ≠ v → (M.retained f u ∩ M.retained f v).Finite

/-- Existence of a weakly uniform basis. -/
def HasWeak : Prop := ∃ B : Set (Set M.Space), IsTopologicalBasis B ∧ WeaklyUniform B

theorem pairCuts_of_weak (h : M.HasWeak) : M.PairCuts := by
  obtain ⟨B, hb, hw⟩ := h
  choose V hv hx hs using fun x ↦ hb.exists_subset_of_mem_open
    (show tip x ∈ M.basic x 0 from rfl) (M.isOpen_basic x 0)
  choose f hf using fun x ↦ basic_of_open (hb.isOpen (hv x)) (hx x)
  have hi : Injective V := by
    intro x y he
    exact tip_mem_basic.mp (hs y (he ▸ hx x))
  refine ⟨f, fun u v hne ↦ ?_⟩
  have hp := (weaklyUniform_iff B).mp hw (node u) (node v) (mt Space.node.inj hne)
  exact (hp.preimage hi.injOn).subset fun x hm ↦
    ⟨hv x, hf x (node_mem_basic.mpr hm.1), hf x (node_mem_basic.mpr hm.2)⟩

private def remaining (f : (ℕ → K) → ℕ) : M.Space → Set (ℕ → K)
  | tip x => {x}
  | node u => M.retained f u

private theorem mem_remaining {p : M.Space} {x : ℕ → K} {k : ℕ}
    {f : (ℕ → K) → ℕ} (hk : f x ≤ k) (hp : p ∈ M.basic x k) :
    x ∈ M.remaining f p := by
  cases p with
  | tip y => exact (tip_mem_basic.mp hp).symm
  | node u => exact ⟨hk.trans (node_mem_basic.mp hp).1, (node_mem_basic.mp hp).2⟩

theorem weak_iff : M.HasWeak ↔ M.PairCuts := by
  refine ⟨M.pairCuts_of_weak, ?_⟩
  rintro ⟨f, hf⟩
  let B := ⋃ k : ℕ, range (M.trim fun x ↦ max (f x) k)
  refine ⟨B, isTopologicalBasis_of_isOpen_of_nhds ?_ ?_, (weaklyUniform_iff B).mpr ?_⟩
  · intro V hv
    obtain ⟨n, p, rfl⟩ := mem_iUnion.mp hv
    exact (M.trim_open _ p).1
  · intro p V hp ho
    obtain ⟨k, _, hk⟩ := (M.cell_basis p).mem_iff.mp (ho.mem_nhds hp)
    refine ⟨_, mem_iUnion.mpr ⟨k, mem_range_self p⟩, (M.trim_open _ p).2, ?_⟩
    cases p with
    | tip x => exact (basic_mono (le_max_right _ _)).trans hk
    | node u => exact hk
  intro p q he
  obtain ⟨n, hn⟩ := M.levels p q he
  have hc : (M.remaining f p ∩ M.remaining f q).Finite := by
    cases p with
    | tip x => exact (finite_singleton _).subset inter_subset_left
    | node u =>
      cases q with
      | tip x => exact (finite_singleton _).subset inter_subset_right
      | node v => exact hf u v fun h ↦ he (congrArg node h)
  refine (hc.biUnion fun x _ ↦ (finite_Iic n).image (M.basic x)).subset ?_
  rintro _ ⟨hv, hp, hq⟩
  obtain ⟨k, (x | u), rfl⟩ := mem_iUnion.mp hv
  · exact mem_iUnion₂.mpr ⟨x, ⟨M.mem_remaining (le_max_left _ _) hp,
      M.mem_remaining (le_max_left _ _) hq⟩, _, hn _ _ hp hq, rfl⟩
  exact (he ((mem_singleton_iff.mp hp).trans (mem_singleton_iff.mp hq).symm)).elim

end TopologyByExample.TransversalFans.Data
