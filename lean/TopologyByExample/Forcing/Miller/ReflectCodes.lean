/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Miller.ReflectStage

/-!
# Names for subsets of ground sets

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.MillerReflect

open TransitiveModel

variable {A : Set ZFSet.{u}} [TransitiveModel A] (P : ForcingPoset A)
  {Z x σ : ZFSet.{u}}

/-- The ground names having a single layer above the checks of members of Z. -/
def codes (Z : ZFSet.{u}) :=
  powersetIn A (ZFSet.prod (dom (check P.one Z)) P.P)

/-- These names form a set in the ground model. -/
theorem codes_mem (hz : Z ∈ A) : codes P Z ∈ A :=
  powersetIn_mem (prod_mem (dom_mem (check_mem P.one_mem hz)) P.P_mem)

/-- The defining bound on the pairs occurring in a code. -/
theorem mem_codes (hz : Z ∈ A) :
    σ ∈ codes P Z ↔ σ ∈ A ∧ σ ⊆ ZFSet.prod (dom (check P.one Z)) P.P :=
  mem_powersetIn (prod_mem (dom_mem (check_mem P.one_mem hz)) P.P_mem)

private theorem check_dom {t : ZFSet.{u}} (ht : t ∈ dom (check P.one Z)) :
    ∃ z ∈ Z, t = check P.one z := by
  obtain ⟨p, hp⟩ := mem_dom.mp ht
  obtain ⟨z, hz, he⟩ := mem_check.mp hp
  exact ⟨z, hz, (ZFSet.pair_inj.mp he).1⟩

/-- A code is a forcing name. -/
theorem code_name (hz : Z ∈ A) (hs : σ ∈ codes P Z) : IsName P.P σ := by
  refine isName_iff.mpr fun y hy ↦ ?_
  obtain ⟨t, ht, p, hp, rfl⟩ := ZFSet.mem_prod.mp (((mem_codes P hz).mp hs).2 hy)
  obtain ⟨z, _, rfl⟩ := check_dom P ht
  exact ⟨_, p, rfl, hp, isName_check P.one_mem_P z⟩

/-- Explicit description of a bit in the value of a code. -/
theorem bit {G : Set ZFSet.{u}} (h : P.one ∈ G) (hz : Z ∈ A) (hs : σ ∈ codes P Z)
    {z : ZFSet.{u}} :
    z ∈ val G σ ↔ ∃ p ∈ G, ZFSet.pair (check P.one z) p ∈ σ := by
  refine ⟨fun hz' ↦ ?_, fun ⟨p, hp, he⟩ ↦ mem_val.mpr ⟨_, p, he, hp, val_check h z⟩⟩
  obtain ⟨t, p, ht, hp, rfl⟩ := mem_val.mp hz'
  obtain ⟨y, -, rfl⟩ := check_dom P (ZFSet.pair_mem_prod.mp (((mem_codes P hz).mp hs).2 ht)).1
  exact ⟨p, hp, by rw [val_check h]; exact ht⟩


/-- Every subset of Z in the extension admits a code. -/
theorem exists_code {G : Set ZFSet.{u}} (hG : IsGeneric P G) (hz : Z ∈ A)
    (hx : x ∈ genericExtension A P.P G) (hsub : x ⊆ Z) :
    ∃ σ ∈ codes P Z, val G σ = x := by
  obtain ⟨τ, ht, htn, rfl⟩ := hx
  let σ := ZFSet.pairSep (fun t p ↦ ForcesMem P p t τ) (dom (check P.one Z)) P.P
  have hd : Definable2 A (fun t p ↦ ForcesMem P p t τ) :=
    ((definable3_forcesMem P).reindex (fun | 0 => 2 | 1 => 1 | _ => 0)).spec ht
  have hs : σ ∈ codes P Z := by
    refine (mem_codes P hz).mpr ⟨pairSep_mem hd (dom_mem (check_mem P.one_mem hz)) P.P_mem,
      fun u hu ↦ ?_⟩
    obtain ⟨t, ht, p, hp, rfl, -⟩ := ZFSet.mem_pairSep.mp hu
    exact ZFSet.pair_mem_prod.mpr ⟨ht, hp⟩
  refine ⟨σ, hs, ZFSet.ext fun z ↦ ?_⟩
  rw [bit P hG.one_mem hz hs]
  constructor
  · rintro ⟨p, hp, he⟩
    obtain ⟨t, hm, p', -, hpair, hf⟩ := ZFSet.mem_pairSep.mp he
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpair
    have hm' := trans (dom_mem (check_mem P.one_mem hz)) hm
    have hz' := (truth_mem hG hm' ht (isName_check P.one_mem_P z) htn).mpr ⟨p, hp, hf⟩
    rwa [val_check hG.one_mem] at hz'
  · intro hz'
    have hh := (truth_mem hG (check_mem P.one_mem (trans hz (hsub hz'))) ht
      (isName_check P.one_mem_P z) htn).mp
    rw [val_check hG.one_mem] at hh
    obtain ⟨p, hp, hf⟩ := hh hz'
    exact ⟨p, hp, ZFSet.mem_pairSep.mpr ⟨_, mem_dom.mpr ⟨P.one,
      mem_check.mpr ⟨z, hsub hz', rfl⟩⟩, _, hG.subset hp, rfl, hf⟩⟩


/-- On a ground set of names the valuation relation is definable in
any transitive model containing the generic extension. -/
theorem eval_def {G : Set ZFSet.{u}} (hG : IsGeneric P G)
    {N : Set ZFSet.{u}} [TransitiveModel N]
    (h : genericExtension A P.P G ⊆ N) {C : ZFSet.{u}} (hc : C ∈ A) :
    Definable2 N (fun σ x ↦ σ ∈ C ∧ IsName P.P σ ∧ val G σ = x) := by
  obtain ⟨E, he, hen, hv⟩ := exists_evalGraph_name P hc
  have hm : val G E ∈ N := h ⟨_, he, hen, rfl⟩
  refine (Delta0Pred.pair_mem_const trans nonempty hm 0 1).toDefinable.of_iff fun ρ _ ↦ ?_
  rw [hv hG.one_mem]
  constructor
  · rintro ⟨τ, ht, htn, heq⟩
    obtain ⟨rfl, hval⟩ := ZFSet.pair_inj.mp heq
    exact ⟨ht, htn, hval.symm⟩
  · rintro ⟨hσ, hn, hval⟩
    exact ⟨_, hσ, hn, by rw [hval]⟩

/-- Valuation restricted to codes of subsets. -/
theorem code_eval_def {G : Set ZFSet.{u}} (hG : IsGeneric P G)
    {N : Set ZFSet.{u}} [TransitiveModel N]
    (h : genericExtension A P.P G ⊆ N) (hz : Z ∈ A) :
    Definable2 N (fun σ x ↦ σ ∈ codes P Z ∧ val G σ = x) :=
  (eval_def P hG h (codes_mem P hz)).of_iff fun _ _ ↦
    ⟨fun ⟨hs, _, he⟩ ↦ ⟨hs, he⟩, fun ⟨hs, he⟩ ↦ ⟨hs, code_name P hz hs, he⟩⟩

end TopologyByExample.Forcing.MillerReflect
