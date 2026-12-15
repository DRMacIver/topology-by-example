/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Cardinals.StandardOrdered
public import TopologyByExample.Cardinals.StandardLines
public import TopologyByExample.Cardinals.StandardLong
public import TopologyByExample.Spaces.LongLexicographicProduct
import TopologyByExample.Theorems.BaloghCantorBouquetMainClosures
import TopologyByExample.Crosswalk.AssertDecl

/-!
# The long lexicographic ray and its product

The block projection witnesses high cellularity. Compact initial
segments bound the Lindelöf degree, while the cofinality of the
ordered sum controls the local invariants at the added endpoint.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Cardinal Set Topology

namespace TopologyByExample.Cardinals.Standard

open LongLexicographicRay

/-- The minima of the blocks are cofinal. -/
theorem longLex_cofinal (x : LongLexicographicRay) : ∃ i, x ≤ ofOmegaOne i :=
  ⟨_, (lt_ofOmegaOne_iff.mpr (Order.lt_succ (ofLex x).1)).le⟩

/-- Projection onto a single block witnesses high cellularity. -/
theorem cellularity_longLex : 𝔠 ≤ cellularity LongLexicographicRay :=
  cellularity_lexHilbert.trans (cellularity_le_of_continuous_surjective
    (continuous_blockClamp ⊥) (surjective_blockClamp ⊥))

/-- One compact initial segment per ordinal suffices. -/
theorem lindelofDegree_longLex : lindelofDegree LongLexicographicRay ≤ ℵ₁ :=
  lindelofDegree_le_of_compact_cover aleph0_lt_aleph_one.le mk_omegaOne.le
    (fun i ↦ Iic (ofOmegaOne i)) (fun i ↦ by
      simpa only [Icc_bot] using isCompact_Icc (a := (⊥ : LongLexicographicRay))
        (b := ofOmegaOne i)) longLex_cofinal

private theorem character_longLex : character LongLexicographicRay ≤ ℵ₁ :=
  (character_eq_aleph0_iff.mpr MainClosures.longLexicographicRay_firstCountableTopology).trans_le
    aleph0_lt_aleph_one.le

/-- First countability away from the endpoint and the cofinal block minima at it. -/
theorem character_longLexClosed : character LongLexicographicClosedRay ≤ ℵ₁ :=
  character_withTop_le character_longLex mk_omegaOne.le ofOmegaOne longLex_cofinal

/-- Countably many points cannot accumulate at the last point. -/
theorem piCharacter_longLexClosed : ℵ₁ ≤ piCharacter LongLexicographicClosedRay :=
  (withTop_lower (X := LongLexicographicRay) (κ := ℵ₁) fun _ hs ↦
    bddAbove_of_countable (le_aleph0_iff_set_countable.mp (lt_aleph_one_iff.mp hs))).1

/-- The first factor supplies a cellular family. -/
theorem cellularity_longLexProduct : 𝔠 ≤ cellularity LongLexicographicProduct :=
  cellularity_longLex.trans
    (cellularity_le_of_continuous_surjective (Y := LongLexicographicRay)
      (X := LongLexicographicRay × LongLexicographicClosedRay) continuous_fst Prod.fst_surjective)

/-- The compact second factor preserves the Lindelöf degree. -/
theorem lindelofDegree_longLexProduct : lindelofDegree LongLexicographicProduct ≤ ℵ₁ :=
  (lindelofDegree_prod_compact_right LongLexicographicRay LongLexicographicClosedRay).trans_le
    lindelofDegree_longLex

/-- Both factors have character at most ℵ₁. -/
theorem character_longLexProduct : character LongLexicographicProduct ≤ ℵ₁ :=
  (character_prod LongLexicographicRay LongLexicographicClosedRay).trans_le
    (max_le character_longLex character_longLexClosed)

/-- The second factor has uncountable π-character. -/
theorem piCharacter_longLexProduct : ℵ₁ ≤ piCharacter LongLexicographicProduct :=
  piCharacter_longLexClosed.trans
    (piCharacter_le_of_isOpenMap (X := LongLexicographicRay × LongLexicographicClosedRay)
      isOpenMap_snd continuous_snd Prod.snd_surjective)

assert_standard_axioms cellularity_longLexProduct
assert_standard_axioms lindelofDegree_longLexProduct
assert_standard_axioms character_longLexProduct
assert_standard_axioms piCharacter_longLexProduct

end TopologyByExample.Cardinals.Standard
