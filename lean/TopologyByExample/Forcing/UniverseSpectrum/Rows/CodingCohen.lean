/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.UniverseSpectrum.Rows.CohenGround
import TopologyByExample.Forcing.Examples.CichonInternal
import all TopologyByExample.Forcing.Examples.SigmaCentredPart2Base
import TopologyByExample.Forcing.QSetIteration.Bookkeeping
import all TopologyByExample.Forcing.QSetIteration.Model
import TopologyByExample.Forcing.Universe.Splitting

/-!
# Keeping a small nonmeagre set in the coding extension

The Cohen sequence supplied by the preparation continues to escape the
relevant tests. Its range remains nonmeagre.

This file adapts proofs by Claude (Anthropic's AI model) in
`Forcing.QSetIteration.Model`.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.UniverseProfile.Pattern

open TransitiveModel

/-- Keep the actual iteration and its preservation facts so other
observations can be made in precisely the same extension. -/
theorem Prepared.cohenBook {M₀ M : CTM.{u}} {d : EscapeData.{u}}
    (h : Prepared M₀ M d) (sh : Bool) :
    ∃ B : Book M, B.Ready d (ZFSet.prod rndBinSeqs d.F) sh ∧
      B.Tame d (ZFSet.prod rndBinSeqs d.F) ∧
      (splitBD true true false).CodeAt (M := M) sh (B.poset B.index_top) := by
  obtain ⟨j, hj, hJ⟩ := h.join
  have hd := h.data
  have hW := h.index
  have hFc := h.countable rndBinSeqs_mem isCountableIn_rndBinSeqs
  have hI := prod_mem (rndBinSeqs_mem (M := M.carrier)) hd.F
  have h1 := aleph1In_mem (M := M.carrier)
  obtain ⟨B, hNice, hRet⟩ := Book.exists_nice (d := d)
    (Fn := b3FinSubsetsIn M.carrier (aleph1In M.carrier)) (I := ZFSet.prod rndBinSeqs d.F)
    M h.gch sh (by
        simp only [niceParams, List.mem_cons, List.not_mem_nil, or_false, forall_eq_or_imp,
          forall_eq]
        exact ⟨hd.W, hd.Z, hd.F, b3FinSubsetsIn_mem h1, hI, omega_mem, empty_mem M.carrier,
          prod_mem hd.W hI⟩)
  have hr := h.ready hI hRet
  have hTame : B.Tame d (ZFSet.prod rndBinSeqs d.F) := by
    intro β hβ hg K hK
    obtain ⟨c, hc, e, he, -, h⟩ := hNice β hβ hg K hK
    exact h.imp (fun h ↦ ⟨c, hc, e, he, h.1⟩) fun h ↦ hW ▸ h.2
  refine ⟨B, hr, hTame, h.codeAt hr hFc ?_⟩
  intro G hG
  have hMN : M.carrier ⊆ (M.extend _ hG).carrier := subset_genericExtension _ hG.one_mem
  have h1N : aleph1In (M.extend _ hG).carrier = aleph1In M.carrier :=
    ccc_aleph1In_eq M _ (fsIter_hasCCC M B.mem B.func _ B.index_top) hG
  have hesc := Book.escapes_extend hd hW hj hJ hFc hTame h.escapes _ B.index_top G hG
  have hn : MeagreUniformityEqAleph1In (M.extend _ hG).carrier := by
    refine hesc.meagreUniformityEqAleph1In (hd.mono hMN) (hW.trans h1N.symm) ?_ hr.zero_label
      hr.zero_finite
    rw [h.points]
    intro x hx
    obtain ⟨hx, hxf⟩ := mem_cantorRealsIn.mp hx
    exact mem_cantorRealsIn.mpr ⟨hMN hx, hxf⟩
  refine ⟨iff_of_true rfl (meagreUniformityEqAleph1In_implies_splittingNumberEqAleph1In hn),
    meagreUniformityEqAleph1In_implies_boundingNumberEqAleph1In hn,
    iff_of_false Bool.false_ne_true (not_not_intro hn), fun hs T hT hST ↦ ?_⟩
  refine fsIter_sigmaCentred_preserves_binarySouslinTree M B.mem B.func
    (fun β hβ hg K hK ↦ ?_) B.index_top hG hT hST
  obtain ⟨c, hc, e, he, -, h⟩ := hNice β hβ hg K hK
  obtain ⟨hL, hC⟩ := h.resolve_right fun h ↦ hs h.1
  have hcf := hL.colour
  rw [hW] at hcf hC
  exact isSigmaCentredIn_of_colours (M := M.carrier) _ h1 hc hcf hC

/-- Coding over Cohen with small bounding, splitting and uniformity. -/
theorem codes_cohen (sh : Bool) : (splitBD true true false).AfterCohen.{u} sh := by
  intro M₀ M d h
  obtain ⟨_, _, _, hc⟩ := h.cohenBook sh
  exact hc.step

end TopologyByExample.Forcing.UniverseProfile.Pattern
