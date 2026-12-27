/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PortAdjunctionClosed

/-!
# Neighbourhood retracts and extensors for normal spaces

The two definitions agree for normal T₁ spaces. For extension, attach
the ambient space along the prescribed map and apply a neighbourhood
retraction to the resulting closed copy of the target.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

open Set Topology

namespace TopologyByExample

universe u

/-- Nonempty absolute neighbourhood retract for normal T₁ spaces. -/
def IsNormalANR (Y : Type u) [TopologicalSpace Y] : Prop :=
  NormalSpace Y ∧ T1Space Y ∧ Nonempty Y ∧
    ∀ (Z : Type u) [TopologicalSpace Z] (e : Y → Z),
      NormalSpace Z → T1Space Z → IsClosedEmbedding e →
      ∃ (W : Set Z) (r : W → Y), IsOpen W ∧ range e ⊆ W ∧ Continuous r ∧
        ∀ y : Y, ∀ hy : e y ∈ W, r ⟨e y, hy⟩ = y

/-- Nonempty normal T₁ absolute neighbourhood extensor for normal T₁ spaces. -/
def IsNormalANE (Y : Type u) [TopologicalSpace Y] : Prop :=
  NormalSpace Y ∧ T1Space Y ∧ Nonempty Y ∧
    ∀ {Z X : Type u} [TopologicalSpace Z] [TopologicalSpace X]
      [NormalSpace X] [T1Space X] {e : Z → X}, IsClosedEmbedding e → ∀ f : C(Z, Y),
      ∃ W : Set X, IsOpen W ∧ range e ⊆ W ∧
        ∃ g : C(W, Y), ∀ z : Z, ∀ hz : e z ∈ W, g ⟨e z, hz⟩ = f z

variable {Y : Type u} [TopologicalSpace Y]

open PortAdjunction

/-- An absolute neighbourhood retract for normal T₁ spaces has the
neighbourhood extension property for closed embeddings. -/
theorem IsNormalANR.toANE (h : IsNormalANR Y) : IsNormalANE Y := by
  obtain ⟨hn, ht, hy, hr⟩ := h
  refine ⟨hn, ht, hy, ?_⟩
  intro Z X _ _ _ _ e he f
  let a (_ : Unit) := f ∘ he.isEmbedding.toHomeomorph.symm
  let W := PortAdjunction Unit Y (range e) a
  have ha (b) : Continuous (a b) := f.continuous.comp he.isEmbedding.toHomeomorph.symm.continuous
  have hp (z : Z) : copy (attach := a) () (e z) = spine (f z) := by
    rw [copy_port () (⟨e z, mem_range_self z⟩ : range e)]
    exact congrArg (spine ∘ f) (he.isEmbedding.toHomeomorph.symm_apply_apply z)
  obtain ⟨U, r, ho, hs, hc, hfix⟩ := hr W spine
    (normalSpace_of_continuous he.isClosed_range ha) (t1Space_of_continuous he.isClosed_range ha)
    (isClosedEmbedding_spine_of_continuous he.isClosed_range ha)
  let q : X → W := copy ()
  have hq : Continuous q := continuous_copy ()
  refine ⟨q ⁻¹' U, ho.preimage hq, ?_, ⟨_, hc.comp (hq.restrictPreimage (s := U))⟩, ?_⟩
  · rintro _ ⟨z, rfl⟩
    exact hs ⟨_, (hp z).symm⟩
  intro z hz
  exact (congrArg r (Subtype.ext (hp z) :
    (⟨q (e z), hz⟩ : U) = ⟨spine (f z), hs (mem_range_self _)⟩)).trans (hfix (f z) _)

/-- Apply the neighbourhood extension property to the identity of
a closed embedded copy. -/
theorem IsNormalANE.toANR (h : IsNormalANE Y) : IsNormalANR Y := by
  obtain ⟨hn, ht, hy, he⟩ := h
  refine ⟨hn, ht, hy, fun Z _ e _ _ hi ↦ ?_⟩
  obtain ⟨W, ho, hs, g, hg⟩ := he hi (ContinuousMap.id Y)
  exact ⟨W, g, ho, hs, g.continuous, hg⟩

/-- Equivalence of the retraction and extension definitions for normal T₁ spaces. -/
theorem normalANR_iff_normalANE : IsNormalANR Y ↔ IsNormalANE Y :=
  ⟨IsNormalANR.toANE, IsNormalANE.toANR⟩

end TopologyByExample
