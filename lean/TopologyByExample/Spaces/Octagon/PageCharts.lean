/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.Octagon.CoreFan

/-!
# Three-dimensional charts on the page interior

Every prism over a core point has zero height and zero distance along
the spoke. An angular arc lifted injectively under the power map and a
strict bound on the sum of the two distances give a neighbourhood of
each such preimage. Compactness therefore makes the fan a neighbourhood
of the core point itself.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology
open scoped unitInterval ContinuousMap

namespace TopologyByExample.CWOctagon

open Bridge

theorem nhds_of_pieces {L T X : Type} [TopologicalSpace L] [DiscreteTopology L] [Finite L]
    [TopologicalSpace T] [CompactSpace T] [TopologicalSpace X] [T2Space X]
    (p : L → T → X) (hc : ∀ i, Continuous (p i)) (hp : ∀ x, ∃ i t, p i t = x)
    {x : X} {U : Set X} (h : ∀ i t, p i t = x → ∀ᶠ z in 𝓝 t, p i z ∈ U) : U ∈ 𝓝 x := by
  have hq : Surjective (uncurry p) := fun y ↦ by
    obtain ⟨i, t, he⟩ := hp y
    exact ⟨(i, t), he⟩
  apply nhds_of_fibres (continuous_prod_of_discrete_left.mpr hc) hq
  rintro ⟨i, t⟩ he
  have hj : ∀ᶠ l in 𝓝 i, l = i := by rw [nhds_discrete]; exact eventually_pure.mpr rfl
  have h₁ := (continuous_fst.tendsto (i, t)).eventually hj
  have h₂ := (continuous_snd.tendsto (i, t)).eventually (h i t he)
  filter_upwards [h₁, h₂] with a ha hb
  change p a.1 a.2 ∈ U
  rw [ha]
  exact hb

namespace Page

variable (b : Bool) (i : Fin 3) (K : Set Turn)

theorem prism_nhds (k : Fin 3) (h u : I) (x : Turn)
    (hz : h = 0) (hd : distance k u = 0)
    (ha : along b i k u x ∈ wind (mult b i) '' interior K) :
    ∀ᶠ a in 𝓝 (h, u, x), prism b i k a.1 a.2.1 a.2.2 ∈ Fan.region (sector b i K) := by
  have hc : Continuous fun a : I × I × Turn ↦ (distance k a.2.1).val := by
    by_cases hk : k = 1
    · simp only [distance, hk, ↓reduceIte]
      exact continuous_const
    simp only [distance, ite_eq_right hk]
    exact continuous_snd.fst.subtypeVal
  have ho : IsOpen {a : I × I × Turn | a.1.val + (distance k a.2.1).val < 3 / 4} :=
    isOpen_lt (continuous_fst.subtypeVal.add hc) continuous_const
  have hs : (h, u, x) ∈ {a : I × I × Turn | a.1.val + (distance k a.2.1).val < 3 / 4} := by
    change h.val + (distance k u).val < 3 / 4
    rw [hz, hd]
    norm_num
  have hw := (wind_cover (mult_pos b i)).isOpenMap (interior K) isOpen_interior
  have hl := hw.preimage (along_cont b i k)
  filter_upwards [ho.mem_nhds hs, hl.mem_nhds (show (h, u, x) ∈ _ from ha)] with a h₁ h₂
  exact sector_cover b i K k _ _ _ h₁ (image_mono interior_subset h₂)

theorem sector_nhds (y : Turn) (hy : y ∈ wind (mult b i) '' interior K) :
    Fan.region (sector b i K) ∈ 𝓝 (axis b i y) := by
  let p (l : Fin 3 × Fin 3) (a : I × I × Turn) := prism b l.1 l.2 a.1 a.2.1 a.2.2
  apply nhds_of_pieces p (fun l ↦ prism_cont _ _ _)
  · intro z
    obtain ⟨j, k, h, u, x, e⟩ := prism_onto b z
    exact ⟨(j, k), (h, u, x), e⟩
  rintro ⟨j, k⟩ ⟨h, u, x⟩ he
  obtain ⟨hz, hd, rfl, ha⟩ := prism_axis b j k h u x he
  exact prism_nhds b j K k h u x hz hd (ha.symm ▸ hy)

theorem axis_chart (y : Turn) : Chart 3 (axis b i y) := by
  obtain ⟨K, x, hc, hx, rfl, hi⟩ := arc b i y
  have : CompactSpace K := isCompact_iff_compactSpace.mp hc
  let l : Root b i × Fin 3 := (⟨0, mult_pos b i⟩, 0)
  have hx' := Chart.subspace x (mem_interior_iff_mem_nhds.mp hx) (Chart.turn _)
  have h := sector_nhds b i K _ (mem_image_of_mem _ hx)
  rw [← sector_zero b i K l 0 x] at h ⊢
  exact (sector_fan b i K hi).chart l 0 0 x zero_lt_one hx' h

theorem chart (x : Page b) (hx : 0 < height x) : Chart 3 x :=
  chart_of_axes b (axis_chart b) x hx

end Page

end TopologyByExample.CWOctagon
