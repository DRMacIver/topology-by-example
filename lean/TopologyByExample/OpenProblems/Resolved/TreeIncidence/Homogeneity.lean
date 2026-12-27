/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Forcing.CoherentTree.Poset
public import TopologyByExample.Forcing.CoherentTree.Truth
public import TopologyByExample.Forcing.Definability.PureNotions
public import TopologyByExample.Forcing.Preservation.SouslinProduct
public import TopologyByExample.OpenProblems.Resolved.TreeIncidence.Splice

/-!
# Homogeneity and the product chain condition for merging Souslin trees

Two extensions of the same ground model by the same merging tree agree on every
first-order formula with parameters in the ground model. In particular, to apply the
restricted Martin's axiom in the Larson–Todorčević model it suffices to check the
chain condition of a ground poset in just one tree extension.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

public section

universe u

namespace TopologyByExample.Forcing.CoherentTree

open TransitiveModel

variable {S : ZFSet.{u}} (N : CTM.{u}) (hS : S ∈ N.carrier)
  (hT : IsBinarySouslinTreeIn N.carrier S) (hm : Merging S)
  {b a : Set ZFSet.{u}} (hb : IsGeneric (souslinTreePoset S hS hT) b)

include hm hb in
/-- Formulas with ground parameters true in one generic extension by a merging tree
are true in every such extension. -/
theorem transfer_ground_formula (ha : IsGeneric (souslinTreePoset S hS hT) a)
    {P : Set ZFSet.{u} → (ℕ → ZFSet.{u}) → Prop} (hP : PureFormula P)
    {ρ : ℕ → ZFSet.{u}} (hρ : ∀ i, ρ i ∈ N.carrier)
    (h : P (N.extend _ hb).carrier ρ) : P (N.extend _ ha).carrier ρ := by
  let T := souslinTreePoset S hS hT
  have he {g} (hg : IsGeneric T g) : val g ∘ (check T.one ∘ ρ) = ρ :=
    funext fun i ↦ val_check hg.one_mem (ρ i)
  obtain ⟨s, hs, hf⟩ := hP.exists_forcing N T hb (ρ := check T.one ∘ ρ)
    (fun i ↦ check_mem T.one_mem (hρ i)) (fun _ ↦ isName_check T.one_mem_P _)
    (by rwa [he hb])
  obtain ⟨_, hg, hsg, heq⟩ := exists_generic_same_extension N hS hT hm ha (hb.subset hs)
  have h' := hf _ hg hsg
  rwa [he hg, heq] at h'

/-- The chain condition on a set with a specified extension relation, using the
third parameter to represent the natural numbers. -/
private theorem pure_thin : PureFormula (fun K (ρ : ℕ → ZFSet.{u}) ↦
    ∀ A ∈ K, A ⊆ ρ 0 → (∀ p ∈ A, ∀ q ∈ A, p ≠ q →
      ¬ ∃ r ∈ ρ 0, ZFSet.pair r p ∈ ρ 1 ∧ ZFSet.pair r q ∈ ρ 1) →
        HasInjectionIn K A (ρ 2)) :=
  (((PureDelta0.subset 0 1).toPureFormula.imp
    ((PureDelta0.ball 0 (PureDelta0.ball 1 ((PureDelta0.eq 1 0).not.imp
      (PureDelta0.bex 3 ((PureDelta0.pair_mem 0 2 5).and
        (PureDelta0.pair_mem 0 1 5))).not))).toPureFormula.imp
      (PureFormula.hasInjectionIn 0 3))).all).of_iff fun _ _ _ _ ↦ Iff.rfl

include hm hb in
/-- The product of a ground poset with a merging Souslin tree is ccc exactly when the
ground poset is ccc in the specified tree extension. -/
theorem prod_hasCCC_iff (Q : ForcingPoset N.carrier) :
    HasCCC N.carrier (prodPoset Q (souslinTreePoset S hS hT)) ↔
      ThinIn (N.extend _ hb).carrier Q := by
  have hc := souslinTreePoset_hasCCC S hS hT
  refine ⟨fun h ↦ thinIn_of_prod_hasCCC hc h hb, fun h ↦ prod_hasCCC_of_thinIn hc ?_⟩
  intro a ha
  let ρ : ℕ → ZFSet.{u}
    | 0 => Q.P
    | 1 => Q.le
    | _ => ZFSet.omega
  exact transfer_ground_formula N hS hT hm hb ha pure_thin (ρ := ρ) (fun i ↦ by
    rcases i with _ | _ | i
    exacts [Q.P_mem, Q.le_mem, omega_mem]) h

include hm hb in
/-- The ground filter supplied by the restricted axiom can be obtained by testing
ccc in the extension in which it will be used. -/
theorem ground_filter_of_thinIn
    (hMA : MartinAxiomFor N.carrier (souslinTreePoset S hS hT))
    (Q : ForcingPoset N.carrier) (hc : ThinIn (N.extend _ hb).carrier Q)
    (hq : HasInjectionIn N.carrier Q.P (aleph1In N.carrier))
    {D : ZFSet.{u}} (hD : D ∈ N.carrier) (hd : HasInjectionIn N.carrier D (aleph1In N.carrier))
    (hdense : ∀ d ∈ D, Q.IsDense d) :
    ∃ H ∈ N.carrier, H ⊆ Q.P ∧ Q.one ∈ H ∧
      (∀ p ∈ H, ∀ q ∈ Q.P, Q.Le p q → q ∈ H) ∧
      (∀ p ∈ H, ∀ q ∈ H, ∃ r ∈ H, Q.Le r p ∧ Q.Le r q) ∧
      ∀ d ∈ D, ∃ p ∈ H, p ∈ d :=
  hMA Q ((prod_hasCCC_iff N hS hT hm hb Q).mpr hc) hq D hD hd hdense

end TopologyByExample.Forcing.CoherentTree
