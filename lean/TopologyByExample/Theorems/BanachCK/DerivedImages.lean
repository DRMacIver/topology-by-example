/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CantorBendixsonRank
import all TopologyByExample.Theorems.CantorBendixsonRank

/-!
# Cantor–Bendixson derivatives and closed maps

The finite derivatives of a closed image are covered by the images of
the corresponding derivatives. A continuous injection gives the reverse
inclusion. In particular, any closed subspace mapping onto another
compactum gives cardinal inequalities at all finite derivative levels.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Function Set Topology

namespace TopologyByExample

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y] {f : X → Y}
  {s t : Set X}

/-- The derivative is monotone in its argument. -/
theorem cbDerivedSet_mono (h : s ⊆ t) : cbDerivedSet s ⊆ cbDerivedSet t :=
  fun _ hx ↦ ⟨h hx.1, closure_mono (sdiff_subset_sdiff_left h) hx.2⟩

/-- The derivative of a closed set is closed. -/
theorem isClosed_cbDerivedSet (h : IsClosed s) : IsClosed (cbDerivedSet s) := by
  rw [← Subtype.coe_image_univ s, ← cbDerivedSet_subtype_val]
  exact h.isClosedEmbedding_subtypeVal.isClosedMap _ isClosed_cbDerivedSet_univ

/-- Closedness persists through any finite number of derivatives. -/
theorem isClosed_cbDerivedSetIter (h : IsClosed s) (n : ℕ) : IsClosed (cbDerivedSetIter n s) := by
  induction n with
  | zero => exact h
  | succ _ ih => exact isClosed_cbDerivedSet ih

/-- Every accumulation point of a closed image has an accumulation point above it. -/
theorem cbDerivedSet_image_subset (hf : IsClosedMap f) (hc : IsClosed s) :
    cbDerivedSet (f '' s) ⊆ f '' cbDerivedSet s := by
  intro y hy
  let A := s \ f ⁻¹' {y}
  have hs : f '' s \ {y} ⊆ f '' A := by
    rintro _ ⟨⟨x, hx, rfl⟩, h⟩
    exact ⟨x, ⟨hx, h⟩, rfl⟩
  obtain ⟨x, hx, rfl⟩ := closure_minimal (hs.trans <| image_mono (subset_closure (s := A)))
    (hf _ isClosed_closure) hy.2
  exact ⟨x, ⟨closure_minimal sdiff_subset hc hx, closure_mono (show A ⊆ s \ {x} from
    fun _ hz ↦ ⟨hz.1, fun h ↦ hz.2 (congrArg f (mem_singleton_iff.mp h))⟩) hx⟩, rfl⟩

/-- Finite derivatives lift through closed maps. -/
theorem cbDerivedSetIter_image_subset (hf : IsClosedMap f) (hc : IsClosed s) (n : ℕ) :
    cbDerivedSetIter n (f '' s) ⊆ f '' cbDerivedSetIter n s := by
  induction n with
  | zero => exact Subset.rfl
  | succ n ih =>
    exact (cbDerivedSet_mono ih).trans
      (cbDerivedSet_image_subset hf (isClosed_cbDerivedSetIter hc n))

/-- Continuous injections send each finite derivative into the corresponding derivative. -/
theorem mapsTo_cbDerivedSetIter (hf : Continuous f) (hi : Injective f) {u : Set Y}
    (h : MapsTo f s u) (n : ℕ) : MapsTo f (cbDerivedSetIter n s) (cbDerivedSetIter n u) := by
  induction n with
  | zero => exact h
  | succ n ih =>
    intro x hx
    have he : MapsTo f (cbDerivedSetIter n s \ {x}) (cbDerivedSetIter n u \ {f x}) :=
      fun _ hz ↦ ⟨ih hz.1, fun h ↦ hz.2 (hi h)⟩
    exact ⟨ih hx.1, he.closure hf hx.2⟩

/-- A closed subspace mapping onto Y gives injections of all finite derivatives
of Y into the corresponding derivatives of X. -/
theorem nonempty_embedding_cbDerivedSetIter [CompactSpace X] [T2Space Y] (hc : IsClosed s)
    {p : s → Y} (hp : Continuous p) (hs : Surjective p) (n : ℕ) :
    Nonempty ((cbDerivedSetIter n (univ : Set Y)) ↪ (cbDerivedSetIter n (univ : Set X))) := by
  have := isCompact_iff_compactSpace.mp hc.isCompact
  have h := cbDerivedSetIter_image_subset hp.isClosedMap isClosed_univ n
  rw [image_univ, hs.range_eq] at h
  choose g hg he using fun y : cbDerivedSetIter n (univ : Set Y) ↦ h y.property
  have hi := mapsTo_cbDerivedSetIter continuous_subtypeVal
    (Subtype.val_injective (p := (· ∈ s))) (mapsTo_univ _ univ) n
  exact ⟨⟨fun y ↦ ⟨(g y).val, hi (hg y)⟩, fun y z hyz ↦
    Subtype.ext ((he y).symm.trans ((congrArg p (Subtype.ext
      (congrArg (fun x : cbDerivedSetIter n (univ : Set X) ↦ x.val) hyz))).trans (he z)))⟩⟩

end TopologyByExample
