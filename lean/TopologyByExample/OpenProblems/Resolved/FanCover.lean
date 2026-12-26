/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.CellSqueeze
import all TopologyByExample.OpenProblems.Resolved.TreeCharts
import all TopologyByExample.Theorems.TinyBundle053
import Mathlib.Tactic

/-!
# Fans which carry the cells with a given centre

Finitely many cells with the centre `A` in the symmetric product of a dendrite consist near `A` of
subsets of a union of finite fans whose centres are the points of `A` (`exists_fans`). At a point
which is not the vertex of a simple triod each such fan lies near the point in any given arc
through the point (`eventually_subset_arcs`).

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

open Set Filter Topology TopologicalSpace unitInterval
open TopologyByExample.DendriteTheory

namespace TopologyByExample.OpenProblems.Resolved.SymmetricProducts

variable {X : Type} [TopologicalSpace X] {n m : ℕ}

/-- The ends of the legs of a triod have pairwise different directions. -/
theorem exists_spread_of_isVertex {a : X} (ha : IsVertex a) :
    ∃ R : Set X, R.Finite ∧ a ∉ R ∧ Spread a R ∧ R.ncard = 3 := by
  obtain ⟨p, hp, hpi, hp0, hpp⟩ := ha
  have h1 : ∀ i, arcHull a (p i 1) ⊆ range (p i) := fun i ↦
    arcHull_subset (isPreconnected_range (hp i)) ⟨0, hp0 i⟩ (mem_range_self _)
  have hinj : Function.Injective fun i ↦ p i 1 := fun i j h ↦
    (hpp i j 1 1 h).resolve_right one_ne_zero
  refine ⟨range fun i ↦ p i 1, finite_range _, ?_, ?_, ?_⟩
  · rintro ⟨i, hi⟩
    exact one_ne_zero (hpi i (hi.trans (hp0 i).symm))
  · rintro _ ⟨i, rfl⟩ _ ⟨j, rfl⟩ hij
    refine Subset.antisymm ?_
      (singleton_subset_iff.2 ⟨left_mem_arcHull _ _, left_mem_arcHull _ _⟩)
    rintro x ⟨hx1, hx2⟩
    obtain ⟨s, rfl⟩ := h1 i hx1
    obtain ⟨t, ht⟩ := h1 j hx2
    rcases hpp i j s t ht.symm with h | h
    · exact absurd (by rw [h]) hij
    · rw [h, hp0]
      rfl
  · rw [← image_univ, ncard_image_of_injective _ hinj, ncard_univ, Nat.card_eq_fintype_card,
      Fintype.card_fin]

/-- Finitely many cells with the same centre consist near the centre of subsets of a union of
finite fans. -/
public theorem exists_fans (hX : DendriteSpace X) [NeZero n] {S : Type} [Finite S] [Nonempty S]
    {f : S → (Fin n → ℝ) → SymmetricProductSpace X n} {A : SymmetricProductSpace X n}
    (hf : ∀ s, IsCell (f s) A) {x : Fin m → X} (hx : range x = pts A) {U : Fin m → Set X}
    (hU : ∀ j, U j ∈ 𝓝 (x j)) : ∃ (k : Fin m → ℕ) (ℓ : ∀ j, Fin (k j) → ℝ → X),
      (∀ j, IsFan (ℓ j) (x j)) ∧ (∀ j i t, ℓ j i t ∈ U j) ∧ (∀ j, 2 ≤ k j) ∧
      (∀ j, IsVertex (x j) → 3 ≤ k j) ∧
      ∀ s, ∀ᶠ z in 𝓝 0, pts (f s z) ⊆ ⋃ j, legs (ℓ j) := by
  classical
  have := hX.1
  have := hX.2.1
  have hn := hX.2.2.2.2
  have := TreeMaps.injPath hX
  have := TreeMaps.locPath hX
  let s₀ : S := Classical.arbitrary S
  choose E hE hEne _ hEK using fun s ↦ exists_finite_squeeze hX (hf s) finite_empty
  choose u v hu hv huv using fun j ↦ exists_two hX (hf s₀) (a := x j) (hx ▸ mem_range_self j)
  have h3 : ∀ j, ∃ R : Set X, R.Finite ∧ x j ∉ R ∧ Spread (x j) R ∧
      (IsVertex (x j) → R.ncard = 3) := by
    intro j
    by_cases h : IsVertex (x j)
    · obtain ⟨R, h1, h2, h3, h4⟩ := exists_spread_of_isVertex h
      exact ⟨R, h1, h2, h3, fun _ ↦ h4⟩
    · exact ⟨∅, finite_empty, notMem_empty _, fun y hy ↦ absurd hy (notMem_empty _),
        fun h' ↦ absurd h' h⟩
  choose R hR hRa hRs hR3 using h3
  let G : Set X := (⋃ s, E s) ∪ ((range u ∪ range v) ∪ ⋃ j, R j)
  have hG : G.Finite := (finite_iUnion hE).union
    (((finite_range u).union (finite_range v)).union (finite_iUnion hR))
  have hEG : ∀ s, E s ⊆ G := fun s ↦ (subset_iUnion E s).trans subset_union_left
  obtain ⟨e₀, he₀⟩ := hEne s₀
  have he₀G := hEG s₀ he₀
  choose k ℓ hℓ hℓU hℓn hℓk using fun j ↦ exists_fan hX hG (hU j)
  have h2 : ∀ j, 2 ≤ k j := fun j ↦ by
    have hne : u j ≠ v j := fun h ↦ by
      have h1 := huv j
      rw [h, inter_self] at h1
      have h2 : v j ∈ ({x j} : Set X) := h1 ▸ right_mem_arcHull (x j) (v j)
      exact hv j h2
    have h1 := hℓk j {u j, v j} (by
      rintro y (rfl | rfl)
      · exact Or.inr (Or.inl (Or.inl (mem_range_self j)))
      · exact Or.inr (Or.inl (Or.inr (mem_range_self j)))) (by
      rintro (h | h)
      · exact hu j h.symm
      · exact hv j h.symm) (by
      rintro y (rfl | rfl) z (rfl | rfl) hyz
      · exact absurd rfl hyz
      · exact huv j
      · rw [inter_comm]
        exact huv j
      · exact absurd rfl hyz)
    rwa [ncard_pair hne] at h1
  refine ⟨k, ℓ, hℓ, hℓU, h2, fun j hj ↦ ?_, fun s ↦ ?_⟩
  · rw [← hR3 j hj]
    exact hℓk j (R j) (fun y hy ↦ Or.inr (Or.inr (mem_iUnion.2 ⟨j, hy⟩))) (hRa j) (hRs j)
  · obtain ⟨hK1, hK2, hK3⟩ := star_spec hX hG he₀G
    choose N hN hNo hxN using fun j ↦ _root_.mem_nhds_iff.1 (hℓn j)
    have h4 : {B : SymmetricProductSpace X n | pts B ⊆ ⋃ j, N j} ∈ 𝓝 (f s 0) := by
      refine (isOpen_subset (isOpen_iUnion hNo)).mem_nhds ?_
      rw [(hf s).zero]
      change pts A ⊆ _
      rw [← hx]
      rintro _ ⟨j, rfl⟩
      exact mem_iUnion.2 ⟨j, hxN j⟩
    filter_upwards [hEK s _ hK1 hK2 ((hEG s).trans hK3),
      (hf s).continuous.continuousAt.preimage_mem_nhds h4] with z hz hzN y hy
    obtain ⟨j, hj⟩ := mem_iUnion.1 (hzN hy)
    obtain ⟨e, he, hye⟩ := mem_iUnion₂.1 (hz hy)
    refine mem_iUnion.2 ⟨j, ?_⟩
    have h5 : ∀ e ∈ G, y ∈ arcHull (x j) e → y ∈ legs (ℓ j) := fun e he hye ↦ by
      by_cases h6 : e = x j
      · rw [h6, arcHull_self] at hye
        exact ⟨⟨0, by have := h2 j; omega⟩, 0, le_rfl, ((hℓ j).zero _).trans hye.symm⟩
      · exact hN j hj e he h6 hye
    rcases arcHull_triangle_subset hn e₀ (x j) e hye with h6 | h6
    · exact h5 e₀ he₀G (arcHull_comm e₀ (x j) ▸ h6)
    · exact h5 e he h6

/-- An embedded open arc through the point `a`. -/
public structure IsArcAt (J : ℝ → X) (a : X) : Prop where
  /-- The arc is continuous. -/
  continuous : Continuous J
  /-- The arc is embedded. -/
  inj : Function.Injective J
  /-- The arc passes through `a`. -/
  zero : J 0 = a
  /-- Points near `a` have small parameters. -/
  near : ∀ ε > 0, ∀ᶠ x in 𝓝 a, ∀ t, J t = x → |t| < ε

/-- The arc formed by two legs of a fan. -/
@[expose] public noncomputable def fanArc {k : ℕ} (ℓ : Fin k → ℝ → X) (i j : Fin k) (t : ℝ) : X :=
  if 0 ≤ t then ℓ i t else ℓ j (-t)

omit [TopologicalSpace X] in
public theorem fanArc_of_nonneg {k : ℕ} {ℓ : Fin k → ℝ → X} {i j : Fin k} {t : ℝ} (ht : 0 ≤ t) :
    fanArc ℓ i j t = ℓ i t := ite_eq_left ht

public theorem IsFan.fanArc_neg {k : ℕ} {ℓ : Fin k → ℝ → X} {a : X} (h : IsFan ℓ a) {i j : Fin k}
    {t : ℝ} (ht : 0 ≤ t) : fanArc ℓ i j (-t) = ℓ j t := by
  rcases ht.eq_or_lt with rfl | ht
  · rw [neg_zero, fanArc_of_nonneg le_rfl, h.zero, h.zero]
  · rw [fanArc, ite_eq_right (by linarith), neg_neg]

public theorem IsFan.isArcAt {k : ℕ} {ℓ : Fin k → ℝ → X} {a : X} (h : IsFan ℓ a) {i j : Fin k}
    (hij : i ≠ j) : IsArcAt (fanArc ℓ i j) a := by
  have hc : ∀ t, (0 ≤ t ∧ fanArc ℓ i j t = ℓ i |t|) ∨ (t < 0 ∧ fanArc ℓ i j t = ℓ j |t|) := by
    intro t
    rcases le_or_gt 0 t with ht | ht
    · exact Or.inl ⟨ht, by rw [fanArc_of_nonneg ht, abs_of_nonneg ht]⟩
    · exact Or.inr ⟨ht, by rw [fanArc, ite_eq_right ht.not_ge, abs_of_neg ht]⟩
  refine ⟨?_, fun s t hst ↦ ?_, ?_, fun ε hε ↦ ?_⟩
  · refine Continuous.if_le (h.continuous i) ((h.continuous j).comp continuous_neg)
      continuous_const continuous_id fun t ht ↦ ?_
    rw [← ht, neg_zero, h.zero, h.zero]
  · rcases hc s with ⟨hs, h1⟩ | ⟨hs, h1⟩ <;> rcases hc t with ⟨ht, h2⟩ | ⟨ht, h2⟩ <;>
      rw [h1, h2] at hst <;> have h3 := h.inj _ _ _ _ (abs_nonneg s) (abs_nonneg t) hst
    · rw [abs_of_nonneg hs, abs_of_nonneg ht] at h3
      exact h3.1
    · have h4 := h3.2.resolve_left hij
      have h5 := h3.1
      rw [h4] at h5
      exact absurd (abs_eq_zero.1 h5.symm) ht.ne
    · have h4 := h3.2.resolve_left hij.symm
      exact absurd (abs_eq_zero.1 h4) hs.ne
    · rw [abs_of_neg hs, abs_of_neg ht] at h3
      exact neg_injective h3.1
  · rw [fanArc_of_nonneg le_rfl, h.zero]
  · filter_upwards [h.near ε hε] with x hx t ht
    rcases hc t with ⟨-, h1⟩ | ⟨-, h1⟩
    · exact hx i _ (abs_nonneg t) (h1.symm.trans ht)
    · exact hx j _ (abs_nonneg t) (h1.symm.trans ht)

/-- Near a point which is not the vertex of a simple triod all arcs which start at this point lie
in a given arc through the point. -/
theorem eventually_mem_arc (hX : DendriteSpace X) {a : X} (ha : ¬ IsVertex a) {J : ℝ → X}
    (hJ : IsArcAt J a) {e : X} (he : e ≠ a) :
    ∀ᶠ y in 𝓝 a, y ∈ arcHull a e → y ∈ range J := by
  have := hX.1
  have := hX.2.1
  have hn := hX.2.2.2.2
  have := TreeMaps.injPath hX
  have := TreeMaps.locPath hX
  have h1 : arcHull a (J 1) ⊆ J '' Icc 0 1 := arcHull_subset
    (isPreconnected_Icc.image _ hJ.continuous.continuousOn)
    ⟨0, by norm_num, hJ.zero⟩ ⟨1, by norm_num, rfl⟩
  have h2 : arcHull a (J (-1)) ⊆ J '' Icc (-1) 0 := arcHull_subset
    (isPreconnected_Icc.image _ hJ.continuous.continuousOn)
    ⟨0, by norm_num, hJ.zero⟩ ⟨-1, by norm_num, rfl⟩
  have hne : ∀ t, t ≠ 0 → J t ≠ a := fun t ht h ↦ ht (hJ.inj (h.trans hJ.zero.symm))
  have key : ∀ e', arcHull a e' ⊆ range J → ∀ c ∈ arcHull a e ∩ arcHull a e', c ≠ a →
      ∀ᶠ y in 𝓝 a, y ∈ arcHull a e → y ∈ range J := fun e' h3 c hc hca ↦ by
    filter_upwards [eventually_mem_arcHull hX hc.1 hca] with y hy hye
    exact h3 (arcHull_subset_arcHull hn (left_mem_arcHull _ _) hc.2 (hy hye))
  by_cases h3 : ∃ c ∈ arcHull a e ∩ arcHull a (J 1), c ≠ a
  · obtain ⟨c, hc, hca⟩ := h3
    exact key _ (h1.trans (image_subset_range _ _)) c hc hca
  by_cases h4 : ∃ c ∈ arcHull a e ∩ arcHull a (J (-1)), c ≠ a
  · obtain ⟨c, hc, hca⟩ := h4
    exact key _ (h2.trans (image_subset_range _ _)) c hc hca
  -- otherwise there are three directions
  exfalso
  push Not at h3 h4
  have hself : ∀ u v : X, (∀ c ∈ arcHull a u ∩ arcHull a v, c = a) →
      arcHull a u ∩ arcHull a v = {a} := fun u v h ↦ Subset.antisymm h
    (singleton_subset_iff.2 ⟨left_mem_arcHull _ _, left_mem_arcHull _ _⟩)
  have h5 : ∀ c ∈ arcHull a (J 1) ∩ arcHull a (J (-1)), c = a := by
    rintro c ⟨hc1, hc2⟩
    obtain ⟨s, hs, rfl⟩ := h1 hc1
    obtain ⟨t, ht, h6⟩ := h2 hc2
    have h7 := hJ.inj h6
    have h8 : s = 0 := le_antisymm (h7 ▸ ht.2) hs.1
    rw [h8, hJ.zero]
  let q : Fin 3 → X := ![e, J 1, J (-1)]
  have hq : ∀ i j, i ≠ j → ∀ c ∈ arcHull a (q i) ∩ arcHull a (q j), c = a := by
    intro i j hij c hc
    fin_cases i <;> fin_cases j <;> first
      | exact absurd rfl hij
      | exact h3 c hc
      | exact h4 c hc
      | exact h5 c hc
      | exact h3 c hc.symm
      | exact h4 c hc.symm
      | exact h5 c hc.symm
  have hqa : ∀ i, q i ≠ a := by
    intro i
    fin_cases i
    · exact he
    · exact hne 1 one_ne_zero
    · exact hne (-1) (by norm_num)
  have hqi : Function.Injective q := fun i j h ↦ by
    by_contra hij
    exact hqa i (hq i j hij (q i) ⟨right_mem_arcHull _ _, h ▸ right_mem_arcHull _ _⟩)
  obtain ⟨k, ℓ, hℓ, -, -, hk⟩ := exists_fan hX (finite_range q) (univ_mem (f := 𝓝 a))
  refine ha (hℓ.isVertex ?_)
  have h6 := hk (range q) Subset.rfl (fun ⟨i, hi⟩ ↦ hqa i hi) (by
    rintro _ ⟨i, rfl⟩ _ ⟨j, rfl⟩ hij
    exact hself _ _ (hq i j fun h ↦ hij (by rw [h])))
  rwa [← image_univ, ncard_image_of_injective _ hqi, ncard_univ, Nat.card_eq_fintype_card,
    Fintype.card_fin] at h6

/-- If no point of `A` is the vertex of a simple triod, then the cells with the centre `A` consist
near `A` of subsets of any given arcs through the points of `A`. -/
public theorem eventually_subset_arcs (hX : DendriteSpace X) [NeZero n]
    {f : (Fin n → ℝ) → SymmetricProductSpace X n} {A : SymmetricProductSpace X n}
    (hf : IsCell f A) {x : Fin m → X} (hx : range x = pts A) (hxv : ∀ j, ¬ IsVertex (x j))
    {J : Fin m → ℝ → X} (hJ : ∀ j, IsArcAt (J j) (x j)) :
    ∀ᶠ z in 𝓝 0, pts (f z) ⊆ ⋃ j, range (J j) := by
  have := hX.1
  have := hX.2.1
  have hn := hX.2.2.2.2
  have := TreeMaps.injPath hX
  have := TreeMaps.locPath hX
  obtain ⟨E, hE, ⟨e₀, he₀⟩, -, hEK⟩ := exists_finite_squeeze hX hf finite_empty
  obtain ⟨hK1, hK2, hK3⟩ := star_spec hX hE he₀
  have h1 : ∀ j, ∀ᶠ y in 𝓝 (x j), ∀ e ∈ E, y ∈ arcHull (x j) e → y ∈ range (J j) := fun j ↦
    (eventually_all_finite hE).2 fun e _ ↦ by
      by_cases h : e = x j
      · refine Eventually.of_forall fun y hy ↦ ?_
        rw [h, arcHull_self] at hy
        exact ⟨0, (hJ j).zero.trans hy.symm⟩
      · exact eventually_mem_arc hX (hxv j) (hJ j) h
  choose N hN hNo hxN using fun j ↦ _root_.mem_nhds_iff.1 (h1 j)
  have h4 : {B : SymmetricProductSpace X n | pts B ⊆ ⋃ j, N j} ∈ 𝓝 (f 0) := by
    refine (isOpen_subset (isOpen_iUnion hNo)).mem_nhds ?_
    rw [hf.zero]
    change pts A ⊆ _
    rw [← hx]
    rintro _ ⟨j, rfl⟩
    exact mem_iUnion.2 ⟨j, hxN j⟩
  filter_upwards [hEK _ hK1 hK2 hK3, hf.continuous.continuousAt.preimage_mem_nhds h4]
    with z hz hzN y hy
  obtain ⟨j, hj⟩ := mem_iUnion.1 (hzN hy)
  obtain ⟨e, he, hye⟩ := mem_iUnion₂.1 (hz hy)
  refine mem_iUnion.2 ⟨j, ?_⟩
  rcases arcHull_triangle_subset hn e₀ (x j) e hye with h6 | h6
  · exact hN j hj e₀ he₀ (arcHull_comm e₀ (x j) ▸ h6)
  · exact hN j hj e he h6

end TopologyByExample.OpenProblems.Resolved.SymmetricProducts
