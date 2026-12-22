/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Cardinals.LeafBundle003
public import TopologyByExample.Spaces.SheetSizes

/-!
# Unfloored cardinal functions of the marked sign spaces

Replacing each point by indistinguishable copies preserves the lattice
of open sets and the sizes of discrete subspaces that can be realized.
The extent depends on which closed points keep a single copy.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology Cardinal

namespace TopologyByExample.Cardinals.Unfloored

section Inducing

variable {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y] {f : X → Y}
  (hf : IsInducing f) (hs : Function.Surjective f)

include hf hs

private theorem kernels_eq :
    (range fun x : X ↦ nhdsKer {x}) =
      preimage f '' (range fun y : Y ↦ nhdsKer {y}) := by
  have he (x : X) : f ⁻¹' nhdsKer {f x} = nhdsKer {x} := by
    ext z
    rw [mem_preimage, mem_nhdsKer_singleton, mem_nhdsKer_singleton, hf.specializes_iff]
  apply Subset.antisymm
  · rintro _ ⟨x, rfl⟩
    exact ⟨_, mem_range_self (f x), he x⟩
  rintro _ ⟨_, ⟨y, rfl⟩, rfl⟩
  obtain ⟨x, rfl⟩ := hs y
  exact ⟨x, (he x).symm⟩

private theorem maximalKernels_eq :
    maximalKernels X = preimage f '' maximalKernels Y := by
  unfold maximalKernels
  rw [kernels_eq hf hs]
  apply Subset.antisymm
  · rintro _ ⟨⟨V, hv, rfl⟩, h⟩
    refine ⟨V, ⟨hv, ?_⟩, rfl⟩
    intro W hw hsub
    exact hs.preimage_subset_preimage_iff.mp (h ⟨W, hw, rfl⟩ (preimage_mono hsub))
  rintro _ ⟨V, hv, rfl⟩
  refine ⟨⟨V, hv.1, rfl⟩, ?_⟩
  rintro _ ⟨W, hw, rfl⟩ hsub
  exact preimage_mono (hv.2 hw (hs.preimage_subset_preimage_iff.mp hsub))

private theorem minimalOpens_eq :
    minimalOpens X = preimage f '' minimalOpens Y := by
  apply Subset.antisymm
  · intro U hu
    obtain ⟨V, hv, rfl⟩ := hf.isOpen_iff.mp hu.1.1
    refine ⟨V, ⟨⟨hv, hs.nonempty_preimage.mp hu.1.2⟩, ?_⟩, rfl⟩
    intro W hw hsub
    exact hs.preimage_subset_preimage_iff.mp (hu.2
      ⟨hw.1.preimage hf.continuous, hs.nonempty_preimage.mpr hw.2⟩ (preimage_mono hsub))
  rintro _ ⟨V, hv, rfl⟩
  refine ⟨⟨hv.1.1.preimage hf.continuous, hs.nonempty_preimage.mpr hv.1.2⟩, ?_⟩
  intro U hu hsub
  obtain ⟨W, hw, rfl⟩ := hf.isOpen_iff.mp hu.1
  exact preimage_mono (hv.2 ⟨hw, hs.nonempty_preimage.mp hu.2⟩
    (hs.preimage_subset_preimage_iff.mp hsub))

private theorem same_spread : spread X = spread Y := by
  refine le_antisymm ((spread_le_iff X).mpr fun D hd ↦ ?_)
    ((spread_le_iff Y).mpr fun E he ↦ ?_)
  · have hinj : InjOn f D := fun _ ha _ hb hab ↦ hd.eq_of_specializes
      (hf.specializes_iff.mp (hab ▸ specializes_rfl)) ha hb
    rw [← mk_image_eq_of_injOn f D hinj]
    exact mk_le_spread Y (hd.image hf)
  · let g := Function.surjInv hs
    have h : Function.LeftInverse f g := Function.surjInv_eq hs
    have hg : IsInducing g := hf.of_comp_iff.mp (by rw [h.comp_eq_id]; exact .id)
    rw [← mk_image_eq h.injective]
    exact mk_le_spread X (he.image hg)

/-- A surjective inducing projection transfers the four counts determined by
specialization up to inseparability. Size and extent are supplied separately. -/
theorem profile_of_inducing [Finite X] [Finite Y] {n w d l s e n' e' : ℕ}
    (h : Profile Y n w d l s e) (hn : #X = n') (he : extent X = e') :
    Profile X n' w d l s e' := by
  refine profile hn ?_ ?_ ?_ ((same_spread hf hs).trans h.spread) he
  · rw [weight_eq_mk_range_nhdsKer, kernels_eq hf hs, mk_image_eq hs.preimage_injective,
      ← weight_eq_mk_range_nhdsKer, h.weight]
  · rw [density_eq_mk_minimalOpens, minimalOpens_eq hf hs, mk_image_eq hs.preimage_injective,
      ← density_eq_mk_minimalOpens, h.density]
  · rw [lindelofDegree_eq_mk_maximalKernels, maximalKernels_eq hf hs,
      mk_image_eq hs.preimage_injective, ← lindelofDegree_eq_mk_maximalKernels, h.lindelofDegree]

end Inducing

namespace Examples

/-- All classes have at least two points, so the marked space has extent zero. -/
theorem markedSheet : Profile MarkedSheet.Space 377 26 8 6 12 0 := by
  have := MarkedSheet.finite
  refine profile_of_inducing MarkedSheet.inducing (fun y ↦ ⟨MarkedSheet.pick y, rfl⟩)
    SignRanks.sheet (by simpa using MarkedSheet.size) ?_
  rw [extent_eq_mk_closed, Nat.cast_zero, mk_eq_zero_iff]
  exact ⟨fun x ↦ MarkedSheet.not_hasClosedPoint ⟨x.val, x.property⟩⟩

/-- The single closed point gives the pointed space extent one. -/
theorem pointedSheet : Profile PointedSheet.Space 676 26 8 6 12 1 := by
  have := PointedSheet.finite
  refine profile_of_inducing MarkedSheet.Copies.inducing
    (fun y ↦ ⟨MarkedSheet.Copies.pick y, rfl⟩) SignRanks.sheet
    (by simpa using PointedSheet.size) ?_
  obtain ⟨p, hp⟩ := PointedSheet.hasClosedPoint.exists_isClosed
  have he : {x : PointedSheet.Space | IsClosed ({x} : Set PointedSheet.Space)} = {p} :=
    Set.ext fun x ↦ ⟨fun h ↦ PointedSheet.uniqueClosed x p h hp, fun h ↦ h.symm ▸ hp⟩
  rw [extent_eq_mk_closed, he, mk_singleton, Nat.cast_one]

end Examples

end TopologyByExample.Cardinals.Unfloored
