/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.BanachCK.Pairs
public import TopologyByExample.Theorems.SparseTwin004
public import Mathlib.Analysis.Normed.Group.FunctionSeries
import Mathlib.Topology.Algebra.Indicator
import Mathlib.Tactic.TypeStar

/-!
# Limits of matrices on almost disjoint branches

On a set with the Luzin property on pairs, a pointwise limit of continuous
functions of two variables with countably supported columns has only
countably many rows with any nonzero off-diagonal entry. We allow countably
many exceptional columns where the limit representation need not hold.

The sums of an absolutely summable row over branches of the binary tree
are continuous in the branch. This gives continuous functions of two
variables by reading one branch to select the row and summing over the other.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample

/-- For a matrix given, except on countably many columns, as a pointwise
limit on a Luzin family of pairs, countable column supports imply that all
but countably many rows are supported on the diagonal. -/
theorem IsLuzinOnPairs.countable_offDiag_of_tendsto
    {X A : Type*} [TopologicalSpace X] [SecondCountableTopology X]
    {j : A → X} (hs : IsLuzinOnPairs (range j)) (hj : Function.Injective j)
    {G : ℕ → X × X → ℝ} (hg : ∀ n, Continuous (G n))
    {u : A → A → ℝ} {bad : Set A} (hb : bad.Countable)
    (ht : ∀ y ∉ bad, ∀ x, Tendsto (fun n ↦ G n (j x, j y)) atTop (𝓝 (u x y)))
    (hu : ∀ y, {x | u x y ≠ 0}.Countable) :
    {x | ∃ y, x ≠ y ∧ u x y ≠ 0}.Countable := by
  let F (i : ℕ × ℕ) := {p | ∀ n ≥ i.1, 1 / ((i.2 : ℝ) + 1) ≤ |G n p|}
  have hf (i : ℕ × ℕ) : IsClosed (F i) := by
    simp only [F, Set.ofPred_forall]
    exact isClosed_iInter fun n ↦ isClosed_iInter fun _ ↦ isClosed_le continuous_const (hg n).abs
  have mem (x y : A) (hy : y ∉ bad) : u x y ≠ 0 ↔ ∃ i, (j x, j y) ∈ F i := by
    constructor
    · intro h
      obtain ⟨m, hm⟩ := exists_nat_one_div_lt (abs_pos.mpr h)
      obtain ⟨N, hN⟩ := eventually_atTop.mp ((ht y hy x).abs.eventually (lt_mem_nhds hm))
      exact ⟨(N, m), fun n hn ↦ (hN n hn).le⟩
    · rintro ⟨⟨N, m⟩, h⟩
      have hle : 1 / ((m : ℝ) + 1) ≤ |u x y| :=
        ge_of_tendsto (ht y hy x).abs (eventually_atTop.mpr ⟨N, h⟩)
      exact abs_pos.mp (lt_of_lt_of_le (by positivity) hle)
  have hsec : ∀ y ∈ j '' badᶜ, {x ∈ range j | ∃ i, (x, y) ∈ F i}.Countable := by
    rintro _ ⟨y, hy, rfl⟩
    refine ((hu y).image j).mono ?_
    rintro _ ⟨⟨x, rfl⟩, hx⟩
    exact ⟨x, (mem x y hy).mpr hx, rfl⟩
  have h := hs.countable_offDiag (image_subset_range _ _) hf hsec
  have hbad : (⋃ y ∈ bad, {x | u x y ≠ 0}).Countable := hb.biUnion fun y _ ↦ hu y
  refine (hbad.union (h.preimage hj)).mono ?_
  rintro x ⟨y, hxy, hne⟩
  by_cases hy : y ∈ bad
  · exact Or.inl (mem_biUnion hy hne)
  exact Or.inr ⟨mem_range_self x, j y, ⟨y, hy, rfl⟩, hj.ne hxy, (mem x y hy).mp hne⟩

namespace BaireBranches

/-- Read a binary sequence as a sequence of natural numbers. -/
def binary (x : ℕ → Bool) : ℕ → ℕ := fun n ↦ (x n).toNat

/-- Binary sequences are distinguished by the corresponding branches. -/
theorem binary_branch_injective : Function.Injective (fun x ↦ branch (binary x)) := by
  intro x y he
  change branch (binary x) = branch (binary y) at he
  by_contra h
  have hne : binary x ≠ binary y := by
    intro he'
    apply h
    funext n
    have hn : (x n).toNat = (y n).toNat := congrFun he' n
    cases hx : x n <;> cases hy : y n <;> simp_all only [Bool.toNat_false, Bool.toNat_true,
      Nat.zero_ne_one, Nat.one_ne_zero]
  have hf := branch_ad hne
  rw [he, inter_self] at hf
  exact branch_infinite _ hf

/-- Reading progressively longer prefixes tends to infinity along the branch. -/
theorem tendsto_prefixCode (x : ℕ → ℕ) :
    Tendsto (prefixCode x) atTop (atTop ⊓ 𝓟 (branch x)) := by
  refine tendsto_inf.mpr ⟨?_, tendsto_principal.mpr (Eventually.of_forall mem_range_self)⟩
  have hi : Function.Injective (prefixCode x) := fun _ _ h ↦
    congrArg Sigma.fst (Encodable.encode_injective h)
  exact hi.nat_tendsto_atTop

/-- A fixed prefix depends continuously on the underlying binary sequence. -/
theorem continuous_binary_prefixCode (n : ℕ) : Continuous fun x ↦ prefixCode (binary x) n := by
  let code (v : Fin n → ℕ) := Encodable.encode (⟨n, v⟩ : Σ m : ℕ, Fin m → ℕ)
  have hc : Continuous code := continuous_of_discreteTopology
  have hb : Continuous Bool.toNat := continuous_of_discreteTopology
  exact hc.comp (continuous_pi (f := fun (x : ℕ → Bool) (i : Fin n) ↦ (x i).toNat)
    fun i ↦ hb.comp (continuous_apply i.val))

/-- Each digit of the characteristic function of a branch is locally constant. -/
theorem isClopen_mem_binary_branch (k : ℕ) : IsClopen {x | k ∈ branch (binary x)} := by
  rcases Set.eq_empty_or_nonempty {x | k ∈ branch (binary x)} with h | h
  · rw [h]
    exact isClopen_empty
  obtain ⟨y, n, rfl⟩ := h
  have e : {x | prefixCode (binary y) n ∈ branch (binary x)} =
      (fun x ↦ prefixCode (binary x) n) ⁻¹' {prefixCode (binary y) n} := by
    ext x
    constructor
    · rintro ⟨m, hm⟩
      have hmn : m = n := congrArg Sigma.fst (Encodable.encode_injective hm)
      exact hmn ▸ hm
    exact fun hn ↦ ⟨n, hn⟩
  rw [e]
  exact (isClopen_discrete _).preimage (continuous_binary_prefixCode n)

/-- The sum of an absolutely summable row over a branch is continuous. -/
theorem continuous_binary_branch_sum {r : ℕ → ℝ} (hr : Summable fun n ↦ |r n|) :
    Continuous fun x ↦ ∑' n, (branch (binary x)).indicator r n := by
  refine continuous_tsum (f := fun n x ↦ (branch (binary x)).indicator r n) ?_ hr ?_
  · intro n
    exact (isClopen_mem_binary_branch n).continuous_indicator (continuous_const (y := r n))
  intro n x
  by_cases h : n ∈ branch (binary x)
  · rw [indicator_of_mem h, Real.norm_eq_abs]
  rw [indicator_of_notMem h, norm_zero]
  exact abs_nonneg _

/-- Select a row by the first branch's prefix, then sum over the second branch. -/
theorem continuous_binary_matrix {M : ℕ → ℕ → ℝ}
    (hm : ∀ k, Summable fun n ↦ |M k n|) (m : ℕ) :
    Continuous fun p : (ℕ → Bool) × (ℕ → Bool) ↦
      ∑' n, (branch (binary p.2)).indicator (M (prefixCode (binary p.1) m)) n := by
  have h : Continuous fun p : ℕ × (ℕ → Bool) ↦
      ∑' n, (branch (binary p.2)).indicator (M p.1) n :=
    continuous_prod_of_discrete_left.mpr fun k ↦ continuous_binary_branch_sum (hm k)
  exact h.comp (((continuous_binary_prefixCode m).comp continuous_fst).prodMk continuous_snd)

end BaireBranches

end TopologyByExample
