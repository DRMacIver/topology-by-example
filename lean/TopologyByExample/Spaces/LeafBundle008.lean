/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.PolishInterlace
import all TopologyByExample.Spaces.PolishInterlace
import all TopologyByExample.Theorems.AlphaProperties
public import TopologyByExample.Theorems.CoherentTotallyDisconnected
public import TopologyByExample.Theorems.CozeroComplements
import all TopologyByExample.Theorems.CozeroComplements
import all TopologyByExample.Theorems.LocalHomotopy
public import TopologyByExample.Theorems.RigidCountableHomotopy
public import TopologyByExample.Theorems.RigidStarTree

/-!
# `TopologyByExample.Spaces.LeafBundle008`

Sparse DAG bundle of 8 module(s) preserving tree sparsity for parallel builds.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TopologyByExample.Spaces.HartInfiniteLibrary
section _Consolidated_001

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
      ext x; simp only [mem_inter_iff, mem_iInter, Bool.forall_bool, Bool.false_eq_true,
          ↓reduceIte, and_comm]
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
  simpa only [ge_iff_le, isClosed_Iic.closure_eq, mem_Iic] using hmem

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
          · have hxy : x = y := by simpa only [
              Niemytzki.toPlane_axisPt] using congrArg (fun q ↦ q.toPlane.1) hEq
            exact ⟨hxy ▸ hyF, by simp [Niemytzki.axis]⟩
          · have := Niemytzki.pos_of_mem_disc hdisc
            simp only [Niemytzki.toPlane_axisPt, lt_self_iff_false] at this
        · have hpos : 0 < p.toPlane.2 := lt_of_le_of_ne p.snd_nonneg (Ne.symm h0)
          obtain ⟨k, hk⟩ := exists_nat_one_div_lt (show 0 < p.toPlane.2 / 2 by linarith)
          obtain ⟨y, _, hmem⟩ := mem_iUnion₂.mp (mem_iInter.mp hp k)
          rcases hmem with rfl | hdisc
          · simp only [Niemytzki.toPlane_axisPt, not_true_eq_false] at h0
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
        ext p; simp only [mem_sUnion, mem_ofPred_eq, mem_iUnion, exists_prop]
      rw [hEq]
      exact isOpen_biUnion fun U hU ↦ (h𝒮 U hU).1 m n
    · obtain ⟨k, hk⟩ := (h𝒮 U hU𝒮).2 hU0
      exact ⟨k, hk.trans (subset_sUnion_of_mem hU𝒮)⟩

theorem isOpen_tail (k : ℕ) : IsOpen (tail k) := by
  refine ⟨fun m n ↦ ?_, fun _ ↦ ⟨k, subset_rfl⟩⟩
  by_cases h : k ≤ m ∧ k ≤ n
  · have hEq : {p : Niemytzki | pt p m n ∈ tail k} = univ := by ext p; simp only [tail,
      mem_ofPred_eq, h, and_self, ofPred_true, mem_univ]
    rw [hEq]; exact isOpen_univ
  · have hEq : {p : Niemytzki | pt p m n ∈ tail k} = ∅ := by ext p; simp only [tail, mem_ofPred_eq,
      h, ofPred_false, mem_empty_iff_false]
    rw [hEq]; exact isOpen_empty

theorem isClosed_tail (k : ℕ) : IsClosed (tail k) := by
  rw [← isOpen_compl_iff]
  refine ⟨fun m n ↦ ?_, fun h ↦ absurd trivial h⟩
  by_cases h : k ≤ m ∧ k ≤ n
  · have hEq : {p : Niemytzki | pt p m n ∈ (tail k)ᶜ} = ∅ := by ext p; simp only [tail,
      mem_compl_iff, mem_ofPred_eq, h, and_self, not_true_eq_false, ofPred_false,
      mem_empty_iff_false]
    rw [hEq]; exact isOpen_empty
  · have hEq : {p : Niemytzki | pt p m n ∈ (tail k)ᶜ} = univ := by ext p; simp only [tail,
      mem_compl_iff, mem_ofPred_eq, h, not_false_eq_true, ofPred_true, mem_univ]
    rw [hEq]; exact isOpen_univ

theorem isClosed_sheet_image (m n : ℕ) {F : Set Niemytzki} (hF : IsClosed F) :
    IsClosed ((fun p : Niemytzki ↦ pt p m n) '' F) := by
  rw [← isOpen_compl_iff]
  refine ⟨fun m' n' ↦ ?_, fun _ ↦ ⟨max m n + 1, fun x hx hmem ↦ ?_⟩⟩
  · by_cases h : m = m' ∧ n = n'
    · rcases h with ⟨rfl, rfl⟩
      have hEq : {p : Niemytzki | pt p m n ∈ ((fun q ↦ pt q m n) '' F)ᶜ} = Fᶜ := by
        ext p; simp only [mem_compl_iff, mem_image, pt.injEq, and_self, and_true, exists_eq_right,
            mem_ofPred_eq]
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
  have hEq : {p : Niemytzki | pt p m n ∈ ({none} : Set RawL)ᶜ} = univ := by ext p; simp only [
      mem_compl_iff, mem_singleton_iff, reduceCtorEq, not_false_eq_true, ofPred_true, mem_univ]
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
  | none => simp only [glueKey]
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
        exact ⟨h.1, h.2.1, by simp only [h0, ↓reduceIte, hi, h.2.2]⟩
      · simp only [hi, hi', ↓reduceIte, Option.some.injEq, Prod.mk.injEq] at h
        exact absurd (h.1 ▸ hi) hi'
      · simp only [hi, hi', ↓reduceIte, Option.some.injEq, Prod.mk.injEq] at h
        exact absurd (h.1 ▸ hi') hi
      · simp only [hi, hi', ↓reduceIte, Option.some.injEq, Prod.mk.injEq] at h
        exact ⟨h.1, h.2.1, by simp only [h0, ↓reduceIte, hi, h.2.2]⟩
    · simp only [h0, h0', ↓reduceIte] at h
      split_ifs at h <;> simp only [Option.some.injEq, Prod.mk.injEq] at h <;>
        exact absurd (h.1 ▸ h0) h0'
    · simp only [h0, h0', ↓reduceIte] at h
      split_ifs at h <;> simp only [Option.some.injEq, Prod.mk.injEq] at h <;>
        exact absurd (h.1 ▸ h0') h0
    · simp only [h0, h0', ↓reduceIte, Option.some.injEq, Prod.mk.injEq] at h
      exact ⟨h.1, h.2.1, by simp only [h0, ↓reduceIte, h.2.2]⟩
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
        ext p; simp only [satOpenTail, RawL.tail, ge_iff_le, Set.mem_sdiff, mem_ofPred_eq, hmn,
            RawL.pt.injEq, ↓existsAndEq, true_and, not_and, false_and, ofPred_false,
            mem_empty_iff_false]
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
          have hEq : {q : Niemytzki | RawL.pt q m n ∈ Vraw} = V₁ := by ext q; simp only [mem_image,
              RawL.pt.injEq, and_self, and_true, exists_eq_right, ofPred_mem_eq, Vraw]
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
            exact h (by simp only [Niemytzki.axis, hp, mem_ofPred_eq, Niemytzki.toPlane_axisPt])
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
  have hf_infty : f infty = 1 := by simp only [hg_infty, Icc.coe_zero, sub_zero, f]
  have hf_zero : ∀ (x : ℝ) (m : ℕ), f (pi (RawL.pt (Niemytzki.axisPt x) m 0)) = 0 := by
    intro x m
    have hmem : pi (RawL.pt (Niemytzki.axisPt x) m 0) ∈ pi '' F₀ :=
      ⟨RawL.pt (Niemytzki.axisPt x) m 0, ⟨x, m, rfl⟩, rfl⟩
    have hg1 : g (pi (RawL.pt (Niemytzki.axisPt x) m 0)) = 1 := hg_F (not_not.mpr hmem)
    simp only [hg1, Icc.coe_one, sub_self, f]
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
    have hnotIrr : ¬ Irrational (q : ℝ) := by simp only [Irrational, mem_range, Rat.cast_inj,
        exists_eq, not_true_eq_false, not_false_eq_true]
    simp only [Niemytzki.toPlane_axisPt, ↓reduceIte, hnotIrr, ne_eq, OfNat.ofNat_ne_zero,
        not_false_eq_true, mul_div_cancel_left₀]
    omega
  have hglue_P : ∀ (m k : ℕ) (x : ℝ), Irrational x →
      sheetF m (2 * k + 2) (Niemytzki.axisPt x) = sheetF m (2 * k + 1) (Niemytzki.axisPt x) := by
    intro m k x hx
    dsimp only [sheetF]
    congr 1
    rw [pi_eq_pi_iff, RawL.glue_pt_iff]
    refine ⟨rfl, rfl, ?_⟩
    simp only [Niemytzki.toPlane_axisPt, ↓reduceIte, hx]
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
        exact ⟨q, hqa, hqb, by simpa only [hf_zero, gt_iff_lt, sheetF] using hε⟩
      refine ⟨h0, lemma_QtoP (hsheetF_cont m 1) (fun _ ↦ hf_nonneg _) ?_⟩
      intro a b hab ε hε
      obtain ⟨q, hqa, hqb, hqlt⟩ := h0 a b hab ε hε
      exact ⟨q, hqa, hqb, by rw [hglue_Q m 0 q]; exact hqlt⟩
    | succ k ih =>
      obtain ⟨G, hG_gd, hG_dense, hG_zero⟩ := ih.2
      have hirr_gd : IsGδ {x : ℝ | Irrational x} := by
        have : {x : ℝ | Irrational x} = ⋂ q : ℚ, {(q : ℝ)}ᶜ := by
          ext x; simp only [Irrational, mem_range, eq_comm, not_exists, mem_ofPred_eq, mem_iInter,
              mem_compl_iff, mem_singleton_iff]
        rw [this]
        exact .iInter_of_isOpen fun q ↦ isClosed_singleton.isOpen_compl
      have hirr_dense : Dense {x : ℝ | Irrational x} := by
        have : {x : ℝ | Irrational x} = ⋂ q : ℚ, {(q : ℝ)}ᶜ := by
          ext x; simp only [Irrational, mem_range, eq_comm, not_exists, mem_ofPred_eq, mem_iInter,
              mem_compl_iff, mem_singleton_iff]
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
          ext x; simp only [mem_inter_iff, mem_ofPred_eq, and_comm, mem_iInter, Bool.forall_bool,
              Bool.false_eq_true, ↓reduceIte]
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
        have : ({p : Niemytzki | RawL.pt p m n ∈ pi ⁻¹' Fᶜ}ᶜ) = univ := by simpa only [
            preimage_compl, mem_compl_iff, mem_preimage, compl_univ_iff, sInter_empty] using h𝒮eq
        simpa only [preimage_compl, mem_compl_iff, mem_preimage, compl_compl,
            compl_univ] using congrArg compl this
      exact ⟨fun _ ↦ ∅, fun _ ↦ isClosed_empty, by rw [hEq]; simp only [iUnion_empty]⟩
    · obtain ⟨e, he⟩ := h𝒮cnt.exists_eq_range (ne_empty_iff_nonempty.mp hSe)
      refine ⟨fun k ↦ (e k)ᶜ, fun k ↦ (h𝒮o (e k) (he ▸ mem_range_self k)).isClosed_compl, ?_⟩
      have : ({p : Niemytzki | RawL.pt p m n ∈ pi ⁻¹' Fᶜ}ᶜ) = ⋂ k, e k := by
        rw [h𝒮eq, he, sInter_range]
      simpa only [preimage_compl, mem_compl_iff, mem_preimage, compl_compl,
          compl_iInter] using congrArg compl this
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
        simp only [infty, hx, ↓reduceIte, mem_singleton_iff, K]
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
    simpa only [compl_compl, compl_iUnion] using congrArg compl hFc_eq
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
          simp only [Niemytzki.tangentFun, hq2, ↓reduceIte, hqx, one_ne_zero] at hq0
        · have hpos : 0 < q.toPlane.2 := lt_of_le_of_ne q.snd_nonneg (Ne.symm hq2)
          simp only [Niemytzki.tangentFun, hq2, ↓reduceIte] at hq0
          have hval_pos : 0 < ((q.toPlane.1 - x) ^ 2 + q.toPlane.2 ^ 2) /
              (2 * 1 * q.toPlane.2) := by positivity
          have : 0 < min (1 : ℝ) (((q.toPlane.1 - x) ^ 2 + q.toPlane.2 ^ 2) /
              (2 * 1 * q.toPlane.2)) := lt_min zero_lt_one hval_pos
          linarith
      · rintro rfl; exact Niemytzki.tangentFun_axisPt_self x 1
    · have hqx : q.toPlane.1 ≠ x := fun h ↦ hqp (by rw [Niemytzki.eq_axisPt hqAx, h])
      simp only [Niemytzki.tangentFun, show q.toPlane.2 = 0 from hqAx, ↓reduceIte, hqx]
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
      · rintro rfl; simp only [dist_self, zero_div, zero_le_one, inf_of_le_right, h]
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
    | none => simp only [ContinuousMap.coe_mk, mem_preimage, hgpi, inv_pow, mem_singleton_iff, gRaw]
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
                simp only [hiff, true_and]
              · simp only [hm, false_and, ↓reduceIte]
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
            ext q; simp only [hmk, mem_preimage, comp_apply, hgpi, and_self, ↓reduceIte,
                mem_ofPred_eq, gRaw]
          rw [hEq]; exact hh_cont.isOpen_preimage U hUo
        · by_cases h1U : (1 : ℝ) ∈ U
          · have hEq : {q : Niemytzki | RawL.pt q m' k ∈ (g ∘ pi) ⁻¹' U} = univ := by
              ext q; simp only [mem_preimage, comp_apply, hgpi, hmk, ↓reduceIte, h1U, ofPred_true,
                  mem_univ, gRaw]
            rw [hEq]; exact isOpen_univ
          · have hEq : {q : Niemytzki | RawL.pt q m' k ∈ (g ∘ pi) ⁻¹' U} = ∅ := by
              ext q; simp only [mem_preimage, comp_apply, hgpi, hmk, ↓reduceIte, h1U, ofPred_false,
                  mem_empty_iff_false, gRaw]
            rw [hEq]; exact isOpen_empty
      · refine ⟨m + 1, fun y hy ↦ ?_⟩
        cases y with
        | none => exact h1
        | pt q m' k =>
          have hm' : m' ≠ m := by have := hy.1; omega
          change gRaw (RawL.pt q m' k) ∈ U
          have h1' : (1 : ℝ) ∈ U := h1
          simpa only [hm', false_and, ↓reduceIte, gRaw] using h1'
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
        simp only [hact, and_self, ↓reduceIte, (hh_zero q).mpr rfl]

end HartLibrary

end TopologyByExample.HartInfiniteLibrary

end
end _Consolidated_001

-- Source: TopologyByExample.Spaces.InterlaceCompact
section _Consolidated_002

/-!
# Compact neighbourhoods in the interlaced intervals

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample.PolishInterlace

/-- A compact neighbourhood at zero would give a last point in a nonempty
union of open blocks bounded above by a closed block. -/
theorem not_weaklyLocallyCompact : ¬ WeaklyLocallyCompactSpace Space := by
  intro h
  let o : Space := ⟨0, hneg (by simp)⟩
  obtain ⟨C, hc, hn⟩ := h.exists_compact_mem_nhds o
  obtain ⟨ε, he, hb⟩ := Metric.mem_nhds_iff.mp hn
  have hm : ∀ t ∈ S, t ∈ Ioo 0 ε → t ∈ Subtype.val '' C := by
    intro t ht he'
    refine ⟨⟨t, ht⟩, hb ?_, rfl⟩
    rw [Metric.mem_ball, Subtype.dist_eq, Real.dist_eq]
    change |t - 0| < ε
    simpa only [sub_zero, abs_of_pos he'.1] using he'.2
  obtain ⟨b, hbk, hbe⟩ := hk ε he
  obtain ⟨a, ha, hab, hna⟩ := hq b hbe.1
  have hf : a ∈ F := interior_subset (ha.resolve_left hna).1
  have hc' := ((hc.image continuous_subtypeVal).inter_right compact_F.isClosed).inter_right
    (isClosed_Icc (a := a) (b := b))
  obtain ⟨x, ⟨⟨hx, hxf⟩, hax, hxb⟩, hmax⟩ := hc'.exists_isMaxOn
    ⟨a, ⟨hm a ha ⟨hab.1, hab.2.trans hbe.2⟩, hf⟩, le_rfl, hab.2.le⟩ continuousOn_id
  have hxS : x ∈ S := by
    obtain ⟨z, _, rfl⟩ := hx
    exact z.property
  have hpos := hab.1.trans_le hax
  have hxk : x ∉ K := fun e ↦ separate e hpos hxf
  have hlt : x < b := lt_of_le_of_ne hxb (fun e ↦ hxk (e.symm ▸ hbk))
  have hne : interior F ∩ Ioi 0 ∈ 𝓝 x := open_part.mem_nhds (hxS.resolve_left hxk)
  obtain ⟨l, r, ⟨hl, hr'⟩, hs⟩ := mem_nhds_iff_exists_Ioo_subset.mp hne
  obtain ⟨y, hxy, hy⟩ := exists_between (lt_min hr' hlt)
  have hyb := hy.trans_le (min_le_right _ _)
  have hyF := hs (show y ∈ Ioo l r from ⟨hl.trans hxy, hy.trans_le (min_le_left _ _)⟩)
  exact hxy.not_ge (hmax (show y ∈ (Subtype.val '' C ∩ F) ∩ Icc a b from
    ⟨⟨hm y (.inr hyF) ⟨hpos.trans hxy, hyb.trans hbe.2⟩, interior_subset hyF.1⟩,
      hax.trans hxy.le, hyb.le⟩))

end TopologyByExample.PolishInterlace

end
end _Consolidated_002

-- Source: TopologyByExample.Spaces.IsolatedEnd
section _Consolidated_003

/-!
# The countable ordinals with an endpoint approached along isolated points

Every sequence is contained in a compact initial interval together with
the new point. Each compact subspace has bounded ordinal part, so it sees
the endpoint as an isolated point.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample

/-- An endpoint with a basis of tails of isolated ordinals. -/
inductive IsolatedEnd
  | ord (a : OmegaOne)
  | top

namespace IsolatedEnd

instance : Nonempty IsolatedEnd := ⟨top⟩
instance : Nontrivial IsolatedEnd := ⟨top, ord ⊥, by simp⟩

instance : TopologicalSpace IsolatedEnd where
  IsOpen U := IsOpen (ord ⁻¹' U) ∧
    (top ∈ U → ∃ a, ∀ b > a, IsOpen ({b} : Set OmegaOne) → ord b ∈ U)
  isOpen_univ := ⟨by simp, fun _ ↦ ⟨⊥, by simp⟩⟩
  isOpen_inter U V hu hv := by
    refine ⟨hu.1.inter hv.1, fun h ↦ ?_⟩
    obtain ⟨a, ha⟩ := hu.2 h.1
    obtain ⟨b, hb⟩ := hv.2 h.2
    exact ⟨max a b, fun c hc ho ↦
      ⟨ha c ((le_max_left _ _).trans_lt hc) ho, hb c ((le_max_right _ _).trans_lt hc) ho⟩⟩
  isOpen_sUnion S hs := by
    constructor
    · rw [preimage_sUnion]
      exact isOpen_biUnion fun U hu ↦ (hs U hu).1
    · rintro ⟨U, hu, ht⟩
      obtain ⟨a, ha⟩ := (hs U hu).2 ht
      exact ⟨a, fun b hb ho ↦ subset_sUnion_of_mem hu (ha b hb ho)⟩

private theorem inj : Function.Injective ord := fun _ _ ↦ ord.inj

private theorem embedding : IsOpenEmbedding ord := by
  have ho : IsOpenMap ord := by
    intro U hu
    refine ⟨by rwa [preimage_image_eq _ inj], ?_⟩
    simp only [mem_image, reduceCtorEq, and_false, exists_const, gt_iff_lt, ord.injEq,
        exists_eq_right, IsEmpty.forall_iff]
  exact .of_continuous_injective_isOpenMap (continuous_def.mpr fun _ h ↦ h.1) inj ho

private def hood (a : OmegaOne) :=
  insert top (ord '' {b | a < b ∧ IsOpen ({b} : Set OmegaOne)})

private theorem mem_hood {a b} :
    ord b ∈ hood a ↔ a < b ∧ IsOpen ({b} : Set OmegaOne) := by simp only [hood, mem_insert_iff,
        reduceCtorEq, mem_image, mem_ofPred_eq, ord.injEq, exists_eq_right, false_or]

private theorem open_hood (a) : IsOpen (hood a) := by
  refine ⟨?_, fun _ ↦ ⟨a, fun _ hb ho ↦ mem_hood.mpr ⟨hb, ho⟩⟩⟩
  apply isOpen_iff_forall_mem_open.mpr
  intro x hx
  exact ⟨{x}, singleton_subset_iff.mpr hx, (mem_hood.mp hx).2, rfl⟩

private theorem sep (a) : SeparatedNhds {ord a} {top} := by
  refine ⟨_, _, embedding.isOpenMap _ (OmegaOne.isOpen_Iic a), open_hood a,
    singleton_subset_iff.mpr (mem_image_of_mem ord self_mem_Iic), singleton_subset_iff.mpr
      (mem_insert _ _), disjoint_left.mpr ?_⟩
  rintro _ ⟨b, hb, rfl⟩ h
  exact (mem_hood.mp h).1.not_ge hb

instance : T2Space IsolatedEnd where
  t2 := by
    rintro (a | _) (b | _) h
    · obtain ⟨U, V, hu, hv, ha, hb, hd⟩ := t2_separation (show a ≠ b from
        fun he ↦ h (congrArg ord he))
      exact ⟨_, _, embedding.isOpenMap U hu, embedding.isOpenMap V hv, mem_image_of_mem _ ha,
        mem_image_of_mem _ hb, disjoint_image_of_injective inj hd⟩
    · obtain ⟨_, _, hu, hv, ha, hb, hd⟩ := sep a
      exact ⟨_, _, hu, hv, ha rfl, hb rfl, hd⟩
    · obtain ⟨_, _, hu, hv, ha, hb, hd⟩ := sep b
      exact ⟨_, _, hv, hu, hb rfl, ha rfl, hd.symm⟩
    · exact (h rfl).elim

private theorem bounded {S : Set IsolatedEnd} (hs : S.Countable) :
    ∃ a, S ⊆ insert top (ord '' Iic a) := by
  obtain ⟨a, ha⟩ := OmegaOne.bddAbove_of_countable (hs.preimage inj)
  refine ⟨a, ?_⟩
  rintro (b | _) hb
  · exact Or.inr ⟨b, ha hb, rfl⟩
  · exact Or.inl rfl

/-- Countable subsets have compact closure. -/
theorem omegaBounded (S : Set IsolatedEnd) (hs : S.Countable) : IsCompact (closure S) := by
  obtain ⟨a, ha⟩ := bounded hs
  have h := ((OmegaOne.isCompact_Iic a).image embedding.continuous).insert top
  exact h.of_isClosed_subset isClosed_closure (closure_minimal ha h.isClosed)

instance : SeqCompactSpace IsolatedEnd where
  isSeqCompact_univ := by
    intro x _
    obtain ⟨a, ha⟩ := bounded (countable_range x)
    by_cases h : ∃ᶠ n in atTop, x n ∈ ord '' Iic a
    · obtain ⟨z, _, φ, hm, ht⟩ := ((OmegaOne.isCompact_Iic a).isSeqCompact.image
        embedding.continuous.seqContinuous).subseq_of_frequently_in h
      exact ⟨z, trivial, φ, hm, ht⟩
    · refine ⟨top, trivial, id, strictMono_id, tendsto_const_nhds.congr' ?_⟩
      rw [not_frequently] at h
      filter_upwards [h] with n hn
      exact ((mem_insert_iff.mp (ha (mem_range_self n))).resolve_right hn).symm

private theorem compact_bounded {K : Set IsolatedEnd} (hk : IsCompact K) :
    BddAbove (ord ⁻¹' K) := by
  have hc : IsCompact (K ∩ (hood ⊥)ᶜ) := hk.inter_right (open_hood _).isClosed_compl
  have hr : K ∩ (hood ⊥)ᶜ ⊆ range ord := by
    rintro (b | _) hb
    · exact mem_range_self b
    · exact (hb.2 (mem_insert _ _)).elim
  have hp : IsCompact (ord ⁻¹' (K ∩ (hood ⊥)ᶜ)) := by
    rw [embedding.isEmbedding.isCompact_iff, image_preimage_eq_of_subset hr]
    exact hc
  obtain ⟨a, ha⟩ := hp.bddAbove
  have hclosed : IsClosed ((ord ⁻¹' K) ∩ Ioi a) :=
    (hk.isClosed.preimage embedding.continuous).inter (by
      simpa only [compl_Iic] using (OmegaOne.isOpen_Iic a).isClosed_compl)
  have hb := OmegaOne.bddAbove_of_isClosed hclosed (by
    intro b h
    have hlt : a < b := h.2
    by_contra hn
    exact hlt.not_ge (ha (show b ∈ ord ⁻¹' (K ∩ (hood ⊥)ᶜ) from
      ⟨h.1, fun hu ↦ hn (mem_hood.mp hu).2⟩)))
  obtain ⟨b, hb⟩ := hb
  exact ⟨max a b, fun c hc ↦ (le_or_gt c a).elim (fun h ↦ h.trans (le_max_left _ _))
    fun h ↦ (hb (show c ∈ (ord ⁻¹' K) ∩ Ioi a from ⟨hc, h⟩)).trans (le_max_right _ _)⟩

/-- The singleton endpoint is open in every compact subspace but not globally. -/
theorem not_k1 : ¬CompactlyCoherentSpace IsolatedEnd := by
  intro h
  have ho : IsOpen {top} := by
    apply CompactlyCoherentSpace.isOpen_iff.mpr
    intro K hk
    obtain ⟨a, ha⟩ := compact_bounded hk
    have he : (Subtype.val : K → IsolatedEnd) ⁻¹' {top} = Subtype.val ⁻¹' hood a := by
      ext ⟨x, hx⟩
      cases x with
      | top => exact iff_of_true rfl (mem_insert _ _)
      | ord b =>
        exact iff_of_false (by simp) fun h ↦ (mem_hood.mp h).1.not_ge (ha hx)
    rw [he]
    exact (open_hood a).preimage continuous_subtypeVal
  obtain ⟨a, ha⟩ := ho.2 rfl
  have he : Ioi a ∩ Iic (Order.succ a) = {Order.succ a} := by
    ext b
    simp only [mem_inter_iff, mem_Ioi, mem_Iic, mem_singleton_iff]
    rw [← Order.succ_le_iff_of_not_isMax (not_isMax a), and_comm, le_antisymm_iff.symm]
  have hi : IsOpen (Ioi a ∩ Iic (Order.succ a)) :=
    isOpen_Ioi.inter (OmegaOne.isOpen_Iic (Order.succ a))
  rw [he] at hi
  have := ha _ (Order.lt_succ a) hi
  simp only [mem_singleton_iff, reduceCtorEq] at this

end IsolatedEnd
end TopologyByExample

end
end _Consolidated_003

-- Source: TopologyByExample.Spaces.LowerToronto
section _Consolidated_004

/-!
# A Toronto topology on the countable ordinals

Basic neighbourhoods are initial intervals with finitely many points
deleted. Each infinite ordinal is a limit of the sequence of finite
ordinals, and the finite ordinals are isolated.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology
open Cardinal hiding univ
open Ordinal

namespace TopologyByExample.LowerToronto

/-- The countable ordinals. -/
def Space := (ω₁ : Ordinal.{0}).ToType

instance : LinearOrder Space :=
  inferInstanceAs (LinearOrder (ω₁ : Ordinal.{0}).ToType)

instance : WellFoundedLT Space :=
  inferInstanceAs (WellFoundedLT (ω₁ : Ordinal.{0}).ToType)

instance : Uncountable Space := OmegaOne.instUncountable

instance : TopologicalSpace Space where
  IsOpen U := ∀ x ∈ U, (Iic x \ U).Finite
  isOpen_univ := by simp only [mem_univ, sdiff_univ, finite_empty, imp_self, implies_true]
  isOpen_inter U V hu hv x hx := by
    rw [sdiff_inter]
    exact (hu x hx.1).union (hv x hx.2)
  isOpen_sUnion S hs x hx := by
    obtain ⟨U, hu, hx⟩ := mem_sUnion.mp hx
    exact (hs U hu x hx).subset (sdiff_subset_sdiff_right (subset_sUnion_of_mem hu))

instance : T1Space Space := by
  refine ⟨fun x ↦ isOpen_compl_iff.mp fun y _ ↦ (finite_singleton x).subset ?_⟩
  exact fun _ h ↦ not_not.mp h.2

private theorem initial (x : Space) {F : Set Space} (hf : F.Finite) :
    IsOpen (Iic x \ F) := by
  intro y hy
  apply hf.subset
  exact fun z hz ↦ by_contra fun h ↦ hz.2
    ⟨mem_Iic.mpr (le_trans (mem_Iic.mp hz.1) (mem_Iic.mp hy.1)), h⟩

private theorem order_type {Y : Set Space} (e : Space ≃ Y) : Nonempty (Space ≃o Y) := by
  have hle : typeLT Y ≤ typeLT Space := type_set_le _
  have hge : typeLT Space ≤ typeLT Y := by
    have h : typeLT Space = (#Space).ord := by
      rw [show typeLT Space = (ω₁ : Ordinal.{0}) from type_toType _]
      change _ = (#(ω₁ : Ordinal.{0}).ToType).ord
      rw [mk_toType, card_omega, ord_aleph]
    rw [h, mk_congr e]
    exact ord_le_type _
  obtain ⟨f⟩ := type_eq.mp (le_antisymm hge hle)
  exact ⟨⟨f.toEquiv, fun {x y} ↦ by
    rw [← not_lt, ← not_lt]
    exact not_congr (f.map_rel_iff)⟩⟩

/-- Increasing enumeration of any uncountable subset gives a homeomorphism. -/
theorem toronto : TorontoSpace Space := by
  constructor
  rintro Y ⟨b⟩
  obtain ⟨e⟩ := order_type b
  let f : Space → Space := Subtype.val ∘ e
  have hi : Function.Injective f := Subtype.val_injective.comp e.injective
  refine ⟨⟨e.toEquiv, continuous_def.mpr ?_, continuous_def.mpr ?_⟩⟩
  · intro V hv
    obtain ⟨U, hu, rfl⟩ := isOpen_induced_iff.mp hv
    intro x hx
    refine ((hu (f x) hx).preimage hi.injOn).subset ?_
    exact fun y hy ↦ ⟨e.monotone hy.1, hy.2⟩
  intro U hu
  apply isOpen_iff_forall_mem_open.mpr
  intro y hy
  let F := Iic (e.symm y) \ U
  refine ⟨Subtype.val ⁻¹' (Iic y.val \ f '' F), ?_,
    (initial y.val ((hu _ hy).image f)).preimage continuous_subtypeVal, mem_Iic.mpr le_rfl, ?_⟩
  · intro z hz
    by_contra hn
    exact hz.2 ⟨e.symm z, ⟨e.symm.monotone hz.1, hn⟩, by simp [f]⟩
  rintro ⟨x, hx, hx'⟩
  have he : e x = y := Subtype.ext hx'
  exact hx.2 (by simpa only [← he, OrderIso.symm_apply_apply] using (show e.symm y ∈ U from hy))

/-- Inclusion of the finite ordinals. -/
def fin (n : ℕ) : Space :=
  OmegaOne.mk ⟨n, (natCast_lt_omega0 n).trans omega0_lt_omega_one⟩

/-- First infinite ordinal. -/
def limit : Space := OmegaOne.mk ⟨omega0, omega0_lt_omega_one⟩

private theorem fin_lt (n : ℕ) : fin n < limit := by
  apply OmegaOne.toOrd_lt_toOrd.mp
  simp only [fin, OmegaOne.toOrd_mk, limit, natCast_lt_omega0]

private theorem fin_inj : Function.Injective fin := by
  intro n m h
  simpa only [fin, OmegaOne.toOrd_mk, Nat.cast_inj] using congrArg OmegaOne.toOrd h

/-- Each finite ordinal is isolated. -/
theorem clopen_fin (n : ℕ) : IsClopen ({fin n} : Set Space) := by
  refine ⟨isClosed_singleton, ?_⟩
  rintro x (rfl : x = fin n)
  refine (((finite_Iic n).image fin).subset ?_).subset sdiff_subset
  intro y hy
  have h : OmegaOne.toOrd y ≤ n := by
    simpa only [fin, OmegaOne.toOrd_mk] using OmegaOne.toOrd_le_toOrd.mpr (mem_Iic.mp hy)
  obtain ⟨m, hm⟩ := lt_omega0.mp (h.trans_lt (natCast_lt_omega0 n))
  exact ⟨m, Nat.cast_le.mp (hm ▸ h), OmegaOne.toOrd_injective (by simp [fin, hm])⟩

/-- Every infinite ordinal is a limit of the sequence of finite ordinals. -/
theorem tendsto_fin {x : Space} (h : limit ≤ x) : Tendsto fin atTop (𝓝 x) := by
  refine tendsto_def.mpr fun U hu ↦ ?_
  obtain ⟨V, hv, ho, hx⟩ := mem_nhds_iff.mp hu
  obtain ⟨N, hN⟩ := ((ho _ hx).preimage fin_inj.injOn).bddAbove
  refine eventually_atTop.mpr ⟨N + 1, fun n hn ↦ hv ?_⟩
  exact by_contra fun he ↦ Nat.not_le_of_lt hn
    (hN (show n ∈ fin ⁻¹' (Iic x \ V) from ⟨(fin_lt _).le.trans h, he⟩))

/-- The minimum of each nonempty subspace is isolated in that subspace. -/
theorem scattered : ScatteredSpace Space :=
  scatteredSpace_of_isOpen_Iic fun x ↦ by simpa only [sdiff_empty] using initial x finite_empty

open CoherentTotallyDisconnected in
/-- Two compact saturated sets intersect in the infinite discrete set of finite ordinals. -/
theorem not_coherent : ¬ CoherentSpace Space := by
  intro h
  let : NoMaxOrder Space := OmegaOne.instNoMaxOrder
  obtain ⟨x, hx⟩ := exists_gt limit
  have hc := h.isCompact_inter _ _ (tendsto_fin le_rfl).isCompact_insert_range
    (isSaturated_of_t1 _) (tendsto_fin hx.le).isCompact_insert_range (isSaturated_of_t1 _)
  have he : insert limit (range fin) ∩ insert x (range fin) = range fin := by
    ext y
    constructor
    · rintro ⟨rfl | h, rfl | h'⟩
      · exact (hx.ne rfl).elim
      · exact h'
      · exact h
      · exact h
    exact fun hy ↦ ⟨Or.inr hy, Or.inr hy⟩
  rw [he] at hc
  apply infinite_range_of_injective fin_inj
  apply hc.finite
  apply isDiscrete_iff_forall_mem_exists_isOpen.mpr
  rintro _ ⟨n, rfl⟩
  exact ⟨_, (clopen_fin n).2, inter_eq_left.mpr (singleton_subset_iff.mpr (mem_range_self n))⟩

private def parity (i : ℕ) := ⋃₀ range (fun n : ℕ ↦ ({fin (2 * n + i)} : Set Space))

private theorem parity_cozero (i : ℕ) : IsCozero (parity i) :=
  isCozero_sUnion (countable_range _) (forall_mem_range.mpr
    fun _ ↦ clopen_zero (clopen_fin _).compl)

private theorem parity_closure (i : ℕ) : limit ∈ closure (parity i) := by
  have h : Tendsto (fun n : ℕ ↦ 2 * n + i) atTop atTop :=
    tendsto_atTop_mono (fun n ↦ show id n ≤ 2 * n + i by simp only [id_eq]; omega) tendsto_id
  exact mem_closure_of_tendsto ((tendsto_fin le_rfl).comp h) (Eventually.of_forall
    fun n ↦ mem_sUnion.mpr ⟨_, mem_range_self n, rfl⟩)

/-- The even and odd finite ordinals give disjoint cozero sets with intersecting closures. -/
theorem not_f_space : ¬ FSpace Space := by
  intro h
  obtain ⟨f, hf⟩ := cozero_repr (parity_cozero 0)
  obtain ⟨g, hg⟩ := cozero_repr (parity_cozero 1)
  have hd : Disjoint (parity 0) (parity 1) := by
    apply disjoint_left.mpr
    intro z h₀ h₁
    obtain ⟨_, ⟨n, rfl⟩, hz⟩ := mem_sUnion.mp h₀
    obtain ⟨_, ⟨m, rfl⟩, hy⟩ := mem_sUnion.mp h₁
    have he := fin_inj ((mem_singleton_iff.mp hz).symm.trans (mem_singleton_iff.mp hy))
    omega
  have hh := h.out f g (by rwa [hf, hg])
  rw [hf, hg] at hh
  exact disjoint_left.mp hh (parity_closure 0) (parity_closure 1)

end TopologyByExample.LowerToronto

end
end _Consolidated_004

-- Source: TopologyByExample.Spaces.SelectorTopology
section _Consolidated_005

/-!
# A Noetherian space failing the fourth α-property

A maximal almost disjoint family of partial selectors obstructs convergence
of diagonals. Every block has the cofinite topology or a coarser topology.
The whole space outside any nonempty open set lies in finitely many blocks.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace

namespace TopologyByExample.SelectorTopology

/-- The rows of a countable array, with one distinguished point. -/
@[ext]
structure Point where
  /-- The row number. -/
  row : ℕ
  /-- The position in the row. -/
  slot : ℕ

instance : Countable Point := by
  apply Function.Injective.countable (f := fun p : Point ↦ (p.row, p.slot))
  rintro ⟨i, j⟩ ⟨k, l⟩
  simp only [Prod.mk.injEq, Point.mk.injEq, imp_self]

instance : Nontrivial Point := ⟨⟨0, 0⟩, ⟨0, 1⟩, by simp⟩

/-- The simultaneous limit of the positive rows. -/
def hub : Point := ⟨0, 0⟩

/-- Almost disjoint families of partial selectors avoiding the limit. -/
def Good (F : Set (Set Point)) : Prop :=
  (∀ A ∈ F, hub ∉ A ∧ A.InjOn Point.row) ∧ F.Pairwise (fun A B ↦ (A ∩ B).Finite)

/-- Existence of a maximal such family. -/
theorem maximal : ∃ F, Maximal Good F := by
  refine zorn_subset {F | Good F} ?_
  intro c hc hch
  refine ⟨⋃₀ c, ⟨?_, ?_⟩, fun _ h ↦ subset_sUnion_of_mem h⟩
  · rintro A ⟨s, hs, ha⟩
    exact (hc hs).1 A ha
  · rintro A ⟨s, hs, ha⟩ B ⟨t, ht, hb⟩ hne
    rcases hch.total hs ht with h | h
    · exact (hc ht).2 (h ha) hb hne
    · exact (hc hs).2 ha (h hb) hne

/-- Fix a maximal family of partial selectors. -/
def blocks := maximal.choose

private theorem good : Good blocks := maximal.choose_spec.1

private theorem meets {A : Set Point} (ha : hub ∉ A) (hi : A.InjOn Point.row)
    (hin : A.Infinite) : ∃ B ∈ blocks, (A ∩ B).Infinite := by
  by_contra! h
  have hg : Good (insert A blocks) := by
    constructor
    · rintro B (rfl | hb)
      · exact ⟨ha, hi⟩
      exact good.1 B hb
    · rintro B (rfl | hb) C (rfl | hc) hne
      · exact (hne rfl).elim
      · exact h C hc
      · rw [inter_comm]; exact h B hb
      exact good.2 hb hc hne
  have hm : A ∈ blocks := maximal.choose_spec.2 hg (subset_insert _ _) (mem_insert _ _)
  exact hin (by simpa only [Std.le_refl, inf_of_le_left] using h A hm)

/-- Nonempty opens have small complements and relatively cofinite traces where they meet a block. -/
def OpenPred (U : Set Point) : Prop :=
  (U.Nonempty → ∃ F ⊆ blocks, F.Finite ∧ Uᶜ ⊆ ⋃₀ F) ∧
    ∀ B ∈ blocks, (B ∩ U).Nonempty → (B \ U).Finite

instance : TopologicalSpace Point where
  IsOpen := OpenPred
  isOpen_univ := ⟨fun _ ↦ ⟨∅, empty_subset _, finite_empty, by simp⟩, by simp⟩
  isOpen_inter U V hu hv := by
    refine ⟨fun ⟨x, hx, hy⟩ ↦ ?_, fun B hb ⟨x, hx, hy, hz⟩ ↦ ?_⟩
    · obtain ⟨F, hf, hf', hfU⟩ := hu.1 ⟨x, hx⟩
      obtain ⟨G, hg, hg', hgV⟩ := hv.1 ⟨x, hy⟩
      exact ⟨F ∪ G, union_subset hf hg, hf'.union hg', by
        rw [sUnion_union, compl_inter]; exact union_subset_union hfU hgV⟩
    rw [sdiff_inter]
    exact (hu.2 B hb ⟨x, hx, hy⟩).union (hv.2 B hb ⟨x, hx, hz⟩)
  isOpen_sUnion S h := by
    refine ⟨fun ⟨x, U, hu, hx⟩ ↦ ?_, fun B hb ⟨x, hx, U, hu, hU⟩ ↦ ?_⟩
    · obtain ⟨F, hf, hf', hU⟩ := (h U hu).1 ⟨x, hx⟩
      exact ⟨F, hf, hf', (compl_subset_compl.mpr (subset_sUnion_of_mem hu)).trans hU⟩
    exact ((h U hu).2 B hb ⟨x, hx, hU⟩).subset (sdiff_subset_sdiff_right
      (subset_sUnion_of_mem hu))

private theorem outside {B : Set Point} (hb : B ∈ blocks) : Bᶜ ∈ 𝓝 hub := by
  refine IsOpen.mem_nhds (s := Bᶜ) ?_ (good.1 B hb).1
  refine ⟨fun _ ↦ ⟨{B}, singleton_subset_iff.mpr hb, finite_singleton _, by simp⟩,
    fun A ha ⟨x, hx, hy⟩ ↦ ?_⟩
  rw [sdiff_compl]
  exact good.2 ha hb fun h ↦ hy (h ▸ hx)

private theorem compact_aux (s : Set Point)
    (h : ∀ U : Set Point, IsOpen U → (s ∩ U).Nonempty → IsCompact (s \ U)) :
    IsCompact s := by
  classical
  rcases s.eq_empty_or_nonempty with rfl | ⟨x, hx⟩
  · exact isCompact_empty
  refine isCompact_of_finite_subcover fun U ho hc ↦ ?_
  obtain ⟨i, hi⟩ := mem_iUnion.mp (hc hx)
  obtain ⟨J, hj⟩ := (h _ (ho i) ⟨x, hx, hi⟩).elim_finite_subcover U ho
    (sdiff_subset.trans hc)
  refine ⟨insert i J, fun y hy ↦ ?_⟩
  by_cases h : y ∈ U i
  · exact mem_iUnion₂.mpr ⟨i, Finset.mem_insert_self _ _, h⟩
  obtain ⟨j, hj, hU⟩ := mem_iUnion₂.mp (hj ⟨hy, h⟩)
  exact mem_iUnion₂.mpr ⟨j, Finset.mem_insert_of_mem hj, hU⟩

private theorem compact_in_block {B s : Set Point} (hb : B ∈ blocks) (hs : s ⊆ B) :
    IsCompact s := by
  refine compact_aux s fun U hu ⟨x, hx, hy⟩ ↦ ?_
  exact (((show OpenPred U from hu).2 B hb ⟨x, hs hx, hy⟩).subset
    (sdiff_subset_sdiff_left hs)).isCompact

/-- Every subset of the selector space is compact. -/
theorem noetherian : NoetherianSpace Point := by
  apply noetherianSpace_iff_isCompact.mpr
  intro s
  refine compact_aux s fun U hu ⟨x, _, hx⟩ ↦ ?_
  obtain ⟨F, hf, hfin, hsub⟩ := (show OpenPred U from hu).1 ⟨x, hx⟩
  have he : s \ U = ⋃ B ∈ F, (s \ U) ∩ B := by
    rw [← inter_iUnion₂, ← sUnion_eq_biUnion, inter_eq_self_of_subset_left]
    exact fun _ hy ↦ hsub hy.2
  rw [he]
  exact hfin.isCompact_biUnion fun B hb ↦ compact_in_block (hf hb) inter_subset_right

private def line (n : ℕ) : Set Point := {p | p.row = n + 1}

private theorem line_limit (n : ℕ) : Alpha.Converges hub (line n) := by
  intro U hu
  obtain ⟨V, hv, ho, hm⟩ := mem_nhds_iff.mp hu
  obtain ⟨F, hf, hfin, hsub⟩ := (show OpenPred V from ho).1 ⟨_, hm⟩
  have h (B : Set Point) (hb : B ∈ F) : (line n ∩ B).Finite := by
    apply Set.Subsingleton.finite
    intro p hp q hq
    exact (good.1 B (hf hb)).2 hp.2 hq.2
      ((show p.row = n + 1 from hp.1).trans (show q.row = n + 1 from hq.1).symm)
  apply (hfin.biUnion h).subset
  intro p hp
  obtain ⟨B, hb, hm⟩ := hsub (show p ∈ Vᶜ from fun h ↦ hp.2 (hv h))
  exact mem_iUnion₂.mpr ⟨B, hb, hp.1, hm⟩

/-- No converging set can meet infinitely many of the rows. -/
theorem not_four : ¬Alpha.Space .four Point := by
  intro h
  have hi (n : ℕ) : (line n).Infinite := by
    let f (m : ℕ) : Point := ⟨n + 1, m⟩
    exact (infinite_range_of_injective (f := f) (by intro x y h; exact congrArg Point.slot h)).mono
      (range_subset_iff.mpr fun _ ↦ rfl)
  obtain ⟨A, _, _, _, ha, hc⟩ := h.out hub line
    (fun n ↦ ⟨to_countable _, hi n, line_limit n⟩) (by simp only [reduceCtorEq, IsEmpty.forall_iff])
  let I := {n | (line n ∩ A).Nonempty}
  have hI : I.Infinite := hc
  choose f hf using fun n : I ↦ n.property
  have hr (n : I) : (f n).row = n.val + 1 := (hf n).1
  have hinj {i j : I} (he : (f i).row = (f j).row) : i = j :=
    Subtype.ext (Nat.succ.inj ((hr i).symm.trans (he.trans (hr j))))
  have h0 : hub ∉ range f := by
    rintro ⟨n, hn⟩
    have := hr n
    rw [hn] at this
    exact Nat.succ_ne_zero _ this.symm
  have h1 : (range f).InjOn Point.row := by
    rintro _ ⟨i, rfl⟩ _ ⟨j, rfl⟩ he
    exact congrArg f (hinj he)
  let : Infinite I := hI.to_subtype
  obtain ⟨B, hb, hB⟩ := meets h0 h1
    (infinite_range_of_injective (fun _ _ h ↦ hinj (congrArg Point.row h)))
  have hfin := ha _ (outside hb)
  rw [sdiff_compl] at hfin
  exact hB (hfin.subset (inter_subset_inter_left _ (range_subset_iff.mpr fun i ↦ (hf i).2)))

end TopologyByExample.SelectorTopology

end
end _Consolidated_005

-- Source: TopologyByExample.Spaces.StarHomotopy
section _Consolidated_006

/-!
# Homotopy and homology of the uniquely homogeneous extension

The return map preserves continuity on connected first-countable sources,
including paths, cubes and simplices. This supplies left inverses on the
fundamental group, all higher homotopy groups and singular homology.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Function
open scoped unitInterval

namespace TopologyByExample.RigidStarTree

variable {X : Type} [TopologicalSpace X] [Nonempty X] [T1Space X]

/-- The inclusion as a continuous map. -/
def inclusion (X : Type) [TopologicalSpace X] [Nonempty X] : C(X, Extension X) :=
  ⟨includeX X, include_embedding.continuous⟩

private def back {x : X} (p : Path (includeX X x) (includeX X x)) : Path x x where
  toFun := returnX X ∘ p
  continuous_toFun := return_cont _ p.continuous
  source' := by simp only [comp_apply, Path.source, return_include]
  target' := by simp only [comp_apply, Path.target, return_include]

private theorem back_hom {x : X} {p q : Path (includeX X x) (includeX X x)}
    (h : p.Homotopic q) : (back p).Homotopic (back q) := by
  obtain ⟨H⟩ := h
  exact ⟨{
    toContinuousMap := ⟨_, return_cont _ H.continuous⟩
    map_zero_left := fun t ↦ congrArg (returnX X) (H.apply_zero t)
    map_one_left := fun t ↦ congrArg (returnX X) (H.apply_one t)
    prop' := fun s t ht ↦ congrArg (returnX X) (H.prop' s t ht)
  }⟩

private theorem back_trans {x : X} (p q : Path (includeX X x) (includeX X x)) :
    back (p.trans q) = (back p).trans (back q) := by
  ext t
  rw [Path.trans_apply]
  change returnX X (p.trans q t) = _
  rw [Path.trans_apply]
  split_ifs <;> rfl

private def pull (x : X) : FundamentalGroup (Extension X) (includeX X x) →*
    FundamentalGroup X x where
  toFun a := .fromPath (Quotient.map back (fun _ _ h ↦ back_hom h) a.toPath)
  map_one' := by
    apply congrArg CategoryTheory.End.of
    apply Quotient.sound
    exact ⟨(Path.Homotopy.refl (Path.refl x)).cast
      (by ext; exact (return_include x).symm) rfl⟩
  map_mul' := by
    rintro ⟨p⟩ ⟨q⟩
    refine Quotient.inductionOn₂ p q fun u v ↦ ?_
    apply congrArg CategoryTheory.End.of
    apply Quotient.sound
    exact ⟨(Path.Homotopy.refl _).cast (back_trans v u).symm rfl⟩

/-- The injection on fundamental groups admits a homomorphic left inverse. -/
theorem fundamental_split (x : X) :
    ∃ r : FundamentalGroup (Extension X) (includeX X x) →* FundamentalGroup X x,
      LeftInverse r (FundamentalGroup.map (inclusion X) x) := by
  refine ⟨pull x, ?_⟩
  rintro ⟨p⟩
  refine Quotient.inductionOn p fun γ ↦ ?_
  apply congrArg CategoryTheory.End.of
  apply Quotient.sound
  exact ⟨(Path.Homotopy.refl γ).cast (by ext t; exact (return_include (γ t)).symm) rfl⟩

/-- Semilocal simple connectivity is reflected by the extension. -/
theorem semiSimple (h : LocalHomotopy.SemiSimple (Extension X)) :
    LocalHomotopy.SemiSimple X := by
  intro x
  obtain ⟨s, hs, hc⟩ := h (includeX X x)
  have hi := (include_embedding (X := X)).continuous
  refine ⟨_, hi.continuousAt.preimage_mem_nhds hs, fun p hp ↦ ?_⟩
  obtain ⟨H⟩ := back_hom (hc (p.map hi) hp)
  exact ⟨H.cast (by ext t; exact return_include (p t)) (by ext t; exact return_include x)⟩

/-- Higher homotopy groups vanish downstairs if they vanish in the extension. -/
theorem aspherical (h : AsphericalSpace (Extension X)) : AsphericalSpace X := by
  refine ⟨fun x n hn ↦ ?_⟩
  let i := inclusion X
  let mapI : HomotopyGroup.Pi n X x → HomotopyGroup.Pi n (Extension X) (i x) :=
    Quotient.map'
      (fun f ↦ ⟨i.comp f.val, fun t ht ↦ by simp only [ContinuousMap.comp_apply, f.property t ht]⟩)
      (fun f g ⟨H⟩ ↦ ⟨{
        toContinuousMap := i.comp H.toContinuousMap
        map_zero_left := fun t ↦ by simp only [GenLoop.coe_coe, ContinuousMap.toFun_eq_coe,
            ContinuousMap.comp_apply, ContinuousMap.Homotopy.coe_toContinuousMap,
            ContinuousMap.Homotopy.apply_zero]
        map_one_left := fun t ↦ by simp only [GenLoop.coe_coe, ContinuousMap.toFun_eq_coe,
            ContinuousMap.comp_apply, ContinuousMap.Homotopy.coe_toContinuousMap,
            ContinuousMap.Homotopy.apply_one]
        prop' := fun s t ht ↦ congrArg i (H.prop' s t ht)
      }⟩)
  have hi : Injective mapI := by
    intro a b
    refine Quotient.inductionOn₂ a b fun f g he ↦ ?_
    obtain ⟨H⟩ := Quotient.exact he
    apply Quotient.sound
    exact ⟨{
      toContinuousMap := ⟨_, return_cont _ H.continuous⟩
      map_zero_left := fun t ↦ (congrArg (returnX X) (H.apply_zero t)).trans (return_include _)
      map_one_left := fun t ↦ (congrArg (returnX X) (H.apply_one t)).trans (return_include _)
      prop' := fun s t ht ↦ (congrArg (returnX X) (H.prop' s t ht)).trans (return_include _)
    }⟩
  have := h.out (i x) n hn
  exact hi.subsingleton

section Homology

open CategoryTheory AlgebraicTopology Convexity

local instance (n : ℕ) : FirstCountableTopology (StdSimplex ℝ (Fin n)) :=
  (StdSimplex.isEmbedding_toFun_comp_weights ℝ (Fin n)).firstCountableTopology

private def singularReturn :
    TopCat.toSSet.obj (TopCat.of (Extension X)) ⟶ TopCat.toSSet.obj (TopCat.of X) where
  app n := TypeCat.ofHom fun p ↦
    ((TopCat.of X).toSSetObjEquiv n).symm
      ⟨_, return_cont _ (((TopCat.of (Extension X)).toSSetObjEquiv n) p).continuous⟩
  naturality _ _ _ := rfl

private theorem singular_split :
    TopCat.toSSet.map (TopCat.ofHom (inclusion X)) ≫ singularReturn = 𝟙 _ := by
  ext n p
  apply ((TopCat.of X).toSSetObjEquiv n).injective
  ext t
  exact return_include _

/-- The inclusion induces a split injection on singular homology. -/
theorem homology_split (R : Type) [CommRing R] (n : ℕ) :
    ∃ r : SingularHomology R (Extension X) n ⟶ SingularHomology R X n,
      singularHomologyMap R (inclusion X) n ≫ r = 𝟙 _ := by
  let F := (SSet.chainComplexFunctor (ModuleCat.{0} R)).obj (ModuleCat.of R (ULift.{0} R))
  refine ⟨HomologicalComplex.homologyMap (F.map singularReturn) n, ?_⟩
  change HomologicalComplex.homologyMap
    (F.map (TopCat.toSSet.map (TopCat.ofHom (inclusion X)))) n ≫ _ = _
  erw [← HomologicalComplex.homologyMap_comp, ← F.map_comp, singular_split, F.map_id,
    HomologicalComplex.homologyMap_id]
  rfl

private theorem inject_homology (n : ℕ) :
    Injective (singularHomologyMap ℤ (inclusion X) n).hom := by
  obtain ⟨r, hr⟩ := homology_split (X := X) ℤ n
  exact LeftInverse.injective (g := r.hom) fun x ↦ by
    change (singularHomologyMap ℤ (inclusion X) n ≫ r) x = x
    rw [hr]
    rfl

private theorem torsion_free (h : TorsionFreeHomologySpace (Extension X)) :
    TorsionFreeHomologySpace X := by
  refine ⟨fun n x k hk hx ↦ ?_⟩
  apply inject_homology
  rw [map_zero]
  exact h.out n _ k hk (by rw [← map_nsmul, hx, map_zero])

private theorem trivial_first (h : TrivialFirstHomologySpace (Extension X)) :
    TrivialFirstHomologySpace X :=
  have := h.out
  ⟨(inject_homology 1).subsingleton⟩

end Homology

private theorem abelian (h : AbelianFundamentalGroupSpace (Extension X)) :
    AbelianFundamentalGroupSpace X := by
  constructor
  intro x a b
  obtain ⟨_, hi⟩ := fundamental_split x
  apply hi.injective
  rw [map_mul, map_mul, h.out]

private theorem fg (h : FinitelyGeneratedFundamentalGroupSpace (Extension X)) :
    FinitelyGeneratedFundamentalGroupSpace X := by
  refine ⟨fun x ↦ ?_⟩
  obtain ⟨r, hr⟩ := fundamental_split x
  have := h.out (includeX X x)
  exact Group.fg_of_surjective hr.surjective

private theorem tf (h : TorsionFreeFundamentalGroupSpace (Extension X)) :
    TorsionFreeFundamentalGroupSpace X := by
  constructor
  intro x a n hn ha
  obtain ⟨_, hi⟩ := fundamental_split x
  apply hi.injective
  rw [map_one]
  exact h.out _ _ n hn (by rw [← map_pow, ha, map_one])

namespace Example

open CWComplexes

/-- The four summands supplying the desired subspace and homotopy obstructions. -/
abbrev Base := Ultrafilter ℕ ⊕ HawaiianEarring ⊕ IntegerPuncturedPlane.Space ⊕ RealProjectivePlane

private theorem t1 : T1Space Base := by
  have := RealProjectivePlane.t2Space
  unfold Base
  infer_instance

attribute [local instance] t1

/-- A uniquely homogeneous extension of four spaces. -/
abbrev Space := Extension Base

/-- The tree admits a unique homeomorphism between any two specified points. -/
theorem unique : UniquelyHomogeneousSpace Space := homogeneous

/-- The first summand embeds as a subspace. -/
theorem beta : ContainsBetaNat Space :=
  ⟨_, include_embedding.comp IsEmbedding.inl⟩

/-- The Hawaiian earring supplies arbitrarily small essential loops. -/
theorem not_semiSimple : ¬ LocalHomotopy.SemiSimple Space := by
  intro h
  have hs := semiSimple h
  exact HomotopyMore.earring (LocalHomotopy.sum_semiSimple_iff.mp
    (LocalHomotopy.sum_semiSimple_iff.mp hs).2).1

/-- The integer-punctured plane supplies a nonabelian fundamental group. -/
theorem not_abelian : ¬ AbelianFundamentalGroupSpace Space := by
  intro h
  have hs := abelian h
  exact IntegerPuncturedPlane.not_abelian (sum_abelianFundamentalGroup_iff.mp
    (sum_abelianFundamentalGroup_iff.mp (sum_abelianFundamentalGroup_iff.mp hs).2).2).1

/-- A fundamental group surjects onto the infinitely generated one of the punctured plane. -/
theorem not_fg : ¬ FinitelyGeneratedFundamentalGroupSpace Space := by
  intro h
  have hs := fg h
  exact IntegerPuncturedPlane.not_fg (sum_finitelyGeneratedFundamentalGroup_iff.mp
    (sum_finitelyGeneratedFundamentalGroup_iff.mp
      (sum_finitelyGeneratedFundamentalGroup_iff.mp hs).2).2).1

/-- The real projective plane supplies torsion in a fundamental group. -/
theorem not_tf : ¬ TorsionFreeFundamentalGroupSpace Space := by
  intro h
  have hs := tf h
  exact CWManifolds.realProjectivePlane_not_torsionFreeFundamentalGroup
    (sum_torsionFreeFundamentalGroup_iff.mp (sum_torsionFreeFundamentalGroup_iff.mp
      (sum_torsionFreeFundamentalGroup_iff.mp hs).2).2).2

/-- Higher homotopy survives from the projective plane. -/
theorem not_aspherical : ¬ AsphericalSpace Space := by
  intro h
  have hs := aspherical h
  exact CWManifolds.realProjectivePlane_not_aspherical (sum_aspherical_iff.mp
    (sum_aspherical_iff.mp (sum_aspherical_iff.mp hs).2).2).2

/-- Integral homology contains torsion from the real projective plane. -/
theorem not_torsionFreeHomology : ¬ TorsionFreeHomologySpace Space := by
  intro h
  have hs := torsion_free h
  exact CWManifolds.realProjectivePlane_not_torsionFreeHomology (sum_torsionFreeHomology_iff.mp
    (sum_torsionFreeHomology_iff.mp (sum_torsionFreeHomology_iff.mp hs).2).2).2

/-- Nonzero first homology survives from the real projective plane. -/
theorem not_trivialFirstHomology : ¬ TrivialFirstHomologySpace Space := by
  intro h
  have hs := trivial_first h
  exact CWManifolds.realProjectivePlane_not_trivialFirstHomology (sum_trivialFirstHomology_iff.mp
    (sum_trivialFirstHomology_iff.mp (sum_trivialFirstHomology_iff.mp hs).2).2).2

end Example

end TopologyByExample.RigidStarTree

end
end _Consolidated_006

-- Source: TopologyByExample.Spaces.SingularToronto
section _Consolidated_007

/-!
# The topology of complements of small sets at a singular cardinal

A countable cover by closed discrete sets, together with closedness
of countable subsets, prevents transfinite sequences from converging
outside their ranges. On the aleph-omega example this prevents
pseudoradiality even though every full-sized subspace is homeomorphic
to the space.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology
open Cardinal hiding univ

namespace TopologyByExample

/-- In a countable union of closed discrete sets where countable sets are
closed, every subset is radially closed. -/
theorem chainClosed_of_countable_closed_cover {X : Type*} [TopologicalSpace X]
    [CountableSetsClosed X] (D : ℕ → Set X) (hd : ∀ n, ∀ S ⊆ D n, IsClosed S)
    (hc : ⋃ n, D n = univ) (A : Set X) : RadialMore.ChainClosed A := by
  intro S _ _ _ hs x h
  by_contra hx
  have avoid (n : ℕ) : ∃ b : S, ∀ i ≥ b, (i : X) ∉ A ∩ D n :=
    eventually_atTop.1 (h ((hd n _ inter_subset_right).isOpen_compl.mem_nhds
      (fun he ↦ hx he.1)))
  choose b hb using avoid
  let F : Set X := range (fun n ↦ (b n : X))
  have hF : IsClosed F := CountableSetsClosed.out _ (countable_range _)
  have hn : x ∉ F := by
    rintro ⟨n, rfl⟩
    exact hx (hs (b n).property)
  obtain ⟨i, hi⟩ := eventually_atTop.1 (h (hF.isOpen_compl.mem_nhds hn))
  obtain ⟨n, hn'⟩ := mem_iUnion.mp (show (i : X) ∈ ⋃ n, D n from hc.symm ▸ mem_univ _)
  rcases le_total (b n) i with he | he
  · exact hb n i he ⟨hs i.property, hn'⟩
  exact hi (b n) he (mem_range_self n)

namespace SingularToronto

/-- The first limit cardinal after aleph zero. -/
abbrev κ := aleph.{0} Ordinal.omega0

/-- The nth layer has the nth infinite cardinality. -/
abbrev Layer (n : ℕ) := (aleph.{0} n).ord.ToType

/-- Underlying set, partitioned into successively larger layers. -/
def Space := Σ n, Layer n

/-- Include one layer. -/
def inc (n : ℕ) : Layer n → Space := Sigma.mk n

private theorem large : ℵ₀ < κ := aleph0_lt_aleph.mpr Ordinal.omega0_pos

private theorem layer_lt (n : ℕ) : #(Layer n) < κ := by
  rw [Layer, mk_ord_toType]
  exact aleph.strictMono (Ordinal.lt_omega0.mpr ⟨n, rfl⟩)

private theorem cover : ⋃ n, range (inc n) = univ := by
  apply eq_univ_of_forall
  rintro ⟨n, x⟩
  exact mem_iUnion.mpr ⟨n, x, rfl⟩

/-- The union of the layers has cardinality aleph omega. -/
theorem size : #Space = κ := by
  apply le_antisymm
  · have he : #(⋃ n, range (inc n)) ≤ κ := by
      refine (mk_iUnion_le _).trans ?_
      rw [mk_nat]
      exact (mul_le_mul' large.le (ciSup_le' fun n ↦
        (mk_range_le.trans_lt (layer_lt n)).le)).trans_eq (mul_eq_self large.le)
    rwa [cover, mk_univ] at he
  rw [κ, aleph_limit Ordinal.isSuccLimit_omega0]
  apply ciSup_le'
  intro a
  obtain ⟨n, hn⟩ := Ordinal.lt_omega0.1 a.property
  have hi : Function.Injective (inc n) := sigma_mk_injective
  simpa only [Layer, mk_ord_toType, hn] using mk_le_of_injective hi

instance : Uncountable Space := by
  rw [← aleph0_lt_mk_iff, size]
  exact large

instance : TopologicalSpace Space where
  IsOpen U := U.Nonempty → #(Uᶜ : Set Space) < κ
  isOpen_univ := fun _ ↦ by rw [compl_univ]; exact finite_empty.lt_aleph0.trans large
  isOpen_inter U V hu hv h := by
    rw [compl_inter]
    exact (mk_union_le _ _).trans_lt (add_lt_of_lt large.le
      (hu (h.mono inter_subset_left)) (hv (h.mono inter_subset_right)))
  isOpen_sUnion S hs := by
    rintro ⟨x, U, hu, hx⟩
    exact (mk_le_mk_of_subset (compl_subset_compl.mpr
      (subset_sUnion_of_mem hu))).trans_lt (hs U hu ⟨x, hx⟩)

private theorem closed {S : Set Space} (h : #S < κ) : IsClosed S := by
  apply isOpen_compl_iff.mp
  intro _
  rwa [compl_compl]

private theorem small {S : Set Space} (h : IsClosed S) (hne : S ≠ univ) : #S < κ := by
  have ht : #(Sᶜᶜ : Set Space) < κ := h.isOpen_compl (by
    by_contra h'
    exact hne (eq_univ_of_forall fun z ↦ by_contra fun hz ↦ h' ⟨z, hz⟩))
  rwa [compl_compl] at ht

/-- The closed-set criterion passes through any bijection onto a subspace. -/
theorem toronto : TorontoSpace Space := by
  constructor
  rintro s ⟨e⟩
  refine ⟨⟨e, continuous_iff_isClosed.mpr ?_, continuous_iff_isClosed.mpr ?_⟩⟩
  · intro V hv
    obtain ⟨U, hu, rfl⟩ := isClosed_induced_iff.mp hv
    by_cases he : U = univ
    · simp only [Equiv.toFun_as_coe, he, preimage_univ, isClosed_univ]
    exact closed ((mk_preimage_of_injective _ _ e.injective).trans_lt
      ((mk_preimage_of_injective _ _ Subtype.val_injective).trans_lt (small hu he)))
  intro U hu
  by_cases he : U = univ
  · simp only [Equiv.invFun_as_coe, he, preimage_univ, isClosed_univ]
  have hv : #(e.symm ⁻¹' U) < κ :=
    (mk_preimage_of_injective _ _ e.symm.injective).trans_lt (small hu he)
  exact isClosed_induced_iff.mpr ⟨_, closed (mk_image_le.trans_lt hv),
    preimage_image_eq _ Subtype.val_injective⟩

/-- All countable sets are smaller than the whole space. -/
theorem countable_closed : CountableSetsClosed Space :=
  ⟨fun _ h ↦ closed ((le_aleph0_iff_set_countable.mpr h).trans_lt large)⟩

/-- A singleton complement is radially closed but has full cardinality. -/
theorem not_pseudo : ¬ RadialMore.Pseudo Space := by
  intro h
  have := countable_closed
  let x := Classical.arbitrary Space
  have hs : ∀ n, ∀ S ⊆ range (inc n), IsClosed S := fun n _ h' ↦
    closed ((mk_le_mk_of_subset h').trans_lt (mk_range_le.trans_lt (layer_lt n)))
  have hc := h.out {x}ᶜ (chainClosed_of_countable_closed_cover _ hs cover _)
  have ht := small hc (by
    intro he
    have hn : x ∈ ({x}ᶜ : Set Space) := he.symm ▸ mem_univ x
    exact hn rfl)
  have hf : #↥(({x}ᶜ : Set Space) ∪ {x}) < κ :=
    (mk_union_le _ _).trans_lt (add_lt_of_lt large.le ht
      ((finite_singleton x).lt_aleph0.trans large))
  rw [compl_union_self, mk_univ, size] at hf
  exact lt_irrefl _ hf

end SingularToronto

end TopologyByExample

end
end _Consolidated_007

-- Source: TopologyByExample.Spaces.TorontoRows
section _Consolidated_008

/-!
# A Toronto space without the fourth α-property

Proper closed sets meet each row in a finite set. Schröder–Bernstein
gives a bijection onto each full-sized subspace such that each row
maps into at most two rows, in both directions.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology
open Cardinal hiding univ

namespace TopologyByExample.TorontoRows

/-- Countably many rows with increasing infinite cardinalities. -/
def Space := Σ n, SingularToronto.Layer n

/-- Index of a point's row. -/
def row : Space → ℕ := Sigma.fst

/-- The rows together have cardinality aleph omega. -/
theorem size : #Space = SingularToronto.κ := SingularToronto.size

instance : Uncountable Space := by
  rw [← aleph0_lt_mk_iff, size]
  exact aleph0_lt_aleph.mpr Ordinal.omega0_pos

/-- A small set meets every row in a finite set. -/
def Small (S : Set Space) := ∀ n, (S ∩ {x | row x = n}).Finite

instance : TopologicalSpace Space where
  IsOpen U := U.Nonempty → Small Uᶜ
  isOpen_univ := fun _ n ↦ by simp only [compl_univ, empty_subset, inf_of_le_left, finite_empty]
  isOpen_inter U V hu hv h n := by
    rw [compl_inter, union_inter_distrib_right]
    exact (hu (h.mono inter_subset_left) _).union (hv (h.mono inter_subset_right) _)
  isOpen_sUnion S hs := by
    rintro ⟨x, U, hu, hx⟩ n
    exact (hs U hu ⟨x, hx⟩ n).subset (inter_subset_inter_left _
      (compl_subset_compl.mpr (subset_sUnion_of_mem hu)))

private theorem closed {S : Set Space} (h : Small S) : IsClosed S := by
  apply isOpen_compl_iff.mp
  intro _
  rwa [compl_compl]

private theorem small {S : Set Space} (h : IsClosed S) (hne : S ≠ univ) : Small S := by
  have ht : Small Sᶜᶜ := h.isOpen_compl (by
    by_contra h'
    exact hne (eq_univ_of_forall fun z ↦ by_contra fun hz ↦ h' ⟨z, hz⟩))
  rwa [compl_compl] at ht

instance : T1Space Space :=
  ⟨fun x ↦ closed fun _ ↦ (finite_singleton x).subset inter_subset_left⟩

private theorem row_size (n : ℕ) : #{x | row x = n} = aleph n := by
  let inc : SingularToronto.Layer n → Space := Sigma.mk n
  have he : {x | row x = n} = range (inc) := by
    ext ⟨i, x⟩
    change i = n ↔ _
    constructor
    · rintro rfl
      exact ⟨x, rfl⟩
    rintro ⟨y, he⟩
    exact (congrArg row he).symm
  rw [he, mk_range_eq inc (show Function.Injective (inc)
    from sigma_mk_injective), SingularToronto.Layer, mk_ord_toType]

private theorem target {Y : Set Space} (e : Space ≃ Y) (k : ℕ) :
    ∃ j : ℕ, k < j ∧ aleph k < #{y : Y | row y.val = j} := by
  have he : ∃ j : ℕ, aleph k < #{y : Y | row y.val = j} := by
    by_contra! h
    have hu : ⋃ j, {y : Y | row y.val = j} = univ :=
      eq_univ_of_forall fun y ↦ mem_iUnion.mpr ⟨row y.val, rfl⟩
    have hl := aleph0_le_aleph (k : Ordinal)
    have hle : #(⋃ j, {y : Y | row y.val = j}) ≤ aleph k := by
      refine (mk_iUnion_le _).trans ?_
      rw [mk_nat]
      exact (mul_le_mul' hl (ciSup_le' h)).trans_eq (mul_eq_self hl)
    rw [hu, mk_univ, ← mk_congr e, size] at hle
    exact (aleph.strictMono (Ordinal.lt_omega0.mpr ⟨k, rfl⟩)).not_ge hle
  obtain ⟨j, hj⟩ := he
  refine ⟨j, ?_, hj⟩
  have hlt : aleph.{0} k < aleph j := by
    rw [← row_size j]
    exact hj.trans_le (mk_preimage_of_injective _ _ Subtype.val_injective)
  simpa only [gt_iff_lt, Nat.cast_lt] using aleph.strictMono.lt_iff_lt.mp hlt

private theorem matching {Y : Set Space} (e : Space ≃ Y) :
    ∃ (j : ℕ → ℕ) (b : Space ≃ Y), Function.Injective j ∧
      ∀ x, row (b x).val = row x ∨ row (b x).val = j (row x) := by
  choose J hJ using target e
  let a : ℕ → ℕ := fun n ↦ J^[n] 0
  have ha : StrictMono a := by
    refine strictMono_nat_of_lt_succ fun n ↦ ?_
    change a n < J^[n.succ] 0
    rw [Function.iterate_succ_apply']
    exact (hJ (a n)).1
  let j := J ∘ a
  have hij : Function.Injective j := by
    have heq : j = fun n ↦ a n.succ := funext fun n ↦
      (Function.iterate_succ_apply' J n 0).symm
    rw [heq]
    exact fun _ _ he ↦ Nat.succ.inj (ha.injective he)
  have hle (n : ℕ) : #{x | row x = n} ≤ #{y : Y | row y.val = j n} := by
    rw [row_size]
    exact (aleph.monotone (Nat.cast_le.mpr (ha.id_le n))).trans (hJ (a n)).2.le
  let F := fun n ↦ Classical.choice ((Cardinal.le_def _ _).mp (hle n))
  let f : Space → Y := fun x ↦ (F (row x) ⟨x, rfl⟩).val
  have hf (x : Space) : row (f x).val = j (row x) := (F (row x) ⟨x, rfl⟩).property
  have hi : Function.Injective f := by
    rintro ⟨k, x⟩ ⟨l, y⟩ h
    have he : k = l := hij ((hf _).symm.trans
      ((congrArg (fun y : Y ↦ row y.val) h).trans (hf _)))
    subst l
    exact congrArg Subtype.val ((F k).injective (Subtype.ext h))
  obtain ⟨b, hb, hr⟩ := Function.Embedding.schroeder_bernstein_of_rel hi
    (Subtype.val_injective (p := fun y ↦ y ∈ Y))
    (fun x y ↦ row y.val = row x ∨ row y.val = j (row x))
    (fun x ↦ Or.inr (hf x)) (fun _ ↦ Or.inl rfl)
  exact ⟨j, Equiv.ofBijective b hb, hij, hr⟩

/-- Each full-sized subset is a homeomorphic copy of the whole space. -/
theorem toronto : TorontoSpace Space := by
  constructor
  rintro Y ⟨b⟩
  obtain ⟨j, e, hj, he⟩ := matching b
  let g : Space → Space := Subtype.val ∘ e
  have hg : Function.Injective g := Subtype.val_injective.comp e.injective
  refine ⟨⟨e, continuous_iff_isClosed.mpr ?_, continuous_iff_isClosed.mpr ?_⟩⟩
  · intro V hv
    obtain ⟨U, hu, rfl⟩ := isClosed_induced_iff.mp hv
    by_cases hu' : U = univ
    · simp only [Equiv.toFun_as_coe, hu', preimage_univ, isClosed_univ]
    have h := small hu hu'
    apply closed
    intro n
    refine ((h n).union (h (j n)) |>.preimage hg.injOn).subset ?_
    rintro x ⟨hx, rfl⟩
    exact (he x).elim (fun h ↦ Or.inl ⟨hx, h⟩) (fun h ↦ Or.inr ⟨hx, h⟩)
  intro U hu
  by_cases hu' : U = univ
  · simp only [Equiv.invFun_as_coe, hu', preimage_univ, isClosed_univ]
  have h := small hu hu'
  refine isClosed_induced_iff.mpr ⟨Subtype.val '' (e.symm ⁻¹' U), closed ?_,
    preimage_image_eq _ Subtype.val_injective⟩
  intro n
  let m := Function.invFun j n
  refine (((h n).union (h m)).image g).subset ?_
  rintro _ ⟨⟨y, hy, rfl⟩, hn⟩
  obtain ⟨x, rfl⟩ := e.surjective y
  have hx : x ∈ U := by simpa only [mem_preimage, Equiv.symm_apply_apply] using hy
  refine ⟨x, ?_, rfl⟩
  rcases he x with heq | heq
  · exact Or.inl ⟨hx, heq.symm.trans hn⟩
  have hn' := heq.symm.trans (show row (e x).val = n from hn)
  refine Or.inr ⟨hx, ?_⟩
  change row x = Function.invFun j n
  rw [← hn', Function.leftInverse_invFun hj _]

/-- A set converges to a point exactly when it meets only finitely many rows. -/
theorem converges_iff (x : Space) (A : Set Space) :
    Alpha.Converges x A ↔ (row '' A).Finite := by
  constructor
  · intro h
    have hh (i : row '' A) : ∃ y ∈ A, row y = i.val := i.property
    choose f hf hr using hh
    have hi : Function.Injective f := fun i j he ↦ Subtype.ext
      ((hr i).symm.trans ((congrArg row he).trans (hr j)))
    have hs : Small (range f) := by
      intro n
      apply Set.Subsingleton.finite
      rintro _ ⟨⟨i, rfl⟩, hi⟩ _ ⟨⟨j, rfl⟩, hj⟩
      exact congrArg f (Subtype.ext ((hr i).symm.trans
        ((show row (f i) = n from hi).trans ((show row (f j) = n from hj).symm.trans (hr j)))))
    have hc : IsClosed (range f \ {x}) :=
      closed fun n ↦ (hs n).subset (inter_subset_inter_left _ sdiff_subset)
    have ht := h _ (hc.isOpen_compl.mem_nhds (by simp))
    refine finite_coe_iff.mp ((finite_range_iff hi).mp (.of_sdiff ?_ (finite_singleton x)))
    exact ht.subset fun y hy ↦ ⟨range_subset_iff.mpr hf hy.1, not_not.mpr hy⟩
  intro h U hu
  obtain ⟨V, hvu, ho, hx⟩ := mem_nhds_iff.mp hu
  have hs : Small Vᶜ := ho ⟨x, hx⟩
  refine (h.biUnion (fun i _ ↦ hs i)).subset ?_
  rintro y ⟨hy, hn⟩
  exact mem_iUnion₂.mpr ⟨row y, ⟨y, hy, rfl⟩, fun h ↦ hn (hvu h), rfl⟩

/-- Take one countably infinite set in each row. -/
theorem not_alpha_four : ¬Alpha.Space .four Space := by
  intro h
  let x : Space := Classical.arbitrary _
  have hinf (n : ℕ) : {y | row y = n}.Infinite := by
    rw [← infinite_coe_iff, ← aleph0_le_mk_iff, row_size]
    exact aleph0_le_aleph _
  choose s hs hc hi using fun n ↦ (hinf n).exists_subset_countable_infinite
  have ht (n : ℕ) : Alpha.Converges x (s n) := by
    rw [converges_iff]
    apply (finite_singleton n).subset
    rintro _ ⟨y, hy, rfl⟩
    exact hs n hy
  obtain ⟨A, _, _, _, hA, hh⟩ := h.out x s (fun n ↦ ⟨hc n, hi n, ht n⟩) (by simp)
  apply hh
  refine ((converges_iff x A).mp hA).subset ?_
  rintro n ⟨y, hy, hy'⟩
  exact ⟨y, hy', hs n hy⟩

end TopologyByExample.TorontoRows

end
end _Consolidated_008
