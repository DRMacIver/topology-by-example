/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ChartDimension.Pieces
public import TopologyByExample.Theorems.LocalCountabilityMaps
public import TopologyByExample.Theorems.ZeroDimensionalUnions

/-!
# Matching pieces across locally countable families of fibres

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.ChartDimension

noncomputable section

open PolishSpaces

variable {X J : Type*} [TopologicalSpace X] [TopologicalSpace J]
  [RegularSpace X] [T1Space X] [loc : LocallySecondCountableSpace X] [T1Space J]
  {p : X → J}

/-- Zero-dimensionality of fibres is local when only countably
many of them meet a neighbourhood. -/
theorem LocallyCountable.zero_fibres (h : LocallyCountable p) (hp : Continuous p)
    (hz : ∀ j, ZeroDimensionalSpace (p ⁻¹' {j})) : ZeroDimensionalSpace X := by
  rw [zeroDimensionalSpace_iff_isTopologicalBasis_isClopen]
  refine isTopologicalBasis_of_isOpen_of_nhds (fun _ hw ↦ hw.isOpen) fun x U hx ho ↦ ?_
  have : Nonempty J := ⟨p x⟩
  obtain ⟨V, hv, hc⟩ := h x
  obtain ⟨W, hw, hW⟩ := loc.out x
  obtain ⟨a, ha⟩ := countable_iff_exists_subset_range.mp hc
  obtain ⟨D, hd, hx', hs⟩ := clopen_inside (inter_mem (inter_mem hv hw) (ho.mem_nhds hx))
    (fun S hS _ ↦ by
      have := (IsEmbedding.inclusion (hS.trans
        (inter_subset_left.trans inter_subset_right))).secondCountableTopology
      have := zeroDimensionalSpace_of_countable_isClosed_union
        (fun n ↦ (Subtype.val : S → X) ⁻¹' (p ⁻¹' {a n}))
        (fun n ↦ (isClosed_singleton.preimage hp).preimage continuous_subtypeVal)
        (eq_univ_of_forall fun y ↦ by
          obtain ⟨n, hn⟩ := ha (mem_image_of_mem p (hS y.property).1.1)
          exact mem_iUnion.mpr ⟨n, hn.symm⟩)
        (fun n ↦ zeroDimensionalSpace_preimage (hz _) inter_subset_right)
      exact zeroDimensional_lindelof_coveringDimLe_zero)
  exact ⟨D, hd, hx', hs.trans inter_subset_right⟩

/-- A uniform finite bound on the number of pieces in each fibre
still suffices for the whole space. -/
theorem LocallyCountable.of_fibres (h : LocallyCountable p) (hp : Continuous p)
    {n : ℕ} (hb : ∀ j, Pieces (p ⁻¹' {j}) n) : Pieces X n := by
  choose S hs hc using hb
  let A (i : Fin n) := ⋃ j, Subtype.val '' S j i
  refine ⟨A, fun i ↦ ?_, fun x ↦ ?_⟩
  · have : LocallySecondCountableSpace (A i) :=
      LocallySecondCountableSpace.of_embedding IsEmbedding.subtypeVal
    apply (h.restrict (A i)).zero_fibres (hp.comp continuous_subtypeVal)
    intro j
    apply zeroDimensionalSpace_preimage (C := p ⁻¹' {j})
      (zeroDimensionalSpace_image IsInducing.subtypeVal (hs j i))
    rintro x ⟨hx, (he : p x = j)⟩
    obtain ⟨k, y, hy, rfl⟩ := mem_iUnion.mp hx
    have hk : k = j := (show p y.val = k from y.property).symm.trans he
    subst k
    exact ⟨y, hy, rfl⟩
  obtain ⟨i, hi⟩ := hc (p x) ⟨x, rfl⟩
  exact ⟨i, mem_iUnion.mpr ⟨p x, ⟨x, rfl⟩, hi, rfl⟩⟩

end

end TopologyByExample.ChartDimension
