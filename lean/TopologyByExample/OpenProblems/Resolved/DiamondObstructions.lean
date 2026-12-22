/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.Axioms.Independence.Diamond
public import TopologyByExample.OpenProblems.PearlTopologyProceedings1
public import TopologyByExample.OpenProblems.Opit2Ch18To37
import TopologyByExample.Theorems.DiamondScatteredProperties
import TopologyByExample.Spaces.CompactHausdorffFedorchuk
import TopologyByExample.Spaces.CompactHausdorffOstaszewski
import TopologyByExample.Spaces.CompactHausdorffBatch8QuickWins

/-!
# Three consequences of diamond

Use Fedorchuk's compactum and Ostaszewski's space as formalised by the project.
The first is countably tight, so no Hausdorff continuous image can contain the
Cantor cube of weight ℵ₁. The second cannot contain the nonseparable ordinal ω₁.
For the third problem we prove countable compactness and surjectivity for
the scattered refinement in `Theorems.DiamondScatteredProperties`.

This file was written by Codex (OpenAI GPT-6) under Evgenii Pavlov's direction.
-/

open Set Function Topology TopologicalSpace Filter

namespace TopologyByExample.OpenProblems.Solutions.DiamondObstructions

private theorem not_tight_cube : ¬ CountablyTightSpace (OmegaOne → unitInterval) := by
  intro _
  let ends : Bool → unitInterval := fun b ↦ if b then 1 else 0
  have hinj : Injective ends := by
    intro b c h
    cases b <;> cases c <;> simp_all [ends]
  let f : (OmegaOne → Bool) → OmegaOne → unitInterval := fun u i ↦ ends (u i)
  have hc : Continuous f := continuous_pi fun i ↦
    (continuous_of_discreteTopology (f := ends)).comp (continuous_apply i)
  have hf : Injective f := fun _ _ h ↦ funext fun i ↦ hinj (congrFun h i)
  exact CompactHausdorff.not_countablyTight_cantorCube_omegaOne
    (CompactHausdorff.countablyTight_of_isEmbedding (hc.isClosedEmbedding hf).isEmbedding)

/-- TBE-OP-0107. No nontrivial convergent sequence and no map onto the uncountable cube. -/
public theorem op0107 (h : OrdinalCombinatorics.Diamond) :
    ¬ PearlTopologyProceedings1.PearlClassic1CompactConvSeqOrMapsOntoCubeW1 := by
  intro H
  have hi := not_finite_iff_infinite.mp (Fedorchuk.not_finite h)
  rcases H (Fedorchuk.Space h) hi inferInstance inferInstance with hseq | ⟨f, hf, hs⟩
  · exact Fedorchuk.not_hasNontrivialConvergentSequence hseq
  · have := Fedorchuk.countablyTightSpace h
    exact not_tight_cube
      (CompactHausdorff.countablyTightSpace_of_continuous_surjective_compact_t2 hf hs)

/-- TBE-OP-3703. A noncompact countably compact T₅ space containing no copy of ω₁. -/
public theorem op3703 (h : OrdinalCombinatorics.Diamond) :
    ¬ PearlTopologyProceedings1.PearlC59T5CountablyCompactIsCompactOrOmegaOne := by
  intro H
  rcases H (Ostaszewski.OstaszewskiSpace h) T5Space.mk inferInstance with hc | ⟨e, he⟩
  · exact Ostaszewski.not_compactSpace_ostaszewskiSpace h hc
  · exact OmegaOne.not_separableSpace
      ((Homeomorph.separableSpace_iff he.toHomeomorph).mpr
        (HereditarilySeparableSpace.out (range e)))

private theorem cc_of_compact_countable_closed {X : Type} [TopologicalSpace X] [T1Space X]
    (H : ∀ {A : Set X}, IsClosed A → A.Countable → IsCompact A) :
    CountablyCompactSpace X := by
  refine ⟨isCountablyCompact_iff_infinite_subset_has_accPt.mpr fun B _ hB ↦ ?_⟩
  obtain ⟨A, hAB, hc, hi⟩ := hB.exists_subset_countable_infinite
  by_contra hn
  have hnone : ∀ x, ¬ AccPt x (𝓟 A) :=
    fun x hx ↦ hn ⟨x, mem_univ _, hx.mono (principal_mono.mpr hAB)⟩
  have ha : IsClosed A := isClosed_iff_accPt.mpr fun x hx ↦ (hnone x hx).elim
  obtain ⟨x, _, hx⟩ := hi.exists_accPt_of_subset_isCompact (H ha hc) Subset.rfl
  exact hnone x hx

open Conj3ScatteredNormalZD

/-- TBE-OP-0262. The ordinal level equal to the coordinate index supplies a preimage. -/
public theorem op0262 (h : OrdinalCombinatorics.Diamond) :
    Opit2Ch18To37.NyikosScatteredCountablyCompactT3MapsOntoUnitInterval := by
  obtain ⟨D⟩ := Conj3ScatteredNormalZD.Diamond.exists_diamondData h
  refine ⟨SpaceOf D, inferInstance, inferInstance, inferInstance, inferInstance,
    cc_of_compact_countable_closed (fun hf hc ↦ isCompact_of_isClosed_of_countable D hf hc),
    projOf D, continuous_projOf D, ?_⟩
  intro t
  let i := D.coord.symm t
  let p : Point := ⟨i, i, 0, le_rfl⟩
  exact ⟨p, D.coord.apply_symm_apply t⟩

end TopologyByExample.OpenProblems.Solutions.DiamondObstructions
