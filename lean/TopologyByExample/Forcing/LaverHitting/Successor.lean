/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.LaverHitting.Read
public import TopologyByExample.Forcing.LaverHitting.SuccessorTable
public import TopologyByExample.Forcing.LaverHitting.SuccessorTransfer
import all TopologyByExample.Forcing.Iteration.CountableSupport

/-!
# The predecessor of a successor stage in an elementary submodel

An elementary submodel which contains a successor stage and one of its conditions contains the
predecessor (`predecessor`) and a name for the last coordinate of the condition (`prescribed`).

The reflection of the predecessor adapts an argument from the countable support library written by
Gemini (Google's AI model) under the direction of David R. MacIver.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.LaverHitting

open TransitiveModel PPointLimit Successor

variable {M : CTM.{u}} {γ θ N p : ZFSet.{u}}

/-- The submodel contains the predecessor of each successor ordinal in it. -/
theorem predecessor (h : Model M.carrier θ N) (hs : insert γ γ ∈ N) :
    γ ∈ N := by
  have ht := heredCardLtIn_isTransitive h.mem h.regular.1
  obtain ⟨φ, -, hφ⟩ := (PureDelta0.mem 0 1).and
    (PureDelta0.ball 1 ((PureDelta0.eq 0 1).or (PureDelta0.mem 0 1)))
  have hg := ht _ (h.elem.2.2.1 hs) (ZFSet.mem_insert γ γ)
  refine elemSubmodel_mem_of_unique_def h.elem.2.2 (φ := φ) (ρ := fun _ ↦ insert γ γ)
    (fun _ ↦ hs) hg fun x hx ↦ ?_
  rw [hφ {z | z ∈ heredCardLtIn M.carrier θ} (fun _ _ ha hb ↦ ht _ ha hb) _
    (fun i ↦ by cases i <;> [exact hx; exact h.elem.2.2.1 hs])]
  simp only [envCons_zero, envCons_succ]
  constructor
  · rintro ⟨hx', hm⟩
    rcases ZFSet.mem_insert_iff.mp hx' with rfl | hxg
    · rfl
    rcases hm γ (ZFSet.mem_insert _ _) with he | hgx
    · exact he.symm
    · exact (ZFSet.mem_asymm hxg hgx).elim
  rintro rfl
  exact ⟨ZFSet.mem_insert _ _, fun _ hz ↦ ZFSet.mem_insert_iff.mp hz⟩

/-- The submodel contains a name which is the last coordinate of the condition, if there is one. -/
theorem prescribed {κ : ZFSet.{u}} (spec : CSIterSpec M κ) (hγ : γ ∈ κ)
    (hγ1 : insert γ γ ∈ insert κ κ) (h : Model M.carrier θ N) (hgn : γ ∈ N)
    (hpn : p ∈ N) (hp : p ∈ (P spec hγ1).P) :
    ∃ T ∈ N, IsName (stage spec hγ).P T ∧ (γ ∈ dom p → T = apply p γ) := by
  by_cases hd : γ ∈ dom p
  · have hp' := (mem_csIterP spec hγ1).mp hp
    have hn := elemSubmodel_apply_mem h.mem h.regular h.elem.2.2 hpn hgn hp'.2.1 hd
    exact ⟨_, hn, (csIterStageQ M spec hγ).B_names _
      (hp'.2.2.2.2 γ (ZFSet.mem_insert _ _) hd).1, fun _ ↦ rfl⟩
  exact ⟨∅, elemSubmodel_empty_mem h.mem h.regular h.omega h.elem.2.2 ⟨_, hpn⟩,
    isName_empty _, fun hd' ↦ (hd hd').elim⟩

end TopologyByExample.Forcing.LaverHitting
