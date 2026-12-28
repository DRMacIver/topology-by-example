/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.UltrafilterIntervalConnected
public import TopologyByExample.Theorems.CompactTests

/-!
# Two continuous extensions from the natural numbers

The coincidence test of Clontz and Williams, *Separation axioms among US*,
Example 4.5, compares the two copies of each free ultrafilter. Here the
two extensions send a free ultrafilter to the corresponding point of an
endpoint fibre and to the ordinary point of the same coordinate.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.UltrafilterIntervals

open Space StoneCechRemainder CompactTests

/-- A continuous choice of limits along the free ultrafilters gives an
extension over the whole compactification. -/
theorem exists_extension {Z : Type*} [TopologicalSpace Z] (f : ℕ → Z)
    (g : StoneCechRemainder → Z) (hg : Continuous g)
    (ht : ∀ p : StoneCechRemainder, Tendsto f p.val (𝓝 (g p))) :
    ∃ F : Ultrafilter ℕ → Z, Continuous F ∧ (∀ n, F (pure n) = f n) ∧
      ∀ p : StoneCechRemainder, F p.val = g p := by
  classical
  have sel (u : Ultrafilter ℕ) : ∃ z, (∀ n, u = pure n → z = f n) ∧
      ∀ p : StoneCechRemainder, u = p.val → z = g p := by
    by_cases h : u ∈ range (pure : ℕ → Ultrafilter ℕ)
    · obtain ⟨n, rfl⟩ := h
      exact ⟨f n, fun _ e ↦ congrArg f (Ultrafilter.pure_injective e),
        fun p e ↦ (p.property ⟨n, e⟩).elim⟩
    exact ⟨g ⟨u, h⟩, fun n e ↦ (h ⟨n, e.symm⟩).elim, fun _ e ↦ congrArg g (Subtype.ext e)⟩
  choose F hF using sel
  refine ⟨F, ?_, fun n ↦ (hF _).1 n rfl, fun p ↦ (hF _).2 p rfl⟩
  apply continuous_def.mpr
  intro V ho
  apply isOpen_iff_forall_mem_open.mpr
  intro u hu
  by_cases h : u ∈ range (pure : ℕ → Ultrafilter ℕ)
  · obtain ⟨n, rfl⟩ := h
    refine ⟨_, ?_, ultrafilter_isOpen_basic {n}, Ultrafilter.mem_pure.mpr rfl⟩
    intro v hv
    obtain ⟨k, hk, he⟩ := Ultrafilter.eq_pure_of_finite_mem (finite_singleton n) hv
    obtain rfl : k = n := hk
    exact he.symm ▸ hu
  let p : StoneCechRemainder := ⟨u, h⟩
  have hp : g p ∈ V := by rw [← (hF u).2 p rfl]; exact hu
  obtain ⟨_, ⟨B, rfl⟩, hb, hs⟩ := isTopologicalBasis_basic.mem_nhds_iff.mp
    ((ho.preimage hg).mem_nhds (show p ∈ g ⁻¹' V from hp))
  have ha : f ⁻¹' V ∈ u := (ht p) (ho.mem_nhds hp)
  refine ⟨_, ?_, ultrafilter_isOpen_basic ((f ⁻¹' V) ∩ B), inter_mem ha hb⟩
  intro v hv
  change F v ∈ V
  by_cases h' : v ∈ range (pure : ℕ → Ultrafilter ℕ)
  · obtain ⟨n, rfl⟩ := h'
    rw [(hF _).1 n rfl]
    exact (Ultrafilter.mem_pure.mp hv).1
  rw [(hF v).2 ⟨v, h'⟩ rfl]
  exact hs (mem_of_superset hv inter_subset_right)

private theorem free_le_atTop (p : StoneCechRemainder) : (p.val : Filter ℕ) ≤ atTop := by
  intro A ha
  obtain ⟨k, hk⟩ := mem_atTop_sets.mp ha
  have hi : Ici k ∈ p.val := by
    rw [← compl_Iio]
    exact p.val.compl_mem_iff_notMem.mpr (notMem_of_finite p (finite_Iio _))
  exact mem_of_superset hi fun n hn ↦ hk n hn

namespace Domain

variable (D : Domain)

/-- Two continuous maps from the compactification of ℕ agree exactly on the natural points. -/
theorem coincident_extensions :
    ∃ F G : Ultrafilter ℕ → D.Region, Continuous F ∧ Continuous G ∧
      {u | F u = G u} = range (pure : ℕ → Ultrafilter ℕ) := by
  classical
  obtain ⟨x, hx⟩ := D.nonempty
  let t (n : ℕ) := x + radius (n + 1)
  have ht : Tendsto t atTop (𝓝 x) := by
    simpa [t, Function.comp_def] using (tendsto_const_nhds (x := x)).add
      (radius_tendsto.comp (tendsto_add_atTop_nat 1))
  let f (n : ℕ) : D.Region := if h : t n ∈ D.carrier then ⟨line (t n), h⟩ else ⟨line x, hx⟩
  have he : Subtype.val ∘ f =ᶠ[atTop] line ∘ t := by
    filter_upwards [ht.eventually (D.isOpen.mem_nhds hx)] with n hn
    change t n ∈ D.carrier at hn
    simp only [Function.comp_apply, f, dite_eq_left hn]
  let z : D.Region := ⟨line x, hx⟩
  have hz (p : StoneCechRemainder) : Tendsto f p.val (𝓝 z) := by
    apply IsEmbedding.subtypeVal.isInducing.tendsto_nhds_iff.mpr
    exact (((embedding_line.continuous.tendsto x).comp ht).congr' he.symm).mono_left
      (free_le_atTop p)
  let g (p : StoneCechRemainder) : D.Region := ⟨tip x true p, tip_mem_fill D.isOpen hx⟩
  have hg : Continuous g := (embedding_tip x true).continuous.subtype_mk _
  have hp (p : StoneCechRemainder) : Tendsto f p.val (𝓝 (g p)) := by
    apply IsEmbedding.subtypeVal.isInducing.tendsto_nhds_iff.mpr
    intro V hv
    obtain ⟨W, hw, ho, hm⟩ := mem_nhds_iff.mp hv
    obtain ⟨A, ha, hs⟩ := patch_subset ho hm
    apply mem_map.mpr
    filter_upwards [ha, he.filter_mono (free_le_atTop p)] with n hn hn'
    change (f n).val ∈ V
    simp only [Function.comp_apply] at hn'
    rw [hn']
    apply hw
    refine hs (Or.inr (mem_iUnion₂.mpr ⟨n, hn, line_mem_segment.mpr ?_⟩))
    exact ⟨add_lt_add_right (radius_anti (show n + 1 < n + 2 by omega)) _,
      add_lt_add_right (radius_anti (show n < n + 1 by omega)) _⟩
  obtain ⟨F, hF, hFn, hFp⟩ := exists_extension f (fun _ ↦ z) continuous_const hz
  obtain ⟨G, hG, hGn, hGp⟩ := exists_extension f g hg hp
  refine ⟨F, G, hF, hG, le_antisymm ?_ ?_⟩
  · intro u h
    by_contra hn
    let p : StoneCechRemainder := ⟨u, hn⟩
    have e := (hFp p).symm.trans ((show F u = G u from h).trans (hGp p))
    cases congrArg Subtype.val e
  rintro _ ⟨n, rfl⟩
  exact (hFn n).trans (hGn n).symm

/-- The coincidence set is dense and proper, so the region fails the second Hausdorff test. -/
theorem not_kTwoHausdorff : ¬ KTwoHausdorff D.Region := by
  intro h
  obtain ⟨F, G, hf, hg, he⟩ := D.coincident_extensions
  have hc := h.out _ F G hf hg
  rw [he] at hc
  obtain ⟨p⟩ := (inferInstance : Nonempty StoneCechRemainder)
  exact p.property (closure_minimal Subset.rfl hc (denseRange_pure p.val))

end Domain

end TopologyByExample.UltrafilterIntervals
