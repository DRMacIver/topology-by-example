/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Model.Functions
public import TopologyByExample.Forcing.Poset.Generic

/-!
# The atomic selector

The elements of a ground set are pairwise incompatible atoms.
Adding the set itself as weakest condition also covers the empty case.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing

universe u

open TransitiveModel

namespace Lottery

variable {M : Set ZFSet.{u}} [TransitiveModel M] {X x y z : ZFSet.{u}} (hX : X ∈ M)

/-- Equality below the adjoined weakest condition. -/
def order (X : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.pairSep (fun x y => x = y ∨ y = X) (insert X X) (insert X X)

theorem mem_order : ZFSet.pair x y ∈ order X ↔
    x ∈ insert X X ∧ y ∈ insert X X ∧ (x = y ∨ y = X) := by
  constructor
  · intro h
    obtain ⟨_, hx, _, hy, he, hl⟩ := ZFSet.mem_pairSep.mp h
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    exact ⟨hx, hy, hl⟩
  · rintro ⟨hx, hy, hl⟩
    exact ZFSet.mem_pairSep.mpr ⟨_, hx, _, hy, rfl, hl⟩

/-- Force the choice of one ground element. -/
def selector : ForcingPoset M where
  P := insert X X
  le := order X
  one := X
  P_mem := insert_mem hX hX
  le_mem := by
    apply pairSep_mem _ (insert_mem hX hX) (insert_mem hX hX)
    exact (DefinablePred.eq nonempty 0 1).or (DefinablePred.eq_const hX 1)
  one_mem := hX
  one_mem_P := ZFSet.mem_insert _ _
  le_subset := by
    intro p hp
    obtain ⟨_, hx, _, hy, rfl, _⟩ := ZFSet.mem_pairSep.mp hp
    exact ZFSet.pair_mem_prod.mpr ⟨hx, hy⟩
  le_refl x hx := mem_order.mpr ⟨hx, hx, .inl rfl⟩
  le_trans := by
    intro x y z h k
    obtain ⟨hx, -, hxy⟩ := mem_order.mp h
    obtain ⟨-, hz, rfl | hz'⟩ := mem_order.mp k
    · exact mem_order.mpr ⟨hx, hz, hxy⟩
    · exact mem_order.mpr ⟨hx, hz, .inr hz'⟩
  le_one x hx := mem_order.mpr ⟨hx, ZFSet.mem_insert _ _, .inr rfl⟩

theorem unique {G} (hg : IsGeneric (selector hX) G) (hx : x ∈ X) (hy : y ∈ X)
    (ha : x ∈ G) (hb : y ∈ G) : x = y := by
  obtain ⟨q, _, hqx, hqy⟩ := hg.directed ha hb
  have eq {a} (h : a ∈ X) (k : (selector hX).Le q a) : q = a :=
    (mem_order.mp k).2.2.resolve_right fun he => ZFSet.mem_irrefl X (he ▸ h)
  exact (eq hx hqx).symm.trans (eq hy hqy)

end Lottery

end TopologyByExample.Forcing
