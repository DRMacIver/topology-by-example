/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.HitSystems.Weighted.Probability

/-!
# Rounding finite distributions to masses

Round the weight at each point down to a multiple of a small unit and normalise. Each event
then has probability at least its original weight minus a prescribed error. Zero weights do not
introduce new points. If all the rounded weights vanish, one allowed point suffices.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.SubOstaszewski.Weighted

open TransitiveModel PPointLimit TreePoset FarRelationRows

variable {V : Set ZFSet.{u}} [TransitiveModel V] {s : Finset ZFSet.{u}} {a : ZFSet.{u}}

open Classical in
/-- Put `b x` tagged copies of each point `x` into a finite multiset. -/
private theorem exists_count (hs : ∀ x ∈ s, x ∈ aleph1In V) (b : ZFSet.{u} → ℕ)
    (hb : 0 < ∑ x ∈ s, b x) :
    ∃ F ∈ masses V, (∀ x ∈ support F, x ∈ s ∧ 0 < b x) ∧ count F = ∑ x ∈ s, b x ∧
      ∀ P : ZFSet.{u} → Prop, count (portion F P) = ∑ x ∈ s, if P x then b x else 0 := by
  let g (x : ZFSet.{u}) := (Finset.range (b x)).image (fun i ↦ ZFSet.pair x (zfNat i))
  have hg (x z : ZFSet.{u}) : z ∈ g x ↔ ∃ i < b x, ZFSet.pair x (zfNat i) = z := by
    simp [g]
  have hg' (x : ZFSet.{u}) : (g x).card = b x := by
    unfold g
    rw [Finset.card_image_of_injective, Finset.card_range]
    exact fun _ _ he ↦ zfNat_injective (ZFSet.pair_inj.mp he).2
  have hdis (t : Finset ZFSet.{u}) : (t : Set ZFSet.{u}).PairwiseDisjoint g := by
    intro x _ y _ hxy
    refine Finset.disjoint_left.mpr fun z hx hy ↦ ?_
    obtain ⟨i, -, rfl⟩ := (hg x z).mp hx
    obtain ⟨j, -, he⟩ := (hg y _).mp hy
    exact hxy (ZFSet.pair_inj.mp he).1.symm
  have hcard (t : Finset ZFSet.{u}) : (t.biUnion g).card = ∑ x ∈ t, b x := by
    rw [Finset.card_biUnion (hdis t)]
    exact Finset.sum_congr rfl fun x _ ↦ hg' x
  let W := ZFSet.prod (aleph1In V) ZFSet.omega
  let F := ZFSet.sep (· ∈ s.biUnion g) W
  have hmem (z : ZFSet.{u}) : z ∈ F ↔ z ∈ s.biUnion g := by
    refine ZFSet.mem_sep.trans ⟨And.right, fun h ↦ ⟨?_, h⟩⟩
    obtain ⟨x, hx, hz⟩ := Finset.mem_biUnion.mp h
    obtain ⟨i, -, rfl⟩ := (hg x z).mp hz
    exact ZFSet.pair_mem_prod.mpr ⟨hs x hx, zfNat_mem_omega i⟩
  have he : {z | z ∈ F} = ↑(s.biUnion g) := Set.ext hmem
  have hcnt : count F = ∑ x ∈ s, b x := by
    rw [count, he, Set.ncard_coe_finset, hcard]
  have hF : F ∈ masses V := by
    have hf : {z | z ∈ F}.Finite := he ▸ Finset.finite_toSet _
    exact mem_masses.mpr ⟨ZFSet.sep_subset, hf,
      (Set.ncard_pos hf).mp (show 0 < count F by rwa [hcnt])⟩
  refine ⟨F, hF, fun x hx ↦ ?_, hcnt, fun P ↦ ?_⟩
  · obtain ⟨z, hz⟩ := mem_dom.mp hx
    obtain ⟨y, hy, h⟩ := Finset.mem_biUnion.mp ((hmem _).mp hz)
    obtain ⟨i, hi, he⟩ := (hg y _).mp h
    obtain ⟨rfl, -⟩ := ZFSet.pair_inj.mp he
    exact ⟨hy, Nat.zero_lt_of_lt hi⟩
  · have hp : {z | z ∈ portion F P} = ↑((s.filter P).biUnion g) := by
      ext z
      simp only [Set.mem_ofPred, mem_portion, hmem, Finset.mem_coe, Finset.mem_biUnion,
        Finset.mem_filter]
      constructor
      · rintro ⟨⟨x, hx, hz⟩, h⟩
        obtain ⟨i, -, rfl⟩ := (hg x z).mp hz
        exact ⟨x, ⟨hx, by simpa only [fst_pair] using h⟩, hz⟩
      · rintro ⟨x, ⟨hx, h⟩, hz⟩
        obtain ⟨i, -, rfl⟩ := (hg x z).mp hz
        exact ⟨⟨x, hx, hz⟩, by simpa only [fst_pair]⟩
    rw [count, hp, Set.ncard_coe_finset, hcard, Finset.sum_filter]

open Classical in
/-- A finite family of nonnegative weights of total at most one admits a mass approximating
all its event weights from below. A spare point is used only when every rounded weight is zero. -/
theorem exists_mixture (hs : ∀ x ∈ s, x ∈ aleph1In V) (ha : a ∈ aleph1In V)
    (w : ZFSet.{u} → ℝ) (hw : ∀ x ∈ s, 0 ≤ w x) (hb : ∑ x ∈ s, w x ≤ 1)
    {ε : ℝ} (he : 0 < ε) :
    ∃ G ∈ masses V, (∀ x ∈ support G, x = a ∨ x ∈ s ∧ 0 < w x) ∧
      ∀ P : ZFSet.{u} → Prop, (∑ x ∈ s, if P x then w x else 0) ≤ prob G P + ε := by
  obtain ⟨N, hN⟩ := exists_nat_gt ((s.card : ℝ) / ε)
  have hn : (0 : ℝ) < N := lt_of_le_of_lt (by positivity) hN
  let b (x : ZFSet.{u}) := ⌊w x * N⌋₊
  have hfloor (x) (hx : x ∈ s) : (b x : ℝ) ≤ w x * N :=
    Nat.floor_le (mul_nonneg (hw x hx) hn.le)
  have htotal : (↑(∑ x ∈ s, b x) : ℝ) ≤ N := by
    rw [Nat.cast_sum]
    exact (Finset.sum_le_sum hfloor).trans (by rw [← Finset.sum_mul]; exact
      (mul_le_mul_of_nonneg_right hb hn.le).trans_eq (one_mul _))
  have hchoice : ∃ G ∈ masses V, (∀ x ∈ support G, x = a ∨ x ∈ s ∧ 0 < w x) ∧
      ∀ P : ZFSet.{u} → Prop,
        (∑ x ∈ s, if P x then (b x : ℝ) else 0) ≤ prob G P * N := by
    by_cases h : 0 < ∑ x ∈ s, b x
    · obtain ⟨F, hF, hf, hc, hp⟩ := exists_count hs b h
      refine ⟨F, hF, fun x hx ↦ .inr ?_, fun P ↦ ?_⟩
      · obtain ⟨hxs, hxb⟩ := hf x hx
        refine ⟨hxs, pos_of_mul_pos_left ((show (0 : ℝ) < b x by exact_mod_cast hxb).trans_le
          (hfloor x hxs)) hn.le⟩
      · rw [← hc] at htotal
        refine le_trans ?_ (mul_le_mul_of_nonneg_left htotal (prob_nonneg F P))
        have hp' : (0 : ℝ) < count F := by exact_mod_cast count_pos hF
        rw [prob, div_mul_cancel₀ _ hp'.ne', hp]
        simp
    · let G := ({ZFSet.pair a (zfNat 0)} : ZFSet.{u})
      have hG : G ∈ masses V := mem_masses.mpr ⟨fun z hz ↦ ZFSet.mem_singleton.mp hz ▸
        ZFSet.pair_mem_prod.mpr ⟨ha, zfNat_mem_omega _⟩, by simp [G], _,
        ZFSet.mem_singleton.mpr rfl⟩
      refine ⟨G, hG, fun x hx ↦ .inl ?_, fun P ↦ ?_⟩
      · obtain ⟨i, hi⟩ := mem_dom.mp hx
        exact (ZFSet.pair_inj.mp (ZFSet.mem_singleton.mp hi)).1
      · have hzero : (∑ x ∈ s, (b x : ℝ)) = 0 := by
          rw [← Nat.cast_sum, Nat.eq_zero_of_not_pos h, Nat.cast_zero]
        refine le_trans (b := ∑ x ∈ s, (b x : ℝ)) ?_
          (hzero.le.trans (mul_nonneg (prob_nonneg G P) hn.le))
        exact Finset.sum_le_sum fun _ _ ↦ by split <;> simp
  obtain ⟨G, hG, hGs, hGm⟩ := hchoice
  refine ⟨G, hG, hGs, fun P ↦ (mul_le_mul_iff_left₀ hn).mp ?_⟩
  rw [Finset.sum_mul, add_mul]
  have hi (x) (_ : x ∈ s) : (if P x then w x else 0) * N ≤
      (if P x then (b x : ℝ) else 0) + 1 := by
    split
    · exact (Nat.lt_floor_add_one _).le
    · simp
  refine (Finset.sum_le_sum hi).trans ?_
  rw [Finset.sum_add_distrib, Finset.sum_const, nsmul_eq_mul, mul_one]
  exact add_le_add (hGm P) (((div_lt_iff₀ he).mp hN).le.trans_eq (mul_comm _ _))

end TopologyByExample.Forcing.SubOstaszewski.Weighted
