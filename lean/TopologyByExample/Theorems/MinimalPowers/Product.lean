/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.MinimalPowers.Dual
public import TopologyByExample.Theorems.MinimalPowers.Capture

/-!
# From bounded primary exponents to essentiality of every power

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.MinimalPowers

open Set

open Filter Topology Function

variable {K : Type} [CommGroup K] [TopologicalSpace K] {p : ℕ}

open OpenProblems.Solutions.TbeOp0898

variable [IsTopologicalGroup K] [CompactSpace K] [T2Space K] {G : Subgroup K}

theorem subgroup_primary {N : Subgroup K} (hc : IsClosed (N : Set K)) (hn : N ≠ ⊥) :
    ∃ p : ℕ, p.Prime ∧ ∃ x ∈ N, Primary p x ∧ x ≠ 1 := by
  have : CompactSpace N := isCompact_iff_compactSpace.mp hc.isCompact
  obtain ⟨y, hy⟩ := Subgroup.ne_bot_iff_exists_ne_one.mp hn
  obtain ⟨p, hp, x, hx, he⟩ := exists_primary hy
  exact ⟨p, hp, x.val, x.property, hx.map (⟨N.subtype, continuous_subtypeVal⟩ :
    ContinuousMonoidHom N K), fun h ↦ he (Subtype.ext h)⟩

omit [CompactSpace K] [IsTopologicalGroup K] in
theorem prime_torsion (hg : Essential G) (hp : p.Prime) {x : K} (hx : x ^ p = 1) : x ∈ G := by
  classical
  by_cases h : x = 1
  · exact h.symm ▸ G.one_mem
  have : Fact p.Prime := ⟨hp⟩
  have ho := orderOf_eq_prime hx h
  have hf := isOfFinOrder_iff_pow_eq_one.mpr ⟨p, hp.pos, hx⟩
  have hc : (Subgroup.zpowers x : Set K).Finite := by
    apply (Finset.finite_toSet ((Finset.range (orderOf x)).image (x ^ ·))).subset
    exact fun _ hz ↦ hf.mem_zpowers_iff_mem_range_orderOf.mp hz
  obtain ⟨y, hy, hG, hy'⟩ := hg _ inferInstance hc.isClosed
    (mt Subgroup.zpowers_eq_bot.mp h)
  obtain ⟨n, rfl⟩ := (Submonoid.mem_powers_iff y x).mp (hf.mem_powers_iff_mem_zpowers.mpr hy)
  have hnp : ¬p ∣ n := fun hd ↦ hy' (orderOf_dvd_iff_pow_eq_one.mp (ho ▸ hd))
  obtain ⟨m, hm⟩ := exists_pow_eq_self_of_coprime (x := x) (n := n)
    (by rw [ho]; exact (hp.coprime_iff_not_dvd.mpr hnp).symm)
  exact hm ▸ G.pow_mem hG m

/-- The product subgroup with every factor equal to G. -/
def power (G : Subgroup K) (I : Type) : Subgroup (I → K) where
  carrier := {x | ∀ i, x i ∈ G}
  mul_mem' := fun h k i ↦ G.mul_mem (h i) (k i)
  one_mem' := fun _ ↦ G.one_mem
  inv_mem' := fun h i ↦ G.inv_mem (h i)

omit [IsTopologicalGroup K] [CompactSpace K] [T2Space K] [TopologicalSpace K] in
theorem in_power {I : Type} {x : I → K} : x ∈ power G I ↔ ∀ i, x i ∈ G := Iff.rfl

theorem essential_power (hg : Essential G)
    (hb : ∀ p : ℕ, p.Prime → ∃ n : ℕ, ∀ x : K, Primary p x → x ^ (p ^ n) ∈ G)
    (I : Type) : Essential (power G I) := by
  intro N _ hc hn
  obtain ⟨p, hp, x, hx, hv, he⟩ := subgroup_primary hc hn
  obtain ⟨n, hm⟩ := hb p hp
  have hh : x ^ (p ^ n) ∈ power G I := by
    apply in_power.mpr
    intro i
    let f : ContinuousMonoidHom (I → K) K := ⟨Pi.evalMonoidHom _ i, continuous_apply i⟩
    exact hm _ (hv.map f)
  clear hm
  induction n with
  | zero => exact ⟨_, hx, by simpa using hh, he⟩
  | succ n ih =>
    by_cases h : x ^ (p ^ (n + 1)) = 1
    · rw [pow_succ, pow_mul] at h
      exact ih (in_power.mpr fun i ↦ prime_torsion hg hp (congrFun h i))
    exact ⟨_, N.pow_mem hx _, hh, h⟩

end TopologyByExample.MinimalPowers
