/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.T5RadialModel.Scott

/-!
# Bounding the possible inputs of a stage

Given a list of earlier bounds on names, each condition is a subset of
the product of the index set with the union of these bounds. Consequently
the requests for the next iterand, consisting of a stage, carrier and
order, range over a set.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.StageChoice

open TransitiveModel

variable {V : Set ZFSet.{u}} [TransitiveModel V] {κ α P L r : ZFSet.{u}}

/-- Encode the inputs of a stage as a single argument. -/
def request (α P L : ZFSet.{u}) := ZFSet.pair α (ZFSet.pair P L)

/-- Possible conditions use entries drawn from the earlier bounds. -/
def Allowed (V : Set ZFSet.{u}) (κ r P : ZFSet.{u}) : Prop :=
  ∀ p ∈ P, ∀ z ∈ p, ∃ i ∈ κ, ∃ t ∈ V, z = ZFSet.pair i t ∧
    ∃ j ∈ V, ∃ U ∈ V, ZFSet.pair j U ∈ r ∧ t ∈ U

/-- A request consistent with the given bounds. -/
def Possible (V : Set ZFSet.{u}) (κ r x : ZFSet.{u}) : Prop :=
  ∃ α ∈ κ, ∃ P ∈ V, ∃ L ∈ V, x = request α P L ∧ Allowed V κ r P ∧
    ∀ z ∈ L, ∃ p ∈ P, ∃ q ∈ P, z = ZFSet.pair p q

/-- The range of possible requests for any given list of bounds. -/
def inputs (V : Set ZFSet.{u}) [TransitiveModel V] (κ r : ZFSet.{u}) :=
  let C := powersetIn V (ZFSet.prod κ (ZFSet.sUnion (ran r)))
  ZFSet.sep (Possible V κ r)
    (ZFSet.prod κ (ZFSet.prod (powersetIn V C) (powersetIn V (ZFSet.prod C C))))

private theorem def_possible (hk : κ ∈ V) : Definable2 V (Possible V κ) := by
  unfold Possible request Allowed
  zfdef

/-- All possible requests form a ground set. -/
theorem inputs_mem (hk : κ ∈ V) (hr : r ∈ V) : inputs V κ r ∈ V := by
  have hc := powersetIn_mem (prod_mem hk (sUnion_mem (ran_mem hr)))
  exact sep_mem_of_definable (by zfdef [def_possible hk])
    (prod_mem hk (prod_mem (powersetIn_mem hc) (powersetIn_mem (prod_mem hc hc))))

/-- The product bound includes every candidate. -/
theorem mem_inputs (hk : κ ∈ V) (hr : r ∈ V) {x : ZFSet.{u}} :
    x ∈ inputs V κ r ↔ Possible V κ r x := by
  refine ⟨fun h ↦ (ZFSet.mem_sep.mp h).2, fun h ↦ ZFSet.mem_sep.mpr ⟨?_, h⟩⟩
  obtain ⟨α, ha, P, hp, L, hl, rfl, hs, ho⟩ := h
  have hc := prod_mem hk (sUnion_mem (ran_mem hr))
  have hsub : P ⊆ powersetIn V (ZFSet.prod κ (ZFSet.sUnion (ran r))) := by
    intro p h
    refine (mem_powersetIn hc).mpr ⟨trans hp h, fun z hz ↦ ?_⟩
    obtain ⟨i, hi, t, -, rfl, j, -, U, -, hj, ht⟩ := hs p h z hz
    exact ZFSet.pair_mem_prod.mpr ⟨hi, ZFSet.mem_sUnion.mpr ⟨U, mem_ran.mpr ⟨j, hj⟩, ht⟩⟩
  have hC := powersetIn_mem hc
  refine ZFSet.pair_mem_prod.mpr ⟨ha, ZFSet.pair_mem_prod.mpr
    ⟨(mem_powersetIn hC).mpr ⟨hp, hsub⟩, (mem_powersetIn (prod_mem hC hC)).mpr ⟨hl, ?_⟩⟩⟩
  intro z hz
  obtain ⟨p, hp, q, hq, rfl⟩ := ho z hz
  exact ZFSet.pair_mem_prod.mpr ⟨hsub hp, hsub hq⟩

/-- The input bound is uniformly definable in the list of earlier bounds. -/
theorem def_inputs (hk : κ ∈ V) : Definable2 V fun r y ↦ y = inputs V κ r := by
  have hd : Definable2 V fun r y ↦ ∀ x ∈ V, x ∈ y ↔ Possible V κ r x := by
    zfdef [def_possible hk]
  refine hd.of_iff fun ρ hρ ↦ ⟨fun h ↦ ZFSet.ext fun x ↦ ?_, ?_⟩
  · by_cases hx : x ∈ V
    · exact (h x hx).trans (mem_inputs hk (hρ 0)).symm
    exact ⟨fun h ↦ (hx (trans (hρ 1) h)).elim, fun h ↦ (hx (trans (inputs_mem hk (hρ 0)) h)).elim⟩
  intro h x _
  change ρ 1 = inputs V κ (ρ 0) at h
  rw [h]
  exact mem_inputs hk (hρ 0)

variable {R : ZFSet.{u} → ZFSet.{u} → Prop}

/-- One operation in the recursion bounding all choices of names. -/
def grow (κ : ZFSet.{u}) (hR : Definable2 V R) (_ r : ZFSet.{u}) : ZFSet.{u} :=
  tc (pool hR (inputs V κ r))

/-- The transitive bound belongs to the model. -/
theorem grow_mem (hk : κ ∈ V) (hR : Definable2 V R) :
    ∀ x ∈ V, ∀ r ∈ V, grow κ hR x r ∈ V :=
  fun _ _ _ hr ↦ tc_mem (pool_mem hR (inputs_mem hk hr))

/-- The bound operation is definable in the ground model. -/
theorem def_grow (hk : κ ∈ V) (hR : Definable2 V R) :
    Definable3 V (fun x r y ↦ y = grow κ hR x r) := by
  have hd : Definable3 V fun _ r y ↦ ∃ D ∈ V, ∃ U ∈ V,
      D = inputs V κ r ∧ U = pool hR D ∧ y = tc U := by
    zfdef [def_inputs hk, definable_pool hR, definable2_tc (M := V)]
  refine hd.of_iff fun ρ hρ ↦ ⟨?_, fun h ↦ ?_⟩
  · rintro ⟨_, _, _, _, rfl, rfl, he⟩
    exact he
  have hd' := inputs_mem hk (hρ 1)
  exact ⟨_, hd', _, pool_mem hR hd', rfl, rfl, h⟩

end TopologyByExample.Forcing.StageChoice
