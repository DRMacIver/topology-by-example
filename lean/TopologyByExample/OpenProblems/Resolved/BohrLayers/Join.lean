/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.BohrLayers.Pairs

/-!
# Combining the maps along a splitting

Take the direct sum of two pairs of maps inverse up to finite
images. At a given layer, the direct sum respects every higher layer
provided that the map on the second summand does.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Function Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Resolved.BohrLayers

open BohrRank (multiplesOf)

variable {D E : Type} [AddCommGroup D] [AddCommGroup E] {p i : ℕ}
    {L M C : AddSubgroup D} {K N B : AddSubgroup E}

/-- A sum of two homomorphisms written in the original groups. -/
def combine (hc : Split L M C) (hb : Split K N B) (u : C →+ B) (f : M →+ N) : L →+ K :=
  hb.parts.symm.toAddMonoidHom.comp ((u.prodMap f).comp hc.parts.toAddMonoidHom)

theorem combine_apply (hc : Split L M C) (hb : Split K N B)
    (u : C →+ B) (f : M →+ N) (x : L) :
    combine hc hb u f x = hb.parts.symm (u (hc.parts x).1, f (hc.parts x).2) := rfl

theorem combine_almost (hc : Split L M C) (hb : Split K N B)
    {u : C →+ B} {v : B →+ C} {f : M →+ N} {g : N →+ M}
    (hu : Almost u v) (hf : Almost f g) : Almost (combine hc hb u f) (combine hb hc v g) := by
  refine ((hu.prod hf).image hc.parts.symm).subset ?_
  rintro _ ⟨x, rfl⟩
  let y := hc.parts x
  refine ⟨(y.1 - v (u y.1), y.2 - g (f y.2)), ⟨mem_range_self _, mem_range_self _⟩, ?_⟩
  apply hc.parts.injective
  rw [hc.parts.apply_symm_apply, map_sub, combine_apply, hc.parts.apply_symm_apply, combine_apply,
    hb.parts.apply_symm_apply]
  rfl

/-- Preservation of an entire filtration, restricted to a pair of subgroups. -/
def Respects (p : ℕ) {L : AddSubgroup D} {K : AddSubgroup E} (f : L →+ K) :=
  ∀ j (x : L), x.val ∈ layer D p j → (f x).val ∈ layer E p j

theorem combine_respects
    (hc : Split (layer D p i) (layer D p (i + 1)) C)
    (hb : Split (layer E p i) (layer E p (i + 1)) B)
    (u : C →+ B) {f : layer D p (i + 1) →+ layer E p (i + 1)}
    (hf : Respects p f) : Respects p (combine hc hb u f) := by
  intro j x hx
  rcases le_or_gt j i with h | h
  · exact layer_mono h (combine hc hb u f x).property
  let z : layer D p (i + 1) := ⟨x.val, layer_mono h hx⟩
  rw [combine_apply, hc.snd x z.property, map_zero]
  change (0 : B).val + (f z).val ∈ layer E p j
  rw [AddSubgroup.coe_zero, zero_add]
  exact hf j z hx

end TopologyByExample.OpenProblems.Resolved.BohrLayers
