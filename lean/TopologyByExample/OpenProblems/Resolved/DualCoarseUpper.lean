/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.CategoryEscape

/-!
# Sparse ranges for finitary relations

Following Brech, Brendle and Telles, *Density cardinals*, Theorem 13 and
Corollary 14, take the orbit of a function eventually avoiding the initial
sections of a finitary relation. The method here is the dual of the argument
in TBE-OP-1685. Taking all starting points gives genuinely discrete orbits
after passing to a suitable tail.

Split such an orbit into two separated sets, or link successive pairs of
points to obtain a matching. The matching can merge at most two classes
of a given cellular entourage, giving a common cellular upper bound.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

open Set Filter Cardinal Function

namespace TopologyByExample.OpenProblems.Resolved.DualCoarseUpper

open QagtPartQ3

private abbrev Rel := Set (ℕ × ℕ)

private def width (n : ℕ) := (n + 1) * (2 * n + 1)

private theorem avoid (E : Rel) (he : IsFinitaryEntourage E) :
    ∃ φ : ℕ → Finset ℕ, (∀ n, (φ n).card ≤ width n) ∧
      ∀ᶠ n in atTop, ∀ y ∉ φ n, n < y ∧ ∀ x ≤ n, (x, y) ∉ E ∧ (y, x) ∉ E := by
  obtain ⟨d, hd⟩ := he
  let V (x : ℕ) := insert x ((hd x).1.toFinset ∪ (hd x).2.2.1.toFinset)
  have hv (x : ℕ) : (V x).card ≤ 2*d + 1 := by
    have hr := (hd x).2.1
    have hc := (hd x).2.2.2
    rw [ncard_eq_toFinset_card _ (hd x).1] at hr
    rw [ncard_eq_toFinset_card _ (hd x).2.2.1] at hc
    exact (Finset.card_insert_le _ _).trans (Nat.add_le_add_right
      ((Finset.card_union_le _ _).trans ((Nat.add_le_add hr hc).trans_eq (two_mul d).symm)) 1)
  let φ (n : ℕ) := if d ≤ n then (Finset.range (n + 1)).biUnion V else ∅
  refine ⟨φ, fun n ↦ ?_, ?_⟩
  · unfold φ
    split_ifs with h
    · refine Finset.card_biUnion_le.trans ?_
      calc
        _ ≤ ∑ _x ∈ Finset.range (n+1), (2*n+1) :=
          Finset.sum_le_sum fun x _ ↦ (hv x).trans (by omega)
        _ = width n := by simp [width]
    · simp
  · filter_upwards [eventually_ge_atTop d] with n hn y hy
    have hx (x : ℕ) (h : x ≤ n) : y ∉ V x := fun hvx ↦
      hy (by rw [show φ n = _ from ite_eq_left hn]
             exact Finset.mem_biUnion.2 ⟨x, Finset.mem_range.2 (Nat.lt_succ_of_le h), hvx⟩)
    refine ⟨lt_of_not_ge fun h ↦ hx y h (Finset.mem_insert_self _ _), fun x h ↦ ?_⟩
    simpa [V] using (show y ∉ (hd x).1.toFinset ∪ (hd x).2.2.1.toFinset from
      fun he ↦ hx x h (Finset.mem_insert_of_mem he))

open CardinalCharacteristics in
private theorem cov_big : ℵ₀ ≤ covMeagre :=
  ((aleph0_le_aleph 1).trans aleph_one_le_meagreCoveringNumber).trans_eq CategoryEscape.cov_eq.symm

private theorem sparse :
    ∃ (I : Type) (a : I → ℕ → ℕ), #I ≤ covMeagre ∧ (∀ i, StrictMono (a i)) ∧
      ∀ E : Rel, IsFinitaryEntourage E → ∃ i, ∀ j k, j ≠ k → (a i j, a i k) ∉ E := by
  obtain ⟨A, hA, escape⟩ := CategoryEscape.escape width
  let a (i : A × ℕ) (k : ℕ) : ℕ := Nat.rec i.2 (fun _ x ↦ max (x + 1) (i.1.val x)) k
  have hm (i : A × ℕ) : StrictMono (a i) :=
    strictMono_nat_of_lt_succ fun k ↦ le_max_left (a i k + 1) (i.1.val (a i k))
  refine ⟨A × ℕ, a, ?_, hm, fun E he ↦ ?_⟩
  · rw [mk_prod, lift_id, lift_id, mk_nat]
    exact (mul_le_mul' hA (le_refl ℵ₀)).trans_eq (mul_aleph0_eq cov_big)
  obtain ⟨φ, hb, hv⟩ := avoid E he
  obtain ⟨f, hf, hφ⟩ := escape φ hb
  obtain ⟨N, hN⟩ := eventually_atTop.1 (hv.and hφ)
  let i : A × ℕ := (⟨f, hf⟩, N)
  have ok (j k : ℕ) (hjk : j < k) : (a i j, a i k) ∉ E ∧ (a i k, a i j) ∉ E := by
    obtain ⟨l, rfl⟩ := Nat.exists_eq_succ_of_ne_zero (Nat.ne_of_gt ((Nat.zero_le j).trans_lt hjk))
    have hl : N ≤ a i l := (hm i).monotone (Nat.zero_le l)
    have ht := (hN _ hl).1 _ (hN _ hl).2
    have heq : a i (l+1) = f (a i l) := max_eq_right ht.1
    rw [heq]
    exact ht.2 _ ((hm i).monotone (Nat.le_of_lt_succ hjk))
  refine ⟨i, fun j k hjk ↦ ?_⟩
  rcases lt_or_gt_of_ne hjk with h | h
  · exact (ok j k h).1
  · exact (ok k j h).2

/-- Split each sparse sequence into its even and odd terms. -/
public theorem sigma_le : sigmaHatCoarseCard ≤ covMeagre := by
  obtain ⟨I, a, hI, hm, h⟩ := sparse
  let S (i : I) (b : ℕ) := range (fun k ↦ a i (2*k + b))
  let A := range (fun i ↦ S i 0) ∪ range (fun i ↦ S i 1)
  have hA : #A ≤ covMeagre :=
    (mk_union_le _ _).trans ((add_le_add (mk_range_le.trans hI)
      (mk_range_le.trans hI)).trans_eq (add_eq_self cov_big))
  have hinf (i : I) (b : ℕ) : (S i b).Infinite := by
    refine infinite_range_of_injective fun j k he ↦ ?_
    have : 2*j + b = 2*k + b := (hm i).injective he
    omega
  refine le_trans (b := #A) (csInf_le' ⟨A, rfl, ?_, ?_⟩) hA
  · rintro _ (⟨i, rfl⟩ | ⟨i, rfl⟩) <;> exact hinf _ _
  intro E he
  obtain ⟨i, hi⟩ := h E he
  refine ⟨S i 0, Or.inl (mem_range_self i), S i 1, Or.inr (mem_range_self i),
    finite_empty.subset ?_, finite_empty.subset ?_⟩
  · rintro _ ⟨⟨j, rfl⟩, _, ⟨k, rfl⟩, hjk⟩
    exact (hi (2*j + 0) (2*k + 1) (by omega) hjk).elim
  · rintro _ ⟨⟨k, rfl⟩, _, ⟨j, rfl⟩, hjk⟩
    exact (hi (2*j + 0) (2*k + 1) (by omega) hjk).elim

private def partner (j : ℕ) := if j % 2 = 0 then j + 1 else j - 1

private theorem partner_ne (j : ℕ) : partner j ≠ j := by
  unfold partner
  split <;> omega

private theorem partner_partner (j : ℕ) : partner (partner j) = j := by
  unfold partner
  split_ifs <;> omega

/-- Merge pairs of classes, using the sequence to name the paired classes. -/
private def merge (E : Rel) (a : ℕ → ℕ) : Rel :=
  {p | p ∈ E ∨ ∃ j, (p.1, a j) ∈ E ∧ (p.2, a (partner j)) ∈ E}

private theorem merge_ok {E : Rel} (hfin : IsFinitaryEntourage E)
    (he : IsCellularEntourage E) {a : ℕ → ℕ} (ha : StrictMono a)
    (hs : ∀ j k, j ≠ k → (a j, a k) ∉ E) : IsNontrivialCellFinEnt (merge E a) := by
  obtain ⟨hr, hsym, htr⟩ := he
  have uniq {x j k : ℕ} (hj : (x, a j) ∈ E) (hk : (x, a k) ∈ E) : j = k :=
    by_contra fun h ↦ hs j k h (htr _ _ _ (hsym _ _ hj) hk)
  have symm (x y : ℕ) (h : (x, y) ∈ merge E a) : (y, x) ∈ merge E a := by
    rcases h with h | ⟨j, hj, hk⟩
    · exact Or.inl (hsym _ _ h)
    · exact Or.inr ⟨partner j, hk, by simpa only [partner_partner] using hj⟩
  refine ⟨?_, ⟨fun x ↦ Or.inl (hr x), symm, ?_⟩, ?_⟩
  · obtain ⟨d, hd⟩ := hfin
    let C (x : ℕ) := {z | (x, z) ∈ E}
    refine ⟨d+d, fun x ↦ ?_⟩
    obtain ⟨y, hy⟩ : ∃ y : ℕ, {z | (x, z) ∈ merge E a} ⊆ C x ∪ C y := by
      by_cases hx : ∃ j, (x, a j) ∈ E
      · obtain ⟨j, hj⟩ := hx
        refine ⟨a (partner j), ?_⟩
        rintro z (hz | ⟨k, hk, hz⟩)
        · exact Or.inl hz
        · rw [uniq hk hj] at hz
          exact Or.inr (hsym _ _ hz)
      · refine ⟨x, ?_⟩
        rintro z (hz | ⟨k, hk, _⟩)
        · exact Or.inl hz
        · exact (hx ⟨k, hk⟩).elim
    have hxy : (C x ∪ C y).Finite := (hd x).1.union (hd y).1
    have hb := (ncard_le_ncard hy hxy).trans
      ((ncard_union_le _ _).trans (Nat.add_le_add (hd x).2.1 (hd y).2.1))
    have hrev : {z | (z, x) ∈ merge E a} = {z | (x, z) ∈ merge E a} :=
      Set.ext fun z ↦ ⟨symm _ _, symm _ _⟩
    rw [hrev]
    exact ⟨hxy.subset hy, hb, hxy.subset hy, hb⟩
  · rintro x y z (hxy | ⟨j, hx, hy⟩) (hyz | ⟨k, hy', hz⟩)
    · exact Or.inl (htr _ _ _ hxy hyz)
    · exact Or.inr ⟨k, htr _ _ _ hxy hy', hz⟩
    · exact Or.inr ⟨j, hx, htr _ _ _ (hsym _ _ hyz) hy⟩
    · have hk : k = partner j := uniq hy' hy
      rw [hk, partner_partner] at hz
      exact Or.inl (htr _ _ _ hx (hsym _ _ hz))
  · refine (infinite_range_of_injective ha.injective).mono ?_
    rintro _ ⟨j, rfl⟩
    exact ⟨a (partner j), ha.injective.ne (partner_ne _), Or.inr ⟨j, hr _, hr _⟩⟩

/-- The pairings of the sparse sequences have a common cellular upper bound
with each given nontrivial cellular finitary entourage. -/
public theorem down_le : downUpCellCard ≤ covMeagre := by
  obtain ⟨I, a, hI, hm, h⟩ := sparse
  let D : Rel := {p | p.1 = p.2}
  have hd : IsFinitaryEntourage D := ⟨1, by simp [D, eq_comm]⟩
  have hc : IsCellularEntourage D :=
    ⟨fun _ ↦ rfl, fun _ _ h ↦ Eq.symm h, fun _ _ _ h g ↦ Eq.trans h g⟩
  let A := range fun i ↦ merge D (a i)
  refine le_trans (b := #A) (csInf_le' ⟨A, rfl, ?_, ?_⟩) (mk_range_le.trans hI)
  · rintro _ ⟨i, rfl⟩
    exact merge_ok hd hc (hm i) fun j k hjk ↦ (hm i).injective.ne hjk
  intro E he
  obtain ⟨i, hi⟩ := h E he.1
  refine ⟨merge E (a i), merge_ok he.1 he.2.1 (hm i) hi, merge D (a i), mem_range_self i, ?_⟩
  have sub : D ⊆ E := by
    rintro ⟨x, y⟩ (hxy : x = y)
    exact hxy ▸ he.2.1.1 x
  rintro p (hE | hD | ⟨j, hj, hk⟩)
  · exact Or.inl hE
  · exact Or.inl (sub hD)
  · exact Or.inr ⟨j, sub hj, sub hk⟩

end TopologyByExample.OpenProblems.Resolved.DualCoarseUpper
