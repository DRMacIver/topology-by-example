/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Signs.Certificates.BalancedRows
public import TopologyByExample.Forcing.Capture.Signs.Certificates.Independent
public import TopologyByExample.Forcing.Capture.Signs.Certificates.Sampling
public import TopologyByExample.Forcing.Capture.Signs.Certificates.Ticket

/-!
# Initial certificates from the character table

A sample of the character table yields a certificate in which no
columns are exceptional. Restricted lists also have small exceptional
sets, bounded by the fourth root step in the scale.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing.CaptureSmall

universe u

open TransitiveModel PartitionForcing Capture.Trace

variable {V : Set ZFSet.{u}} [TransitiveModel V]

open Filter CreatureQSet

theorem initial (q : ℕ) (hq : 2 ≤ q) :
    ∀ᶠ j in atTop, ∃ u : Code (Index q j) (Col j), u.Good q (q + 6) j ∧
      u.Regular q u.live ∅ := by
  filter_upwards [sample_bound q, eventually_ge_atTop (q + 6),
    (w_tendsto (q + 6)).eventually (eventually_ge_atTop (2 ^ (q + 1)))] with j h hj hk
  let G := Words (Num.k j * (4 * q + 2))
  let T : Table G := Words.table _
  have he : Fintype.card G = volume q j := by
    unfold G
    rw [Words.size, pow_mul]
    rfl
  have hc := volume_lt (q := q) (j := j)
  rw [← he] at h hc
  obtain ⟨x, hx⟩ := distinctSums_of_card (ι := Col j) (G := G) q
    (by simpa only [Col, Fintype.card_fin] using hc)
  obtain ⟨g, hg⟩ := T.sample (w_pos q j) (by positivity) h
  have hi : (Finset.univ : Finset (Index q j)).Nonempty :=
    Finset.univ_nonempty_iff.mpr (Fin.pos_iff_nonempty.mp (w_pos q j))
  have hk' : 2 ≤ w (q + 6) j := le_trans (by omega) (add_two_le_w hj)
  refine ⟨T.sampleCode x g, ⟨?_, ?_, T.sampleCode_add x g, ?_, hi, ?_⟩, ?_⟩
  · exact Finset.card_image_le.trans (Finset.card_univ.trans he).le
  · refine Finset.mem_image.mpr ⟨0, Finset.mem_univ _, ?_⟩
    ext a
    norm_num [Table.negative]
  · exact fun i ↦ Finset.mem_image.mpr ⟨g i, Finset.mem_univ _, rfl⟩
  · intro C hsub hc
    have hc' : C.Nonempty := Finset.card_pos.mp
      (Nat.pos_of_mul_pos_right ((Finset.card_pos.mpr hi).trans_le hc))
    obtain ⟨E, hE, hb⟩ := T.condition g hk' hc' hsub hc hg
    rw [Finset.card_singleton, one_mul] at hb
    have he' : E.card ≤ w 4 j := by
      refine (Nat.le_mul_of_pos_right _ (pow_pos (w_pos _ _) 2)).trans (hb.trans ?_)
      rw [show w (q + 6) j ^ 16 = w (q + 2) j from w_pow 4 hj]
      exact w_anti (by omega) _
    obtain ⟨D, _, hd, hf⟩ := hx.remove E
    exact ⟨D, hd.trans (Nat.mul_le_mul_left _ he'), T.regular_at x g hc' hk E hE
      (fun A ↦ hf A (Finset.subset_univ _))⟩
  · have hq' : T.Quiet (Mass.onSet hi) g {0} (1 / (w (q + 6) j : ℝ) ^ 2) := by
      intro a ha
      exact (hg _ ha).trans (one_div_le_one_div_of_le (by positivity)
        (pow_le_pow_right₀ (by exact_mod_cast (w_pos (q + 6) j)) (by decide)))
    refine T.regular_at x g hi hk _ hq' ?_
    intro A ha hn _ h
    exact hn.ne_empty (hx A (Finset.subset_univ _) ∅ (Finset.empty_subset _) ha
      (by simp) (by simpa using h))

end TopologyByExample.Forcing.CaptureSmall
