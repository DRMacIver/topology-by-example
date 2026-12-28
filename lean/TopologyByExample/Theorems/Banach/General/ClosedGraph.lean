/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Banach.Frechet.Interleaving
public import TopologyByExample.Theorems.SparseTwin053
public import Mathlib.Topology.Metrizable.Uniformity
public import Mathlib.Topology.MetricSpace.HausdorffDistance

/-!
# Making an embedding closed by adjoining real coordinates

Write the image of a completely metrizable space as an intersection of
open sets. The reciprocals of continuous functions vanishing exactly
outside those sets turn the image into a closed graph.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology Function Filter TopologicalSpace

namespace TopologyByExample.Banach

open Frechet

universe u v w z

private theorem exists_ne_zero_iff_open {Y : Type*} [MetricSpace Y] {U : Set Y} (h : IsOpen U) :
    ∃ d : Y → ℝ, Continuous d ∧ ∀ y, d y ≠ 0 ↔ y ∈ U := by
  rcases Uᶜ.eq_empty_or_nonempty with hu | hu
  · exact ⟨fun _ ↦ 1, continuous_const, fun _ ↦ by simp [compl_empty_iff.mp hu]⟩
  exact ⟨fun y ↦ Metric.infDist y Uᶜ, Metric.continuous_infDist_pt _, fun y ↦ by
    rw [Ne, ← h.isClosed_compl.mem_iff_infDist_zero hu, notMem_compl_iff]⟩

/-- Every embedding from a completely metrizable space into a metrizable
space lifts to a closed embedding with countably many extra coordinates. -/
theorem exists_closed_graph {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]
    [IsCompletelyMetrizableSpace X] [MetrizableSpace Y]
    {e : X → Y} (he : IsEmbedding e) :
    ∃ g : X → Lines, IsClosedEmbedding (fun x ↦ (e x, g x)) := by
  let := metrizableSpaceMetric Y
  obtain ⟨U, ho, hu⟩ := isGδ_iff_eq_iInter_nat.mp (isGδ_range_of_isEmbedding he)
  choose d hd hm using fun n ↦ exists_ne_zero_iff_open (ho n)
  have hn (n x) : d n (e x) ≠ 0 := (hm n _).mpr (mem_iInter.mp
    (hu ▸ (mem_range_self x : e x ∈ range e) : e x ∈ ⋂ i, U i) n)
  let g (x : X) (n : ℕ) := (d n (e x))⁻¹
  have hg : Continuous g := continuous_pi fun n ↦ ((hd n).comp he.continuous).inv₀ (hn n)
  refine ⟨g, IsEmbedding.of_comp (he.continuous.prodMk hg) continuous_fst he, ?_⟩
  have hr : range (fun x ↦ (e x, g x)) =
      ⋂ n, {p : Y × Lines | d n p.1 * p.2 n = 1} := by
    ext ⟨y, a⟩
    simp only [mem_iInter, mem_ofPred_eq]
    constructor
    · rintro ⟨x, h⟩
      obtain ⟨rfl, rfl⟩ := Prod.mk.inj h
      exact fun n ↦ mul_inv_cancel₀ (hn n x)
    intro h
    have hy : y ∈ range e := by
      rw [hu]
      exact mem_iInter.mpr fun n ↦ (hm _ _).mp (left_ne_zero_of_mul_eq_one (h n))
    obtain ⟨x, rfl⟩ := hy
    exact ⟨x, Prod.ext rfl (funext fun n ↦ inv_eq_of_mul_eq_one_right (h n))⟩
  rw [hr]
  exact isClosed_iInter fun n ↦ isClosed_eq
    (((hd n).comp continuous_fst).mul ((continuous_apply n).comp continuous_snd)) continuous_const

end TopologyByExample.Banach
