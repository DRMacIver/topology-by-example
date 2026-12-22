/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.ParticleBase
public import TopologyByExample.Theorems.PolishSpacesProperties
public import Mathlib.Order.Zorn

/-!
# Fixed points in the configuration order

The order allows freezing particles and adding frozen particles. Nonempty
chains have both suprema and infima. For any monotone map, composing
with freezing gives an increasing step above the image of the empty
configuration. A fixed point of the composite then gives a decreasing
step for the original map.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set

namespace TopologyByExample.Particles

/-- Extension by frozen particles and freezing of live particles. -/
instance : PartialOrder Space where
  le x y := x.all ⊆ y.all ∧ y.live ⊆ x.live
  le_refl _ := ⟨Subset.rfl, Subset.rfl⟩
  le_trans _ _ _ h k := ⟨h.1.trans k.1, k.2.trans h.2⟩
  le_antisymm _ _ h k := Space.ext (Subset.antisymm h.1 k.1) (Subset.antisymm k.2 h.2)

/-- Passing upwards adds frozen particles and may freeze some live ones. -/
theorem le_iff {x y : Space} : x ≤ y ↔ x.all ⊆ y.all ∧ y.live ⊆ x.live := Iff.rfl

/-- Freeze every live particle. -/
def freeze (x : Space) : Space := ⟨x.all, ∅, empty_subset _, x.sep⟩

/-- Freezing increases a configuration. -/
theorem le_freeze (x : Space) : x ≤ freeze x := ⟨Subset.rfl, empty_subset _⟩

/-- Every fully frozen configuration lies above the empty configuration. -/
theorem empty_le_freeze (x : Space) : empty ≤ freeze x := ⟨empty_subset _, empty_subset _⟩

/-- Freezing is monotone. -/
theorem monotone_freeze : Monotone freeze :=
  fun _ _ h ↦ ⟨h.1, Subset.rfl⟩

private theorem chain_sup (C : Set Space) (hc : IsChain (· ≤ ·) C) (hne : C.Nonempty) :
    ∃ z, IsLUB C z := by
  obtain ⟨w, hw⟩ := hne
  let z : Space := {
    all := {p | ∃ x ∈ C, p ∈ x.all}
    live := {p | ∀ x ∈ C, p ∈ x.live}
    sub := fun _ hp ↦ ⟨w, hw, w.sub (hp w hw)⟩
    sep := by
      rintro p ⟨x, hx, hp⟩ q ⟨y, hy, hq⟩ hpq
      rcases hc.total hx hy with h | h
      · exact y.sep (h.1 hp) hq hpq
      exact x.sep hp (h.1 hq) hpq }
  refine ⟨z, fun x hx ↦ ⟨fun _ hp ↦ ⟨x, hx, hp⟩, fun _ hp ↦ hp x hx⟩, ?_⟩
  intro y hy
  refine ⟨?_, fun _ hp x hx ↦ (hy hx).2 hp⟩
  rintro _ ⟨x, hx, hp⟩
  exact (hy hx).1 hp

private theorem chain_inf (C : Set Space) (hc : IsChain (· ≥ ·) C) (hne : C.Nonempty) :
    ∃ z, IsGLB C z := by
  obtain ⟨w, hw⟩ := hne
  let z : Space := {
    all := {p | ∀ x ∈ C, p ∈ x.all}
    live := {p | ∃ x ∈ C, p ∈ x.live}
    sub := by
      rintro p ⟨x, hx, hp⟩ y hy
      rcases hc.total hx hy with h | h
      · exact y.sub (h.2 hp)
      exact h.1 (x.sub hp)
    sep := fun _ hp _ hq ↦ w.sep (hp w hw) (hq w hw) }
  refine ⟨z, fun x hx ↦ ⟨fun _ hp ↦ hp x hx, fun _ hp ↦ ⟨x, hx, hp⟩⟩, ?_⟩
  intro y hy
  refine ⟨fun _ hp x hx ↦ (hy hx).1 hp, ?_⟩
  rintro _ ⟨x, hx, hp⟩
  exact (hy hx).2 hp

private theorem fixed_of_step {α : Type*} [PartialOrder α] {f : α → α} (hf : Monotone f)
    (hc : ∀ C : Set α, IsChain (· ≤ ·) C → C.Nonempty → ∃ z, IsLUB C z)
    (x : α) (hx : x ≤ f x) : ∃ z, f z = z := by
  let S := {z | z ≤ f z}
  have bound (C : Set α) (hs : C ⊆ S) (h : IsChain (· ≤ ·) C) (y : α) (hy : y ∈ C) :
      ∃ z ∈ S, ∀ a ∈ C, a ≤ z := by
    obtain ⟨z, hz⟩ := hc C h ⟨y, hy⟩
    exact ⟨z, hz.2 (fun _ ha ↦ le_trans (hs ha) (hf (hz.1 ha))), fun _ ha ↦ hz.1 ha⟩
  obtain ⟨z, _, hz, hm⟩ := zorn_le_nonempty₀ S bound x hx
  exact ⟨z, le_antisymm (hm (hf hz) hz) hz⟩

/-- Every monotone self-map of the configuration order has a fixed point. -/
theorem monotone_fixed {f : Space → Space} (hf : Monotone f) : ∃ x, f x = x := by
  obtain ⟨z, hz⟩ := fixed_of_step (hf.comp monotone_freeze) chain_sup (f empty)
    (hf (empty_le_freeze _))
  have h : f z ≤ z := (hf (le_freeze z)).trans_eq hz
  exact fixed_of_step (α := Spaceᵒᵈ) (f := f) (fun _ _ h ↦ hf h) chain_inf z h

variable {t : TopologicalSpace Space}

/-- When the order agrees with specialisation, continuity gives monotonicity. -/
theorem fixedPointProperty (hs : ∀ x y : Space, @Specializes Space t x y ↔ y ≤ x) :
    @FixedPointProperty Space t := by
  let := t
  exact ⟨fun _ hf ↦ monotone_fixed fun x y h ↦ (hs _ _).mp (((hs y x).mpr h).map hf)⟩

/-- Freezing connects any two configurations by comparable pairs, so a continuous
map into a T₁ space has only one value. -/
theorem constant (hs : ∀ x y : Space, @Specializes Space t x y ↔ y ≤ x)
    {T : Type*} [TopologicalSpace T] [T1Space T] {f : Space → T} (hf : @Continuous Space T t _ f)
    (x y : Space) : f x = f y := by
  let := t
  have eq (a b : Space) (h : a ≤ b) : f a = f b :=
    (specializes_iff_eq.mp (((hs b a).mpr h).map hf)).symm
  have he (z : Space) : f z = f empty :=
    (eq _ _ (le_freeze z)).trans (eq _ _ (empty_le_freeze z)).symm
  exact (he x).trans (he y).symm

end TopologyByExample.Particles
