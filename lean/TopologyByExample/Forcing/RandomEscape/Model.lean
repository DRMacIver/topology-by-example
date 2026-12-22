/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.RandomEscape.Extension
public import TopologyByExample.Forcing.FSRandom.Model

/-!
# Escape together with the properties of Model A

Use the same generic as in the construction of Model A for the escape
theorem and all thirteen conclusions about the extension.

The assembly of Model A adapts the proof in `FSRandom.Model` written by
Gemini (Google's AI model) under the direction of David R. MacIver.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.RandomEscape

open TransitiveModel CohenSymmetry

/-- Escape holds simultaneously with the full Model A profile, including
both high category invariants and the nonexistence of a Luzin set. -/
theorem exists_model :
    ∃ N : CTM.{u}, CohenEscape.EscapeIn N.carrier ∧
      ¬ CHIn N.carrier ∧ ContinuumEqAleph2In N.carrier ∧
      PowerAleph1EqContinuumIn N.carrier ∧ ¬ PowerContinuumGeAlephOmegaIn N.carrier ∧
      ¬ MeagreCoveringEqAleph1In N.carrier ∧ ¬ DominatingNumberEqAleph1In N.carrier ∧
      ¬ ExistsSierpinskiSetIn N.carrier ∧ ¬ MeagreUniformityEqAleph1In N.carrier ∧
      ¬ ExistsLuzinSetIn N.carrier ∧ BoundingNumberEqAleph1In N.carrier ∧
      SplittingNumberEqAleph1In N.carrier ∧ TowerNumberEqAleph1In N.carrier ∧
      ExistsBinarySouslinTreeIn N.carrier := by
  obtain ⟨M, _, hgch, _, hd⟩ := exists_ctm_constructible.{u}
  have hch := gchIn_implies_chIn hgch
  obtain ⟨T, ht, htree⟩ := diamondIn_implies_existsBinarySouslinTreeIn hd
  obtain ⟨B, hb, hbf, hs, hgood⟩ := exists_fsRandomBook_of_ch M hch
  obtain ⟨E, he, hef, hstage⟩ := exists_fsRandomEnumBook hb hbf hs
  obtain ⟨I, hi, hif, hspec⟩ := exists_fsRndBitIdx he hef hstage
  let b : Book M := ⟨B, E, hb, hbf, he, hef, hstage, hgood⟩
  let P := b.poset (ZFSet.mem_insert _ _)
  obtain ⟨G, hg, _⟩ := exists_generic M P P.one_mem_P
  obtain ⟨hc, hp, hn, hpow⟩ :=
    fsRandom_cardinals M hgch hb hbf hef hstage hgood hi hif hspec hg
  exact ⟨M.extend P hg, escape_extension (show Bits b I from ⟨hi, hif, hspec⟩) hg,
    hn, hc, hp, hpow,
    fsRandom_not_meagreCoveringEqAleph1In M hb hbf hef hstage hgood hi hif hspec hg,
    fsRandom_not_dominatingNumberEqAleph1In M hb hbf hef hstage hgood hi hif hspec hg,
    fsRandom_not_existsSierpinskiSetIn M hb hbf hef hstage hgood hi hif hspec hg,
    fsRandom_not_meagreUniformityEqAleph1In M hb hbf hef hstage hgood hi hif hspec hg,
    fsRandom_not_existsLuzinSetIn M hb hbf hef hstage hgood hi hif hspec hg,
    fsRandom_boundingNumberEqAleph1In M hch hb hbf he hstage hg,
    fsRandom_splittingNumberEqAleph1In M hch hb hbf he hstage hg,
    fsRandom_towerNumberEqAleph1In M hch hb hbf he hstage hg,
    ⟨T, subset_genericExtension P hg.one_mem ht,
      fsRandom_preserves_binarySouslinTree M hb hbf hs (ZFSet.mem_insert _ _) hg ht htree⟩⟩

end TopologyByExample.Forcing.RandomEscape
