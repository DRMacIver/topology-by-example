/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.T5RadialModel.Subbasis

/-!
# Excluding a right-separated family

Shrink the separating opens and apply the column dichotomy to their
traces on the rows. Either finite deletions isolate an uncountable family,
or the original opens cover the sequential closure of an uncountable
selection. The incidence principle excludes the latter alternative.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.CompactHausdorff.Radiality

open Set Filter Topology TopologicalSpace Function

open Cardinal Cardinals

variable {X : Type} [TopologicalSpace X] [T2Space X] {S : Set OmegaOne}
  {r : OmegaOne → X} {U V : OmegaOne → Set X}

/-- Finite intersections with the columns isolate a discrete set. -/
theorem finite_traces [CountableSpread X] (hr : Injective r)
    (ho : ∀ i, IsOpen (U i)) (hm : ∀ i, r i ∈ U i)
    (hf : ∀ i, (S ∩ r ⁻¹' U i).Finite) : S.Countable := by
  let D (a : S) := (S ∩ r ⁻¹' U a) \ {a.val}
  let W (a : S) := U a \ r '' D a
  have hw (a : S) : IsOpen (W a) :=
    (ho a).sdiff (((hf a).subset sdiff_subset).image r).isClosed
  refine countable_coe_iff.mp (CountableSpread.countable_index
    (fun a : S ↦ r a) W hw fun i j ↦ ⟨fun hj ↦ ?_, ?_⟩)
  · by_contra hn
    exact hj.2 ⟨j, ⟨⟨j.property, hj.1⟩, fun he ↦ hn (Subtype.ext he.symm)⟩, rfl⟩
  rintro rfl
  refine ⟨hm i, ?_⟩
  rintro ⟨a, ha, he⟩
  exact ha.2 (hr he)

/-- Infinite intersections force each sequential limit into the
closure of a shrunk open. -/
theorem cover_traces (hm : ∀ i, r i ∈ U i)
    (hh : ∀ C ⊆ S, C.Countable → C.Infinite → ∃ i, (C ∩ r ⁻¹' U i).Infinite)
    (x : X) (hx : x ∈ seqClosure (r '' S)) : ∃ i, x ∈ closure (U i) := by
  obtain ⟨u, hu, hl⟩ := hx
  choose f hf he using hu
  have ht : Tendsto (r ∘ f) atTop (𝓝 x) := (show r ∘ f = u from funext he).symm ▸ hl
  by_cases h : (range f).Finite
  · have hx' : x ∈ r '' range f := (h.image r).isClosed.mem_of_tendsto ht
      (Eventually.of_forall fun n ↦ mem_image_of_mem _ (mem_range_self n))
    obtain ⟨i, _, rfl⟩ := hx'
    exact ⟨i, subset_closure (hm i)⟩
  obtain ⟨i, hi⟩ := hh _ (range_subset_iff.mpr hf) (countable_range f) h
  refine ⟨i, ?_⟩
  by_contra hn
  obtain ⟨N, hN⟩ := eventually_atTop.1 (ht.eventually
    (isClosed_closure.isOpen_compl.eventually_mem hn))
  apply hi
  refine ((finite_lt_nat N).image f).subset ?_
  rintro _ ⟨⟨n, rfl⟩, hu⟩
  exact ⟨n, lt_of_not_ge fun h ↦ hN n h (subset_closure hu), rfl⟩

/-- No compact completely normal Hausdorff space of countable spread,
small weight and sequential compactness admits these rows. -/
theorem exclude_rows [CompactSpace X] [CompletelyNormalSpace X]
    [SeqCompactSpace X] [CountableSpread X] (h : Forcing.IncidenceTable.Principle)
    (hw : weight X ≤ ℵ₁) (r : OmegaOne → X) (V : OmegaOne → Set X)
    (ho : ∀ i, IsOpen (V i) ∧ r i ∈ V i) (ht : ∀ i j, i < j → r j ∉ V i) : False := by
  have hr : Injective r := by
    intro i j he
    rcases lt_trichotomy i j with h | h | h
    · exact (ht i j h (he ▸ (ho i).2)).elim
    · exact h
    exact (ht j i h (he.symm ▸ (ho j).2)).elim
  have hc (i) : (r ⁻¹' V i).Countable :=
    (OmegaOne.countable_Iic i).mono fun j hj ↦ le_of_not_gt fun h ↦ ht i j h hj
  choose U hu hm hs using fun i ↦ normal_exists_closure_subset
    isClosed_singleton (ho i).1 (singleton_subset_iff.mpr (ho i).2)
  have hn (i) : r i ∈ U i := singleton_subset_iff.mp (hm i)
  obtain ⟨S, hS, hf | hh⟩ := Forcing.IncidenceTable.thin h.1.2.2 (fun i ↦ r ⁻¹' U i)
    (fun i ↦ (hc i).mono (preimage_mono (subset_closure.trans (hs i))))
  · exact hS (finite_traces hr hu hn hf)
  apply seq_obstruction h hw r hr S hS
  intro x hx
  obtain ⟨i, hi⟩ := cover_traces hn hh x hx
  exact ⟨V i, (ho i).1, hs i hi, hc i⟩

end TopologyByExample.CompactHausdorff.Radiality
