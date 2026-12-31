/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.TwoSidedGap
public import TopologyByExample.Spaces.IdealPointIdeal

/-!
# Mutually polar ideals from a Hausdorff gap

Take the orthogonal ideal to the first side of the gap and then its
own orthogonal. The two resulting ideals test one another exactly and
their members cannot cover all the natural numbers in pairs.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Function Topology

namespace TopologyByExample.Alpha.PolarGap

open TwoSidedGap

/-- The polar of an ideal consists of sets meeting each ideal member
in only finitely many points. -/
def dual (I : IdealPoint.System ℕ) : IdealPoint.System ℕ where
  Small A := ∀ B, I.Small B → (A ∩ B).Finite
  empty := by simp
  single x _ _ := (finite_singleton x).inter_of_left _
  mono h h' B hb := (h' B hb).subset (inter_subset_inter_left _ h)
  union h h' B hb := by rw [union_inter_distrib_right]; exact (h B hb).union (h' B hb)
  countable _ := to_countable _

/-- Sets meeting each first-side layer in only finitely many points. -/
def orth (G : Data) : IdealPoint.System ℕ where
  Small A := ∀ a, (A ∩ G.layer false a).Finite
  empty := by simp
  single x _ := (finite_singleton x).inter_of_left _
  mono h h' a := (h' a).subset (inter_subset_inter_left _ h)
  union h h' a := by rw [union_inter_distrib_right]; exact (h a).union (h' a)
  countable _ := to_countable _

/-- The ideals of omitted isolated points at the two ends. -/
def ends (G : Data) : Bool → IdealPoint.System ℕ
  | false => dual (orth G)
  | true => orth G

variable (G : Data)

theorem first (a : OmegaOne) : (dual (orth G)).Small (G.layer false a) := by
  intro D hd
  rw [inter_comm]
  exact hd a

theorem second (a : OmegaOne) : (orth G).Small (G.layer true a) :=
  fun b ↦ G.cross (by decide : true ≠ false) a b

theorem dual_orth {A : Set ℕ} : (dual (dual (orth G))).Small A ↔ (orth G).Small A := by
  constructor
  · exact fun h a ↦ h _ (first G a)
  · intro h B hb
    rw [inter_comm]
    exact hb _ h

theorem both_finite (A : Set ℕ) (h : ∀ i, (ends G i).Small A) : A.Finite := by
  have h' : (A ∩ A).Finite := h false _ (h true)
  simpa using h'

theorem disjoint_polar (i j : Bool) (h : i ≠ j) (A : Set ℕ)
    (ha : (dual (ends G i)).Small A) : (ends G j).Small A := by
  cases i <;> cases j
  · exact (h rfl).elim
  · exact (dual_orth G).mp ha
  · exact ha
  · exact (h rfl).elim

theorem frechet_test (i : Bool) (A : Set ℕ) (ha : ¬(ends G i).Small A) :
    ∃ B ⊆ A, B.Infinite ∧ (dual (ends G i)).Small B := by
  cases i with
  | false =>
    change ¬∀ B, (orth G).Small B → (A ∩ B).Finite at ha
    obtain ⟨B,hb⟩ := not_forall.mp ha
    obtain ⟨hb,hh⟩ := not_imp.mp hb
    exact ⟨_,inter_subset_left,hh,(dual_orth G).mpr ((orth G).mono inter_subset_right hb)⟩
  | true =>
    change ¬∀ a, (A ∩ G.layer false a).Finite at ha
    obtain ⟨a,h⟩ := not_forall.mp ha
    exact ⟨_,inter_subset_left,h,(dual (orth G)).mono inter_subset_right (first G a)⟩

theorem inseparable {A B : Set ℕ} (ha : (ends G false).Small A) (hb : (ends G true).Small B)
    (h : ∀ n, n ∈ A ∨ n ∈ B) : False := by
  apply G.gap A
  intro a
  refine ⟨?_,ha _ (second G a)⟩
  have h' : (B ∩ G.layer false a).Finite := hb a
  exact h'.subset fun n hn ↦ ⟨(h n).resolve_left hn.2,hn.1⟩

end TopologyByExample.Alpha.PolarGap
