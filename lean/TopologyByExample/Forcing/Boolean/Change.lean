/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Boolean.Cardinals
public import Mathlib.Order.Hom.CompleteLattice

/-!
# Change of presentation for Boolean cardinal computations

Surjectivity on the names being covered is essential. A complete
embedding alone may add new challenges and invalidate an alleged cover.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing

universe u v w

namespace BooleanRelation

open Cardinal Set

variable {B : Type u} {C : Type v} [CompleteBooleanAlgebra B] [CompleteBooleanAlgebra C]
  {X Y X' Y' : Type w} {κ : Cardinal.{w}}
  {R : X → Y → B} {S : X' → Y' → C}

theorem map_covers (e : CompleteLatticeHom B C) (f : X → X') (g : Y → Y')
    (hf : Function.Surjective f) (hr : ∀ x y, e (R x y) = S (f x) (g y)) (s : Set Y) :
    e (covers R s) = covers S (g '' s) := by
  unfold covers
  rw [← hf.iInf_comp (fun x => ⨆ y ∈ g '' s, S x y)]
  simp only [map_iInf, map_iSup, hr, iSup_image]

/-- Change Boolean algebra, reindexing both sorts of names. -/
theorem Minimum.map (h : Minimum R κ) (e : CompleteLatticeHom B C)
    (f : X → X') (g : Y → Y') (hf : Function.Surjective f) (hg : Function.Bijective g)
    (hr : ∀ x y, e (R x y) = S (f x) (g y)) : Minimum S κ := by
  constructor
  · obtain ⟨s, hs, he⟩ := h.upper
    exact ⟨_, mk_image_le.trans hs, (map_covers e f g hf hr s).symm.trans
      ((congrArg e he).trans (map_top e))⟩
  · intro s hs
    have hl := h.lower (g ⁻¹' s) ((mk_preimage_of_injective g s hg.1).trans_lt hs)
    have he := map_covers e f g hf hr (g ⁻¹' s)
    rwa [image_preimage_eq _ hg.2, hl, map_bot, eq_comm] at he

end BooleanRelation

end TopologyByExample.Forcing
