/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.LegBooks
public import TopologyByExample.OpenProblems.Resolved.FanProducts
import all TopologyByExample.OpenProblems.Resolved.FanProducts
import all TopologyByExample.OpenProblems.Resolved.NoIrreducible
import all TopologyByExample.OpenProblems.Resolved.ExplicitCells
import all TopologyByExample.OpenProblems.Resolved.Books
import all TopologyByExample.OpenProblems.Resolved.SymmetricProducts
import Mathlib.Tactic

/-!
# Books formed by sets with a fixed element

We consider finite subsets of finite fans which contain a fixed point `r`. If the other elements
of such a set `A` are `m + 1` points which are not centres of fans with at least three legs, then
the sets near `A` with at most `m + 2` elements correspond to points of `ℝᵐ⁺¹`, and hence `A` is
not the centre of an `(m+1)`-dimensional book formed by such sets (`not_isBookCenter_fixed`).
On the other hand, the pairs `{r, b}` and the triples `{r, b, c}`, where `b` is the centre of a fan
with three legs, are centres of books of dimension one and two (`isBookCenter_pair`,
`isBookCenter_triple`).

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

open Set Filter Topology TopologicalSpace unitInterval Metric

namespace TopologyByExample.OpenProblems.Resolved.SymmetricProducts

variable {X : Type} [TopologicalSpace X] {m n c d : ℕ}

/-- The inverse of a continuous map which is injective on a compact set is continuous. -/
theorem continuousOn_invFunOn {E F : Type} [TopologicalSpace E] [Nonempty E] [TopologicalSpace F]
    [T2Space F] {G : E → F} {K : Set E} (hK : IsCompact K) (hG : ContinuousOn G K)
    (hi : InjOn G K) : ContinuousOn (Function.invFunOn G K) (G '' K) := by
  refine continuousOn_iff_isClosed.2 fun S hS ↦
    ⟨G '' (K ∩ S), ((hK.inter_right hS).image_of_continuousOn
      (hG.mono inter_subset_left)).isClosed, ?_⟩
  ext q
  constructor
  · rintro ⟨hq, w, hw, rfl⟩
    refine ⟨⟨w, ⟨hw, ?_⟩, rfl⟩, w, hw, rfl⟩
    have h1 := hi.leftInvOn_invFunOn hw
    rw [mem_preimage, h1] at hq
    exact hq
  · rintro ⟨⟨w, ⟨hw, hwS⟩, rfl⟩, -⟩
    refine ⟨?_, w, hw, rfl⟩
    rw [mem_preimage, hi.leftInvOn_invFunOn hw]
    exact hwS

/-- A set with the element `r` whose other elements are not vertices is not the centre of a book
formed by sets with the element `r`. -/
public theorem not_isBookCenter_fixed [MetrizableSpace X]
    {k : Fin c → ℕ} {ℓ : ∀ j, Fin (k j) → ℝ → X} {x : Fin c → X} (h : IsFanSystem ℓ x) {r : X}
    (hmn : m + 2 ≤ n) {u : Fin (m + 1) → X} (hui : Function.Injective u) (hur : ∀ l, u l ≠ r)
    (hus : ∀ l, u l ∈ shortLegs ℓ) (huv : ∀ l j, IsVertex (x j) → x j ≠ u l)
    {A : SymmetricProductSpace X n} (hA : pts A = insert r (range u)) :
    ¬ IsBookCenter m {B | r ∈ pts B ∧ pts B ⊆ closedLegs ℓ ∧ (pts B).ncard ≤ m + 2} A := by
  classical
  let := metrizableSpaceMetric X
  choose V J hV huV hJ hJi hVJ using fun l ↦ exists_leg_line h (hus l) (huv l)
  obtain ⟨O, hO, hOd⟩ := (pts_finite A).t2_separation
  have huA : ∀ l, u l ∈ pts A := fun l ↦ hA ▸ Or.inr (mem_range_self l)
  have hrA : r ∈ pts A := hA ▸ mem_insert _ _
  choose N hN hNc hNV using fun l ↦ exists_mem_nhds_isClosed_subset
    (((hV l).inter (hO (u l)).2).mem_nhds ⟨huV l, (hO (u l)).1⟩)
  have hNN : ∀ l l' z, z ∈ N l → z ∈ N l' → l = l' := fun l l' z hz hz' ↦ by
    by_contra hll
    exact disjoint_left.1 (hOd (huA l) (huA l') (hui.ne hll)) (hNV l hz).2 (hNV l' hz').2
  have hNr : ∀ l, r ∉ N l := fun l hl ↦
    disjoint_left.1 (hOd (huA l) hrA (hur l)) (hNV l hl).2 (hO r).1
  let G : (Fin (m + 1) → ℝ) → SymmetricProductSpace X n := fun w ↦
    ofSet (insert r (range fun l ↦ J l (w l))) (toFinite _) (insert_nonempty _ _)
      ((ncard_insert_le _ _).trans (by
        have h1 := ncard_image_le (f := fun l ↦ J l (w l)) (finite_univ (α := Fin (m + 1)))
        rw [image_univ, ncard_univ, Nat.card_fin] at h1
        omega))
  have hGp : ∀ w, pts (G w) = insert r (range fun l ↦ J l (w l)) := fun w ↦ rfl
  have hG : Continuous G := by
    refine continuous_of (fun U hU ↦ ?_) fun U hU ↦ ?_
    · have h1 : {w | pts (G w) ⊆ U} = {w | r ∈ U ∧ ∀ l, J l (w l) ∈ U} := by
        ext w
        rw [mem_ofPred_eq, hGp, insert_subset_iff, range_subset_iff]
        rfl
      rw [h1]
      by_cases hr : r ∈ U
      · simp only [hr, true_and, ofPred_forall]
        exact isOpen_iInter_of_finite fun l ↦ hU.preimage ((hJ l).comp (continuous_apply l))
      · simp only [hr, false_and]
        exact isOpen_empty
    · have h1 : {w | (pts (G w) ∩ U).Nonempty} = {w | r ∈ U ∨ ∃ l, J l (w l) ∈ U} := by
        ext w
        rw [mem_ofPred_eq, hGp]
        constructor
        · rintro ⟨z, rfl | ⟨l, rfl⟩, hz⟩
          · exact Or.inl hz
          · exact Or.inr ⟨l, hz⟩
        · rintro (hr | ⟨l, hl⟩)
          · exact ⟨r, mem_insert _ _, hr⟩
          · exact ⟨_, Or.inr ⟨l, rfl⟩, hl⟩
      rw [h1]
      by_cases hr : r ∈ U
      · simp only [hr, true_or]
        exact isOpen_univ
      · simp only [hr, false_or, ofPred_exists]
        exact isOpen_iUnion fun l ↦ hU.preimage ((hJ l).comp (continuous_apply l))
  let K : Set (Fin (m + 1) → ℝ) := closedBall 0 1 ∩ ⋂ l, {w | J l (w l) ∈ N l}
  have hK : IsCompact K := (isCompact_closedBall _ _).inter_right
    (isClosed_iInter fun l ↦ (hNc l).preimage ((hJ l).comp (continuous_apply l)))
  have hKN : ∀ w ∈ K, ∀ l, J l (w l) ∈ N l := fun w hw l ↦ mem_iInter.1 hw.2 l
  have hGi : InjOn G K := by
    intro w hw w' hw' hww
    funext l
    have h1 : J l (w l) ∈ pts (G w') := by
      rw [← hww]
      exact Or.inr ⟨l, rfl⟩
    rcases h1 with h1 | ⟨l', h1⟩
    · exact (hNr l (h1 ▸ hKN w hw l)).elim
    · have h2 : l = l' := hNN l l' _ (hKN w hw l) (by
        rw [← h1]
        exact hKN w' hw' l')
      subst h2
      exact (hJi l h1).symm
  have hint : {B : SymmetricProductSpace X n | ∀ l, (pts B ∩ interior (N l)).Nonempty} ∈ 𝓝 A :=
    eventually_all.2 fun l ↦ (isOpen_meets isOpen_interior).mem_nhds
      (show (pts A ∩ interior (N l)).Nonempty from
        ⟨u l, huA l, mem_interior_iff_mem_nhds.2 (hN l)⟩)
  intro hbook
  refine not_isBookCenter_of_injOn (W := G '' K) (continuousOn_invFunOn hK hG.continuousOn hGi)
    (Function.invFunOn_injOn_image G K) A ((hbook.inter_nhds hint).mono ?_)
  rintro B ⟨⟨hrB, hBℓ, hBn⟩, hB⟩
  choose z hzB hzN using hB
  have hzN' : ∀ l, z l ∈ N l := fun l ↦ interior_subset (hzN l)
  choose w hw hwz using fun l ↦ hVJ l ⟨hBℓ (hzB l), (hNV l (hzN' l)).1⟩
  have hzi : Function.Injective z := fun l l' hll ↦ hNN l l' (z l) (hzN' l) (hll ▸ hzN' l')
  have h1 : insert r (range z) = pts B := by
    refine eq_of_subset_of_ncard_le (insert_subset hrB (range_subset_iff.2 hzB)) ?_ (pts_finite B)
    rw [ncard_insert_of_notMem (by
      rintro ⟨l, hl⟩
      exact hNr l (hl ▸ hzN' l)) (toFinite _), ← image_univ, hzi.injOn.ncard_image, ncard_univ,
      Nat.card_fin]
    exact hBn
  refine ⟨w, ⟨mem_closedBall_zero_iff.2 ((pi_norm_le_iff_of_nonneg zero_le_one).2 fun l ↦
    abs_le.2 (hw l)), mem_iInter.2 fun l ↦ ?_⟩, pts_injective ?_⟩
  · change J l (w l) ∈ N l
    rw [hwz]
    exact hzN' l
  · rw [hGp, ← h1]
    simp only [hwz]

/-- The pairs `{r, b}` near a centre of a fan with three legs. -/
public theorem isBookCenter_pair [T1Space X] (r : X) {b : X} {ℓ : Fin d → ℝ → X}
    (h : IsFan ℓ b) (hd : 3 ≤ d) :
    IsBookCenter 0 (pair n r '' legs ℓ) (pair n r b) := by
  refine ⟨fun i z ↦ pair n r (ℓ (Fin.castLE hd i) |z 0|), ⟨fun i ↦ (continuous_pair r).comp
    ((h.continuous _).comp (continuous_apply 0).abs), fun i ↦ ?_, fun i j z hz ↦ ?_,
    fun i j z w hz hw _ _ hzw ↦ ?_⟩, fun i z ↦ ⟨_, ⟨_, _, abs_nonneg _, rfl⟩, rfl⟩⟩
  · simp only [Pi.zero_apply, abs_zero, h.zero]
  · simp only [hz, abs_zero, h.zero]
  · have h1 := h.inj _ _ _ _ (abs_nonneg _) (abs_nonneg _) (pair_injective r hzw)
    rw [abs_of_nonneg hz, abs_of_nonneg hw] at h1
    refine ⟨funext fun l ↦ ?_, h1.2.imp (fun h2 ↦ Fin.castLE_injective hd h2) id⟩
    fin_cases l
    exact h1.1

/-- Each point of a fan is an inner point of an arc in the fan. -/
public theorem exists_legLine {b u : X} {ℓ : Fin d → ℝ → X} (h : IsFan ℓ b) (hd : 2 ≤ d)
    (hu : u ∈ legs ℓ) : ∃ J : ℝ → X, Continuous J ∧ InjOn J (Icc (-1) 1) ∧ J 0 = u ∧
      ∀ t, J t ∈ legs ℓ := by
  obtain ⟨i, t, ht, rfl⟩ := hu
  rcases ht.eq_or_lt with rfl | ht'
  · obtain ⟨i', hi'⟩ := exists_other hd i
    have hJ := h.isArcAt hi'
    refine ⟨fanArc ℓ i i', hJ.continuous, hJ.inj.injOn, fanArc_of_nonneg le_rfl, fun s ↦ ?_⟩
    rcases le_total 0 s with hs | hs
    · exact ⟨i, s, hs, (fanArc_of_nonneg hs).symm⟩
    · refine ⟨i', -s, neg_nonneg.2 hs, ?_⟩
      rw [← h.fanArc_neg (i := i) (neg_nonneg.2 hs), neg_neg]
  · refine ⟨fun s ↦ ℓ i |t * (1 + s / 2)|, (h.continuous i).comp (by fun_prop),
      fun s hs s' hs' hss ↦ ?_, by simp [abs_of_pos ht'], fun s ↦ ⟨i, _, abs_nonneg _, rfl⟩⟩
    have hpos : ∀ w ∈ Icc (-1 : ℝ) 1, 0 ≤ t * (1 + w / 2) := fun w hw ↦
      mul_nonneg ht (by linarith [hw.1])
    have h1 := (h.inj _ _ _ _ (abs_nonneg _) (abs_nonneg _) hss).1
    rw [abs_of_nonneg (hpos s hs), abs_of_nonneg (hpos s' hs')] at h1
    linarith [mul_left_cancel₀ ht'.ne' h1]

/-- The triples `{r, b, u}`, where `r` and `b` are centres and `b` is a vertex. -/
public theorem isBookCenter_triple [T1Space X] {k : Fin c → ℕ} {ℓ : ∀ j, Fin (k j) → ℝ → X}
    {x : Fin c → X} (h : IsFanSystem ℓ x) {j₁ j₀ j₂ : Fin c} (hv : IsVertex (x j₀)) (h1 : j₂ ≠ j₁)
    (h0 : j₂ ≠ j₀) {u : X} (hu : u ∈ legs (ℓ j₂)) {A : SymmetricProductSpace X 3}
    (hA : pts A = {x j₁, x j₀, u}) :
    IsBookCenter 1 {B | x j₁ ∈ pts B ∧ pts B ⊆ ⋃ j, legs (ℓ j)} A := by
  obtain ⟨J, hJ, hJi, hJ0, hJℓ⟩ := exists_legLine (h.fan j₂) (h.two j₂) hu
  obtain ⟨U, hU, hℓU, hUd⟩ := h.sep
  have hk := h.three j₀ hv
  have hxℓ : ∀ j, ∀ i, x j = ℓ j i 0 := fun j i ↦ ((h.fan j).zero i).symm
  have hi₁ : Fin (k j₁) := ⟨0, by have := h.two j₁; omega⟩
  have hxU : x j₁ ∈ U j₁ := hxℓ j₁ hi₁ ▸ hℓU _ _ _
  have hJU : ∀ t, J t ∈ U j₂ := fun t ↦ by
    obtain ⟨i, s, -, hs⟩ := hJℓ t
    exact hs ▸ hℓU _ _ _
  let β : Fin 3 → (Fin 2 → ℝ) → SymmetricProductSpace X 3 := fun i z ↦
    tuple ![x j₁, ℓ j₀ (Fin.castLE hk i) |z 0|, J (z 1)]
  have hβ : ∀ i z, pts (β i z) = {x j₁, ℓ j₀ (Fin.castLE hk i) |z 0|, J (z 1)} := fun i z ↦ by
    rw [pts_tuple]
    simp only [Matrix.range_cons, Matrix.range_empty, union_empty]
    rfl
  -- the two moving points are determined by the set
  have hJeq : ∀ i j z w, β i z = β j w → J (z 1) = J (w 1) := fun i j z w hzw ↦ by
    have h2 : J (z 1) ∈ pts (β j w) := by
      rw [← hzw, hβ]
      exact Or.inr (Or.inr rfl)
    rw [hβ] at h2
    rcases h2 with h2 | h2 | h2
    · exact (disjoint_left.1 (hUd _ _ h1) (hJU _) (h2 ▸ hxU)).elim
    · exact (disjoint_left.1 (hUd _ _ h0) (hJU _) (h2 ▸ hℓU _ _ _)).elim
    · exact h2
  have hℓeq : ∀ i j z w, β i z = β j w →
      ℓ j₀ (Fin.castLE hk i) |z 0| = x j₁ ∨
        ℓ j₀ (Fin.castLE hk i) |z 0| = ℓ j₀ (Fin.castLE hk j) |w 0| := fun i j z w hzw ↦ by
    have h2 : ℓ j₀ (Fin.castLE hk i) |z 0| ∈ pts (β j w) := by
      rw [← hzw, hβ]
      exact Or.inr (Or.inl rfl)
    rw [hβ] at h2
    rcases h2 with h2 | h2 | h2
    · exact Or.inl h2
    · exact Or.inr h2
    · have h3 : ℓ j₀ (Fin.castLE hk i) |z 0| = J (w 1) := h2
      exact (disjoint_left.1 (hUd _ _ h0) (hJU _) (h3 ▸ hℓU _ _ _)).elim
  have hcase : ∀ i t, ℓ j₀ i |t| = x j₁ → j₁ = j₀ ∧ |t| = 0 := fun i t ht ↦ by
    have h2 : j₁ = j₀ := by
      by_contra h3
      exact disjoint_left.1 (hUd _ _ h3) hxU (ht ▸ hℓU _ _ _)
    subst h2
    exact ⟨rfl, ((h.fan j₁).inj _ _ _ _ (abs_nonneg _) le_rfl (ht.trans (hxℓ _ i))).1⟩
  refine ⟨β, ⟨fun i ↦ ?_, fun i ↦ ?_, fun i j z hz ↦ ?_, fun i j z w hz hw hz1 hw1 hzw ↦ ?_⟩,
    fun i z ↦ ?_⟩
  · refine continuous_tuple.comp (continuous_pi fun l ↦ ?_)
    fin_cases l
    · exact continuous_const
    · exact ((h.fan j₀).continuous _).comp (continuous_apply 0).abs
    · exact hJ.comp (continuous_apply 1)
  · refine pts_injective ?_
    rw [hβ, hA]
    simp only [Pi.zero_apply, abs_zero, (h.fan j₀).zero, hJ0]
  · refine pts_injective ?_
    rw [hβ, hβ]
    simp only [hz, abs_zero, (h.fan j₀).zero]
  · have h2 : z 1 = w 1 := hJi (abs_le.1 ((norm_le_pi_norm z 1).trans hz1))
      (abs_le.1 ((norm_le_pi_norm w 1).trans hw1)) (hJeq i j z w hzw)
    have h3 : z 0 = w 0 ∧ (i = j ∨ z 0 = 0) := by
      rcases hℓeq i j z w hzw with h4 | h4
      · obtain ⟨h5, h6⟩ := hcase _ _ h4
        rcases hℓeq j i w z hzw.symm with h7 | h7
        · have h8 := (hcase _ _ h7).2
          rw [abs_eq_zero] at h6 h8
          exact ⟨h6.trans h8.symm, Or.inr h6⟩
        · have h8 := ((h.fan j₀).inj _ _ _ _ (abs_nonneg _) (abs_nonneg _) h7).1
          rw [h6, abs_eq_zero] at h8
          rw [abs_eq_zero] at h6
          exact ⟨h6.trans h8.symm, Or.inr h6⟩
      · have h5 := (h.fan j₀).inj _ _ _ _ (abs_nonneg _) (abs_nonneg _) h4
        rw [abs_of_nonneg hz, abs_of_nonneg hw] at h5
        exact ⟨h5.1, h5.2.imp (fun h6 ↦ Fin.castLE_injective hk h6) id⟩
    refine ⟨funext fun l ↦ ?_, h3.2⟩
    fin_cases l
    · exact h3.1
    · exact h2
  · rw [mem_ofPred_eq, hβ]
    refine ⟨mem_insert _ _, insert_subset ?_ (insert_subset ?_ (singleton_subset_iff.2 ?_))⟩
    · exact mem_iUnion.2 ⟨j₁, hi₁, 0, le_rfl, (h.fan j₁).zero _⟩
    · exact mem_iUnion.2 ⟨j₀, _, _, abs_nonneg _, rfl⟩
    · exact mem_iUnion.2 ⟨j₂, hJℓ _⟩

end TopologyByExample.OpenProblems.Resolved.SymmetricProducts
