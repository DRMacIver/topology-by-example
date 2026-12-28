/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import Mathlib.MeasureTheory.Constructions.BorelSpace.Basic
public import Mathlib.MeasureTheory.OuterMeasure.Induced

/-!
# Extending a measure on clopen sets through a dense map

Let `i` be a continuous map with dense range from `T` to `R`, and let `m` be an outer measure on
`R` that is additive on disjoint clopen sets. Suppose that whenever the preimage of a clopen set
`C` is covered by countably many open sets `G n` of `T`, there are clopen sets `E n` that cover
`C` such that the preimage of `E n` is contained in `G n`. Then there is a Borel measure on `R`
that agrees with `m` on the clopen sets. An open set `G` of `T` is given the supremum of the
values `m C` over all clopen `C` whose preimage is contained in `G`; this extends to a Borel
measure on `T`, and the measure on `R` is its image.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Filter Topology MeasureTheory
open scoped ENNReal

namespace TopologyByExample.OpenProblems.Resolved.ClopenExtension

variable {R T : Type*} [TopologicalSpace R] {i : T → R} (m : OuterMeasure R)

/-- The value of an open set. -/
private noncomputable def content (i : T → R) (m : OuterMeasure R) (G : Set T) : ℝ≥0∞ :=
  ⨆ C ∈ {C : Set R | IsClopen C ∧ i ⁻¹' C ⊆ G}, m C

private theorem le_content {C : Set R} (hC : IsClopen C) {G : Set T} (h : i ⁻¹' C ⊆ G) :
    m C ≤ content i m G := le_iSup₂_of_le C ⟨hC, h⟩ le_rfl

private theorem content_mono {G G' : Set T} (h : G ⊆ G') : content i m G ≤ content i m G' :=
  iSup₂_le fun _ hC => le_content m hC.1 (hC.2.trans h)

private theorem subset_of_preimage (hd : DenseRange i) {C E : Set R} (hC : IsClopen C)
    (hE : IsClopen E) (h : i ⁻¹' C ⊆ i ⁻¹' E) : C ⊆ E := by
  by_contra h1
  obtain ⟨x, hx, hxE⟩ := not_subset.mp h1
  obtain ⟨t, ht⟩ := hd.exists_mem_open (hC.isOpen.inter hE.compl.isOpen) ⟨x, hx, hxE⟩
  exact ht.2 (h ht.1)

private theorem content_preimage (hd : DenseRange i) {C : Set R} (hC : IsClopen C) :
    content i m (i ⁻¹' C) = m C :=
  le_antisymm (iSup₂_le fun _ hE => m.mono (subset_of_preimage hd hE.1 hC hE.2))
    (le_content m hC subset_rfl)

private theorem content_iUnion [TopologicalSpace T]
    (hcover : ∀ C : Set R, IsClopen C → ∀ G : ℕ → Set T, (∀ n, IsOpen (G n)) →
      i ⁻¹' C ⊆ ⋃ n, G n → ∃ E : ℕ → Set R, (∀ n, IsClopen (E n)) ∧ C ⊆ ⋃ n, E n ∧
        ∀ n, i ⁻¹' E n ⊆ G n) (G : ℕ → Set T) (hG : ∀ n, IsOpen (G n)) :
    content i m (⋃ n, G n) ≤ ∑' n, content i m (G n) := by
  refine iSup₂_le fun C hC => ?_
  obtain ⟨E, hE, hCE, hEG⟩ := hcover C hC.1 G hG hC.2
  have h1 : m C ≤ ∑' n, m (E n) := (measure_mono hCE).trans (measure_iUnion_le E)
  exact h1.trans (tsum_le_tsum fun n => le_content m (hE n) (hEG n))

/-- An outer measure on `R` that is additive on clopen sets extends to a Borel measure, if clopen
sets have the covering property with respect to a dense map. -/
theorem exists_borel_measure [TopologicalSpace T] (hi : Continuous i) (hd : DenseRange i)
    (hadd : ∀ C E : Set R, IsClopen C → IsClopen E → Disjoint C E → m (C ∪ E) = m C + m E)
    (hcover : ∀ C : Set R, IsClopen C → ∀ G : ℕ → Set T, (∀ n, IsOpen (G n)) →
      i ⁻¹' C ⊆ ⋃ n, G n → ∃ E : ℕ → Set R, (∀ n, IsClopen (E n)) ∧ C ⊆ ⋃ n, E n ∧
        ∀ n, i ⁻¹' E n ⊆ G n) :
    ∃ ν : @Measure R (borel R), ∀ C, IsClopen C → ν C = m C := by
  have h0 : content i m ∅ = 0 := by
    have := content_preimage m hd (isClopen_empty (X := R))
    simpa using this
  let o : OuterMeasure T := inducedOuterMeasure (fun G _ => content i m G) isOpen_empty h0
  have hU : ∀ ⦃f : ℕ → Set T⦄, (∀ n, IsOpen (f n)) → IsOpen (⋃ n, f n) :=
    fun _ h => isOpen_iUnion h
  have ho {G : Set T} (hG : IsOpen G) : o G = content i m G :=
    inducedOuterMeasure_eq' (P := IsOpen) hU (fun G hG => content_iUnion m hcover G hG)
      (fun _ _ _ _ h => content_mono m h) hG
  have hcar : borel T ≤ o.caratheodory := by
    refine MeasurableSpace.generateFrom_le fun s hs => ?_
    refine (inducedOuterMeasure_caratheodory (P := IsOpen) hU
      (fun G hG => content_iUnion m hcover G hG) (fun _ _ _ _ h => content_mono m h) s).mpr ?_
    intro t ht
    change o (t ∩ s) + o (t \ s) ≤ o t
    have hne (G : Set T) : {C : Set R | IsClopen C ∧ i ⁻¹' C ⊆ G}.Nonempty :=
      ⟨∅, isClopen_empty, by simp⟩
    rw [ho (ht.inter hs), ho ht, content, ENNReal.biSup_add (hne _)]
    refine iSup₂_le fun C hC => ?_
    have h1 : o (t \ s) ≤ content i m (t \ i ⁻¹' C) := by
      rw [← ho (ht.sdiff (hC.1.isClosed.preimage hi))]
      exact o.mono (sdiff_subset_sdiff_right (hC.2.trans inter_subset_right))
    refine (add_le_add_right h1 _).trans ?_
    rw [content, ENNReal.add_biSup (hne _)]
    refine iSup₂_le fun E hE => ?_
    have h2 : Disjoint C E := by
      have := subset_of_preimage hd hE.1 hC.1.compl fun x hx => (hE.2 hx).2
      exact disjoint_left.mpr fun x hx hxE => this hxE hx
    rw [← hadd C E hC.1 hE.1 h2]
    refine le_content m (hC.1.union hE.1) ?_
    rw [preimage_union]
    exact union_subset (hC.2.trans inter_subset_left) (hE.2.trans sdiff_subset)
  let : MeasurableSpace T := borel T
  have : BorelSpace T := ⟨rfl⟩
  let : MeasurableSpace R := borel R
  have : BorelSpace R := ⟨rfl⟩
  refine ⟨(o.toMeasure hcar).map i, fun C hC => ?_⟩
  rw [Measure.map_apply hi.measurable hC.isOpen.measurableSet,
    toMeasure_apply o hcar (hC.isOpen.preimage hi).measurableSet, ho (hC.isOpen.preimage hi),
    content_preimage m hd hC]

end TopologyByExample.OpenProblems.Resolved.ClopenExtension
