/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.FanCover
import all TopologyByExample.OpenProblems.Resolved.SymmetricProducts
import Mathlib.Tactic

/-!
# Cells formed by products of arcs

Let `J j` be disjoint open arcs through the `m` points `x j`. The sets with exactly one point in
each arc form a cell in `F_m(X)` (`isCell_prodCell`). In `F_{m+1}(X)` the sets with at most two
points in the arc `J j` and one point in every other arc form a half cell `half J j`. Two of these
half cells, for different `j`, have the common boundary given by the sets with one point in
each arc, and form a cell (`isCell_dblCell`). The half cells cover all sets near `{x j}`
which lie in the union of the arcs (`exists_half`).

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

open Set Filter Topology

namespace TopologyByExample.OpenProblems.Resolved.SymmetricProducts

variable {X : Type} [TopologicalSpace X] {m n : ℕ}

/-- Disjoint arcs through the points `x j`. -/
public structure IsArcSystem (J : Fin m → ℝ → X) (x : Fin m → X) : Prop where
  /-- The maps are arcs through the given points. -/
  arc : ∀ j, IsArcAt (J j) (x j)
  /-- The arcs lie in disjoint open sets. -/
  sep : ∃ U : Fin m → Set X, (∀ j, IsOpen (U j)) ∧ (∀ j t, J j t ∈ U j) ∧
    ∀ i j, i ≠ j → Disjoint (U i) (U j)

public theorem IsArcSystem.disj {J : Fin m → ℝ → X} {x : Fin m → X} (h : IsArcSystem J x)
    (i j : Fin m) (s t : ℝ) (hst : J i s = J j t) : i = j := by
  obtain ⟨U, -, hU, hd⟩ := h.sep
  by_contra hij
  exact disjoint_left.1 (hd i j hij) (hU i s) (hst ▸ hU j t)

/-- The union of subsets of the arcs. -/
@[expose] public def spread (J : Fin m → ℝ → X) (T : Fin m → Set ℝ) : Set X := ⋃ j, J j '' T j

public theorem IsArcSystem.mem_spread {J : Fin m → ℝ → X} {x : Fin m → X} (h : IsArcSystem J x)
    {T : Fin m → Set ℝ} {j : Fin m} {t : ℝ} : J j t ∈ spread J T ↔ t ∈ T j := by
  refine ⟨fun h1 ↦ ?_, fun h1 ↦ mem_iUnion.2 ⟨j, t, h1, rfl⟩⟩
  obtain ⟨i, s, hs, hst⟩ := mem_iUnion.1 h1
  obtain rfl := h.disj _ _ _ _ hst
  rwa [(h.arc i).inj hst] at hs

public theorem IsArcSystem.spread_injective {J : Fin m → ℝ → X} {x : Fin m → X}
    (h : IsArcSystem J x) : Function.Injective (spread J) := fun T T' hT ↦ by
  funext j
  ext t
  rw [← h.mem_spread, hT, h.mem_spread]

/-- The sets with one point in each arc. -/
@[expose] public def prodCell [T1Space X] [NeZero m] (J : Fin m → ℝ → X) (z : Fin m → ℝ) :
    SymmetricProductSpace X m :=
  tuple fun j ↦ J j (z j)

public theorem pts_prodCell [T1Space X] [NeZero m] (J : Fin m → ℝ → X) (z : Fin m → ℝ) :
    pts (prodCell J z) = spread J fun j ↦ {z j} := by
  rw [prodCell, pts_tuple, spread]
  ext y
  simp

public theorem isCell_prodCell [T1Space X] [NeZero m] {J : Fin m → ℝ → X} {x : Fin m → X}
    (h : IsArcSystem J x) {A : SymmetricProductSpace X m} (hA : pts A = range x) :
    IsCell (prodCell J) A := by
  refine ⟨continuous_tuple.comp (continuous_pi fun j ↦
    (h.arc j).continuous.comp (continuous_apply j)), fun z w hzw ↦ ?_, pts_injective ?_⟩
  · have h1 := congrArg pts hzw
    rw [pts_prodCell, pts_prodCell] at h1
    funext j
    exact singleton_injective (congrFun (h.spread_injective h1) j)
  · rw [prodCell, pts_tuple, hA]
    exact congrArg range (funext fun j ↦ (h.arc j).zero)

/-- An injective tuple of points of a finite set of the same size consists of all points. -/
theorem range_eq_pts {B : SymmetricProductSpace X n} {v : Fin n → X} (hv : Function.Injective v)
    (h : ∀ i, v i ∈ pts B) : range v = pts B := by
  refine eq_of_subset_of_ncard_le (range_subset_iff.2 h) ?_ (pts_finite B)
  rw [← image_univ, ncard_image_of_injective _ hv, ncard_univ, Nat.card_eq_fintype_card,
    Fintype.card_fin]
  exact pts_ncard B

/-- Every set with a point in each arc has one point in each arc. -/
public theorem exists_prodCell [T1Space X] [NeZero m] {J : Fin m → ℝ → X} {x : Fin m → X}
    (h : IsArcSystem J x) {B : SymmetricProductSpace X m}
    (hB : ∀ j, ∃ t, J j t ∈ pts B) : ∃ z, prodCell J z = B ∧ ∀ j, J j (z j) ∈ pts B := by
  choose z hz using hB
  refine ⟨z, pts_injective ?_, hz⟩
  rw [prodCell, pts_tuple]
  exact range_eq_pts (fun i j hij ↦ h.disj _ _ _ _ hij) hz

/-- The sets with the points `J j (u j ± s)` and `J i (u i)` for the other `i`. -/
@[expose] public def half [T1Space X] (J : Fin m → ℝ → X) (j : Fin m) (s : ℝ) (u : Fin m → ℝ) :
    SymmetricProductSpace X (m + 1) :=
  tuple (Fin.cons (J j (u j + s)) fun i ↦ J i (if i = j then u i - s else u i))

/-- The coordinates of the points of `half J j s u`. -/
@[expose] public def halfSet (j : Fin m) (s : ℝ) (u : Fin m → ℝ) (i : Fin m) : Set ℝ :=
  if i = j then {u i - s, u i + s} else {u i}

theorem halfSet_self (j : Fin m) (s : ℝ) (u : Fin m → ℝ) :
    halfSet j s u j = {u j - s, u j + s} := ite_eq_left rfl

theorem halfSet_of_ne {i j : Fin m} (h : i ≠ j) (s : ℝ) (u : Fin m → ℝ) :
    halfSet j s u i = {u i} := ite_eq_right h

public theorem pts_half [T1Space X] (J : Fin m → ℝ → X) (j : Fin m) (s : ℝ) (u : Fin m → ℝ) :
    pts (half J j s u) = spread J (halfSet j s u) := by
  rw [half, pts_tuple, Fin.range_cons, spread]
  ext y
  simp only [mem_insert_iff, mem_range, mem_iUnion, mem_image, halfSet]
  constructor
  · rintro (rfl | ⟨i, rfl⟩)
    · exact ⟨j, _, by rw [ite_eq_left rfl]; exact Or.inr rfl, rfl⟩
    · refine ⟨i, _, ?_, rfl⟩
      by_cases hi : i = j
      · rw [ite_eq_left hi, ite_eq_left hi]
        exact Or.inl rfl
      · rw [ite_eq_right hi, ite_eq_right hi]
        rfl
  · rintro ⟨i, t, ht, rfl⟩
    by_cases hi : i = j
    · subst hi
      rw [ite_eq_left rfl] at ht
      rcases ht with rfl | rfl
      · exact Or.inr ⟨i, by rw [ite_eq_left rfl]⟩
      · exact Or.inl rfl
    · rw [ite_eq_right hi] at ht
      exact Or.inr ⟨i, by rw [ite_eq_right hi, ht]⟩

theorem continuous_half [T1Space X] {J : Fin m → ℝ → X} (hJ : ∀ j, Continuous (J j)) (j : Fin m) :
    Continuous fun p : ℝ × (Fin m → ℝ) ↦ half J j p.1 p.2 := by
  refine continuous_tuple.comp (continuous_pi fun k ↦ ?_)
  induction k using Fin.cases with
  | zero =>
    exact (hJ j).comp (((continuous_apply j).comp continuous_snd).add continuous_fst)
  | succ i =>
    simp only [Fin.cons_succ]
    refine (hJ i).comp ?_
    by_cases hi : i = j
    · simp only [ite_eq_left hi]
      fun_prop
    · simp only [ite_eq_right hi]
      fun_prop

theorem halfSet_zero (j : Fin m) (u : Fin m → ℝ) : halfSet j 0 u = fun i ↦ {u i} := by
  funext i
  by_cases hi : i = j <;> simp [halfSet, hi]

/-- Two numbers are determined by the set of their sum and difference. -/
theorem pair_eq {a s b t : ℝ} (hs : 0 ≤ s) (ht : 0 ≤ t)
    (h : ({a - s, a + s} : Set ℝ) = {b - t, b + t}) : a = b ∧ s = t := by
  rcases pair_eq_pair_iff.1 h with ⟨h1, h2⟩ | ⟨h1, h2⟩ <;> constructor <;> linarith

public theorem half_injective [T1Space X] {J : Fin m → ℝ → X} {x : Fin m → X}
    (h : IsArcSystem J x) {i j : Fin m} {s t : ℝ} {u v : Fin m → ℝ} (hs : 0 ≤ s) (ht : 0 ≤ t)
    (hst : half J i s u = half J j t v) : u = v ∧ s = t ∧ (i = j ∨ s = 0) := by
  have h1 := congrArg pts hst
  rw [pts_half, pts_half] at h1
  have h2 := congrFun (h.spread_injective h1)
  by_cases hij : i = j
  · subst hij
    have h3 := h2 i
    rw [halfSet_self, halfSet_self] at h3
    obtain ⟨h4, h5⟩ := pair_eq hs ht h3
    refine ⟨funext fun l ↦ ?_, h5, Or.inl rfl⟩
    by_cases hl : l = i
    · rw [hl, h4]
    · have h6 := h2 l
      simp only [halfSet] at h6
      rw [ite_eq_right hl, ite_eq_right hl] at h6
      exact singleton_injective h6
  · have h3 := h2 i
    have h4 := h2 j
    rw [halfSet_self, halfSet_of_ne hij] at h3
    rw [halfSet_self, halfSet_of_ne (Ne.symm hij)] at h4
    have hs0 : s = 0 := by
      have h5 : u i - s = v i := h3.subset (Or.inl rfl)
      have h6 : u i + s = v i := h3.subset (Or.inr rfl)
      linarith
    have ht0 : t = 0 := by
      have h5 : v j - t = u j := h4.symm.subset (Or.inl rfl)
      have h6 : v j + t = u j := h4.symm.subset (Or.inr rfl)
      linarith
    subst hs0 ht0
    rw [halfSet_zero, halfSet_zero] at h2
    exact ⟨funext fun l ↦ singleton_injective (h2 l), rfl, Or.inr rfl⟩

theorem half_zero [T1Space X] (J : Fin m → ℝ → X) (i j : Fin m) (u : Fin m → ℝ) :
    half J i 0 u = half J j 0 u :=
  pts_injective (by rw [pts_half, pts_half, halfSet_zero, halfSet_zero])

/-- The cell formed by the half cells `half J i` and `half J j`. -/
@[expose] public noncomputable def dblCell [T1Space X] (J : Fin m → ℝ → X) (i j : Fin m)
    (z : Fin (m + 1) → ℝ) : SymmetricProductSpace X (m + 1) :=
  if 0 ≤ z 0 then half J i (z 0) fun l ↦ z l.succ else half J j (-z 0) fun l ↦ z l.succ

public theorem dblCell_of_nonneg [T1Space X] {J : Fin m → ℝ → X} {i j : Fin m}
    {z : Fin (m + 1) → ℝ} (hz : 0 ≤ z 0) :
    dblCell J i j z = half J i (z 0) fun l ↦ z l.succ := ite_eq_left hz

public theorem dblCell_of_nonpos [T1Space X] {J : Fin m → ℝ → X} {i j : Fin m}
    {z : Fin (m + 1) → ℝ} (hz : z 0 ≤ 0) :
    dblCell J i j z = half J j (-z 0) fun l ↦ z l.succ := by
  rcases hz.eq_or_lt with h | h
  · rw [dblCell_of_nonneg h.ge, h, neg_zero]
    exact half_zero _ _ _ _
  · exact ite_eq_right h.not_ge

public theorem isCell_dblCell [T1Space X] {J : Fin m → ℝ → X} {x : Fin m → X}
    (h : IsArcSystem J x) {i j : Fin m} (hij : i ≠ j) {A : SymmetricProductSpace X (m + 1)}
    (hA : pts A = range x) : IsCell (dblCell J i j) A := by
  have hJ := fun j ↦ (h.arc j).continuous
  have ht : Continuous fun z : Fin (m + 1) → ℝ ↦ fun l : Fin m ↦ z l.succ := by fun_prop
  refine ⟨?_, fun z w hzw ↦ ?_, pts_injective ?_⟩
  · refine Continuous.if_le ((continuous_half hJ i).comp ((continuous_apply 0).prodMk ht))
      ((continuous_half hJ j).comp ((continuous_apply 0).neg.prodMk ht))
      continuous_const (continuous_apply 0) fun z hz ↦ ?_
    change half J i (z 0) _ = half J j (-z 0) _
    rw [← hz, neg_zero]
    exact half_zero _ _ _ _
  · have key : z 0 = w 0 ∧ (fun l : Fin m ↦ z l.succ) = fun l ↦ w l.succ := by
      rcases le_total 0 (z 0) with hz | hz <;> rcases le_total 0 (w 0) with hw | hw
      · rw [dblCell_of_nonneg hz, dblCell_of_nonneg hw] at hzw
        have h1 := half_injective h hz hw hzw
        exact ⟨h1.2.1, h1.1⟩
      · rw [dblCell_of_nonneg hz, dblCell_of_nonpos hw] at hzw
        have h1 := half_injective h hz (neg_nonneg.2 hw) hzw
        have h2 := h1.2.2.resolve_left hij
        exact ⟨by linarith [h1.2.1], h1.1⟩
      · rw [dblCell_of_nonpos hz, dblCell_of_nonneg hw] at hzw
        have h1 := half_injective h (neg_nonneg.2 hz) hw hzw
        have h2 := h1.2.2.resolve_left hij.symm
        exact ⟨by linarith [h1.2.1], h1.1⟩
      · rw [dblCell_of_nonpos hz, dblCell_of_nonpos hw] at hzw
        have h1 := half_injective h (neg_nonneg.2 hz) (neg_nonneg.2 hw) hzw
        exact ⟨neg_injective h1.2.1, h1.1⟩
    funext k
    induction k using Fin.cases with
    | zero => exact key.1
    | succ l => exact congrFun key.2 l
  · rw [dblCell_of_nonneg le_rfl, pts_half]
    simp only [Pi.zero_apply]
    rw [halfSet_zero, hA, spread]
    ext y
    simp only [image_singleton, mem_iUnion, mem_singleton_iff, mem_range, (h.arc _).zero, eq_comm]

/-- A set with at most `m + 1` points which lies in the union of `m` arcs and meets each arc is an
element of one of the half cells. -/
public theorem exists_half [T1Space X] {J : Fin m → ℝ → X} {x : Fin m → X} (h : IsArcSystem J x)
    (j₀ : Fin m) {B : SymmetricProductSpace X (m + 1)} (hB : pts B ⊆ ⋃ j, range (J j))
    (hBn : ∀ j, ∃ t, J j t ∈ pts B) {ε : ℝ} (hε : ∀ j t, J j t ∈ pts B → |t| < ε) :
    ∃ j s u, 0 ≤ s ∧ s < ε ∧ (∀ i, |u i| < ε) ∧ half J j s u = B := by
  choose u hu using hBn
  by_cases h1 : ∃ b ∈ pts B, b ∉ range fun j ↦ J j (u j)
  · obtain ⟨b, hb, hbu⟩ := h1
    obtain ⟨j, t, rfl⟩ := mem_iUnion.1 (hB hb)
    have htu : t ≠ u j := fun h2 ↦ hbu ⟨j, by dsimp only; rw [h2]⟩
    have h2 : range (Fin.cons (J j t) fun j ↦ J j (u j) : Fin (m + 1) → X) = pts B :=
      range_eq_pts (Fin.cons_injective_iff.2 ⟨hbu, fun i j hij ↦ h.disj _ _ _ _ hij⟩) fun i ↦ by
        induction i using Fin.cases with
        | zero => exact hb
        | succ l => exact hu l
    have h3 := abs_lt.1 (hε j t hb)
    have h4 := abs_lt.1 (hε j _ (hu j))
    refine ⟨j, |t - u j| / 2, Function.update u j ((t + u j) / 2), by positivity, ?_,
      fun i ↦ ?_, pts_injective ?_⟩
    · have : |t - u j| < 2 * ε := abs_lt.2 ⟨by linarith, by linarith⟩
      linarith
    · by_cases hi : i = j
      · subst hi
        rw [Function.update_self]
        exact abs_lt.2 ⟨by linarith, by linarith⟩
      · rw [Function.update_of_ne hi]
        exact hε i _ (hu i)
    · rw [pts_half, ← h2, Fin.range_cons, spread]
      ext y
      simp only [mem_iUnion, mem_insert_iff, mem_range, mem_image, halfSet]
      have hself : ({(t + u j) / 2 - |t - u j| / 2, (t + u j) / 2 + |t - u j| / 2} : Set ℝ) =
          {u j, t} := by
        rcases le_total (u j) t with h5 | h5
        · rw [abs_of_nonneg (sub_nonneg.2 h5)]
          congr 1
          · ring
          · congr 1
            ring
        · rw [abs_of_nonpos (sub_nonpos.2 h5), pair_comm]
          congr 1
          · ring
          · congr 1
            ring
      constructor
      · rintro ⟨i, r, hr, rfl⟩
        by_cases hi : i = j
        · subst hi
          rw [ite_eq_left rfl, Function.update_self, hself] at hr
          rcases hr with rfl | rfl
          · exact Or.inr ⟨i, rfl⟩
          · exact Or.inl rfl
        · rw [ite_eq_right hi, Function.update_of_ne hi] at hr
          exact Or.inr ⟨i, by rw [hr]⟩
      · rintro (rfl | ⟨i, rfl⟩)
        · exact ⟨j, t, by rw [ite_eq_left rfl, Function.update_self, hself]; exact Or.inr rfl, rfl⟩
        · refine ⟨i, u i, ?_, rfl⟩
          by_cases hi : i = j
          · subst hi
            rw [ite_eq_left rfl, Function.update_self, hself]
            exact Or.inl rfl
          · rw [ite_eq_right hi, Function.update_of_ne hi]
            rfl
  · push Not at h1
    refine ⟨j₀, 0, u, le_rfl, (abs_nonneg _).trans_lt (hε j₀ _ (hu j₀)), fun i ↦ hε i _ (hu i),
      pts_injective ?_⟩
    rw [pts_half, halfSet_zero, spread]
    refine Subset.antisymm ?_ fun b hb ↦ ?_
    · refine iUnion_subset fun i ↦ ?_
      rw [image_singleton, singleton_subset_iff]
      exact hu i
    · obtain ⟨i, rfl⟩ := h1 b hb
      exact mem_iUnion.2 ⟨i, u i, rfl, rfl⟩

end TopologyByExample.OpenProblems.Resolved.SymmetricProducts
