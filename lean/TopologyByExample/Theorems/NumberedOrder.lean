/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Compactness.LocallyCompact
public import TopologyByExample.Theorems.DomainTheoryProperties
public import TopologyByExample.Theorems.NumberedCopies

/-!
# Compactness and generic points for numbered copies

Surjective inducing maps reflect coherence and quasi-sobriety. Applying these
facts to the projection gives the corresponding properties of numbered copies.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology

namespace TopologyByExample.NumberedCopies

section

variable {Y X : Type*} [TopologicalSpace Y] [TopologicalSpace X] {f : Y → X}

/-- A surjective inducing map reflects coherence because saturated sets are unions of fibres. -/
theorem coherent_of_inducing [CoherentSpace X] (hf : IsInducing f)
    (hs : Function.Surjective f) : CoherentSpace Y where
  isCompact_inter K L hk sk hl sl := by
    have lift {A : Set Y} (s : IsSaturated A) {x y : Y} (hx : x ∈ A)
        (h : SpecLE (f x) (f y)) : y ∈ A :=
      isSaturated_iff_forall_specLE.mp s _ hx _
        (specLE_iff_specializes.mpr (hf.specializes_iff.mp (specLE_iff_specializes.mp h)))
    have sat {A : Set Y} (s : IsSaturated A) : IsSaturated (f '' A) := by
      apply isSaturated_iff_forall_specLE.mpr
      rintro _ ⟨x, hx, rfl⟩ y hy
      obtain ⟨z, rfl⟩ := hs y
      exact ⟨z, lift s hx hy, rfl⟩
    have he : f '' (K ∩ L) = f '' K ∩ f '' L := by
      refine Subset.antisymm (image_inter_subset _ _ _) ?_
      rintro _ ⟨⟨x, hx, rfl⟩, y, hy, he⟩
      exact ⟨x, ⟨hx, lift sl hy (he ▸ specLE_refl _)⟩, rfl⟩
    rw [hf.isCompact_iff, he]
    exact CoherentSpace.isCompact_inter _ _ (hk.image hf.continuous) (sat sk)
      (hl.image hf.continuous) (sat sl)

/-- Lift a generic point of the closure of the image of each irreducible closed set. -/
theorem quasiSober_of_inducing [QuasiSober X] (hf : IsInducing f)
    (hs : Function.Surjective f) : QuasiSober Y where
  sober {A} ha hc := by
    have hi := ha.image f hf.continuous.continuousOn
    obtain ⟨y, hy⟩ := hs hi.genericPoint
    refine ⟨y, ?_⟩
    change closure {y} = A
    rw [hf.closure_eq_preimage_closure_image, image_singleton, hy,
      hi.genericPoint_closure_eq, ← hf.closure_eq_preimage_closure_image, hc.closure_eq]

end

variable {X : Type} [TopologicalSpace X] [Countable X]

/-- Numbered copies of a coherent space are coherent. -/
theorem coherent [CoherentSpace X] : CoherentSpace (Space X) :=
  coherent_of_inducing inducing surjective

/-- Numbered copies of a quasi-sober space are quasi-sober. -/
theorem quasiSober [QuasiSober X] : QuasiSober (Space X) :=
  quasiSober_of_inducing inducing surjective

/-- Numbered copies of a locally compact space are locally compact. -/
theorem locallyCompact [LocallyCompactSpace X] : LocallyCompactSpace (Space X) := by
  apply inducing.locallyCompactSpace
  rw [surjective.range_eq]
  exact isClosed_univ.isLocallyClosed

end TopologyByExample.NumberedCopies
