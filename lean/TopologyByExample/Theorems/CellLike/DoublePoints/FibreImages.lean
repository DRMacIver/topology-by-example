/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CellLike.DoublePoints.Wedge
public import TopologyByExample.Theorems.CellLike.DoublePoints.Paired

/-!
# Images of individual and paired fibres

The map p embeds each fibre of f. Whenever two fibres have
overlapping images, they form a wedge at a unique point.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology TopologicalSpace

namespace TopologyByExample.CellLike

open scoped unitInterval

namespace PairedFibres

variable {X Y Z : Type*} {f : X → Y} {p : X → Z} (h : PairedFibres f p)

variable [TopologicalSpace X] [TopologicalSpace Y] [TopologicalSpace Z]
    [CompactSpace X] [T2Space X] [T2Space Y] [MetrizableSpace Z]

include h

omit [T2Space X] in
theorem single (hf : CellMap f) (hp : Continuous p) (y : Y) :
    Compactum (p '' (f ⁻¹' {y})) := by
  let A := f ⁻¹' {y}
  have : CompactSpace A := isCompact_iff_compactSpace.mp
    (isClosed_singleton.preimage hf.1).isCompact
  have hi : Injective (fun x : A ↦ p x.val) :=
    fun x z he ↦ Subtype.ext (h.same
      ((show f x.val = y from x.property).trans (Eq.symm z.property)) he)
  have he := (hp.comp continuous_subtypeVal).isClosedEmbedding hi
  have hu : range (p ∘ (Subtype.val : A → X)) = p '' (f ⁻¹' {y}) := by
    rw [range_comp, Subtype.range_coe]
  rw [← hu]
  exact (hf.2.2 y).of_homeomorph he.isEmbedding.toHomeomorph.symm

theorem pair (hf : CellMap f) (hp : Continuous p) {u v : X} (e : u ≠ v) (ep : p u = p v) :
    Compactum (p '' ((f ⁻¹' {f u}) ∪ (f ⁻¹' {f v}))) := by
  let A := f ⁻¹' {f u}
  let B := f ⁻¹' {f v}
  let W := p '' (A ∪ B)
  have ha : IsClosed A := isClosed_singleton.preimage hf.1
  have hb : IsClosed B := isClosed_singleton.preimage hf.1
  have : CompactSpace A := isCompact_iff_compactSpace.mp ha.isCompact
  have : CompactSpace B := isCompact_iff_compactSpace.mp hb.isCompact
  have : CompactSpace W := isCompact_iff_compactSpace.mp ((ha.union hb).isCompact.image hp)
  let a := fun x : A ↦ (⟨p x.val, x.val, Or.inl x.property, rfl⟩ : W)
  let b := fun y : B ↦ (⟨p y.val, y.val, Or.inr y.property, rfl⟩ : W)
  have ia : Injective a := fun x z he ↦ Subtype.ext (h.same
    ((show f x.val = f u from x.property).trans (Eq.symm z.property)) (congrArg Subtype.val he))
  have ib : Injective b := fun x z he ↦ Subtype.ext (h.same
    ((show f x.val = f v from x.property).trans (Eq.symm z.property)) (congrArg Subtype.val he))
  refine Compactum.wedge (hf.2.2 (f u)) (hf.2.2 (f v))
    ((hp.comp continuous_subtypeVal).subtype_mk _)
    ((hp.comp continuous_subtypeVal).subtype_mk _) ia ib ?_ ⟨u, rfl⟩ ⟨v, rfl⟩ ?_
  · rintro ⟨_, x, hx | hx, rfl⟩
    · exact Or.inl ⟨⟨x, hx⟩, rfl⟩
    · exact Or.inr ⟨⟨x, hx⟩, rfl⟩
  · intro x y
    constructor
    · intro he
      have hp' : p x.val = p y.val := congrArg Subtype.val he
      have hs : x.val ≠ y.val := by
        intro ex
        exact e (h.same (((Eq.symm x.property).trans (congrArg f ex)).trans y.property) ep)
      exact ⟨Subtype.ext (h.unique ⟨_, hs, hp'⟩ ⟨_, e, ep⟩ x.property),
        Subtype.ext (h.unique ⟨_, Ne.symm hs, hp'.symm⟩ ⟨_, Ne.symm e, ep.symm⟩ y.property)⟩
    · rintro ⟨rfl, rfl⟩
      exact Subtype.ext ep

end PairedFibres

end TopologyByExample.CellLike
