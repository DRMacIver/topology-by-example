/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.PointwisePermCentralizer
public import Mathlib.Data.Set.Card

/-!
# Finite double centralizers of finitary permutations

The union of finitely many finite supports bounds the supports of all
elements of the double centralizer. Only finitely many permutations act
inside a given finite set.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.PointwisePerm

namespace Data

variable (d : Data)

/-- Permutations confined to a fixed part of the ground set. -/
def confined (S : Set d.I) := {g : d.Space | moved (d.act g) ⊆ S}

theorem finite_confined {S : Set d.I} (h : S.Finite) : (d.confined S).Finite := by
  have := h.to_subtype
  have maps (g : d.confined S) (x : S) : d.act g.val x.val ∈ S := by
    by_cases hx : d.act g.val x.val = x.val
    · exact hx.symm ▸ x.property
    exact g.property (image_moved hx)
  let f (g : d.confined S) (x : S) : S := ⟨_, maps g x⟩
  have hi : Function.Injective f := by
    intro g g' hgg
    apply Subtype.ext
    apply d.act_injective
    ext x
    by_cases hx : x ∈ S
    · exact congrArg Subtype.val (congrFun hgg ⟨x, hx⟩)
    exact (show d.act g.val x = x from not_not.mp (fun e ↦ hx (g.property e))).trans
      (show d.act g'.val x = x from not_not.mp (fun e ↦ hx (g'.property e))).symm
  exact finite_coe_iff.mp (_root_.Finite.of_injective f hi)

/-- The centralizer of a set of permutations. -/
def commutant (A : Set d.Space) := {g : d.Space | ∀ f ∈ A, g ∈ d.central f}

theorem finite_double {A : Set d.Space} (ha : A.Finite) (hf : A ⊆ d.finitePart) :
    (d.commutant (d.commutant A)).Finite := by
  have h : (⋃ f ∈ A, moved (d.act f)).Finite :=
    ha.biUnion (fun f ha ↦ hf ha)
  refine (d.finite_confined h).subset ?_
  intro g hg
  change moved (d.act g) ⊆ _
  rw [← h.coe_toFinset, ← d.central_iff]
  intro s hs
  have hc : s ∈ d.commutant A := by
    intro f hfa
    apply (d.central_iff _ h.toFinset).mpr _ hs
    rw [h.coe_toFinset]
    exact fun x hx ↦ mem_biUnion hfa hx
  exact (show g * s = s * g from hg s hc).symm

end Data

end TopologyByExample.PointwisePerm
