/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointScaleLines
public import TopologyByExample.Theorems.FixedPointChartArc
public import Mathlib.Topology.Algebra.Module.FiniteDimension
import Mathlib.LinearAlgebra.Pi
import Mathlib.LinearAlgebra.Prod

/-!
# Two distinguished coordinates for a strip

Read a finite power as a horizontal coordinate, a vertical coordinate
and a vector of transverse coordinates. The horizontal and vertical
axes span the original plane with zero transverse coordinates.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

open Set Metric Topology
open scoped unitInterval

namespace TopologyByExample.FixedPointIndex.ChartStrip

/-- Coordinates consisting of two real axes and n transverse coordinates. -/
abbrev Space (n : ℕ) := ℝ × ℝ × (Fin n → ℝ)

variable (n : ℕ)
local notation "V" => (Fin (2 + n) → ℝ)

/-- Split a finite power into two real axes and the remaining coordinates. -/
@[expose] def splitAxes : V ≃L[ℝ] Space n :=
  ((LinearEquiv.piCongrLeft' ℝ (fun _ : Fin (2 + n) ↦ ℝ) finSumFinEquiv.symm).trans
    ((LinearEquiv.sumArrowLequivProdArrow (Fin 2) (Fin n) ℝ ℝ).trans
      (((LinearEquiv.finTwoArrow ℝ ℝ).prodCongr (LinearEquiv.refl ℝ (Fin n → ℝ))).trans
        (LinearEquiv.prodAssoc ℝ ℝ ℝ (Fin n → ℝ))))).toContinuousLinearEquiv

/-- Horizontal unit vector in the original power. -/
@[expose] def horizontal : V := (splitAxes n).symm (1, 0, 0)

/-- Vertical unit vector in the original power. -/
@[expose] def vertical : V := (splitAxes n).symm (0, 1, 0)

theorem horizontal_ne_zero : horizontal n ≠ 0 := by
  intro h
  have heq : ((1, 0, 0) : Space n) = 0 :=
    (splitAxes n).symm.injective (h.trans (map_zero _).symm)
  exact one_ne_zero (congrArg Prod.fst heq)

theorem horizontal_zero : ∃ i, horizontal n i = 0 := by
  refine ⟨finSumFinEquiv (.inl (1 : Fin 2)), ?_⟩
  have h : splitAxes n (horizontal n) = (1, 0, 0) := (splitAxes n).apply_symm_apply _
  exact congrArg (fun x : Space n ↦ x.2.1) h

theorem horizontal_apply (s : ℝ) : splitAxes n (s • horizontal n) = (s, 0, 0) := by
  rw [map_smul, horizontal, ContinuousLinearEquiv.apply_symm_apply]
  simp

theorem in_plane (s z : ℝ) : (splitAxes n).symm (s, z, 0) ∈
    Submodule.span ℝ ({horizontal n, vertical n} : Set V) := by
  rw [show (s, z, (0 : Fin n → ℝ)) =
    s • ((1, 0, 0) : Space n) + z • ((0, 1, 0) : Space n) by simp, map_add, map_smul, map_smul]
  exact Submodule.add_mem _ (Submodule.smul_mem _ _
    (Submodule.subset_span (mem_insert _ _))) (Submodule.smul_mem _ _
    (Submodule.subset_span (mem_insert_of_mem _ rfl)))

variable {n : ℕ} {X : Type} [MetricSpace X]

/-- The closed horizontal unit segment in the chart. -/
@[expose] def bottom (e : Space n → X) (s : I) : X := e (s, 0, 0)

theorem bottom_lines {e : Space n → X} (he : IsOpenEmbedding e) :
    OnChartLines (2 + n) (bottom e) := by
  let a (s : I) : Space n := (s, 0, 0)
  have ha : Continuous a := continuous_subtypeVal.prodMk continuous_const
  have hi : Function.Injective a := fun _ _ h ↦ Subtype.ext (congrArg Prod.fst h)
  apply OnChartLines.of_linear_chart (splitAxes n).symm he ha hi
  refine ⟨{(0, (1, 0, 0))}, finite_singleton _, ?_⟩
  rintro _ ⟨s, rfl⟩
  exact ⟨(0, (1, 0, 0)), rfl, s.val, by simp [a]⟩

end TopologyByExample.FixedPointIndex.ChartStrip
