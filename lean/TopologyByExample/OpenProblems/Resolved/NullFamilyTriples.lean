/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module


public import TopologyByExample.OpenProblems.HoustonAndNadlerContinua
import Mathlib.Tactic

/-!
# Null families in separable monotonically normal spaces

Let `C` be a null family of sets in a separable monotonically normal Hausdorff space in which
different points have neighbourhoods with disjoint closures. Then only countably many members of `C`
have three points or more. This answers a question of Nikiel (Houston Problem Book, Problem 212). A
paper of Nikiel and Treybig on null families of subsets of monotonically normal compacta (Colloquium
Mathematicum, 1996) treats the same subject; the proof below is a direct one.

Choose three points in each such member `F`, and neighbourhoods of these points with disjoint
closures. For uncountably many `F` the sets which the operator of monotone normality assigns to the
three points contain the same three points of a countable dense set. So for two such members `F`,
`F'` and each of the three positions, either the point of `F` lies in the neighbourhood of the point
of `F'`, or conversely. Two positions have the same direction. But only finitely many members meet
two of the three neighbourhoods given for `F`, and a function assigning a finite set to each
element of an uncountable set has a free pair.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

open Set Function Topology TopologicalSpace
open scoped Cardinal

namespace TopologyByExample.OpenProblems.Resolved.NullFamilyTriples

/-- A relation on an uncountable set with finite sections omits a pair in both directions. -/
private theorem exists_free {S : Type*} {T : Set S} (hT : ¬ T.Countable) {R : S → S → Prop}
    (hR : ∀ t, {s | R t s}.Finite) : ∃ s ∈ T, ∃ t ∈ T, ¬ R s t ∧ ¬ R t s := by
  have hinf : T.Infinite := fun h ↦ hT h.countable
  obtain ⟨D, hDT, hDi, hDc⟩ : ∃ D ⊆ T, D.Infinite ∧ D.Countable := by
    let f := hinf.natEmbedding
    exact ⟨range fun n ↦ (f n : S), range_subset_iff.2 fun n ↦ (f n).property,
      infinite_range_of_injective (Subtype.val_injective.comp f.injective), countable_range _⟩
  have h1 : (⋃ t ∈ D, {s | R t s}).Countable := hDc.biUnion fun t _ ↦ (hR t).countable
  obtain ⟨s, hs, hs'⟩ : ∃ s ∈ T, s ∉ ⋃ t ∈ D, {s | R t s} := by
    by_contra! h
    exact hT (h1.mono h)
  obtain ⟨t, ht, ht'⟩ := hDi.exists_notMem_finite (hR s)
  exact ⟨s, hs, t, hDT ht, ht', fun h ↦ hs' (mem_iUnion₂.2 ⟨t, ht, h⟩)⟩

/-- The three points and their neighbourhoods. -/
private theorem exists_points {X : Type} [TopologicalSpace X] [T25Space X] {F : Set X}
    (hF : (3 : Cardinal.{0}) ≤ #F) : ∃ (p : Fin 3 → X) (A : Fin 3 → Set X),
      ∀ i, p i ∈ F ∧ IsOpen (A i) ∧ p i ∈ A i ∧ ∀ j, i ≠ j →
        Disjoint (closure (A i)) (closure (A j)) := by
  obtain ⟨q⟩ : Nonempty (Fin 3 ↪ F) := by
    rw [← Cardinal.le_def, Cardinal.mk_fin]
    exact_mod_cast hF
  let p : Fin 3 → X := fun i ↦ q i
  have hp : ∀ i j, i ≠ j → p i ≠ p j := fun i j hij h ↦ hij (q.injective (Subtype.ext h))
  have h1 : ∀ i j, ∃ U V : Set X, IsOpen U ∧ p i ∈ U ∧ IsOpen V ∧ p j ∈ V ∧
      (i ≠ j → Disjoint (closure U) (closure V)) := fun i j ↦ by
    by_cases hij : i = j
    · exact ⟨univ, univ, isOpen_univ, mem_univ _, isOpen_univ, mem_univ _, fun h ↦ (h hij).elim⟩
    · obtain ⟨U, hU, hUo, V, hV, hVo, h⟩ := exists_open_nhds_disjoint_closure (hp i j hij)
      exact ⟨U, V, hUo, hU, hVo, hV, fun _ ↦ h⟩
  choose U V hU hpU hV hpV hUV using h1
  refine ⟨p, fun i ↦ (⋂ j, U i j) ∩ ⋂ j, V j i, fun i ↦ ⟨?_, ?_, ?_, fun j hij ↦ ?_⟩⟩
  · exact (q i).property
  · exact (isOpen_iInter_of_finite fun j ↦ hU i j).inter (isOpen_iInter_of_finite fun j ↦ hV j i)
  · exact ⟨mem_iInter.2 fun j ↦ hpU i j, mem_iInter.2 fun j ↦ hpV j i⟩
  · exact (hUV i j hij).mono
      (closure_mono (inter_subset_left.trans (iInter_subset _ j)))
      (closure_mono (inter_subset_right.trans (iInter_subset _ i)))

/-- In a separable, zero-dimensional, compact monotonically normal space each null family of
pairwise disjoint closed sets has at most countably many members with at least three points. -/
public theorem op3615 :
    HoustonAndNadlerContinua.NikielSeparableZeroDimCompactMnNullFamilyCountableTriples := by
  intro X _ _ _ _ _ ⟨_, H, hH, hHH⟩ C _ _ hC
  by_contra hcon
  let S : Type := {F // F ∈ C ∧ (3 : Cardinal.{0}) ≤ #F}
  choose p A hA using fun s : S ↦ exists_points s.property.2
  have : Nonempty X := by
    obtain ⟨F, hF⟩ : {F ∈ C | (3 : Cardinal.{0}) ≤ #F}.Nonempty := by
      by_contra h
      exact hcon (by rw [not_nonempty_iff_eq_empty.1 h]; exact countable_empty)
    exact ⟨p ⟨F, hF⟩ 0⟩
  have h1 : ∀ (s : S) i, ∃ n, denseSeq X n ∈ H (p s i) (A s i) := fun s i ↦ by
    exact (denseRange_denseSeq X).exists_mem_open (hH _ _ (hA s i).2.1 (hA s i).2.2.1).1
      ⟨_, (hH _ _ (hA s i).2.1 (hA s i).2.2.1).2⟩
  choose d hd using h1
  obtain ⟨c, hc⟩ : ∃ c : Fin 3 → ℕ, ¬ {s | d s = c}.Countable := by
    by_contra! h
    refine hcon ?_
    have h2 : (univ : Set S).Countable :=
      (countable_iUnion h).mono fun s _ ↦ mem_iUnion.2 ⟨d s, rfl⟩
    exact (h2.image Subtype.val).mono fun F hF ↦
      mem_image_of_mem Subtype.val (mem_univ (⟨F, hF⟩ : S))
  obtain ⟨s, hs, t, ht, hst, hts⟩ := exists_free hc
    (R := fun t s ↦ ∃ i j, i ≠ j ∧ p s i ∈ A t i ∧ p s j ∈ A t j) fun t ↦ by
      have h2 : {s : S | ∃ i j, i ≠ j ∧ p s i ∈ A t i ∧ p s j ∈ A t j} ⊆
          ⋃ i, ⋃ j, {s | i ≠ j ∧ p s i ∈ A t i ∧ p s j ∈ A t j} := fun s ⟨i, j, h⟩ ↦
        mem_iUnion₂.2 ⟨i, j, h⟩
      refine (finite_iUnion fun i ↦ finite_iUnion fun j ↦ ?_).subset h2
      by_cases hij : i = j
      · simp [hij]
      have h3 := hC {(closure (A t i))ᶜ, (closure (A t j))ᶜ}
        (by rintro _ (rfl | rfl) <;> exact isClosed_closure.isOpen_compl) (by
          rw [sUnion_pair, ← compl_inter, ((hA t i).2.2.2 j hij).inter_eq, compl_empty])
      refine (h3.preimage (f := (Subtype.val : S → Set X)) Subtype.val_injective.injOn).subset ?_
      rintro s ⟨-, hi, hj⟩
      refine ⟨s.property.1, ?_⟩
      rintro _ (rfl | rfl) h
      · exact h (hA s i).1 (subset_closure hi)
      · exact h (hA s j).1 (subset_closure hj)
  have key : ∀ i, p s i ∈ A t i ∨ p t i ∈ A s i := fun i ↦
    hHH _ _ _ _ (hA s i).2.1 (hA s i).2.2.1 (hA t i).2.1 (hA t i).2.2.1
      ⟨denseSeq X (c i), by
        have := hd s i
        rwa [show d s = c from hs] at this, by
        have := hd t i
        rwa [show d t = c from ht] at this⟩
  have h01 : (0 : Fin 3) ≠ 1 := by decide
  have h02 : (0 : Fin 3) ≠ 2 := by decide
  have h12 : (1 : Fin 3) ≠ 2 := by decide
  push Not at hst hts
  rcases key 0 with h0 | h0 <;> rcases key 1 with h1 | h1 <;> rcases key 2 with h2 | h2
  · exact hts _ _ h01 h0 h1
  · exact hts _ _ h01 h0 h1
  · exact hts _ _ h02 h0 h2
  · exact hst _ _ h12 h1 h2
  · exact hts _ _ h12 h1 h2
  · exact hst _ _ h02 h0 h2
  · exact hst _ _ h01 h0 h1
  · exact hst _ _ h01 h0 h1

end TopologyByExample.OpenProblems.Resolved.NullFamilyTriples
