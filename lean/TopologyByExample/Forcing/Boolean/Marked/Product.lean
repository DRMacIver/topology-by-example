/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Boolean.Marked.Basic
public import TopologyByExample.Forcing.Boolean.Strict

/-!
# A new subset over the left factor

If a left name denoted the right generic in a product extension,
a rectangle would force equality. Two incompatible refinements on
the right then give contradictory answers to one membership question
whose answer has already been fixed on the left.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.Marked

open ZFSet

open TransitiveModel

variable {M : CTM.{u}} (P : ForcingPoset M.carrier) {Q : ForcingPoset M.carrier}

/-- The right generic is absent from the left extension whenever the
second factor splits. This uses only the product forcing theorem. -/
theorem right_generic_new (hs : Q.Splits) {G} (hg : IsGeneric (prodPoset P Q) G) :
    genericSet Q ((prodInr P Q).preimage G) ∉
      genericExtension M.carrier P.P ((prodInl P Q).preimage G) := by
  rintro ⟨σ, hm, hn, he⟩
  have eq (H) (hh : IsGeneric (prodPoset P Q) H) :
      val ((prodInl P Q).preimage H) σ = genericSet Q ((prodInr P Q).preimage H) ↔
        ∃ r ∈ H, ForcesEq (prodPoset P Q) r ((prodInl P Q).mapName σ)
          ((prodInr P Q).mapName (gDot Q.P Q.one)) := by
    rw [← truth_eq hh ((prodInl P Q).mapName_mem hm)
      ((prodInr P Q).mapName_mem (gDot_mem Q)) ((prodInl P Q).isName_mapName hn)
      ((prodInr P Q).isName_mapName (isName_gDot Q.one_mem_P)),
      CompleteEmbedding.val_mapName _ hn, CompleteEmbedding.val_mapName _ (isName_gDot Q.one_mem_P),
      val_gDot (prod_generic_split hh).2.1.toIsFilter]
  obtain ⟨r, hr, hf⟩ := (eq G hg).mp he
  obtain ⟨p, hp, q, hq, rfl⟩ := mem_prod.mp (show r ∈ prod P.P Q.P from hg.subset hr)
  obtain ⟨a, ha, b, hb, haq, hbq, hab⟩ := hs q hq
  have test (H) (hh : IsGeneric (prodPoset P Q) H) (hr : pair p q ∈ H) :
      a ∈ (prodInr P Q).preimage H ↔
        ∃ s ∈ (prodInl P Q).preimage H, ForcesMem P s (check P.one a) σ := by
    obtain ⟨hl, hk, _⟩ := prod_generic_split hh
    rw [← truth_mem hl (check_mem P.one_mem (trans Q.P_mem ha)) hm
      (isName_check P.one_mem_P a) hn, val_check hl.one_mem,
      (eq H hh).mpr ⟨_, hr, hf⟩, mem_genericSet hk.subset]
  obtain ⟨H, hh, haH⟩ := exists_generic M (prodPoset P Q) (pair_mem_prod.mpr ⟨hp, ha⟩)
  obtain ⟨hl, _, splitH⟩ := prod_generic_split hh
  obtain ⟨hpH, haH'⟩ := (splitH p a).mp haH
  obtain ⟨s, hsH, hs⟩ := (test H hh (hh.upward haH (hg.subset hr)
    (prodPoset_le_iff.mpr ⟨P.le_refl _ hp, haq⟩))).mp haH'
  obtain ⟨t, ht, htp, hts⟩ := hl.directed hpH hsH
  obtain ⟨K, hk, hbK⟩ := exists_generic M (prodPoset P Q)
    (pair_mem_prod.mpr ⟨hl.subset ht, hb⟩)
  obtain ⟨hl', hk', splitK⟩ := prod_generic_split hk
  obtain ⟨htK, hbK'⟩ := (splitK t b).mp hbK
  have haK := (test K hk (hk.upward hbK (hg.subset hr)
    (prodPoset_le_iff.mpr ⟨htp, hbq⟩))).mpr ⟨s, hl'.upward htK (hl.subset hsH) hts, hs⟩
  exact hab (hk'.toIsFilter.compat haK hbK')

end TopologyByExample.Forcing.Marked
