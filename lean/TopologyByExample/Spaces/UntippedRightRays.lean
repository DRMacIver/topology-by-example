/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CodedRightDimension
public import TopologyByExample.Theorems.BasisMultiplicity
public import TopologyByExample.Theorems.Develop
import TopologyByExample.Theorems.ZeroDimensionalUnions

/-!
# The coded right rays without the top point

Removing the top point makes the basis point-countable. A symmetric
neighbourhood basis would partition the space into countably many discrete
sets, whereas every zero-dimensional subspace is countable.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Cardinal

namespace TopologyByExample.UntippedRightRays

open CodedRightRay

/-- Delete the distinguished point. -/
abbrev Space := ↥({x : CodedRightRay.Space | x ≠ tip})

theorem uncountable : Uncountable Space := by
  rw [uncountable_iff_not_countable]
  intro hc
  apply not_countable_univ (α := CodedRightRay.Space)
  refine ((countable_range (Subtype.val : Space → CodedRightRay.Space)).insert tip).mono ?_
  intro x _
  by_cases h : x = tip
  · exact .inl h
  exact .inr ⟨⟨x, h⟩, rfl⟩

theorem nontrivial : Nontrivial Space := by
  have := uncountable
  infer_instance

theorem nonempty : Nonempty Space := by
  have := nontrivial
  infer_instance

/-- Removing one point leaves cardinality ℵ₁. -/
theorem cardinality : #Space = aleph 1 :=
  le_antisymm ((mk_le_of_injective Subtype.val_injective).trans_eq CodedRightRay.cardinality)
    (aleph_one_le_iff.mpr (aleph0_lt_mk_iff.mpr uncountable))

/-- The real codes still induce a coarser metric topology. -/
theorem submetrizable : SubmetrizableSpace Space := by
  let f : Space → ℝ := fun x ↦ code x.val
  have hc : Continuous f := continuous_code.comp continuous_subtypeVal
  refine ⟨induced f inferInstance, continuous_iff_le_induced.mp hc, ?_⟩
  let : TopologicalSpace Space := induced f inferInstance
  exact (show IsEmbedding f from
    ⟨⟨rfl⟩, code.injective.comp Subtype.val_injective⟩).metrizableSpace

/-- The real base contributes countably many choices, as do the tails at each point. -/
theorem pointCountable : HasPointCountableBase Space := by
  let W (p : OmegaOne × countableBasis ℝ) : Set Space :=
    Subtype.val ⁻¹' (tail p.1 ∩ code ⁻¹' p.2.val)
  refine ⟨range W, isTopologicalBasis_of_isOpen_of_nhds ?_ ?_, fun x ↦ ?_⟩
  · rintro _ ⟨p, rfl⟩
    exact ((open_tail _).inter (((isBasis_countableBasis ℝ).isOpen p.2.property).preimage
      continuous_code)).preimage continuous_subtypeVal
  · intro x U hx ho
    obtain ⟨V, hv, rfl⟩ := isOpen_induced_iff.mp ho
    obtain ⟨a, A, ha, hxa, hxt, hsub⟩ := hv _ hx
    obtain ⟨B, hb, hxb, hB⟩ := (isBasis_countableBasis ℝ).exists_subset_of_mem_open hxa ha
    exact ⟨W (a, ⟨B, hb⟩), mem_range_self _, ⟨hxt, hxb⟩,
      fun _ hy ↦ hsub ⟨hy.1, hB hy.2⟩⟩
  have : Countable (countableBasis ℝ) := (countable_countableBasis _).to_subtype
  refine (((OmegaOne.countable_Iic x.val.idx).prod
    (countable_univ (α := countableBasis ℝ))).image W).mono ?_
  rintro _ ⟨⟨p, rfl⟩, hx⟩
  exact ⟨p, ⟨hx.1.resolve_left x.property, trivial⟩, rfl⟩

/-- Zero-dimensional pieces are also zero-dimensional in the original space. -/
theorem not_countableDimensional : ¬CountableDimensionalSpace Space := by
  rintro ⟨A, he, ha⟩
  have := uncountable
  apply not_countable_univ (α := Space)
  rw [← he]
  refine countable_iUnion fun n ↦ ?_
  have hz : ZeroDimensionalSpace (Subtype.val '' A n) :=
    PolishSpaces.zeroDimensionalSpace_image (IsInducing.subtypeVal (t := {x | x ≠ tip})) (ha n)
  have hc := @countable_of_zeroDimensional (Subtype.val '' A n) hz
  exact (hc.preimage (show Function.Injective (Subtype.val : Space → CodedRightRay.Space)
    from Subtype.val_injective)).mono (subset_preimage_image _ _)

/-- Symmetric neighbourhoods respecting the ordinal order give discrete levels. -/
theorem not_semi : ¬Develop.Semi Space := by
  rintro ⟨-, B, hs, hb⟩
  have pick (x : Space) : ∃ n, B n x ⊆ Subtype.val ⁻¹' tail x.val.idx := by
    obtain ⟨n, -, hn⟩ := (hb x).mem_iff.mp
      (((open_tail x.val.idx).preimage continuous_subtypeVal).mem_nhds
        (show x.val ∈ tail x.val.idx from .inr le_rfl))
    exact ⟨n, hn⟩
  choose n hn using pick
  let A (k : ℕ) := {x | n x = k}
  refine not_countableDimensional ⟨A, eq_univ_of_forall (fun x ↦
    mem_iUnion.mpr ⟨n x, rfl⟩), fun k ↦ ?_⟩
  suffices DiscreteTopology (A k) by infer_instance
  refine discreteTopology_subtype_iff'.mpr fun x hx ↦ ?_
  obtain ⟨U, hu, ho, hxu⟩ := mem_nhds_iff.mp ((hb x).mem_of_mem (i := k) trivial)
  refine ⟨U, ho, Subset.antisymm ?_ (singleton_subset_iff.mpr ⟨hxu, hx⟩)⟩
  rintro y ⟨hy, hy'⟩
  have hx' := hn x
  have hy'' := hn y
  rw [show n x = k from hx] at hx'
  rw [show n y = k from hy'] at hy''
  exact Subtype.ext (idx_injective (le_antisymm
    ((hy'' (hs _ _ _ (hu hy))).resolve_left x.property)
    ((hx' (hu hy)).resolve_left y.property)))

end TopologyByExample.UntippedRightRays
