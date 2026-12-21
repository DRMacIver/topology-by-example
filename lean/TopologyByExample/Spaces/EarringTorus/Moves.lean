/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.EarringTorus.Base
import all TopologyByExample.Theorems.LeafBundle003
import TopologyByExample.Theorems.LeafBundle017

/-!
# Motions of the interval and the earring preserving the attaching points

Fixing the two endpoints leaves three orbits on the interval. On the
earring, fixing the origin leaves two orbits, as inversion identifies
the punctured earring with a disjoint union of lines.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set
open scoped OnePoint unitInterval

namespace TopologyByExample.EarringTorus

/-- The endpoints and midpoint suffice for homeomorphisms fixing both endpoints. -/
theorem interval_moves :
    ∃ S : Set I, S.Finite ∧ ∀ x : I, ∃ e : I ≃ₜ I, e 0 = 0 ∧ e 1 = 1 ∧ e x ∈ S := by
  let m : I := ⟨1 / 2, by norm_num, by norm_num⟩
  refine ⟨{0, 1, m}, by simp, fun x ↦ ?_⟩
  by_cases h0 : x = 0
  · exact ⟨Homeomorph.refl _, rfl, rfl, by simp [h0]⟩
  by_cases h1 : x = 1
  · exact ⟨Homeomorph.refl _, rfl, rfl, by simp [h1]⟩
  have hx : x.val ∈ Ioo (0 : ℝ) 1 :=
    ⟨lt_of_le_of_ne x.property.1 (fun h ↦ h0 (Subtype.ext h.symm)),
      lt_of_le_of_ne x.property.2 (fun h ↦ h1 (Subtype.ext h))⟩
  obtain ⟨f, hf, hfix⟩ := HomeoGroups.move_in_interval hx
    (show m.val ∈ Ioo (0 : ℝ) 1 by norm_num [m])
  have hmem (z : ℝ) : z ∈ Icc (0 : ℝ) 1 ↔ f z ∈ Icc (0 : ℝ) 1 := by
    by_cases hz : z ∈ Icc (0 : ℝ) 1
    · refine iff_of_true hz ?_
      by_contra hn
      have he : f z = z := f.injective (hfix (f z) (fun h ↦ hn (Ioo_subset_Icc_self h)))
      exact hn (he.symm ▸ hz)
    rw [hfix z (fun h ↦ hz (Ioo_subset_Icc_self h))]
  let e : I ≃ₜ I := f.subtype hmem
  refine ⟨e, Subtype.ext (hfix 0 (by simp)), Subtype.ext (hfix 1 (by simp)), ?_⟩
  have he : e x = m := Subtype.ext hf
  simp [he]

/-- Fixing the origin still allows every other point to move to a single
representative on the earring. -/
theorem earring_moves :
    ∃ S : Set HawaiianEarring, S.Finite ∧ ∀ x : HawaiianEarring,
      ∃ e : HawaiianEarring ≃ₜ HawaiianEarring,
        e HawaiianEarring.origin = HawaiianEarring.origin ∧ e x ∈ S := by
  let f := HomeoGroups.earringHomeomorph
  have hf : f ∞ = HawaiianEarring.origin := rfl
  let p : ℕ × ℝ := (0, 0)
  refine ⟨{HawaiianEarring.origin, f p}, by simp, fun x ↦ ?_⟩
  obtain ⟨z, rfl⟩ := f.surjective x
  by_cases hz : z = ∞
  · exact ⟨Homeomorph.refl _, rfl, by simp [hz, hf]⟩
  obtain ⟨⟨n, t⟩, rfl⟩ := OnePoint.ne_infty_iff_exists.mp hz
  let d : ℕ ≃ₜ ℕ := (Equiv.swap n 0).toHomeomorphOfContinuousOpen
    continuous_of_discreteTopology (fun _ _ ↦ isOpen_discrete _)
  let g := d.prodCongr (Homeomorph.addRight (-t))
  have hg : g (n, t) = p := Prod.ext (Equiv.swap_apply_left n 0) (add_neg_cancel t)
  refine ⟨f.symm.trans (g.onePointCongr.trans f), ?_, ?_⟩
  · rw [← hf]
    simp
  · simp [hg]

end TopologyByExample.EarringTorus
