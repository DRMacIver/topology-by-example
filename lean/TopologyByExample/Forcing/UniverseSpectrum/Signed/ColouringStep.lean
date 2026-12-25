/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.UniverseSpectrum.Signed.ColouringBase
public import TopologyByExample.Forcing.OpenColouringRow.OpenColouringRow
import TopologyByExample.Forcing.MixedIteration.Axiom
import TopologyByExample.Forcing.PartitionForcing.Definability
import TopologyByExample.Forcing.RandomExtension.Borel
import TopologyByExample.Forcing.OpenColouringRow.ColourTrees
import TopologyByExample.Forcing.OpenColouringRow.OpenColouringStep
import all TopologyByExample.Forcing.Examples.OCAModel
import all TopologyByExample.Forcing.Examples.SigmaCentredModel7a
import all TopologyByExample.Forcing.OpenColouringRow.OpenColouringRow

/-!
# The colour book as a strict step

Choose the book after seeing the colour pair. The argument for OCA uses
the same code for an indexed family of reals as in `OpenColouringRow`,
by Claude (Anthropic's AI model). It works for every generic through
the book. The iteration destroys CH, ensuring that the step is strict.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.Signed

open TransitiveModel CoherentTree KeptPair

theorem colour_step (M : CTM.{u}) (hGCH : GCHIn M.carrier)
    {D : Bool → ZFSet.{u}} (hD : IsColourPair M.carrier D) :
    M.Next fun N ↦ IsColourPair N.carrier D ∧ MartinAxiomSigmaCentredIn N.carrier ∧
      ¬ ExistsBinarySouslinTreeIn N.carrier ∧ ¬ CHIn N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ OCAAleph1In N.carrier := by
  obtain ⟨B, hB⟩ := exists_colour_book M hGCH hD
  let P := B.poset B.index_top
  refine CTM.Next.of_change M P (fun h ↦ h.2.2.2.1 (gchIn_implies_chIn hGCH)) fun G hG ↦ ?_
  obtain ⟨hDN, hF, hclique⟩ := hB G hG
  let N := M.extend P hG
  have hccc : HasCCC M.carrier P := fsIter_hasCCC M B.mem B.func _ B.index_top
  have h1 : aleph1In N.carrier = aleph1In M.carrier := ccc_aleph1In_eq M P hccc hG
  have hOM := aleph1In_mem (M := M.carrier)
  have hsc : b3MAaleph1SigmaCentred N.carrier := fun Q hQs hQ ↦
    hF Q hQ fun _ i ↦ b3_prod_hasCCC_of_sigmaCentred Q _ hQs (hDN.ccc i)
  have hCH : ¬ CHIn N.carrier := fun h ↦
    b3_ma_aleph1_sigmaCentred_implies_not_boundingNumberEqAleph1In hsc
      (chIn_implies_boundingNumberEqAleph1In h)
  have hc : ContinuumEqAleph2In N.carrier :=
    ⟨hasInjectionIn_cardSuccIn_of_not_hasInjectionIn (powersetIn_mem omega_mem) aleph1In_mem hCH,
      (ccc_aleph2_poset_cardinal_bounds M P hccc hasInjectionIn_fsDomain_aleph2 hGCH hG).1⟩
  refine ⟨hDN, b3_ma_aleph1_sc_and_c2_implies_martinAxiomSigmaCentredIn hsc hc,
    hDN.not_existsBinarySouslinTreeIn fun Q hQ hQp ↦ hF Q hQ fun _ ↦ hQp, hCH, hc, ?_⟩
  change OCAAleph1In N.carrier
  intro X hX hXs ⟨idx, hi, hii⟩ B₀ hB₀ hBs hsymm
  rw [or_iff_not_imp_right]
  intro hnot
  rw [oca_funsIn_omega_eq_omegaFunsIn] at hXs
  have hON := aleph1In_mem (M := N.carrier)
  have hw : (ZFSet.omega : ZFSet.{u}) ∈ M.carrier := omega_mem
  have hwN : (ZFSet.omega : ZFSet.{u}) ∈ N.carrier := omega_mem
  -- Record each point's graph beside its index.
  let C := ZFSet.pairSep (fun ζ p ↦ ∃ x ∈ X, ZFSet.pair x ζ ∈ idx ∧ p ∈ x) (aleph1In N.carrier)
    (ZFSet.prod ZFSet.omega ZFSet.omega)
  have hC : C ∈ N.carrier := pairSep_mem (by zfdef) hON (prod_mem hwN hwN)
  have hCm (ζ p : ZFSet.{u}) :
      ZFSet.pair ζ p ∈ C ↔ ∃ x ∈ X, ZFSet.pair x ζ ∈ idx ∧ p ∈ x := by
    refine ZFSet.mem_pairSep.trans ⟨fun ⟨a, _, b, _, he, h⟩ ↦ ?_, fun ⟨x, hx, h, hp⟩ ↦
      ⟨ζ, (ZFSet.pair_mem_prod.mp (hii.1.1 h)).2, p,
        ((mem_omegaFunsIn (M := N.carrier)).mp (hXs hx)).2.1 hp, rfl, x, hx, h, hp⟩⟩
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    exact h
  -- Ground sets of size at most aleph one bound both parameters.
  have hsub := omega_subset_alephNatIn (M := M.carrier) 1
  have hww : HasInjectionIn M.carrier ZFSet.omega (aleph1In M.carrier) :=
    hasInjectionIn_of_subset hw hsub
  have hprod {Y Z : ZFSet.{u}} (hY : Y ∈ M.carrier) (hZ : Z ∈ M.carrier)
      (hYi : HasInjectionIn M.carrier Y (aleph1In M.carrier))
      (hZi : HasInjectionIn M.carrier Z (aleph1In M.carrier)) :
      HasInjectionIn M.carrier (ZFSet.prod Y Z) (aleph1In M.carrier) :=
    hasInjectionIn_trans (prod_mem hY hZ) (prod_mem hOM hOM) hOM
      (hasInjectionIn_prod_map hY hZ hOM hOM hYi hZi)
      (hasInjectionIn_card_prod_self hOM isCardinalIn_aleph1In hsub)
  have hFs := finSeqs_mem_of_mem hw
  have hFi : HasInjectionIn M.carrier (finSeqs ZFSet.omega) (aleph1In M.carrier) :=
    hasInjectionIn_trans hFs (finSeqs_mem_of_mem hOM) hOM (hasInjectionIn_finSeqs_map hw hOM hww)
      (hasInjectionIn_finSeqs_card hOM isCardinalIn_aleph1In hsub (finSeqs_mem_of_mem hOM))
  obtain ⟨H, hH, -, hHu, hHc⟩ := hclique (codedPairs X B₀ idx (aleph1In N.carrier))
    (codedPairs_mem hX hB₀ hi hON) codedPairs_subset (fun h ↦ by
      obtain ⟨h0, -, x, hx, x', hx', h2, h3, hne, -⟩ := mem_codedPairs.mp h
      exact hne (hii.2 x hx x' hx' ∅ h0 h2 h3)) [C, B₀] (by
        simp only [List.mem_cons, List.not_mem_nil, or_false, forall_eq_or_imp, forall_eq]
        refine ⟨⟨hC, _, prod_mem hOM (prod_mem hw hw), hprod hOM (prod_mem hw hw)
          (hasInjectionIn_of_subset hOM fun _ h ↦ h) (hprod hw hw hww hww), fun z hz ↦ ?_⟩,
            hB₀, _, prod_mem hFs hFs, hprod hFs hFs hFi hFi, hBs⟩
        obtain ⟨a, ha, b, hb, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
        exact ZFSet.pair_mem_prod.mpr ⟨h1 ▸ ha, hb⟩) fun K _ hKN h1K hKCH hKD _ hl ↦ by
      simp only [List.mem_cons, List.not_mem_nil, or_false, forall_eq_or_imp, forall_eq] at hl
      have hOK : aleph1In N.carrier ∈ K.carrier := h1K ▸ aleph1In_mem (M := K.carrier)
      obtain ⟨hXK, hiK, hXs'⟩ := KeptPair.decode hXs hOK hii hl.1 hCm
      have h := hKD.exists_cliqueMap hKCH hXK hl.2 hXs' hiK (h1K.symm ▸ hii) hsymm
        fun h ↦ hnot (sigmaK1_mono hKN hXK h)
      rwa [show codedPairs X B₀ idx (aleph1In K.carrier) =
        codedPairs X B₀ idx (aleph1In N.carrier) by rw [h1K]] at h
  exact exists_homogeneous hX hi hii hH hHu hHc

end TopologyByExample.Forcing.Signed
