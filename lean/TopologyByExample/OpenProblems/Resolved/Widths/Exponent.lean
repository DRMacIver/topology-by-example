/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.Widths.Kernel
import TopologyByExample.Theorems.PseudocompactBaire

/-!
# Exponent and order strata in pseudocompact groups

A pseudocompact abelian torsion group has bounded exponent. For each positive
multiple d and divisor k, the k-torsion in the image of multiplication by d
is finite or has cardinality unchanged by countable powers under GCH.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Function Cardinal Topology

namespace TopologyByExample.OpenProblems.Resolved.Widths

variable {G : Type} [AddCommGroup G]

/-- The subgroup (dG)[k]. -/
abbrev Piece (G : Type) [AddCommGroup G] (d k : ℕ) :=
  (times (times G d).range k).ker

/-- Multiplication by d on the elements killed by dk. -/
def piece {d k : ℕ} (x : G) (hx : (d * k) • x = 0) : Piece G d k :=
  ⟨⟨d • x, ⟨x, rfl⟩⟩, Subtype.ext (show k • d • x = 0 by rw [← mul_smul, mul_comm, hx])⟩

variable [TopologicalSpace G] [IsTopologicalAddGroup G] [T2Space G] [PseudocompactSpace G]

theorem bounded (h : ∀ x : G, ∃ n : ℕ, 0 < n ∧ n • x = 0) :
    ∃ N : ℕ, 0 < N ∧ ∀ x : G, N • x = 0 := by
  let K (n : ℕ) := (times G (n + 1)).ker
  have hc (n) : IsClosed (K n : Set G) := isClosed_eq (continuous_times _) continuous_const
  have hcov : ⋃ n, (K n : Set G) = Set.univ := by
    apply eq_univ_of_forall
    intro x
    obtain ⟨_ | n, hn, hx⟩ := h x
    · omega
    exact mem_iUnion.mpr ⟨n, hx⟩
  let := IsTopologicalAddGroup.rightUniformSpace G
  have : BaireSpace G := PseudocompactSpace.baireSpace_of_completelyRegularSpace
  obtain ⟨n, x, hx⟩ := nonempty_interior_of_iUnion_of_closed hc hcov
  have ho : IsOpen (K n : Set G) :=
    (K n).isOpen_of_mem_nhds (mem_interior_iff_mem_nhds.mp hx)
  have := finite_quotient ho
  refine ⟨(n + 1) * Nat.card (G ⧸ K n), Nat.mul_pos (Nat.succ_pos _) Nat.card_pos, fun y ↦ ?_⟩
  have hs : Nat.card (G ⧸ K n) • y ∈ K n := by
    apply (QuotientAddGroup.eq_zero_iff _).mp
    rw [QuotientAddGroup.mk_nsmul, card_nsmul_eq_zero']
  rw [mul_smul]
  exact hs

theorem piece_power (hg : Cardinals.GCH.{0}) {N : ℕ} (hn : 0 < N)
    (hb : ∀ x : G, N • x = 0) (d k : ℕ) (hi : Infinite (Piece G d k)) :
    #(Piece G d k) ^ ℵ₀ ≤ #(Piece G d k) := by
  have : PseudocompactSpace (times G d).range := pseudo_range (continuous_times d)
  exact kernel_power hg hn (fun x : (times G d).range ↦ Subtype.ext (hb x.val)) k hi

end TopologyByExample.OpenProblems.Resolved.Widths
