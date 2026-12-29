/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.Helpers.GeneralLayer016

/-!
# Clopen tests for tournaments

Cyclic intervals and ray cuts away from their endpoints are clopen. Neither kind of test
separates the endpoints of a jump.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/


@[expose] public noncomputable section

open Set Filter Topology Function
open Cardinal hiding univ

namespace TopologyByExample.OpenProblems.Resolved.JumpBlocks



variable {X : Type} [TopologicalSpace X]

/-- A continuous strict tournament. -/
structure Board (X : Type) [TopologicalSpace X] where
  /-- The point chosen by the selection is strictly below the other. -/
  lt : X → X → Prop
  /-- Distinct points are comparable. -/
  compare : ∀ {x y}, x ≠ y → lt x y ∨ lt y x
  /-- Strict comparisons are asymmetric. -/
  asymm : ∀ {x y}, lt x y → ¬lt y x
  /-- Open strict lower rays. -/
  lower : ∀ a, IsOpen {x | lt x a}
  /-- Open strict upper rays. -/
  upper : ∀ a, IsOpen {x | lt a x}

namespace Board

variable (B : Board X) {x y z : X}

/-- A jump admits no intermediate point in either direction. -/
def Jump (x y : X) : Prop :=
  B.lt x y ∧ ∀ z, ¬(B.lt x z ∧ B.lt z y) ∧ ¬(B.lt y z ∧ B.lt z x)

/-- Strict comparison implies inequality. -/
theorem ne (h : B.lt x y) : x ≠ y := by
  rintro rfl
  exact B.asymm h h

/-- Jump endpoints see each exterior point in the same way. -/
theorem twins (h : B.Jump x y) (hx : z ≠ x) (hy : z ≠ y) :
    (B.lt x z ↔ B.lt y z) ∧ (B.lt z x ↔ B.lt z y) := by
  rcases B.compare hx with hzx | hxz <;> rcases B.compare hy with hzy | hyz
  · exact ⟨iff_of_false (B.asymm hzx) (B.asymm hzy), iff_of_true hzx hzy⟩
  · exact ((h.2 z).2 ⟨hyz, hzx⟩).elim
  · exact ((h.2 z).1 ⟨hxz, hzy⟩).elim
  · exact ⟨iff_of_true hxz hyz, iff_of_false (B.asymm hxz) (B.asymm hyz)⟩

/-- An admissible clopen test leaves jumps intact. -/
def Test (U : Set X) : Prop :=
  IsClopen U ∧ ∀ ⦃x y⦄, B.Jump x y → (x ∈ U ↔ y ∈ U)

variable {U : Set X}

/-- Complementing a test leaves jumps intact. -/
theorem test_compl (h : B.Test U) : B.Test Uᶜ :=
  ⟨h.1.compl, fun _ _ hj => not_congr (h.2 hj)⟩

/-- Cut off a strict ray relative to a test avoiding the endpoint. -/
theorem test_cut (h : B.Test U) (hz : z ∉ U) : B.Test (U ∩ {t | B.lt t z}) := by
  refine ⟨⟨?_, h.1.isOpen.inter (B.lower z)⟩, ?_⟩
  · have he : U ∩ {t | B.lt t z} = U ∩ {t | B.lt z t}ᶜ := by
      ext t
      exact ⟨fun h => ⟨h.1, B.asymm h.2⟩,
        fun h => ⟨h.1, (B.compare (show t ≠ z from by rintro rfl; exact hz h.1)).resolve_right h.2⟩⟩
    rw [he]
    exact h.1.isClosed.inter (B.upper z).isClosed_compl
  · intro x y hj
    have e := h.2 hj
    by_cases hx : x ∈ U
    · have hy := e.mp hx
      exact and_congr e
        (B.twins (z := z) hj (fun h => hz (h.symm ▸ hx)) (fun h => hz (h.symm ▸ hy))).1
    · simp [hx, mt e.mpr hx]

/-- Cyclic intervals are clopen and cannot separate jump endpoints. -/
theorem test_cycle {a b : X} (h : B.lt b a) :
    B.Test {t | B.lt a t ∧ B.lt t b} := by
  refine ⟨⟨?_, (B.upper a).inter (B.lower b)⟩, ?_⟩
  · have he : {t | B.lt a t ∧ B.lt t b} =
        {t | B.lt t a}ᶜ ∩ {t | B.lt b t}ᶜ := by
      ext t
      refine ⟨fun h => ⟨B.asymm h.1, B.asymm h.2⟩, fun ht => ?_⟩
      have ha : a ≠ t := by rintro rfl; exact ht.2 h
      have hb : t ≠ b := by rintro rfl; exact ht.1 h
      exact ⟨(B.compare ha).resolve_right ht.1, (B.compare hb).resolve_right ht.2⟩
    rw [he]
    exact (B.lower a).isClosed_compl.inter (B.upper b).isClosed_compl
  · intro x y hj
    have hax : a ≠ x ∨ ¬(B.lt a y ∧ B.lt y b) := by
      by_cases e : a = x
      · right
        rintro ⟨_, hy⟩
        exact (hj.2 b).2 ⟨hy, e ▸ h⟩
      · exact Or.inl e
    have hby : b ≠ y ∨ ¬(B.lt a x ∧ B.lt x b) := by
      by_cases e : b = y
      · right
        rintro ⟨hx, _⟩
        exact (hj.2 a).2 ⟨e ▸ h, hx⟩
      · exact Or.inl e
    constructor
    · rintro ⟨hax', hxb⟩
      have hay : a ≠ y := by rintro rfl; exact B.asymm hj.1 hax'
      exact ⟨(B.twins hj (B.ne hax') hay).2.mp hax',
        (B.twins hj (B.ne hxb).symm (hby.resolve_right (not_not.mpr ⟨hax', hxb⟩))).1.mp hxb⟩
    · rintro ⟨hay, hyb⟩
      have hbx : b ≠ x := by rintro rfl; exact B.asymm hj.1 hyb
      exact ⟨(B.twins hj (hax.resolve_right (not_not.mpr ⟨hay, hyb⟩)) (B.ne hay)).2.mpr hay,
        (B.twins hj hbx (B.ne hyb).symm).1.mpr hyb⟩

end Board

end TopologyByExample.OpenProblems.Resolved.JumpBlocks
