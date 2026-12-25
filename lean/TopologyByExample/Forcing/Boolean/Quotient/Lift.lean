/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Boolean.Quotient.Generic
public import TopologyByExample.Forcing.Boolean.Embedding.Composition

/-!
# Complete embeddings above a fixed generic

For a tower of three forcings, fix a generic for the first. The second
embedding restricts to the surviving conditions. To see that it still
has reductions, first choose a full generic through the condition in
question. Its middle filter contains a reduction. Every surviving
refinement of that reduction lies in some middle filter above the same
first generic, and the original condition survives over this new filter.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.CompleteEmbedding

variable {M : CTM.{u}} {P Q R : ForcingPoset M.carrier}
  (j : CompleteEmbedding Q R) (i : CompleteEmbedding P Q)
  {G H K : Set ZFSet.{u}} (hG : IsGeneric P G) {x y z : ZFSet.{u}}

theorem quotient_preimage_generic (hK : IsGeneric ((j.comp i).quotient hG) K) :
    IsGeneric (i.quotient hG) (j.preimage K) := by
  obtain ⟨hk, he⟩ := ((j.comp i).quotient_generic_iff hG).mp hK
  rw [preimage_comp] at he
  exact (i.quotient_generic_iff hG).mpr ⟨j.preimage_isGeneric hk, he⟩

theorem quotient_generic_of_preimage (hK : IsGeneric R K)
    (hH : IsGeneric (i.quotient hG) (j.preimage K)) :
    IsGeneric ((j.comp i).quotient hG) K := by
  refine ((j.comp i).quotient_generic_iff hG).mpr ⟨hK, ?_⟩
  rw [preimage_comp]
  exact i.preimage_of_quotient hG hH

theorem quotient_maps (hx : x ∈ (i.quotient hG).P) :
    apply j.fn x ∈ ((j.comp i).quotient hG).P := by
  obtain ⟨H, hH, he, hxH⟩ := (i.mem_quotient_iff_exists hG).mp hx
  obtain ⟨K, hK, hk⟩ := j.exists_generic_over hH
  have h : IsGeneric (i.quotient hG) (j.preimage K) := hk.symm ▸
    (i.quotient_generic_iff hG).mpr ⟨hH, he⟩
  have hxK : x ∈ j.preimage K := hk.symm ▸ hxH
  exact (j.quotient_generic_of_preimage i hG hK h).subset hxK.2

theorem quotient_compat_of_apply (hx : x ∈ (i.quotient hG).P)
    (hy : y ∈ (i.quotient hG).P)
    (hc : ((j.comp i).quotient hG).Compat (apply j.fn x) (apply j.fn y)) :
    (i.quotient hG).Compat x y := by
  obtain ⟨r, hr, hrx, hry⟩ := hc
  obtain ⟨K, hK, hrK⟩ := exists_generic (M.extend P hG) ((j.comp i).quotient hG) hr
  exact (j.quotient_preimage_generic i hG hK).toIsFilter.compat
    ⟨((i.mem_quotient hG).mp hx).1, hK.upward hrK hrx.mem_right hrx⟩
    ⟨((i.mem_quotient hG).mp hy).1, hK.upward hrK hry.mem_right hry⟩

theorem quotient_compat_of_reduces (hx : x ∈ (i.quotient hG).P) (h : j.Reduces x z) :
    ((j.comp i).quotient hG).Compat (apply j.fn x) z := by
  obtain ⟨H, hH, he, hxH⟩ := (i.mem_quotient_iff_exists hG).mp hx
  have hz : z ∈ (j.quotient hH).P := (j.mem_quotientSet_iff_reduces hH).mpr ⟨x, hxH, h⟩
  obtain ⟨K, hK, hk, hzK⟩ := (j.mem_quotient_iff_exists hH).mp hz
  have h' : IsGeneric (i.quotient hG) (j.preimage K) := hk.symm ▸
    (i.quotient_generic_iff hG).mpr ⟨hH, he⟩
  have hxK : x ∈ j.preimage K := hk.symm ▸ hxH
  exact (j.quotient_generic_of_preimage i hG hK h').toIsFilter.compat hxK.2 hzK

theorem quotient_reduction (hz : z ∈ ((j.comp i).quotient hG).P) :
    ∃ x ∈ (i.quotient hG).P, ∀ y ∈ (i.quotient hG).P, (i.quotient hG).Le y x →
      ((j.comp i).quotient hG).Compat (apply j.fn y) z := by
  obtain ⟨K, hK, he, hzK⟩ := ((j.comp i).mem_quotient_iff_exists hG).mp hz
  obtain ⟨x, hx, hred⟩ := (j.mem_quotientSet_iff_reduces (j.preimage_isGeneric hK)).mp
    (j.subset_quotient hK hzK)
  have h := ((j.comp i).quotient_generic_iff hG).mpr ⟨hK, he⟩
  exact ⟨x, (j.quotient_preimage_generic i hG h).subset hx, fun y hy hyx ↦
    j.quotient_compat_of_reduces i hG hy (hred.mono ((i.quotient_le_iff hG).mp hyx).2)⟩

end TopologyByExample.Forcing.CompleteEmbedding
