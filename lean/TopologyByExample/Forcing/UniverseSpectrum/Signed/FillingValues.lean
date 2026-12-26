/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.UniverseSpectrum.Signed.Ground
public import TopologyByExample.Forcing.FillingAxiom.Model
public import TopologyByExample.Forcing.FilledTowers.FillingRow
import TopologyByExample.Forcing.MixedIteration.Base
import TopologyByExample.Forcing.RandomExtension.Borel
import TopologyByExample.Forcing.Universe.QSet
import all TopologyByExample.Forcing.Examples.SigmaCentredModel7a

/-!
# The common conclusions of two filling iterations

A family which stays filling through the iteration and a listing of
the names which eventually pass the test suffice for Martin's axiom for
filling posets. Both the ordinary and the mixed tower iteration fit this
criterion. The latter gives the axiom alongside a nontrivial automorphism.

This adapts `FillingAxiom.Model` and `FilledTowers.FillingRow`, by Claude
(Anthropic's AI model). This file was written by Codex (OpenAI's AI model)
working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.Signed

open TransitiveModel

/-- Joint output, before choosing which statements to retain at the boundary. -/
structure FillingResult (N : CTM.{u}) : Prop where
  filling : FillingMartinAxiomIn N.carrier
  sigma : MartinAxiomSigmaCentredIn N.carrier
  noTree : ¬ ExistsBinarySouslinTreeIn N.carrier
  not_martin : ¬ MartinAxiomAleph1In N.carrier
  not_ch : ¬ CHIn N.carrier
  continuum : ContinuumEqAleph2In N.carrier

namespace FillingResult

variable {N : CTM.{u}} (h : FillingResult N)

include h

theorem tower : ¬ TowerNumberEqAleph1In N.carrier := fun ht ↦
  not_chIn_and_towerNumberEqAleph1In_implies_not_towerNumberEqContinuumIn h.not_ch ht
    (pseudoIntersectionNumberEqContinuumIn_implies_towerNumberEqContinuumIn
      (martinAxiomSigmaCentredIn_implies_pseudoIntersectionNumberEqContinuumIn h.sigma))

theorem power : PowerAleph1EqContinuumIn N.carrier :=
  (existsQSetIn_of_not_towerNumberEqAleph1In h.tower).powerAleph1EqContinuumIn

theorem profile : (UniverseProfile.largeTowerNumber true).Holds N.carrier :=
  UniverseProfile.holds_largeTowerNumber h.tower
    (martinAxiomSigmaCentredIn_implies_not_meagreCoveringEqAleph1In h.sigma h.not_ch)
    h.not_martin true (iff_of_true rfl h.noTree)

end FillingResult

theorem filling_values {M : CTM.{u}} (B : Book M) (hg : GCHIn M.carrier)
    {f : ZFSet.{u}} (hf : f ∈ M.carrier)
    (hff : ZFSet.IsFunc (ZFSet.prod (aleph1In M.carrier) ZFSet.omega) ZFSet.omega f)
    (hrec : Filling.Recurs (aleph1In M.carrier) f)
    (hs : ∀ α, B.Index α →
      Filling.FillsRel M.carrier (aleph1In M.carrier) f
        (fsDomain M.carrier α) (fsIterLe M.carrier B.f α))
    (hhit : ∀ F ∈ fsNicePreorders M.carrier, ∀ α₀ ∈ aleph2In M.carrier,
      (∀ α ∈ aleph2In M.carrier, α₀ ∈ α →
        Filling.StageFills M.carrier f α (fsIterLe M.carrier B.f α) F) →
      ∃ α ∈ aleph2In M.carrier, α₀ ∈ α ∧ apply B.f α = F)
    {G : Set ZFSet.{u}} (hG : IsGeneric (B.poset B.index_top) G) :
    FillingResult (M.extend _ hG) := by
  let P := B.poset B.index_top
  let N := M.extend P hG
  have hcc : HasCCC M.carrier P := fsIter_hasCCC M B.mem B.func _ B.index_top
  have h1 : aleph1In N.carrier = aleph1In M.carrier := ccc_aleph1In_eq M P hcc hG
  have hfN : f ∈ N.carrier := subset_genericExtension P hG.one_mem hf
  have hNf : Filling.Fills N.carrier (aleph1In N.carrier) f :=
    h1 ▸ Filling.fills_of_fillsRel M P aleph1In_mem hf (hs _ B.index_top) hG
  have hfi := isFunction_of_isFunc hff
  obtain ⟨hsc, htree, hma, hch, hc⟩ := Filling.final_model B hg hf hfi hrec hs hhit hG
  refine ⟨Filling.fillingMartinAxiomIn_of_forcingPoset hfN (h1.symm ▸ hff) hNf ?_,
    hsc, htree, hma, hch, hc⟩
  intro Q hQ hQf D hD hi hd
  exact Filling.exists_filter B.mem B.func hf hfi hs hhit hG Q
    (h1 ▸ hQ) (h1 ▸ hQf) hD (h1 ▸ hi) hd

end TopologyByExample.Forcing.Signed
