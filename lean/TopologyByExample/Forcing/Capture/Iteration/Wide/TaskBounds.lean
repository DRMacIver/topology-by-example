/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.AddOmegaTwo.ChainCondition
public import TopologyByExample.Forcing.Capture.Iteration.Wide.ProjectedRows
public import TopologyByExample.Forcing.Cardinals.DefinableInjection
public import TopologyByExample.Forcing.Cardinals.SmallSets

/-!
# Common support bounds for two-step readings

The first conditions are preparation conditions. The second ones
are countable partial functions with entries from the usual alphabet.
A small relation on these conditions and arbitrary labels uses only
boundedly many coordinates in both orders together.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureWide

open TransitiveModel CapturePatterns CaptureIteration

variable {V : Set ZFSet.{u}} [TransitiveModel V] {T R : ZFSet.{u}} {wide : Bool}

/-- All potential conditions of the second order, before the preparation. -/
def candidates (V : Set ZFSet.{u}) [TransitiveModel V] (wide : Bool) :=
  cntPartialFunsIn V (aleph2In V) (entries V wide)

theorem candidates_mem (wide : Bool) : candidates V wide ∈ V :=
  cntPartialFunsIn_mem aleph2In_mem (entries_mem wide)

/-- Small relations that can serve as two-step readings for subsets of T. -/
def tasks (V : Set ZFSet.{u}) [TransitiveModel V] (T : ZFSet.{u}) (wide : Bool) :=
  smallSubsetsIn V (ZFSet.prod (prep (aleph2In_mem (M := V)) wide).P
    (ZFSet.prod (candidates V wide) T))

theorem tasks_mem (ht : T ∈ V) (wide : Bool) : tasks V T wide ∈ V :=
  smallSubsetsIn_mem (prod_mem (prep aleph2In_mem wide).P_mem (prod_mem (candidates_mem wide) ht))

/-- A single proper cut works for all conditions used by the relation. -/
theorem task_bound (ht : T ∈ V) (hr : R ∈ tasks V T wide) :
    ∃ i ∈ aleph2In V, ∀ j, ∀ hj : j ∈ aleph2In V, i ⊆ j →
      dom R ⊆ (prep (trans aleph2In_mem hj) wide).P ∧ ∀ p ∈ dom (ran R), dom p ⊆ j := by
  have hκ := aleph2In_mem (M := V)
  obtain ⟨hm, hs, hc⟩ := (mem_smallSubsetsIn
    (prod_mem (prep hκ wide).P_mem (prod_mem (candidates_mem wide) ht))).mp hr
  have left {a} (ha : a ∈ dom R) : a ∈ (prep hκ wide).P :=
    (ZFSet.pair_mem_prod.mp (hs (mem_dom.mp ha).choose_spec)).1
  have right {p} (hp : p ∈ dom (ran R)) : p ∈ candidates V wide := by
    obtain ⟨x, hx⟩ := mem_dom.mp hp
    obtain ⟨a, ha⟩ := mem_ran.mp hx
    exact (ZFSet.pair_mem_prod.mp (ZFSet.pair_mem_prod.mp (hs ha)).2).1
  have small {X} (hx : X ∈ V) (hc : IsCountableIn V X) : SmallIn V X :=
    hasInjectionIn_trans hx omega_mem aleph1In_mem hc
      (hasInjectionIn_of_subset omega_mem omega_subset_aleph1In)
  let F := ZFSet.sUnion (dom R) ∪ dom (ran R)
  have hf : F ∈ V := union_mem (sUnion_mem (dom_mem hm)) (dom_mem (ran_mem hm))
  have hsmall : SmallIn V F :=
    hasInjectionIn_union_of_card aleph1In_mem isCardinalIn_aleph1In omega_subset_aleph1In
      (sUnion_mem (dom_mem hm)) (dom_mem (ran_mem hm))
      (hasInjectionIn_sUnion_of_aleph1 (dom_mem hm) (hasInjectionIn_trans (dom_mem hm) hm
        aleph1In_mem (hasInjectionIn_domain hm) hc) fun _ h ↦
        small (trans (dom_mem hm) h) (mem_prep.mp (left h)).2.2.1)
      (hasInjectionIn_trans (dom_mem (ran_mem hm)) (ran_mem hm) aleph1In_mem
        (hasInjectionIn_domain (ran_mem hm))
        (hasInjectionIn_trans (ran_mem hm) hm aleph1In_mem (hasInjectionIn_range hm) hc))
  have hall : ∀ t ∈ F, dom t ⊆ aleph2In V ∧ IsCountableIn V (dom t) := by
    intro t h
    rcases ZFSet.mem_union.mp h with hl | hr
    · obtain ⟨a, ha, ht⟩ := ZFSet.mem_sUnion.mp hl
      have hu := (mem_prep.mp (left ha)).2.1 ht
      exact ⟨dom_sub hκ hu, ((mem_assignments hκ).mp hu).2.2.2⟩
    obtain ⟨-, hs, -, hc⟩ := (mem_cntPartialFunsIn hκ (entries_mem wide)).mp (right hr)
    exact ⟨fun _ h ↦ (ZFSet.pair_mem_prod.mp (hs (mem_dom.mp h).choose_spec)).1, hc⟩
  have hu : SmallIn V (support F) :=
    hasInjectionIn_dom_sUnion aleph1In_mem isCardinalIn_aleph1In omega_subset_aleph1In hf hsmall
      fun t h ↦ small (dom_mem (trans hf h)) (hall t h).2
  obtain ⟨i, hi, hdom⟩ := exists_bound_of_hasInjectionIn_aleph1_aleph2 (support_mem hf)
    (fun _ h ↦ by obtain ⟨t, ht, he⟩ := mem_support.mp h; exact (hall t ht).1 he) hu
  refine ⟨i, hi, fun j hj hij ↦ ⟨fun a ha ↦ ?_, fun p hp _ h ↦ ?_⟩⟩
  · exact (prep_at (left ha) (trans hκ hj)).mpr fun t ht _ h ↦
      hij (hdom (mem_support.mpr ⟨t, ZFSet.mem_union.mpr
        (.inl (ZFSet.mem_sUnion.mpr ⟨a, ha, ht⟩)), h⟩))
  exact hij (hdom (mem_support.mpr ⟨p, ZFSet.mem_union.mpr (.inr hp), h⟩))

end TopologyByExample.Forcing.CaptureWide
