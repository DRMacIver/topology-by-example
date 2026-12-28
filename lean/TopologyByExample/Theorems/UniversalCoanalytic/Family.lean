/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.UniversalCoanalytic.Parameters
public import TopologyByExample.Theorems.UniversalCoanalytic.Harrington

/-!
# A universal family assembled from pairs of reductions

For each pair of maps, place the fixed non-Borel test on the image of the
first injection. Apply the second map to choose the answer outside that image.
The two reductions make these sections exhaust the coanalytic non-Borel sets.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology

namespace TopologyByExample.UniversalCoanalytic

open DescriptiveSetTheory MeasureTheory

/-- Forbidden points on the image of the first reduction. -/
def forbidden (W : Set Cantor) : Set (Parameter × Cantor) :=
  (fun p : Parameter × Cantor ↦ (p.1, p.1.1.val p.2)) '' (univ ×ˢ Wᶜ)

/-- Off the first range, membership is tested by the second map. -/
def family (W : Set Cantor) : Set (Parameter × Cantor) :=
  (forbidden W)ᶜ ∩ (covered ∪ (fun p : Parameter × Cantor ↦ p.1.2 p.2) ⁻¹' W)

theorem mem_family (W : Set Cantor) (p : Parameter) (y : Cantor) :
    (p, y) ∈ family W ↔ (∀ x, p.1.val x = y → x ∈ W) ∧ (y ∈ range p.1.val ∨ p.2 y ∈ W) := by
  refine and_congr_left' ?_
  constructor
  · intro h x he
    by_contra hn
    exact h ⟨(p, x), ⟨mem_univ _, hn⟩, Prod.ext rfl he⟩
  · rintro h ⟨⟨q, x⟩, hx, he⟩
    obtain ⟨rfl, hy⟩ := Prod.mk.inj he
    exact hx.2 (h x hy)

/-- The relation is coanalytic jointly in the parameter and the tested point. -/
theorem coanalytic_family {W : Set Cantor} (hW : AnalyticSet Wᶜ) :
    AnalyticSet (family W)ᶜ := by
  have : PolishSpace Cantor := {}
  have := polish_parameter
  let _ : MeasurableSpace Parameter := borel Parameter
  have : BorelSpace Parameter := ⟨rfl⟩
  have hc : AnalyticSet (forbidden W) :=
    (analyticSet_prod analyticSet_univ hW).image_of_continuous
      (continuous_fst.prodMk ((continuous_subtypeVal.comp continuous_fst.fst).eval continuous_snd))
  apply coanalytic_inter
  · rwa [compl_compl]
  · exact coanalytic_union isClosed_covered.isOpen_compl.measurableSet.analyticSet
      (coanalytic_preimage_of_continuous (continuous_fst.snd.eval continuous_snd) hW)

/-- Every section recovers the same non-Borel set along its first map. -/
theorem family_nonborel {W : Set Cantor} (hn : ¬MeasurableSet W) (p : Parameter) :
    ¬MeasurableSet {y | (p, y) ∈ family W} := by
  have he : W = p.1.val ⁻¹' {y | (p, y) ∈ family W} := by
    ext x
    change x ∈ W ↔ (p, p.1.val x) ∈ family W
    rw [mem_family]
    exact ⟨fun hx ↦ ⟨fun _ he ↦ p.1.property he ▸ hx, Or.inl (mem_range_self _)⟩,
      fun h ↦ h.1 x rfl⟩
  intro hm
  exact hn (he.symm ▸ p.1.val.continuous.measurable hm)

/-- Every coanalytic non-Borel set occurs. -/
theorem family_exhaustive (hd : DifferenceDeterminacy) {W A : Set Cantor}
    (hW : AnalyticSet Wᶜ) (hn : ¬MeasurableSet W)
    (hA : AnalyticSet Aᶜ) (hm : ¬MeasurableSet A) :
    ∃ p : Parameter, {y | (p, y) ∈ family W} = A := by
  obtain ⟨f, hf, hi, hr⟩ := harrington hd hA hm hW
  obtain ⟨g, hg, _, hs⟩ := harrington hd hW hn hA
  let p : Parameter := (⟨⟨f, hf⟩, hi⟩, ⟨g, hg⟩)
  refine ⟨p, ?_⟩
  ext y
  rw [mem_ofPred_eq, mem_family]
  change (∀ x, f x = y → x ∈ W) ∧ (y ∈ range f ∨ g y ∈ W) ↔ y ∈ A
  constructor
  · rintro ⟨h, (⟨x, rfl⟩ | hy)⟩
    · exact (hr x).mpr (h x rfl)
    · exact (hs y).mp hy
  · exact fun hy ↦ ⟨fun x he ↦ (hr x).mp (he.symm ▸ hy), Or.inr ((hs y).mpr hy)⟩

end TopologyByExample.UniversalCoanalytic
