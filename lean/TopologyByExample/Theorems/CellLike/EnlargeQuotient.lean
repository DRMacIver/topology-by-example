/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CellLike.EnlargeRelation
public import TopologyByExample.Theorems.ShoreSets.Quotient

/-!
# The quotient extending a cell-like map

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.CellLike

open Set Topology TopologicalSpace Function

namespace Enlarge

variable {X Y Z : Type*} [TopologicalSpace X] [TopologicalSpace Y] [TopologicalSpace Z]
  {e : X → Z} {f : X → Y}

/-- The graph consists of the diagonal and a compact image of the original kernel. -/
theorem closed_graph [CompactSpace X] [T2Space Y] [T2Space Z]
    (he : Continuous e) (hf : Continuous f) : IsClosed {p : Z × Z | Rel e f p.1 p.2} := by
  let K := {p : X × X | f p.1 = f p.2}
  have hk : IsClosed K := isClosed_eq (hf.comp continuous_fst) (hf.comp continuous_snd)
  have hh : {p : Z × Z | Rel e f p.1 p.2} = diagonal Z ∪ Prod.map e e '' K := by
    ext ⟨a, b⟩
    constructor
    · rintro (h | ⟨x, y, rfl, rfl, h⟩)
      · exact Or.inl h
      · exact Or.inr ⟨(x, y), h, rfl⟩
    · rintro (h | ⟨⟨x, y⟩, h, heq⟩)
      · exact Or.inl h
      · exact Or.inr ⟨x, y, congrArg Prod.fst heq, congrArg Prod.snd heq, h⟩
  rw [hh]
  exact isClosed_diagonal.union (hk.isCompact.image (he.prodMap he)).isClosed

theorem metrizable [CompactSpace X] [T2Space Y] [CompactSpace Z] [MetrizableSpace Z]
    (he : IsEmbedding e) (hf : Continuous f) : MetrizableSpace (Target he.injective f) :=
  metrizable_quotient_of_closed_graph _ (closed_graph he.continuous hf)

/-- The original range embeds in the quotient by sending a value to the class of its fibre. -/
def includeRange (he : Injective e) (hs : Surjective f) (y : Y) : Target he f :=
  collapse he f (e (surjInv hs y))

omit [TopologicalSpace X] [TopologicalSpace Y] [TopologicalSpace Z] in
theorem includeRange_apply (he : Injective e) (hs : Surjective f) (x : X) :
    includeRange he hs (f x) = collapse he f (e x) :=
  (original he _ _).mpr (surjInv_eq hs _)

theorem embedding [CompactSpace X] [CompactSpace Y] [T2Space Y]
    [CompactSpace Z] [MetrizableSpace Z] (he : IsEmbedding e) (hf : Continuous f)
    (hs : Surjective f) : IsClosedEmbedding (includeRange he.injective hs) := by
  have := metrizable he hf
  have hc : Continuous (includeRange he.injective hs) := by
    apply (hf.isClosedMap.isQuotientMap hf hs).continuous_iff.mpr
    rw [show includeRange he.injective hs ∘ f = collapse he.injective f ∘ e from
      funext (includeRange_apply he.injective hs)]
    exact continuous_quotient_mk'.comp he.continuous
  refine hc.isClosedEmbedding ?_
  intro a b h
  have h' := (original he.injective (surjInv hs a) (surjInv hs b)).mp h
  rwa [surjInv_eq hs, surjInv_eq hs] at h'

theorem cellMap (he : IsEmbedding e) (hf : CellMap f) : CellMap (collapse he.injective f) := by
  refine ⟨continuous_quotient_mk', Quotient.mk_surjective, ?_⟩
  intro y
  obtain ⟨z, rfl⟩ := (show Surjective (collapse he.injective f) from Quotient.mk_surjective) y
  by_cases h : z ∈ range e
  · obtain ⟨x, rfl⟩ := h
    rw [original_fibre]
    exact (hf.2.2 (f x)).of_homeomorph (he.homeomorphImage _).symm
  · rw [outside_fibre he.injective h]
    exact Compactum.of_subsingleton

end Enlarge

end TopologyByExample.CellLike
