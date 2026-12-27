/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.Resolved.MotionScheme

/-!
# Detecting affine motions with a compact sequence

The ordinary affine observations use every support rank. Their last
coordinate differs from one, so late unit shifts remain available for
arbitrary patterns.

This file was written by Codex (OpenAI's GPT-6 model) working under the direction
of Evgenii Pavlov.
-/

noncomputable section

open Set Filter

namespace TopologyByExample.OpenProblems.Resolved.Motion

/-- The test vectors and their translated observations. The first map
strictly lowers support rank on encodings. The marked observations detect
every nonidentity motion, but occur only finitely often for each motion. -/
public theorem tests (K : Type) [Field K] [Countable K] [Infinite K] :
    ∃ (S : Set (X K)) (T : X K → X K) (M : Set (X K)),
      (∀ x, T x = x ∨ rank (T x) < rank x) ∧
      (∀ x, ∀ᶠ n in atTop, T (x + basis K (2*n)) = x + basis K (2*n) ∧ x + basis K (2*n) ∉ M) ∧
      (∀ g : action K, (S \ {x | T (g • x) = g • (0 : X K)}).Finite) ∧
      (∀ g : action K, {x ∈ S | g • x ∈ M}.Finite) ∧
      (∀ y ∈ insert 0 S, y ∉ M) ∧ (∀ g : action K, g ≠ 1 → ∃ y ∈ S, g • y ∈ M) ∧
      (∀ g : action K, (S \ {x | T (g • x) ≠ g • x}).Finite) ∧
      ∀ y ∈ S, T y ≠ y := by
  classical
  obtain ⟨P⟩ := tables K
  refine Scheme.tests (G := action K) (Y := X K) (p := 0) (r := rank) (K := K)
    (pat := fun x n ↦ x + basis K (2*n))
    ⟨P, id, Function.injective_id, rfl, id, strictMono_id, P.s,
      fun n g hg ↦ ⟨(P.read n g hg).1, P.small _ _ hg.1⟩,
      fun n g h hg hh he ↦ ⟨P.agree n g h hg hh he, (P.agree n g h hg hh he).1⟩, ?_⟩
  intro x
  filter_upwards [eventually_ge_atTop (rank x)] with n hn
  let y := x + basis K (2*n)
  have hy : y (2*n) = 1 := by
    unfold y
    rw [Finsupp.add_apply, vanish (x := x) (n := 2*n) (by omega)]
    simp [basis]
  have hr : rank y = 2*n + 1 := by
    refine rank_exact (hy.trans_ne one_ne_zero) fun i hi ↦ ?_
    simp [y, basis, Finsupp.single_eq_of_ne hi.ne', vanish (x := x) (n := i) (by omega)]
  intro m g hg he
  have h := P.read m g hg
  change g • P.s m = y at he
  rw [he] at h
  have hm := Nat.succ.inj (h.1.symm.trans hr)
  exact h.2.1 (hm.symm ▸ hy)

end TopologyByExample.OpenProblems.Resolved.Motion
