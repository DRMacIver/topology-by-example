/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Signs.Small.Readout
public import TopologyByExample.Forcing.Capture.Signs.Small.Project

/-!
# Convergence of coefficients along decisions

When the filter decides each rational comparison, a bounded real
field converges to the supremum of its eventual lower bounds.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing.CaptureSmall

namespace Walsh

open Filter Topology

variable {α : Type*} {D : Filter α} {F : α → ℕ → Series ℕ} {d : ℕ} {C : ℝ}
  {u v : α → ℕ → ℕ}

open Language

/-- Eventual lower cuts give the coefficient of the projected series. -/
def ratioLimit (D : Filter α) (f : α → ℝ) :=
  amount (fun q ↦ ∀ᶠ x in D, fraction q < f x)

theorem ratioLimit_spec [D.NeBot] {f : α → ℝ} (hb : ∀ᶠ x in D, |f x| ≤ C)
    (h : ∀ q, (∀ᶠ x in D, fraction q < f x) ∨ ∀ᶠ x in D, ¬fraction q < f x) :
    Tendsto f D (𝓝 (ratioLimit D f)) := by
  have hp : Bounded (fun q ↦ ∀ᶠ x in D, fraction q < f x) := by
    obtain ⟨p, -, hp⟩ := between.mp (sub_one_lt (-C))
    obtain ⟨q, hq, -⟩ := between.mp (lt_add_one C)
    refine ⟨⟨p, hb.mono fun _ he ↦ hp.trans_le (abs_le.mp he).1⟩, q, fun r hr ↦ ?_⟩
    obtain ⟨x, hx, hx'⟩ := (hb.and hr).exists
    exact hx'.trans ((abs_le.mp hx).2.trans_lt hq)
  rw [tendsto_order]
  constructor
  · intro a ha
    obtain ⟨q, hq, hq'⟩ := between.mp ha
    obtain ⟨-, r, hr, hr'⟩ := ((amount_lt _ _).mp hq').resolve_right fun h ↦ h.1 hp
    exact hr.mono fun _ he ↦ hq.trans (hr'.trans he)
  intro a ha
  obtain ⟨p, hp', hp''⟩ := between.mp ha
  obtain ⟨q, hq, hq'⟩ := between.mp hp''
  rcases h q with ht | ht
  · exact (hp'.not_ge ((amount_lt _ _).mpr (.inl ⟨hp, q, ht, hq⟩)).le).elim
  exact ht.mono fun _ he ↦ (le_of_not_gt he).trans_lt hq'

/-- The series determined by a given substitution. -/
def project (D : Filter α) (σ : α → Finset ℕ → Finset ℕ) (F : α → Series ℕ) : Series ℕ :=
  fun s ↦ ratioLimit D fun a ↦ F a (σ a s)

theorem project_spec [D.NeBot] {F : α → Series ℕ} {σ : α → Finset ℕ → Finset ℕ}
    (hb : ∀ᶠ x in D, Weight (F x) d C)
    (h : ∀ s q, (∀ᶠ x in D, fraction q < F x (σ x s)) ∨
      ∀ᶠ x in D, ¬fraction q < F x (σ x s)) :
    Projects D σ F (project D σ F) :=
  fun s ↦ ratioLimit_spec (hb.mono fun _ he ↦ he.abs_le _) (h s)

end Walsh

end TopologyByExample.Forcing.CaptureSmall
