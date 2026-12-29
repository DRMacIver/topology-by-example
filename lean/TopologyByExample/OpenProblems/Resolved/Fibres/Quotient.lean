/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.Fibres.Powers

/-!
# Removing small multiples

Collect every small multiple in one subgroup. All atomic cardinal estimates
on the bounded quotient then concern only large multiples of the original
group.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Function Cardinal Topology

namespace TopologyByExample.OpenProblems.Resolved.Fibres

open Widths MixedGroups

variable {G : Type} [AddCommGroup G] {K κ : Cardinal.{0}}

/-- Nontrivial multiples have sizes fixed by countable powers. -/
def Thick (G : Type) [AddCommGroup G] :=
  ∀ n : ℕ, Infinite (times G n).range → #(times G n).range ^ ℵ₀ ≤ #(times G n).range

theorem quotient (hk : ℵ₀ ≤ K) (h : Stable G K) (hs : Small G K) (hf : Supply G κ 0) :
    ∃ H : AddSubgroup G, #H ≤ K ∧ Supply H κ 0 ∧ Thick (G ⧸ H) ∧
      ∃ N : ℕ, 0 < N ∧ ∀ x : G ⧸ H, N • x = 0 := by
  let S := {n : ℕ | #(times G n).range ≤ K}
  let U (i : S) := ((times G i.val).range : Set G)
  let H := AddSubgroup.closure (⋃ i, U i)
  have hh : #H ≤ K := (mk_closure _).trans (max_le ((mk_iUnion_le U).trans
    (mul_le_of_le hk (mk_le_aleph0.trans hk) (ciSup_le' fun i ↦ i.property))) hk)
  have hsub (n) (hn : n ∈ S) : (times G n).range ≤ H := fun _ hx ↦
    AddSubgroup.subset_closure (mem_iUnion.mpr ⟨⟨n, hn⟩, hx⟩)
  obtain ⟨m, hm, he⟩ := hs
  refine ⟨H, hh, image_supply hf hm (hsub m he), ?_, m, hm, ?_⟩
  · let φ := QuotientAddGroup.mk' H
    have hφ : Surjective φ := QuotientAddGroup.mk_surjective
    have hker : #φ.ker ≤ K := by rwa [show φ.ker = H from QuotientAddGroup.ker_mk' _]
    intro d hd
    have hbig : K < #(times G d).range := by
      by_contra! hn
      have hz (x : (times (G ⧸ H) d).range) : x.val = 0 := by
        obtain ⟨y, hy⟩ := x.property
        obtain ⟨z, rfl⟩ := hφ y
        rw [← hy]
        change d • φ z = 0
        rw [← map_nsmul]
        exact (QuotientAddGroup.eq_zero_iff _).mpr (hsub d hn ⟨z, rfl⟩)
      have : Subsingleton (times (G ⧸ H) d).range :=
        ⟨fun x y ↦ Subtype.ext ((hz x).trans (hz y).symm)⟩
      exact (_root_.not_finite (times (G ⧸ H) d).range).elim
    apply stable_of_surjective hk hφ hker h
    exact (lt_max_iff.mp (hbig.trans_le (range_bounds hk hφ hker d).2)).resolve_left
      (lt_irrefl _)
  intro x
  obtain ⟨y, rfl⟩ := QuotientAddGroup.mk_surjective x
  rw [← QuotientAddGroup.mk_nsmul]
  exact (QuotientAddGroup.eq_zero_iff _).mpr (hsub _ he ⟨y, rfl⟩)

end TopologyByExample.OpenProblems.Resolved.Fibres
