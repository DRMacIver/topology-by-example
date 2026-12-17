/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.ConeLexicographicSquare
public import TopologyByExample.Spaces.LeafBundle018
public import TopologyByExample.Spaces.LeafBundle019
public import TopologyByExample.Spaces.LongLexicographicOrdinals
public import TopologyByExample.Spaces.ReverseNatExtensionOmegaOne
public import TopologyByExample.Spaces.TinyBundle009
public import TopologyByExample.Theorems.LeafBundle021
public import TopologyByExample.Theorems.OrdinalCardinalities

/-!
# The closed long lexicographic ray

Adding a greatest point preserves the continuum bound.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Cardinal

namespace TopologyByExample.LongLexicographicClosedRay

/-- The first block lies below the new greatest point. -/
theorem nontrivial : Nontrivial LongLexicographicClosedRay :=
  ⟨⟨((⊥ : LongLexicographicRay) : WithTop _), ⊤,
    (WithTop.coe_lt_top (⊥ : LongLexicographicRay)).ne⟩⟩

/-- The endpoint completes the linear order. -/
theorem complete_order : ∃ o : CompleteLinearOrder LongLexicographicClosedRay,
    @OrderTopology LongLexicographicClosedRay _ o.toPreorder :=
  ⟨inferInstance, inferInstance⟩

/-- The blocks and the index set both have cardinality at most continuum. -/
theorem cardinal_bound : #LongLexicographicClosedRay ≤ 𝔠 := by
  have hb : #LongLexicographicBlock ≤ 𝔠 :=
    (mk_le_of_injective (show Function.Injective
      (Subtype.val : LongLexicographicBlock → LexicographicHilbertCube) from
        Subtype.val_injective)).trans LexicographicHilbertCube.cardinality_continuum.le
  change #(Option (OmegaOne × LongLexicographicBlock)) ≤ 𝔠
  rw [mk_option, mk_prod, lift_id, lift_id, OrdinalCardinalities.omegaOne]
  calc
    _ ≤ 𝔠 * 𝔠 + 𝔠 := add_le_add (mul_le_mul' aleph_one_le_continuum hb)
      (one_le_aleph0.trans aleph0_lt_continuum.le)
    _ = _ := by rw [continuum_mul_self, continuum_add_self]

end TopologyByExample.LongLexicographicClosedRay
