/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ArtinianMarkedInfiniteThree
import TopologyByExample.Theorems.RigidT0
import Mathlib.Tactic.NormNum

/-!
# Point stabilizers for finitely many exceptional fibres

Two nontrivial fibres suffice for every point to have a nontrivial
stabilizer. Over a rigid quotient, a unique doubleton instead gives
a trivial stabilizer.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Topology TopologicalSpace Function
open Cardinal hiding univ

namespace TopologyByExample.MarkedFibres.InfiniteBase

universe u

variable {X Y : Type u} [TopologicalSpace X] [TopologicalSpace Y]
  {m : X → Cardinal.{u}} {p : Y → X}

variable [T0Space X]

/-- A nontrivial fibre provides a transposition fixing every point
outside it. -/
theorem swap_in (h : IndiscreteFibres m p) {x : X} (hx : m x ≠ 1)
    (y : Y) (hy : p y ≠ x) : ∃ e : Y ≃ₜ Y, e y = y ∧ e ≠ Homeomorph.refl Y := by
  classical
  have : Nontrivial {z // p z = x} :=
    not_subsingleton_iff_nontrivial.mp (mt (h.singleton_iff _).mpr hx)
  obtain ⟨u, v, huv⟩ := exists_pair_ne {z // p z = x}
  have hsep := h.inseparable_iff.mpr (u.property.trans v.property.symm)
  have h₁ : y ≠ u.val := fun he ↦ hy (he.symm ▸ u.property)
  have h₂ : y ≠ v.val := fun he ↦ hy (he.symm ▸ v.property)
  refine ⟨RigidT0.swapHomeomorph hsep, Equiv.swap_apply_of_ne_of_ne h₁ h₂, fun he ↦ ?_⟩
  have hm : Equiv.swap u.val v.val u.val = u.val :=
    congrArg (fun e : Y ≃ₜ Y ↦ e u.val) he
  rw [Equiv.swap_apply_left] at hm
  exact huv (Subtype.ext hm.symm)

/-- Two nontrivial fibres suffice to ensure nontrivial point stabilizers. -/
theorem two_nontrivial (h : IndiscreteFibres m p) {d e : X} (hd : m d ≠ 1) (he : m e ≠ 1)
    (hne : e ≠ d) (y : Y) : ∃ f : Y ≃ₜ Y, f y = y ∧ f ≠ Homeomorph.refl Y := by
  by_cases hy : p y = d
  · exact swap_in h he y (hy ▸ hne.symm)
  exact swap_in h hd y hy

/-- A single doubled point over a rigid base is moved by the only
nonidentity symmetry. -/
theorem one_doubleton (h : IndiscreteFibres m p) [RigidSpace X] {d : X}
    (hd : m d = 2) (hs : ∀ x, x ≠ d → m x = 1) :
    ¬∀ y : Y, ∃ f : Y ≃ₜ Y, f y = y ∧ f ≠ Homeomorph.refl Y := by
  classical
  obtain ⟨w, hw⟩ := h.surjective d
  intro hstab
  obtain ⟨f, hfw, hne⟩ := hstab w
  obtain ⟨g, hg, -⟩ := h.descend f
  have hp (y : Y) : p (f y) = p y := by
    rw [hg, RigidSpace.out g]
    rfl
  apply hne
  apply Homeomorph.ext
  intro y
  change f y = y
  by_cases hy : p y = d
  · by_contra hfy
    have hyw : y ≠ w := fun he ↦ hfy (he.symm ▸ hfw)
    have hwy : w ≠ f y := fun he ↦ hyw (f.injective (he.symm.trans hfw.symm))
    have hcard : #({w, y, f y} : Set Y) = 3 := by
      rw [mk_insert (by simp [hyw.symm, hwy]), mk_insert (by simp [Ne.symm hfy]), mk_singleton]
      norm_num
    have hsub : ({w, y, f y} : Set Y) ⊆ p ⁻¹' {d} := by
      rintro z (rfl | rfl | hz)
      · exact hw
      · exact hy
      rw [mem_singleton_iff] at hz
      exact hz.symm ▸ (hp y).trans hy
    have hl := mk_le_mk_of_subset hsub
    rw [hcard, show #(p ⁻¹' {d}) = 2 from (h.size d).trans hd] at hl
    norm_num at hl
  have := (h.singleton_iff _).mp (hs _ hy)
  exact congrArg Subtype.val (Subsingleton.elim
    (⟨f y, hp y⟩ : {z // p z = p y}) ⟨y, rfl⟩)

end TopologyByExample.MarkedFibres.InfiniteBase
