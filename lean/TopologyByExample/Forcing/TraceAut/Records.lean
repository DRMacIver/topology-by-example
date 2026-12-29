/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.TraceAut.Definable
public import TopologyByExample.Forcing.Model.ChoiceRecursion

/-!
# Records in the back and forth construction

Each new graph extends the union of the old ones, and its bound is above
all earlier bounds. A separate requirement specifies the job at that step.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.TraceAut

open TransitiveModel

/-- Possible records, each an ordinal bound paired with a relation. -/
def records (V : Set ZFSet.{u}) [TransitiveModel V] :=
  ZFSet.prod (aleph2In V) (powersetIn V (ZFSet.prod (subsets V) (subsets V)))

/-- Values of the ordinal bounds in a sequence of records. -/
def bounds (f : ZFSet.{u}) := dom (ran f)

/-- The starting graph together with all the recorded graphs. -/
def prior (H f : ZFSet.{u}) := H ∪ ZFSet.sUnion (ran (ran f))

/-- A record at a given index. -/
def Entry (f i α F : ZFSet.{u}) : Prop := ZFSet.pair i (ZFSet.pair α F) ∈ f

/-- With `full` set, each recorded graph must cover its whole level. -/
def Step (V : Set ZFSet.{u}) [TransitiveModel V] (T H : ZFSet.{u}) (full : Prop)
    (J : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop) (i f u : ZFSet.{u}) : Prop :=
  ∃ α ∈ aleph2In V, ∃ F ∈ V, u = ZFSet.pair α F ∧ State V T F ∧ Within (apply T α) F ∧
    (full → dom F = apply T α ∧ ran F = apply T α) ∧
    i ∈ α ∧ bounds f ⊆ α ∧ prior H f ⊆ F ∧ J i f F

/-- A sequence of records obeying the extension rule. -/
structure Run (V : Set ZFSet.{u}) [TransitiveModel V] (T H : ZFSet.{u}) (full : Prop)
    (J : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop) (δ f : ZFSet.{u}) : Prop where
  mem : f ∈ V
  func : ZFSet.IsFunc δ (records V) f
  steps : ∀ i ∈ δ, Step V T H full J i (restrict f i) (apply f i)

variable {V : Set ZFSet.{u}} [TransitiveModel V]
local notation "κ" => aleph2In V
variable {T H F G f α β δ i j : ZFSet.{u}} {full : Prop}
variable {J : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop}

theorem records_mem : records V ∈ V :=
  prod_mem aleph2In_mem (powersetIn_mem (prod_mem subsets_mem subsets_mem))

theorem State.record (h : State V T F) (hα : α ∈ κ) : ZFSet.pair α F ∈ records V :=
  ZFSet.pair_mem_prod.mpr ⟨hα, (mem_powersetIn (prod_mem subsets_mem subsets_mem)).mpr
    ⟨h.mem, h.ready.1.sub⟩⟩

theorem prior_mem (hh : H ∈ V) (hf : f ∈ V) : prior H f ∈ V :=
  union_mem hh (sUnion_mem (ran_mem (ran_mem hf)))

theorem definable_step (hT : T ∈ V) (hh : H ∈ V) (full : Prop) (hj : Definable3 V J) :
    Definable3 V (Step V T H full J) := by
  have hk := aleph2In_mem (M := V)
  unfold Step bounds prior
  zfdef [definable_state hT, definable_within, hj]

theorem Entry.in_bounds (h : Entry f i α F) : α ∈ bounds f :=
  mem_dom.mpr ⟨_, mem_ran.mpr ⟨_, h⟩⟩

theorem Entry.sub_prior (h : Entry f i α F) : F ⊆ prior H f := fun _ hp ↦
  ZFSet.mem_union.mpr (.inr (ZFSet.mem_sUnion.mpr ⟨_,
    mem_ran.mpr ⟨_, mem_ran.mpr ⟨_, h⟩⟩, hp⟩))

theorem Entry.restrict (h : Entry f i α F) (hi : i ∈ j) : Entry (restrict f j) i α F :=
  pair_mem_restrict.mpr ⟨h, hi⟩

theorem Run.index (h : Run V T H full J δ f) (hi : Entry f i α F) : i ∈ δ :=
  (ZFSet.pair_mem_prod.mp (h.func.1 hi)).1

theorem Run.entry (h : Run V T H full J δ f) (hi : i ∈ δ) :
    ∃ α F, Entry f i α F := by
  obtain ⟨α, -, F, -, he, -⟩ := h.steps _ hi
  exact ⟨α, F, (pair_mem_iff_apply_eq h.func hi).mpr he⟩

theorem Run.read (h : Run V T H full J δ f) (hi : Entry f i α F) :
    α ∈ κ ∧ State V T F ∧ Within (apply T α) F ∧
    (full → dom F = apply T α ∧ ran F = apply T α) ∧ i ∈ α ∧
    bounds (restrict f i) ⊆ α ∧ prior H (restrict f i) ⊆ F ∧ J i (restrict f i) F := by
  obtain ⟨β, hβ, G, -, he, hr⟩ := h.steps _ (h.index hi)
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp
    ((apply_eq_of_mem (isFunction_of_isFunc h.func) hi).symm.trans he)
  exact ⟨hβ, hr⟩

theorem Run.initial (h : Run V T H full J δ f) (hi : Entry f i α F) : H ⊆ F :=
  fun _ he ↦ (h.read hi).2.2.2.2.2.2.1 (ZFSet.mem_union.mpr (.inl he))

theorem Run.inc (h : Run V T H full J δ f) (hi : Entry f i α F) (hj : Entry f j β G)
    (hij : i ∈ j) : α ∈ β ∧ F ⊆ G := by
  obtain ⟨-, -, -, -, -, hb, hf, -⟩ := h.read hj
  exact ⟨hb (hi.restrict hij).in_bounds, fun _ he ↦ hf ((hi.restrict hij).sub_prior he)⟩

theorem Run.unique (h : Run V T H full J δ f) (hi : Entry f i α F) (hj : Entry f i β G) :
    α = β ∧ F = G := ZFSet.pair_inj.mp ((isFunction_of_isFunc h.func).2 _ _ _ hi hj)

theorem Run.mem_prior (h : Run V T H full J δ f) {p : ZFSet.{u}} (hp : p ∈ prior H f) :
    p ∈ H ∨ ∃ i ∈ δ, ∃ α F, Entry f i α F ∧ p ∈ F := by
  rcases ZFSet.mem_union.mp hp with hp | hp
  · exact .inl hp
  obtain ⟨F, hf, hp⟩ := ZFSet.mem_sUnion.mp hp
  obtain ⟨α, hα⟩ := mem_ran.mp hf
  obtain ⟨i, hi⟩ := mem_ran.mp hα
  exact .inr ⟨i, h.index hi, α, F, hi, hp⟩

end TopologyByExample.Forcing.TraceAut
