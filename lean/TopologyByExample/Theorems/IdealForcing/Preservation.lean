/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.IdealForcing.SelectiveBorelTest

/-!
# Borel tests for generation of an ultrafilter

The pair test implies the unrestricted subset test for every free
ultrafilter. On Cantor space the meagre ideal fails the latter test,
even though selective ultrafilters pass the test on families of members.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Function Topology TopologicalSpace MeasureTheory

namespace TopologyByExample.IdealForcing

variable {X : Type} [TopologicalSpace X] {I : Set (Set X)} {U : Ultrafilter ℕ}

/-- Local Borel formulation of generation of an ultrafilter. Any Borel
family of subsets is allowed, with no restriction on the range. -/
@[expose] def PreservesUltrafilter (I : Set (Set X)) (U : Ultrafilter ℕ) : Prop :=
  ∀ B : Set X, IsBorelSet B → B ∉ I →
    ∀ f : X → Set ℕ, (∀ n, IsBorelSet {x | n ∈ f x}) →
      ∃ A ∈ U, ∃ K : Set X, IsBorelSet K ∧ K ⊆ B ∧ K ∉ I ∧
        ((∀ x ∈ K, A ⊆ f x) ∨ (∀ x ∈ K, Disjoint A (f x)))

/-- Local Borel formulation of generation of a Ramsey ultrafilter. The
refinement, homogeneous set and colour work for all pairs at once. -/
@[expose] def PreservesRamsey (I : Set (Set X)) (U : Ultrafilter ℕ) : Prop :=
  ∀ B : Set X, IsBorelSet B → B ∉ I →
    ∀ f : X → ℕ → ℕ → Bool, (∀ i j, IsBorelSet {x | f x i j = true}) →
      ∃ A ∈ U, ∃ K : Set X, IsBorelSet K ∧ K ⊆ B ∧ K ∉ I ∧
        ∃ e : Bool, ∀ x ∈ K, ∀ i ∈ A, ∀ j ∈ A, i < j → f x i j = e

/-- Colour a pair by its smaller member. -/
theorem PreservesRamsey.ultrafilter (h : PreservesRamsey I U)
    (hu : (U : Filter ℕ) ≤ cofinite) : PreservesUltrafilter I U := by
  classical
  intro B hb hp f hf
  obtain ⟨A, ha, K, hk, hs, hi, e, he⟩ := h B hb hp (fun x i _ ↦ decide (i ∈ f x))
    (fun i _ ↦ by simpa only [decide_eq_true_eq] using hf i)
  refine ⟨A, ha, K, hk, hs, hi, ?_⟩
  have hbit (x) (hx : x ∈ K) (n) (hn : n ∈ A) : decide (n ∈ f x) = e := by
    obtain ⟨m, hm, hnm⟩ := (Mathias.infinite_of_mem hu ha).exists_gt n
    exact he x hx n hn m hm hnm
  cases e
  · exact .inr fun x hx ↦ disjoint_left.mpr fun _ hn ↦ of_decide_eq_false (hbit x hx _ hn)
  exact .inl fun x hx _ hn ↦ of_decide_eq_true (hbit x hx _ hn)

/-- For an ultrafilter-valued map the disjoint alternative is impossible. -/
theorem PreservesUltrafilter.categoryTest (h : PreservesUltrafilter categoryIdeal U) :
    CategoryTest U := by
  intro B hb hp f hf hm
  obtain ⟨A, ha, K, _, hs, hi, he⟩ := h B hb hp f hf
  obtain ⟨x, hx⟩ : K.Nonempty := ne_empty_iff_nonempty.mp (fun e ↦ hi (e ▸ IsMeagre.empty))
  rcases he with he | he
  · refine ⟨A, ha, fun h' ↦ hi (IsMeagre.mono ?_ h')⟩
    exact fun y hy ↦ ⟨hs hy, finite_empty.subset fun _ hn ↦ hn.2 (he y hy hn.1)⟩
  obtain ⟨_, h₁, h₂⟩ := Filter.nonempty_of_mem (inter_mem ha (hm x (hs hx)))
  exact (disjoint_left.mp (he x hx) h₁ h₂).elim

private theorem constant_meagre {A : Set ℕ} (ha : A.Infinite) (e : Bool) :
    IsMeagre {x : ℕ → Bool | ∀ i ∈ A, x i = e} := by
  have hc : IsClosed {x : ℕ → Bool | ∀ i ∈ A, x i = e} := by
    simp only [ofPred_forall]
    exact isClosed_iInter fun i ↦ isClosed_iInter fun _ ↦
      isClosed_eq (continuous_apply i) continuous_const
  apply IsNowhereDense.isMeagre
  change interior (closure _) = ∅
  rw [hc.closure_eq]
  apply eq_empty_of_forall_notMem
  intro x hx
  obtain ⟨_, ⟨y, m, rfl⟩, _, hs⟩ :=
    (PiNat.isTopologicalBasis_cylinders (fun _ ↦ Bool)).exists_subset_of_mem_open
      hx isOpen_interior
  obtain ⟨n, hn, hmn⟩ := ha.exists_gt m
  let z := Function.update y n (!e)
  have hz : z ∈ PiNat.cylinder y m := PiNat.mem_cylinder_iff.mpr fun i hi ↦
    Function.update_of_ne (hi.trans hmn).ne _ _
  have he := interior_subset (hs hz) n hn
  simp only [z, update_self, Bool.not_eq_self] at he

/-- The identity name defeats the unrestricted test for every free
ultrafilter, even when the selective Borel-family test holds. -/
theorem category_not_preserves (hu : (U : Filter ℕ) ≤ cofinite) :
    ¬PreservesUltrafilter categoryIdeal U := by
  intro h
  obtain ⟨A, ha, K, _, _, hi, he⟩ := h univ (borel_iff.mpr MeasurableSet.univ)
    category_ideal.1.2.1 (fun x ↦ {n | x n = true})
    (fun n ↦ borel_iff.mpr (isClosed_eq (continuous_apply n) continuous_const).measurableSet)
  have hA := Mathias.infinite_of_mem hu ha
  apply hi
  rcases he with he | he
  · apply (constant_meagre hA true).mono
    exact fun x hx _ hn ↦ he x hx hn
  apply (constant_meagre hA false).mono
  exact fun x hx _ hn ↦ Bool.eq_false_iff.mpr fun h' ↦ disjoint_left.mp (he x hx) hn h'

end TopologyByExample.IdealForcing
