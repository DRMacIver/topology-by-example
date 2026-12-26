/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.Splits
public import TopologyByExample.OpenProblems.Resolved.GeneralPosition
import Mathlib.Tactic

/-!
# Two sequences of partitions in general position

In a one-dimensional compact metrizable space with countably many closed zero-dimensional sets
there are two sequences of partitions, each separating all pairs of disjoint closed sets, such that
the partitions avoid the given zero-dimensional sets and the partitions of the first sequence are
disjoint from those of the second one.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Resolved.Separators

open ClosedUnions

variable {X : Type} [TopologicalSpace X] [CompactSpace X] [MetrizableSpace X]

/-- A sequence of partitions in general position to countably many closed sets. -/
theorem exists_sequence {ι : Type} [Countable ι] {Z : ι → Set X} (hZ : ∀ j, IsClosed (Z j))
    {n : ι → ℕ} (hn : ∀ j, Cut (n j + 1) (Z j)) :
    ∃ P : ℕ → Bool → Set X, (∀ i b, IsClosed (P i b)) ∧ (∀ i, P i true ∪ P i false = univ) ∧
      (∀ i j, Cut (n j) (Z j ∩ (P i true ∩ P i false))) ∧
      ∀ A C : Set X, IsClosed A → IsClosed C → Disjoint A C →
        ∃ i, Disjoint (P i true) C ∧ Disjoint (P i false) A := by
  let _ : MetricSpace X := metrizableSpaceMetric X
  obtain ⟨u, hu⟩ := exists_dense_seq C(X, ℝ)
  choose P Q hP hQ hPQ hPC hQA hPQn using fun i ↦ GeneralPosition.exists_partition hZ hn
    (A := {x | u i x ≤ 1 / 4}) (C := {x | 3 / 4 ≤ u i x})
    (isClosed_le (by fun_prop) continuous_const) (isClosed_le continuous_const (by fun_prop))
    (disjoint_left.2 fun x hx hx' ↦ by
      have h1 : u i x ≤ 1 / 4 := hx
      have h2 : 3 / 4 ≤ u i x := hx'
      linarith)
  refine ⟨fun i b ↦ cond b (P i) (Q i), fun i b ↦ ?_, hPQ, hPQn, fun A C hA hC hAC ↦ ?_⟩
  · cases b
    · exact hQ i
    · exact hP i
  obtain ⟨h, hhA, hhC, -⟩ := exists_continuous_zero_one_of_isClosed hA hC hAC
  obtain ⟨i, hi⟩ := hu.exists_dist_lt h (ε := 1 / 4) (by norm_num)
  have hclose : ∀ x, |h x - u i x| < 1 / 4 := fun x ↦
    (ContinuousMap.dist_apply_le_dist x).trans_lt hi
  refine ⟨i, (hPC i).mono_right fun x hx ↦ ?_, (hQA i).mono_right fun x hx ↦ ?_⟩
  · have h1 := abs_lt.1 (hclose x)
    have h2 : h x = 1 := hhC hx
    change 3 / 4 ≤ u i x
    linarith
  · have h1 := abs_lt.1 (hclose x)
    have h2 : h x = 0 := hhA hx
    change u i x ≤ 1 / 4
    linarith

theorem cut_one_singleton (x : X) : Cut 1 ({x} : Set X) :=
  (Splits.cut_one_iff isClosed_singleton).2 isTotallyDisconnected_singleton

/-- Two sequences of partitions in general position. -/
theorem exists_separators (hX : Cut 2 (univ : Set X)) {E : Type} [Countable E] {om : E → Set X}
    (hom : ∀ e, IsClosed (om e)) (hom' : ∀ e, Cut 1 (om e)) {D : Set X} (hD : D.Countable) :
    ∃ P : Bool → ℕ → Bool → Set X, (∀ s n b, IsClosed (P s n b)) ∧
      (∀ s n, P s n true ∪ P s n false = univ) ∧
      (∀ s (A B : Set X), IsClosed A → IsClosed B → Disjoint A B →
        ∃ n, Disjoint (P s n true) B ∧ Disjoint (P s n false) A) ∧
      (∀ s n, Cut 1 (P s n true ∩ P s n false)) ∧
      (∀ s n e, Disjoint (om e) (P s n true ∩ P s n false)) ∧
      (∀ n m, Disjoint (P true n true ∩ P true n false) (P false m true ∩ P false m false)) ∧
      ∀ s n, ∀ x ∈ D, x ∉ P s n true ∩ P s n false := by
  have := hD.to_subtype
  let Z1 : Unit ⊕ (E ⊕ D) → Set X := Sum.elim (fun _ ↦ univ) (Sum.elim om fun x ↦ {x.val})
  let n1 : Unit ⊕ (E ⊕ D) → ℕ := Sum.elim (fun _ ↦ 1) fun _ ↦ 0
  obtain ⟨P, hP, hPu, hPc, hPs⟩ := exists_sequence (Z := Z1) (n := n1) (by
    rintro (_ | e | x)
    · exact isClosed_univ
    · exact hom e
    · exact isClosed_singleton) (by
    rintro (_ | e | x)
    · exact hX
    · exact hom' e
    · exact cut_one_singleton _)
  have hPc1 (i) : Cut 1 (P i true ∩ P i false) := by simpa [Z1, n1] using hPc i (.inl ())
  let Z2 : (Unit ⊕ (E ⊕ D)) ⊕ ℕ → Set X := Sum.elim Z1 fun i ↦ P i true ∩ P i false
  let n2 : (Unit ⊕ (E ⊕ D)) ⊕ ℕ → ℕ := Sum.elim n1 fun _ ↦ 0
  obtain ⟨Q, hQ, hQu, hQc, hQs⟩ := exists_sequence (Z := Z2) (n := n2) (by
    rintro ((_ | e | x) | i)
    · exact isClosed_univ
    · exact hom e
    · exact isClosed_singleton
    · exact (hP i _).inter (hP i _)) (by
    rintro ((_ | e | x) | i)
    · exact hX
    · exact hom' e
    · exact cut_one_singleton _
    · exact hPc1 i)
  have hQc1 (i) : Cut 1 (Q i true ∩ Q i false) := by
    simpa [Z1, n1, Z2, n2] using hQc i (.inl (.inl ()))
  refine ⟨fun s ↦ cond s P Q, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩
  · rintro (_ | _)
    exacts [hQ, hP]
  · rintro (_ | _)
    exacts [hQu, hPu]
  · rintro (_ | _)
    exacts [hQs, hPs]
  · rintro (_ | _)
    exacts [hQc1, hPc1]
  · rintro (_ | _) n e
    · exact disjoint_iff_inter_eq_empty.2 (hQc n (.inl (.inr (.inl e))))
    · exact disjoint_iff_inter_eq_empty.2 (hPc n (.inr (.inl e)))
  · exact fun n m ↦ disjoint_iff_inter_eq_empty.2 (hQc m (.inr n))
  · rintro (_ | _) n x hx h
    · exact (show ({x} ∩ _ : Set X) = ∅ from hQc n (.inl (.inr (.inr ⟨x, hx⟩)))).le ⟨rfl, h⟩
    · exact (show ({x} ∩ _ : Set X) = ∅ from hPc n (.inr (.inr ⟨x, hx⟩))).le ⟨rfl, h⟩

end TopologyByExample.OpenProblems.Resolved.Separators
