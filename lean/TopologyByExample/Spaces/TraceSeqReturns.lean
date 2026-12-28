/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.TraceSeqSelection

/-!
# Repeated visits to one fixed copy

The first disagreement with the moving centre must also be the first disagreement with the
centre in the fixed copy.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.RankedTrace

namespace Trials

variable {A : Set ℝ} {x : ℝ} {T : Trials A x} (p : ∀ n, T.Pick n)
  {l : Filter ℕ} {h : Motion}

/-- The output points in the original line. -/
noncomputable def point (n : ℕ) : ℝ := (T.g n).val (code (p n).u)

theorem tends_point : Tendsto (point p) atTop (𝓝 x) := by
  rw [tendsto_iff_dist_tendsto_zero]
  exact tendsto_of_tendsto_of_tendsto_of_le_of_le' tendsto_const_nhds (tends_error le_rfl)
    (Eventually.of_forall fun _ ↦ dist_nonneg)
    (Eventually.of_forall fun n ↦ by rw [Real.dist_eq]; exact (p n).close.le)

theorem tends_first (hl : l ≤ atTop) : Tendsto (fun n ↦ (p n).j) l atTop :=
  (tendsto_atTop_mono (f := id) (fun n ↦ (p n).late) tendsto_id).mono_left hl

theorem in_copy [l.NeBot] (hl : l ≤ atTop) (he : ∀ᶠ n in l, point p n ∈ h.copy) :
    ∃ b : Branch, ∃ v : ℕ → Branch, h.val (code b) = x ∧
      (∀ᶠ n in l, h.val (code (v n)) = point p n) ∧
      Tendsto (fun n ↦ code (v n)) l (𝓝 (code b)) := by
  have ht := (tends_point p).mono_left hl
  obtain ⟨b, hb⟩ := h.compact.isClosed.mem_of_tendsto ht he
  let v := invFun (h.val ∘ code) ∘ point p
  have hv : ∀ᶠ n in l, h.val (code (v n)) = point p n := he.mono fun _ h ↦ invFun_eq h
  refine ⟨b, v, hb, hv, ?_⟩
  exact h.val.isEmbedding.tendsto_nhds_iff.mpr
    ((show Tendsto (point p) l (𝓝 (h.val (code b))) from hb.symm ▸ ht).congr'
      (hv.mono fun _ h ↦ h.symm))

theorem same_indices (hx : x ∉ A) (hl : l ≤ atTop) {b : Branch} {v : ℕ → Branch}
    (hb : h.val (code b) = x) (hv : ∀ᶠ n in l, h.val (code (v n)) = point p n)
    (ht : Tendsto (fun n ↦ code (v n)) l (𝓝 (code b))) :
    ∀ᶠ n in l, First (v n) b (p n).j := by
  obtain ⟨c, -, hc⟩ := h.ratios (code b)
  filter_upwards [hv, ht.eventually hc, grows hl c] with n hn he hd
  have hne : v n ≠ b := fun e ↦ hx (((congrArg (fun w ↦ h.val (code w)) e).symm.trans
    hn).symm.trans hb ▸ (p n).mem)
  obtain ⟨m, hm⟩ := exists_first hne
  have h' := he.mono hd.le (abs_nonneg _) (abs_nonneg _)
  rw [hn, hb.trans (T.centre n).symm] at h'
  have hej := (p n).test _ (p n).first _ _ _ hm h'
  exact hej.symm ▸ hm

end Trials

end TopologyByExample.RankedTrace
