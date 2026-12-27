/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.LeftExtraGaps
public import TopologyByExample.Spaces.LeftDeletionCategory

/-!
# Disjoint layers accumulating from below

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Function Filter

namespace TopologyByExample.LeftDeletion.Line

namespace RightGaps

variable {A : Set ℝ}

theorem translate (h : RightGaps A) (d : ℝ) :
    RightGaps ((fun x ↦ x + d) ⁻¹' A) := by
  intro x
  obtain ⟨b, hb, ht⟩ := mem_nhdsGT_iff_exists_Ioo_subset.mp (h (x + d))
  exact mem_nhdsGT_iff_exists_Ioo_subset.mpr
    ⟨b - d, lt_sub_iff_add_lt.mpr hb, fun y hy ↦
      ht ⟨add_lt_add_left hy.1 d, lt_sub_iff_add_lt.mp hy.2⟩⟩

theorem shifts (h : RightGaps A) {d : ℕ → ℝ} (hp : ∀ n, 0 < d n)
    (hd : Tendsto d atTop (𝓝 0)) :
    RightGaps (⋃ n, (fun x ↦ x + d n) ⁻¹' A) := by
  intro x
  obtain ⟨b, hb, ht⟩ := mem_nhdsGT_iff_exists_Ioo_subset.mp (h x)
  obtain ⟨c, hc, hc'⟩ := exists_between hb
  obtain ⟨N, hn⟩ := eventually_atTop.mp (hd.eventually (gt_mem_nhds (sub_pos.mpr hc')))
  have hm : (⋂ n ∈ Iio N, ((fun x ↦ x + d n) ⁻¹' A)ᶜ) ∈ 𝓝[>] x :=
    (biInter_mem (finite_Iio N)).mpr fun n _ ↦ h.translate (d n) x
  have hu : Ioo x c ∈ 𝓝[>] x := mem_nhdsGT_iff_exists_Ioo_subset.mpr ⟨c, hc, le_rfl⟩
  filter_upwards [hu, hm] with y hy hy'
  intro he
  obtain ⟨n, he'⟩ := mem_iUnion.mp he
  rcases lt_or_ge n N with hn' | hn'
  · exact mem_iInter₂.mp hy' n hn' he'
  exact ht (show y + d n ∈ Ioo x b from
    ⟨hy.1.trans (lt_add_of_pos_right _ (hp n)), by linarith [hn n hn', hy.2]⟩) he'

/-- Translate the old set to the left by distances missing its difference set. -/
theorem next_layer (h : RightGaps A) :
    ∃ B : Set ℝ, RightGaps B ∧ Disjoint A B ∧ A ⊆ closure B := by
  obtain ⟨u, -, hu, ht⟩ := exists_seq_strictAnti_tendsto (0 : ℝ)
  have hc := h.countable.image2 h.countable (fun x y ↦ x - y)
  have hd (n : ℕ) : ∃ d ∈ Ioo (0 : ℝ) (u n), d ∉ image2 (fun x y ↦ x - y) A A := by
    apply not_subset.mp
    exact fun e ↦ not_isMeagre_of_isOpen isOpen_Ioo (nonempty_Ioo.mpr (hu n))
      (meagre_of_countable (hc.mono e))
  choose d hp he using hd
  have h₀ : Tendsto d atTop (𝓝 0) :=
    tendsto_of_tendsto_of_tendsto_of_le_of_le tendsto_const_nhds ht
      (fun i ↦ (hp i).1.le) (fun i ↦ (hp i).2.le)
  refine ⟨_, h.shifts (fun i ↦ (hp i).1) h₀, disjoint_left.mpr ?_, ?_⟩
  · intro x hx hx'
    obtain ⟨n, hn⟩ := mem_iUnion.mp hx'
    exact he n ⟨x + d n, hn, x, hx, add_sub_cancel_left _ _⟩
  intro x hx
  have ht' : Tendsto (fun n ↦ x - d n) atTop (𝓝 x) := by
    simpa using (tendsto_const_nhds (x := x)).sub h₀
  apply mem_closure_of_tendsto ht'
  exact Eventually.of_forall fun n ↦ mem_iUnion.mpr ⟨n,
    show x - d n + d n ∈ A by simpa using hx⟩

end RightGaps

end TopologyByExample.LeftDeletion.Line
