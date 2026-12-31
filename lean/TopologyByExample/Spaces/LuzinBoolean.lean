/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.LuzinBooleanSpace
public import TopologyByExample.Spaces.LuzinBooleanPowers
public import TopologyByExample.Theorems.LuzinBooleanCountablePower
public import TopologyByExample.Theorems.LindelofPowers
import TopologyByExample.Theorems.Separation
import TopologyByExample.Theorems.Connectedness
import TopologyByExample.Theorems.SparseTwin042
import Mathlib.Topology.Baire.LocallyCompactRegular

/-!
# The Luzin Boolean group and its powers

Under CH the group is a nonseparable, perfectly normal Baire topological
group with no nontrivial convergent sequences. Every finite power is Baire
and hereditarily Rothberger. The countable power is hereditarily Lindelöf.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.LuzinBoolean

open Cardinal CoverGames

variable (h : continuum.{0} = ℵ₁)

/-- Each ambient meagre set meets a positive power only in a subset of countably
many continuous images of the preceding power. -/
theorem meagre_decomposition {n : ℕ} {M : Set (Power (n + 1))} (hm : IsMeagre M) :
    Covered (rows h) n (tuples (rows h) (n + 1) ∩ M) :=
  (goodSections h).covered hm

/-- All subspaces of all finite powers have Rothberger selection. -/
theorem hereditary_rothberger_powers (n : ℕ) (A : Set (Fin n → Space h)) :
    Wins .point .one .sequence A := by
  have he : IsEmbedding (fun x : Fin n → Space h ↦ fun i ↦ (x i).val) :=
    IsEmbedding.piMap (fun _ : Fin n ↦ IsEmbedding.subtypeVal)
  have he' : IsEmbedding (fun x : A ↦ fun i ↦ (x.val i).val) := he.comp IsEmbedding.subtypeVal
  exact ((goodSections h).selects n).rothberger he'
    (range_subset_iff.mpr fun x i ↦ (x.val i).property)

/-- Subspaces of the group have the stronger ω-Rothberger property. -/
theorem hereditary_omegaRothberger (A : Set (Space h)) : Wins .omega .one .sequence A := by
  have he : IsEmbedding (fun x : A ↦ x.val.val) :=
    IsEmbedding.subtypeVal.comp IsEmbedding.subtypeVal
  exact (goodSections h).omegaRothberger he (range_subset_iff.mpr fun x ↦ x.val.property)

/-- The group has the ω-Rothberger property. -/
theorem omegaRothberger : Wins .omega .one .sequence (Space h) := by
  have he : IsEmbedding (fun x : Space h ↦ x.val) := IsEmbedding.subtypeVal
  exact (goodSections h).omegaRothberger he (range_subset_iff.mpr fun x ↦ x.property)

/-- Each subspace is Lindelöf by applying selection to a constant cover. -/
theorem hereditarilyLindelof : HereditarilyLindelofSpace (Space h) := by
  refine ⟨fun A _ ↦ isLindelof_iff_lindelofSpace.mpr ?_⟩
  have he : IsEmbedding (fun x : A ↦ x.val.val) :=
    IsEmbedding.subtypeVal.comp IsEmbedding.subtypeVal
  have := separable_cube
  exact menger_lindelof (rothberger_of_luzin (dense_luzin h).2 he
    (range_subset_iff.mpr fun x ↦ x.val.property)).finite

/-- Every finite power is hereditarily Lindelöf. -/
theorem hereditarilyLindelof_powers (n : ℕ) :
    HereditarilyLindelofSpace (Fin n → Space h) :=
  ⟨fun A _ ↦ isLindelof_iff_lindelofSpace.mpr
    (menger_lindelof (hereditary_rothberger_powers h n A).finite)⟩

/-- Even the countable power is hereditarily Lindelöf. -/
theorem hereditarilyLindelof_countablePower : HereditarilyLindelofSpace (ℕ → Space h) :=
  hereditarilyLindelof_power (hereditarilyLindelof_powers h)

/-- In particular the space is powerfully Lindelöf. -/
theorem powerfullyLindelof : PowerfullyLindelof (Space h) := by
  have := hereditarilyLindelof_countablePower h
  infer_instance

/-- Subspaces of the Boolean cube have a clopen base. -/
theorem zeroDimensional : ZeroDimensionalSpace (Space h) := by
  have : ZeroDimensionalSpace Cube :=
    OpenProblems.Solutions.ClopenTranslationSwap.zeroDimensionalSpace_pi
  exact zeroDimensionalSpace_of_isInducing IsInducing.subtypeVal

/-- The regular hereditarily Lindelöf group is perfectly normal and T₁. -/
theorem perfectlyNormalT1 : PerfectlyNormalSpace (Space h) ∧ T1Space (Space h) := by
  have := hereditarilyLindelof h
  exact ⟨perfectlyNormalSpace_of_regularSpace_of_hereditarilyLindelofSpace, inferInstance⟩

/-- The square is also perfectly normal, so its closed diagonal is a Gδ. -/
theorem gdelta_diagonal : IsGδ (diagonal (Space h)) := by
  have : HereditarilyLindelofSpace (Space h × Space h) :=
    (Homeomorph.hereditarilyLindelofSpace_iff _root_.Homeomorph.finTwoArrow).mp
      (hereditarilyLindelof_powers h 2)
  exact perfectlyNormalSpace_of_regularSpace_of_hereditarilyLindelofSpace.closed_gdelta
    isClosed_diagonal

end TopologyByExample.LuzinBoolean
