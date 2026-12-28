/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CWFixedPoints.Attachment.Attachment
public import TopologyByExample.Theorems.CWFixedPoints.Transfer.Plan

/-!
# A finite sequence of disk attachments

Keep all stages embedded in one ambient Hausdorff space. This lets a
fixed set be assigned to a future cell when its generating path first
appears. Only the path in the ambient space matters for this assignment.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology Metric
open scoped unitInterval

namespace TopologyByExample.FixedPointIndex

variable {X : Type} [TopologicalSpace X]

/-- One stage embedded in the common ambient space. -/
structure Stage (X : Type) [TopologicalSpace X] where
  /-- The space at this stage. -/
  carrier : Type
  /-- The stage topology. -/
  [top : TopologicalSpace carrier]
  /-- Compactness of the stage. -/
  [compact : CompactSpace carrier]
  /-- The CW property. -/
  [cw : CWComplexSpace carrier]
  /-- All stages are nonempty. -/
  [nonempty : Nonempty carrier]
  /-- The inclusion into the ambient space. -/
  incl : C(carrier, X)
  /-- The inclusion is injective. -/
  inj : Function.Injective incl

attribute [instance] Stage.top Stage.compact Stage.cw Stage.nonempty

namespace Stage

variable (Y : Stage X)

instance : T2Space Y.carrier := CWComplexSpace.t2

/-- The Euler characteristic as an integer. -/
def χ : ℤ := (integral_number_id Y.carrier).choose

theorem cast_χ : (Y.χ : ℚ) = Lefschetz.number (ContinuousMap.id Y.carrier) :=
  (integral_number_id Y.carrier).choose_spec

theorem zero (h : EulerCharacteristicZeroSpace Y.carrier) : Y.χ = 0 := by
  have h' := Y.cast_χ.trans (Lefschetz.number_id_zero h)
  exact_mod_cast h'

theorem sum_charge {ι : Type} [Fintype ι] [DecidableEq ι] {A : ι → C(I, X) → Prop}
    {P : Plan Y.incl A} (h : P.Realized) : ∑ i, P.charge i = Y.χ := by
  have h' := (P.number h).trans Y.cast_χ.symm
  exact_mod_cast h'

end Stage

/-- Stages indexed from zero through n. The stages above n are immaterial. -/
structure Tower (X : Type) [TopologicalSpace X] (n : ℕ) where
  /-- Sequence of stages. -/
  stage : ℕ → Stage X
  /-- The dimensions of the attached cells. -/
  dim : Fin n → ℕ
  /-- Every attached cell has dimension at least two. -/
  high : ∀ i, 2 ≤ dim i
  /-- Attaching data between successive stages. -/
  step : ∀ i : Fin n, DiskAttachment (dim i) (stage i.val).carrier (stage (i.val + 1)).carrier
  /-- Agreement of the inclusions in the ambient space. -/
  comm : ∀ (i : Fin n) y, (stage (i.val + 1)).incl ((step i).incl y) = (stage i.val).incl y

namespace Tower

variable {n : ℕ} (T : Tower X n)

/-- Attaching sphere of cell i. -/
abbrev boundary (i : Fin n) := sphere (0 : Fin (T.dim i) → ℝ) 1

/-- The attaching map into the ambient space. -/
def wall (i : Fin n) : C(T.boundary i, X) := (T.stage i.val).incl.comp (T.step i).wall

/-- The open cell in unrestricted coordinates in the ambient space. -/
def chart (i : Fin n) : C((Fin (T.dim i) → ℝ), X) :=
  (T.stage (i.val + 1)).incl.comp ⟨(T.step i).chart, (T.step i).chart_embedding.continuous⟩

/-- A path accepted by cell i lifts to the attaching sphere and lies
in one contractible open set in the preceding stage. -/
def accepts (i : Fin n) (p : C(I, X)) : Prop :=
  (∃ b : C(I, T.boundary i), ∀ t, T.wall i (b t) = p t) ∧
  ∃ U : Set (T.stage i.val).carrier, IsOpen U ∧ range p ⊆ (T.stage i.val).incl '' U ∧
    ContractibleSpace U

/-- A link through the interior of the earlier cell. -/
def linked (i j : Fin n) : Prop :=
  i < j ∧ ∃ (b : C(I, (Fin (T.dim i) → ℝ))) (s : C(I, T.boundary j)),
    b 0 ≠ b 1 ∧ ∀ t, T.wall j (s t) = T.chart i (b t)

end Tower

end TopologyByExample.FixedPointIndex
