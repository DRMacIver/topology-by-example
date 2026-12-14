/-
Copyright (c) 2026 Lucas Wiman, Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman, Deklan Webster
-/
module

public import TopologyByExample.Theorems.CompactHausdorffCore
public import TopologyByExample.Theorems.CompactPerfectlyNormalSeparable
public import TopologyByExample.Theorems.Separation

/-!
# Hereditary separability from closed and compact pieces

In a space of countable tightness, a subspace is separable as soon as its closure is.
Hence such a space is hereditarily separable once all its closed subspaces are separable.
A space covered by countably many hereditarily separable subspaces is hereditarily
separable.

A countably compact perfectly normal space is first countable, so it has countable
tightness. These facts give two reductions, with no separation axiom:

* a countably compact perfectly normal space which is not hereditarily separable has a
  closed nonseparable subspace;
* a σ-compact perfectly normal space which is not hereditarily separable has a compact
  nonseparable subspace.

## Main statements

* `separableSpace_of_separableSpace_closure`, `hereditarilySeparableSpace_of_iUnion`.
* `exists_isClosed_not_separableSpace`: the countably compact reduction.
* `exists_isCompact_not_separableSpace`: the σ-compact reduction.

The proof of separability from a separable closure generalizes
`PerfectNormal.separable_of_closure` from `PerfectNormal.Reductions` to arbitrary universes.
That proof was written by Codex (OpenAI's AI model) under the direction of Lucas Wiman.
Claude (Anthropic's AI model) adapted it and wrote the remaining proofs under the
direction of Deklan Webster.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample

universe u

variable {X : Type u} [TopologicalSpace X]

/-- A subset containing a countable set whose closure contains it is separable as a
subspace. -/
theorem separableSpace_coe_of_subset_closure {S D : Set X} (hD : D.Countable) (hDS : D ⊆ S)
    (hS : S ⊆ closure D) : SeparableSpace S := by
  refine ⟨⟨Subtype.val ⁻¹' D, hD.preimage Subtype.val_injective, fun x ↦ ?_⟩⟩
  rw [closure_subtype, Subtype.image_preimage_val, inter_eq_right.mpr hDS]
  exact hS x.property

/-- In a space of countable tightness, a set with separable closure is separable. -/
theorem separableSpace_of_separableSpace_closure [CountablyTightSpace X] (A : Set X)
    [SeparableSpace (closure A)] : SeparableSpace A := by
  obtain ⟨D, hDc, hDA, hD⟩ := exists_countable_dense_subset (closure A)
  choose C hCA hCc hmem using fun d : D ↦ CountablyTightSpace.out A d.val (hDA d.property)
  have : Countable D := hDc.to_subtype
  have hDT : D ⊆ closure (⋃ d : D, C d) := fun d hd ↦
    closure_mono (subset_iUnion C ⟨d, hd⟩) (hmem ⟨d, hd⟩)
  exact separableSpace_coe_of_subset_closure (countable_iUnion hCc) (iUnion_subset hCA)
    (subset_closure.trans (hD.trans (closure_minimal hDT isClosed_closure)))

/-- A space of countable tightness whose closed subspaces are separable is hereditarily
separable. -/
theorem hereditarilySeparableSpace_of_separableSpace_closure [CountablyTightSpace X]
    (h : ∀ A : Set X, SeparableSpace (closure A)) : HereditarilySeparableSpace X :=
  ⟨fun A ↦ have := h A; separableSpace_of_separableSpace_closure A⟩

/-- A space covered by countably many hereditarily separable subspaces is hereditarily
separable. -/
theorem hereditarilySeparableSpace_of_iUnion {ι : Type*} [Countable ι] {K : ι → Set X}
    (hK : ⋃ i, K i = univ) (h : ∀ i, HereditarilySeparableSpace (K i)) :
    HereditarilySeparableSpace X := by
  refine ⟨fun S ↦ ?_⟩
  have key (i : ι) : ∃ D : Set X, D.Countable ∧ D ⊆ S ∧ S ∩ K i ⊆ closure D := by
    have := (h i).out (Subtype.val ⁻¹' S)
    obtain ⟨t, htc, hts, htd⟩ := exists_countable_dense_subset (Subtype.val ⁻¹' S : Set (K i))
    refine ⟨Subtype.val '' t, htc.image _, ?_, ?_⟩
    · rintro _ ⟨y, hy, rfl⟩
      exact hts hy
    · rintro x ⟨hxS, hxK⟩
      exact closure_subtype.mp (htd (show (⟨x, hxK⟩ : K i) ∈ Subtype.val ⁻¹' S from hxS))
  choose D hDc hDS hD using key
  refine separableSpace_coe_of_subset_closure (countable_iUnion hDc) (iUnion_subset hDS)
    fun x hx ↦ ?_
  obtain ⟨i, hi⟩ := mem_iUnion.mp (hK ▸ mem_univ x : x ∈ ⋃ i, K i)
  exact closure_mono (subset_iUnion D i) (hD i ⟨hx, hi⟩)

/-- A countably compact perfectly normal space has countable tightness. -/
theorem countablyTightSpace_of_countablyCompactSpace_of_perfectlyNormalSpace
    [CountablyCompactSpace X] [PerfectlyNormalSpace X] : CountablyTightSpace X :=
  have : FirstCountableTopology X :=
    firstCountableTopology_of_countablyCompactSpace_of_perfectlyNormalSpace
  CompactHausdorff.sequential_countablyTight

/-- A countably compact perfectly normal space which is not hereditarily separable has a
closed nonseparable subspace. -/
theorem exists_isClosed_not_separableSpace [CountablyCompactSpace X] [PerfectlyNormalSpace X]
    (h : ¬HereditarilySeparableSpace X) : ∃ C : Set X, IsClosed C ∧ ¬SeparableSpace C := by
  have := countablyTightSpace_of_countablyCompactSpace_of_perfectlyNormalSpace (X := X)
  by_contra hc
  push Not at hc
  exact h (hereditarilySeparableSpace_of_separableSpace_closure fun A ↦ hc _ isClosed_closure)

/-- If every compact subspace of a perfectly normal space is separable, then every compact
subspace is hereditarily separable. -/
theorem hereditarilySeparableSpace_coe_of_isCompact [PerfectlyNormalSpace X] {K : Set X}
    (hK : IsCompact K) (h : ∀ C : Set X, IsCompact C → SeparableSpace C) :
    HereditarilySeparableSpace K := by
  have : CompactSpace K := isCompact_iff_compactSpace.mp hK
  have := countablyTightSpace_of_countablyCompactSpace_of_perfectlyNormalSpace (X := K)
  refine hereditarilySeparableSpace_of_separableSpace_closure fun A ↦ ?_
  have := h _ ((isClosed_closure (s := A)).isCompact.image continuous_subtypeVal)
  let g : closure A → (Subtype.val '' closure A : Set X) :=
    fun y ↦ ⟨y.val.val, y.val, y.property, rfl⟩
  refine separableSpace_of_isInducing_of_surjective (f := g) ?_ ?_
  · refine (IsInducing.of_comp_iff IsInducing.subtypeVal).1 ?_
    exact (IsInducing.subtypeVal.comp IsInducing.subtypeVal :
      IsInducing ((Subtype.val : K → X) ∘ (Subtype.val : closure A → K)))
  · rintro ⟨_, y, hy, rfl⟩
    exact ⟨⟨y, hy⟩, rfl⟩

/-- A σ-compact perfectly normal space whose compact subspaces are separable is
hereditarily separable. -/
theorem hereditarilySeparableSpace_of_sigmaCompactSpace [PerfectlyNormalSpace X]
    [SigmaCompactSpace X] (h : ∀ C : Set X, IsCompact C → SeparableSpace C) :
    HereditarilySeparableSpace X :=
  hereditarilySeparableSpace_of_iUnion (iUnion_compactCovering X) fun n ↦
    hereditarilySeparableSpace_coe_of_isCompact (isCompact_compactCovering X n) h

/-- A σ-compact perfectly normal space which is not hereditarily separable has a compact
nonseparable subspace. -/
theorem exists_isCompact_not_separableSpace [PerfectlyNormalSpace X] [SigmaCompactSpace X]
    (h : ¬HereditarilySeparableSpace X) : ∃ C : Set X, IsCompact C ∧ ¬SeparableSpace C := by
  by_contra hc
  push Not at hc
  exact h (hereditarilySeparableSpace_of_sigmaCompactSpace hc)

end TopologyByExample
