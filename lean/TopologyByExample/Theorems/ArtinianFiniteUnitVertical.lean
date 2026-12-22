/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ArtinianLineActions
public import TopologyByExample.Theorems.ArtinianMarkedInfinite
import TopologyByExample.Theorems.SierpinskiProduct
import Mathlib.Tactic.TypeStar

/-!
# Recognising the Sierpiński coordinate on a product

Suppose the points with no closed specialisation form a nonempty set
and their closures are linearly ordered by specialisation. In the
product these closures stay linearly ordered just on the closed level.
The recognition of both levels on any one vertical pair propagates
along every comparability in the first factor.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample.MarkedFibres.Moving

open SierpinskiProduct RigidChainProduct

variable {X : Type*} [TopologicalSpace X]

/-- No closed specialisation. -/
@[expose] def Unbounded (x : X) : Prop := ∀ y, x ⤳ y → ¬IsClosed ({y} : Set X)

/-- The closure is linearly ordered up to indistinguishability. -/
@[expose] def Linear (x : X) : Prop := ∀ y z, x ⤳ y → x ⤳ z → y ⤳ z ∨ z ⤳ y

private theorem spec_prop {p q : Prop} : p ⤳ q ↔ (q → p) := by
  constructor
  · intro h hq
    have hp : p = True := h.mem_open (isOpen_generateFrom_of_mem
      (mem_singleton ({True} : Set Prop))) (eq_true hq)
    exact hp.mpr trivial
  intro h
  by_cases hp : p
  · rw [eq_true hp]
    exact true_specializes _
  rw [eq_false hp, eq_false (mt h hp)]

/-- A homeomorphism preserves having no closed specialisation. -/
theorem unbounded_map (e : X ≃ₜ X) (x : X) (hx : Unbounded x) : Unbounded (e x) := by
  intro y hy hc
  exact hx (e.symm y) (by simpa using hy.map e.symm.continuous)
    (by simpa using e.symm.isClosedMap _ hc)

private theorem linear_map (e : X ≃ₜ X) (x : X) (hx : Linear x) : Linear (e x) := by
  intro y z hy hz
  rcases hx (e.symm y) (e.symm z) (by simpa using hy.map e.symm.continuous)
      (by simpa using hz.map e.symm.continuous) with h | h
  · exact Or.inl (by simpa using h.map e.continuous)
  exact Or.inr (by simpa using h.map e.continuous)

private theorem unbounded_prod (x : X) (p : Prop) : Unbounded (x, p) ↔ Unbounded x := by
  constructor
  · intro h y hy hc
    obtain ⟨q, hq, hc'⟩ := closed_above p
    exact h (y, q) (specializes_prod.mpr ⟨hy, hq⟩) (by
      simpa using hc.prod hc')
  rintro h ⟨y, q⟩ hy hc
  have hs := hc.preimage (show Continuous (fun z : X ↦ (z, q)) from
    continuous_id.prodMk continuous_const)
  exact h y (specializes_prod.mp hy).1 (by simpa [preimage, ofPred_eq_eq_singleton] using hs)

variable [T0Space X]

private theorem linear_prod (x : X) (hx : Unbounded x) (hl : Linear x) (p : Prop) :
    Linear (x, p) ↔ ¬p := by
  constructor
  · intro h hp
    obtain ⟨y, hy, hne⟩ := InfiniteBase.step (hx x specializes_rfl)
    rcases h (x, False) (y, True)
      (specializes_prod.mpr ⟨specializes_rfl, spec_prop.mpr False.elim⟩)
      (specializes_prod.mpr ⟨hy, spec_prop.mpr fun _ ↦ hp⟩) with a | b
    · exact spec_prop.mp (specializes_prod.mp a).2 trivial
    exact hne ((specializes_prod.mp b).1.antisymm hy).eq
  rintro hp ⟨y, q⟩ ⟨z, r⟩ hy hz
  obtain ⟨hy, hq⟩ := specializes_prod.mp hy
  obtain ⟨hz, hr⟩ := specializes_prod.mp hz
  rcases hl y z hy hz with h | h
  · exact Or.inl (specializes_prod.mpr ⟨h, spec_prop.mpr fun a ↦ (hp (spec_prop.mp hr a)).elim⟩)
  exact Or.inr (specializes_prod.mpr ⟨h, spec_prop.mpr fun a ↦ (hp (spec_prop.mp hq a)).elim⟩)

private theorem linear_image (e : X × Prop ≃ₜ X × Prop) (x : X) (hx : Unbounded x)
    (hl : ∀ y : X, Unbounded y → Linear y) (p : Prop) : (e (x, p)).2 ↔ p := by
  have h := unbounded_map e (x, p) ((unbounded_prod x p).mpr hx)
  have k := (unbounded_prod _ _).mp h
  apply not_iff_not.mp
  rw [← linear_prod _ k (hl _ k), ← linear_prod _ hx (hl _ hx)]
  exact ⟨fun hh ↦ by simpa using linear_map e.symm _ hh, linear_map e _⟩

private theorem vertical (e : X × Prop ≃ₜ X × Prop) (x : X)
    (hx : (e (x, True)).2 ∧ ¬(e (x, False)).2) :
    (e (x, True)).1 = (e (x, False)).1 := by
  have hl (p q : Prop) (_ : p ⤳ False) (_ : q ⤳ False) : p ⤳ q ∨ q ⤳ p := by
    simp only [spec_prop]
    tauto
  exact (share_coordinate_of_specializes e x (true_specializes False) hl).resolve_right
    fun h ↦ hx.2 (h.mp hx.1)

private theorem propagate (e : X × Prop ≃ₜ X × Prop) (x y : X) (h : x ⤳ y) :
    ((e (x, True)).2 ∧ ¬(e (x, False)).2) ↔
      ((e (y, True)).2 ∧ ¬(e (y, False)).2) := by
  have le (p : Prop) := specializes_prod.mp (show e (x, p) ⤳ e (y, p) from
    (show (x, p) ⤳ (y, p) from specializes_prod.mpr ⟨h, specializes_rfl⟩).map e.continuous)
  have aux (h₁ : (e (x, False)).1 ⤳ (e (y, True)).1) :
      (e (y, True)).2 ∧ ¬(e (x, False)).2 := by
    have k : ¬((e (y, True)).2 → (e (x, False)).2) := by
      intro h₂
      have hs : e (x, False) ⤳ e (y, True) := specializes_prod.mpr ⟨h₁, spec_prop.mpr h₂⟩
      exact spec_prop.mp (specializes_prod.mp (e.isInducing.specializes_iff.mp hs)).2 trivial
    exact not_imp.mp k
  constructor
  · intro hx
    exact ⟨(aux (by rw [← vertical e x hx]; exact (le True).1)).1,
      mt (spec_prop.mp (le False).2) hx.2⟩
  intro hy
  exact ⟨spec_prop.mp (le True).2 hy.1, (aux (by rw [vertical e y hy]; exact (le False).1)).2⟩

variable [AlexandrovDiscrete X] [PreconnectedSpace X]

private theorem all_levels (e : X × Prop ≃ₜ X × Prop)
    (hn : ∃ x : X, Unbounded x) (hl : ∀ x : X, Unbounded x → Linear x) (x : X) :
    (e (x, True)).2 ∧ ¬(e (x, False)).2 := by
  let s : Set X := {y | (e (y, True)).2 ∧ ¬(e (y, False)).2}
  have hc : IsClopen s :=
    ⟨isOpen_compl_iff.mp (isOpen_iff_forall_specializes.mpr
        fun y z h ↦ mt (propagate e y z h).mp),
      isOpen_iff_forall_specializes.mpr fun y z h ↦ (propagate e y z h).mpr⟩
  obtain ⟨y, hy⟩ := hn
  have hs : s.Nonempty := ⟨y, (linear_image e y hy hl True).mpr trivial,
    (linear_image e y hy hl False).mp⟩
  exact (show x ∈ s from (hc.eq_univ hs).symm ▸ mem_univ x)

/-- A nonempty region without closed specialisations, on which the
closures are chains, forces every product symmetry to preserve both
levels of the Sierpiński space. -/
theorem vertical_action (hn : ∃ x : X, Unbounded x) (hl : ∀ x : X, Unbounded x → Linear x)
    (e : X × Prop ≃ₜ X × Prop) :
    ∃ f : X ≃ₜ X, e = f.prodCongr (Homeomorph.refl Prop) := by
  have fst (g : X × Prop ≃ₜ X × Prop) (x : X) (p : Prop) :
      (g (x, p)).1 = (g (x, False)).1 := by
    by_cases h : p
    · rw [eq_true h]
      exact vertical g x (all_levels g hn hl x)
    rw [eq_false h]
  have lines : PreservesLines X Prop :=
    fun g x p q ↦ (fst g x p).trans (fst g x q).symm
  refine ⟨baseOfLines lines e False, Homeomorph.ext ?_⟩
  rintro ⟨x, p⟩
  refine Prod.ext (fst e x p) (show (e (x, p)).2 = p from ?_)
  by_cases hp : p
  · rw [eq_true hp]
    exact eq_true (all_levels e hn hl x).1
  rw [eq_false hp]
  exact eq_false (all_levels e hn hl x).2

end TopologyByExample.MarkedFibres.Moving
