/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.NormalSurface.Chart

/-!
# Compatibility of the height coordinates

A single continuity check in the direction of the larger chart suffices.
A horizontal line in the smaller chart becomes a continuous graph in
the larger one. Comparing with these graphs also detects continuity
at the edge of the smaller chart.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.NormalSurface

open Set
open Filter Topology

namespace Chart

variable {f g : Chart}

/-- It suffices to test the strict cuts at levels strictly between zero and one. -/
theorem test {X : Type*} [TopologicalSpace X] (F : X → ℝ)
    (hp : ∀ x, 0 < F x) (hb : ∀ x, F x ≤ 1)
    (hl : ∀ t : Band, IsOpen {x | F x < (t : ℝ)})
    (hr : ∀ t : Band, IsOpen {x | (t : ℝ) < F x}) : Continuous F := by
  refine continuous_iff_continuousAt.mpr fun x ↦ tendsto_order.mpr ⟨?_, ?_⟩
  · intro a ha
    rcases lt_or_ge 0 a with h | h
    · exact (hr ⟨a, h, ha.trans_le (hb x)⟩).mem_nhds ha
    exact Eventually.of_forall fun y ↦ h.trans_lt (hp y)
  intro a ha
  rcases lt_trichotomy a 1 with h | rfl | h
  · exact (hl ⟨a, (hp x).trans ha, h⟩).mem_nhds ha
  · obtain ⟨b, h₁, h₂⟩ := exists_between ha
    have h : ∀ᶠ y in 𝓝 x, F y < b := (hl ⟨b, (hp x).trans h₁, h₂⟩).mem_nhds h₁
    exact h.mono fun y hy ↦ hy.trans h₂
  exact Eventually.of_forall fun y ↦ (hb y).trans_lt h

theorem vertical (f : Chart) (x : ℝ) : Continuous (fun y ↦ f.z ⟨x, y⟩) := by
  refine test _ (fun _ ↦ f.pos _) (fun _ ↦ f.bound _) (fun t ↦ ?_) (fun t ↦ ?_)
  · simp only [f.lt_at t]
    exact isOpen_Iio
  simp only [f.at_lt t]
  exact isOpen_Ioi

/-- The second chart contains the first, with continuous new height in old coordinates. -/
structure Extends (g f : Chart) : Prop where
  sub : f.domain ⊆ g.domain
  cont : Continuous (g.z ∘ f.read)

theorem graph (h : g.Extends f) (t : Band) :
    Continuous (fun x ↦ g.z (f.read (x, t))) :=
  h.cont.comp (continuous_id.prodMk continuous_const)

theorem Extends.reverse (h : g.Extends f) : Continuous (f.z ∘ g.read) := by
  refine test _ (fun _ ↦ f.pos _) (fun _ ↦ f.bound _) (fun t ↦ ?_) (fun t ↦ ?_)
  · have e : {p : Strip | (f.z ∘ g.read) p < (t : ℝ)} =
        {p : Strip | (p.2 : ℝ) < g.z (f.read (p.1, t))} := by
      ext p
      change f.z ⟨p.1, g.atHeight p.1 p.2⟩ < (t : ℝ) ↔
        (p.2 : ℝ) < g.z ⟨p.1, f.atHeight p.1 t⟩
      rw [f.lt_at, g.at_lt]
    rw [e]
    exact isOpen_lt (continuous_subtypeVal.comp continuous_snd) ((graph h t).comp continuous_fst)
  have e : {p : Strip | (t : ℝ) < (f.z ∘ g.read) p} =
      {p : Strip | g.z (f.read (p.1, t)) < (p.2 : ℝ)} := by
    ext p
    change (t : ℝ) < f.z ⟨p.1, g.atHeight p.1 p.2⟩ ↔
      g.z ⟨p.1, f.atHeight p.1 t⟩ < (p.2 : ℝ)
    rw [f.at_lt, g.lt_at]
  rw [e]
  exact isOpen_lt ((graph h t).comp continuous_fst) (continuous_subtypeVal.comp continuous_snd)

theorem extends_self (f : Chart) : f.Extends f := by
  refine ⟨Subset.rfl, ?_⟩
  simp only [Function.comp_def, height_read]
  exact
    (show Continuous (fun p : Strip ↦ (p.2 : ℝ)) from
      continuous_subtypeVal.comp continuous_snd)

end Chart

end TopologyByExample.NormalSurface
