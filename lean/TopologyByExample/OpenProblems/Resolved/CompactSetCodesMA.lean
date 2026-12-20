/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.CardinalInvariantsAndPartitions
public import TopologyByExample.Axioms.SetTheoryFoundation
import all TopologyByExample.OpenProblems.Resolved.OmegaOneCoverBounds
import all TopologyByExample.OpenProblems.Resolved.CollectionwiseSquareMA
import TopologyByExample.Theorems.CompactPerfectlyNormalSeparable
import TopologyByExample.Theorems.CountableSpread
import TopologyByExample.Theorems.GDeltaProperties
import TopologyByExample.Theorems.LeafBundle027

/-!
# Counting compact sets under Martin's axiom

Countable spread and Gδ points bound the whole space by the continuum.
The compact subsets are first countable, and MA(ℵ₁) makes each of them perfectly
normal and separable. Countable dense subsets therefore code the compact sets.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

open Set Cardinal TopologicalSpace

namespace TopologyByExample.OpenProblems.Resolved.CompactSetCodesMA

/-- The positive consistency direction of TBE-OP-4058. -/
public theorem op4058 (h : SetTheory.MartinsAxiomKappa ℵ₁) :
    CardinalInvariantsAndPartitions.CompactSubsetsBoundByExpPseudocharacterSpread := by
  intro X t hr ht hp hs
  have : CountableSpread X := by
    constructor
    intro D hd
    apply le_aleph0_iff_set_countable.mp
    refine le_trans (b := topSpread X) ?_ hs
    refine le_csSup ⟨#X, ?_⟩ ⟨D, hd, rfl⟩
    rintro _ ⟨A, _, rfl⟩
    exact mk_set_le _
  have hg (x : X) : IsGδ ({x} : Set X) := by
    obtain ⟨B, hc, ho, he⟩ := OmegaOneCoverBounds.isolate hp x
    exact ⟨B, ho, hc, he.symm⟩
  have hsize := PiBounds.spread hg
  have code (K : {K : Set X | IsCompact K}) : ∃ D : Set X, #D ≤ ℵ₀ ∧ closure D = K.val := by
    have hk : IsCompact K.val := K.property
    have : CompactSpace K.val := isCompact_iff_compactSpace.mp hk
    have : FirstCountableTopology K.val :=
      firstCountable_of_weaklyLocallyCompact_of_gdeltaPoints fun x ↦ by
        have he : (Subtype.val : K.val → X) ⁻¹' {x.val} = {x} := by
          ext y
          exact Subtype.val_injective.eq_iff
        rw [← he]
        exact (hg x.val).preimage continuous_subtypeVal
    have : CountableSpread K.val := countableSpread_of_embedding Topology.IsEmbedding.subtypeVal
    have : PerfectlyNormalSpace K.val := CollectionwiseSquareMA.perfect h
    have : SeparableSpace K.val := separableSpace_of_compact_perfectlyNormal_of_maAlephOne h
    obtain ⟨D, hc, hd⟩ := exists_countable_dense K.val
    exact ⟨Subtype.val '' D, le_aleph0_iff_set_countable.mpr (hc.image _),
      Subset.antisymm (closure_minimal (Subtype.coe_image_subset _ _) hk.isClosed)
        (Subtype.dense_iff.mp hd)⟩
  choose D hc he using code
  let f : {K : Set X | IsCompact K} → {D : Set X // #D ≤ ℵ₀} := fun K ↦ ⟨D K, hc K⟩
  have hf : Function.Injective f := by
    intro K L hkl
    have eq : D K = D L := congrArg Subtype.val hkl
    exact Subtype.ext ((he K).symm.trans ((congrArg closure eq).trans (he L)))
  exact (mk_le_of_injective hf).trans ((mk_bounded_set_le X ℵ₀).trans
    ((power_le_power_right (max_le hsize aleph0_le_continuum)).trans_eq continuum_power_aleph0))

end TopologyByExample.OpenProblems.Resolved.CompactSetCodesMA
