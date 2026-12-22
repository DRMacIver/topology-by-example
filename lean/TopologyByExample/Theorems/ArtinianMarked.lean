/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ArtinianInflationChange
import TopologyByExample.Theorems.ClosedPointCovering
import TopologyByExample.Theorems.LeafBundle025
import TopologyByExample.Theorems.RigidT0
import Mathlib.Tactic.NormNum

/-!
# Marked singleton fibres of a finite space

Choose an isolated and a closed point of a finite T₀ space. Either point
can be retained as a singleton, while the other fibres have a common
prescribed cardinality. The singleton points can also preserve a cut point.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Topology TopologicalSpace Function
open Cardinal hiding univ

namespace TopologyByExample.MarkedFibres

universe u

variable {X Y : Type u} [TopologicalSpace X] [TopologicalSpace Y]
  {m : X → Cardinal.{u}} {p : Y → X}

/-- A fibre of size at least three admits two noncommuting transpositions. -/
theorem nonabelian [T0Space X] (h : IndiscreteFibres m p) {x : X} (hc : 3 ≤ m x) :
    ¬AbelianHomeomorphismGroup Y := by
  classical
  rw [← h.size] at hc
  obtain ⟨a⟩ := h.nonempty x
  obtain ⟨b, hba, -⟩ := Cardinal.exists_ne_ne_of_three_le hc a a
  obtain ⟨c, hca, hcb⟩ := Cardinal.exists_ne_ne_of_three_le hc a b
  have h₁ : b.val ≠ a.val := fun he ↦ hba (Subtype.ext he)
  have h₂ : c.val ≠ a.val := fun he ↦ hca (Subtype.ext he)
  have h₃ : c.val ≠ b.val := fun he ↦ hcb (Subtype.ext he)
  let f := RigidT0.swapHomeomorph (h.inseparable_iff.mpr (a.property.trans b.property.symm))
  let g := RigidT0.swapHomeomorph (h.inseparable_iff.mpr (a.property.trans c.property.symm))
  intro ha
  have he := congrArg (fun e : Y ≃ₜ Y ↦ e a.val) (ha.out f g)
  change Equiv.swap a.val c.val (Equiv.swap a.val b.val a.val) =
    Equiv.swap a.val b.val (Equiv.swap a.val c.val a.val) at he
  rw [Equiv.swap_apply_left, Equiv.swap_apply_left, Equiv.swap_apply_of_ne_of_ne h₁ h₃.symm,
    Equiv.swap_apply_of_ne_of_ne h₂ h₃] at he
  exact h₃ he.symm

/-- A finite base with uniformly bounded positive fibres has precisely the
specified infinite cardinality if one fibre attains the bound. -/
theorem size [Finite X] (h : IndiscreteFibres m p) {κ : Cardinal.{u}}
    (hb : ∀ x, m x ≤ κ) (he : ∃ x, m x = κ) :
    κ ≤ #Y ∧ (Finite Y ↔ κ < ℵ₀) ∧ (ℵ₀ ≤ κ → #Y = κ) := by
  obtain ⟨x, hx⟩ := he
  have hl : κ ≤ #Y := hx ▸ h.fibre_le x
  refine ⟨hl, ⟨fun hY ↦ hl.trans_lt (mk_lt_aleph0_iff.mpr hY), fun hk ↦ ?_⟩, fun hk ↦ ?_⟩
  · have hf (x : X) : Finite {y // p y = x} := mk_lt_aleph0_iff.mp
      (by rw [h.size]; exact (hb _).trans_lt hk)
    exact Finite.of_surjective _ (Equiv.sigmaFiberEquiv p).surjective
  exact le_antisymm ((h.cardinality_le hk).mpr
    ⟨(mk_lt_aleph0_iff.mpr inferInstance).le.trans hk, hb⟩) hl

variable [Finite X] [T0Space X] [PreconnectedSpace X]

omit [PreconnectedSpace X] in
/-- Every point of a finite T₀ space has a closed specialisation. -/
theorem closed_above (x : X) : ∃ y : X, x ⤳ y ∧ IsClosed ({y} : Set X) := by
  obtain ⟨y, hy, hc⟩ := closedPoint_of_compact_closure_singleton x
    (Set.toFinite _).isCompact
  exact ⟨y, specializes_iff_mem_closure.mpr hy, hc⟩

omit [Finite X] [T0Space X] in
/-- In the absence of a focal point an isolated point cannot also be closed. -/
theorem no_clopen (hn : ¬HasFocalPoint X) (x : X) (ho : IsOpen ({x} : Set X))
    (hc : IsClosed ({x} : Set X)) : False := by
  have he := IsClopen.eq_univ ⟨hc, ho⟩ (singleton_nonempty x)
  apply hn
  refine ⟨x, fun y ↦ ?_⟩
  obtain rfl : y = x := mem_singleton_iff.mp (he.symm ▸ mem_univ y)
  exact specializes_refl _

/-- The chosen isolated and closed points can include a cut point whenever
one exists. A second closed point provides a fibre of the full size. -/
theorem choose_marks [HasIsolatedPoint X] [HasClosedPoint X] (hn : ¬HasFocalPoint X) :
    ∃ a b c : X, IsOpen ({a} : Set X) ∧ IsClosed ({b} : Set X) ∧
      IsClosed ({c} : Set X) ∧ c ≠ b ∧
      (HasCutPoint X → ¬IsPreconnected ({a}ᶜ : Set X) ∨ ¬IsPreconnected ({b}ᶜ : Set X)) := by
  obtain ⟨a, ha⟩ := HasIsolatedPoint.exists_isOpen_singleton (X := X)
  obtain ⟨b, hb⟩ := HasClosedPoint.exists_isClosed (X := X)
  obtain ⟨i, j, hi, hj, hcut⟩ : ∃ i j : X, IsOpen ({i} : Set X) ∧ IsClosed ({j} : Set X) ∧
      (HasCutPoint X → ¬IsPreconnected ({i}ᶜ : Set X) ∨ ¬IsPreconnected ({j}ᶜ : Set X)) := by
    by_cases hx : HasCutPoint X
    · obtain ⟨x, h⟩ := hx.exists_point
      rcases isClosed_or_isOpen_of_cut h with hc | ho
      · exact ⟨a, x, ha, hc, fun _ ↦ Or.inr h⟩
      exact ⟨x, b, ho, hb, fun _ ↦ Or.inl h⟩
    exact ⟨a, b, ha, hb, fun h ↦ False.elim (hx h)⟩
  obtain ⟨x, hx⟩ := not_forall.mp (show ¬ ∀ x, x ⤳ j from fun h ↦ hn ⟨j, h⟩)
  obtain ⟨c, hc, hcl⟩ := closed_above x
  exact ⟨i, j, c, hi, hj, hcl, fun he ↦ hx (he ▸ hc), hcut⟩

end TopologyByExample.MarkedFibres
