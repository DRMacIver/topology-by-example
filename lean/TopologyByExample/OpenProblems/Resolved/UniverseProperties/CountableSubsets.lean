/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.UniverseProperties.SignedImplications
public import TopologyByExample.Theorems.UniverseProperties.CofinalClosure

/-!
# Restrictions on the trilemma together with the implication from α₂ to α₁

Assume I and Al. If every set smaller than 𝔟 has a cofinal family of countable subsets
of size at most 𝔟, the α properties let us shrink the families to size less than 𝔟.
Since 𝔰 < 𝔟, closing under these cofinalities gives a fixed point between 𝔰 and 𝔟.
The free splitting tower at this fixed point contradicts I. In particular 𝔟 < 𝔠.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

namespace TopologyByExample.UniverseRules

open Cardinal Set CardinalCharacteristics UniverseProperty

/-- Under I and Al some set of size less than 𝔟 has cofinality strictly above 𝔟 in
the order of its countable subsets. -/
theorem I_and_Al_large_cofinality (hi : I) (ha : Al) :
    ∃ S : Set BoundingIndex, #S < boundingNumber ∧
      ∀ F, Alpha.CoversCountable S F → boundingNumber < #F := by
  by_contra! h
  have hc (S : Set BoundingIndex) (hs : #S < boundingNumber) :
      ∃ F, Alpha.CoversCountable S F ∧ #F < boundingNumber := by
    obtain ⟨F, hf, hF⟩ := h S hs
    exact hf.shrink ha hs hF
  obtain ⟨X, F, hs, hx, hc, hd, hf⟩ := Alpha.exists_cofinal_closure
    aleph_one_le_splittingNumber (I_and_Al_bounds hi ha).2.1 hc
  exact EfimovSplitting.not_trilemma hs ⟨X, F, rfl, hc, hd, hf⟩
    (hx.trans_le boundingNumber_le_continuum) hi

/-- The trilemma and the implication from α₂ to α₁ together force 𝔟 = 𝔡 < 𝔠. -/
theorem I_and_Al_small_dominating (hi : I) (ha : Al) :
    boundingNumber = dominatingNumber ∧ dominatingNumber < 𝔠 := by
  have h := (I_and_Al_bounds hi ha).2.2.1
  obtain ⟨S, hs, hf⟩ := I_and_Al_large_cofinality hi ha
  obtain ⟨F, hF, hle⟩ := Alpha.exists_cover_continuum hs
  exact ⟨h, h.symm.trans_lt ((hf F hF).trans_le hle)⟩

end TopologyByExample.UniverseRules
