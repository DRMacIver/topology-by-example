/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.MartinAxiom.Statement
public import TopologyByExample.Forcing.MixedIteration.Axiom
public import TopologyByExample.Forcing.QSetIteration.Stage
import TopologyByExample.Forcing.MartinAxiom.Hechler
import TopologyByExample.Forcing.MartinAxiom.SmallSubposets
import TopologyByExample.Forcing.MartinAxiom.SouslinTrees
import TopologyByExample.Forcing.MixedIteration.Posets
import TopologyByExample.Forcing.MixedIteration.Souslin
import TopologyByExample.Forcing.Preservation.Power

/-!
# Consequences of a finite-support iteration of filling orders

A recurrent family may consist of partial functions. Keep the family
and its filter property in the conclusion, so that when the functions
are total we also obtain the corresponding axiom for orders on ω₁.

The proof applies when some stages are reserved for other orders,
provided these preserve the family and the other stages still visit
the required names.

This file combines proofs by Claude (Anthropic's AI model) and Codex (OpenAI's AI model)
working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.Filling

open TransitiveModel

/-- The consequences of scheduling the filling orders that do not depend on the size of the
continuum. -/
structure FilterProperty (N : CTM.{u}) (f : ZFSet.{u}) : Prop where
  /-- The family is still filling. -/
  fills : Fills N.carrier (aleph1In N.carrier) f
  /-- Every filling order of size at most ℵ₁ has the required filters. -/
  filters : ∀ Q : ForcingPoset N.carrier, HasInjectionIn N.carrier Q.P (aleph1In N.carrier) →
    FillsRel N.carrier (aleph1In N.carrier) f Q.P Q.le →
    HasFiltersFor N.carrier Q (aleph1In N.carrier)
  /-- Souslin's hypothesis. -/
  noTree : ¬ ExistsBinarySouslinTreeIn N.carrier
  /-- The family witnesses the failure of Martin's axiom at ℵ₁. -/
  not_martin : ¬ MartinAxiomAleph1In N.carrier

/-- A recurrent filling family with the filter property separates the two axioms. -/
theorem filterProperty_of_filters {N : CTM.{u}} {f : ZFSet.{u}} (hf : f ∈ N.carrier)
    (hfi : IsFunction f) (hrec : Recurs (aleph1In N.carrier) f)
    (h : Fills N.carrier (aleph1In N.carrier) f)
    (hMA : ∀ Q : ForcingPoset N.carrier, HasInjectionIn N.carrier Q.P (aleph1In N.carrier) →
      FillsRel N.carrier (aleph1In N.carrier) f Q.P Q.le →
      HasFiltersFor N.carrier Q (aleph1In N.carrier)) : FilterProperty N f := by
  refine ⟨h, hMA, ?_, not_martinAxiomAleph1In hf hfi h hrec⟩
  rintro ⟨T, hTN, hT⟩
  exact hT.not_hasFiltersFor hTN (hMA _ (souslinTree_empty_and_inj hTN hT).2
    (fillsRel_souslinTree N hf h hTN hT))

/-- The additional conclusions for the iteration of length `ω₂`. -/
structure Output (N : CTM.{u}) (f : ZFSet.{u}) : Prop extends FilterProperty N f where
  /-- The σ-centred fragment of Martin's axiom. -/
  sigma : MartinAxiomSigmaCentredIn N.carrier
  /-- The continuum is ℵ₂. -/
  continuum : ContinuumEqAleph2In N.carrier
  /-- There are as many subsets of ω₁ as of ω. -/
  power : PowerAleph1EqContinuumIn N.carrier

variable {M : CTM.{u}} {f : ZFSet.{u}}
  (hp : HasInjectionIn M.carrier (powersetIn M.carrier (aleph1In M.carrier))
    (aleph2In M.carrier))
  (hf : f ∈ M.carrier) (hfi : IsFunction f)

include hp hf hfi

/-- The preservation and scheduling obligations on an arbitrary iteration. -/
theorem output_of_book (hrec : Recurs (aleph1In M.carrier) f) (B : Book M)
    (hs : ∀ α, B.Index α → FillsRel M.carrier (aleph1In M.carrier) f
      (fsDomain M.carrier α) (fsIterLe M.carrier B.f α))
    (hhit : ∀ F ∈ fsNicePreorders M.carrier, ∀ α₀ ∈ aleph2In M.carrier,
      (∀ α ∈ aleph2In M.carrier, α₀ ∈ α →
        StageFills M.carrier f α (fsIterLe M.carrier B.f α) F) →
      ∃ α ∈ aleph2In M.carrier, α₀ ∈ α ∧ apply B.f α = F)
    {G : Set ZFSet.{u}} (hG : IsGeneric (B.poset B.index_top) G) :
    Output (M.extend _ hG) f := by
  let P := B.poset B.index_top
  let N := M.extend P hG
  have hccc : HasCCC M.carrier P := fsIter_hasCCC M B.mem B.func _ B.index_top
  have h1 : aleph1In N.carrier = aleph1In M.carrier := ccc_aleph1In_eq M P hccc hG
  have hfN : f ∈ N.carrier := subset_genericExtension P hG.one_mem hf
  have hNf : Fills N.carrier (aleph1In N.carrier) f :=
    h1 ▸ fills_of_fillsRel M P aleph1In_mem hf (hs _ B.index_top) hG
  have hMA (Q : ForcingPoset N.carrier) (hQ : HasInjectionIn N.carrier Q.P (aleph1In N.carrier))
      (hQf : FillsRel N.carrier (aleph1In N.carrier) f Q.P Q.le) :
      HasFiltersFor N.carrier Q (aleph1In N.carrier) := fun _ h𝒟 hi hd ↦
    exists_filter B.mem B.func hf hfi hs hhit hG Q (h1 ▸ hQ) (h1 ▸ hQf) h𝒟 (h1 ▸ hi) hd
  have hsc : MartinAxiomAleph1SigmaCentredIn N.carrier := fun Q hQs hQ ↦
    hMA Q hQ (fillsRel_of_isSigmaCentredIn hNf hQs)
  obtain ⟨hc, hpow⟩ := ccc_continuum_and_power_of_pow1To2 hccc hasInjectionIn_fsDomain_aleph2
    hG hp hsc.not_chIn
  exact ⟨filterProperty_of_filters hfN hfi (h1 ▸ hrec) hNf hMA,
    ma_aleph1_sc_and_c2_implies_martinAxiomSigmaCentredIn hsc hc, hc, hpow⟩

/-- Without reserved stages, the ordinary filtered iteration gives the output. -/
theorem exists_output (hfill : Fills M.carrier (aleph1In M.carrier) f)
    (hrec : Recurs (aleph1In M.carrier) f) :
    ∃ B : Book M, ∀ G, ∀ hG : IsGeneric (B.poset B.index_top) G, Output (M.extend _ hG) f := by
  obtain ⟨b, hb, hbf, hbs, hhit⟩ := FilteredBook.exists_book_of_pow hp (definable_stageFills hf)
  let B : Book M := ⟨b, hb, hbf⟩
  exact ⟨B, fun _ hG ↦ output_of_book hp hf hfi hrec B
    (fillsRel_fsIter hb hbf hfi hfill hbs) hhit hG⟩

end TopologyByExample.Forcing.Filling
