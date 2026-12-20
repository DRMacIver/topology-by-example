/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CWTubeBase
public import TopologyByExample.Spaces.CWTubeChartsSplit
import all TopologyByExample.Theorems.EuclideanCharts
import TopologyByExample.Theorems.LeafBundle024
import Mathlib.Algebra.Order.Group.Finset
import Mathlib.Tactic.FinCases

/-!
# Euclidean charts on the level of a complex and its dual

At a level point, partition the coordinates according to sign. Near this point,
the extremal coordinates lie in the two blocks with fixed signs. Within the
remaining block consider the sets whose addition to the positive block would
produce a nonface. Taking the maximum of the minima over these sets detects
both face conditions by a single equality. Translating each block separately
now gives a chart of dimension three less than the number of coordinates.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

noncomputable section

open Set Function Topology

namespace TopologyByExample.CWTube

section Extrema

variable {I X : Type} [Finite I] (h : Nonempty I) (f : I → ℝ) {r : ℝ}

private def high : ℝ :=
  letI := Fintype.ofFinite I
  Finset.univ.sup' (Finset.univ_nonempty_iff.mpr h) f

private def low : ℝ :=
  letI := Fintype.ofFinite I
  Finset.univ.inf' (Finset.univ_nonempty_iff.mpr h) f

private theorem high_le : high h f ≤ r ↔ ∀ i, f i ≤ r := by
  simp [high]

private theorem le_high : r ≤ high h f ↔ ∃ i, r ≤ f i := by
  simp [high]

private theorem le_low : r ≤ low h f ↔ ∀ i, r ≤ f i := by
  simp [low]

private theorem low_le : low h f ≤ r ↔ ∃ i, f i ≤ r := by
  simp [low]

private theorem high_add (a : ℝ) : high h (fun i ↦ f i + a) = high h f + a := by
  let := Fintype.ofFinite I
  exact (Finset.sup'_add Finset.univ f a (Finset.univ_nonempty_iff.mpr h)).symm

private theorem low_add (a : ℝ) : low h (fun i ↦ f i + a) = low h f + a := by
  let := Fintype.ofFinite I
  exact (map_finset_inf' (OrderIso.addRight a) (Finset.univ_nonempty_iff.mpr h) f).symm

private theorem high_cont [TopologicalSpace X] (g : I → X → ℝ) (hg : ∀ i, Continuous (g i)) :
    Continuous (fun x ↦ high h (fun i ↦ g i x)) := by
  let := Fintype.ofFinite I
  exact Continuous.finset_sup'_apply (f := g) (Finset.univ_nonempty_iff.mpr h) fun i _ ↦ hg i

private theorem low_cont [TopologicalSpace X] (g : I → X → ℝ) (hg : ∀ i, Continuous (g i)) :
    Continuous (fun x ↦ low h (fun i ↦ g i x)) := by
  let := Fintype.ofFinite I
  exact Continuous.finset_inf'_apply (f := g) (Finset.univ_nonempty_iff.mpr h) fun i _ ↦ hg i

end Extrema

variable {V : Type} {K : Complex V} (x : Level K)

private def zeroSet : Set V := {i | x.val i = 0}

/-- The sets in the zero block which would turn the positive block into a nonface. -/
private abbrev Bad := {A : Set V // A ⊆ zeroSet x ∧ ¬K.face (pos x.val ∪ A)}

private theorem pos_ne : Nonempty (pos x.val) := by
  obtain ⟨i, hi⟩ := x.property.2.1
  exact ⟨i, show 0 < x.val i by rw [hi]; exact zero_lt_one⟩

private theorem neg_ne : Nonempty (neg x.val) := by
  obtain ⟨i, hi⟩ := x.property.2.2.1
  exact ⟨i, show x.val i < 0 by rw [hi]; exact neg_one_lt_zero⟩

private theorem bad_ne : Nonempty (Bad x) := by
  refine ⟨zeroSet x, Subset.rfl, fun h ↦ x.property.2.2.2.2 (K.lower ?_ h)⟩
  intro i hi
  exact (lt_or_eq_of_le (not_lt.mp (show ¬x.val i < 0 from hi))).imp_right Eq.symm

private theorem members_ne (A : Bad x) : Nonempty A.val := by
  by_contra h
  have ha : A.val = ∅ := eq_empty_iff_forall_notMem.mpr fun i hi ↦ h ⟨i, hi⟩
  exact A.property.2 (by rw [ha, union_empty]; exact x.property.2.2.2.1)

private theorem zero_ne : Nonempty (zeroSet x) := by
  obtain ⟨A⟩ := bad_ne x
  obtain ⟨i, hi⟩ := members_ne x A
  exact ⟨i, A.property.1 hi⟩

private def block (i : V) : Fin 3 :=
  if 0 < x.val i then 0 else if x.val i < 0 then 1 else 2

private theorem block_pos {i : V} (hi : i ∈ pos x.val) : block x i = 0 :=
  ite_eq_left (show 0 < x.val i from hi)

private theorem block_neg {i : V} (hi : i ∈ neg x.val) : block x i = 1 := by
  change x.val i < 0 at hi
  simp [block, hi, hi.not_gt]

private theorem block_zero {i : V} (hi : i ∈ zeroSet x) : block x i = 2 := by
  change x.val i = 0 at hi
  simp [block, hi]

private theorem block_onto : Surjective (block x) := by
  intro j
  fin_cases j
  · obtain ⟨i, hi⟩ := pos_ne x
    exact ⟨i, block_pos x hi⟩
  · obtain ⟨i, hi⟩ := neg_ne x
    exact ⟨i, block_neg x hi⟩
  · obtain ⟨i, hi⟩ := zero_ne x
    exact ⟨i, block_zero x hi⟩

/-- Preserve the signs on the positive and negative blocks and keep the zero
block strictly inside the cube. -/
private def region : Set (V → ℝ) :=
  {y | pos x.val ⊆ pos y ∧ neg x.val ⊆ neg y ∧ ∀ i ∈ zeroSet x, |y i| < 1}

private theorem region_mem : x.val ∈ region x := by
  refine ⟨Subset.rfl, Subset.rfl, fun i hi ↦ ?_⟩
  simp [show x.val i = 0 from hi]

private theorem nonface_iff {S : Set V} (hp : pos x.val ⊆ S) (hn : S ⊆ (neg x.val)ᶜ) :
    ¬K.face S ↔ ∃ A : Bad x, ∀ i : A.val, i.val ∈ S := by
  constructor
  · intro h
    have hsub : S ⊆ pos x.val ∪ (S ∩ zeroSet x) := by
      intro i hi
      rcases lt_or_eq_of_le (not_lt.mp (show ¬x.val i < 0 from hn hi)) with h | h
      · exact .inl h
      · exact .inr ⟨hi, h.symm⟩
    exact ⟨⟨S ∩ zeroSet x, inter_subset_right, fun h' ↦ h (K.lower hsub h')⟩,
      fun i ↦ i.property.1⟩
  · rintro ⟨A, ha⟩ h
    exact A.property.2 (K.lower (union_subset hp (fun i hi ↦ ha ⟨i, hi⟩)) h)

section Statistics

variable [Finite V]

private theorem region_open : IsOpen (region x) := by
  have he : region x =
      (⋂ i : pos x.val, {y : V → ℝ | 0 < y i.val}) ∩
      ((⋂ i : neg x.val, {y : V → ℝ | y i.val < 0}) ∩
       (⋂ i : zeroSet x, {y : V → ℝ | |y i.val| < 1})) := by
    ext y
    simp [region, subset_def, pos, neg]
  rw [he]
  exact (isOpen_iInter_of_finite fun _ ↦ isOpen_lt continuous_const (continuous_apply _)).inter
    ((isOpen_iInter_of_finite fun _ ↦ isOpen_lt (continuous_apply _) continuous_const).inter
      (isOpen_iInter_of_finite fun _ ↦ isOpen_lt (continuous_apply _).abs continuous_const))

/-- The critical threshold for passing from a face to a nonface in the zero block. -/
private def threshold (y : V → ℝ) : ℝ :=
  high (bad_ne x) fun A ↦ low (members_ne x A) fun i ↦ y i.val

private theorem threshold_cont : Continuous (threshold x) := by
  exact high_cont (bad_ne x) (fun A (y : V → ℝ) ↦ low (members_ne x A) fun i ↦ y i.val)
    fun A ↦ low_cont (members_ne x A) (fun i (y : V → ℝ) ↦ y i.val) fun i ↦ continuous_apply _

private theorem threshold_add (y : V → ℝ) (t : Fin 3 → ℝ) :
    threshold x (fun i ↦ y i + t (block x i)) = threshold x y + t 2 := by
  unfold threshold
  rw [← high_add]
  refine congrArg (high (bad_ne x)) ?_
  funext A
  rw [← low_add]
  refine congrArg (low (members_ne x A)) ?_
  funext i
  simp only [block_zero x (A.property.1 i.property)]

private theorem threshold_zero {y : V → ℝ} (hy : y ∈ region x) :
    threshold x y = 0 ↔ K.face (pos y) ∧ K.dual.face (neg y) := by
  have hp : pos y ⊆ (neg x.val)ᶜ := fun _ hi h ↦
    (show 0 < y _ from hi).not_gt (hy.2.1 h)
  have hn : pos x.val ⊆ (neg y)ᶜ := fun _ hi h ↦
    (show 0 < y _ from hy.1 hi).not_gt h
  rw [le_antisymm_iff]
  apply and_congr
  · have h := nonface_iff x hy.1 hp
    rw [← not_not (a := K.face (pos y)), h]
    simp [threshold, high_le, low_le, pos]
  · change 0 ≤ threshold x y ↔ ¬K.face (neg y)ᶜ
    rw [nonface_iff x hn (compl_subset_compl.mpr hy.2.1)]
    simp [threshold, le_high, le_low, neg]

private def upper (y : V → ℝ) : ℝ := high (pos_ne x) fun i ↦ y i.val

private def lower (y : V → ℝ) : ℝ := low (neg_ne x) fun i ↦ y i.val

private theorem upper_one {y : V → ℝ} (hy : y ∈ region x) :
    upper x y = 1 ↔ (∀ i, y i ≤ 1) ∧ ∃ i, y i = 1 := by
  have small (i : V) (hi : i ∉ pos x.val) : y i < 1 := by
    rcases lt_or_eq_of_le (not_lt.mp (show ¬0 < x.val i from hi)) with h | h
    · exact (show y i < 0 from hy.2.1 h).trans zero_lt_one
    · exact (abs_lt.mp (hy.2.2 i h)).2
  rw [upper, le_antisymm_iff, high_le, le_high]
  constructor
  · rintro ⟨h, i, hi⟩
    refine ⟨fun j ↦ ?_, i.val, le_antisymm (h i) hi⟩
    by_cases hj : j ∈ pos x.val
    · exact h ⟨j, hj⟩
    · exact (small j hj).le
  · rintro ⟨h, i, hi⟩
    have hm : i ∈ pos x.val := by_contra fun h ↦ (small i h).ne hi
    exact ⟨fun j ↦ h j.val, ⟨i, hm⟩, hi.ge⟩

private theorem lower_neg_one {y : V → ℝ} (hy : y ∈ region x) :
    lower x y = -1 ↔ (∀ i, -1 ≤ y i) ∧ ∃ i, y i = -1 := by
  have large (i : V) (hi : i ∉ neg x.val) : -1 < y i := by
    rcases lt_or_eq_of_le (not_lt.mp (show ¬x.val i < 0 from hi)) with h | h
    · exact neg_one_lt_zero.trans (show 0 < y i from hy.1 h)
    · exact (abs_lt.mp (hy.2.2 i h.symm)).1
  rw [lower, le_antisymm_iff, low_le, le_low]
  constructor
  · rintro ⟨⟨i, hi⟩, h⟩
    refine ⟨fun j ↦ ?_, i.val, le_antisymm hi (h i)⟩
    by_cases hj : j ∈ neg x.val
    · exact h ⟨j, hj⟩
    · exact (large j hj).le
  · rintro ⟨h, i, hi⟩
    have hm : i ∈ neg x.val := by_contra fun h ↦ (large i h).ne hi.symm
    exact ⟨⟨⟨i, hm⟩, hi.le⟩, fun j ↦ h j.val⟩

private def stats (y : V → ℝ) : Fin 3 → ℝ :=
  ![upper x y - 1, lower x y - (-1), threshold x y]

private theorem stats_cont : Continuous (stats x) := by
  have hu : Continuous (upper x) :=
    high_cont (pos_ne x) (fun i (y : V → ℝ) ↦ y i.val) fun _ ↦ continuous_apply _
  have hl : Continuous (lower x) :=
    low_cont (neg_ne x) (fun i (y : V → ℝ) ↦ y i.val) fun _ ↦ continuous_apply _
  refine continuous_pi fun j ↦ ?_
  fin_cases j
  · exact hu.sub continuous_const
  · exact hl.sub continuous_const
  · exact threshold_cont x

private theorem stats_shift (y : V → ℝ) (t : Fin 3 → ℝ) :
    stats x (fun i ↦ y i + t (block x i)) = stats x y + t := by
  funext j
  fin_cases j
  · change upper x (fun i ↦ y i + t (block x i)) - 1 = upper x y - 1 + t 0
    rw [add_comm (_ - _), ← add_sub_assoc, add_comm (t 0)]
    unfold upper
    rw [← high_add]
    congr 2
    funext i
    simp only [block_pos x i.property]
  · change lower x (fun i ↦ y i + t (block x i)) - (-1) = lower x y - (-1) + t 1
    rw [add_comm (_ - _), ← add_sub_assoc, add_comm (t 1)]
    unfold lower
    rw [← low_add]
    congr 2
    funext i
    simp only [block_neg x i.property]
  · exact threshold_add x y t

private theorem stats_slice (y : V → ℝ) (hy : y ∈ region x) :
    y ∈ Level K ↔ stats x y = 0 := by
  have h : stats x y = 0 ↔ upper x y = 1 ∧ lower x y = -1 ∧ threshold x y = 0 := by
    constructor
    · intro h
      exact ⟨sub_eq_zero.mp (congrFun h 0), sub_eq_zero.mp (congrFun h 1), congrFun h 2⟩
    · rintro ⟨hu, hl, ht⟩
      funext i
      fin_cases i
      · exact sub_eq_zero.mpr hu
      · exact sub_eq_zero.mpr hl
      · exact ht
  rw [h, upper_one x hy, lower_neg_one x hy, threshold_zero x hy]
  constructor
  · rintro ⟨h, hp, hn, hf⟩
    exact ⟨⟨fun i ↦ (abs_le.mp (h i)).2, hp⟩, ⟨fun i ↦ (abs_le.mp (h i)).1, hn⟩, hf⟩
  · rintro ⟨⟨hu, hp⟩, ⟨hl, hn⟩, hf⟩
    exact ⟨fun i ↦ abs_le.mpr ⟨hl i, hu i⟩, hp, hn, hf⟩

end Statistics

variable (K)

/-- The three coordinate blocks give a chart of dimension |V| − 3 at every level point. -/
public theorem levelChart [Fintype V] (x : Level K) :
    LocalModels.At x (Fin (Fintype.card V - 3) → ℝ) :=
  chart_of_blocks x (region_open x) (region_mem x) (block x) (block_onto x)
    (stats x) (stats_cont x) (stats_shift x) (stats_slice x)

/-- The level is a manifold without boundary. -/
public theorem levelManifold [Finite V] : LocalModels.Manifold false (Level K) := by
  let := Fintype.ofFinite V
  exact LocalModels.manifold ⟨Fintype.card V - 3, levelChart K⟩

/-- On a connected level the homeomorphism group acts transitively. -/
public theorem levelHomogeneous [Finite V] [PreconnectedSpace (Level K)] :
    HomogeneousSpace (Level K) :=
  LocalModels.homogeneous (LocalModels.dimension (levelManifold K))

end TopologyByExample.CWTube
