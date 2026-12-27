/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.LabelSpace

/-!
# Subspaces and maps of the space of labelled points

For a function `K` we consider the closed subspace of the points `pt j i` for which the sequence in
the class of `i` has length at most `K j`. The map which moves each point `pt j i` to `pt (j + 1) i`
is a closed embedding.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Topology Function Filter

namespace TopologyByExample.OpenProblems.Resolved.MutualClosed

/-- The points whose sequence is not longer than a bound that depends on the position. -/
@[expose] def sub (K : ℕ → ℕ) : Set Pts := {w | ∀ j i, w = pt j i → (cls i).2.length ≤ K j}

theorem infty_mem_sub (K : ℕ → ℕ) : infty ∈ sub K := fun j i h ↦ (pt_ne_infty j i h.symm).elim

theorem pt_mem_sub {K : ℕ → ℕ} {j : ℕ} {i : Idx} : pt j i ∈ sub K ↔ (cls i).2.length ≤ K j := by
  refine ⟨fun h ↦ h j i rfl, fun h j' i' h' ↦ ?_⟩
  obtain ⟨rfl, rfl⟩ := pt_inj.1 h'
  exact h

theorem isClosed_sub (K : ℕ → ℕ) : IsClosed (sub K) := by
  rw [← isOpen_compl_iff, isOpen_iff_mem_nhds]
  intro w hw
  rcases w.cases with rfl | ⟨j, i, rfl⟩
  · exact (hw (infty_mem_sub K)).elim
  · obtain ⟨h1, h2, -⟩ := tendsto_pt.1 (tendsto_id (x := 𝓝 (pt j i)))
    have h3 : 0 < sc (K j + 1) (pt j i) := scale_pos_iff.2 (by
      have : ¬ (cls i).2.length ≤ K j := fun h ↦ hw (pt_mem_sub.2 h)
      omega)
    filter_upwards [h1, (h2 (K j + 1)).eventually_const_lt h3] with a ha hpos
    obtain ⟨i', h4, -⟩ := ha
    change a = _ at h4
    subst h4
    have h5 : K j + 1 ≤ (cls i').2.length := scale_pos_iff.1 hpos
    exact fun h ↦ absurd (pt_mem_sub.1 h) (by omega)

/-- The map which increases the position by one. -/
@[expose] def shift : Pts → Pts := Option.map fun p ↦ (p.1 + 1, p.2)

theorem shift_infty : shift infty = infty := rfl

theorem shift_pt (j : ℕ) (i : Idx) : shift (pt j i) = pt (j + 1) i := rfl

theorem shift_injective : Injective shift :=
  Option.map_injective fun p q h ↦ by
    have h1 := Prod.mk_inj.1 h
    exact Prod.ext (by omega) h1.2

theorem le_size_shift (w : Pts) : size w ≤ size (shift w) := by
  rcases w.cases with rfl | ⟨j, i, rfl⟩
  · exact le_rfl
  · rw [shift_pt, size_pt, size_pt]
    exact pow_le_pow_of_le_one (by norm_num) (by norm_num) (by unfold height; omega)

theorem size_shift_le (w : Pts) : size (shift w) ≤ 2 * size w := by
  rcases w.cases with rfl | ⟨j, i, rfl⟩
  · simp [shift_infty, size_infty]
  · rw [shift_pt, size_pt, size_pt]
    have h : height (cls i).1 j ≤ height (cls i).1 (j + 1) + 1 := by unfold height; omega
    have h1 : (1 / 2 : ℝ) ^ (height (cls i).1 (j + 1) + 1) ≤ (1 / 2) ^ height (cls i).1 j :=
      pow_le_pow_of_le_one (by norm_num) (by norm_num) h
    rw [pow_succ] at h1
    linarith

theorem tendsto_shift_iff {ι : Type*} {l : Filter ι} {f : ι → Pts} {w : Pts} :
    Tendsto (fun a ↦ shift (f a)) l (𝓝 (shift w)) ↔ Tendsto f l (𝓝 w) := by
  rcases w.cases with rfl | ⟨j, i, rfl⟩
  · rw [shift_infty, tendsto_infty, tendsto_infty]
    constructor
    · exact squeeze_zero (fun _ ↦ size_nonneg _) fun _ ↦ le_size_shift _
    · intro h
      have h1 := h.const_mul 2
      rw [mul_zero] at h1
      exact squeeze_zero (fun _ ↦ size_nonneg _) (fun _ ↦ size_shift_le _) h1
  · have hs (k : ℕ) (w : Pts) : sc k (shift w) = sc k w := by
      rcases w.cases with rfl | ⟨j, i, rfl⟩ <;> rfl
    have hc (k : ℕ) (w : Pts) : co k (shift w) = co k w := by
      rcases w.cases with rfl | ⟨j, i, rfl⟩ <;> rfl
    rw [shift_pt, tendsto_pt, tendsto_pt]
    simp only [hs, hc]
    refine and_congr (eventually_congr (.of_forall fun a ↦ exists_congr fun i' ↦ and_congr_left
      fun _ ↦ ?_)) Iff.rfl
    rw [← shift_pt, shift_injective.eq_iff]

theorem isClosedEmbedding_shift : IsClosedEmbedding shift := by
  refine ⟨⟨isInducing_iff_nhds.2 fun w ↦ le_antisymm ?_ ?_, shift_injective⟩, ?_⟩
  · exact tendsto_iff_comap.1 (tendsto_shift_iff.2 tendsto_id)
  · exact tendsto_id'.1 (tendsto_shift_iff.1 tendsto_comap)
  · rw [← isOpen_compl_iff, isOpen_iff_mem_nhds]
    intro w hw
    rcases w.cases with rfl | ⟨j, i, rfl⟩
    · exact (hw ⟨infty, rfl⟩).elim
    · have hj : j = 0 := by
        by_contra h
        exact hw ⟨pt (j - 1) i, by rw [shift_pt, Nat.sub_add_cancel (by omega)]⟩
      subst hj
      filter_upwards [(tendsto_pt.1 (tendsto_id (x := 𝓝 (pt 0 i)))).1]
      rintro a ⟨i', h4, -⟩ ⟨b, hb⟩
      change a = _ at h4
      subst h4
      rcases b.cases with rfl | ⟨j, i, rfl⟩
      · exact pt_ne_infty _ _ hb.symm
      · have := (pt_inj.1 hb).1
        omega

/-- Points whose sequences are longer by one term, which is chosen near a label `i`, converge to
the points with label `i`. -/
theorem tendsto_child {i : Idx} {g : ℕ → Idx} (hg : ∀ n, cls (g n) = ((cls i).1, (cls i).2 ++ [n]))
    (j : ℕ) : Tendsto (fun n ↦ pt j (g n)) (near (lab i)) (𝓝 (pt j i)) := by
  have hc : Tendsto cseq (near (lab i)) (𝓝 (lab i)) := tendsto_comap.mono_left inf_le_right
  have h0 : Tendsto (fun n : ℕ ↦ (1 / 2 : ℝ) ^ n) (near (lab i)) (𝓝 0) :=
    (tendsto_pow_atTop_nhds_zero_of_lt_one (by norm_num) (by norm_num)).mono_left inf_le_left
  have hz {k : ℕ} (hk : (cls i).2.length < k) : scale (cls i).2 k = 0 := ite_eq_right (by omega)
  refine tendsto_pt.2 ⟨.of_forall fun n ↦ ⟨g n, rfl, by rw [hg]⟩, fun k ↦ ?_, fun k ↦ ?_⟩
  · simp only [sc_pt, hg]
    by_cases hk : k ≤ (cls i).2.length
    · simp only [scale_append_of_le hk]
      exact tendsto_const_nhds
    · rw [hz (not_le.1 hk)]
      exact squeeze_zero (fun _ ↦ scale_nonneg _ _) (fun n ↦ scale_append_le (not_le.1 hk) n) h0
  · simp only [co_pt]
    rcases lt_trichotomy k (cls i).2.length with hk | hk | hk
    · have h1 (n : ℕ) : coord (cls (g n)).2 (lab (g n)) k = coord (cls i).2 (lab i) k := by
        rw [hg, coord, coord, scale_append_of_le hk.le, ite_eq_left hk,
          ite_eq_left (by simp; omega), List.getD_eq_getElem?_getD, List.getElem?_append_left hk,
          List.getD_eq_getElem?_getD]
      simp only [h1]
      exact tendsto_const_nhds
    · have h1 (n : ℕ) : coord (cls (g n)).2 (lab (g n)) k = scale (cls i).2 k * cseq n := by
        rw [hg, coord, scale_append_of_le hk.le, ite_eq_left (by simp; omega), hk]
        simp
      simp only [h1]
      rw [coord, ite_eq_right (by omega)]
      exact hc.const_mul _
    · have h2 : coord (cls i).2 (lab i) k = 0 := by rw [coord, hz hk, zero_mul]
      rw [h2]
      refine squeeze_zero (fun n ↦ coord_nonneg _ (lab_mem _) _) (fun n ↦ ?_) h0
      refine (coord_le_scale _ (lab_mem _) _).trans ?_
      rw [hg]
      exact scale_append_le hk n

/-- Points at the same position with labels of the same class converge if the labels do. -/
theorem tendsto_of_lab {ι : Type*} {l : Filter ι} {g : ι → Idx} {i : Idx}
    (hg : ∀ᶠ a in l, cls (g a) = cls i) (h : Tendsto (fun a ↦ lab (g a)) l (𝓝 (lab i))) (j : ℕ) :
    Tendsto (fun a ↦ pt j (g a)) l (𝓝 (pt j i)) := by
  refine tendsto_pt.2 ⟨hg.mono fun a ha ↦ ⟨g a, rfl, by rw [ha]⟩, fun k ↦ ?_, fun k ↦ ?_⟩
  · exact tendsto_const_nhds.congr' (hg.mono fun a ha ↦ by
      simp only [sc_pt, ha])
  · have h1 : ∀ᶠ a in l, coord (cls i).2 (lab (g a)) k = co k (pt j (g a)) :=
      hg.mono fun a ha ↦ by simp only [co_pt, ha]
    refine Tendsto.congr' h1 ?_
    rw [co_pt]
    unfold coord
    split_ifs
    · exact tendsto_const_nhds
    · exact h.const_mul _

/-- At a fixed position, the labels of a fixed class depend continuously on the points. -/
theorem eventually_lab {j : ℕ} {i : Idx} {V : Set ℝ} (hV : V ∈ 𝓝 (lab i)) :
    ∀ᶠ w in 𝓝 (pt j i), ∀ i', w = pt j i' → cls i' = cls i → lab i' ∈ V := by
  have h1 := (tendsto_pt.1 (tendsto_id (x := 𝓝 (pt j i)))).2.2 (cls i).2.length
  have h0 : scale (cls i).2 (cls i).2.length ≠ 0 := (scale_pos_iff.2 le_rfl).ne'
  have h2 := h1.div_const (scale (cls i).2 (cls i).2.length)
  have h3 : co (cls i).2.length (pt j i) / scale (cls i).2 (cls i).2.length = lab i := by
    rw [co_pt, coord, ite_eq_right (lt_irrefl _), mul_div_cancel_left₀ _ h0]
  rw [h3] at h2
  filter_upwards [h2 hV] with w hw i' hi' hc
  subst hi'
  have h4 : co (cls i).2.length (pt j i') / scale (cls i).2 (cls i).2.length ∈ V := hw
  rwa [co_pt, hc, coord, ite_eq_right (lt_irrefl _), mul_div_cancel_left₀ _ h0] at h4

end TopologyByExample.OpenProblems.Resolved.MutualClosed
