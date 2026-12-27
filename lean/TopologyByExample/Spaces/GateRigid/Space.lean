/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.GateParameters
public import Mathlib.Analysis.Complex.Circle
public import Mathlib.Topology.Metrizable.Basic
import Mathlib.Data.Rat.Encodable
import Mathlib.Topology.MetricSpace.ProperSpace.Real
import Mathlib.Topology.Metrizable.Urysohn

/-!
# A metrizable thickening of nonnegative parameter sequences

For each parameter and each closed rational interval take countably
many copies of the cylinder consisting of a circle times the complex
plane. While the parameter lies in the interval the whole cylinder
is available. Outside it only the embedded circle sending z to (z²,z)
is available. The projection to parameter space has a canonical
continuous section.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

open Set Topology TopologicalSpace
open scoped NNReal

namespace TopologyByExample.GateRigid

open Gate

/-- The parameter index, two rational endpoints and a repetition index. -/
abbrev Index := ℕ × ℚ × ℚ × ℕ

/-- One additional factor. -/
abbrev Cell := Circle × ℂ

/-- The unrestricted coordinate is available when the parameter lies
in the specified rational interval. -/
def Inside (j : Index) (x : Parameters) : Prop :=
  (x j.1 : ℝ) ∈ Icc (j.2.1 : ℝ) (j.2.2.1 : ℝ)

/-- Outside the interval, only points of the circle wound twice around
the first coordinate are allowed. -/
def Allowed (j : Index) (x : Parameters) (m : Cell) : Prop :=
  Inside j x ∨ (m.1 : ℂ) = m.2 ^ 2

/-- The same embedded circle is available over every parameter. -/
noncomputable def rim (z : Circle) : Cell := (z ^ 2, z)

theorem allowed_rim (j : Index) (x : Parameters) (z : Circle) : Allowed j x (rim z) :=
  .inr (by simp [rim])

/-- The thickened parameter space, as a subspace of a countable product. -/
def B := {b : Parameters × (Index → Cell) // ∀ j, Allowed j b.1 (b.2 j)}

instance : TopologicalSpace B :=
  inferInstanceAs (TopologicalSpace
    {b : Parameters × (Index → Cell) // ∀ j, Allowed j b.1 (b.2 j)})

/-- The ambient product induces the topology on the thickening. -/
theorem isEmbedding_val : IsEmbedding (fun b : B ↦ b.val) := IsEmbedding.subtypeVal

instance : SecondCountableTopology B := isEmbedding_val.secondCountableTopology

instance : MetrizableSpace B := isEmbedding_val.metrizableSpace

/-- Forget the additional factors. -/
def projection : C(B, Parameters) :=
  ⟨fun b ↦ b.val.1, continuous_fst.comp continuous_subtypeVal⟩

/-- Read the indicated factor. -/
def coordinate (j : Index) : C(B, Cell) :=
  ⟨fun b ↦ b.val.2 j, (continuous_apply j).comp (continuous_snd.comp continuous_subtypeVal)⟩

/-- Over a parameter outside the specified interval the factor lies on the rim. -/
theorem restricted {j : Index} {b : B} (hb : ¬ Inside j (projection b)) :
    ((coordinate j b).1 : ℂ) = (coordinate j b).2 ^ 2 :=
  (b.property j).resolve_left hb

/-- Set every additional coordinate to the same point of the embedded circle. -/
noncomputable def sectionMap : C(Parameters, B) :=
  ⟨fun x ↦ ⟨(x, fun _ ↦ rim 1), fun j ↦ allowed_rim j x 1⟩,
    (continuous_id.prodMk continuous_const).subtype_mk _⟩

@[simp] theorem projection_sectionMap (x : Parameters) : projection (sectionMap x) = x := rfl

@[simp] theorem coordinate_sectionMap (x : Parameters) (j : Index) :
    coordinate j (sectionMap x) = rim 1 := rfl

instance : Nonempty B := ⟨sectionMap 0⟩

end TopologyByExample.GateRigid
