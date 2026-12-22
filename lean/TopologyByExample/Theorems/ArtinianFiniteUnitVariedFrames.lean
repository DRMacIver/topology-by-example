/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ArtinianFiniteUnitVaried

/-!
# Reserving an isolated point for an infinite fibre

A rigid quotient with three isolated and three closed points in the
specified positions allows one isolated point to be reserved and
another to test local injective path connectedness.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Topology TopologicalSpace
open Cardinal hiding univ

namespace TopologyByExample.MarkedFibres.Frame

universe u

variable {X : Type u} [TopologicalSpace X] {A B H D C : Prop} (f : Frame X C)

/-- The first marking always leaves a separate isolated site free. -/
theorem sites [RigidSpace X] (h : Choices A B H D True C) :
    Sites (f.keep A B H D True) (fun x ↦ x = f.u) A B H D C True := by
  refine ⟨⟨f.u, rfl, fun k ↦ f.distinct_open.1 (((f.open_mark h f.opened.2.1).mp k).2 trivial)⟩,
    ⟨f.a, f.opened.1, f.separate _ f.opened.1, f.distinct_open.1.symm, (f.mark_a h).mpr⟩,
    ⟨f.r, f.b, f.c, f.above.1, f.above.2, f.closed.1, f.closed.2.1, f.distinct_closed.1,
      fun k ↦ f.separate _ f.opened.2.1 (k ▸ f.closed.1), (f.mark_b h).mpr⟩,
    fun _ hx k ↦ ((f.open_mark h hx).mp k).1, ?_, ?_, ?_, ?_, fun _ ↦
      ⟨inferInstance, f.marked h⟩, fun k ↦ (k trivial).elim⟩
  · intro _ hx hm
    have h₁ := (f.closed_mark h hx).mp hm
    have h₂ := h.few
    have h₃ := h.all
    grind
  · constructor
    · intro hh
      by_contra hn
      exact f.distinct_closed.1 (hh _ _ _ f.above.2 f.above.1 f.closed.2.1
        ((f.closed_mark h f.closed.2.1).mpr (Or.inr (Or.inr (Or.inl ⟨hn, rfl⟩))))
        f.closed.1 ((f.mark_b h).mpr (h.few hn)))
    intro hh _ y z _ _ hy my hz mz
    have aux (x : X) (hx : IsClosed ({x} : Set X)) (he : f.keep A B H D True x) : x = f.b := by
      have h₁ := (f.closed_mark h hx).mp he
      have h₂ := h.all
      grind
    exact (aux y hy my).trans (aux z hz mz).symm
  · exact ⟨fun k ↦ (f.mark_t h).mp (k f.t f.closed.2.2),
      fun k _ hx ↦ (f.closed_mark h hx).mpr (Or.inl k)⟩
  constructor
  · rintro ⟨_, x, hx, -⟩
    exact f.cuts ⟨x, hx⟩
  intro hc
  obtain ⟨hcon, ha, hb⟩ := f.cut_at hc
  refine ⟨hcon, ?_⟩
  rcases h.cut hc with a | b
  · exact ⟨f.a, ha, (f.mark_a h).mpr a⟩
  exact ⟨f.b, hb, (f.mark_b h).mpr b⟩

/-- With no singleton fibres one can move every point independently
within its fibre, and no cut point survives. -/
theorem emptySites :
    Sites (fun _ : X ↦ False) (fun x ↦ x = f.u) False False True False False False := by
  refine ⟨⟨f.u, rfl, id⟩, ⟨f.a, f.opened.1, f.separate _ f.opened.1, f.distinct_open.1.symm, id⟩,
    ⟨f.r, f.b, f.c, f.above.1, f.above.2, f.closed.1, f.closed.2.1, f.distinct_closed.1,
      fun k ↦ f.separate _ f.opened.2.1 (k ▸ f.closed.1), id⟩,
    fun _ _ ↦ id, fun _ _ ↦ id, iff_true_intro (fun _ _ _ _ _ _ ↦ False.elim),
    iff_false_intro (fun k ↦ k _ f.closed.1), ?_, False.elim,
    fun _ ↦ ⟨Homeomorph.refl X, fun _ ↦ Iff.rfl, fun _ ↦ Iff.rfl, fun _ ↦ False.elim⟩⟩
  exact iff_false_intro fun ⟨_, _, _, h⟩ ↦ h

variable [Finite X] [T0Space X] [RigidSpace X] {κ : Cardinal.{u}}

include f in
/-- Choose whether either class of endpoints gets large fibres. With
neither class marked, the fixed-point sign can also be chosen freely. -/
theorem varied (h : Choices A B H D True C) (hk : ℵ₀ ≤ κ) (J L F : Prop)
    (hf : ¬F → ¬A ∧ ¬B) :
    ∃ (Y : Type u) (_ : TopologicalSpace Y), Varied X Y κ A B H D C F J L := by
  by_cases hp : F
  · rw [propext (iff_true_intro hp)]
    exact (f.sites h).realize hk J L
  obtain ⟨ha, hb⟩ := hf hp
  have hh : H := by_contra (fun k ↦ hb (h.few k))
  have hd : ¬D := fun k ↦ hb (h.all k).1
  have hc : ¬C := fun k ↦ (h.cut k).elim ha hb
  rw [propext (iff_false_intro hp), propext (iff_false_intro ha), propext (iff_false_intro hb),
    propext (iff_true_intro hh), propext (iff_false_intro hd), propext (iff_false_intro hc)]
  exact f.emptySites.realize hk J L

end TopologyByExample.MarkedFibres.Frame
