/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CantorCopies
public import TopologyByExample.Theorems.LocalProperties
public import TopologyByExample.Theorems.CoverGames
import TopologyByExample.Theorems.ResidualCantor
import TopologyByExample.Theorems.FunctionallyCountableRothberger
import TopologyByExample.Operators.StrategicMenger
import Mathlib.Topology.LocalAtTarget

/-!
# Closed Cantor copies in Lindelöf locally Hausdorff spaces

Pull back a countable cover by open Hausdorff subspaces. A Cantor set
avoiding the boundaries of the preimages meets each preimage in a
compact set, giving a closed embedding on each member of the cover.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X] [LocallyHausdorffSpace X]

/-- A continuous injection from a Polish space without isolated points to a Lindelöf
locally Hausdorff space restricts to a closed Cantor embedding in every nonempty open
part of its domain. -/
theorem exists_closed_cantor_of_locallyHausdorff [LindelofSpace X]
    {D : Type*} [TopologicalSpace D] [PolishSpace D] [PerfectSpace D]
    {f : D → X} (hf : Continuous f) (hi : Function.Injective f)
    {U : Set D} (ho : IsOpen U) (hu : U.Nonempty) :
    ∃ g : (ℕ → Bool) → D, IsClosedEmbedding g ∧ range g ⊆ U ∧ IsClosedEmbedding (f ∘ g) := by
  have charts (x : X) : ∃ V : Set X, IsOpen V ∧ x ∈ V ∧ T2Space V := by
    obtain ⟨W, hw, ht⟩ := LocallyHausdorffSpace.out x
    obtain ⟨V, hv, hv', hx⟩ := mem_nhds_iff.mp hw
    exact ⟨V, hv', hx, (IsEmbedding.inclusion hv).t2Space⟩
  choose V hv hx ht using charts
  obtain ⟨S, hs, hc⟩ := isLindelof_univ.elim_countable_subcover V hv
    (fun x _ ↦ mem_iUnion.mpr ⟨x, hx x⟩)
  have : Countable S := hs.to_subtype
  let W (i : S) := V i.val
  have hw : ⋃ i, W i = univ := by
    refine eq_univ_of_forall fun x ↦ ?_
    obtain ⟨i, hi, hxi⟩ := mem_iUnion₂.mp (hc (mem_univ x))
    exact mem_iUnion.mpr ⟨⟨i, hi⟩, hxi⟩
  have hr : (⋂ i, coborder (f ⁻¹' W i)) ∈ residual D :=
    countable_iInter_mem.mpr fun i ↦ residual_of_dense_open
      ((hv i.val).preimage hf).isLocallyClosed.isOpen_coborder dense_coborder
  obtain ⟨g, hg, hg'⟩ := exists_cantor_subset_of_mem_residual
    (fun x ↦ not_isOpen_singleton x) hr ho hu
  refine ⟨g, hg, range_subset_iff.mpr fun p ↦ (hg' p).2, ?_⟩
  have hfg := hf.comp hg.continuous
  have hcov := IsOpenCover.of_sets (v := W) (fun i ↦ hv i.val) hw
  refine (hcov.isClosedEmbedding_iff_restrictPreimage hfg).mpr fun i ↦ ?_
  change IsClosedEmbedding ((W i).restrictPreimage (f ∘ g))
  have he : (f ∘ g) ⁻¹' W i = g ⁻¹' closure (f ⁻¹' W i) := by
    ext p
    exact ⟨fun hp ↦ subset_closure (s := f ⁻¹' W i) hp,
      mem_coborder_iff_imp.mp (mem_iInter.mp (hg' p).1 i)⟩
  have : CompactSpace ((f ∘ g) ⁻¹' W i) := by
    rw [← isCompact_iff_compactSpace, he]
    exact (isClosed_closure.preimage hg.continuous).isCompact
  have : T2Space (W i) := ht i.val
  exact hfg.restrictPreimage.isClosedEmbedding ((hi.comp hg.injective).restrictPreimage _)

/-- A locally Hausdorff space containing a Cantor copy cannot be Rothberger. -/
theorem ContainsCantorSet.not_rothberger_of_locallyHausdorff (h : ContainsCantorSet X) :
    ¬ CoverGames.Wins .point .one .sequence X := by
  intro hr
  have : LindelofSpace X := CoverGames.menger_lindelof hr.finite
  have : PolishSpace (ℕ → Bool) := {}
  obtain ⟨f, hf⟩ := h
  obtain ⟨g, -, -, he⟩ := exists_closed_cantor_of_locallyHausdorff
    hf.continuous hf.injective isOpen_univ univ_nonempty
  exact not_scattered_cantor (ScatteredSpace.of_compact_rothberger (SumMenger.closed he hr))

end TopologyByExample
