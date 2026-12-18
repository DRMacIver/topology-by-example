/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PrivatePaths
public import TopologyByExample.Theorems.GenericPoints

/-!
# A star over the private extension

A new root has a least neighbourhood consisting of itself and the first leaf
of every original point. Each original point is joined to the root through
this common leaf, while the second leaf keeps the root neighbourhood regular open.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Topology TopologicalSpace

namespace TopologyByExample

/-- A private extension with a common root. -/
inductive PrivateStar (X : Type*)
  /-- The common root. -/
  | root
  /-- A point of the private extension. -/
  | point (z : PrivateExtension X)

namespace PrivateStar

open PrivateExtension

variable {X : Type*}

/-- The least neighbourhood of the root. -/
def rays : Set (PrivateStar X) := insert root (range fun x : X ↦ point (leaf x true))

instance : Nonempty (PrivateStar X) := ⟨root⟩

instance [Countable X] : Countable (PrivateStar X) := by
  let f : PrivateStar X → Option (PrivateExtension X)
    | root => none
    | point z => some z
  apply Function.Injective.countable (f := f)
  rintro (_ | _) (_ | _) h <;> simp_all [f]

variable [TopologicalSpace X]

instance : TopologicalSpace (PrivateStar X) where
  IsOpen U := IsOpen (point ⁻¹' U) ∧ (root ∈ U → ∀ x, point (leaf x true) ∈ U)
  isOpen_univ := ⟨isOpen_univ, fun _ _ ↦ trivial⟩
  isOpen_inter _ _ h k := ⟨h.1.inter k.1, fun hx x ↦ ⟨h.2 hx.1 x, k.2 hx.2 x⟩⟩
  isOpen_sUnion F h := by
    constructor
    · rw [preimage_sUnion]
      exact isOpen_biUnion fun U hu ↦ (h U hu).1
    rintro ⟨U, hu, hx⟩ x
    exact ⟨U, hu, (h U hu).2 hx x⟩

/-- The private extension is open in the star. -/
theorem open_point {U : Set (PrivateExtension X)} (h : IsOpen U) : IsOpen (point '' U) := by
  constructor
  · rwa [preimage_image_eq _ (show Function.Injective (point (X := X)) from
      fun _ _ e ↦ point.inj e)]
  simp

/-- The inclusion of the private extension is an open embedding. -/
theorem embedding : IsOpenEmbedding (point : PrivateExtension X → PrivateStar X) := by
  exact IsOpenEmbedding.of_continuous_injective_isOpenMap
    (continuous_def.mpr fun _ h ↦ h.1) (fun _ _ h ↦ point.inj h) (fun _ h ↦ open_point h)

/-- The original space is closed in the star. -/
theorem base_embedding : IsClosedEmbedding (point ∘ base : X → PrivateStar X) := by
  refine ⟨embedding.isEmbedding.comp PrivateExtension.embedding.isEmbedding,
    isOpen_compl_iff.mp ⟨⟨?_, ?_⟩, ?_⟩⟩
  · convert isOpen_empty (X := X) using 1
    ext
    simp
  · simp
  simp

/-- The least root neighbourhood is open. -/
theorem open_rays : IsOpen (rays (X := X)) := by
  refine ⟨⟨?_, ?_⟩, fun _ x ↦ Or.inr ⟨x, rfl⟩⟩
  · convert isOpen_empty (X := X) using 1
    ext
    simp [rays]
  simp [rays]

/-- All neighbourhoods of the root include its rays. -/
theorem rays_subset {U : Set (PrivateStar X)} (ho : IsOpen U) (hr : root ∈ U) : rays ⊆ U := by
  rintro _ (rfl | ⟨x, rfl⟩)
  · exact hr
  exact ho.2 hr x

/-- Each leaf is isolated. -/
theorem open_singleton (x : X) (i : Bool) : IsOpen {point (leaf x i)} := by
  simpa using open_point (open_leaf x i)

end PrivateStar
end TopologyByExample
