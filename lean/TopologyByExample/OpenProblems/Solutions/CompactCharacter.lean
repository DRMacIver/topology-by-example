/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp4634
import TopologyByExample.Theorems.DiamondScatteredQuotient

/-!
# Character and perfect normality of hereditarily separable compacta

Collapsing a closed set which is not a Gδ gives a point of uncountable character.
This identifies 4997 with 4634. The split below concerns the consistency of the two
hypotheses. Independence of the topological sentence needs an internal model argument.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Function
open scoped Cardinal

namespace TopologyByExample.OpenProblems.Solutions.CompactCharacter

open FrontierMined Conj3ScatteredNormalZD TbeOp4634

private theorem hs_image {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y]
    [HereditarilySeparableSpace X] {f : X → Y} (hf : Continuous f) (hs : Surjective f) :
    HereditarilySeparableSpace Y := by
  refine ⟨fun S ↦ ?_⟩
  have := HereditarilySeparableSpace.out (f ⁻¹' S)
  let g : ↥(f ⁻¹' S) → S := fun z ↦ ⟨f z, z.property⟩
  have hsur : Surjective g := by
    rintro ⟨y, hy⟩
    obtain ⟨x, rfl⟩ := hs y
    exact ⟨⟨x, hy⟩, rfl⟩
  exact hsur.denseRange.separableSpace ((hf.comp continuous_subtypeVal).subtype_mk _)

/-- TBE-OP-4997 and TBE-OP-4634 admit witnesses in exactly the same circumstances. -/
theorem op4997_iff_4634 :
    CompactHausdorffRowMUA2x001NotPerfectlyNormalAndHereditarilySeparable ↔
      PolytopeChStrictTightnessLtCharacterHereditarilySeparable := by
  constructor
  · rintro ⟨X, _, _, _, hnp, _⟩
    have hbad : ¬ ∀ A : Set X, IsClosed A → IsGδ A :=
      fun h ↦ hnp (perfectlyNormalSpace_iff.mpr ⟨inferInstance, h⟩)
    push Not at hbad
    obtain ⟨A, hA, hn⟩ := hbad
    have hne : A.Nonempty := ne_empty_iff_nonempty.mp fun he ↦
      hn (he.symm ▸ isOpen_empty.isGδ)
    have hc := continuous_collapseOneMap A
    have hs := collapseOneMap_surjective hne
    have := hs.compactSpace hc
    have := t2Space_collapseOne hA hne
    have := hs_image hc hs
    refine ⟨CollapseOne X A, inferInstance, inferInstance, inferInstance, inferInstance,
      topTightness_le_aleph0_iff.mpr CompactHausdorff.hereditarilySeparable_countablyTight,
      aleph0_lt_topCharacter_iff.mpr fun _ ↦ hn ?_⟩
    simpa only [collapseOneMap_preimage_pt] using
      (IsGδ.singleton (CollapseOne.pt : CollapseOne X A)).preimage hc
  · rintro ⟨X, _, _, _, _, -, hχ⟩
    exact ⟨X, inferInstance, inferInstance, inferInstance, fun _ ↦
      aleph0_lt_topCharacter_iff.mp hχ
        firstCountableTopology_of_countablyCompactSpace_of_perfectlyNormalSpace, inferInstance⟩

/-- Transfer Lucas Wiman's diamond and Martin's axiom split to 4997. -/
def split4997 : Forcing.SplitByConsistentHypotheses
    CompactHausdorffRowMUA2x001NotPerfectlyNormalAndHereditarilySeparable where
  pos := split.pos
  neg := split.neg
  posConsistent := split.posConsistent
  negConsistent := split.negConsistent
  of_pos h := op4997_iff_4634.mpr (split.of_pos h)
  not_of_neg h h' := split.not_of_neg h (op4997_iff_4634.mp h')

end TopologyByExample.OpenProblems.Solutions.CompactCharacter
