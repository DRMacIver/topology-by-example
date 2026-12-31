/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.HalfLineBridges.Passage

/-!
# Allowing different limits at the ends of a path

In a non-Hausdorff chart the two one-sided limits of an open
interval may be chosen among several possibilities. Replacing the
endpoints preserves injectivity when the chosen points are distinct
and absent from the interior.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.HalfLineBridges

namespace Paths

variable {Y : Type*} [TopologicalSpace Y] {x y : Y} {a b : ℝ} {f : ℝ → Y}

theorem ends (hab : a < b) (hf : Continuous f) (h : InjOn f (Ioo a b))
    (hl : Tendsto f (𝓝[>] a) (𝓝 x)) (hr : Tendsto f (𝓝[<] b) (𝓝 y))
    (hx : ∀ t ∈ Ioo a b, f t ≠ x) (hy : ∀ t ∈ Ioo a b, f t ≠ y) (hne : x ≠ y) :
    Passage x y (insert x (insert y (f '' Ioo a b))) := by
  let g : ℝ → Y := fun t ↦ if t ≤ a then x else if b ≤ t then y else f t
  have ha : g a = x := ite_eq_left le_rfl
  have hb : g b = y := by simp only [g, ite_eq_right hab.not_ge, ite_eq_left le_rfl]
  have he : EqOn g f (Ioo a b) := by
    intro t ht
    simp only [g, ite_eq_right ht.1.not_ge, ite_eq_right ht.2.not_ge]
  have hc : ContinuousOn g (Icc a b) := by
    intro t ht
    rcases ht.1.eq_or_lt with rfl | hlo
    · refine ContinuousWithinAt.mono ?_ Icc_subset_Ici_self
      rw [← insert_Ioi, continuousWithinAt_insert_self, ContinuousWithinAt, ha]
      exact hl.congr' (mem_of_superset (Ioo_mem_nhdsGT hab) fun s hs ↦ (he hs).symm)
    rcases ht.2.eq_or_lt with heq | hhi
    · subst t
      refine ContinuousWithinAt.mono ?_ Icc_subset_Iic_self
      rw [← insert_Iio, continuousWithinAt_insert_self, ContinuousWithinAt, hb]
      exact hr.congr' (mem_of_superset (Ioo_mem_nhdsLT hab) fun s hs ↦ (he hs).symm)
    exact (hf.continuousAt.congr (he.eventuallyEq_of_mem
      (Ioo_mem_nhds hlo hhi)).symm).continuousWithinAt
  have cases_g (t : ℝ) (ht : t ∈ Icc a b) :
      t = a ∧ g t = x ∨ t = b ∧ g t = y ∨ t ∈ Ioo a b ∧ g t = f t := by
    rcases ht.1.eq_or_lt with e | e
    · exact .inl ⟨e.symm, e ▸ ha⟩
    rcases ht.2.eq_or_lt with e' | e'
    · exact .inr (.inl ⟨e', e'.symm ▸ hb⟩)
    exact .inr (.inr ⟨⟨e, e'⟩, he ⟨e, e'⟩⟩)
  have hi : InjOn g (Icc a b) := by
    intro s hs t ht hg
    rcases cases_g s hs with ⟨hu, hu'⟩ | ⟨hu, hu'⟩ | ⟨hu, hu'⟩ <;>
      rcases cases_g t ht with ⟨hv, hv'⟩ | ⟨hv, hv'⟩ | ⟨hv, hv'⟩ <;>
      rw [hu', hv'] at hg
    · exact hu.trans hv.symm
    · exact (hne hg).elim
    · exact (hx _ hv hg.symm).elim
    · exact (hne hg.symm).elim
    · exact hu.trans hv.symm
    · exact (hy _ hv hg.symm).elim
    · exact (hx _ hu hg).elim
    · exact (hy _ hu hg).elim
    exact h hu hv hg
  have hp := interval hab hc hi
  rw [ha, hb] at hp
  apply hp.mono
  rintro _ ⟨t, ht, rfl⟩
  rcases cases_g t ht with ⟨-, hh⟩ | ⟨-, hh⟩ | ⟨hm, hh⟩
  · exact .inl hh
  · exact .inr (.inl hh)
  exact .inr (.inr ⟨_, hm, hh.symm⟩)

end Paths

end TopologyByExample.HalfLineBridges
