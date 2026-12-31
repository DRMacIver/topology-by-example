/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.OrdinalCopies.Lifting
public import TopologyByExample.Theorems.UniqueSequentialLimits
import TopologyByExample.Theorems.Compactness
import all TopologyByExample.Theorems.CompactRadialOrbits

/-!
# Ordinal selections in spaces with unique sequential limits

In a pseudoradial space with unique sequential limits, every countable
compact subset is closed. Countable tightness therefore makes the whole
image of a continuous-from-below ordinal selection closed. This rules out
nonclosed preimages of sequentially closed subsets. It also forces a
compact Hausdorff space injecting continuously into such a target to
have countable tightness under the same dimension hypotheses.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology Order

namespace TopologyByExample.OrdinalCopies

open SetTheory

open Cardinal hiding univ

universe u

variable {K X : Type u} [TopologicalSpace K] [TopologicalSpace X]

theorem compact_countable_closed [UniqueSequentialLimitsSpace X] [RadialMore.Pseudo X]
    {S : Set X} (hs : IsCompact S) (hc : S.Countable) : IsClosed S := by
  have := t1Space_of_uniqueSequentialLimitsSpace (X := X)
  have : Countable S := hc.to_subtype
  have := isCompact_iff_compactSpace.mp hs
  have := seqCompactSpace_of_compactSpace_of_countable (X := S)
  have hsc : IsSeqCompact S := isSeqCompact_iff_seqCompactSpace.mpr inferInstance
  have hsq : IsSeqClosed S := by
    intro f x hf hx
    obtain ⟨y, hy, φ, hφ, ht⟩ := hsc hf
    exact UniqueSequentialLimitsSpace.eq_of_tendsto ht (hx.comp hφ.tendsto_atTop) ▸ hy
  rcases S.eq_empty_or_nonempty with rfl | hn
  · exact isClosed_empty
  obtain ⟨s, hs⟩ := hc.exists_eq_range hn
  let U (n : ℕ) := ({s n} : Set X)
  have he : ⋃ n, U n = S := by simpa [U] using hs.symm
  rw [← he] at hsq ⊢
  exact CompactRadialOrbits.closed_of_countable_union U (fun _ ↦ isClosed_singleton) hsq

theorem FromBelow.closed [CountablyTightSpace X] [UniqueSequentialLimitsSpace X]
    [RadialMore.Pseudo X] {E : Set OmegaOne} (he : IsCofinal E)
    {u : E → X} (h : FromBelow u) : IsClosed (range u) := by
  classical
  refine isClosed_of_closure_subset fun x hx ↦ ?_
  obtain ⟨S, hs, hc, hm⟩ := CountablyTightSpace.out _ _ hx
  choose f hf using fun y : S ↦ hs y.property
  have := hc.to_subtype
  obtain ⟨b, hb⟩ := OmegaOne.bddAbove_of_countable (countable_range fun y ↦ (f y).val)
  obtain ⟨i, hi, hbi⟩ := he b
  let j : E := ⟨i, hi⟩
  have hsub : S ⊆ u '' Iic j :=
    fun y hy ↦ ⟨f ⟨y, hy⟩, (hb (mem_range_self _)).trans hbi, hf ⟨y, hy⟩⟩
  have hcnt : (Iic j).Countable :=
    (OmegaOne.countable_Iic i).preimage Subtype.val_injective
  exact image_subset_range _ _
    (closure_minimal hsub (compact_countable_closed (h.isCompact_image j) (hcnt.image u)) hm)

variable [CountablyTightSpace X] [UniqueSequentialLimitsSpace X]

private theorem contradiction [RadialMore.Pseudo X] [CompactSpace K] {g : K → X}
    (hg : Continuous g) {E : Set OmegaOne} (he : IsCofinal E) {u : E → K}
    (h : FromBelow (g ∘ u))
    (hsep : ∀ z, MapClusterPt z atTop u → ∀ i, g z ∉ closure {g (u i)}) : False := by
  have := he.nonempty.to_subtype
  obtain ⟨z, _, hz⟩ := isCompact_univ.exists_mapClusterPt
    (u := u) (f := atTop) (le_principal_iff.mpr univ_mem)
  obtain ⟨i, hi⟩ := show g z ∈ range (g ∘ u) from
    ((h.closed he).preimage hg).mem_of_mapClusterPt hz
      (Eventually.of_forall fun i ↦ mem_range_self i)
  exact hsep z hz i (subset_closure hi.symm)

/-- In the stated dimension classes, compact generation, countable
tightness and unique sequential limits imply sequentiality under PFA
with the indicated continuum bound. -/
theorem sequential [CompactlyGeneratedSpace X] (hd : DimensionBound X)
    (hp : PFA) (hc : (𝔠 : Cardinal.{0}) = ℵ_ 2) : SequentialSpace X := by
  have := t1Space_of_uniqueSequentialLimitsSpace (X := X)
  have : RadialMore.Pseudo X := by
    rcases hd with h | h
    · exact PfaPseudoradial.finite_dimension hp hc
    · exact PfaPseudoradial.pseudoradial hp hc
  refine ⟨fun A ha ↦ CompactlyGeneratedSpace.isClosed' fun K _ _ _ g hg ↦ ?_⟩
  by_contra hn
  obtain ⟨E, he, u, _, h, hsep⟩ := lifting hd hp hc hg ha hn
  exact contradiction hg he h hsep

/-- Under the same hypotheses on dimension and the axioms, a compact
Hausdorff domain injecting continuously into a pseudoradial target
of countable tightness with unique sequential limits is countably tight. -/
theorem tight [RadialMore.Pseudo X] [CompactSpace K] [T2Space K]
    (hd : DimensionBound X) (hp : PFA) (hc : (𝔠 : Cardinal.{0}) = ℵ_ 2)
    {g : K → X} (hg : Continuous g) (hi : Function.Injective g) : CountablyTightSpace K := by
  have := t1Space_of_uniqueSequentialLimitsSpace (X := X)
  refine ⟨fun A z hz ↦ ?_⟩
  change z ∈ omegaCl A
  by_contra hn
  have ht : Within (omegaCl A) (fun y b ↦ Inseparable (g y) (g b)) := by
    intro L h
    obtain ⟨y, hy, hu⟩ := tests hd hp hc hg
      (show IsClosed (trace L) from
        isClosed_iInter fun _ ↦ isClosed_iInter fun _ ↦ isClosed_closure)
      h.trace_nonempty
    obtain ⟨B, hb⟩ := h.nonempty
    exact ⟨y, omegaCl_closed _ (h.sub _ hb) (h.small B hb).1 (mem_iInter₂.mp hy B hb), hy, hu⟩
  have hsep (y) (hy : y ∈ omegaCl A) : g z ∉ closure {g y} := by
    rw [closure_singleton, mem_singleton_iff]
    exact fun h ↦ hn (hi h ▸ hy)
  obtain ⟨E, he, u, _, h, hs⟩ := lifting_of_trace hp hg ht
    (closure_mono (subset_omegaCl A) hz) hsep
  exact contradiction hg he h hs

/-- The countable-dimensional case of the sequentiality theorem. -/
theorem sequential_countable [CompactlyGeneratedSpace X] [h : CountableDimensionalSpace X]
    (hp : PFA) (hc : (𝔠 : Cardinal.{0}) = ℵ_ 2) : SequentialSpace X :=
  sequential (.inr h) hp hc

/-- The finite-dimensional case of the sequentiality theorem. -/
theorem sequential_finite [CompactlyGeneratedSpace X] [h : FiniteDimensionalSpace X]
    (hp : PFA) (hc : (𝔠 : Cardinal.{0}) = ℵ_ 2) : SequentialSpace X :=
  sequential (.inl h) hp hc

end TopologyByExample.OrdinalCopies
