/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.BooleanSierpinski.Basic
public import TopologyByExample.Theorems.BooleanSierpinski.Approximation
public import TopologyByExample.Theorems.BooleanSierpinski.Boxes
public import TopologyByExample.Theorems.BooleanTrace.Boxes

/-!
# Approximating an open family in a finite power

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Function Metric MeasureTheory
open scoped ENNReal

namespace TopologyByExample.BooleanSierpinski

open BooleanTrace

variable {S : Set ℝ} {n : ℕ} {I : Type} {U : I → Set (Fin n → Space S)}

private def side (p : (model S).Labels U) (i : Fin n) : Set ℝ := hull S ∩ p.tests i

private theorem side_measurable (p : (model S).Labels U) (i : Fin n) :
    MeasurableSet (side p i) := (measurable_hull S).inter (p.good i)

private def box (p : (model S).Labels U) : Set (Fin n → ℝ) := univ.pi (side p)

private theorem box_measurable (p : (model S).Labels U) : MeasurableSet (box p) :=
  (measurableSet_pi (to_countable _)).mpr (.inl fun i _ ↦ side_measurable _ i)

private theorem box_subset (p : (model S).Labels U) :
    box p ⊆ univ.pi (fun _ ↦ hull S) := fun _ hx i hi ↦ (hx i hi).1

private theorem covered {W : Set (Fin n → ℝ)} (ho : ∀ i, IsOpen (U i))
    (ha : ∀ p : (model S).Labels U, volume (box p \ W) = 0)
    {t : Fin n → Space S} (ht : ∃ i, t ∈ U i) :
    ∃ ε : ℝ≥0∞, 0 < ε ∧
      ∀ᶠ r in (scale : Filter ℝ), ε ≤ fraction W (project ∘ t) r := by
  obtain ⟨p, hp⟩ := System.exists_label ho ht
  exact positive_box (U := side p) (ha p)
    (fun i ↦ inter_mem (mem_hull (t i)) (hp i trivial))

/-- A finite subfamily accounts for every covered tuple except on
a set of arbitrarily small measure in the ordinary product. -/
theorem finite_row (hf : volume S ≠ ∞) (U : I → Set (Fin n → Space S))
    (ho : ∀ i, IsOpen (U i)) {ε : ℝ≥0∞} (hε : 0 < ε) :
    ∃ (F : Finset I) (N : Set (Fin n → ℝ)), volume N < ε ∧
      ∀ᵐ x ∂volume, x ∉ N → ∀ t, project ∘ t = x → (∃ i, t ∈ U i) → ∃ i ∈ F, t ∈ U i := by
  classical
  let K := univ.pi (fun _ : Fin n ↦ hull S)
  have hk : volume K ≠ ∞ := by
    unfold K
    rw [volume_pi_pi]
    exact ENNReal.prod_ne_top fun _ _ ↦ (measure_hull S).trans_ne hf
  let B := fun p : (model S).Labels U ↦ box p
  obtain ⟨D, hd, ha⟩ := countable_join hk B box_measurable box_subset
  let W := ⋃ p ∈ D, B p
  have hw : MeasurableSet W := MeasurableSet.biUnion hd (fun p _ ↦ box_measurable p)
  have hfin : volume W ≠ ∞ :=
    ne_top_of_le_ne_top hk (measure_mono (iUnion₂_subset fun p _ ↦ box_subset p))
  obtain ⟨F, hF⟩ := finite_approximation hd B box_measurable hfin hε
  refine ⟨F.image System.Labels.index, _, hF, ?_⟩
  have he (p : F) := ae_box (side_measurable p.val)
  filter_upwards [ae_positive_mem hw, ae_all_iff.mpr he] with x hx hbox hn t ht hu
  subst x
  have hm : project ∘ t ∈ W := hx (covered ho ha hu)
  obtain ⟨p, hp, hmem⟩ := mem_iUnion₂.mp (show project ∘ t ∈ ⋃ p ∈ F, B p from
    Classical.byContradiction fun h ↦ hn ⟨hm, h⟩)
  refine ⟨p.index, Finset.mem_image_of_mem _ hp, p.subset fun i _ ↦ ?_⟩
  exact mem_of_superset (hbox ⟨p, hp⟩ hmem i) inter_subset_right

end TopologyByExample.BooleanSierpinski
