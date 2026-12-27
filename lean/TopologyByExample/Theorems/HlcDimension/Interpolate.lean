/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.HlcDimension.Countable
import Mathlib.Order.Lattice.Nat
import Mathlib.Tactic.TypeStar

/-!
# Closed interpolation under countable separation

Clip each of a sequence of closed neighborhoods of a separated set
by an increasing finite list of sides. The union with the original set
is still separated. Each exterior point can be separated from the tail
all at once, then from the finitely many remaining pieces.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology

namespace TopologyByExample.HlcDimension

open TopologicalSpace
open scoped Function
open Filter

variable {X : Type*} [TopologicalSpace X] {A B : Set X} {𝓑 : Set (Set X)}

/-- The least set containing the given set and separated from exterior points. -/
def hull (A : Set X) : Set X :=
  {x | ∀ K : Set X, Separated K → A ⊆ K → x ∈ K}

theorem subset_hull : A ⊆ hull A := fun _ hx _ _ hk ↦ hk hx

theorem hull_minimal (hab : A ⊆ B) (hb : Separated B) : hull A ⊆ B :=
  fun _ h ↦ h B hb hab

theorem hull_separated (A : Set X) : Separated (hull A) := by
  apply separated_of_supersets
  intro x hx
  by_contra hn
  exact hx fun K hk ha ↦ by_contra fun he ↦ hn ⟨K, hk, hull_minimal ha hk, he⟩

private theorem finite_clip {U : ℕ → Set X} (h : ∀ i, Separated (U i)) (n : ℕ) :
    Separated (⋂ i < n, U i) := by
  induction n with
  | zero => simpa using (Separated.univ (X := X))
  | succ n ih =>
    rw [biInter_lt_succ]
    exact ih.inter (h n)

private theorem finite_neighborhood {U : ℕ → Set X} (h : ∀ i, IsOpen (U i) ∧ A ⊆ U i)
    (n : ℕ) : A ⊆ interior (⋂ i < n, closure (U i)) := by
  induction n with
  | zero => simp
  | succ n ih =>
    rw [biInter_lt_succ, interior_inter]
    exact subset_inter ih ((h n).2.trans (interior_maximal subset_closure (h n).1))

variable [SecondCountableTopology X]

/-- A separated set inside an open set admits a separated closed neighborhood
still contained in the open set. -/
theorem SeparatorBasis.interpolate (h : SeparatorBasis 𝓑) (ha : Separated A)
    (hb : IsOpen B) (hab : A ⊆ B) :
    ∃ E : Set X, Separated E ∧ A ⊆ interior E ∧ E ⊆ B := by
  rcases A.eq_empty_or_nonempty with rfl | hne
  · exact ⟨∅, Separated.empty, empty_subset _, empty_subset _⟩
  obtain ⟨U, hu, hex⟩ := ha.sequence
  obtain ⟨K, hk, hc⟩ := h.sequence hne hb hab
  let T (n : ℕ) := K n ∩ ⋂ i < n, closure (U i)
  have hs (i : ℕ) := h.separated_closure (hu i).1
  have ht (n : ℕ) : Separated (T n) :=
    (h.separated (hk n).1).inter (finite_clip hs n)
  refine ⟨A ∪ ⋃ n, T n, ?_, ?_, union_subset hab
    (iUnion_subset fun n ↦ inter_subset_left.trans (hk n).2)⟩
  · apply separated_of_supersets
    intro x hx
    obtain ⟨i, hi⟩ := hex x fun hm ↦ hx (Or.inl hm)
    refine ⟨_, (hs i).union (separated_finite ht (i + 1)), ?_, ?_⟩
    · rintro y (hy | hy)
      · exact Or.inl (subset_closure ((hu i).2 hy))
      obtain ⟨n, hn⟩ := mem_iUnion.mp hy
      rcases le_or_gt n i with he | he
      · exact Or.inr (mem_iUnion₂.mpr ⟨n, Nat.lt_succ_of_le he, hn⟩)
      · exact Or.inl (mem_iInter₂.mp hn.2 i he)
    · rintro (he | he)
      · exact hi he
      obtain ⟨n, _, hn⟩ := mem_iUnion₂.mp he
      exact hx (Or.inr (mem_iUnion.mpr ⟨n, hn⟩))
  · intro x hx
    obtain ⟨n, hn⟩ := hc x hx
    apply interior_mono ((subset_iUnion T n).trans subset_union_right)
    unfold T
    rw [interior_inter]
    exact ⟨hn, finite_neighborhood (fun i ↦ ⟨(hu i).1.1, (hu i).2⟩) n hx⟩

end TopologyByExample.HlcDimension
