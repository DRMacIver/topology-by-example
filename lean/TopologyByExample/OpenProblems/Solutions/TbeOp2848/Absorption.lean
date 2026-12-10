/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp2848.ClopenSums

/-!
# Absorbing a clopen summand

If a space is a sum of countably many copies of itself, it absorbs another copy of each of its
clopen summands. This identifies the fundamental domains of the two actions in Question 1.1.

This file was written by Codex (OpenAI's AI model, GPT-6.2 Astra) and checked and edited by
Claude (Anthropic's AI model), working under the direction of Lucas Wiman (lucaswiman).
-/

public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp2848

open Function Set Topology
open _root_.Homeomorph (sumAssoc sumComm)

private noncomputable def splitClopen {X : Type*} [TopologicalSpace X] {S : Set X}
    (hs : IsClopen S) : S ⊕ ↥Sᶜ ≃ₜ X := by
  classical
  exact (Equiv.Set.sumCompl S).toHomeomorphOfContinuousOpen
    (continuous_subtypeVal.sumElim continuous_subtypeVal)
    (hs.isOpen.isOpenMap_subtypeVal.sumElim hs.compl.isOpen.isOpenMap_subtypeVal)

private noncomputable def absorbOne (R : Type*) [TopologicalSpace R] :
    (ℕ × R) ⊕ R ≃ₜ ℕ × R :=
  let singleton : R ≃ₜ PUnit.{1} × R := (Homeomorph.punitProd R).symm
  let index : ℕ ⊕ PUnit.{1} ≃ₜ ℕ := Homeomorph.ofDiscrete Equiv.natEquivNatSumPUnit.symm
  ((Homeomorph.refl (ℕ × R)).sumCongr singleton).trans
    (Homeomorph.sumProdDistrib.symm.trans (index.prodCongr (Homeomorph.refl R)))

private noncomputable def absorb {X R C : Type*} [TopologicalSpace X] [TopologicalSpace R]
    [TopologicalSpace C] (many : X ≃ₜ ℕ × X) (split : R ⊕ C ≃ₜ X) : X ⊕ R ≃ₜ X :=
  let d := many.trans (((Homeomorph.refl ℕ).prodCongr split.symm).trans Homeomorph.prodSumDistrib)
  let a := ℕ × R
  let b := ℕ × C
  (sumComm X R).trans (((Homeomorph.refl R).sumCongr d).trans
    ((sumAssoc R a b).symm.trans
      ((((sumComm R a).trans (absorbOne R)).sumCongr (Homeomorph.refl b)).trans d.symm)))

private noncomputable def repeatCopies {X B : Type*} [TopologicalSpace X] [TopologicalSpace B]
    (tiles : ℕ × B ≃ₜ X) : X ≃ₜ ℕ × X :=
  let indices : ℕ × ℕ ≃ₜ ℕ := Homeomorph.ofDiscrete (Equiv.prodEquivOfEquivNat (Equiv.refl ℕ))
  tiles.symm.trans ((indices.symm.prodCongr (Homeomorph.refl B)).trans
    ((Homeomorph.prodAssoc ℕ ℕ B).trans ((Homeomorph.refl ℕ).prodCongr tiles)))

/-- A clopen set containing a clopen copy of all the tiles is homeomorphic to the whole sum. -/
noncomputable def clopenCopyOfTiles {X B : Type*} [TopologicalSpace X] [TopologicalSpace B]
    (tiles : ℕ × B ≃ₜ X) {F : Set X} (hF : IsClopen F) (g : ℕ × B → X)
    (hg : IsOpenEmbedding g) (hc : IsClosed (range g)) (hs : range g ⊆ F) : F ≃ₜ X := by
  let j (p : ℕ × B) : F := ⟨g p, hs ⟨p, rfl⟩⟩
  have hj : IsOpenEmbedding j :=
    isOpenEmbedding_iff_continuous_injective_isOpenMap.mpr
      ⟨hg.continuous.subtype_mk _, fun _ _ e => hg.injective (congrArg Subtype.val e),
        hg.isOpenMap.subtype_mk _⟩
  have he : range j = Subtype.val ⁻¹' range g := by
    ext x
    constructor
    · rintro ⟨p, rfl⟩
      exact ⟨p, rfl⟩
    · rintro ⟨p, hp⟩
      exact ⟨p, Subtype.ext hp⟩
  have hS : IsClopen (range j) := ⟨he ▸ hc.preimage continuous_subtypeVal, hj.isOpen_range⟩
  let R : Set F := (range j)ᶜ
  let e : X ≃ₜ range j := tiles.symm.trans hj.isEmbedding.toHomeomorph
  let u : X ⊕ R ≃ₜ F := (e.sumCongr (Homeomorph.refl R)).trans (splitClopen hS)
  let v : R ⊕ (X ⊕ ↥Fᶜ) ≃ₜ X :=
    (sumAssoc _ _ _).symm.trans (((sumComm R X).sumCongr (Homeomorph.refl _)).trans
      ((u.sumCongr (Homeomorph.refl _)).trans (splitClopen hF)))
  exact u.symm.trans (absorb (repeatCopies tiles) v)

end TopologyByExample.OpenProblems.Solutions.TbeOp2848
