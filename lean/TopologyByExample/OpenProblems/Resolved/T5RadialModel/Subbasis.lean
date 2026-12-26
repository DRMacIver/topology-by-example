/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.T5RadialModel.Basis
public import TopologyByExample.OpenProblems.Resolved.T5RadialModel.Spread
import TopologyByExample.Cardinals.Inequalities
import TopologyByExample.Theorems.DispersionPathCardinality

/-!
# A small basis for the sequential closure of a set of rows

Use the open sets meeting only countably many rows to restrict a basis.
There are at most continuum many sequential limits. Thus the incidence
principle can be applied to this subspace even when the original space
has much larger cardinality.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.CompactHausdorff.Radiality

open Set Filter Topology TopologicalSpace Function

open Cardinal Cardinals Cardinals.Standard

/-- A small basis can be restricted to the sets of countable trace
when every point has such a neighbourhood. -/
theorem small_basis {Z : Type} [TopologicalSpace Z] (r : OmegaOne → Z)
    (hw : weight Z ≤ ℵ₁)
    (hl : ∀ z : Z, ∃ U : Set Z, IsOpen U ∧ z ∈ U ∧ (r ⁻¹' U).Countable) :
    ∃ O : OmegaOne → Set Z, IsTopologicalBasis (range O) ∧ ∀ i, (r ⁻¹' O i).Countable := by
  classical
  obtain ⟨B, hb, hB⟩ := exists_basis_mk_le_weight Z
  let C := {U ∈ B | (r ⁻¹' U).Countable}
  have hc : IsTopologicalBasis C := by
    refine isTopologicalBasis_of_isOpen_of_nhds (fun _ h ↦ hb.isOpen h.1) ?_
    intro z U hz hu
    obtain ⟨V, hv, h, ht⟩ := hl z
    obtain ⟨W, hw, hz', hs⟩ := hb.exists_subset_of_mem_open
      (show z ∈ U ∩ V from ⟨hz, h⟩) (hu.inter hv)
    exact ⟨W, ⟨hw, ht.mono (preimage_mono (hs.trans inter_subset_right))⟩,
      hz', hs.trans inter_subset_left⟩
  obtain ⟨W, hw', -⟩ := hc.exists_subset_of_mem_open (mem_univ (r ⊥)) isOpen_univ
  have : Nonempty C := ⟨⟨W, hw'⟩⟩
  obtain ⟨e⟩ : Nonempty (C ↪ OmegaOne) :=
    ((mk_le_mk_of_subset (show C ⊆ B from fun _ h ↦ h.1)).trans
      (hB.trans hw)).trans_eq mk_omegaOne.symm
  let O (i : OmegaOne) := (invFun e i).val
  have he : range O = C := by
    refine Set.ext fun V ↦ ⟨?_, fun h ↦ ⟨e ⟨V, h⟩, ?_⟩⟩
    · rintro ⟨i, rfl⟩
      exact (invFun e i).property
    exact congrArg Subtype.val (leftInverse_invFun e.injective ⟨V, h⟩)
  exact ⟨O, he.symm ▸ hc, fun i ↦ (invFun e i).property.2⟩

/-- The selected rows must have a sequential limit around which their
original family is uncountable in every neighbourhood. -/
theorem seq_obstruction (h : Forcing.IncidenceTable.Principle)
    {X : Type} [TopologicalSpace X] [CompactSpace X] [T2Space X] [CompletelyNormalSpace X]
    [SeqCompactSpace X] [CountableSpread X] (hw : weight X ≤ ℵ₁)
    (r : OmegaOne → X) (hr : Injective r) (S : Set OmegaOne) (hu : ¬ S.Countable)
    (hcov : ∀ x ∈ seqClosure (r '' S), ∃ U : Set X, IsOpen U ∧ x ∈ U ∧
      (r ⁻¹' U).Countable) : False := by
  let Z := seqClosure (r '' S)
  have : SeqCompactSpace Z := by
    apply isSeqCompact_iff_seqCompactSpace.mp
    intro u hu
    obtain ⟨x, φ, hφ, hx⟩ := SeqCompactSpace.tendsto_subseq u
    exact ⟨x, seqClosed _ (fun n ↦ hu (φ n)) hx, φ, hφ, hx⟩
  have : CountableSpread Z := countableSpread_of_embedding IsEmbedding.subtypeVal
  obtain ⟨e⟩ : Nonempty (OmegaOne ↪ S) := mk_omegaOne.le.trans (aleph_one_le_iff.mpr
    (aleph0_lt_mk_iff.mpr (not_countable_iff.mp (mt countable_coe_iff.mp hu))))
  let p (a : OmegaOne) : Z := ⟨r (e a), subset_seqClosure (mem_image_of_mem _ (e a).property)⟩
  have hp : Injective p := fun _ _ he ↦
    e.injective (Subtype.ext (hr (congrArg Subtype.val he)))
  have hz : #Z ≤ Cardinal.aleph 2 := by
    have : UniqueSequentialLimitsSpace X := ⟨fun hx hy ↦ tendsto_nhds_unique hx hy⟩
    apply le_trans _ h.2.1.le
    exact DispersionPathDensity.seqClosure_card (mk_image_le.trans
      ((mk_set_le S).trans (mk_omegaOne.le.trans aleph_one_le_continuum)))
  have hl (z : Z) : ∃ U : Set Z, IsOpen U ∧ z ∈ U ∧ (p ⁻¹' U).Countable := by
    obtain ⟨U, ho, hm, hc⟩ := hcov _ z.property
    exact ⟨Subtype.val ⁻¹' U, ho.preimage continuous_subtypeVal, hm,
      hc.preimage (Subtype.val_injective.comp e.injective)⟩
  obtain ⟨O, hb, hc⟩ := small_basis p ((weight_subtype_le _).trans hw) hl
  exact Forcing.IncidenceTable.obstruction h.2.2 hz hp hb hc
    (Forcing.IncidenceTable.expands_subspace Z)

end TopologyByExample.CompactHausdorff.Radiality
