/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Resolved.SelectionAndReals
public import TopologyByExample.OpenProblems.SelectionAndReals
public import TopologyByExample.Theorems.Consolidated.TbeOp1003

/-!
# Consolidated module `TopologyByExample.OpenProblems.Resolved.SelectionAndRealsPart03`

Consolidated from 2 open-problem solution module(s).

This file was consolidated by Antigravity (Google's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TbeOp1003/Necessity.lean
section _Consolidated_001

/-!
# Null-additive sets of reals are box-null

`isBoxNull_of_nullAdditive`: every null-additive `X ⊆ ℝ` (null sets in the elementary sense of
the catalogue statement of TBE-OP-1003) satisfies `IsBoxNull X`. Given scales `δ k` and bounds
`B k → ∞`, we build a gadget sequence whose radices grow fast enough against `δ` and `B`
(`GadgetSeq.exists_gadgetSeq`), apply `GadgetSeq.blockDigits`, cut each piece into unit
intervals, and count the cells of width `w J ≤ δ k` meeting a piece
(`GadgetSeq.card_cells_le`).

This is the counting step of O. Zindulka, *Null-additive sets and packing measures* (preprint,
arXiv:2610.05283), proof of Theorem 5.1 (ii)⇒(i), where the count `2^f(n) · k!` is compared
with a gauge; here the comparison is made directly with the bounds `B k`.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set MeasureTheory Filter

namespace TopologyByExample.OpenProblems.Solutions.TbeOp1003

/-- A crude bound for products of cardinalities that are eventually at most `h i`. -/
theorem prod_Ico_card_le (K : ℕ → Finset ℕ) (h : ℕ → ℕ) (i₀ : ℕ)
    (hK : ∀ i ≥ i₀, (K i).card ≤ h i) (m n : ℕ) :
    ∏ i ∈ Finset.Ico m n, (K i).card ≤
      (∏ i ∈ Finset.range i₀, ((K i).card + 1)) * ∏ i ∈ Finset.range n, (h i + 1) := by
  set f : ℕ → ℕ := fun i => if i < i₀ then (K i).card + 1 else 1
  calc ∏ i ∈ Finset.Ico m n, (K i).card
      ≤ ∏ i ∈ Finset.Ico m n, (f i * (h i + 1)) := by
        refine Finset.prod_le_prod fun i _ => ?_
        by_cases hi : i < i₀
        · simp only [f, hi, ↓reduceIte]; nlinarith
        · simp only [f, hi, ↓reduceIte, one_mul]
          have := hK i (not_lt.1 hi); omega
    _ ≤ ∏ i ∈ Finset.range n, (f i * (h i + 1)) :=
        Finset.prod_le_prod_of_subset_of_one_le (fun i hi => Finset.mem_range.2
          (Finset.mem_Ico.1 hi).2) fun i _ _ => by
            have : 1 ≤ f i := by simp only [f]; split_ifs <;> omega
            nlinarith
    _ = (∏ i ∈ Finset.range n, f i) * ∏ i ∈ Finset.range n, (h i + 1) := Finset.prod_mul_distrib
    _ ≤ _ := by
        refine Nat.mul_le_mul_right _ ?_
        calc ∏ i ∈ Finset.range n, f i ≤ ∏ i ∈ Finset.range (max n i₀), f i :=
              Finset.prod_le_prod_of_subset_of_one_le
                (Finset.range_subset_range.2 (le_max_left _ _))
                fun i _ _ => by simp only [f]; split_ifs <;> omega
          _ = ∏ i ∈ Finset.range i₀, ((K i).card + 1) := by
              rw [← Finset.prod_range_mul_prod_Ico _ (le_max_right n i₀)]
              rw [Finset.prod_eq_one (s := Finset.Ico i₀ (max n i₀)) fun i hi => by
                simp [f, not_lt.2 (Finset.mem_Ico.1 hi).1]]
              rw [mul_one]
              exact Finset.prod_congr rfl fun i hi => by simp [f, Finset.mem_range.1 hi]

/-- **Null-additive sets of reals are box-null** (in the measure form of null-additivity). -/
theorem isBoxNull_of_volume {X : Set ℝ}
    (hX : ∀ N : Set ℝ, volume N = 0 → volume {z : ℝ | ∃ x ∈ X, ∃ t ∈ N, z = x + t} = 0) :
    IsBoxNull X := by
  intro δ hδ B hB
  set h : ℕ → ℕ := fun i => i * 2 ^ (i + 3)
  set H : ℕ → ℕ := fun J => ∏ i ∈ Finset.range J, (h i + 1)
  have hκ : ∀ J, ∃ k₀, ∀ k ≥ k₀, J * H (J + 2) ≤ B k := fun J =>
    eventually_atTop.1 (tendsto_atTop.1 hB _)
  choose κ hκ using hκ
  set κ' : ℕ → ℕ := fun J => (∑ i ∈ Finset.range (J + 1), κ i) + J
  have hκ'κ : ∀ J, κ J ≤ κ' J := fun J => by
    have := Finset.single_le_sum (f := κ) (fun _ _ => Nat.zero_le _)
      (Finset.self_mem_range_succ J)
    simp only [κ']; omega
  have hκ'ge : ∀ J, J ≤ κ' J := fun J => by simp only [κ']; omega
  set L : ℕ → ℕ := fun j => ⌈∑ k ∈ Finset.range (κ' j), 1 / δ k⌉₊
  obtain ⟨s, hs⟩ := GadgetSeq.exists_gadgetSeq L
  obtain ⟨P, hXP, hP⟩ := s.blockDigits hX
  let dec : ℕ → ℕ × ℤ := fun t => (Denumerable.eqv (ℕ × ℤ)).symm t
  refine ⟨fun t => P (dec t).1 ∩ Ico ((dec t).2 : ℝ) ((dec t).2 + 1), fun x hx => ?_,
    fun t => ?_⟩
  · obtain ⟨i, hi⟩ := mem_iUnion.1 (hXP hx)
    refine mem_iUnion.2 ⟨Denumerable.eqv (ℕ × ℤ) (i, ⌊x⌋), ?_⟩
    simp only [dec, Equiv.symm_apply_apply]
    exact ⟨hi, Int.floor_le x, Int.lt_floor_add_one x⟩
  · obtain ⟨m, K, hKev, hmem⟩ := hP (dec t).1
    obtain ⟨i₀, hi₀⟩ := eventually_atTop.1 hKev
    set C : ℕ := s.M m * ∏ i ∈ Finset.range i₀, ((K i).card + 1)
    filter_upwards [eventually_ge_atTop (κ' C)] with k hk
    set J := Nat.findGreatest (fun J => κ' J ≤ k) k
    have hJk : κ' J ≤ k :=
      Nat.findGreatest_spec (P := fun J => κ' J ≤ k) ((hκ'ge C).trans hk) hk
    have hCJ : C ≤ J :=
      Nat.le_findGreatest (P := fun J => κ' J ≤ k) ((hκ'ge C).trans hk) hk
    have hkJ : k < κ' (J + 1) := by
      by_contra hcon
      rw [not_lt] at hcon
      have hJ1 : J + 1 ≤ k := (hκ'ge _).trans hcon
      exact Nat.findGreatest_is_greatest (Nat.lt_succ_self J) hJ1 hcon
    obtain ⟨F, hFcard, hF⟩ := s.card_cells_le m K (dec t).2 J
    -- the scale
    have hwδ : s.w J ≤ δ k := by
      have hsum : 1 / δ k ≤ ∑ k' ∈ Finset.range (κ' (J + 1)), 1 / δ k' :=
        Finset.single_le_sum (f := fun k' => 1 / δ k') (fun k' _ => (one_div_pos.2 (hδ k')).le)
          (Finset.mem_range.2 hkJ)
      have hL : (L (J + 1) : ℝ) ≤ s.ρ (J + 1) := by exact_mod_cast hs (J + 1)
      have hρM : (s.ρ (J + 1) : ℝ) ≤ s.M (J + 2) := by
        rw [s.M_succ (J + 1)]; push_cast
        have : (1 : ℝ) ≤ s.M (J + 1) := by exact_mod_cast s.M_pos _
        have : (0 : ℝ) ≤ s.ρ (J + 1) := Nat.cast_nonneg _
        nlinarith
      have h1 : 1 / δ k ≤ s.M (J + 2) := hsum.trans ((Nat.le_ceil _).trans (hL.trans hρM))
      rw [GadgetSeq.w, ← one_div]
      rw [div_le_iff₀ (hδ k)] at h1
      rw [div_le_iff₀ (by exact_mod_cast s.M_pos _)]
      linarith
    refine ⟨F.image (fun c : ℤ => (c : ℝ) * s.w J), (Finset.card_image_le).trans ?_, ?_⟩
    · have hprod := prod_Ico_card_le K h i₀ hi₀ m (J + 2)
      have hB' := hκ J k ((hκ'κ J).trans hJk)
      calc F.card ≤ s.M m * ∏ i ∈ Finset.Ico m (J + 2), (K i).card := hFcard
        _ ≤ s.M m * ((∏ i ∈ Finset.range i₀, ((K i).card + 1)) * H (J + 2)) :=
            Nat.mul_le_mul_left _ hprod
        _ = C * H (J + 2) := by ring
        _ ≤ J * H (J + 2) := Nat.mul_le_mul_right _ hCJ
        _ ≤ B k := hB'
    · rintro x ⟨hxP, hxI⟩
      have hc := hF x hxI (hmem x hxP)
      refine mem_iUnion₂.2 ⟨_, Finset.mem_image_of_mem _ hc, ?_⟩
      have hw := s.w_pos J
      have h1 := Int.floor_le (x / s.w J)
      have h2 := Int.lt_floor_add_one (x / s.w J)
      have h1' : (⌊x / s.w J⌋ : ℝ) * s.w J ≤ x := by
        have := mul_le_mul_of_nonneg_right h1 hw.le; rwa [div_mul_cancel₀ _ hw.ne'] at this
      have h2' : x < ((⌊x / s.w J⌋ : ℝ) + 1) * s.w J := by
        have := mul_lt_mul_of_pos_right h2 hw; rwa [div_mul_cancel₀ _ hw.ne'] at this
      rw [Metric.mem_ball, Real.dist_eq, abs_lt]
      constructor <;> nlinarith

/-- **Null-additive sets of reals are box-null**, with null sets as in the catalogue statement of
TBE-OP-1003. -/
theorem isBoxNull_of_nullAdditive {X : Set ℝ}
    (hX : ∀ N : Set ℝ, IsNull1 N → IsNull1 {z : ℝ | ∃ x ∈ X, ∃ t ∈ N, z = x + t}) :
    IsBoxNull X :=
  isBoxNull_of_volume fun N hN =>
    (isElemNull_iff_volume_eq_zero _).1 (hX N ((isElemNull_iff_volume_eq_zero N).2 hN))


end TopologyByExample.OpenProblems.Solutions.TbeOp1003

end
end _Consolidated_001

-- Source: TbeOp1003.lean
section _Consolidated_002

/-!
# TBE-OP-1003: products of null-additive sets of reals are null-additive in the plane

Tsaban's survey of selection principles (Problem 12.5, measure part) asks whether `X × Y` is
null-additive in `ℝ × ℝ` whenever `X, Y ⊆ ℝ` are null-additive in `ℝ`. T. Weiss proved that it is,
in ZFC (*Addendum to "On meager additive and null additive sets in the Cantor space 2^ω and in
ℝ"*, Bull. Pol. Acad. Sci. Math. 62 (2014), 1–9, Theorem 13; read directly). O. Zindulka
(*Null-additive sets and packing measures*, preprint, arXiv:2610.05283, Theorem 5.1 and
Corollary 6.12; read directly) obtains it again through a covering characterization of
null-additive sets; for subsets of the line his Theorem 5.1 uses Weiss's Addendum.

The Lean proof is not a formalization of either published proof: it is our own route to
Weiss's theorem, through a covering property close to Zindulka's. `IsBoxNull X` says that for
all scales `δ k > 0` and all bounds `B k → ∞`, `X` is a countable union of pieces each covered,
for all large `k`, by at most `B k` balls of radius `δ k`.

* Necessity (`isBoxNull_of_nullAdditive`): a null-additive set of reals is box-null. Our proof
  adapts to the reals the scheme of Shelah's characterization of null-additive sets (S. Shelah,
  *Every null-additive set is meager-additive*, arXiv:math/9406228, Lemma 10; read directly),
  with a construction of our own (the gadgets of `Gadget`) to deal with carries, in place of the
  prime-radix argument of Weiss's Theorem 1, and finishes with the counting step of Zindulka's
  proof of Theorem 5.1.
* Sufficiency and products (`nullAdditiveProduct_of_isBoxNull`): products of box-null sets are
  box-null in the plane, and box-null sets of the plane are null-additive; a direct
  Borel–Cantelli argument of our own.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp1003

/-- **TBE-OP-1003** holds: if `X, Y ⊆ ℝ` are null-additive, then `X × Y` is null-additive in
`ℝ × ℝ`. -/
theorem proved : SelectionAndReals.NullAdditiveProductClosed := by
  rw [nullAdditiveProductClosed_iff]
  intro X Y hX hY N hN
  exact nullAdditiveProduct_of_isBoxNull (isBoxNull_of_nullAdditive hX)
    (isBoxNull_of_nullAdditive hY) hN

end TopologyByExample.OpenProblems.Solutions.TbeOp1003

end
end _Consolidated_002
