/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.UniverseSpectrum.Signed.Ground
public import TopologyByExample.Forcing.SouslinExtension.Models
import TopologyByExample.Forcing.Examples.SigmaCentredModel7a
import all TopologyByExample.Forcing.Examples.SigmaCentredModel7a
import TopologyByExample.Forcing.Iteration.Continuum
import TopologyByExample.Forcing.Iteration.PowerBounds
import TopologyByExample.Forcing.RandomExtension.Borel

/-!
# A ground for the short Mathias iteration

The first iteration forces Martin's axiom for σ-centred posets while
preserving the tree coding a Souslin pair. Keep the decoding rule so
the second iteration needs only to preserve one tree. This adapts
`SouslinExtension.Models` by Claude (Anthropic's AI model).

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.Signed

open TransitiveModel

/-- The first extension retains a persistent tree code and has large bounding number. -/
def MathiasGround (N : CTM.{u}) : Prop :=
  (∃ W ∈ N.carrier, IsBinarySouslinTreeIn N.carrier W ∧
    ∀ (K : Set ZFSet.{u}) [TransitiveModel K], N.carrier ⊆ K →
      aleph1In K = aleph1In N.carrier → IsBinarySouslinTreeIn K W → SouslinPairIn K) ∧
  ContinuumEqAleph2In N.carrier ∧ PowerAleph1EqContinuumIn N.carrier ∧
  MartinAxiomSigmaCentredIn N.carrier ∧ ¬ CHIn N.carrier ∧
  ¬ TowerNumberEqAleph1In N.carrier ∧ ¬ BoundingNumberEqAleph1In N.carrier

theorem builds_mathiasGround : CTM.Builds Ground.{u} MathiasGround := by
  refine CTM.Builds.single fun M hg ↦ ?_
  have hGCH := hg.1
  obtain ⟨W, hW, hWT, hN⟩ := diamondIn_exists_souslinPair_code hg.2
  obtain ⟨b, hb, hbf, hSC, hHit⟩ := b3_exists_sigmaCentred_book (M := M.carrier) hGCH
  let hκ : aleph2In M.carrier ∈ insert (aleph2In M.carrier) (aleph2In M.carrier) :=
    ZFSet.mem_insert _ _
  let P := fsIterPoset M.carrier b hb hbf (aleph2In M.carrier) hκ
  have hccc : HasCCC M.carrier P := fsIter_hasCCC M hb hbf _ hκ
  refine CTM.Next.of_change M P (fun h ↦ h.2.2.2.2.1 (gchIn_implies_chIn hGCH)) fun G hG ↦ ?_
  let N := (M.extend P hG).carrier
  have hMA : b3MAaleph1SigmaCentred N :=
    b3_fsIter_satisfies_MA_aleph1_sigmaCentred M hb hbf hHit hG
  have hB : ¬ BoundingNumberEqAleph1In N :=
    b3_ma_aleph1_sigmaCentred_implies_not_boundingNumberEqAleph1In hMA
  have hCH : ¬ CHIn N := fun h ↦ hB (chIn_implies_boundingNumberEqAleph1In h)
  have h2 : HasInjectionIn N (aleph2In N) (powersetIn N ZFSet.omega) :=
    hasInjectionIn_cardSuccIn_of_not_hasInjectionIn (powersetIn_mem omega_mem) aleph1In_mem hCH
  obtain ⟨h0, h1, -⟩ := ccc_aleph2_poset_cardinal_bounds M P hccc hasInjectionIn_fsDomain_aleph2
    hGCH hG
  have hSCN := b3_ma_aleph1_sc_and_c2_implies_martinAxiomSigmaCentredIn hMA ⟨h2, h0⟩
  have hs : M.carrier ⊆ N := subset_genericExtension P hG.one_mem
  refine ⟨⟨W, hs hW, fsIter_sigmaCentred_preserves_binarySouslinTree M hb hbf
      (fun β hβ hGood Gβ hGβ ↦ (b3_fsIter_isSigmaCentred_iff M hb hbf
        (ZFSet.mem_insert_of_mem _ hβ) (apply_mem_codomain hbf hβ) hGood.1).mp
        (hSC β hβ hGood) Gβ hGβ) hκ hG hW hWT,
      fun K _ hK h1 hT ↦ hN K (hs.trans hK) (h1.trans (ccc_aleph1In_eq M P hccc hG)) hT⟩,
    ⟨h2, h0⟩, hasInjectionIn_trans (powersetIn_mem aleph1In_mem) aleph2In_mem
      (powersetIn_mem omega_mem) h1 h2, hSCN, hCH, fun ht ↦ ?_, hB⟩
  exact not_chIn_and_towerNumberEqAleph1In_implies_not_towerNumberEqContinuumIn hCH ht
    (pseudoIntersectionNumberEqContinuumIn_implies_towerNumberEqContinuumIn
      (martinAxiomSigmaCentredIn_implies_pseudoIntersectionNumberEqContinuumIn hSCN))

end TopologyByExample.Forcing.Signed
