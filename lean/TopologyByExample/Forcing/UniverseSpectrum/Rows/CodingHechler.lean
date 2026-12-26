/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.UniverseSpectrum.Rows.Coding
import all TopologyByExample.Forcing.Examples.SigmaCentredModel7a
import all TopologyByExample.Forcing.Examples.SigmaCentredModel7b
import all TopologyByExample.Forcing.Examples.SigmaCentredPart2Base
import TopologyByExample.Forcing.HechlerQSet.Preserve
import TopologyByExample.Forcing.HechlerQSet.Separate
import TopologyByExample.Forcing.HechlerQSet.Slim
import TopologyByExample.Forcing.HechlerQSet.Step
import all TopologyByExample.Forcing.HechlerSouslin.Model
import all TopologyByExample.Forcing.TowerQSet.Model
import TopologyByExample.Forcing.TowerQSet.Splitting
import TopologyByExample.Forcing.TowerQSet.Step

/-!
# Coding with large bounding and covering

The Hechler stages give the two inequalities. In the first recipe a ground
splitting family survives. The second keeps a tower while raising splitting.
Both accept a parameter for Souslin's hypothesis.

This file adapts proofs by Claude (Anthropic's AI model) in
`Forcing.HechlerQSet.Model` and `Forcing.TowerQSet.Model`.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.UniverseProfile.Pattern

open TransitiveModel Hechler

open Avoid in
/-- Hechler and avoiding stages, with optional tree stages. -/
theorem codes_hechler (sh : Bool) : (largeB true true false).Codes.{u} sh := by
  intro M hGCH hT
  have hCH := gchIn_implies_chIn hGCH
  obtain ⟨A, hA, hs⟩ := exists_eventuallySplits hCH
  obtain ⟨x, i, B, hB⟩ := exists_codes (N := M.carrier)
  obtain ⟨b, hb, hbf, hbook, hhit, hcof, hsep⟩ := exists_mixed_book M hGCH hCH
    (pureFormula_slimIf sh) (empty_mem M.carrier) (fun T O h ↦ by
      obtain ⟨ξ, -, h⟩ := h.2.nonempty
      exact ZFSet.notMem_empty _ h) hB.B_mem
  have hκ := ZFSet.mem_insert (aleph2In M.carrier) (aleph2In M.carrier)
  let P := fsIterPoset M.carrier b hb hbf (aleph2In M.carrier) hκ
  have hccc : HasCCC M.carrier P := fsIter_hasCCC M hb hbf _ hκ
  refine CodeStep.of_small rfl P fun G hG ↦ ?_
  have hsN : M.carrier ⊆ (M.extend P hG).carrier := subset_genericExtension P hG.one_mem
  have hsplit := Avoid.eventuallySplits_mixed M hb hbf hA hs (fun β hβ ↦ by
    have hF := apply_mem_codomain hbf hβ
    rcases hbook β hβ with h | h | ⟨F₀, hF₀, h⟩
    · exact ⟨stageGood_of_always hb hbf hβ hF h, fun K hK ↦ .inl (h K hK).2.traces⟩
    · exact ⟨(h.stageGood M hb hbf hF).1, fun K hK ↦ .inr (.inl (h K hK))⟩
    · refine ⟨(h.stageGood M hb hbf hB.B_mem hF₀ hF).1, fun K hK ↦ .inr (.inr ?_)⟩
      have hsub : M.carrier ⊆ (M.extend _ hK).carrier := subset_genericExtension _ hK.one_mem
      exact ⟨B, hsub hB.B_mem, _, fsEvalRel_mem_ext (N := (M.extend _ hK).carrier) hsub hF₀
        (genericSet_mem_genericExtension _ hK.toIsFilter), h K hK⟩) _ hκ G hG
  rw [← ccc_aleph1In_eq M P hccc hG] at hsplit
  obtain ⟨hBn, hC⟩ := HechlerSouslin.not_bounding_and_not_meagreCovering M hb hbf hA hs hcof hG
  refine ⟨⟨fun h ↦ not_existsBinarySouslinTreeIn hb hbf h hhit hG, fun h ↦ ?_⟩,
    existsQSetIn M hb hbf hB (fun T R h ↦ h.2.refl) hsep hG,
    fits_largeBC (iff_of_true rfl (hsplit.splittingNumberEqAleph1In (hsN hA))) hBn hC⟩
  by_contra hns
  obtain ⟨T, hTM, hTS⟩ := hT
  refine h ⟨T, hsN hTM, fsIter_sigmaCentred_preserves_binarySouslinTree M hb hbf
    (fun β hβ hg K hK ↦ ?_) hκ hG hTM hTS⟩
  have hF := apply_mem_codomain hbf hβ
  rcases hbook β hβ with h | h | ⟨F₀, hF₀, h⟩
  · exact (hns (h K hK).1).elim
  · exact (h.stageGood M hb hbf hF).2 K hK
  · exact (h.stageGood M hb hbf hB.B_mem hF₀ hF).2 K hK

open Tower in
/-- Interleaving Laver–Prikry stages raises splitting while preserving a tower. -/
theorem codes_tower (sh : Bool) : (largeB false true false).Codes.{u} sh := by
  intro M hGCH hT
  have hCH := gchIn_implies_chIn hGCH
  obtain ⟨A₀, hA₀, hs₀⟩ := exists_eventuallySplits hCH
  obtain ⟨T, hT₀, hTt⟩ := chIn_implies_towerNumberEqAleph1In hCH
  obtain ⟨A, hA, hTA, hnar⟩ := exists_narrow hT₀ hTt
  obtain ⟨x, i, B, hB⟩ := Avoid.exists_codes (N := M.carrier)
  obtain ⟨b, hb, hbf, hbook, hhit, hcof, hcofP, hsep⟩ := exists_tower_book M hGCH hCH
    (Avoid.pureFormula_slimIf sh) (empty_mem M.carrier) (fun T R h ↦ h.2.refl) hA hB.B_mem
  have hκ := ZFSet.mem_insert (aleph2In M.carrier) (aleph2In M.carrier)
  let P := fsIterPoset M.carrier b hb hbf (aleph2In M.carrier) hκ
  have hccc : HasCCC M.carrier P := fsIter_hasCCC M hb hbf _ hκ
  refine ⟨P, fun G hG ↦ ?_⟩
  have hsN : M.carrier ⊆ (M.extend P hG).carrier := subset_genericExtension P hG.one_mem
  have hstage := narrow_iteration M hb hbf hA hnar fun β hβ ↦ by
    have hF := apply_mem_codomain hbf hβ
    rcases hbook β hβ with h | h
    · exact ⟨Avoid.stageGood_of_always hb hbf hβ hF h, fun K hK ↦ .inl (h K hK).2.traces⟩
    refine ⟨?_, fun K hK ↦ .inr (robust_stage M hCH hb hbf hA hTA.increasing hB.B_mem hβ h hK)⟩
    rcases h with h | ⟨F₀, hF₀, h⟩ | h
    exacts [(h.stageGood M hb hbf hF).1, (h.stageGood M hb hbf hB.B_mem hF₀ hF).1,
      (h.stageGood M hb hbf hF).1]
  have ht := (hstage _ hκ G hG).towerNumberEqAleph1In hsN (ccc_aleph1In_eq M P hccc hG) hT₀ hTt hTA
  obtain ⟨hBn, hC⟩ :=
    HechlerSouslin.not_bounding_and_not_meagreCovering M hb hbf hA₀ hs₀ hcof hG
  have hS := not_splittingNumberEqAleph1In M hCH hb hbf hA (fun α hα K hK ↦ hstage α _ K hK)
    hcofP hG
  refine ⟨⟨fun h ↦ Avoid.not_existsBinarySouslinTreeIn hb hbf h hhit hG, fun h ↦ ?_⟩,
    Avoid.existsQSetIn M hb hbf hB (fun T R h ↦ h.2.refl) hsep hG, ht,
    fits_largeBC (iff_of_false Bool.false_ne_true hS) hBn hC⟩
  by_contra hns
  obtain ⟨T, hTM, hTS⟩ := hT
  refine h ⟨T, hsN hTM, fsIter_sigmaCentred_preserves_binarySouslinTree M hb hbf
    (fun β hβ hg K hK ↦ ?_) hκ hG hTM hTS⟩
  have hF := apply_mem_codomain hbf hβ
  rcases hbook β hβ with h | h | ⟨F₀, hF₀, h⟩ | h
  · exact (hns (h K hK).1).elim
  · exact (h.stageGood M hb hbf hF).2 K hK
  · exact (h.stageGood M hb hbf hB.B_mem hF₀ hF).2 K hK
  · exact (h.stageGood M hb hbf hF).2 K hK

end TopologyByExample.Forcing.UniverseProfile.Pattern
