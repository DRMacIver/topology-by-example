/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CompactHausdorffBatch6SLSpaces
public import TopologyByExample.Theorems.SeparationQuotient

/-!
# Compact perfectly normal spaces under `MA(ℵ₁)`, without a separation axiom

Under Martin's axiom for `ℵ₁`, every compact Hausdorff perfectly normal space is hereditarily
separable (Szentmiklóssy; Juhász): this is
`CompactHausdorff.maAlephOne_compact_t2_perfectlyNormal_hereditarilySeparable`. Mathlib's
`PerfectlyNormalSpace` assumes no separation axiom, so this file removes the Hausdorff hypothesis.
A perfectly normal space is `R₀`, so its separation quotient is Hausdorff; the quotient is again
compact and perfectly normal, and separability of every subspace lifts back along the quotient
map, which is inducing and surjective.

## Main statements

* `SeparationQuotient.instPerfectlyNormalSpace`: the separation quotient of a perfectly normal
  space is perfectly normal.
* `TopologyByExample.separableSpace_of_isInducing_of_surjective`: separability pulls back along
  an inducing surjection.
* `SeparationQuotient.hereditarilySeparableSpace_iff`: a space is hereditarily separable if and
  only if its separation quotient is.
* `TopologyByExample.hereditarilySeparableSpace_of_compact_perfectlyNormal_of_maAlephOne` and
  `TopologyByExample.separableSpace_of_compact_perfectlyNormal_of_maAlephOne`: under `MA(ℵ₁)`,
  a compact perfectly normal space is hereditarily separable, hence separable.
* `TopologyByExample.separableSpace_of_sigmaCompact_perfectlyNormal_of_maAlephOne`: under
  `MA(ℵ₁)`, a σ-compact perfectly normal space is separable.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Topology TopologicalSpace

universe u

namespace TopologyByExample

/-- Separability pulls back along an inducing surjection: preimages of the points of a countable
dense set form a countable dense set. -/
theorem separableSpace_of_isInducing_of_surjective {X Y : Type*} [TopologicalSpace X]
    [TopologicalSpace Y] [SeparableSpace Y] {f : X → Y} (hf : IsInducing f)
    (hsurj : Function.Surjective f) : SeparableSpace X := by
  obtain ⟨t, htc, htd⟩ := SeparableSpace.exists_countable_dense (α := Y)
  choose g hg using hsurj
  refine ⟨⟨g '' t, htc.image g, (hf.dense_iff).2 fun x ↦ ?_⟩⟩
  have : f '' (g '' t) = t := by
    rw [image_image]
    simp only [hg, image_id']
  rw [this, htd.closure_eq]
  exact mem_univ _

end TopologyByExample

namespace SeparationQuotient

variable {X : Type u} [TopologicalSpace X]

/-- The separation quotient of a perfectly normal space is perfectly normal. -/
instance instPerfectlyNormalSpace [PerfectlyNormalSpace X] :
    PerfectlyNormalSpace (SeparationQuotient X) where
  closed_gdelta s hs := by
    obtain ⟨G, hGo, hG⟩ := isGδ_iff_eq_iInter_nat.1 (hs.preimage continuous_mk).isGδ
    refine isGδ_iff_eq_iInter_nat.2 ⟨fun n ↦ mk '' G n, fun n ↦ isOpenMap_mk _ (hGo n), ?_⟩
    apply (surjective_mk (X := X)).preimage_injective
    rw [preimage_iInter, hG]
    exact iInter_congr fun n ↦ (preimage_image_mk_open (hGo n)).symm

/-- A space is separable if its separation quotient is. -/
theorem separableSpace_of_separableSpace [SeparableSpace (SeparationQuotient X)] :
    SeparableSpace X :=
  TopologyByExample.separableSpace_of_isInducing_of_surjective isInducing_mk surjective_mk

/-- A space is hereditarily separable if and only if its separation quotient is. A subspace `S`
maps onto the subspace `mk '' S` of the quotient by an inducing surjection. -/
theorem hereditarilySeparableSpace_iff :
    TopologyByExample.HereditarilySeparableSpace (SeparationQuotient X) ↔
      TopologyByExample.HereditarilySeparableSpace X := by
  refine ⟨fun h ↦ ⟨fun S ↦ ?_⟩, fun h ↦ ⟨fun T ↦ ?_⟩⟩
  · have := h.out (mk '' S)
    let g : S → mk '' S := fun x ↦ ⟨mk x, mem_image_of_mem _ x.property⟩
    refine TopologyByExample.separableSpace_of_isInducing_of_surjective (f := g) ?_ ?_
    · refine (IsInducing.of_comp_iff IsInducing.subtypeVal).1 ?_
      exact isInducing_mk.comp IsInducing.subtypeVal
    · rintro ⟨_, x, hx, rfl⟩
      exact ⟨⟨x, hx⟩, rfl⟩
  · have := h.out (mk ⁻¹' T)
    let g : mk ⁻¹' T → T := fun x ↦ ⟨mk x, x.property⟩
    have hg : Continuous g := (continuous_mk.comp continuous_subtypeVal).subtype_mk _
    have hgs : Function.Surjective g := by
      rintro ⟨y, hy⟩
      obtain ⟨x, rfl⟩ := surjective_mk y
      exact ⟨⟨x, hy⟩, rfl⟩
    exact hgs.denseRange.separableSpace hg

end SeparationQuotient

namespace TopologyByExample

variable {X : Type u} [TopologicalSpace X]

/-- Under `MA(ℵ₁)`, every compact perfectly normal space is hereditarily separable. No separation
axiom is assumed: the Hausdorff case (Szentmiklóssy; Juhász) applies to the separation
quotient. -/
theorem hereditarilySeparableSpace_of_compact_perfectlyNormal_of_maAlephOne [CompactSpace X]
    [PerfectlyNormalSpace X] (hMA : SetTheory.MartinsAxiomKappa (Cardinal.aleph.{0} 1)) :
    HereditarilySeparableSpace X :=
  SeparationQuotient.hereditarilySeparableSpace_iff.1
    (CompactHausdorff.maAlephOne_compact_t2_perfectlyNormal_hereditarilySeparable hMA)

/-- Under `MA(ℵ₁)`, every compact perfectly normal space is separable. -/
theorem separableSpace_of_compact_perfectlyNormal_of_maAlephOne [CompactSpace X]
    [PerfectlyNormalSpace X] (hMA : SetTheory.MartinsAxiomKappa (Cardinal.aleph.{0} 1)) :
    SeparableSpace X := by
  have := (hereditarilySeparableSpace_of_compact_perfectlyNormal_of_maAlephOne (X := X)
    hMA).out univ
  exact separableSpace_of_isInducing_of_surjective (f := (Homeomorph.Set.univ X).symm)
    (Homeomorph.Set.univ X).symm.isInducing (Homeomorph.Set.univ X).symm.surjective

/-- A σ-compact space is separable once each of its compact subsets is separable as a
subspace. -/
theorem separableSpace_of_sigmaCompactSpace {Y : Type*} [TopologicalSpace Y] [SigmaCompactSpace Y]
    (hK : ∀ K : Set Y, IsCompact K → SeparableSpace K) : SeparableSpace Y := by
  have hs : ∀ n, IsSeparable (compactCovering Y n) := fun n ↦ by
    have := hK _ (isCompact_compactCovering Y n)
    exact IsSeparable.of_subtype _
  have : IsSeparable (⋃ n, compactCovering Y n) := isSeparable_iUnion.2 hs
  rw [iUnion_compactCovering] at this
  exact isSeparable_univ_iff.1 this

/-- Under `MA(ℵ₁)`, every σ-compact perfectly normal space is separable: it is a countable union
of compact subspaces, each perfectly normal (perfect normality passes to every subspace) and
hence separable. -/
theorem separableSpace_of_sigmaCompact_perfectlyNormal_of_maAlephOne [SigmaCompactSpace X]
    [PerfectlyNormalSpace X] (hMA : SetTheory.MartinsAxiomKappa (Cardinal.aleph.{0} 1)) :
    SeparableSpace X :=
  separableSpace_of_sigmaCompactSpace fun K hK ↦ by
    have : CompactSpace K := isCompact_iff_compactSpace.1 hK
    have : PerfectlyNormalSpace K := inferInstance
    exact separableSpace_of_compact_perfectlyNormal_of_maAlephOne hMA

end TopologyByExample
