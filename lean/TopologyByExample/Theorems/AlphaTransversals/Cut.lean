/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaTransversals.Limit
public import TopologyByExample.Theorems.AlphaTransversals.Meet
public import TopologyByExample.Theorems.AlphaTransversals.FourthGap
public import TopologyByExample.Theorems.AlphaTiming.Implications

/-!
# Prescribing a finite cutoff and the tree condition independently

If the last successful stage is n, the next power and the tree rule
may both fail. Use the direct sum of their ideals. Homogeneity of
stage n shows that this sum still does not reduce to stage n.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set TallIdeal Cardinal

namespace TopologyByExample.Alpha.Timing

open Choice CardinalCharacteristics

variable {X : Type*} [TopologicalSpace X] {x : X} {n : ℕ} (e : ℕ ≃ List ℕ)

/-- A positive restriction of the tree ideal still tests the whole ideal.
Prepend a stem and extend each node to one of the prescribed nodes. -/
theorem homogeneous_nwd : Homogeneous (nwd e) := by
  intro S hs
  obtain ⟨v, hv⟩ := (not_mem_nwd e).mp hs
  choose f hf he using fun n ↦ hv (e n ++ v) ⟨e n, rfl⟩
  refine ⟨f, hf, fun A ha w ↦ ?_⟩
  obtain ⟨_, ⟨u, rfl⟩, hu⟩ := ha (w ++ v)
  refine ⟨u ++ w, ⟨u, rfl⟩, ?_⟩
  rintro i hi ⟨t, ht⟩
  apply hu _ hi
  refine List.IsSuffix.trans ⟨t, ?_⟩ (he i)
  rw [← List.append_assoc u, ← List.append_assoc t, ht]

private theorem cut_of_adjacent (hs : Static x (· ∉ stage n))
    (hn : ¬ Static x (· ∉ stage (n + 1))) (m : ℕ) :
    Static x (· ∉ stage m) ↔ m ≤ n :=
  ⟨fun hm ↦ le_of_not_gt fun he ↦ hn (static_stage_mono he hm),
    fun he ↦ static_stage_mono he hs⟩

private theorem last_without_tree (h : pseudoIntersectionNumber = 𝔠) (n : ℕ) :
    ∃ (Y : Type) (_ : TopologicalSpace Y) (y : Y), Model y ∧ Static y (· ∉ stage n) ∧
      ¬ Static y (· ∉ stage (n + 1)) ∧ ¬ Static y (· ∉ nwd e) := by
  obtain ⟨L, hl, h₁, h₂, hk⟩ := meet_ideals (law_stage (n + 1)) (law_nwd e)
  have hn : ¬ Below L (stage n) := by
    rw [hk _ (law_stage n) (homogeneous_stage n)]
    exact not_or.mpr ⟨not_below_previous _, nwd_not_below_stage _ _⟩
  obtain ⟨Y, t, y, hy, hs, he⟩ := separate_family h hl (F := fun _ ↦ stage n)
    (fun _ ↦ law_stage n) (fun _ ↦ hn)
  exact ⟨Y, t, y, hy, hs ∅ y, fun hp ↦ he (static_of_below hl (law_stage _) h₁ hp),
    fun hp ↦ he (static_of_below hl (law_nwd _) h₂ hp)⟩

/-- At a single point one may choose the last successful finite power
and the truth value of the tree rule independently. -/
theorem finite_cut (h : pseudoIntersectionNumber = 𝔠) (n : ℕ) (Q : Prop) :
    ∃ (Y : Type) (_ : TopologicalSpace Y) (y : Y), Model y ∧ ¬ Selects .two y ∧
      (∀ m, Static y (· ∉ stage m) ↔ m ≤ n) ∧ (Static y (· ∉ nwd e) ↔ Q) := by
  by_cases hq : Q
  · obtain ⟨Y, t, y, hy, -, ht⟩ := leastHit h (law_stage (n + 1))
      (tall_fubini (law_stage n)) (stable_stage (n + 1))
    have eq {J} (hj : Law J) := ht.static_iff (law_stage (n + 1)) hj
    have hn := ht.joint.failure
    exact ⟨Y, t, y, hy, fun h₂ ↦ hn (static_of_two (law_stage _) h₂),
      cut_of_adjacent ((eq (law_stage n)).mpr (not_below_previous n)) hn,
      iff_of_true ((eq (law_nwd e)).mpr (nwd_incomparable e n).2) hq⟩
  obtain ⟨Y, t, y, hy, hs, hn, he⟩ := last_without_tree e h n
  exact ⟨Y, t, y, hy, fun h₂ ↦ hn (static_of_two (law_stage _) h₂),
    cut_of_adjacent hs hn, iff_of_false he hq⟩

end TopologyByExample.Alpha.Timing
