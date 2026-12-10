/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module
public import TopologyByExample.OpenProblems.Solutions.TbeOp4422.Quotients

/-!
# Perturbing a point of an open set without generating a prescribed element

The proof was written by OpenAI's Codex (GPT-6.2 Astra) and checked by Claude agents and by
Lean.

This file was written by OpenAI's Codex (GPT-6.2 Astra) and Claude (Anthropic's AI model) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

open Set Cardinal Function

namespace TopologyByExample.OpenProblems.Solutions.TbeOp4422

open Filter Topology

private theorem small_square {G : Type} [CommGroup G] [TopologicalSpace G] [IsTopologicalGroup G]
    {U : Set G} (hU : IsOpen U) {z : G} (hz : z ∈ U) :
    ∃ V : Set G, IsOpen V ∧ 1 ∈ V ∧ ∀ a ∈ V, ∀ b ∈ V, z * (a / b) ∈ U := by
  have h : Continuous (fun q : G × G ↦ z * (q.1 / q.2)) :=
    continuous_const.mul (continuous_fst.div' continuous_snd)
  obtain ⟨A, B, hA, hB, ha, hb, hsub⟩ := isOpen_prod_iff.mp (hU.preimage h) 1 1 (by simpa)
  exact ⟨A ∩ B, hA.inter hB, ⟨ha, hb⟩, fun a h₁ b h₂ ↦
    hsub (show (a, b) ∈ A ×ˢ B from ⟨h₁.1, h₂.2⟩)⟩

private theorem find_difference {G D : Type} [CommGroup G] [CommGroup D] [TopologicalSpace G]
    (hp : IsPrecompactGroup G) (F : G →* D) (hF : Surjective F) {p k : ℕ} {κ : Cardinal}
    (hc : ℵ₀ < κ.ord.cof) (hs : κ ≤ #(layer D p)) (L : Subgroup D) (hL : #L < κ)
    (hr : ∀ b : layer D p, ∃ v : D, v ^ p ^ k = b.val)
    {V : Set G} (hV : IsOpen V) (h1 : 1 ∈ V) :
    ∃ a ∈ V, ∃ b ∈ V, (F (a / b)) ^ p ^ k ∉ L ∧ (F (a / b)) ^ p ^ (k + 1) = 1 := by
  classical
  choose root hroot using hr
  choose g hg using fun x : layer D p ↦ hF (root x)
  obtain ⟨C, hC⟩ := hp.2 V hV h1
  have cov (x : layer D p) : ∃ c : C, ∃ w ∈ V, c.val * w = g x := by
    obtain ⟨c, hc, hw⟩ := mem_iUnion₂.mp (hC.symm ▸ mem_univ (g x))
    exact ⟨⟨c, hc⟩, hw⟩
  choose c w hw he using cov
  obtain ⟨j, hj⟩ := infinite_pigeonhole_card c κ hs (hc.trans_le (Ordinal.cof_ord_le _)).le
    ((lt_aleph0_of_finite _).trans hc)
  let A := c ⁻¹' {j}
  have hn : Nonempty A := mk_ne_zero_iff.mp (ne_of_gt
    ((aleph0_pos.trans (hc.trans_le (Ordinal.cof_ord_le _))).trans_le hj))
  let base := Classical.choice hn
  obtain ⟨x, hx⟩ : ∃ x : A, x.val.val / base.val.val ∉ L := by
    by_contra! hall
    let f (x : A) : L := ⟨x.val.val / base.val.val, hall x⟩
    have hf : Injective f := fun a b h ↦ Subtype.ext (Subtype.ext (div_left_inj.mp
      (congrArg Subtype.val h)))
    exact (not_lt_of_ge hj) ((mk_le_of_injective hf).trans_lt hL)
  have hc' : c x.val = c base.val := x.property.trans base.property.symm
  have hw' : w x.val / w base.val = g x.val / g base.val := by
    rw [← he, ← he, hc']
    rw [mul_div_mul_left_eq_div]
  refine ⟨w x.val, hw x.val, w base.val, hw base.val, ?_, ?_⟩
  · simpa only [hw', map_div, div_pow, hg, hroot] using hx
  · rw [hw', map_div, pow_succ, pow_mul, div_pow, hg, hg, hroot, hroot, div_pow]
    rw [show x.val.val ^ p = 1 from x.val.property,
      show base.val.val ^ p = 1 from base.val.property, div_one]

private theorem avoid_extension {D : Type} [CommGroup D] {p k m : ℕ} [Fact p.Prime]
    (H L : Subgroup D) (hHL : H ≤ L) {x y v : D} (hx : x ∉ H) (hxL : x ∈ L)
    (hyL : y ∈ L) (hxp : x ^ p = 1) (hm : ¬p ∣ m) (hy : y ^ (p ^ (k + 1) * m) = 1)
    (hv : v ^ p ^ k ∉ L) (hv' : v ^ p ^ (k + 1) = 1) (ht : IsOfFinOrder (y * v)) :
    x ∉ H ⊔ Subgroup.zpowers (y * v) := by
  rintro hit
  obtain ⟨a, ha, b, hb, hab⟩ := Subgroup.mem_sup.mp hit
  obtain ⟨n, rfl⟩ := (Submonoid.mem_powers_iff ..).mp (ht.mem_powers_iff_mem_zpowers.mpr hb)
  let q := QuotientGroup.mk' L
  have hq : orderOf (q v) = p ^ (k + 1) := orderOf_eq_prime_pow (by
    rw [← map_pow]; exact fun eq ↦ hv ((QuotientGroup.eq_one_iff _).mp eq)) (by
    rw [← map_pow, hv', map_one])
  have qone {d : D} (hd : d ∈ L) : q d = 1 := (QuotientGroup.eq_one_iff _).mpr hd
  have he := congrArg q hab
  rw [map_mul, map_pow, map_mul, qone (hHL ha), qone hyL, qone hxL,
    one_mul, one_mul] at he
  obtain ⟨l, hl⟩ : p ^ (k + 1) ∣ n := hq ▸ orderOf_dvd_iff_pow_eq_one.mpr he
  have hvn : v ^ n = 1 := by rw [hl, pow_mul, hv', one_pow]
  have hyn : (y ^ n) ^ m = 1 := by
    rw [← pow_mul, hl, mul_right_comm, pow_mul, hy, one_pow]
  rw [mul_pow, hvn, mul_one] at hab
  let q' := QuotientGroup.mk' H
  have ho : orderOf (q' x) = p := orderOf_eq_prime (by rw [← map_pow, hxp, map_one])
    (fun he ↦ hx ((QuotientGroup.eq_one_iff _).mp he))
  apply hm
  rw [← ho, orderOf_dvd_iff_pow_eq_one, ← hab, map_mul]
  change ((a : D ⧸ H) * q' (y ^ n)) ^ m = 1
  rw [(QuotientGroup.eq_one_iff _).mpr ha, one_mul, ← map_pow, hyn, map_one]

/-- Meet any nonempty open set while keeping the generated quotient subgroup away from x. -/
theorem extend_open {G D : Type} [CommGroup G] [CommGroup D] [TopologicalSpace G]
    (hg : IsPrecompactGroup G) (F : G →* D) (hF : Surjective F) {κ : Cardinal}
    (hc : ℵ₀ < κ.ord.cof) {p : ℕ} [Fact p.Prime] (hs : κ ≤ #(layer D p)) (hl : HasLayers D p)
    (ht : ∀ a : D, IsOfFinOrder a) (H : Subgroup D) (hH : #H < κ) {x : D}
    (hx : x ∉ H) (hxp : x ^ p = 1) {U : Set G} (hu : IsOpen U) (hne : U.Nonempty) :
    ∃ a ∈ U, x ∉ H ⊔ Subgroup.zpowers (F a) := by
  let : IsTopologicalGroup G := hg.1
  obtain ⟨z, hz⟩ := hne
  obtain ⟨V, hv, h1, hV⟩ := small_square hu hz
  obtain ⟨k, m, hm, hy, hr⟩ := hl (F z)
  let L := Subgroup.closure (insert x (insert (F z) (H : Set D)))
  have hκ := hc.trans_le (Ordinal.cof_ord_le _)
  have addOne {c : Cardinal} (h : c < κ) := add_lt_of_lt hκ.le h (one_lt_aleph0.trans hκ)
  have hL : #L < κ := closure_small hκ ht
    (mk_insert_le.trans_lt (addOne (mk_insert_le.trans_lt (addOne hH))))
  obtain ⟨a, ha, b, hb, hn, he⟩ := find_difference hg F hF hc hs L hL hr hv h1
  refine ⟨z * (a / b), hV _ ha _ hb, ?_⟩
  rw [map_mul]
  exact avoid_extension H L (fun u hu ↦ Subgroup.subset_closure (by simp [hu])) hx
    (Subgroup.subset_closure (by simp)) (Subgroup.subset_closure (by simp)) hxp hm hy hn he (ht _)

end TopologyByExample.OpenProblems.Solutions.TbeOp4422
