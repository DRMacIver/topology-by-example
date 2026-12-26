/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.UniverseSpectrum.Rows.Preserving
import TopologyByExample.Forcing.CanjarIteration.Cardinals
import TopologyByExample.Forcing.Examples.CohenAndRandomTheory
import all TopologyByExample.Forcing.Examples.SigmaCentredModel7b
import all TopologyByExample.Forcing.Examples.SigmaCentredPart2Base
import TopologyByExample.Forcing.FSRandom.Model
import TopologyByExample.Forcing.HechlerIteration.Reals
import all TopologyByExample.Forcing.RandomExtension.Borel
import TopologyByExample.Forcing.SouslinExtension.Models
import all TopologyByExample.Forcing.Universe.AllLargePower
import TopologyByExample.Forcing.Universe.Splitting

/-!
# Finite support and the tree

Five forcing constructions over CH, all ccc of size at most `ℵ₂`, give large covering.
This forces the continuum up to `ℵ₂` in each case. Every construction keeps the trees.

The argument using predictions draws on `Forcing.Examples.SigmaCentredModel7b` by
Gemini (Google's AI model).

This file adapts proofs by Claude (Anthropic's AI model) in
`Forcing.Universe.Realised`, `Forcing.LargePower.Models`, `Forcing.HechlerIteration.Model`,
`Forcing.CanjarIteration.Model`, `Forcing.RandomExtension.Borel` and
`Forcing.Universe.AllLargePower`.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.UniverseProfile.Pattern

open TransitiveModel

/-- For a ccc forcing of size at most `ℵ₂` over CH, large covering suffices to determine
the continuum. -/
theorem Preserving.of_ccc {x : Pattern} (hcover : x.covering)
    (h : ∀ M : CTM.{u}, CHIn M.carrier → ∃ P : ForcingPoset M.carrier,
      HasCCC M.carrier P ∧ HasInjectionIn M.carrier P.P (aleph2In M.carrier) ∧
      ∀ G (hG : IsGeneric P G), (∀ T ∈ M.carrier, IsBinarySouslinTreeIn M.carrier T →
        IsBinarySouslinTreeIn (M.extend P hG).carrier T) ∧ x.Fits (M.extend P hG).carrier) :
    x.Preserving.{u} := by
  intro M hCH
  obtain ⟨P, hccc, hP, hfit⟩ := h M hCH
  refine ⟨P, fun G hG ↦ ?_⟩
  obtain ⟨hT, hx⟩ := hfit G hG
  let V := (M.extend P hG).carrier
  have hn : ¬ CHIn V := fun h ↦ hx.2.2.2.1.mp hcover
    (dominatingNumberEqAleph1In_implies_meagreCoveringEqAleph1In
      (chIn_implies_dominatingNumberEqAleph1In h))
  refine ⟨ccc_alephNatIn_eq M P hccc hG,
    ⟨hasInjectionIn_cardSuccIn_of_not_hasInjectionIn (powersetIn_mem omega_mem)
      aleph1In_mem hn, ?_⟩, hT, hx⟩
  rw [ccc_aleph2In_eq M P hccc hG]
  exact b3_ch_ccc_powerset_omega_bound M P hccc aleph2In_mem (omega_subset_alephNatIn 2)
    (b3_hasInjectionIn_funsIn_omega_aleph2_of_ch hCH) hP hG

/-- Adding `ℵ₂` Cohen reals. -/
theorem preserving_cohen : (splitBD true true false).Preserving.{u} := by
  refine Preserving.of_ccc rfl fun M hCH ↦ ?_
  refine ⟨cohenPoset M.carrier (aleph2In M.carrier) aleph2In_mem, cohenPoset_hasCCC aleph2In_mem,
    hasInjectionIn_cohenPoset_card aleph2In_mem isCardinalIn_aleph2In (omega_subset_alephNatIn 2),
    fun G hG ↦ ?_⟩
  have hs := cohenPoset_preserves_splitting_aleph1 M hCH aleph2In_mem hG
  have hb := cohenPoset_preserves_boundingNumberEqAleph1 M hCH aleph2In_mem hG
  have hc := cohenPoset_not_meagreCoveringEqAleph1In M aleph2In_mem
    not_hasInjectionIn_aleph2In_aleph1In hG
  have hn := cohenPoset_meagreUniformityEqAleph1In M aleph2In_mem
    (isOrdinal_aleph2In.isTransitive _ aleph1In_mem_aleph2In) hG
  exact ⟨fun _ hT hTS ↦ cohenPoset_preserves_binarySouslinTree M aleph2In_mem hG hT hTS,
    fits_smallB_largeC (iff_of_true rfl hs) hb hc
      (iff_of_false Bool.false_ne_true (not_not_intro hn))⟩

/-- The finite support iteration of random forcing. -/
theorem preserving_fsRandom : (splitBD true true true).Preserving.{u} := by
  refine Preserving.of_ccc rfl fun M hCH ↦ ?_
  obtain ⟨b, hb, hbf, hst, hgd⟩ := exists_fsRandomBook_of_ch M hCH
  obtain ⟨e, he, hef, hw⟩ := exists_fsRandomEnumBook hb hbf hst
  obtain ⟨i, hi, hif, his⟩ := exists_fsRndBitIdx he hef hw
  have hκ := ZFSet.mem_insert (aleph2In M.carrier) (aleph2In M.carrier)
  refine ⟨fsIterPoset M.carrier b hb hbf _ hκ, fsIter_hasCCC M hb hbf _ hκ,
    hasInjectionIn_fsDomain_aleph2, fun G hG ↦ ?_⟩
  have hs := fsRandom_splittingNumberEqAleph1In M hCH hb hbf he hw hG
  have hB := fsRandom_boundingNumberEqAleph1In M hCH hb hbf he hw hG
  have hc := fsRandom_not_meagreCoveringEqAleph1In M hb hbf hef hw hgd hi hif his hG
  have hn := fsRandom_not_meagreUniformityEqAleph1In M hb hbf hef hw hgd hi hif his hG
  exact ⟨fun _ hT hTS ↦ fsRandom_preserves_binarySouslinTree M hb hbf hst hκ hG hT hTS,
    fits_smallB_largeC (iff_of_true rfl hs) hB hc (iff_of_true rfl hn)⟩

/-- Hechler forcing at every stage. -/
theorem preserving_hechler : (largeB true true false).Preserving.{u} := by
  refine Preserving.of_ccc rfl fun M hCH ↦ ?_
  obtain ⟨b, hb, hbf, hbook⟩ := Hechler.exists_book M hCH
  obtain ⟨A, hA, hs⟩ := Hechler.exists_eventuallySplits hCH
  have hκ := ZFSet.mem_insert (aleph2In M.carrier) (aleph2In M.carrier)
  let P := fsIterPoset M.carrier b hb hbf _ hκ
  have hccc : HasCCC M.carrier P := fsIter_hasCCC M hb hbf _ hκ
  refine ⟨P, hccc, hasInjectionIn_fsDomain_aleph2, fun G hG ↦ ?_⟩
  have hbook' (β : ZFSet.{u}) (hβ : β ∈ aleph2In M.carrier) :=
    let ⟨h1, h2⟩ := hbook β hβ
    (⟨h1, fun K hK ↦ (h2 K hK).2⟩ : _ ∧ _)
  have hsplit := Hechler.eventuallySplits_iteration M hb hbf hA hs hbook' _ hκ G hG
  rw [← ccc_aleph1In_eq M P hccc hG] at hsplit
  obtain ⟨hB, hc⟩ := Hechler.not_bounding_and_not_meagreCovering M hb hbf hA hs hbook' hG
  have hsub : M.carrier ⊆ (M.extend _ hG).carrier := subset_genericExtension _ hG.one_mem
  have hS := hsplit.splittingNumberEqAleph1In (hsub hA)
  exact ⟨fun _ hT hTS ↦ fsIter_sigmaCentred_preserves_binarySouslinTree M hb hbf
      (fun β hβ _ Gβ hGβ ↦ ((hbook β hβ).choose_spec Gβ hGβ).1) hκ hG hT hTS,
    fits_largeBC (iff_of_true rfl hS) hB hc⟩

open CanjarIteration in
/-- The Canjar iteration. -/
theorem preserving_canjar : (splitBD false true true).Preserving.{u} := by
  refine Preserving.of_ccc rfl fun M hCH ↦ ?_
  obtain ⟨B, hB, h0, hinc, hdown, S, hS, hSf, hBS⟩ := exists_family hCH
  obtain ⟨b, hb, hbf, hbook⟩ := exists_book M hCH hB hdown
  have hU := unbounded_iteration M hb hbf hB hinc h0 hbook
  have hstage (β : ZFSet.{u}) (hβ : β ∈ aleph2In M.carrier) (K : Set ZFSet.{u})
      (hK : IsGeneric (FSBook.before M hb hbf hβ) K) :=
    hbook β hβ K hK (hU β (ZFSet.mem_insert_of_mem _ hβ) K hK)
  have hκ := ZFSet.mem_insert (aleph2In M.carrier) (aleph2In M.carrier)
  let P := fsIterPoset M.carrier b hb hbf _ hκ
  have hccc : HasCCC M.carrier P := fsIter_hasCCC M hb hbf _ hκ
  refine ⟨P, hccc, hasInjectionIn_fsDomain_aleph2, fun G hG ↦ ?_⟩
  obtain ⟨hs, hc⟩ := not_splitting_and_not_meagreCovering M hb hbf hstage hG
  have hn := mt meagreUniformityEqAleph1In_implies_splittingNumberEqAleph1In hs
  have hsub : M.carrier ⊆ (M.extend _ hG).carrier := subset_genericExtension _ hG.one_mem
  have hB' := boundingNumberEqAleph1In hsub
    (ccc_aleph1In_eq M P hccc hG) (hU _ hκ G hG) hS hSf hBS
  exact ⟨fun _ hT hTS ↦ fsIter_sigmaCentred_preserves_binarySouslinTree M hb hbf
      (fun β hβ _ Gβ hGβ ↦ (stageGood M hb hbf hβ (hstage β hβ)).choose_spec Gβ hGβ) hκ hG hT hTS,
    fits_smallB_largeC (iff_of_false Bool.false_ne_true hs) hB' hc (iff_of_true rfl hn)⟩

/-- A σ-centred iteration raises both splitting and bounding, and predicts every
small family of functions. -/
theorem preserving_predictions : (largeB false true false).Preserving.{u} := by
  refine Preserving.of_ccc rfl fun M hCH ↦ ?_
  obtain ⟨e, he, hef, he0⟩ := b3_exists_eStems (M := M.carrier)
  obtain ⟨b, hb, hbf, hbook⟩ := b3_exists_book7b M hCH he hef he0
  have hκ := ZFSet.mem_insert (aleph2In M.carrier) (aleph2In M.carrier)
  refine ⟨fsIterPoset M.carrier b hb hbf _ hκ, fsIter_hasCCC M hb hbf _ hκ,
    hasInjectionIn_fsDomain_aleph2, fun G hG ↦ ?_⟩
  have hstage (α) (hα : α ∈ aleph2In M.carrier) :=
    (⟨(hbook α hα).1, (hbook α hα).2.2.2⟩ : _ ∧ _)
  have hs := b3_book7b_not_splittingNumberEqAleph1In M hb hbf he hef.1 hstage hG
  have hB := b3_book7b_not_boundingNumberEqAleph1In M hb hbf he hef.1 hstage hG
  have hX := book7b_exists_predicts M hb hbf he hef hstage hG
  have hc := Covering.not_meagreCoveringEqAleph1In_of_exists_predicts hB hX
  exact ⟨fun _ hT hTS ↦ fsIter_sigmaCentred_preserves_binarySouslinTree M hb hbf
      (fun β hβ hgood Gβ hGβ ↦ (b3_fsIter_isSigmaCentred_iff M hb hbf
        (ZFSet.mem_insert_of_mem _ hβ) (apply_mem_codomain hbf hβ) hgood.1).mp
        (hbook β hβ).2.2.1 Gβ hGβ) hκ hG hT hTS,
    fits_largeBC (iff_of_false Bool.false_ne_true hs) hB hc⟩

end TopologyByExample.Forcing.UniverseProfile.Pattern
