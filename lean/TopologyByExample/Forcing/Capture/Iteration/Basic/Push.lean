/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Iteration.Basic.Splice

/-!
# A single new entry

At a successor cut the entire comparison reduces to the comparison
of the restrictions and one test under the stronger prefix.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureIteration

open TransitiveModel

namespace Plan

variable {V : Set ZFSet.{u}} [TransitiveModel V] {wide : Bool} {C : Plan V wide}
variable {i j k f g p q r e e' e'' n ξ η : ZFSet.{u}}

open CapturePatterns

/-- Adjoin a final entry. -/
def push (j p e : ZFSet.{u}) := p ∪ {ZFSet.pair j e}

private theorem pair_in_singleton {x y i a : ZFSet.{u}} :
    ZFSet.pair x y ∈ ({ZFSet.pair i a} : ZFSet.{u}) ↔ x = i ∧ y = a :=
  ZFSet.mem_singleton.trans ZFSet.pair_inj

private theorem function_singleton (j e : ZFSet.{u}) :
    IsFunction ({ZFSet.pair j e} : ZFSet.{u}) := by
  refine ⟨fun z hz ↦ ⟨j, e, ZFSet.mem_singleton.mp hz⟩, ?_⟩
  exact fun _ _ _ h h' ↦ (pair_in_singleton.mp h).2.trans (pair_in_singleton.mp h').2.symm

/-- A single coordinate with any guide value is an allowed pattern. -/
theorem single_pattern (hj : j ∈ C.κ) (hn : n ∈ C.indices) :
    ({ZFSet.pair j n} : ZFSet.{u}) ∈ patterns V C.κ C.B wide := by
  have hjm := trans C.sys.coords hj
  have hs := singleton_mem (pair_mem hjm (trans C.indices_mem hn))
  refine C.sys.mem_patterns.mpr ⟨(mem_assignments C.sys.coords).mpr
    ⟨hs, ?_, function_singleton _ _, ?_⟩, ?_⟩
  · intro z hz
    rw [ZFSet.mem_singleton.mp hz]
    exact ZFSet.pair_mem_prod.mpr ⟨hj, hn⟩
  · exact isCountableIn_of_subset (dom_mem hs) (singleton_mem hjm)
      (fun _ h ↦ ZFSet.mem_singleton.mpr (pair_in_singleton.mp (mem_dom.mp h).choose_spec).1)
      (isCountableIn_singleton hjm)
  intro t _
  refine (Set.finite_singleton j).subset ?_
  rintro k ⟨x, _, h, -, -⟩
  exact (pair_in_singleton.mp h).1

/-- A singleton graph gives a valid iteration condition. -/
theorem single_valid (hj : j ∈ C.κ) (he : e ∈ entries V wide) :
    C.Valid (insert j j) {ZFSet.pair j e} := by
  refine ⟨singleton_mem (pair_mem (trans C.sys.coords hj) (trans (entries_mem wide) he)), ?_,
    function_singleton _ _, ?_, ?_⟩
  · intro z hz
    rw [ZFSet.mem_singleton.mp hz]
    exact ZFSet.pair_mem_prod.mpr ⟨hj, he⟩
  · intro k hk
    rw [(pair_in_singleton.mp (mem_dom.mp hk).choose_spec).1]
    exact ZFSet.mem_insert _ _
  obtain ⟨n, hn, ξ, -, rfl⟩ := ZFSet.mem_prod.mp he
  have heq : guide {ZFSet.pair j (ZFSet.pair n ξ)} C.indices = {ZFSet.pair j n} := by
    ext z
    constructor
    · intro hz
      obtain ⟨k, -, m, -, rfl, η, h⟩ := ZFSet.mem_pairSep.mp hz
      obtain ⟨rfl, he⟩ := pair_in_singleton.mp h
      exact pair_in_singleton.mpr ⟨rfl, (ZFSet.pair_inj.mp he).1⟩
    intro hz
    rw [ZFSet.mem_singleton.mp hz]
    exact pair_mem_guide.mpr ⟨hn, ξ, ZFSet.mem_singleton.mpr rfl⟩
  rw [heq]
  exact single_pattern hj hn

/-- A valid prefix extended by one entry is valid. -/
theorem Valid.push (hp : C.Valid j p) (hj : j ∈ C.κ) (he : e ∈ entries V wide) :
    C.Valid (insert j j) (push j p e) := by
  refine (hp.mono (fun _ h ↦ ZFSet.mem_insert_of_mem j h)).join (single_valid hj he) ?_
  intro k a b ha hb
  have hk := hp.bound (mem_dom.mpr ⟨a, ha⟩)
  exact (ZFSet.mem_irrefl _ ((pair_in_singleton.mp hb).1 ▸ hk : j ∈ j)).elim

/-- Restricting after a one-entry extension recovers the prefix. -/
theorem push_cut (hp : C.Valid j p) : restrict (push j p e) j = p := by
  ext z
  constructor
  · intro h
    obtain ⟨h, k, hk, a, rfl⟩ := mem_restrict.mp h
    exact (ZFSet.mem_union.mp h).resolve_right fun h ↦
      ZFSet.mem_irrefl j ((pair_in_singleton.mp h).1 ▸ hk)
  intro h
  obtain ⟨k, a, rfl⟩ := hp.fn.1 z h
  exact pair_mem_restrict.mpr ⟨ZFSet.mem_union.mpr (.inl h), hp.bound (mem_dom.mpr ⟨_, h⟩)⟩

/-- The final entry belongs to the graph. -/
theorem push_pair : ZFSet.pair j e ∈ push j p e :=
  ZFSet.mem_union.mpr (.inr (ZFSet.mem_singleton.mpr rfl))

/-- The final coordinate belongs to the support. -/
theorem push_dom : j ∈ dom (push j p e) := mem_dom.mpr ⟨_, push_pair⟩

/-- The final value is the specified entry. -/
theorem push_apply (hp : C.Valid j p) (hj : j ∈ C.κ) (he : e ∈ entries V wide) :
    apply (push j p e) j = e := apply_eq_of_mem (hp.push hj he).fn push_pair

/-- The guide value at the final coordinate. -/
theorem push_guide {A : ZFSet.{u}} (hn : n ∈ A) :
    ZFSet.pair j n ∈ guide (push j p (ZFSet.pair n ξ)) A :=
  pair_mem_guide.mpr ⟨hn, ξ, push_pair⟩

end Plan

end TopologyByExample.Forcing.CaptureIteration
