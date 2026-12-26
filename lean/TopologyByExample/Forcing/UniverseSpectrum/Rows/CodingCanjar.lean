/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.UniverseSpectrum.Rows.CohenGround
import all TopologyByExample.Forcing.CanjarIteration.Cardinals
import TopologyByExample.Forcing.CanjarQSet.Ground
import TopologyByExample.Forcing.CanjarQSet.Iteration
import all TopologyByExample.Forcing.CanjarQSet.Model
import TopologyByExample.Forcing.Examples.CardinalInjectionHelpers
import all TopologyByExample.Forcing.Examples.SigmaCentredPart2Base
import all TopologyByExample.Forcing.QSetIteration.Model
import TopologyByExample.Forcing.Universe.Splitting

/-!
# Coding with large splitting and small bounding

The labels from the preparation permit the iteration of Canjar stages to
preserve an unbounded family. Erasing the labels then gives the ordinary
bounding assertion.

This file adapts proofs by Claude (Anthropic's AI model) in
`Forcing.CanjarQSet.Model`.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.UniverseProfile.Pattern

open TransitiveModel CanjarIteration CanjarQSet

/-- Coding with Canjar stages and optional tree stages. -/
theorem codes_canjar (sh : Bool) : (splitBD false true true).AfterCohen.{u} sh := by
  intro M₀ M d h
  obtain ⟨j, hj, hJ⟩ := h.join
  have hd := h.data
  have hW := h.index
  have hω := omega_mem (M := M₀.carrier)
  have hωω := prod_mem hω hω
  have hFc := h.countable hωω
    (hasInjectionIn_card_prod_self hω (isCardinalIn_alephNatIn 0) fun _ h ↦ h)
  have hI := prod_mem (h.sub hωω) hd.F
  have h1 := aleph1In_mem (M := M.carrier)
  have hF : IsCountableIn M.carrier d.F := by
    rw [h.finite]
    exact (b3_hasInjectionIn_finSubsetsIn hω hω (isCardinalIn_alephNatIn 0) (fun _ h ↦ h)
      isCountableIn_omega).in_larger_model h.sub
  obtain ⟨A, hA, hAu, hinc, hdown, hmono, T, hT, hTf, hAT⟩ :=
    exists_labelled_family (gchIn_implies_chIn h.gch) hd hW (fun x hx ↦ by
      rw [h.points] at hx
      exact isFunction_of_isFunc (mem_cantorRealsIn.mp hx).2) h.escapes hF
  obtain ⟨B, hRet, hB, hBl⟩ :=
    exists_iteration h.sub h.gch hd hW h.labels h.finite hI sh hA hinc hdown hmono
  have hr := h.ready hI hRet
  have hunb := unbounded_extend (B := B) hd hW hj hJ hr.zero_finite hFc hA hinc
    (fun β hβ K hK ↦ by
      rcases hB β hβ with h | h
      · obtain ⟨c, hc, e, he, -, h⟩ := h K hK
        exact h.elim (fun h ↦ .inl ⟨c, hc, e, he, h.1⟩) fun h ↦ .inr (.inl (hW ▸ h.2))
      · exact .inr (.inr fun hu ↦ (h K hK hu).keep)) hAu
  refine CodeAt.step (P := B.poset B.index_top) (h.codeAt hr hFc ?_)
  intro G hG
  have hMN : M.carrier ⊆ (M.extend _ hG).carrier := subset_genericExtension _ hG.one_mem
  have h1N : aleph1In (M.extend _ hG).carrier = aleph1In M.carrier :=
    ccc_aleph1In_eq M _ (fsIter_hasCCC M B.mem B.func _ B.index_top) hG
  have hs : ¬ SplittingNumberEqAleph1In (M.extend _ hG).carrier := by
    refine not_splitting (Q := {∅})
      (A := ZFSet.prod (aleph1In M.carrier) (ZFSet.prod ZFSet.omega ZFSet.omega))
        (fun γ hγ ↦ ?_) hG
    obtain ⟨α, hα, hγα, h⟩ := hBl γ hγ
    exact ⟨α, hα, hγα, fun K hK ↦ (h K hK (hunb _ (B.index_lt hα) K hK)).stage⟩
  have hn := mt meagreUniformityEqAleph1In_implies_splittingNumberEqAleph1In hs
  refine ⟨iff_of_false Bool.false_ne_true hs, boundingNumberEqAleph1In hMN h1N ?_ hT hTf hAT,
    iff_of_true rfl hn, fun hsh S hS hST ↦ ?_⟩
  · intro D hD htot
    have hω' : ZFSet.omega.{u} ∈ (M.extend _ hG).carrier := omega_mem
    have hF0 : ({∅} : ZFSet.{u}) ∈ (M.extend _ hG).carrier := singleton_mem (empty_mem _)
    have hD' : ZFSet.sep (fun x ↦ ∃ n ∈ ZFSet.omega.{u}, ∃ v ∈ ZFSet.omega.{u},
        x = ZFSet.pair n (ZFSet.pair v ∅) ∧ ZFSet.pair n v ∈ D)
          (ZFSet.prod ZFSet.omega (ZFSet.prod ZFSet.omega {∅})) ∈ (M.extend _ hG).carrier := by
      have h0 := empty_mem (M.extend _ hG).carrier
      refine sep_mem' (prod_mem hω' (prod_mem hω' hF0)) ?_
      definable_terms
    obtain ⟨ρ, hρ, h⟩ := hunb _ B.index_top G hG _ hD'
    refine ⟨ρ, hρ, fun m hm ↦ ?_⟩
    obtain ⟨n, hn, hmn, v, hv, ⟨O, -, -, hO⟩, hA⟩ := h ∅ hr.zero_label (fun n hn ↦ by
      obtain ⟨v, hv, h⟩ := htot n hn
      exact ⟨v, hv, ∅, hr.zero_finite, fun _ h ↦ (ZFSet.notMem_empty _ h).elim,
        ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hn, ZFSet.pair_mem_prod.mpr
          ⟨hv, ZFSet.mem_singleton.mpr rfl⟩⟩, n, hn, v, hv, rfl, h⟩⟩) m hm
    obtain ⟨-, n', -, v', -, he, h⟩ := ZFSet.mem_sep.mp hO
    obtain ⟨h2, he⟩ := ZFSet.pair_inj.mp he
    obtain ⟨h3, -⟩ := ZFSet.pair_inj.mp he
    subst h2 h3
    exact ⟨n, hn, hmn, v, hv, h, hA⟩
  · refine fsIter_sigmaCentred_preserves_binarySouslinTree M B.mem B.func
      (fun β hβ hg K hK ↦ ?_) B.index_top hG hS hST
    rcases hB β hβ with h | h
    · obtain ⟨c, hc, e, he, -, h⟩ := h K hK
      obtain ⟨hL, hC⟩ := h.resolve_right fun h ↦ hsh h.1
      have hcf := hL.colour
      rw [hW] at hcf hC
      exact isSigmaCentredIn_of_colours (M := M.carrier) _ h1 hc hcf hC
    · exact (h K hK (hunb _ (B.index_lt hβ) K hK)).stage.isSigmaCentredIn rfl rfl

end TopologyByExample.Forcing.UniverseProfile.Pattern
