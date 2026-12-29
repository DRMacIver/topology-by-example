/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.Fibres.Quotient

/-!
# Order counts in a bounded quotient

A kernel of multiplication by k in a bounded group contains, up to
cardinality, a large enough multiple of that group. Hence thickness
passes to each of the infinite pieces needed for the order estimates.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Function Cardinal Topology

namespace TopologyByExample.OpenProblems.Resolved.Fibres

open Widths MixedGroups WideGroups

variable {G : Type} [AddCommGroup G]

theorem Thick.range (h : Thick G) (d : ℕ) : Thick (times G d).range := by
  intro e he
  let M := (times (times G d).range e).range
  let N := (times G (e * d)).range
  have hm (x : M) : x.val.val ∈ N := by
    obtain ⟨⟨y, z, hz⟩, hzy⟩ := x.property
    refine ⟨z, ?_⟩
    rw [← hzy]
    change (e * d) • z = e • y
    rw [mul_smul, show d • z = y from hz]
  let f (x : M) : N := ⟨_, hm x⟩
  have hf : Bijective f := by
    refine ⟨fun _ _ h ↦ Subtype.ext (Subtype.ext (congrArg (fun y : N ↦ y.val) h)), ?_⟩
    rintro ⟨_, y, rfl⟩
    let z : (times G d).range := ⟨_, ⟨y, rfl⟩⟩
    refine ⟨⟨e • z, ⟨z, rfl⟩⟩, Subtype.ext ?_⟩
    exact (mul_smul e d y).symm
  have heq : #M = #N := mk_congr (Equiv.ofBijective f hf)
  change #M ^ ℵ₀ ≤ #M
  rw [heq]
  exact h _ (aleph0_le_mk_iff.mp ((aleph0_le_mk _).trans_eq heq))

theorem Thick.kernel (h : Thick G) {N k : ℕ} (hn : 0 < N)
    (hb : ∀ x : G, N • x = 0) (hk : 0 < k) (hi : Infinite (times G k).ker) :
    #(times G k).ker ^ ℵ₀ ≤ #(times G k).ker := by
  obtain ⟨a, b, hb', he⟩ := repeat_power hn hb k
  let f := times G (k ^ b - 1)
  have hf (x : G) : f x = k ^ b • x - x := by
    change (k ^ b - 1) • x = _
    rw [eq_sub_iff_add_eq, ← succ_nsmul, Nat.sub_add_cancel (pow_pos hk _)]
  have hs : (times G k).ker ≤ f.range := by
    intro x hx
    have hx' : k • x = 0 := hx
    refine ⟨-x, ?_⟩
    obtain ⟨b, rfl⟩ := Nat.exists_eq_succ_of_ne_zero hb'.ne'
    rw [map_neg, hf, pow_succ, mul_smul, hx', smul_zero, zero_sub, neg_neg]
  have hm : #f.range ≤ #(times G k).ker := by
    apply killed_bound k hi a
    rintro y ⟨x, rfl⟩
    rw [hf, smul_sub, ← he, sub_self]
  have hl : #(times G k).ker ≤ #f.range := mk_le_mk_of_subset hs
  exact (power_le_power_right hl).trans ((h _
    (aleph0_le_mk_iff.mp ((aleph0_le_mk _).trans hl))).trans hm)

theorem Thick.supply {p : Ultrafilter ℕ} {S : Set (Reduced p G)}
    (h : Thick G) {N : ℕ} (hn : 0 < N)
    (hb : ∀ x : G, N • x = 0) (hD : Direct S) (j : S) :
    Supply G (width (fun i : S ↦ addOrderOf i.val) j) (addOrderOf j.val) := by
  have hn' : 0 < addOrderOf j.val := by
    obtain ⟨s, hs, -⟩ := representative j.val
    have he : N • j.val = 0 := by
      rw [← hs, ← map_nsmul, show N • s = 0 from funext fun n ↦ hb (s n), map_zero]
    exact Nat.pos_of_dvd_of_pos (addOrderOf_dvd_iff_nsmul_eq_zero.mpr he) hn
  have ho : addOrderOf j.val ≠ 1 := by
    intro he
    have hz := addOrderOf_nsmul_eq_zero j.val
    rw [he, one_smul] at hz
    exact hD.nz (hz ▸ j.property)
  refine supply_of_pieces hn' ho fun d k he hd ↦ ?_
  obtain ⟨hi, hle⟩ := stratum hD j he hd
  have hk : 0 < k := Nat.pos_of_ne_zero (by intro he'; rw [he', mul_zero] at he; omega)
  have hκ := (h.range d).kernel hn (fun x ↦ Subtype.ext (hb x.val)) hk hi
  rw [mk_arrow, lift_id, lift_id, mk_nat] at hle
  apply max_le _ (hle.trans hκ)
  rw [← two_power_aleph0]
  exact (power_le_power_right ((show 2 ≤ ℵ₀ by simp).trans (aleph0_le_mk _))).trans hκ

end TopologyByExample.OpenProblems.Resolved.Fibres
