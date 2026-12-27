/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.IncidentTwinBounded
public import TopologyByExample.Spaces.IncidentTwinUltranormal

/-!
# Countable paracompactness via clopen lifts

Expand the old traces of decreasing closed sets by clopens.
Excluding low vertices absent from the corresponding closed
set keeps the intersection of the lifts empty.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.IncidentTwins.Graph

open Set Space

variable (G : Graph)

theorem old_expansions (hs : G.base.Selective) (F : ℕ → Set G.base.Space)
    (hf : ∀ n, IsClosed (F n)) (ha : Antitone F) (he : ⋂ n, F n = ∅) :
    ∃ V : ℕ → Set G.base.Space, (∀ n, IsClopen (V n)) ∧
      (∀ n, F n ⊆ V n) ∧ ⋂ n, V n = ∅ := by
  obtain ⟨W, hw, hp, hc⟩ := G.base.refinement hs hf he
  obtain ⟨U, hu, -⟩ := hc (G.base.lower default)
  obtain ⟨u, rfl⟩ := hw.exists_eq_range ⟨U, hu⟩
  let S := fun n ↦ {i | i ≤ n ∧ Disjoint (u i) (F n)}
  let V := fun n ↦ (⋃ i ∈ S n, u i)ᶜ
  refine ⟨V, fun n ↦ ?_, fun n x hx h ↦ ?_, eq_empty_of_forall_notMem fun x hx ↦ ?_⟩
  · have hh : (S n).Finite := (finite_Iic n).subset fun _ h ↦ h.1
    exact (hh.isClopen_biUnion fun i _ ↦ (hp _ (mem_range_self i)).1).compl
  · obtain ⟨i, hi, hxi⟩ := mem_iUnion₂.mp h
    exact disjoint_left.mp hi.2 hxi hx
  obtain ⟨_, ⟨i, rfl⟩, hxi⟩ := hc x
  obtain ⟨j, hj⟩ := (hp _ (mem_range_self i)).2
  exact mem_iInter.mp hx (max i j) (mem_iUnion₂.mpr
    ⟨i, ⟨le_max_left _ _, hj.mono_right (ha (le_max_right i j))⟩, hxi⟩)

theorem countably_paracompact (hs : G.base.Selective) : CountablyParacompactSpace G.Space := by
  apply countablyParacompactSpace_of_exists_open_iInter_closure_eq_empty
  intro F hf ha he
  obtain ⟨V, hv, h₁, h₂⟩ := G.old_expansions hs (fun n ↦ old ⁻¹' F n)
    (fun n ↦ (hf n).preimage G.continuous_old) (fun _ _ h ↦ preimage_mono (ha h))
    (by rw [← preimage_iInter, he, preimage_empty])
  choose W hw ht hw₁ hw₂ using fun n ↦ G.constrained (hv n) (G.common_countable hs (hv n))
    (hf n) (G.low_closed (n := n) (S := G.low n \ F n) sdiff_subset)
    (disjoint_left.mpr fun _ hx hy ↦ hy.2 hx) (h₁ n)
    (fun x h ↦ (G.old_not_low x n h.1).elim)
  refine ⟨W, fun n ↦ (hw n).2, hw₁, eq_empty_of_forall_notMem fun x hx ↦ ?_⟩
  have hh (n) : x ∈ W n := (hw n).1.closure_eq ▸ mem_iInter.mp hx n
  cases x with
  | old x =>
    exact notMem_empty x (h₂ ▸ mem_iInter.mpr fun n ↦ (ht n).symm ▸ hh n)
  | node e i =>
    refine notMem_empty (node e i) (he ▸ mem_iInter.mpr fun n ↦ ?_)
    let k := max n (G.level e + 1)
    apply ha (show n ≤ k from le_max_left _ _)
    exact Classical.byContradiction fun h ↦
      hw₂ k ⟨⟨e, i, rfl, lt_of_lt_of_le (Nat.lt_succ_self _) (le_max_right _ _)⟩, h⟩ (hh k)

end TopologyByExample.IncidentTwins.Graph
