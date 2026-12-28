/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.MartinPowerVertical

/-!
# A correction over a clopen neighbourhood

Apply a single homeomorphism in the second coordinate above
the clopen set, with the identity above its complement. The
resulting homeomorphism has support inside the desired rectangle.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.MartinPower

open SplitPower

namespace Vertical

variable {M X L J : Type} [TopologicalSpace M] [TopologicalSpace X] {T : Tests M L}
  {S : Tests X J} {c : Control S}

theorem correction (T : Tests M L) (c : Control S) {U : Set M} (hu : IsClopen U)
    {V : Set X} {x y : X} (h : CanMove c.H x y V) :
    ∃ f : (vertical T c).Move, (∀ m ∈ U, f.map (m, x) = (m, y)) ∧
      EqOn f.map id (U ×ˢ V)ᶜ := by
  classical
  obtain ⟨e, he, hout, hcore⟩ := h
  let B : Set (M × X) := Prod.fst ⁻¹' U
  have hb : IsClopen B := hu.preimage continuous_fst
  let g (a : X ≃ₜ X) (p : M × X) := (p.1, a p.2)
  let f (a : X ≃ₜ X) := B.piecewise (g a) id
  have hc (a : X ≃ₜ X) : Continuous (f a) :=
    continuous_piecewise (by simp [isClopen_iff_frontier_eq_empty.mp hb])
      (continuous_fst.prodMk (a.continuous.comp continuous_snd)).continuousOn
      continuous_id.continuousOn
  have hl (a : X ≃ₜ X) : LeftInverse (f a.symm) (f a) := by
    rintro ⟨m, z⟩
    by_cases hm : m ∈ U <;> simp [f, B, g, hm]
  let w : M × X ≃ₜ M × X := ⟨⟨_, _, hl e, hl e.symm⟩, hc e, hc e.symm⟩
  have hv : (vertical T c).allowed w := by
    intro p
    change (f e p).1 = p.1 ∧ ((f e p).2 ∈ c.H ↔ p.2 ∈ c.H)
    by_cases hp : p.1 ∈ U <;> simp [f, B, g, hp, hcore]
  refine ⟨⟨w, hv⟩, fun m hm ↦ ?_, ?_⟩
  · change f e (m, x) = (m, y)
    simp [f, B, g, hm, he]
  rintro ⟨m, z⟩ hz
  change f e (m, z) = (m, z)
  by_cases hm : m ∈ U
  · have h' : e z = z := hout fun hh ↦ hz ⟨hm, hh⟩
    simp [f, B, g, hm, h']
  simp [f, B, hm]

/-- Composition of two vertical moves. -/
def post (f g : (vertical T c).Move) : (vertical T c).Move :=
  ⟨f.map.trans g.map, fun p ↦
    ⟨(fst g _).trans (fst f p), (core g _).trans (core f p)⟩⟩

end Vertical

end TopologyByExample.MartinPower
