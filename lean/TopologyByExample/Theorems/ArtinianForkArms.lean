/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ArtinianAttachmentModels
import all TopologyByExample.Theorems.ArtinianAttachmentActions
import Mathlib.Tactic.TypeStar

/-!
# Two successive chain attachments

Attach a first arm with four points and a second arm with three at
the penultimate point of the first. There are two closed ends with
a common generalisation. The old subspaces are recognisable from
specialisation to closed points and from common generalisations.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Topology

namespace TopologyByExample.ForkArms

open ChainAttachment

variable {X ι : Type*}

/-- The first arm has four points. The two lowest lie below the mark. -/
abbrev First (a : ι → X) := ChainAttachment a (1 : Fin 4)

/-- Attach another arm at the penultimate point of each first arm. -/
abbrev second (a : ι → X) (i : ι) : First a := arm i 2

/-- The second arm has three points. Its first one or two can be linked
to the penultimate point of the first arm. -/
abbrev Space (a : ι → X) (m : Fin 3) := ChainAttachment (second a) m

variable [TopologicalSpace X] {a : ι → X} {m : Fin 3}

/-- The closed points are exactly the tips of the two kinds of arms. -/
theorem closed_iff (hn : ¬HasClosedPoint X) (hm : m < ⊤) (z : Space a m) :
    IsClosed ({z} : Set (Space a m)) ↔ (∃ i, z = old (arm i 3)) ∨ ∃ i, z = arm i 2 := by
  constructor
  · intro hz
    cases z with
    | old p =>
      cases p with
      | old x => exact (hn ⟨x, old_isClosed.mp (old_isClosed.mp hz)⟩).elim
      | arm i j =>
        have hj : j = 3 := (arm_isClosed.mp (old_isClosed.mp hz)).1
        exact Or.inl ⟨i, by rw [hj]⟩
    | arm i j =>
      have hj : j = 2 := (arm_isClosed.mp hz).1
      exact Or.inr ⟨i, by rw [hj]⟩
  rintro (⟨i, rfl⟩ | ⟨i, rfl⟩)
  · exact old_isClosed.mpr (arm_isClosed.mpr ⟨rfl, by decide⟩)
  exact arm_isClosed.mpr ⟨rfl, hm⟩

/-- Both kinds of tips have a common generalisation on the second arm. -/
theorem common (i : ι) :
    (arm i 0 : Space a m) ⤳ old (arm i 3) ∧ (arm i 0 : Space a m) ⤳ arm i 2 :=
  ⟨across.mpr ⟨Fin.zero_le _, arm_spec.mpr ⟨rfl, by decide⟩⟩,
    arm_spec.mpr ⟨rfl, Fin.zero_le _⟩⟩

private theorem root_iff (hn : ¬HasClosedPoint X) (hm : m < ⊤) (p : Space a m) :
    (∃ x, p = old (old x)) ↔ ∀ q, p ⤳ q → ¬IsClosed ({q} : Set (Space a m)) := by
  constructor
  · rintro ⟨x, rfl⟩ q hs hc
    rcases (closed_iff hn hm q).mp hc with ⟨i, rfl⟩ | ⟨i, rfl⟩
    · exact no_spec _ _ _ (old_spec.mp hs)
    exact no_spec _ _ _ hs
  intro h
  cases p with
  | old p =>
    cases p with
    | old x => exact ⟨x, rfl⟩
    | arm i j =>
      exact (h (old (arm i ⊤)) (old_spec.mpr (arm_spec.mpr ⟨rfl, le_top⟩))
        (old_isClosed.mpr (arm_isClosed.mpr ⟨rfl, by decide⟩))).elim
  | arm i j =>
    exact (h (arm i ⊤) (arm_spec.mpr ⟨rfl, le_top⟩) (arm_isClosed.mpr ⟨rfl, hm⟩)).elim

/-- The first extension is exactly the set of points having a common
generalisation with an original point. -/
theorem first_iff (p : Space a m) :
    (∃ y, p = old y) ↔ ∃ x q, q ⤳ old (old x) ∧ q ⤳ p := by
  constructor
  · rintro ⟨(x | ⟨i, j⟩), rfl⟩
    · exact ⟨x, old (old x), specializes_rfl, specializes_rfl⟩
    exact ⟨a i, old (arm i 0), old_spec.mpr (below _ (Fin.zero_le _)),
      old_spec.mpr (arm_spec.mpr ⟨rfl, Fin.zero_le _⟩)⟩
  rintro ⟨x, q, h, he⟩
  cases p with
  | old y => exact ⟨y, rfl⟩
  | arm i j =>
    cases q with
    | old y => exact (no_spec _ _ _ he).elim
    | arm r s =>
      have ht : (2 : Fin 4) ≤ 1 := (across.mp (across.mp h).2).1
      exact (absurd ht (by decide))

/-- Every homeomorphism of the first extension preserves the original subspace. -/
theorem preserves_first (hn : ¬HasClosedPoint X) : PreservesOld a (1 : Fin 4) :=
  preserves_of_no_closed (by decide) hn

/-- Every homeomorphism of the second extension preserves the first extension. -/
theorem preserves_second (hn : ¬HasClosedPoint X) (hm : m < ⊤) :
    PreservesOld (second a) m := by
  intro e y
  obtain ⟨x, q, hq, hy⟩ := (first_iff (old y : Space a m)).mp ⟨_, rfl⟩
  have he : ∃ z, e (old (old x)) = old (old z) := by
    apply (root_iff hn hm _).mpr
    intro z hz hc
    have hs : (old (old x) : Space a m) ⤳ e.symm z := by
      simpa using hz.map e.symm.continuous
    apply (root_iff hn hm _).mp ⟨x, rfl⟩ (e.symm z) hs
    simpa only [image_singleton] using e.symm.isClosedMap _ hc
  obtain ⟨z, hz⟩ := he
  exact (first_iff _).mpr ⟨z, e q, hz ▸ hq.map e.continuous, hy.map e.continuous⟩

/-- The points chosen for the second attachment are incomparable. -/
theorem antichain (i j : ι) (h : second a i ⤳ second a j) : i = j :=
  (arm_spec.mp h).1

/-- A permutation of the first marks induces the same permutation at the
second attachment points. -/
theorem permuted [ArtinianSpace X] [T0Space X] [Finite ι]
    (hn : ¬HasClosedPoint X) (ha : ∀ i j, a i ⤳ a j → i = j)
    (hp : ∀ f : X ≃ₜ X, ∃ s : Equiv.Perm ι, ∀ i, f (a i) = a (s i))
    (e : First a ≃ₜ First a) :
    ∃ s : Equiv.Perm ι, ∀ i, e (second a i) = second a (s i) := by
  obtain ⟨f, hf⟩ := ChainAttachment.restrict (preserves_first hn) e
  obtain ⟨s, hs⟩ := hp f
  let g : First a ≃ₜ First a := ChainAttachment.action f s hs
  have he : e = g := ChainAttachment.unique (preserves_first hn) ha e g hf s fun i ↦
    congrArg old (hs i)
  exact ⟨s, fun i ↦ by rw [he]; rfl⟩

end TopologyByExample.ForkArms
