/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CoverGames
import TopologyByExample.Spaces.SpecialLuzinMenger
import TopologyByExample.Theorems.BaireRealEmbedding

/-!
# A Menger set of reals with a non-Menger square under CH

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set

namespace TopologyByExample.ForbiddenTriples

open CoverGames SelectionPrinciples

/-- Transport the special Luzin set along an embedding of the integer sequences into
the real line. Even a Rothberger set can have a non-Menger square under CH. -/
theorem special_luzin_real_counter (hCH : Cardinal.continuum.{0} = Cardinal.aleph 1) :
    ∃ S : Set ℝ, Wins .point .one .sequence S ∧ ¬ Wins .point .fin .sequence (S × S) := by
  let e : (ℕ → ℤ) ≃ₜ (ℕ → ℕ) :=
    Homeomorph.piCongrRight fun _ ↦ Equiv.intEquivNat.toHomeomorphOfDiscrete
  let f := (isEmbedding_baireReal.comp e.isEmbedding).homeomorphImage specialLuzinSet
  exact ⟨_, (wins_iff f).mp (special_rothberger hCH), fun hs ↦
    special_luzin_square_not_menger hCH ((wins_iff (f.prodCongr f)).mpr hs)⟩

end TopologyByExample.ForbiddenTriples
