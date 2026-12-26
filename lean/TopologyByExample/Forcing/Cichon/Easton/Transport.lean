/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cichon.Easton.Cover

/-!
# Transport of short sequence preservation through a ccc forcing

A set in a generic extension injects into an ordinal of the ground
model. Encode a sequence by composing with that injection, descend
the resulting sequence of ordinals and then decode.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.Reflection.ShortSequences

open TransitiveModel ZFSet

variable {M N : CTM.{u}} {P : ForcingPoset M.carrier} {G : Set ZFSet.{u}}
  {κ : ZFSet.{u}}

/-- A common generic for a forcing ccc in the larger model preserves
the absence of new short sequences between the two models. -/
theorem over (h : ShortSequences M.carrier N.carrier κ) (ho : κ.IsOrdinal)
    (hw : omega ∈ κ) (hp : HasCCC N.carrier (P.over h.subset))
    (hg : IsGeneric (P.over h.subset) G) :
    ShortSequences (M.extend P hg.ground).carrier (N.extend _ hg).carrier κ := by
  have hs : (M.extend P hg.ground).carrier ⊆ (N.extend _ hg).carrier :=
    genericExtension_subset_over h.subset P G
  refine ⟨hg.ground.base_subset h.bound, hs, ?_⟩
  intro δ X f hd hx hf hu
  have hδ := hg.ground.base_subset (TransitiveModel.trans h.bound hd)
  obtain ⟨θ, hθ, ht, hsurj⟩ := TransitiveModel.choice hx
  have hm := (isOrdinal_mem_genericExtension_iff hg.ground ht).mp hθ
  obtain ⟨e, he, hv, hi⟩ := hasInjectionIn_of_hasSurjectionIn hx hθ hsurj
  let g := compFunc δ X θ f e
  have hg' : g ∈ (M.extend P hg.ground).carrier := h.ground_sequence ho hw hp hg hd hm
    (compFunc_mem (hs hδ) (hs hx) (hs hθ) hf (hs he)) (isFunc_compFunc hu hv)
  have heq : f = compFunc δ θ X g (invFunc X θ e) := by
    ext z
    constructor
    · intro hz
      obtain ⟨i, hii, x, hxi, rfl⟩ := mem_prod.mp (hu.1 hz)
      obtain ⟨j, hj, -⟩ := hv.2 x hxi
      have hjθ := (pair_mem_prod.mp (hv.1 hj)).2
      exact pair_mem_compFunc.mpr ⟨hii, hxi, j, hjθ,
        pair_mem_compFunc.mpr ⟨hii, hjθ, x, hxi, hz, hj⟩,
        pair_mem_invFunc.mpr ⟨hxi, hjθ, hj⟩⟩
    · intro hz
      obtain ⟨-, i, -, j, hj, x, hxi, rfl, hij, hjx⟩ := mem_sep.mp hz
      obtain ⟨-, -, y, hy, hiy, hyj⟩ := pair_mem_compFunc.mp hij
      obtain rfl := hi x hxi y hy j hj (pair_mem_invFunc.mp hjx).2.2 hyj
      exact hiy
  exact heq.symm ▸ compFunc_mem hδ hθ hx hg' (invFunc_mem hx hθ he)

end TopologyByExample.Forcing.Reflection.ShortSequences
