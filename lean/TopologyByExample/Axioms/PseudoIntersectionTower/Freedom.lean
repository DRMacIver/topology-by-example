/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Axioms.PseudoIntersectionTower.Constraints

/-!
# Extending assignments of numbers to vertices

A finite row has named vertices and pairwise lower bounds on the maximum of their values.
At each stage a new vertex is named and a common upper bound drops. The crucial invariant
is freedom to realize every admissible assignment on finitely many named vertices together
with all vertices below the current bound. It is preserved when only part of the finite set
is specified, since the other vertices can take the current bound.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set

namespace TopologyByExample.CardinalCharacteristics.TowerArgument.Assignments

/-- Bounds on the vertex values and on the maximum at the ends of each ordered pair. -/
def Admissible {n : ℕ} (p : Stage → ℕ) (q : Stage → Stage → ℕ) (u : ℕ)
    (E : Set Stage) (t : Table n) : Prop :=
  (∀ i ∈ E, t (p i) ≤ u) ∧ ∀ i ∈ E, ∀ j ∈ E, q i j ≤ max (t (p i)) (t (p j))

/-- The set of allowed tables satisfies the constraints and places no further restrictions
on the indicated vertices or on future vertices below the current bound. -/
structure Free {n : ℕ} (p : Stage → ℕ) (q : Stage → Stage → ℕ) (u : ℕ)
    (K : Set (Table n)) (E : Set Stage) : Prop where
  /-- All the indicated constraints are enforced. -/
  sound : ∀ t ∈ K, Admissible p q u E t
  /-- Every assignment consistent with these constraints occurs. -/
  realize : ∀ r : Table n, Admissible p q u E r → ∃ t ∈ K,
    (∀ i ∈ E, t (p i) = r (p i)) ∧ ∀ v < u, t v = r v

variable {p : Stage → ℕ} {q : Stage → Stage → ℕ} {u v n : ℕ}
  {E F : Set Stage} {K : Set (Table n)} {t r : Table n}

/-- Dropping constraints and raising the bound preserves admissibility. -/
theorem Admissible.restrict (h : Admissible p q u E t) (hF : F ⊆ E) (hu : u ≤ v) :
    Admissible p q v F t :=
  ⟨fun i hi ↦ (h.1 i (hF hi)).trans hu, fun i hi j hj ↦ h.2 i (hF hi) j (hF hj)⟩

/-- Only values on named vertices enter the requirements. -/
theorem Admissible.congr (h : Admissible p q u E r) (he : ∀ i ∈ E, t (p i) = r (p i)) :
    Admissible p q u E t := by
  refine ⟨fun i hi ↦ ?_, fun i hi j hj ↦ ?_⟩
  · rw [he i hi]
    exact h.1 i hi
  rw [he i hi, he j hj]
  exact h.2 i hi j hj

/-- The full set of admissible tables has the required freedom. -/
theorem free_all (p : Stage → ℕ) (q : Stage → Stage → ℕ) (u : ℕ) (E : Set Stage) :
    Free p q u {t : Table n | Admissible p q u E t} E :=
  ⟨fun _ ht ↦ ht, fun r hr ↦ ⟨r, hr, fun _ _ ↦ rfl, fun _ _ ↦ rfl⟩⟩

/-- The extra vertices can be set to the upper bound, leaving the specified ones and all
future vertices untouched. -/
theorem Free.restrict (h : Free p q u K E) (hF : F ⊆ E)
    (hp : InjOn p E) (hb : ∀ i ∈ E, u ≤ p i ∧ p i ≤ n)
    (hq : ∀ i ∈ E, ∀ j ∈ E, q i j ≤ u) : Free p q u K F := by
  classical
  refine ⟨fun t ht ↦ (h.sound t ht).restrict hF le_rfl, fun r hr ↦ ?_⟩
  let A := p '' (E \ F)
  let s := Table.ofFun n (fun w ↦ if w ∈ A then u else r w)
  have he (i) (hi : i ∈ E) (hf : i ∉ F) : s (p i) = u := by
    have hm : p i ∈ A := ⟨i, ⟨hi, hf⟩, rfl⟩
    unfold s
    rw [Table.ofFun_apply (hb _ hi).2, ite_eq_left hm]
    simpa only [ite_eq_left hm] using (hb _ hi).1.trans (hb _ hi).2
  have keep (w) (ha : w ∉ A) : s w = r w := by
    by_cases hw : w ≤ n
    · unfold s
      rw [Table.ofFun_apply hw, ite_eq_right ha]
      simpa only [ite_eq_right ha] using r.le w
    exact ((s.property w).2 (lt_of_not_ge hw)).trans ((r.property w).2 (lt_of_not_ge hw)).symm
  have hf (i) (hi : i ∈ F) : s (p i) = r (p i) := by
    apply keep
    rintro ⟨j, hj, heq⟩
    exact hj.2 (hp hj.1 (hF hi) heq ▸ hi)
  have hs : Admissible p q u E s := by
    refine ⟨fun i hi ↦ ?_, fun i hi j hj ↦ ?_⟩
    · by_cases hif : i ∈ F
      · rw [hf i hif]
        exact hr.1 i hif
      exact (he i hi hif).le
    by_cases hif : i ∈ F
    · by_cases hjf : j ∈ F
      · rw [hf i hif, hf j hjf]
        exact hr.2 i hif j hjf
      rw [he j hj hjf]
      exact (hq i hi j hj).trans (le_max_right _ _)
    rw [he i hi hif]
    exact (hq i hi j hj).trans (le_max_left _ _)
  obtain ⟨t, ht, htE, ht'⟩ := h.realize s hs
  refine ⟨t, ht, fun i hi ↦ (htE i (hF hi)).trans (hf i hi), fun w hw ↦
    (ht' w hw).trans (keep w ?_)⟩
  rintro ⟨i, hi, rfl⟩
  exact hw.not_ge (hb i hi.1).1

/-- Dropping the bound to the position of a new vertex and imposing the enlarged system
preserves freedom, since the old system already allowed arbitrary values there. -/
theorem Free.extend (h : Free p q v K E) (i : Stage) (hi : p i < v) :
    Free p q (p i) (K ∩ {t | Admissible p q (p i) (insert i E) t}) (insert i E) := by
  refine ⟨fun _ ht ↦ ht.2, fun r hr ↦ ?_⟩
  obtain ⟨t, ht, htE, ht'⟩ := h.realize r (hr.restrict (subset_insert _ _) hi.le)
  have he : ∀ j ∈ insert i E, t (p j) = r (p j) :=
    forall_mem_insert.2 ⟨ht' _ hi, htE⟩
  exact ⟨t, ⟨ht, hr.congr he⟩, he, fun w hw ↦ ht' _ (hw.trans hi)⟩

/-- A singleton system is inhabited as soon as its diagonal requirement is small enough. -/
theorem Free.singleton_nonempty {i : Stage} (h : Free p q (p i) K {i}) (hp : p i ≤ n)
    (hq : q i i ≤ p i) : K.Nonempty := by
  let t := Table.ofFun n (fun _ ↦ p i)
  have he : t (p i) = p i := Table.ofFun_apply hp hp
  have ha : Admissible p q (p i) {i} t := by
    simpa only [Admissible, forall_mem_singleton, he, le_refl, max_self, true_and]
  obtain ⟨u, hu, _⟩ := h.realize t ha
  exact ⟨u, hu⟩

end TopologyByExample.CardinalCharacteristics.TowerArgument.Assignments
