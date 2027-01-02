/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module


public import TopologyByExample.Forcing.Internal.Fan.Topology

/-!
# Compactness by filling finitely many gaps

Use one open set at the centre or at infinity. Finite induction fills
the remaining gaps without choosing subcovers of the entire family.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.Internal

open TransitiveModel

variable {M : Set ZFSet.{u}} [TransitiveZF M] {A E D x y p q U V : ZFSet.{u}}

/-- Adjoin finitely many finite subcovers to the open covering
almost all of the parts. -/
theorem CofiniteOn.cover {I C : ZFSet.{u}} (hi : I ∈ M) (hc : C ∈ M)
    {R : ZFSet.{u} → ZFSet.{u} → Prop} (hu : U ∈ C)
    (h : CofiniteOn M I (fun i ↦ ∀ p, R i p → p ∈ U))
    (each : ∀ i ∈ I, ∃ F ∈ finSubsetsIn M C, ∀ p, R i p → ∃ V ∈ F, p ∈ V) :
    ∃ F ∈ finSubsetsIn M C, U ∈ F ∧ ∀ i ∈ I, ∀ p, R i p → ∃ V ∈ F, p ∈ V := by
  obtain ⟨B, hb, hB⟩ := h
  have step : ∀ G ∈ finSubsetsIn M I, ∃ F ∈ finSubsetsIn M C,
      ∀ i ∈ G, ∀ p, R i p → ∃ V ∈ F, p ∈ V := by
    apply finSubsetsIn_induction hi
    · exact ⟨_, empty_mem_finSubsetsIn hc, fun _ h ↦ (ZFSet.notMem_empty _ h).elim⟩
    rintro G _ i hi ⟨F, hf, hF⟩
    obtain ⟨D, hd, hD⟩ := each i hi
    refine ⟨_, union_mem_finSubsetsIn hc hf hd, fun j hj p hp ↦ ?_⟩
    rcases ZFSet.mem_insert_iff.mp hj with rfl | hj
    · obtain ⟨V, hv, hpv⟩ := hD p hp
      exact ⟨V, ZFSet.mem_union.mpr (.inr hv), hpv⟩
    obtain ⟨V, hv, hpv⟩ := hF j hj p hp
    exact ⟨V, ZFSet.mem_union.mpr (.inl hv), hpv⟩
  obtain ⟨F, hf, hF⟩ := step B hb
  refine ⟨_, insert_mem_finSubsetsIn hc hu hf, ZFSet.mem_insert _ _, fun i hi p hp ↦ ?_⟩
  by_cases hb : i ∈ B
  · obtain ⟨V, hv, hpv⟩ := hF i hb p hp
    exact ⟨V, ZFSet.mem_insert_of_mem _ hv, hpv⟩
  exact ⟨U, ZFSet.mem_insert _ _, hB i hi hb p hp⟩

namespace Fan

variable {C : ZFSet.{u}}

/-- Each branch has a finite subcover. -/
theorem cover_branch (ha : A ∈ M) (hc : C ∈ powersetIn M (opens M A))
    (h : Covers (carrier A) C) (he : E ∈ A) :
    ∃ F ∈ finSubsetsIn M C, Covers (branch E) F := by
  obtain ⟨hm, hs⟩ := (mem_powersetIn (opens_mem ha)).mp hc
  have sub : branch E ⊆ carrier A := fun _ hx ↦ total_sub A (branch_sub he hx)
  obtain ⟨U, hu, hcu⟩ := h _ (sub (centre_mem E))
  have hco := ((mem_opens ha).mp (hs hu)).2.2.2 E he hcu
  obtain ⟨F, hf, huf, hF⟩ := CofiniteOn.cover (trans ha he) hm hu
    (R := fun x p ↦ p = tip E x)
    (hco.mono fun _ _ hx _ e ↦ e.symm ▸ hx) (by
      intro x hx
      obtain ⟨V, hv, htv⟩ := h _ (sub (tip_mem hx))
      exact ⟨_, insert_mem_finSubsetsIn hm hv (empty_mem_finSubsetsIn hm),
        fun p hp ↦ ⟨V, ZFSet.mem_insert _ _, hp.symm ▸ htv⟩⟩)
  refine ⟨F, hf, fun p hp ↦ ?_⟩
  rcases mem_branch.mp hp with rfl | ⟨x, hx, rfl⟩
  · exact ⟨U, huf, hcu⟩
  exact hF x hx _ rfl

/-- The entire fan is compact in the model. -/
theorem compact (ha : A ∈ M) : Compact M (carrier A) (opens M A) := by
  intro C hc h
  obtain ⟨hm, hs⟩ := (mem_powersetIn (opens_mem ha)).mp hc
  obtain ⟨U, hu, hcu⟩ := h ∅ (mem_carrier.mpr (.inl rfl))
  have hco := ((mem_opens ha).mp (hs hu)).2.2.1 hcu
  obtain ⟨F, hf, huf, hF⟩ := CofiniteOn.cover ha hm hu
    (R := fun E p ↦ p ∈ branch E)
    (hco.mono fun _ _ hh _ hp ↦ hh hp) (fun _ he ↦ cover_branch ha hc h he)
  refine ⟨F, hf, fun p hp ↦ ?_⟩
  rcases mem_carrier.mp hp with rfl | hp
  · exact ⟨U, huf, hcu⟩
  obtain ⟨E, he, hp⟩ := mem_total.mp hp
  exact hF E he p hp

end Fan

end TopologyByExample.Forcing.Internal
