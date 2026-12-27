/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ConnectedCuts.Punctures
public import TopologyByExample.Theorems.ConnectedCuts.UltrafilterCube
public import TopologyByExample.Theorems.ConnectedCuts.Conj5RestorationFilter

/-!
# Projective complexity of the restoration family

A restoration adds the flagged points of the core back into its
complement. Membership in the variable part is a countable union of
closed conditions. The preceding pair criterion gives the second
projective upper bound uniformly over all flags.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology

namespace TopologyByExample.ConnectedCuts

open TopologicalSpace
open scoped Function

namespace Components

open MeasureTheory DescriptiveSetTheory
open Conj5Restoration

open _root_.TopologyByExample.ConnectedCuts.Cube

variable {X : Type} [TopologicalSpace X] {Y D : Set X}

/-- Supports whose restorations have no finite dispersion set. -/
def restorations (Y D : Set X) : Set (D → Bool) :=
  {a | ¬ Conj5Restoration.Small (restore Y D (chosen a))}

theorem restored_borel [T1Space X] (hY : MeasurableSet[borel X] Y) (hD : D.Countable) :
    BorelFamily (fun a ↦ restore Y D (chosen a)) := by
  have := hD.to_subtype
  have hd : MeasurableSet[borel X] D := by
    let := borel X
    have : BorelSpace X := ⟨rfl⟩
    exact hD.measurableSet
  let Z := (D → Bool) × X
  let P (d : D) := {p : Z | p.1 d = true ∧ d.val = p.2}
  have he : {p : Z | p.2 ∈ restore Y D (chosen p.1)} =
      Prod.snd ⁻¹' (Y \ D) ∪ ⋃ d, P d := by
    ext p
    simp only [restore, mem_ofPred_eq, mem_union, mem_image, chosen, mem_preimage, mem_iUnion, P]
  unfold BorelFamily
  rw [he]
  refine (borel_preimage (hY.diff hd) continuous_snd).union
    (MeasurableSet.iUnion fun d ↦ borel_closed ?_)
  exact (isClosed_eq ((continuous_apply d).comp continuous_fst) continuous_const).inter
    (show IsClosed {p : Z | d.val = p.2} by
      simp_rw [eq_comm (a := d.val)]
      exact (isClosed_singleton (x := d.val)).preimage continuous_snd)

variable [PolishSpace X] [BiconnectedSpace X]

theorem restored_pairs_iff (hDY : D ⊆ Y) (ht : IsTotallyDisconnected (Y \ D)) (a : D → Bool) :
    a ∈ restorations Y D ↔ WitnessPair D (restore Y D (chosen a)) ∧
      ∀ x, WitnessPair D (restore Y D (chosen a) \ {x}) :=
  not_small_iff_pairs (totallyDisconnected_mono ht
    (sdiff_subset_sdiff_left (restore_subset hDY _)))

theorem restorations_pi12 (hY : MeasurableSet[borel X] Y) (hD : D.Countable)
    (hDY : D ⊆ Y) (ht : IsTotallyDisconnected (Y \ D)) : Pi12 (restorations Y D) := by
  have := hD.to_subtype
  have : PolishSpace (D → Bool) := by constructor
  exact nonsmall_pi12 (restored_borel hY hD) hD fun a ↦
    totallyDisconnected_mono ht (sdiff_subset_sdiff_left (restore_subset hDY _))

omit [PolishSpace X] [BiconnectedSpace X] in
theorem restorations_eq_family {U : Ultrafilter D}
    (hU : ∀ A : Set D, A ∈ U ↔ ¬ Conj5Restoration.Small (restore Y D A)) :
    restorations Y D = family U :=
  Set.ext fun a ↦ (hU (chosen a)).symm

end Components

end TopologyByExample.ConnectedCuts
