/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.MeasureInterval.Cardinal
public import TopologyByExample.Theorems.MeasureInterval.Subspaces

/-!
# Normality forces zero inner measure

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Function Metric MeasureTheory
open scoped ENNReal

namespace TopologyByExample.MeasureInterval

open Cardinal hiding univ
open BooleanSierpinski

variable {S : Set ℝ} {Y : Type} [TopologicalSpace Y] {e : Y → Space S}

/-- A measurable positive part of the projection gives a closed
discrete subset of continuum size, inside the interior of the
ambient closure of the subspace. -/
theorem supported_discrete (hf : volume S ≠ ∞) (he : IsEmbedding e)
    {B : Set ℝ} (hb : B ⊆ range (project ∘ e)) (hm : MeasurableSet B) (hp : volume B ≠ 0) :
    ∃ D : Set Y, IsClosed D ∧ IsDiscrete D ∧ #D = 𝔠 ∧
      e '' D ⊆ interior (closure (range e)) := by
  let H := hull (project '' range e)
  have hh : MeasurableSet H := measurable_hull _
  have hs : B ⊆ H := hb.trans (by rw [range_comp]; exact subset_hull _)
  let A := B ∩ {x | H ∈ point x}
  have ha : A =ᵐ[volume] B := by
    rw [eventuallyEqSet_iff]
    filter_upwards [ae_mem hh] with x hx
    exact ⟨fun h ↦ h.1, fun h ↦ ⟨h, hx (hs h)⟩⟩
  obtain ⟨Z, hz, hZ, heq⟩ := (hm.nullMeasurableSet.congr ha.symm).exists_measurable_subset_ae_eq
  have hu : ¬ Z.Countable :=
    fun hc ↦ hp ((measure_congr (heq.trans ha)).symm.trans (hc.measure_zero _))
  obtain ⟨N, hn, _, hN, hc⟩ := large_null volume hZ hu
  let D := (project ∘ e) ⁻¹' N
  have heqD : (project ∘ e) '' D = N :=
    image_preimage_eq_of_subset ((hn.trans hz).trans (inter_subset_left.trans hb))
  obtain ⟨hd, hd'⟩ := closed_discrete_of_null he (D := D) (by rwa [heqD])
  refine ⟨D, hd, hd', ?_, ?_⟩
  · rw [← mk_image_eq (project_injective.comp he.injective), heqD, hc]
  rintro _ ⟨x, hx, rfl⟩
  exact interior_maximal (hull_subset_closure hf (range e)) ((model S).isOpen_trace hh)
    (hz (hn hx)).2

/-- No positive Borel set is contained in the projection of a normal subspace. -/
theorem inner_null (hf : volume S ≠ ∞) (he : IsEmbedding e) [NormalSpace Y]
    {B : Set ℝ} (hb : B ⊆ range (project ∘ e)) (hm : MeasurableSet B) : volume B = 0 := by
  by_contra hp
  obtain ⟨D, hc, hd, hk, hs⟩ := supported_discrete hf he hb hm hp
  have h := (jones he hc hd hs).trans (regular_bound hf)
  rw [hk] at h
  exact (Cardinal.cantor 𝔠).not_ge h

/-- A normal subspace with Lebesgue measurable image has null image. -/
theorem null_of_normal (hf : volume S ≠ ∞) (he : IsEmbedding e) [NormalSpace Y]
    (hm : NullMeasurableSet (range (project ∘ e)) volume) :
    volume (range (project ∘ e)) = 0 := by
  obtain ⟨B, hb, hB, heq⟩ := hm.exists_measurable_subset_ae_eq
  exact (measure_congr heq).symm.trans (inner_null hf he hb hB)

/-- Any subspace with null projection is discrete. -/
theorem discrete_of_null (he : IsEmbedding e) (h : volume (range (project ∘ e)) = 0) :
    DiscreteTopology Y :=
  isDiscrete_univ_iff.mp (closed_discrete_of_null he (D := univ) (by rwa [image_univ])).2

/-- Among strongly Choquet subspaces the only normal ones are discrete. -/
theorem normal_strong (hf : volume S ≠ ∞) (he : IsEmbedding e) :
    List.TFAE [NormalSpace Y ∧ StronglyChoquetSpace Y,
      volume (range (project ∘ e)) = 0, DiscreteTopology Y] := by
  tfae_have 1 → 2 := by
    rintro ⟨_, h⟩
    exact null_of_normal hf he ((strong_iff hf he).mp h)
  tfae_have 2 → 3 := discrete_of_null he
  tfae_have 3 → 1 := by
    intro h
    exact ⟨inferInstance, compact_strategy injective_id fun y U hu ↦ ⟨{y},
      (isOpen_discrete _).mem_nhds rfl, singleton_subset_iff.mpr (mem_of_mem_nhds hu),
      by simp⟩⟩
  tfae_finish

end TopologyByExample.MeasureInterval
