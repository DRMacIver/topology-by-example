/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ArtinianMarkedMotionControl
public import TopologyByExample.Theorems.ArtinianMarkedCutControl
import all TopologyByExample.Theorems.ArtinianAttachmentActions
import all TopologyByExample.Theorems.ArtinianFiniteUnitMotion

/-!
# The action on a chain extension of a marked space

A point on an attached chain is marked exactly when its projection
is marked. Restricted symmetries and fixed-point sets are then
described by the same tests as in the original space.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Topology TopologicalSpace Function
open Cardinal hiding univ

namespace TopologyByExample.MarkedFibres.Moving

open InfiniteBase

universe u

variable {X Y : Type u} [TopologicalSpace X] [TopologicalSpace Y]
  {P : X → Prop} {A B H D C : Prop}


open ChainAttachment

/-- Data retained by adding chains over a marked space. -/
structure Extension (P : X → Prop) (Q : Y → Prop) : Prop where
  /-- The restricted actions continue to commute and fix omitted points. -/
  controlled : MarkedFibres.Controlled P → MarkedFibres.Controlled Q
  /-- A nonperiodic action preserving the marks remains nonperiodic. -/
  nonperiodic : Nonperiodic P → Nonperiodic Q
  /-- Finitely many omissions remain finite in number. -/
  finite : {x | ¬ P x}.Finite → {y | ¬ Q y}.Finite
  /-- Infinitely many omissions remain infinite in number. -/
  infinite : {x | ¬ P x}.Infinite → {y | ¬ Q y}.Infinite

/-- Action data from an equivariant projection and section. -/
theorem extension {Q : Y → Prop} (p : Y → X) (i : X → Y)
    (hi : ∀ x, p (i x) = x) (ht : (range i)ᶜ.Finite) (hq : ∀ y, Q y ↔ P (p y))
    (G : (X ≃ₜ X) ≃* (Y ≃ₜ Y)) (hp : ∀ f y, p (G f y) = f (p y))
    (hf : ∀ f y, G f y = y ↔ f (p y) = p y)
    (f : Marks P A B H D C) : Extension P Q ∧
      ∃ e : Y ≃ₜ Y, e ≠ Homeomorph.refl Y ∧ (∀ y, Q (e y) ↔ Q y) ∧ ∀ y, Q y → e y ≠ y := by
  have keep (d : X ≃ₜ X) : (∀ y, Q (G d y) ↔ Q y) ↔ ∀ x, P (d x) ↔ P x := by
    simp only [hq, hp]
    exact ⟨fun h x ↦ by simpa only [hi] using h (i x), fun h y ↦ h _⟩
  refine ⟨⟨?_, ?_, ?_, ?_⟩, ?_⟩
  · intro hc
    constructor
    · intro e d he hd
      obtain ⟨e, rfl⟩ := G.surjective e
      obtain ⟨d, rfl⟩ := G.surjective d
      have h : d * e = e * d := hc.1 _ _ ((keep e).mp he) ((keep d).mp hd)
      change G d * G e = G e * G d
      rw [← map_mul, h, map_mul]
    intro e he y hy
    obtain ⟨e, rfl⟩ := G.surjective e
    exact (hf e y).mpr (hc.2 _ ((keep e).mp he) _ (mt (hq y).mpr hy))
  · rintro ⟨e, he, hn⟩
    refine ⟨G e, (keep e).mpr he, ?_⟩
    rintro ⟨n, hn', he'⟩
    have sem : Semiconj p (G e : Y → Y) (e : X → X) := hp e
    refine hn ⟨n, hn', funext fun x ↦ ?_⟩
    simpa only [he', hi, id_eq] using (sem.iterate_right n (i x)).symm
  · intro h
    apply (ht.union (h.image i)).subset
    intro y hy
    refine or_iff_not_imp_left.mpr fun hn ↦ ?_
    obtain ⟨x, rfl⟩ := not_not.mp hn
    exact ⟨x, fun hx ↦ hy ((hq _).mpr (by rw [hi]; exact hx)), rfl⟩
  · intro h
    have hin : LeftInverse p i := hi
    apply (h.image hin.injective.injOn).mono
    rintro _ ⟨x, hx, rfl⟩ hy
    exact hx (by simpa only [hi] using (hq _).mp hy)
  obtain ⟨e, he, hk, hm⟩ := f.move
  have hne : e ≠ 1 := he
  exact ⟨G e, fun hh ↦ hne (G.injective (hh.trans G.map_one.symm)), (keep e).mpr hk,
    fun y hy h ↦ hm _ ((hq y).mp hy) ((hf _ _).mp h)⟩

variable {ι : Type u} {a : ι → X} {n : ℕ} {m : Fin (n + 1)}
  [Finite ι] [ArtinianSpace X] [T0Space X]

/-- The action on any chain agrees with the action at the projection. -/
theorem attached (h : PreservesOld a m) (ha : ∀ i j, a i ⤳ a j → i = j)
    (hp : ∀ f : X ≃ₜ X, ∃ s : Equiv.Perm ι, ∀ i, f (a i) = a (s i))
    (f : Marks P A B H D C) :
    Extension P (P ∘ (project : ChainAttachment a m → X)) ∧
      ∃ e : ChainAttachment a m ≃ₜ ChainAttachment a m, e ≠ Homeomorph.refl _ ∧
        (∀ y, P (project (e y)) ↔ P (project y)) ∧ ∀ y, P (project y) → e y ≠ y := by
  obtain ⟨G, ho, ht⟩ := actions h ha hp
  refine extension project old (fun _ ↦ rfl) finite_compl (fun y ↦ Iff.rfl) G ?_ ?_ f
  · intro e y
    obtain ⟨s, hs⟩ := hp e
    have he : G e = ChainAttachment.action (m := m) e s hs :=
      ChainAttachment.unique h ha _ _ (ho e) s (fun i ↦ congrArg old (hs i))
    rw [he]
    cases y with
    | old x => rfl
    | arm i j => exact (hs i).symm
  rintro e (x | ⟨i, j⟩)
  · rw [ho, old.injEq]; rfl
  exact ht e i j

end TopologyByExample.MarkedFibres.Moving
