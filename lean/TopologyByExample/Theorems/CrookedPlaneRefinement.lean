/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.TinyBundle002
import Mathlib.Tactic.TypeStar

/-!
# `TopologyByExample.Theorems.CrookedPlaneRefinement`

Sparse DAG bundle of 3 module(s) preserving tree sparsity for parallel builds.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TopologyByExample.Theorems.RectangleChains
section _Consolidated_001

/-!
# Straight rectangular chains

Links centered at equally spaced points have horizontal radius three quarters
of their spacing. Consecutive links overlap, while all other distinct links
are disjoint. The half-spacing covering margin will permit closure refinements.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
noncomputable section

open Set

namespace TopologyByExample.PseudoArcChains

/-- The rectangular link at the `i`th lattice position. -/
def rectangleLink (δ η : ℝ) (i : ℕ) : Set (ℝ × ℝ) :=
  Ioo (δ * i - 3 * δ / 4) (δ * i + 3 * δ / 4) ×ˢ Ioo (-η) η

/-- Each straight link is open. -/
theorem isOpen_rectangleLink (δ η : ℝ) (i : ℕ) : IsOpen (rectangleLink δ η i) :=
  isOpen_Ioo.prod isOpen_Ioo

/-- Closing a rectangular link changes its four strict bounds to weak bounds. -/
theorem closure_rectangleLink {δ η : ℝ} (hδ : 0 < δ) (hη : 0 < η) (i : ℕ) :
    closure (rectangleLink δ η i) =
      Icc (δ * i - 3 * δ / 4) (δ * i + 3 * δ / 4) ×ˢ Icc (-η) η := by
  rw [rectangleLink, closure_prod_eq, closure_Ioo (by linarith), closure_Ioo (by linarith)]

/-- Rectangular links intersect exactly when their indices are equal or adjacent. -/
theorem rectangleLink_inter_nonempty {δ η : ℝ} (hδ : 0 < δ) (hη : 0 < η) (i j : ℕ) :
    (rectangleLink δ η i ∩ rectangleLink δ η j).Nonempty ↔
      i ≤ j + 1 ∧ j ≤ i + 1 := by
  constructor
  · rintro ⟨⟨x, y⟩, ⟨hxi, hyi⟩, ⟨hxj, hyj⟩⟩
    constructor
    · by_contra! h
      have hij : (j : ℝ) + 2 ≤ i := by exact_mod_cast h
      have hmul := mul_le_mul_of_nonneg_left hij hδ.le
      dsimp only at hxi hxj
      nlinarith [hxi.1, hxj.2]
    · by_contra! h
      have hji : (i : ℝ) + 2 ≤ j := by exact_mod_cast h
      have hmul := mul_le_mul_of_nonneg_left hji hδ.le
      dsimp only at hxi hxj
      nlinarith [hxj.1, hxi.2]
  · rintro ⟨hij, hji⟩
    have hij' : (i : ℝ) ≤ j + 1 := by exact_mod_cast hij
    have hji' : (j : ℝ) ≤ i + 1 := by exact_mod_cast hji
    have hm₁ := mul_le_mul_of_nonneg_left hij' hδ.le
    have hm₂ := mul_le_mul_of_nonneg_left hji' hδ.le
    refine ⟨(δ * (i + j) / 2, 0), ?_, ?_⟩ <;>
      constructor <;> constructor <;> dsimp <;> nlinarith

/-- The straight chain with `n + 1` links at spacing `δ` and vertical radius `η`. -/
def rectangleChain (n : ℕ) (δ η : ℝ) (hδ : 0 < δ) (hη : 0 < η) : OpenChain (ℝ × ℝ) where
  length := n + 1
  length_pos := Nat.succ_pos n
  link i := rectangleLink δ η i.val
  isOpen_link i := isOpen_rectangleLink δ η i.val
  inter_nonempty i j := rectangleLink_inter_nonempty hδ hη i.val j.val

/-- A link contains its center. -/
theorem center_mem_rectangleLink {δ η : ℝ} (hδ : 0 < δ) (hη : 0 < η) (i : ℕ) :
    (δ * i, 0) ∈ rectangleLink δ η i := by
  constructor <;> constructor <;> dsimp <;> linarith

/-- A straight chain retains its left endpoint. -/
theorem zero_mem_rectangleChain (n : ℕ) {δ η : ℝ} (hδ : 0 < δ) (hη : 0 < η) :
    (0, 0) ∈ (rectangleChain n δ η hδ hη).support := by
  apply mem_iUnion.mpr
  exact ⟨⟨0, Nat.succ_pos n⟩, by simpa [rectangleChain] using center_mem_rectangleLink hδ hη 0⟩

/-- A straight chain retains its right endpoint. -/
theorem end_mem_rectangleChain (n : ℕ) {δ η : ℝ} (hδ : 0 < δ) (hη : 0 < η) :
    (δ * n, 0) ∈ (rectangleChain n δ η hδ hη).support :=
  mem_iUnion.mpr ⟨⟨n, Nat.lt_succ_self n⟩, center_mem_rectangleLink hδ hη n⟩

/-- A point between the endpoint centers is within half a spacing of a center. -/
theorem exists_nearby_rectangle_center (n : ℕ) {δ x : ℝ} (hδ : 0 < δ)
    (hx : x ∈ Icc (0 : ℝ) (δ * n)) :
    ∃ i : Fin (n + 1), |x - δ * i.val| ≤ δ / 2 := by
  let t := x / δ + 1 / 2
  have ht : 0 ≤ t := by
    have hx₀ := hx.1
    dsimp only [t]
    positivity
  have hupper : t < n + 1 := by
    have h : x / δ ≤ n := (div_le_iff₀ hδ).mpr (by nlinarith [hx.2])
    dsimp only [t]
    nlinarith
  have hi : ⌊t⌋₊ < n + 1 := (Nat.floor_lt ht).mpr (by exact_mod_cast hupper)
  refine ⟨⟨⌊t⌋₊, hi⟩, ?_⟩
  have h₁ := Nat.floor_le ht
  have h₂ := Nat.lt_floor_add_one t
  have hmul₁ := mul_le_mul_of_nonneg_left h₁ hδ.le
  have hmul₂ := mul_lt_mul_of_pos_left h₂ hδ
  have he : δ * t = x + δ / 2 := by dsimp only [t]; field_simp
  apply abs_le.mpr
  constructor <;> dsimp <;> nlinarith

/-- Straight chains cover the rectangle between their first and last centers. -/
theorem rectangle_subset_support (n : ℕ) {δ η : ℝ} (hδ : 0 < δ) (hη : 0 < η) :
    Icc (0 : ℝ) (δ * n) ×ˢ Ioo (-η) η ⊆ (rectangleChain n δ η hδ hη).support := by
  rintro ⟨x, y⟩ ⟨hx, hy⟩
  obtain ⟨i, hi⟩ := exists_nearby_rectangle_center n hδ hx
  refine mem_iUnion.mpr ⟨i, ?_⟩
  have hi' := abs_le.mp hi
  exact ⟨⟨by dsimp only; linarith [hi'.1], by dsimp only; linarith [hi'.2]⟩, hy⟩

/-- Straight rectangular chains have a finite explicit mesh bound. -/
theorem rectangleChain_hasMesh (n : ℕ) {δ η : ℝ} (hδ : 0 < δ) (hη : 0 < η) :
    (rectangleChain n δ η hδ hη).HasMesh (2 * δ + 2 * η) := by
  rintro i x ⟨hx₁, hx₂⟩ y ⟨hy₁, hy₂⟩
  rw [Prod.dist_eq, Real.dist_eq, Real.dist_eq]
  apply max_lt
  · apply abs_lt.mpr
    constructor <;> linarith [hx₁.1, hx₁.2, hy₁.1, hy₁.2]
  · apply abs_lt.mpr
    constructor <;> linarith [hx₂.1, hx₂.2, hy₂.1, hy₂.2]

end TopologyByExample.PseudoArcChains

end
end
end _Consolidated_001

-- Source: TopologyByExample.Theorems.MetricCrookedChains
section _Consolidated_002

/-!
# Metric crookedness and hereditary indecomposability

Metric crookedness asks for ordered return links uniformly close to the two
endpoint links. Arbitrarily small such covers force intersecting subcontinua
to be nested. This is a sufficient metric formulation; it is not a definition
of crookedness relative to a specified coarser chain.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set

namespace TopologyByExample.PseudoArcChains

variable {X : Type*} [TopologicalSpace X]

/-- A connected subset meeting two links meets every link between them, including endpoints. -/
theorem OpenChain.inter_nonempty_of_between (C : OpenChain X) {A : Set X}
    (hA : IsPreconnected A) (hAC : A ⊆ C.support) {i j k : Fin C.length}
    (hik : i ≤ k) (hkj : k ≤ j) (hi : (A ∩ C.link i).Nonempty)
    (hj : (A ∩ C.link j).Nonempty) : (A ∩ C.link k).Nonempty := by
  classical
  by_cases hki : k = i
  · simpa only [hki] using hi
  by_cases hkj' : k = j
  · simpa only [hkj'] using hj
  have hik' : i < k := lt_of_le_of_ne hik (Ne.symm hki)
  have hkj'' : k < j := lt_of_le_of_ne hkj hkj'
  by_contra hn
  let L := ⋃ a : Fin C.length, ⋃ (_ : a < k), C.link a
  let R := ⋃ a : Fin C.length, ⋃ (_ : k < a), C.link a
  have hL : IsOpen L := isOpen_iUnion fun a ↦ isOpen_iUnion fun _ ↦ C.isOpen_link a
  have hR : IsOpen R := isOpen_iUnion fun a ↦ isOpen_iUnion fun _ ↦ C.isOpen_link a
  have hdis : Disjoint L R := by
    apply disjoint_left.mpr
    intro x hxL hxR
    obtain ⟨a, hak, hxa⟩ := mem_iUnion₂.mp hxL
    obtain ⟨b, hkb, hxb⟩ := mem_iUnion₂.mp hxR
    have hab := (C.inter_nonempty a b).mp ⟨x, hxa, hxb⟩
    have ha : a.val < k.val := hak
    have hb : k.val < b.val := hkb
    omega
  have hcover : A ⊆ L ∪ R := by
    intro x hx
    obtain ⟨a, hxa⟩ := mem_iUnion.mp (hAC hx)
    rcases lt_trichotomy a k with hak | rfl | hka
    · exact Or.inl (mem_iUnion₂.mpr ⟨a, hak, hxa⟩)
    · exact (hn ⟨x, hx, hxa⟩).elim
    · exact Or.inr (mem_iUnion₂.mpr ⟨a, hka, hxa⟩)
  obtain ⟨x, hxA, hxi⟩ := hi
  obtain ⟨y, hyA, hyj⟩ := hj
  obtain ⟨z, _, hzL, hzR⟩ := hA L R hL hR hcover
    ⟨x, hxA, mem_iUnion₂.mpr ⟨i, hik', hxi⟩⟩
    ⟨y, hyA, mem_iUnion₂.mpr ⟨j, hkj'', hyj⟩⟩
  exact hdis.notMem_of_mem_left hzL hzR

variable {Y : Type*} [MetricSpace Y]

/-- Every ordered passage has two return links close to its endpoint links in reversed order. -/
def OpenChain.MetricCrooked (C : OpenChain Y) (ε : ℝ) : Prop :=
  ∀ i j : Fin C.length, i ≤ j → ∃ k l : Fin C.length,
    i ≤ k ∧ k ≤ l ∧ l ≤ j ∧
      (∀ x ∈ C.link k, ∀ y ∈ C.link j, dist x y < ε) ∧
      (∀ x ∈ C.link l, ∀ y ∈ C.link i, dist x y < ε)

/-- Metric crookedness also bounds the mesh, by taking the two endpoint links equal. -/
theorem OpenChain.MetricCrooked.hasMesh {C : OpenChain Y} {ε : ℝ}
    (h : C.MetricCrooked ε) : C.HasMesh ε := by
  intro i
  obtain ⟨k, l, hik, hkl, hli, hk, _⟩ := h i i le_rfl
  have hki : k = i := le_antisymm (hkl.trans hli) hik
  simpa only [hki] using hk

/-- Increasing the error bound preserves metric crookedness. -/
theorem OpenChain.MetricCrooked.mono {C : OpenChain Y} {ε δ : ℝ}
    (h : C.MetricCrooked ε) (hεδ : ε ≤ δ) : C.MetricCrooked δ := by
  intro i j hij
  obtain ⟨k, l, hik, hkl, hlj, hk, hl⟩ := h i j hij
  exact ⟨k, l, hik, hkl, hlj, fun x hx y hy ↦ (hk x hx y hy).trans_le hεδ,
    fun x hx y hy ↦ (hl x hx y hy).trans_le hεδ⟩

/-- A Lipschitz change of coordinates rescales the metric crookedness bound. -/
theorem OpenChain.MetricCrooked.map {Z : Type*} [MetricSpace Z] {C : OpenChain Y} {ε : ℝ}
    (h : C.MetricCrooked ε) (g : Y ≃ₜ Z) {K : NNReal} (hK : 0 < K)
    (hlip : LipschitzWith K g) : (C.map g).MetricCrooked (K * ε) := by
  intro i j hij
  obtain ⟨k, l, hik, hkl, hlj, hk, hl⟩ := h i j hij
  refine ⟨k, l, hik, hkl, hlj, ?_, ?_⟩
  · rintro _ ⟨x, hx, rfl⟩ _ ⟨y, hy, rfl⟩
    exact (hlip.dist_le_mul x y).trans_lt
      (mul_lt_mul_of_pos_left (hk x hx y hy) (by exact_mod_cast hK))
  · rintro _ ⟨x, hx, rfl⟩ _ ⟨y, hy, rfl⟩
    exact (hlip.dist_le_mul x y).trans_lt
      (mul_lt_mul_of_pos_left (hl x hx y hy) (by exact_mod_cast hK))

/-- Intersecting connected sets crossing a crooked chain approach one another's endpoint. -/
theorem OpenChain.MetricCrooked.near_endpoint {C : OpenChain Y} {ε : ℝ}
    (h : C.MetricCrooked ε) {A B : Set Y}
    (hA : IsPreconnected A) (hB : IsPreconnected B)
    (hAC : A ⊆ C.support) (hBC : B ⊆ C.support) (hAB : (A ∩ B).Nonempty)
    {i j : Fin C.length} (hij : i ≤ j)
    {x y : Y} (hxA : x ∈ A) (hxi : x ∈ C.link i) (hyB : y ∈ B) (hyj : y ∈ C.link j) :
    (∃ a ∈ A, dist a y < ε) ∨ ∃ b ∈ B, dist b x < ε := by
  obtain ⟨k, l, hik, hkl, hlj, hk, hl⟩ := h i j hij
  obtain ⟨z, hzA, hzB⟩ := hAB
  obtain ⟨r, hzr⟩ := mem_iUnion.mp (hAC hzA)
  by_cases hkr : k ≤ r
  · obtain ⟨a, haA, hak⟩ := C.inter_nonempty_of_between hA hAC hik hkr
      ⟨x, hxA, hxi⟩ ⟨z, hzA, hzr⟩
    exact Or.inl ⟨a, haA, hk a hak y hyj⟩
  · have hrl : r ≤ l := (le_of_not_ge hkr).trans hkl
    obtain ⟨b, hbB, hbl⟩ := C.inter_nonempty_of_between hB hBC hrl hlj
      ⟨z, hzB, hzr⟩ ⟨y, hyB, hyj⟩
    exact Or.inr ⟨b, hbB, hl b hbl x hxi⟩

/-- Arbitrarily crooked chain covers force any two intersecting subcontinua to be nested. -/
theorem nested_subcontinua_of_metricCrooked {K : Set Y} (C : ℕ → OpenChain Y)
    (hcover : ∀ n, K ⊆ (C n).support)
    (hcrooked : ∀ ε > 0, ∃ n, (C n).MetricCrooked ε)
    {A B : Set Y} (hAcompact : IsCompact A) (hA : IsPreconnected A)
    (hBcompact : IsCompact B) (hB : IsPreconnected B)
    (hAK : A ⊆ K) (hBK : B ⊆ K) (hAB : (A ∩ B).Nonempty) : A ⊆ B ∨ B ⊆ A := by
  classical
  by_contra! hn
  obtain ⟨x, hxA, hxB⟩ := Set.not_subset.mp hn.1
  obtain ⟨y, hyB, hyA⟩ := Set.not_subset.mp hn.2
  obtain ⟨r, hr, hrball⟩ := Metric.isOpen_iff.mp hBcompact.isClosed.isOpen_compl x hxB
  obtain ⟨s, hs, hsball⟩ := Metric.isOpen_iff.mp hAcompact.isClosed.isOpen_compl y hyA
  obtain ⟨n, hCn⟩ := hcrooked (min r s) (lt_min hr hs)
  have hAC : A ⊆ (C n).support := hAK.trans (hcover n)
  have hBC : B ⊆ (C n).support := hBK.trans (hcover n)
  obtain ⟨i, hxi⟩ := mem_iUnion.mp (hAC hxA)
  obtain ⟨j, hyj⟩ := mem_iUnion.mp (hBC hyB)
  have hnear : (∃ a ∈ A, dist a y < min r s) ∨ ∃ b ∈ B, dist b x < min r s := by
    rcases le_total i j with hij | hji
    · exact hCn.near_endpoint hA hB hAC hBC hAB hij hxA hxi hyB hyj
    · exact (hCn.near_endpoint hB hA hBC hAC (by simpa only [inter_comm] using hAB)
        hji hyB hyj hxA hxi).symm
  rcases hnear with ⟨a, haA, ha⟩ | ⟨b, hbB, hb⟩
  · exact hsball (ha.trans_le (min_le_right r s)) haA
  · exact hrball (hb.trans_le (min_le_left r s)) hbB

/-- Every subcontinuum of an arbitrarily crooked chain-covered set is indecomposable. -/
theorem indecomposable_subcontinuum_of_metricCrooked {K : Set Y} (C : ℕ → OpenChain Y)
    (hcover : ∀ n, K ⊆ (C n).support)
    (hcrooked : ∀ ε > 0, ∃ n, (C n).MetricCrooked ε)
    {S A B : Set Y} (hS : IsPreconnected S) (hSK : S ⊆ K)
    (hAcompact : IsCompact A) (hA : IsPreconnected A)
    (hBcompact : IsCompact B) (hB : IsPreconnected B) (hunion : S = A ∪ B) :
    S = A ∨ S = B := by
  have hAS : A ⊆ S := hunion ▸ subset_union_left
  have hBS : B ⊆ S := hunion ▸ subset_union_right
  rcases (A ∩ B).eq_empty_or_nonempty with hempty | hnonempty
  · have hdis : Disjoint A B := disjoint_iff_inter_eq_empty.mpr hempty
    have hsplit := (isPreconnected_iff_subset_of_disjoint_closed.mp hS)
      A B hAcompact.isClosed hBcompact.isClosed (by rw [hunion])
      (by simp only [hempty, empty_subset, inf_of_le_right])
    exact hsplit.imp (fun h ↦ h.antisymm hAS) (fun h ↦ h.antisymm hBS)
  · rcases nested_subcontinua_of_metricCrooked C hcover hcrooked
      hAcompact hA hBcompact hB (hAS.trans hSK) (hBS.trans hSK) hnonempty with h | h
    · exact Or.inr (hunion.trans (union_eq_right.mpr h))
    · exact Or.inl (hunion.trans (union_eq_left.mpr h))

end TopologyByExample.PseudoArcChains

end
end _Consolidated_002

-- Source: TopologyByExample.Theorems.CrookedPlaneRefinement
section _Consolidated_003

/-!
# Quantitative crooked plane chains

A finite crooked walk is drawn by a thin plane chart. The estimates separate
the horizontal integer-level error from the vertical chart thickness, allowing
both closure refinement and arbitrarily small metric crookedness.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
noncomputable section

open Set NNReal

namespace TopologyByExample.PseudoArcChains

/-- Draw a crooked integer walk as an open chain in a thin plane strip. -/
def CrookedWalk.planeChain {n : ℕ} (w : CrookedWalk n) (hn : 0 < n)
    (ε η : ℝ) (hε : 0 < ε) (hη : 0 < η) : OpenChain (ℝ × ℝ) :=
  (rectangleChain w.length (1 / (w.length : ℝ)) η
    (by have := w.length_pos hn; positivity) hη).map
    (traversalChart w.normalized w.continuous_normalized ε hε.ne')

/-- Every closed link lies in a small rectangle about its normalized integer height. -/
theorem CrookedWalk.planeChain_closure_bounds {n : ℕ} (w : CrookedWalk n) (hn : 0 < n)
    {ε η : ℝ} (hε : 0 < ε) (hη : 0 < η)
    (i : Fin (w.length + 1)) {z : ℝ × ℝ}
    (hz : z ∈ closure ((w.planeChain hn ε η hε hη).link i)) :
    |z.1 - (w.value i.val : ℝ) / n| ≤ 1 / (n : ℝ) + η ∧
      |z.2| ≤ ε * (2 + η) := by
  have hL : (0 : ℝ) < w.length := by exact_mod_cast w.length_pos hn
  have hL₁ : (1 : ℝ) ≤ w.length := by exact_mod_cast w.length_pos hn
  have hn' : (0 : ℝ) < n := by exact_mod_cast hn
  let δ := 1 / (w.length : ℝ)
  have hδ : 0 < δ := by dsimp only [δ]; positivity
  have hδL : δ * w.length = 1 := by dsimp only [δ]; field_simp
  have hLδ : (w.length : ℝ) * δ = 1 := by nlinarith
  have hδ₁ : δ ≤ 1 := by dsimp only [δ]; exact (div_le_one hL).mpr hL₁
  have hi : i.val ≤ w.length := by omega
  have hi' : (i.val : ℝ) ≤ w.length := by exact_mod_cast hi
  change z ∈ closure ((traversalChart w.normalized w.continuous_normalized ε hε.ne') ''
    rectangleLink δ η i.val) at hz
  rw [← Homeomorph.image_closure, closure_rectangleLink hδ hη] at hz
  obtain ⟨⟨t, s⟩, ⟨ht, hs⟩, rfl⟩ := hz
  have hcenter : 0 ≤ δ * i.val ∧ δ * i.val ≤ 1 :=
    ⟨by positivity, (mul_le_mul_of_nonneg_left hi' hδ.le).trans_eq hδL⟩
  have ht₁ := mul_le_mul_of_nonneg_left ht.1 hL.le
  have ht₂ := mul_le_mul_of_nonneg_left ht.2 hL.le
  have hLi : (w.length : ℝ) * (δ * i.val) = i.val := by
    rw [← mul_assoc, hLδ, one_mul]
  have hparameter : |(w.length : ℝ) * t - i.val| ≤ 1 := by
    apply abs_le.mpr
    constructor <;> dsimp at ht₁ ht₂ ⊢ <;> nlinarith
  have hhorizontal := (w.normalized_vertex_bound hn i.val hi t).trans
    (div_le_div_of_nonneg_right hparameter hn'.le)
  have hhorizontal' := abs_le.mp hhorizontal
  have hp := w.normalized_mem hn t
  have htbound : -1 ≤ t ∧ t ≤ 2 := by
    dsimp only at ht
    constructor <;> nlinarith [ht.1, ht.2, hcenter.1, hcenter.2]
  dsimp only [traversalChart]
  constructor
  · apply abs_le.mpr
    constructor <;> dsimp at hs ⊢ <;> linarith [hhorizontal'.1, hhorizontal'.2, hs.1, hs.2]
  · change |ε * (t - w.normalized t - s)| ≤ ε * (2 + η)
    rw [abs_mul, abs_of_pos hε]
    apply mul_le_mul_of_nonneg_left _ hε.le
    apply abs_le.mpr
    constructor <;> dsimp at hs ⊢ <;> linarith [htbound.1, htbound.2, hp.1, hp.2, hs.1, hs.2]

/-- Links at nearly equal integer levels are uniformly close in the plane. -/
theorem CrookedWalk.planeChain_dist_bound {n : ℕ} (w : CrookedWalk n) (hn : 0 < n)
    {ε η : ℝ} (hε : 0 < ε) (hη : 0 < η) (i j : Fin (w.length + 1))
    (hij : |w.value i.val - w.value j.val| ≤ 2) {x y : ℝ × ℝ}
    (hx : x ∈ (w.planeChain hn ε η hε hη).link i)
    (hy : y ∈ (w.planeChain hn ε η hε hη).link j) :
    dist x y ≤ max (4 / (n : ℝ) + 2 * η) (2 * ε * (2 + η)) := by
  have hn' : (0 : ℝ) < n := by exact_mod_cast hn
  have hxi := w.planeChain_closure_bounds hn hε hη i (subset_closure hx)
  have hyj := w.planeChain_closure_bounds hn hε hη j (subset_closure hy)
  have hlevels : |(w.value i.val : ℝ) / n - (w.value j.val : ℝ) / n| ≤ 2 / (n : ℝ) := by
    rw [div_sub_div_same, abs_div, abs_of_pos hn']
    apply div_le_div_of_nonneg_right _ hn'.le
    exact_mod_cast hij
  have hx₁ := abs_le.mp hxi.1
  have hy₁ := abs_le.mp hyj.1
  have hlev := abs_le.mp hlevels
  have hx₂ := abs_le.mp hxi.2
  have hy₂ := abs_le.mp hyj.2
  rw [Prod.dist_eq, Real.dist_eq, Real.dist_eq]
  apply max_le_max
  · apply abs_le.mpr
    simp only [div_eq_mul_inv, one_mul] at hx₁ hy₁ hlev ⊢
    constructor <;> linarith [hx₁.1, hx₁.2, hy₁.1, hy₁.2, hlev.1, hlev.2]
  · apply abs_le.mpr
    constructor <;> nlinarith [hx₂.1, hx₂.2, hy₂.1, hy₂.2]

/-- A sufficiently fine and thin drawn walk is metrically crooked. -/
theorem CrookedWalk.metricCrooked_planeChain {n : ℕ} (w : CrookedWalk n) (hn : 0 < n)
    {ε η ρ : ℝ} (hε : 0 < ε) (hη : 0 < η)
    (hsmall : max (4 / (n : ℝ) + 2 * η) (2 * ε * (2 + η)) < ρ) :
    (w.planeChain hn ε η hε hη).MetricCrooked ρ := by
  intro i j hij
  have hjL : j.val < w.length + 1 := j.isLt
  obtain ⟨k, l, hik, hkl, hlj, hk, hl⟩ := w.return_levels
    (show i.val ≤ j.val from hij) (show j.val ≤ w.length by omega)
  have hkL : k < w.length + 1 := by omega
  have hlL : l < w.length + 1 := by omega
  refine ⟨⟨k, hkL⟩, ⟨l, hlL⟩, hik, hkl, hlj, ?_, ?_⟩
  · intro x hx y hy
    exact (w.planeChain_dist_bound hn hε hη ⟨k, hkL⟩ j hk hx hy).trans_lt hsmall
  · intro x hx y hy
    exact (w.planeChain_dist_bound hn hε hη ⟨l, hlL⟩ i hl hx hy).trans_lt hsmall

/-- A fine drawn walk closure-refines any sufficiently wide straight chain. -/
theorem CrookedWalk.planeChain_closureRefines {n : ℕ} (w : CrookedWalk n) (hn : 0 < n)
    (N : ℕ) (hN : 0 < N) {ε η H : ℝ} (hε : 0 < ε) (hη : 0 < η) (hH : 0 < H)
    (hwide : 1 / (n : ℝ) + η < (1 / (N : ℝ)) / 4)
    (hthin : ε * (2 + η) < H) :
    (w.planeChain hn ε η hε hη).ClosureRefines
      (rectangleChain N (1 / (N : ℝ)) H (by positivity) hH) := by
  intro i
  have hn' : (0 : ℝ) < n := by exact_mod_cast hn
  have hN' : (0 : ℝ) < N := by exact_mod_cast hN
  have hi : i.val ≤ w.length := by have hil : i.val < w.length + 1 := i.isLt; omega
  have hb := w.bounds i.val hi
  have hheight : (w.value i.val : ℝ) / n ∈ Icc (0 : ℝ) ((1 / (N : ℝ)) * N) := by
    rw [one_div_mul_cancel hN'.ne']
    exact ⟨div_nonneg (by exact_mod_cast hb.1) hn'.le,
      (div_le_one hn').mpr (by exact_mod_cast hb.2)⟩
  obtain ⟨j, hj⟩ := exists_nearby_rectangle_center N (one_div_pos.mpr hN') hheight
  refine ⟨j, ?_⟩
  intro z hz
  obtain ⟨hx, hy⟩ := w.planeChain_closure_bounds hn hε hη i hz
  have hx' := abs_le.mp hx
  have hj' := abs_le.mp hj
  have hy' := abs_le.mp hy
  change z ∈ rectangleLink (1 / (N : ℝ)) H j.val
  constructor
  · constructor <;> linarith [hx'.1, hx'.2, hj'.1, hj'.2]
  · constructor <;> linarith [hy'.1, hy'.2]

/-- The drawn walk retains the origin. -/
theorem CrookedWalk.zero_mem_planeChain {n : ℕ} (w : CrookedWalk n) (hn : 0 < n)
    {ε η : ℝ} (hε : 0 < ε) (hη : 0 < η) :
    (0, 0) ∈ (w.planeChain hn ε η hε hη).support := by
  rw [planeChain, OpenChain.support_map]
  refine ⟨(0, 0), zero_mem_rectangleChain w.length _ hη, ?_⟩
  exact traversalChart_zero w.normalized w.continuous_normalized hε.ne' w.normalized_zero

/-- The drawn walk retains the other endpoint of the unit interval. -/
theorem CrookedWalk.one_mem_planeChain {n : ℕ} (w : CrookedWalk n) (hn : 0 < n)
    {ε η : ℝ} (hε : 0 < ε) (hη : 0 < η) :
    (1, 0) ∈ (w.planeChain hn ε η hε hη).support := by
  have hL : (w.length : ℝ) ≠ 0 := by exact_mod_cast (w.length_pos hn).ne'
  rw [planeChain, OpenChain.support_map]
  refine ⟨(1, 0), ?_, ?_⟩
  · simpa only [one_div_mul_cancel hL] using end_mem_rectangleChain w.length
      (show 0 < 1 / (w.length : ℝ) by have := w.length_pos hn; positivity) hη
  · exact traversalChart_one w.normalized w.continuous_normalized hε.ne' (w.normalized_one hn)

/-- Every straight chain has arbitrarily crooked closure refinements obtained from actual walks. -/
theorem exists_crooked_plane_refinement (N : ℕ) (hN : 0 < N) {H ρ : ℝ}
    (hH : 0 < H) (hρ : 0 < ρ) :
    ∃ (n : ℕ) (hn : 0 < n) (ε η : ℝ) (hε : 0 < ε) (hη : 0 < η),
      let D := (crookedWalk n).planeChain hn ε η hε hη
      D.ClosureRefines (rectangleChain N (1 / (N : ℝ)) H (by positivity) hH) ∧
        D.MetricCrooked ρ := by
  have hN' : (0 : ℝ) < N := by exact_mod_cast hN
  let q := min ((1 / (N : ℝ)) / 16) (ρ / 16)
  have hq : 0 < q := by dsimp only [q]; positivity
  have hqN : q ≤ (1 / (N : ℝ)) / 16 := min_le_left _ _
  have hqρ : q ≤ ρ / 16 := min_le_right _ _
  obtain ⟨m, hm⟩ := exists_nat_one_div_lt hq
  let n := m + 1
  have hn : 0 < n := Nat.succ_pos m
  have hnsmall : 1 / (n : ℝ) < q := by simpa [n] using hm
  let ε := min H ρ / (4 * (2 + q))
  have hε : 0 < ε := by dsimp only [ε]; positivity
  have heq : ε * (2 + q) = min H ρ / 4 := by
    dsimp only [ε]
    field_simp
  have hthin : ε * (2 + q) < H := by
    rw [heq]
    have h := min_le_left H ρ
    linarith
  refine ⟨n, hn, ε, q, hε, hq, ?_, ?_⟩
  · exact (crookedWalk n).planeChain_closureRefines hn N hN hε hq hH
      (by linarith) hthin
  · apply (crookedWalk n).metricCrooked_planeChain hn hε hq
    apply max_lt
    · have he : 4 / (n : ℝ) = 4 * (1 / (n : ℝ)) := by ring
      rw [he]
      linarith
    · rw [mul_assoc, heq]
      have h := min_le_right H ρ
      linarith

end TopologyByExample.PseudoArcChains

end
end
end _Consolidated_003
