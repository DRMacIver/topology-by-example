/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.MaltsevCompact.Lie.Model
import TopologyByExample.Theorems.SevenSphere.Characters
import TopologyByExample.Theorems.SevenSphere.Killing
import TopologyByExample.Theorems.SevenSphere.Roots
import Mathlib.Algebra.Lie.OfAssociative
import Mathlib.Algebra.Lie.Subalgebra

/-!
# A compact matrix group without characters cannot have dimension seven

For a connected compact group, a central element of the Lie algebra commutes
with the entire group. In the absence of nontrivial characters this forces the
centre of the Lie algebra to vanish. Its Killing form is then nondegenerate,
which rules out dimension seven.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

open Function Module
open scoped Matrix.Norms.Frobenius

namespace TopologyByExample.MaltsevCompact.Lie

variable {ι : Type} [Fintype ι] [DecidableEq ι]

attribute [local instance 100] LieRing.ofAssociativeRing

private noncomputable def Closed.lieSubalgebra (S : Closed ι) : LieSubalgebra ℝ (Mat ι) where
  toSubmodule := S.alg
  lie_mem' := fun hx hy ↦ S.bracket hx hy

/-- A compact connected matrix group with no nontrivial complex characters
has Lie algebra of dimension different from seven. -/
public theorem Model.finrank_ne_seven {G : Type} [TopologicalSpace G] [Group G]
    [CompactSpace G] [ConnectedSpace G] (R : Model G ι)
    (hχ : ∀ χ : G →* ℂ, Continuous χ → ∀ g, χ g = 1) : finrank ℝ R.group.alg ≠ 7 := by
  let L := R.group.lieSubalgebra
  change finrank ℝ L ≠ 7
  apply SevenSphere.finrank_ne_seven
  refine SevenSphere.killingForm_nondegenerate L.incl.toLinearMap Subtype.val_injective
    (fun X ↦ R.group.skew X.property) (fun _ _ ↦ rfl) ?_
  intro X hX
  refine Subtype.ext (SevenSphere.skew_commuting_eq_zero R.cont hχ
    (R.group.skew X.property) ?_ (fun t ↦ R.group.exp_smul_mem X.property t))
  intro g
  refine (R.group.commute_group R.connected ?_ (R.mem g)).eq.symm
  intro Y hY
  exact (sub_eq_zero.mp (show Y * X.val - X.val * Y = 0 from
    congrArg Subtype.val (hX ⟨Y, hY⟩))).symm

end TopologyByExample.MaltsevCompact.Lie
