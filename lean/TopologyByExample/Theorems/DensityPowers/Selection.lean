/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.DensityPowers.Supported
public import TopologyByExample.Theorems.BooleanSierpinski.Selection

/-!
# Hurewicz selection with thick neighbourhoods

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Function Metric MeasureTheory
open scoped ENNReal

namespace TopologyByExample.DensityPowers

open BooleanTrace BooleanSierpinski

variable {X : Type} [TopologicalSpace X] {e : X → ℝ} {S : Set ℝ}

/-- All points in the open set are retained in its measure refinement. -/
def lift (ho : IsOpen S) (he : ∀ x, e x ∈ S) (x : X) : Space S :=
  ⟨⟨e x, he x, mem_of_superset (converges _ (ho.mem_nhds (he x))) (subset_hull _)⟩⟩

/-- Open sets in each power lift to open families in the corresponding
power of the measure refinement. -/
theorem lift_open (hs : Supported e) (ho : IsOpen S) (he : ∀ x, e x ∈ S)
    {n : ℕ} {U : Set (Fin n → X)} (hu : IsOpen U) :
    ∃ V : Set (Fin n → Space S), IsOpen V ∧
      (fun t ↦ lift ho he ∘ t) ⁻¹' V = U := by
  let p := fun t : Fin n → X ↦ lift ho he ∘ t
  refine ⟨interior (p '' Uᶜ)ᶜ, isOpen_interior, Subset.antisymm ?_ ?_⟩
  · intro t ht
    exact not_not.mp fun hn ↦ interior_subset ht (mem_image_of_mem p hn)
  intro t ht
  obtain ⟨W, hw, ha, hr⟩ := hs.power hu ht
  let R := univ.pi fun i ↦ (model S).trace (W i)
  have hop : IsOpen R := isOpen_set_pi (toFinite _) fun i _ ↦
    (model S).isOpen_trace (hw i).measurableSet
  have hsub : R ⊆ (p '' Uᶜ)ᶜ := by
    rintro _ hz ⟨z, hn, rfl⟩
    exact hn (hr z fun i ↦ BooleanSierpinski.mem_closure (hz i trivial))
  exact interior_maximal hsub hop (show p t ∈ R from fun i _ ↦ ha i)

/-- A bounded real coordinate with thick neighbourhoods and null tuple
avoidance gives hereditary Hurewicz selection in every finite power. -/
theorem bounded_selection (hs : Supported e) (hi : Injective e) (ho : IsOpen S)
    (he : ∀ x, e x ∈ S) (hf : volume S ≠ ∞) (ht : NullTuples (range e)) (n : ℕ) :
    EventuallyFinite (Fin n → X) := by
  refine eventuallyFinite_power (X := X) ?_ n
  intro m I U hu
  choose V hv heq using fun k i ↦ lift_open hs ho he (hu k i)
  obtain ⟨F, ha⟩ := ae_selection hf m V hv
  obtain ⟨C, hc, hh⟩ := ht.away hi (fun x ↦ mem_range_self x) ha
  refine ⟨F, C, hc, fun t h hm ht ↦ ?_⟩
  simp only [← heq, mem_preimage] at ht ⊢
  exact hh t h hm (lift ho he ∘ t) rfl ht

/-- The selection argument is local to a countable exhaustion.
The maps can have overlapping images. -/
theorem selection_cover (Y : ℕ → Type) [∀ m, TopologicalSpace (Y m)]
    (g : ∀ m, Y m → X) (hg : ∀ m, Continuous (g m)) (hc : ∀ x, ∃ m, x ∈ range (g m))
    (h : ∀ m, EventuallyFinite (Y m)) : EventuallyFinite X := by
  classical
  intro I U ho
  choose F hf using fun m ↦ h m (fun k i ↦ g m ⁻¹' U k i)
    (fun k i ↦ (ho k i).preimage (hg m))
  refine ⟨fun k ↦ (Finset.range k).biUnion fun m ↦ F m k, fun x hx ↦ ?_⟩
  obtain ⟨m, y, rfl⟩ := hc x
  filter_upwards [hf m y hx, eventually_gt_atTop m] with k ⟨i, hi, hm⟩ hk
  exact ⟨i, Finset.mem_biUnion.mpr ⟨m, Finset.mem_range.mpr hk, hi⟩, hm⟩

/-- Exhaust the real coordinate by bounded intervals. -/
theorem selection (hs : Supported e) (hi : Injective e) (ht : NullTuples (range e))
    (n : ℕ) : EventuallyFinite (Fin n → X) := by
  let T (m : ℕ) := e ⁻¹' Ioo (-(m : ℝ)) (m : ℝ)
  let q (m : ℕ) := (Subtype.val : T m → X)
  let g (m : ℕ) (t : Fin n → T m) := q m ∘ t
  intro I
  refine selection_cover (fun m ↦ Fin n → T m) g
    (fun m ↦ continuous_pi fun i ↦ continuous_subtypeVal.comp (continuous_apply i)) ?_ ?_ (I := I)
  · intro t
    obtain ⟨r, hr⟩ := (finite_range fun i ↦ |e (t i)|).bddAbove
    obtain ⟨m, hm⟩ := exists_nat_gt r
    exact ⟨m, fun i ↦ ⟨t i, abs_lt.mp ((hr (mem_range_self i)).trans_lt hm)⟩, rfl⟩
  intro m
  have hu : Supported (e ∘ q m) := by
    intro U ho x hx
    obtain ⟨V, hv, rfl⟩ := isOpen_induced_iff.mp ho
    obtain ⟨W, hw, hh, hr⟩ := hs V hv _ hx
    exact ⟨W, hw, hh, preimage_mono hr⟩
  have ha : NullTuples (range (e ∘ q m)) := by
    intro k N hn
    obtain ⟨C, hc, he⟩ := ht k N hn
    exact ⟨C, hc, fun t h hm ↦ he t h fun i ↦
      ⟨range_comp_subset_range _ _ (hm i).1, (hm i).2⟩⟩
  intro J
  exact bounded_selection hu (hi.comp Subtype.val_injective) isOpen_Ioo
    (fun x ↦ show e (q m x) ∈ Ioo (-(m : ℝ)) (m : ℝ) from x.property)
    (by rw [Real.volume_Ioo]; exact ENNReal.ofReal_ne_top) ha n (I := J)

/-- Eventual finite selection holds in every finite power, and every subspace
of every finite power is Hurewicz. -/
theorem selection_subspace (hs : Supported e) (hi : Injective e) (ht : NullTuples (range e))
    (n : ℕ) : EventuallyFinite (Fin n → X) ∧
      ∀ T : Set (Fin n → X), SelectionPrinciples.Hurewicz T := by
  have h : EventuallyFinite (Fin n → X) := selection hs hi ht n
  exact ⟨h, EventuallyFinite.subspace h⟩

end TopologyByExample.DensityPowers
