/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import Mathlib.Topology.Algebra.Group.ZPow
public import Mathlib.Algebra.Group.Finsupp
public import Mathlib.Algebra.BigOperators.Intervals
public import Mathlib.Algebra.BigOperators.Ring.Finset
public import Mathlib.Algebra.Order.BigOperators.Group.Finset
public import Mathlib.Data.Nat.Factorial.Basic
public import Mathlib.Tactic.Linarith
public import Mathlib.Tactic.Ring

/-!
# No `ω`-bounded group topology on a group mapping onto `ℤ`

`not_isOmegaBounded_of_addMonoidHom` says that if an additive group `A` has a homomorphism onto
`ℤ` (not assumed continuous), then no Hausdorff group topology on `A` is `ω`-bounded, that is,
has compact closures of all countable sets. In particular no Hausdorff group topology on a free
abelian group `I →₀ ℤ` of nonzero rank is `ω`-bounded (`finsupp_int_not_isOmegaBounded`).

The proof is an elementary argument written by the agents; no source was read for it, it may
well be known, and it is not claimed as new. Take `g` with `φ g = 1`, let `K` be the closure of
the multiples of `g`, which is compact, and put `S N = ∑_{n ≤ N} n!`. The points `S M • g` with
`M > N` lie in the compact, hence closed, set `S N • g + (N + 1)! • K`, so a cluster point `h` of
the sequence lies in each of these sets. Then `φ h ≡ S N` modulo `(N + 1)!` for every `N`, which
fails once `N ≥ 2` and `N! > |φ h|` since `N! ≤ S N ≤ 2 * N!`.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0667

open Filter Topology Finset

/-- The factorial sums `∑_{n ≤ N} n!`. -/
def factSum (N : ℕ) : ℕ := ∑ n ∈ range (N + 1), n.factorial

/-- `N! ≤ ∑_{n ≤ N} n!`. -/
lemma factorial_le_factSum (N : ℕ) : N.factorial ≤ factSum N := by
  unfold factSum
  exact single_le_sum (f := fun n => n.factorial) (fun _ _ => Nat.zero_le _)
    (mem_range.2 (Nat.lt_succ_self N))

/-- `∑_{n ≤ N} n! ≤ 2 * N!`. -/
lemma factSum_le_two_mul (N : ℕ) : factSum N ≤ 2 * N.factorial := by
  induction N with
  | zero => simp [factSum]
  | succ N ih =>
    have h : factSum (N + 1) = factSum N + (N + 1).factorial := by
      simp [factSum, sum_range_succ _ (N + 1)]
    rcases N with _ | N
    · simp [factSum, sum_range_succ]
    · rw [h, Nat.factorial_succ (N + 1)]
      have : 2 * (N + 1).factorial ≤ (N + 1 + 1) * (N + 1).factorial :=
        Nat.mul_le_mul_right _ (by omega)
      nlinarith

/-- For `N < M`, `(N + 1)!` divides `∑_{n ≤ M} n! - ∑_{n ≤ N} n!`. -/
lemma factorial_dvd_factSum_sub {N M : ℕ} (h : N < M) :
    (N + 1).factorial ∣ factSum M - factSum N := by
  have hs : factSum M = factSum N + ∑ n ∈ Ico (N + 1) (M + 1), n.factorial := by
    unfold factSum
    rw [sum_range_add_sum_Ico _ (by omega)]
  rw [hs, Nat.add_sub_cancel_left]
  refine dvd_sum fun n hn => Nat.factorial_dvd_factorial ?_
  exact (mem_Ico.1 hn).1

/-- No integer is congruent to `∑_{n ≤ N} n!` modulo `(N + 1)!` for every `N`. -/
lemma not_forall_factSum_modEq (a : ℤ) :
    ¬ ∀ N : ℕ, ∃ c : ℤ, a = factSum N + ((N + 1).factorial : ℤ) * c := by
  intro hall
  set N := a.natAbs + 2 with hN
  obtain ⟨c, hc⟩ := hall N
  have h1 : (N.factorial : ℤ) ≤ factSum N := by exact_mod_cast factorial_le_factSum N
  have h2 : (factSum N : ℤ) ≤ 2 * N.factorial := by exact_mod_cast factSum_le_two_mul N
  have h3 : (N : ℤ) ≤ N.factorial := by exact_mod_cast Nat.self_le_factorial N
  have h4 : ((N + 1).factorial : ℤ) = (N + 1) * N.factorial := by
    push_cast [Nat.factorial_succ]; ring
  have habs : -(a.natAbs : ℤ) ≤ a ∧ a ≤ a.natAbs := by
    omega
  have hNa : (N : ℤ) = a.natAbs + 2 := by rw [hN]; push_cast; ring
  rw [h4] at hc
  have hF : (0 : ℤ) < N.factorial := by exact_mod_cast Nat.factorial_pos N
  rcases le_or_gt 0 c with hc0 | hc0
  · nlinarith
  · have : c ≤ -1 := by omega
    nlinarith

variable {A : Type*} [AddGroup A] [TopologicalSpace A]

/-- **No `ω`-bounded group topology on a group mapping onto `ℤ`.** If an additive group `A` has a
homomorphism `φ : A →+ ℤ` and an element `g` with `φ g = 1`, then no Hausdorff group topology on
`A` has compact closures of all countable sets. The homomorphism need not be continuous. -/
theorem not_isOmegaBounded_of_addMonoidHom [IsTopologicalAddGroup A] [T2Space A]
    (φ : A →+ ℤ) (g : A) (hg : φ g = 1) :
    ¬ ∀ C : Set A, C.Countable → IsCompact (closure C) := by
  intro hω
  set K := closure (Set.range fun q : ℤ => q • g) with hK
  have hKc : IsCompact K := hω _ (Set.countable_range _)
  have hmem : ∀ q : ℤ, q • g ∈ K := fun q => subset_closure ⟨q, rfl⟩
  set s : ℕ → A := fun M => (factSum M : ℤ) • g with hs
  obtain ⟨h, -, hh⟩ :=
    hKc.exists_mapClusterPt (f := atTop) (u := s) (tendsto_principal.2 (Eventually.of_forall
      fun M => hmem _))
  apply not_forall_factSum_modEq (φ h)
  intro N
  let T : A → A := fun k => s N + ((N + 1).factorial : ℤ) • k
  have hT : Continuous T := continuous_const.add (continuous_zsmul _)
  have hAc : IsClosed (T '' K) := (hKc.image hT).isClosed
  have hev : ∀ᶠ M in atTop, s M ∈ T '' K := by
    filter_upwards [eventually_gt_atTop N] with M hM
    obtain ⟨q, hq⟩ := factorial_dvd_factSum_sub hM
    refine ⟨(q : ℤ) • g, hmem _, ?_⟩
    have hle : factSum N ≤ factSum M :=
      sum_le_sum_of_subset (range_subset_range.2 (by omega))
    have hz : (factSum M : ℤ) = factSum N + ((N + 1).factorial : ℤ) * q := by
      have : factSum M = factSum N + (N + 1).factorial * q := by rw [← hq]; omega
      exact_mod_cast this
    simp only [T, hs, hz, add_zsmul, mul_zsmul]
  have hcl : h ∈ T '' K := by
    rw [← hAc.closure_eq]
    exact mem_closure_iff_clusterPt.2
      (ClusterPt.mono (hh : ClusterPt h (map s atTop)) (tendsto_principal.2 hev))
  obtain ⟨k, -, hk⟩ := hcl
  refine ⟨φ k, ?_⟩
  rw [← hk]
  simp [T, hs, hg]

/-- No Hausdorff group topology on a free abelian group `I →₀ ℤ` with `I` nonempty is
`ω`-bounded. -/
theorem finsupp_int_not_isOmegaBounded {I : Type*} (i : I) (t : TopologicalSpace (I →₀ ℤ))
    [@IsTopologicalAddGroup (I →₀ ℤ) t _] [@T2Space (I →₀ ℤ) t] :
    ¬ ∀ C : Set (I →₀ ℤ), C.Countable → IsCompact (closure C) :=
  not_isOmegaBounded_of_addMonoidHom (Finsupp.applyAddHom i) (Finsupp.single i 1) (by simp)


end TopologyByExample.OpenProblems.Solutions.TbeOp0667
