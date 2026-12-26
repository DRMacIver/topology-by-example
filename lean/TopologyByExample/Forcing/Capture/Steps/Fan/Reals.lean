/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Steps.Fan.Branch
public import TopologyByExample.Forcing.ProperModels.Reals

/-!
# Domination and unsplitting

The generic real eventually exceeds each old function. With the same ultrafilter at
every node, its range is almost contained in each member of the ultrafilter, so it is
unsplit by old subsets of the natural numbers.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureFan

open TransitiveModel ProperIteration

variable {V G : Set ZFSet.{u}} [TransitiveModel V] {U f A : ZFSet.{u}} {M : CTM.{u}}

/-- A nonprincipal ultrafilter contains arbitrarily small tails of the naturals. -/
theorem contains_tail (h : Narrow.IsUltra V U) {n : ZFSet.{u}} (hn : n ∈ ZFSet.omega) :
    ∃ A ∈ U, ∀ k ∈ A, n ∈ k := by
  let A := ZFSet.sep (fun k ↦ n ∈ k) ZFSet.omega
  have hnv := trans (omega_mem (M := V)) hn
  have ha : A ∈ V := sep_mem_of_definable (by zfdef) omega_mem
  rcases h.ultra A ((mem_powersetIn omega_mem).mpr ⟨ha, ZFSet.sep_subset⟩) with hA | hA
  · exact ⟨_, hA, fun _ h ↦ (ZFSet.mem_sep.mp h).2⟩
  obtain ⟨k, hk, hnk, hka⟩ := h.unbounded _ hA n hn
  exact ((ZFSet.mem_sdiff.mp hka).2 (ZFSet.mem_sep.mpr ⟨hk, hnk⟩)).elim

namespace System

variable {F : System V}

/-- The branch strictly dominates every function of the ground model. -/
theorem dominates (hG : IsGeneric F.poset G) (hf : f ∈ omegaFunsIn V) :
    ∃ m ∈ ZFSet.omega.{u}, ∀ n ∈ ZFSet.omega.{u}, m ⊆ n → apply f n ∈ apply (branch G) n := by
  obtain ⟨hv, hff⟩ := mem_omegaFunsIn.mp hf
  have hd : Definable2 V fun n k ↦ ∃ l ∈ k, ZFSet.pair n l ∈ f := by zfdef
  obtain ⟨m, hm, h⟩ := eventually hG hd fun t ht ↦ by
    have hdom := finSeqs_dom_mem_omega ht
    obtain ⟨A, hA, ha⟩ := contains_tail (F.ultra _ ht) (apply_mem_codomain hff hdom)
    exact ⟨_, hA, fun k hk ↦ ⟨_, ha k hk,
      pair_apply_mem (isFunction_of_isFunc hff) ((dom_eq_of_isFunc hff).symm ▸ hdom)⟩⟩
  refine ⟨_, hm, fun n hn hmn ↦ ?_⟩
  obtain ⟨l, hl, hnl⟩ := h n hn hmn
  rwa [apply_eq_of_mem (isFunction_of_isFunc hff) hnl]

/-- Each generic branch has infinite range. -/
theorem infinite_range (hG : IsGeneric F.poset G) : IsInfiniteSubOmega (ran (branch G)) := by
  have hb := isFunc_branch hG
  refine ⟨fun k hk ↦ ?_, fun n hn ↦ ?_⟩
  · obtain ⟨i, hi⟩ := mem_ran.mp hk
    exact (ZFSet.pair_mem_prod.mp (hb.1 hi)).2
  · have hnv := trans (omega_mem (M := V)) hn
    have hd : Definable2 V fun _ k ↦ n ∈ k := by zfdef
    obtain ⟨i, hi, h⟩ := eventually hG hd fun _ ht ↦ contains_tail (F.ultra _ ht) hn
    exact ⟨_, mem_ran.mpr ⟨_, pair_apply_mem (isFunction_of_isFunc hb)
      ((dom_eq_of_isFunc hb).symm ▸ hi)⟩, h i hi (fun _ h ↦ h)⟩

/-- The forcing adds a dominating function. -/
theorem addsDominating (F : System M.carrier) : AddsDominating M F.poset := by
  intro G hG
  refine ⟨_, branch_mem hG, fun f hf ↦ ?_⟩
  obtain ⟨m, hm, h⟩ := dominates hG hf
  exact ⟨m, hm, fun n hn hmn ↦ (isOrdinal_omega.mem
    (apply_mem_codomain (isFunc_branch hG) hn)).isTransitive _ (h n hn hmn)⟩

end System

variable {hu : U ∈ V} {h : Narrow.IsUltra V U}

/-- The branch of the fixed-filter forcing is a function on the natural numbers. -/
theorem isFunc_branch (hG : IsGeneric (poset hu h) G) :
    ZFSet.IsFunc ZFSet.omega ZFSet.omega (branch G) := System.isFunc_branch hG

/-- The branch of the fixed-filter forcing belongs to the extension. -/
theorem branch_mem {hu : U ∈ M.carrier} {h : Narrow.IsUltra M.carrier U}
    (hG : IsGeneric (poset hu h) G) : branch G ∈ omegaFunsIn (M.extend _ hG).carrier :=
  System.branch_mem hG

/-- The branch eventually belongs to each filter member. -/
theorem branch_eventually (hG : IsGeneric (poset hu h) G) (ha : A ∈ U) :
    ∃ m ∈ ZFSet.omega.{u}, ∀ n ∈ ZFSet.omega.{u}, m ⊆ n → apply (branch G) n ∈ A := by
  have hav := trans hu ha
  exact System.eventually (F := const hu h) hG (R := fun _ k ↦ k ∈ A) (by zfdef)
    fun _ _ ↦ ⟨_, ha, fun _ hk ↦ hk⟩

private theorem bound_initial (hf : ZFSet.IsFunc ZFSet.omega ZFSet.omega f) (n : ℕ) :
    ∃ b ∈ ZFSet.omega.{u}, ∀ i ∈ zfNat.{u} n, apply f i ∈ b := by
  induction n with
  | zero => exact ⟨_, ZFSet.omega_zero, fun _ h ↦ (ZFSet.notMem_empty _ h).elim⟩
  | succ n ih =>
    obtain ⟨b, hb, h⟩ := ih
    have ha := apply_mem_codomain hf (zfNat_mem_omega n)
    refine ⟨_, union_mem_of_isOrdinal isOrdinal_omega hb (ZFSet.omega_succ ha), fun i hi ↦ ?_⟩
    rcases ZFSet.mem_insert_iff.mp hi with rfl | hi
    · exact ZFSet.mem_union.mpr (.inr (ZFSet.mem_insert _ _))
    exact ZFSet.mem_union.mpr (.inl (h i hi))

/-- The generic range is a pseudointersection of the ultrafilter. -/
theorem almostSubset (hG : IsGeneric (poset hu h) G) (ha : A ∈ U) :
    AlmostSubset (ran (branch G)) A := by
  obtain ⟨m, hm, he⟩ := branch_eventually hG ha
  obtain ⟨m, rfl⟩ := mem_omega_iff.mp hm
  have hf := isFunc_branch hG
  obtain ⟨b, hb, hbound⟩ := bound_initial hf m
  refine ⟨b, hb, fun k hk hbk ↦ ?_⟩
  obtain ⟨i, hi⟩ := mem_ran.mp hk
  have hiω := (ZFSet.pair_mem_prod.mp (hf.1 hi)).1
  obtain rfl := (apply_eq_of_mem (isFunction_of_isFunc hf) hi).symm
  obtain ⟨i, rfl⟩ := mem_omega_iff.mp hiω
  apply he _ hiω
  refine zfNat_subset_iff.mpr (le_of_not_gt fun hlt ↦ ?_)
  exact ZFSet.mem_irrefl b ((isOrdinal_omega.mem hb).isTransitive _
    (hbound _ (zfNat_mem_iff.mpr hlt)) hbk)

/-- The forcing adds a dominating function. -/
theorem addsDominating (hu : U ∈ M.carrier) (h : Narrow.IsUltra M.carrier U) :
    AddsDominating M (poset hu h) := System.addsDominating (const hu h)

/-- The generic range is infinite and is split by no old set. -/
theorem addsUnsplit (hu : U ∈ M.carrier) (h : Narrow.IsUltra M.carrier U) :
    AddsUnsplit M (poset hu h) := by
  intro G hG
  have hi := System.infinite_range (F := const hu h) hG
  refine ⟨_, ran_mem (mem_omegaFunsIn.mp (branch_mem hG)).1, hi, ?_⟩
  rintro S hs ⟨h₁, h₂⟩
  have ha := (mem_powersetIn omega_mem).mpr
    ⟨inter_mem (omega_mem (M := M.carrier)) hs, fun _ h ↦ (ZFSet.mem_inter.mp h).1⟩
  rcases h.ultra _ ha with hA | hA
  · obtain ⟨b, hb, hsub⟩ := almostSubset hG hA
    obtain ⟨k, hk, hbk⟩ := h₂.2 b hb
    obtain ⟨hk', hks⟩ := ZFSet.mem_sdiff.mp hk
    exact hks (ZFSet.mem_inter.mp (hsub _ hk' hbk)).2
  · obtain ⟨b, hb, hsub⟩ := almostSubset hG hA
    obtain ⟨k, hk, hbk⟩ := h₁.2 b hb
    obtain ⟨hk', hks⟩ := ZFSet.mem_inter.mp hk
    exact (ZFSet.mem_sdiff.mp (hsub _ hk' hbk)).2 (ZFSet.mem_inter.mpr ⟨hi.1 hk', hks⟩)

end TopologyByExample.Forcing.CaptureFan
