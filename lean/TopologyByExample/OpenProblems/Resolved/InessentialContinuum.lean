/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Opit2Ch18To37
import TopologyByExample.OpenProblems.Resolved.CutContinuum
import TopologyByExample.OpenProblems.Resolved.DrilledSeparator
import TopologyByExample.OpenProblems.Resolved.InessentialMaps
import TopologyByExample.OpenProblems.Resolved.SolenoidImage
import Mathlib.Topology.Metrizable.Urysohn
import Mathlib.Topology.MetricSpace.ProperSpace.Real
import Mathlib.Tactic

/-!
# A two-dimensional continuum without essential maps to the sphere

We refute the statement that every hereditarily indecomposable metric continuum of covering
dimension `n ≥ 2` admits an essential map to the `n`-dimensional sphere. The counterexample has
dimension two. It lies in a separator `Z` between the bottom and the top of the three-dimensional
cube such that of two subcontinua of `Z` which meet one contains the other, and such that the
complement of `Z` in the space is connected. A minimal closed subset `X` of `Z` on which any two
functions with the right signs on the vertical faces have a common zero is a continuum of
dimension two. Its complement in the space is connected, and so every map from `X` to the
two-dimensional sphere is homotopic to a constant map.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Topology

namespace TopologyByExample.OpenProblems.Resolved.DrilledSeparators

open Opit2Ch18To37

private theorem isConnected_face (c : unitInterval) : IsConnected {x : Cube | x 2 = c} := by
  have h : {x : Cube | x 2 = c} = range fun x : Cube ↦ Function.update x 2 c := by
    ext x
    refine ⟨fun hx ↦ ⟨x, ?_⟩, ?_⟩
    · have hx : x 2 = c := hx
      simp only [← hx, Function.update_eq_self]
    · rintro ⟨y, rfl⟩
      exact Function.update_self (2 : Fin 3) c y
  rw [h]
  exact isConnected_range (by fun_prop)

/-- Not every two-dimensional hereditarily indecomposable metric continuum admits an essential map
to the two-dimensional sphere. -/
theorem op1211 : ¬ KrasinkiewiczHiDimNEssentialMapToSphere := by
  intro h
  have : LocallyConnectedSpace unitInterval := locallyConnectedSpace_of_orderTopology
  have : PathConnectedSpace unitInterval :=
    isPathConnected_iff_pathConnectedSpace.1 ((convex_Icc (0 : ℝ) 1).isPathConnected ⟨0, by simp⟩)
  have : PathConnectedSpace Cube := ⟨⟨fun _ ↦ 0⟩, fun x y ↦
    ⟨Path.pi fun i ↦ PathConnectedSpace.somePath (x i) (y i)⟩⟩
  have hface : ∀ c : unitInterval, IsClosed {x : Cube | x 2 = c} := fun c ↦
    isClosed_eq (continuous_apply 2) continuous_const
  obtain ⟨Z, hZc, hZn, hZs, hZj⟩ := exists_drilled_separator (hface 0) (isConnected_face 0)
    (hface 1) (isConnected_face 1)
    (disjoint_left.2 fun x h0 h1 ↦ zero_ne_one ((show x 2 = 0 from h0).symm.trans h1))
  obtain ⟨X, hXZ, hXc, hXp, hXl⟩ := exists_connected hZc (linked_of_separator hZs)
  have hXn : Nested X := fun K L hK hL ↦ hZn K L (hK.trans hXZ) (hL.trans hXZ)
  have hdim := not_coveringDimLe_one hXl
  have : CompactSpace X := isCompact_iff_compactSpace.1 hXc.isCompact
  have hnt : Nontrivial X := by
    by_contra hsub
    rw [not_nontrivial_iff_subsingleton] at hsub
    refine hdim fun k U hU hc ↦ ?_
    rcases isEmpty_or_nonempty X with hE | ⟨⟨x⟩⟩
    · exact ⟨0, fun i ↦ i.elim0, fun i ↦ i.elim0, eq_univ_of_forall fun y ↦ hE.elim y,
        fun y ↦ hE.elim y⟩
    obtain ⟨i, hi⟩ := mem_iUnion.1 (hc.ge (mem_univ x))
    refine ⟨1, fun _ ↦ univ, fun _ ↦ ⟨isOpen_univ, i, fun y _ ↦ Subsingleton.elim x y ▸ hi⟩,
      iUnion_const _, fun y ↦ ?_⟩
    exact (ncard_le_ncard (subset_univ _)).trans (by simp)
  have : ConnectedSpace X := isConnected_iff_connectedSpace.1
    ⟨nonempty_coe_sort.1 inferInstance, hXp⟩
  have hcont : IsContinuum X := ⟨hnt, inferInstance, inferInstance, inferInstance⟩
  have hN : HasNestedSubcontinua X := fun K L hK hKc hL hLc hKL ↦ by
    have := hXn (Subtype.val '' K) (Subtype.val '' L) (Subtype.coe_image_subset _ _)
      (Subtype.coe_image_subset _ _) (hK.image continuous_subtypeVal)
      (hL.image continuous_subtypeVal) (hKc.image _ continuous_subtypeVal.continuousOn)
      (hLc.image _ continuous_subtypeVal.continuousOn)
      (hKL.elim fun x hx ↦ ⟨x, mem_image_of_mem _ hx.1, mem_image_of_mem _ hx.2⟩)
    simpa only [image_subset_image_iff Subtype.val_injective] using this
  obtain ⟨f, hf, hfe⟩ := h 2 X le_rfl ⟨hcont, IsEmbedding.subtypeVal.metrizableSpace⟩
    (ConvexPieces.isHereditarilyIndecomposable_of_nested hN hcont) (hXn.coveringDimLe hXc) hdim
  have hj : IsClosedEmbedding fun x : X ↦ incl x.val :=
    isClosedEmbedding_incl.comp hXc.isClosedEmbedding_subtypeVal
  have hr : range (fun x : X ↦ incl x.val) = incl '' X := by
    rw [← Function.comp_def, range_comp, Subtype.range_coe]
  obtain ⟨H, hH, hH0, hH1⟩ := exists_homotopy hj (hr ▸ isPreconnected_compl hZn hZj hXZ) hf
  exact hfe H hH hH0 hH1

end TopologyByExample.OpenProblems.Resolved.DrilledSeparators
