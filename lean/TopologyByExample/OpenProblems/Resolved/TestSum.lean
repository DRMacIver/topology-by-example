/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.ClosedUnions
public import TopologyByExample.OpenProblems.Resolved.LargeRank
public import TopologyByExample.OpenProblems.QagtPartQ1
public import TopologyByExample.Theorems.PolishSpacesProperties
import TopologyByExample.Operators.Sum
import TopologyByExample.OpenProblems.Resolved.Helpers.TbeOp1242
import TopologyByExample.Theorems.CoveringDimCountableSum
import TopologyByExample.OpenProblems.Resolved.TestSpace

/-!
# A normal space of covering dimension one without large transfinite inductive dimension

The discrete sum of compact Hausdorff spaces of covering dimension at most one whose large inductive
dimensions are unbounded is a normal space of covering dimension at most one which has no
transfinite large inductive dimension.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Topology

namespace TopologyByExample.OpenProblems.Resolved.TestSum

open ClosedUnions

variable {N : ℕ → Type} [∀ n, TopologicalSpace (N n)]

/-- The summand with index `n`. -/
def part (N : ℕ → Type) (n : ℕ) : Set (Σ n, N n) := range (Sigma.mk n)

theorem cut_succ {X : Type} [TopologicalSpace X] {k : ℕ} : ∀ {S : Set X}, Cut k S →
    Cut (k + 1) S := by
  induction k with
  | zero =>
    intro S (h : S = ∅) A B _ _ _
    exact ⟨∅, ∅, isClosed_empty, isClosed_empty, by simp [h], by simp, by simp,
      by simp [Cut]⟩
  | succ k ih =>
    intro S h A B hA hB hAB
    obtain ⟨P, Q, hP, hQ, hPQ, hPB, hQA, hk⟩ := h A B hA hB hAB
    exact ⟨P, Q, hP, hQ, hPQ, hPB, hQA, ih hk⟩

theorem cut_le {X : Type} [TopologicalSpace X] {k l : ℕ} {S : Set X} (h : Cut k S) (hkl : k ≤ l) :
    Cut l S := by
  induction l, hkl using Nat.le_induction with
  | base => exact h
  | succ l _ ih => exact cut_succ ih

/-- A set whose traces on the summands have unbounded large inductive dimension. -/
def Bad (S : Set (Σ n, N n)) : Prop := ∀ d, ∃ n ≥ d, ¬ Cut d (S ∩ part N n)

theorem not_rank_of_bad [∀ n, NormalSpace (N n)] (β : Ordinal.{0}) : ∀ S : Set (Σ n, N n),
    IsClosed S → Bad S → ¬ LargeRank.Rank β S := by
  classical
  induction β using WellFoundedLT.induction with
  | ind β ih =>
    intro S hS hbad hR
    rcases eq_or_ne β 0 with rfl | hβ
    · obtain ⟨n, -, hn⟩ := hbad 0
      exact hn (by simp [hR.eq_empty, Cut])
    let e : ℕ → ℕ := fun n ↦ Nat.findGreatest (fun d ↦ ¬ Cut d (S ∩ part N n)) n
    have hpart : ∀ n, IsClopen (part N n) := fun n ↦ isClopen_range_sigmaMk
    have hAB : ∀ n, ∃ A B : Set (Σ n, N n), IsClosed A ∧ IsClosed B ∧ Disjoint A B ∧
        (1 ≤ e n → ∀ P Q : Set (Σ n, N n), IsClosed P → IsClosed Q → S ∩ part N n ⊆ P ∪ Q →
          Disjoint P B → Disjoint Q A → ¬ Cut (e n - 1) (S ∩ part N n ∩ (P ∩ Q))) := by
      intro n
      by_cases he : 1 ≤ e n
      · have h : ¬ Cut (e n) (S ∩ part N n) :=
          Nat.findGreatest_of_ne_zero (P := fun d ↦ ¬ Cut d (S ∩ part N n)) (n := n) rfl
            (Nat.one_le_iff_ne_zero.1 he)
        obtain ⟨k, hk⟩ : ∃ k, e n = k + 1 := ⟨e n - 1, by omega⟩
        rw [hk] at h ⊢
        change ¬ ∀ A B, _ at h
        push Not at h
        obtain ⟨A, B, hA, hB, hAB, h⟩ := h
        exact ⟨A, B, hA, hB, hAB, fun _ ↦ h⟩
      · exact ⟨∅, ∅, isClosed_empty, isClosed_empty, by simp, fun h ↦ (he h).elim⟩
    choose A B hA hB hAB hstep using hAB
    have hunion : ∀ C : ℕ → Set (Σ n, N n), (∀ n, IsClosed (C n)) →
        IsClosed (⋃ n, C n ∩ (S ∩ part N n)) := by
      intro C hC
      rw [isClosed_sigma_iff]
      intro n
      have : Sigma.mk n ⁻¹' (⋃ n, C n ∩ (S ∩ part N n)) = Sigma.mk n ⁻¹' (C n ∩ S) := by
        ext x
        constructor
        · rintro hx
          obtain ⟨k, hk, hkS, y, hy⟩ := mem_iUnion.1 hx
          cases hy
          exact ⟨hk, hkS⟩
        · exact fun hx ↦ mem_iUnion.2 ⟨n, hx.1, hx.2, x, rfl⟩
      rw [this]
      exact ((hC n).inter hS).preimage continuous_sigmaMk
    have hd : Disjoint (⋃ n, A n ∩ (S ∩ part N n)) (⋃ n, B n ∩ (S ∩ part N n)) := by
      refine disjoint_left.2 fun x hx hx' ↦ ?_
      obtain ⟨n, hn, -, y, rfl⟩ := mem_iUnion.1 hx
      obtain ⟨k, hk, -, z, hz⟩ := mem_iUnion.1 hx'
      cases hz
      exact disjoint_left.1 (hAB n) hn hk
    obtain ⟨U, hU, hAU, hUB⟩ := normal_exists_closure_subset (hunion A hA)
      (hunion B hB).isOpen_compl
      (subset_compl_iff_disjoint_right.2 hd)
    obtain ⟨V, hV, hAV, hVU, γ, hγ, hT⟩ := hR.step (pos_iff_ne_zero.2 hβ) _ U (hunion A hA) hU
      (inter_subset_right.trans hAU)
    refine ih γ hγ _ (LargeRank.isClosed_boundary hS hV) (fun d ↦ ?_) hT
    obtain ⟨n, hn, hd⟩ := hbad (d + 1)
    have he : d + 1 ≤ e n := Nat.le_findGreatest hn hd
    refine ⟨n, by omega, fun h ↦ hstep n (by omega) (closure (S ∩ V) ∩ part N n)
      ((S ∩ part N n) \ V)
      (isClosed_closure.inter (hpart n).1) ((hS.inter (hpart n).1).sdiff hV) (fun x hx ↦ ?_) ?_ ?_
      ((cut_le h (by omega : d ≤ e n - 1)).mono ?_)⟩
    · by_cases hxV : x ∈ V
      · exact Or.inl ⟨subset_closure ⟨hx.1, hxV⟩, hx.2⟩
      · exact Or.inr ⟨hx, hxV⟩
    · refine disjoint_left.2 fun x hx hxB ↦ ?_
      have hxS : x ∈ S := closure_minimal inter_subset_left hS hx.1
      exact hUB (closure_mono (inter_subset_right.trans hVU) hx.1)
        (mem_iUnion.2 ⟨n, hxB, hxS, hx.2⟩)
    · refine disjoint_left.2 fun x hx hxA ↦ hx.2 (hAV ⟨hx.1.1, ?_⟩)
      exact mem_iUnion.2 ⟨n, hxA, hx.1⟩
    · rintro x ⟨⟨hxS, hxn⟩, ⟨h1, -⟩, -, h2⟩
      exact ⟨⟨⟨hxS, h1⟩, h2⟩, hxn⟩

/-- There is a normal space of covering dimension at most one without large inductive dimension,
finite or transfinite. -/
theorem exists_test_sum : ∃ (X : Type) (_ : TopologicalSpace X), NormalSpace X ∧ T1Space X ∧
    TopologyByExample.CoveringDimLe X 1 ∧ (∀ d, ¬ LargeInductiveDimLe d X) ∧
      ∀ β : Ordinal.{0}, ¬ QagtPartQ1.TransfiniteLargeIndLe β X := by
  choose N tN hc h2 h1 hd using Attach.exists_space
  have he : ∀ n, IsClosedEmbedding (Sigma.mk n : N n → Σ n, N n) := fun n ↦
    .sigmaMk
  refine ⟨Σ n, N n, inferInstance, inferInstance, inferInstance, ?_, fun d h ↦ ?_, ?_⟩
  · refine PolishSpaces.coveringDimLe_of_iUnion_isClosed (part N) (fun n ↦ (he n).isClosed_range)
      (eq_univ_of_forall fun x ↦ mem_iUnion.2 ⟨x.1, x.2, rfl⟩) fun n ↦ ?_
    exact PolishSpaces.coveringDimLe_range (he n).isEmbedding (h1 n)
  · exact hd d (Attach.largeInductiveDimLe_of_isClosedEmbedding (he d) h)
  · rintro β ⟨R, hR, h0, hstep⟩
    refine not_rank_of_bad (1 + β) univ isClosed_univ (fun d ↦ ⟨d, le_rfl, fun h ↦ hd d ?_⟩)
      ⟨R, ⟨h0, hstep⟩, hR⟩
    rw [univ_inter] at h
    exact Attach.largeInductiveDimLe_of_isClosedEmbedding
      (Attach.isClosedEmbedding_codRestrict (he d) (he d).isClosed_range fun y ↦ mem_range_self y)
      ((cut_succ_iff (he d).isClosed_range).1 (cut_succ h))

end TopologyByExample.OpenProblems.Resolved.TestSum
