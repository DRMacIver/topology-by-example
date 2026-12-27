/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CohenSymmetry.Coding
public import TopologyByExample.Forcing.CohenSymmetry.Statement
public import TopologyByExample.Forcing.Model.FunctionValues

/-!
# Coding functions and linear orders

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing.CohenSymmetry

open TransitiveModel

namespace Coding

variable {α β : Type} {a b O : ZFSet.{0}} (e : Coding α a) (d : Coding β b)

/-- Encode a function by its graph on codes. -/
def relation (f : α → β) : ZFSet.{0} := ZFSet.range fun x ↦ ZFSet.pair (e.enc x) (d.enc (f x))

theorem mem_relation {f : α → β} {x : α} {z : ZFSet.{0}} :
    ZFSet.pair (e.enc x) z ∈ e.relation d f ↔ d.enc (f x) = z := by
  constructor
  · intro h
    obtain ⟨y, he⟩ := ZFSet.mem_range.mp h
    obtain ⟨rfl, h'⟩ := And.intro (e.inj (ZFSet.pair_inj.mp he).1) (ZFSet.pair_inj.mp he).2
    exact h'
  rintro rfl
  exact ZFSet.mem_range.mpr ⟨x, rfl⟩

theorem relation_func (f : α → β) : ZFSet.IsFunc a b (e.relation d f) := by
  constructor
  · intro z hz
    obtain ⟨x, rfl⟩ := ZFSet.mem_range.mp hz
    exact ZFSet.pair_mem_prod.mpr ⟨e.mem x, d.mem _⟩
  intro z hz
  obtain ⟨x, rfl⟩ := e.onto _ hz
  exact ⟨_, (e.mem_relation d).mpr rfl, fun y h ↦ ((e.mem_relation d).mp h).symm⟩

theorem read_func {g : ZFSet.{0}} (hg : ZFSet.IsFunc a b g) :
    ∃ f : α → β, ∀ x, ZFSet.pair (e.enc x) (d.enc (f x)) ∈ g := by
  choose f hf using fun x ↦ d.onto _ (apply_mem_codomain hg (e.mem x))
  exact ⟨f, fun x ↦ by rw [hf x]; exact pair_apply_mem_of_isFunc hg (e.mem x)⟩

include e d in
/-- Coded injections are equivalent to ordinary embeddings. -/
theorem injection_iff : HasInjectionIn Set.univ a b ↔ Nonempty (α ↪ β) := by
  constructor
  · rintro ⟨g, _, hg, hi⟩
    obtain ⟨f, hf⟩ := e.read_func d hg
    refine ⟨⟨f, fun x y h ↦ e.inj (hi _ (e.mem x) _ (e.mem y) _ (d.mem (f x)) (hf x) ?_)⟩⟩
    rw [h]
    exact hf y
  rintro ⟨f⟩
  refine ⟨_, Set.mem_univ _, e.relation_func d f, fun z hz w hw t _ hzt hwt ↦ ?_⟩
  obtain ⟨x, rfl⟩ := e.onto _ hz
  obtain ⟨y, rfl⟩ := e.onto _ hw
  have h := ((e.mem_relation d).mp hzt).trans ((e.mem_relation d).mp hwt).symm
  exact congrArg e.enc (f.injective (d.inj h))

/-- Pull an internal linear order back to a type. -/
abbrev readOrder (h : OrderOn a O) : LinearOrder α where
  le x y := ZFSet.pair (e.enc x) (e.enc y) ∈ O
  le_refl x := (h.1 _ (e.mem x) _ (e.mem x)).elim id id
  le_antisymm x y hxy hyx := e.inj (h.2.1 _ (e.mem x) _ (e.mem y) hxy hyx)
  le_trans x y z := h.2.2 _ (e.mem x) _ (e.mem y) _ (e.mem z)
  le_total x y := h.1 _ (e.mem x) _ (e.mem y)
  toDecidableLE := Classical.decRel _

variable [LinearOrder α]

/-- Encode a linear order. -/
def order : ZFSet.{0} :=
  ZFSet.range fun p : {p : α × α // p.1 ≤ p.2} ↦ ZFSet.pair (e.enc p.val.1) (e.enc p.val.2)

theorem mem_order (x y : α) : ZFSet.pair (e.enc x) (e.enc y) ∈ e.order ↔ x ≤ y := by
  constructor
  · intro h
    obtain ⟨⟨⟨i, j⟩, hij⟩, he⟩ := ZFSet.mem_range.mp h
    obtain rfl := e.inj (ZFSet.pair_inj.mp he).1
    obtain rfl := e.inj (ZFSet.pair_inj.mp he).2
    exact hij
  exact fun h ↦ ZFSet.mem_range.mpr ⟨⟨(x, y), h⟩, rfl⟩

theorem orderOn_order : OrderOn a e.order := by
  refine ⟨fun i hi j hj ↦ ?_, fun i hi j hj ↦ ?_, fun i hi j hj k hk ↦ ?_⟩
  · obtain ⟨x, rfl⟩ := e.onto _ hi
    obtain ⟨y, rfl⟩ := e.onto _ hj
    rw [e.mem_order, e.mem_order]
    exact le_total x y
  · obtain ⟨x, rfl⟩ := e.onto _ hi
    obtain ⟨y, rfl⟩ := e.onto _ hj
    rw [e.mem_order, e.mem_order]
    exact fun h h' ↦ congrArg e.enc (le_antisymm h h')
  obtain ⟨x, rfl⟩ := e.onto _ hi
  obtain ⟨y, rfl⟩ := e.onto _ hj
  obtain ⟨z, rfl⟩ := e.onto _ hk
  rw [e.mem_order, e.mem_order, e.mem_order]
  exact le_trans

end Coding
end TopologyByExample.Forcing.CohenSymmetry
