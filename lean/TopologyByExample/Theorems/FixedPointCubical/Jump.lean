/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointCubical.Parity

/-!
# A two-valued function with isolated jumps

Only the values on either side of a point matter. If the two agree
everywhere along an interval, the initial and final values coincide,
regardless of the values assigned at the exceptional points themselves.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.FixedPointIndex.Cubical

open Set Filter
open scoped Topology

variable {f : ℝ → Bit} {b c : Bit} {s t u : ℝ} {A : Set ℝ} {p : Prop}

/-- Locally constant on either side of t, with unequal values exactly when p holds. -/
def Jump (f : ℝ → Bit) (t : ℝ) (p : Prop) : Prop :=
  ∃ b c, (b ≠ c ↔ p) ∧ ∀ᶠ u in 𝓝 t, (u < t → f u = b) ∧ (t < u → f u = c)

theorem Jump.flat (h : ∀ᶠ u in 𝓝 t, f u = b) (hn : ¬p) : Jump f t p := by
  exact ⟨b, b, iff_of_false (not_not.mpr rfl) hn,
    h.mono fun _ he ↦ ⟨fun _ ↦ he, fun _ ↦ he⟩⟩

theorem Jump.add (h : Jump f t p) (b : Bit) : Jump (fun u ↦ b + f u) t p := by
  obtain ⟨a, c, he, hf⟩ := h
  refine ⟨b + a, b + c, by simpa using he, ?_⟩
  filter_upwards [hf] with u hu
  exact ⟨fun h' ↦ congrArg (b + ·) (hu.1 h'), fun h' ↦ congrArg (b + ·) (hu.2 h')⟩

theorem Jump.congr {g : ℝ → Bit} (h : Jump f t p) (he : g =ᶠ[𝓝 t] f) : Jump g t p := by
  obtain ⟨b, c, hv, hf⟩ := h
  refine ⟨b, c, hv, ?_⟩
  filter_upwards [hf, he] with u hu he'
  rwa [he']

private def constantNear (f : ℝ → Bit) (b : Bit) : Set ℝ :=
  {x | ∀ᶠ y in 𝓝 x, y ≠ x → f y = b}

private theorem open_constantNear (f : ℝ → Bit) (b : Bit) : IsOpen (constantNear f b) := by
  rw [isOpen_iff_eventually]
  intro x hx
  change ∀ᶠ y in 𝓝 x, y ≠ x → f y = b at hx
  filter_upwards [hx.eventually_nhds] with y hy
  by_cases he : y = x
  · subst y
    exact hx
  filter_upwards [hy, eventually_ne_nhds he] with z hz he' _
  exact hz he'

private theorem constantNear_eq (h : t ∈ constantNear f b) (k : t ∈ constantNear f c) :
    b = c := by
  have hh : ∀ᶠ u in 𝓝[≠] t, f u = b := eventually_nhdsWithin_iff.mpr h
  have hk : ∀ᶠ u in 𝓝[≠] t, f u = c := eventually_nhdsWithin_iff.mpr k
  obtain ⟨_, hu, hv⟩ := (hh.and hk).exists
  exact hu.symm.trans hv

theorem same_sides (hs : ∀ᶠ u in 𝓝 s, f u = b) (ht : ∀ᶠ u in atTop, f u = c)
    (h : ∀ x ∈ Ici s, ∃ a : Bit, ∀ᶠ y in 𝓝 x, y ≠ x → f y = a) : b = c := by
  by_contra hn
  have he (a : Bit) : a = b ∨ a = c := by
    exact (show ∀ b c a : Bit, b ≠ c → a = b ∨ a = c from by decide) b c a hn
  have hu : Ici s ⊆ constantNear f b ∪ constantNear f c := by
    intro x hx
    obtain ⟨a, ha⟩ := h x hx
    rcases he a with rfl | rfl
    · exact Or.inl ha
    exact Or.inr ha
  obtain ⟨t, ht'⟩ := eventually_atTop.1 ht
  obtain ⟨_, -, h₁, h₂⟩ := isPreconnected_Ici (constantNear f b) (constantNear f c)
    (open_constantNear _ _) (open_constantNear _ _) hu
    ⟨s, le_rfl, hs.mono fun _ he _ ↦ he⟩
    ⟨max s t + 1, mem_Ici.mpr (by linarith [le_max_left s t]),
      (lt_mem_nhds (show t < max s t + 1 by linarith [le_max_right s t])).mono
        fun _ hy _ ↦ ht' _ hy.le⟩
  exact hn (constantNear_eq h₁ h₂)

end TopologyByExample.FixedPointIndex.Cubical
