/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.HalfLineBridges.Series

/-!
# Endpoint filters for infinite joins

The neighbourhoods of a limit consist of the limit together with all sufficiently
late pieces. Deleting a finite initial string does not change this filter.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.HalfLineBridges

namespace Route

variable {Y : Type*}

variable {p q : ℕ → Route Y} {z : Y} (H : Chain p z)

@[simp] theorem series_first : (series H).first = (p 0).first := by
  have h := chainRun_step p z 0
  rw [step_zero] at h
  exact h

@[simp] theorem series_last : (series H).last = z := chainRun_end p z

@[simp] theorem series_fromFirst : (series H).fromFirst = (p 0).fromFirst := by
  have h := (H.segment 0).fromFirst
  rw [step_zero] at h
  exact h

theorem piece_subset (n : ℕ) : (p n).track ⊆ (series H).track := by
  rw [← (H.segment n).image]
  exact image_mono (Icc_subset_Icc (step_nonneg n) (step_lt_one _).le)

theorem series_track {y : Y} : y ∈ (series H).track ↔ y = z ∨ ∃ n, y ∈ (p n).track := by
  constructor
  · rintro ⟨t, ht, rfl⟩
    rcases ht.2.eq_or_lt with rfl | h
    · exact Or.inl (series_last H)
    obtain ⟨n, hn⟩ := step_cover ⟨ht.1, h⟩
    exact Or.inr ⟨n, (H.segment n).mem (Ico_subset_Icc_self hn)⟩
  · rintro (rfl | ⟨n, hn⟩)
    · exact ⟨1, right_mem_Icc.mpr zero_le_one, series_last H⟩
    exact piece_subset H n hn

theorem series_toLast {U : Set Y} :
    U ∈ (series H).toLast ↔ z ∈ U ∧ ∀ᶠ n in atTop, (p n).track ⊆ U := by
  change U ∈ map (chainRun p z) (𝓝[≤] 1) ↔ _
  rw [mem_map, mem_nhdsLE_iff_exists_Icc_subset]
  constructor
  · rintro ⟨a, ha, h⟩
    have hz : chainRun p z 1 ∈ U := h (right_mem_Icc.mpr ha.le)
    rw [chainRun_end] at hz
    obtain ⟨n, hn⟩ := step_cofinal ha
    refine ⟨hz, (eventually_ge_atTop n).mono fun m hm ↦ ?_⟩
    rw [← (H.segment m).image]
    exact image_subset_iff.mpr ((Icc_subset_Icc (hn.le.trans (step_mono.monotone hm))
      (step_lt_one _).le).trans h)
  · rintro ⟨hz, h⟩
    obtain ⟨n, hn⟩ := eventually_atTop.mp h
    refine ⟨step n, step_lt_one _, fun t ht ↦ ?_⟩
    change chainRun p z t ∈ U
    rcases ht.2.eq_or_lt with rfl | k
    · rwa [chainRun_end]
    obtain ⟨m, hm⟩ := step_cover ⟨(step_nonneg n).trans ht.1, k⟩
    exact hn m (Nat.le_of_lt_succ (step_mono.lt_iff_lt.mp (ht.1.trans_lt hm.2)))
      ((H.segment m).mem (Ico_subset_Icc_self hm))

theorem series_shift (K : Chain q z) (i j : ℕ)
    (he : ∀ n, (p (i + n)).track = (q (j + n)).track) :
    (series H).toLast = (series K).toLast := by
  ext U
  rw [series_toLast, series_toLast]
  refine and_congr_right fun _ ↦ ?_
  constructor
  · intro hu
    obtain ⟨m, hm⟩ := eventually_atTop.mp hu
    filter_upwards [eventually_ge_atTop (j + m)] with k hk
    have h : k = j + (k - j) := by omega
    rw [h, ← he]
    exact hm _ (by omega)
  · intro hu
    obtain ⟨m, hm⟩ := eventually_atTop.mp hu
    filter_upwards [eventually_ge_atTop (i + m)] with k hk
    have h : k = i + (k - i) := by omega
    rw [h, he]
    exact hm _ (by omega)

theorem series_follows {G : Y → Filter Y} (hf : ∀ n, (p n).Follows G)
    (hj : ∀ n, (p n).toLast ⊔ (p (n + 1)).fromFirst = G (p n).last) :
    (series H).Follows G := by
  intro t ht
  obtain ⟨n, hn⟩ := step_cover (Ioo_subset_Ico_self ht)
  rcases hn.1.eq_or_lt with h | h
  · subst t
    cases n with
    | zero => exact ((step_zero.le.not_gt) ht.1).elim
    | succ n =>
      change map (chainRun p z) _ = G (chainRun p z _)
      rw [(H.segment n).join (H.segment (n + 1)), (H.segment n).last, hj]
  exact (H.segment n).follows (hf n) ⟨h, hn.2⟩

end Route

end TopologyByExample.HalfLineBridges
