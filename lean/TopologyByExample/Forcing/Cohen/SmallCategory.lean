/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Axioms.Independence.Cichon
public import TopologyByExample.Forcing.Collapse.CH
import TopologyByExample.Forcing.CantorSpace.Luzin
import TopologyByExample.Forcing.CantorSpace.NullCodes
import TopologyByExample.Forcing.CantorSpace.Rothberger
import TopologyByExample.Forcing.CantorSpace.Sierpinski
import TopologyByExample.Forcing.Cohen.Covering
import TopologyByExample.Forcing.Cohen.Luzin
import TopologyByExample.Forcing.Cohen.Reals
import TopologyByExample.Forcing.PowerFunction.CohenAlephNat
import TopologyByExample.Forcing.PowerFunction.ContinuumSentence

/-!
# A nonmeagre set of size ℵ₁ with continuum ℵ₃

Add ℵ₃ Cohen reals to a model of CH. The first ℵ₁ Cohen reals witness the
small uniformity number of the meagre ideal.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

open scoped Cardinal

namespace TopologyByExample.Forcing

open CardinalCharacteristics

/-- A model with continuum ℵ₃ and a nonmeagre set of size ℵ₁. -/
public noncomputable def smallCategoryAtAlephThree :
    ConsistentWithZFC ((𝔠 : Cardinal.{0}) = Cardinal.aleph 3 ∧
      meagreUniformityNumber = ℵ₁) where
  sentence := (continuumAtSentence 3).and meagreUniformityEqAleph1Sentence
  isSentence := by
    change max 0 meagreUniformityEqAleph1Sentence.freeBound = 0
    have hs : meagreUniformityEqAleph1Sentence.freeBound = 0 :=
      meagreUniformityEqAleph1IndependentOfZFC.isSentence
    rw [hs, max_self]
  faithful := and_congr (satisfies_continuumAtSentence_univ_iff 3)
    meagreUniformityEqAleph1IndependentOfZFC.faithful
  model := by
    obtain ⟨M, hCH⟩ := exists_ctm_ch_constructible.{0}
    let P := cohenPoset M.carrier (alephNatIn M.carrier 3) (alephNatIn_mem 3)
    obtain ⟨G, hG, _⟩ := exists_generic M P P.one_mem_P
    have hs : aleph1In M.carrier ⊆ alephNatIn M.carrier 3 :=
      (isOrdinal_alephNatIn 3).isTransitive _ (alephNatIn_mem_of_lt (show 1 < 3 by decide))
    exact ⟨M.extend P hG, (satisfies_continuumAtSentence_iff 3).mpr
      (cohenPoset_alephNat_continuumEqAlephNat_of_ch M hCH 2 hG),
      satisfies_meagreUniformityEqAleph1Sentence_iff.mpr
        (cohenPoset_meagreUniformityEqAleph1In M (alephNatIn_mem 3) hs hG)⟩

end TopologyByExample.Forcing
