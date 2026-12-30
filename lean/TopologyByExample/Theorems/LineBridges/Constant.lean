/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.LineBridges.Edges
public import TopologyByExample.Theorems.GridProperties

/-!
# A dense row makes the space strongly connected

The relation between consecutive marks propagates equality
down an entire row, even for maps to arbitrary Hausdorff spaces.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.LineBridges

namespace Rows

variable {Y I : Type} [TopologicalSpace Y] (D : Rows Y I)

/-- A single row whose marks are dense in the base. -/
def DenseRow (i : I) : Prop := DenseRange (fun n ↦ D.mark (i, n))

variable [T2Space Y]

/-- Every continuous map to a Hausdorff space collapses the entire row.
If one row is dense, the map is constant everywhere. -/
theorem constant {i : I} (h : D.DenseRow i) {Z : Type*} [TopologicalSpace Z] [T2Space Z]
    {f : D.Space → Z} (hf : Continuous f) (x y : D.Space) : f x = f y := by
  have seq (n : ℕ) : f (D.point (i, n)) = f (D.point (i, 0)) := by
    induction n with
    | zero => rfl
    | succ n ih =>
      exact ((D.following (i, n)).agree hf).trans (((D.previous (i, n)).symm.agree hf).trans ih)
  have eq : f ∘ D.base = fun _ ↦ f (D.point (i, 0)) :=
    DenseRange.equalizer h (hf.comp D.open_base.continuous) continuous_const (funext seq)
  have all (z : D.Space) : f z = f (D.point (i, 0)) := by
    rcases z with z | b
    · exact congrFun eq z
    exact ((D.previous b).symm.agree hf).trans (congrFun eq (D.mark b))
  exact (all x).trans (all y).symm

theorem strongly_connected {i : I} (h : D.DenseRow i) : StronglyConnectedSpace D.Space :=
  ⟨fun f ↦ D.constant h f.continuous⟩

end Rows

end TopologyByExample.LineBridges
