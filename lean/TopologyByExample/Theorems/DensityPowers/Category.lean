/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CompletelyBaire
public import TopologyByExample.Theorems.CompactHausdorffProperties
public import Mathlib.MeasureTheory.Measure.Regular
import Mathlib.Topology.Baire.Lemmas

/-!
# A category obstruction to Sierpiński images

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Function Metric MeasureTheory
open scoped ENNReal

namespace TopologyByExample.DensityPowers

variable {X A : Type*} [TopologicalSpace X] [TopologicalSpace A] [MeasurableSpace A]
  [T1Space A] (μ : Measure A) [μ.OuterRegular] [NullSingletonClass μ] {f : X → A}

/-- In a separable Baire space some fibre has interior whenever
the image meets every null set countably. -/
theorem somewhere_constant [Nonempty X] [SeparableSpace X] [BaireSpace X] (hf : Continuous f)
    (h : ∀ N : Set A, μ N = 0 → (range f ∩ N).Countable) :
    ∃ a, (interior (f ⁻¹' {a})).Nonempty := by
  obtain ⟨D, hc, hd⟩ := exists_countable_dense X
  have hz := (hc.image f).measure_zero μ
  choose U hs ho hm using fun n : ℕ ↦ (f '' D).exists_isOpen_lt_of_lt (μ := μ) (n : ℝ≥0∞)⁻¹
    (by rw [hz]; exact ENNReal.inv_pos.mpr (ENNReal.natCast_ne_top _))
  have hn : μ (⋂ n, U n) = 0 := by
    by_contra ne
    obtain ⟨n, hl⟩ := ENNReal.exists_inv_nat_lt ne
    exact hl.not_ge ((measure_mono (iInter_subset U n)).trans (hm n).le)
  have hd' (n : ℕ) : Dense (f ⁻¹' U n) := hd.mono (image_subset_iff.mp (hs n))
  have ho' (n : ℕ) : IsOpen (f ⁻¹' U n) := (ho n).preimage hf
  have ha := not_isMeagre_of_isGδ_of_dense (IsGδ.iInter_of_isOpen ho')
    (dense_iInter_of_isOpen ho' hd')
  by_contra hnone
  have hq (a : A) : IsNowhereDense (f ⁻¹' {a}) :=
    (isClosed_singleton.preimage hf).isNowhereDense_iff.mpr
      (Set.not_nonempty_iff_eq_empty.mp fun hh ↦ hnone ⟨a, hh⟩)
  exact ha ((isMeagre_biUnion (h _ hn) fun a _ ↦ (hq a).isMeagre).mono fun x hx ↦
    mem_iUnion₂.mpr ⟨f x, ⟨mem_range_self x, mem_iInter.mpr fun n ↦ mem_iInter.mp hx n⟩, rfl⟩)

/-- In a hereditarily separable, hereditarily Lindelöf, completely
Baire space every such image is countable. -/
theorem countable_range [HereditarilyLindelofSpace X] [hS : HereditarilySeparableSpace X]
    (hB : CompletelyBaire X) (hf : Continuous f)
    (h : ∀ N : Set A, μ N = 0 → (range f ∩ N).Countable) : (range f).Countable := by
  let W := {U : Set X | IsOpen U ∧ (f '' U).Countable}
  let O := ⋃₀ W
  have ho : IsOpen O := isOpen_sUnion fun _ h ↦ h.1
  have hcO : (f '' O).Countable := by
    obtain ⟨V, hs, hc, hu⟩ := (HereditarilyLindelofSpace.isLindelof O).elim_countable_subcover_image
      (c := id) (b := W) (fun _ h ↦ h.1) (by simp [O, sUnion_eq_biUnion])
    refine (hc.biUnion fun U h ↦ (hs h).2).mono ?_
    rintro _ ⟨x, hx, rfl⟩
    obtain ⟨U, hU, hxu⟩ := mem_iUnion₂.mp (hu hx)
    exact mem_iUnion₂.mpr ⟨U, hU, mem_image_of_mem _ hxu⟩
  suffices O = univ by simpa [this] using hcO
  by_contra hne
  let K := Oᶜ
  obtain ⟨x, hx⟩ := Set.ne_univ_iff_exists_notMem O |>.mp hne
  have : Nonempty K := ⟨x, hx⟩
  have := hS.out K
  have := hB K ho.isClosed_compl
  let g := f ∘ (Subtype.val : K → X)
  have hh (N : Set A) (hn : μ N = 0) : (range g ∩ N).Countable :=
    (h N hn).mono (inter_subset_inter_left _ (range_comp_subset_range _ _))
  obtain ⟨a, y, hy⟩ := somewhere_constant μ (hf.comp continuous_subtypeVal) hh
  obtain ⟨U, hu, he⟩ := isOpen_induced_iff.mp (isOpen_interior (s := g ⁻¹' {a}))
  have hv : (f '' U).Countable := by
    apply (hcO.insert a).mono
    rintro _ ⟨x, hx, rfl⟩
    by_cases hm : x ∈ O
    · exact .inr (mem_image_of_mem _ hm)
    exact .inl (interior_subset (show (⟨x, hm⟩ : K) ∈ interior (g ⁻¹' {a}) by rw [← he]; exact hx))
  change y ∈ interior (g ⁻¹' {a}) at hy
  rw [← he] at hy
  exact y.property (mem_sUnion.mpr ⟨U, ⟨hu, hv⟩, hy⟩)

end TopologyByExample.DensityPowers
