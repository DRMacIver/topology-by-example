/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.DeltaSolutions
public import TopologyByExample.Theorems.PytkeevBorel
import TopologyByExample.Theorems.LeafBundle006

/-!
# Consequences of Borel’s conjecture for Pytkeev function spaces

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

namespace TopologyByExample.OpenProblems.Solutions

open Set SpmAndArxivSurveys RecentProgress3Part2 SelectionPrinciples

private theorem gamma_of_pytkeev {X : Type} [TopologicalSpace X] [T35Space X]
    (hp : PytkeevSpace (CpSpace X)) (h : BorelConjecture) : GerlitsNagy X :=
  PointwiseFunctionSpace.frechet_iff_gerlitsNagy.mp
    (PointwiseFunctionSpace.frechet_of_pytkeev_of_borelConjecture
      (hp.of_homeomorph (cpEquivPointwise X)) h)

/-- The positive side of TBE-OP-0775. -/
theorem op0775_of_borelConjecture (h : BorelConjecture) :
    SpmSakaiPytkeevCpImpliesFrechetUrysohnReals := by
  intro X hp
  have := PointwiseFunctionSpace.frechet_iff_gerlitsNagy.mpr
    (gamma_of_pytkeev (X := X) ⟨hp⟩ h)
  exact (cpEquivPointwise X).isInducing.frechetUrysohnSpace

/-- For TBE-OP-1006 even an arbitrary Tychonoff domain is Menger. -/
theorem op1006_of_borelConjecture (h : BorelConjecture) :
    SpmPytkeevCpImpliesMenger := by
  intro X _ _ hp U hu
  obtain ⟨F, hf, hm⟩ := (gamma_of_pytkeev (X := X) ⟨hp⟩ h).rothberger.menger U hu
  exact ⟨fun n ↦ ↑(F n), fun n ↦ ⟨(F n).finite_toSet, hf n⟩, hm⟩

/-- For TBE-OP-2181 all finite powers of the real domain are countable. -/
theorem op2181_of_borelConjecture (h : BorelConjecture) :
    TsabanPytkeevCpImpliesAllFinitePowersHurewicz := by
  intro X hp k U hu
  have := (gamma_of_pytkeev (X := X) ⟨hp⟩ h).countable h
  have hh := (GammaPair.gerlitsNagy_of_countable (Fin k → ↥X)).hurewicz
  obtain ⟨F, hf, hm⟩ := hh U (fun n ↦ (hu n).1) (fun n ↦ (hu n).2)
  exact ⟨fun n ↦ ↑(F n), fun n ↦ ⟨(F n).finite_toSet, hf n⟩, hm⟩

/-- For TBE-OP-4365 the refinement works for every open ω-cover. -/
theorem op4365_of_borelConjecture (h : BorelConjecture) :
    SakaiPytkeevCpRemoveOmegaShrinkable := by
  intro X _ _ hp U hu
  have hx : PytkeevSpace (CpSpace X) := by
    constructor
    intro A f hc hn
    have he : A ⊆ A \ {f} := fun _ ha ↦ ⟨ha, fun e ↦ hn ((mem_singleton_iff.mp e) ▸ ha)⟩
    obtain ⟨B, hb, ho⟩ := hp f A (closure_mono he hc)
    exact ⟨B, fun n ↦ (hb n).symm, ho⟩
  have hd := (omegaGamma_of_selectionS1 (gamma_of_pytkeev hx h)).delta
  obtain ⟨V, hv, hv'⟩ := hd.pytkeev_refinement U hu
  refine ⟨V, fun n ↦ (hv n).symm, fun F ↦ ?_⟩
  obtain ⟨n, hn⟩ := hv' F (subset_univ _)
  exact ⟨n, fun _ hx ↦ mem_sInter.mpr fun s hs ↦ hn s hs hx⟩

end TopologyByExample.OpenProblems.Solutions
