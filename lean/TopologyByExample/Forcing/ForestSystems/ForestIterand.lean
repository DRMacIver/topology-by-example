/-
Copyright (c) 2027 Vinicius de Oliveira Rodrigues. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Vinicius de Oliveira Rodrigues
-/
module

public import TopologyByExample.Forcing.ProperIteration.Guarded
public import TopologyByExample.Forcing.TreePoset.Iterand
public import TopologyByExample.Forcing.ForestSystems.ForestDefinable
public import TopologyByExample.Forcing.ForestSystems.ForestNames
public import TopologyByExample.Forcing.ForestSystems.ForestPic
import TopologyByExample.Crosswalk.AssertDecl

/-!
# The forest system forcing as an iterand

The iterand is evaluated in the extension by the preceding forcing. It uses the forest system
poset when the first uncountable ordinal agrees with that of the ground model, and a one-point
poset otherwise. Both branches satisfy the proper isomorphism condition, so the countable support
iteration preserves the first uncountable ordinal and uses the forest system poset at every stage.

This file was written by Codex (OpenAI's AI model) working under the direction of
Vinicius de Oliveira Rodrigues.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CompactLSpaces.ForestIterand

open TransitiveModel TreePoset PPointLimit Iterand ProperIteration

/-- The guarded forest system poset with a parameter for the first uncountable ordinal. -/
def orderPoset (V : Set ZFSet.{u}) [TransitiveModel V] (w : ZFSet.{u}) : ForcingPoset V :=
  .guarded (w = aleph1In V) (forestPoset V)

/-- If the parameter equals the first uncountable ordinal, the guard selects the forest poset. -/
theorem orderPoset_of {V : Set ZFSet.{u}} [TransitiveModel V] {w : ZFSet.{u}} (h : w = aleph1In V) :
    orderPoset V w = forestPoset V := ForcingPoset.guarded_of h

variable (M : CTM.{u})

/-- The formula that reads the guarded poset in any preceding extension. -/
def orderFormula : OrderFormula M.carrier where
  form V _ ρ := (orderPoset V (ρ 2)).Le (ρ 0) (ρ 1)
  par _ := aleph1In M.carrier
  uniform := uniform_forest_le.guarded uniform_oneSys
  par_mem _ := aleph1In_mem

/-- The forest system forcing with a pool of names for its conditions. -/
def iterand : Iterand M :=
  (orderFormula M).iterand (one := oneName) (fun N _ ↦ orderPoset N (aleph1In M.carrier))
    (fun _ _ _ _ _ _ _ _ _ _ _ ↦ Iff.rfl) systemNames_mem definable_systemNames isName_systemNames
    (fun _ _ ↦ ZFSet.mem_insert _ _)
    (fun _ _ _ h0 ↦ ForcingPoset.guarded_one.trans (val_oneName h0).symm)
    fun P ho σ hσ hσn ↦ by
      obtain ⟨τ, hτ, he⟩ := exists_systemName M P ho hσ hσn
      refine ⟨τ, hτ, fun {G} hg hm ↦ he hg ?_⟩
      rcases ForcingPoset.mem_guarded.mp hm with ⟨h1, h⟩ | ⟨-, h⟩
      · exact Or.inr ⟨h1.symm, h⟩
      · exact Or.inl h

variable {κ : ZFSet.{u}} (hκ : κ ∈ M.carrier) (ho : ZFSet.IsOrdinal κ)

/-- The countable support iteration of the guarded forest system forcing. -/
def iterSpec : CSIterSpec M κ := (iterand M).spec hκ ho

variable {M} in
/-- At each stage that preserves `ω₁`, the evaluated iterand is the forest system poset. -/
theorem stage_eval_eq_forestPoset {β : ZFSet.{u}} (hβ : β ∈ κ) {K : Set ZFSet.{u}}
    (hK : IsGeneric (csIterPoset M (iterSpec M hκ ho) (ZFSet.mem_insert_of_mem _ hβ)) K)
    (h1 : aleph1In (M.extend _ hK).carrier = aleph1In M.carrier) :
    (csIterStageQ M (iterSpec M hκ ho) hβ).eval hK = forestPoset (M.extend _ hK).carrier :=
  ((iterand M).stage_eval_eq hκ ho hβ hK).trans (orderPoset_of h1.symm)

variable {M} in
/-- The iteration supplies both the isomorphism condition and the forest poset identification. -/
theorem supplies_forestPoset : Supplies (iterSpec M hκ ho) fun N Q ↦ IsPicIn N.carrier Q ∧
    (aleph1In N.carrier = aleph1In M.carrier → Q = forestPoset N.carrier) :=
  (iterand M).supplies_spec hκ ho fun _ _ _ _ _ ↦
    ⟨IsPicIn.guarded fun _ ↦ forest_isPicIn, fun h ↦ orderPoset_of h.symm⟩

variable {M} in
/-- Every evaluated stage satisfies the proper isomorphism condition. -/
theorem allPic : AllPic (iterSpec M hκ ho) :=
  ((supplies_forestPoset hκ ho).mono fun _ _ h ↦ h.1).stage

assert_standard_axioms iterSpec
assert_standard_axioms supplies_forestPoset

end TopologyByExample.Forcing.CompactLSpaces.ForestIterand
