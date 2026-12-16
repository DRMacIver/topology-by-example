/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Analysis.Normed.Group.FunctionSeries
public import Mathlib.Analysis.Real.Sqrt
public import Mathlib.Analysis.SpecificLimits.Normed
public import Mathlib.Data.Set.Finite.Basic
public import Mathlib.Order.ConditionallyCompleteLattice.Group
public import Mathlib.Tactic.Linarith
public import Mathlib.Tactic.Ring
public import Mathlib.Topology.Baire.Lemmas
public import Mathlib.Topology.Bases
public import Mathlib.Topology.Connected.Basic
public import Mathlib.Topology.Connected.Clopen
public import Mathlib.Topology.Connected.TotallyDisconnected
public import Mathlib.Topology.ContinuousMap.Compact
public import Mathlib.Topology.DiscreteSubset
public import Mathlib.Topology.GDelta.MetrizableSpace
public import Mathlib.Topology.Instances.CantorSet
public import Mathlib.Topology.MetricSpace.Completion
public import Mathlib.Topology.MetricSpace.Gluing
public import Mathlib.Topology.MetricSpace.HausdorffDistance
public import Mathlib.Topology.MetricSpace.Polish
public import Mathlib.Topology.Order.IntermediateValue
public import Mathlib.Topology.Semicontinuity.Basic
public import Mathlib.Topology.TietzeExtension
public import TopologyByExample.Theorems.Connectedness.Bundle03
public import TopologyByExample.Theorems.Polish.Bundle11

/-!
# `TopologyByExample.Theorems.Polish.Bundle12`

Consolidated from 3 module(s) to reduce build overhead.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/
-- Source: TopologyByExample.Theorems.CompleteBiconnectedPart04
section _Consolidated_001

/-!
# Complete metric biconnected space theorems (part 4)

Consolidated module combining the following components:
- `CompleteBiconnectedMetricAmalgam`: Metric amalgams along a common core
- `CompleteBiconnectedMetricAmalgamMaps`: Maps and fibers of metric amalgams
- `CompleteBiconnectedMetricAmalgamConnected`: Connected finite punctures of a metric amalgam
- `CompleteBiconnectedMetricAmalgamNonseparable`: Nonseparability of an uncountable metric
  amalgam
- `CompleteBiconnectedMetricAmalgamNormalize`: Normalizing complete metrics at a closed discrete
  port set
- `CompleteBiconnectedMetricAmalgamPadding`: Padding a bounded piece by its missing core labels
- `CompleteBiconnectedThinSeedData`: Completed-row data for the thin Polish seed

This file was written by Codex (OpenAI's AI model) and Gemini (Google's AI model) working under
the direction of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

universe u v w

/-! ## Metric amalgams along a common core -/

noncomputable section
open Set Function Metric Topology

namespace TopologyByExample.MetricAmalgam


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
end

/-! ## Maps and fibers of metric amalgams -/

noncomputable section
open Set Function Metric Topology

namespace TopologyByExample.MetricAmalgam

variable {ι K M : Type*} {E : ι → Type*}
variable [Nonempty K] [MetricSpace K] [∀ i, MetricSpace (E i)] [MetricSpace M]
variable (e : ∀ i, K → E i) (he : ∀ i, Isometry (e i))
variable (g : ∀ i, E i → M) (c : K → M)
variable (hg : ∀ i, LipschitzWith 1 (g i)) (hc : ∀ i k, g i (e i k) = c k)

omit [MetricSpace K] in
include hg hc in
/-- Compatible nonexpanding maps do not increase the predistance. -/
theorem dist_pieceMap_le_preDist (a b : Σ i, E i) :
    dist (g a.1 a.2) (g b.1 b.2) ≤ preDist e a b := by
  rcases a with ⟨i, x⟩
  rcases b with ⟨j, y⟩
  by_cases hij : i = j
  · subst j
    simpa using (hg i).dist_le_mul x y
  · rw [preDist_ne e hij, crossDist]
    refine le_ciInf fun k ↦ ?_
    have hi := (hg i).dist_le_mul x (e i k)
    have hj := (hg j).dist_le_mul (e j k) y
    simp only [NNReal.coe_one, one_mul, hc] at hi hj
    linarith [dist_triangle (g i x) (c k) (g j y), dist_comm (e j k) y]

/-- The map induced by compatible nonexpanding maps on all pieces. -/
def map : Space e he → M := by
  letI : PseudoMetricSpace (Σ i, E i) := premetric e he
  letI : UniformSpace (Σ i, E i) := (premetric e he).toUniformSpace
  letI : TopologicalSpace (Σ i, E i) := (premetric e he).toUniformSpace.toTopologicalSpace
  exact SeparationQuotient.lift (fun a : Σ i, E i ↦ g a.1 a.2) fun a b hab ↦ by
    apply dist_eq_zero.mp
    apply le_antisymm _ dist_nonneg
    have hz : preDist e a b = 0 := Metric.inseparable_iff.mp hab
    simpa [hz] using dist_pieceMap_le_preDist e g c hg hc a b

/-- The amalgam map restricts to its prescribed map on each piece. -/
@[simp]
theorem map_ofPiece (i : ι) (x : E i) : map e he g c hg hc (ofPiece e he i x) = g i x := rfl

/-- The induced amalgam map is nonexpanding. -/
theorem lipschitz_map : LipschitzWith 1 (map e he g c hg hc) := by
  apply LipschitzWith.of_dist_le_mul
  intro x y
  obtain ⟨i, a, rfl⟩ := exists_piece e he x
  obtain ⟨j, b, rfl⟩ := exists_piece e he y
  simpa only [map_ofPiece, NNReal.coe_one, one_mul, dist_ofPiece] using
    dist_pieceMap_le_preDist e g c hg hc ⟨i, a⟩ ⟨j, b⟩

variable [Nonempty ι]

/-- The induced map takes the prescribed values on the common core. -/
@[simp]
theorem map_core (k : K) : map e he g c hg hc (core e he k) = c k := by
  rw [core_eq_ofPiece e he (Classical.arbitrary ι), map_ofPiece, hc]

/-- Singleton core fibers in every piece remain singleton in the amalgam. -/
theorem map_eq_core_iff (hcore : ∀ i x k, g i x = c k → x = e i k)
    (x : Space e he) (k : K) : map e he g c hg hc x = c k ↔ x = core e he k := by
  constructor
  · obtain ⟨i, y, rfl⟩ := exists_piece e he x
    intro h
    rw [map_ofPiece] at h
    rw [hcore i y k h, ← core_eq_ofPiece]
  · rintro rfl
    exact map_core e he g c hg hc k

variable [CompleteSpace K] [∀ i, CompleteSpace (E i)]

/-- Outside the complete core, totally disconnected pieces remain disconnected. -/
theorem isTotallyDisconnected_compl_core [∀ i, TotallyDisconnectedSpace (E i)] :
    IsTotallyDisconnected (range (core e he))ᶜ := by
  intro A hA hcA
  rcases A.eq_empty_or_nonempty with rfl | ⟨x, hx⟩
  · exact subsingleton_empty
  obtain ⟨i, y, rfl⟩ := exists_piece e he x
  have hcover : A ⊆ (range (ofPiece e he i) \ range (core e he)) ∪
      (range (ofPiece e he i))ᶜ := by
    intro z hz
    by_cases hzi : z ∈ range (ofPiece e he i)
    · exact Or.inl ⟨hzi, hA hz⟩
    · exact Or.inr hzi
  have hsub := hcA.subset_left_of_subset_union (isOpen_bulk e he i)
    (isClosed_range_ofPiece e he i).isOpen_compl
    (disjoint_left.mpr fun _ hz hn ↦ hn hz.1) hcover
    ⟨ofPiece e he i y, hx, mem_range_self y, hA hx⟩
  exact ((isometry_ofPiece e he i).isEmbedding.isTotallyDisconnected_range.mpr inferInstance)
    A (fun z hz ↦ (hsub hz).1) hcA

/-- Singleton core fibers and totally disconnected pieces give disconnected fibers. -/
theorem isTotallyDisconnected_fiber [∀ i, TotallyDisconnectedSpace (E i)]
    (hcore : ∀ i x k, g i x = c k → x = e i k) (m : M) :
    IsTotallyDisconnected (map e he g c hg hc ⁻¹' {m}) := by
  by_cases hm : m ∈ range c
  · obtain ⟨k, rfl⟩ := hm
    have hset : map e he g c hg hc ⁻¹' {c k} = {core e he k} := by
      ext x
      exact map_eq_core_iff e he g c hg hc hcore x k
    rw [hset]
    exact isTotallyDisconnected_singleton
  · intro A hA hconn
    apply isTotallyDisconnected_compl_core e he A _ hconn
    rintro x hx ⟨k, rfl⟩
    exact hm ⟨k, (map_core e he g c hg hc k).symm.trans (hA hx)⟩

end TopologyByExample.MetricAmalgam
end

/-! ## Connected finite punctures of a metric amalgam -/

noncomputable section
open Set Function Metric Topology

namespace TopologyByExample.MetricAmalgam

variable {ι K : Type*} {E : ι → Type*}
variable [Nonempty K] [MetricSpace K] [∀ i, MetricSpace (E i)]
variable (e : ∀ i, K → E i) (he : ∀ i, Isometry (e i))

/-- Every color occurring after a finite deletion occurs at a surviving port. -/
def DetectsColors : Prop :=
  ∀ i (P : Set (E i)), P.Finite → ∀ f : ↥(Pᶜ) → Bool, Continuous f →
    ∀ x : ↥(Pᶜ), ∃ (k : K) (hk : e i k ∉ P), f ⟨e i k, hk⟩ = f x

/-- A surviving core point regarded as a point of a punctured piece. -/
def puncturedPort (i : ι) (P : Set K) (k : ↥(Pᶜ)) : ↥((e i '' P)ᶜ) :=
  ⟨e i k, by
    rintro ⟨l, hl, h⟩
    exact k.property ((he i).injective h ▸ hl)⟩

/-- A piece prohibits extending the specified core coloring after deleting its
specified core ports. -/
def ObstructsColor (i : ι) (P : Set K) (χ : K → Bool) : Prop :=
  ∀ f : ↥((e i '' P)ᶜ) → Bool, Continuous f →
    ¬∀ k : ↥(Pᶜ), f (puncturedPort e he i P k) = χ k

variable [Nonempty ι] [CompleteSpace K]

/-- Infinitely many pieces contain one whose bulk misses a prescribed finite set. -/
theorem exists_piece_bulk_disjoint_finite (F : Set (Space e he)) (hF : F.Finite)
    (I : Set ι) (hI : I.Infinite) :
    ∃ i ∈ I, ∀ x ∈ F, x ∉ range (core e he) → x ∉ range (ofPiece e he i) := by
  classical
  by_contra! h
  choose x hxF hxC hxi using fun i : I ↦ h i i.property
  have hinj : Injective x := by
    intro i j hij
    apply Subtype.ext
    by_contra hne
    obtain ⟨a, ha⟩ := hxi i
    obtain ⟨b, hb⟩ := hxi j
    have hab : ofPiece e he i a = ofPiece e he j b := ha.trans (hij.trans hb.symm)
    exact hxC i (ha ▸ ofPiece_eq_of_ne_mem_core e he hne hab)
  have : Infinite I := hI.to_subtype
  exact (infinite_range_of_injective hinj) (hF.subset (range_subset_iff.mpr hxF))

omit [CompleteSpace K] in
/-- A color occurring in a finite puncture of the amalgam occurs on its core. -/
theorem exists_core_same_color (hdet : DetectsColors e) (F : Set (Space e he))
    (hF : F.Finite) (f : ↥(Fᶜ) → Bool) (hf : Continuous f) (x : ↥(Fᶜ)) :
    ∃ (k : K) (hk : core e he k ∉ F), f ⟨core e he k, hk⟩ = f x := by
  obtain ⟨i, y, hy⟩ := exists_piece e he x.val
  let P : Set (E i) := ofPiece e he i ⁻¹' F
  have hP : P.Finite := hF.preimage (isometry_ofPiece e he i).injective.injOn
  let into : ↥(Pᶜ) → ↥(Fᶜ) := fun z ↦ ⟨ofPiece e he i z, z.property⟩
  have hi : Continuous into :=
    ((isometry_ofPiece e he i).continuous.comp continuous_subtypeVal).subtype_mk _
  have hyP : y ∉ P := by
    change ofPiece e he i y ∉ F
    rw [hy]
    exact x.property
  obtain ⟨k, hk, heq⟩ := hdet i P hP (f ∘ into) (hf.comp hi) ⟨y, hyP⟩
  have hk' : core e he k ∉ F := by simpa [P, ← core_eq_ofPiece e he i k] using hk
  refine ⟨k, hk', ?_⟩
  convert heq using 1
  · congr 1
    exact Subtype.ext (core_eq_ofPiece e he i k)
  · congr 1
    exact Subtype.ext hy.symm

/-- Infinite repetition of every coloring obstruction gives connected finite
punctures of the actual complete metric amalgam. -/
theorem preconnectedSpace_compl_finite (hdet : DetectsColors e)
    (hobs : ∀ (P : Set K), P.Finite → ∀ χ : K → Bool,
      (∃ k ∉ P, ∃ l ∉ P, χ k ≠ χ l) →
      ∃ I : Set ι, I.Infinite ∧ ∀ i ∈ I, ObstructsColor e he i P χ)
    (F : Set (Space e he)) (hF : F.Finite) : PreconnectedSpace ↥(Fᶜ) := by
  classical
  apply preconnectedSpace_of_forall_constant
  intro f hf x y
  by_contra hxy
  obtain ⟨k, hk, hkf⟩ := exists_core_same_color e he hdet F hF f hf x
  obtain ⟨l, hl, hlf⟩ := exists_core_same_color e he hdet F hF f hf y
  let P : Set K := core e he ⁻¹' F
  have hP : P.Finite := hF.preimage (isometry_core e he).injective.injOn
  let χ : K → Bool := fun k ↦ if hk : core e he k ∈ F then false else f ⟨core e he k, hk⟩
  have hχ : ∃ k ∉ P, ∃ l ∉ P, χ k ≠ χ l := by
    refine ⟨k, hk, l, hl, ?_⟩
    simpa only [χ, dite_eq_right hk, dite_eq_right hl, hkf, hlf] using hxy
  obtain ⟨I, hI, hIo⟩ := hobs P hP χ hχ
  obtain ⟨i, hiI, hi⟩ := exists_piece_bulk_disjoint_finite e he F hF I hI
  have hsafe : ∀ z : ↥((e i '' P)ᶜ), ofPiece e he i z ∉ F := by
    intro z hz
    have hc : ofPiece e he i z ∈ range (core e he) := by
      by_contra hn
      exact hi _ hz hn (mem_range_self z.val)
    obtain ⟨k, hki⟩ := hc
    have hki' : e i k = z :=
      (isometry_ofPiece e he i).injective ((core_eq_ofPiece e he i k).symm.trans hki)
    exact z.property ⟨k, (show k ∈ P by simpa [P, hki] using hz), hki'⟩
  let into : ↥((e i '' P)ᶜ) → ↥(Fᶜ) := fun z ↦ ⟨ofPiece e he i z, hsafe z⟩
  have hinto : Continuous into :=
    ((isometry_ofPiece e he i).continuous.comp continuous_subtypeVal).subtype_mk _
  apply hIo i hiI (f ∘ into) (hf.comp hinto)
  intro k
  have hk : core e he k ∉ F := k.property
  simp only [χ, dite_eq_right hk, comp_apply]
  congr 1
  exact Subtype.ext (core_eq_ofPiece e he i k).symm

omit [Nonempty K] [Nonempty ι] [CompleteSpace K] in
/-- Repeating each piece countably often supplies infinitely many copies of
every obstruction. -/
theorem repeated_obstructions
    (hobs : ∀ (P : Set K), P.Finite → ∀ χ : K → Bool,
      (∃ k ∉ P, ∃ l ∉ P, χ k ≠ χ l) → ∃ i, ObstructsColor e he i P χ)
    (P : Set K) (hP : P.Finite) (χ : K → Bool)
    (hχ : ∃ k ∉ P, ∃ l ∉ P, χ k ≠ χ l) :
    ∃ I : Set (ι × ℕ), I.Infinite ∧ ∀ q ∈ I,
      ObstructsColor (fun q : ι × ℕ ↦ e q.1) (fun q ↦ he q.1) q P χ := by
  obtain ⟨i, hi⟩ := hobs P hP χ hχ
  refine ⟨range (fun n : ℕ ↦ (i, n)), infinite_range_of_injective ?_, ?_⟩
  · intro n m h
    exact congrArg Prod.snd h
  · rintro _ ⟨n, rfl⟩
    exact hi

/-- The countably repeated family of a set of obstruction pieces has connected
finite punctures. -/
theorem preconnectedSpace_compl_finite_repeated (hdet : DetectsColors e)
    (hobs : ∀ (P : Set K), P.Finite → ∀ χ : K → Bool,
      (∃ k ∉ P, ∃ l ∉ P, χ k ≠ χ l) → ∃ i, ObstructsColor e he i P χ)
    (F : Set (Space (fun q : ι × ℕ ↦ e q.1) (fun q ↦ he q.1))) (hF : F.Finite) :
    PreconnectedSpace ↥(Fᶜ) :=
  preconnectedSpace_compl_finite _ _ (fun q ↦ hdet q.1)
    (repeated_obstructions e he hobs) F hF

variable [∀ i, CompleteSpace (E i)] [∀ i, TotallyDisconnectedSpace (E i)] [Infinite K]

/-- The complete metric amalgam is biconnected without a dispersion point when
its carrier has the core intersection property and its pieces detect and
obstruct the required colors. -/
theorem biconnected_no_dispersion
    (hdet : DetectsColors e)
    (hobs : ∀ (P : Set K), P.Finite → ∀ χ : K → Bool,
      (∃ k ∉ P, ∃ l ∉ P, χ k ≠ χ l) →
      ∃ I : Set ι, I.Infinite ∧ ∀ i ∈ I, ObstructsColor e he i P χ)
    {M : Type*} [MetricSpace M] (g : ∀ i, E i → M) (c : K → M)
    (hg : ∀ i, LipschitzWith 1 (g i)) (hc : ∀ i k, g i (e i k) = c k)
    (hcore : ∀ i x k, g i x = c k → x = e i k)
    (hinter : ∀ A B : Set M, IsPreconnected A → IsPreconnected B →
      ¬A.Subsingleton → ¬B.Subsingleton → (A ∩ B ∩ range c).Nonempty) :
    BiconnectedSpace (Space e he) ∧ ¬HasDispersionPoint (Space e he) := by
  have hpunct (F : Set (Space e he)) (hF : F.Finite) : IsPreconnected Fᶜ :=
    isPreconnected_iff_preconnectedSpace.mpr
      (preconnectedSpace_compl_finite e he hdet hobs F hF)
  let : PreconnectedSpace (Space e he) :=
    ⟨by simpa only [compl_empty] using hpunct ∅ finite_empty⟩
  have : Infinite (Space e he) := Infinite.of_injective (core e he) (isometry_core e he).injective
  refine ⟨biconnectedSpace_of_core_intersection (lipschitz_map e he g c hg hc).continuous
    (isTotallyDisconnected_fiber e he g c hg hc hcore) (range c) ?_ hinter,
    not_hasDispersionPoint_of_preconnected_punctures (fun x ↦ hpunct {x} (finite_singleton x))⟩
  rintro _ ⟨k, rfl⟩ x hx y hy
  exact ((map_eq_core_iff e he g c hg hc hcore x k).mp hx).trans
    ((map_eq_core_iff e he g c hg hc hcore y k).mp hy).symm

end TopologyByExample.MetricAmalgam
end

/-! ## Nonseparability of an uncountable metric amalgam -/

noncomputable section
open Set Function Topology TopologicalSpace

namespace TopologyByExample.MetricAmalgam

variable {ι K : Type*} {E : ι → Type*}
variable [Nonempty ι] [Nonempty K] [MetricSpace K] [∀ i, MetricSpace (E i)]
variable (e : ∀ i, K → E i) (he : ∀ i, Isometry (e i))

/-- A noncore point in an original piece gives a nonempty bulk in the amalgam. -/
theorem bulk_nonempty (i : ι) (h : ∃ x : E i, x ∉ range (e i)) :
    (range (ofPiece e he i) \ range (core e he)).Nonempty := by
  obtain ⟨x, hx⟩ := h
  refine ⟨ofPiece e he i x, mem_range_self x, ?_⟩
  rintro ⟨k, hk⟩
  rw [core_eq_ofPiece e he i k] at hk
  exact hx ⟨k, (isometry_ofPiece e he i).injective hk⟩

variable [CompleteSpace K]

/-- The open bulks of distinct pieces are disjoint. -/
theorem pairwise_disjoint_bulk : Pairwise (fun i j ↦ Disjoint
    (range (ofPiece e he i) \ range (core e he))
    (range (ofPiece e he j) \ range (core e he))) := by
  intro i j hij
  apply disjoint_left.mpr
  rintro p ⟨⟨x, hx⟩, hp⟩ ⟨⟨y, hy⟩, _⟩
  exact hp (hx ▸ ofPiece_eq_of_ne_mem_core e he hij (hx.trans hy.symm))

/-- A separable amalgam with nonempty bulks has only countably many pieces. -/
theorem countable_index_of_separable [SeparableSpace (Space e he)]
    (hbulk : ∀ i, ∃ x : E i, x ∉ range (e i)) : Countable ι :=
  (pairwise_disjoint_bulk e he).countable_of_isOpen_disjoint (isOpen_bulk e he)
    (fun i ↦ bulk_nonempty e he i (hbulk i))

/-- Uncountably many nonempty bulks force the amalgam to be nonseparable. -/
theorem not_separableSpace (hι : ¬Countable ι)
    (hbulk : ∀ i, ∃ x : E i, x ∉ range (e i)) : ¬SeparableSpace (Space e he) := by
  intro h
  exact hι (countable_index_of_separable e he hbulk)

end TopologyByExample.MetricAmalgam
end

/-! ## Normalizing complete metrics at a closed discrete port set -/

noncomputable section
open Set Function Metric Topology

namespace TopologyByExample.MetricAmalgam

/-- The same topological space with its metric truncated at one. -/
structure BoundedMetric (X : Type*) where
  /-- The underlying point. -/
  val : X

namespace BoundedMetric

variable {X : Type*}

instance [TopologicalSpace X] : TopologicalSpace (BoundedMetric X) :=
  TopologicalSpace.induced val inferInstance

/-- Truncation preserves the original topology exactly. -/
def homeomorph [TopologicalSpace X] : BoundedMetric X ≃ₜ X where
  toFun := val
  invFun := mk
  left_inv _ := rfl
  right_inv _ := rfl
  continuous_toFun := continuous_induced_dom
  continuous_invFun := continuous_induced_rng.mpr continuous_id

/-- Truncating a distance at one preserves its triangle inequality. -/
theorem truncated_triangle [MetricSpace X] (x y z : X) :
    min 1 (dist x z) ≤ min 1 (dist x y) + min 1 (dist y z) := by
  by_cases hxy : 1 ≤ dist x y
  · rw [min_eq_left hxy]
    exact (min_le_left _ _).trans (le_add_of_nonneg_right (by positivity))
  by_cases hyz : 1 ≤ dist y z
  · rw [min_eq_left hyz]
    exact (min_le_left _ _).trans (le_add_of_nonneg_left (by positivity))
  rw [min_eq_right (le_of_not_ge hxy), min_eq_right (le_of_not_ge hyz)]
  exact (min_le_right _ _).trans (dist_triangle x y z)

instance [MetricSpace X] : MetricSpace (BoundedMetric X) := by
  letI : MetricSpace (BoundedMetric X) :=
    MetricSpace.induced (val : BoundedMetric X → X) homeomorph.injective inferInstance
  refine MetricSpace.ofDistTopology (fun x y : BoundedMetric X ↦ min 1 (dist x.val y.val))
    (by intro x; simp) (by intro x y; simp only [dist_comm])
    (fun x y z ↦ truncated_triangle x.val y.val z.val) ?_ ?_
  · intro s
    rw [Metric.isOpen_iff]
    constructor
    · intro hs x hx
      obtain ⟨r, hr, hsub⟩ := hs x hx
      refine ⟨min r (1 / 2), lt_min hr (by norm_num), fun y hy ↦ hsub ?_⟩
      rw [min_lt_iff] at hy
      rcases hy with hy | hy
      · exact False.elim (by linarith [min_le_right r (1 / 2 : ℝ)])
      · exact mem_ball'.mpr (hy.trans_le (min_le_left _ _))
    · intro hs x hx
      obtain ⟨r, hr, hsub⟩ := hs x hx
      exact ⟨r, hr, fun y hy ↦ hsub y ((min_le_right _ _).trans_lt (mem_ball'.mp hy))⟩
  · intro x y h
    have hd : dist x.val y.val = 0 := by
      rcases (min_eq_iff.mp h) with h | h
      · norm_num at h
      · exact h.1
    exact homeomorph.injective (dist_eq_zero.mp hd)

/-- Truncation changes distance to its minimum with one. -/
theorem dist_eq [MetricSpace X] (x y : BoundedMetric X) :
    dist x y = min 1 (dist x.val y.val) := rfl

/-- The identity from the original metric is nonexpanding. -/
theorem lipschitz_from [MetricSpace X] : LipschitzWith 1 (mk : X → BoundedMetric X) := by
  apply LipschitzWith.of_dist_le_mul
  intro x y
  change min 1 (dist x y) ≤ (1 : ℝ) * dist x y
  simpa only [one_mul] using min_le_right (1 : ℝ) (dist x y)

/-- The reverse identity is uniformly continuous. -/
theorem uniformContinuous_to [MetricSpace X] : UniformContinuous (val : BoundedMetric X → X) := by
  rw [Metric.uniformContinuous_iff]
  intro ε hε
  refine ⟨min ε (1 / 2), lt_min hε (by norm_num), fun x y hxy ↦ ?_⟩
  rw [dist_eq, min_lt_iff] at hxy
  rcases hxy with hxy | hxy
  · exact False.elim (by linarith [min_le_right ε (1 / 2 : ℝ)])
  · exact hxy.trans_le (min_le_left _ _)

instance [MetricSpace X] [CompleteSpace X] : CompleteSpace (BoundedMetric X) :=
  CompleteSpace.of_comp_eq_id mk val (by funext x; cases x; rfl)
    lipschitz_from.continuous uniformContinuous_to

instance [TopologicalSpace X] [TotallyDisconnectedSpace X] :
    TotallyDisconnectedSpace (BoundedMetric X) :=
  homeomorph.isEmbedding.isTotallyDisconnected_range.mp (by
    simpa using isTotallyDisconnected_of_totallyDisconnectedSpace (Set.univ : Set X))

/-- The truncated metric has diameter at most one. -/
theorem dist_le_one [MetricSpace X] (x y : BoundedMetric X) : dist x y ≤ 1 :=
  min_le_left _ _

end BoundedMetric

/-- Adding two continuous coordinate metrics without changing the topology. -/
def EnhancedMetric {X M : Type*} [TopologicalSpace X] [TopologicalSpace M]
    (_h : C(X, ℝ)) (_g : C(X, M)) := X

namespace EnhancedMetric

variable {X M : Type*} [MetricSpace X] [MetricSpace M]
variable (h : C(X, ℝ)) (g : C(X, M))

instance : TopologicalSpace (EnhancedMetric h g) := inferInstanceAs (TopologicalSpace X)

instance : MetricSpace (EnhancedMetric h g) :=
  (isEmbedding_graph (h.continuous.prodMk g.continuous)).comapMetricSpace
    (fun x : EnhancedMetric h g ↦ (show X from x, (h x, g x)))

/-- The enhanced metric records both auxiliary coordinates. -/
theorem dist_eq (x y : EnhancedMetric h g) :
    dist x y = max (dist (show X from x) y) (max (dist (h x) (h y)) (dist (g x) (g y))) := rfl

/-- Forgetting the auxiliary coordinates is nonexpanding. -/
theorem lipschitz_to : LipschitzWith 1 (fun x : EnhancedMetric h g ↦ (show X from x)) := by
  apply LipschitzWith.of_dist_le_mul
  intro x y
  simp only [dist_eq, NNReal.coe_one, one_mul]
  exact le_max_left _ _

/-- The enhanced metric induces the original topology. -/
def homeomorph : EnhancedMetric h g ≃ₜ X := Homeomorph.refl X

instance [CompleteSpace X] : CompleteSpace (EnhancedMetric h g) :=
  CompleteSpace.of_comp_eq_id (homeomorph h g).symm (homeomorph h g) rfl
    (homeomorph h g).symm.continuous (lipschitz_to h g).uniformContinuous

instance [TotallyDisconnectedSpace X] : TotallyDisconnectedSpace (EnhancedMetric h g) :=
  inferInstanceAs (TotallyDisconnectedSpace X)

end EnhancedMetric

/-- The normalized complete metric associated with a real separating function
and a continuous carrier map. -/
abbrev NormalizedMetric {X M : Type*} [MetricSpace X] [MetricSpace M]
    (h : C(X, ℝ)) (g : C(X, M)) := BoundedMetric (EnhancedMetric h g)

/-- The normalized metric induces the original topology. -/
def normalizedHomeomorph {X M : Type*} [MetricSpace X] [MetricSpace M]
    (h : C(X, ℝ)) (g : C(X, M)) : NormalizedMetric h g ≃ₜ X :=
  BoundedMetric.homeomorph.trans (EnhancedMetric.homeomorph h g)

/-- The carrier coordinate is nonexpanding after normalization when its image
has diameter at most one. -/
theorem lipschitz_normalized_map {X M : Type*} [MetricSpace X] [MetricSpace M]
    (h : C(X, ℝ)) (g : C(X, M)) (hg : ∀ x y, dist (g x) (g y) ≤ 1) :
    LipschitzWith 1 (g ∘ normalizedHomeomorph h g) := by
  apply LipschitzWith.of_dist_le_mul
  intro x y
  change dist (g x.val) (g y.val) ≤ (1 : ℝ) *
    min 1 (max (dist (show X from x.val) y.val)
      (max (dist (h x.val) (h y.val)) (dist (g x.val) (g y.val))))
  rw [one_mul]
  exact le_min (hg _ _) ((le_max_right _ _).trans (le_max_right _ _))

/-- Real separation of the ports becomes exact unit distance after normalization. -/
theorem normalized_dist_eq_one {X M : Type*} [MetricSpace X] [MetricSpace M]
    (h : C(X, ℝ)) (g : C(X, M)) {x y : X} (hxy : 1 ≤ dist (h x) (h y)) :
    dist ((normalizedHomeomorph h g).symm x) ((normalizedHomeomorph h g).symm y) = 1 := by
  apply min_eq_left
  exact hxy.trans ((le_max_left _ _).trans (le_max_right _ _))

/-- A countable closed discrete set can be uniformly separated by one continuous
real-valued function, using Tietze extension. -/
theorem exists_separating_function {X : Type*} [TopologicalSpace X] [NormalSpace X]
    (F : Set X) [Countable F] [DiscreteTopology F] (hF : IsClosed F) :
    ∃ h : C(X, ℝ), ∀ x y : F, x ≠ y → 1 ≤ dist (h x) (h y) := by
  obtain ⟨n, hn⟩ := Countable.exists_injective_nat F
  let f : C(F, ℝ) := ⟨fun x ↦ (n x : ℝ), continuous_of_discreteTopology⟩
  obtain ⟨h, hh⟩ := f.exists_restrict_eq hF
  refine ⟨h, fun x y hxy ↦ ?_⟩
  have hx : h x = (n x : ℝ) := congrArg (fun q : C(F, ℝ) ↦ q x) hh
  have hy : h y = (n y : ℝ) := congrArg (fun q : C(F, ℝ) ↦ q y) hh
  rw [hx, hy, Real.dist_eq]
  rcases lt_or_gt_of_ne (fun h ↦ hxy (hn h)) with hlt | hlt
  · have hle : (n x : ℝ) + 1 ≤ n y := by exact_mod_cast Nat.succ_le_of_lt hlt
    linarith [neg_le_abs ((n x : ℝ) - n y)]
  · have hle : (n y : ℝ) + 1 ≤ n x := by exact_mod_cast Nat.succ_le_of_lt hlt
    linarith [le_abs_self ((n x : ℝ) - n y)]

/-- A chosen continuous real function separating the prescribed ports. -/
def separatingFunction {X : Type*} [TopologicalSpace X] [NormalSpace X]
    (F : Set X) [Countable F] [DiscreteTopology F] (hF : IsClosed F) : C(X, ℝ) :=
  (exists_separating_function F hF).choose

/-- The chosen separating function separates distinct ports by at least one. -/
theorem separatingFunction_dist {X : Type*} [TopologicalSpace X] [NormalSpace X]
    (F : Set X) [Countable F] [DiscreteTopology F] (hF : IsClosed F)
    (x y : F) (hxy : x ≠ y) :
    1 ≤ dist (separatingFunction F hF x) (separatingFunction F hF y) :=
  (exists_separating_function F hF).choose_spec x y hxy

end TopologyByExample.MetricAmalgam
end

/-! ## Padding a bounded piece by its missing core labels -/

noncomputable section
open Set Function Metric Topology

namespace TopologyByExample.MetricAmalgam

/-- A type equipped with the discrete metric of unit separation. -/
structure DiscreteCore (K : Type*) where
  /-- The underlying label. -/
  val : K

namespace DiscreteCore

variable {K : Type*}

instance : MetricSpace (DiscreteCore K) := by
  classical
  exact
    { dist := fun x y ↦ if x = y then 0 else 1
      dist_self := fun x ↦ by simp
      dist_comm := fun x y ↦ by simp only [eq_comm]
      dist_triangle := fun x y z ↦ by
        by_cases hxy : x = y <;> by_cases hyz : y = z <;>
          by_cases hxz : x = z <;> simp_all
      eq_of_dist_eq_zero := fun {x y} h ↦ by simpa using h }

/-- Distinct labels have distance one. -/
theorem dist_eq_one {x y : DiscreteCore K} (h : x ≠ y) : dist x y = 1 := by
  classical
  change (if x = y then 0 else 1) = 1
  simp [h]

instance : DiscreteUniformity (DiscreteCore K) := by
  constructor
  apply Metric.uniformSpace_eq_bot.mpr
  refine ⟨1, zero_lt_one, fun x y hxy ↦ ?_⟩
  exact le_of_eq (dist_eq_one hxy).symm

/-- Every discrete-core distance is at most one. -/
theorem dist_le_one (x y : DiscreteCore K) : dist x y ≤ 1 := by
  classical
  change (if x = y then (0 : ℝ) else 1) ≤ 1
  split_ifs <;> norm_num

/-- The discrete wrapper is equivalent to the underlying labels. -/
def equiv : DiscreteCore K ≃ K where
  toFun := val
  invFun := mk
  left_inv _ := rfl
  right_inv _ := rfl

instance [Nonempty K] : Nonempty (DiscreteCore K) := ⟨⟨Classical.arbitrary K⟩⟩

instance [Infinite K] : Infinite (DiscreteCore K) :=
  Infinite.of_injective equiv.symm equiv.symm.injective

end DiscreteCore

/-- The usual disjoint sum with its standard complete sum metric. -/
def SumMetric (X Y : Type*) := X ⊕ Y

namespace SumMetric

variable {X Y : Type*}

instance [TopologicalSpace X] [TopologicalSpace Y] : TopologicalSpace (SumMetric X Y) :=
  inferInstanceAs (TopologicalSpace (X ⊕ Y))

instance [MetricSpace X] [MetricSpace Y] : MetricSpace (SumMetric X Y) := Metric.metricSpaceSum

instance [MetricSpace X] [MetricSpace Y] [CompleteSpace X] [CompleteSpace Y] :
    CompleteSpace (SumMetric X Y) := inferInstanceAs (CompleteSpace (X ⊕ Y))

instance [TopologicalSpace X] [TopologicalSpace Y]
    [TotallyDisconnectedSpace X] [TotallyDisconnectedSpace Y] :
    TotallyDisconnectedSpace (SumMetric X Y) := inferInstanceAs (TotallyDisconnectedSpace (X ⊕ Y))

end SumMetric

/-- A disjoint sum whose cross-distances are one. -/
abbrev UnitSum (X Y : Type*) := BoundedMetric (SumMetric X Y)

namespace UnitSum

variable {X Y : Type*} [MetricSpace X] [MetricSpace Y]

/-- The left inclusion into the unit-distance sum. -/
def inl (x : X) : UnitSum X Y := ⟨Sum.inl x⟩

/-- The right inclusion into the unit-distance sum. -/
def inr (y : Y) : UnitSum X Y := ⟨Sum.inr y⟩

/-- The unit-distance sum has the ordinary disjoint-sum topology. -/
def homeomorph : UnitSum X Y ≃ₜ X ⊕ Y := BoundedMetric.homeomorph

/-- Left distances are the truncated original distances. -/
theorem dist_inl (x y : X) : dist (inl (Y := Y) x) (inl y) = min 1 (dist x y) := rfl

/-- Right distances are the truncated original distances. -/
theorem dist_inr (x y : Y) : dist (inr (X := X) x) (inr y) = min 1 (dist x y) := rfl

/-- Cross-distances in the unit-distance sum are one. -/
theorem dist_inl_inr (x : X) (y : Y) : dist (inl x) (inr y) = 1 := by
  apply min_eq_left
  exact Metric.Sum.one_le_dist_inl_inr

/-- A unit-bounded left summand embeds isometrically. -/
theorem isometry_inl (hX : ∀ x y : X, dist x y ≤ 1) : Isometry (inl (X := X) (Y := Y)) :=
  Isometry.of_dist_eq fun x y ↦ (dist_inl x y).trans (min_eq_right (hX x y))

/-- A unit-bounded right summand embeds isometrically. -/
theorem isometry_inr (hY : ∀ x y : Y, dist x y ≤ 1) : Isometry (inr (X := X) (Y := Y)) :=
  Isometry.of_dist_eq fun x y ↦ (dist_inr x y).trans (min_eq_right (hY x y))

end UnitSum

/-- Add every missing label as an isolated point. -/
abbrev Padding (X K : Type*) (L : Set K) := UnitSum X (DiscreteCore ↥(Lᶜ))

namespace Padding

variable {X K : Type*} [MetricSpace X] (L : Set K) (p : L → X)

/-- The common-core inclusion in a padded piece. -/
def port (k : DiscreteCore K) : Padding X K L := by
  classical
  exact if hk : k.val ∈ L then UnitSum.inl (p ⟨k.val, hk⟩)
    else UnitSum.inr ⟨⟨k.val, hk⟩⟩

omit [MetricSpace X] in
/-- A present label is sent to its original port. -/
theorem port_mem (k : K) (hk : k ∈ L) :
    port L p ⟨k⟩ = UnitSum.inl (p ⟨k, hk⟩) := by simp [port, hk]

omit [MetricSpace X] in
/-- A missing label is sent to its added isolated point. -/
theorem port_notMem (k : K) (hk : k ∉ L) :
    port L p ⟨k⟩ = UnitSum.inr ⟨⟨k, hk⟩⟩ := by simp [port, hk]

/-- Unit-separated original ports and isolated missing labels give an isometric
copy of the entire core. -/
theorem isometry_port (hp : ∀ a b : L, a ≠ b → dist (p a) (p b) = 1) : Isometry (port L p) := by
  classical
  apply Isometry.of_dist_eq
  intro a b
  by_cases hab : a = b
  · simp [hab]
  rw [DiscreteCore.dist_eq_one hab]
  have hv : a.val ≠ b.val := fun h ↦ hab (DiscreteCore.equiv.injective h)
  by_cases ha : a.val ∈ L <;> by_cases hb : b.val ∈ L
  · rw [show a = DiscreteCore.mk a.val from rfl, show b = DiscreteCore.mk b.val from rfl,
      port_mem L p _ ha, port_mem L p _ hb, UnitSum.dist_inl]
    rw [hp _ _ (fun h ↦ hv (congrArg Subtype.val h))]
    simp
  · rw [show a = DiscreteCore.mk a.val from rfl, show b = DiscreteCore.mk b.val from rfl,
      port_mem L p _ ha, port_notMem L p _ hb, UnitSum.dist_inl_inr]
  · rw [dist_comm, show a = DiscreteCore.mk a.val from rfl,
      show b = DiscreteCore.mk b.val from rfl, port_mem L p _ hb, port_notMem L p _ ha,
      UnitSum.dist_inl_inr]
  · rw [show a = DiscreteCore.mk a.val from rfl, show b = DiscreteCore.mk b.val from rfl,
      port_notMem L p _ ha, port_notMem L p _ hb, UnitSum.dist_inr]
    have hn : (DiscreteCore.mk (⟨a.val, ha⟩ : ↥(Lᶜ))) ≠ ⟨⟨b.val, hb⟩⟩ :=
      fun h ↦ hv (congrArg (fun k ↦ k.val.val) h)
    rw [DiscreteCore.dist_eq_one hn]
    simp

/-- Every color in a punctured piece occurs on one of its surviving ports. -/
def DetectsPortColors : Prop :=
  ∀ (F : Set X), F.Finite → ∀ f : ↥(Fᶜ) → Bool, Continuous f →
    ∀ x : ↥(Fᶜ), ∃ (k : L) (hk : p k ∉ F), f ⟨p k, hk⟩ = f x

/-- Adding missing labels preserves robust detection of colors by ports. -/
theorem detectsPortColors (hX : ∀ x y : X, dist x y ≤ 1)
    (hdet : DetectsPortColors L p) (F : Set (Padding X K L)) (hF : F.Finite)
    (f : ↥(Fᶜ) → Bool) (hf : Continuous f) (x : ↥(Fᶜ)) :
    ∃ (k : DiscreteCore K) (hk : port L p k ∉ F), f ⟨port L p k, hk⟩ = f x := by
  let inc : X → Padding X K L := UnitSum.inl
  have hi : Isometry inc := UnitSum.isometry_inl hX
  let P : Set X := inc ⁻¹' F
  have hP : P.Finite := hF.preimage hi.injective.injOn
  let into : ↥(Pᶜ) → ↥(Fᶜ) := fun z ↦ ⟨inc z, z.property⟩
  have hinto : Continuous into := (hi.continuous.comp continuous_subtypeVal).subtype_mk _
  rcases x with ⟨⟨x | x⟩, hx⟩
  · obtain ⟨k, hk, heq⟩ := hdet P hP (f ∘ into) (hf.comp hinto) ⟨x, hx⟩
    have hport : port L p ⟨k.val⟩ = inc (p k) := port_mem L p k.val k.property
    refine ⟨⟨k.val⟩, hport ▸ hk, ?_⟩
    convert heq using 1
    · congr 1
      exact Subtype.ext hport
    · rfl
  · have heq : port L p ⟨x.val.val⟩ = UnitSum.inr x := port_notMem L p _ x.val.property
    refine ⟨⟨x.val.val⟩, heq ▸ hx, ?_⟩
    congr 1
    exact Subtype.ext heq

variable {M : Type*} [MetricSpace M] (g : X → M) (c : K → M)

/-- Extend the carrier map to the newly added labels. -/
def map (x : Padding X K L) : M := Sum.elim g (fun k ↦ c k.val.val) x.val

omit [MetricSpace X] [MetricSpace M] in
/-- The extended map agrees with the original map on the original summand. -/
theorem map_inl (x : X) : map L g c (UnitSum.inl x) = g x := rfl

omit [MetricSpace X] [MetricSpace M] in
/-- The extended map sends a missing label to its carrier point. -/
theorem map_inr (k : DiscreteCore ↥(Lᶜ)) : map L g c (UnitSum.inr k) = c k.val.val := rfl

/-- Padding preserves a unit Lipschitz bound when the carrier has diameter at most one. -/
theorem lipschitz_map (hg : LipschitzWith 1 g) (hM : ∀ a b : M, dist a b ≤ 1) :
    LipschitzWith 1 (map L g c) := by
  apply LipschitzWith.of_dist_le_mul
  rintro ⟨a | a⟩ ⟨b | b⟩ <;> simp only [NNReal.coe_one, one_mul]
  · exact le_min (hM _ _) (hg.dist_le_mul a b |>.trans_eq (one_mul _))
  · exact (hM _ _).trans_eq (UnitSum.dist_inl_inr a b).symm
  · exact (hM _ _).trans_eq ((dist_comm (UnitSum.inr a) (UnitSum.inl b)).trans
      (UnitSum.dist_inl_inr b a)).symm
  · by_cases hab : a = b
    · simp [hab]
    · change dist (c a.val.val) (c b.val.val) ≤ min 1 (dist a b)
      rw [DiscreteCore.dist_eq_one hab, min_self]
      exact hM _ _

omit [MetricSpace X] [MetricSpace M] in
/-- The padded map has the prescribed value at every core port. -/
theorem map_port (hc : ∀ k : L, g (p k) = c k) (k : DiscreteCore K) :
    map L g c (port L p k) = c k.val := by
  classical
  by_cases hk : k.val ∈ L
  · rw [show k = DiscreteCore.mk k.val from rfl, port_mem L p _ hk, map_inl, hc]
  · rw [show k = DiscreteCore.mk k.val from rfl, port_notMem L p _ hk, map_inr]

omit [MetricSpace X] [MetricSpace M] in
/-- Singleton core fibers are preserved when missing labels are padded in. -/
theorem eq_port_of_map_eq (hc : Injective c)
    (hcore : ∀ x k, g x = c k → ∃ hk : k ∈ L, x = p ⟨k, hk⟩)
    (x : Padding X K L) (k : DiscreteCore K) (hx : map L g c x = c k.val) :
    x = port L p k := by
  classical
  rcases x with ⟨x | x⟩
  · obtain ⟨hk, heq⟩ := hcore x k.val hx
    rw [show k = DiscreteCore.mk k.val from rfl, port_mem L p _ hk, heq]
    rfl
  · have heq : x.val.val = k.val := hc hx
    have hk : k.val ∉ L := heq ▸ x.val.property
    rw [show k = DiscreteCore.mk k.val from rfl, port_notMem L p _ hk]
    exact congrArg (fun z ↦ UnitSum.inr (X := X) (DiscreteCore.mk z))
      (Subtype.ext heq)

end Padding

end TopologyByExample.MetricAmalgam
end

/-! ## Completed-row data for the thin Polish seed -/

noncomputable section
open Set Topology Filter

namespace TopologyByExample.Conj5ThinSeed

/-- The compact horizontal Cantor coordinate. -/
abbrev Horizontal := ↥cantorSet

/-- The ambient plane relative to the horizontal Cantor set. -/
abbrev Ambient := Horizontal × ℝ

/-- The closed vertical band between two endpoint functions. -/
def band (lower upper : Horizontal → ℝ) : Set Ambient :=
  {p | lower p.1 ≤ p.2 ∧ p.2 ≤ upper p.1}

/-- Geometric data for pairwise disjoint completed rows with dense jump ports. -/
structure StripData where
  /-- The lower endpoint of each vertical row fiber. -/
  lower : ℕ → Horizontal → ℝ
  /-- The upper endpoint of each vertical row fiber. -/
  upper : ℕ → Horizontal → ℝ
  /-- Lower endpoints are lower semicontinuous. -/
  lower_semicontinuous : ∀ n, LowerSemicontinuous (lower n)
  /-- Upper endpoints are upper semicontinuous. -/
  upper_semicontinuous : ∀ n, UpperSemicontinuous (upper n)
  /-- Every vertical row fiber is nonempty. -/
  lower_le_upper : ∀ n c, lower n c ≤ upper n c
  /-- Every completed row is compact. -/
  compact_band : ∀ n, IsCompact (band (lower n) (upper n))
  /-- Distinct completed rows are disjoint. -/
  disjoint_band : Pairwise (fun n m ↦ Disjoint (band (lower n) (upper n))
    (band (lower m) (upper m)))
  /-- The coordinate of each prescribed midpoint port. -/
  coordinate : ℕ × ℕ → Horizontal
  /-- No two midpoint ports, even in different rows, share a coordinate. -/
  coordinate_injective : Function.Injective coordinate
  /-- The jump coordinates are dense in each row. -/
  dense_coordinate : ∀ n, DenseRange (fun k ↦ coordinate (n, k))
  /-- Every jump coordinate is accumulated from the left. -/
  left_accumulation : ∀ j, coordinate j ∈ closure (Iio (coordinate j))
  /-- Every jump coordinate is accumulated from the right. -/
  right_accumulation : ∀ j, coordinate j ∈ closure (Ioi (coordinate j))
  /-- The height of each prescribed midpoint port. -/
  midpoint : ℕ × ℕ → ℝ
  /-- Every midpoint lies strictly above its lower endpoint. -/
  lower_lt_midpoint : ∀ j, lower j.1 (coordinate j) < midpoint j
  /-- Every midpoint lies strictly below its upper endpoint. -/
  midpoint_lt_upper : ∀ j, midpoint j < upper j.1 (coordinate j)
  /-- Away from its own jump coordinates, a row has singleton fibers. -/
  singleton_fiber : ∀ n c, c ∉ range (fun k ↦ coordinate (n, k)) →
    lower n c = upper n c
  /-- Both row endpoints approach the lower endpoint from the left of a jump. -/
  left_limit : ∀ j, Tendsto (fun c ↦ (lower j.1 c, upper j.1 c))
    (𝓝[Iio (coordinate j)] (coordinate j))
    (𝓝 (lower j.1 (coordinate j), lower j.1 (coordinate j)))
  /-- Both row endpoints approach the upper endpoint from the right of a jump. -/
  right_limit : ∀ j, Tendsto (fun c ↦ (lower j.1 c, upper j.1 c))
    (𝓝[Ioi (coordinate j)] (coordinate j))
    (𝓝 (upper j.1 (coordinate j), upper j.1 (coordinate j)))
  /-- Each row has vertical oscillation at most one. -/
  vertical_bound : ∀ (n : ℕ) (p : Ambient), p ∈ band (lower n) (upper n) →
    ∀ (q : Ambient), q ∈ band (lower n) (upper n) → dist p.2 q.2 ≤ 1
  /-- Every nonempty open vertical interval meets a completed row. -/
  vertical_dense : ∀ (c : Horizontal) (a b : ℝ), a < b →
    ∃ n t, t ∈ Ioo a b ∧ (c, t) ∈ band (lower n) (upper n)

namespace StripData

variable (d : StripData)

/-- One completed row. -/
def row (n : ℕ) : Set Ambient := band (d.lower n) (d.upper n)

/-- The point of the ambient plane at a prescribed midpoint. -/
def port (j : ℕ × ℕ) : Ambient := (d.coordinate j, d.midpoint j)

/-- The retained midpoint ports in one row. -/
def ports (n : ℕ) : Set Ambient := range (fun k ↦ d.port (n, k))

/-- All exceptional horizontal jump coordinates. -/
def exceptional : Set Horizontal := range d.coordinate

/-- The full strip retains midpoint ports and deletes the rest of every row. -/
def strip : Set Ambient := (⋃ n, d.row n \ d.ports n)ᶜ

/-- The open region strictly above the boundary row. -/
def upperDomain : Set Ambient := {p | d.upper 0 p.1 < p.2}

/-- The horizontal coordinates of the boundary ports. -/
def boundaryCoordinates : Set Horizontal := range (fun k ↦ d.coordinate (0, k))

/-- The thin upper seed retains only the port on every boundary-port fiber. -/
def thin : Set Ambient := d.ports 0 ∪
  ((d.strip ∩ d.upperDomain) \ Prod.fst ⁻¹' d.boundaryCoordinates)

/-- Generic coordinates avoid every jump and every point in a specified deleted set. -/
def genericCoordinates (F : Set Ambient) : Set Horizontal :=
  (d.exceptional ∪ Prod.fst '' F)ᶜ

/-- The full open upper rays over generic coordinates. -/
def genericDomain (F : Set Ambient) : Set Ambient :=
  d.upperDomain ∩ Prod.fst ⁻¹' d.genericCoordinates F

/-- The actual topological seed. -/
abbrev Space := ↥d.thin

/-- Every retained midpoint belongs to its completed row. -/
theorem port_mem_row (j : ℕ × ℕ) : d.port j ∈ d.row j.1 :=
  ⟨(d.lower_lt_midpoint j).le, (d.midpoint_lt_upper j).le⟩

/-- A retained midpoint is not deleted by any row. -/
theorem port_mem_strip (j : ℕ × ℕ) : d.port j ∈ d.strip := by
  intro h
  obtain ⟨n, hn, hnot⟩ := mem_iUnion.mp h
  by_cases hnj : n = j.1
  · subst n
    exact hnot ⟨j.2, rfl⟩
  · exact (disjoint_left.mp (d.disjoint_band hnj)) hn (d.port_mem_row j)

/-- Every boundary port survives in the thinned seed. -/
theorem boundary_port_mem_thin (k : ℕ) : d.port (0, k) ∈ d.thin :=
  Or.inl ⟨k, rfl⟩

/-- The boundary port inclusion in the actual seed. -/
def boundaryPort (k : ℕ) : d.Space := ⟨d.port (0, k), d.boundary_port_mem_thin k⟩

/-- The horizontal coordinate map of the actual seed. -/
def projection (x : d.Space) : Horizontal := x.val.1

/-- The seed coordinate map is continuous. -/
theorem continuous_projection : Continuous d.projection :=
  continuous_fst.comp continuous_subtypeVal

/-- Every thin-seed point belongs to the full strip. -/
theorem thin_subset_strip : d.thin ⊆ d.strip := by
  rintro x (⟨k, rfl⟩ | hx)
  · exact d.port_mem_strip (0, k)
  · exact hx.1.1

/-- Projection fibers over the boundary coordinates contain only their port. -/
theorem projection_eq_iff (x : d.Space) (k : ℕ) :
    d.projection x = d.coordinate (0, k) ↔ x = d.boundaryPort k := by
  constructor
  · intro h
    apply Subtype.ext
    rcases x.property with ⟨l, hl⟩ | hx
    · have heq : d.coordinate (0, l) = d.coordinate (0, k) :=
        (congrArg Prod.fst hl).trans h
      have hlk : l = k := congrArg Prod.snd (d.coordinate_injective heq)
      simpa [hlk, boundaryPort] using hl.symm
    · exact False.elim (hx.2 ⟨k, h.symm⟩)
  · rintro rfl
    rfl

end StripData

end TopologyByExample.Conj5ThinSeed
end

end

end _Consolidated_001

-- Source: TopologyByExample.Theorems.CompleteBiconnectedPart05
section _Consolidated_002

/-!
# Complete metric biconnected space theorems (part 5)

Consolidated module combining the following components:
- `CompleteBiconnectedThinSeedCrossing`: Closed interfaces in the thin-seed crossing argument
- `CompleteBiconnectedThinSeedCrossingBridge`: The midpoint bridge in the thin-seed crossing
  argument
- `CompleteBiconnectedThinSeedFormulaKernel`: Analytic kernels for a strip with dense completed
  jumps
- `CompleteBiconnectedThinSeedFormulaTilt`: A continuous increasing tilt with prescribed
  vertical tangents
- `CompleteBiconnectedThinSeedFormulaSeries`: Uniformly bounded radial series
- `CompleteBiconnectedThinSeedFormulaCompletion`: Semicontinuous envelopes of the completed
  radial jumps
- `CompleteBiconnectedThinSeedFormulaRows`: Compact pairwise disjoint completed rows
- `CompleteBiconnectedThinSeedFormulaDensity`: Vertical density of the completed rows
- `CompleteBiconnectedThinSeedFormulaTangents`: Oriented radial limits along the tilted rows

This file was written by Codex (OpenAI's AI model) and Gemini (Google's AI model) working under
the direction of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

/-! ## Closed interfaces in the thin-seed crossing argument -/

noncomputable section
open Set Topology

namespace TopologyByExample.Conj5ThinSeed

section ClosedCover

variable {X : Type*} [TopologicalSpace X]

/-- A connected set avoiding the interface of a closed cover stays on one side. -/
theorem subset_left_of_closed_cover {S A B : Set X} (hS : IsPreconnected S)
    (hA : IsClosed A) (hB : IsClosed B) (hcover : S ⊆ A ∪ B)
    (havoid : ∀ x ∈ S, x ∉ A ∩ B) (hstart : (S ∩ A).Nonempty) : S ⊆ A := by
  obtain ⟨x, hxS, hxA⟩ := hstart
  intro y hyS
  by_contra hyA
  have hxB : x ∉ B := fun h ↦ havoid x hxS ⟨hxA, h⟩
  have hcomp : S ⊆ Bᶜ ∪ Aᶜ := by
    intro z hz
    by_cases hzB : z ∈ B
    · exact Or.inr (fun hzA ↦ havoid z hz ⟨hzA, hzB⟩)
    · exact Or.inl hzB
  obtain ⟨z, hzS, hzB, hzA⟩ := hS Bᶜ Aᶜ hB.isOpen_compl hA.isOpen_compl hcomp
    ⟨x, hxS, hxB⟩ ⟨y, hyS, hyA⟩
  exact (hcover hzS).elim hzA hzB

/-- A countable closed cover of a nonempty Baire subspace has a locally unique
covering member on some nonempty relative open set. -/
theorem exists_open_localization {H : Set X} [BaireSpace H] (hH : H.Nonempty)
    (D : ℕ → Set X) (hD : ∀ n, IsClosed (D n)) (hcover : H ⊆ ⋃ n, D n) :
    ∃ (n : ℕ) (U : Set X), IsOpen U ∧ (H ∩ U).Nonempty ∧ H ∩ U ⊆ D n := by
  have : Nonempty H := hH.to_subtype
  have hc : ∀ n, IsClosed (Subtype.val ⁻¹' D n : Set H) :=
    fun n ↦ (hD n).preimage continuous_subtypeVal
  have hcov : (⋃ n, (Subtype.val ⁻¹' D n : Set H)) = univ := by
    apply eq_univ_of_forall
    intro x
    obtain ⟨n, hn⟩ := mem_iUnion.mp (hcover x.property)
    exact mem_iUnion.mpr ⟨n, hn⟩
  obtain ⟨n, hn⟩ := nonempty_interior_of_iUnion_of_closed hc hcov
  obtain ⟨U, hU, heq⟩ := isOpen_induced_iff.mp
    (isOpen_interior : IsOpen (interior (Subtype.val ⁻¹' D n : Set H)))
  refine ⟨n, U, hU, ?_, ?_⟩
  · obtain ⟨x, hx⟩ := hn
    refine ⟨x, x.property, ?_⟩
    change x ∈ Subtype.val ⁻¹' U
    rw [heq]
    exact hx
  · rintro x ⟨hxH, hxU⟩
    have hx : (⟨x, hxH⟩ : H) ∈ interior (Subtype.val ⁻¹' D n : Set H) := by
      rw [← heq]
      exact hxU
    exact (interior_subset : interior (Subtype.val ⁻¹' D n : Set H) ⊆
      Subtype.val ⁻¹' D n) hx

/-- A closed binary cover whose only possible interface is one interior point
cannot change color twice along an interval. -/
theorem interval_subset_of_closed_cover {A B : Set ℝ} (hA : IsClosed A) (hB : IsClosed B)
    {a t b : ℝ} (hat : a < t) (htb : t < b) (hcover : Icc a b ⊆ A ∪ B)
    (hinterface : ∀ x ∈ Icc a b, x ∈ A ∩ B → x = t) (ha : a ∈ A) (hb : b ∈ A) :
    Icc a b ⊆ A := by
  have hl : Ico a t ⊆ A := subset_left_of_closed_cover isPreconnected_Ico hA hB
    (fun x hx ↦ hcover ⟨hx.1, hx.2.le.trans htb.le⟩)
    (fun x hx h ↦ hx.2.ne (hinterface x ⟨hx.1, hx.2.le.trans htb.le⟩ h))
    ⟨a, ⟨le_rfl, hat⟩, ha⟩
  have hr : Ioc t b ⊆ A := subset_left_of_closed_cover isPreconnected_Ioc hA hB
    (fun x hx ↦ hcover ⟨hat.le.trans hx.1.le, hx.2⟩)
    (fun x hx h ↦ hx.1.ne' (hinterface x ⟨hat.le.trans hx.1.le, hx.2⟩ h))
    ⟨b, ⟨htb, le_rfl⟩, hb⟩
  have hm : t ∈ A := by
    apply (closure_minimal hl hA)
    rw [closure_Ico hat.ne]
    exact ⟨hat.le, le_rfl⟩
  intro x hx
  rcases lt_trichotomy x t with h | rfl | h
  · exact hl ⟨hx.1, h⟩
  · exact hm
  · exact hr ⟨h, hx.2⟩

/-- If both horizontal anchors have one color, vertical connectedness fills
an entire rectangle with that color when the interface is confined to a graph. -/
theorem rectangle_subset_of_closed_cover {A B : Set (X × ℝ)}
    (hA : IsClosed A) (hB : IsClosed B) {U : Set X} {a b : ℝ} {g : X → ℝ}
    (hbound : ∀ x ∈ U, a < g x ∧ g x < b) (hcover : U ×ˢ Icc a b ⊆ A ∪ B)
    (hinterface : ∀ p ∈ U ×ˢ Icc a b, p ∈ A ∩ B → p.2 = g p.1)
    (ha : ∀ x ∈ U, (x, a) ∈ A) (hb : ∀ x ∈ U, (x, b) ∈ A) :
    U ×ˢ Icc a b ⊆ A := by
  rintro ⟨x, t⟩ ⟨hx, ht⟩
  have hc : Continuous (fun y : ℝ ↦ (x, y)) := continuous_const.prodMk continuous_id
  exact interval_subset_of_closed_cover (hA.preimage hc) (hB.preimage hc)
    (hbound x hx).1 (hbound x hx).2 (fun y hy ↦ hcover ⟨hx, hy⟩)
    (fun y hy h ↦ hinterface (x, y) ⟨hx, hy⟩ h) (ha x hx) (hb x hx) ht

/-- At a genuine interface confined to a continuous graph, anchors above and
below the graph cannot both lie on the same closed side. -/
theorem not_both_anchors_of_graph_interface {A B : Set (X × ℝ)}
    (hA : IsClosed A) (hB : IsClosed B) {U : Set X} (hU : IsOpen U)
    {c : X} (hc : c ∈ U) {g : X → ℝ} (hg : ContinuousAt g c)
    {α a b β : ℝ} (hα : α < a) (ha : a < g c) (hb : g c < b) (hβ : b < β)
    (hcover : U ×ˢ Ioo α β ⊆ A ∪ B)
    (hinterface : ∀ p ∈ U ×ˢ Ioo α β, p ∈ A ∩ B → p.2 = g p.1)
    (hp : (c, g c) ∈ closure (B \ A)) : ¬((c, a) ∈ A ∧ (c, b) ∈ A) := by
  rintro ⟨hca, hcb⟩
  have hcaB : (c, a) ∉ B := fun h ↦ ha.ne
    (hinterface (c, a) ⟨hc, hα, ha.trans (hb.trans hβ)⟩ ⟨hca, h⟩)
  have hcbB : (c, b) ∉ B := fun h ↦ hb.ne'
    (hinterface (c, b) ⟨hc, hα.trans (ha.trans hb), hβ⟩ ⟨hcb, h⟩)
  have hcaN : {x : X | (x, a) ∉ B} ∈ 𝓝 c :=
    ((hB.isOpen_compl).preimage (continuous_id.prodMk continuous_const)).mem_nhds hcaB
  have hcbN : {x : X | (x, b) ∉ B} ∈ 𝓝 c :=
    ((hB.isOpen_compl).preimage (continuous_id.prodMk continuous_const)).mem_nhds hcbB
  have hN : {x : X | x ∈ U ∧ (x, a) ∉ B ∧ (x, b) ∉ B ∧ a < g x ∧ g x < b} ∈ 𝓝 c := by
    filter_upwards [hU.mem_nhds hc, hcaN, hcbN, hg (Ioo_mem_nhds ha hb)]
      with x hx hxA hxB hxg
    exact ⟨hx, hxA, hxB, hxg⟩
  obtain ⟨V, hVsub, hVopen, hcV⟩ := mem_nhds_iff.mp hN
  have hfill : V ×ˢ Icc a b ⊆ A := rectangle_subset_of_closed_cover hA hB
    (fun x hx ↦ (hVsub hx).2.2.2)
    (fun p hp ↦ hcover ⟨(hVsub hp.1).1, hα.trans_le hp.2.1, hp.2.2.trans_lt hβ⟩)
    (fun p hp h ↦ hinterface p
      ⟨(hVsub hp.1).1, hα.trans_le hp.2.1, hp.2.2.trans_lt hβ⟩ h)
    (fun x hx ↦ (hcover ⟨(hVsub hx).1, hα, ha.trans (hb.trans hβ)⟩).resolve_right
      (hVsub hx).2.1)
    (fun x hx ↦ (hcover ⟨(hVsub hx).1, hα.trans (ha.trans hb), hβ⟩).resolve_right
      (hVsub hx).2.2.1)
  obtain ⟨p, hpV, hpB, hpA⟩ := (mem_closure_iff.mp hp) (V ×ˢ Ioo a b)
    (hVopen.prod isOpen_Ioo) ⟨hcV, ha, hb⟩
  exact hpA (hfill ⟨hpV.1, hpV.2.1.le, hpV.2.2.le⟩)

/-- The lower and upper portions of a rectangle have the two specified colors. -/
def OppositeBands (A B : Set (X × ℝ)) (U : Set X) (g : X → ℝ) (a b : ℝ) : Prop :=
  (∀ x ∈ U, ∀ t ∈ Ioo a b, t < g x → (x, t) ∈ A) ∧
  (∀ x ∈ U, ∀ t ∈ Ioo a b, g x < t → (x, t) ∈ B)

/-- Oppositely colored anchors determine the colors of nearby vertical regions
on the two sides of an interface graph. -/
theorem opposite_bands_of_anchors {A B : Set (X × ℝ)}
    (hA : IsClosed A) (hB : IsClosed B) {U : Set X} (hU : IsOpen U)
    {c : X} (hc : c ∈ U) {g : X → ℝ} (hg : ContinuousAt g c)
    {α a b β : ℝ} (hα : α < a) (ha : a < g c) (hb : g c < b) (hβ : b < β)
    (hcover : U ×ˢ Ioo α β ⊆ A ∪ B)
    (hinterface : ∀ p ∈ U ×ˢ Ioo α β, p ∈ A ∩ B → p.2 = g p.1)
    (hca : (c, a) ∈ A) (hcb : (c, b) ∈ B) :
    ∃ V : Set X, IsOpen V ∧ c ∈ V ∧ V ⊆ U ∧ OppositeBands A B V g a b := by
  have hcaB : (c, a) ∉ B := fun h ↦ ha.ne
    (hinterface (c, a) ⟨hc, hα, ha.trans (hb.trans hβ)⟩ ⟨hca, h⟩)
  have hcbA : (c, b) ∉ A := fun h ↦ hb.ne'
    (hinterface (c, b) ⟨hc, hα.trans (ha.trans hb), hβ⟩ ⟨h, hcb⟩)
  have hcaN : {x : X | (x, a) ∉ B} ∈ 𝓝 c :=
    (hB.isOpen_compl.preimage (continuous_id.prodMk continuous_const)).mem_nhds hcaB
  have hcbN : {x : X | (x, b) ∉ A} ∈ 𝓝 c :=
    (hA.isOpen_compl.preimage (continuous_id.prodMk continuous_const)).mem_nhds hcbA
  have hN : {x : X | x ∈ U ∧ (x, a) ∉ B ∧ (x, b) ∉ A ∧ a < g x ∧ g x < b} ∈ 𝓝 c := by
    filter_upwards [hU.mem_nhds hc, hcaN, hcbN, hg (Ioo_mem_nhds ha hb)]
      with x hx hxA hxB hxg
    exact ⟨hx, hxA, hxB, hxg⟩
  obtain ⟨V, hVsub, hVopen, hcV⟩ := mem_nhds_iff.mp hN
  refine ⟨V, hVopen, hcV, fun x hx ↦ (hVsub hx).1, ?_, ?_⟩
  · intro x hx t ht htg
    have hbnd := (hVsub hx).2.2.2
    have hline : Continuous (fun y : ℝ ↦ (x, y)) := continuous_const.prodMk continuous_id
    have hcov : Ico a (g x) ⊆ (fun y ↦ (x, y)) ⁻¹' A ∪ (fun y ↦ (x, y)) ⁻¹' B :=
      fun y hy ↦ hcover ⟨(hVsub hx).1, hα.trans_le hy.1, hy.2.trans (hbnd.2.trans hβ)⟩
    have hav : ∀ y ∈ Ico a (g x), y ∉ ((fun y ↦ (x, y)) ⁻¹' A ∩
        (fun y ↦ (x, y)) ⁻¹' B) := by
      intro y hy h
      exact hy.2.ne (hinterface (x, y)
        ⟨(hVsub hx).1, hα.trans_le hy.1, hy.2.trans (hbnd.2.trans hβ)⟩ h)
    have hanchor : (x, a) ∈ A :=
      (hcover ⟨(hVsub hx).1, hα, ha.trans (hb.trans hβ)⟩).resolve_right (hVsub hx).2.1
    exact subset_left_of_closed_cover isPreconnected_Ico (hA.preimage hline)
      (hB.preimage hline) hcov hav ⟨a, ⟨le_rfl, hbnd.1⟩, hanchor⟩ ⟨ht.1.le, htg⟩
  · intro x hx t ht hgt
    have hbnd := (hVsub hx).2.2.2
    have hline : Continuous (fun y : ℝ ↦ (x, y)) := continuous_const.prodMk continuous_id
    have hcov : Ioc (g x) b ⊆ (fun y ↦ (x, y)) ⁻¹' B ∪ (fun y ↦ (x, y)) ⁻¹' A := by
      intro y hy
      exact (hcover ⟨(hVsub hx).1, (hα.trans hbnd.1).trans hy.1,
        hy.2.trans_lt hβ⟩).symm
    have hav : ∀ y ∈ Ioc (g x) b, y ∉ ((fun y ↦ (x, y)) ⁻¹' B ∩
        (fun y ↦ (x, y)) ⁻¹' A) := by
      intro y hy h
      exact hy.1.ne' (hinterface (x, y)
        ⟨(hVsub hx).1, (hα.trans hbnd.1).trans hy.1, hy.2.trans_lt hβ⟩ h.symm)
    have hanchor : (x, b) ∈ B :=
      (hcover ⟨(hVsub hx).1, hα.trans (ha.trans hb), hβ⟩).resolve_left (hVsub hx).2.2.1
    exact subset_left_of_closed_cover isPreconnected_Ioc (hB.preimage hline)
      (hA.preimage hline) hcov hav ⟨b, ⟨hbnd.2, le_rfl⟩, hanchor⟩ ⟨hgt, ht.2.le⟩

/-- A genuine closed interface along a continuous graph forces opposite colors
on the two nearby vertical regions. -/
theorem opposite_bands_of_graph_interface {A B : Set (X × ℝ)}
    (hA : IsClosed A) (hB : IsClosed B) {U : Set X} (hU : IsOpen U)
    {c : X} (hc : c ∈ U) {g : X → ℝ} (hg : ContinuousAt g c)
    {α a b β : ℝ} (hα : α < a) (ha : a < g c) (hb : g c < b) (hβ : b < β)
    (hcover : U ×ˢ Ioo α β ⊆ A ∪ B)
    (hinterface : ∀ p ∈ U ×ˢ Ioo α β, p ∈ A ∩ B → p.2 = g p.1)
    (hpA : (c, g c) ∈ closure (A \ B)) (hpB : (c, g c) ∈ closure (B \ A)) :
    ∃ V : Set X, IsOpen V ∧ c ∈ V ∧ V ⊆ U ∧
      (OppositeBands A B V g a b ∨ OppositeBands B A V g a b) := by
  have hl := hcover (show (c, a) ∈ U ×ˢ Ioo α β from
    ⟨hc, hα, ha.trans (hb.trans hβ)⟩)
  have hr := hcover (show (c, b) ∈ U ×ˢ Ioo α β from
    ⟨hc, hα.trans (ha.trans hb), hβ⟩)
  rcases hl with hl | hl
  · have hrB : (c, b) ∈ B := hr.resolve_left fun hrA ↦
      not_both_anchors_of_graph_interface hA hB hU hc hg hα ha hb hβ hcover hinterface hpB
        ⟨hl, hrA⟩
    obtain ⟨V, hV, hcV, hVU, hbands⟩ :=
      opposite_bands_of_anchors hA hB hU hc hg hα ha hb hβ hcover hinterface hl hrB
    exact ⟨V, hV, hcV, hVU, Or.inl hbands⟩
  · have hcover' : U ×ˢ Ioo α β ⊆ B ∪ A := fun p hp ↦ (hcover hp).symm
    have hinterface' : ∀ p ∈ U ×ˢ Ioo α β, p ∈ B ∩ A → p.2 = g p.1 :=
      fun p hp h ↦ hinterface p hp h.symm
    have hrA : (c, b) ∈ A := hr.resolve_right fun hrB ↦
      not_both_anchors_of_graph_interface hB hA hU hc hg hα ha hb hβ hcover' hinterface' hpA
        ⟨hl, hrB⟩
    obtain ⟨V, hV, hcV, hVU, hbands⟩ :=
      opposite_bands_of_anchors hB hA hU hc hg hα ha hb hβ hcover' hinterface' hl hrA
    exact ⟨V, hV, hcV, hVU, Or.inr hbands⟩

end ClosedCover

end TopologyByExample.Conj5ThinSeed
end

/-! ## The midpoint bridge in the thin-seed crossing argument -/

noncomputable section
open Set Topology Filter

namespace TopologyByExample.Conj5ThinSeed

/-- Intersecting an open set with a dense set does not lose any closure points. -/
theorem mem_closure_inter_dense {X : Type*} [TopologicalSpace X] {S G : Set X}
    (hS : IsOpen S) (hG : Dense G) {x : X} (hx : x ∈ closure S) :
    x ∈ closure (S ∩ G) := by
  have h := closure_mono (hG.open_subset_closure_inter hS) hx
  simpa only [closure_closure] using h

namespace StripData

variable (d : StripData)

/-- The left approach to a midpoint puts it in any closed set containing the
nearby generic region above its row. -/
theorem port_mem_of_upper_region {G U : Set Horizontal} (hG : Dense G) (hU : IsOpen U)
    {j : ℕ × ℕ} (hj : d.coordinate j ∈ U) {A : Set Ambient} (hA : IsClosed A)
    (hregion : ∀ c ∈ G, c ∈ U → d.upper j.1 c < d.midpoint j →
      (c, d.midpoint j) ∈ A) : d.port j ∈ A := by
  have : NeBot (𝓝[Iio (d.coordinate j)] (d.coordinate j)) :=
    mem_closure_iff_nhdsWithin_neBot.mp (d.left_accumulation j)
  let S : Set Horizontal := {c | d.upper j.1 c < d.midpoint j}
  have hS : IsOpen S := (d.upper_semicontinuous j.1).isOpen_preimage (d.midpoint j)
  have hcS : d.coordinate j ∈ closure S :=
    mem_closure_of_tendsto
      ((continuous_id.tendsto (d.coordinate j)).mono_left nhdsWithin_le_nhds)
      ((d.left_limit j).snd_nhds.eventually (Iio_mem_nhds (d.lower_lt_midpoint j)))
  have hcSU : d.coordinate j ∈ closure (S ∩ U) := hU.closure_inter ⟨hcS, hj⟩
  have hc : d.coordinate j ∈ closure ((S ∩ U) ∩ G) :=
    mem_closure_inter_dense (hS.inter hU) hG hcSU
  have hline : Continuous (fun c : Horizontal ↦ (c, d.midpoint j)) :=
    continuous_id.prodMk continuous_const
  have hsub : (S ∩ U) ∩ G ⊆ (fun c : Horizontal ↦ (c, d.midpoint j)) ⁻¹' A :=
    fun c hc ↦ hregion c hc.2 hc.1.2 hc.1.1
  exact (closure_minimal hsub (hA.preimage hline)) hc

/-- The right approach to a midpoint puts it in any closed set containing the
nearby generic region below its row. -/
theorem port_mem_of_lower_region {G U : Set Horizontal} (hG : Dense G) (hU : IsOpen U)
    {j : ℕ × ℕ} (hj : d.coordinate j ∈ U) {A : Set Ambient} (hA : IsClosed A)
    (hregion : ∀ c ∈ G, c ∈ U → d.midpoint j < d.lower j.1 c →
      (c, d.midpoint j) ∈ A) : d.port j ∈ A := by
  have : NeBot (𝓝[Ioi (d.coordinate j)] (d.coordinate j)) :=
    mem_closure_iff_nhdsWithin_neBot.mp (d.right_accumulation j)
  let S : Set Horizontal := {c | d.midpoint j < d.lower j.1 c}
  have hS : IsOpen S := (d.lower_semicontinuous j.1).isOpen_preimage (d.midpoint j)
  have hcS : d.coordinate j ∈ closure S :=
    mem_closure_of_tendsto
      ((continuous_id.tendsto (d.coordinate j)).mono_left nhdsWithin_le_nhds)
      ((d.right_limit j).fst_nhds.eventually (Ioi_mem_nhds (d.midpoint_lt_upper j)))
  have hcSU : d.coordinate j ∈ closure (S ∩ U) := hU.closure_inter ⟨hcS, hj⟩
  have hc : d.coordinate j ∈ closure ((S ∩ U) ∩ G) :=
    mem_closure_inter_dense (hS.inter hU) hG hcSU
  have hline : Continuous (fun c : Horizontal ↦ (c, d.midpoint j)) :=
    continuous_id.prodMk continuous_const
  have hsub : (S ∩ U) ∩ G ⊆ (fun c : Horizontal ↦ (c, d.midpoint j)) ⁻¹' A :=
    fun c hc ↦ hregion c hc.2 hc.1.2 hc.1.1
  exact (closure_minimal hsub (hA.preimage hline)) hc

end StripData

end TopologyByExample.Conj5ThinSeed
end

/-! ## Analytic kernels for a strip with dense completed jumps -/

noncomputable section
open Set Topology

namespace TopologyByExample.Conj5ThinSeed

/-- The continuous odd square root on the real line. -/
def signedRoot (x : ℝ) : ℝ := Real.sqrt x - Real.sqrt (-x)

/-- The signed square root is continuous at zero as well as elsewhere. -/
theorem continuous_signedRoot : Continuous signedRoot :=
  Real.continuous_sqrt.sub (Real.continuous_sqrt.comp continuous_neg)

/-- The signed square root is odd. -/
theorem signedRoot_neg (x : ℝ) : signedRoot (-x) = -signedRoot x := by
  simp only [signedRoot, neg_neg]
  ring

/-- The signed square root vanishes at zero. -/
@[simp] theorem signedRoot_zero : signedRoot 0 = 0 := by simp [signedRoot]

/-- On the nonnegative ray the signed square root is the usual square root. -/
theorem signedRoot_of_nonneg {x : ℝ} (hx : 0 ≤ x) : signedRoot x = Real.sqrt x := by
  rw [signedRoot, Real.sqrt_eq_zero_of_nonpos (neg_nonpos.mpr hx), sub_zero]

/-- On the nonpositive ray the signed square root is the negative reflected square root. -/
theorem signedRoot_of_nonpos {x : ℝ} (hx : x ≤ 0) : signedRoot x = -Real.sqrt (-x) := by
  rw [signedRoot, Real.sqrt_eq_zero_of_nonpos hx, zero_sub]

/-- The signed square root is strictly increasing. -/
theorem strictMono_signedRoot : StrictMono signedRoot := by
  intro x y hxy
  by_cases hx : 0 ≤ x
  · rw [signedRoot_of_nonneg hx, signedRoot_of_nonneg (hx.trans hxy.le)]
    exact Real.sqrt_lt_sqrt hx hxy
  · by_cases hy : y ≤ 0
    · rw [signedRoot_of_nonpos (le_of_not_ge hx), signedRoot_of_nonpos hy]
      exact neg_lt_neg (Real.sqrt_lt_sqrt (neg_nonneg.mpr hy) (neg_lt_neg hxy))
    · rw [signedRoot_of_nonpos (le_of_not_ge hx), signedRoot_of_nonneg (le_of_not_ge hy)]
      have hxp : 0 < Real.sqrt (-x) := Real.sqrt_pos.mpr (by linarith)
      have hyp : 0 < Real.sqrt y := Real.sqrt_pos.mpr (by linarith)
      linarith

/-- The magnitude of the signed square root is the square root of the magnitude. -/
theorem abs_signedRoot (x : ℝ) : |signedRoot x| = Real.sqrt |x| := by
  rcases le_total 0 x with hx | hx
  · rw [signedRoot_of_nonneg hx, abs_of_nonneg (Real.sqrt_nonneg _), abs_of_nonneg hx]
  · rw [signedRoot_of_nonpos hx, abs_neg, abs_of_nonneg (Real.sqrt_nonneg _), abs_of_nonpos hx]

/-- Signed square roots of numbers of magnitude at most one are bounded by one. -/
theorem abs_signedRoot_le_one {x : ℝ} (hx : |x| ≤ 1) : |signedRoot x| ≤ 1 := by
  rw [abs_signedRoot]
  simpa using Real.sqrt_le_sqrt hx

/-- A bounded radial height kernel, defined as zero at its singular center. -/
def radialKernel (x t : ℝ) : ℝ := t / (|x| + |t|)

/-- The radial kernel has magnitude at most one everywhere. -/
theorem abs_radialKernel_le_one (x t : ℝ) : |radialKernel x t| ≤ 1 := by
  rw [radialKernel, abs_div,
    abs_of_nonneg (add_nonneg (abs_nonneg x) (abs_nonneg t))]
  exact div_le_one_of_le₀ (by linarith [abs_nonneg x])
    (add_nonneg (abs_nonneg _) (abs_nonneg _))

/-- Reversing height reverses the radial kernel. -/
theorem radialKernel_neg (x t : ℝ) : radialKernel x (-t) = -radialKernel x t := by
  simp only [radialKernel, abs_neg, neg_div]

/-- The kernel is zero at zero height. -/
@[simp] theorem radialKernel_zero_right (x : ℝ) : radialKernel x 0 = 0 := by
  simp [radialKernel]

/-- At a positive height over the singular longitude, the kernel is one. -/
theorem radialKernel_zero_left_pos {t : ℝ} (ht : 0 < t) : radialKernel 0 t = 1 := by
  simp [radialKernel, abs_of_pos ht, ne_of_gt ht]

/-- At a negative height over the singular longitude, the kernel is minus one. -/
theorem radialKernel_zero_left_neg {t : ℝ} (ht : t < 0) : radialKernel 0 t = -1 := by
  have h := radialKernel_zero_left_pos (neg_pos.mpr ht)
  rw [radialKernel_neg] at h
  linarith

/-- The radial kernel is monotone in height, including at its singular longitude. -/
theorem monotone_radialKernel (x : ℝ) : Monotone (radialKernel x) := by
  intro t u htu
  have ha : 0 ≤ |x| := abs_nonneg x
  have ht : 0 ≤ |x| + |t| := add_nonneg ha (abs_nonneg t)
  have hu : 0 ≤ |x| + |u| := add_nonneg ha (abs_nonneg u)
  by_cases htz : |x| + |t| = 0
  · have hta : |t| = 0 := by linarith [abs_nonneg t]
    have hte : t = 0 := abs_eq_zero.mp hta
    subst t
    rw [radialKernel_zero_right]
    exact div_nonneg htu hu
  · by_cases huz : |x| + |u| = 0
    · have hua : |u| = 0 := by linarith [abs_nonneg u]
      have hue : u = 0 := abs_eq_zero.mp hua
      subst u
      rw [radialKernel_zero_right]
      exact div_nonpos_of_nonpos_of_nonneg htu ht
    · apply (div_le_div_iff₀ (lt_of_le_of_ne ht (Ne.symm htz))
        (lt_of_le_of_ne hu (Ne.symm huz))).mpr
      by_cases ht0 : 0 ≤ t
      · rw [abs_of_nonneg ht0, abs_of_nonneg (ht0.trans htu)]
        nlinarith
      · by_cases hu0 : u ≤ 0
        · rw [abs_of_nonpos (le_of_not_ge ht0), abs_of_nonpos hu0]
          nlinarith
        · rw [abs_of_nonpos (le_of_not_ge ht0), abs_of_nonneg (le_of_not_ge hu0)]
          nlinarith

/-- The radial kernel is continuous away from its unique singular center. -/
theorem continuousAt_radialKernel {p : ℝ × ℝ} (hp : p ≠ (0, 0)) :
    ContinuousAt (fun q : ℝ × ℝ ↦ radialKernel q.1 q.2) p := by
  apply continuous_snd.continuousAt.div
    ((continuous_fst.abs).add continuous_snd.abs).continuousAt
  intro h
  change |p.1| + |p.2| = 0 at h
  have hx : |p.1| = 0 := by linarith [abs_nonneg p.1, abs_nonneg p.2]
  have ht : |p.2| = 0 := by linarith [abs_nonneg p.1, abs_nonneg p.2]
  exact hp (Prod.ext (abs_eq_zero.mp hx) (abs_eq_zero.mp ht))

end TopologyByExample.Conj5ThinSeed
end

/-! ## A continuous increasing tilt with prescribed vertical tangents -/

noncomputable section
open Set Topology

namespace TopologyByExample.Conj5ThinSeed

/-- The compact interval containing all horizontal coordinates. -/
abbrev BaseInterval := Icc (0 : ℝ) 1

/-- A summable superposition of translated signed square roots. -/
def tilt (b : ℕ → BaseInterval) (w : ℕ → ℝ) (x : BaseInterval) : ℝ :=
  ∑' j, w j * signedRoot ((x : ℝ) - b j)

/-- Each translated root has magnitude at most one on the unit interval. -/
theorem root_term_bound (x y : BaseInterval) : |signedRoot ((x : ℝ) - y)| ≤ 1 := by
  apply abs_signedRoot_le_one
  rw [abs_le]
  constructor <;> linarith [x.property.1, x.property.2, y.property.1, y.property.2]

/-- Nonnegative summable weights dominate the root series pointwise. -/
theorem summable_tilt_terms (b : ℕ → BaseInterval) {w : ℕ → ℝ}
    (hw : ∀ j, 0 ≤ w j) (hs : Summable w) (x : BaseInterval) :
    Summable (fun j ↦ w j * signedRoot ((x : ℝ) - b j)) := by
  apply hs.of_norm_bounded
  intro j
  rw [Real.norm_eq_abs, abs_mul, abs_of_nonneg (hw j)]
  exact (mul_le_mul_of_nonneg_left (root_term_bound x (b j)) (hw j)).trans_eq (mul_one _)

/-- Uniform summability makes the tilt continuous. -/
theorem continuous_tilt (b : ℕ → BaseInterval) {w : ℕ → ℝ}
    (hw : ∀ j, 0 ≤ w j) (hs : Summable w) : Continuous (tilt b w) := by
  apply continuous_tsum (fun j ↦ continuous_const.mul
    (continuous_signedRoot.comp (continuous_subtypeVal.sub continuous_const))) hs
  intro j x
  change ‖w j * signedRoot ((x : ℝ) - b j)‖ ≤ w j
  rw [Real.norm_eq_abs, abs_mul, abs_of_nonneg (hw j)]
  exact (mul_le_mul_of_nonneg_left (root_term_bound x (b j)) (hw j)).trans_eq (mul_one _)

/-- The tilt has magnitude at most the sum of its weights. -/
theorem abs_tilt_le (b : ℕ → BaseInterval) {w : ℕ → ℝ}
    (hw : ∀ j, 0 ≤ w j) (hs : Summable w) (x : BaseInterval) :
    |tilt b w x| ≤ ∑' j, w j := by
  rw [← Real.norm_eq_abs, tilt]
  apply tsum_of_norm_bounded hs.hasSum
  intro j
  rw [Real.norm_eq_abs, abs_mul, abs_of_nonneg (hw j)]
  exact (mul_le_mul_of_nonneg_left (root_term_bound x (b j)) (hw j)).trans_eq (mul_one _)

/-- Every summand increases with the horizontal coordinate. -/
theorem monotone_tilt (b : ℕ → BaseInterval) {w : ℕ → ℝ}
    (hw : ∀ j, 0 ≤ w j) (hs : Summable w) : Monotone (tilt b w) := by
  intro x y hxy
  exact Summable.tsum_le_tsum
    (fun j ↦ mul_le_mul_of_nonneg_left
      (strictMono_signedRoot.monotone (sub_le_sub_right (show (x : ℝ) ≤ y from hxy) _))
        (hw j))
    (summable_tilt_terms b hw hs x) (summable_tilt_terms b hw hs y)

/-- A single increment is a lower bound for the increment of the whole tilt. -/
theorem tilt_increment_lower (b : ℕ → BaseInterval) {w : ℕ → ℝ}
    (hw : ∀ j, 0 ≤ w j) (hs : Summable w) {x y : BaseInterval} (hxy : x ≤ y) (j : ℕ) :
    w j * (signedRoot ((y : ℝ) - b j) - signedRoot ((x : ℝ) - b j)) ≤
      tilt b w y - tilt b w x := by
  have hsy := summable_tilt_terms b hw hs y
  have hsx := summable_tilt_terms b hw hs x
  have h := (hsy.sub hsx).le_tsum j (fun i _ ↦ sub_nonneg.mpr
    (mul_le_mul_of_nonneg_left
      (strictMono_signedRoot.monotone (sub_le_sub_right (show (x : ℝ) ≤ y from hxy) _))
        (hw i)))
  rw [hsy.tsum_sub hsx] at h
  simpa only [mul_sub, tilt] using h

/-- A positive weight makes the tilt strictly increasing. -/
theorem strictMono_tilt (b : ℕ → BaseInterval) {w : ℕ → ℝ}
    (hw : ∀ j, 0 ≤ w j) (hs : Summable w) {j : ℕ} (hj : 0 < w j) :
    StrictMono (tilt b w) := by
  intro x y hxy
  have hp : 0 < w j * (signedRoot ((y : ℝ) - b j) -
      signedRoot ((x : ℝ) - b j)) := mul_pos hj
    (sub_pos.mpr (strictMono_signedRoot
      (sub_lt_sub_right (show (x : ℝ) < y from hxy) _)))
  have hl := tilt_increment_lower b hw hs hxy.le j
  linarith

/-- At its own center a summand gives a square-root lower bound from the right. -/
theorem tilt_right_lower (b : ℕ → BaseInterval) {w : ℕ → ℝ}
    (hw : ∀ j, 0 ≤ w j) (hs : Summable w) (j : ℕ) {x : BaseInterval} (hx : b j ≤ x) :
    w j * Real.sqrt ((x : ℝ) - b j) ≤ tilt b w x - tilt b w (b j) := by
  simpa only [sub_self, signedRoot_zero, sub_zero,
    signedRoot_of_nonneg (sub_nonneg.mpr (show (b j : ℝ) ≤ x from hx))] using
      tilt_increment_lower b hw hs hx j

/-- At its own center a summand gives a square-root lower bound from the left. -/
theorem tilt_left_lower (b : ℕ → BaseInterval) {w : ℕ → ℝ}
    (hw : ∀ j, 0 ≤ w j) (hs : Summable w) (j : ℕ) {x : BaseInterval} (hx : x ≤ b j) :
    w j * Real.sqrt ((b j : ℝ) - x) ≤ tilt b w (b j) - tilt b w x := by
  have h := tilt_increment_lower b hw hs hx j
  rw [sub_self, signedRoot_zero, zero_sub,
    signedRoot_of_nonpos (sub_nonpos.mpr (show (x : ℝ) ≤ b j from hx)),
    neg_neg, neg_sub] at h
  exact h

/-- Every prescribed center has a two-sided square-root increment bound. -/
theorem tilt_abs_lower (b : ℕ → BaseInterval) {w : ℕ → ℝ}
    (hw : ∀ j, 0 ≤ w j) (hs : Summable w) (j : ℕ) (x : BaseInterval) :
    w j * Real.sqrt |(x : ℝ) - b j| ≤ |tilt b w x - tilt b w (b j)| := by
  rcases le_total (b j) x with hx | hx
  · rw [abs_of_nonneg (sub_nonneg.mpr (show (b j : ℝ) ≤ x from hx)),
      abs_of_nonneg (sub_nonneg.mpr (monotone_tilt b hw hs hx))]
    exact tilt_right_lower b hw hs j hx
  · rw [abs_of_nonpos (sub_nonpos.mpr (show (x : ℝ) ≤ b j from hx)), neg_sub,
      abs_of_nonpos (sub_nonpos.mpr (monotone_tilt b hw hs hx)), neg_sub]
    exact tilt_left_lower b hw hs j hx

end TopologyByExample.Conj5ThinSeed
end

/-! ## Uniformly bounded radial series -/

noncomputable section
open Set Topology Filter

namespace TopologyByExample.Conj5ThinSeed

variable {ι : Type*}

/-- A translated radial kernel. -/
def centeredKernel (z p : ℝ × ℝ) : ℝ := radialKernel (p.1 - z.1) (p.2 - z.2)

/-- A summable series of bounded translated radial kernels. -/
def radialSeries (z : ι → ℝ × ℝ) (a : ι → ℝ) (p : ℝ × ℝ) : ℝ :=
  ∑' j, a j * centeredKernel (z j) p

/-- The vertical coordinate plus a bounded radial perturbation. -/
def heightTransform (z : ι → ℝ × ℝ) (a : ι → ℝ) (p : ℝ × ℝ) : ℝ :=
  p.2 + radialSeries z a p

/-- Each radial summand is bounded by its nonnegative weight. -/
theorem norm_radial_term_le (z p : ℝ × ℝ) {a : ℝ} (ha : 0 ≤ a) :
    ‖a * centeredKernel z p‖ ≤ a := by
  rw [Real.norm_eq_abs, abs_mul, abs_of_nonneg ha]
  exact (mul_le_mul_of_nonneg_left (abs_radialKernel_le_one _ _) ha).trans_eq (mul_one _)

/-- Summability of the weights implies pointwise absolute convergence. -/
theorem summable_radial_terms (z : ι → ℝ × ℝ) {a : ι → ℝ}
    (ha : ∀ j, 0 ≤ a j) (hs : Summable a) (p : ℝ × ℝ) :
    Summable (fun j ↦ a j * centeredKernel (z j) p) :=
  hs.of_norm_bounded fun j ↦ norm_radial_term_le (z j) p (ha j)

/-- The radial series has a uniform bound independent of the point and of the centers. -/
theorem abs_radialSeries_le (z : ι → ℝ × ℝ) {a : ι → ℝ}
    (ha : ∀ j, 0 ≤ a j) (hs : Summable a) (p : ℝ × ℝ) :
    |radialSeries z a p| ≤ ∑' j, a j := by
  rw [← Real.norm_eq_abs, radialSeries]
  exact tsum_of_norm_bounded hs.hasSum fun j ↦ norm_radial_term_le (z j) p (ha j)

/-- The full height transformation has a uniformly bounded displacement. -/
theorem heightTransform_displacement (z : ι → ℝ × ℝ) {a : ι → ℝ}
    (ha : ∀ j, 0 ≤ a j) (hs : Summable a) (p : ℝ × ℝ) :
    |heightTransform z a p - p.2| ≤ ∑' j, a j := by
  simpa only [heightTransform, add_sub_cancel_left] using abs_radialSeries_le z ha hs p

/-- Radial perturbations preserve monotonicity in height. -/
theorem monotone_radialSeries (z : ι → ℝ × ℝ) {a : ι → ℝ}
    (ha : ∀ j, 0 ≤ a j) (hs : Summable a) (x : ℝ) :
    Monotone (fun t ↦ radialSeries z a (x, t)) := by
  intro t u htu
  exact Summable.tsum_le_tsum
    (fun j ↦ mul_le_mul_of_nonneg_left
      (monotone_radialKernel (x - (z j).1) (sub_le_sub_right htu _)) (ha j))
    (summable_radial_terms z ha hs (x, t)) (summable_radial_terms z ha hs (x, u))

/-- The leading height term makes every vertical section strictly increasing. -/
theorem strictMono_heightTransform (z : ι → ℝ × ℝ) {a : ι → ℝ}
    (ha : ∀ j, 0 ≤ a j) (hs : Summable a) (x : ℝ) :
    StrictMono (fun t ↦ heightTransform z a (x, t)) := by
  intro t u htu
  exact add_lt_add_of_lt_of_le htu (monotone_radialSeries z ha hs x htu.le)

/-- A translated kernel is continuous away from its center. -/
theorem continuousAt_centeredKernel {z p : ℝ × ℝ} (hp : p ≠ z) :
    ContinuousAt (centeredKernel z) p := by
  have hne : (p.1 - z.1, p.2 - z.2) ≠ (0, 0) := by
    intro he
    exact hp (Prod.ext (sub_eq_zero.mp (congrArg Prod.fst he))
      (sub_eq_zero.mp (congrArg Prod.snd he)))
  have hc : Continuous (fun q : ℝ × ℝ ↦ (q.1 - z.1, q.2 - z.2)) :=
    (continuous_fst.sub continuous_const).prodMk (continuous_snd.sub continuous_const)
  exact ContinuousAt.comp (f := fun q : ℝ × ℝ ↦ (q.1 - z.1, q.2 - z.2))
    (g := fun q : ℝ × ℝ ↦ radialKernel q.1 q.2) (continuousAt_radialKernel hne) hc.continuousAt

/-- Uniform convergence preserves continuity at points avoiding all nonzero-weight centers. -/
theorem continuousAt_radialSeries (z : ι → ℝ × ℝ) {a : ι → ℝ}
    (ha : ∀ j, 0 ≤ a j) (hs : Summable a) {p : ℝ × ℝ}
    (hp : ∀ j, a j = 0 ∨ p ≠ z j) : ContinuousAt (radialSeries z a) p := by
  classical
  have hterm (j : ι) : ContinuousAt (fun q ↦ a j * centeredKernel (z j) q) p := by
    rcases hp j with hj | hj
    · simp only [hj, zero_mul]
      exact continuousAt_const
    · exact continuousAt_const.mul (continuousAt_centeredKernel hj)
  have hu := tendstoUniformly_tsum hs (fun j q ↦ norm_radial_term_le (z j) q (ha j))
  apply hu.tendsto_of_eventually_tendsto
    (L := fun s : Finset ι ↦ ∑ j ∈ s, a j * centeredKernel (z j) p)
  · filter_upwards with s
    have hc : ContinuousAt (fun q ↦ ∑ j ∈ s, a j * centeredKernel (z j) q) p := by
      fun_prop
    exact hc
  · exact (summable_radial_terms z ha hs p).hasSum

/-- The complete height transformation is continuous away from nonzero-weight centers. -/
theorem continuousAt_heightTransform (z : ι → ℝ × ℝ) {a : ι → ℝ}
    (ha : ∀ j, 0 ≤ a j) (hs : Summable a) {p : ℝ × ℝ}
    (hp : ∀ j, a j = 0 ∨ p ≠ z j) : ContinuousAt (heightTransform z a) p :=
  continuous_snd.continuousAt.add (continuousAt_radialSeries z ha hs hp)

end TopologyByExample.Conj5ThinSeed
end

/-! ## Semicontinuous envelopes of the completed radial jumps -/

noncomputable section
open Set Topology Filter

namespace TopologyByExample.Conj5ThinSeed

/-- The lower endpoint assigned to a radial singularity. -/
def completedLower (z p : ℝ × ℝ) : ℝ := if p = z then -1 else centeredKernel z p

/-- The upper endpoint assigned to a radial singularity. -/
def completedUpper (z p : ℝ × ℝ) : ℝ := if p = z then 1 else centeredKernel z p

/-- Lower completed kernels retain the uniform bound. -/
theorem abs_completedLower_le_one (z p : ℝ × ℝ) : |completedLower z p| ≤ 1 := by
  by_cases hp : p = z
  · simp [completedLower, hp]
  · simpa only [completedLower, ite_eq_right hp, centeredKernel] using
      abs_radialKernel_le_one (p.1 - z.1) (p.2 - z.2)

/-- Upper completed kernels retain the uniform bound. -/
theorem abs_completedUpper_le_one (z p : ℝ × ℝ) : |completedUpper z p| ≤ 1 := by
  by_cases hp : p = z
  · simp [completedUpper, hp]
  · simpa only [completedUpper, ite_eq_right hp, centeredKernel] using
      abs_radialKernel_le_one (p.1 - z.1) (p.2 - z.2)

/-- Away from the center, the lower completed kernel is continuous. -/
theorem continuousAt_completedLower {z p : ℝ × ℝ} (hp : p ≠ z) :
    ContinuousAt (completedLower z) p := by
  apply (continuousAt_centeredKernel hp).congr_of_eventuallyEq
  filter_upwards [isOpen_compl_singleton.mem_nhds hp] with q hq
  exact ite_eq_right (show q ≠ z from hq)

/-- Away from the center, the upper completed kernel is continuous. -/
theorem continuousAt_completedUpper {z p : ℝ × ℝ} (hp : p ≠ z) :
    ContinuousAt (completedUpper z) p := by
  apply (continuousAt_centeredKernel hp).congr_of_eventuallyEq
  filter_upwards [isOpen_compl_singleton.mem_nhds hp] with q hq
  exact ite_eq_right (show q ≠ z from hq)

/-- Filling a center by its lower endpoint gives a lower semicontinuous kernel. -/
theorem lowerSemicontinuous_completedLower (z : ℝ × ℝ) :
    LowerSemicontinuous (completedLower z) := by
  intro p
  by_cases hp : p = z
  · subst p
    intro y hy
    have hy' : y < -1 := by simpa [completedLower] using hy
    exact Eventually.of_forall fun q ↦ hy'.trans_le (abs_le.mp (abs_completedLower_le_one z q)).1
  · exact (continuousAt_completedLower hp).lowerSemicontinuousAt

/-- Filling a center by its upper endpoint gives an upper semicontinuous kernel. -/
theorem upperSemicontinuous_completedUpper (z : ℝ × ℝ) :
    UpperSemicontinuous (completedUpper z) := by
  intro p
  by_cases hp : p = z
  · subst p
    intro y hy
    have hy' : 1 < y := by simpa [completedUpper] using hy
    exact Eventually.of_forall fun q ↦ (abs_le.mp (abs_completedUpper_le_one z q)).2.trans_lt hy'
  · exact (continuousAt_completedUpper hp).upperSemicontinuousAt

/-- A uniformly summable real series of lower semicontinuous functions is lower semicontinuous. -/
theorem lowerSemicontinuous_tsum_real {ι X : Type*} [TopologicalSpace X]
    (f : ι → X → ℝ) (hf : ∀ j, LowerSemicontinuous (f j))
    {a : ι → ℝ} (ha : Summable a) (hbound : ∀ j x, ‖f j x‖ ≤ a j) :
    LowerSemicontinuous (fun x ↦ ∑' j, f j x) := by
  classical
  have hu := Metric.tendstoUniformly_iff.mp (tendstoUniformly_tsum ha hbound)
  intro x y hy
  let ε := ((∑' j, f j x) - y) / 3
  have hε : 0 < ε := by dsimp [ε]; linarith
  obtain ⟨s, hs⟩ := (hu ε hε).exists
  have hx := hs x
  rw [Real.dist_eq, abs_lt] at hx
  have hmid : y + ε < ∑ j ∈ s, f j x := by dsimp [ε] at *; linarith [hx.2]
  have he := lowerSemicontinuousAt_sum (a := s) (fun j _ ↦ hf j x) (y + ε) hmid
  filter_upwards [he] with z hz
  have hh := hs z
  rw [Real.dist_eq, abs_lt] at hh
  linarith [hh.1]

/-- A uniformly summable real series of upper semicontinuous functions is upper semicontinuous. -/
theorem upperSemicontinuous_tsum_real {ι X : Type*} [TopologicalSpace X]
    (f : ι → X → ℝ) (hf : ∀ j, UpperSemicontinuous (f j))
    {a : ι → ℝ} (ha : Summable a) (hbound : ∀ j x, ‖f j x‖ ≤ a j) :
    UpperSemicontinuous (fun x ↦ ∑' j, f j x) := by
  have hn := lowerSemicontinuous_tsum_real (fun j x ↦ -f j x) (fun j ↦ (hf j).neg)
    ha (fun j x ↦ by simpa only [norm_neg] using hbound j x)
  have he : (-(fun x ↦ ∑' j, -f j x)) = (fun x ↦ ∑' j, f j x) := by
    funext x
    change -(∑' j, -f j x) = ∑' j, f j x
    rw [tsum_neg, neg_neg]
  exact he ▸ hn.neg

variable {ι : Type*}

/-- The lower envelope of all completed radial jumps. -/
def lowerHeight (z : ι → ℝ × ℝ) (a : ι → ℝ) (p : ℝ × ℝ) : ℝ :=
  p.2 + ∑' j, a j * completedLower (z j) p

/-- The upper envelope of all completed radial jumps. -/
def upperHeight (z : ι → ℝ × ℝ) (a : ι → ℝ) (p : ℝ × ℝ) : ℝ :=
  p.2 + ∑' j, a j * completedUpper (z j) p

/-- The lower envelope is lower semicontinuous. -/
theorem lowerSemicontinuous_lowerHeight (z : ι → ℝ × ℝ) {a : ι → ℝ}
    (ha : ∀ j, 0 ≤ a j) (hs : Summable a) : LowerSemicontinuous (lowerHeight z a) := by
  apply continuous_snd.lowerSemicontinuous.add
  refine lowerSemicontinuous_tsum_real _ ?_ hs ?_
  · intro j
    exact (continuous_const.mul continuous_id).comp_lowerSemicontinuous
      (lowerSemicontinuous_completedLower (z j)) (fun _ _ h ↦ mul_le_mul_of_nonneg_left h (ha j))
  · intro j p
    rw [Real.norm_eq_abs, abs_mul, abs_of_nonneg (ha j)]
    exact (mul_le_mul_of_nonneg_left (abs_completedLower_le_one (z j) p)
      (ha j)).trans_eq (mul_one _)

/-- The upper envelope is upper semicontinuous. -/
theorem upperSemicontinuous_upperHeight (z : ι → ℝ × ℝ) {a : ι → ℝ}
    (ha : ∀ j, 0 ≤ a j) (hs : Summable a) : UpperSemicontinuous (upperHeight z a) := by
  apply continuous_snd.upperSemicontinuous.add
  refine upperSemicontinuous_tsum_real _ ?_ hs ?_
  · intro j
    exact (continuous_const.mul continuous_id).comp_upperSemicontinuous
      (upperSemicontinuous_completedUpper (z j)) (fun _ _ h ↦ mul_le_mul_of_nonneg_left h (ha j))
  · intro j p
    rw [Real.norm_eq_abs, abs_mul, abs_of_nonneg (ha j)]
    exact (mul_le_mul_of_nonneg_left (abs_completedUpper_le_one (z j) p)
      (ha j)).trans_eq (mul_one _)

/-- The completed lower series is absolutely summable. -/
theorem summable_lower_terms (z : ι → ℝ × ℝ) {a : ι → ℝ}
    (ha : ∀ j, 0 ≤ a j) (hs : Summable a) (p : ℝ × ℝ) :
    Summable (fun j ↦ a j * completedLower (z j) p) := by
  apply hs.of_norm_bounded
  intro j
  rw [Real.norm_eq_abs, abs_mul, abs_of_nonneg (ha j)]
  exact (mul_le_mul_of_nonneg_left (abs_completedLower_le_one (z j) p)
    (ha j)).trans_eq (mul_one _)

/-- The completed upper series is absolutely summable. -/
theorem summable_upper_terms (z : ι → ℝ × ℝ) {a : ι → ℝ}
    (ha : ∀ j, 0 ≤ a j) (hs : Summable a) (p : ℝ × ℝ) :
    Summable (fun j ↦ a j * completedUpper (z j) p) := by
  apply hs.of_norm_bounded
  intro j
  rw [Real.norm_eq_abs, abs_mul, abs_of_nonneg (ha j)]
  exact (mul_le_mul_of_nonneg_left (abs_completedUpper_le_one (z j) p)
    (ha j)).trans_eq (mul_one _)

/-- The lower envelope is below the upper envelope. -/
theorem lowerHeight_le_upperHeight (z : ι → ℝ × ℝ) {a : ι → ℝ}
    (ha : ∀ j, 0 ≤ a j) (hs : Summable a) (p : ℝ × ℝ) :
    lowerHeight z a p ≤ upperHeight z a p := by
  change p.2 + (∑' j, a j * completedLower (z j) p) ≤
    p.2 + (∑' j, a j * completedUpper (z j) p)
  apply add_le_add le_rfl
  apply Summable.tsum_le_tsum _ (summable_lower_terms z ha hs p) (summable_upper_terms z ha hs p)
  intro j
  apply mul_le_mul_of_nonneg_left _ (ha j)
  by_cases hp : p = z j <;> simp [completedLower, completedUpper, hp]

/-- The lower envelope moves height by at most the sum of the weights. -/
theorem lowerHeight_displacement (z : ι → ℝ × ℝ) {a : ι → ℝ}
    (ha : ∀ j, 0 ≤ a j) (hs : Summable a) (p : ℝ × ℝ) :
    |lowerHeight z a p - p.2| ≤ ∑' j, a j := by
  simp only [lowerHeight, add_sub_cancel_left]
  rw [← Real.norm_eq_abs]
  apply tsum_of_norm_bounded hs.hasSum
  intro j
  rw [Real.norm_eq_abs, abs_mul, abs_of_nonneg (ha j)]
  exact (mul_le_mul_of_nonneg_left (abs_completedLower_le_one (z j) p)
    (ha j)).trans_eq (mul_one _)

/-- The upper envelope moves height by at most the sum of the weights. -/
theorem upperHeight_displacement (z : ι → ℝ × ℝ) {a : ι → ℝ}
    (ha : ∀ j, 0 ≤ a j) (hs : Summable a) (p : ℝ × ℝ) :
    |upperHeight z a p - p.2| ≤ ∑' j, a j := by
  simp only [upperHeight, add_sub_cancel_left]
  rw [← Real.norm_eq_abs]
  apply tsum_of_norm_bounded hs.hasSum
  intro j
  rw [Real.norm_eq_abs, abs_mul, abs_of_nonneg (ha j)]
  exact (mul_le_mul_of_nonneg_left (abs_completedUpper_le_one (z j) p)
    (ha j)).trans_eq (mul_one _)

/-- Off the set of centers, the lower envelope equals the ordinary height transformation. -/
theorem lowerHeight_eq_of_ne (z : ι → ℝ × ℝ) (a : ι → ℝ) {p : ℝ × ℝ}
    (hp : ∀ j, p ≠ z j) : lowerHeight z a p = heightTransform z a p := by
  simp only [lowerHeight, heightTransform, radialSeries, completedLower, ite_eq_right (hp _)]

/-- Off the set of centers, the upper envelope equals the ordinary height transformation. -/
theorem upperHeight_eq_of_ne (z : ι → ℝ × ℝ) (a : ι → ℝ) {p : ℝ × ℝ}
    (hp : ∀ j, p ≠ z j) : upperHeight z a p = heightTransform z a p := by
  simp only [upperHeight, heightTransform, radialSeries, completedUpper, ite_eq_right (hp _)]

/-- Completed values at two strictly ordered input heights cannot cross. -/
theorem completedKernel_ordered (z : ℝ × ℝ) (x : ℝ) {t u : ℝ} (htu : t < u) :
    completedUpper z (x, t) ≤ completedLower z (x, u) := by
  by_cases ht : (x, t) = z
  · have hu : (x, u) ≠ z := by
      intro hu
      exact htu.ne ((congrArg Prod.snd ht).trans (congrArg Prod.snd hu).symm)
    rw [completedUpper, ite_eq_left ht, completedLower, ite_eq_right hu, centeredKernel]
    have hx : x - z.1 = 0 := sub_eq_zero.mpr (congrArg Prod.fst ht)
    have htu' : 0 < u - z.2 := sub_pos.mpr (by simpa only [← congrArg Prod.snd ht] using htu)
    rw [hx, radialKernel_zero_left_pos htu']
  · by_cases hu : (x, u) = z
    · rw [completedUpper, ite_eq_right ht, completedLower, ite_eq_left hu, centeredKernel]
      have hx : x - z.1 = 0 := sub_eq_zero.mpr (congrArg Prod.fst hu)
      have htu' : t - z.2 < 0 := sub_neg.mpr (by simpa only [← congrArg Prod.snd hu] using htu)
      rw [hx, radialKernel_zero_left_neg htu']
    · rw [completedUpper, ite_eq_right ht, completedLower, ite_eq_right hu]
      exact monotone_radialKernel (x - z.1) (sub_le_sub_right htu.le _)

/-- Completed vertical intervals at distinct input heights are strictly separated. -/
theorem upperHeight_lt_lowerHeight (z : ι → ℝ × ℝ) {a : ι → ℝ}
    (ha : ∀ j, 0 ≤ a j) (hs : Summable a) (x : ℝ) {t u : ℝ} (htu : t < u) :
    upperHeight z a (x, t) < lowerHeight z a (x, u) := by
  apply add_lt_add_of_lt_of_le htu
  exact Summable.tsum_le_tsum
    (fun j ↦ mul_le_mul_of_nonneg_left (completedKernel_ordered (z j) x htu) (ha j))
    (summable_upper_terms z ha hs (x, t)) (summable_lower_terms z ha hs (x, u))

/-- A uniformly summable series is continuous at a point where all its summands are continuous. -/
theorem continuousAt_tsum_real {I X : Type*} [TopologicalSpace X]
    (f : I → X → ℝ) {x : X} (hf : ∀ j, ContinuousAt (f j) x)
    {a : I → ℝ} (ha : Summable a) (hbound : ∀ j y, ‖f j y‖ ≤ a j) :
    ContinuousAt (fun y ↦ ∑' j, f j y) x := by
  classical
  apply (tendstoUniformly_tsum ha hbound).tendsto_of_eventually_tendsto
    (L := fun s : Finset I ↦ ∑ j ∈ s, f j x)
  · filter_upwards with s
    have hc : ContinuousAt (fun y ↦ ∑ j ∈ s, f j y) x := by fun_prop
    exact hc
  · exact (ha.of_norm_bounded fun j ↦ hbound j x).hasSum

/-- The lower envelope is continuous away from its nonzero-weight centers. -/
theorem continuousAt_lowerHeight (z : ι → ℝ × ℝ) {a : ι → ℝ}
    (ha : ∀ j, 0 ≤ a j) (hs : Summable a) {p : ℝ × ℝ}
    (hp : ∀ j, a j = 0 ∨ p ≠ z j) : ContinuousAt (lowerHeight z a) p := by
  apply continuous_snd.continuousAt.add
  refine continuousAt_tsum_real _ ?_ hs ?_
  · intro j
    rcases hp j with hj | hj
    · simp only [hj, zero_mul]
      exact continuousAt_const
    · exact continuousAt_const.mul (continuousAt_completedLower hj)
  · intro j q
    rw [Real.norm_eq_abs, abs_mul, abs_of_nonneg (ha j)]
    exact (mul_le_mul_of_nonneg_left (abs_completedLower_le_one (z j) q)
      (ha j)).trans_eq (mul_one _)

/-- The upper envelope is continuous away from its nonzero-weight centers. -/
theorem continuousAt_upperHeight (z : ι → ℝ × ℝ) {a : ι → ℝ}
    (ha : ∀ j, 0 ≤ a j) (hs : Summable a) {p : ℝ × ℝ}
    (hp : ∀ j, a j = 0 ∨ p ≠ z j) : ContinuousAt (upperHeight z a) p := by
  apply continuous_snd.continuousAt.add
  refine continuousAt_tsum_real _ ?_ hs ?_
  · intro j
    rcases hp j with hj | hj
    · simp only [hj, zero_mul]
      exact continuousAt_const
    · exact continuousAt_const.mul (continuousAt_completedUpper hj)
  · intro j q
    rw [Real.norm_eq_abs, abs_mul, abs_of_nonneg (ha j)]
    exact (mul_le_mul_of_nonneg_left (abs_completedUpper_le_one (z j) q)
      (ha j)).trans_eq (mul_one _)

end TopologyByExample.Conj5ThinSeed
end

/-! ## Compact pairwise disjoint completed rows -/

noncomputable section
open Set Topology

namespace TopologyByExample.Conj5ThinSeed

variable {ι X : Type*}

/-- The band obtained by completing every radial jump along a tilted horizontal row. -/
def completedRow (coord g : X → ℝ) (z : ι → ℝ × ℝ) (a : ι → ℝ) (q : ℝ) : Set (X × ℝ) :=
  {p | lowerHeight z a (coord p.1, q + g p.1) ≤ p.2 ∧
    p.2 ≤ upperHeight z a (coord p.1, q + g p.1)}

/-- Every completed row meets every vertical fiber. -/
theorem completedRow_fiber_nonempty (coord g : X → ℝ) (z : ι → ℝ × ℝ)
    {a : ι → ℝ} (ha : ∀ j, 0 ≤ a j) (hs : Summable a) (q : ℝ) (x : X) :
    ∃ y : ℝ, (x, y) ∈ completedRow coord g z a q :=
  ⟨lowerHeight z a (coord x, q + g x), le_rfl,
    lowerHeight_le_upperHeight z ha hs (coord x, q + g x)⟩

/-- Distinct input levels define disjoint completed rows. -/
theorem disjoint_completedRows (coord g : X → ℝ) (z : ι → ℝ × ℝ)
    {a : ι → ℝ} (ha : ∀ j, 0 ≤ a j) (hs : Summable a) {q r : ℝ} (hqr : q ≠ r) :
    Disjoint (completedRow coord g z a q) (completedRow coord g z a r) := by
  apply disjoint_left.mpr
  intro p hpq hpr
  rcases lt_or_gt_of_ne hqr with h | h
  · have ht := upperHeight_lt_lowerHeight z ha hs (coord p.1)
      (add_lt_add_of_lt_of_le h (le_rfl : g p.1 ≤ g p.1))
    exact (not_lt_of_ge (hpr.1.trans hpq.2)) ht
  · have ht := upperHeight_lt_lowerHeight z ha hs (coord p.1)
      (add_lt_add_of_lt_of_le h (le_rfl : g p.1 ≤ g p.1))
    exact (not_lt_of_ge (hpq.1.trans hpr.2)) ht

/-- A bound on the tilt gives a common bounded height interval for a completed row. -/
theorem completedRow_height_bounds (coord g : X → ℝ) (z : ι → ℝ × ℝ)
    {a : ι → ℝ} (ha : ∀ j, 0 ≤ a j) (hs : Summable a)
    {W : ℝ} (hg : ∀ x, |g x| ≤ W) (q : ℝ) {p : X × ℝ}
    (hp : p ∈ completedRow coord g z a q) :
    p.2 ∈ Icc (q - W - ∑' j, a j) (q + W + ∑' j, a j) := by
  have hL := abs_le.mp (lowerHeight_displacement z ha hs (coord p.1, q + g p.1))
  have hU := abs_le.mp (upperHeight_displacement z ha hs (coord p.1, q + g p.1))
  have hg' := abs_le.mp (hg p.1)
  constructor <;> linarith [hp.1, hp.2, hL.1, hU.2]

variable [TopologicalSpace X]

/-- Completed rows are closed because their bounding envelopes are semicontinuous. -/
theorem isClosed_completedRow {coord g : X → ℝ} (hc : Continuous coord) (hg : Continuous g)
    (z : ι → ℝ × ℝ) {a : ι → ℝ} (ha : ∀ j, 0 ≤ a j) (hs : Summable a) (q : ℝ) :
    IsClosed (completedRow coord g z a q) := by
  have hrow : Continuous (fun x ↦ (coord x, q + g x)) :=
    hc.prodMk (continuous_const.add hg)
  have hL := (lowerSemicontinuous_lowerHeight z ha hs).comp hrow
  have hU := (upperSemicontinuous_upperHeight z ha hs).comp hrow
  exact hL.isClosed_epigraph.inter hU.IsClosed_hypograph

/-- Every completed row over a compact base is compact. -/
theorem isCompact_completedRow [CompactSpace X] {coord g : X → ℝ}
    (hc : Continuous coord) (hg : Continuous g) (z : ι → ℝ × ℝ)
    {a : ι → ℝ} (ha : ∀ j, 0 ≤ a j) (hs : Summable a)
    {W : ℝ} (hW : ∀ x, |g x| ≤ W) (q : ℝ) :
    IsCompact (completedRow coord g z a q) := by
  apply (isCompact_univ.prod
    (isCompact_Icc (a := q - W - ∑' j, a j) (b := q + W + ∑' j, a j))).of_isClosed_subset
      (isClosed_completedRow hc hg z ha hs q)
  intro p hp
  exact ⟨mem_univ _, completedRow_height_bounds coord g z ha hs hW q hp⟩

omit [TopologicalSpace X] in
/-- A completed row has vertical oscillation at most twice the tilt and weight bounds. -/
theorem completedRow_vertical_bound (coord g : X → ℝ) (z : ι → ℝ × ℝ)
    {a : ι → ℝ} (ha : ∀ j, 0 ≤ a j) (hs : Summable a)
    {W : ℝ} (hW : ∀ x, |g x| ≤ W) (q : ℝ) {p r : X × ℝ}
    (hp : p ∈ completedRow coord g z a q) (hr : r ∈ completedRow coord g z a q) :
    dist p.2 r.2 ≤ 2 * (W + ∑' j, a j) := by
  have hp' := completedRow_height_bounds coord g z ha hs hW q hp
  have hr' := completedRow_height_bounds coord g z ha hs hW q hr
  rw [Real.dist_eq, abs_le]
  constructor <;> linarith [hp'.1, hp'.2, hr'.1, hr'.2]

end TopologyByExample.Conj5ThinSeed
end

/-! ## Vertical density of the completed rows -/

noncomputable section
open Set Topology

namespace TopologyByExample.Conj5ThinSeed

variable {ι : Type*}

/-- Every output height belongs to a completed vertical interval. -/
theorem exists_completed_preimage (z : ι → ℝ × ℝ) {a : ι → ℝ}
    (ha : ∀ j, 0 ≤ a j) (hs : Summable a) (x y : ℝ) :
    ∃ t, lowerHeight z a (x, t) ≤ y ∧ y ≤ upperHeight z a (x, t) := by
  let L : ℝ → ℝ := fun t ↦ lowerHeight z a (x, t)
  let U : ℝ → ℝ := fun t ↦ upperHeight z a (x, t)
  have hL : LowerSemicontinuous L :=
    (lowerSemicontinuous_lowerHeight z ha hs).comp (continuous_const.prodMk continuous_id)
  have hU : UpperSemicontinuous U :=
    (upperSemicontinuous_upperHeight z ha hs).comp (continuous_const.prodMk continuous_id)
  have hcover : (univ : Set ℝ) ⊆ {t | L t ≤ y} ∪ {t | y ≤ U t} := by
    intro t _
    rcases le_total (L t) y with h | h
    · exact Or.inl h
    · exact Or.inr (h.trans (lowerHeight_le_upperHeight z ha hs (x, t)))
  have hleft : (univ ∩ {t | L t ≤ y}).Nonempty := by
    refine ⟨y - ∑' j, a j, mem_univ _, ?_⟩
    have h := (abs_le.mp (lowerHeight_displacement z ha hs (x, y - ∑' j, a j))).2
    dsimp [L]
    linarith
  have hright : (univ ∩ {t | y ≤ U t}).Nonempty := by
    refine ⟨y + ∑' j, a j, mem_univ _, ?_⟩
    have h := (abs_le.mp (upperHeight_displacement z ha hs (x, y + ∑' j, a j))).1
    dsimp [U]
    linarith
  obtain ⟨t, _, ht⟩ := isPreconnected_closed_iff.mp isPreconnected_univ
    {t | L t ≤ y} {t | y ≤ U t} (hL.isClosed_preimage y)
      (hU.isClosed_preimage y) hcover hleft hright
  exact ⟨t, ht⟩

/-- Dense row input levels meet every open vertical output interval. -/
theorem completed_vertical_dense (z : ι → ℝ × ℝ) {a : ι → ℝ}
    (ha : ∀ j, 0 ≤ a j) (hs : Summable a) (x : ℝ)
    (q : ℕ → ℝ) (hq : DenseRange q)
    (hcenters : ∀ j, (z j).1 = x → (z j).2 ∈ range q)
    {l u : ℝ} (hlu : l < u) :
    ∃ n t, t ∈ Ioo l u ∧ lowerHeight z a (x, q n) ≤ t ∧
      t ≤ upperHeight z a (x, q n) := by
  obtain ⟨y, hly, hyu⟩ := exists_between hlu
  obtain ⟨t, htL, htU⟩ := exists_completed_preimage z ha hs x y
  by_cases hsing : ∃ j, (x, t) = z j
  · obtain ⟨j, hj⟩ := hsing
    obtain ⟨n, hn⟩ := hcenters j (congrArg Prod.fst hj).symm
    have htn : t = q n := (congrArg Prod.snd hj).trans hn.symm
    exact ⟨n, y, ⟨hly, hyu⟩, htn ▸ htL, htn ▸ htU⟩
  · push Not at hsing
    have hEq := (lowerHeight_eq_of_ne z a hsing).trans
      (upperHeight_eq_of_ne z a hsing).symm
    have hty : lowerHeight z a (x, t) = y := le_antisymm htL (hEq ▸ htU)
    have hc : ContinuousAt (fun s : ℝ ↦ lowerHeight z a (x, s)) t :=
      (continuousAt_lowerHeight z ha hs (fun j ↦ Or.inr (hsing j))).comp
        (continuous_const.prodMk continuous_id).continuousAt
    have hmem : {s | lowerHeight z a (x, s) ∈ Ioo l u} ∈ 𝓝 t :=
      hc.preimage_mem_nhds (isOpen_Ioo.mem_nhds (hty ▸ ⟨hly, hyu⟩))
    obtain ⟨s, ⟨n, rfl⟩, hsn⟩ := hq.inter_nhds_nonempty hmem
    exact ⟨n, lowerHeight z a (x, q n), hsn, le_rfl,
      lowerHeight_le_upperHeight z ha hs (x, q n)⟩

end TopologyByExample.Conj5ThinSeed
end

/-! ## Oriented radial limits along the tilted rows -/

noncomputable section
open Set Topology Filter

namespace TopologyByExample.Conj5ThinSeed

/-- Horizontal reflection leaves the radial kernel unchanged. -/
theorem radialKernel_neg_left (x t : ℝ) : radialKernel (-x) t = radialKernel x t := by
  simp only [radialKernel, abs_neg]

/-- A square-root tangent gives an explicit error bound for the positive radial limit. -/
theorem radialKernel_positive_error {h t w : ℝ} (hh : 0 < h) (ht : 0 < t) (hw : 0 < w)
    (hbound : w * Real.sqrt h ≤ t) : |radialKernel h t - 1| ≤ Real.sqrt h / w := by
  have hd : 0 < h + t := add_pos hh ht
  have hk : radialKernel h t ≤ 1 := (abs_le.mp (abs_radialKernel_le_one h t)).2
  rw [abs_of_nonpos (sub_nonpos.mpr hk)]
  have he : -(radialKernel h t - 1) = h / (h + t) := by
    rw [radialKernel, abs_of_pos hh, abs_of_pos ht]
    field_simp
    ring
  rw [he]
  apply (div_le_div_iff₀ hd hw).mpr
  have hs : 0 ≤ Real.sqrt h := Real.sqrt_nonneg h
  have hsq : (Real.sqrt h) ^ 2 = h := Real.sq_sqrt hh.le
  nlinarith [mul_nonneg hs hh.le, mul_le_mul_of_nonneg_left hbound hs]

/-- The radial kernel on a tilted row tends to one from the right of every center. -/
theorem tendsto_radial_tilt_right (b : ℕ → BaseInterval) {w : ℕ → ℝ}
    (hw : ∀ j, 0 ≤ w j) (hs : Summable w) (j : ℕ) (hj : 0 < w j) :
    Tendsto (fun x : BaseInterval ↦
      radialKernel ((x : ℝ) - b j) (tilt b w x - tilt b w (b j)))
      (𝓝[Ioi (b j)] (b j)) (𝓝 1) := by
  have hc : Continuous (fun x : BaseInterval ↦ Real.sqrt ((x : ℝ) - b j) / w j) :=
    (Real.continuous_sqrt.comp (continuous_subtypeVal.sub continuous_const)).div_const _
  have hlim : Tendsto (fun x : BaseInterval ↦ Real.sqrt ((x : ℝ) - b j) / w j)
      (𝓝[Ioi (b j)] (b j)) (𝓝 0) := by
    simpa using (hc.tendsto (b j)).mono_left nhdsWithin_le_nhds
  apply tendsto_iff_dist_tendsto_zero.mpr
  apply squeeze_zero' (Eventually.of_forall fun _ ↦ dist_nonneg) ?_ hlim
  filter_upwards [self_mem_nhdsWithin] with x hx
  have hxr : (b j : ℝ) < x := hx
  rw [Real.dist_eq]
  exact radialKernel_positive_error (sub_pos.mpr hxr)
    (sub_pos.mpr (strictMono_tilt b hw hs hj hx)) hj (tilt_right_lower b hw hs j hx.le)

/-- The radial kernel on a tilted row tends to minus one from the left of every center. -/
theorem tendsto_radial_tilt_left (b : ℕ → BaseInterval) {w : ℕ → ℝ}
    (hw : ∀ j, 0 ≤ w j) (hs : Summable w) (j : ℕ) (hj : 0 < w j) :
    Tendsto (fun x : BaseInterval ↦
      radialKernel ((x : ℝ) - b j) (tilt b w x - tilt b w (b j)))
      (𝓝[Iio (b j)] (b j)) (𝓝 (-1)) := by
  have hc : Continuous (fun x : BaseInterval ↦ Real.sqrt ((b j : ℝ) - x) / w j) :=
    (Real.continuous_sqrt.comp (continuous_const.sub continuous_subtypeVal)).div_const _
  have hlim : Tendsto (fun x : BaseInterval ↦ Real.sqrt ((b j : ℝ) - x) / w j)
      (𝓝[Iio (b j)] (b j)) (𝓝 0) := by
    simpa using (hc.tendsto (b j)).mono_left nhdsWithin_le_nhds
  apply tendsto_iff_dist_tendsto_zero.mpr
  apply squeeze_zero' (Eventually.of_forall fun _ ↦ dist_nonneg) ?_ hlim
  filter_upwards [self_mem_nhdsWithin] with x hx
  have hxr : (x : ℝ) < b j := hx
  have hb := radialKernel_positive_error (sub_pos.mpr hxr)
    (sub_pos.mpr (strictMono_tilt b hw hs hj hx)) hj (tilt_left_lower b hw hs j hx.le)
  have he : radialKernel ((b j : ℝ) - x) (tilt b w (b j) - tilt b w x) =
      -radialKernel ((x : ℝ) - b j) (tilt b w x - tilt b w (b j)) := by
    rw [← neg_sub (x : ℝ) (b j), ← neg_sub (tilt b w x) (tilt b w (b j)),
      radialKernel_neg_left, radialKernel_neg]
  rw [he] at hb
  rw [Real.dist_eq]
  convert hb using 1
  rw [show -radialKernel ((x : ℝ) - b j) (tilt b w x - tilt b w (b j)) - 1 =
    -(radialKernel ((x : ℝ) - b j) (tilt b w x - tilt b w (b j)) - (-1)) by ring,
      abs_neg]

end TopologyByExample.Conj5ThinSeed
end

end

end _Consolidated_002

-- Source: TopologyByExample.Theorems.CompleteBiconnectedPart06
section _Consolidated_003

/-!
# Complete metric biconnected space theorems (part 6)

Consolidated module combining the following components:
- `CompleteBiconnectedThinSeedFormulaJumps`: Exact endpoints and limits at each completed jump
- `CompleteBiconnectedThinSeedFormulaActual`: The explicit completed rows over Cantor space
- `CompleteBiconnectedThinSeedFormula`: Construction of the completed-row strip data
- `CompleteBiconnectedThinSeedPolishTools`: Polish residual sets and uncountable fibers
- `CompleteBiconnectedThinSeedPolish`: Polishness and fibers of the thin seed
- `CompleteBiconnectedThinSeedDisconnected`: Total disconnectedness of the thin seed
- `CompleteBiconnectedThinSeedGeneric`: Generic fibers and density in the thin seed
- `CompleteBiconnectedThinSeedCrossingInterface`: The generic closed interface of a thin-seed
  coloring

This file was written by Codex (OpenAI's AI model) and Gemini (Google's AI model) working under
the direction of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

/-! ## Exact endpoints and limits at each completed jump -/

noncomputable section
open Set Topology Filter

namespace TopologyByExample.Conj5ThinSeed

variable {ι : Type*}

/-- Erase one weight from a radial series. -/
def eraseWeight (a : ι → ℝ) (j i : ι) : ℝ := by
  classical
  exact if i = j then 0 else a i

/-- Erasing a weight preserves nonnegativity. -/
theorem eraseWeight_nonneg {a : ι → ℝ} (ha : ∀ i, 0 ≤ a i) (j i : ι) :
    0 ≤ eraseWeight a j i := by
  classical
  by_cases hi : i = j <;> simp [eraseWeight, hi, ha]

/-- Erasing one nonnegative weight preserves summability. -/
theorem summable_eraseWeight {a : ι → ℝ} (ha : ∀ i, 0 ≤ a i) (hs : Summable a) (j : ι) :
    Summable (eraseWeight a j) := by
  classical
  apply hs.of_norm_bounded
  intro i
  by_cases hi : i = j
  · simp [eraseWeight, hi, ha]
  · simp [eraseWeight, hi, Real.norm_eq_abs, abs_of_nonneg (ha i)]

/-- Split a single radial term off the full height transformation. -/
theorem heightTransform_split (z : ι → ℝ × ℝ) {a : ι → ℝ}
    (ha : ∀ i, 0 ≤ a i) (hs : Summable a) (j : ι) (p : ℝ × ℝ) :
    heightTransform z a p = heightTransform z (eraseWeight a j) p +
      a j * centeredKernel (z j) p := by
  classical
  have hh := (summable_radial_terms z ha hs p).tsum_eq_add_tsum_ite j
  have he : (fun i ↦ eraseWeight a j i * centeredKernel (z i) p) =
      (fun i ↦ if i = j then 0 else a i * centeredKernel (z i) p) := by
    funext i
    simp only [eraseWeight, ite_mul, zero_mul]
  simp only [heightTransform, radialSeries, he]
  rw [hh]
  ring

/-- Erasing a center's own weight leaves its midpoint value unchanged. -/
theorem heightTransform_erase_center (z : ι → ℝ × ℝ) {a : ι → ℝ}
    (ha : ∀ i, 0 ≤ a i) (hs : Summable a) (j : ι) :
    heightTransform z (eraseWeight a j) (z j) = heightTransform z a (z j) := by
  classical
  rw [heightTransform_split z ha hs j (z j)]
  simp only [centeredKernel, sub_self, radialKernel_zero_right, mul_zero, add_zero]

/-- The remaining series is continuous at a center when the centers are distinct. -/
theorem continuousAt_heightTransform_erase (z : ι → ℝ × ℝ) (hz : Function.Injective z)
    {a : ι → ℝ} (ha : ∀ i, 0 ≤ a i) (hs : Summable a) (j : ι) :
    ContinuousAt (heightTransform z (eraseWeight a j)) (z j) := by
  classical
  apply continuousAt_heightTransform z (eraseWeight_nonneg ha j) (summable_eraseWeight ha hs j)
  intro i
  by_cases hi : i = j
  · exact Or.inl (by simp [eraseWeight, hi])
  · exact Or.inr (fun he ↦ hi (hz he).symm)

/-- The lower endpoint at a center is its midpoint minus the center's weight. -/
theorem lowerHeight_center (z : ι → ℝ × ℝ) (hz : Function.Injective z)
    {a : ι → ℝ} (ha : ∀ i, 0 ≤ a i) (hs : Summable a) (j : ι) :
    lowerHeight z a (z j) = heightTransform z a (z j) - a j := by
  classical
  have hh := (summable_lower_terms z ha hs (z j)).tsum_eq_add_tsum_ite j
  have he : (fun i ↦ if i = j then 0 else a i * completedLower (z i) (z j)) =
      (fun i ↦ eraseWeight a j i * centeredKernel (z i) (z j)) := by
    funext i
    by_cases hi : i = j
    · simp [hi, eraseWeight]
    · have hne : z j ≠ z i := fun he ↦ hi (hz he).symm
      simp [hi, eraseWeight, completedLower, hne]
  unfold lowerHeight
  rw [hh, he]
  have hmid := heightTransform_erase_center z ha hs j
  simp only [heightTransform, radialSeries] at hmid
  simp [completedLower, heightTransform, radialSeries]
  linarith

/-- The upper endpoint at a center is its midpoint plus the center's weight. -/
theorem upperHeight_center (z : ι → ℝ × ℝ) (hz : Function.Injective z)
    {a : ι → ℝ} (ha : ∀ i, 0 ≤ a i) (hs : Summable a) (j : ι) :
    upperHeight z a (z j) = heightTransform z a (z j) + a j := by
  classical
  have hh := (summable_upper_terms z ha hs (z j)).tsum_eq_add_tsum_ite j
  have he : (fun i ↦ if i = j then 0 else a i * completedUpper (z i) (z j)) =
      (fun i ↦ eraseWeight a j i * centeredKernel (z i) (z j)) := by
    funext i
    by_cases hi : i = j
    · simp [hi, eraseWeight]
    · have hne : z j ≠ z i := fun he ↦ hi (hz he).symm
      simp [hi, eraseWeight, completedUpper, hne]
  unfold upperHeight
  rw [hh, he]
  have hmid := heightTransform_erase_center z ha hs j
  simp only [heightTransform, radialSeries] at hmid
  simp [completedUpper, heightTransform, radialSeries]
  linarith

/-- An oriented radial limit gives the corresponding full completed endpoint limit. -/
theorem tendsto_heightTransform_of_radial {X : Type*} (l : Filter X)
    (z : ι → ℝ × ℝ) (hz : Function.Injective z)
    {a : ι → ℝ} (ha : ∀ i, 0 ≤ a i) (hs : Summable a) (j : ι)
    (v : X → ℝ × ℝ) (hv : Tendsto v l (𝓝 (z j))) {s : ℝ}
    (hk : Tendsto (fun x ↦ centeredKernel (z j) (v x)) l (𝓝 s)) :
    Tendsto (fun x ↦ heightTransform z a (v x)) l
      (𝓝 (heightTransform z a (z j) + a j * s)) := by
  classical
  have hr := (continuousAt_heightTransform_erase z hz ha hs j).tendsto.comp hv
  rw [heightTransform_erase_center z ha hs j] at hr
  convert hr.add (hk.const_mul (a j)) using 1
  funext x
  exact heightTransform_split z ha hs j (v x)

/-- Split one completed lower term from its envelope. -/
theorem lowerHeight_split (z : ι → ℝ × ℝ) {a : ι → ℝ}
    (ha : ∀ i, 0 ≤ a i) (hs : Summable a) (j : ι) (p : ℝ × ℝ) :
    lowerHeight z a p = lowerHeight z (eraseWeight a j) p +
      a j * completedLower (z j) p := by
  classical
  have hh := (summable_lower_terms z ha hs p).tsum_eq_add_tsum_ite j
  have he : (fun i ↦ eraseWeight a j i * completedLower (z i) p) =
      (fun i ↦ if i = j then 0 else a i * completedLower (z i) p) := by
    funext i
    simp only [eraseWeight, ite_mul, zero_mul]
  simp only [lowerHeight, he]
  rw [hh]
  ring

/-- Erasing a jump leaves its lower envelope continuous at the center. -/
theorem continuousAt_lowerHeight_erase (z : ι → ℝ × ℝ) (hz : Function.Injective z)
    {a : ι → ℝ} (ha : ∀ i, 0 ≤ a i) (hs : Summable a) (j : ι) :
    ContinuousAt (lowerHeight z (eraseWeight a j)) (z j) := by
  classical
  apply continuousAt_lowerHeight z (eraseWeight_nonneg ha j) (summable_eraseWeight ha hs j)
  intro i
  by_cases hi : i = j
  · exact Or.inl (by simp [eraseWeight, hi])
  · exact Or.inr (fun he ↦ hi (hz he).symm)

/-- The erased lower envelope equals the midpoint at the erased center. -/
theorem lowerHeight_erase_center (z : ι → ℝ × ℝ) (hz : Function.Injective z)
    {a : ι → ℝ} (ha : ∀ i, 0 ≤ a i) (hs : Summable a) (j : ι) :
    lowerHeight z (eraseWeight a j) (z j) = heightTransform z a (z j) := by
  have h := lowerHeight_split z ha hs j (z j)
  rw [lowerHeight_center z hz ha hs j] at h
  simp [completedLower] at h
  linarith

/-- The lower envelope has the same punctured radial limit as the raw series. -/
theorem tendsto_lowerHeight_of_radial {X : Type*} (l : Filter X)
    (z : ι → ℝ × ℝ) (hz : Function.Injective z)
    {a : ι → ℝ} (ha : ∀ i, 0 ≤ a i) (hs : Summable a) (j : ι)
    (v : X → ℝ × ℝ) (hv : Tendsto v l (𝓝 (z j)))
    (hne : ∀ᶠ x in l, v x ≠ z j) {s : ℝ}
    (hk : Tendsto (fun x ↦ centeredKernel (z j) (v x)) l (𝓝 s)) :
    Tendsto (fun x ↦ lowerHeight z a (v x)) l
      (𝓝 (heightTransform z a (z j) + a j * s)) := by
  have hr := (continuousAt_lowerHeight_erase z hz ha hs j).tendsto.comp hv
  rw [lowerHeight_erase_center z hz ha hs j] at hr
  apply (hr.add (hk.const_mul (a j))).congr'
  filter_upwards [hne] with x hx
  rw [lowerHeight_split z ha hs j (v x), completedLower, ite_eq_right hx]
  rfl

/-- Split one completed upper term from its envelope. -/
theorem upperHeight_split (z : ι → ℝ × ℝ) {a : ι → ℝ}
    (ha : ∀ i, 0 ≤ a i) (hs : Summable a) (j : ι) (p : ℝ × ℝ) :
    upperHeight z a p = upperHeight z (eraseWeight a j) p +
      a j * completedUpper (z j) p := by
  classical
  have hh := (summable_upper_terms z ha hs p).tsum_eq_add_tsum_ite j
  have he : (fun i ↦ eraseWeight a j i * completedUpper (z i) p) =
      (fun i ↦ if i = j then 0 else a i * completedUpper (z i) p) := by
    funext i
    simp only [eraseWeight, ite_mul, zero_mul]
  simp only [upperHeight, he]
  rw [hh]
  ring

/-- Erasing a jump leaves its upper envelope continuous at the center. -/
theorem continuousAt_upperHeight_erase (z : ι → ℝ × ℝ) (hz : Function.Injective z)
    {a : ι → ℝ} (ha : ∀ i, 0 ≤ a i) (hs : Summable a) (j : ι) :
    ContinuousAt (upperHeight z (eraseWeight a j)) (z j) := by
  classical
  apply continuousAt_upperHeight z (eraseWeight_nonneg ha j) (summable_eraseWeight ha hs j)
  intro i
  by_cases hi : i = j
  · exact Or.inl (by simp [eraseWeight, hi])
  · exact Or.inr (fun he ↦ hi (hz he).symm)

/-- The erased upper envelope equals the midpoint at the erased center. -/
theorem upperHeight_erase_center (z : ι → ℝ × ℝ) (hz : Function.Injective z)
    {a : ι → ℝ} (ha : ∀ i, 0 ≤ a i) (hs : Summable a) (j : ι) :
    upperHeight z (eraseWeight a j) (z j) = heightTransform z a (z j) := by
  have h := upperHeight_split z ha hs j (z j)
  rw [upperHeight_center z hz ha hs j] at h
  simp [completedUpper] at h
  linarith

/-- The upper envelope has the same punctured radial limit as the raw series. -/
theorem tendsto_upperHeight_of_radial {X : Type*} (l : Filter X)
    (z : ι → ℝ × ℝ) (hz : Function.Injective z)
    {a : ι → ℝ} (ha : ∀ i, 0 ≤ a i) (hs : Summable a) (j : ι)
    (v : X → ℝ × ℝ) (hv : Tendsto v l (𝓝 (z j)))
    (hne : ∀ᶠ x in l, v x ≠ z j) {s : ℝ}
    (hk : Tendsto (fun x ↦ centeredKernel (z j) (v x)) l (𝓝 s)) :
    Tendsto (fun x ↦ upperHeight z a (v x)) l
      (𝓝 (heightTransform z a (z j) + a j * s)) := by
  have hr := (continuousAt_upperHeight_erase z hz ha hs j).tendsto.comp hv
  rw [upperHeight_erase_center z hz ha hs j] at hr
  apply (hr.add (hk.const_mul (a j))).congr'
  filter_upwards [hne] with x hx
  rw [upperHeight_split z ha hs j (v x), completedUpper, ite_eq_right hx]
  rfl

end TopologyByExample.Conj5ThinSeed
end

/-! ## The explicit completed rows over Cantor space -/

noncomputable section
open Set Topology Filter

namespace TopologyByExample.Conj5ThinSeed

open Conj5CantorCenters

/-- Cantor space viewed inside the unit interval. -/
def toInterval (x : Horizontal) : BaseInterval :=
  ⟨x.val, cantorSet_subset_unitInterval x.property⟩

/-- The inclusion of Cantor space into the unit interval is continuous. -/
theorem continuous_toInterval : Continuous toInterval :=
  continuous_subtypeVal.subtype_mk _

/-- The inclusion into the unit interval is injective. -/
theorem toInterval_injective : Function.Injective toInterval := by
  intro x y h
  exact Subtype.ext (congrArg (fun z : BaseInterval ↦ z.val) h)

/-- A positive summable weight used for both the tilt and the jumps. -/
def actualWeight (j : ℕ) : ℝ := (1 / 2 : ℝ) ^ j / 64

/-- Every prescribed jump has positive weight. -/
theorem actualWeight_pos (j : ℕ) : 0 < actualWeight j :=
  div_pos (pow_pos (by norm_num) _) (by norm_num)

/-- The actual weights are nonnegative. -/
theorem actualWeight_nonneg (j : ℕ) : 0 ≤ actualWeight j := (actualWeight_pos j).le

/-- The total weight is one thirty-second. -/
theorem hasSum_actualWeight : HasSum actualWeight (1 / 32 : ℝ) := by
  change HasSum (fun j : ℕ ↦ (1 / 2 : ℝ) ^ j / 64) (1 / 32 : ℝ)
  convert (hasSum_geometric_of_abs_lt_one (r := (1 / 2 : ℝ)) (by norm_num)).div_const 64 using 1;
    norm_num [actualWeight]

/-- The actual weights are summable. -/
theorem summable_actualWeight : Summable actualWeight := hasSum_actualWeight.summable

/-- The sum of all actual weights. -/
theorem tsum_actualWeight : ∑' j, actualWeight j = (1 / 32 : ℝ) := hasSum_actualWeight.tsum_eq

/-- The flattened family of tilt centers. -/
def actualBase (j : ℕ) : BaseInterval := toInterval (centerFamily (Nat.unpair j))

/-- The chosen continuous increasing tilt on the unit interval. -/
def actualTilt : BaseInterval → ℝ := tilt actualBase actualWeight

/-- The actual tilt is continuous. -/
theorem continuous_actualTilt : Continuous actualTilt :=
  continuous_tilt actualBase actualWeight_nonneg summable_actualWeight

/-- The actual tilt stays in a fixed small interval. -/
theorem abs_actualTilt_le (x : BaseInterval) : |actualTilt x| ≤ (1 / 32 : ℝ) := by
  simpa only [actualTilt, tsum_actualWeight] using
    abs_tilt_le actualBase actualWeight_nonneg summable_actualWeight x

/-- The Cantor-space restriction of the tilt. -/
def cantorTilt (c : Horizontal) : ℝ := actualTilt (toInterval c)

/-- The Cantor-space tilt is continuous. -/
theorem continuous_cantorTilt : Continuous cantorTilt :=
  continuous_actualTilt.comp continuous_toInterval

/-- The singular points of the radial transformation. -/
def actualCenter (j : ℕ) : ℝ × ℝ :=
  (actualBase j, rowHeight (Nat.unpair j).1 + actualTilt (actualBase j))

/-- All actual singular points have distinct horizontal coordinates. -/
theorem actualBase_injective : Function.Injective actualBase := by
  intro i j h
  have hp := centerFamily_injective (toInterval_injective h)
  have h := congrArg (fun p : ℕ × ℕ ↦ Nat.pair p.1 p.2) hp
  simpa using h

/-- The singular points are distinct. -/
theorem actualCenter_injective : Function.Injective actualCenter := by
  intro i j h
  apply actualBase_injective
  exact Subtype.ext (congrArg Prod.fst h)

/-- The input point on a specified row before applying the transformation. -/
def rowInput (n : ℕ) (c : Horizontal) : ℝ × ℝ := (c, rowHeight n + cantorTilt c)

/-- Every input row depends continuously on the horizontal coordinate. -/
theorem continuous_rowInput (n : ℕ) : Continuous (rowInput n) :=
  continuous_subtypeVal.prodMk (continuous_const.add continuous_cantorTilt)

/-- A prescribed coordinate lies at its own row's singular point. -/
theorem rowInput_center (j : ℕ × ℕ) :
    rowInput j.1 (centerFamily j) = actualCenter (Nat.pair j.1 j.2) := by
  simp [rowInput, actualCenter, actualBase, cantorTilt, toInterval]

/-- The actual lower row endpoint. -/
def actualLower (n : ℕ) (c : Horizontal) : ℝ :=
  lowerHeight actualCenter actualWeight (rowInput n c)

/-- The actual upper row endpoint. -/
def actualUpper (n : ℕ) (c : Horizontal) : ℝ :=
  upperHeight actualCenter actualWeight (rowInput n c)

/-- The actual midpoint height. -/
def actualMidpoint (j : ℕ × ℕ) : ℝ :=
  heightTransform actualCenter actualWeight (actualCenter (Nat.pair j.1 j.2))

/-- Lower row endpoints are lower semicontinuous. -/
theorem lowerSemicontinuous_actualLower (n : ℕ) : LowerSemicontinuous (actualLower n) :=
  (lowerSemicontinuous_lowerHeight actualCenter actualWeight_nonneg summable_actualWeight).comp
    (continuous_rowInput n)

/-- Upper row endpoints are upper semicontinuous. -/
theorem upperSemicontinuous_actualUpper (n : ℕ) : UpperSemicontinuous (actualUpper n) :=
  (upperSemicontinuous_upperHeight actualCenter actualWeight_nonneg summable_actualWeight).comp
    (continuous_rowInput n)

/-- Actual completed intervals are nonempty. -/
theorem actualLower_le_upper (n : ℕ) (c : Horizontal) : actualLower n c ≤ actualUpper n c :=
  lowerHeight_le_upperHeight actualCenter actualWeight_nonneg summable_actualWeight _

/-- The exact lower endpoint of an actual jump. -/
theorem actualLower_center (j : ℕ × ℕ) :
    actualLower j.1 (centerFamily j) = actualMidpoint j - actualWeight (Nat.pair j.1 j.2) := by
  unfold actualLower
  rw [rowInput_center]
  exact lowerHeight_center actualCenter actualCenter_injective actualWeight_nonneg
    summable_actualWeight _

/-- The exact upper endpoint of an actual jump. -/
theorem actualUpper_center (j : ℕ × ℕ) :
    actualUpper j.1 (centerFamily j) = actualMidpoint j + actualWeight (Nat.pair j.1 j.2) := by
  unfold actualUpper
  rw [rowInput_center]
  exact upperHeight_center actualCenter actualCenter_injective actualWeight_nonneg
    summable_actualWeight _

/-- A row input can equal a center only at one of its own coordinates. -/
theorem rowInput_eq_center_iff (n : ℕ) (c : Horizontal) (j : ℕ) :
    rowInput n c = actualCenter j ↔
      n = (Nat.unpair j).1 ∧ c = centerFamily (Nat.unpair j) := by
  constructor
  · intro h
    have hc : c = centerFamily (Nat.unpair j) := Subtype.ext (congrArg Prod.fst h)
    refine ⟨?_, hc⟩
    have ht := congrArg Prod.snd h
    dsimp [rowInput, actualCenter, actualBase, cantorTilt, toInterval] at ht
    rw [hc] at ht
    exact rowHeight_injective (add_right_cancel ht)
  · rintro ⟨rfl, rfl⟩
    rfl

/-- Away from a row's own prescribed coordinates its interval is a singleton. -/
theorem actual_singleton_fiber (n : ℕ) (c : Horizontal)
    (hc : c ∉ range (fun k ↦ centerFamily (n, k))) : actualLower n c = actualUpper n c := by
  have hne : ∀ j, rowInput n c ≠ actualCenter j := by
    intro j hj
    obtain ⟨hn, he⟩ := (rowInput_eq_center_iff n c j).mp hj
    exact hc ⟨(Nat.unpair j).2, by rw [hn, he]⟩
  exact (lowerHeight_eq_of_ne actualCenter actualWeight hne).trans
    (upperHeight_eq_of_ne actualCenter actualWeight hne).symm

/-- Every actual row is compact. -/
theorem compact_actual_band (n : ℕ) : IsCompact (band (actualLower n) (actualUpper n)) := by
  let : CompactSpace Horizontal := isCompact_iff_compactSpace.mp isCompact_cantorSet
  exact isCompact_completedRow continuous_subtypeVal continuous_cantorTilt actualCenter
    actualWeight_nonneg summable_actualWeight (fun c ↦ abs_actualTilt_le (toInterval c)) _

/-- Different actual completed rows are disjoint. -/
theorem disjoint_actual_band : Pairwise (fun n m ↦ Disjoint
    (band (actualLower n) (actualUpper n)) (band (actualLower m) (actualUpper m))) := by
  intro n m hnm
  exact disjoint_completedRows Subtype.val cantorTilt actualCenter actualWeight_nonneg
    summable_actualWeight (fun h ↦ hnm (rowHeight_injective h))

/-- Every actual row has vertical oscillation at most one. -/
theorem actual_vertical_bound (n : ℕ) (p : Ambient)
    (hp : p ∈ band (actualLower n) (actualUpper n)) (q : Ambient)
    (hq : q ∈ band (actualLower n) (actualUpper n)) : dist p.2 q.2 ≤ 1 := by
  have h := completedRow_vertical_bound Subtype.val cantorTilt actualCenter actualWeight_nonneg
    summable_actualWeight (fun c ↦ abs_actualTilt_le (toInterval c)) (rowHeight n) hp hq
  rw [tsum_actualWeight] at h
  linarith

/-- Every vertical interval meets one of the actual completed rows. -/
theorem actual_vertical_dense (c : Horizontal) (a b : ℝ) (hab : a < b) :
    ∃ n t, t ∈ Ioo a b ∧ (c, t) ∈ band (actualLower n) (actualUpper n) := by
  have hq : DenseRange (fun n ↦ rowHeight n + cantorTilt c) :=
    (Homeomorph.addRight (cantorTilt c)).surjective.denseRange.comp rowHeight_dense
      (Homeomorph.addRight (cantorTilt c)).continuous
  apply completed_vertical_dense actualCenter actualWeight_nonneg summable_actualWeight
    (c : ℝ) (fun n ↦ rowHeight n + cantorTilt c) hq ?_ hab
  intro j hj
  have hc : centerFamily (Nat.unpair j) = c := Subtype.ext hj
  exact ⟨(Nat.unpair j).1, by simp [actualCenter, actualBase, cantorTilt, hc]⟩

end TopologyByExample.Conj5ThinSeed
end

/-! ## Construction of the completed-row strip data -/

noncomputable section
open Set Topology Filter

namespace TopologyByExample.Conj5ThinSeed

open Conj5CantorCenters

/-- Every chosen coordinate is a left accumulation point in Cantor space. -/
theorem actual_left_accumulation (j : ℕ × ℕ) :
    centerFamily j ∈ closure (Iio (centerFamily j)) := by
  apply Metric.mem_closure_iff.mpr
  intro ε hε
  obtain ⟨c, hc₁, hc₂⟩ := MillerPlane.exists_cantor_between_left (centerFamily_regular j)
    (show (centerFamily j : ℝ) - ε < centerFamily j by linarith)
  refine ⟨c, hc₂, ?_⟩
  change |(centerFamily j : ℝ) - c| < ε
  rw [abs_of_pos (sub_pos.mpr hc₂)]
  linarith

/-- Every chosen coordinate is a right accumulation point in Cantor space. -/
theorem actual_right_accumulation (j : ℕ × ℕ) :
    centerFamily j ∈ closure (Ioi (centerFamily j)) := by
  apply Metric.mem_closure_iff.mpr
  intro ε hε
  obtain ⟨c, hc₁, hc₂⟩ := MillerPlane.exists_cantor_between_right (centerFamily_regular j)
    (show (centerFamily j : ℝ) < centerFamily j + ε by linarith)
  refine ⟨c, hc₁, ?_⟩
  change |(centerFamily j : ℝ) - c| < ε
  rw [abs_of_neg (sub_neg.mpr hc₁)]
  linarith

/-- The interval inclusion preserves left-hand approach filters. -/
theorem tendsto_toInterval_left (c : Horizontal) :
    Tendsto toInterval (𝓝[Iio c] c) (𝓝[Iio (toInterval c)] (toInterval c)) := by
  apply tendsto_nhdsWithin_iff.mpr
  refine ⟨continuous_toInterval.continuousAt.mono_left nhdsWithin_le_nhds, ?_⟩
  exact self_mem_nhdsWithin

/-- The interval inclusion preserves right-hand approach filters. -/
theorem tendsto_toInterval_right (c : Horizontal) :
    Tendsto toInterval (𝓝[Ioi c] c) (𝓝[Ioi (toInterval c)] (toInterval c)) := by
  apply tendsto_nhdsWithin_iff.mpr
  refine ⟨continuous_toInterval.continuousAt.mono_left nhdsWithin_le_nhds, ?_⟩
  exact self_mem_nhdsWithin

/-- The own radial term approaches minus one from the left of its Cantor center. -/
theorem actual_radial_left (j : ℕ × ℕ) :
    Tendsto (fun c ↦ centeredKernel (actualCenter (Nat.pair j.1 j.2)) (rowInput j.1 c))
      (𝓝[Iio (centerFamily j)] (centerFamily j)) (𝓝 (-1)) := by
  have h := tendsto_radial_tilt_left actualBase actualWeight_nonneg summable_actualWeight
    (Nat.pair j.1 j.2) (actualWeight_pos _)
  have hi := tendsto_toInterval_left (centerFamily j)
  have he : actualBase (Nat.pair j.1 j.2) = toInterval (centerFamily j) := by
    simp [actualBase]
  rw [he] at h
  simpa [Function.comp_def, centeredKernel, rowInput, actualCenter, actualBase,
    cantorTilt, actualTilt, toInterval] using h.comp hi

/-- The own radial term approaches one from the right of its Cantor center. -/
theorem actual_radial_right (j : ℕ × ℕ) :
    Tendsto (fun c ↦ centeredKernel (actualCenter (Nat.pair j.1 j.2)) (rowInput j.1 c))
      (𝓝[Ioi (centerFamily j)] (centerFamily j)) (𝓝 1) := by
  have h := tendsto_radial_tilt_right actualBase actualWeight_nonneg summable_actualWeight
    (Nat.pair j.1 j.2) (actualWeight_pos _)
  have hi := tendsto_toInterval_right (centerFamily j)
  have he : actualBase (Nat.pair j.1 j.2) = toInterval (centerFamily j) := by
    simp [actualBase]
  rw [he] at h
  simpa [Function.comp_def, centeredKernel, rowInput, actualCenter, actualBase,
    cantorTilt, actualTilt, toInterval] using h.comp hi

/-- Both actual row endpoints approach the lower jump endpoint from the left. -/
theorem actual_left_limit (j : ℕ × ℕ) :
    Tendsto (fun c ↦ (actualLower j.1 c, actualUpper j.1 c))
      (𝓝[Iio (centerFamily j)] (centerFamily j))
      (𝓝 (actualLower j.1 (centerFamily j), actualLower j.1 (centerFamily j))) := by
  have hv : Tendsto (rowInput j.1) (𝓝[Iio (centerFamily j)] (centerFamily j))
      (𝓝 (actualCenter (Nat.pair j.1 j.2))) := by
    rw [← rowInput_center]
    exact (continuous_rowInput j.1).continuousAt.mono_left nhdsWithin_le_nhds
  have hne : ∀ᶠ c in 𝓝[Iio (centerFamily j)] (centerFamily j),
      rowInput j.1 c ≠ actualCenter (Nat.pair j.1 j.2) := by
    filter_upwards [self_mem_nhdsWithin] with c hc
    intro he
    have hec := ((rowInput_eq_center_iff _ _ _).mp he).2
    simp only [Nat.unpair_pair] at hec
    exact hc.ne (congrArg Subtype.val hec)
  have hL := tendsto_lowerHeight_of_radial _ actualCenter actualCenter_injective
    actualWeight_nonneg summable_actualWeight _ _ hv hne (actual_radial_left j)
  have hU := tendsto_upperHeight_of_radial _ actualCenter actualCenter_injective
    actualWeight_nonneg summable_actualWeight _ _ hv hne (actual_radial_left j)
  rw [actualLower_center]
  simpa only [actualLower, actualUpper, actualMidpoint, mul_neg_one,
    ← sub_eq_add_neg] using hL.prodMk_nhds hU

/-- Both actual row endpoints approach the upper jump endpoint from the right. -/
theorem actual_right_limit (j : ℕ × ℕ) :
    Tendsto (fun c ↦ (actualLower j.1 c, actualUpper j.1 c))
      (𝓝[Ioi (centerFamily j)] (centerFamily j))
      (𝓝 (actualUpper j.1 (centerFamily j), actualUpper j.1 (centerFamily j))) := by
  have hv : Tendsto (rowInput j.1) (𝓝[Ioi (centerFamily j)] (centerFamily j))
      (𝓝 (actualCenter (Nat.pair j.1 j.2))) := by
    rw [← rowInput_center]
    exact (continuous_rowInput j.1).continuousAt.mono_left nhdsWithin_le_nhds
  have hne : ∀ᶠ c in 𝓝[Ioi (centerFamily j)] (centerFamily j),
      rowInput j.1 c ≠ actualCenter (Nat.pair j.1 j.2) := by
    filter_upwards [self_mem_nhdsWithin] with c hc
    intro he
    have hec := ((rowInput_eq_center_iff _ _ _).mp he).2
    simp only [Nat.unpair_pair] at hec
    exact hc.ne' (congrArg Subtype.val hec)
  have hL := tendsto_lowerHeight_of_radial _ actualCenter actualCenter_injective
    actualWeight_nonneg summable_actualWeight _ _ hv hne (actual_radial_right j)
  have hU := tendsto_upperHeight_of_radial _ actualCenter actualCenter_injective
    actualWeight_nonneg summable_actualWeight _ _ hv hne (actual_radial_right j)
  rw [actualUpper_center]
  simpa only [actualLower, actualUpper, actualMidpoint, mul_one]
    using hL.prodMk_nhds hU

/-- The concrete strip data constructed from the explicit summable radial formula. -/
def actualStripData : StripData where
  lower := actualLower
  upper := actualUpper
  lower_semicontinuous := lowerSemicontinuous_actualLower
  upper_semicontinuous := upperSemicontinuous_actualUpper
  lower_le_upper := actualLower_le_upper
  compact_band := compact_actual_band
  disjoint_band := disjoint_actual_band
  coordinate := centerFamily
  coordinate_injective := centerFamily_injective
  dense_coordinate := centerFamily_dense_row
  left_accumulation := actual_left_accumulation
  right_accumulation := actual_right_accumulation
  midpoint := actualMidpoint
  lower_lt_midpoint := by
    intro j
    rw [actualLower_center]
    exact sub_lt_self _ (actualWeight_pos _)
  midpoint_lt_upper := by
    intro j
    rw [actualUpper_center]
    exact lt_add_of_pos_right _ (actualWeight_pos _)
  singleton_fiber := actual_singleton_fiber
  left_limit := actual_left_limit
  right_limit := actual_right_limit
  vertical_bound := actual_vertical_bound
  vertical_dense := actual_vertical_dense

/-- The geometric completed-row assumptions are realized by an explicit construction. -/
theorem nonempty_stripData : Nonempty StripData := ⟨actualStripData⟩

end TopologyByExample.Conj5ThinSeed
end

/-! ## Polish residual sets and uncountable fibers -/

noncomputable section
open Set Topology TopologicalSpace Function

namespace TopologyByExample.Conj5ThinSeed

variable {X : Type*} [MetricSpace X]

/-- Discrete subsets of metric spaces are G-delta. -/
theorem isGδ_of_isDiscrete {S : Set X} (hS : IsDiscrete S) : IsGδ S := by
  obtain ⟨U, Z, hU, hZ, rfl⟩ := hS.isLocallyClosed
  exact hU.isGδ.inter hZ.isGδ

/-- Removing the nonmidpoint part of countably many closed rows leaves a G-delta. -/
theorem isGδ_residual {ι : Type*} [Countable ι] (D M : ι → Set X)
    (hD : ∀ i, IsClosed (D i)) (hM : ∀ i, IsDiscrete (M i)) :
    IsGδ (⋃ i, D i \ M i)ᶜ := by
  rw [compl_iUnion]
  apply IsGδ.iInter
  intro i
  rw [compl_sdiff]
  exact (isGδ_of_isDiscrete (hM i)).union (hD i).isOpen_compl.isGδ

/-- Thinning a G-delta residual to one port on selected fibers preserves G-delta. -/
theorem isGδ_thinned {Y Ω F : Set X} (hY : IsGδ Y) (hΩ : IsOpen Ω)
    (hF : IsDiscrete F) {C : Type*} [TopologicalSpace C] [T1Space C]
    (p : X → C) (hp : Continuous p) {B : Set C} (hB : B.Countable) :
    IsGδ (F ∪ ((Y ∩ Ω) \ p ⁻¹' B)) := by
  apply (isGδ_of_isDiscrete hF).union
  rw [sdiff_eq]
  apply (hY.inter hΩ.isGδ).inter
  have he : (p ⁻¹' B)ᶜ = ⋂ b ∈ B, (p ⁻¹' {b})ᶜ := by
    ext x
    simp only [mem_compl_iff, mem_preimage, mem_iInter, mem_singleton_iff]
    exact ⟨fun h b hb he ↦ h (he ▸ hb), fun h hb ↦ h (p x) hb rfl⟩
  rw [he]
  exact IsGδ.biInter hB fun b _ ↦ (isClosed_singleton.preimage hp).isOpen_compl.isGδ

variable {ι : Type*} [Countable ι]

/-- A nondegenerate continuum has uncountably many points outside disjoint proper closed pieces. -/
theorem not_countable_residual {C : Set X} (hCc : IsCompact C) (hCp : IsPreconnected C)
    (hCn : ¬C.Subsingleton) (F : ι → Set X) (hF : ∀ i, IsClosed (F i))
    (hdis : Pairwise (Disjoint on F)) (hproper : ∀ i, ¬C ⊆ F i) :
    ¬(C \ ⋃ i, F i).Countable := by
  intro hR
  let R := C \ ⋃ i, F i
  let : Countable R := hR.to_subtype
  let G : ι ⊕ R → Set X := Sum.elim F (fun x ↦ {x.val})
  have hGc (i : ι ⊕ R) : IsClosed (G i) := by
    cases i with
    | inl i => exact hF i
    | inr x => exact isClosed_singleton
  have hGd : Pairwise (Disjoint on G) := by
    intro i j hij
    cases i with
    | inl i =>
      cases j with
      | inl j => exact hdis (fun he ↦ hij (congrArg Sum.inl he))
      | inr y =>
        apply disjoint_left.mpr
        rintro z hz rfl
        exact y.property.2 (mem_iUnion.mpr ⟨i, hz⟩)
    | inr x =>
      cases j with
      | inl j =>
        apply disjoint_left.mpr
        rintro z rfl hz
        exact x.property.2 (mem_iUnion.mpr ⟨j, hz⟩)
      | inr y =>
        apply disjoint_left.mpr
        rintro z rfl hz
        apply hij
        exact congrArg Sum.inr (Subtype.ext hz)
  have hCG : C ⊆ ⋃ i, G i := by
    intro x hx
    by_cases hf : x ∈ ⋃ i, F i
    · obtain ⟨i, hi⟩ := mem_iUnion.mp hf
      exact mem_iUnion.mpr ⟨Sum.inl i, hi⟩
    · exact mem_iUnion.mpr ⟨Sum.inr ⟨x, hx, hf⟩, rfl⟩
  have hsingle := hCp.subsingleton_setOf_inter_nonempty hGc hGd hCc hCG
  obtain ⟨x, hx, _, _, _⟩ := not_subsingleton_iff.mp hCn
  obtain ⟨i, hi⟩ := mem_iUnion.mp (hCG hx)
  have hCGi : C ⊆ G i := by
    intro y hy
    obtain ⟨j, hj⟩ := mem_iUnion.mp (hCG hy)
    have he : j = i := hsingle ⟨y, hy, hj⟩ ⟨x, hx, hi⟩
    exact he ▸ hj
  cases i with
  | inl i => exact hproper i hCGi
  | inr x => exact hCn fun y hy z hz ↦ (hCGi hy).trans (hCGi hz).symm

end TopologyByExample.Conj5ThinSeed
end

/-! ## Polishness and fibers of the thin seed -/

noncomputable section
open Set Topology TopologicalSpace Filter

namespace TopologyByExample.Conj5ThinSeed.StripData

variable (d : StripData)

/-- The midpoint set of each completed row is discrete in the ambient space. -/
theorem isDiscrete_ports (n : ℕ) : IsDiscrete (d.ports n) := by
  rw [isDiscrete_iff_forall_mem_exists_isOpen]
  rintro p ⟨k, rfl⟩
  let c := d.coordinate (n, k)
  let t := d.midpoint (n, k)
  obtain ⟨a, hla, hat⟩ := exists_between (d.lower_lt_midpoint (n, k))
  obtain ⟨b, htb, hbu⟩ := exists_between (d.midpoint_lt_upper (n, k))
  have hLt : Tendsto (d.upper n) (𝓝[Iio c] c) (𝓝 (d.lower n c)) :=
    (d.left_limit (n, k)).snd_nhds
  have hRt : Tendsto (d.lower n) (𝓝[Ioi c] c) (𝓝 (d.upper n c)) :=
    (d.right_limit (n, k)).fst_nhds
  have hL : {x | d.upper n x < a} ∈ 𝓝[Iio c] c :=
    hLt.eventually (Iio_mem_nhds hla)
  have hR : {x | b < d.lower n x} ∈ 𝓝[Ioi c] c :=
    hRt.eventually (Ioi_mem_nhds hbu)
  obtain ⟨L, hLnh, hLsub⟩ := mem_nhdsWithin_iff_exists_mem_nhds_inter.mp hL
  obtain ⟨R, hRnh, hRsub⟩ := mem_nhdsWithin_iff_exists_mem_nhds_inter.mp hR
  obtain ⟨V, hVsub, hVo, hcV⟩ := mem_nhds_iff.mp (inter_mem hLnh hRnh)
  refine ⟨V ×ˢ Ioo a b, hVo.prod isOpen_Ioo, ?_⟩
  ext p
  constructor
  · rintro ⟨hpV, l, rfl⟩
    have hc : d.coordinate (n, l) = c := by
      rcases lt_trichotomy (d.coordinate (n, l)) c with hlt | he | hgt
      · have hu := hLsub ⟨(hVsub hpV.1).1, hlt⟩
        have hm := d.midpoint_lt_upper (n, l)
        exact False.elim ((not_lt_of_gt hpV.2.1) (hm.trans hu))
      · exact he
      · have hl := hRsub ⟨(hVsub hpV.1).2, hgt⟩
        have hm := d.lower_lt_midpoint (n, l)
        exact False.elim ((not_lt_of_gt hpV.2.2) (hl.trans hm))
    have hlk : l = k := congrArg Prod.snd (d.coordinate_injective hc)
    simp only [hlk, mem_singleton_iff]
  · rintro rfl
    exact ⟨⟨hcV, hat, htb⟩, k, rfl⟩

/-- The full residual strip is G-delta. -/
theorem isGδ_strip : IsGδ d.strip :=
  isGδ_residual d.row d.ports (fun n ↦ (d.compact_band n).isClosed) d.isDiscrete_ports

/-- The region strictly above the boundary row is open. -/
theorem isOpen_upperDomain : IsOpen d.upperDomain := by
  have h := (d.upper_semicontinuous 0).IsClosed_hypograph.isOpen_compl
  simpa only [compl_ofPred, not_le, upperDomain] using h

/-- The actual thinned upper seed is G-delta in the ambient product. -/
theorem isGδ_thin : IsGδ d.thin :=
  isGδ_thinned d.isGδ_strip d.isOpen_upperDomain (d.isDiscrete_ports 0)
    Prod.fst continuous_fst (countable_range _)

instance : PolishSpace d.Space := by
  have : PolishSpace Horizontal := isClosed_cantorSet.polishSpace
  exact d.isGδ_thin.polishSpace

/-- The boundary row intersects the thin seed exactly in its ports. -/
theorem thin_inter_boundary_row : d.thin ∩ d.row 0 = d.ports 0 := by
  ext x
  constructor
  · rintro ⟨hx, hxrow⟩
    rcases hx with hx | hx
    · exact hx
    · exact False.elim ((not_lt_of_ge hxrow.2) hx.1.2)
  · rintro ⟨k, rfl⟩
    exact ⟨d.boundary_port_mem_thin k, d.port_mem_row (0, k)⟩

/-- The boundary-port inclusion has exactly the ambient boundary-port trace as its range. -/
theorem range_boundaryPort : range d.boundaryPort =
    (Subtype.val : d.Space → Ambient) ⁻¹' d.ports 0 := by
  ext x
  constructor
  · rintro ⟨k, rfl⟩
    exact ⟨k, rfl⟩
  · rintro ⟨k, hk⟩
    exact ⟨k, Subtype.ext hk⟩

/-- The boundary ports form a closed subset of the thin seed. -/
theorem isClosed_boundaryPorts : IsClosed (range d.boundaryPort) := by
  have he : range d.boundaryPort = (Subtype.val : d.Space → Ambient) ⁻¹' d.row 0 := by
    rw [d.range_boundaryPort]
    ext x
    constructor
    · intro hx
      exact (d.thin_inter_boundary_row.symm ▸ hx).2
    · intro hx
      exact d.thin_inter_boundary_row ▸ ⟨x.property, hx⟩
  rw [he]
  exact (d.compact_band 0).isClosed.preimage continuous_subtypeVal

/-- The boundary ports are discrete in the thin seed. -/
theorem isDiscrete_boundaryPorts : IsDiscrete (range d.boundaryPort) := by
  rw [d.range_boundaryPort]
  exact (d.isDiscrete_ports 0).preimage continuous_subtypeVal.continuousOn Subtype.val_injective

/-- The boundary-port inclusion is injective. -/
theorem boundaryPort_injective : Function.Injective d.boundaryPort := by
  intro k l he
  exact congrArg Prod.snd (d.coordinate_injective
    (congrArg (fun x : d.Space ↦ x.val.1) he))

/-- Every vertical interval of length greater than one has uncountably many points off the rows. -/
theorem not_countable_vertical_residual (c : Horizontal) {a b : ℝ} (hab : 1 < b - a) :
    ¬(Icc a b \ ⋃ n, {t : ℝ | (c, t) ∈ d.row n}).Countable := by
  apply not_countable_residual isCompact_Icc isPreconnected_Icc
  · intro h
    have ha : a ∈ Icc a b := ⟨le_rfl, by linarith⟩
    have hb : b ∈ Icc a b := ⟨by linarith, le_rfl⟩
    have he := h ha hb
    linarith
  · intro n
    exact (d.compact_band n).isClosed.preimage (continuous_const.prodMk continuous_id)
  · intro n m hnm
    exact (d.disjoint_band hnm).preimage (fun t : ℝ ↦ (c, t))
  · intro n hn
    have ha : (c, a) ∈ d.row n := hn ⟨le_rfl, by linarith⟩
    have hb : (c, b) ∈ d.row n := hn ⟨by linarith, le_rfl⟩
    have hh := d.vertical_bound n (c, a) ha (c, b) hb
    rw [Real.dist_eq] at hh
    have : b - a ≤ 1 := (le_abs_self (b - a)).trans (by simpa [abs_sub_comm] using hh)
    linarith

/-- Every nonport coordinate has uncountably many points in the thinned seed. -/
theorem not_countable_thin_fiber {c : Horizontal} (hc : c ∉ d.boundaryCoordinates) :
    ¬{t : ℝ | (c, t) ∈ d.thin}.Countable := by
  intro h
  apply d.not_countable_vertical_residual c
    (a := d.upper 0 c + 1) (b := d.upper 0 c + 3) (by linarith)
  apply h.mono
  intro t ht
  right
  refine ⟨⟨?_, ?_⟩, hc⟩
  · intro hdel
    obtain ⟨n, hn, _⟩ := mem_iUnion.mp hdel
    exact ht.2 (mem_iUnion.mpr ⟨n, hn⟩)
  · change d.upper 0 c < t
    linarith [ht.1.1]

/-- Finitely many deleted points cannot exhaust a nonport vertical fiber. -/
theorem exists_thin_fiber_avoiding {c : Horizontal} (hc : c ∉ d.boundaryCoordinates)
    {F : Set Ambient} (hF : F.Finite) : ∃ t, (c, t) ∈ d.thin ∧ (c, t) ∉ F := by
  by_contra h
  push Not at h
  apply d.not_countable_thin_fiber hc
  have hcnt : (Prod.snd '' F).Countable := (hF.image Prod.snd).countable
  apply hcnt.mono
  intro t ht
  exact ⟨(c, t), h t ht, rfl⟩

/-- The coordinate map of the actual thin seed is onto. -/
theorem projection_surjective : Function.Surjective d.projection := by
  intro c
  by_cases hc : c ∈ d.boundaryCoordinates
  · obtain ⟨k, rfl⟩ := hc
    exact ⟨d.boundaryPort k, rfl⟩
  · obtain ⟨t, ht, _⟩ := d.exists_thin_fiber_avoiding hc finite_empty
    exact ⟨⟨(c, t), ht⟩, rfl⟩

end TopologyByExample.Conj5ThinSeed.StripData
end

/-! ## Total disconnectedness of the thin seed -/

noncomputable section
open Set Topology TopologicalSpace

namespace TopologyByExample.Conj5ThinSeed.StripData

variable (d : StripData)

/-- A strip point on a row is one of that row's retained ports. -/
theorem mem_ports_of_mem_strip_row {p : Ambient} (hp : p ∈ d.strip) {n : ℕ}
    (hn : p ∈ d.row n) : p ∈ d.ports n := by
  by_contra hm
  exact hp (mem_iUnion.mpr ⟨n, hn, hm⟩)

/-- No nontrivial vertical interval lies in the residual strip. -/
theorem not_vertical_interval_subset (c : Horizontal) {a b : ℝ} (hab : a < b) :
    ¬(fun t : ℝ ↦ (c, t)) '' Icc a b ⊆ d.strip := by
  intro hsub
  obtain ⟨n, t, ht, htn⟩ := d.vertical_dense c a b hab
  have htS : (c, t) ∈ d.strip := hsub ⟨t, ⟨ht.1.le, ht.2.le⟩, rfl⟩
  obtain ⟨k, hkt⟩ := d.mem_ports_of_mem_strip_row htS htn
  have hc : d.coordinate (n, k) = c := congrArg Prod.fst hkt
  have hmid : d.midpoint (n, k) = t := congrArg Prod.snd hkt
  have hlow : d.lower n c < t := by
    simpa only [hc, hmid] using d.lower_lt_midpoint (n, k)
  obtain ⟨s, hls, hst⟩ := exists_between (max_lt ht.1 hlow)
  have hsa : a < s := (le_max_left _ _).trans_lt hls
  have hsl : d.lower n c < s := (le_max_right _ _).trans_lt hls
  have hsS : (c, s) ∈ d.strip := hsub ⟨s, ⟨hsa.le, (hst.trans ht.2).le⟩, rfl⟩
  have hsn : (c, s) ∈ d.row n := ⟨hsl.le, hst.le.trans htn.2⟩
  obtain ⟨l, hls⟩ := d.mem_ports_of_mem_strip_row hsS hsn
  have hlk : l = k := congrArg Prod.snd
    (d.coordinate_injective ((congrArg Prod.fst hls).trans hc.symm))
  have hst' : t = s := hmid.symm.trans (by simpa only [hlk, port] using congrArg Prod.snd hls)
  exact (ne_of_lt hst) hst'.symm

/-- The full residual strip is totally disconnected. -/
theorem isTotallyDisconnected_strip : IsTotallyDisconnected d.strip := by
  have : TotallyDisconnectedSpace Horizontal :=
    cantorSetHomeomorphNatToBool.symm.totallyDisconnectedSpace
  intro S hSS hS x hx y hy
  have hfst : (Prod.fst '' S).Subsingleton :=
    (hS.image Prod.fst continuous_fst.continuousOn).subsingleton
  have hxy : x.1 = y.1 := hfst (mem_image_of_mem _ hx) (mem_image_of_mem _ hy)
  have hcoord (z : Ambient) (hz : z ∈ S) : z.1 = x.1 :=
    hfst (mem_image_of_mem _ hz) (mem_image_of_mem _ hx)
  have hI := (hS.image Prod.snd continuous_snd.continuousOn).ordConnected
  have hvertical {a b : ℝ} (ha : a ∈ Prod.snd '' S) (hb : b ∈ Prod.snd '' S) :
      (fun t : ℝ ↦ (x.1, t)) '' Icc a b ⊆ d.strip := by
    rintro _ ⟨t, ht, rfl⟩
    obtain ⟨z, hz, hzt⟩ := hI.out ha hb ht
    have he : z = (x.1, t) := Prod.ext (hcoord z hz) hzt
    change (x.1, t) ∈ d.strip
    rw [← he]
    exact hSS hz
  apply Prod.ext hxy
  rcases lt_trichotomy x.2 y.2 with hlt | he | hgt
  · exact False.elim (d.not_vertical_interval_subset x.1 hlt
      (hvertical (mem_image_of_mem _ hx) (mem_image_of_mem _ hy)))
  · exact he
  · exact False.elim (d.not_vertical_interval_subset x.1 hgt
      (hvertical (mem_image_of_mem _ hy) (mem_image_of_mem _ hx)))

instance : TotallyDisconnectedSpace d.Space :=
  totallyDisconnectedSpace_subtype_iff.mpr
    (fun S hS ↦ d.isTotallyDisconnected_strip S (hS.trans d.thin_subset_strip))

end TopologyByExample.Conj5ThinSeed.StripData
end

/-! ## Generic fibers and density in the thin seed -/

noncomputable section
open Set Topology TopologicalSpace Filter

namespace TopologyByExample.Conj5ThinSeed.StripData

variable (d : StripData)

/-- Actual residual points with generic horizontal coordinates in the upper domain. -/
def genericPoints (F : Set Ambient) : Set Ambient := d.strip ∩ d.genericDomain F

/-- The nongeneric coordinates are countable for any countable deleted set. -/
theorem countable_compl_genericCoordinates {F : Set Ambient} (hF : F.Countable) :
    (d.genericCoordinates F)ᶜ.Countable := by
  simpa only [genericCoordinates, exceptional, compl_compl] using
    (countable_range d.coordinate).union (hF.image Prod.fst)

/-- Generic coordinates form a G-delta set. -/
theorem isGδ_genericCoordinates {F : Set Ambient} (hF : F.Countable) :
    IsGδ (d.genericCoordinates F) := by
  simpa only [compl_compl] using (d.countable_compl_genericCoordinates hF).isGδ_compl

/-- Generic coordinates are dense in the Cantor base. -/
theorem dense_genericCoordinates {F : Set Ambient} (hF : F.Countable) :
    Dense (d.genericCoordinates F) := by
  apply dense_iff_inter_open.mpr
  intro U hU hUn
  obtain ⟨x, hxU, hx⟩ := Conj5CantorCenters.exists_cantor_point_avoiding_countable
    (d.countable_compl_genericCoordinates hF) hU hUn
  exact ⟨x, hxU, by simpa only [mem_compl_iff, not_not] using hx⟩

/-- The generic upper domain is G-delta in the ambient product. -/
theorem isGδ_genericDomain {F : Set Ambient} (hF : F.Countable) :
    IsGδ (d.genericDomain F) :=
  d.isOpen_upperDomain.isGδ.inter ((d.isGδ_genericCoordinates hF).preimage continuous_fst)

/-- The generic upper domain is a Polish space. -/
theorem polishSpace_genericDomain {F : Set Ambient} (hF : F.Countable) :
    PolishSpace (d.genericDomain F) := by
  have : PolishSpace Horizontal := isClosed_cantorSet.polishSpace
  exact (d.isGδ_genericDomain hF).polishSpace

/-- Surviving heights in a generic fiber are dense in the real line. -/
theorem dense_generic_fiber {F : Set Ambient} {c : Horizontal}
    (hc : c ∈ d.genericCoordinates F) : Dense {t : ℝ | (c, t) ∈ d.strip} := by
  apply ((countable_range (fun n ↦ d.lower n c)).dense_compl (𝕜 := ℝ)).mono
  intro t ht hdel
  obtain ⟨n, htn, _⟩ := mem_iUnion.mp hdel
  have hcnot : c ∉ range (fun k ↦ d.coordinate (n, k)) := by
    rintro ⟨k, hk⟩
    exact hc (Or.inl ⟨(n, k), hk⟩)
  have he := d.singleton_fiber n c hcnot
  apply ht
  refine ⟨n, le_antisymm htn.1 ?_⟩
  change t ≤ d.lower n c
  rw [he]
  exact htn.2

/-- Generic actual points belong to the thin seed and avoid the deleted set. -/
theorem genericPoints_subset {F : Set Ambient} : d.genericPoints F ⊆ d.thin \ F := by
  intro p hp
  refine ⟨Or.inr ⟨⟨hp.1, hp.2.1⟩, ?_⟩, ?_⟩
  · rintro ⟨k, hk⟩
    exact hp.2.2 (Or.inl ⟨(0, k), hk⟩)
  · intro hpF
    exact hp.2.2 (Or.inr ⟨p, hpF, rfl⟩)

/-- Every generic upper point is in the closure of generic actual points. -/
theorem genericDomain_subset_closure_genericPoints (F : Set Ambient) :
    d.genericDomain F ⊆ closure (d.genericPoints F) := by
  rintro ⟨c, t⟩ hp
  apply mem_closure_iff.mpr
  intro O hO hpO
  let V := (fun s : ℝ ↦ (c, s)) ⁻¹' O ∩ Ioi (d.upper 0 c)
  have hVo : IsOpen V :=
    (hO.preimage (continuous_const.prodMk continuous_id)).inter isOpen_Ioi
  obtain ⟨s, hsS, hsV⟩ := (d.dense_generic_fiber hp.2).exists_mem_open hVo ⟨t, hpO, hp.1⟩
  exact ⟨(c, s), hsV.1, hsS, hsV.2, hp.2⟩

/-- Generic actual points are dense in the generic-domain subspace. -/
theorem dense_genericPoints_subtype (F : Set Ambient) :
    Dense {p : d.genericDomain F | p.val ∈ d.strip} := by
  apply IsInducing.subtypeVal.dense_iff.mpr
  have he : (Subtype.val : d.genericDomain F → Ambient) ''
      {p : d.genericDomain F | p.val ∈ d.strip} = d.genericPoints F := by
    ext p
    constructor
    · rintro ⟨q, hq, rfl⟩
      exact ⟨hq, q.property⟩
    · intro hp
      exact ⟨⟨p, hp.2⟩, hp.1, rfl⟩
  rw [he]
  exact fun p ↦ d.genericDomain_subset_closure_genericPoints F p.property

/-- Generic actual points are dense throughout the upper domain. -/
theorem upperDomain_subset_closure_genericPoints {F : Set Ambient} (hF : F.Countable) :
    d.upperDomain ⊆ closure (d.genericPoints F) := by
  rintro ⟨c, t⟩ hp
  apply mem_closure_iff.mpr
  intro O hO hpO
  obtain ⟨U, V, hU, hV, hcU, htV, hUV⟩ :=
    isOpen_prod_iff.mp (hO.inter d.isOpen_upperDomain) c t ⟨hpO, hp⟩
  obtain ⟨a, haG, haU⟩ := (d.dense_genericCoordinates hF).exists_mem_open hU ⟨c, hcU⟩
  obtain ⟨b, hbS, hbV⟩ := (d.dense_generic_fiber haG).exists_mem_open hV ⟨t, htV⟩
  have hab := hUV (show (a, b) ∈ U ×ˢ V from ⟨haU, hbV⟩)
  exact ⟨(a, b), hab.1, hbS, hab.2, haG⟩

/-- A boundary midpoint is approached through the open upper side from its left. -/
theorem boundary_port_mem_closure_upperDomain (k : ℕ) :
    d.port (0, k) ∈ closure d.upperDomain := by
  let c := d.coordinate (0, k)
  let t := d.midpoint (0, k)
  have : NeBot (𝓝[Iio c] c) := mem_closure_iff_nhdsWithin_neBot.mp (d.left_accumulation (0, k))
  have ht : Tendsto (d.upper 0) (𝓝[Iio c] c) (𝓝 (d.lower 0 c)) :=
    (d.left_limit (0, k)).snd_nhds
  have hlt : ∀ᶠ a in 𝓝[Iio c] c, d.upper 0 a < t :=
    ht.eventually (Iio_mem_nhds (d.lower_lt_midpoint (0, k)))
  apply mem_closure_iff.mpr
  intro O hO hpO
  have hOn : (fun a : Horizontal ↦ (a, t)) ⁻¹' O ∈ 𝓝 c :=
    (hO.preimage (continuous_id.prodMk continuous_const)).mem_nhds hpO
  obtain ⟨a, ha, haO⟩ := (hlt.and (mem_nhdsWithin_of_mem_nhds hOn)).exists
  exact ⟨(a, t), haO, ha⟩

/-- Generic actual points are dense in the thin seed even after countable fiber deletion. -/
theorem thin_subset_closure_genericPoints {F : Set Ambient} (hF : F.Countable) :
    d.thin ⊆ closure (d.genericPoints F) := by
  intro p hp
  rcases hp with ⟨k, rfl⟩ | hp
  · exact closure_minimal (d.upperDomain_subset_closure_genericPoints hF) isClosed_closure
      (d.boundary_port_mem_closure_upperDomain k)
  · exact d.upperDomain_subset_closure_genericPoints hF hp.1.2

end TopologyByExample.Conj5ThinSeed.StripData
end

/-! ## The generic closed interface of a thin-seed coloring -/

noncomputable section
open Set Topology TopologicalSpace

namespace TopologyByExample.Conj5ThinSeed.StripData

variable (d : StripData) {F : Set Ambient}

/-- The generic actual points of one color in a surviving-seed coloring. -/
def genericColorClass (f : ↥(d.thin \ F) → Bool) (b : Bool) : Set Ambient :=
  (Subtype.val : ↥(d.thin \ F) → Ambient) ''
    {p | p.val ∈ d.genericPoints F ∧ f p = b}

/-- The ambient closed side belonging to one generic color. -/
def colorClosure (f : ↥(d.thin \ F) → Bool) (b : Bool) : Set Ambient :=
  closure (d.genericColorClass f b)

/-- A generic color class consists of generic actual points. -/
theorem genericColorClass_subset (f : ↥(d.thin \ F) → Bool) (b : Bool) :
    d.genericColorClass f b ⊆ d.genericPoints F := by
  rintro _ ⟨p, hp, rfl⟩
  exact hp.1

/-- Every generic actual point belongs to one of the two color classes. -/
theorem genericColorClass_union (f : ↥(d.thin \ F) → Bool) :
    d.genericColorClass f false ∪ d.genericColorClass f true = d.genericPoints F := by
  apply Subset.antisymm
  · exact union_subset (d.genericColorClass_subset f false) (d.genericColorClass_subset f true)
  · intro p hp
    let q : ↥(d.thin \ F) := ⟨p, d.genericPoints_subset hp⟩
    cases hq : f q
    · exact Or.inl ⟨q, ⟨hp, hq⟩, rfl⟩
    · exact Or.inr ⟨q, ⟨hp, hq⟩, rfl⟩

/-- The two closed color sides cover the upper domain. -/
theorem upperDomain_subset_colorClosure_union (hF : F.Countable)
    (f : ↥(d.thin \ F) → Bool) :
    d.upperDomain ⊆ d.colorClosure f false ∪ d.colorClosure f true := by
  rw [colorClosure, colorClosure, ← closure_union, d.genericColorClass_union f]
  exact d.upperDomain_subset_closure_genericPoints hF

/-- At a surviving point, membership in a closed color side forces that color. -/
theorem color_eq_of_mem_colorClosure (f : ↥(d.thin \ F) → Bool) (hf : Continuous f)
    (b : Bool) (p : ↥(d.thin \ F)) (hp : p.val ∈ d.colorClosure f b) : f p = b := by
  have hcl : IsClosed (f ⁻¹' {b}) := isClosed_singleton.preimage hf
  obtain ⟨C, hC, heq⟩ := isClosed_induced_iff.mp hcl
  have hsub : d.genericColorClass f b ⊆ C := by
    rintro _ ⟨q, hq, rfl⟩
    change q ∈ Subtype.val ⁻¹' C
    rw [heq]
    exact hq.2
  have hpC : p.val ∈ C := closure_minimal hsub hC hp
  have hp' : p ∈ f ⁻¹' {b} := by rw [← heq]; exact hpC
  exact hp'

/-- The interface avoids every surviving seed point. -/
theorem colorClosure_inter_avoids (f : ↥(d.thin \ F) → Bool) (hf : Continuous f) :
    Disjoint (d.colorClosure f false ∩ d.colorClosure f true) (d.thin \ F) := by
  apply disjoint_left.mpr
  intro p hp hps
  have h₀ := d.color_eq_of_mem_colorClosure f hf false ⟨p, hps⟩ hp.1
  have h₁ := d.color_eq_of_mem_colorClosure f hf true ⟨p, hps⟩ hp.2
  exact Bool.false_ne_true (h₀.symm.trans h₁)

/-- Each generic color point lies on its own closed side and outside the opposite side. -/
theorem genericColorClass_subset_difference (f : ↥(d.thin \ F) → Bool)
    (hf : Continuous f) (b : Bool) :
    d.genericColorClass f b ⊆ d.colorClosure f b \ d.colorClosure f (!b) := by
  intro p hp
  refine ⟨subset_closure hp, ?_⟩
  obtain ⟨q, hq, rfl⟩ := hp
  intro hqnot
  have h := d.color_eq_of_mem_colorClosure f hf (!b) q hqnot
  rw [hq.2] at h
  cases b <;> contradiction

/-- The actual closure interface restricted to generic upper fibers. -/
def genericInterface (f : ↥(d.thin \ F) → Bool) : Set Ambient :=
  (d.colorClosure f false ∩ d.colorClosure f true) ∩ d.genericDomain F

/-- The generic interface is a Polish space. -/
theorem polishSpace_genericInterface (hF : F.Countable)
    (f : ↥(d.thin \ F) → Bool) : PolishSpace (d.genericInterface f) := by
  have : PolishSpace Horizontal := isClosed_cantorSet.polishSpace
  exact ((isClosed_closure.inter isClosed_closure).isGδ.inter
    (d.isGδ_genericDomain hF)).polishSpace

/-- Every interface point lies on some completed row. -/
theorem genericInterface_subset_rows (f : ↥(d.thin \ F) → Bool) (hf : Continuous f) :
    d.genericInterface f ⊆ ⋃ n, d.row n := by
  intro p hp
  have hnot : p ∉ d.strip := by
    intro hps
    exact disjoint_left.mp (d.colorClosure_inter_avoids f hf) hp.1
      (d.genericPoints_subset ⟨hps, hp.2⟩)
  obtain ⟨n, hn, _⟩ := mem_iUnion.mp (not_not.mp hnot)
  exact mem_iUnion.mpr ⟨n, hn⟩

/-- No generic upper-domain point lies on the boundary row. -/
theorem genericDomain_not_mem_boundary {p : Ambient} (hp : p ∈ d.genericDomain F) :
    p ∉ d.row 0 := by
  intro hrow
  exact (not_lt_of_ge hrow.2) hp.1

/-- The inclusion of all generic vertical fibers in the ambient product. -/
def genericEmbedding (F : Set Ambient) : d.genericCoordinates F × ℝ → Ambient :=
  fun p ↦ (p.1.val, p.2)

/-- The generic-product inclusion is a topological embedding. -/
theorem isEmbedding_genericEmbedding (F : Set Ambient) : IsEmbedding (d.genericEmbedding F) :=
  IsEmbedding.subtypeVal.prodMap IsEmbedding.id

/-- Each closed color side is approached by its exclusive color in the generic product. -/
theorem generic_colorClosure_regular (f : ↥(d.thin \ F) → Bool) (hf : Continuous f)
    (b : Bool) :
    d.genericEmbedding F ⁻¹' d.colorClosure f b ⊆
      closure (d.genericEmbedding F ⁻¹' (d.colorClosure f b \ d.colorClosure f (!b))) := by
  have him : d.genericEmbedding F ''
      (d.genericEmbedding F ⁻¹' d.genericColorClass f b) = d.genericColorClass f b := by
    apply Subset.antisymm (image_preimage_subset _ _)
    intro p hp
    have hpg := d.genericColorClass_subset f b hp
    exact ⟨(⟨p.1, hpg.2.2⟩, p.2), hp, rfl⟩
  have he := (d.isEmbedding_genericEmbedding F).closure_eq_preimage_closure_image
    (d.genericEmbedding F ⁻¹' d.genericColorClass f b)
  rw [him] at he
  change d.genericEmbedding F ⁻¹' closure (d.genericColorClass f b) ⊆ _
  rw [← he]
  exact closure_mono (preimage_mono (d.genericColorClass_subset_difference f hf b))

/-- Distinct colors on a generic vertical fiber force a nonempty generic interface. -/
theorem genericInterface_nonempty_of_colors (hF : F.Countable)
    (f : ↥(d.thin \ F) → Bool) {p q : ↥(d.thin \ F)}
    (hp : p.val ∈ d.genericPoints F) (hq : q.val ∈ d.genericPoints F)
    (hcoord : p.val.1 = q.val.1) (hpf : f p = false) (hqf : f q = true) :
    (d.genericInterface f).Nonempty := by
  let line : ℝ → Ambient := fun t ↦ (p.val.1, t)
  have hline : Continuous line := continuous_const.prodMk continuous_id
  have hcover : Ioi (d.upper 0 p.val.1) ⊆
      line ⁻¹' d.colorClosure f false ∪ line ⁻¹' d.colorClosure f true := by
    intro t ht
    exact d.upperDomain_subset_colorClosure_union hF f ht
  have hpA : p.val.2 ∈ line ⁻¹' d.colorClosure f false :=
    subset_closure ⟨p, ⟨hp, hpf⟩, rfl⟩
  have hqB : q.val.2 ∈ line ⁻¹' d.colorClosure f true := by
    have hq' : q.val ∈ d.colorClosure f true := subset_closure ⟨q, ⟨hq, hqf⟩, rfl⟩
    simpa only [mem_preimage, line, hcoord] using hq'
  obtain ⟨t, ht, htA, htB⟩ := isPreconnected_closed_iff.mp isPreconnected_Ioi
    (line ⁻¹' d.colorClosure f false) (line ⁻¹' d.colorClosure f true)
    (isClosed_closure.preimage hline) (isClosed_closure.preimage hline) hcover
    ⟨p.val.2, hp.2.1, hpA⟩ ⟨q.val.2, by rw [hcoord]; exact hq.2.1, hqB⟩
  exact ⟨line t, ⟨htA, htB⟩, ht, hp.2.2⟩

/-- Unequal colors on one generic fiber produce a nonempty generic interface. -/
theorem genericInterface_nonempty_of_ne (hF : F.Countable)
    (f : ↥(d.thin \ F) → Bool) {p q : ↥(d.thin \ F)}
    (hp : p.val ∈ d.genericPoints F) (hq : q.val ∈ d.genericPoints F)
    (hcoord : p.val.1 = q.val.1) (hne : f p ≠ f q) :
    (d.genericInterface f).Nonempty := by
  cases hpf : f p <;> cases hqf : f q
  · exact False.elim (hne (hpf.trans hqf.symm))
  · exact d.genericInterface_nonempty_of_colors hF f hp hq hcoord hpf hqf
  · exact d.genericInterface_nonempty_of_colors hF f hq hp hcoord.symm hqf hpf
  · exact False.elim (hne (hpf.trans hqf.symm))

/-- Baire category localizes a nonempty generic interface to one internal row
inside an open ambient rectangle. -/
theorem exists_interface_rectangle (hF : F.Countable)
    (f : ↥(d.thin \ F) → Bool) (hf : Continuous f)
    (hH : (d.genericInterface f).Nonempty) :
    ∃ n ≠ 0, ∃ p ∈ d.genericInterface f, ∃ (U : Set Horizontal) (α β : ℝ),
      IsOpen U ∧ p.1 ∈ U ∧ p.2 ∈ Ioo α β ∧ U ×ˢ Ioo α β ⊆ d.upperDomain ∧
      ∀ q ∈ U ×ˢ Ioo α β, q.1 ∈ d.genericCoordinates F →
        q ∈ d.colorClosure f false ∩ d.colorClosure f true → q ∈ d.row n := by
  have : PolishSpace (d.genericInterface f) := d.polishSpace_genericInterface hF f
  obtain ⟨n, O, hO, ⟨p, hpH, hpO⟩, hlocal⟩ := exists_open_localization hH
    d.row (fun n ↦ (d.compact_band n).isClosed) (d.genericInterface_subset_rows f hf)
  have hpn : p ∈ d.row n := hlocal ⟨hpH, hpO⟩
  have hn : n ≠ 0 := by
    intro he
    exact d.genericDomain_not_mem_boundary hpH.2 (he ▸ hpn)
  obtain ⟨U, V, hU, hV, hpU, hpV, hUV⟩ :=
    isOpen_prod_iff.mp (hO.inter d.isOpen_upperDomain) p.1 p.2 ⟨hpO, hpH.2.1⟩
  obtain ⟨α, β, hpI, hIV⟩ := mem_nhds_iff_exists_Ioo_subset.mp (hV.mem_nhds hpV)
  have hrect : U ×ˢ Ioo α β ⊆ O ∩ d.upperDomain :=
    fun q hq ↦ hUV ⟨hq.1, hIV hq.2⟩
  refine ⟨n, hn, p, hpH, U, α, β, hU, hpU, hpI,
    fun q hq ↦ (hrect hq).2, ?_⟩
  intro q hq hqG hqAB
  exact hlocal ⟨⟨hqAB, (hrect hq).2, hqG⟩, (hrect hq).1⟩

end TopologyByExample.Conj5ThinSeed.StripData
end

end

end _Consolidated_003
