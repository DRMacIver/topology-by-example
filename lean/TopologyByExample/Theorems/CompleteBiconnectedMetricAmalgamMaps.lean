/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CompleteBiconnectedMetricAmalgam
public import Mathlib.Topology.Connected.TotallyDisconnected

/-!
# Maps and fibers of metric amalgams

Compatible nonexpanding maps on the pieces descend to a nonexpanding map on
the amalgam. Totally disconnected pieces give totally disconnected fibers
when the core fibers are singletons.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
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
