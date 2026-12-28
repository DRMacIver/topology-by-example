/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.Octagon.Hub

/-!
# Attaching one more leg to a star

Delete one index, take the star on the remaining indices and attach a
single cylinder to its center. The comparison to the full star is a
continuous bijection between compact Hausdorff spaces.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology
open scoped unitInterval ContinuousMap

namespace TopologyByExample.CWOctagon.Hub

open Bridge

variable {ι : Type} {X : Type} [TopologicalSpace X] {A Y : ι → Type}
  [∀ i, TopologicalSpace (A i)] [∀ i, TopologicalSpace (Y i)]
  (f : ∀ i, C(A i, X)) (g : ∀ i, C(A i, Y i)) (i : ι)

/-- All indices except the one being attached. -/
abbrev Others (i : ι) := {j : ι // j ≠ i}

/-- The attaching map of the remaining leg into the smaller star. -/
def attach : C(A i, Hub (fun j : Others i ↦ f j.val) (fun j ↦ g j.val)) :=
  (base _ _).comp (f i)

/-- Recover the full star by attaching the last leg. -/
def join : C(Bridge (attach f g i) (g i), Hub f g) :=
  desc _ _ (reindex f g (Subtype.val : Others i → ι)) (tip f g i) (leg f g i)
    (fun a ↦ line_zero (collect f) (family g) ⟨i, a⟩)
    (fun a ↦ line_one (collect f) (family g) ⟨i, a⟩)

@[simp]
theorem join_left (p : Hub (fun j : Others i ↦ f j.val) (fun j ↦ g j.val)) :
    join f g i (left p) = reindex f g (Subtype.val : Others i → ι) p := rfl

@[simp]
theorem join_right (y : Y i) : join f g i (right y) = right ⟨i, y⟩ := rfl

@[simp]
theorem join_mid (t : Ioo (0 : I) 1) (a : A i) : join f g i (mid t a) = mid t ⟨i, a⟩ :=
  line_mid _ _ _ _

theorem join_bijective : Bijective (join f g i) := by
  constructor
  · intro x y h
    have h₁ {p} {y : Y i} : reindex f g (Subtype.val : Others i → ι) p ≠ right ⟨i, y⟩ := by
      rcases p with x | ⟨j, b⟩ | ⟨s, j, a⟩ <;> simp only [reindex_left, reindex_right,
        reindex_mid, reduceCtorEq, ne_eq, not_false_eq_true, right.injEq]
      exact fun e ↦ j.property (congrArg Sigma.fst e)
    have h₂ {p} {t : Ioo (0 : I) 1} {a : A i} :
        reindex f g (Subtype.val : Others i → ι) p ≠ mid t ⟨i, a⟩ := by
      rcases p with x | ⟨j, b⟩ | ⟨s, j, c⟩ <;> simp only [reindex_left, reindex_right,
        reindex_mid, reduceCtorEq, ne_eq, not_false_eq_true, mid.injEq]
      exact fun e ↦ j.property (congrArg Sigma.fst e.2)
    cases x <;> cases y <;>
      simp only [join_left, join_right, join_mid, reduceCtorEq, left.injEq, right.injEq,
        mid.injEq] at h ⊢
    · exact reindex_injective f g Subtype.val_injective h
    · exact (h₁ h).elim
    · exact (h₂ h).elim
    · exact (h₁ h.symm).elim
    · exact sigma_mk_injective h
    · exact (h₂ h.symm).elim
    · exact ⟨h.1, sigma_mk_injective h.2⟩
  rintro (x | ⟨j, b⟩ | ⟨s, j, a⟩)
  · exact ⟨left (left x), rfl⟩
  · by_cases h : j = i
    · subst j
      exact ⟨right b, rfl⟩
    exact ⟨left (right ⟨⟨j, h⟩, b⟩), rfl⟩
  by_cases h : j = i
  · subst j
    exact ⟨mid s a, join_mid _ _ _ _ _⟩
  exact ⟨left (mid s ⟨⟨j, h⟩, a⟩), reindex_mid f g Subtype.val ⟨j, h⟩ s a⟩

variable [Finite ι] [CompactSpace X] [T2Space X] [∀ i, CompactSpace (A i)]
  [∀ i, T2Space (A i)] [∀ i, CompactSpace (Y i)] [∀ i, T2Space (Y i)]

/-- Removing one leg expresses the star as a single gluing along that leg. -/
def decomposition : Bridge (attach f g i) (g i) ≃ₜ Hub f g :=
  (Equiv.ofBijective (join f g i) (join_bijective f g i)).toHomeomorphOfContinuousClosed
    (join f g i).continuous (join f g i).continuous.isClosedMap

end TopologyByExample.CWOctagon.Hub
