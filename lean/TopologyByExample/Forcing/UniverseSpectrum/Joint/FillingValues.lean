/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.FillingAxiom.Model
public import TopologyByExample.Forcing.MixedIteration.Output
public import TopologyByExample.Forcing.Universe.Realised
import TopologyByExample.Forcing.RandomExtension.Borel
import TopologyByExample.Forcing.Universe.QSet

/-!
# The common conclusions of two filling iterations

A family which stays filling through the iteration and a listing of
the names which eventually pass the test suffice for Martin's axiom for
filling posets. Both the ordinary and the mixed tower iteration fit this
criterion. The latter gives the axiom alongside a nontrivial automorphism.

This file was written by Codex (OpenAI's AI model) and Claude (Anthropic's AI model) working under
the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.Signed

open TransitiveModel Filling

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

/-- If the functions were total, the resulting filter property gives the
axiom for filling posets on the first uncountable cardinal. -/
theorem FillingResult.of_output {M : CTM.{u}} {B : Book M} {f : ZFSet.{u}} (hf : f ∈ M.carrier)
    (hff : ZFSet.IsFunc (ZFSet.prod (aleph1In M.carrier) ZFSet.omega) ZFSet.omega f)
    {G : Set ZFSet.{u}} (hG : IsGeneric (B.poset B.index_top) G)
    (h : Filling.Output (M.extend _ hG) f) : FillingResult (M.extend _ hG) := by
  have h1 := ccc_aleph1In_eq M _ (fsIter_hasCCC M B.mem B.func _ B.index_top) hG
  exact ⟨fillingMartinAxiomIn_of_forcingPoset (subset_genericExtension _ hG.one_mem hf)
      (h1.symm ▸ hff) h.fills h.filters,
    h.sigma, h.noTree, h.not_martin, continuumEqAleph2In_implies_not_chIn h.continuum,
    h.continuum⟩

end TopologyByExample.Forcing.Signed
