/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaProductsCompactTight
public import TopologyByExample.Theorems.AlphaProductsCompactLimits
public import TopologyByExample.Theorems.AlphaProductsCompactFans
import all TopologyByExample.Theorems.AlphaProductsCompactLimits

/-!
# Countable products and strong fan tightness

Countable tightness passes from all finite subproducts to a countable
product. The filter condition passes directly, by taking limits of a
single ultrafilter coordinate by coordinate. Together these facts give
countable strong fan tightness of the product.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology

namespace TopologyByExample.Alpha.CompactProducts

variable {I : Type} {Y : I → Type*} [∀ i, TopologicalSpace (Y i)]

/-- A countable product is countably tight if each finite subproduct is. -/
theorem tight_of_finite [Countable I]
    (h : ∀ J : Set I, J.Finite → CountablyTightSpace (∀ i : J, Y i)) :
    CountablyTightSpace (∀ i, Y i) := by
  constructor
  intro A x hx
  have he (J : Finset I) : ∃ B ⊆ A, B.Countable ∧ project (J : Set I) x ∈
      closure (project (J : Set I) '' B) := by
    have := h _ J.finite_toSet
    exact lift_countable (mem_closure_image (continuous_project _).continuousAt hx)
  choose B hs hc hb using he
  refine ⟨⋃ J, B J, iUnion_subset hs, countable_iUnion hc,
    mem_closure_iff.mpr fun U hu hxu ↦ ?_⟩
  obtain ⟨J, V, hv, hsub⟩ := isOpen_pi_iff.mp hu x hxu
  have hV : ∀ᶠ z in 𝓝 (project (J : Set I) x), ∀ i, z i ∈ V i.val := by
    refine eventually_all.mpr fun i ↦ ?_
    exact (continuous_apply i).continuousAt.preimage_mem_nhds
      ((hv i i.property).1.mem_nhds (hv i i.property).2)
  obtain ⟨_, hm, a, ha, rfl⟩ := mem_closure_iff_nhds.mp (hb J) _ hV
  exact ⟨a, hsub fun i hi ↦ hm ⟨i, hi⟩, mem_iUnion.mpr ⟨J, ha⟩⟩

/-- A single ultrafilter provides the required cluster point in every
coordinate at the same time. -/
theorem filter_pi [Countable I] (h : ∀ i, FilterClusters (Y i)) :
    FilterClusters (∀ i, Y i) := by
  classical
  intro U hu x hx
  obtain ⟨J, W, hw, hs⟩ := isOpen_pi_iff.mp hu x hx
  let T (i : I) := if i ∈ J then W i else univ
  have ht (i) : IsOpen (T i) ∧ x i ∈ T i := by
    by_cases hi : i ∈ J
    · simpa only [T, ite_eq_left hi] using hw i hi
    simp [T, hi]
  choose V hd hv he using fun i ↦ h i _ (ht i).1 _ (ht i).2
  obtain ⟨e, hi⟩ := Countable.exists_injective_nat I
  let B (n : ℕ) := (e ⁻¹' Iic n).pi fun i ↦ V i n
  have hb : Antitone B := fun _ _ hn _ hm i hi ↦
    hd i hn (hm i ((show e i ≤ _ from hi).trans hn))
  refine ⟨B, hb, fun n ↦ set_pi_mem_nhds ((finite_Iic n).preimage hi.injOn)
    fun i _ ↦ hv i n, ?_⟩
  rintro f hf ⟨D, hm, hc⟩ hB
  let g := Ultrafilter.of f
  have hg : (g : Filter (∀ i, Y i)) ≤ f := Ultrafilter.of_le f
  have lim (i) : ∃ z ∈ T i, Tendsto (fun a ↦ a i) (g : Filter (∀ i, Y i)) (𝓝 z) := by
    let p (a : ∀ i, Y i) := a i
    have hV (n) : V i n ∈ (g.map p : Filter (Y i)) :=
      mem_map.mpr (mem_of_superset (hg (hB (max (e i) n))) fun a ha ↦
        hd i (le_max_right _ _) (ha i (le_max_left (e i) n)))
    obtain ⟨z, hz, hz'⟩ := he i (g.map p) inferInstance
      ⟨_, image_mem_map (hg hm), hc.image p⟩ hV
    exact ⟨z, hz, Ultrafilter.clusterPt_iff.mp hz'⟩
  choose z hz hlim using lim
  have hlim' : Tendsto id (g : Filter (∀ i, Y i)) (𝓝 z) := tendsto_pi_nhds.mpr hlim
  refine ⟨z, hs fun i hi ↦ ?_, (mapClusterPt_id_iff.mp hlim'.mapClusterPt).mono hg⟩
  have hm : i ∈ J := hi
  simpa only [T, ite_eq_left hm] using hz i

variable [∀ i, CountablyTightSpace (Y i)]

/-- A finite family of countably tight factors satisfying the filter condition
has countably tight product. -/
theorem tight_finite [Finite I] (h : ∀ i, FilterClusters (Y i)) :
    CountablyTightSpace (∀ i, Y i) := by
  refine finite_products (fun Z [_] ↦ CountablyTightSpace Z) ?_
    (fun e ↦ (Homeomorph.countablyTightSpace_iff e).mp) (Y := Y) ?_
  · intro Z _ _
    exact ⟨fun A _ hx ↦ ⟨A, Subset.rfl, to_countable _, hx⟩⟩
  intro i Z _ hZ
  exact tight (h i)

/-- A countable family satisfying the filter condition even has
countable strong fan tightness in the product. -/
theorem fan_pi [Countable I] (h : ∀ i, FilterClusters (Y i)) :
    FanTightness .one (∀ i, Y i) := by
  have : CountablyTightSpace (∀ i, Y i) := by
    refine tight_of_finite fun J hJ ↦ ?_
    have : Finite J := hJ.to_subtype
    exact tight_finite (Y := fun i : J ↦ Y i) fun i ↦ h i
  exact strong_fan (filter_pi h).clusters

variable {X : Type*} [TopologicalSpace X] [CountablyTightSpace X]

/-- The core-compact case for countable powers. -/
theorem fan_power_core [CoreCompactSpace X] : FanTightness .one (ℕ → X) :=
  fan_pi fun _ ↦ filter_core

/-- The ω-bounded case for countable powers. -/
theorem fan_power_bounded [RegularSpace X] (h : ∀ D : Set X, D.Countable → IsCompact (closure D)) :
    FanTightness .one (ℕ → X) :=
  fan_pi fun _ ↦ filter_bounded h

/-- The preregular case of pointwise countable type for countable powers. -/
theorem fan_power_type [R1Space X] (h : PointwiseCountableType X) :
    FanTightness .one (ℕ → X) :=
  fan_pi fun _ ↦ filter_type h

end TopologyByExample.Alpha.CompactProducts
