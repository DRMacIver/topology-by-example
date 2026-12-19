/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.ParallelSquares

/-!
# The groups of parallel-square networks

The permutations common to all label classes suffice to enumerate
every point orbit, while arbitrary independent switches give
uncountably many homeomorphisms.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology TopologicalSpace Equiv unitInterval

namespace TopologyByExample.ParallelSquares

open Cayley (Plan)

variable {D : Type} [Nonempty D] [DecidableEq D] (dir : D ↪ Bool) (n : ℕ) [NeZero n] (weak : Bool)

/-- Use the same permutation of copies at all labels, together with
a simultaneous swap of two directions. -/
def enumerate (p : D × D × Perm (Fin n)) :=
  (symmetry dir n weak p.1 p.2.1 (fun _ ↦ p.2.2)).act

theorem covers (h : Space dir n weak ≃ₜ Space dir n weak) (z : Space dir n weak) :
    ∃ p, h z = enumerate dir n weak p z := by
  obtain ⟨⟨k, d, j⟩, x, rfl⟩ := (diagram dir n weak).edge_cases z
  obtain ⟨u, i, hx⟩ := label_preserved dir n weak h k d j
  refine ⟨(d, u, swap j i), ?_⟩
  rw [hx, enumerate, Plan.Symmetry.act_put]
  simp [symmetry]

section

omit [DecidableEq D]

theorem torsion [Finite D] : TorsionHomeomorphismGroup (Space dir n weak) :=
  open Classical in HomeoGroups.torsion_of_finite_orbit_cover _ (covers dir n weak)

theorem compactOpen [Finite D] : CompactOpenHomeoGroup (Space dir n weak) :=
  open Classical in HomeoGroups.compactOpenHomeoGroup_of_finite_orbit_cover _ (covers dir n weak)

end

theorem permute_injective : Injective (permute dir n weak) := by
  intro π τ he
  funext k
  apply Equiv.ext
  intro j
  let d := Classical.arbitrary D
  let P := diagram dir n weak
  let e := (k, d, π k j)
  let f := (k, d, τ k j)
  obtain ⟨z, hz⟩ := (P.connected_strip e).nonempty
  rw [P.strip_eq] at hz
  obtain ⟨x, hx, rfl⟩ := hz
  have h := DFunLike.congr_fun he (P.put (k, d, j) x)
  rw [permute_put, permute_put] at h
  by_contra hn
  have hn' : e ≠ f := fun ht ↦ hn (congrArg (fun a ↦ a.2.2) ht)
  apply (P.signal_ne e x).mpr hx
  exact (congrArg (P.signal e) h).trans (P.signal_other e f hn' x)

theorem permute_mul (π τ : ℕ → Perm (Fin n)) :
    permute dir n weak (π * τ) = (permute dir n weak τ).trans (permute dir n weak π) := by
  apply Homeomorph.ext
  intro z
  obtain ⟨⟨k, d, j⟩, x, rfl⟩ := (diagram dir n weak).edge_cases z
  rw [Homeomorph.trans_apply, permute_put, permute_put, permute_put]
  rfl

omit [DecidableEq D]

theorem nonabelian : ¬AbelianHomeomorphismGroup (Space dir 3 weak) := by
  classical
  intro h
  let π : ℕ → Perm (Fin 3) := fun _ ↦ swap 0 1
  let τ : ℕ → Perm (Fin 3) := fun _ ↦ swap 1 2
  have he : π * τ = τ * π := by
    apply permute_injective dir 3 weak
    rw [permute_mul, permute_mul, h.out]
  exact (by decide : swap (0 : Fin 3) 1 (swap 1 2 0) ≠ swap 1 2 (swap 0 1 0))
    (congrArg (fun p ↦ p 0 0) he)

theorem uncountable [Nontrivial (Fin n)] : ¬CountableHomeomorphismGroup (Space dir n weak) := by
  classical
  rintro ⟨h⟩
  obtain ⟨a, b, hab⟩ := exists_pair_ne (Fin n)
  let π (s : Set ℕ) (i : ℕ) : Perm (Fin n) := if i ∈ s then swap a b else 1
  have hi : Injective π := by
    intro s t he
    ext i
    have test (v : Set ℕ) : π v i a = b ↔ i ∈ v := by
      by_cases hv : i ∈ v <;> simp [π, hv, hab]
    rw [← test s, ← test t, he]
  have : Uncountable (Set ℕ) := by
    rw [← Cardinal.aleph0_lt_mk_iff, Cardinal.mk_set, Cardinal.mk_nat]
    exact Cardinal.cantor _
  exact not_countable ((permute_injective dir n weak).comp hi).countable

theorem infinite [Nontrivial (Fin n)] : ¬FiniteHomeomorphismGroup (Space dir n weak) := by
  rintro ⟨h⟩
  exact uncountable dir n weak ⟨inferInstance⟩

end TopologyByExample.ParallelSquares
