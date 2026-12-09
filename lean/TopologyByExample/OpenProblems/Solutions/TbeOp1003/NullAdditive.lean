/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp1003.Boxes
public import TopologyByExample.OpenProblems.SelectionAndReals

/-!
# Sets with small covers are null-additive

Machinery towards TBE-OP-1003, the catalogue statement
`TopologyByExample.OpenProblems.SelectionAndReals.NullAdditiveProductClosed`: if `X` and `Y` are
null-additive subsets of the line, is `X ×ˢ Y` null-additive in the plane? This file does not
resolve the problem. It proves the sufficiency direction of the covering characterization of
null-additivity, and that it is preserved by products:

* `isNull2_add_of_hasSmallCovers2`: if `Z` has planar small covers (`HasSmallCovers2 h Z`) then
  `Z + N` is null for every planar null set `N`;
* `nullAdditiveProduct_of_covers`: if `X` and `Y` are countable unions of sets with small covers
  (`HasSmallCovers`), then `X ×ˢ Y` is null-additive in the plane, in exactly the form of the
  conclusion of the catalogue statement.

The converse direction for the line, in the box-counting form `IsBoxNull` of the file
`BoxNull`, is proved in the file `Necessity`; the two together give TBE-OP-1003.

The proof of `isNull2_add_of_hasSmallCovers2` is a direct Borel–Cantelli argument of our own;
O. Zindulka's preprint *Null-additive sets and packing measures* argues through packing measures
instead, and the result corresponds to the sufficiency half of its characterization. From a null set
`N` take one sequence of open rectangles `R j` with summable areas covering every point of `N`
infinitely often. Cut the indices into consecutive finite blocks `J n` whose total area is at most
`2⁻ⁿ / (9 (h n + 1))`, and let `ε n` be at most every side of the nonempty rectangles of `J n`. If
`F n` is an `ε n`-net of `Z` with at most `h n` points, then every `q + t` with `q ∈ Z`, `t ∈ N`
lies, for infinitely many `n`, in a translate `y + R j` (`y ∈ F n`, `j ∈ J n`) enlarged by `ε n` on
each side; these enlarged translates have total area at most `2⁻ⁿ`, so their upper limit is null.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Filter Finset Topology

namespace TopologyByExample.OpenProblems.Solutions.TbeOp1003

/-- The catalogue statement of TBE-OP-1003, written with `IsNull1` and `IsNull2`. -/
theorem nullAdditiveProductClosed_iff :
    SelectionAndReals.NullAdditiveProductClosed ↔ ∀ X Y : Set ℝ,
      (∀ N : Set ℝ, IsNull1 N → IsNull1 {z : ℝ | ∃ x ∈ X, ∃ t ∈ N, z = x + t}) →
      (∀ N : Set ℝ, IsNull1 N → IsNull1 {z : ℝ | ∃ y ∈ Y, ∃ t ∈ N, z = y + t}) →
      ∀ N : Set (ℝ × ℝ), IsNull2 N →
        IsNull2 {p : ℝ × ℝ | ∃ q ∈ X ×ˢ Y, ∃ t ∈ N, p = (q.1 + t.1, q.2 + t.2)} :=
  Iff.rfl

/-- A set lying, for every `n₀`, in the union of the sets `W n`, `n ≥ n₀`, is null provided each
`W n` has a cover with bound `2⁻ⁿ`. -/
theorem isNull2_of_frequently {S : Set (ℝ × ℝ)} {W : ℕ → Set (ℝ × ℝ)}
    (hW : ∀ n, RectCover (W n) ((1 / 2 : ℝ) ^ n))
    (hS : ∀ z ∈ S, ∀ n₀, ∃ n ≥ n₀, z ∈ W n) : IsNull2 S := by
  refine isNull2_iff_rectCover.2 fun δ hδ => ?_
  obtain ⟨n₀, hn₀⟩ := exists_pow_lt_of_lt_one (half_pos hδ) (by norm_num : (1 / 2 : ℝ) < 1)
  have hsum : Summable fun m : ℕ => (1 / 2 : ℝ) ^ (n₀ + m) := by
    simp_rw [pow_add]
    exact (summable_geometric_of_lt_one (by norm_num) (by norm_num)).mul_left _
  have htsum : ∑' m : ℕ, (1 / 2 : ℝ) ^ (n₀ + m) = 2 * (1 / 2 : ℝ) ^ n₀ := by
    simp_rw [pow_add]
    rw [tsum_mul_left, tsum_geometric_of_lt_one (by norm_num) (by norm_num)]; ring
  refine (rectCover_iUnion (N := fun m => W (n₀ + m)) (fun m => hW (n₀ + m)) hsum
    (fun m => by positivity)).mono (fun z hz => ?_) (by rw [htsum]; linarith)
  obtain ⟨n, hn, hzn⟩ := hS z hz n₀
  exact mem_iUnion.2 ⟨n - n₀, by rwa [Nat.add_sub_cancel' hn]⟩

/-- A finite set of indices admits a positive lower bound for a positive function on it. -/
theorem exists_pos_le_finset (s : Finset ℕ) (φ : ℕ → ℝ) (hφ : ∀ j, 0 < φ j) :
    ∃ ε > 0, ∀ j ∈ s, ε ≤ φ j := by
  classical
  induction s using Finset.induction_on with
  | empty => exact ⟨1, one_pos, by simp⟩
  | insert j s _ ih =>
    obtain ⟨ε, hε, hle⟩ := ih
    refine ⟨min ε (φ j), lt_min hε (hφ j), fun i hi => ?_⟩
    rcases Finset.mem_insert.1 hi with rfl | hi
    · exact min_le_right _ _
    · exact (min_le_left _ _).trans (hle i hi)

/-- For a strictly increasing `jb : ℕ → ℕ`, every `j ≥ jb M` lies in a block
`[jb n, jb (n + 1))` with `n ≥ M`. -/
theorem exists_block {jb : ℕ → ℕ} (hjb : StrictMono jb) {M j : ℕ} (hj : jb M ≤ j) :
    ∃ n ≥ M, jb n ≤ j ∧ j < jb (n + 1) := by
  classical
  have hex : ∃ p, j < jb p := ⟨j + 1, lt_of_lt_of_le (Nat.lt_succ_self j) (hjb.le_apply)⟩
  have hpj : j < jb (Nat.find hex) := Nat.find_spec hex
  have hMp : M < Nat.find hex := by
    by_contra hcon
    exact absurd (lt_of_lt_of_le hpj (hjb.monotone (not_lt.1 hcon))) (not_lt.2 hj)
  obtain ⟨n, hn⟩ : ∃ n, Nat.find hex = n + 1 := ⟨Nat.find hex - 1, by omega⟩
  refine ⟨n, by omega, not_lt.1 (Nat.find_min hex (by omega)), hn ▸ hpj⟩

/-- **The Borel–Cantelli core.** For a null set `N` and a bound `h` there are scales `ε n > 0`
such that `Z + N` is null whenever every point of `Z` is, for all large `n`, within `ε n` (in
both coordinates) of one of the points `y n i`, `i < h n`. -/
theorem isNull2_add_core (h : ℕ → ℕ) {N : Set (ℝ × ℝ)} (hN : IsNull2 N) :
    ∃ ε : ℕ → ℝ, (∀ n, 0 < ε n) ∧ ∀ (Z : Set (ℝ × ℝ)) (y : ℕ → ℕ → ℝ × ℝ),
      (∀ z ∈ Z, ∀ᶠ n in atTop, ∃ i < h n, |z.1 - (y n i).1| < ε n ∧ |z.2 - (y n i).2| < ε n) →
      IsNull2 {p : ℝ × ℝ | ∃ q ∈ Z, ∃ t ∈ N, p = (q.1 + t.1, q.2 + t.2)} := by
  classical
  obtain ⟨a, b, c, d, hab, hsumm, hfreq⟩ := hN.exists_frequently
  set α : ℕ → ℝ := fun j => (b j - a j) * (d j - c j) with hα_def
  have hα0 : ∀ j, 0 ≤ α j := fun j =>
    mul_nonneg (sub_nonneg.2 (hab j).1) (sub_nonneg.2 (hab j).2)
  -- block boundaries
  set cn : ℕ → ℝ := fun n => (1 / 2 : ℝ) ^ n / (9 * ((h n : ℝ) + 1)) with hcn_def
  have hcn : ∀ n, 0 < cn n := fun n => by positivity
  have htail : ∀ n, ∃ g : ℕ, ∀ m ≥ g, ∑' k, α (k + m) ≤ cn n := fun n =>
    eventually_atTop.1 ((tendsto_sum_nat_add α).eventually (ge_mem_nhds (hcn n)))
  choose g hg using htail
  set jb : ℕ → ℕ := fun n => n + ∑ i ∈ range (n + 1), g i with hjb_def
  have hjb : StrictMono jb := strictMono_nat_of_lt_succ fun n => by
    simp only [jb, Finset.sum_range_succ _ (n + 1)]; omega
  have hjbg : ∀ n, g n ≤ jb n := fun n => by
    have := Finset.single_le_sum (f := g) (fun i _ => Nat.zero_le _)
      (Finset.self_mem_range_succ n)
    simp only [jb]; omega
  set L : ℕ → ℕ := fun n => jb (n + 1) - jb n with hL_def
  have hblock : ∀ n, ∑ k ∈ range (L n), α (jb n + k) ≤ cn n := by
    intro n
    calc ∑ k ∈ range (L n), α (jb n + k) = ∑ k ∈ range (L n), α (k + jb n) := by
          simp_rw [add_comm (jb n)]
      _ ≤ ∑' k, α (k + jb n) :=
          ((summable_nat_add_iff (jb n)).2 hsumm).sum_le_tsum _ fun k _ => hα0 _
      _ ≤ cn n := hg n (jb n) (hjbg n)
  -- the scales `ε n`
  set nd : ℕ → Prop := fun j => a j < b j ∧ c j < d j with hnd_def
  set φ : ℕ → ℝ := fun j => if nd j then min (b j - a j) (d j - c j) else 1 with hφ_def
  have hφ : ∀ j, 0 < φ j := fun j => by
    simp only [φ]; split_ifs with hj
    · exact lt_min (sub_pos.2 hj.1) (sub_pos.2 hj.2)
    · exact one_pos
  have hε := fun n => exists_pos_le_finset (range (L n)) (fun k => φ (jb n + k)) fun k => hφ _
  choose ε hεpos hεle using hε
  refine ⟨ε, hεpos, fun Z y hy => ?_⟩
  -- the enlarged translated rectangles
  let A : ℕ → ℕ → ℕ → ℝ := fun n i k =>
    if nd (jb n + k) then (y n i).1 + a (jb n + k) - ε n else 0
  let B : ℕ → ℕ → ℕ → ℝ := fun n i k =>
    if nd (jb n + k) then (y n i).1 + b (jb n + k) + ε n else 0
  let C : ℕ → ℕ → ℕ → ℝ := fun n i k =>
    if nd (jb n + k) then (y n i).2 + c (jb n + k) - ε n else 0
  let D : ℕ → ℕ → ℕ → ℝ := fun n i k =>
    if nd (jb n + k) then (y n i).2 + d (jb n + k) + ε n else 0
  let W : ℕ → Set (ℝ × ℝ) := fun n => {z | ∃ i < h n, ∃ k < L n,
    z ∈ Ioo (A n i k) (B n i k) ×ˢ Ioo (C n i k) (D n i k)}
  have hW : ∀ n, RectCover (W n) ((1 / 2 : ℝ) ^ n) := by
    intro n
    have hterm : ∀ i, ∀ k < L n,
        (B n i k - A n i k) * (D n i k - C n i k) ≤ 9 * α (jb n + k) := by
      intro i k hkL
      by_cases hk : nd (jb n + k)
      · simp only [A, B, C, D, hk, ↓reduceIte, α]
        have h1 := hεle n k (Finset.mem_range.2 hkL)
        simp only [φ, hk, ↓reduceIte, le_min_iff] at h1
        have e1 : (y n i).1 + b (jb n + k) + ε n - ((y n i).1 + a (jb n + k) - ε n)
            ≤ 3 * (b (jb n + k) - a (jb n + k)) := by linarith
        have e2 : (y n i).2 + d (jb n + k) + ε n - ((y n i).2 + c (jb n + k) - ε n)
            ≤ 3 * (d (jb n + k) - c (jb n + k)) := by linarith
        have := mul_le_mul e1 e2 (by linarith [hεpos n, hk.2]) (by linarith [hk.1])
        linarith
      · simp only [A, B, C, D, hk, ↓reduceIte, sub_self, mul_zero]
        exact mul_nonneg (by norm_num) (hα0 _)
    refine rectCover_of_finite (H := h n) (L := L n) (fun i k => ?_) (fun z hz => hz) ?_
    · by_cases hk : nd (jb n + k)
      · simp only [A, B, C, D, hk, ↓reduceIte]
        constructor <;> linarith [hεpos n, hk.1, hk.2]
      · simp only [A, B, C, D, hk, ↓reduceIte]; exact ⟨le_rfl, le_rfl⟩
    · calc ∑ i ∈ range (h n), ∑ k ∈ range (L n), (B n i k - A n i k) * (D n i k - C n i k)
          ≤ ∑ i ∈ range (h n), ∑ k ∈ range (L n), 9 * α (jb n + k) :=
            Finset.sum_le_sum fun i _ => Finset.sum_le_sum fun k hk =>
              hterm i k (Finset.mem_range.1 hk)
        _ = (h n : ℝ) * 9 * ∑ k ∈ range (L n), α (jb n + k) := by
            rw [Finset.sum_const, Finset.card_range, nsmul_eq_mul, ← Finset.mul_sum]; ring
        _ ≤ (h n : ℝ) * 9 * cn n := by gcongr; exact hblock n
        _ = (1 / 2 : ℝ) ^ n * ((h n : ℝ) / ((h n : ℝ) + 1)) := by
            simp only [cn]; field_simp
        _ ≤ (1 / 2 : ℝ) ^ n :=
            mul_le_of_le_one_right (by positivity) (div_le_one_of_le₀ (by linarith)
              (by positivity))
  refine isNull2_of_frequently hW ?_
  rintro _ ⟨q, hq, t, ht, rfl⟩ n₀
  obtain ⟨N₁, hN₁⟩ := eventually_atTop.1 (hy q hq)
  obtain ⟨j, hj, htj⟩ := hfreq t ht (jb (max n₀ N₁))
  obtain ⟨n, hn, hjn₁, hjn₂⟩ := exists_block hjb hj
  obtain ⟨i, hi, h₁, h₂⟩ := hN₁ n ((le_max_right _ _).trans hn)
  obtain ⟨⟨ha, hb⟩, hc, hd⟩ := htj
  have hjk : jb n + (j - jb n) = j := Nat.add_sub_cancel' hjn₁
  have hnd : nd j := ⟨ha.trans hb, hc.trans hd⟩
  refine ⟨n, (le_max_left _ _).trans hn, i, hi, j - jb n, by simp only [L]; omega, ?_⟩
  simp only [A, B, C, D, hjk, hnd, ↓reduceIte, Set.mem_prod, Set.mem_Ioo]
  rw [abs_lt] at h₁ h₂
  refine ⟨⟨?_, ?_⟩, ?_, ?_⟩ <;> linarith [h₁.1, h₁.2, h₂.1, h₂.2]

/-- **Sets with small covers are null-additive.** If `Z` has planar small covers with some bound
`h`, then `Z + N` is null for every null set `N`. -/
theorem isNull2_add_of_hasSmallCovers2 {h : ℕ → ℕ} {Z N : Set (ℝ × ℝ)}
    (hZ : HasSmallCovers2 h Z) (hN : IsNull2 N) :
    IsNull2 {p : ℝ × ℝ | ∃ q ∈ Z, ∃ t ∈ N, p = (q.1 + t.1, q.2 + t.2)} := by
  obtain ⟨ε, hεpos, hcore⟩ := isNull2_add_core h hN
  obtain ⟨y, hy⟩ := hZ.exists_seq ε hεpos
  exact hcore Z y hy

/-- **Countable unions of sets with small covers have null-additive products.** If `X` and `Y`
are each covered by countably many sets with small covers, then `X ×ˢ Y + N` is null for every
planar null set `N`. This is the conclusion of the catalogue statement of TBE-OP-1003 for such
`X` and `Y`. -/
theorem nullAdditiveProduct_of_covers {X Y : Set ℝ} {S T : ℕ → Set ℝ}
    (hX : X ⊆ ⋃ m, S m) (hY : Y ⊆ ⋃ m, T m)
    (hS : ∀ m, ∃ h, HasSmallCovers h (S m)) (hT : ∀ m, ∃ h, HasSmallCovers h (T m))
    {N : Set (ℝ × ℝ)} (hN : IsNull2 N) :
    IsNull2 {p : ℝ × ℝ | ∃ q ∈ X ×ˢ Y, ∃ t ∈ N, p = (q.1 + t.1, q.2 + t.2)} := by
  choose hS hS' using hS
  choose hT hT' using hT
  refine (isNull2_iUnion (S := fun j => {p : ℝ × ℝ | ∃ q ∈ S (Nat.unpair j).1 ×ˢ
      T (Nat.unpair j).2, ∃ t ∈ N, p = (q.1 + t.1, q.2 + t.2)}) fun j =>
      isNull2_add_of_hasSmallCovers2 ((hS' _).prod (hT' _)) hN).mono ?_
  rintro _ ⟨q, ⟨hq₁, hq₂⟩, t, ht, rfl⟩
  obtain ⟨m, hm⟩ := mem_iUnion.1 (hX hq₁)
  obtain ⟨m', hm'⟩ := mem_iUnion.1 (hY hq₂)
  exact mem_iUnion.2 ⟨Nat.pair m m', q, by simpa [Nat.unpair_pair] using And.intro hm hm',
    t, ht, rfl⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp1003
