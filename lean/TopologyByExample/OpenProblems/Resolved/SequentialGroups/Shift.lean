/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Algebra.Group.Subgroup
public import TopologyByExample.OpenProblems.Resolved.SequentialGroups.Rows

/-!
# Shifting a witness of sequential order two

Use products to replace a convergent sequence in an open part of a subgroup
by rows whose only possible limits stay in that open part. An escaping
sequence of products would give a forbidden diagonal in the original witness.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

open Set Topology Filter TopologicalSpace Function Cardinal

@[expose] public section

namespace TopologyByExample.OpenProblems.Resolved.FrechetGroups

namespace OrderTwo

variable {G : Type} [Group G] [TopologicalSpace G] {H : Subgroup G}

/-- A failure of the Fréchet–Urysohn property witnessed inside a subgroup.
All limits are taken in the ambient group. -/
structure Witness (H : Subgroup G) where
  /-- A set whose sequential closure misses the identity. -/
  A : Set G
  sub : A ⊆ H
  omit_one : (1 : G) ∉ seqClosure A
  /-- A sequence in the sequential closure tending to the identity. -/
  z : ℕ → G
  mem : ∀ n, z n ∈ H
  limit : ∀ n, z n ∈ seqClosure A
  tends : Tendsto z atTop (𝓝 1)

namespace Witness

variable (W : Witness H)

theorem ne_one (i : ℕ) : W.z i ≠ 1 :=
  fun h ↦ W.omit_one (h ▸ W.limit i)

variable [IsTopologicalGroup G]

/-- Shift one row by a tail of the sequence from the witness. -/
theorem shift {U : Set G} (ho : IsOpen U) {x : G} (hx : x ∈ seqClosure ((H : Set G) ∩ U)) :
    ∃ u p : ℕ → G, Tendsto u atTop (𝓝 x) ∧ Tendsto p atTop (𝓝 x) ∧
      ∀ j, p j ∈ (H : Set G) ∩ U ∧
        p j ∈ seqClosure {y | y ∈ (H : Set G) ∩ U ∧ (u j)⁻¹ * y ∈ W.A} := by
  obtain ⟨u, hu, ht⟩ := hx
  have hex (j : ℕ) : ∃ n ≥ j, u j * W.z n ∈ U := by
    have h : Tendsto (fun n ↦ u j * W.z n) atTop (𝓝 (u j)) := by
      simpa only [mul_one] using (tendsto_const_nhds (x := u j)).mul W.tends
    exact ((eventually_ge_atTop j).and (h.eventually (ho.eventually_mem (hu j).2))).exists
  choose r hr hv using hex
  have htr : Tendsto r atTop atTop := tendsto_atTop_mono hr tendsto_id
  refine ⟨u, fun j ↦ u j * W.z (r j), ht, ?_, fun j ↦
    ⟨⟨H.mul_mem (hu j).1 (W.mem (r j)), hv j⟩, ?_⟩⟩
  · simpa only [mul_one, comp_apply] using ht.mul (W.tends.comp htr)
  obtain ⟨v, hm, hl⟩ := W.limit (r j)
  have h := (tendsto_const_nhds (x := u j)).mul hl
  refine mem_seqClosure_of_frequently h (Eventually.frequently ?_)
  filter_upwards [h.eventually (ho.eventually_mem (hv j))] with n hn
  exact ⟨⟨H.mul_mem (hu j).1 (W.sub (hm n)), hn⟩, by simpa using hm n⟩

/-- In one layer a sequence either revisits one row or is ruled out by
the failure of one-step convergence in the witness. -/
theorem layer (F : Coordinates G) {x : G} {V : Set G} {u p : ℕ → G}
    (hu : Tendsto u atTop (𝓝 x)) (hp : Tendsto p atTop (𝓝 x)) (B : ℕ → Set G)
    (hb : ∀ j, closure (B j) ⊆ V) (ha : ∀ j, ∀ y ∈ B j, (u j)⁻¹ * y ∈ W.A)
    (hc : ∀ (b : ℕ → ℕ) (v : ℕ → G), Tendsto b atTop atTop → (∀ n, v n ∈ B (b n)) →
      F.Along (p ∘ b) x → F.Along v x) :
    seqClosure (⋃ j, B j) ⊆ V := by
  rintro y ⟨v, hv, ht⟩
  choose b hm using fun n ↦ mem_iUnion.mp (hv n)
  rcases recurring_or_tendsto b with ⟨j, hj⟩ | h
  · exact hb j (seqClosure_subset_closure (mem_seqClosure_of_frequently ht
      (hj.mono fun n hn ↦ hn ▸ hm n)))
  have hy := F.unique ht (hc b v h hm (F.along (hp.comp h)))
  subst y
  refine (W.omit_one ⟨fun n ↦ (u (b n))⁻¹ * v n, fun n ↦ ha _ _ (hm n), ?_⟩).elim
  simpa only [inv_mul_cancel, comp_apply] using (hu.comp h).inv.mul ht

end Witness

end OrderTwo

end TopologyByExample.OpenProblems.Resolved.FrechetGroups
