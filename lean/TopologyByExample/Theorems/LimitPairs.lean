/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.Spaces.TwoLimitSequence
public import TopologyByExample.Theorems.FiniteRemainder
public import TopologyByExample.Theorems.LocalOrder
public import TopologyByExample.Theorems.SeparationMore
public import TopologyByExample.Theorems.PolishSpacesProperties
import Mathlib.Topology.Instances.ENat

/-!
# A convergent sequence with two limits

Written by OpenAI Codex (GPT-6) under the direction of Evgenii Pavlov.
-/

public section

open Set Topology TopologicalSpace Filter

namespace TopologyByExample.TwoLimitSequence

/-- In any subspace there are at most two nonisolated points. -/
theorem hereditarilyParacompact : HereditarilyParacompactSpace TwoLimitSequence := by
  apply hereditarilyParacompact_of_finite_and_isolated (finite_range lim)
  rintro (n|i) h
  · exact isOpen_singleton_nat n
  exact (h (mem_range_self _)).elim

/-- A regular open set containing either limit contains both. -/
theorem not_semiHausdorff : ¬ SemiHausdorffSpace TwoLimitSequence := by
  intro h
  obtain ⟨V,hV,hf,ht⟩ := h.out (show lim false ≠ lim true by simp)
  obtain ⟨N, hN⟩ := eventually_atTop.1 (hV.isOpen false hf)
  have hsub : limNhd true N ⊆ closure V := by
    rintro (n | j) hx
    · exact subset_closure (hN n hx)
    · rw [show j = true from hx]
      exact lim_mem_closure (eventually_atTop.2 ⟨N, hN⟩) true
  apply ht
  rw [← hV]
  exact interior_maximal hsub (isOpen_limNhd true N) rfl

/-- A chart omitting one limit embeds into the extended naturals. -/
theorem locallyOrderable : LocallyOrderableSpace TwoLimitSequence := by
  let f : TwoLimitSequence → ℕ∞
    | nat n => n
    | lim _ => ⊤
  have hf : Continuous f := by
    refine continuous_def.mpr fun U hu ↦ ?_
    intro i hi
    exact ENat.tendsto_natCast_nhds_top.eventually (hu.mem_nhds hi)
  constructor
  intro x
  obtain ⟨i, hi⟩ : ∃ i : Bool, x ∈ limNhd i 0 := by
    cases x with
    | nat n => exact ⟨false, Nat.zero_le n⟩
    | lim i => exact ⟨i, rfl⟩
  refine ⟨_, (isOpen_limNhd _ _).mem_nhds hi, ?_⟩
  have he : limNhd i 0 = insert (lim i) (range nat) := by
    ext y
    cases y <;> simp
  have : CompactSpace (limNhd i 0) :=
    isCompact_iff_compactSpace.mp (he.symm ▸ (tendsto_nat i).isCompact_insert_range)
  apply CompactHausdorff.linearlyOrderable_of_compact_continuous_injective
    (hf.comp (continuous_subtypeVal (p := fun y ↦ y ∈ limNhd i 0)))
  rintro ⟨n|j,hx⟩ ⟨m|k,hy⟩ h
  · change (n : ℕ∞) = m at h
    exact Subtype.ext (congrArg nat (Nat.cast_injective (R := ℕ∞) h))
  · simp [f] at h
  · simp [f] at h
  · exact Subtype.ext (congrArg lim ((lim_mem_limNhd.mp hx).trans (lim_mem_limNhd.mp hy).symm))

/-- Keep two cover members containing the limits, and assign each remaining
point to just one cover member. -/
theorem dimAtMostOne : DimAtMostOneSpace TwoLimitSequence := by
  classical
  constructor
  intro m U ho hc
  choose a ha using iUnion_eq_univ_iff.mp hc
  let E := range (a ∘ lim)
  let A := ⋃ i ∈ E, U i
  let V (i : Fin m) := if i ∈ E then U i else {x | x ∉ A ∧ a x = i}
  have hlim (j : Bool) : lim j ∈ A := mem_iUnion₂.mpr ⟨_, mem_range_self j, ha _⟩
  refine ⟨V, ?_, ?_, ?_, ?_⟩
  · intro i
    unfold V
    split
    · exact ho _
    intro j h
    exact (h.1 (hlim j)).elim
  · intro i x hx
    unfold V at hx
    split at hx
    · exact hx
    rw [← hx.2]
    exact ha _
  · refine eq_univ_of_forall fun x ↦ ?_
    by_cases hx : x ∈ A
    · obtain ⟨i,hi,hu⟩ := mem_iUnion₂.mp hx
      exact mem_iUnion.mpr ⟨i, by simpa [V,hi] using hu⟩
    refine mem_iUnion.mpr ⟨a x, ?_⟩
    unfold V
    split
    · exact ha _
    · exact ⟨hx, rfl⟩
  intro x
  by_cases hx : x ∈ A
  · have hs : {i | x ∈ V i} ⊆ E := by
      intro i hi
      by_contra he
      simp [V, he, hx] at hi
    have ht : E ⊆ {a (lim false), a (lim true)} := by
      rintro _ ⟨j, rfl⟩
      cases j
      · exact Or.inl rfl
      · exact Or.inr rfl
    exact (ncard_le_ncard (hs.trans ht)).trans ((ncard_insert_le _ _).trans (by simp))
  have hs : {i | x ∈ V i} ⊆ {a x} := by
    intro i hi
    change x ∈ V i at hi
    unfold V at hi
    split at hi
    · exact (hx (mem_iUnion₂.mpr ⟨i, ‹i ∈ E›, hi⟩)).elim
    exact hi.2.symm
  exact (ncard_le_ncard hs).trans (by simp)

end TopologyByExample.TwoLimitSequence
