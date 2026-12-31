/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PathsWithoutSequences
public import TopologyByExample.Theorems.SubmaximalAspherical
import TopologyByExample.Theorems.SparseTwin012

/-!
# Higher homotopy of T₁⁄₂ spaces without injective convergent sequences

Two based cubes have their images in a common finite subspace.
The finite T₁⁄₂ theorem identifies the classes there, so the inclusion
identifies them in the whole space.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set

namespace TopologyByExample.THalfSpace

variable {X : Type*} [TopologicalSpace X]

/-- All higher homotopy groups of a T₁⁄₂ space without converging injections vanish. -/
theorem aspherical_of_no_sequence (h : THalfSpace X)
    (hs : ¬ HasNontrivialConvergentSequence X) : AsphericalSpace X := by
  refine ⟨fun x n hn ↦ ⟨fun a b ↦ Quotient.inductionOn₂ a b fun p q ↦ ?_⟩⟩
  let K := insert x (range p.val ∪ range q.val)
  have hp := finite_range_of_seqCompact_of_no_injective_sequence p.val.continuous hs
  have hq := finite_range_of_seqCompact_of_no_injective_sequence q.val.continuous hs
  have : Finite K := (hp.union hq).insert x
  let y : K := ⟨x, mem_insert _ _⟩
  let lift (r : GenLoop (Fin n) X x) (hr : range r.val ⊆ K) : GenLoop (Fin n) K y :=
    ⟨⟨_, r.val.continuous.codRestrict (fun t ↦ hr (mem_range_self t))⟩,
      fun t ht ↦ Subtype.ext (r.property t ht)⟩
  have hk : THalfSpace K := h.of_injective Subtype.val_injective continuous_subtypeVal
  have he := hk.aspherical.out y n hn
  exact congrArg (homotopyGroupMap (N := Fin n) (ContinuousMap.subtypeVal K) y)
    (he.elim ⟦lift p (subset_union_left.trans (subset_insert _ _))⟧
      ⟦lift q (subset_union_right.trans (subset_insert _ _))⟧)

end TopologyByExample.THalfSpace
