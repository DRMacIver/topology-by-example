/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.MeasureInterval.Measurable
public import TopologyByExample.Theorems.CompletelyBaire

/-!
# Hereditary Baireness and strongly Choquet subspaces

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Function Metric MeasureTheory
open scoped ENNReal

namespace TopologyByExample.MeasureInterval

/-- If every meagre set is closed, every subspace is Baire. -/
theorem hereditary_of_closed_meagre {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]
    (h : ∀ A : Set X, IsMeagre A → IsClosed A) {e : Y → X} (he : IsEmbedding e) :
    BaireSpace Y := by
  refine baireSpace_iff_interior_iUnion_eq_empty.mpr fun U _ hn ↦ ?_
  let M := ⋃ n, U n
  have hm : IsMeagre M := isMeagre_iUnion fun n ↦ (hn n).isMeagre
  refine not_nonempty_iff_eq_empty.mp ?_
  rintro ⟨x, hx⟩
  have hc := (h _ (he.isInducing.isMeagre_image
    (hm.mono (sdiff_subset (t := {x}))))).preimage he.continuous
  rw [preimage_image_eq _ he.injective] at hc
  obtain ⟨n, hxn⟩ := mem_iUnion.mp (interior_subset hx)
  have hs : interior M ∩ (M \ {x})ᶜ ⊆ closure (U n) := by
    rintro y ⟨hy, h⟩
    have heq : y = x := not_not.mp fun hne ↦ h ⟨interior_subset hy, hne⟩
    exact heq ▸ subset_closure hxn
  have hh := interior_maximal hs (isOpen_interior.inter hc.isOpen_compl)
    (show x ∈ interior M ∩ (M \ {x})ᶜ from ⟨hx, fun h ↦ h.2 rfl⟩)
  rw [hn n] at hh
  exact hh

open BooleanSierpinski

variable {S : Set ℝ} {Y : Type} [TopologicalSpace Y] {e : Y → Space S}

/-- Every subspace is Baire, with no measurability assumption on the
underlying set or on the subspace. -/
theorem hereditary (hf : volume S ≠ ∞) (he : IsEmbedding e) : BaireSpace Y :=
  hereditary_of_closed_meagre (fun _ h ↦ isClosed_of_null ((meagre_iff hf).mp h)) he

/-- All subspaces are even completely Baire. -/
theorem completelyBaire (hf : volume S ≠ ∞) (he : IsEmbedding e) : CompletelyBaire Y :=
  fun _ _ ↦ hereditary hf (he.comp IsEmbedding.subtypeVal)

/-- Refining a possibly nonmeasurable set yields a subspace of
the refinement of its measurable hull. -/
def intoHull (x : Space S) : Space (hull S) :=
  ⟨⟨project x, subset_hull S (mem_base x),
    mem_of_superset (mem_hull x) (subset_hull (hull S))⟩⟩

/-- The same Borel neighbourhood tests work in the hull. -/
theorem inducing_intoHull (S : Set ℝ) : IsInducing (intoHull (S := S)) := by
  refine isInducing_iff_nhds.mpr fun x ↦ ?_
  ext U
  constructor
  · intro h
    obtain ⟨V, hv, hh, hs⟩ := (model S).isOpen_iff.mp isOpen_interior _
      (mem_interior_iff_mem_nhds.mpr h)
    change MeasurableSet V at hv
    have hh' : intoHull x ∈ (model (hull S)).trace V := hh
    refine mem_comap.mpr ⟨_, ((model (hull S)).isOpen_trace hv).mem_nhds hh', ?_⟩
    exact fun z hz ↦ interior_subset (hs hz)
  intro h
  obtain ⟨O, ho, hs⟩ := mem_comap.mp h
  obtain ⟨V, hv, hh, hr⟩ := (model (hull S)).isOpen_iff.mp isOpen_interior _
    (mem_interior_iff_mem_nhds.mpr ho)
  change MeasurableSet V at hv
  have hh' : x ∈ (model S).trace V := hh
  exact mem_of_superset (((model S).isOpen_trace hv).mem_nhds hh')
    (fun z hz ↦ hs (show intoHull z ∈ O from interior_subset (hr hz)))

/-- In every measure refinement of finite outer measure, a subspace
is strongly Choquet exactly when its real projection is Lebesgue measurable. -/
theorem strong_iff (hf : volume S ≠ ∞) (he : IsEmbedding e) :
    StronglyChoquetSpace Y ↔ NullMeasurableSet (range (project ∘ e)) volume := by
  refine ⟨fun h ↦ ?_, stronglyChoquet_of_measurable he⟩
  have hb := property_of_baire ((inducing_intoHull S).comp he.isInducing)
    (diagonal_gdelta (hull S))
  have hm := measurable_image ((measure_hull S).trans_ne hf)
    (measurable_hull S).nullMeasurableSet hb
  rw [← range_comp] at hm
  exact hm

end TopologyByExample.MeasureInterval
