/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.NumberTheory.Real.Irrational
public import Mathlib.Topology.Baire.CompleteMetrizable
public import Mathlib.Topology.GDelta.MetrizableSpace
public import TopologyByExample.Spaces.NiemytzkiPlane

/-!
# Hart (2025): an Infinite Library

This file formalizes Klaas Pieter Hart, *An Infinite Library* (arXiv:2508.13325, August 2025):
a regular ($T_3$) space `HartLibrary` that is **not** completely regular, yet in which:

* every closed set is a $G_\delta$-set (`isGδ_of_isClosed`), and
* every singleton is a zero-set (`exists_continuous_zeroSet_singleton`).

## Construction

Starting from `RawL = {none} ⊔ (Niemytzki × ℕ × ℕ)`, where `none` is the point at infinity `∞` with
basic neighbourhoods `V_k = {none} ∪ {pt p m n | k ≤ m ∧ k ≤ n}`, we glue each column (book) `m`
alternately along the rational and irrational points of the `x`-axis of the Niemytzki plane `N`:

* for even `n` and rational `x`, `pt (axisPt x) m n ~ pt (axisPt x) m (n + 1)`;
* for odd `n` and irrational `x`, `pt (axisPt x) m n ~ pt (axisPt x) m (n + 1)`.

The quotient `HartLibrary` by this equivalence relation has closed quotient map `π`.

## Main results

* `HartLibrary.t1Space`, `HartLibrary.regularSpace`: `HartLibrary` is $T_1$ and regular ($T_3$).
* `HartLibrary.not_completelyRegularSpace`: `HartLibrary` is not completely regular.
* `HartLibrary.isGδ_of_isClosed`: every closed subset of `HartLibrary` is a $G_\delta$-set.
* `HartLibrary.exists_continuous_zeroSet_singleton`: every singleton `{x}` in `HartLibrary` is the
  zero-set `f ⁻¹' {0}` of a continuous real-valued function `f : C(HartLibrary, ℝ)`.

This file was written by Gemini (Google's AI model) working under the direction of David R.
MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology Function TopologicalSpace
open scoped Topology

namespace TopologyByExample.HartInfiniteLibrary

/-! ### Section 1: Niemytzki plane lemmas (Hart §1 and Lemma 2.2) -/

/-- In a Baire space, a countable intersection of dense `G_δ` sets is dense. -/
private theorem dense_iInter_of_isGδ_countable {X ι : Type*} [TopologicalSpace X] [BaireSpace X]
    [Countable ι] {G : ι → Set X} (hgd : ∀ i, IsGδ (G i)) (hdense : ∀ i, Dense (G i)) :
    Dense (⋂ i, G i) := by
  have hrep : ∀ i, ∃ U : ℕ → Set X, (∀ k, IsOpen (U k)) ∧ G i = ⋂ k, U k := by
    intro i
    obtain ⟨𝒮, h𝒮o, h𝒮cnt, h𝒮eq⟩ := hgd i
    by_cases hSe : 𝒮 = ∅
    · subst hSe
      exact ⟨fun _ ↦ univ, fun _ ↦ isOpen_univ, by simpa using h𝒮eq⟩
    · obtain ⟨e, he⟩ := h𝒮cnt.exists_eq_range (ne_empty_iff_nonempty.mp hSe)
      refine ⟨e, fun k ↦ h𝒮o (e k) (he ▸ mem_range_self k), ?_⟩
      rw [h𝒮eq, he, sInter_range]
  choose U hUo hUeq using hrep
  have hEq : (⋂ i, G i) = ⋂ p : ι × ℕ, U p.1 p.2 := by
    ext x
    simp only [mem_iInter, Prod.forall]
    exact ⟨fun h i k ↦ mem_iInter.mp (hUeq i ▸ h i) k,
      fun h i ↦ hUeq i ▸ mem_iInter.mpr (h i)⟩
  rw [hEq]
  refine dense_iInter_of_isOpen (fun p ↦ hUo p.1 p.2) fun p ↦ ?_
  exact (hdense p.1).mono (hUeq p.1 ▸ iInter_subset (U p.1) p.2)

/-- Every subset of the `x`-axis in the Niemytzki plane is closed. -/
theorem isClosed_of_subset_axis {S : Set Niemytzki} (hS : S ⊆ Niemytzki.axis) : IsClosed S := by
  rw [← isOpen_compl_iff, isOpen_iff_mem_nhds]
  intro p hp
  by_cases h0 : p.toPlane.2 = 0
  · obtain ⟨x, rfl⟩ : ∃ x, p = Niemytzki.axisPt x := ⟨_, Niemytzki.eq_axisPt h0⟩
    rw [(Niemytzki.hasBasis_nhds_axisPt x).mem_iff]
    refine ⟨1, zero_lt_one, fun q hq hqS ↦ ?_⟩
    rcases hq with rfl | hq
    · exact hp hqS
    · have hpos := Niemytzki.pos_of_mem_disc hq
      have hzero : q.toPlane.2 = 0 := hS hqS
      linarith
  · have hpos : 0 < p.toPlane.2 := lt_of_le_of_ne p.snd_nonneg (Ne.symm h0)
    have hopen : IsOpen {q : Niemytzki | 0 < q.toPlane.2} :=
      (isOpen_lt continuous_const continuous_snd).preimage Niemytzki.continuous_toPlane
    refine Filter.mem_of_superset (hopen.mem_nhds hpos) fun q hq hqS ↦ ?_
    have hqpos : 0 < q.toPlane.2 := hq
    have hzero : q.toPlane.2 = 0 := hS hqS
    linarith

/-- Baire category on an open interval `(a, b)`: if a dense `G_δ` subset `G` of `ℝ` is covered by a
countable family `A : ι → Set ℝ`, then some `A i` is dense in a nonempty open subinterval
`(c, d) ⊆ (a, b)`. -/
theorem exists_subinterval_dense_of_countable_cover {ι : Type*} [Countable ι]
    {G : Set ℝ} (hG_gd : IsGδ G) (hG_dense : Dense G)
    {A : ι → Set ℝ} (hcov : G ⊆ ⋃ i, A i) {a b : ℝ} (hab : a < b) :
    ∃ i : ι, ∃ c d : ℝ, a ≤ c ∧ c < d ∧ d ≤ b ∧ Ioo c d ⊆ closure (A i ∩ Ioo c d) := by
  by_contra! hall
  have hno_int : ∀ i : ι, interior (closure (A i)) ∩ Ioo a b = ∅ := by
    intro i
    rw [eq_empty_iff_forall_notMem]
    rintro x ⟨hxint, hxab⟩
    have hopen : IsOpen (interior (closure (A i)) ∩ Ioo a b) := isOpen_interior.inter isOpen_Ioo
    obtain ⟨δ, hδ, hball⟩ := Metric.isOpen_iff.mp hopen x ⟨hxint, hxab⟩
    refine (hall i (x - δ / 2) (x + δ / 2) ?_ (by linarith) ?_) ?_
    · have hmem : x - δ / 2 ∈ Ioo a b :=
        (hball (by
          rw [Metric.mem_ball, Real.dist_eq, sub_sub_cancel_left, abs_neg,
            abs_of_pos (by linarith)]
          linarith)).2
      exact hmem.1.le
    · have hmem : x + δ / 2 ∈ Ioo a b :=
        (hball (by
          rw [Metric.mem_ball, Real.dist_eq, add_sub_cancel_left, abs_of_pos (by linarith)]
          linarith)).2
      exact hmem.2.le
    · intro y hy
      have hy_ball : y ∈ Metric.ball x δ := by
        rw [Metric.mem_ball, Real.dist_eq, abs_lt]
        exact ⟨by linarith [hy.1], by linarith [hy.2]⟩
      have hy_cl : y ∈ closure (A i) := interior_subset (hball hy_ball).1
      rw [mem_closure_iff] at hy_cl ⊢
      intro U hUo hyU
      obtain ⟨z, hzU, hzA⟩ := hy_cl (U ∩ Ioo (x - δ / 2) (x + δ / 2))
        (hUo.inter isOpen_Ioo) ⟨hyU, hy⟩
      exact ⟨z, hzU.1, hzA, hzU.2⟩
  let W : ι → Set ℝ := fun i ↦ (closure (A i) ∩ Icc a b)ᶜ
  have hW_open : ∀ i, IsOpen (W i) := fun i ↦ (isClosed_closure.inter isClosed_Icc).isOpen_compl
  have hW_dense : ∀ i, Dense (W i) := by
    intro i
    rw [dense_iff_inter_open]
    intro O hOo ⟨x, hxO⟩
    by_cases hsub : O ⊆ Icc a b
    · obtain ⟨δ, hδ, hball⟩ := Metric.isOpen_iff.mp hOo x hxO
      have hx_ab : a ≤ x ∧ x ≤ b := hsub hxO
      have hne_oo : (O ∩ Ioo a b).Nonempty := by
        by_cases hxa : x = a
        · refine ⟨a + min (δ / 2) ((b - a) / 2), ?_, ?_, ?_⟩
          · exact hball (by
              rw [Metric.mem_ball, hxa, Real.dist_eq, add_sub_cancel_left,
                abs_of_pos (lt_min (by linarith) (by linarith))]
              linarith [min_le_left (δ / 2) ((b - a) / 2)])
          · linarith [lt_min (show 0 < δ / 2 by linarith) (show 0 < (b - a) / 2 by linarith)]
          · linarith [min_le_right (δ / 2) ((b - a) / 2)]
        · by_cases hxb : x = b
          · refine ⟨b - min (δ / 2) ((b - a) / 2), ?_, ?_, ?_⟩
            · exact hball (by
                rw [Metric.mem_ball, hxb, Real.dist_eq, sub_sub_cancel_left,
                  abs_neg, abs_of_pos (lt_min (by linarith) (by linarith))]
                linarith [min_le_left (δ / 2) ((b - a) / 2)])
            · linarith [min_le_right (δ / 2) ((b - a) / 2)]
            · linarith [lt_min (show 0 < δ / 2 by linarith) (show 0 < (b - a) / 2 by linarith)]
          · exact ⟨x, hxO, lt_of_le_of_ne hx_ab.1 (Ne.symm hxa), lt_of_le_of_ne hx_ab.2 hxb⟩
      by_contra! hdisj
      have hsub_cl : O ∩ Ioo a b ⊆ closure (A i) := by
        intro y hy
        by_contra hnot
        have : y ∈ O ∩ W i := ⟨hy.1, fun h ↦ hnot h.1⟩
        exact absurd this (by rw [hdisj]; exact notMem_empty y)
      obtain ⟨y, hy⟩ := hne_oo
      have hy_int : y ∈ interior (closure (A i)) ∩ Ioo a b :=
        ⟨mem_interior.mpr ⟨O ∩ Ioo a b, hsub_cl, hOo.inter isOpen_Ioo, hy⟩, hy.2⟩
      rw [hno_int i] at hy_int
      exact hy_int
    · rw [not_subset] at hsub
      obtain ⟨y, hyO, hyIcc⟩ := hsub
      exact ⟨y, hyO, fun h ↦ hyIcc h.2⟩
  have hW_gd : IsGδ (⋂ i, W i) := .iInter_of_isOpen hW_open
  have hW_inter_dense : Dense (⋂ i, W i) := dense_iInter_of_isOpen hW_open hW_dense
  have hres_dense : Dense (G ∩ ⋂ i, W i) := by
    have hEq : G ∩ ⋂ i, W i = ⋂ b : Bool, if b then G else ⋂ i, W i := by
      ext x; simp [Bool.forall_bool, and_comm]
    rw [hEq]
    refine dense_iInter_of_isGδ_countable (fun b ↦ by cases b <;> assumption)
      (fun b ↦ by cases b <;> assumption)
  obtain ⟨x, hxab, hxG, hxW⟩ :=
    (dense_iff_inter_open.mp hres_dense) (Ioo a b) isOpen_Ioo
      ⟨(a + b) / 2, by linarith, by linarith⟩
  obtain ⟨i, hxi⟩ := mem_iUnion.mp (hcov hxG)
  exact (mem_iInter.mp hxW i) ⟨subset_closure hxi, Ioo_subset_Icc_self hxab⟩

/-- Hart Lemma 1.1: if `a_k → a` in `ℝ`, then `disc a r ⊆ ⋃ k, disc (a_k) r`. -/
theorem disc_subset_iUnion_of_tendsto {a : ℝ} {u : ℕ → ℝ} (hu : Tendsto u atTop (𝓝 a))
    {r : ℝ} {p : Niemytzki} (hp : p ∈ Niemytzki.disc a r) :
    ∃ k : ℕ, p ∈ Niemytzki.disc (u k) r := by
  simp only [Niemytzki.disc, mem_ofPred_eq] at hp ⊢
  have hcont : Continuous (fun t : ℝ ↦ (p.toPlane.1 - t) ^ 2 + p.toPlane.2 ^ 2) := by fun_prop
  have hlt : Tendsto (fun k ↦ (p.toPlane.1 - u k) ^ 2 + p.toPlane.2 ^ 2) atTop
      (𝓝 ((p.toPlane.1 - a) ^ 2 + p.toPlane.2 ^ 2)) :=
    (hcont.tendsto a).comp hu
  exact (hlt.eventually (Iio_mem_nhds hp)).exists

/-- Hart Lemma 1.2: if `D ⊆ ℝ` is dense in `Ioo a b`, then
`⋃ x ∈ Ioo a b, disc x r ⊆ ⋃ d ∈ D ∩ Ioo a b, disc d r`. -/
theorem iUnion_disc_subset_of_dense {a b r : ℝ} {D : Set ℝ}
    (hD : Ioo a b ⊆ closure (D ∩ Ioo a b)) {x : ℝ} (hx : x ∈ Ioo a b)
    {p : Niemytzki} (hp : p ∈ Niemytzki.disc x r) :
    ∃ d ∈ D ∩ Ioo a b, p ∈ Niemytzki.disc d r := by
  obtain ⟨u, hu_mem, hu_tend⟩ := mem_closure_iff_seq_limit.mp (hD hx)
  obtain ⟨k, hk⟩ := disc_subset_iUnion_of_tendsto hu_tend hp
  exact ⟨u k, hu_mem k, hk⟩

/-- If `f : Niemytzki → ℝ` is continuous and `f q ≤ c` on `disc x r` (`r > 0`), then
`f (axisPt x) ≤ c`. -/
theorem le_of_forall_disc_le {f : Niemytzki → ℝ} (hf : Continuous f) {x r c : ℝ} (hr : 0 < r)
    (hle : ∀ q ∈ Niemytzki.disc x r, f q ≤ c) : f (Niemytzki.axisPt x) ≤ c := by
  have hcl : Niemytzki.axisPt x ∈ closure (Niemytzki.disc x r) := by
    rw [mem_closure_iff_nhds_basis (Niemytzki.hasBasis_nhds_axisPt x)]
    intro s hs
    let t := min r s
    have ht : 0 < t := lt_min hr hs
    have htp : (Niemytzki.ofPlane (x, t)).toPlane = (x, t) :=
      Niemytzki.toPlane_ofPlane (q := (x, t)) ht.le
    refine ⟨Niemytzki.ofPlane (x, t), ?_, Or.inr ?_⟩
    · simp only [Niemytzki.disc, mem_ofPred_eq, htp]
      have : t ≤ r := min_le_left r s
      nlinarith
    · simp only [Niemytzki.disc, mem_ofPred_eq, htp]
      have : t ≤ s := min_le_right r s
      nlinarith
  have hmem : f (Niemytzki.axisPt x) ∈ closure (Iic c) :=
    (hf.closure_preimage_subset (Iic c)) (closure_mono (fun q hq ↦ hle q hq) hcl)
  simpa [isClosed_Iic.closure_eq] using hmem

/-- If `f : Niemytzki → ℝ` is continuous and `c ≤ f q` on `disc x r` (`r > 0`), then
`c ≤ f (axisPt x)`. -/
theorem ge_of_forall_disc_ge {f : Niemytzki → ℝ} (hf : Continuous f) {x r c : ℝ} (hr : 0 < r)
    (hge : ∀ q ∈ Niemytzki.disc x r, c ≤ f q) : c ≤ f (Niemytzki.axisPt x) := by
  have h : -f (Niemytzki.axisPt x) ≤ -c :=
    le_of_forall_disc_le hf.neg hr (c := -c) (fun q hq ↦ neg_le_neg (hge q hq))
  linarith

/-- Hart Lemma 1.3 (`PtoQ`): if `f : Niemytzki → ℝ` is continuous and vanishes on a dense `G_δ`
subset `G` of `ℝ`, then for every nonempty open interval `(a, b)` and `ε > 0`, there is a rational
`q ∈ (a, b)` with `f (axisPt q) < ε`. -/
theorem lemma_PtoQ {f : Niemytzki → ℝ} (hf : Continuous f)
    {G : Set ℝ} (hG_gd : IsGδ G) (hG_dense : Dense G)
    (hG_zero : ∀ x ∈ G, f (Niemytzki.axisPt x) = 0)
    {a b : ℝ} (hab : a < b) {ε : ℝ} (hε : 0 < ε) :
    ∃ q : ℚ, a < q ∧ (q : ℝ) < b ∧ f (Niemytzki.axisPt q) < ε := by
  let A : ℕ → Set ℝ := fun n ↦
    {x ∈ G | ∀ q ∈ Niemytzki.disc x (1 / ((n : ℝ) + 1)), f q < ε / 2}
  have hG_sub : G ⊆ ⋃ n : ℕ, A n := by
    intro x hxG
    have hnhds : f ⁻¹' Iio (ε / 2) ∈ 𝓝 (Niemytzki.axisPt x) :=
      hf.continuousAt.preimage_mem_nhds (Iio_mem_nhds (by rw [hG_zero x hxG]; linarith))
    obtain ⟨r, hr, hsub⟩ := (Niemytzki.hasBasis_nhds_axisPt x).mem_iff.mp hnhds
    obtain ⟨n, hn⟩ := exists_nat_one_div_lt hr
    refine mem_iUnion.mpr ⟨n, hxG, fun q hq ↦ hsub (Or.inr ?_)⟩
    simp only [Niemytzki.disc, mem_ofPred_eq] at hq ⊢
    have hpos := Niemytzki.pos_of_mem_disc hq
    nlinarith
  obtain ⟨n, c, d, hac, hcd, hdb, hdense⟩ :=
    exists_subinterval_dense_of_countable_cover hG_gd hG_dense hG_sub hab
  obtain ⟨q, hqc, hqd⟩ := exists_rat_btwn hcd
  refine ⟨q, lt_of_le_of_lt hac hqc, lt_of_lt_of_le hqd hdb, ?_⟩
  have hle : f (Niemytzki.axisPt q) ≤ ε / 2 := by
    refine le_of_forall_disc_le hf (r := 1 / ((n : ℝ) + 1)) (by positivity) fun p hp ↦ ?_
    obtain ⟨x, ⟨hxA, _⟩, hpx⟩ := iUnion_disc_subset_of_dense hdense ⟨hqc, hqd⟩ hp
    exact (hxA.2 p hpx).le
  linarith

/-- Hart Lemma 1.4 (`QtoP`): if `f : Niemytzki → ℝ` is continuous, nonnegative, and for every
nonempty open interval `(a, b)` and `ε > 0` there is a rational `q ∈ (a, b)` with
`f (axisPt q) < ε`, then `{x : ℝ | f (axisPt x) = 0}` contains a dense `G_δ` subset of `ℝ`. -/
theorem lemma_QtoP {f : Niemytzki → ℝ} (hf : Continuous f) (hf0 : ∀ p, 0 ≤ f p)
    (hQ : ∀ a b : ℝ, a < b → ∀ ε > 0, ∃ q : ℚ, a < q ∧ (q : ℝ) < b ∧ f (Niemytzki.axisPt q) < ε) :
    ∃ G : Set ℝ, IsGδ G ∧ Dense G ∧ ∀ x ∈ G, f (Niemytzki.axisPt x) = 0 := by
  let O : ℕ → Set ℝ := fun k ↦ interior {x : ℝ | f (Niemytzki.axisPt x) ≤ 1 / ((k : ℝ) + 1)}
  have hO_dense : ∀ k : ℕ, Dense (O k) := by
    intro k
    rw [dense_iff_inter_open]
    intro U hUo ⟨x₀, hx₀⟩
    obtain ⟨δ, hδ, hball⟩ := Metric.isOpen_iff.mp hUo x₀ hx₀
    have hab : x₀ - δ < x₀ + δ := by linarith
    set ε : ℝ := 1 / (3 * ((k : ℝ) + 1)) with hε_def
    have hε : 0 < ε := by positivity
    let K : ℕ → Set ℝ := fun i ↦ Ioo (((i : ℝ) - 1) * ε) (((i : ℝ) + 1) * ε)
    let A : ℕ × ℕ → Set ℝ := fun in_ ↦
      {x : ℝ | ∀ p ∈ Niemytzki.disc x (1 / ((in_.2 : ℝ) + 1)), f p ∈ K in_.1}
    have hcov : (univ : Set ℝ) ⊆ ⋃ p : ℕ × ℕ, A p := by
      intro x _
      let i : ℕ := ⌊f (Niemytzki.axisPt x) / ε⌋₊
      have hi_mem : f (Niemytzki.axisPt x) ∈ K i := by
        have h1 : (i : ℝ) ≤ f (Niemytzki.axisPt x) / ε :=
          Nat.floor_le (div_nonneg (hf0 _) hε.le)
        have h2 : f (Niemytzki.axisPt x) / ε < (i : ℝ) + 1 := Nat.lt_floor_add_one _
        rw [le_div_iff₀ hε] at h1
        rw [div_lt_iff₀ hε] at h2
        exact ⟨by linarith, h2⟩
      have hnhds : f ⁻¹' K i ∈ 𝓝 (Niemytzki.axisPt x) :=
        hf.continuousAt.preimage_mem_nhds (isOpen_Ioo.mem_nhds hi_mem)
      obtain ⟨r, hr, hsub⟩ := (Niemytzki.hasBasis_nhds_axisPt x).mem_iff.mp hnhds
      obtain ⟨n, hn⟩ := exists_nat_one_div_lt hr
      refine mem_iUnion.mpr ⟨(i, n), fun p hp ↦ hsub (Or.inr ?_)⟩
      simp only [Niemytzki.disc, mem_ofPred_eq] at hp ⊢
      have hpos := Niemytzki.pos_of_mem_disc hp
      nlinarith
    obtain ⟨⟨i, n⟩, c, d, hac, hcd, hdb, hdense⟩ :=
      exists_subinterval_dense_of_countable_cover IsGδ.univ dense_univ hcov hab
    have hbounds : ∀ y ∈ Ioo c d,
        ((i : ℝ) - 1) * ε ≤ f (Niemytzki.axisPt y) ∧
        f (Niemytzki.axisPt y) ≤ ((i : ℝ) + 1) * ε := by
      intro y hy
      constructor
      · refine ge_of_forall_disc_ge hf (r := 1 / ((n : ℝ) + 1)) (by positivity) fun p hp ↦ ?_
        obtain ⟨x, ⟨hxA, _⟩, hpx⟩ := iUnion_disc_subset_of_dense hdense hy hp
        exact (hxA p hpx).1.le
      · refine le_of_forall_disc_le hf (r := 1 / ((n : ℝ) + 1)) (by positivity) fun p hp ↦ ?_
        obtain ⟨x, ⟨hxA, _⟩, hpx⟩ := iUnion_disc_subset_of_dense hdense hy hp
        exact (hxA p hpx).2.le
    obtain ⟨q, hqc, hqd, hqlt⟩ := hQ c d hcd ε hε
    have hqge : ((i : ℝ) - 1) * ε ≤ f (Niemytzki.axisPt q) := (hbounds q ⟨hqc, hqd⟩).1
    have hi_le : (i : ℝ) < 2 := by nlinarith
    have hsub_Ok : Ioo c d ⊆ {x : ℝ | f (Niemytzki.axisPt x) ≤ 1 / ((k : ℝ) + 1)} := by
      intro y hy
      have hle := (hbounds y hy).2
      have h3 : ((i : ℝ) + 1) * ε ≤ 3 * ε := by nlinarith
      have h3e : 3 * ε = 1 / ((k : ℝ) + 1) := by
        rw [hε_def]
        field_simp
      change f (Niemytzki.axisPt y) ≤ 1 / ((k : ℝ) + 1)
      linarith
    refine ⟨(c + d) / 2, ?_, ?_⟩
    · exact hball (by rw [Metric.mem_ball, Real.dist_eq, abs_lt]; constructor <;> linarith)
    · exact mem_interior.mpr ⟨Ioo c d, hsub_Ok, isOpen_Ioo, by linarith, by linarith⟩
  refine ⟨⋂ k : ℕ, O k, .iInter_of_isOpen fun _ ↦ isOpen_interior,
    dense_iInter_of_isOpen (fun _ ↦ isOpen_interior) hO_dense, fun x hx ↦ ?_⟩
  apply le_antisymm _ (hf0 _)
  by_contra! hpos
  obtain ⟨k, hk⟩ := exists_nat_one_div_lt hpos
  have hle : f (Niemytzki.axisPt x) ≤ 1 / ((k : ℝ) + 1) :=
    interior_subset (mem_iInter.mp hx k)
  linarith

/-- Hart Lemma 2.2 (Engelking Exercise 1.5.H): every closed subset of the Niemytzki plane is a
`G_δ`-set. -/
theorem isGδ_of_isClosed_niemytzki {F : Set Niemytzki} (hF : IsClosed F) : IsGδ F := by
  have hEq : F = (F ∩ Niemytzki.axis) ∪ (F ∩ Niemytzki.axisᶜ) := (inter_union_compl F _).symm
  rw [hEq]
  refine IsGδ.union ?_ ?_
  · let U : ℕ → Set Niemytzki := fun k ↦
      ⋃ x ∈ {x : ℝ | Niemytzki.axisPt x ∈ F},
        insert (Niemytzki.axisPt x) (Niemytzki.disc x (1 / ((k : ℝ) + 1)))
    have hUo : ∀ k, IsOpen (U k) := fun k ↦ isOpen_biUnion fun x _ ↦ by
      rw [isOpen_iff_mem_nhds]
      intro p hp
      rcases hp with rfl | hp
      · exact (Niemytzki.hasBasis_nhds_axisPt x).mem_of_mem (by positivity)
      · have hopen_disc : IsOpen (Niemytzki.disc x (1 / ((k : ℝ) + 1))) := by
          rw [Niemytzki.disc_eq_preimage]
          exact (Niemytzki.isOpen_planeDisc x _).preimage Niemytzki.continuous_toPlane
        exact Filter.mem_of_superset (hopen_disc.mem_nhds hp) (subset_insert _ _)
    have hF1_eq : F ∩ Niemytzki.axis = ⋂ k : ℕ, U k := by
      ext p
      constructor
      · rintro ⟨hpF, hpAx⟩
        obtain ⟨x, rfl⟩ : ∃ x, p = Niemytzki.axisPt x := ⟨_, Niemytzki.eq_axisPt hpAx⟩
        exact mem_iInter.mpr fun k ↦ mem_biUnion hpF (Or.inl rfl)
      · intro hp
        by_cases h0 : p.toPlane.2 = 0
        · obtain ⟨x, rfl⟩ : ∃ x, p = Niemytzki.axisPt x := ⟨_, Niemytzki.eq_axisPt h0⟩
          obtain ⟨y, hyF, hmem⟩ := mem_iUnion₂.mp (mem_iInter.mp hp 0)
          rcases hmem with hEq | hdisc
          · have hxy : x = y := by simpa using congrArg (fun q ↦ q.toPlane.1) hEq
            exact ⟨hxy ▸ hyF, by simp [Niemytzki.axis]⟩
          · have := Niemytzki.pos_of_mem_disc hdisc
            simp at this
        · have hpos : 0 < p.toPlane.2 := lt_of_le_of_ne p.snd_nonneg (Ne.symm h0)
          obtain ⟨k, hk⟩ := exists_nat_one_div_lt (show 0 < p.toPlane.2 / 2 by linarith)
          obtain ⟨y, _, hmem⟩ := mem_iUnion₂.mp (mem_iInter.mp hp k)
          rcases hmem with rfl | hdisc
          · simp at h0
          · simp only [Niemytzki.disc, mem_ofPred_eq] at hdisc
            nlinarith [sq_nonneg (p.toPlane.1 - y)]
    rw [hF1_eq]
    exact .iInter_of_isOpen hUo
  · have hcl : IsClosed (Niemytzki.ofUpper ⁻¹' F) :=
      hF.preimage Niemytzki.isOpenEmbedding_ofUpper.continuous
    have hgd : IsGδ (Niemytzki.ofUpper ⁻¹' F) := hcl.isGδ
    obtain ⟨𝒮, h𝒮o, h𝒮cnt, h𝒮eq⟩ := hgd
    have himg : F ∩ Niemytzki.axisᶜ =
        range Niemytzki.ofUpper ∩ ⋂ V ∈ 𝒮, Niemytzki.ofUpper '' V := by
      rw [← Niemytzki.range_ofUpper, ← image_preimage_eq_inter_range, h𝒮eq, sInter_eq_biInter]
      ext p
      constructor
      · rintro ⟨q, hq, rfl⟩
        exact ⟨⟨q, rfl⟩, mem_iInter₂.mpr fun V hV ↦ ⟨q, mem_iInter₂.mp hq V hV, rfl⟩⟩
      · rintro ⟨⟨q, rfl⟩, hp⟩
        refine ⟨q, mem_iInter₂.mpr fun V hV ↦ ?_, rfl⟩
        obtain ⟨q', hq'V, hEq⟩ := mem_iInter₂.mp hp V hV
        exact Niemytzki.isOpenEmbedding_ofUpper.injective hEq ▸ hq'V
    rw [himg]
    exact Niemytzki.isOpenEmbedding_ofUpper.isOpen_range.isGδ.inter
      (.biInter_of_isOpen h𝒮cnt fun V hV ↦
        Niemytzki.isOpenEmbedding_ofUpper.isOpenMap V (h𝒮o V hV))

/-! ### Section 2: The Infinite Library `HartLibrary` -/

/-- The pre-quotient space `RawL = {none} ⊔ (Niemytzki × ℕ × ℕ)` of Hart's Infinite Library:
`none` is `∞`, and `pt p m n` is point `p` on sheet `n` of book `m`. -/
inductive RawL : Type
  | none : RawL
  | pt (p : Niemytzki) (m n : ℕ) : RawL

namespace RawL

/-- Basic tail neighbourhood `V_k = {none} ∪ {pt p m n | k ≤ m ∧ k ≤ n}` of `∞` in `RawL`. -/
def tail (k : ℕ) : Set RawL :=
  {x | match x with
    | none => True
    | pt _ m n => k ≤ m ∧ k ≤ n}

/-- Topology on `RawL`: each sheet `N × {(m, n)}` is an open copy of `Niemytzki`, and the sets
`tail k` form a neighbourhood basis at `none` (`∞`). -/
instance instTopologicalSpace : TopologicalSpace RawL where
  IsOpen U :=
    (∀ m n : ℕ, IsOpen {p : Niemytzki | pt p m n ∈ U}) ∧
    (none ∈ U → ∃ k : ℕ, tail k ⊆ U)
  isOpen_univ := ⟨fun _ _ ↦ isOpen_univ, fun _ ↦ ⟨0, subset_univ _⟩⟩
  isOpen_inter U V hU hV := by
    refine ⟨fun m n ↦ (hU.1 m n).inter (hV.1 m n), fun ⟨hU0, hV0⟩ ↦ ?_⟩
    obtain ⟨k₁, hk₁⟩ := hU.2 hU0
    obtain ⟨k₂, hk₂⟩ := hV.2 hV0
    refine ⟨max k₁ k₂, fun x hx ↦ ⟨hk₁ ?_, hk₂ ?_⟩⟩
    · cases x with
      | none => trivial
      | pt p m n => exact ⟨(le_max_left k₁ k₂).trans hx.1, (le_max_left k₁ k₂).trans hx.2⟩
    · cases x with
      | none => trivial
      | pt p m n => exact ⟨(le_max_right k₁ k₂).trans hx.1, (le_max_right k₁ k₂).trans hx.2⟩
  isOpen_sUnion 𝒮 h𝒮 := by
    refine ⟨fun m n ↦ ?_, fun ⟨U, hU𝒮, hU0⟩ ↦ ?_⟩
    · have hEq : {p : Niemytzki | pt p m n ∈ ⋃₀ 𝒮} =
          ⋃ U ∈ 𝒮, {p : Niemytzki | pt p m n ∈ U} := by
        ext p; simp
      rw [hEq]
      exact isOpen_biUnion fun U hU ↦ (h𝒮 U hU).1 m n
    · obtain ⟨k, hk⟩ := (h𝒮 U hU𝒮).2 hU0
      exact ⟨k, hk.trans (subset_sUnion_of_mem hU𝒮)⟩

theorem isOpen_tail (k : ℕ) : IsOpen (tail k) := by
  refine ⟨fun m n ↦ ?_, fun _ ↦ ⟨k, subset_rfl⟩⟩
  by_cases h : k ≤ m ∧ k ≤ n
  · have hEq : {p : Niemytzki | pt p m n ∈ tail k} = univ := by ext p; simp [tail, h]
    rw [hEq]; exact isOpen_univ
  · have hEq : {p : Niemytzki | pt p m n ∈ tail k} = ∅ := by ext p; simp [tail, h]
    rw [hEq]; exact isOpen_empty

theorem isClosed_tail (k : ℕ) : IsClosed (tail k) := by
  rw [← isOpen_compl_iff]
  refine ⟨fun m n ↦ ?_, fun h ↦ absurd trivial h⟩
  by_cases h : k ≤ m ∧ k ≤ n
  · have hEq : {p : Niemytzki | pt p m n ∈ (tail k)ᶜ} = ∅ := by ext p; simp [tail, h]
    rw [hEq]; exact isOpen_empty
  · have hEq : {p : Niemytzki | pt p m n ∈ (tail k)ᶜ} = univ := by ext p; simp [tail, h]
    rw [hEq]; exact isOpen_univ

theorem isClosed_sheet_image (m n : ℕ) {F : Set Niemytzki} (hF : IsClosed F) :
    IsClosed ((fun p : Niemytzki ↦ pt p m n) '' F) := by
  rw [← isOpen_compl_iff]
  refine ⟨fun m' n' ↦ ?_, fun _ ↦ ⟨max m n + 1, fun x hx hmem ↦ ?_⟩⟩
  · by_cases h : m = m' ∧ n = n'
    · rcases h with ⟨rfl, rfl⟩
      have hEq : {p : Niemytzki | pt p m n ∈ ((fun q ↦ pt q m n) '' F)ᶜ} = Fᶜ := by
        ext p; simp
      rw [hEq]; exact hF.isOpen_compl
    · have hEq : {p : Niemytzki | pt p m' n' ∈ ((fun q ↦ pt q m n) '' F)ᶜ} = univ := by
        ext p
        simp only [mem_ofPred_eq, mem_compl_iff, mem_image, mem_univ, iff_true, not_exists, not_and]
        intro q _ hEq'
        exact h ⟨(pt.inj hEq').2.1, (pt.inj hEq').2.2⟩
      rw [hEq]; exact isOpen_univ
  · rcases hmem with ⟨p, _, rfl⟩
    have h1 : max m n + 1 ≤ m := hx.1
    omega

theorem isClosed_singleton_none : IsClosed ({none} : Set RawL) := by
  rw [← isOpen_compl_iff]
  refine ⟨fun m n ↦ ?_, fun h ↦ absurd rfl h⟩
  have hEq : {p : Niemytzki | pt p m n ∈ ({none} : Set RawL)ᶜ} = univ := by ext p; simp
  rw [hEq]; exact isOpen_univ

open Classical in
/-- Canonical gluing key on `RawL`: identifies `pt (axisPt x) m n` with `pt (axisPt x) m (n + 1)`
for even `n` when `x` is rational, and for odd `n` when `x` is irrational. -/
def glueKey : RawL → Option (Niemytzki × ℕ × ℕ)
  | none => Option.none
  | pt p m n =>
    if p.toPlane.2 = 0 then
      if Irrational p.toPlane.1 then Option.some (p, m, (n + 1) / 2)
      else Option.some (p, m, n / 2)
    else Option.some (p, m, n)

/-- The gluing equivalence relation on `RawL`. -/
def glueSetoid : Setoid RawL := Setoid.ker glueKey

theorem glue_none_iff (x : RawL) : glueSetoid.r none x ↔ x = none := by
  change glueKey none = glueKey x ↔ x = none
  cases x with
  | none => simp [glueKey]
  | pt p m n =>
    simp only [glueKey, reduceCtorEq, iff_false]
    split_ifs <;> simp

open Classical in
theorem glue_pt_iff (p p' : Niemytzki) (m m' n n' : ℕ) :
    glueSetoid.r (pt p m n) (pt p' m' n') ↔
      p = p' ∧ m = m' ∧
        (if p.toPlane.2 = 0 then
          (if Irrational p.toPlane.1 then (n + 1) / 2 = (n' + 1) / 2 else n / 2 = n' / 2)
        else n = n') := by
  change glueKey (pt p m n) = glueKey (pt p' m' n') ↔ _
  simp only [glueKey]
  constructor
  · intro h
    by_cases h0 : p.toPlane.2 = 0 <;> by_cases h0' : p'.toPlane.2 = 0
    · simp only [h0, h0', ↓reduceIte] at h
      by_cases hi : Irrational p.toPlane.1 <;> by_cases hi' : Irrational p'.toPlane.1
      · simp only [hi, hi', ↓reduceIte, Option.some.injEq, Prod.mk.injEq] at h
        exact ⟨h.1, h.2.1, by simp [h0, hi, h.2.2]⟩
      · simp only [hi, hi', ↓reduceIte, Option.some.injEq, Prod.mk.injEq] at h
        exact absurd (h.1 ▸ hi) hi'
      · simp only [hi, hi', ↓reduceIte, Option.some.injEq, Prod.mk.injEq] at h
        exact absurd (h.1 ▸ hi') hi
      · simp only [hi, hi', ↓reduceIte, Option.some.injEq, Prod.mk.injEq] at h
        exact ⟨h.1, h.2.1, by simp [h0, hi, h.2.2]⟩
    · simp only [h0, h0', ↓reduceIte] at h
      split_ifs at h <;> simp only [Option.some.injEq, Prod.mk.injEq] at h <;>
        exact absurd (h.1 ▸ h0) h0'
    · simp only [h0, h0', ↓reduceIte] at h
      split_ifs at h <;> simp only [Option.some.injEq, Prod.mk.injEq] at h <;>
        exact absurd (h.1 ▸ h0') h0
    · simp only [h0, h0', ↓reduceIte, Option.some.injEq, Prod.mk.injEq] at h
      exact ⟨h.1, h.2.1, by simp [h0, h.2.2]⟩
  · rintro ⟨rfl, rfl, h⟩
    by_cases h0 : p.toPlane.2 = 0
    · simp only [h0, ↓reduceIte] at h ⊢
      by_cases hi : Irrational p.toPlane.1
      · simp only [hi, ↓reduceIte] at h ⊢; rw [h]
      · simp only [hi, ↓reduceIte] at h ⊢; rw [h]
    · simp only [h0, ↓reduceIte] at h ⊢; rw [h]

/-- Equivalent points in `RawL` have sheet indices differing by at most `1`. -/
theorem glue_sheet_dist {p p' : Niemytzki} {m m' n n' : ℕ}
    (h : glueSetoid.r (pt p m n) (pt p' m' n')) :
    p = p' ∧ m = m' ∧ n ≤ n' + 1 ∧ n' ≤ n + 1 := by
  obtain ⟨rfl, rfl, h3⟩ := (glue_pt_iff p p' m m' n n').mp h
  refine ⟨rfl, rfl, ?_⟩
  by_cases h0 : p.toPlane.2 = 0
  · simp only [h0, ↓reduceIte] at h3
    by_cases hi : Irrational p.toPlane.1
    · simp only [hi, ↓reduceIte] at h3; omega
    · simp only [hi, ↓reduceIte] at h3; omega
  · simp only [h0, ↓reduceIte] at h3; omega

end RawL

/-- **Hart's Infinite Library** `L`: the quotient of `RawL` by `RawL.glueSetoid`. -/
def HartLibrary : Type := Quotient RawL.glueSetoid

namespace HartLibrary

/-- The quotient topology on `HartLibrary`. -/
instance instTopologicalSpace : TopologicalSpace HartLibrary :=
  instTopologicalSpaceQuotient

/-- The quotient map `π : RawL → HartLibrary`. -/
def pi : RawL → HartLibrary := Quotient.mk RawL.glueSetoid

/-- The point at infinity `∞ ∈ HartLibrary`. -/
def infty : HartLibrary := pi RawL.none

theorem pi_surjective : Surjective pi := Quotient.mk_surjective

theorem isQuotientMap_pi : IsQuotientMap pi := isQuotientMap_quotient_mk'

theorem continuous_pi : Continuous pi := continuous_quotient_mk'

theorem pi_eq_pi_iff (x y : RawL) : pi x = pi y ↔ RawL.glueSetoid.r x y :=
  Quotient.eq (r := RawL.glueSetoid)

theorem pi_eq_infty_iff (x : RawL) : pi x = infty ↔ x = RawL.none := by
  rw [infty, pi_eq_pi_iff]
  exact ⟨fun h ↦ (RawL.glue_none_iff x).mp (RawL.glueSetoid.symm h),
    fun h ↦ RawL.glueSetoid.symm ((RawL.glue_none_iff x).mpr h)⟩

/-- Hart Lemma 2.1 (for the Library): the quotient map `π : RawL → HartLibrary` is a closed map. -/
theorem isClosedMap_pi : IsClosedMap pi := by
  intro F hF
  rw [← isQuotientMap_pi.isClosed_preimage, ← isOpen_compl_iff]
  refine ⟨fun m n ↦ ?_, fun hnone ↦ ?_⟩
  · have hEq : {p : Niemytzki | RawL.pt p m n ∈ (pi ⁻¹' (pi '' F))ᶜ} =
        ({p : Niemytzki | RawL.pt p m n ∈ F} ∪
         {p : Niemytzki | p ∈ Niemytzki.axis ∧ RawL.pt p m n ∈ pi ⁻¹' (pi '' F)})ᶜ := by
      ext p
      simp only [mem_ofPred_eq, mem_compl_iff, mem_preimage, mem_image, mem_union, not_or]
      constructor
      · intro h
        exact ⟨fun hpF ↦ h ⟨RawL.pt p m n, hpF, rfl⟩, fun ⟨_, hp⟩ ↦ h hp⟩
      · rintro ⟨hnotF, hnotAx⟩ ⟨y, hyF, hyEq⟩
        cases y with
        | none =>
          have h1 : RawL.pt p m n = RawL.none := (pi_eq_infty_iff _).mp hyEq.symm
          cases h1
        | pt p' m' n' =>
          obtain ⟨rfl, rfl, h3⟩ := (RawL.glue_pt_iff p' p m' m n' n).mp
            ((pi_eq_pi_iff _ _).mp hyEq)
          by_cases h0 : p'.toPlane.2 = 0
          · exact hnotAx ⟨h0, ⟨RawL.pt p' m' n', hyF, hyEq⟩⟩
          · simp only [h0, ↓reduceIte] at h3
            subst h3
            exact hnotF hyF
    rw [hEq, isOpen_compl_iff]
    have hFmn : IsClosed {p : Niemytzki | RawL.pt p m n ∈ F} := by
      have hFc := hF.isOpen_compl.1 m n
      rwa [← isOpen_compl_iff]
    exact hFmn.union (isClosed_of_subset_axis fun _ h ↦ h.1)
  · have hnoneF : RawL.none ∈ Fᶜ := fun h ↦ hnone ⟨RawL.none, h, rfl⟩
    obtain ⟨k, hk⟩ := hF.isOpen_compl.2 hnoneF
    refine ⟨k + 1, fun x hx ⟨y, hyF, hyEq⟩ ↦ ?_⟩
    cases x with
    | none =>
      have : y = RawL.none := (pi_eq_infty_iff y).mp hyEq
      subst this
      exact hnoneF hyF
    | pt p m n =>
      cases y with
      | none =>
        have : RawL.pt p m n = RawL.none := (pi_eq_infty_iff _).mp hyEq.symm
        cases this
      | pt p' m' n' =>
        obtain ⟨-, rfl, _, hn'⟩ := RawL.glue_sheet_dist ((pi_eq_pi_iff _ _).mp hyEq)
        have hm_ge : k + 1 ≤ m' := hx.1
        have hn_ge : k + 1 ≤ n := hx.2
        have hy_tail : RawL.pt p' m' n' ∈ RawL.tail k := ⟨by omega, by omega⟩
        exact hk hy_tail hyF

/-- Every singleton in `HartLibrary` is closed (`T1Space`). -/
instance t1Space : T1Space HartLibrary where
  t1 x := by
    obtain ⟨a, rfl⟩ := pi_surjective x
    rw [← image_singleton]
    refine isClosedMap_pi {a} ?_
    cases a with
    | none => exact RawL.isClosed_singleton_none
    | pt p m n =>
      have h := RawL.isClosed_sheet_image m n (isClosed_singleton (x := p))
      rwa [image_singleton] at h

/-- Saturated open neighbourhood `O_k` of `none` in `RawL` satisfying `tail (k + 1) ⊆ O_k ⊆ tail k`.
It removes from `tail k` only those axis points on sheet `n = k` that are glued to sheet `k - 1`. -/
private def satOpenTail (k : ℕ) : Set RawL :=
  RawL.tail k \ {x | ∃ (p : Niemytzki) (m : ℕ), x = RawL.pt p m k ∧ k ≥ 1 ∧
    RawL.glueSetoid.r (RawL.pt p m k) (RawL.pt p m (k - 1))}

private theorem isOpen_satOpenTail (k : ℕ) : IsOpen (satOpenTail k) := by
  refine ⟨fun m n ↦ ?_, fun _ ↦ ⟨k + 1, fun x hx ↦ ?_⟩⟩
  · by_cases hmn : k ≤ m ∧ k ≤ n
    · by_cases hnk : n = k
      · subst hnk
        have hEq : {p : Niemytzki | RawL.pt p m n ∈ satOpenTail n} =
            {p : Niemytzki | n ≥ 1 ∧
              RawL.glueSetoid.r (RawL.pt p m n) (RawL.pt p m (n - 1))}ᶜ := by
          ext p
          constructor
          · rintro ⟨_, hnot⟩ ⟨hn1, hr⟩
            exact hnot ⟨p, m, rfl, hn1, hr⟩
          · intro h
            refine ⟨hmn, ?_⟩
            rintro ⟨q, m', hEq', hn1, hr⟩
            obtain ⟨rfl, rfl, -⟩ := RawL.pt.inj hEq'
            exact h ⟨hn1, hr⟩
        rw [hEq, isOpen_compl_iff]
        refine isClosed_of_subset_axis fun p ⟨hn1, hr⟩ ↦ ?_
        obtain ⟨-, -, h3⟩ := (RawL.glue_pt_iff p p m m n (n - 1)).mp hr
        by_contra h0
        have h0' : p.toPlane.2 ≠ 0 := h0
        simp only [h0', ↓reduceIte] at h3
        omega
      · have hEq : {p : Niemytzki | RawL.pt p m n ∈ satOpenTail k} = univ := by
          ext p
          simp only [mem_ofPred_eq, mem_univ, iff_true]
          refine ⟨hmn, ?_⟩
          rintro ⟨q, m', hEq', _, _⟩
          exact hnk (RawL.pt.inj hEq').2.2
        rw [hEq]; exact isOpen_univ
    · have hEq : {p : Niemytzki | RawL.pt p m n ∈ satOpenTail k} = ∅ := by
        ext p; simp [satOpenTail, RawL.tail, hmn]
      rw [hEq]; exact isOpen_empty
  · refine ⟨?_, ?_⟩
    · cases x with
      | none => trivial
      | pt p m n =>
        have h1 : k + 1 ≤ m := hx.1
        have h2 : k + 1 ≤ n := hx.2
        exact ⟨by omega, by omega⟩
    · rintro ⟨p, m, rfl, -, -⟩
      have : k + 1 ≤ k := hx.2
      omega

private theorem satOpenTail_saturated (k : ℕ) :
    pi ⁻¹' (pi '' satOpenTail k) = satOpenTail k := by
  ext y
  constructor
  · rintro ⟨x, hx, hEq⟩
    cases x with
    | none =>
      have : y = RawL.none := (pi_eq_infty_iff y).mp hEq.symm
      subst this
      exact hx
    | pt p m n =>
      cases y with
      | none =>
        have : RawL.pt p m n = RawL.none := (pi_eq_infty_iff _).mp hEq
        cases this
      | pt p' m' n' =>
        have hr : RawL.glueSetoid.r (RawL.pt p m n) (RawL.pt p' m' n') :=
          (pi_eq_pi_iff _ _).mp hEq
        obtain ⟨rfl, rfl, h3⟩ := (RawL.glue_pt_iff p p' m m' n n').mp hr
        by_cases hnn' : n = n'
        · subst hnn'; exact hx
        · have h0 : p.toPlane.2 = 0 := by
            by_contra h0; simp only [h0, ↓reduceIte] at h3; exact hnn' h3
          have hmk : k ≤ m := hx.1.1
          have hnk : k ≤ n := hx.1.2
          have hdist : n ≤ n' + 1 ∧ n' ≤ n + 1 := (RawL.glue_sheet_dist hr).2.2
          by_cases hn'k : n' < k
          · have hnk_eq : n = k := by omega
            have hn'k_eq : n' = k - 1 := by omega
            subst hnk_eq; subst hn'k_eq
            exact absurd ⟨p, m, rfl, by omega, hr⟩ hx.2
          · refine ⟨⟨hmk, by omega⟩, ?_⟩
            rintro ⟨q, m'', hEq', hk1, hr'⟩
            obtain ⟨rfl, rfl, rfl⟩ := RawL.pt.inj hEq'
            have htrans : RawL.glueSetoid.r (RawL.pt p m n) (RawL.pt p m (n' - 1)) :=
              RawL.glueSetoid.trans hr hr'
            have := (RawL.glue_sheet_dist htrans).2.2.1
            omega
  · intro hy
    exact ⟨y, hy, rfl⟩

/-- **Hart Proposition 3.1 (part 1)**: `HartLibrary` is regular ($T_3$). -/
instance regularSpace : RegularSpace HartLibrary := by
  refine RegularSpace.of_exists_mem_nhds_isClosed_subset fun x U hU ↦ ?_
  obtain ⟨W, hWU, hWo, hxW⟩ := mem_nhds_iff.mp hU
  rw [← isQuotientMap_pi.isOpen_preimage] at hWo
  obtain ⟨a, rfl⟩ := pi_surjective x
  cases a with
  | none =>
    obtain ⟨k, hk⟩ := hWo.2 hxW
    refine ⟨pi '' RawL.tail (k + 1), ?_, ?_, ?_⟩
    · have hO_open : IsOpen (pi '' satOpenTail (k + 1)) := by
        rw [← isQuotientMap_pi.isOpen_preimage, satOpenTail_saturated]
        exact isOpen_satOpenTail (k + 1)
      have hO_sub : pi '' satOpenTail (k + 1) ⊆ pi '' RawL.tail (k + 1) :=
        image_mono sdiff_subset
      have hO_mem : pi RawL.none ∈ pi '' satOpenTail (k + 1) :=
        ⟨RawL.none, ⟨trivial, fun ⟨_, _, h, _, _⟩ ↦ by cases h⟩, rfl⟩
      exact Filter.mem_of_superset (hO_open.mem_nhds hO_mem) hO_sub
    · exact isClosedMap_pi _ (RawL.isClosed_tail (k + 1))
    · rintro _ ⟨y, hy, rfl⟩
      refine hWU (hk ?_)
      cases y with
      | none => trivial
      | pt p m n =>
        have h1 : k + 1 ≤ m := hy.1
        have h2 : k + 1 ≤ n := hy.2
        exact ⟨by omega, by omega⟩
  | pt p m n =>
    have hsheet : ∀ k : ℕ, RawL.pt p m k ∈ pi ⁻¹' W →
        ∃ V : Set Niemytzki, IsOpen V ∧ p ∈ V ∧
          closure V ⊆ {q : Niemytzki | RawL.pt q m k ∈ pi ⁻¹' W} ∧
          closure V ∩ Niemytzki.axis ⊆ {p} := by
      intro k hkW
      have hW_open : IsOpen ({q : Niemytzki | RawL.pt q m k ∈ pi ⁻¹' W} \
          (Niemytzki.axis \ {p})) :=
        (hWo.1 m k).sdiff (isClosed_of_subset_axis sdiff_subset)
      have hpW : p ∈ {q : Niemytzki | RawL.pt q m k ∈ pi ⁻¹' W} \ (Niemytzki.axis \ {p}) :=
        ⟨hkW, fun h ↦ h.2 rfl⟩
      obtain ⟨C, ⟨hC_nhds, hC_cl⟩, hC_sub⟩ :=
        (closed_nhds_basis p).mem_iff.mp (hW_open.mem_nhds hpW)
      obtain ⟨V, hVC, hVo, hpV⟩ := mem_nhds_iff.mp hC_nhds
      have hclV : closure V ⊆ {q : Niemytzki | RawL.pt q m k ∈ pi ⁻¹' W} \
          (Niemytzki.axis \ {p}) :=
        (closure_minimal hVC hC_cl).trans hC_sub
      refine ⟨V, hVo, hpV, fun q hq ↦ (hclV hq).1, fun q ⟨hqcl, hqAx⟩ ↦ ?_⟩
      by_contra hqp
      exact (hclV hqcl).2 ⟨hqAx, hqp⟩
    by_cases hpair : ∃ n' : ℕ, n' ≠ n ∧ RawL.glueSetoid.r (RawL.pt p m n) (RawL.pt p m n')
    · obtain ⟨n', hn'n, hr⟩ := hpair
      have hn'W : RawL.pt p m n' ∈ pi ⁻¹' W := by
        have hEq : pi (RawL.pt p m n) = pi (RawL.pt p m n') := (pi_eq_pi_iff _ _).mpr hr
        change pi (RawL.pt p m n') ∈ W
        rw [← hEq]
        exact hxW
      obtain ⟨V₁, hV₁o, hpV₁, hclV₁, hAxV₁⟩ := hsheet n hxW
      obtain ⟨V₂, hV₂o, hpV₂, hclV₂, hAxV₂⟩ := hsheet n' hn'W
      let Vraw : Set RawL :=
        (fun q ↦ RawL.pt q m n) '' V₁ ∪ (fun q ↦ RawL.pt q m n') '' V₂
      let Craw : Set RawL :=
        (fun q ↦ RawL.pt q m n) '' closure V₁ ∪ (fun q ↦ RawL.pt q m n') '' closure V₂
      have hVraw_open : IsOpen Vraw := by
        refine ⟨fun m₀ n₀ ↦ ?_, fun h ↦ by rcases h with ⟨_, _, h⟩ | ⟨_, _, h⟩ <;> cases h⟩
        by_cases h1 : m = m₀ ∧ n = n₀
        · rcases h1 with ⟨rfl, rfl⟩
          have hEq : {q : Niemytzki | RawL.pt q m n ∈ Vraw} = V₁ := by
            ext q
            simp only [Vraw, mem_ofPred_eq, mem_union, mem_image]
            constructor
            · rintro (⟨r, hr, hEq'⟩ | ⟨r, _, hEq'⟩)
              · exact (RawL.pt.inj hEq').1 ▸ hr
              · exact absurd (RawL.pt.inj hEq').2.2 hn'n
            · intro hq; exact Or.inl ⟨q, hq, rfl⟩
          rw [hEq]; exact hV₁o
        · by_cases h2 : m = m₀ ∧ n' = n₀
          · rcases h2 with ⟨rfl, rfl⟩
            have hEq : {q : Niemytzki | RawL.pt q m n' ∈ Vraw} = V₂ := by
              ext q
              simp only [Vraw, mem_ofPred_eq, mem_union, mem_image]
              constructor
              · rintro (⟨r, _, hEq'⟩ | ⟨r, hr, hEq'⟩)
                · exact absurd (RawL.pt.inj hEq').2.2.symm hn'n
                · exact (RawL.pt.inj hEq').1 ▸ hr
              · intro hq; exact Or.inr ⟨q, hq, rfl⟩
            rw [hEq]; exact hV₂o
          · have hEq : {q : Niemytzki | RawL.pt q m₀ n₀ ∈ Vraw} = ∅ := by
              ext q
              simp only [Vraw, mem_ofPred_eq, mem_union, mem_image, mem_empty_iff_false, iff_false,
                not_or, not_exists, not_and]
              refine ⟨fun r _ hEq' ↦ ?_, fun r _ hEq' ↦ ?_⟩
              · exact h1 ⟨(RawL.pt.inj hEq').2.1, (RawL.pt.inj hEq').2.2⟩
              · exact h2 ⟨(RawL.pt.inj hEq').2.1, (RawL.pt.inj hEq').2.2⟩
            rw [hEq]; exact isOpen_empty
      have hVraw_sat : pi ⁻¹' (pi '' Vraw) = Vraw := by
        ext y
        constructor
        · rintro ⟨x, hx, hEq⟩
          have hcase : ∀ (k : ℕ) (V : Set Niemytzki),
              closure V ∩ Niemytzki.axis ⊆ {p} →
              (∀ q ∈ V, RawL.pt q m k ∈ Vraw) →
              k = n ∨ k = n' →
              ∀ q ∈ V, pi (RawL.pt q m k) = pi y → y ∈ Vraw := by
            intro k V hAx hVsub hk q hq hEq'
            cases y with
            | none =>
              have := (pi_eq_infty_iff _).mp hEq'; cases this
            | pt q' m'' n'' =>
              have hr' := (pi_eq_pi_iff _ _).mp hEq'
              obtain ⟨rfl, rfl, h3⟩ := (RawL.glue_pt_iff q q' m m'' k n'').mp hr'
              by_cases hkn'' : k = n''
              · subst hkn''; exact hVsub q hq
              · have h0 : q.toPlane.2 = 0 := by
                  by_contra h0; simp only [h0, ↓reduceIte] at h3; exact hkn'' h3
                have hqp : q = p := hAx ⟨subset_closure hq, h0⟩
                subst hqp
                have hn''_in : n'' = n ∨ n'' = n' := by
                  have hr1 : RawL.glueSetoid.r (RawL.pt q m n) (RawL.pt q m n'') := by
                    rcases hk with rfl | rfl
                    · exact hr'
                    · exact RawL.glueSetoid.trans hr hr'
                  obtain ⟨-, -, h3a⟩ := (RawL.glue_pt_iff q q m m n n').mp hr
                  obtain ⟨-, -, h3b⟩ := (RawL.glue_pt_iff q q m m n n'').mp hr1
                  simp only [h0, ↓reduceIte] at h3a h3b
                  by_cases hi : Irrational q.toPlane.1
                  · simp only [hi, ↓reduceIte] at h3a h3b; omega
                  · simp only [hi, ↓reduceIte] at h3a h3b; omega
                rcases hn''_in with rfl | rfl
                · exact Or.inl ⟨q, hpV₁, rfl⟩
                · exact Or.inr ⟨q, hpV₂, rfl⟩
          rcases hx with ⟨q, hq, rfl⟩ | ⟨q, hq, rfl⟩
          · exact hcase n V₁ hAxV₁ (fun r hr' ↦ Or.inl ⟨r, hr', rfl⟩) (Or.inl rfl) q hq hEq
          · exact hcase n' V₂ hAxV₂ (fun r hr' ↦ Or.inr ⟨r, hr', rfl⟩) (Or.inr rfl) q hq hEq
        · intro hy; exact ⟨y, hy, rfl⟩
      refine ⟨pi '' Craw, ?_, ?_, ?_⟩
      · have hO_open : IsOpen (pi '' Vraw) := by
          rw [← isQuotientMap_pi.isOpen_preimage, hVraw_sat]
          exact hVraw_open
        have hO_sub : pi '' Vraw ⊆ pi '' Craw :=
          image_mono (union_subset_union (image_mono subset_closure) (image_mono subset_closure))
        exact Filter.mem_of_superset
          (hO_open.mem_nhds ⟨RawL.pt p m n, Or.inl ⟨p, hpV₁, rfl⟩, rfl⟩) hO_sub
      · exact isClosedMap_pi _
          ((RawL.isClosed_sheet_image m n isClosed_closure).union
            (RawL.isClosed_sheet_image m n' isClosed_closure))
      · rintro _ ⟨_, (⟨q, hq, rfl⟩ | ⟨q, hq, rfl⟩), rfl⟩
        · exact hWU (hclV₁ hq)
        · exact hWU (hclV₂ hq)
    · push Not at hpair
      obtain ⟨V₁, hV₁o, hpV₁, hclV₁, hAxV₁⟩ := hsheet n hxW
      let Vraw : Set RawL := (fun q ↦ RawL.pt q m n) '' V₁
      let Craw : Set RawL := (fun q ↦ RawL.pt q m n) '' closure V₁
      have hVraw_open : IsOpen Vraw := by
        refine ⟨fun m₀ n₀ ↦ ?_, fun ⟨_, _, h⟩ ↦ by cases h⟩
        by_cases h1 : m = m₀ ∧ n = n₀
        · rcases h1 with ⟨rfl, rfl⟩
          have hEq : {q : Niemytzki | RawL.pt q m n ∈ Vraw} = V₁ := by ext q; simp [Vraw]
          rw [hEq]; exact hV₁o
        · have hEq : {q : Niemytzki | RawL.pt q m₀ n₀ ∈ Vraw} = ∅ := by
            ext q
            simp only [Vraw, mem_ofPred_eq, mem_image, mem_empty_iff_false, iff_false, not_exists,
              not_and]
            intro r _ hEq'
            exact h1 ⟨(RawL.pt.inj hEq').2.1, (RawL.pt.inj hEq').2.2⟩
          rw [hEq]; exact isOpen_empty
      have hVraw_sat : pi ⁻¹' (pi '' Vraw) = Vraw := by
        ext y
        constructor
        · rintro ⟨_, ⟨q, hq, rfl⟩, hEq⟩
          cases y with
          | none => have := (pi_eq_infty_iff _).mp hEq; cases this
          | pt q' m'' n'' =>
            have hr' := (pi_eq_pi_iff _ _).mp hEq
            obtain ⟨rfl, rfl, h3⟩ := (RawL.glue_pt_iff q q' m m'' n n'').mp hr'
            by_cases hnn'' : n = n''
            · subst hnn''; exact ⟨q, hq, rfl⟩
            · have h0 : q.toPlane.2 = 0 := by
                by_contra h0; simp only [h0, ↓reduceIte] at h3; exact hnn'' h3
              have hqp : q = p := hAxV₁ ⟨subset_closure hq, h0⟩
              subst hqp
              exact absurd hr' (hpair n'' (Ne.symm hnn''))
        · intro hy; exact ⟨y, hy, rfl⟩
      refine ⟨pi '' Craw, ?_, ?_, ?_⟩
      · have hO_open : IsOpen (pi '' Vraw) := by
          rw [← isQuotientMap_pi.isOpen_preimage, hVraw_sat]
          exact hVraw_open
        exact Filter.mem_of_superset (hO_open.mem_nhds ⟨RawL.pt p m n, ⟨p, hpV₁, rfl⟩, rfl⟩)
          (image_mono (image_mono subset_closure))
      · exact isClosedMap_pi _ (RawL.isClosed_sheet_image m n isClosed_closure)
      · rintro _ ⟨_, ⟨q, hq, rfl⟩, rfl⟩
        exact hWU (hclV₁ hq)

/-- **Hart Proposition 3.1 (part 2)**: `HartLibrary` is NOT completely regular. -/
theorem not_completelyRegularSpace : ¬ CompletelyRegularSpace HartLibrary := by
  intro hCR
  let F₀ : Set RawL := {y | ∃ (x : ℝ) (m : ℕ), y = RawL.pt (Niemytzki.axisPt x) m 0}
  have hF₀_closed : IsClosed F₀ := by
    rw [← isOpen_compl_iff]
    refine ⟨fun m n ↦ ?_, fun _ ↦ ⟨1, fun y hy ⟨x, m', hEq⟩ ↦ ?_⟩⟩
    · by_cases hn : n = 0
      · subst hn
        have hEq : {p : Niemytzki | RawL.pt p m 0 ∈ F₀ᶜ} = Niemytzki.axisᶜ := by
          ext p
          simp only [F₀, mem_ofPred_eq, mem_compl_iff, not_exists]
          constructor
          · intro h h0
            exact h p.toPlane.1 m (by rw [← Niemytzki.eq_axisPt h0])
          · intro h x m' hEq'
            have hp : p = Niemytzki.axisPt x := (RawL.pt.inj hEq').1
            exact h (by simp [hp, Niemytzki.axis])
        rw [hEq, isOpen_compl_iff]
        exact isClosed_of_subset_axis subset_rfl
      · have hEq : {p : Niemytzki | RawL.pt p m n ∈ F₀ᶜ} = univ := by
          ext p
          simp only [F₀, mem_ofPred_eq, mem_compl_iff, mem_univ, iff_true, not_exists]
          intro x m' hEq'
          exact hn (RawL.pt.inj hEq').2.2
        rw [hEq]; exact isOpen_univ
    · subst hEq
      have : 1 ≤ 0 := hy.2
      omega
  have hF_closed : IsClosed (pi '' F₀) := isClosedMap_pi F₀ hF₀_closed
  have hinfty_not : infty ∉ pi '' F₀ := by
    rintro ⟨y, ⟨x, m, rfl⟩, hEq⟩
    have := (pi_eq_infty_iff _).mp hEq
    cases this
  obtain ⟨g, hg_cont, hg_infty, hg_F⟩ :=
    (completelyRegularSpace_iff_isOpen.mp hCR) infty (pi '' F₀)ᶜ hF_closed.isOpen_compl hinfty_not
  let f : HartLibrary → ℝ := fun y ↦ 1 - (g y : ℝ)
  have hf_cont : Continuous f := continuous_const.sub (continuous_subtypeVal.comp hg_cont)
  have hf_nonneg : ∀ y, 0 ≤ f y := fun y ↦ sub_nonneg.mpr (g y).property.2
  have hf_infty : f infty = 1 := by simp [f, hg_infty]
  have hf_zero : ∀ (x : ℝ) (m : ℕ), f (pi (RawL.pt (Niemytzki.axisPt x) m 0)) = 0 := by
    intro x m
    have hmem : pi (RawL.pt (Niemytzki.axisPt x) m 0) ∈ pi '' F₀ :=
      ⟨RawL.pt (Niemytzki.axisPt x) m 0, ⟨x, m, rfl⟩, rfl⟩
    have hg1 : g (pi (RawL.pt (Niemytzki.axisPt x) m 0)) = 1 := hg_F (not_not.mpr hmem)
    simp [f, hg1]
  let sheetF : ℕ → ℕ → Niemytzki → ℝ := fun m n p ↦ f (pi (RawL.pt p m n))
  have hsheetF_cont : ∀ m n, Continuous (sheetF m n) := fun m n ↦ by
    refine hf_cont.comp (continuous_pi.comp ?_)
    rw [continuous_def]
    intro U hUo
    exact hUo.1 m n
  have hglue_Q : ∀ (m k : ℕ) (q : ℚ),
      sheetF m (2 * k + 1) (Niemytzki.axisPt q) = sheetF m (2 * k) (Niemytzki.axisPt q) := by
    intro m k q
    dsimp only [sheetF]
    congr 1
    rw [pi_eq_pi_iff, RawL.glue_pt_iff]
    refine ⟨rfl, rfl, ?_⟩
    have hnotIrr : ¬ Irrational (q : ℝ) := by simp [Irrational]
    simp [Niemytzki.toPlane_axisPt, hnotIrr]
    omega
  have hglue_P : ∀ (m k : ℕ) (x : ℝ), Irrational x →
      sheetF m (2 * k + 2) (Niemytzki.axisPt x) = sheetF m (2 * k + 1) (Niemytzki.axisPt x) := by
    intro m k x hx
    dsimp only [sheetF]
    congr 1
    rw [pi_eq_pi_iff, RawL.glue_pt_iff]
    refine ⟨rfl, rfl, ?_⟩
    simp [Niemytzki.toPlane_axisPt, hx]
    omega
  have hind : ∀ (m k : ℕ),
      (∀ a b : ℝ, a < b → ∀ ε > 0,
        ∃ q : ℚ, a < q ∧ (q : ℝ) < b ∧ sheetF m (2 * k) (Niemytzki.axisPt q) < ε) ∧
      (∃ G : Set ℝ, IsGδ G ∧ Dense G ∧
        ∀ x ∈ G, sheetF m (2 * k + 1) (Niemytzki.axisPt x) = 0) := by
    intro m k
    induction k with
    | zero =>
      have h0 : ∀ a b : ℝ, a < b → ∀ ε > 0,
          ∃ q : ℚ, a < q ∧ (q : ℝ) < b ∧ sheetF m 0 (Niemytzki.axisPt q) < ε := by
        intro a b hab ε hε
        obtain ⟨q, hqa, hqb⟩ := exists_rat_btwn hab
        exact ⟨q, hqa, hqb, by simpa [sheetF, hf_zero] using hε⟩
      refine ⟨h0, lemma_QtoP (hsheetF_cont m 1) (fun _ ↦ hf_nonneg _) ?_⟩
      intro a b hab ε hε
      obtain ⟨q, hqa, hqb, hqlt⟩ := h0 a b hab ε hε
      exact ⟨q, hqa, hqb, by rw [hglue_Q m 0 q]; exact hqlt⟩
    | succ k ih =>
      obtain ⟨G, hG_gd, hG_dense, hG_zero⟩ := ih.2
      have hirr_gd : IsGδ {x : ℝ | Irrational x} := by
        have : {x : ℝ | Irrational x} = ⋂ q : ℚ, {(q : ℝ)}ᶜ := by
          ext x; simp [Irrational, eq_comm]
        rw [this]
        exact .iInter_of_isOpen fun q ↦ isClosed_singleton.isOpen_compl
      have hirr_dense : Dense {x : ℝ | Irrational x} := by
        have : {x : ℝ | Irrational x} = ⋂ q : ℚ, {(q : ℝ)}ᶜ := by
          ext x; simp [Irrational, eq_comm]
        rw [this]
        refine dense_iInter_of_isOpen (fun q ↦ isClosed_singleton.isOpen_compl) fun q ↦ ?_
        rw [dense_iff_inter_open]
        intro U hUo ⟨y, hy⟩
        obtain ⟨δ, hδ, hball⟩ := Metric.isOpen_iff.mp hUo y hy
        by_cases hyq : y = q
        · refine ⟨y + δ / 2, hball ?_, fun h ↦ by rw [mem_singleton_iff] at h; linarith⟩
          rw [Metric.mem_ball, Real.dist_eq, add_sub_cancel_left, abs_of_pos (by linarith)]
          linarith
        · exact ⟨y, hy, hyq⟩
      have hG'_gd : IsGδ (G ∩ {x : ℝ | Irrational x}) := hG_gd.inter hirr_gd
      have hG'_dense : Dense (G ∩ {x : ℝ | Irrational x}) := by
        have hEq : G ∩ {x : ℝ | Irrational x} =
            ⋂ b : Bool, if b then G else {x : ℝ | Irrational x} := by
          ext x; simp [Bool.forall_bool, and_comm]
        rw [hEq]
        refine dense_iInter_of_isGδ_countable (fun b ↦ by cases b <;> assumption)
          (fun b ↦ by cases b <;> assumption)
      have h2k2 : ∀ a b : ℝ, a < b → ∀ ε > 0,
          ∃ q : ℚ, a < q ∧ (q : ℝ) < b ∧ sheetF m (2 * (k + 1)) (Niemytzki.axisPt q) < ε := by
        intro a b hab ε hε
        exact lemma_PtoQ (hsheetF_cont m (2 * k + 2)) hG'_gd hG'_dense
          (fun x ⟨hxG, hxIrr⟩ ↦ by rw [hglue_P m k x hxIrr]; exact hG_zero x hxG) hab hε
      refine ⟨h2k2, lemma_QtoP (hsheetF_cont m (2 * (k + 1) + 1)) (fun _ ↦ hf_nonneg _) ?_⟩
      intro a b hab ε hε
      obtain ⟨q, hqa, hqb, hqlt⟩ := h2k2 a b hab ε hε
      exact ⟨q, hqa, hqb, by rw [hglue_Q m (k + 1) q]; exact hqlt⟩
  choose G hG_gd hG_dense hG_zero using fun p : ℕ × ℕ ↦ (hind p.1 p.2).2
  have hInter_dense : Dense (⋂ p : ℕ × ℕ, G p) :=
    dense_iInter_of_isGδ_countable hG_gd hG_dense
  obtain ⟨x, hx⟩ := hInter_dense.nonempty
  have hopen : IsOpen (pi ⁻¹' (f ⁻¹' Ioi (1 / 2))) :=
    (isOpen_Ioi.preimage hf_cont).preimage continuous_pi
  have hmem : RawL.none ∈ pi ⁻¹' (f ⁻¹' Ioi (1 / 2)) := by
    change 1 / 2 < f infty
    rw [hf_infty]; norm_num
  obtain ⟨N, hN⟩ := hopen.2 hmem
  have hgt : 1 / 2 < sheetF N (2 * N + 1) (Niemytzki.axisPt x) :=
    hN (show RawL.pt (Niemytzki.axisPt x) N (2 * N + 1) ∈ RawL.tail N from ⟨le_rfl, by omega⟩)
  have hzero : sheetF N (2 * N + 1) (Niemytzki.axisPt x) = 0 :=
    hG_zero (N, N) x (mem_iInter.mp hx (N, N))
  linarith

/-- **Hart Theorem 3.3 (part 1)**: every closed subset of `HartLibrary` is a `G_δ`-set. -/
theorem isGδ_of_isClosed {F : Set HartLibrary} (hF : IsClosed F) : IsGδ F := by
  have hUo : IsOpen (pi ⁻¹' Fᶜ) := hF.isOpen_compl.preimage continuous_pi
  have hsheet_fsigma : ∀ m n : ℕ, ∃ C : ℕ → Set Niemytzki,
      (∀ k, IsClosed (C k)) ∧ {p : Niemytzki | RawL.pt p m n ∈ pi ⁻¹' Fᶜ} = ⋃ k, C k := by
    intro m n
    have hgd : IsGδ ({p : Niemytzki | RawL.pt p m n ∈ pi ⁻¹' Fᶜ}ᶜ) :=
      isGδ_of_isClosed_niemytzki (hUo.1 m n).isClosed_compl
    obtain ⟨𝒮, h𝒮o, h𝒮cnt, h𝒮eq⟩ := hgd
    by_cases hSe : 𝒮 = ∅
    · subst hSe
      have hEq : {p : Niemytzki | RawL.pt p m n ∈ pi ⁻¹' Fᶜ} = ∅ := by
        have : ({p : Niemytzki | RawL.pt p m n ∈ pi ⁻¹' Fᶜ}ᶜ) = univ := by simpa using h𝒮eq
        simpa using congrArg compl this
      exact ⟨fun _ ↦ ∅, fun _ ↦ isClosed_empty, by rw [hEq]; simp⟩
    · obtain ⟨e, he⟩ := h𝒮cnt.exists_eq_range (ne_empty_iff_nonempty.mp hSe)
      refine ⟨fun k ↦ (e k)ᶜ, fun k ↦ (h𝒮o (e k) (he ▸ mem_range_self k)).isClosed_compl, ?_⟩
      have : ({p : Niemytzki | RawL.pt p m n ∈ pi ⁻¹' Fᶜ}ᶜ) = ⋂ k, e k := by
        rw [h𝒮eq, he, sInter_range]
      simpa [compl_iInter] using congrArg compl this
  choose C hC_closed hC_eq using hsheet_fsigma
  classical
  let K : Option (ℕ × ℕ × ℕ) → Set HartLibrary
    | Option.none => if infty ∈ Fᶜ then {infty} else ∅
    | Option.some (m, n, k) => pi '' ((fun p : Niemytzki ↦ RawL.pt p m n) '' C m n k)
  have hK_closed : ∀ i, IsClosed (K i) := by
    intro i
    cases i with
    | none =>
      dsimp only [K]
      split_ifs
      · exact isClosed_singleton
      · exact isClosed_empty
    | some mnk =>
      rcases mnk with ⟨m, n, k⟩
      exact isClosedMap_pi _ (RawL.isClosed_sheet_image m n (hC_closed m n k))
  have hFc_eq : Fᶜ = ⋃ i : Option (ℕ × ℕ × ℕ), K i := by
    ext x
    constructor
    · intro hx
      obtain ⟨a, rfl⟩ := pi_surjective x
      cases a with
      | none =>
        refine mem_iUnion.mpr ⟨Option.none, ?_⟩
        simp [K, infty, hx]
      | pt p m n =>
        have hp : p ∈ ⋃ k, C m n k := hC_eq m n ▸ hx
        obtain ⟨k, hpk⟩ := mem_iUnion.mp hp
        exact mem_iUnion.mpr ⟨Option.some (m, n, k), ⟨RawL.pt p m n, ⟨p, hpk, rfl⟩, rfl⟩⟩
    · intro hx
      obtain ⟨i, hxi⟩ := mem_iUnion.mp hx
      cases i with
      | none =>
        dsimp only [K] at hxi
        split_ifs at hxi with h
        · rw [mem_singleton_iff.mp hxi]; exact h
        · exact False.elim hxi
      | some mnk =>
        rcases mnk with ⟨m, n, k⟩
        obtain ⟨_, ⟨p, hpk, rfl⟩, rfl⟩ := hxi
        have hp : p ∈ {p : Niemytzki | RawL.pt p m n ∈ pi ⁻¹' Fᶜ} := by
          rw [hC_eq m n]
          exact mem_iUnion.mpr ⟨k, hpk⟩
        exact hp
  have hF_eq : F = ⋂ i : Option (ℕ × ℕ × ℕ), (K i)ᶜ := by
    simpa [compl_iUnion] using congrArg compl hFc_eq
  rw [hF_eq]
  exact .iInter_of_isOpen fun i ↦ (hK_closed i).isOpen_compl

/-- Helper: every point `p` of the Niemytzki plane is the unique zero of a continuous function
`h : Niemytzki → ℝ` equal to `1` on `axis \ {p}`. -/
private theorem exists_niemytzki_zeroFun (p : Niemytzki) :
    ∃ h : Niemytzki → ℝ, Continuous h ∧ (∀ q, h q = 0 ↔ q = p) ∧
      (∀ q ∈ Niemytzki.axis, q ≠ p → h q = 1) := by
  by_cases h0 : p.toPlane.2 = 0
  · obtain ⟨x, rfl⟩ : ∃ x, p = Niemytzki.axisPt x := ⟨_, Niemytzki.eq_axisPt h0⟩
    refine ⟨Niemytzki.tangentFun x 1, Niemytzki.continuous_tangentFun x zero_lt_one, fun q ↦ ?_,
      fun q hqAx hqp ↦ ?_⟩
    · constructor
      · intro hq0
        by_contra hne
        by_cases hq2 : q.toPlane.2 = 0
        · have hqx : q.toPlane.1 ≠ x := fun h ↦ hne (by rw [Niemytzki.eq_axisPt hq2, h])
          simp [Niemytzki.tangentFun, hq2, hqx] at hq0
        · have hpos : 0 < q.toPlane.2 := lt_of_le_of_ne q.snd_nonneg (Ne.symm hq2)
          simp only [Niemytzki.tangentFun, hq2, ↓reduceIte] at hq0
          have hval_pos : 0 < ((q.toPlane.1 - x) ^ 2 + q.toPlane.2 ^ 2) /
              (2 * 1 * q.toPlane.2) := by positivity
          have : 0 < min (1 : ℝ) (((q.toPlane.1 - x) ^ 2 + q.toPlane.2 ^ 2) /
              (2 * 1 * q.toPlane.2)) := lt_min zero_lt_one hval_pos
          linarith
      · rintro rfl; exact Niemytzki.tangentFun_axisPt_self x 1
    · have hqx : q.toPlane.1 ≠ x := fun h ↦ hqp (by rw [Niemytzki.eq_axisPt hqAx, h])
      simp [Niemytzki.tangentFun, show q.toPlane.2 = 0 from hqAx, hqx]
  · have hpos : 0 < p.toPlane.2 := lt_of_le_of_ne p.snd_nonneg (Ne.symm h0)
    let h : Niemytzki → ℝ := fun q ↦ min 1 (dist q.toPlane p.toPlane / (p.toPlane.2 / 2))
    refine ⟨h, continuous_const.min
        ((Niemytzki.continuous_toPlane.dist continuous_const).div_const _),
      fun q ↦ ?_, fun q hqAx _ ↦ ?_⟩
    · constructor
      · intro hq0
        have h1 : dist q.toPlane p.toPlane / (p.toPlane.2 / 2) = 0 := by
          by_contra hne
          have hd : 0 ≤ dist q.toPlane p.toPlane / (p.toPlane.2 / 2) :=
            div_nonneg dist_nonneg (by linarith)
          have hlt : 0 < min (1 : ℝ) (dist q.toPlane p.toPlane / (p.toPlane.2 / 2)) :=
            lt_min zero_lt_one (lt_of_le_of_ne hd (Ne.symm hne))
          dsimp only [h] at hq0
          linarith
        have hd0 : dist q.toPlane p.toPlane = 0 :=
          (div_eq_zero_iff.mp h1).resolve_right (by linarith)
        exact Niemytzki.toPlane_injective (dist_eq_zero.mp hd0)
      · rintro rfl; simp [h]
    · refine min_eq_left ((one_le_div (by linarith)).mpr ?_)
      have hge : p.toPlane.2 ≤ dist q.toPlane p.toPlane := by
        have h2 : |q.toPlane.2 - p.toPlane.2| ≤ dist q.toPlane p.toPlane := by
          rw [← Real.dist_eq, Prod.dist_eq]
          exact le_max_right _ _
        have hq2 : q.toPlane.2 = 0 := hqAx
        rw [hq2, zero_sub, abs_neg, abs_of_pos hpos] at h2
        exact h2
      linarith

/-- **Hart Proposition 3.2**: every singleton `{x}` in `HartLibrary` is a zero-set, i.e.,
`f ⁻¹' {0} = {x}` for some continuous `f : C(HartLibrary, ℝ)`. -/
theorem exists_continuous_zeroSet_singleton (x : HartLibrary) :
    ∃ f : C(HartLibrary, ℝ), f ⁻¹' {0} = {x} := by
  obtain ⟨a, rfl⟩ := pi_surjective x
  cases a with
  | none =>
    let gRaw : RawL → ℝ
      | RawL.none => 0
      | RawL.pt _ m _ => (2 : ℝ)⁻¹ ^ m
    have hg_resp : ∀ a b : RawL, RawL.glueSetoid.r a b → gRaw a = gRaw b := by
      intro a b hr
      cases a with
      | none => rw [(RawL.glue_none_iff b).mp hr]
      | pt p m n =>
        cases b with
        | none =>
          have := (RawL.glue_none_iff _).mp (RawL.glueSetoid.symm hr); cases this
        | pt p' m' n' =>
          obtain ⟨-, rfl, -, -⟩ := RawL.glue_sheet_dist hr
          rfl
    let g : HartLibrary → ℝ := Quotient.lift gRaw hg_resp
    have hgpi : ∀ z : RawL, g (pi z) = gRaw z := fun _ ↦ rfl
    have hg_cont : Continuous g := by
      rw [isQuotientMap_pi.continuous_iff]
      rw [continuous_def]
      intro U hUo
      refine ⟨fun m n ↦ ?_, fun h0 ↦ ?_⟩
      · by_cases hm : (2 : ℝ)⁻¹ ^ m ∈ U
        · have hEq : {p : Niemytzki | RawL.pt p m n ∈ (g ∘ pi) ⁻¹' U} = univ := by
            ext p
            simp only [mem_ofPred_eq, mem_preimage, Function.comp_apply, hgpi, gRaw, mem_univ,
              iff_true]
            exact hm
          rw [hEq]; exact isOpen_univ
        · have hEq : {p : Niemytzki | RawL.pt p m n ∈ (g ∘ pi) ⁻¹' U} = ∅ := by
            ext p
            simp only [mem_ofPred_eq, mem_preimage, Function.comp_apply, hgpi, gRaw,
              mem_empty_iff_false, iff_false]
            exact hm
          rw [hEq]; exact isOpen_empty
      · obtain ⟨ε, hε, hball⟩ := Metric.isOpen_iff.mp hUo 0 h0
        obtain ⟨k, hk⟩ := exists_pow_lt_of_lt_one hε (show (2 : ℝ)⁻¹ < 1 by norm_num)
        refine ⟨k, fun y hy ↦ ?_⟩
        cases y with
        | none => exact h0
        | pt p m n =>
          refine hball ?_
          change dist ((2 : ℝ)⁻¹ ^ m) 0 < ε
          rw [Real.dist_eq, sub_zero]
          have hpos : (0 : ℝ) < (2 : ℝ)⁻¹ ^ m := by positivity
          rw [abs_of_pos hpos]
          exact (pow_le_pow_of_le_one (by positivity) (by norm_num) hy.1).trans_lt hk
    refine ⟨⟨g, hg_cont⟩, ?_⟩
    ext y
    obtain ⟨b, rfl⟩ := pi_surjective y
    cases b with
    | none => simp [hgpi, gRaw]
    | pt p m n =>
      change gRaw (RawL.pt p m n) = 0 ↔ pi (RawL.pt p m n) = pi RawL.none
      dsimp only [gRaw]
      constructor
      · intro h
        have hpos : (0 : ℝ) < (2 : ℝ)⁻¹ ^ m := by positivity
        linarith
      · intro h
        have := (pi_eq_infty_iff _).mp h
        cases this
  | pt p m n =>
    obtain ⟨h, hh_cont, hh_zero, hh_axis⟩ := exists_niemytzki_zeroFun p
    let active (k : ℕ) : Prop := RawL.glueSetoid.r (RawL.pt p m n) (RawL.pt p m k)
    classical
    let gRaw : RawL → ℝ
      | RawL.none => 1
      | RawL.pt q m' k => if m' = m ∧ active k then h q else 1
    have hg_resp : ∀ a b : RawL, RawL.glueSetoid.r a b → gRaw a = gRaw b := by
      intro a b hr
      cases a with
      | none => rw [(RawL.glue_none_iff b).mp hr]
      | pt q₁ m₁ k₁ =>
        cases b with
        | none =>
          have := (RawL.glue_none_iff _).mp (RawL.glueSetoid.symm hr); cases this
        | pt q₂ m₂ k₂ =>
          obtain ⟨rfl, rfl, h3⟩ := (RawL.glue_pt_iff q₁ q₂ m₁ m₂ k₁ k₂).mp hr
          by_cases hk : k₁ = k₂
          · subst hk; rfl
          · have hq0 : q₁.toPlane.2 = 0 := by
              by_contra h0; simp only [h0, ↓reduceIte] at h3; exact hk h3
            by_cases hqp : q₁ = p
            · subst hqp
              dsimp only [gRaw]
              by_cases hm : m₁ = m
              · subst hm
                have hiff : active k₁ ↔ active k₂ :=
                  ⟨fun h1 ↦ RawL.glueSetoid.trans h1 hr,
                   fun h2 ↦ RawL.glueSetoid.trans h2 (RawL.glueSetoid.symm hr)⟩
                simp [hiff]
              · simp [hm]
            · dsimp only [gRaw]
              have hh1 : h q₁ = 1 := hh_axis q₁ hq0 hqp
              split_ifs <;> simp [hh1]
    let g : HartLibrary → ℝ := Quotient.lift gRaw hg_resp
    have hgpi : ∀ z : RawL, g (pi z) = gRaw z := fun _ ↦ rfl
    have hg_cont : Continuous g := by
      rw [isQuotientMap_pi.continuous_iff]
      rw [continuous_def]
      intro U hUo
      refine ⟨fun m' k ↦ ?_, fun h1 ↦ ?_⟩
      · by_cases hmk : m' = m ∧ active k
        · have hEq : {q : Niemytzki | RawL.pt q m' k ∈ (g ∘ pi) ⁻¹' U} = h ⁻¹' U := by
            ext q; simp [Function.comp_apply, hgpi, gRaw, hmk]
          rw [hEq]; exact hh_cont.isOpen_preimage U hUo
        · by_cases h1U : (1 : ℝ) ∈ U
          · have hEq : {q : Niemytzki | RawL.pt q m' k ∈ (g ∘ pi) ⁻¹' U} = univ := by
              ext q; simp [Function.comp_apply, hgpi, gRaw, hmk, h1U]
            rw [hEq]; exact isOpen_univ
          · have hEq : {q : Niemytzki | RawL.pt q m' k ∈ (g ∘ pi) ⁻¹' U} = ∅ := by
              ext q; simp [Function.comp_apply, hgpi, gRaw, hmk, h1U]
            rw [hEq]; exact isOpen_empty
      · refine ⟨m + 1, fun y hy ↦ ?_⟩
        cases y with
        | none => exact h1
        | pt q m' k =>
          have hm' : m' ≠ m := by have := hy.1; omega
          change gRaw (RawL.pt q m' k) ∈ U
          have h1' : (1 : ℝ) ∈ U := h1
          simpa [gRaw, hm'] using h1'
    refine ⟨⟨g, hg_cont⟩, ?_⟩
    ext y
    obtain ⟨b, rfl⟩ := pi_surjective y
    cases b with
    | none =>
      change gRaw RawL.none = 0 ↔ pi RawL.none = pi (RawL.pt p m n)
      simp only [gRaw, one_ne_zero, false_iff]
      intro hEq
      have := (pi_eq_infty_iff _).mp hEq.symm
      cases this
    | pt q m' k =>
      change gRaw (RawL.pt q m' k) = 0 ↔ pi (RawL.pt q m' k) = pi (RawL.pt p m n)
      dsimp only [gRaw]
      constructor
      · intro h0
        split_ifs at h0 with hmk
        · obtain ⟨rfl, hact⟩ := hmk
          obtain rfl : q = p := (hh_zero q).mp h0
          exact (pi_eq_pi_iff _ _).mpr (RawL.glueSetoid.symm hact)
        · exact absurd h0 one_ne_zero
      · intro hEq
        have hr := (pi_eq_pi_iff _ _).mp hEq
        obtain ⟨rfl, rfl, -⟩ := RawL.glue_sheet_dist hr
        have hact : active k := RawL.glueSetoid.symm hr
        simp [hact, (hh_zero q).mpr rfl]

end HartLibrary

end TopologyByExample.HartInfiniteLibrary
