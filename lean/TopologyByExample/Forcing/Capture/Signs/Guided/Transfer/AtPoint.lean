/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Signs.Projections.LabelSeries

/-!
# A polynomial projection at a principal point

If the Boolean values accepted by the projection at a point are
realized at an actual input point, the polynomial there is recovered
exactly. Its basis may have changed under the projection.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureSmall.Walsh.Projection

open ForcingPoset Filter Topology

variable {M : CTM.{u}} {P Q : ForcingPoset M.carrier} {S : ZFSet.{u}}
  {f : BoundedLatticeHom Q.completion P.completion} {A : GermMap f S S}
  {x : P.Generics} {v : Q.Generics → ℕ ↪ ZFSet.{u}}
  {F : Q.Generics → ℕ → Series ℕ} {u : ℕ ↪ ZFSet.{u}} {G : ℕ → Series ℕ}

/-- On a common alphabet, principal projection recovers every coefficient. -/
theorem at_point (h : Projection A x v F u G) (hs : S ∈ M.carrier) (y : Q.Generics)
    (hy : ∀ a, x.property.point (f a) → y.property.point a) (n : ℕ) :
    carry u (G n) = carry (v y) (F y n) := by
  have hle : pure y ≤ germFilter f x := by
    rintro U ⟨a, ha, hu⟩
    exact hu y (hy _ ha)
  funext b
  have hb : h.reps.substitute y b = b := by
    by_cases he : b ∈ Set.range (Finset.map u)
    · obtain ⟨m, rfl⟩ := he
      apply (h.reps.substitute_fixed hs (b := m.map u) ?_).filter_mono hle
      intro z hz
      obtain ⟨i, -, rfl⟩ := Finset.mem_map.mp hz
      rw [← h.reps.label i]
      exact (A.label _).mem x
    exact h.reps.substitute_other y he
  have hh := (h.projects_carry hs n b).mono_left hle
  exact tendsto_nhds_unique_of_eventuallyEq hh tendsto_const_nhds
    (eventually_pure.mpr (congrArg (carry (v y) (F y n)) hb))

end TopologyByExample.Forcing.CaptureSmall.Walsh.Projection
