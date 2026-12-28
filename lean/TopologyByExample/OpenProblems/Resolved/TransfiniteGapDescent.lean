/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.TransfiniteGapPeriod
import Mathlib.Tactic

/-!
# Descent across binary joins

Transport the primitive along the chosen fine vertex and then move in
the preceding stage. The difference on each small triangle is the period
of the corresponding square. It is a binary error, with zero cup square.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the
direction of Deklan Webster.
-/

@[expose] public noncomputable section

namespace TopologyByExample.OpenProblems.Resolved.Gap

open Set Filter Topology

/-- Exactness on the stage forces vanishing of the square downstairs. -/
def Keeps {X : Type} [TopologicalSpace X] (f : X → Z) : Prop :=
  ∀ a : Two Z, Closed a → ExactNear (pull f a) univ → NullSquare a

/-- The identity projection has this property. -/
theorem keeps_id : Keeps id := fun _ ha he ↦ null_of_exact ha he

/-- In particular the mixed-difference class survives on the stage. -/
theorem Keeps.nonexact {X : Type} [TopologicalSpace X] {f : X → Z} (h : Keeps f) :
    ¬ ExactNear (pull f obstruction) univ :=
  fun he ↦ not_nullSquare (h _ obstruction_closed he)

namespace Frame
variable {X J : Type} [TopologicalSpace X] {f : X → Z}
  {S : Labels Bit} {T : Labels J} {a : Two Z} (F : Frame f S T a)

/-- Transport between the chosen binary vertices via the first fine vertex,
then use the second binary vertex on the horizontal edge. -/
def travel (x y : X) : Bit := F.H (S.pick (f y)) x y +
  F.D (S.pick (f x)) (T.pick (f x)) x + F.D (S.pick (f y)) (T.pick (f x)) x

private theorem period_mul (i j : Bit) (k l : J) (x : X) :
    F.period k l x * (i + j) = F.D i k x + F.D j k x + F.D i l x + F.D j l x := by
  have h : ∀ a : Bit, a = 0 ∨ a = 1 := by decide
  unfold period via
  rcases h i with rfl | rfl <;> rcases h j with rfl | rfl <;> grind only

private theorem travel_eq {U : Set X} {x y z : X}
    (hu : PrimitiveOn (pull f a) (F.H (S.pick (f z))) U)
    (hx : x ∈ U) (hy : y ∈ U) (hz : z ∈ U)
    (hc : ∀ i, i = S.pick (f y) ∨ i = S.pick (f z) →
      F.H i x y + F.G (T.pick (f y)) x y =
        F.D i (T.pick (f y)) x + F.D i (T.pick (f y)) y) :
    F.travel y z + F.travel x z + F.travel x y =
      pull f a x y z + F.period (T.pick (f x)) (T.pick (f y)) x *
        (S.pick (f y) + S.pick (f z)) := by
  have h₁ := hc _ (.inl rfl)
  have h₂ := hc _ (.inr rfl)
  rw [period_mul, ← hu x hx y hy z hz]
  unfold travel
  grind only

/-- The adjusted primitive works on the preceding stage. -/
theorem descend [CompactSpace X] [Finite J] (hf : Stage f) :
    ExactNear (pull f (a + F.error hf)) univ := by
  refine ⟨F.travel, fun p _ ↦ ?_⟩
  have ht : ∀ᶠ U in (𝓝 p).smallSets, ∀ x ∈ U, ∀ y ∈ U, ∀ z ∈ U,
      F.period (T.pick (f x)) (T.pick (f y)) x * (S.pick (f y) + S.pick (f z)) =
        F.error hf (f x) (f y) (f z) := by
    by_cases hs : ∀ i, S.Active (f p) i
    · obtain ⟨V, hv, he⟩ := (F.local_period hf hs).exists_mem_of_smallSets
      filter_upwards [eventually_smallSets_subset.mpr (hf.cont.continuousAt (x := p) hv)]
        with U hu x hx y hy z hz
      unfold error
      rw [he (f x) (hu hx) (f y) (hu hy) (f x) (hu hx) x rfl]
    · filter_upwards [(hf.cont.continuousAt.eventually (S.robust (f p))).smallSets]
        with U hu x hx y hy z hz
      have e : S.pick (f y) = S.pick (f z) := by
        by_contra h
        have he := (show ∀ a b : Bit, a ≠ b → ∀ i, i = a ∨ i = b by decide) _ _ h
        apply hs
        intro i
        rcases he i with rfl | rfl
        · exact hu y hy
        · exact hu z hz
      unfold error
      rw [e, show S.pick (f z) + S.pick (f z) = 0 from (show ∀ i : Bit, i + i = 0 by decide) _,
        mul_zero, mul_zero]
  filter_upwards [ht, F.horizontal p, F.correction p,
    (hf.cont.continuousAt.eventually (S.robust (f p))).smallSets,
    (hf.cont.continuousAt.eventually (T.robust (f p))).smallSets]
    with U he hh hc hs hk x hx y hy z hz
  refine (F.travel_eq (hh _ (hs z hz)) hx hy hz ?_).trans
    (congrArg (pull f a x y z + ·) (he x hx y hy z hz))
  intro i hi
  rcases hi with rfl | rfl
  · exact hc _ (hs y hy) _ (hk y hy) x hx y hy
  · exact hc _ (hs z hz) _ (hk y hy) x hx y hy

/-- A primitive on the join would force the square to vanish downstairs. -/
theorem nullSquare [CompactSpace X] [Finite J] (hf : Stage f)
    (hk : Keeps f) (ha : Closed a) (frame : Frame f S T a) : NullSquare a := by
  obtain ⟨hb, he⟩ := (frame.binary hf).closed_null
  have e := null_add (ha.add hb) hb (hk _ (ha.add hb) (frame.descend hf)) he
  have h : a + frame.error hf + frame.error hf = a := by
    funext x y z
    simp only [Pi.add_apply]
    grind only
  rwa [h] at e

end Frame
end TopologyByExample.OpenProblems.Resolved.Gap
