/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Boolean.Extension
public import TopologyByExample.Forcing.Boolean.Joint.ForcingDiagram

/-!
# Changing presentations throughout a diagram

A commuting family of dense maps identifies every vertex extension
simultaneously. This preserves statements comparing two incomparable
extensions as well as their separate first-order theories.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing

universe u

universe v

namespace ForcingDiagram

variable {I : Type v} [Preorder I] {M : CTM.{u}}

/-- A natural family of dense embeddings, including the common target. -/
structure DenseMap (D E : ForcingDiagram M I) where
  /-- The ambient dense embedding. -/
  full : CompleteEmbedding D.full E.full
  /-- The component at each vertex. -/
  app : ∀ i, CompleteEmbedding (D.obj i) (E.obj i)
  /-- The ambient component has dense image. -/
  dense : full.Dense
  /-- Each vertex map has dense image. -/
  dense_app : ∀ i, (app i).Dense
  /-- The square at an edge commutes. -/
  naturality : ∀ {i j : I} (h : i ≤ j), (E.map h).comp (app i) = (app j).comp (D.map h)
  /-- The square with the ambient order commutes. -/
  comm : ∀ i, (E.incl i).comp (app i) = full.comp (D.incl i)

namespace DenseMap

variable {D E : ForcingDiagram M I} (f : DenseMap D E) {G H : Set ZFSet.{u}}

theorem preimage (i : I) (H : Set ZFSet.{u}) :
    (f.app i).preimage (E.part H i) = D.part (f.full.preimage H) i := by
  rw [part, part, ← CompleteEmbedding.preimage_comp, f.comm, CompleteEmbedding.preimage_comp]

theorem push (i : I) (hg : IsGeneric D.full G) :
    (f.app i).push (D.part G i) = E.part (f.full.push G) i := by
  have h := f.preimage i (f.full.push G)
  rw [f.dense.preimage_push hg] at h
  rw [← h]
  exact (f.dense_app i).push_preimage ((E.incl i).preimage_isGeneric (f.dense.push_isGeneric hg))

theorem models (hh : IsGeneric E.full H) :
    D.model (f.full.preimage_isGeneric hh) = E.model hh := by
  funext i
  apply CTM.eq_of_carrier_eq
  change genericExtension _ _ (D.part _ _) = _
  rw [← f.preimage]
  exact (f.dense_app i).extension_preimage ((E.incl i).preimage_isGeneric hh)

theorem models_push (hg : IsGeneric D.full G) :
    E.model (f.dense.push_isGeneric hg) = D.model hg := by
  funext i
  apply CTM.eq_of_carrier_eq
  change genericExtension _ _ (E.part _ _) = _
  rw [← f.push i hg]
  exact (f.dense_app i).extension_push ((D.incl i).preimage_isGeneric hg)

include f in
theorem forall_iff (φ : CTM.{u} → (I → CTM.{u}) → Prop) :
    (∀ G, ∀ hg : IsGeneric D.full G, φ (M.extend D.full hg) (D.model hg)) ↔
      ∀ H, ∀ hh : IsGeneric E.full H, φ (M.extend E.full hh) (E.model hh) := by
  constructor
  · intro h H hh
    rw [← f.models hh, ← f.dense.extend_preimage hh]
    exact h _ _
  · intro h G hg
    rw [← f.models_push hg, ← f.dense.extend_push hg]
    exact h _ _

include f in
theorem ccc_iff : E.CCC ↔ D.CCC := f.dense.hasCCC_iff

end DenseMap

end ForcingDiagram

end TopologyByExample.Forcing
