/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Algebra.Order.AbsoluteValue.Basic
public import Mathlib.Data.Rat.Floor
public import TopologyByExample.Forcing.PPoint.LimitMaster
public import TopologyByExample.Forcing.TreePoset.Model
public import TopologyByExample.Forcing.TreePoset.Promise
import TopologyByExample.Forcing.Cardinals.PowersUnderCH
import TopologyByExample.Forcing.Combinatorics.ClosingChain
import TopologyByExample.Forcing.Definability.PureToDefinable
import TopologyByExample.Forcing.Iteration.CS.Aleph2CC
import TopologyByExample.Forcing.Iteration.CS.Cofinal
import TopologyByExample.Forcing.Iteration.CS.ExtensionProperty
import TopologyByExample.Forcing.Iteration.CS.KappaCC
import TopologyByExample.Forcing.Iteration.CS.LimitStep
import TopologyByExample.Forcing.Iteration.CS.Poset
import TopologyByExample.Forcing.Iteration.CS.Proper
import TopologyByExample.Forcing.Iteration.CS.Recursion
import TopologyByExample.Forcing.Iteration.CS.Reflect
import TopologyByExample.Forcing.Iteration.CS.Restrict
import TopologyByExample.Forcing.Iteration.CS.SubmodelNames
import TopologyByExample.Forcing.Iteration.CS.Successor
import TopologyByExample.Forcing.Iteration.MixNames
import TopologyByExample.Forcing.Iteration.TwoStep.CanonicalNames
import TopologyByExample.Forcing.Iteration.TwoStep.Generic
import TopologyByExample.Forcing.Iteration.TwoStep.Poset
import TopologyByExample.Forcing.Iteration.TwoStep.Proper
import TopologyByExample.Forcing.Preservation.KappaCC
import TopologyByExample.Forcing.Proper.GenericSubmodel
import TopologyByExample.Forcing.Proper.GenericSubmodelIso
import TopologyByExample.Forcing.Proper.HThetaExtension
import TopologyByExample.Forcing.Proper.HThetaTruth
import TopologyByExample.Forcing.Proper.IsomorphicSubmodels
import TopologyByExample.Forcing.Proper.SkolemHullFamily
import TopologyByExample.Forcing.QSetIteration.Truth

/-!
# Two generic filters which agree on a submodel

Suppose that two generic filters have a common element in each dense set which belongs to a
submodel. Then the values of names in the submodel have the same bounded properties in the two
generic extensions.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

universe u

namespace TopologyByExample.Forcing.NoNewReals

open TransitiveModel PPointLimit TreePoset

variable {M : CTM.{u}} {P : ForcingPoset M.carrier} {G G' : Set ZFSet.{u}} {θ K : ZFSet.{u}}

private theorem envOfList_property {R : ZFSet.{u} → Prop} {l : List ZFSet.{u}}
    (hl : ∀ x ∈ l, R x) (h0 : R ∅) (i : ℕ) : R (envOfList l i) := by
  unfold envOfList
  by_cases hi : i < l.length
  · simp only [List.getD, hi, getElem?_pos, Option.getD_some, hl _ (List.getElem_mem hi)]
  · simpa only [List.getD, List.getElem?_eq_none (Nat.le_of_not_lt hi), Option.getD_none] using h0

/-- **Transfer.** Generic filters with a common element in each dense set of the submodel `K` give
the names in `K` the same bounded properties. -/
theorem transfer (h : Model M.carrier θ K) (hP : P.P ∈ K) (hle : P.le ∈ K)
    (hpow : powersetIn M.carrier P.P ∈ heredCardLtIn M.carrier θ) (hG : IsGeneric P G)
    (hG' : IsGeneric P G') (hd : ∀ D ∈ K, D ⊆ P.P → P.IsDense D → ∃ u ∈ D, u ∈ G ∧ u ∈ G')
    {R : (ℕ → ZFSet.{u}) → Prop} (hR : PureDelta0 R) (l : List ZFSet.{u}) (hl : ∀ x ∈ l, x ∈ K)
    (hln : ∀ x ∈ l, IsName P.P x) :
    R (envOfList (l.map (val G))) ↔ R (envOfList (l.map (val G'))) := by
  obtain ⟨φ, -, hφ⟩ := hR
  have hlK (i) : envOfList l i ∈ K := envOfList_property hl
    (elemSubmodel_empty_mem h.mem h.regular h.omega h.elem.2.2 ⟨_, hP⟩) i
  have hlH (i) := h.hered (hlK i)
  have hlN (i) : IsName P.P (envOfList l i) := envOfList_property hln (isName_empty _) i
  have hT := heredCardLtIn_isTransitive h.mem h.regular.1
  have hPH := h.hered hP
  have truth {G} (hG : IsGeneric P G) (φ : ZFFormula) :
      Realize {z | z ∈ heredCardLtIn (M.extend P hG).carrier θ} φ (envOfList (l.map (val G))) ↔
        ∃ p ∈ G, ForcesInHTheta P θ φ p (envOfList l) := by
    rw [← truth_lemma_heredCardLtIn M P h.mem h.regular h.omega hpow hG φ hlH hlN,
    val_comp_envOfList]
  have key {G} (hG : IsGeneric P G) : R (envOfList (l.map (val G))) ↔
      Realize {z | z ∈ heredCardLtIn (M.extend P hG).carrier θ} φ (envOfList (l.map (val G))) := by
    have : TransitiveModel (genericExtension M.carrier P.P G) := (M.extend P hG).model
    have hr := isRegularCardinalIn_of_mem_heredCardLtIn M P h.mem h.regular h.omega hPH hG
    have ht := heredCardLtIn_isTransitive (subset_genericExtension P hG.one_mem h.mem) hr.1
    refine (hφ _ (fun _ _ hu hv ↦ ht _ hu hv) _ fun i ↦ ?_).symm
    rw [← val_comp_envOfList]
    exact val_mem_heredCardLtIn M P h.mem h.regular h.omega hPH hG (hlH i) (hlN i)
  let D := ZFSet.sep (fun r ↦ ForcesInHTheta P θ φ r (envOfList l) ∨
    ForcesInHTheta P θ φ.not r (envOfList l)) P.P
  have hDM : D ∈ M.carrier := sep_mem_of_definable
    ((definable1_forcesInHTheta P h.mem φ fun i ↦ h.trans (hlK i)).or
      (definable1_forcesInHTheta P h.mem φ.not fun i ↦ h.trans (hlK i))
        |>.of_iff fun _ _ ↦ Iff.rfl) P.P_mem
  have hDK : D ∈ K := by
    obtain ⟨ψ, hψ⟩ := exists_formula_forcesInHTheta (M := M.carrier) φ
    obtain ⟨χ, hχ⟩ := exists_formula_forcesInHTheta (M := M.carrier) φ.not
    let s : ℕ → ℕ := fun | 0 => 1 | 1 => 2 | 2 => 0 | n + 3 => n + 3
    obtain ⟨ξ, hξ⟩ := ((show PureFormula fun T ρ ↦ Realize T ψ ρ from
      ⟨ψ, fun _ _ _ _ ↦ Iff.rfl⟩).reindex s).or ((show PureFormula fun T ρ ↦ Realize T χ ρ from
        ⟨χ, fun _ _ _ _ ↦ Iff.rfl⟩).reindex s)
    have hp (i) : envCons P.P (envCons P.le (envOfList l)) i ∈ K := by
      rcases i with _ | _ | i
      exacts [hP, hle, hlK i]
    refine elemSubmodel_sep_mem h.elem.2.2 hT (φ := ξ) hp hP (subset_mem_heredCardLtIn_of_mem h.mem
      h.regular.1 hDM hPH ZFSet.sep_subset) ZFSet.sep_subset fun r hr ↦ ?_
    have hrH := hT _ hPH hr
    rw [ZFSet.mem_sep, and_iff_right hr, hξ {z | z ∈ heredCardLtIn M.carrier θ}
      (fun _ _ hu hv ↦ hT _ hu hv) _ fun i ↦ by
      cases i with
      | zero => exact hrH
      | succ i => exact h.hered (hp i),
      ← hψ h.mem h.regular h.omega P hpow (h.hered hle) hrH hlH,
      ← hχ h.mem h.regular h.omega P hpow (h.hered hle) hrH hlH]
    have he : envCons r (envCons P.P (envCons P.le (envOfList l))) ∘ s =
        envCons P.P (envCons P.le (envCons r (envOfList l))) := by
      funext i
      rcases i with _ | _ | _ | i <;> rfl
    rw [he]
  obtain ⟨u, huD, hu, hu'⟩ := hd D hDK ZFSet.sep_subset fun r hr ↦ by
    by_cases hx : ∃ s ∈ P.P, P.Le s r ∧ ForcesInHTheta P θ φ s (envOfList l)
    · obtain ⟨s, hs, hsr, hf⟩ := hx
      exact ⟨s, ZFSet.mem_sep.mpr ⟨hs, .inl hf⟩, hsr⟩
    · push Not at hx
      exact ⟨r, ZFSet.mem_sep.mpr ⟨hr, .inr ⟨hr, hx⟩⟩, .refl hr⟩
  rw [key hG, key hG']
  rcases (ZFSet.mem_sep.mp huD).2 with hf | hf
  · exact iff_of_true ((truth hG φ).mpr ⟨u, hu, hf⟩) ((truth hG' φ).mpr ⟨u, hu', hf⟩)
  · exact iff_of_false ((realize_not ..).mp ((truth hG φ.not).mpr ⟨u, hu, hf⟩))
      ((realize_not ..).mp ((truth hG' φ.not).mpr ⟨u, hu', hf⟩))

end TopologyByExample.Forcing.NoNewReals
