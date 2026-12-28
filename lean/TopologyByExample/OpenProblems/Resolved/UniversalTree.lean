/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import Mathlib.Analysis.Normed.Module.HahnBanach
public import Mathlib.SetTheory.Cardinal.Aleph
public import Mathlib.Topology.ContinuousMap.Compact

/-!
# Functionals on spaces of continuous functions built from branches of a tree

Let a set of branches of a tree be given, together with a compact space on which the branches
and the initial segments below the nodes have continuous characteristic functions. If a
continuous functional agrees with evaluation at a node t on all initial segments, then it agrees
with evaluation at t on all but countably many branches. Indeed distinct branches become disjoint
above a level, so finitely many branches minus suitable initial segments have a sum of norm at
most one. This is the usual computation of the quotient by the initial segments as a space c₀.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Topology
open scoped Cardinal

namespace TopologyByExample.OpenProblems.Resolved.UniversalCompacta

variable {A W N : Type} [LinearOrder W]

/-- The functions `b a` list the nodes, level by level, of branches of one tree: a node has a
well-defined level, and it determines the part of a branch below it. -/
def IsBranching (b : A → W → N) : Prop :=
  ∀ a a' β β', b a β = b a' β' → β = β' ∧ ∀ γ ≤ β, b a γ = b a' γ

/-- The nodes below the node `n`, including `n`. -/
def initial (b : A → W → N) (n : N) : Set N := {m | ∃ a β γ, b a β = n ∧ γ ≤ β ∧ b a γ = m}

variable {b : A → W → N}

theorem IsBranching.initial_eq (h : IsBranching b) (a : A) (β : W) :
    initial b (b a β) = b a '' Iic β := by
  ext m
  constructor
  · rintro ⟨a', β', γ, h1, h2, rfl⟩
    obtain ⟨rfl, h3⟩ := h _ _ _ _ h1
    exact ⟨γ, h2, (h3 γ h2).symm⟩
  · rintro ⟨γ, h2, rfl⟩
    exact ⟨a, β, γ, rfl, h2, rfl⟩

theorem IsBranching.eq_of_range_eq (h : IsBranching b) {a a' : A}
    (he : range (b a) = range (b a')) : b a = b a' := by
  funext β
  obtain ⟨β', h'⟩ : b a β ∈ range (b a') := he ▸ mem_range_self β
  obtain ⟨rfl, -⟩ := h _ _ _ _ h'
  exact h'.symm

/-- Finitely many distinct branches are separated at one level. -/
theorem IsBranching.exists_level [Nonempty W] (h : IsBranching b) (hb : Function.Injective b)
    (F : Finset A) : ∃ β, ∀ a ∈ F, ∀ a' ∈ F, a ≠ a' → b a β ≠ b a' β := by
  classical
  have hp (p : A × A) : ∃ β, p.1 ≠ p.2 → ∀ γ ≥ β, b p.1 γ ≠ b p.2 γ := by
    by_cases he : p.1 = p.2
    · exact ⟨Classical.arbitrary W, fun h' ↦ (h' he).elim⟩
    · obtain ⟨β, hβ⟩ := Function.ne_iff.mp (hb.ne he)
      exact ⟨β, fun _ γ hγ h' ↦ hβ ((h _ _ _ _ h').2 β hγ)⟩
  choose β hβ using hp
  obtain ⟨B, hB⟩ := ((F ×ˢ F).image β).exists_le
  exact ⟨B, fun a ha a' ha' hne ↦ hβ (a, a') hne B
    (hB _ (Finset.mem_image_of_mem _ (Finset.mk_mem_product ha ha')))⟩

section Functional

variable {H : Set A} {L : Type} [TopologicalSpace L] [CompactSpace L] {d : N → L}
  {χ : H ⊕ N → C(L, ℝ)}

/-- The branches on which a functional and evaluation at the node `t` differ by a fixed amount in
one direction form a finite set. -/
theorem IsBranching.finite_ge [Nonempty W] (h : IsBranching b) (hb : Function.Injective b)
    (hd : DenseRange d)
    (h₁ : ∀ a n, χ (Sum.inl a) (d n) = (range (b a)).indicator (fun _ ↦ 1) n)
    (h₂ : ∀ m n, χ (Sum.inr m) (d n) = (initial b m).indicator (fun _ ↦ 1) n)
    (ψ : C(L, ℝ) →L[ℝ] ℝ) {t : N} (hψ : ∀ m, ψ (χ (Sum.inr m)) = χ (Sum.inr m) (d t))
    {s ε : ℝ} (hs : |s| ≤ 1) (hε : 0 < ε) :
    {a : H | ε ≤ s * (ψ (χ (Sum.inl a)) - χ (Sum.inl a) (d t))}.Finite := by
  classical
  by_contra hinf
  obtain ⟨m, hm⟩ := exists_nat_gt ((‖ψ‖ + 1) / ε)
  obtain ⟨F, hF, hFm⟩ := Set.Infinite.exists_subset_card_eq hinf m
  obtain ⟨β, hβ⟩ := h.exists_level hb (F.image Subtype.val)
  let g : C(L, ℝ) := ∑ a ∈ F, (χ (Sum.inl a) - χ (Sum.inr (b a β)))
  have hval (n : N) : ∃ r : ℝ, 0 ≤ r ∧ r ≤ 1 ∧ g (d n) = r := by
    have hterm (a : H) : (χ (Sum.inl a) - χ (Sum.inr (b a β))) (d n) =
        (b a '' Ioi β).indicator (fun _ ↦ 1) n := by
      rw [ContinuousMap.sub_apply, h₁, h₂, h.initial_eq]
      have hdis : n ∈ b a '' Iic β → n ∉ b a '' Ioi β := by
        rintro ⟨γ, h3, rfl⟩ ⟨γ', h4, h5⟩
        obtain ⟨rfl, -⟩ := h _ _ _ _ h5
        exact not_le_of_gt h4 h3
      by_cases h3 : n ∈ b a '' Iic β
      · rw [indicator_of_mem h3, indicator_of_mem (image_subset_range _ _ h3),
          indicator_of_notMem (hdis h3), sub_self]
      · rw [indicator_of_notMem h3, sub_zero]
        by_cases h4 : n ∈ b a '' Ioi β
        · rw [indicator_of_mem h4, indicator_of_mem (image_subset_range _ _ h4)]
        · rw [indicator_of_notMem h4, indicator_of_notMem]
          rintro ⟨γ, rfl⟩
          exact (le_or_gt γ β).elim (fun h5 ↦ h3 ⟨γ, h5, rfl⟩) fun h5 ↦ h4 ⟨γ, h5, rfl⟩
    have hg : g (d n) = ∑ a ∈ F, (b a '' Ioi β).indicator (fun _ ↦ (1 : ℝ)) n := by
      rw [ContinuousMap.sum_apply]
      exact Finset.sum_congr rfl fun a _ ↦ hterm a
    by_cases h3 : ∃ a ∈ F, n ∈ b a '' Ioi β
    · obtain ⟨a, ha, hn⟩ := h3
      refine ⟨1, zero_le_one, le_rfl, ?_⟩
      rw [hg, Finset.sum_eq_single a, indicator_of_mem hn]
      · intro a' ha' hne
        refine indicator_of_notMem ?_ _
        obtain ⟨γ, h4, rfl⟩ := hn
        rintro ⟨γ', h5, h6⟩
        obtain ⟨rfl, h7⟩ := h _ _ _ _ h6
        exact hβ a' (Finset.mem_image_of_mem _ ha') a (Finset.mem_image_of_mem _ ha)
          (fun h8 ↦ hne (Subtype.ext h8)) (h7 β (le_of_lt h5))
      · exact fun h' ↦ (h' ha).elim
    · push Not at h3
      refine ⟨0, le_rfl, zero_le_one, ?_⟩
      rw [hg]
      exact Finset.sum_eq_zero fun a ha ↦ indicator_of_notMem (h3 a ha) _
  have hnorm : ‖g‖ ≤ 1 := by
    refine (ContinuousMap.norm_le _ zero_le_one).mpr fun x ↦ ?_
    have hcl : IsClosed {x | ‖g x‖ ≤ 1} := isClosed_le g.continuous.norm continuous_const
    refine hcl.closure_subset_iff.mpr ?_ (hd x)
    rintro _ ⟨n, rfl⟩
    obtain ⟨r, h3, h4, h5⟩ := hval n
    rw [mem_ofPred_eq, h5, Real.norm_eq_abs, abs_of_nonneg h3]
    exact h4
  obtain ⟨r, h3, h4, h5⟩ := hval t
  have hsum : ψ g - g (d t) = ∑ a ∈ F, (ψ (χ (Sum.inl a)) - χ (Sum.inl a) (d t)) := by
    rw [ContinuousMap.sum_apply, map_sum, ← Finset.sum_sub_distrib]
    refine Finset.sum_congr rfl fun a _ ↦ ?_
    rw [map_sub, hψ, ContinuousMap.sub_apply]
    ring
  have hlow : m * ε ≤ s * (ψ g - g (d t)) := by
    rw [hsum, Finset.mul_sum, ← hFm, ← nsmul_eq_mul]
    exact Finset.card_nsmul_le_sum _ _ _ fun a ha ↦ hF ha
  have hup : s * (ψ g - g (d t)) ≤ ‖ψ‖ + 1 := by
    refine (le_abs_self _).trans ?_
    rw [abs_mul]
    refine (mul_le_of_le_one_left (abs_nonneg _) hs).trans ((abs_sub _ _).trans ?_)
    refine add_le_add ((ψ.le_opNorm g).trans ?_) ?_
    · exact mul_le_of_le_one_right (norm_nonneg _) hnorm
    · rw [h5, abs_of_nonneg h3]
      exact h4
  rw [div_lt_iff₀ hε] at hm
  linarith

/-- A functional that agrees with evaluation at `t` on the initial segments agrees with it on all
but countably many branches. -/
theorem IsBranching.countable_ne [Nonempty W] (h : IsBranching b) (hb : Function.Injective b)
    (hd : DenseRange d)
    (h₁ : ∀ a n, χ (Sum.inl a) (d n) = (range (b a)).indicator (fun _ ↦ 1) n)
    (h₂ : ∀ m n, χ (Sum.inr m) (d n) = (initial b m).indicator (fun _ ↦ 1) n)
    (ψ : C(L, ℝ) →L[ℝ] ℝ) {t : N} (hψ : ∀ m, ψ (χ (Sum.inr m)) = χ (Sum.inr m) (d t)) :
    {a : H | ψ (χ (Sum.inl a)) ≠ χ (Sum.inl a) (d t)}.Countable := by
  have hfin (s : ℝ) (hs : |s| ≤ 1) (k : ℕ) :=
    (h.finite_ge hb hd h₁ h₂ ψ hψ hs (Nat.one_div_pos_of_nat (α := ℝ) (n := k))).countable
  refine ((countable_iUnion (hfin 1 (by simp))).union
    (countable_iUnion (hfin (-1) (by simp)))).mono fun a ha ↦ ?_
  rcases lt_or_gt_of_ne ha with h3 | h3
  · obtain ⟨k, hk⟩ := exists_nat_one_div_lt (sub_pos.mpr h3)
    exact Or.inr (mem_iUnion.mpr ⟨k, show _ ≤ _ by linarith⟩)
  · obtain ⟨k, hk⟩ := exists_nat_one_div_lt (sub_pos.mpr h3)
    exact Or.inl (mem_iUnion.mpr ⟨k, show _ ≤ _ by linarith⟩)

end Functional

/-- A tree on ω₁ with levels indexed by ω₁ has a set `A` of at least 2^ℵ₁ branches, more than ℵ₂
of them, which is the union of ℵ₂ sets of smaller cardinality. So 2^ℵ₁ has cofinality at most ℵ₂
and is attained as the number of branches of a tree of size ℵ₁. -/
def BranchCover : Prop :=
  ∃ (A : Type) (b : A → (Ordinal.omega.{0} 1).ToType → (Ordinal.omega.{0} 1).ToType)
    (D : (Ordinal.omega.{0} 2).ToType → Set A),
    IsBranching b ∧ Function.Injective b ∧ 2 ^ ℵ₁ ≤ #A ∧ ℵ_ 2 < #A ∧
    (∀ i, #(D i) < #A) ∧ ⋃ i, D i = univ

end TopologyByExample.OpenProblems.Resolved.UniversalCompacta
