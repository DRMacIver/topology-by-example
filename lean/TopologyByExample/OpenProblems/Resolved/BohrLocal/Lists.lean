/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.BohrLocal.Cover
public import TopologyByExample.OpenProblems.Resolved.BohrLocal.Matrix
public import TopologyByExample.OpenProblems.Resolved.BohrLocal.Uniform

/-!
# Finite lists covering sums of tests

The intersection of any two kernels of tests of length m has bounded
index. For each sum of two parameters, finitely many common kernels
cover these intersections and certify constancy for the sum.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Function Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Resolved.BohrLocal

open BohrRetract (Dual K bundle mem_K eval_continuous split_character decrease overgroups extend)
open scoped BohrRetract
open BohrEmbedding (Matches)

variable {D E : Type} [AddCommGroup D] [AddCommGroup E] {r : D → E} {N : ℕ} [NeZero N]

/-- Index bound for a pair of tests. -/
def bound (N m : ℕ) := Nat.card (Fin m → Roots N) * Nat.card (Fin m → Roots N)

theorem index_pair (hD : ∀ x : D, N • x = 0) {m : ℕ} (y z : Fin m → Dual D) :
    (K y ⊓ K z).FiniteIndex ∧ (K y ⊓ K z).index ≤ bound N m := by
  obtain ⟨_, h₁⟩ := index_bound hD y
  obtain ⟨_, h₂⟩ := index_bound hD z
  exact ⟨inferInstance, AddSubgroup.index_inf_le.trans (Nat.mul_le_mul h₁ h₂)⟩

theorem scalar (hD : ∀ x : D, N • x = 0) (hr : Matches r) (b : Dual E) :
    Scalar (fun x ↦ b (r x)) := by
  intro v
  obtain ⟨n, y, hy⟩ := hr b v
  exact ⟨K y, (index_bound hD y).1, hy⟩

/-- Each row gives a good test for the sum, and one row covers
the intersection arising from each possible pair of tests. -/
def Lists (r : D → E) (m k l : ℕ) : Set (Dual E × (Fin k → Fin l → Dual D)) :=
  {p | (∀ i, Good r p.1 (p.2 i)) ∧
    ∀ c d : Dual E, c + d = p.1 → ∀ y z : Fin m → Dual D,
      Good r c y → Good r d z → ∃ i, K y ⊓ K z ≤ K (p.2 i)}

theorem exists_lists (hD : ∀ x : D, N • x = 0) (hr : Matches r) (m : ℕ) (b : Dual E) :
    ∃ k l, ∃ W, (b, W) ∈ Lists r m k l := by
  obtain ⟨S, hS, hs, ha⟩ := cover_aux (scalar hD hr b) (bound N m) ⊤
  let := hS.fintype
  let e := (Fintype.equivFin S).symm
  obtain ⟨l, W, he⟩ := matrix (fun i ↦ (e i).val) (fun i ↦ (hs _ (e i).property).1)
  refine ⟨_, l, W, fun i x hx ↦ (hs _ (e i).property).2 x ((he i) ▸ hx),
    fun c d hcd y z hy hz ↦ ?_⟩
  change c + d = b at hcd
  have h0 (x : D) (hx : x ∈ K y ⊓ K z) : b (r x) = 0 := by
    rw [← hcd, AddMonoidHom.add_apply, hy _ hx.1, hz _ hx.2, zero_add]
  obtain ⟨_, hb⟩ := index_pair hD y z
  obtain ⟨J, hj, hJ⟩ := ha (K y ⊓ K z) le_top
    (by rw [AddSubgroup.relIndex_top_right]; exact AddSubgroup.index_pos)
    (by rwa [AddSubgroup.relIndex_top_right]) h0
  obtain ⟨i, hi⟩ := e.surjective ⟨J, hj⟩
  exact ⟨i, by simpa only [he, hi] using hJ⟩

theorem list_bound (hD : ∀ x : D, N • x = 0) (hr : Matches r) (m : ℕ) :
    ∃ k l, ∃ U : Set (Dual E), IsOpen U ∧ U.Nonempty ∧
      ∀ b ∈ U, ∃ W, (b, W) ∈ closure (Lists r m k l) := by
  let S (p : ℕ × ℕ) := Prod.fst '' closure (Lists r m p.1 p.2)
  have hc (p) : IsClosed (S p) := (isClosed_closure.isCompact.image continuous_fst).isClosed
  have hcov : ⋃ p, S p = Set.univ := by
    refine eq_univ_of_forall fun b ↦ ?_
    obtain ⟨k, l, W, hw⟩ := exists_lists hD hr m b
    exact mem_iUnion.mpr ⟨(k, l), (b, W), subset_closure hw, rfl⟩
  obtain ⟨p, a, ha⟩ := nonempty_interior_of_iUnion_of_closed hc hcov
  refine ⟨p.1, p.2, interior (S p), isOpen_interior, ⟨a, ha⟩, fun b hb ↦ ?_⟩
  obtain ⟨⟨_, W⟩, hw, rfl⟩ := (show b ∈ S p from interior_subset hb)
  exact ⟨W, hw⟩

end TopologyByExample.OpenProblems.Resolved.BohrLocal
