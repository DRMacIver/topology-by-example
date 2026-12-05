/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.MetricSpace.Gluing
public import Mathlib.Topology.MetricSpace.Completion
public import Mathlib.Topology.MetricSpace.HausdorffDistance
public import Mathlib.Order.ConditionallyCompleteLattice.Group

/-!
# Metric amalgams along a common core

An arbitrary family of metric spaces with an isometrically embedded common core
is amalgamated by the distance obtained by travelling through that core.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
noncomputable section

open Set Function Metric Topology

namespace TopologyByExample.MetricAmalgam

universe u v w

variable {ι : Type u} {K : Type v} {E : ι → Type w}
variable [∀ i, MetricSpace (E i)]
variable (e : ∀ i, K → E i)

/-- The cost of travelling between two pieces through the common core. -/
def crossDist (i j : ι) (x : E i) (y : E j) : ℝ :=
  ⨅ k : K, dist x (e i k) + dist y (e j k)

/-- Travelling costs are nonnegative. -/
theorem crossDist_nonneg (i j : ι) (x : E i) (y : E j) :
    0 ≤ crossDist e i j x y :=
  Real.iInf_nonneg fun _ ↦ add_nonneg dist_nonneg dist_nonneg

/-- Travelling through a specified core point bounds the infimum cost. -/
theorem crossDist_le (i j : ι) (x : E i) (y : E j) (k : K) :
    crossDist e i j x y ≤ dist x (e i k) + dist y (e j k) :=
  ciInf_le ⟨0, forall_mem_range.mpr fun _ ↦ add_nonneg dist_nonneg dist_nonneg⟩ k

/-- The cross-piece cost is symmetric. -/
theorem crossDist_comm (i j : ι) (x : E i) (y : E j) :
    crossDist e i j x y = crossDist e j i y x := by
  simp only [crossDist, add_comm]

variable [Nonempty K]

/-- Moving within the initial piece obeys the triangle inequality. -/
theorem crossDist_triangle_left (i j : ι) (x z : E i) (y : E j) :
    crossDist e i j x y ≤ dist x z + crossDist e i j z y := by
  change crossDist e i j x y ≤ dist x z + ⨅ k, _
  refine le_add_ciInf fun k ↦ ?_
  exact (crossDist_le e i j x y k).trans (by linarith [dist_triangle x z (e i k)])

variable [MetricSpace K] (he : ∀ i, Isometry (e i))

include he in
/-- Leaving and returning to one piece cannot shorten its distances. -/
theorem dist_le_crossDist_add_crossDist (i j : ι) (x z : E i) (y : E j) :
    dist x z ≤ crossDist e i j x y + crossDist e j i y z := by
  unfold crossDist
  refine le_ciInf_add fun p ↦ ?_
  rw [add_comm]
  refine le_ciInf_add fun q ↦ ?_
  have hpq : dist (e i p) (e i q) = dist (e j p) (e j q) := by
    rw [(he i).dist_eq, (he j).dist_eq]
  linarith [dist_triangle4 x (e i p) (e i q) z,
    dist_triangle (e j p) y (e j q), dist_comm z (e i q), dist_comm y (e j p)]

include he in
/-- Cross-piece costs satisfy the triangle inequality. -/
theorem crossDist_triangle (i j k : ι) (x : E i) (y : E j) (z : E k) :
    crossDist e i k x z ≤ crossDist e i j x y + crossDist e j k y z := by
  unfold crossDist
  refine le_ciInf_add fun p ↦ ?_
  rw [add_comm]
  refine le_ciInf_add fun q ↦ ?_
  have hpq : dist (e k p) (e k q) = dist (e j p) (e j q) := by
    rw [(he k).dist_eq, (he j).dist_eq]
  have hc := crossDist_le e i k x z p
  change (⨅ p, dist x (e i p) + dist z (e k p)) ≤ _ at hc ⊢
  linarith [dist_triangle z (e k q) (e k p), dist_triangle (e j q) y (e j p),
    (he k).dist_eq p q, (he k).dist_eq q p, (he j).dist_eq p q,
    (he j).dist_eq q p, dist_comm y (e j p), dist_comm y (e j q),
    dist_comm p q]

/-- Predistance before identifying copies of the same core point. -/
def preDist (a b : Σ i, E i) : ℝ := by
  classical
  exact if h : a.1 = b.1 then dist (h ▸ a.2) b.2
    else crossDist e a.1 b.1 a.2 b.2

omit [Nonempty K] [MetricSpace K] in
/-- The predistance restricts to the metric of each piece. -/
@[simp]
theorem preDist_same (i : ι) (x y : E i) :
    preDist e ⟨i, x⟩ ⟨i, y⟩ = dist x y := by
  simp [preDist]

omit [Nonempty K] [MetricSpace K] in
/-- Between distinct pieces the predistance is the cost through the core. -/
theorem preDist_ne {i j : ι} (h : i ≠ j) (x : E i) (y : E j) :
    preDist e ⟨i, x⟩ ⟨j, y⟩ = crossDist e i j x y := by
  simp [preDist, h]

omit [Nonempty K] [MetricSpace K] in
/-- The predistance is symmetric. -/
theorem preDist_comm (a b : Σ i, E i) : preDist e a b = preDist e b a := by
  rcases a with ⟨i, x⟩
  rcases b with ⟨j, y⟩
  by_cases hij : i = j
  · subst j
    simp [dist_comm]
  · rw [preDist_ne e hij, preDist_ne e (fun h ↦ hij h.symm), crossDist_comm]

include he in
/-- The predistance satisfies the triangle inequality. -/
theorem preDist_triangle (a b c : Σ i, E i) :
    preDist e a c ≤ preDist e a b + preDist e b c := by
  rcases a with ⟨i, x⟩
  rcases b with ⟨j, y⟩
  rcases c with ⟨k, z⟩
  by_cases hij : i = j
  · subst j
    by_cases hik : i = k
    · subst k
      simpa using dist_triangle x y z
    · simp only [preDist_same, preDist_ne e hik]
      exact crossDist_triangle_left e i k x y z
  · by_cases hjk : j = k
    · subst k
      simp only [preDist_same, preDist_ne e hij]
      rw [crossDist_comm e i j x z, crossDist_comm e i j x y, add_comm]
      simpa only [dist_comm y z] using crossDist_triangle_left e j i z y x
    · by_cases hik : i = k
      · subst k
        simp only [preDist_same, preDist_ne e hij, preDist_ne e (fun h ↦ hij h.symm)]
        exact dist_le_crossDist_add_crossDist e he i j x z y
      · simp only [preDist_ne e hij, preDist_ne e hjk, preDist_ne e hik]
        exact crossDist_triangle e he i j k x y z

/-- The pseudometric on the disjoint union, before identifying the common core. -/
@[instance_reducible]
def premetric : PseudoMetricSpace (Σ i, E i) where
  dist := preDist e
  dist_self a := by rcases a with ⟨i, x⟩; simp
  dist_comm := preDist_comm e
  dist_triangle := preDist_triangle e he

/-- The metric amalgam, identifying precisely the zero-distance points. -/
def Space : Type (max u w) :=
  @SeparationQuotient (Σ i, E i) (premetric e he).toUniformSpace.toTopologicalSpace

instance : MetricSpace (Space e he) :=
  inferInstanceAs <| MetricSpace <|
    @SeparationQuotient (Σ i, E i) (premetric e he).toUniformSpace.toTopologicalSpace

/-- The canonical inclusion of one piece in the amalgam. -/
def ofPiece (i : ι) (x : E i) : Space e he :=
  Quotient.mk'' ⟨i, x⟩

/-- Each original piece embeds isometrically in the amalgam. -/
theorem isometry_ofPiece (i : ι) : Isometry (ofPiece e he i) :=
  Isometry.of_dist_eq fun x y ↦ preDist_same e i x y

/-- Every point of the amalgam belongs to an original piece. -/
theorem exists_piece (x : Space e he) : ∃ i y, ofPiece e he i y = x := by
  induction x using Quotient.inductionOn with
  | h a => exact ⟨a.1, a.2, rfl⟩

/-- Distances in the quotient are the original predistances. -/
theorem dist_ofPiece (i j : ι) (x : E i) (y : E j) :
    dist (ofPiece e he i x) (ofPiece e he j y) = preDist e ⟨i, x⟩ ⟨j, y⟩ := rfl

/-- The different copies of each core point are identified. -/
theorem ofPiece_core_eq (i j : ι) (k : K) :
    ofPiece e he i (e i k) = ofPiece e he j (e j k) := by
  apply dist_eq_zero.mp
  rw [dist_ofPiece]
  by_cases hij : i = j
  · subst j
    simp
  · rw [preDist_ne e hij]
    exact le_antisymm (by simpa using crossDist_le e i j (e i k) (e j k) k)
      (crossDist_nonneg e i j _ _)

variable [Nonempty ι]

/-- The common core in the amalgam. -/
def core (k : K) : Space e he :=
  ofPiece e he (Classical.arbitrary ι) (e (Classical.arbitrary ι) k)

/-- The common core agrees with its copy in every piece. -/
theorem core_eq_ofPiece (i : ι) (k : K) : core e he k = ofPiece e he i (e i k) :=
  ofPiece_core_eq e he _ i k

/-- The core embeds isometrically in the amalgam. -/
theorem isometry_core : Isometry (core e he) := by
  have h := (isometry_ofPiece e he (Classical.arbitrary ι)).comp (he (Classical.arbitrary ι))
  exact h

/-- The common core is the image of the core in any one piece. -/
theorem range_core_eq_image (i : ι) :
    range (core e he) = ofPiece e he i '' range (e i) := by
  ext x
  constructor
  · rintro ⟨k, rfl⟩
    exact ⟨e i k, mem_range_self k, (core_eq_ofPiece e he i k).symm⟩
  · rintro ⟨_, ⟨k, rfl⟩, rfl⟩
    exact ⟨k, core_eq_ofPiece e he i k⟩

/-- Distance to the core can be computed within one piece. -/
theorem infDist_core_ofPiece (i : ι) (x : E i) :
    infDist (ofPiece e he i x) (range (core e he)) = infDist x (range (e i)) := by
  rw [range_core_eq_image e he i]
  exact infDist_image (isometry_ofPiece e he i)

/-- Reaching another piece costs at least the distance to the core. -/
theorem infDist_core_le_dist_of_ne {i j : ι} (hij : i ≠ j) (x : E i) (y : E j) :
    infDist (ofPiece e he i x) (range (core e he)) ≤
      dist (ofPiece e he i x) (ofPiece e he j y) := by
  rw [infDist_core_ofPiece, dist_ofPiece, preDist_ne e hij, crossDist]
  refine le_ciInf fun k ↦ ?_
  exact (infDist_le_dist_of_mem (mem_range_self k)).trans
    (le_add_of_nonneg_right dist_nonneg)

/-- A ball smaller than the distance to the core stays in one piece. -/
theorem ball_infDist_core_subset (i : ι) (x : E i) :
    ball (ofPiece e he i x) (infDist (ofPiece e he i x) (range (core e he))) ⊆
      range (ofPiece e he i) := by
  intro y hy
  obtain ⟨j, z, rfl⟩ := exists_piece e he y
  by_cases hij : i = j
  · subst j
    exact mem_range_self z
  · exact False.elim ((mem_ball'.mp hy).not_ge (infDist_core_le_dist_of_ne e he hij x z))

/-- A complete core is closed in the amalgam. -/
theorem isClosed_range_core [CompleteSpace K] : IsClosed (range (core e he)) :=
  (isometry_core e he).isUniformInducing.isComplete_range.isClosed

omit [Nonempty ι] in
/-- A complete piece is closed in the amalgam. -/
theorem isClosed_range_ofPiece (i : ι) [CompleteSpace (E i)] :
    IsClosed (range (ofPiece e he i)) :=
  (isometry_ofPiece e he i).isUniformInducing.isComplete_range.isClosed

/-- The part of each piece outside a complete core is open. -/
theorem isOpen_bulk [CompleteSpace K] (i : ι) :
    IsOpen (range (ofPiece e he i) \ range (core e he)) := by
  rw [Metric.isOpen_iff]
  rintro x ⟨⟨y, rfl⟩, hx⟩
  refine ⟨infDist (ofPiece e he i y) (range (core e he)),
    (isClosed_range_core e he).notMem_iff_infDist_pos (range_nonempty _ ) |>.mp hx, ?_⟩
  exact fun z hz ↦ ⟨ball_infDist_core_subset e he i y hz, ball_infDist_subset_compl hz⟩

/-- Distinct pieces intersect only in the complete core. -/
theorem ofPiece_eq_of_ne_mem_core [CompleteSpace K] {i j : ι} (hij : i ≠ j)
    {x : E i} {y : E j} (hxy : ofPiece e he i x = ofPiece e he j y) :
    ofPiece e he i x ∈ range (core e he) := by
  apply ((isClosed_range_core e he).mem_iff_infDist_zero (range_nonempty _)).mpr
  apply le_antisymm _ infDist_nonneg
  simpa [hxy] using infDist_core_le_dist_of_ne e he hij x y

/-- Gluing complete pieces along a complete common core preserves completeness. -/
instance [CompleteSpace K] [∀ i, CompleteSpace (E i)] : CompleteSpace (Space e he) := by
  let X := Space e he
  let j : X → UniformSpace.Completion X := (↑)
  have hj : Isometry j := UniformSpace.Completion.coe_isometry
  let s : Set (UniformSpace.Completion X) := range (j ∘ core e he)
  have hs : IsClosed s := (hj.comp (isometry_core e he)).isUniformInducing.isComplete_range.isClosed
  have hsn : s.Nonempty := range_nonempty _
  have hsurj : Surjective j := by
    intro p
    by_cases hps : p ∈ s
    · obtain ⟨k, hk⟩ := hps
      exact ⟨core e he k, hk⟩
    have hpos : 0 < infDist p s := (hs.notMem_iff_infDist_pos hsn).mp hps
    obtain ⟨a, ha⟩ := UniformSpace.Completion.denseRange_coe.exists_dist_lt p
      (show 0 < infDist p s / 4 by positivity)
    obtain ⟨i, x, rfl⟩ := exists_piece e he a
    have hheight : infDist (ofPiece e he i x) (range (core e he)) =
        infDist (j (ofPiece e he i x)) s := by
      rw [show s = j '' range (core e he) from range_comp j (core e he)]
      exact (infDist_image hj).symm
    have hnear : ∀ b : X, dist p (j b) < infDist p s / 4 →
        b ∈ range (ofPiece e he i) := by
      intro b hb
      apply ball_infDist_core_subset e he i x
      rw [mem_ball', hheight, ← hj.dist_eq]
      have htri := dist_triangle (j (ofPiece e he i x)) p (j b)
      have hinf := infDist_le_infDist_add_dist (x := p) (y := j (ofPiece e he i x)) (s := s)
      change dist p (j (ofPiece e he i x)) < infDist p s / 4 at ha
      rw [dist_comm (j (ofPiece e he i x)) p] at htri
      linarith
    have hclosed : IsClosed (range (j ∘ ofPiece e he i)) :=
      (hj.comp (isometry_ofPiece e he i)).isUniformInducing.isComplete_range.isClosed
    have hp : p ∈ closure (range (j ∘ ofPiece e he i)) := by
      rw [Metric.mem_closure_iff]
      intro r hr
      obtain ⟨b, hb⟩ := UniformSpace.Completion.denseRange_coe.exists_dist_lt p
        (lt_min hr (show 0 < infDist p s / 4 by positivity))
      rcases hnear b (lt_of_lt_of_le hb (min_le_right _ _)) with ⟨y, rfl⟩
      exact ⟨j (ofPiece e he i y), ⟨y, rfl⟩, lt_of_lt_of_le hb (min_le_left _ _)⟩
    rw [hclosed.closure_eq] at hp
    obtain ⟨y, hy⟩ := hp
    exact ⟨ofPiece e he i y, hy⟩
  exact hj.isUniformInducing.completeSpace_congr hsurj |>.mpr inferInstance

end TopologyByExample.MetricAmalgam
