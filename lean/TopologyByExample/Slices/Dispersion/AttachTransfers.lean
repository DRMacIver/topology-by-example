/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Slices.Dispersion.AttachTail
public import TopologyByExample.Slices.Dispersion.TailStructure
public import TopologyByExample.Theorems.LocalHomotopy
import all TopologyByExample.Theorems.LocalHomotopy
import all TopologyByExample.Theorems.PolishSpacesOperators

/-!
# Semilocal contractibility and punctures after attachment

A homotopy equivalence suffices for the semilocal assertion since contractions
are allowed to leave the neighbourhood. In the cut point argument the two
punctured pieces retain a common point on the seam.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Filter Topology Function ContinuousMap

namespace TopologyByExample.Pilot

open PilotTail LocalHomotopy PolishSpaces

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- Pull back a neighbourhood and concatenate the homotopy inverse law with
the given contraction. -/
theorem semiContractible_of_homotopyEquiv (e : X ≃ₕ Y) (h : SemiContractible Y) :
    SemiContractible X := by
  intro x
  obtain ⟨s, hs, hn⟩ := h (e x)
  let U := e ⁻¹' s
  let r : C(U, s) := ⟨fun y ↦ ⟨e y.val, y.property⟩,
    (e.toFun.continuous.comp continuous_subtypeVal).subtype_mk _⟩
  obtain ⟨z, hz⟩ := (hn.comp_right e.invFun).comp_left r
  refine ⟨U, e.toFun.continuous.continuousAt.preimage_mem_nhds hs, z, Homotopic.trans ?_ hz⟩
  exact e.left_inv.symm.comp (Homotopic.refl (⟨Subtype.val, continuous_subtypeVal⟩ : C(U, X)))

namespace Attach

variable {S : Set X}

/-- The attachment over an arbitrary subset preserves both semilocal signs. -/
theorem semiContractible_iff :
    SemiContractible (Attach S Space.vertex) ↔ SemiContractible X :=
  ⟨semiContractible_of_homotopyEquiv (homotopyEquiv S).symm,
    semiContractible_of_homotopyEquiv (homotopyEquiv S)⟩

/-- The finite-support factor leaves countable dimension unchanged. -/
theorem countableDimensional_iff :
    CountableDimensionalSpace (Attach S Space.vertex) ↔ CountableDimensionalSpace X := by
  constructor
  · intro h
    exact countableDimensionalSpace_of_isEmbedding
      (embedding_base (S := S) (a := Space.vertex))
  · intro h
    have := PilotTail.countableDimensionalSpace
    have := prod_countableDimensional (X := X) (Y := Space)
    exact countableDimensionalSpace_of_isEmbedding IsEmbedding.subtypeVal

/-- Attaching a product along a nondegenerate preconnected set introduces no cuts. -/
theorem preconnected_puncture [PreconnectedSpace X] [PreconnectedSpace Y] [Nontrivial Y]
    (a : Y) (hX : ∀ x : X, IsPreconnected ({x}ᶜ : Set X))
    (hc : IsPreconnected S) (hs : S.Nontrivial) (p : Attach S a) :
    IsPreconnected ({p}ᶜ : Set (Attach S a)) := by
  obtain ⟨x, hx, hn⟩ := hs.exists_ne (proj p)
  obtain ⟨y, hy⟩ := exists_ne a
  have hp := isPreconnected_prod_diff_singleton hc isPreconnected_univ
    (hs.exists_ne x).choose_spec.1 hx (hs.exists_ne x).choose_spec.2
    (mem_univ y) (mem_univ a) hy p.val
  let g (b : X) := (b, a)
  let V := {b : X | g b ≠ p.val}
  have hv : IsPreconnected V := by
    by_cases h : a = p.val.2
    · have he : V = {proj p}ᶜ := by
        ext z
        exact not_congr ⟨fun e ↦ congrArg Prod.fst e, fun e ↦ Prod.ext e h⟩
      rw [he]
      exact hX _
    · have he : V = univ := eq_univ_of_forall (fun _ e ↦ h (congrArg Prod.snd e))
      rw [he]
      exact isPreconnected_univ
  have he : Subtype.val '' ({p}ᶜ : Set (Attach S a)) =
      g '' V ∪ ((S ×ˢ univ) \ {p.val}) := by
    ext z
    constructor
    · rintro ⟨⟨⟨b, t⟩, hb | rfl⟩, h, rfl⟩
      · exact Or.inr ⟨⟨hb, trivial⟩, fun e ↦ h (Subtype.ext e)⟩
      · exact Or.inl ⟨b, fun e ↦ h (Subtype.ext e), rfl⟩
    · rintro (⟨b, hb, rfl⟩ | ⟨⟨hb, _⟩, hn⟩)
      · exact ⟨base S a b, fun e ↦ hb (congrArg Subtype.val e), rfl⟩
      · exact ⟨⟨z, Or.inl hb⟩, fun e ↦ hn (congrArg Subtype.val e), rfl⟩
  have hi : IsInducing (Subtype.val : Attach S a → X × Y) := IsEmbedding.subtypeVal.isInducing
  apply hi.isPreconnected_image.mp
  rw [he]
  have hne : g x ≠ p.val := fun e ↦ hn (congrArg Prod.fst e)
  exact (hv.image g (continuous_id.prodMk continuous_const).continuousOn).union (g x)
    (mem_image_of_mem g hne) ⟨⟨hx, trivial⟩, hne⟩ hp

/-- The repaired attachment does not introduce a cut point. -/
theorem not_hasCutPoint [PreconnectedSpace X] (hX : ∀ x : X, IsPreconnected ({x}ᶜ : Set X))
    (hc : IsPreconnected S) (hs : S.Nontrivial) : ¬HasCutPoint (Attach S Space.vertex) := by
  intro h
  have := PilotTail.contractibleSpace
  have : Nontrivial Space := ⟨Space.vertex, Space.pt Classical.ofNonempty, by simp⟩
  obtain ⟨p, hp⟩ := h.exists_point
  exact hp (preconnected_puncture _ hX hc hs p)

end Attach

end TopologyByExample.Pilot
