/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.ReflexiveRepresentability.WeakLimits
public import Mathlib.Analysis.LocallyConvex.Separation
public import Mathlib.Analysis.Normed.Module.HahnBanach
public import Mathlib.Topology.Algebra.Module.Basic

/-!
# Small weakly open pieces of countable bounded sets in reflexive spaces

In a reflexive Banach space, bounded sets are *fragmented* by the norm in the weak topology:
every nonempty bounded set has nonempty relatively weakly open subsets of arbitrarily small norm
diameter. We prove the case of a countable bounded set `B`, in the following concrete form: for
every `ε > 0` there are a point `b₀ ∈ B` and finitely many strict linear inequalities
`c < φ x`, all satisfied at `b₀`, such that every point of `B` satisfying them lies within `ε`
of `b₀`.

The proof is the classical binary tree argument. If the conclusion fails, each finite system of
strict inequalities satisfied at a point of `B` is also satisfied at a point of `B` farther than
`ε` away, and a functional of norm at most one separates the two points. Splitting along such a
functional, one builds a binary tree of points of `B` and of growing systems of inequalities. Weak
limits along the branches (which exist by reflexivity) are pairwise more than `2ε/3` apart, and
they all lie in the closed linear span of `B`, which is separable. A separable metric space has
no uncountable family of points that far apart, while there are uncountably many branches.

## Main result

* `exists_forall_norm_sub_le_of_countable`: the small weakly open piece.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Filter Topology Function NormedSpace Set

namespace TopologyByExample.ReflexiveRepresentability

variable {V : Type*} [NormedAddCommGroup V] [NormedSpace ℝ V]

/-- A node of the binary tree: a point of `B` and a finite system of strict linear inequalities
`c < φ x` satisfied at it. -/
private structure Node (B : Set V) where
  /-- The point of the node. -/
  pt : V
  mem : pt ∈ B
  /-- The inequalities `c.2 < c.1 x` attached to the node. -/
  cons : List (StrongDual ℝ V × ℝ)
  sat : ∀ c ∈ cons, c.2 < c.1 pt

private theorem not_countable_nat_bool : ¬ Countable (ℕ → Bool) := by
  intro h
  obtain ⟨f, hf⟩ := exists_surjective_nat (ℕ → Bool)
  obtain ⟨n, hn⟩ := hf fun n => !f n n
  have := congrFun hn n
  cases h : f n n <;> simp_all

/-- **Fragmentability of countable bounded sets in reflexive spaces.** For a countable bounded
nonempty set `B` in a reflexive space and `ε > 0`, there are `b₀ ∈ B` and finitely many strict
linear inequalities `c < φ x`, satisfied at `b₀`, such that every point of `B` satisfying them is
within `ε` of `b₀`. -/
theorem exists_forall_norm_sub_le_of_countable (hV : Surjective (inclusionInDoubleDual ℝ V))
    {B : Set V} (hBc : B.Countable) (hBb : Bornology.IsBounded B) (hBne : B.Nonempty)
    {ε : ℝ} (hε : 0 < ε) :
    ∃ b₀ ∈ B, ∃ K : List (StrongDual ℝ V × ℝ), (∀ c ∈ K, c.2 < c.1 b₀) ∧
      ∀ b ∈ B, (∀ c ∈ K, c.2 < c.1 b) → ‖b - b₀‖ ≤ ε := by
  by_contra hcon
  push Not at hcon
  -- the splitting step
  have step : ∀ x : Node B, ∃ (y : V) (ψ : StrongDual ℝ V), y ∈ B ∧
      (∀ c ∈ x.cons, c.2 < c.1 y) ∧ ‖ψ‖ ≤ 1 ∧ ε < ψ y - ψ x.pt := by
    intro x
    obtain ⟨y, hyB, hyK, hyd⟩ := hcon x.pt x.mem x.cons x.sat
    obtain ⟨ψ, hψ, hψy⟩ := exists_dual_vector'' ℝ (y - x.pt)
    refine ⟨y, ψ, hyB, hyK, hψ, ?_⟩
    rw [← map_sub, hψy]
    exact hyd
  choose y ψ hyB hyK hψ hgap using step
  let child : Node B → Bool → Node B := fun x b =>
    match b with
    | true =>
      ⟨y x, hyB x, x.cons ++ [(ψ x, ψ x (y x) - ε / 6)], by
        intro c hc
        rcases List.mem_append.1 hc with hc | hc
        · exact hyK x c hc
        · rw [List.mem_singleton.1 hc]; simp only; linarith⟩
    | false =>
      ⟨x.pt, x.mem, x.cons ++ [(-ψ x, -(ψ x x.pt + ε / 6))], by
        intro c hc
        rcases List.mem_append.1 hc with hc | hc
        · exact x.sat c hc
        · rw [List.mem_singleton.1 hc]
          simp only [neg_apply, neg_lt_neg_iff]
          linarith⟩
  let root : Node B := ⟨hBne.some, hBne.some_mem, [], by simp⟩
  let node : (ℕ → Bool) → ℕ → Node B := fun σ n =>
    Nat.rec (motive := fun _ => Node B) root (fun k x => child x (σ k)) n
  have node_succ : ∀ σ n, node σ (n + 1) = child (node σ n) (σ n) := fun _ _ => rfl
  have child_cons : ∀ x b, ∃ c, (child x b).cons = x.cons ++ [c] := by
    intro x b; cases b <;> exact ⟨_, rfl⟩
  -- the inequalities only grow along a branch
  have prefix_cons : ∀ σ n m, n ≤ m → (node σ n).cons <+: (node σ m).cons := by
    intro σ n m hnm
    induction m, hnm using Nat.le_induction with
    | base => exact List.prefix_refl _
    | succ m _ ih =>
      obtain ⟨c, hc⟩ := child_cons (node σ m) (σ m)
      rw [node_succ, hc]
      exact ih.trans (List.prefix_append _ _)
  have sat_later : ∀ σ n, ∀ c ∈ (node σ n).cons, ∀ m, n ≤ m → c.2 < c.1 (node σ m).pt :=
    fun σ n c hc m hnm => (node σ m).sat c ((prefix_cons σ n m hnm).subset hc)
  -- branches that agree up to `n` have the same node at level `n`
  have node_agree : ∀ σ τ n, (∀ k < n, σ k = τ k) → node σ n = node τ n := by
    intro σ τ n
    induction n with
    | zero => intro _; rfl
    | succ n ih =>
      intro h
      rw [node_succ, node_succ, ih fun k hk => h k (hk.trans (Nat.lt_succ_self n)),
        h n (Nat.lt_succ_self n)]
  -- weak limits along the branches
  obtain ⟨R, hR⟩ := hBb.subset_closedBall 0
  have hbound : ∀ σ m, ‖(node σ m).pt‖ ≤ R := fun σ m => by
    simpa using hR (node σ m).mem
  choose p _ hp using fun σ =>
    exists_forall_tendsto_dual hV (hyperfilter ℕ) (fun m => (node σ m).pt) (hbound σ)
  have hev : ∀ n, ∀ᶠ m in (hyperfilter ℕ : Filter ℕ), n ≤ m := fun n =>
    hyperfilter_le_cofinite (by rw [Nat.cofinite_eq_atTop]; exact eventually_ge_atTop n)
  have lim_sat : ∀ σ n, ∀ c ∈ (node σ n).cons, c.2 ≤ c.1 (p σ) := fun σ n c hc =>
    ge_of_tendsto (hp σ c.1) ((hev n).mono fun m hm => (sat_later σ n c hc m hm).le)
  -- separation of distinct branches
  have sep_aux : ∀ σ τ n, (∀ k < n, σ k = τ k) → σ n = true → τ n = false →
      2 * ε / 3 < ‖p σ - p τ‖ := by
    intro σ τ n hagree hσ hτ
    set x := node σ n with hx
    have hxτ : node τ n = x := (node_agree σ τ n hagree).symm
    have h1 : ψ x (y x) - ε / 6 ≤ ψ x (p σ) := by
      have hmem : (ψ x, ψ x (y x) - ε / 6) ∈ (node σ (n + 1)).cons := by
        rw [node_succ, hσ]; simp [child, ← hx]
      exact lim_sat σ (n + 1) _ hmem
    have h2 : -(ψ x x.pt + ε / 6) ≤ -ψ x (p τ) := by
      have hmem : (-ψ x, -(ψ x x.pt + ε / 6)) ∈ (node τ (n + 1)).cons := by
        rw [node_succ, hτ, hxτ]; simp [child]
      simpa using lim_sat τ (n + 1) _ hmem
    have h3 := hgap x
    have h4 : ψ x (p σ - p τ) ≤ ‖p σ - p τ‖ :=
      ((ψ x).le_opNorm _).trans' (le_abs_self _) |>.trans
        (mul_le_of_le_one_left (norm_nonneg _) (hψ x))
    rw [map_sub] at h4
    linarith
  have sep : ∀ σ τ, σ ≠ τ → 2 * ε / 3 < ‖p σ - p τ‖ := by
    intro σ τ hne
    have hex : ∃ n, σ n ≠ τ n := by
      by_contra h; push Not at h; exact hne (funext h)
    have hagree : ∀ k < Nat.find hex, σ k = τ k := fun k hk => by
      simpa using Nat.find_min hex hk
    have hdiff := Nat.find_spec hex
    cases hσ : σ (Nat.find hex)
    · have hτ : τ (Nat.find hex) = true := by simpa [hσ] using hdiff.symm
      rw [norm_sub_rev]
      exact sep_aux τ σ _ (fun k hk => (hagree k hk).symm) hτ hσ
    · have hτ : τ (Nat.find hex) = false := by simpa [hσ] using hdiff.symm
      exact sep_aux σ τ _ hagree hσ hτ
  -- all the branch limits lie in the closed linear span of `B`
  set Y := closure (Submodule.span ℝ B : Set V) with hY
  have hBY : B ⊆ Y := Submodule.subset_span.trans subset_closure
  have pY : ∀ σ, p σ ∈ Y := by
    intro σ
    by_contra hpY
    obtain ⟨f, u, hfu, hfY⟩ := geometric_hahn_banach_point_closed
      (Submodule.span ℝ B).convex.closure isClosed_closure hpY
    have : u ≤ f (p σ) := ge_of_tendsto (hp σ f)
      (Eventually.of_forall fun m => (hfY _ (hBY (node σ m).mem)).le)
    linarith
  -- separability of `Y` gives the contradiction
  obtain ⟨D, hDc, hD⟩ : TopologicalSpace.IsSeparable Y :=
    hBc.isSeparable.span.closure
  have hclose : ∀ σ, ∃ d ∈ D, dist (p σ) d < ε / 3 := fun σ =>
    Metric.mem_closure_iff.1 (hD (pY σ)) _ (by positivity)
  choose d hdD hd using hclose
  have hinj : Injective fun σ => (⟨d σ, hdD σ⟩ : D) := by
    intro σ τ hστ
    by_contra hne
    have hdστ : d σ = d τ := congrArg Subtype.val hστ
    have := sep σ τ hne
    have h1 := hd σ
    have h2 := hd τ
    rw [hdστ] at h1
    have : ‖p σ - p τ‖ < 2 * ε / 3 := by
      rw [← dist_eq_norm]
      calc dist (p σ) (p τ) ≤ dist (p σ) (d τ) + dist (p τ) (d τ) := dist_triangle_right _ _ _
        _ < ε / 3 + ε / 3 := add_lt_add h1 h2
        _ = 2 * ε / 3 := by ring
    linarith
  have : Countable D := hDc.to_subtype
  exact not_countable_nat_bool hinj.countable

end TopologyByExample.ReflexiveRepresentability
