/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.TraceAut.Bounds

/-!
# The partial isomorphism before a step

Taking the increasing union of the earlier graphs preserves the algebraic
operations and the order equivalences. The recorded bounds control both
projections of the union.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.TraceAut

open TransitiveModel

variable {V : Set ZFSet.{u}} [TransitiveModel V]
variable {T H F f α β δ i j : ZFSet.{u}} {full : Prop}
variable {J : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop}

local notation "κ" => aleph2In V

theorem Within.sub {A B : ZFSet.{u}} (h : Within A B) (hs : F ⊆ B) : Within A F := by
  constructor
  · intro x hx
    obtain ⟨y, he⟩ := mem_dom.mp hx
    exact h.1 (mem_dom.mpr ⟨y, hs he⟩)
  intro y hy
  obtain ⟨x, he⟩ := mem_ran.mp hy
  exact h.2 (mem_ran.mpr ⟨x, hs he⟩)

theorem Run.prior_empty (h : Run V T H full J ∅ f) : prior H f = H := by
  ext p
  refine ⟨fun hp ↦ ?_, fun hp ↦ ZFSet.mem_union.mpr (.inl hp)⟩
  rcases h.mem_prior hp with hp | ⟨i, hi, -⟩
  · exact hp
  exact (ZFSet.notMem_empty _ hi).elim

theorem Run.contains (h : Run V T H full J δ f) (hne : δ ≠ ∅)
    {p : ZFSet.{u}} (hp : p ∈ prior H f) : ∃ i ∈ δ, ∃ α F, Entry f i α F ∧ p ∈ F := by
  rcases h.mem_prior hp with hp | hp
  · obtain ⟨i, hi⟩ := (ZFSet.eq_empty_or_nonempty δ).resolve_left hne
    obtain ⟨α, F, he⟩ := h.entry hi
    exact ⟨_, hi, α, F, he, h.initial he hp⟩
  exact hp

theorem Run.pair (h : Run V T H full J δ f) (ho : δ.IsOrdinal) (hne : δ ≠ ∅)
    {p q : ZFSet.{u}} (hp : p ∈ prior H f) (hq : q ∈ prior H f) :
    ∃ F, Iso V F ∧ F ⊆ prior H f ∧ p ∈ F ∧ q ∈ F := by
  obtain ⟨i, hi, α, A, ha, hp⟩ := h.contains hne hp
  obtain ⟨j, hj, β, B, hb, hq⟩ := h.contains hne hq
  rcases (ho.mem hi).mem_trichotomous (ho.mem hj) with hij | rfl | hji
  · exact ⟨_, (h.read hb).2.1.ready.1, hb.sub_prior, (h.inc ha hb hij).2 hp, hq⟩
  · obtain rfl := (h.unique ha hb).2
    exact ⟨_, (h.read ha).2.1.ready.1, ha.sub_prior, hp, hq⟩
  exact ⟨_, (h.read ha).2.1.ready.1, ha.sub_prior, hp, (h.inc hb ha hji).2 hq⟩

theorem Run.iso (h : Run V T H full J δ f) (ho : δ.IsOrdinal) (hh : Iso V H) :
    Iso V (prior H f) := by
  by_cases hne : δ = ∅
  · subst δ
    rwa [h.prior_empty]
  refine ⟨fun p hp ↦ ?_, ZFSet.mem_union.mpr (.inl hh.zero), fun {a b} hp ↦ ?_,
    fun {a b c d} hp hq ↦ ?_, fun {a b c d} hp hq ↦ ?_⟩
  · obtain ⟨_, hi, -, hp, -⟩ := h.pair ho hne hp hp
    exact hi.sub hp
  · obtain ⟨_, hi, hs, hp, -⟩ := h.pair ho hne hp hp
    exact hs (hi.compl hp)
  · obtain ⟨_, hi, hs, hp, hq⟩ := h.pair ho hne hp hq
    exact hs (hi.join hp hq)
  obtain ⟨_, hi, -, hp, hq⟩ := h.pair ho hne hp hq
  exact hi.iff hp hq

theorem Run.within (h : Run V T H full J δ f) (ht : Filtration V T)
    (hne : δ ≠ ∅) (hβ : β ∈ κ) (hs : bounds f ⊆ β) : Within (apply T β) (prior H f) := by
  constructor
  · intro x hx
    obtain ⟨y, hy⟩ := mem_dom.mp hx
    obtain ⟨_, -, α, _, he, hp⟩ := h.contains hne hy
    obtain ⟨ha, -, hd, -⟩ := h.read he
    exact ht.mono α ha β hβ (hs he.in_bounds) (hd.1 (mem_dom.mpr ⟨_, hp⟩))
  intro y hy
  obtain ⟨x, hx⟩ := mem_ran.mp hy
  obtain ⟨_, -, α, _, he, hp⟩ := h.contains hne hx
  obtain ⟨ha, -, hd, -⟩ := h.read he
  exact ht.mono α ha β hβ (hs he.in_bounds) (hd.2 (mem_ran.mpr ⟨_, hp⟩))

/-- The graph in the record at index `i`. -/
def part (f i : ZFSet.{u}) := ZFSet.sUnion (ran {apply f i})

theorem Run.part_eq (h : Run V T H full J δ f) (he : Entry f i α F) :
    part f i = F := by
  unfold part
  rw [apply_eq_of_mem (isFunction_of_isFunc h.func) he]
  ext p
  simp only [ZFSet.mem_sUnion, mem_ran, ZFSet.mem_singleton, ZFSet.pair_inj]
  exact ⟨fun ⟨_, ⟨_, _, rfl⟩, hp⟩ ↦ hp, fun hp ↦ ⟨_, ⟨_, rfl, rfl⟩, hp⟩⟩

theorem Run.part_sub (h : Run V T H full J δ f) (hi : i ∈ δ) :
    part f i ⊆ prior H f := by
  obtain ⟨α, F, he⟩ := h.entry hi
  rw [h.part_eq he]
  exact he.sub_prior

end TopologyByExample.Forcing.TraceAut
