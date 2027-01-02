/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaMoving.Lifting

/-!
# The third property at a collapsed fibre

At the image point α₃ is exactly uniform thinning for iterated
limits in the source with the limits and their limit all in the
fibre. The rows themselves can run anywhere. We lift rows and
then their limits, passing to subsequences each time.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Function Filter Topology

namespace TopologyByExample.Alpha.FirstFibres

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y] [T2Space X]
  {f : X → Y} {x : X} {y : Y}

/-- A single row admits a convergent subsequence lifted into the source. -/
theorem lift_row (h : FirstFibres f) {w : ℕ → Y} (hw : Tendsto w atTop (𝓝 y)) :
    ∃ x, f x = y ∧ ∃ (a : ℕ → X) (c : ℕ → ℕ),
      StrictMono c ∧ Tendsto a atTop (𝓝 x) ∧ ∀ j, f (a j) = w (c j) := by
  choose u hu using fun j ↦ h.onto (w j)
  have ht : Tendsto (f ∘ u) atTop (𝓝 y) := by rwa [show f ∘ u = w from funext hu]
  obtain ⟨p, hp, r, hr, he⟩ := h.subsequence ht
  exact ⟨p, hp, u ∘ r, r, hr, he, fun _ ↦ hu _⟩

/-- In an iterated limit one can lift infinitely many infinite subrows
and the sequence of their limits together. -/
theorem lift_matrix (h : FirstFibres f) {w : ℕ → Y} {s : ℕ → ℕ → Y}
    (hw : Tendsto w atTop (𝓝 y)) (hs : ∀ i, Tendsto (s i) atTop (𝓝 (w i))) :
    ∃ x, f x = y ∧ ∃ (z : ℕ → X) (a : ℕ → ℕ → X) (r : ℕ → ℕ) (c : ℕ → ℕ → ℕ),
      StrictMono r ∧ (∀ i, StrictMono (c i)) ∧ Tendsto z atTop (𝓝 x) ∧
      (∀ i, Tendsto (a i) atTop (𝓝 (z i))) ∧
      (∀ i, f (z i) = w (r i)) ∧ ∀ i j, f (a i j) = s (r i) (c i j) := by
  choose z hz a c hc ha he using fun i ↦ h.lift_row (hs i)
  obtain ⟨p, hp, r, hr, ht⟩ := h.subsequence (w := z) (y := y)
    (by rwa [show f ∘ z = w from funext hz])
  exact ⟨p, hp, z ∘ r, a ∘ r, r, c ∘ r, hr, fun _ ↦ hc _, ht,
    fun _ ↦ ha _, fun _ ↦ hz _, fun _ ↦ he _⟩

omit [T2Space X] in
/-- Any uniform thinning in a lifted matrix projects to one in the
original matrix. -/
theorem project (h : FirstFibres f) {s : ℕ → ℕ → Y} {a : ℕ → ℕ → X}
    {r : ℕ → ℕ} {c : ℕ → ℕ → ℕ} (hx : f x = y)
    (hr : StrictMono r) (hc : ∀ i, StrictMono (c i))
    (he : ∀ i j, f (a i j) = s (r i) (c i j)) (ht : ThinRows x a) :
    ThinRows y s := by
  obtain ⟨b, d, hb, hd, hf⟩ := ht
  refine ⟨r ∘ b, fun i ↦ c (b i) ∘ d i, hr.comp hb,
    fun i ↦ (hc _).comp (hd i), fun U hu ↦ ?_⟩
  have hm : f ⁻¹' U ∈ 𝓝 x := h.proper.continuous.continuousAt.preimage_mem_nhds (hx ▸ hu)
  filter_upwards [hf _ hm] with i hi j
  exact he (b i) (d i j) ▸ (show f (a (b i) (d i j)) ∈ U from hi j)

/-- The exact local test for α₃ in the image. -/
theorem three (h : FirstFibres f) :
    Selects .three y ↔ ∀ x, f x = y → ∀ (z : ℕ → X) (s : ℕ → ℕ → X),
      (∀ i, f (z i) = y) → Tendsto z atTop (𝓝 x) →
      (∀ i, Tendsto (s i) atTop (𝓝 (z i))) → ThinRows x s := by
  constructor
  · intro ht x hx z s he hz hs
    subst y
    exact h.thin hz hs (ht.thin fun i ↦ by
      rw [← he i]
      exact (h.proper.continuous.tendsto _).comp (hs i))
  intro ht
  refine three_iff_thin.mpr fun s hs ↦ ?_
  obtain ⟨x, hx, z, a, r, c, hr, hc, hz, ha, he, hf⟩ :=
    h.lift_matrix tendsto_const_nhds hs
  exact h.project hx hr hc hf (ht _ hx _ _ he hz ha)

end TopologyByExample.Alpha.FirstFibres
