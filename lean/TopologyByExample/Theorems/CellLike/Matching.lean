/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CellLike.BaseBasis

/-!
# Replacing targets of a matching by boundaries

A matching of standard products prescribes pairs of bidegrees. If each
source has the expected leading boundary, up to other sources of that
bidegree, the boundaries can serve as the actual target representatives.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open CategoryTheory CategoryTheory.ConcreteCategory Simplicial Function

namespace TopologyByExample.CellLike

open MonoidalCategory CartesianMonoidalCategory

open Finset

variable {B E X : SSet.{0}} {f : E ⟶ B} {C : Charts f X}
  {I J : Type*} {V : Family X I} {U : Family B J} {L : Lifts C V}

/-- A matching on pairs of base and fibre indices. -/
structure Matching (U : Family B J) (V : Family X I) where
  /-- Sources. -/
  source : J × I → Prop
  /-- Destination of a source, arbitrary elsewhere. -/
  dest : J × I → J × I
  inj : ∀ ⦃i j⦄, source i → source j → dest i = dest j → i = j
  target : ∀ ⦃i⦄, source i → ¬source (dest i)
  degree : ∀ ⦃i⦄, source i →
    U.deg (dest i).1 + V.deg (dest i).2 = U.deg i.1 + V.deg i.2 + 1
  jump : ∀ ⦃i⦄, source i → U.deg i.1 + 2 ≤ U.deg (dest i).1

namespace Matching

variable (M : Matching U V) {i j : J × I}

/-- Indices which are paired targets. -/
def Target (i : J × I) : Prop := ∃ j, M.source j ∧ M.dest j = i

/-- Indices outside the matching. -/
def Free (i : J × I) : Prop := ¬M.source i ∧ ¬M.Target i

theorem source_not_target (h : M.source i) : ¬M.Target i := by
  rintro ⟨j, hj, rfl⟩
  exact M.target hj h

/-- Geometric compatibility of the matching with the chosen fibre extensions. -/
structure Compatible (L : Lifts C V) : Prop where
  weight : ∀ ⦃i⦄, M.source i → W f (U.deg (M.dest i).1) (d (L.product U i))
  cycle : ∀ ⦃i⦄, M.Free i → d (L.product U i) = 0
  leading : ∀ ⦃i⦄, M.source i → ∃ s, Lifts.At U V (U.deg (M.dest i).1) (V.deg (M.dest i).2) s ∧
    (∀ j ∈ s, M.source j) ∧ EqF f (U.deg (M.dest i).1) (U.deg (M.dest i).1 - 1)
      (d (L.product U i)) (L.product U (M.dest i) + ∑ j ∈ s, L.product U j)

/-- Replace the target of each pair by the differential of its source. -/
def term (L : Lifts C V) (i : J × I) : Co E := by
  classical
  exact if h : M.Target i then d (L.product U h.choose) else L.product U i

theorem term_dest (h : M.source i) :
    M.term L (M.dest i) = d (L.product U i) := by
  classical
  have ht : M.Target (M.dest i) := ⟨i, h, rfl⟩
  rw [term, dite_eq_left ht, M.inj ht.choose_spec.1 h ht.choose_spec.2]

theorem term_of_not_target (h : ¬M.Target i) :
    M.term L i = L.product U i := by
  classical
  rw [term, dite_eq_right h]

namespace Compatible

variable {M} (h : M.Compatible L)

include h in
theorem weight_term (i : J × I) : W f (U.deg i.1) (M.term L i) := by
  by_cases hi : M.Target i
  · obtain ⟨j, hj, rfl⟩ := hi
    rw [M.term_dest hj]
    exact h.weight hj
  · rw [M.term_of_not_target hi]
    exact L.product_weight U i

include h in
theorem cycle_term (hi : ¬M.source i) : d (M.term L i) = 0 := by
  by_cases ht : M.Target i
  · obtain ⟨j, hj, rfl⟩ := ht
    rw [M.term_dest hj, d_d]
  · rw [M.term_of_not_target ht]
    exact h.cycle ⟨hi, ht⟩

/-- The resolution furnished by a compatible matching. -/
def resolution : Resolution f (J × I) where
  term := M.term L
  deg i := U.deg i.1 + V.deg i.2
  wt i := U.deg i.1
  source := M.source
  dest := M.dest
  le _ := Nat.le_add_right _ _
  pure i := by
    by_cases hi : M.Target i
    · obtain ⟨j, hj, rfl⟩ := hi
      rw [M.term_dest hj, M.degree hj]
      exact (L.product_normal U j).pure.d
    · rw [M.term_of_not_target hi]
      exact (L.product_normal U i).pure
  weight := h.weight_term
  inj := M.inj
  target := M.target
  degree := M.degree
  jump := M.jump
  boundary i hi := by rw [M.term_of_not_target (M.source_not_target hi), M.term_dest hi]
  cycle _ := h.cycle_term

theorem adapted : Adapted L U h.resolution where
  deg _ := rfl
  wt _ := rfl
  triangular := by
    refine ⟨fun _ hi ↦ M.term_of_not_target (M.source_not_target hi), ?_⟩
    intro i
    by_cases hi : M.Target i
    · obtain ⟨j, hj, rfl⟩ := hi
      obtain ⟨s, hs, hs', he⟩ := h.leading hj
      refine ⟨s, ?_, hs', ?_⟩
      · exact fun i hi ↦ ⟨congrArg₂ (· + ·) (hs i hi).1 (hs i hi).2, (hs i hi).1⟩
      · rw [← M.term_dest hj] at he
        exact he
    · refine ⟨∅, by simp [Resolution.Level], by simp, EqF.of_eq ?_⟩
      rw [sum_empty, add_zero]
      exact M.term_of_not_target hi

theorem permanent_basis (hV : V.Basis) (hF : V.LocallyFinite) (hU : U.Basis) :
    h.resolution.permanent.Basis := h.adapted.permanent_basis hV hF hU

end Compatible

end Matching

end TopologyByExample.CellLike
