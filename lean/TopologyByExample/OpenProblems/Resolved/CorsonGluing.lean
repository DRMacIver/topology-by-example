/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.Models
public import TopologyByExample.OpenProblems.Resolved.CorsonSplitting

/-!
# Gluing Corson compacta along a chain of retractions

Let `X` be a compact Hausdorff space in which closures are described by convergent sequences. If `X`
is described by a well-ordered chain of models whose sets of points have Corson compact closures,
then `X` has a point-countable separating family of continuous functions.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology Cardinal

namespace TopologyByExample.OpenProblems.Resolved.CorsonGluing

open Models CorsonSplitting

variable {X : Type} [TopologicalSpace X] [CompactSpace X] [T2Space X]

/-- A well-ordered chain of models `Z ⊆ L i ⊆ R i`, where `L i` is the union of `Z` and the sets
`R j`, `j < i`, and the union of `Z` and all sets `R i` has a dense set of points and a separating
set of functions. -/
structure Chain (X : Type) [TopologicalSpace X] [CompactSpace X] [T2Space X] where
  /-- The index set. -/
  I : Type
  [linearOrder : LinearOrder I]
  [wellFoundedLT : WellFoundedLT I]
  /-- The first model. -/
  Z : Set (X ⊕ C(X, ℝ))
  /-- The model before step `i`. -/
  L : I → Set (X ⊕ C(X, ℝ))
  /-- The model after step `i`. -/
  R : I → Set (X ⊕ C(X, ℝ))
  model_Z : IsModel Z
  model_L : ∀ i, IsModel (L i)
  model_R : ∀ i, IsModel (R i)
  Z_subset_L : ∀ i, Z ⊆ L i
  L_subset_R : ∀ i, L i ⊆ R i
  R_subset_L : ∀ {j i}, j < i → R j ⊆ L i
  mem_L : ∀ i, ∀ s ∈ L i, s ∈ Z ∨ ∃ j < i, s ∈ R j
  dense : ∀ x, x ∈ closure (pts Z ∪ ⋃ i, pts (R i))
  separates : ∀ x y : X, (∀ g ∈ fns Z, g x = g y) → (∀ i, ∀ g ∈ fns (R i), g x = g y) → x = y

attribute [instance] Chain.linearOrder Chain.wellFoundedLT

/-- The steps of the chain which move `x`. -/
def Chain.jumps (C : Chain X) (x : X) : Set C.I := {i | ret (C.R i) x ≠ ret (C.L i) x}

/-- If `y` is the limit of a sequence of points in the models `Z` and `R j`, `j ∈ S`, and the steps
in `S` move `x` in the same way as `y`, then the steps in `S` moving `x` are among countably many
initial segments. -/
theorem Chain.jumps_subset (C : Chain X) (x y : X) (S : Set C.I)
    (hS : ∀ i ∈ S, ret (C.R i) y = ret (C.R i) x) {a : ℕ → X} (hy : Tendsto a atTop (𝓝 y))
    (ha : ∀ n, a n ∈ pts C.Z ∨ ∃ j ∈ S, a n ∈ pts (C.R j)) :
    ∃ b : ℕ → Option C.I, (∀ n, ∀ j ∈ b n, j ∈ S) ∧
      C.jumps x ∩ S ⊆ ⋃ n, ⋃ j ∈ b n, C.jumps x ∩ Iic j := by
  have hex (n : ℕ) : ∃ b : Option C.I, (∀ j ∈ b, j ∈ S) ∧
      (a n ∈ pts C.Z ∨ ∃ j ∈ b, a n ∈ pts (C.R j)) := by
    rcases ha n with h | ⟨j, hj, h⟩
    · exact ⟨none, by simp, Or.inl h⟩
    · exact ⟨some j, by simpa using hj, Or.inr ⟨j, rfl, h⟩⟩
  choose b hbS hb using hex
  refine ⟨b, hbS, fun i hi ↦ ?_⟩
  by_contra hcon
  simp only [mem_iUnion, not_exists] at hcon
  have hL (n : ℕ) : a n ∈ pts (C.L i) := by
    rcases hb n with h | ⟨j, hj, h⟩
    · exact C.Z_subset_L i h
    · refine C.R_subset_L (not_le.1 fun hij ↦ hcon n j hj ⟨hi.1, hij⟩) h
  have hyL : y ∈ closure (pts (C.L i)) := mem_closure_of_tendsto hy (Eventually.of_forall hL)
  have h1 : ret (C.L i) y = y := ret_of_mem (C.model_L i) hyL
  have h2 : ret (C.R i) y = y :=
    ret_of_mem (C.model_R i) (closure_mono (pts_mono (C.L_subset_R i)) hyL)
  refine hi.1 ?_
  rw [← hS i hi.2, h2, ← ret_ret_of_subset (C.model_L i) (C.model_R i) (C.L_subset_R i) x,
    ← hS i hi.2, h2, h1]

private theorem countable_mem_option {I : Type} (b : Option I) : {j | j ∈ b}.Countable :=
  Set.Subsingleton.countable fun _ hj _ hk ↦ Option.mem_unique hj hk

/-- Each point is moved by countably many steps. -/
theorem Chain.countable_jumps (C : Chain X)
    (hseq : ∀ (A : Set X), ∀ x ∈ closure A,
      ∃ a : ℕ → X, (∀ n, a n ∈ A) ∧ Tendsto a atTop (𝓝 x)) (x : X) : (C.jumps x).Countable := by
  have h1 (i : C.I) : (C.jumps x ∩ Iic i).Countable := by
    induction i using WellFoundedLT.induction with
    | ind i ih =>
      obtain ⟨a, haL, hay⟩ := hseq _ _ (ret_mem (C.model_L i) x)
      obtain ⟨b, hbS, hb⟩ := C.jumps_subset x (ret (C.L i) x) (Iio i) (fun j hj ↦
        ret_ret_of_subset (C.model_R j) (C.model_L i) (C.R_subset_L hj) x) hay fun n ↦ by
          exact C.mem_L i _ (haL n)
      have h2 : (C.jumps x ∩ Iio i).Countable := by
        refine Countable.mono hb (countable_iUnion fun n ↦ ?_)
        exact Countable.biUnion (countable_mem_option (b n)) fun j hj ↦ ih j (hbS n j hj)
      refine (h2.union (countable_singleton i)).mono fun j hj ↦ ?_
      rcases hj.2.lt_or_eq with h | h
      · exact Or.inl ⟨hj.1, h⟩
      · exact Or.inr h
  obtain ⟨a, haL, hax⟩ := hseq _ _ (C.dense x)
  obtain ⟨b, -, hb⟩ := C.jumps_subset x x univ (fun _ _ ↦ rfl) hax fun n ↦ by
    rcases haL n with h | h
    · exact Or.inl h
    · obtain ⟨j, hj⟩ := mem_iUnion.1 h
      exact Or.inr ⟨j, mem_univ j, hj⟩
  rw [inter_univ] at hb
  refine Countable.mono hb (countable_iUnion fun n ↦ ?_)
  exact Countable.biUnion (countable_mem_option (b n)) fun j _ ↦ h1 j

/-- A space described by a chain of models with Corson compact closures has a point-countable
separating family. -/
theorem Chain.hasFamily (C : Chain X)
    (hseq : ∀ (A : Set X), ∀ x ∈ closure A,
      ∃ a : ℕ → X, (∀ n, a n ∈ A) ∧ Tendsto a atTop (𝓝 x))
    (hZ : HasFamily (closure (pts C.Z))) (hR : ∀ i, HasFamily (closure (pts (C.R i)))) :
    HasFamily (univ : Set X) := by
  obtain ⟨Γ₀, φ₀, hφ₀, hc₀, hs₀⟩ := hZ
  choose Γ φ hφ hc hs using hR
  let f : Γ₀ ⊕ (Σ i, Γ i) → X → ℝ := Sum.elim (fun γ x ↦ φ₀ γ (ret C.Z x))
    fun s x ↦ φ s.1 s.2 (ret (C.R s.1) x) - φ s.1 s.2 (ret (C.L s.1) x)
  refine ⟨Γ₀ ⊕ (Σ i, Γ i), f, ?_, fun x _ ↦ ?_, fun x _ y _ hxy ↦ ?_⟩
  · rintro (γ | ⟨i, γ⟩)
    · exact (hφ₀ γ).comp (continuous_ret C.model_Z)
    · exact ((hφ i γ).comp (continuous_ret (C.model_R i))).sub
        ((hφ i γ).comp (continuous_ret (C.model_L i)))
  · have hRL (i : C.I) : ret (C.L i) x ∈ closure (pts (C.R i)) :=
      closure_mono (pts_mono (C.L_subset_R i)) (ret_mem (C.model_L i) x)
    have h1 : (Sum.inl '' {γ | φ₀ γ (ret C.Z x) ≠ 0} ∪ Sum.inr '' ⋃ i ∈ C.jumps x,
        (Sigma.mk i) '' ({γ | φ i γ (ret (C.R i) x) ≠ 0} ∪ {γ | φ i γ (ret (C.L i) x) ≠ 0}) :
        Set (Γ₀ ⊕ (Σ i, Γ i))).Countable := by
      refine ((hc₀ _ (ret_mem C.model_Z x)).image _).union (Countable.image ?_ _)
      exact (C.countable_jumps hseq x).biUnion fun i _ ↦
        ((hc i _ (ret_mem (C.model_R i) x)).union (hc i _ (hRL i))).image _
    refine h1.mono ?_
    rintro (γ | ⟨i, γ⟩) h
    · exact Or.inl ⟨γ, h, rfl⟩
    · replace h : φ i γ (ret (C.R i) x) - φ i γ (ret (C.L i) x) ≠ 0 := h
      refine Or.inr ⟨⟨i, γ⟩, mem_iUnion₂.2 ⟨i, fun h0 ↦ h (by rw [h0, sub_self]), γ, ?_, rfl⟩, rfl⟩
      by_contra h2
      simp only [mem_union, mem_ofPred_eq, not_or, not_not] at h2
      exact h (by rw [h2.1, h2.2, sub_self])
  · have h0 : ret C.Z x = ret C.Z y := hs₀ _ (ret_mem C.model_Z x) _ (ret_mem C.model_Z y)
      fun γ ↦ hxy (Sum.inl γ)
    have hR (i : C.I) : ret (C.R i) x = ret (C.R i) y := by
      induction i using WellFoundedLT.induction with
      | ind i ih =>
        have hL : ret (C.L i) x = ret (C.L i) y := by
          refine ret_eq (C.model_L i) (ret_mem (C.model_L i) y) fun g hg ↦ ?_
          rw [fn_ret (C.model_L i) hg]
          rcases C.mem_L i _ hg with h | ⟨j, hj, h⟩
          · rw [← fn_ret C.model_Z h y, ← h0, fn_ret C.model_Z h]
          · rw [← fn_ret (C.model_R j) h y, ← ih j hj, fn_ret (C.model_R j) h]
        refine hs i _ (ret_mem (C.model_R i) x) _ (ret_mem (C.model_R i) y) fun γ ↦ ?_
        have h1 : φ i γ (ret (C.R i) x) - φ i γ (ret (C.L i) x) =
          φ i γ (ret (C.R i) y) - φ i γ (ret (C.L i) y) := hxy (Sum.inr ⟨i, γ⟩)
        rw [hL] at h1
        exact sub_left_injective h1
    refine C.separates x y (fun g hg ↦ ?_) fun i g hg ↦ ?_
    · rw [← fn_ret C.model_Z hg, h0, fn_ret C.model_Z hg]
    · rw [← fn_ret (C.model_R i) hg, hR i, fn_ret (C.model_R i) hg]

end TopologyByExample.OpenProblems.Resolved.CorsonGluing

end
