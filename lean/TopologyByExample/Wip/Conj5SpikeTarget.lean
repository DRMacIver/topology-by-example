/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import Mathlib.Analysis.SpecificLimits.Basic
public import TopologyByExample.Theorems.Polish.Bundle01

/-!
# A Polish hedgehog with countably many axes

A point records its nonnegative coordinates and their supremum, with at most one
nonzero coordinate. The supremum condition is Gδ. For a nonempty index set, the height
coordinate controls all axes near the common origin. Every subset of the unit
endpoints is closed.

This file was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample.Conj5Spikes

/-- The realization of the hedgehog in the product of coordinates and height. -/
def targetSet (ι : Type*) : Set ((ι → ℝ) × ℝ) :=
  {z | (∀ i, z.1 i ≤ z.2) ∧
    (∀ k : ℕ, ∃ i, z.2 < z.1 i + 1 / (k + 1 : ℝ)) ∧
    (∀ i, 0 ≤ z.1 i) ∧ ∀ i j, i ≠ j → z.1 i = 0 ∨ z.1 j = 0}

/-- The hedgehog with one nonnegative real axis for each index. -/
abbrev J (ι : Type*) := ↥(targetSet ι)

variable {ι : Type*}

private theorem isGδ_targetSet [Countable ι] : IsGδ (targetSet ι) := by
  have Hupper : IsClosed (⋂ i : ι, {z : (ι → ℝ) × ℝ | z.1 i ≤ z.2}) :=
    isClosed_iInter fun i ↦ isClosed_le ((continuous_apply i).comp continuous_fst) continuous_snd
  have Happrox : IsGδ (⋂ k : ℕ, ⋃ i : ι, {z : (ι → ℝ) × ℝ | z.2 < z.1 i + 1 / (k + 1 : ℝ)}) :=
    IsGδ.iInter_of_isOpen fun k ↦ isOpen_iUnion fun i ↦
      isOpen_lt continuous_snd (((continuous_apply i).comp continuous_fst).add_const _)
  have Hnonneg : IsClosed (⋂ i : ι, {z : (ι → ℝ) × ℝ | 0 ≤ z.1 i}) :=
    isClosed_iInter fun i ↦ isClosed_le continuous_const ((continuous_apply i).comp continuous_fst)
  have Haxes : IsClosed
      (⋂ i : ι, ⋂ j : ι, ⋂ _ : i ≠ j, {z : (ι → ℝ) × ℝ | z.1 i = 0} ∪ {z | z.1 j = 0}) :=
    isClosed_iInter fun i ↦ isClosed_iInter fun j ↦ isClosed_iInter fun _ ↦
      (isClosed_eq ((continuous_apply i).comp continuous_fst) continuous_const).union
        (isClosed_eq ((continuous_apply j).comp continuous_fst) continuous_const)
  convert Hupper.isGδ.inter (Happrox.inter (Hnonneg.isGδ.inter Haxes.isGδ)) using 1
  ext z
  simp only [targetSet, mem_ofPred_eq, mem_inter_iff, mem_iInter, mem_iUnion, mem_union]

instance [Countable ι] : PolishSpace (J ι) := isGδ_targetSet.polishSpace

/-- The coordinate of a hedgehog point on the specified axis. -/
def coord (i : ι) (z : J ι) : ℝ := z.val.1 i

/-- The supremum of the coordinates of a hedgehog point. -/
def height (z : J ι) : ℝ := z.val.2

/-- The axis coordinate is a continuous function. -/
theorem continuous_coord (i : ι) : Continuous (coord i : J ι → ℝ) :=
  (continuous_apply i).comp (continuous_fst.comp continuous_subtypeVal)

/-- The height coordinate is a continuous function. -/
theorem continuous_height : Continuous (height : J ι → ℝ) :=
  continuous_snd.comp continuous_subtypeVal

/-- The axes' coordinates determine the height and hence the point. -/
theorem coord_ext {x y : J ι} (h : ∀ i, coord i x = coord i y) : x = y := by
  have hle {z w : J ι} (he : ∀ i, coord i z = coord i w) : height z ≤ height w := by
    by_contra! hlt
    obtain ⟨k, hk⟩ := exists_nat_one_div_lt (sub_pos.mpr hlt)
    obtain ⟨i, hi⟩ := z.property.2.1 k
    change height z < coord i z + 1 / (k + 1 : ℝ) at hi
    have hw : coord i w ≤ height w := w.property.1 i
    rw [he i] at hi
    linarith
  exact Subtype.ext (Prod.ext (funext h) (le_antisymm (hle h) (hle fun i ↦ (h i).symm)))

/-- The point of the specified axis at the given height, clipped at zero. -/
noncomputable def axis (j : ι) (a : ℝ) : J ι := by
  classical
  refine ⟨(fun i ↦ if i = j then max a 0 else 0, max a 0), ?_, ?_, ?_, ?_⟩
  · intro i
    change (if i = j then max a 0 else 0) ≤ max a 0
    split
    · exact le_rfl
    · exact le_max_right _ _
  · intro k
    refine ⟨j, ?_⟩
    change max a 0 < (if j = j then max a 0 else 0) + 1 / (k + 1 : ℝ)
    have hk : 0 < 1 / (k + 1 : ℝ) := by positivity
    simpa using lt_add_of_pos_right (max a 0) hk
  · intro i
    change 0 ≤ (if i = j then max a 0 else 0)
    split
    · exact le_max_right _ _
    · exact le_rfl
  · intro i l hil
    by_cases hi : i = j
    · exact Or.inr (ite_eq_right (fun hl ↦ hil (hi.trans hl.symm)))
    · exact Or.inl (ite_eq_right hi)

/-- Every ray is parametrized continuously. -/
theorem continuous_axis (i : ι) : Continuous (axis i : ℝ → J ι) := by
  classical
  have hmax : Continuous (fun a : ℝ ↦ max a 0) := continuous_id.max continuous_const
  refine Continuous.subtype_mk ((continuous_pi fun j ↦ ?_).prodMk hmax) _
  by_cases hj : j = i
  · simpa [hj] using hmax
  · simpa [hj] using (continuous_const : Continuous (fun _ : ℝ ↦ (0 : ℝ)))

/-- At nonnegative height, only the specified coordinate of an axis point may be nonzero. -/
theorem coord_axis [DecidableEq ι] (i j : ι) (a : ℝ) (ha : 0 ≤ a) :
    coord i (axis j a) = if i = j then a else 0 := by
  classical
  by_cases h : i = j <;> simp [coord, axis, h, max_eq_left ha]

/-- The height of a point parametrized by a nonnegative real number. -/
theorem height_axis (i : ι) (a : ℝ) (ha : 0 ≤ a) : height (axis i a) = a :=
  max_eq_left ha

/-- All axes have the same origin. -/
theorem axis_zero (i j : ι) : axis i 0 = axis j 0 := by
  classical
  apply coord_ext
  intro k
  rw [coord_axis k i 0 le_rfl, coord_axis k j 0 le_rfl]
  simp

private theorem eq_axis_of_coord_pos {i : ι} {z : J ι} (h : 0 < coord i z) :
    z = axis i (coord i z) := by
  classical
  apply coord_ext
  intro j
  rw [coord_axis j i _ h.le]
  by_cases hj : j = i
  · simp [hj]
  · rw [ite_eq_right hj]
    exact (z.property.2.2.2 j i hj).resolve_right h.ne'

/-- An open neighborhood of the origin contains all sufficiently short initial axis segments. -/
theorem small_height {V : Set (J ι)} {i : ι} (ho : IsOpen V) (h : axis i 0 ∈ V) :
    ∃ ε : ℝ, 0 < ε ∧ ∀ (j : ι) (a : ℝ), 0 ≤ a → a < ε → axis j a ∈ V := by
  classical
  by_contra! hfail
  have hex (n : ℕ) : ∃ (j : ι) (a : ℝ), 0 ≤ a ∧ a < 1 / (n + 1 : ℝ) ∧ axis j a ∉ V :=
    hfail _ (by positivity)
  choose j a ha₀ ha₁ hnot using hex
  let seq (n : ℕ) := axis (j n) (a n)
  have ha : Tendsto a atTop (𝓝 0) :=
    squeeze_zero ha₀ (fun n ↦ (ha₁ n).le) tendsto_one_div_add_atTop_nhds_zero_nat
  have hheight : Tendsto (fun n ↦ height (seq n)) atTop (𝓝 (height (axis i 0))) := by
    simpa only [seq, height_axis, ha₀, le_rfl] using ha
  have hz (k : ι) : coord k (axis i 0) = 0 := by rw [coord_axis _ _ _ le_rfl]; simp
  have hcoord (k : ι) : Tendsto (fun n ↦ coord k (seq n)) atTop (𝓝 (coord k (axis i 0))) := by
    rw [hz k]
    refine squeeze_zero (fun n ↦ ?_) (fun n ↦ ?_) ha
    · rw [show coord k (seq n) = _ from coord_axis k (j n) (a n) (ha₀ n)]
      split
      · exact ha₀ n
      · exact le_rfl
    · rw [show coord k (seq n) = _ from coord_axis k (j n) (a n) (ha₀ n)]
      split
      · exact le_rfl
      · exact ha₀ n
  have hseq : Tendsto seq atTop (𝓝 (axis i 0)) :=
    tendsto_subtype_rng.mpr (Tendsto.prodMk_nhds (tendsto_pi_nhds.mpr hcoord) hheight)
  obtain ⟨n, hn⟩ := (hseq.eventually (ho.mem_nhds h)).exists
  exact hnot n hn

/-- The unit endpoints on any set of axes form a closed set. -/
theorem isClosed_axes (s : Set ι) : IsClosed ((fun i : ι ↦ axis i 1) '' s) := by
  classical
  have he : (fun i : ι ↦ axis i 1) '' s =
      {z | height z = 1} ∩ ⋂ i ∈ sᶜ, {z | coord i z = 0} := by
    ext z
    constructor
    · rintro ⟨j, hj, rfl⟩
      refine ⟨height_axis j 1 zero_le_one, mem_iInter₂.mpr fun i hi ↦ ?_⟩
      have hne : i ≠ j := fun h ↦ hi (h.symm ▸ hj)
      exact (coord_axis i j 1 zero_le_one).trans (ite_eq_right hne)
    · rintro ⟨hz, hs⟩
      obtain ⟨i, hi⟩ := z.property.2.1 1
      change height z < coord i z + 1 / ((1 : ℕ) + 1 : ℝ) at hi
      change height z = 1 at hz
      have hpos : 0 < coord i z := by norm_num at hi; linarith
      have his : i ∈ s := by
        by_contra hnot
        exact hpos.ne' (mem_iInter₂.mp hs i hnot)
      have haxis := eq_axis_of_coord_pos hpos
      have hc : coord i z = 1 := by
        calc
          _ = height (axis i (coord i z)) := (height_axis i _ hpos.le).symm
          _ = height z := congrArg height haxis.symm
          _ = 1 := hz
      exact ⟨i, his, hc ▸ haxis.symm⟩
  rw [he]
  exact (isClosed_eq continuous_height continuous_const).inter
    (isClosed_iInter fun i ↦ isClosed_iInter fun _ ↦
      isClosed_eq (continuous_coord i) continuous_const)

end TopologyByExample.Conj5Spikes
