/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.Resolved.LineProbe
import TopologyByExample.OpenProblems.Resolved.MotionScheme

/-!
# Projective observations on odd coordinate levels

Use test vectors ending at an odd coordinate. The observed last coefficient
is fixed across all motions fitting the table. Equality of the observed
lines therefore implies equality before projectivizing. Late even shifts
have the opposite rank parity and cannot be encodings.

This file was written by Codex (OpenAI's GPT-6 model) working under the direction
of Evgenii Pavlov.
-/

noncomputable section

open Set Filter

namespace TopologyByExample.OpenProblems.Resolved.Motion.Line

variable {K : Type} [Field K]

private theorem first_coord (g : group K) :
    g • pt K = proj (basis K 0 + delta g.val (basis K 0)) := by
  rw [show pt K = proj (basis K 0) from (proj_ne (basis_ne K 0)).symm,
    smul_proj g (basis_ne K 0), motion, zero, add_zero]

private theorem lower_pt (T : Tables K) {j : ℕ} (hj : 0 < j) (g : group K)
    (hg : Fits (T.E j) j g.val) : rankP (g • pt K) ≤ j := by
  rw [show pt K = proj (basis K 0) from (proj_ne (basis_ne K 0)).symm,
    smul_proj g (basis_ne K 0), rank_proj (nonzero g (basis_ne K 0)), motion, zero, add_zero]
  refine Finset.sup_le fun i hi ↦ Nat.succ_le_of_lt (lt_of_not_ge fun h ↦ ?_)
  apply Finsupp.mem_support_iff.mp hi
  have hd := T.small j _ (hg.2 0 (Nat.zero_le j))
  rw [Finsupp.add_apply, vanish (hd.trans h)]
  simp [basis, Finsupp.single_eq_of_ne (hj.trans_le h).ne']

private theorem s_ne (T : Tables K) (j : ℕ) : T.s j ≠ 0 := by
  have h := (T.read j 1 (T.fits_one j)).1
  rw [one_smul] at h
  intro he
  rw [he] at h
  simp [rank] at h

private theorem read_rank (T : Tables K) {j : ℕ} (g : group K)
    (hg : Fits (T.E j) j g.val) : rankP (g • proj (T.s j)) = j + 1 := by
  rw [smul_proj g (s_ne T j), rank_proj (nonzero g (s_ne T j))]
  exact (T.read j g.val hg).1

private theorem agree_line (T : Tables K) {j : ℕ} (g h : group K)
    (hg : Fits (T.E j) j g.val) (hh : Fits (T.E j) j h.val)
    (he : g • proj (T.s j) = h • proj (T.s j)) :
    Agree j g.val h.val ∧ g • pt K = h • pt K := by
  rw [smul_proj g (s_ne T j), smul_proj h (s_ne T j)] at he
  have eg := T.read j g.val hg
  have eh := T.read j h.val hh
  have a := T.agree j _ _ hg hh (same_top (top_ne eg.1) (eg.2.2.trans eh.2.2.symm) he)
  refine ⟨a, ?_⟩
  rw [first_coord, first_coord, a.2 0 (Nat.zero_le _)]

/-- A sequence of lines with a decoding map and marked observations. -/
public theorem tests (K : Type) [Field K] [Countable K] [Infinite K] :
    ∃ (S : Set (P K)) (T : P K → P K) (M : Set (P K)),
      (∀ x, T x = x ∨ rankP (T x) < rankP x) ∧
      (∀ x, ∀ᶠ n in atTop, T (proj (x + basis K (2*n))) = proj (x + basis K (2*n)) ∧
        proj (x + basis K (2*n)) ∉ M) ∧
      (∀ g : group K, (S \ {x | T (g • x) = g • pt K}).Finite) ∧
      (∀ g : group K, {x ∈ S | g • x ∈ M}.Finite) ∧
      (∀ y ∈ insert (pt K) S, y ∉ M) ∧ (∀ g : group K, g ≠ 1 → ∃ y ∈ S, g • y ∈ M) ∧
      (∀ g : group K, (S \ {x | T (g • x) ≠ g • x}).Finite) ∧
      ∀ y ∈ S, T y ≠ y := by
  obtain ⟨T⟩ := tables K
  refine Scheme.tests (G := group K) (Y := P K) (p := pt K) (r := rankP) (K := K)
    (pat := fun x n ↦ proj (x + basis K (2*n)))
    ⟨T, Subtype.val, Subtype.val_injective, rfl, fun n ↦ 2*n+1, ?_,
      fun n ↦ proj (T.s (2*n+1)), ?_, ?_, ?_⟩
  · intro m n h
    dsimp
    omega
  · intro n g hg
    exact ⟨read_rank T g hg, lower_pt T (Nat.succ_pos _) g hg⟩
  · intro n g h hg hh he
    exact agree_line T g h hg hh he
  · intro x
    filter_upwards [eventually_ge_atTop (rank x)] with n hn m g hg he
    have h := read_rank T (j := 2*m+1) g hg
    have he' : g • proj (T.s (2*m+1)) = proj (x + basis K (2*n)) := he
    rw [he', shift_rank x (2*n) (by omega)] at h
    omega

end TopologyByExample.OpenProblems.Resolved.Motion.Line
