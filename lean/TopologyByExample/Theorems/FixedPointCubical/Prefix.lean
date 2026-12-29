/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointCubical.Glide
import Mathlib.Tactic.Linarith

/-!
# Shorten a segment inside a surface chart

A translation on the part to be removed is continued to a tapered
translation of the preceding arc. Earlier points remain in the original
segment, with the taper ending well before the initial point.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.FixedPointIndex.Cubical

open Metric Set Filter Sweep
open scoped Topology

namespace Slide

variable {S O U V : Set Pt} {w c : Pt} {p : ℝ → Pt} {a b d : ℝ}

/-- A slide sending one initial segment into another. -/
def Prefix (O S : Set Pt) (p : ℝ → Pt) (a b : ℝ) : Prop :=
  ∃ g : Pt ≃ₜ Pt, Slide O S g ∧ MapsTo g (p '' Icc 0 a) (p '' Icc 0 b)

theorem Prefix.trans (f : Prefix O S p a b) (g : Prefix O S p b d) :
    Prefix O S p a d := by
  obtain ⟨g, hg, he⟩ := g
  obtain ⟨f, hf, hu⟩ := f
  exact ⟨f.trans g, hf.trans hg, he.comp hu⟩

theorem Prefix.of_le (h : a ≤ b) : Prefix O S p a b :=
  ⟨Homeomorph.refl _, .refl _ _, fun _ hx ↦ image_mono (Icc_subset_Icc le_rfl h) hx⟩

theorem Prefix.shorten (A : Apex) (hp : Continuous p) (hinj : Function.Injective p)
    (hw : ∀ t s, p t + s • w = p (t + s)) (ho : IsOpen U) (hu : U ⊆ O)
    (hm : ∀ x ∈ U, x ∈ S ↔ A.mask.wall (dir c x)) (hd : 0 < d) (hb : b ≤ a)
    (hs : 2 * d < b) (hr : a - b < d)
    (ht : ∀ t ∈ Icc (b - 2 * d) a, p t ∈ U ∩ S) :
    Prefix O S p a b := by
  let V := U \ (p '' Icc 0 (b - d))
  have hv : IsOpen V := ho.sdiff (isCompact_Icc.image hp).isClosed
  let v := (b - a) • w
  have e (t r : ℝ) : p t + r • v = p (t + r * (b - a)) := by rw [smul_smul, hw]
  have bound (r : ℝ) (h : r ∈ Icc (0 : ℝ) 1) :
      -d < r * (b - a) ∧ r * (b - a) ≤ 0 := by
    obtain ⟨hr₀, hr₁⟩ := h
    constructor <;> nlinarith
  have sub : ∀ x ∈ p '' Icc b a, ∀ r ∈ Icc (0 : ℝ) 1, x + r • v ∈ V ∩ S := by
    rintro _ ⟨t, ⟨ht₀, ht₁⟩, rfl⟩ r h
    rw [e]
    obtain ⟨hl, hi⟩ := bound r h
    obtain ⟨hi', hs'⟩ := ht (t + r * (b - a)) ⟨by linarith, by linarith⟩
    refine ⟨⟨hi', ?_⟩, hs'⟩
    rintro ⟨u, hu, he⟩
    have := hinj he
    linarith [hu.2]
  obtain ⟨g, hg, he, hg'⟩ :=
    A.displace (isCompact_Icc.image hp) hv (fun x hx ↦ hm x hx.1) sub
  refine ⟨g, hg.mono (sdiff_subset.trans hu), ?_⟩
  rintro _ ⟨t, ⟨ht₀, ht₁⟩, rfl⟩
  by_cases ht' : b ≤ t
  · rw [he _ (mem_image_of_mem p (show t ∈ Icc b a from ⟨ht', ht₁⟩)), hw]
    exact ⟨_, ⟨by linarith, by linarith⟩, rfl⟩
  by_cases ht'' : t ≤ b - d
  · rw [hg.support.fix (show p t ∉ V from fun h ↦ h.2 ⟨_, ⟨ht₀, ht''⟩, rfl⟩)]
    exact ⟨_, ⟨ht₀, by linarith⟩, rfl⟩
  have hwall (r) (h : r ∈ Icc (0 : ℝ) 1) :
      A.mask.wall (dir c (p t + r • v)) := by
    rw [e]
    obtain ⟨hl, hi⟩ := bound r h
    obtain ⟨hi', hs'⟩ := ht (t + r * (b - a)) ⟨by linarith, by linarith⟩
    exact (hm _ hi').mp hs'
  obtain ⟨r, h, hgr⟩ := hg' _ hwall
  obtain ⟨hl, hi⟩ := bound r h
  rw [hgr, e]
  exact ⟨_, ⟨by linarith, by linarith⟩, rfl⟩

end Slide

end TopologyByExample.FixedPointIndex.Cubical
