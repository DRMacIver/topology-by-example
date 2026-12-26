/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module


public import TopologyByExample.OpenProblems.Opit1SetTheoretic
import TopologyByExample.Theorems.SparseTwin007
import TopologyByExample.OpenProblems.Resolved.GenericReals

/-!
# A Tychonoff space whose nontrivial connected sets are the cofinite sets

Under the continuum hypothesis there is an infinite completely regular Hausdorff space in which a
set with at least two points is connected if and only if its complement is finite. The space is a
set of `ℵ₁` generic points in the product `ℝ ^ ω₁`. S. Watson asked for such a space.

A separation of a cofinite subset gives two disjoint open sets of the product which depend on
countably many coordinates. We choose points of the two sets which agree from some coordinate on,
with that coordinate least possible, and a point of the space which vanishes at the last coordinate
where they differ gives a contradiction.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/


public section

open Set Topology
open scoped Cardinal

namespace TopologyByExample.OpenProblems.Resolved.TychonoffCofinite

section Product

variable {I : Type}

/-- The set `P` depends only on the coordinates in `A`. -/
private def Determined (A : Set I) (P : Set (I → ℝ)) : Prop :=
  ∀ y ∈ P, ∀ z : I → ℝ, (∀ i ∈ A, z i = y i) → z ∈ P

private theorem exists_box {P : Set (I → ℝ)} (hP : IsOpen P) {p : I → ℝ} (hp : p ∈ P) :
    ∃ (J : Finset I) (ε : ℝ), 0 < ε ∧ ∀ z : I → ℝ, (∀ i ∈ J, |z i - p i| < ε) → z ∈ P := by
  classical
  obtain ⟨J, u, hu, hsub⟩ := isOpen_pi_iff.1 hP p hp
  have h1 (i : I) : ∃ ε > 0, i ∈ J → Metric.ball (p i) ε ⊆ u i := by
    by_cases hi : i ∈ J
    · obtain ⟨ε, hε, h⟩ := Metric.isOpen_iff.1 (hu i hi).1 _ (hu i hi).2
      exact ⟨ε, hε, fun _ ↦ h⟩
    · exact ⟨1, one_pos, fun h ↦ (hi h).elim⟩
  choose ε hε h1 using h1
  rcases J.eq_empty_or_nonempty with rfl | hJ
  · exact ⟨∅, 1, one_pos, fun z _ ↦ hsub (by simp)⟩
  · refine ⟨J, J.inf' hJ ε, (Finset.lt_inf'_iff _).2 fun i _ ↦ hε i, fun z hz ↦ hsub fun i hi ↦ ?_⟩
    refine h1 i hi (Metric.mem_ball.2 ?_)
    rw [Real.dist_eq]
    exact (hz i hi).trans_le (Finset.inf'_le _ hi)

private theorem isOpen_box (J : Finset I) (ε : ℝ) (p : I → ℝ) :
    IsOpen {z : I → ℝ | ∀ i ∈ J, |z i - p i| < ε} := by
  have h : {z : I → ℝ | ∀ i ∈ J, |z i - p i| < ε} = ⋂ i ∈ J, {z | |z i - p i| < ε} := by
    ext z
    simp
  rw [h]
  exact isOpen_biInter_finset fun i _ ↦
    isOpen_lt ((continuous_apply i).sub continuous_const).abs continuous_const

private theorem Determined.closure {A : Set I} {P : Set (I → ℝ)} (h : Determined A P) :
    Determined A (closure P) := by
  classical
  intro y hy z hz
  let T : (I → ℝ) → I → ℝ := fun w i ↦ if i ∈ A then w i else z i
  have hT : Continuous T := continuous_pi fun i ↦ by
    by_cases hi : i ∈ A
    · simpa [T, hi] using continuous_apply i
    · simpa [T, hi] using continuous_const
  have h1 : T y = z := funext fun i ↦ by
    by_cases hi : i ∈ A
    · simp [T, hi, hz i hi]
    · simp [T, hi]
  rw [← h1]
  refine map_mem_closure hT hy fun w hw ↦ h w hw _ fun i hi ↦ ?_
  simp [T, hi]

private theorem Determined.compl {A : Set I} {P : Set (I → ℝ)} (h : Determined A P) :
    Determined A Pᶜ :=
  fun y hy z hz hzP ↦ hy (h z hzP y fun i hi ↦ (hz i hi).symm)

/-- An open set has a dense open subset which depends on countably many coordinates. -/
private theorem exists_determined [TopologicalSpace.SeparableSpace (I → ℝ)] {P : Set (I → ℝ)}
    (hP : IsOpen P) :
    ∃ (A : Set I) (P₀ : Set (I → ℝ)), A.Countable ∧ IsOpen P₀ ∧ P₀ ⊆ P ∧ P ⊆ closure P₀ ∧
      Determined A P₀ := by
  obtain ⟨D, hDc, hD⟩ := TopologicalSpace.exists_countable_dense (I → ℝ)
  have h1 (d : I → ℝ) : ∃ (J : Finset I) (ε : ℝ), 0 < ε ∧
      (d ∈ P → ∀ z : I → ℝ, (∀ i ∈ J, |z i - d i| < ε) → z ∈ P) := by
    by_cases hd : d ∈ P
    · obtain ⟨J, ε, hε, h⟩ := exists_box hP hd
      exact ⟨J, ε, hε, fun _ ↦ h⟩
    · exact ⟨∅, 1, one_pos, fun h ↦ (hd h).elim⟩
  choose J ε hε h1 using h1
  refine ⟨⋃ d ∈ D ∩ P, (J d : Set I), ⋃ d ∈ D ∩ P, {z | ∀ i ∈ J d, |z i - d i| < ε d},
    (hDc.mono inter_subset_left).biUnion fun d _ ↦ (J d).countable_toSet,
    isOpen_biUnion fun d _ ↦ isOpen_box _ _ _, iUnion₂_subset fun d hd ↦ h1 d hd.2, ?_, ?_⟩
  · refine (hD.open_subset_closure_inter hP).trans (closure_mono fun d hd ↦ ?_)
    exact mem_biUnion (x := d) ⟨hd.2, hd.1⟩ fun i _ ↦ by simpa using hε d
  · intro y hy z hz
    obtain ⟨d, hd, hyd⟩ := mem_iUnion₂.1 hy
    refine mem_biUnion hd fun i hi ↦ ?_
    rw [hz i (mem_biUnion hd hi)]
    exact hyd i hi

/-- Disjoint open sets which cover a dense set lie in disjoint open sets which depend on countably
many coordinates. -/
private theorem exists_separation [TopologicalSpace.SeparableSpace (I → ℝ)] {C P Q : Set (I → ℝ)}
    (hC : Dense C) (hP : IsOpen P) (hQ : IsOpen Q) (hCPQ : C ⊆ P ∪ Q) (hPQ : Disjoint P Q) :
    ∃ (A : Set I) (P' Q' : Set (I → ℝ)), A.Countable ∧ IsOpen P' ∧ IsOpen Q' ∧ P ⊆ P' ∧ Q ⊆ Q' ∧
      Disjoint P' Q' ∧ Determined A P' ∧ Determined A Q' := by
  obtain ⟨A, P₀, hA, hP₀, hP₁, hP₂, hAP⟩ := exists_determined hP
  obtain ⟨B, Q₀, hB, hQ₀, hQ₁, hQ₂, hBQ⟩ := exists_determined hQ
  refine ⟨A ∪ B, (closure Q₀)ᶜ, (closure P₀)ᶜ, hA.union hB, isClosed_closure.isOpen_compl,
    isClosed_closure.isOpen_compl, ?_, ?_, ?_, ?_, ?_⟩
  · exact subset_compl_iff_disjoint_right.2 ((hPQ.mono_right hQ₁).closure_right hP)
  · exact subset_compl_iff_disjoint_right.2 ((hPQ.symm.mono_right hP₁).closure_right hQ)
  · refine disjoint_iff_inter_eq_empty.2 (not_nonempty_iff_eq_empty.1 fun h ↦ ?_)
    obtain ⟨y, hy, hyC⟩ := hC.inter_open_nonempty _
      (isClosed_closure.isOpen_compl.inter isClosed_closure.isOpen_compl) h
    rcases hCPQ hyC with h1 | h1
    · exact hy.2 (hP₂ h1)
    · exact hy.1 (hQ₂ h1)
  · exact fun y hy z hz ↦ hBQ.closure.compl y hy z fun i hi ↦ hz i (Or.inr hi)
  · exact fun y hy z hz ↦ hAP.closure.compl y hy z fun i hi ↦ hz i (Or.inl hi)

variable [LinearOrder I]

/-- Two sets have no points which agree from the coordinate `j` on. -/
private def Apart (j : I) (P Q : Set (I → ℝ)) : Prop :=
  ∀ p ∈ P, ∀ q ∈ Q, ¬ ∀ i, j ≤ i → p i = q i

private theorem Apart.symm {j : I} {P Q : Set (I → ℝ)} (h : Apart j P Q) : Apart j Q P :=
  fun q hq p hp hpq ↦ h p hp q hq fun i hi ↦ (hpq i hi).symm

private theorem isOpen_line {P : Set (I → ℝ)} (hP : IsOpen P) (j : I) (q : I → ℝ) :
    IsOpen {r : ℝ | ∃ z ∈ P, z j = r ∧ ∀ i, j < i → z i = q i} := by
  refine isOpen_iff_mem_nhds.2 ?_
  rintro r ⟨z, hz, rfl, hzq⟩
  have h1 : Continuous fun r : ℝ ↦ Function.update z j r := continuous_const.update j continuous_id
  have h2 : (fun r : ℝ ↦ Function.update z j r) ⁻¹' P ∈ 𝓝 (z j) :=
    (hP.preimage h1).mem_nhds (by simpa using hz)
  filter_upwards [h2] with r hr
  exact ⟨_, hr, Function.update_self _ _ _, fun i hi ↦
    (Function.update_of_ne hi.ne' _ _).trans (hzq i hi)⟩

/-- A point of `Q` can be moved along the coordinate `j` as long as the sign does not change. -/
private theorem exists_line {P Q : Set (I → ℝ)} (hP : IsOpen P) (hQ : IsOpen Q)
    (hPQ : ∀ y : I → ℝ, (∀ i, y i ≠ 0) → y ∈ P ∪ Q) {j : I} (hj : Apart j P Q) {q : I → ℝ}
    (hq : q ∈ Q) (hq0 : ∀ i, q i ≠ 0) {r : ℝ} (hr : 0 < r * q j) :
    ∃ z ∈ Q, z j = r ∧ ∀ i, j < i → z i = q i := by
  have key (S : Set ℝ) (hS : IsPreconnected S) (hS0 : ∀ r ∈ S, r ≠ 0) (h1 : q j ∈ S)
      (h2 : r ∈ S) : ∃ z ∈ Q, z j = r ∧ ∀ i, j < i → z i = q i := by
    have hcov : S ⊆ {r : ℝ | ∃ z ∈ P, z j = r ∧ ∀ i, j < i → z i = q i} ∪
        {r : ℝ | ∃ z ∈ Q, z j = r ∧ ∀ i, j < i → z i = q i} := by
      intro r hr
      have h3 : ∀ i, Function.update q j r i ≠ 0 := by
        intro i
        by_cases hi : i = j
        · rw [hi, Function.update_self]
          exact hS0 r hr
        · rw [Function.update_of_ne hi]
          exact hq0 i
      have h4 : ∀ i, j < i → Function.update q j r i = q i :=
        fun i hi ↦ Function.update_of_ne hi.ne' _ _
      exact (hPQ _ h3).imp (fun h ↦ ⟨_, h, Function.update_self _ _ _, h4⟩)
        fun h ↦ ⟨_, h, Function.update_self _ _ _, h4⟩
    rcases hcov h2 with h3 | h3
    · obtain ⟨r', -, ⟨z, hz, hzj, hz'⟩, ⟨w, hw, hwj, hw'⟩⟩ := hS _ _ (isOpen_line hP j q)
        (isOpen_line hQ j q) hcov ⟨r, h2, h3⟩ ⟨q j, h1, q, hq, rfl, fun _ _ ↦ rfl⟩
      refine (hj z hz w hw fun i hi ↦ ?_).elim
      rcases hi.eq_or_lt with rfl | hi
      · rw [hzj, hwj]
      · rw [hz' i hi, hw' i hi]
    · exact h3
  rcases lt_or_gt_of_ne (hq0 j) with h | h
  · exact key (Iio 0) isPreconnected_Iio (fun r hr ↦ (mem_Iio.1 hr).ne) h
      (mem_Iio.2 (neg_of_mul_pos_left hr h.le))
  · exact key (Ioi 0) isPreconnected_Ioi (fun r hr ↦ (mem_Ioi.1 hr).ne') h
      (mem_Ioi.2 (pos_of_mul_pos_left hr h.le))

/-- Replace the zero values of a function by `δ`. -/
private noncomputable def pert (δ : ℝ) (y : I → ℝ) (i : I) : ℝ := if y i = 0 then δ else y i

omit [LinearOrder I] in
private theorem pert_ne {δ : ℝ} (hδ : δ ≠ 0) (y : I → ℝ) (i : I) : pert δ y i ≠ 0 := by
  unfold pert
  split_ifs with h
  · exact hδ
  · exact h

omit [LinearOrder I] in
private theorem abs_pert_sub {δ : ℝ} (hδ : 0 < δ) (y : I → ℝ) (i : I) : |pert δ y i - y i| ≤ δ := by
  unfold pert
  split_ifs with h
  · rw [h, sub_zero, abs_of_pos hδ]
  · rw [sub_self, abs_zero]
    exact hδ.le

/-- A point of `P` which vanishes at `j` and is close to `q` at the coordinates after `j`. -/
private theorem not_zero {P Q : Set (I → ℝ)} (hP : IsOpen P) (hQ : IsOpen Q)
    (hPQ : ∀ y : I → ℝ, (∀ i, y i ≠ 0) → y ∈ P ∪ Q) {j : I} (hj : Apart j P Q) {q : I → ℝ}
    (hq0 : ∀ i, q i ≠ 0) {J : Finset I} {ε : ℝ} (hε : 0 < ε)
    (hJ : ∀ z : I → ℝ, (∀ i ∈ J, |z i - q i| < ε) → z ∈ Q) {e : I → ℝ} (heP : e ∈ P)
    (hej : e j = 0) (he : ∀ i ∈ J, j < i → |e i - q i| < ε / 2) : False := by
  obtain ⟨J', ε', hε', hJ'⟩ := exists_box hP heP
  obtain ⟨δ, hδ, hδ'⟩ := exists_between (lt_min (half_pos hε) hε')
  obtain ⟨hδ1, hδ2⟩ := lt_min_iff.1 hδ'
  let q' : I → ℝ := fun i ↦ if i ≤ j then q i else pert δ e i
  have hq'j : q' j = q j := ite_eq_left le_rfl
  have hq'i {i} (hi : j < i) : q' i = pert δ e i := ite_eq_right (not_le.2 hi)
  have hq' : q' ∈ Q := hJ q' fun i hi ↦ by
    by_cases hij : i ≤ j
    · have h1 : q' i = q i := ite_eq_left hij
      rw [h1, sub_self, abs_zero]
      exact hε
    · rw [hq'i (not_le.1 hij)]
      have h1 := abs_pert_sub hδ e i
      have h2 := he i hi (not_le.1 hij)
      have h3 := abs_sub_le (pert δ e i) (e i) (q i)
      linarith
  have hq'0 (i) : q' i ≠ 0 := by
    dsimp only [q']
    split_ifs
    · exact hq0 i
    · exact pert_ne hδ.ne' e i
  obtain ⟨r, hr, hrε⟩ : ∃ r : ℝ, 0 < r * q' j ∧ |r| < ε' := by
    rw [hq'j]
    rcases lt_or_gt_of_ne (hq0 j) with h | h
    · exact ⟨-δ, mul_pos_of_neg_of_neg (neg_neg_of_pos hδ) h, by
        rwa [abs_neg, abs_of_pos hδ]⟩
    · exact ⟨δ, mul_pos hδ h, by rwa [abs_of_pos hδ]⟩
  obtain ⟨z, hz, hzj, hzi⟩ := exists_line hP hQ hPQ hj hq' hq'0 hr
  let p : I → ℝ := fun i ↦ if i < j then e i else z i
  have hp : p ∈ P := hJ' p fun i _ ↦ by
    rcases lt_trichotomy i j with h | rfl | h
    · have h1 : p i = e i := ite_eq_left h
      rw [h1, sub_self, abs_zero]
      exact hε'
    · have h1 : p i = z i := ite_eq_right (lt_irrefl i)
      rwa [h1, hzj, hej, sub_zero]
    · have h1 : p i = z i := ite_eq_right h.not_gt
      rw [h1, hzi i h, hq'i h]
      exact (abs_pert_sub hδ e i).trans_lt hδ2
  exact hj p hp z hz fun i hi ↦ ite_eq_right hi.not_gt

/-- Disjoint open sets which depend on the coordinates below `α` cannot contain all functions
without zeros together with sufficiently many functions with a zero. -/
private theorem no_separation [WellFoundedLT I] {P Q : Set (I → ℝ)} (hP : IsOpen P) (hQ : IsOpen Q)
    (hdis : Disjoint P Q) (hPne : P.Nonempty) (hQne : Q.Nonempty) {α : I}
    (hαQ : Determined (Iio α) Q)
    (hPQ : ∀ y : I → ℝ, (∀ i, y i ≠ 0) → y ∈ P ∪ Q)
    (hzero : ∀ j, ∀ J : Finset I, (∀ i ∈ J, j < i) → ∀ (t : I → ℝ) (ε : ℝ), 0 < ε →
      ∃ e ∈ P ∪ Q, e j = 0 ∧ ∀ i ∈ J, |e i - t i| < ε) : False := by
  classical
  let R : Set I := {β | ∃ p ∈ P, ∃ q ∈ Q, ∀ i, β ≤ i → p i = q i}
  have hR : R.Nonempty := by
    obtain ⟨p, hp⟩ := hPne
    obtain ⟨q, hq⟩ := hQne
    refine ⟨α, p, hp, fun i ↦ if i < α then q i else p i, hαQ q hq _ fun i hi ↦ ite_eq_left hi,
      fun i hi ↦ ?_⟩
    exact (ite_eq_right hi.not_gt).symm
  obtain ⟨β, ⟨p, hp, q, hq, hpq⟩, hmin⟩ := WellFounded.has_min
    (wellFounded_lt : WellFounded ((· < ·) : I → I → Prop)) R hR
  obtain ⟨Jp, εp, hεp, hJp⟩ := exists_box hP hp
  obtain ⟨Jq, εq, hεq, hJq⟩ := exists_box hQ hq
  let J := (Jp ∪ Jq).filter (· < β)
  have hJne : J.Nonempty := by
    by_contra h
    refine disjoint_left.1 hdis hp (hJq p fun i hi ↦ ?_)
    have h1 : ¬ i < β := fun h1 ↦ h ⟨i, Finset.mem_filter.2 ⟨Finset.mem_union_right _ hi, h1⟩⟩
    rw [hpq i (not_lt.1 h1), sub_self, abs_zero]
    exact hεq
  obtain ⟨j, hjJ, hjmax⟩ := J.exists_max_image id hJne
  have hjβ : j < β := (Finset.mem_filter.1 hjJ).2
  have hap : Apart j P Q := fun p hp q hq h ↦ hmin j ⟨p, hp, q, hq, h⟩ hjβ
  have hgap {i} (hi : i ∈ Jp ∪ Jq) (h1 : j < i) : β ≤ i := by
    by_contra h2
    exact (hjmax i (Finset.mem_filter.2 ⟨hi, not_le.1 h2⟩)).not_gt h1
  obtain ⟨δ, hδ, hδ'⟩ := exists_between (lt_min hεp hεq)
  obtain ⟨hδp, hδq⟩ := lt_min_iff.1 hδ'
  let p' : I → ℝ := fun i ↦ if i ≤ j then pert δ p i else pert δ q i
  have hp'0 (i) : p' i ≠ 0 := by
    dsimp only [p']
    split_ifs
    · exact pert_ne hδ.ne' p i
    · exact pert_ne hδ.ne' q i
  have hp' : p' ∈ P := hJp p' fun i hi ↦ by
    by_cases hij : i ≤ j
    · have h1 : p' i = pert δ p i := ite_eq_left hij
      rw [h1]
      exact (abs_pert_sub hδ p i).trans_lt hδp
    · have h1 : p' i = pert δ q i := ite_eq_right hij
      rw [h1, hpq i (hgap (Finset.mem_union_left _ hi) (not_le.1 hij))]
      exact (abs_pert_sub hδ q i).trans_lt hδp
  have hq' : pert δ q ∈ Q := hJq _ fun i _ ↦ (abs_pert_sub hδ q i).trans_lt hδq
  have hpq' {i} (hi : j < i) : p' i = pert δ q i := ite_eq_right (not_le.2 hi)
  obtain ⟨J₁, ε₁, hε₁, hJ₁⟩ := exists_box hP hp'
  obtain ⟨J₂, ε₂, hε₂, hJ₂⟩ := exists_box hQ hq'
  obtain ⟨e, he, hej, hei⟩ := hzero j ((J₁ ∪ J₂).filter (j < ·))
    (fun i hi ↦ (Finset.mem_filter.1 hi).2) (pert δ q) (min (ε₁ / 2) (ε₂ / 2))
    (lt_min (half_pos hε₁) (half_pos hε₂))
  rcases he with he | he
  · refine not_zero hP hQ hPQ hap (pert_ne hδ.ne' q) hε₂ hJ₂ he hej fun i hi hij ↦ ?_
    exact (hei i (Finset.mem_filter.2 ⟨Finset.mem_union_right _ hi, hij⟩)).trans_le
      (min_le_right _ _)
  · refine not_zero hQ hP (fun y hy ↦ (hPQ y hy).symm) hap.symm hp'0 hε₁ hJ₁ he hej
      fun i hi hij ↦ ?_
    rw [hpq' hij]
    exact (hei i (Finset.mem_filter.2 ⟨Finset.mem_union_left _ hi, hij⟩)).trans_le
      (min_le_left _ _)

end Product

/-- The set of countable ordinals. -/
local notation "Ω₁" => OrdinalCombinatorics.OmegaOne

private theorem separable (hCH : 𝔠 = (ℵ₁ : Cardinal.{0})) :
    TopologicalSpace.SeparableSpace (Ω₁ → ℝ) := by
  have h1 : #Ω₁ = #(ℕ → Bool) := by
    have h2 : #(ℕ → Bool) = 𝔠 := by simp
    rw [h2, hCH]
    change #(RudinDowker.Index 0) = _
    rw [RudinDowker.cardinal_index, Nat.cast_zero, zero_add]
  obtain ⟨φ⟩ := Cardinal.eq.1 h1
  exact Solutions.CompactAbelian.separableSpace_pi_of_injective φ φ.injective

/-- Under the continuum hypothesis some infinite completely regular Hausdorff space has exactly the
cofinite sets as its connected sets with at least two points. -/
theorem op2577_of_ch (hCH : 𝔠 = (ℵ₁ : Cardinal.{0})) :
    Opit1SetTheoretic.WatsonTychonoffConnectedSubsetsExactlyCofinite := by
  classical
  obtain ⟨x, ha, hb, hc⟩ := GenericReals.exists_points hCH
  have hsep := separable hCH
  have hinfΩ : Infinite Ω₁ := by
    refine Cardinal.aleph0_le_mk_iff.1 ?_
    change _ ≤ #(RudinDowker.Index 0)
    rw [RudinDowker.cardinal_index, Nat.cast_zero, zero_add]
    exact Cardinal.aleph0_le_aleph 1
  have hx : Function.Injective x := by
    intro a b hab
    by_contra hne
    obtain ⟨j, h1, h2, -⟩ := ha {a, b}ᶜ (toFinite {a, b}).infinite_compl a b hne (by simp)
      (by simp)
    rw [hab] at h1
    exact lt_asymm h1 h2
  refine ⟨range x, inferInstance, (infinite_range_of_injective hx).to_subtype, inferInstance,
    fun S hS ↦ ⟨fun hconn ↦ ?_, fun hfin ↦ ⟨hS.nonempty, ?_⟩⟩⟩
  · by_contra hinf
    obtain ⟨⟨_, a, rfl⟩, haS, ⟨_, b, rfl⟩, hbS, hab⟩ := hS
    let E : Set Ω₁ := {ξ | (⟨x ξ, ξ, rfl⟩ : range x) ∉ S}
    have hE : E.Infinite := by
      refine fun h ↦ hinf ((h.image fun ξ ↦ (⟨x ξ, ξ, rfl⟩ : range x)).subset ?_)
      rintro ⟨_, ξ, rfl⟩ hξ
      exact ⟨ξ, hξ, rfl⟩
    obtain ⟨j, h1, h2, h3⟩ := ha E hE a b (fun h ↦ hab (by subst h; rfl)) (fun h ↦ h haS)
      fun h ↦ h hbS
    have h4 : Continuous fun y : range x ↦ y.val j :=
      (continuous_apply j).comp continuous_subtypeVal
    obtain ⟨⟨_, ξ, rfl⟩, hξ, h0⟩ := hconn.isPreconnected.intermediate_value haS hbS
      h4.continuousOn (mem_Icc.2 ⟨h1.le, h2.le⟩)
    exact h3 ξ h0 hξ
  · refine IsInducing.subtypeVal.isPreconnected_image.1 ?_
    let F : Set Ω₁ := {ξ | (⟨x ξ, ξ, rfl⟩ : range x) ∉ S}
    have hF : F.Finite := hfin.preimage
      (f := fun ξ ↦ (⟨x ξ, ξ, rfl⟩ : range x)) fun ξ _ ξ' _ h ↦ hx (congrArg Subtype.val h)
    have hFS {ξ} (hξ : ξ ∉ F) : x ξ ∈ Subtype.val '' S := ⟨_, not_not.1 hξ, rfl⟩
    have hmatch (α) (y : Ω₁ → ℝ) (hy : ∀ i, y i ≠ 0) :
        ∃ z ∈ Subtype.val '' S, ∀ i < α, z i = y i := by
      obtain ⟨ξ, hξ, hξF⟩ := ((hc α y hy).sdiff hF).nonempty
      exact ⟨x ξ, hFS hξF, hξ⟩
    have hdense : Dense (Subtype.val '' S : Set (Ω₁ → ℝ)) := by
      refine dense_iff_inter_open.2 fun U hU ⟨y, hy⟩ ↦ ?_
      obtain ⟨J, ε, hε, hJ⟩ := exists_box hU hy
      obtain ⟨α, hα⟩ := OrdinalCombinatorics.exists_bound_of_countable J.countable_toSet
      obtain ⟨z, hz, hzy⟩ := hmatch α (pert (ε / 2) y) (pert_ne (half_pos hε).ne' y)
      refine ⟨z, hJ z fun i hi ↦ ?_, hz⟩
      rw [hzy i (hα hi)]
      exact (abs_pert_sub (half_pos hε) y i).trans_lt (half_lt_self hε)
    intro P Q hP hQ hcov hPne hQne
    by_contra hne
    have hdis : Disjoint P Q := by
      refine disjoint_iff_inter_eq_empty.2 (not_nonempty_iff_eq_empty.1 fun h ↦ hne ?_)
      obtain ⟨y, hy, hyC⟩ := hdense.inter_open_nonempty _ (hP.inter hQ) h
      exact ⟨y, hyC, hy⟩
    obtain ⟨A, P', Q', hA, hP', hQ', hPP', hQQ', hdis', hAP, hAQ⟩ :=
      exists_separation hdense hP hQ hcov hdis
    obtain ⟨α, hα⟩ := OrdinalCombinatorics.exists_bound_of_countable hA
    have hcov' : Subtype.val '' S ⊆ P' ∪ Q' := hcov.trans (union_subset_union hPP' hQQ')
    refine no_separation hP' hQ' hdis' (hPne.mono (inter_subset_right.trans hPP'))
      (hQne.mono (inter_subset_right.trans hQQ')) (α := α)
      (fun y hy z hz ↦ hAQ y hy z fun i hi ↦ hz i (hα hi)) (fun y hy ↦ ?_)
      fun j J hJ t ε hε ↦ ?_
    · obtain ⟨z, hz, hzy⟩ := hmatch α y hy
      exact (hcov' hz).imp (fun h ↦ hAP z h y fun i hi ↦ (hzy i (hα hi)).symm)
        fun h ↦ hAQ z h y fun i hi ↦ (hzy i (hα hi)).symm
    · obtain ⟨ξ, hξ, hξF⟩ := ((hb j J hJ t ε hε).sdiff hF).nonempty
      exact ⟨x ξ, hcov' (hFS hξF), hξ.1, hξ.2⟩

end TopologyByExample.OpenProblems.Resolved.TychonoffCofinite
