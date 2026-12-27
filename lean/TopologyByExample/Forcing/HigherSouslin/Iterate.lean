/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Crosswalk.AssertDecl
public import TopologyByExample.Forcing.HigherSouslin.CofinalChains
public import TopologyByExample.Forcing.LeftSeparated.Amalgamation
public import TopologyByExample.Forcing.LeftSeparated.Blocks
public import TopologyByExample.Forcing.LeftSeparated.Cellularity
public import TopologyByExample.Forcing.LeftSeparated.ChainCondition
public import TopologyByExample.Forcing.LeftSeparated.Closed
public import TopologyByExample.Forcing.LeftSeparated.CodeDefinable
public import TopologyByExample.Forcing.LeftSeparated.Codes
public import TopologyByExample.Forcing.LeftSeparated.FreshPoints
public import TopologyByExample.Forcing.LeftSeparated.GenericBase
public import TopologyByExample.Forcing.LeftSeparated.Isomorphism
public import TopologyByExample.Forcing.LeftSeparated.Limits
public import TopologyByExample.Forcing.LeftSeparated.Lindelof
public import TopologyByExample.Forcing.LeftSeparated.Model
public import TopologyByExample.Forcing.LeftSeparated.Poset
public import TopologyByExample.Forcing.LeftSeparated.Principles
public import TopologyByExample.Forcing.LeftSeparated.Reflection
public import TopologyByExample.Forcing.LeftSeparated.Sentences
public import TopologyByExample.Forcing.Preservation.GCHAleph2CC

/-!
# Adding higher Souslin trees while preserving a model property

Over any countable transitive model of GCH we add trees of heights ℵ₄, ℵ₃ and ℵ₂, in that order. Any
property which these forcings preserve, for every regular uncountable `κ` and over every model of
GCH, survives the iteration. The size of each later forcing ensures that the earlier trees remain
Souslin.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

/-- A property of models which is preserved by the forcing that adds a higher Souslin tree, for
every model of GCH and every regular uncountable `κ`. -/
def PreservedByHigherSouslin (Q : CTM.{u} → Prop) : Prop :=
  ∀ (M : CTM.{u}), GCHIn M.carrier → ∀ {κ : ZFSet.{u}} (hκM : κ ∈ M.carrier)
      (hκReg : IsRegularCardinalIn M.carrier κ) (hω : ZFSet.omega ∈ κ) {G : Set ZFSet.{u}},
    let P := higherSouslinPoset M.carrier hκM hκReg.1 (hκReg.1.1.isTransitive _ hω)
    ∀ hG : IsGeneric P G, Q M → Q (M.extend P hG)

/-- Force a tree of height ℵ_(n+2), retaining all previous trees of greater
height and the invariant property. -/
theorem PreservedByHigherSouslin.add_tree {Q : CTM.{u} → Prop}
    (hQ : PreservedByHigherSouslin Q) (M : CTM.{u}) (hGCH : GCHIn M.carrier)
    (hM : Q M) (n : ℕ) :
    ∃ N : CTM.{u}, GCHIn N.carrier ∧ Q N ∧
      ExistsHigherBinarySouslinTreeIn N.carrier (alephNatIn N.carrier (n + 1)) ∧
      ∀ m : ℕ, n + 1 < m →
        ExistsHigherBinarySouslinTreeIn M.carrier (alephNatIn M.carrier m) →
        ExistsHigherBinarySouslinTreeIn N.carrier (alephNatIn N.carrier m) := by
  have : TransitiveModel M.carrier := M.model
  let κ := alephNatIn M.carrier (n + 1)
  have hκM : κ ∈ M.carrier := alephNatIn_mem _
  obtain ⟨hκReg, hω⟩ := isRegularCardinalIn_cardSuccIn (M := M.carrier)
    (alephNatIn_mem n) (isCardinalIn_alephNatIn n) (omega_subset_alephNatIn n)
  let P := higherSouslinPoset M.carrier hκM hκReg.1 (hκReg.1.1.isTransitive _ hω)
  obtain ⟨G, hG, _⟩ := exists_generic M P P.one_mem_P
  let N := M.extend P hG
  have : TransitiveModel N.carrier := N.model
  have hEq : ∀ m, alephNatIn N.carrier m = alephNatIn M.carrier m :=
    higherSouslinPoset_preserves_alephNatIn M hGCH hκM hκReg hω hG
  refine ⟨N, higherSouslinPoset_preserves_gchIn M hGCH hκM hκReg hω hG,
    hQ M hGCH hκM hκReg hω hG hM, ?_, ?_⟩
  · rw [hEq (n + 1)]
    exact ⟨_, genericHigherTree_mem M hκM hκReg.1 (hκReg.1.1.isTransitive _ hω) hG,
      higherSouslinPoset_generic_isSouslin M hGCH hκM hκReg hω hG⟩
  rintro m hm ⟨T, hTM, hT⟩
  have hSize : HasInjectionIn M.carrier P.P (alephNatIn M.carrier (n + 2)) :=
    hasInjectionIn_higherSouslinPoset hGCH hκM hκReg.1 (hκReg.1.1.isTransitive _ hω)
  have hle : alephNatIn M.carrier (n + 2) ⊆ alephNatIn M.carrier m := by
    rcases lt_or_eq_of_le (show n + 2 ≤ m from hm) with h | rfl
    · exact (isOrdinal_alephNatIn m).isTransitive _ (alephNatIn_mem_of_lt h)
    · exact fun _ ha ↦ ha
  have hSmall := hasInjectionIn_trans P.P_mem (alephNatIn_mem (n + 2)) (alephNatIn_mem m)
    hSize (hasInjectionIn_of_subset (alephNatIn_mem (n + 2)) hle)
  have hSub : M.carrier ⊆ N.carrier := subset_genericExtension P hG.one_mem
  rw [hEq m]
  exact ⟨T, hSub hTM, small_poset_preserves_higherSouslinTree M P (alephNatIn_mem m)
    (isCardinalIn_alephNatIn m) (omega_subset_alephNatIn m) hSmall hG
    (higherSouslinPoset_preserves_cardSuccIn M hGCH hκM hκReg hω hG
      (alephNatIn_mem m) (isOrdinal_alephNatIn m)) hTM hT⟩

/-- Three successive extensions, each preserving GCH, the previous trees and `Q`. -/
theorem PreservedByHigherSouslin.add_trees123 {Q : CTM.{u} → Prop}
    (hQ : PreservedByHigherSouslin Q) (M : CTM.{u}) (hGCH : GCHIn M.carrier)
    (hM : Q M) :
    ∃ N : CTM.{u}, GCHIn N.carrier ∧ ExistsHigherSouslinTrees123In N.carrier ∧ Q N := by
  obtain ⟨M₁, hg₁, h₁, ht₃, _⟩ := hQ.add_tree M hGCH hM 2
  obtain ⟨M₂, hg₂, h₂, ht₂, keep₂⟩ := hQ.add_tree M₁ hg₁ h₁ 1
  obtain ⟨M₃, hg₃, h₃, ht₁, keep₁⟩ := hQ.add_tree M₂ hg₂ h₂ 0
  exact ⟨M₃, hg₃, ⟨ht₁, keep₁ 2 (by decide) ht₂,
    keep₁ 3 (by decide) (keep₂ 3 (by decide) ht₃)⟩, h₃⟩

assert_standard_axioms PreservedByHigherSouslin.add_tree
assert_standard_axioms PreservedByHigherSouslin.add_trees123

end TopologyByExample.Forcing
