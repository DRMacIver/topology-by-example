/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Homeomorphisms
public import TopologyByExample.Spaces.OmegaOne
public import TopologyByExample.Theorems.HomeomorphismGroupCore

/-!
# Solution to TBE-OP-5098

Resolves `HomeomorphismGroupsRowMUA3x085HomogeneousAndHomeomorphismFixedPointProperHF3C4D3` in the
affirmative by constructing the rational open long ray
`RationalOpenLongRay.Space := (ω₁ ×ₗ [0, 1)_ℚ) \ {(0, 0)}` with its order topology:

* `T0Space Space`: immediate from `OrderTopology Space` on a linear order.
* `¬PreconnectedSpace Space`: the cut `{(⊥, q) | q² < 1 / 2}` is a nonempty proper clopen subset
  (since `√(1 / 2)` is irrational).
* `HomogeneousSpace Space`: given `x, y : Space`, choose `γ > max (fst x) (fst y)`; the initial
  segments `(-∞, x)`, `(-∞, y)` and the open intervals `(x, (γ, 0))`, `(y, (γ, 0))` are all
  countable, nonempty, densely ordered linear orders without endpoints, so Cantor's back-and-forth
  theorem (`Order.iso_of_countable_dense`) yields an order-isomorphism sending `x ↦ y` and fixing
  `[(γ, 0), ∞)` pointwise.
* `HomeomorphismFixedPointProperty Space`: for any `h : Space ≃ₜ Space`, each initial segment
  `I(α) = {p | fst p < α}` is countable and every countable set has a bounded first coordinate in
  `ω₁`, so a countable-sup closure ordinal `λ < ω₁` satisfies `h '' I(λ) = I(λ)`. Because `(λ, 0)`
  is the unique point of `closure (I(λ)) \ I(λ)`, `h` fixes `(λ, 0)`.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Filter Topology TopologicalSpace TopologyByExample Prod.Lex

namespace RationalOpenLongRay

/-- The half-open rational interval `[0, 1) ∩ ℚ`. -/
abbrev Q0 : Type := Ico (0 : ℚ) 1

/-- The rational number `0` in `[0, 1) ∩ ℚ`. -/
def qZero : Q0 := ⟨0, le_rfl, zero_lt_one⟩

/-- The rational number `1 / 2` in `[0, 1) ∩ ℚ`. -/
def qHalf : Q0 := ⟨1 / 2, by norm_num, by norm_num⟩

/-- The rational number `3 / 4` in `[0, 1) ∩ ℚ`. -/
def qThreeQuarters : Q0 := ⟨3 / 4, by norm_num, by norm_num⟩

/-- The rational open long ray `(ω₁ ×ₗ [0, 1)_ℚ) \ {(⊥, 0)}`. -/
@[ext]
structure Space where
  /-- The underlying pair in `ω₁ ×ₗ [0, 1)_ℚ`. -/
  val : OmegaOne ×ₗ Q0
  /-- Strict positivity: excludes the least element `(⊥, 0)`. -/
  pos : toLex ((⊥ : OmegaOne), qZero) < val

/-- First coordinate in `ω₁`. -/
def fst (p : Space) : OmegaOne := (ofLex p.val).1

/-- Second coordinate in `[0, 1) ∩ ℚ`. -/
def snd (p : Space) : Q0 := (ofLex p.val).2

/-- Smart constructor from `(α, q)` with `toLex (⊥, 0) < toLex (α, q)`. -/
def mkPair (α : OmegaOne) (q : Q0) (h : toLex ((⊥ : OmegaOne), qZero) < toLex (α, q)) : Space :=
  ⟨toLex (α, q), h⟩

/-- Linear order on `Space` induced by the lexicographic order on `ω₁ ×ₗ [0, 1)_ℚ`. -/
noncomputable instance instLinearOrder : LinearOrder Space :=
  LinearOrder.lift' Space.val (fun _ _ h ↦ Space.ext h)

/-- Order topology on `Space`. -/
noncomputable instance instTopologicalSpace : TopologicalSpace Space :=
  Preorder.topology Space

/-- `Space` carries its order topology. -/
instance instOrderTopology : OrderTopology Space := ⟨rfl⟩

private theorem lt_iff (p q : Space) :
    p < q ↔ fst p < fst q ∨ (fst p = fst q ∧ snd p < snd q) := by
  change p.val < q.val ↔ _
  rcases toLex.surjective p.val with ⟨⟨a, s⟩, hp⟩
  rcases toLex.surjective q.val with ⟨⟨b, t⟩, hq⟩
  simp only [fst, snd, ← hp, ← hq, ofLex_toLex, toLex_lt_toLex]

private theorem le_iff (p q : Space) :
    p ≤ q ↔ fst p < fst q ∨ (fst p = fst q ∧ snd p ≤ snd q) := by
  change p.val ≤ q.val ↔ _
  rcases toLex.surjective p.val with ⟨⟨a, s⟩, hp⟩
  rcases toLex.surjective q.val with ⟨⟨b, t⟩, hq⟩
  simp only [fst, snd, ← hp, ← hq, ofLex_toLex, toLex_le_toLex]

private theorem pos_iff (α : OmegaOne) (q : Q0) :
    toLex ((⊥ : OmegaOne), qZero) < toLex (α, q) ↔ ⊥ < α ∨ (α = ⊥ ∧ (0 : ℚ) < q.val) := by
  rw [toLex_lt_toLex]
  constructor
  · rintro (h | ⟨h1, h2⟩)
    · exact Or.inl h
    · exact Or.inr ⟨h1.symm, h2⟩
  · rintro (h | ⟨h1, h2⟩)
    · exact Or.inl h
    · exact Or.inr ⟨h1.symm, h2⟩

/-- Any pair `(α, q)` with `⊥ < α` is strictly above `(⊥, 0)`. -/
theorem mk_pos_of_gt_bot {α : OmegaOne} (hα : ⊥ < α) (q : Q0) :
    toLex ((⊥ : OmegaOne), qZero) < toLex (α, q) :=
  (pos_iff α q).2 (Or.inl hα)

/-- Any pair `(α, q)` with `0 < q` is strictly above `(⊥, 0)`. -/
theorem mk_pos_of_qpos (α : OmegaOne) {q : Q0} (hq : (0 : ℚ) < q.val) :
    toLex ((⊥ : OmegaOne), qZero) < toLex (α, q) := by
  rcases eq_or_lt_of_le (bot_le (a := α)) with h | h
  · exact (pos_iff α q).2 (Or.inr ⟨h.symm, hq⟩)
  · exact (pos_iff α q).2 (Or.inl h)

/-- Helper point `(α, 0)` for `⊥ < α`. -/
def ofPosOrd (α : OmegaOne) (hα : ⊥ < α) : Space :=
  mkPair α qZero (mk_pos_of_gt_bot hα qZero)

/-- `Space` has no least element. -/
instance instNoMinOrder : NoMinOrder Space where
  exists_lt p := by
    rcases eq_or_lt_of_le (bot_le (a := fst p)) with h | h
    · have hpos : (0 : ℚ) < (snd p).val := by
        have hp := p.pos
        rcases toLex.surjective p.val with ⟨⟨a, s⟩, heq⟩
        have ha : a = ⊥ := by simpa [fst, ← heq] using h.symm
        subst ha
        rw [← heq, pos_iff] at hp
        rcases hp with hlt | ⟨_, hq⟩
        · exact absurd hlt (lt_irrefl _)
        · simpa [snd, ← heq] using hq
      let q' : Q0 := ⟨(snd p).val / 2, by linarith, by linarith [(snd p).property.2]⟩
      refine ⟨mkPair ⊥ q' (mk_pos_of_qpos ⊥ (by dsimp [q']; linarith)), ?_⟩
      rw [lt_iff]
      right
      refine ⟨by simpa [mkPair, fst] using h, ?_⟩
      change (snd p).val / 2 < (snd p).val
      linarith
    · refine ⟨mkPair ⊥ qHalf (mk_pos_of_qpos ⊥ (by norm_num [qHalf])), ?_⟩
      rw [lt_iff]
      exact Or.inl (by simpa [mkPair, fst] using h)

/-- `Space` has no greatest element. -/
instance instNoMaxOrder : NoMaxOrder Space where
  exists_gt p := by
    refine ⟨ofPosOrd (Order.succ (fst p)) (Order.bot_lt_succ _), ?_⟩
    rw [lt_iff]
    exact Or.inl (Order.lt_succ (fst p))

/-- `Space` is densely ordered. -/
instance instDenselyOrdered : DenselyOrdered Space where
  dense p q hpq := by
    rw [lt_iff] at hpq
    rcases hpq with hlt | ⟨heq, hqlt⟩
    · let s' : Q0 := ⟨((snd p).val + 1) / 2,
        by linarith [(snd p).property.1], by linarith [(snd p).property.2]⟩
      have hspos : (0 : ℚ) < s'.val := by dsimp [s']; linarith [(snd p).property.1]
      refine ⟨mkPair (fst p) s' (mk_pos_of_qpos (fst p) hspos), ?_, ?_⟩
      · rw [lt_iff]; right
        refine ⟨by simp [mkPair, fst], ?_⟩
        change (snd p).val < ((snd p).val + 1) / 2
        linarith [(snd p).property.2]
      · rw [lt_iff]; left
        simpa [mkPair, fst] using hlt
    · let s' : Q0 := ⟨((snd p).val + (snd q).val) / 2,
        by linarith [(snd p).property.1, (snd q).property.1],
        by linarith [(snd p).property.2, (snd q).property.2]⟩
      have hspos : (0 : ℚ) < s'.val := by
        dsimp [s']; have h1 : (snd p).val < (snd q).val := hqlt
        linarith [(snd p).property.1]
      refine ⟨mkPair (fst p) s' (mk_pos_of_qpos (fst p) hspos), ?_, ?_⟩
      · rw [lt_iff]; right
        refine ⟨by simp [mkPair, fst], ?_⟩
        change (snd p).val < ((snd p).val + (snd q).val) / 2
        have h1 : (snd p).val < (snd q).val := hqlt
        linarith
      · rw [lt_iff]; right
        refine ⟨by simpa [mkPair, fst] using heq, ?_⟩
        change ((snd p).val + (snd q).val) / 2 < (snd q).val
        have h1 : (snd p).val < (snd q).val := hqlt
        linarith

private theorem sq_ne_half (q : ℚ) : q ^ 2 ≠ 1 / 2 := by
  intro h
  have h2 : ((2 * q : ℚ) : ℝ) ^ 2 = 2 := by
    have : (2 * q) ^ 2 = (2 : ℚ) := by linarith
    exact_mod_cast this
  have hsq : |((2 * q : ℚ) : ℝ)| = Real.sqrt 2 := by
    rw [← Real.sqrt_sq_eq_abs, h2]
  have hirr := irrational_sqrt_two
  rw [← hsq] at hirr
  rcases le_or_gt (0 : ℚ) (2 * q) with hge | hlt
  · rw [abs_of_nonneg (by exact_mod_cast hge)] at hirr
    exact hirr ⟨2 * q, rfl⟩
  · rw [abs_of_neg (by exact_mod_cast hlt)] at hirr
    exact hirr ⟨-(2 * q), by push_cast; rfl⟩

/-- `Space` is not preconnected: the cut `{(⊥, q) | q² < 1 / 2}` is nonempty, proper, and clopen. -/
theorem not_preconnected : ¬PreconnectedSpace Space := by
  intro hpc
  let U : Set Space := {p | fst p = ⊥ ∧ (snd p).val ^ 2 < 1 / 2}
  have hU_open : IsOpen U := by
    rw [isOpen_iff_mem_nhds]
    intro p hp
    have hq0 : (0 : ℚ) ≤ (snd p).val := (snd p).property.1
    have hq1 : (snd p).val < 1 := (snd p).property.2
    have hqsq : (snd p).val ^ 2 < 1 / 2 := hp.2
    let δ : ℚ := min ((1 - (snd p).val) / 2) ((1 / 2 - (snd p).val ^ 2) / 4)
    have hδpos : 0 < δ := lt_min (by linarith) (by linarith)
    have hδ1 : δ ≤ (1 - (snd p).val) / 2 := min_le_left _ _
    have hδ2 : δ ≤ (1 / 2 - (snd p).val ^ 2) / 4 := min_le_right _ _
    let q' : Q0 := ⟨(snd p).val + δ, by linarith, by linarith⟩
    let b : Space := mkPair ⊥ q' (mk_pos_of_qpos ⊥ (by dsimp [q']; linarith))
    have hpb : p < b := by
      rw [lt_iff]; right
      refine ⟨by simpa [b, mkPair, fst] using hp.1, ?_⟩
      change (snd p).val < (snd p).val + δ; linarith
    refine Filter.mem_of_superset (isOpen_Iio.mem_nhds hpb) fun z hz ↦ ?_
    have hzlt : z < b := hz
    rw [lt_iff] at hzlt
    rcases hzlt with h1 | ⟨h1, h2⟩
    · exact absurd (show fst z < ⊥ from h1) (not_lt_of_ge bot_le)
    · refine ⟨h1, ?_⟩
      have hzq : (snd z).val < (snd p).val + δ := h2
      have hzq0 : 0 ≤ (snd z).val := (snd z).property.1
      have hδle1 : δ ≤ 1 := by linarith
      have hsq : ((snd p).val + δ) ^ 2 < 1 / 2 := by nlinarith
      nlinarith
  have hUc_open : IsOpen Uᶜ := by
    rw [isOpen_iff_mem_nhds]
    intro p hp
    by_cases hbot : fst p = ⊥
    · have hge : 1 / 2 ≤ (snd p).val ^ 2 := by
        by_contra hlt; push Not at hlt; exact hp ⟨hbot, hlt⟩
      have hgt : 1 / 2 < (snd p).val ^ 2 :=
        lt_of_le_of_ne hge (sq_ne_half (snd p).val).symm
      have hqpos : 0 < (snd p).val := by
        have h0 := (snd p).property.1
        rcases eq_or_lt_of_le h0 with h | h
        · rw [← h] at hgt; norm_num at hgt
        · exact h
      have hq1 : (snd p).val < 1 := (snd p).property.2
      let δ : ℚ := min ((snd p).val / 2) (((snd p).val ^ 2 - 1 / 2) / 3)
      have hδpos : 0 < δ := lt_min (by linarith) (by linarith)
      have hδ1 : δ ≤ (snd p).val / 2 := min_le_left _ _
      have hδ2 : δ ≤ ((snd p).val ^ 2 - 1 / 2) / 3 := min_le_right _ _
      let q' : Q0 := ⟨(snd p).val - δ, by linarith, by linarith⟩
      let a : Space := mkPair ⊥ q' (mk_pos_of_qpos ⊥ (by dsimp [q']; linarith))
      have hap : a < p := by
        rw [lt_iff]; right
        refine ⟨by simpa [a, mkPair, fst] using hbot.symm, ?_⟩
        change (snd p).val - δ < (snd p).val; linarith
      refine Filter.mem_of_superset (isOpen_Ioi.mem_nhds hap) fun z hz ↦ ?_
      intro hzU
      have haz : a < z := hz
      rw [lt_iff] at haz
      rcases haz with h1 | ⟨_, h2⟩
      · exact absurd (hzU.1 ▸ (show ⊥ < fst z from h1)) (lt_irrefl _)
      · have hzq : (snd p).val - δ < (snd z).val := h2
        have hsub_pos : 0 < (snd p).val - δ := by linarith
        have hsq : 1 / 2 < ((snd p).val - δ) ^ 2 := by nlinarith
        nlinarith [hzU.2]
    · let a : Space := mkPair ⊥ qThreeQuarters
        (mk_pos_of_qpos ⊥ (by norm_num [qThreeQuarters]))
      have hap : a < p := by
        rw [lt_iff]; left
        exact lt_of_le_of_ne bot_le (Ne.symm hbot)
      refine Filter.mem_of_superset (isOpen_Ioi.mem_nhds hap) fun z hz ↦ ?_
      intro hzU
      have haz : a < z := hz
      rw [lt_iff] at haz
      rcases haz with h1 | ⟨_, h2⟩
      · exact absurd (hzU.1 ▸ (show ⊥ < fst z from h1)) (lt_irrefl _)
      · have hzq : (3 / 4 : ℚ) < (snd z).val := h2
        nlinarith [hzU.2]
  have hne1 : (univ ∩ U).Nonempty :=
    ⟨mkPair ⊥ qHalf (mk_pos_of_qpos ⊥ (by norm_num [qHalf])), trivial,
      by simp [U, mkPair, fst, snd, qHalf]; norm_num⟩
  have hne2 : (univ ∩ Uᶜ).Nonempty :=
    ⟨mkPair ⊥ qThreeQuarters (mk_pos_of_qpos ⊥ (by norm_num [qThreeQuarters])), trivial,
      by simp [U, mkPair, fst, snd, qThreeQuarters]; norm_num⟩
  obtain ⟨z, _, hz1, hz2⟩ := hpc.isPreconnected_univ U Uᶜ hU_open hUc_open
    (fun z _ ↦ em (z ∈ U)) hne1 hne2
  exact hz2 hz1

private theorem countable_Iio_fst (α : OmegaOne) : ({p : Space | fst p < α}).Countable := by
  let f : {p : Space | fst p < α} → Iio α × Q0 := fun p ↦ (⟨fst p.val, p.property⟩, snd p.val)
  have hfinj : Function.Injective f := by
    rintro ⟨p, hp⟩ ⟨q, hq⟩ heq
    apply Subtype.ext
    apply Space.ext
    have h1 : fst p = fst q := congrArg (fun z : Iio α × Q0 ↦ z.1.val) heq
    have h2 : snd p = snd q := congrArg (fun z : Iio α × Q0 ↦ z.2) heq
    rcases toLex.surjective p.val with ⟨⟨a, s⟩, hpv⟩
    rcases toLex.surjective q.val with ⟨⟨b, t⟩, hqv⟩
    simp only [fst, snd, ← hpv, ← hqv, ofLex_toLex] at h1 h2
    rw [← hpv, ← hqv, h1, h2]
  have : Countable (Iio α) := (OmegaOne.countable_Iio α).to_subtype
  have : Countable {p : Space | fst p < α} := hfinj.countable
  exact Set.to_countable _

private theorem countable_Iic_fst (α : OmegaOne) : ({p : Space | fst p ≤ α}).Countable :=
  (countable_Iio_fst (Order.succ α)).mono fun _ hp ↦
    lt_of_le_of_lt hp (Order.lt_succ α)

/-- `Space` is homogeneous: Cantor's back-and-forth theorem yields an order-automorphism sending
any `x` to any `y` while fixing a tail pointwise. -/
theorem homogeneous : HomogeneousSpace Space := by
  constructor
  intro x y
  let γ : OmegaOne := Order.succ (max (fst x) (fst y))
  have hγpos : ⊥ < γ := Order.bot_lt_succ _
  let cut : Space := ofPosOrd γ hγpos
  have hx_lt : x < cut := by
    rw [lt_iff]; left
    exact (le_max_left (fst x) (fst y)).trans_lt (Order.lt_succ _)
  have hy_lt : y < cut := by
    rw [lt_iff]; left
    exact (le_max_right (fst x) (fst y)).trans_lt (Order.lt_succ _)
  have hL_props : ∀ z : Space,
      Countable (Iio z) ∧ DenselyOrdered (Iio z) ∧ NoMinOrder (Iio z) ∧
        NoMaxOrder (Iio z) ∧ Nonempty (Iio z) := fun z ↦ by
    have hcnt : (Iio z).Countable := (countable_Iic_fst (fst z)).mono fun p hp ↦ by
      have hp' : p < z := hp
      rw [lt_iff] at hp'
      rcases hp' with h | ⟨h, _⟩
      · exact h.le
      · exact h.le
    refine ⟨hcnt.to_subtype, ?_, ?_, ?_, ?_⟩
    · refine ⟨fun a b hab ↦ ?_⟩
      obtain ⟨c, hac, hcb⟩ := exists_between (show a.val < b.val from hab)
      exact ⟨⟨c, hcb.trans b.property⟩, hac, hcb⟩
    · refine ⟨fun a ↦ ?_⟩
      obtain ⟨c, hca⟩ := exists_lt a.val
      exact ⟨⟨c, hca.trans a.property⟩, hca⟩
    · refine ⟨fun a ↦ ?_⟩
      obtain ⟨c, hac, hcz⟩ := exists_between (show a.val < z from a.property)
      exact ⟨⟨c, hcz⟩, hac⟩
    · obtain ⟨c, hcz⟩ := exists_lt z
      exact ⟨⟨c, hcz⟩⟩
  have hM_props : ∀ z : Space, z < cut →
      Countable (Ioo z cut) ∧ DenselyOrdered (Ioo z cut) ∧ NoMinOrder (Ioo z cut) ∧
        NoMaxOrder (Ioo z cut) ∧ Nonempty (Ioo z cut) := fun z hzc ↦ by
    have hcnt : (Ioo z cut).Countable := (countable_Iic_fst γ).mono fun p hp ↦ by
      have hp2 : p < cut := hp.2
      rw [lt_iff] at hp2
      rcases hp2 with h | ⟨h, _⟩
      · exact h.le
      · exact h.le
    refine ⟨hcnt.to_subtype, ?_, ?_, ?_, ?_⟩
    · refine ⟨fun a b hab ↦ ?_⟩
      obtain ⟨c, hac, hcb⟩ := exists_between (show a.val < b.val from hab)
      exact ⟨⟨c, a.property.1.trans hac, hcb.trans b.property.2⟩, hac, hcb⟩
    · refine ⟨fun a ↦ ?_⟩
      obtain ⟨c, hzc', hca⟩ := exists_between (show z < a.val from a.property.1)
      exact ⟨⟨c, hzc', hca.trans a.property.2⟩, hca⟩
    · refine ⟨fun a ↦ ?_⟩
      obtain ⟨c, hac, hcc⟩ := exists_between (show a.val < cut from a.property.2)
      exact ⟨⟨c, a.property.1.trans hac, hcc⟩, hac⟩
    · obtain ⟨c, hzc', hcc⟩ := exists_between hzc
      exact ⟨⟨c, hzc', hcc⟩⟩
  obtain ⟨_, _, _, _, _⟩ := hL_props x
  obtain ⟨_, _, _, _, _⟩ := hL_props y
  obtain ⟨_, _, _, _, _⟩ := hM_props x hx_lt
  obtain ⟨_, _, _, _, _⟩ := hM_props y hy_lt
  obtain ⟨eL⟩ := Order.iso_of_countable_dense (Iio x) (Iio y)
  obtain ⟨eM⟩ := Order.iso_of_countable_dense (Ioo x cut) (Ioo y cut)
  classical
  let fwd : Space → Space := fun p ↦
    if h1 : p < x then (eL ⟨p, h1⟩).val
    else if h2 : p = x then y
    else if h3 : p < cut then (eM ⟨p, lt_of_le_of_ne (not_lt.1 h1) (Ne.symm h2), h3⟩).val
    else p
  let bwd : Space → Space := fun p ↦
    if h1 : p < y then (eL.symm ⟨p, h1⟩).val
    else if h2 : p = y then x
    else if h3 : p < cut then (eM.symm ⟨p, lt_of_le_of_ne (not_lt.1 h1) (Ne.symm h2), h3⟩).val
    else p
  have hmono : StrictMono fwd := by
    intro a b hab
    dsimp [fwd]
    by_cases ha1 : a < x
    · simp only [ha1, ↓reduceDIte]
      by_cases hb1 : b < x
      · simp only [hb1, ↓reduceDIte]
        exact eL.strictMono (show (⟨a, ha1⟩ : Iio x) < ⟨b, hb1⟩ from hab)
      · simp only [hb1, ↓reduceDIte]
        by_cases hb2 : b = x
        · simp only [hb2, ↓reduceDIte]
          exact (eL ⟨a, ha1⟩).property
        · simp only [hb2, ↓reduceDIte]
          by_cases hb3 : b < cut
          · simp only [hb3, ↓reduceDIte]
            exact (eL ⟨a, ha1⟩).property.trans
              (eM ⟨b, lt_of_le_of_ne (not_lt.1 hb1) (Ne.symm hb2), hb3⟩).property.1
          · simp only [hb3, ↓reduceDIte]
            exact (eL ⟨a, ha1⟩).property.trans (hy_lt.trans_le (not_lt.1 hb3))
    · simp only [ha1, ↓reduceDIte]
      have hnb1 : ¬(b < x) := not_lt_of_ge ((not_lt.1 ha1).trans hab.le)
      simp only [hnb1, ↓reduceDIte]
      by_cases ha2 : a = x
      · simp only [ha2, ↓reduceDIte]
        have hnb2 : b ≠ x := ne_of_gt (ha2 ▸ hab)
        simp only [hnb2, ↓reduceDIte]
        by_cases hb3 : b < cut
        · simp only [hb3, ↓reduceDIte]
          exact (eM ⟨b, lt_of_le_of_ne (not_lt.1 hnb1) (Ne.symm hnb2), hb3⟩).property.1
        · simp only [hb3, ↓reduceDIte]
          exact hy_lt.trans_le (not_lt.1 hb3)
      · simp only [ha2, ↓reduceDIte]
        have hxa : x < a := lt_of_le_of_ne (not_lt.1 ha1) (Ne.symm ha2)
        have hnb2 : b ≠ x := ne_of_gt (hxa.trans hab)
        simp only [hnb2, ↓reduceDIte]
        by_cases ha3 : a < cut
        · simp only [ha3, ↓reduceDIte]
          by_cases hb3 : b < cut
          · simp only [hb3, ↓reduceDIte]
            exact eM.strictMono
              (show (⟨a, hxa, ha3⟩ : Ioo x cut) < ⟨b, hxa.trans hab, hb3⟩ from hab)
          · simp only [hb3, ↓reduceDIte]
            exact (eM ⟨a, hxa, ha3⟩).property.2.trans_le (not_lt.1 hb3)
        · simp only [ha3, ↓reduceDIte]
          have hnb3 : ¬(b < cut) := not_lt_of_ge ((not_lt.1 ha3).trans hab.le)
          simp only [hnb3, ↓reduceDIte]
          exact hab
  have hleft : Function.LeftInverse bwd fwd := by
    intro p
    dsimp [fwd, bwd]
    by_cases h1 : p < x
    · simp only [h1, ↓reduceDIte]
      have hq : (eL ⟨p, h1⟩).val < y := (eL ⟨p, h1⟩).property
      simp only [hq, ↓reduceDIte]
      exact congrArg Subtype.val (eL.symm_apply_apply ⟨p, h1⟩)
    · simp only [h1, ↓reduceDIte]
      by_cases h2 : p = x
      · subst h2
        simp only [lt_irrefl, ↓reduceDIte]
      · simp only [h2, ↓reduceDIte]
        by_cases h3 : p < cut
        · simp only [h3, ↓reduceDIte]
          have hxp : x < p := lt_of_le_of_ne (not_lt.1 h1) (Ne.symm h2)
          have hq1 : ¬((eM ⟨p, hxp, h3⟩).val < y) :=
            not_lt_of_gt (eM ⟨p, hxp, h3⟩).property.1
          have hq2 : (eM ⟨p, hxp, h3⟩).val ≠ y :=
            ne_of_gt (eM ⟨p, hxp, h3⟩).property.1
          have hq3 : (eM ⟨p, hxp, h3⟩).val < cut :=
            (eM ⟨p, hxp, h3⟩).property.2
          simp only [hq1, hq2, hq3, ↓reduceDIte]
          exact congrArg Subtype.val (eM.symm_apply_apply ⟨p, hxp, h3⟩)
        · simp only [h3, ↓reduceDIte]
          have hp1 : ¬(p < y) := not_lt_of_gt (hy_lt.trans_le (not_lt.1 h3))
          have hp2 : p ≠ y := ne_of_gt (hy_lt.trans_le (not_lt.1 h3))
          simp only [hp1, hp2, ↓reduceDIte]
  have hright : Function.RightInverse bwd fwd := by
    intro p
    dsimp [fwd, bwd]
    by_cases h1 : p < y
    · simp only [h1, ↓reduceDIte]
      have hq : (eL.symm ⟨p, h1⟩).val < x := (eL.symm ⟨p, h1⟩).property
      simp only [hq, ↓reduceDIte]
      exact congrArg Subtype.val (eL.apply_symm_apply ⟨p, h1⟩)
    · simp only [h1, ↓reduceDIte]
      by_cases h2 : p = y
      · subst h2
        simp only [lt_irrefl, ↓reduceDIte]
      · simp only [h2, ↓reduceDIte]
        by_cases h3 : p < cut
        · simp only [h3, ↓reduceDIte]
          have hyp : y < p := lt_of_le_of_ne (not_lt.1 h1) (Ne.symm h2)
          have hq1 : ¬((eM.symm ⟨p, hyp, h3⟩).val < x) :=
            not_lt_of_gt (eM.symm ⟨p, hyp, h3⟩).property.1
          have hq2 : (eM.symm ⟨p, hyp, h3⟩).val ≠ x :=
            ne_of_gt (eM.symm ⟨p, hyp, h3⟩).property.1
          have hq3 : (eM.symm ⟨p, hyp, h3⟩).val < cut :=
            (eM.symm ⟨p, hyp, h3⟩).property.2
          simp only [hq1, hq2, hq3, ↓reduceDIte]
          exact congrArg Subtype.val (eM.apply_symm_apply ⟨p, hyp, h3⟩)
        · simp only [h3, ↓reduceDIte]
          have hp1 : ¬(p < x) := not_lt_of_gt (hx_lt.trans_le (not_lt.1 h3))
          have hp2 : p ≠ x := ne_of_gt (hx_lt.trans_le (not_lt.1 h3))
          simp only [hp1, hp2, ↓reduceDIte]
  let e : Space ≃o Space :=
    { toEquiv := ⟨fwd, bwd, hleft, hright⟩
      map_rel_iff' := hmono.le_iff_le }
  refine ⟨e.toHomeomorph, ?_⟩
  change fwd x = y
  simp [fwd]

/-- `Space` has the homeomorphism fixed-point property: every autohomeomorphism fixes `(λ, 0)` at
some countable limit ordinal `λ < ω₁` closed under `h` and `h.symm`. -/
theorem hfpp : HomeomorphismFixedPointProperty Space := by
  constructor
  intro h
  have hstep : ∀ α : OmegaOne, ∃ β : OmegaOne, α < β ∧
      ∀ p : Space, fst p < α → fst (h p) < β ∧ fst (h.symm p) < β := fun α ↦ by
    have hcnt1 : (h '' {p : Space | fst p < α}).Countable := (countable_Iio_fst α).image h
    have hcnt2 : (h.symm '' {p : Space | fst p < α}).Countable :=
      (countable_Iio_fst α).image h.symm
    obtain ⟨c1, hc1⟩ := OmegaOne.bddAbove_of_countable (hcnt1.image fst)
    obtain ⟨c2, hc2⟩ := OmegaOne.bddAbove_of_countable (hcnt2.image fst)
    let β : OmegaOne := Order.succ (max α (max c1 c2))
    refine ⟨β, (le_max_left _ _).trans_lt (Order.lt_succ _), fun p hp ↦ ?_⟩
    have h1 : fst (h p) ≤ c1 := hc1 ⟨h p, ⟨p, hp, rfl⟩, rfl⟩
    have h2 : fst (h.symm p) ≤ c2 := hc2 ⟨h.symm p, ⟨p, hp, rfl⟩, rfl⟩
    exact ⟨(h1.trans ((le_max_left c1 c2).trans (le_max_right α _))).trans_lt (Order.lt_succ _),
      (h2.trans ((le_max_right c1 c2).trans (le_max_right α _))).trans_lt (Order.lt_succ _)⟩
  choose step hstep_gt hstep_bd using hstep
  let seq : ℕ → OmegaOne := Nat.rec (Order.succ ⊥) fun _ cur ↦ step cur
  have hseq_lt : ∀ n, seq n < seq (n + 1) := fun n ↦ hstep_gt (seq n)
  have hbdd : BddAbove (range seq) := OmegaOne.bddAbove_of_countable (countable_range seq)
  let lam : OmegaOne := sSup (range seq)
  have hseq_le : ∀ n, seq n ≤ lam := fun n ↦ le_csSup hbdd ⟨n, rfl⟩
  have hseq_lt_lam : ∀ n, seq n < lam := fun n ↦ (hseq_lt n).trans_le (hseq_le (n + 1))
  have hlam_pos : ⊥ < lam := (Order.bot_lt_succ ⊥).trans (hseq_lt_lam 0)
  have hex_gt : ∀ β < lam, ∃ n, β < seq n := by
    intro β hβ
    by_contra h
    push Not at h
    have hle : lam ≤ β := csSup_le ⟨seq 0, 0, rfl⟩ (by rintro _ ⟨n, rfl⟩; exact h n)
    exact not_lt_of_ge hle hβ
  let I : Set Space := {p : Space | fst p < lam}
  have hI_img : h '' I = I := by
    ext q
    constructor
    · rintro ⟨p, hp, rfl⟩
      obtain ⟨n, hn⟩ := hex_gt (fst p) hp
      exact (hstep_bd (seq n) p hn).1.trans (hseq_lt_lam (n + 1))
    · intro hq
      refine ⟨h.symm q, ?_, h.apply_symm_apply q⟩
      obtain ⟨n, hn⟩ := hex_gt (fst q) hq
      exact (hstep_bd (seq n) q hn).2.trans (hseq_lt_lam (n + 1))
  let p0 : Space := ofPosOrd lam hlam_pos
  have hbd_eq : closure I \ I = {p0} := by
    ext q
    simp only [Set.mem_sdiff, mem_singleton_iff]
    constructor
    · rintro ⟨hqcl, hqnot⟩
      have hge : lam ≤ fst q := not_lt.1 hqnot
      by_contra hne
      have hp0q : p0 < q := by
        rw [lt_iff]
        rcases eq_or_lt_of_le hge with heq | hlt
        · right
          refine ⟨heq, ?_⟩
          have h0le : (0 : ℚ) ≤ (snd q).val := (snd q).property.1
          rcases eq_or_lt_of_le h0le with h0 | h0
          · exfalso
            apply hne
            apply Space.ext
            rcases toLex.surjective q.val with ⟨⟨a, s⟩, hqv⟩
            simp only [fst, snd, ← hqv, ofLex_toLex] at heq h0
            have hs : s = qZero := Subtype.ext h0.symm
            rw [← hqv, ← heq, hs]; rfl
          · exact h0
        · exact Or.inl hlt
      obtain ⟨z, hzp, hzI⟩ := (mem_closure_iff.1 hqcl) (Ioi p0) isOpen_Ioi hp0q
      have hlt : p0 < z := hzp
      rw [lt_iff] at hlt
      rcases hlt with h1 | ⟨h1, _⟩
      · exact not_lt_of_ge (le_of_lt (show lam < fst z from h1)) hzI
      · exact not_lt_of_ge (le_of_eq (show lam = fst z from h1)) hzI
    · rintro rfl
      refine ⟨?_, lt_irrefl lam⟩
      rw [mem_closure_iff_nhds]
      intro U hU
      obtain ⟨a, b, ⟨hap0, hp0b⟩, hsub⟩ := (mem_nhds_iff_exists_Ioo_subset (a := p0)).1 hU
      have hal : fst a < lam := by
        rw [lt_iff] at hap0
        rcases hap0 with h1 | ⟨_, h2⟩
        · exact h1
        · exact absurd (show (snd a).val < 0 from h2) (not_lt_of_ge (snd a).property.1)
      obtain ⟨n, hn⟩ := hex_gt (fst a) hal
      have hseq_mono : ∀ m, seq 0 ≤ seq m := fun m ↦ by
        induction m with
        | zero => exact le_rfl
        | succ k ih => exact ih.trans (hseq_lt k).le
      have hsn_pos : ⊥ < seq n := (Order.bot_lt_succ ⊥).trans_le (hseq_mono n)
      let z : Space := ofPosOrd (seq n) hsn_pos
      refine ⟨z, hsub ⟨?_, ?_⟩, ?_⟩
      · rw [lt_iff]; exact Or.inl hn
      · exact (lt_iff z p0 |>.2 (Or.inl (hseq_lt_lam n))).trans hp0b
      · exact hseq_lt_lam n
  have hfix : h '' {p0} = {p0} := by
    rw [← hbd_eq, image_sdiff h.injective, h.image_closure I, hI_img]
  have hmem : h p0 ∈ ({p0} : Set Space) := hfix ▸ ⟨p0, rfl, rfl⟩
  exact ⟨p0, hmem⟩

end RationalOpenLongRay

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5098

open FrontierMined in
/-- Affirmative solution to TBE-OP-5098: `RationalOpenLongRay.Space` is `T₀`, homogeneous, not
preconnected, and has the homeomorphism fixed-point property. -/
theorem proved :
    HomeomorphismGroupsRowMUA3x085HomogeneousAndHomeomorphismFixedPointProperHF3C4D3 :=
  ⟨RationalOpenLongRay.Space, inferInstance,
    RationalOpenLongRay.not_preconnected,
    RationalOpenLongRay.hfpp,
    RationalOpenLongRay.homogeneous,
    inferInstance⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp5098
