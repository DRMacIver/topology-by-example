/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Boolean.Marked.Basic
public import TopologyByExample.Forcing.Boolean.Strict
public import TopologyByExample.Forcing.Boolean.Expressions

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
  intro h
  obtain ⟨σ, he⟩ := (ForcingPoset.Name.mem_extension_iff (prod_generic_split hg).1).mp h
  have he' : (σ.map (prodInl P Q)).eval hg = (Q.genericName.map (prodInr P Q)).eval hg := by
    simpa only [forcing_simps] using he
  obtain ⟨r, hr, hf⟩ := ForcingPoset.Name.eq_on_cone hg he'
  obtain ⟨p, hp, q, hq, rfl⟩ := mem_prod.mp (show r ∈ prod P.P Q.P from hg.subset hr)
  obtain ⟨a, ha, b, hb, haq, hbq, hab⟩ := hs q hq
  have test (H) (hh : IsGeneric (prodPoset P Q) H) (hm : pair p q ∈ H) :
      (P.checkName (trans Q.P_mem ha)).eval (prod_generic_split hh).1 ∈
        σ.eval (prod_generic_split hh).1 ↔ a ∈ (prodInr P Q).preimage H := by
    have eq := hf H hh hm
    simp only [forcing_simps] at eq
    rw [ForcingPoset.Name.eval_checkName, eq, mem_genericSet (prod_generic_split hh).2.1.subset]
  obtain ⟨H, hh, haH⟩ := exists_generic M (prodPoset P Q) (pair_mem_prod.mpr ⟨hp, ha⟩)
  obtain ⟨hl, _, splitH⟩ := prod_generic_split hh
  obtain ⟨hpH, haH'⟩ := (splitH p a).mp haH
  obtain ⟨s, hsH, hmem⟩ := ForcingPoset.Name.mem_on_cone hl
    ((test H hh (hh.upward haH (hg.subset hr)
      (prodPoset_le_iff.mpr ⟨P.le_refl _ hp, haq⟩))).mpr haH')
  obtain ⟨t, ht, htp, hts⟩ := hl.directed hpH hsH
  obtain ⟨K, hk, hbK⟩ := exists_generic M (prodPoset P Q)
    (pair_mem_prod.mpr ⟨hl.subset ht, hb⟩)
  obtain ⟨hl', hk', splitK⟩ := prod_generic_split hk
  obtain ⟨htK, hbK'⟩ := (splitK t b).mp hbK
  have haK := (test K hk (hk.upward hbK (hg.subset hr)
    (prodPoset_le_iff.mpr ⟨htp, hbq⟩))).mp (hmem _ hl' (hl'.upward htK (hl.subset hsH) hts))
  exact hab (hk'.toIsFilter.compat haK hbK')

end TopologyByExample.Forcing.Marked
