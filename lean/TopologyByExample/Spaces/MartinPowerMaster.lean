/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.MartinPowerMaps
public import TopologyByExample.Spaces.SplitPowerAdvance

/-!
# Changing the homeomorphism on a separating projection

Avoid the finitely many points whose images must remain fixed.
Local constancy at a point and at its image protects the early
tests on the whole domain of the move in both directions.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.MartinPower

open SplitPower

variable {M L : Type} [TopologicalSpace M] {T : Tests M L}

/-- Homeomorphisms on the separating projection preserve the chosen set of movable points. -/
def master (c : Control T) : Gauge M L where
  tests := T
  time := c.time
  allowed f := ∀ x, f x ∈ c.H ↔ x ∈ c.H
  start _ := Iff.rfl
  reverse f hf x := by simpa using (hf (f.symm x)).symm

variable {c : Control T}

theorem master_move [T1Space M] (n : ℕ) (f : (master c).Move)
    {x : M} (hx : x ∈ c.H) {B : Set M} (hb : B.Finite) (hn : x ∉ B) :
    ∀ᶠ y in 𝓝 (f.map x), y ∈ c.H →
      ∃ g : (master c).Move, (master c).Agree n f g ∧ g.map x = y ∧ EqOn g.map f.map B := by
  let z := f.map x
  have hz : z ∈ c.H := (f.valid x).mpr hx
  let U := {w | w ∉ f.map '' B ∧
      (∀ j, c.time j ≤ n → T.read w j = T.read z j) ∧
      ∀ j, c.time j ≤ n → T.read (f.map.symm w) j = T.read x j}
  have hu : U ∈ 𝓝 z := by
    have ht : Tendsto f.map.symm (𝓝 z) (𝓝 x) := by
      simpa [z] using f.map.symm.continuous.tendsto z
    have h : z ∉ f.map '' B := fun h ↦ hn (f.map.injective.mem_set_image.mp h)
    exact inter_mem ((hb.image f.map).isClosed.isOpen_compl.mem_nhds h)
      (inter_mem (c.quiet z hz n) (ht.eventually (c.quiet x hx n)))
  filter_upwards [c.moves z hz U hu] with y hy hy'
  obtain ⟨e, he, hout, hcore⟩ := hy hy'
  refine ⟨⟨f.map.trans e, fun t ↦ (hcore _).trans (f.valid t)⟩, ⟨?_, ?_⟩, he, ?_⟩
  · intro j hj t
    exact (preserve hout (fun w ↦ T.read w j) (fun _ h ↦ h.2.1 j hj.le) (f.map t)).symm
  · intro j hj t
    have h := preserve hout (fun w ↦ T.read (f.map.symm w) j)
      (fun _ h ↦ h.2.2 j hj.le) (e.symm t)
    rw [Homeomorph.apply_symm_apply] at h
    exact h
  exact fun t ht ↦ hout (show f.map t ∉ U from fun h ↦ h.1 (mem_image_of_mem _ ht))

end TopologyByExample.MartinPower
