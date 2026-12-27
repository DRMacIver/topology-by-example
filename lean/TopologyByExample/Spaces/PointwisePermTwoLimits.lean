/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.PointwisePermLimit

/-!
# Two sequences of witnesses with the same answers

When two sequences are supported on a countable set and converge
there in both directions, their common partial answer extends to a
permutation which is their common limit.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.PointwisePerm

namespace Data

variable (d : Data)

theorem stays {S : Set d.I} {g : d.Space} (h : moved (d.act g) ⊆ S) {x} (hx : x ∈ S) :
    d.act g x ∈ S := by
  by_cases he : d.act g x = x
  · rwa [he]
  exact h (image_moved he)

theorem paired_limit (hc : d.ContainsCountable) (S : Set d.I) (hs : S.Countable)
    (g : d.Space) (a b : ℕ → d.Space)
    (ha : ∀ n, moved (d.act (a n)) ⊆ S) (hb : ∀ n, moved (d.act (b n)) ⊆ S)
    (he : ∀ x ∈ S, ∀ᶠ n in atTop, d.act (a n) x = d.act g x ∧
      (d.act (a n)).symm x = (d.act g).symm x ∧ d.act (b n) x = d.act g x) :
    ∃ f : d.Space, Tendsto a atTop (𝓝 f) ∧ Tendsto b atTop (𝓝 f) := by
  have hf (x) (hx : x ∈ S) : ∃ y ∈ S, ∀ᶠ n in atTop, d.act (a n) x = y := by
    obtain ⟨n, hn, -⟩ := (he x hx).exists
    exact ⟨_, hn ▸ d.stays (ha n) hx, (he x hx).mono fun _ h ↦ h.1⟩
  have hi (y) (hy : y ∈ S) : ∃ x ∈ S, ∀ᶠ n in atTop, d.act (a n) x = y := by
    obtain ⟨n, -, hn, -⟩ := (he y hy).exists
    have hm : moved (d.act (a n)⁻¹) ⊆ S := by rw [act_inv, moved_inv]; exact ha n
    refine ⟨(d.act g).symm y, ?_, ?_⟩
    · rw [← hn]
      exact d.stays hm hy
    filter_upwards [he y hy] with k hk
    rw [← hk.2.1, Equiv.apply_symm_apply]
  obtain ⟨f, hm, hp⟩ := d.complete_on hc S hs a hf hi
  have agree {p : d.Space} (ht : moved (d.act p) ⊆ S) {x} (hx : x ∉ S) :
      d.act p x = d.act f x := by
    have h (g : d.Space) (hg : moved (d.act g) ⊆ S) : d.act g x = x :=
      not_not.mp (fun e ↦ hx (hg e))
    exact (h p ht).trans (h f hm).symm
  refine ⟨f, d.tendsto_iff.mpr fun x ↦ ?_, d.tendsto_iff.mpr fun x ↦ ?_⟩
  · by_cases hx : x ∈ S
    · exact hp x hx
    exact Eventually.of_forall fun n ↦ agree (ha n) hx
  by_cases hx : x ∈ S
  · filter_upwards [hp x hx, he x hx] with n hn he'
    exact he'.2.2.trans (he'.1.symm.trans hn)
  exact Eventually.of_forall fun n ↦ agree (hb n) hx

end Data

end TopologyByExample.PointwisePerm
