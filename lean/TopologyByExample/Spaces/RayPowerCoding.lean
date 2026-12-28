/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.RayPowerLex
public import Mathlib.SetTheory.Cardinal.Order
public import Mathlib.Topology.GDelta.Basic

/-!
# Maps from spaces with a Gδ diagonal

At every level record the first neighbourhood containing the point.
This map is continuous for the closed-ray topology of the reverse
well order.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.RayPowers

open Set Topology TopologicalSpace WithUpperSet Function

universe u

variable {X : Type u} [TopologicalSpace X]

theorem first_member [LinearOrder X] (hw : WellFounded ((· < ·) : X → X → Prop))
    (U : X → Set X) (ho : ∀ x, IsOpen (U x)) (hx : ∀ x, x ∈ U x) :
    ∃ f : X → WithUpperSet Xᵒᵈ, Continuous f ∧
      ∀ x, x ∈ U (OrderDual.ofDual (ofUpperSet (f x))) := by
  let S (x) := {y | x ∈ U y}
  have hs (x) : (S x).Nonempty := ⟨x, hx x⟩
  let g (x) := hw.min (S x) (hs x)
  have hg (x) : x ∈ U (g x) := hw.min_mem _ (hs x)
  have le (x y) (h : y ∈ U (g x)) : g y ≤ g x :=
    not_lt.mp (hw.not_lt_min _ (show g x ∈ S y from h))
  let f (x) := toUpperSet (OrderDual.toDual (g x))
  refine ⟨f, continuous_def.mpr fun V hv ↦ ?_, hg⟩
  apply isOpen_iff_mem_nhds.mpr
  intro x h
  refine Filter.mem_of_superset ((ho _).mem_nhds (hg x)) fun y hy ↦ ?_
  exact (Topology.IsUpperSet.isOpen_iff_isUpperSet.mp hv)
    (show f x ≤ f y from le x y hy) h

theorem coding (h : IsGδ (diagonal X)) :
    ∃ (_ : LinearOrder X) (_ : WellFoundedLT X) (f : X → Power Xᵒᵈ),
      Continuous f ∧ Injective f := by
  classical
  obtain ⟨O, ho, he⟩ := h.eq_iInter_nat
  have aux (n : ℕ) (x : X) : ∃ U : Set X, IsOpen U ∧ x ∈ U ∧ U ×ˢ U ⊆ O n := by
    have hx : (x, x) ∈ ⋂ m, O m := he ▸ (show (x, x) ∈ diagonal X from rfl)
    obtain ⟨U, V, hu, hv, h₁, h₂, hs⟩ :=
      isOpen_prod_iff.mp (ho n) _ _ (mem_iInter.mp hx n)
    exact ⟨U ∩ V, hu.inter hv, ⟨h₁, h₂⟩, fun _ h ↦ hs ⟨h.1.1, h.2.2⟩⟩
  choose U hu hx hs using aux
  let : LinearOrder X := linearOrderOfSTO WellOrderingRel
  have hw : WellFounded ((· < ·) : X → X → Prop) :=
    (inferInstance : IsWellOrder X WellOrderingRel).wf
  choose f hf hm using fun n ↦ first_member hw (U n) (hu n) (hx n)
  refine ⟨inferInstance, ⟨hw.apply⟩, fun x n ↦ f n x, continuous_pi hf, ?_⟩
  intro x y hxy
  change (x, y) ∈ diagonal X
  rw [he]
  refine mem_iInter.mpr fun n ↦ hs n _ ⟨hm n x, ?_⟩
  rw [show f n x = f n y from congrFun hxy n]
  exact hm n y

theorem diagonal_left_order (h : IsGδ (diagonal X)) : HasLeftOrder X := by
  obtain ⟨_, _, f, hf, hi⟩ := coding h
  exact of_injection hf hi

end TopologyByExample.RayPowers
