/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Slices.Dispersion.Sierpinski
public import TopologyByExample.Slices.Dispersion.BridgeLocal
public import TopologyByExample.Theorems.SparseTwin031
import all TopologyByExample.Theorems.LocalHomotopy
import Mathlib.Tactic.TypeStar

/-!
# Homotopy and algebraic invariants of the Sierpiński product

At every positive time move the whole product onto its upper level. Openness of
the upper point gives continuity even at time zero.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology ContinuousMap
open scoped unitInterval

namespace TopologyByExample.PilotSierpinski

open LocalHomotopy CWComplexes

variable {X : Type*} [TopologicalSpace X]

/-- Contract the Sierpiński space onto its upper point. -/
def push : Homotopy (ContinuousMap.id Prop) (ContinuousMap.const Prop True) where
  toFun z := z.1 ≠ 0 ∨ z.2
  continuous_toFun := continuous_Prop.mpr
    ((isOpen_ne_fun continuous_fst continuous_const).union (continuous_Prop.mp continuous_snd))
  map_zero_left p := by simp
  map_one_left p := by simp

/-- The upper point gives a contracting homotopy. -/
theorem contractible : ContractibleSpace Prop :=
  ⟨⟨{ toFun := ContinuousMap.const Prop ()
      invFun := ContinuousMap.const Unit True
      left_inv := ⟨push.symm⟩
      right_inv := ⟨ContinuousMap.Homotopy.refl _⟩ }⟩⟩

/-- Projection and the upper section give a homotopy equivalence. -/
def equivalence : HomotopyEquiv (X × Prop) X where
  toFun := ContinuousMap.fst
  invFun := ⟨level True, (embedding_level True).continuous⟩
  left_inv := ⟨{
    toFun := fun z ↦ (z.2.1, push.symm (z.1, z.2.2))
    continuous_toFun := (continuous_fst.comp continuous_snd).prodMk
      (push.symm.continuous.comp (continuous_fst.prodMk (continuous_snd.comp continuous_snd)))
    map_zero_left := fun x ↦ Prod.ext rfl (push.symm.apply_zero x.2)
    map_one_left := fun x ↦ Prod.ext rfl (push.symm.apply_one x.2)
  }⟩
  right_inv := ⟨ContinuousMap.Homotopy.refl _⟩

/-- Semilocal contractibility is unchanged. -/
theorem semiContractible_iff : SemiContractible (X × Prop) ↔ SemiContractible X := by
  constructor
  · exact PilotBridge.semiContractible_retract (embedding_level True).continuous
      continuous_fst (fun _ ↦ rfl)
  intro h z
  obtain ⟨s, hs, hn⟩ := h z.1
  let t := (Prod.fst : X × Prop → X) ⁻¹' s
  let g : C(t, s) := ⟨fun y ↦ ⟨y.val.1, y.property⟩,
    (continuous_fst.comp continuous_subtypeVal).subtype_mk _⟩
  let i : C(t, X × Prop) := ⟨Subtype.val, continuous_subtypeVal⟩
  obtain ⟨p, hp⟩ := (hn.comp_right equivalence.invFun).comp_left g
  exact ⟨t, continuous_fst.continuousAt.preimage_mem_nhds hs, p,
    (equivalence.left_inv.symm.comp (Homotopic.refl i)).trans hp⟩

/-- Contractibility of the second factor preserves the torsion condition. -/
theorem torsionFreeFundamentalGroupSpace_iff [Nonempty X] :
    TorsionFreeFundamentalGroupSpace (X × Prop) ↔ TorsionFreeFundamentalGroupSpace X := by
  let := contractible
  exact prod_torsionFreeFundamentalGroup_iff.trans
    (and_iff_left simplyConnected_torsionFreeFundamentalGroup)

/-- The first integral homology vanishes exactly when it vanishes in the base. -/
theorem trivialFirstHomologySpace_iff {A : Type} [TopologicalSpace A] :
    TrivialFirstHomologySpace (A × Prop) ↔ TrivialFirstHomologySpace A :=
  trivialFirstHomologySpace_iff_of_homotopyEquiv equivalence

/-- Finite generation of the homology is unchanged. -/
theorem finitelyGeneratedHomologySpace_iff {A : Type} [TopologicalSpace A] :
    FinitelyGeneratedHomologySpace (A × Prop) ↔ FinitelyGeneratedHomologySpace A :=
  finitelyGeneratedHomologySpace_iff_of_homotopyEquiv equivalence

end TopologyByExample.PilotSierpinski
