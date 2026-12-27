/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Operators.CocountableRefinementSupports
public import TopologyByExample.Theorems.Pracompactness
public import TopologyByExample.Theorems.WeaklyLindelof
import Mathlib.Tactic.TypeStar

/-!
# Covering and selection properties of cocountable refinements

The open supports of a refined cover cover the original space.
When countable sets have dense complements, the closures of
these supports are also the refined closures.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample

namespace CocountableRefinement

variable {X : Type*} [TopologicalSpace X]

private theorem envelope_cover (𝒰 : Set (Set (CocountableRefinement X)))
    (ho : ∀ U ∈ 𝒰, IsOpen U) (hc : ⋃₀ 𝒰 = univ) (x : X) :
    ∃ i : 𝒰, x ∈ envelope i.val := by
  obtain ⟨U, hu, hx⟩ := mem_sUnion.mp (hc.symm ▸ mem_univ (ofOrig x) : ofOrig x ∈ ⋃₀ 𝒰)
  exact ⟨⟨_, hu⟩, mem_envelope (ho U hu) hx⟩

variable [BaireSpace X] [T1Space X]

private theorem closureCover {b : ClosureCoverSize} (h : ¬HasIsolatedPoint X)
    (hc : ClosureCover b X) : ClosureCover b (CocountableRefinement X) := by
  intro 𝒰 ho hu
  obtain ⟨s, hs, he⟩ := hc.elim (fun i : 𝒰 ↦ envelope i.val) (fun _ ↦ isOpen_envelope _)
    (envelope_cover 𝒰 ho hu)
  refine ⟨Subtype.val '' s, image_subset_iff.mpr (fun i _ ↦ i.property), hs.image _, fun x ↦ ?_⟩
  obtain ⟨i, hi, hx⟩ := he x.val
  exact ⟨_, mem_image_of_mem _ hi, (mem_closure_iff_envelope h (ho _ i.property) x).mpr hx⟩

/-- The finite closure-cover property of a crowded Baire T₁ space is unchanged. -/
theorem quasiHClosed_iff (h : ¬HasIsolatedPoint X) :
    QuasiHClosedSpace (CocountableRefinement X) ↔ QuasiHClosedSpace X :=
  ⟨fun hx ↦ hx.image continuous_toOrig toOrig_surjective,
    closureCover (b := .finite) h⟩

/-- The countable closure-cover property of a crowded Baire T₁ space is unchanged. -/
theorem almostLindelof_iff (h : ¬HasIsolatedPoint X) :
    AlmostLindelofSpace (CocountableRefinement X) ↔ AlmostLindelofSpace X :=
  ⟨fun hx ↦ hx.image continuous_toOrig toOrig_surjective,
    closureCover (b := .countable) h⟩

/-- Under the category hypothesis, a dense union of supports yields a dense union
of the corresponding refined open sets. -/
theorem weaklyLindelof_iff (h : ¬HasIsolatedPoint X) :
    WeaklyLindelofSpace (CocountableRefinement X) ↔ WeaklyLindelofSpace X := by
  constructor
  · intro hr
    exact WeaklyLindelofSpace.image continuous_toOrig toOrig_surjective
  intro hx
  constructor
  intro 𝒰 ho hu
  obtain ⟨s, hs, hd⟩ := WeaklyLindelofSpace.elim (fun i : 𝒰 ↦ envelope i.val)
    (fun _ ↦ isOpen_envelope _) (envelope_cover 𝒰 ho hu)
  refine ⟨Subtype.val '' s, image_subset_iff.mpr (fun i _ ↦ i.property), hs.image _,
    dense_iff_inter_open.mpr ?_⟩
  intro V hv hn
  obtain ⟨x, hx, hi⟩ := hd.inter_open_nonempty _ (isOpen_envelope V) (nonempty_envelope hv hn)
  obtain ⟨i, hi, hx'⟩ := mem_iUnion₂.mp hi
  obtain ⟨y, hy, hy'⟩ := inter_of_envelope h (W := V) (V := i.val) ⟨x, hx, hx'⟩
  exact ⟨y, hy, mem_sUnion.mpr ⟨_, mem_image_of_mem _ hi, hy'⟩⟩

/-- Feeble compactness passes to the refinement under the category hypothesis. -/
theorem feeblyCompact_iff (h : ¬HasIsolatedPoint X) :
    FeeblyCompactSpace (CocountableRefinement X) ↔ FeeblyCompactSpace X := by
  refine ⟨fun hr ↦ hr.dense_image continuous_toOrig toOrig_surjective.denseRange, ?_⟩
  intro hx U ho hn
  obtain ⟨x, hc⟩ := hx (fun n ↦ envelope (U n)) (fun _ ↦ isOpen_envelope _)
    (fun n ↦ nonempty_envelope (ho n) (hn n))
  refine ⟨ofOrig x, fun V hv ↦ ?_⟩
  obtain ⟨W, hw, hw', hm⟩ := mem_nhds_iff.mp hv
  refine (hc _ ((isOpen_envelope W).mem_nhds (mem_envelope hw' hm))).mono fun n hi ↦ ?_
  exact (inter_of_envelope h hi).mono (inter_subset_inter hw le_rfl)

/-- Sequential pseudocompactness passes to the refinement under the category hypothesis. -/
theorem sequentiallyPseudocompact_iff (h : ¬HasIsolatedPoint X) :
    SequentiallyPseudocompactSpace (CocountableRefinement X) ↔
      SequentiallyPseudocompactSpace X := by
  refine ⟨fun hr ↦ hr.dense_image continuous_toOrig toOrig_surjective.denseRange, ?_⟩
  intro hx U ho hn
  obtain ⟨x, φ, hφ, hc⟩ := hx (fun n ↦ envelope (U n)) (fun _ ↦ isOpen_envelope _)
    (fun n ↦ nonempty_envelope (ho n) (hn n))
  refine ⟨ofOrig x, φ, hφ, fun V hv ↦ ?_⟩
  obtain ⟨W, hw, hw', hm⟩ := mem_nhds_iff.mp hv
  refine (hc _ ((isOpen_envelope W).mem_nhds (mem_envelope hw' hm))).mono fun n hi ↦ ?_
  exact (inter_of_envelope h hi).mono (inter_subset_inter hw le_rfl)

end CocountableRefinement

end TopologyByExample
