/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp1003.GadgetCount
public import TopologyByExample.OpenProblems.Solutions.TbeOp1003.CellMeasure
public import TopologyByExample.OpenProblems.Solutions.TbeOp1003.BaireStep
public import TopologyByExample.OpenProblems.Solutions.TbeOp1003.SeqFacts
public import Mathlib.Data.Rat.Denumerable

/-!
# Block digits of null-additive sets of reals

Fix a gadget sequence `s`. We prove that the upper limit `s.nullSet` of its open sets is null
(`GadgetSeq.volume_nullSet`), and that every null-additive set `X ⊆ ℝ` is a countable union of
pieces on which, from some slot on, the mixed-radix digit of slot `j` takes at most `j 2ʲ⁺³`
values for all large `j` (`GadgetSeq.blockDigits`).

The proof follows the scheme of S. Shelah, *Every null-additive set is meager-additive*
(Israel J. Math. 89 (1995); arXiv:math/9406228), Lemma 10, transported to the reals. Since
`X + s.nullSet` is null, it lies in an open set `G` whose complement `F` meets every rational
interval that it meets in positive measure. For `x ∈ X` the closed sets
`{y | ∀ j ≥ m, y - x ∉ U j}` cover `F`, so by the Baire category theorem some rational
interval `τ` meets `F` inside one of them: this defines the countably many pieces `(τ, m)`.
For a fixed piece and level `j`, the witnesses of distinct digits have translates of `U j`
missing `τ ∩ F`; the single-level count `GadgetSeq.level_bound` (from `Gadget.card_bad_le`)
then bounds the number of digits by comparing with the measure of `τ ∩ F`, as in Shelah's
inequality comparing `a · 2^(n_(j+1))` with the size of an intersection of translates. Only one
level is counted at a time, so no independence between levels is needed. In the reals the role
of Shelah's disjoint binary blocks is played by the gadgets; the treatment of carries (prime
moduli inside one slot, a buffer digit, and rounding real translates to cells) is our own
variant of the prime-radix method of T. Weiss, *Addendum* (Bull. Pol. Acad. Sci. Math. 62
(2014)), Theorem 1, and is not taken from a published proof.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set MeasureTheory Filter

namespace TopologyByExample.OpenProblems.Solutions.TbeOp1003

namespace GadgetSeq

variable (s : GadgetSeq)

/-- The cells have positive width. -/
theorem w_pos (j : ℕ) : 0 < s.w j := inv_pos.2 (Nat.cast_pos.2 (s.M_pos _))

/-- A period of gadget `j` has `ρ j * ρ (j + 1)` cells. -/
theorem Q_eq (j : ℕ) : (s.gad j).Q = s.ρ j * s.ρ (j + 1) := by
  simp only [Gadget.Q, ρ, s.chain j]

/-- A period of gadget `j` has length `1 / M j`. -/
theorem Q_mul_w (j : ℕ) : ((s.gad j).Q : ℝ) * s.w j = ((s.M j : ℕ) : ℝ)⁻¹ := by
  have h1 := s.ρ_pos j
  have h2 := s.ρ_pos (j + 1)
  have h3 := s.M_pos j
  rw [w, Q_eq, M_succ, M_succ]
  push_cast
  field_simp

/-- A period has at least one cell. -/
theorem Q_pos (j : ℕ) : 0 < (s.gad j).Q := by
  rw [Q_eq]; exact Nat.mul_pos (s.ρ_pos _) (s.ρ_pos _)

/-- The radices grow: `ρ (j + 1) ≥ j + 1` (from the buffer condition). -/
theorem ρ_succ_ge (j : ℕ) : j + 1 ≤ s.ρ (j + 1) := by
  have hS : 0 < (s.gad j).S := Finset.prod_pos fun q hq => (s.gad j).p_pos q
    (Finset.mem_range.1 hq)
  have hR := s.ρ_pos j
  have := s.hbuf j
  rw [ρ, s.chain j, Gadget.W]
  calc j + 1 ≤ (j + 1) * (s.gad j).R := Nat.le_mul_of_pos_right _ hR
    _ ≤ (s.gad j).G := this
    _ ≤ (s.gad j).G * (s.gad j).S := Nat.le_mul_of_pos_right _ hS

/-- The partial products tend to infinity: `M j ≥ j - 1`. -/
theorem M_ge (j : ℕ) : (j : ℝ) - 1 ≤ s.M j := by
  rcases j with _ | j
  · have : (0 : ℝ) ≤ s.M 0 := Nat.cast_nonneg _
    push_cast; linarith
  · rcases j with _ | j
    · have := s.M_pos 1; push_cast; linarith [show (0:ℝ) < s.M 1 from by exact_mod_cast this]
    · rw [M_succ]
      have h1 : (1 : ℝ) ≤ s.M (j + 1) := by exact_mod_cast s.M_pos _
      have h2 : ((j + 1 : ℕ) : ℝ) ≤ s.ρ (j + 1) := by exact_mod_cast s.ρ_succ_ge j
      push_cast at h2 ⊢
      nlinarith

/-- The sets `U j` are open. -/
theorem isOpen_U (j : ℕ) : IsOpen (s.U j) :=
  isOpen_iUnion fun _ => isOpen_iUnion fun _ => isOpen_Ioo

/-- `U j` lies in the corresponding union of half-open cells. -/
theorem U_subset (j : ℕ) : s.U j ⊆ cellSet (s.w j) (s.gad j).PU :=
  iUnion₂_mono fun _ _ => Ioo_subset_Ico_self

/-- On `(-n, n)`, the set `U j` has measure at most `2⁻ʲ (2n + 3)`. -/
theorem volume_inter_U_le (j n : ℕ) :
    volume (Ioo (-(n : ℝ)) n ∩ s.U j) ≤ ENNReal.ofReal ((1 / 2) ^ j * (2 * n + 3)) := by
  have hQ := s.Q_pos j
  have hQr : (0 : ℝ) < (s.gad j).Q := by exact_mod_cast hQ
  refine (measure_mono (inter_subset_inter_right _ (s.U_subset j))).trans
    ((volume_Ioo_inter_cellSet_le (s.w_pos j) hQ _ (s.gad j).PU_add_Q (by linarith
      [(Nat.cast_nonneg n : (0 : ℝ) ≤ n)])).trans (ENNReal.ofReal_le_ofReal ?_))
  have hc := (s.gad j).card_PU_le (δ := (1 / 2) ^ j) (s.hδ j)
  have hQw : 3 * ((s.gad j).Q : ℝ) * s.w j ≤ 3 := by
    rw [mul_assoc, Q_mul_w]
    have : (1 : ℝ) ≤ s.M j := by exact_mod_cast s.M_pos j
    have := inv_le_one_of_one_le₀ this
    linarith
  have hd : (((Finset.range (s.gad j).Q).filter (fun c : ℕ => (s.gad j).PU (c : ℤ))).card : ℝ)
      / (s.gad j).Q ≤ (1 / 2) ^ j := by rw [div_le_iff₀ hQr]; exact hc
  have hn : (0 : ℝ) ≤ n := Nat.cast_nonneg n
  have h0 : 0 ≤ (n : ℝ) - -(n : ℝ) + 3 * ((s.gad j).Q : ℝ) * s.w j := by
    have := s.w_pos j; nlinarith
  calc _ ≤ (1 / 2 : ℝ) ^ j * ((n : ℝ) - -(n : ℝ) + 3 * ((s.gad j).Q : ℝ) * s.w j) :=
        mul_le_mul_of_nonneg_right hd h0
    _ ≤ _ := by gcongr; linarith

/-- The upper limit of the sets `U j` is Lebesgue null. -/
theorem volume_nullSet : volume s.nullSet = 0 := by
  have hn : ∀ n : ℕ, volume (s.nullSet ∩ Ioo (-(n : ℝ)) n) = 0 := by
    intro n
    set c : ℝ := 2 * n + 3
    have hc : 0 ≤ c := by positivity
    have hle : ∀ m : ℕ, volume (s.nullSet ∩ Ioo (-(n : ℝ)) n) ≤
        ENNReal.ofReal (2 * c * (1 / 2) ^ m) := by
      intro m
      have hsub : s.nullSet ∩ Ioo (-(n : ℝ)) n ⊆ ⋃ i : ℕ, Ioo (-(n : ℝ)) n ∩ s.U (m + i) := by
        rintro x ⟨hx, hxn⟩
        obtain ⟨j, hj⟩ := mem_iUnion.1 (mem_iInter.1 hx m)
        obtain ⟨hmj, hxj⟩ := mem_iUnion.1 hj
        exact mem_iUnion.2 ⟨j - m, hxn, by rwa [Nat.add_sub_cancel' hmj]⟩
      have hsum : Summable fun i : ℕ => (1 / 2 : ℝ) ^ (m + i) * c := by
        simp_rw [pow_add, mul_assoc]
        exact (summable_geometric_two.mul_right c).mul_left _
      calc _ ≤ volume (⋃ i : ℕ, Ioo (-(n : ℝ)) n ∩ s.U (m + i)) := measure_mono hsub
        _ ≤ ∑' i, volume (Ioo (-(n : ℝ)) n ∩ s.U (m + i)) := measure_iUnion_le _
        _ ≤ ∑' i : ℕ, ENNReal.ofReal ((1 / 2) ^ (m + i) * c) :=
            tsum_le_tsum fun i => s.volume_inter_U_le _ _
        _ = ENNReal.ofReal (∑' i : ℕ, (1 / 2) ^ (m + i) * c) :=
            (ENNReal.ofReal_tsum_of_nonneg (fun i => by positivity) hsum).symm
        _ = ENNReal.ofReal (2 * c * (1 / 2) ^ m) := by
            congr 1
            simp_rw [pow_add, mul_assoc]
            rw [tsum_mul_left, tsum_mul_right, tsum_geometric_two]; ring
    refine le_antisymm (ge_of_tendsto' (f := fun m : ℕ => ENNReal.ofReal (2 * c * (1 / 2) ^ m))
      (x := atTop) ?_ hle) bot_le
    have : Tendsto (fun m : ℕ => 2 * c * (1 / 2 : ℝ) ^ m) atTop (nhds (2 * c * 0)) :=
      (tendsto_pow_atTop_nhds_zero_of_lt_one (by norm_num) (by norm_num)).const_mul _
    rw [mul_zero] at this
    simpa using (ENNReal.tendsto_ofReal this)
  refine measure_mono_null (t := ⋃ n : ℕ, s.nullSet ∩ Ioo (-(n : ℝ)) n) ?_
    (measure_iUnion_null hn)
  intro x hx
  obtain ⟨n, hn⟩ := exists_nat_gt |x|
  exact mem_iUnion.2 ⟨n, hx, neg_lt_of_abs_lt hn, lt_of_abs_lt hn⟩

/-- A Bernoulli-type bound: `(1 - ε)ⁿ (1 + n ε) ≤ 1` for `0 ≤ ε ≤ 1`. -/
theorem pow_mul_one_add_le {ε : ℝ} (h0 : 0 ≤ ε) (h1 : ε ≤ 1) (n : ℕ) :
    (1 - ε) ^ n * (1 + n * ε) ≤ 1 := by
  have hb : 1 + n * ε ≤ (1 + ε) ^ n := one_add_mul_le_pow (by linarith) n
  calc (1 - ε) ^ n * (1 + n * ε) ≤ (1 - ε) ^ n * (1 + ε) ^ n :=
        mul_le_mul_of_nonneg_left hb (pow_nonneg (by linarith) _)
    _ = (1 - ε ^ 2) ^ n := by rw [← mul_pow]; ring
    _ ≤ 1 := pow_le_one₀ (by nlinarith) (by nlinarith)

/-- **The single-level count.** If `T ⊆ (a, b)` and every digit `d ∈ K` (at gadget `j`) is the
index digit of some real `x` with `T` disjoint from `x + U j`, then the measure of `T` is at most
`(|K| / G + (1 - 2⁻⁽ʲ⁺²⁾)^⌈|K|/2⌉) (b - a + 3 / M j)`. The translates of the witnesses, rounded
to cells, leave only the cells counted by `Gadget.card_bad_le`, up to a countable set. -/
theorem level_bound (j : ℕ) {T : Set ℝ} {a b : ℝ} (hT : T ⊆ Ioo a b) (hab : a ≤ b)
    (K : Finset ℕ) (hK : ∀ d ∈ K, ∃ x, s.dig j x = d ∧ ∀ y ∈ T, y - x ∉ s.U j) :
    volume T ≤ ENNReal.ofReal (((K.card : ℝ) / (s.gad j).G +
      (1 - (1 / 2 : ℝ) ^ (j + 2)) ^ ((K.card + 1) / 2)) * (b - a + 3 / s.M j)) := by
  classical
  choose! xs hxs using hK
  set w := s.w j with hw_def
  set g := s.gad j with hg
  have hw : 0 < w := s.w_pos j
  have hidx : ∀ d ∈ K, g.idx ⌊xs d / w⌋ = d := fun d hd => (hxs d hd).1
  set C : Finset ℤ := K.image (fun d => ⌊xs d / w⌋) with hC
  have hinj : Set.InjOn g.idx C := by
    rintro _ he _ he' h
    obtain ⟨d, hd, rfl⟩ := Finset.mem_image.1 he
    obtain ⟨d', hd', rfl⟩ := Finset.mem_image.1 he'
    rw [hidx d hd, hidx d' hd'] at h
    rw [h]
  have hcard : C.card = K.card := by
    refine Finset.card_image_of_injOn fun d hd d' hd' h => ?_
    have := congrArg g.idx h
    rwa [hidx d hd, hidx d' hd'] at this
  set E : Set ℝ := ⋃ d ∈ K, range (fun n : ℤ => xs d + n * w) with hE
  have hEc : E.Countable := (K.countable_toSet).biUnion fun _ _ => countable_range _
  set Bad : ℤ → Prop := fun c => ∀ e ∈ C, ¬ g.PV (c - e) with hBad
  have hsub : T ⊆ (Ioo a b ∩ cellSet w Bad) ∪ E := by
    intro y hy
    by_cases hyE : y ∈ E
    · exact Or.inr hyE
    refine Or.inl ⟨hT hy, mem_iUnion₂.2 ⟨⌊y / w⌋, ?_, ?_⟩⟩
    · intro e he hPV
      obtain ⟨d, hd, rfl⟩ := Finset.mem_image.1 he
      refine (hxs d hd).2 y hy ?_
      set t := (y - xs d) / w with ht
      have htint : ∀ n : ℤ, t ≠ n := by
        intro n hn
        refine hyE (mem_iUnion₂.2 ⟨d, hd, n, ?_⟩)
        change xs d + (n : ℝ) * w = y
        rw [← hn, ht]; field_simp; ring
      have ht' : t = y / w - xs d / w := by rw [ht, sub_div]
      have h1 := Int.floor_le (y / w)
      have h2 := Int.lt_floor_add_one (y / w)
      have h3 := Int.floor_le (xs d / w)
      have h4 := Int.lt_floor_add_one (xs d / w)
      have hlo : ⌊y / w⌋ - ⌊xs d / w⌋ - 1 ≤ ⌊t⌋ := by
        apply Int.le_floor.2; push_cast; linarith
      have hhi : ⌊t⌋ ≤ ⌊y / w⌋ - ⌊xs d / w⌋ := by
        have : ⌊t⌋ < ⌊y / w⌋ - ⌊xs d / w⌋ + 1 := by
          apply Int.floor_lt.2; push_cast; linarith
        omega
      have hPU : g.PU ⌊t⌋ := by
        obtain ⟨hA, hB⟩ := hPV.PU
        rcases (show ⌊t⌋ = ⌊y / w⌋ - ⌊xs d / w⌋ - 1 ∨ ⌊t⌋ = ⌊y / w⌋ - ⌊xs d / w⌋ by omega)
          with h | h <;> rw [h] <;> assumption
      have hlt : (⌊t⌋ : ℝ) < t := lt_of_le_of_ne (Int.floor_le t) (htint _).symm
      have hlt2 := Int.lt_floor_add_one t
      refine mem_iUnion₂.2 ⟨⌊t⌋, hPU, ?_, ?_⟩
      · have : (⌊t⌋ : ℝ) * w < t * w := mul_lt_mul_of_pos_right hlt hw
        rw [ht, div_mul_cancel₀ _ hw.ne'] at this; exact this
      · have : t * w < ((⌊t⌋ : ℝ) + 1) * w := mul_lt_mul_of_pos_right hlt2 hw
        rw [ht, div_mul_cancel₀ _ hw.ne'] at this; exact this
    · constructor
      · have := mul_le_mul_of_nonneg_right (Int.floor_le (y / w)) hw.le
        rwa [div_mul_cancel₀ _ hw.ne'] at this
      · have := mul_lt_mul_of_pos_right (Int.lt_floor_add_one (y / w)) hw
        rwa [div_mul_cancel₀ _ hw.ne'] at this
  have hper : ∀ c : ℤ, Bad (c + g.Q) ↔ Bad c := by
    intro c
    refine forall₂_congr fun e _ => ?_
    rw [show c + (g.Q : ℤ) - e = (c - e) + g.Q by ring, g.PV_add_Q]
  have hQ := s.Q_pos j
  have hQr : (0 : ℝ) < g.Q := by exact_mod_cast hQ
  have hε0 : (0 : ℝ) ≤ (1 / 2) ^ (j + 2) := by positivity
  have hcnt := g.card_bad_le C hinj hε0 (s.hε j)
  rw [hcard] at hcnt
  have hM : (0 : ℝ) < s.M j := by exact_mod_cast s.M_pos j
  calc volume T ≤ volume ((Ioo a b ∩ cellSet w Bad) ∪ E) := measure_mono hsub
    _ ≤ volume (Ioo a b ∩ cellSet w Bad) + volume E := measure_union_le _ _
    _ = volume (Ioo a b ∩ cellSet w Bad) := by rw [hEc.measure_zero, add_zero]
    _ ≤ _ := @volume_Ioo_inter_cellSet_le _ hw _ hQ Bad
          (fun c => (inferInstance : Decidable (∀ e ∈ C, ¬ g.PV (c - e)))) hper _ _ hab
    _ ≤ _ := by
        refine ENNReal.ofReal_le_ofReal ?_
        have hQw : ((s.gad j).Q : ℝ) * s.w j = ((s.M j : ℕ) : ℝ)⁻¹ := s.Q_mul_w j
        rw [mul_assoc 3, hQw, ← div_eq_mul_inv]
        have hnn : 0 ≤ b - a + 3 / (s.M j : ℝ) := by positivity
        refine mul_le_mul_of_nonneg_right ?_ hnn
        rw [div_le_iff₀ hQr, mul_comm]
        exact hcnt

open Classical in
/-- If a rational interval meets `F` in positive measure, then for all large `j` at most
`j 2ʲ⁺³` digits of slot `j` are index digits of reals `x` with `x + U j` disjoint from that
part of `F`. -/
theorem eventually_card_le {F : Set ℝ} {q₁ q₂ : ℚ} (hne : (Ioo (q₁ : ℝ) q₂ ∩ F).Nonempty)
    (hpos : 0 < volume (Ioo (q₁ : ℝ) q₂ ∩ F)) :
    ∀ᶠ j in atTop, ((Finset.range (s.ρ j)).filter (fun d => ∃ x, s.dig j x = d ∧
      ∀ y ∈ Ioo (q₁ : ℝ) q₂ ∩ F, y - x ∉ s.U j)).card ≤ j * 2 ^ (j + 3) := by
  classical
  obtain ⟨y₀, hy₀, -⟩ := hne
  have hℓ : (0 : ℝ) < q₂ - q₁ := by linarith [hy₀.1, hy₀.2]
  set ℓ : ℝ := q₂ - q₁
  set T := Ioo (q₁ : ℝ) q₂ ∩ F
  have hfin : volume T ≠ ⊤ :=
    ((measure_mono inter_subset_left).trans_lt (by simp [Real.volume_Ioo])).ne
  set lam := (volume T).toReal
  have hlam : 0 < lam := ENNReal.toReal_pos hpos.ne' hfin
  set c := lam / (4 * ℓ)
  have hc : 0 < c := by positivity
  obtain ⟨N, hN⟩ := exists_nat_ge (max (3 / ℓ + 2) (1 / c))
  filter_upwards [eventually_ge_atTop N] with j hj
  set K := (Finset.range (s.ρ j)).filter (fun d => ∃ x, s.dig j x = d ∧
      ∀ y ∈ Ioo (q₁ : ℝ) q₂ ∩ F, y - x ∉ s.U j)
  have hjr : (N : ℝ) ≤ j := by exact_mod_cast hj
  have hj1 : 3 / ℓ + 2 ≤ (j : ℝ) := (le_max_left _ _).trans (hN.trans hjr)
  have hj2 : 1 / c ≤ (j : ℝ) := (le_max_right _ _).trans (hN.trans hjr)
  have hlev := s.level_bound j (T := T) inter_subset_left (by linarith) K
    (fun d hd => (Finset.mem_filter.1 hd).2)
  have hk : K.card ≤ s.ρ j := (Finset.card_filter_le _ _).trans (by simp)
  have hG : (0 : ℝ) < (s.gad j).G := by exact_mod_cast (s.gad j).G_pos
  have hkG : (K.card : ℝ) / (s.gad j).G ≤ 1 / (j + 1) := by
    rw [div_le_div_iff₀ hG (by positivity), one_mul]
    have : (j + 1) * K.card ≤ (s.gad j).G :=
      (Nat.mul_le_mul_left _ hk).trans (s.hbuf j)
    exact_mod_cast (by linarith [this] : (K.card : ℕ) * (j + 1) ≤ (s.gad j).G)
  set ε : ℝ := (1 / 2) ^ (j + 2)
  have hε0 : 0 ≤ ε := by positivity
  have hε1 : ε ≤ 1 := pow_le_one₀ (by norm_num) (by norm_num)
  set n := (K.card + 1) / 2
  set Ex := (1 - ε) ^ n
  have hEx : 0 ≤ Ex := pow_nonneg (by linarith) _
  have hM : 3 / (s.M j : ℝ) ≤ ℓ := by
    have hMj := s.M_ge j
    have hMp : (0 : ℝ) < s.M j := by exact_mod_cast s.M_pos j
    rw [div_le_iff₀ hMp]
    have : 3 / ℓ ≤ s.M j := by linarith
    rw [div_le_iff₀ hℓ] at this; linarith
  have hlev' : lam ≤ ((K.card : ℝ) / (s.gad j).G + Ex) * (ℓ + 3 / s.M j) :=
    ENNReal.toReal_le_of_le_ofReal (by positivity) hlev
  have hj1c : 1 / ((j : ℝ) + 1) ≤ c := by
    rw [div_le_iff₀ (by positivity)]
    rw [div_le_iff₀ hc] at hj2
    nlinarith
  have hExc : c ≤ Ex := by
    have h2 : lam ≤ (c + Ex) * (2 * ℓ) := by
      calc lam ≤ ((K.card : ℝ) / (s.gad j).G + Ex) * (ℓ + 3 / s.M j) := hlev'
        _ ≤ (c + Ex) * (2 * ℓ) := by
            apply mul_le_mul (by linarith) (by linarith) (by positivity) (by positivity)
    have : lam = c * (4 * ℓ) := by simp only [c]; field_simp
    nlinarith
  have hbern := pow_mul_one_add_le hε0 hε1 n
  have hnε : (n : ℝ) * ε ≤ j := by
    have : c * (1 + n * ε) ≤ 1 :=
      (mul_le_mul_of_nonneg_right hExc (by positivity)).trans hbern
    have hcj : 1 ≤ c * j := by rw [div_le_iff₀ hc] at hj2; linarith
    nlinarith
  have hn : (n : ℝ) ≤ j * 2 ^ (j + 2) := by
    have h2 : ε * 2 ^ (j + 2) = 1 := by simp only [ε]; rw [← mul_pow]; norm_num
    calc (n : ℝ) = n * ε * 2 ^ (j + 2) := by rw [mul_assoc, h2, mul_one]
      _ ≤ j * 2 ^ (j + 2) := by gcongr
  have hn' : n ≤ j * 2 ^ (j + 2) := by exact_mod_cast hn
  have : K.card ≤ 2 * n := by omega
  calc K.card ≤ 2 * (j * 2 ^ (j + 2)) := by omega
    _ = j * 2 ^ (j + 3) := by ring

open Classical in
/-- **Block digits of a null-additive set.** Every null-additive set of reals is a countable union
of pieces `P i` such that, from some slot `m` on, the digit of slot `j` of each point of `P i`
lies in a set `K j` with at most `j 2ʲ⁺³` elements for all large `j`. -/
theorem blockDigits {X : Set ℝ}
    (hX : ∀ N : Set ℝ, volume N = 0 → volume {z : ℝ | ∃ x ∈ X, ∃ t ∈ N, z = x + t} = 0) :
    ∃ P : ℕ → Set ℝ, X ⊆ ⋃ i, P i ∧ ∀ i, ∃ m, ∃ K : ℕ → Finset ℕ,
      (∀ᶠ j in atTop, (K j).card ≤ j * 2 ^ (j + 3)) ∧ ∀ x ∈ P i, ∀ j ≥ m, s.dig j x ∈ K j := by
  obtain ⟨G, hGo, hZG, hFne, hpos⟩ := exists_open_superset_regular (hX _ s.volume_nullSet)
  let good : ℚ × ℚ → ℕ → ℝ → Prop := fun τ j x =>
    ∀ y ∈ Ioo (τ.1 : ℝ) τ.2 ∩ Gᶜ, y - x ∉ s.U j
  let piece : ℚ × ℚ → ℕ → Set ℝ := fun τ m =>
    if (Ioo (τ.1 : ℝ) τ.2 ∩ Gᶜ).Nonempty then {x | ∀ j ≥ m, good τ j x} else ∅
  let Kτ : ℚ × ℚ → ℕ → Finset ℕ := fun τ j =>
    if (Ioo (τ.1 : ℝ) τ.2 ∩ Gᶜ).Nonempty then
      (Finset.range (s.ρ j)).filter (fun d => ∃ x, s.dig j x = d ∧ good τ j x) else ∅
  let dec : ℕ → (ℚ × ℚ) × ℕ := fun i => (Denumerable.eqv ((ℚ × ℚ) × ℕ)).symm i
  refine ⟨fun i => piece (dec i).1 (dec i).2, ?_, fun i => ⟨(dec i).2, Kτ (dec i).1, ?_, ?_⟩⟩
  · intro x hx
    have hcl : ∀ m, IsClosed {y : ℝ | ∀ j ≥ m, y - x ∉ s.U j} := by
      intro m
      have : {y : ℝ | ∀ j ≥ m, y - x ∉ s.U j} =
          ⋂ (j) (_ : j ≥ m), (fun y => y - x) ⁻¹' (s.U j)ᶜ := by
        ext y; simp
      rw [this]
      exact isClosed_iInter fun j => isClosed_iInter fun _ =>
        (s.isOpen_U j).isClosed_compl.preimage (continuous_sub_right x)
    have hcov : Gᶜ ⊆ ⋃ m, {y : ℝ | ∀ j ≥ m, y - x ∉ s.U j} := by
      intro y hy
      by_contra hno
      have hN : y - x ∈ s.nullSet := by
        refine mem_iInter.2 fun m => ?_
        by_contra hm
        refine hno (mem_iUnion.2 ⟨m, fun j hj hyj => hm (mem_iUnion₂.2 ⟨j, hj, hyj⟩)⟩)
      exact hy (hZG ⟨x, hx, y - x, hN, by ring⟩)
    obtain ⟨q₁, q₂, m, hne, hsub⟩ :=
      exists_rat_Ioo_subset_of_closed_cover hGo.isClosed_compl hFne hcl hcov
    refine mem_iUnion.2 ⟨Denumerable.eqv ((ℚ × ℚ) × ℕ) ((q₁, q₂), m), ?_⟩
    simp only [dec, Equiv.symm_apply_apply, piece, hne, ↓reduceIte]
    exact fun j hj y hy => hsub hy j hj
  · by_cases hne : (Ioo ((dec i).1.1 : ℝ) (dec i).1.2 ∩ Gᶜ).Nonempty
    · simp only [Kτ, hne, ↓reduceIte]
      exact s.eventually_card_le hne (hpos _ _ hne)
    · simp only [Kτ, hne, ↓reduceIte]
      exact Eventually.of_forall fun j => by simp
  · intro x hx j hj
    by_cases hne : (Ioo ((dec i).1.1 : ℝ) (dec i).1.2 ∩ Gᶜ).Nonempty
    · simp only [piece, hne, ↓reduceIte] at hx
      simp only [Kτ, hne, ↓reduceIte, Finset.mem_filter, Finset.mem_range]
      exact ⟨(s.gad j).idx_lt _, x, rfl, hx j hj⟩
    · simp only [piece, hne, ↓reduceIte] at hx
      exact absurd hx (notMem_empty x)

end GadgetSeq

end TopologyByExample.OpenProblems.Solutions.TbeOp1003
