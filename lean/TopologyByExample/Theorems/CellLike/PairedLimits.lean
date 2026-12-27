/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CellLike.LimitLower
public import TopologyByExample.Theorems.CellLike.Paired
public import TopologyByExample.Theorems.CellLike.SkeletonDimension

/-!
# The two limits and their dimensions

The inverse limit of the two-dimensional skeleta has dimension
at most two. The obstruction to shrinking the coherent sphere
covers on the full polyhedra gives the lower bound on the second
limit.
This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open scoped unitInterval
open Function

namespace TopologyByExample.CellLike

open Set SequentialInverseLimit Topology TopologicalSpace Poly

namespace Paired

variable {m : ℕ} (D : Paired m)

/-- One full stage. -/
abbrev Full (i : ℕ) := Poly (D.P i)

/-- Its geometric two-skeleton. -/
abbrev Low (i : ℕ) := ↥(skel (D.P i) 3)

scoped instance full_compact (i : ℕ) : CompactSpace (D.Full i) :=
  McCord.compactSpace_realization

scoped instance full_metric (i : ℕ) : MetrizableSpace (D.Full i) :=
  Poly.metrizable _

scoped instance full_nonempty (i : ℕ) : Nonempty (D.Full i) :=
  ⟨pt (Classical.arbitrary _)⟩

scoped instance low_compact (i : ℕ) : CompactSpace (D.Low i) :=
  isCompact_iff_compactSpace.mp (skel_closed (D.P i) 3).isCompact

scoped instance low_nonempty (i : ℕ) : Nonempty (D.Low i) :=
  ⟨⟨pt (Classical.arbitrary _), pt_skel (by decide) _⟩⟩

/-- Continuous full bonding maps. -/
def a (i : ℕ) : C(D.Full (i + 1), D.Full i) :=
  ⟨(D.B i).a, (D.B i).bary.continuous⟩

/-- Continuous skeletal bonding maps. -/
def b (i : ℕ) : C(D.Low (i + 1), D.Low i) :=
  ⟨(D.B i).low, (D.B i).continuous_low⟩

/-- Inverse limit of the two-skeleta. -/
abbrev X := Limit D.b

/-- Inverse limit of the full polyhedra. -/
abbrev Y := Limit D.a

theorem upper : CoveringDimLe D.X 2 := Inverse.upper D.b (fun _ ↦ skeleton_dimension _ 2)

theorem lower {n : ℕ} (hn : n < m) : ¬ CoveringDimLe D.Y n := by
  intro h
  have e (i : ℕ) (j : Fin (m + 2)) :
      Sphere.cover (D.A (i + 1)) j = D.a i ⁻¹' Sphere.cover (D.A i) j := by
    rw [D.comm]
    rfl
  obtain ⟨i, V, hv, hr, hc, he⟩ := Inverse.lower D.a (fun i ↦ Sphere.cover (D.A i)) e
    (Sphere.open_cover (D.cont 0)) (Sphere.cover_all _) h
  exact D.noCover i V hv hr hc (fun x ↦ (he x).trans hn)

end Paired

end TopologyByExample.CellLike
