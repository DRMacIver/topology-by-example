/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointCubical.Glide
import Mathlib.Tactic.Linarith

/-!
# Push a side of a square to a neighbourhood of the other sides

Project the compact set to avoid onto the starting side. Its projection
lies in the open side, and it falls short of the far side. Translate the
projection far enough to get past it.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.FixedPointIndex.Cubical

open Metric Set Filter Sweep
open scoped Topology

namespace Slide

variable {S O U V : Set Pt} {w c : Pt} {p : ℝ → Pt} {a b d : ℝ}

/-- Move the first side through the face using a single wall chart. -/
theorem across (A : Apex) (ho : IsOpen O) (hv : IsOpen V)
    (hm : ∀ x ∈ O, x ∈ S ↔ A.mask.wall (dir c x))
    (hp : Continuous p) (w : Pt)
    (hi : ∀ x ∈ Ioo (0 : ℝ) 1, ∀ y ∈ Ico (0 : ℝ) 1, p x + y • w ∈ O ∩ S)
    (hd : ∀ x ∈ Icc (0 : ℝ) 1, x ∉ Ioo (0 : ℝ) 1 → p x ∉ O)
    (ht : ∀ x ∈ Icc (0 : ℝ) 1, ∀ y ∈ Icc (0 : ℝ) 1,
      p x + y • w ∉ V → x ∈ Ioo (0 : ℝ) 1 ∧ y < 1) :
    ∃ g : Pt ≃ₜ Pt, Slide O S g ∧ MapsTo g (p '' Icc 0 1) V := by
  let I := Icc (0 : ℝ) 1
  let F (z : ℝ × ℝ) := p z.1 + z.2 • w
  let R := (I ×ˢ I) ∩ F ⁻¹' Vᶜ
  have hc : IsCompact R :=
    (isCompact_Icc.prod isCompact_Icc).inter_right
      (hv.isClosed_compl.preimage (show Continuous F by unfold F; fun_prop))
  have hR (z) (hz : z ∈ R) : z.1 ∈ Ioo (0 : ℝ) 1 ∧ z.2 < 1 :=
    ht _ hz.1.1 _ hz.1.2 hz.2
  have hex : ∃ s ∈ Ico (0 : ℝ) 1, ∀ z ∈ R, z.2 < s := by
    by_cases h : R.Nonempty
    · obtain ⟨z, hz, hmax⟩ := hc.exists_isMaxOn h continuous_snd.continuousOn
      obtain ⟨s, hs, hs'⟩ := exists_between (hR _ hz).2
      exact ⟨s, ⟨hz.1.2.1.trans hs.le, hs'⟩, fun z' hz' ↦ (hmax hz').trans_lt hs⟩
    exact ⟨0, ⟨le_rfl, zero_lt_one⟩, fun z hz ↦ (h ⟨z, hz⟩).elim⟩
  obtain ⟨s, ⟨hs, hs'⟩, hm'⟩ := hex
  have step (t) (ht : t ∈ Icc (0 : ℝ) 1) : t * s ∈ Ico (0 : ℝ) 1 :=
    ⟨mul_nonneg ht.1 hs, (mul_le_of_le_one_left hs ht.2).trans_lt hs'⟩
  let K := p '' (Prod.fst '' R)
  have hk : IsCompact K := (hc.image continuous_fst).image hp
  have hu : ∀ a ∈ K, ∀ t ∈ Icc (0 : ℝ) 1, a + t • s • w ∈ O ∩ S := by
    rintro _ ⟨_, ⟨z, hz, rfl⟩, rfl⟩ t h
    rw [smul_smul]
    exact hi _ (hR z hz).1 _ (step _ h)
  obtain ⟨g, hg, he, hr⟩ := A.displace hk ho hm hu
  refine ⟨g, hg, ?_⟩
  rintro _ ⟨x, hx, rfl⟩
  by_cases hx' : x ∈ Ioo (0 : ℝ) 1
  · have hh (t) (h : t ∈ Icc (0 : ℝ) 1) :
        A.mask.wall (dir c (p x + t • s • w)) := by
      rw [smul_smul]
      exact (hm _ (hi _ hx' _ (step _ h)).1).mp (hi _ hx' _ (step _ h)).2
    obtain ⟨t, h, e⟩ := hr _ hh
    by_contra hn
    have hk' : p x ∈ K := by
      rw [e, smul_smul] at hn
      have h' := step t h
      exact ⟨_, ⟨(x, t * s), ⟨⟨hx, h'.1, h'.2.le⟩, hn⟩, rfl⟩, rfl⟩
    rw [he _ hk'] at hn
    exact lt_irrefl _ (hm' (x, s) ⟨⟨hx, hs, hs'.le⟩, hn⟩)
  rw [hg.support.fix (hd _ hx hx')]
  by_contra hn
  exact hx' (ht x hx 0 ⟨le_rfl, zero_le_one⟩ (by simpa)).1

end Slide

end TopologyByExample.FixedPointIndex.Cubical
