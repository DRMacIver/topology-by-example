/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Signs.Germs.Rule
public import TopologyByExample.Forcing.Internal.InductiveClosure

/-!
# A single internal relation on every interval

The same set bounds the products at all cuts. Use its product with the
union of all alphabets to bound the graph codes, then take inductive
closure with arbitrary internal sets of premises. There is no bound on
the number of alternatives needed at a nonprincipal germ.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureIteration.Plan.LabelPlan

open TransitiveModel ForcingPoset CaptureEvents

variable {M : CTM.{u}} {wide : Bool} {C : Plan M.carrier wide}
  {o i j f δ Y E A B p t : ZFSet.{u}} {K : C.Iter f δ}
  (L : LabelPlan K o Y E)

/-- A set containing all graph entries at all cuts. -/
def domain (_L : LabelPlan K o Y E) := ZFSet.prod C.pairs (ZFSet.sUnion (ran Y))

theorem domain_mem : L.domain ∈ M.carrier :=
  prod_mem C.pairs_mem (sUnion_mem (ran_mem L.alphabets))

private theorem member {Y i t : ZFSet.{u}} (h : t ∈ apply Y i) : t ∈ ZFSet.sUnion (ran Y) := by
  obtain ⟨a, ha, ht⟩ := ZFSet.mem_sUnion.mp h
  exact ZFSet.mem_sUnion.mpr ⟨_, (ZFSet.mem_sep.mp ha).1, ht⟩

theorem domain_sub (I : C.Iter f i) : ZFSet.prod I.augmented.P (apply Y i) ⊆ L.domain := by
  intro z hz
  obtain ⟨p, hp, t, ht, rfl⟩ := ZFSet.mem_prod.mp hz
  exact ZFSet.pair_mem_prod.mpr ⟨I.sub_pairs hp, member ht⟩

/-- A set bounding the facts, including the two cuts and the input code. -/
def bound := ZFSet.prod (ZFSet.prod (insert δ δ)
  (ZFSet.prod (insert δ δ) (powersetIn M.carrier L.domain))) L.domain

theorem bound_mem : L.bound ∈ M.carrier :=
  prod_mem (prod_mem (insert_mem K.mem K.mem)
    (prod_mem (insert_mem K.mem K.mem) (powersetIn_mem L.domain_mem))) L.domain_mem

theorem fact_mem (I : C.Iter f i) (J : C.Iter f j) (h : i ⊆ j) (hj : j ⊆ δ)
    (ha : Code J.augmented (apply Y j) A) (hp : p ∈ I.augmented.P) (ht : t ∈ apply Y i) :
    fact i j A p t ∈ L.bound := by
  have h₁ := ZFSet.mem_insert_iff.mpr (I.ord.eq_or_mem_of_subset K.ord (fun _ x ↦ hj (h x)))
  have h₂ := ZFSet.mem_insert_iff.mpr (J.ord.eq_or_mem_of_subset K.ord hj)
  have h₃ := (mem_powersetIn L.domain_mem).mpr ⟨ha.mem, fun _ h ↦ L.domain_sub J (ha.sub h)⟩
  exact ZFSet.pair_mem_prod.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨h₁, ZFSet.pair_mem_prod.mpr ⟨h₂, h₃⟩⟩,
    L.domain_sub I (ZFSet.pair_mem_prod.mpr ⟨hp, ht⟩)⟩

/-- All derivable facts, collected once in the ground model. -/
def facts := (inductiveClosure L.bound_mem L.def_rule).choose

theorem closure : InductiveClosure M.carrier L.bound L.Rule L.facts :=
  (inductiveClosure L.bound_mem L.def_rule).choose_spec

/-- The resulting graph code for one interval and one input. -/
abbrev result (i j A : ZFSet.{u}) := L.layer L.facts i j A

theorem code (I : C.Iter f i) (J : C.Iter f j) (ha : A ∈ M.carrier) :
    Code I.augmented (apply Y i) (L.result i j A) :=
  L.layer_code L.closure.mem I J ha

end TopologyByExample.Forcing.CaptureIteration.Plan.LabelPlan
