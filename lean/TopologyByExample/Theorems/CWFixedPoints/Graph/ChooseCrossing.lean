/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CWFixedPoints.Transfer.Accept
public import TopologyByExample.Theorems.CWFixedPoints.Graph.Reach
public import TopologyByExample.Theorems.CWFixedPoints.Graph.Crossing

/-!
# Choosing crossings inside accessible intervals

A common interval of access allows an arbitrary pair of opposite signs
with either assignment of the signs to the two recipients. One interval
accessible to a single recipient suffices for the final crossing.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

open Set Filter Topology
open scoped unitInterval

namespace TopologyByExample.FixedPointIndex.Tower

variable {X : Type} [TopologicalSpace X] [T2Space X] {n : ℕ} {T : Tower X n}
  {i j : Fin n} {e : C(ℝ, X)}

theorem crossing {a x q c : ℝ} (hx : x ∈ reach e (T.wall i))
    (ha : a < x) (hxq : x < q) (hq : q ≤ 1) (hc : q < c) :
    ∃ A : Crossing, A.q = q ∧ A.c = c ∧ a < A.path 0 ∧ T.accepts i (e.comp A.path) := by
  obtain ⟨U, hu, hU⟩ := T.accepts_near i (e x)
  have hn := e.continuous.continuousAt.preimage_mem_nhds hu
  obtain ⟨b, z, hb, hs, he⟩ := (runs_of_mem hx (inter_mem
    (Ioo_mem_nhds ha hxq) (inter_mem (isOpen_Ioo.mem_nhds hx.1) hn))).oriented
  obtain ⟨l, hl, hl'⟩ := exists_between hb
  obtain ⟨r, hr, hr'⟩ := exists_between hl'
  obtain ⟨s, hs', hs''⟩ := exists_between hc
  let A : Crossing := ⟨b, fun t ↦ (hs t).2.1, l, r, q, s, c,
    hl, hr, hr', (hs 1).1.2, hq, hs', hs''⟩
  exact ⟨A, rfl, rfl, (hs 0).1.1,
    hU _ (range_subset_iff.mpr fun t ↦ (hs t).2.2) ⟨z, he⟩⟩

theorem crossing_in {x : ℝ} (hi : x ∈ reach e (T.wall i)) (hj : x ∈ reach e (T.wall j))
    {W : Set ℝ} (hw : W ∈ 𝓝 x) :
    ∃ A : Crossing, A.zone ⊆ W ∧ A.q < 1 ∧ T.accepts j (e.comp A.path) ∧
      T.accepts i (ContinuousMap.const I (e A.q)) := by
  obtain ⟨a, c, ⟨ha, hc⟩, hs⟩ := mem_nhds_iff_exists_Ioo_subset.mp
    (inter_mem hw ((open_reach _ _).mem_nhds hi))
  obtain ⟨y, hy, hy'⟩ := exists_between hc
  have hyi := (hs (show y ∈ Ioo a c from ⟨ha.trans hy, hy'⟩)).2
  obtain ⟨b, z, -, hb, h⟩ := runs_of_mem hyi (Ioo_mem_nhds hy hy')
  have hq := (hs (show b 0 ∈ Ioo a c from ⟨ha.trans (hb 0).1, (hb 0).2⟩)).2.1.2
  obtain ⟨A, h₁, h₂, h₃, h₄⟩ := crossing hj ha (hb 0).1 hq.le (hb 0).2
  refine ⟨A, ?_, h₁.trans_lt hq, h₄, ?_⟩
  · exact fun t ht ↦ (hs ⟨h₃.trans ht.1, ht.2.trans_eq h₂⟩).1
  rw [h₁]
  exact T.accepts_const i ⟨z 0, h 0⟩

theorem crossing_last {x r : ℝ} (hi : x ∈ reach e (T.wall i)) (hr : r < x) :
    ∃ A : Crossing, A.zone ⊆ Ioi r ∧ A.q = 1 ∧ T.accepts i (e.comp A.path) := by
  obtain ⟨A, h₁, -, h₂, h₃⟩ := crossing hi hr hi.1.2 le_rfl one_lt_two
  exact ⟨A, fun _ h ↦ h₂.trans h.1, h₁, h₃⟩

end TopologyByExample.FixedPointIndex.Tower
