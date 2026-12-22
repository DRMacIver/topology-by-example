/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ArtinianTwinActions
public import TopologyByExample.Theorems.ArtinianMarkedMotionControl
import all TopologyByExample.Theorems.ArtinianFiniteUnitMotion

/-!
# Orbit tests for exchanging two branches

The joining points move under the exchange, while every closed point stays
fixed. Only fixed points receive nonsingleton fibres.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Topology TopologicalSpace Function
open Cardinal hiding univ

namespace TopologyByExample.Branches

universe u

open MarkedFibres.Moving

/-- Points moved by the chosen symmetry. -/
abbrev active {X : Type u} [TopologicalSpace X] (f : X ≃ₜ X) : X → Prop :=
  fun x ↦ f x ≠ x

variable {X T : Type u} [TopologicalSpace X] [TopologicalSpace T]

/-- For a motion whose fixed points are fixed by the full group, the set
of moving points is invariant. -/
theorem active_iff {f : X ≃ₜ X} (hf : FixedByAll f) (e : X ≃ₜ X) (x : X) :
    active f (e x) ↔ active f x := by
  apply not_congr
  constructor
  · intro he
    have hd := hf e.symm _ he
    rw [e.symm_apply_apply] at hd
    exact hd.symm ▸ he
  intro he
  rw [hf e _ he, he]

/-- In the abelian case the moved points form a controlled set of marks. -/
theorem active_controlled [AbelianHomeomorphismGroup X] {f : X ≃ₜ X} (hf : FixedByAll f) :
    MarkedFibres.Controlled (active f) :=
  ⟨fun e d _ _ ↦ AbelianHomeomorphismGroup.out e d,
    fun e _ x hx ↦ hf e x (not_not.mp hx)⟩

/-- The unmarked set is nonempty if a closed point exists. All the closed point
tests are then forced when the symmetry fixes every closed point. -/
theorem active_marks [HasClosedPoint X] [PreconnectedSpace X] {f : X ≃ₜ X}
    (hf : FixedByAll f) (hc : ∀ x, IsClosed ({x} : Set X) → f x = x)
    {p : X} (hp : IsOpen ({p} : Set X)) (hm : f p ≠ p)
    (hcut : ¬IsPreconnected ({p}ᶜ : Set X)) :
    Marks (active f) True False True False True := by
  obtain ⟨x, hx⟩ := HasClosedPoint.exists_isClosed (X := X)
  refine ⟨⟨x, not_not.mpr (hc _ hx)⟩,
    ⟨f, fun h ↦ hm (DFunLike.congr_fun h p), active_iff hf f, fun _ h ↦ h⟩,
    ⟨p, hp, fun h ↦ hm (hc _ h), fun _ ↦ hm⟩, fun _ _ _ ↦ trivial, ?_,
    iff_of_true (fun _ _ _ _ _ hz h ↦ (h (hc _ hz)).elim) trivial,
    iff_of_false (fun h ↦ h _ hx (hc _ hx)) id,
    iff_of_true ⟨inferInstance, p, hcut, hm⟩ trivial⟩
  exact iff_of_false (fun ⟨y, hy, h⟩ ↦ h (hc _ hy)) id

/-- Two copies joined to the same point. -/
abbrev Twins (x : X) (T : Type u) := Branches (fun _ : ULift.{u} Bool ↦ x) T

/-- Test the motion of a simultaneous exchange and an old symmetry on the
compact part. -/
theorem twin_motion [CompactSpace X] [T0Space X] [AbelianHomeomorphismGroup X]
    [Nonempty T] [RigidSpace T] (ht : ¬HasClosedPoint T)
    {f : X ≃ₜ X} (hf : FixedByAll f)
    (hc : ∀ x, IsClosed ({x} : Set X) → f x = x) {x : X} (hx : IsClosed ({x} : Set X)) :
    AbelianHomeomorphismGroup (Twins x T) ∧
    (FiniteHomeomorphismGroup X → FiniteHomeomorphismGroup (Twins x T)) ∧
    (TorsionHomeomorphismGroup (Twins x T) → TorsionHomeomorphismGroup X) ∧
    ∃ g : Twins x T ≃ₜ Twins x T, FixedByAll g ∧
      (∀ z, IsClosed ({z} : Set (Twins x T)) → g z = z) ∧
      (∀ i, g (joint i) ≠ joint i) ∧ (∀ i t, g (tip i t) ≠ tip i t) ∧
      ({z | g z = z}.Finite ↔ {y | f y = y}.Finite) ∧
      ∀ y, g (old y) = old (f y) := by
  let I := ULift.{u} Bool
  let a : I → X := fun _ ↦ x
  obtain ⟨F, h₁, h₂, h₃⟩ := repeated_actions (compact_preserves (a := a) ht)
    (fun d _ _ ↦ hf d x (hc x hx))
  let s : Equiv.Perm I := ⟨fun i ↦ ⟨!i.down⟩, fun i ↦ ⟨!i.down⟩,
    fun i ↦ by cases i; simp, fun i ↦ by cases i; simp⟩
  have hs (i : I) : s i ≠ i := by
    obtain ⟨b⟩ := i
    cases b <;> decide
  let g := F (f, s)
  have hj (i : I) : g (joint i) ≠ joint i := by
    rw [show g (joint i) = joint (s i) from h₂ _ _ _]
    exact fun h ↦ hs i (joint.inj h)
  have htip (i : I) (t : T) : g (tip i t) ≠ tip i t := by
    rw [show g (tip i t) = tip (s i) t from h₃ _ _ _ _]
    exact fun h ↦ hs i (tip.inj h).1
  have hold (y : X) : g (old y) = old y ↔ f y = y := by
    rw [show g (old y) = old (f y) from h₁ _ _ _]
    exact ⟨old.inj, congrArg old⟩
  refine ⟨⟨fun d e ↦ ?_⟩, fun h ↦ ?_, fun h ↦ ?_, g, ?_, ?_, hj, htip, ?_, h₁ _ _⟩
  · have hcomm : IsMulCommutative (Equiv.Perm I) := by
      rw [Equiv.Perm.isMulCommutative_iff_card_le_two]
      simp [I]
    obtain ⟨⟨d, u⟩, rfl⟩ := F.surjective d
    obtain ⟨⟨e, v⟩, rfl⟩ := F.surjective e
    change F (e, v) * F (d, u) = F (d, u) * F (e, v)
    rw [← F.map_mul, ← F.map_mul]
    exact congrArg F (Prod.ext (AbelianHomeomorphismGroup.out d e)
      (isMulCommutative_iff.mp hcomm _ _))
  · have := h.out
    exact ⟨Finite.of_surjective F F.surjective⟩
  · constructor
    intro d
    obtain ⟨n, hn, he⟩ := h.out (F (d, 1))
    have sem : Semiconj old (d : X → X) (F (d, 1) : Twins x T → Twins x T) :=
      fun y ↦ (h₁ d 1 y).symm
    exact ⟨n, hn, funext fun y ↦ old.inj (a := a) (T := T)
      ((sem.iterate_right n y).trans (congrFun he _))⟩
  · intro e
    obtain ⟨⟨d, u⟩, rfl⟩ := F.surjective e
    rintro (y | i | ⟨i, t⟩) he
    · exact (h₁ ..).trans (congrArg old (hf d _ ((hold _).mp he)))
    · exact (hj i he).elim
    exact (htip i t he).elim
  · rintro (y | i | ⟨i, t⟩) hy
    · refine (hold _).mpr (hc _ ?_)
      rw [← image_singleton, ← old_closed.isClosed_iff_image_isClosed] at hy
      exact hy
    · have he : old (a i) = (joint i : Twins x T) := (to_mark i).mem_closed hy (mem_singleton _)
      contradiction
    exact (no_closed_tip ht specializes_rfl hy).elim
  have he : {z | g z = z} = old '' {y | f y = y} := by
    ext z
    cases z <;> simp [hold, hj, htip]
  rw [he, finite_image_iff (old_closed (a := a) (T := T)).injective.injOn]

end TopologyByExample.Branches
