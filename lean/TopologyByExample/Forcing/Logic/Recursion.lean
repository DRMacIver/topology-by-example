/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Logic.Reachability

/-!
# Recursion into a fixed set

All values are bounded by X. Definability of the transition, together
with uniqueness, suffices to obtain an internal graph of the recursion.
Its domain can be a nonstandard natural number system.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.MembershipModel

open ZFFormula

variable {M : MembershipModel.{u}}


variable [M.Has .extensionality] [M.Has .pairing] [M.Has .union] [M.Has .powerset]
  [M.Has .separation]

variable {w X a t : M.Domain}

namespace Iteration

theorem graph (hw : M.Naturals w) (ha : a ∈ X)
    (ht : ∀ i ∈ w, ∀ x ∈ X, ∃ y ∈ X, M.Triple t i x y)
    (hu : ∀ i ∈ w, ∀ x ∈ X, ∀ y ∈ X, ∀ z ∈ X, M.Triple t i x y → M.Triple t i x z → y = z) :
    ∃ f, M.Maps w X f ∧ ∀ i ∈ w, ∀ x ∈ X, M.Edge f i x ↔ Reach M w X a t i x := by
  have hd : M.RelDef (Reach M w X a t) := by set_definable
  have total : ∀ i ∈ w, ∃ x ∈ X, Reach M w X a t i x := by
    refine hw.induction (P := fun i => ∃ x ∈ X, Reach M w X a t i x)
      (by set_definable) ?_ ?_
    · exact fun _ hz => ⟨a, ha, initial (hw.toInductive.mem_zero hz) hz⟩
    · rintro i hi ⟨x, hx, hr⟩ j hs
      obtain ⟨y, hy, he⟩ := ht i hi x hx
      exact ⟨y, hy, hr.step hi (hw.toInductive.mem_next hi hs) hs hx hy he⟩
  have unique : ∀ i ∈ w, ∀ x ∈ X, ∀ y ∈ X,
      Reach M w X a t i x → Reach M w X a t i y → x = y := by
    refine hw.induction (P := fun i => ∀ x ∈ X, ∀ y ∈ X,
      Reach M w X a t i x → Reach M w X a t i y → x = y) (by set_definable) ?_ ?_
    · exact fun _ hz _ _ _ _ hx hy => (hx.at_zero ha hz).trans (hy.at_zero ha hz).symm
    · intro i hi ih j hs y hy z hz hr hs'
      obtain ⟨p, hp, hpr, hpy⟩ := hr.at_next hw ha hs
      obtain ⟨q, hq, hqr, hqz⟩ := hs'.at_next hw ha hs
      obtain rfl := ih p hp q hq hpr hqr
      exact hu i hi p hp y hy z hz hpy hqz
  obtain ⟨f, hf, he⟩ := hd.maps w X total unique
  exact ⟨f, hf, fun i hi x hx =>
    (he i x).trans ⟨fun h => h.2.2, fun h => ⟨hi, hx, h⟩⟩⟩

/-- The recursion equations for a graph with initial state a and transition R. -/
def Solves (M : MembershipModel.{u}) (w X a f : M.Domain)
    (R : M.Domain → M.Domain → M.Domain → Prop) : Prop :=
  M.Maps w X f ∧ (∀ i, M.IsZero i → M.Edge f i a) ∧
    ∀ i ∈ w, ∀ j, M.Next i j → ∀ x y, M.Edge f i x → M.Edge f j y → R i x y

omit [M.Has .union] [M.Has .powerset] in
theorem Solves.unique {f g : M.Domain} {R : M.Domain → M.Domain → M.Domain → Prop}
    (h : Solves M w X a f R) (k : Solves M w X a g R) (hw : M.Naturals w)
    (hu : ∀ i ∈ w, ∀ x ∈ X, ∀ y ∈ X, ∀ z ∈ X, R i x y → R i x z → y = z) : f = g := by
  refine h.1.ext k.1 ?_
  refine hw.induction (P := fun i => ∀ y, M.Edge f i y → M.Edge g i y)
    (by set_definable) ?_ ?_
  · intro i hz y hy
    exact h.1.unique (h.2.1 i hz) hy ▸ k.2.1 i hz
  · intro i hi ih j hs y hy
    obtain ⟨x, hx, he⟩ := h.1.total hi
    obtain ⟨z, hz, ht⟩ := k.1.total (hw.toInductive.mem_next hi hs)
    have e := hu i hi x hx y (h.1.target hy) z hz
      (h.2.2 i hi j hs x y he hy) (k.2.2 i hi j hs x z (ih x he) ht)
    exact e.symm ▸ ht

end Iteration

open Iteration

theorem Naturals.recursion (hw : M.Naturals w) (ha : a ∈ X)
    (R : M.Domain → M.Domain → M.Domain → Prop)
    (ht : ∀ i ∈ w, ∀ x ∈ X, ∃ y ∈ X, R i x y)
    (hu : ∀ i ∈ w, ∀ x ∈ X, ∀ y ∈ X, ∀ z ∈ X, R i x y → R i x z → y = z)
    (hd : M.TernaryDef R := by unfold TernaryDef; set_definable) :
    ∃ f, Solves M w X a f R := by
  obtain ⟨t, et⟩ := hd.code w X X
  have tp (i) (hi : i ∈ w) (x) (hx : x ∈ X) : ∃ y ∈ X, M.Triple t i x y := by
    obtain ⟨y, hy, hr⟩ := ht i hi x hx
    exact ⟨y, hy, (et i hi x hx y hy).mpr hr⟩
  obtain ⟨f, hf, e⟩ := Iteration.graph hw ha tp
    fun i hi x hx y hy z hz h₁ h₂ => hu i hi x hx y hy z hz
      ((et i hi x hx y hy).mp h₁) ((et i hi x hx z hz).mp h₂)
  refine ⟨f, hf, ?_, ?_⟩
  · intro i hz
    have hi := hw.toInductive.mem_zero hz
    exact (e i hi a ha).mpr (initial hi hz)
  · intro i hi j hs x y hx hy
    have hj := hw.toInductive.mem_next hi hs
    have hr := (e j hj y (hf.target hy)).mp hy
    obtain ⟨z, hz, hzr, hzy⟩ := hr.at_next hw ha hs
    have he := hf.unique ((e i hi z hz).mpr hzr) hx
    exact he ▸ (et i hi z hz y (hf.target hy)).mp hzy

end TopologyByExample.Forcing.MembershipModel
