/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Boolean.Quotient.Lift

/-!
# The induced embedding of quotient forcings

Restrict the old function graph to the surviving domain. This is an
internal function in the intermediate model. It preserves complete
embeddings, dense range and the pullback of generic filters.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CompleteEmbedding

variable {M : CTM.{u}} {P Q R : ForcingPoset M.carrier}
  (j : CompleteEmbedding Q R) (i : CompleteEmbedding P Q)
  {G K : Set ZFSet.{u}} (hG : IsGeneric P G) {x : ZFSet.{u}}

theorem apply_quotient_restrict (hx : x ∈ (i.quotient hG).P) :
    apply (restrict j.fn (i.quotient hG).P) x = apply j.fn x :=
  apply_restrict (isFunction_of_isFunc j.isFunc)
    ((dom_eq_of_isFunc j.isFunc).symm ▸ ((i.mem_quotient hG).mp hx).1) hx

/-- Along a tower `P → Q → R`, the map `Q/G → R/G` in `M[G]`. -/
def quotientEmbedding : CompleteEmbedding (i.quotient hG) ((j.comp i).quotient hG) where
  fn := restrict j.fn (i.quotient hG).P
  fn_mem := restrict_mem (subset_genericExtension P hG.one_mem j.fn_mem) (i.quotient hG).P_mem
  isFunc := by
    constructor
    · intro t ht
      obtain ⟨h, x, hx, y, rfl⟩ := mem_restrict.mp ht
      have hy := j.quotient_maps i hG hx
      rw [apply_eq_of_mem (isFunction_of_isFunc j.isFunc) h] at hy
      exact ZFSet.pair_mem_prod.mpr ⟨hx, hy⟩
    · intro x hx
      refine ⟨_, pair_mem_restrict.mpr ⟨j.graph_pair ((i.mem_quotient hG).mp hx).1, hx⟩, ?_⟩
      intro y hy
      exact (apply_eq_of_mem (isFunction_of_isFunc j.isFunc) (pair_mem_restrict.mp hy).1).symm
  map_one := (j.apply_quotient_restrict i hG (i.quotient hG).one_mem_P).trans j.map_one
  mono := by
    intro x hx y hy hxy
    rw [j.apply_quotient_restrict i hG hx, j.apply_quotient_restrict i hG hy,
      (j.comp i).quotient_le_iff]
    have h := ((i.quotient_le_iff hG).mp hxy).2
    exact ⟨j.quotient_maps i hG hx, j.mono _ h.mem_left _ h.mem_right h⟩
  incompat := by
    intro x hx y hy hxy
    rw [j.apply_quotient_restrict i hG hx, j.apply_quotient_restrict i hG hy]
    exact fun h ↦ hxy (j.quotient_compat_of_apply i hG hx hy h)
  reduction := by
    intro z hz
    obtain ⟨x, hx, h⟩ := j.quotient_reduction i hG hz
    refine ⟨x, hx, fun y hy hyx ↦ ?_⟩
    rw [j.apply_quotient_restrict i hG hy]
    exact h y hy hyx

theorem quotientEmbedding_apply (hx : x ∈ (i.quotient hG).P) :
    apply (j.quotientEmbedding i hG).fn x = apply j.fn x :=
  j.apply_quotient_restrict i hG hx

theorem quotientEmbedding_preimage (hK : IsGeneric ((j.comp i).quotient hG) K) :
    (j.quotientEmbedding i hG).preimage K = j.preimage K := by
  ext x
  have hs := (j.quotient_preimage_generic i hG hK).subset
  constructor
  · rintro ⟨hx, hxK⟩
    rw [j.quotientEmbedding_apply i hG hx] at hxK
    exact ⟨((i.mem_quotient hG).mp hx).1, hxK⟩
  · intro hx
    refine ⟨hs hx, ?_⟩
    rw [j.quotientEmbedding_apply i hG (hs hx)]
    exact hx.2

variable {j}

theorem Dense.quotientEmbedding (hj : j.Dense) (i : CompleteEmbedding P Q)
    (hG : IsGeneric P G) : (j.quotientEmbedding i hG).Dense := by
  intro r hr
  obtain ⟨K, hK, he, hrK⟩ := ((j.comp i).mem_quotient_iff_exists hG).mp hr
  have hk := ((j.comp i).quotient_generic_iff hG).mpr ⟨hK, he⟩
  have hr' : r ∈ j.push (j.preimage K) := (hj.push_preimage hK).symm ▸ hrK
  obtain ⟨x, hx, hxr⟩ := hr'
  have hx' := (j.quotient_preimage_generic i hG hk).subset hx
  refine ⟨x, hx', ?_⟩
  rw [j.quotientEmbedding_apply i hG hx', (j.comp i).quotient_le_iff]
  exact ⟨j.quotient_maps i hG hx', hxr⟩

end TopologyByExample.Forcing.CompleteEmbedding
