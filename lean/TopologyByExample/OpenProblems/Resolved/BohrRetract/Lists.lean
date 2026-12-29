/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.BohrRetract.Uniform
public import TopologyByExample.OpenProblems.Resolved.BohrRetract.Lifts

/-!
# Lists of lifts for sums of two parameters

At each parameter choose a finite list of lifts, one of which annihilates
the common kernel of any pair of tests whose parameters have this sum.
Take closures of the possible lists of each length. A single length now
suffices on a nonempty open set.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Function Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Resolved.BohrRetract

variable {D : Type} [AddCommGroup D] {H : AddSubgroup D} {r : D → H}

/-- A list of k lifts covering every pair of tests of length m. -/
def Lists (r : D → H) (m k : ℕ) : Set (Dual H × (Fin k → Dual D)) :=
  {p | (∀ i, (p.2 i).comp H.subtype = p.1) ∧
    ∀ c d : Dual H, c + d = p.1 → ∀ y z : Fin m → Dual D,
      Good r c y → Good r d z → ∃ i, K y ⊓ K z ≤ (p.2 i).ker}

theorem exists_lists (hD : ∀ x : D, 4 • x = 0) (h : Tests r) (m : ℕ) (b : Dual H) :
    ∃ k, ∃ W, (b, W) ∈ Lists r m k := by
  have hl (v : H) : ∃ M : AddSubgroup D, M.FiniteIndex ∧
      ∀ z ∈ M, b (r (v.val + z)) = b v := by
    obtain ⟨n, y, hy⟩ := h b v
    exact ⟨K y, (index_bound hD y).1, hy⟩
  let N := Nat.card (Fin m → Fourth)
  obtain ⟨S, hS, he, ha⟩ := lifts_aux H b (fun x ↦ b (r x)) hl (N * N) ⊤
  let := hS.fintype
  let e := (Fintype.equivFin S).symm
  refine ⟨Fintype.card S, fun i ↦ (e i).val, fun i ↦ he _ (e i).property, ?_⟩
  intro c d hcd y z hy hz
  change c + d = b at hcd
  have h0 (x : D) (hx : x ∈ K y ⊓ K z) : b (r x) = 0 := by
    rw [← hcd, AddMonoidHom.add_apply, hy _ hx.1, hz _ hx.2, zero_add]
  obtain ⟨hy', h1⟩ := index_bound hD y
  obtain ⟨hz', h2⟩ := index_bound hD z
  have hb : (K y ⊓ K z).index ≤ N * N :=
    AddSubgroup.index_inf_le.trans (Nat.mul_le_mul h1 h2)
  obtain ⟨w, hw, hw'⟩ := ha (K y ⊓ K z) le_top
    (by rw [AddSubgroup.relIndex_top_right]; exact AddSubgroup.index_pos)
    (by rwa [AddSubgroup.relIndex_top_right]) h0
  obtain ⟨i, hi⟩ := e.surjective ⟨w, hw⟩
  exact ⟨i, by simpa only [hi] using hw'⟩

theorem list_bound (hD : ∀ x : D, 4 • x = 0) (h : Tests r) (m : ℕ) :
    ∃ k, ∃ U : Set (Dual H), IsOpen U ∧ U.Nonempty ∧
      ∀ b ∈ U, ∃ W, (b, W) ∈ closure (Lists r m k) := by
  let S k := Prod.fst '' closure (Lists r m k)
  have hc (k) : IsClosed (S k) := (isClosed_closure.isCompact.image continuous_fst).isClosed
  have hcov : ⋃ k, S k = Set.univ := by
    refine eq_univ_of_forall fun b ↦ ?_
    obtain ⟨k, W, hw⟩ := exists_lists hD h m b
    exact mem_iUnion.mpr ⟨k, (b, W), subset_closure hw, rfl⟩
  obtain ⟨k, a, ha⟩ := nonempty_interior_of_iUnion_of_closed hc hcov
  refine ⟨k, _, isOpen_interior, ⟨a, ha⟩, fun b hb ↦ ?_⟩
  obtain ⟨⟨_, W⟩, hw, rfl⟩ := (show b ∈ S k from interior_subset hb)
  exact ⟨W, hw⟩

end TopologyByExample.OpenProblems.Resolved.BohrRetract
