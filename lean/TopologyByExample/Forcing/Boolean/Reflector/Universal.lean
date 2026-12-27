/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Boolean.Embedding.Naturality
public import TopologyByExample.Forcing.Boolean.Reflector.Principal

/-!
# The universal property of the positive completion

A complete embedding into a positive Boolean poset extends uniquely
along the canonical embedding into the positive completion. Both maps
of the hom-set equivalence are explicit and natural. On codes the
extension sends a regular open to the union of its image code.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CompleteEmbedding

open ZFSet ForcingPoset

variable {M : Set ZFSet.{u}} [TransitiveModel M] {P Q R S : ForcingPoset M}

/-- Extend an arrow to the completion of its source, when the target
is already complete in the sense that its unit is invertible. -/
def descend (i : CompleteEmbedding P Q) (hQ : Q.booleanEmbedding.IsIso) :
    CompleteEmbedding P.booleanPoset Q :=
  hQ.inv.comp i.onPositive

@[simp]
theorem descend_comp_unit (i : CompleteEmbedding P Q) (hQ : Q.booleanEmbedding.IsIso) :
    (i.descend hQ).comp P.booleanEmbedding = i := by
  rw [descend, comp_assoc, naturality, ← comp_assoc, hQ.inv_comp, id_comp]

@[simp]
theorem descend_restrict (j : CompleteEmbedding P.booleanPoset Q)
    (hQ : Q.booleanEmbedding.IsIso) : (j.comp P.booleanEmbedding).descend hQ = j := by
  rw [descend, onPositive_comp, booleanEmbedding_onPositive, naturality, ← comp_assoc,
    hQ.inv_comp, id_comp]

/-- Restriction and extension are mutually inverse on the actual ground arrows. -/
def restrictionEquiv (P : ForcingPoset M) (hQ : Q.booleanEmbedding.IsIso) :
    CompleteEmbedding P.booleanPoset Q ≃ CompleteEmbedding P Q where
  toFun j := j.comp P.booleanEmbedding
  invFun i := i.descend hQ
  left_inv j := descend_restrict j hQ
  right_inv i := descend_comp_unit i hQ

theorem restrict_injective (hQ : Q.booleanEmbedding.IsIso)
    {i j : CompleteEmbedding P.booleanPoset Q}
    (h : i.comp P.booleanEmbedding = j.comp P.booleanEmbedding) : i = j :=
  (restrictionEquiv P hQ).injective h

theorem descend_unique (hQ : Q.booleanEmbedding.IsIso) {i : CompleteEmbedding P Q}
    {j : CompleteEmbedding P.booleanPoset Q} (h : j.comp P.booleanEmbedding = i) :
    j = i.descend hQ := by
  rw [← h, descend_restrict]

theorem descend_precomp (i : CompleteEmbedding P Q) (j : CompleteEmbedding Q R)
    (hR : R.booleanEmbedding.IsIso) :
    (j.comp i).descend hR = (j.descend hR).comp i.onPositive := by
  rw [descend, descend, onPositive_comp, comp_assoc]

theorem descend_postcomp (i : CompleteEmbedding P Q) (j : CompleteEmbedding Q R)
    (hQ : Q.booleanEmbedding.IsIso) (hR : R.booleanEmbedding.IsIso) :
    (j.comp i).descend hR = j.comp (i.descend hQ) := by
  apply restrict_injective hR
  rw [descend_comp_unit, comp_assoc, descend_comp_unit]

theorem descend_basicOpen (i : CompleteEmbedding P Q) (hQ : Q.booleanEmbedding.IsIso)
    {p : ZFSet.{u}} (hp : p ∈ P.P) : apply (i.descend hQ).fn (P.basicOpen p) = apply i.fn p := by
  rw [← booleanEmbedding_apply hp, ← comp_apply _ _ hp, descend_comp_unit]

/-- The universal property for arrows with positive Boolean codomain.
This is a bijection on the embeddings themselves. -/
def booleanHomEquiv (P Q : ForcingPoset M) :
    CompleteEmbedding P Q.booleanPoset ≃ CompleteEmbedding P.booleanPoset Q.booleanPoset :=
  (restrictionEquiv P Q.booleanEmbedding_isIso).symm

theorem booleanHomEquiv_apply (i : CompleteEmbedding P Q.booleanPoset) :
    booleanHomEquiv P Q i = Q.flatten.comp i.onPositive := rfl

theorem booleanHomEquiv_symm (j : CompleteEmbedding P.booleanPoset Q.booleanPoset) :
    (booleanHomEquiv P Q).symm j = j.comp P.booleanEmbedding := rfl

/-- The factorization exists and is unique as an equality of coded maps. -/
theorem existsUnique_lift (i : CompleteEmbedding P Q.booleanPoset) :
    ∃! j : CompleteEmbedding P.booleanPoset Q.booleanPoset, j.comp P.booleanEmbedding = i :=
  ⟨_, descend_comp_unit i Q.booleanEmbedding_isIso,
    fun _ => descend_unique Q.booleanEmbedding_isIso⟩

theorem lift_unit (i : CompleteEmbedding P Q) :
    booleanHomEquiv P Q (Q.booleanEmbedding.comp i) = i.onPositive :=
  (descend_unique Q.booleanEmbedding_isIso i.naturality).symm

theorem lift_eq_union (i : CompleteEmbedding P Q.booleanPoset) {s : ZFSet.{u}}
    (hs : s ∈ P.positive) : apply (booleanHomEquiv P Q i).fn s = sUnion (i.mapCode s) := by
  rw [booleanHomEquiv_apply, comp_apply _ _ hs, onPositive_apply _ hs]
  exact flatten_eq_sUnion (i.mapCode_positive hs)

/-- Naturality of the inverse unit at the completed objects. -/
theorem flatten_naturality (i : CompleteEmbedding P Q) :
    i.onPositive.comp P.flatten = Q.flatten.comp i.onPositive.onPositive := by
  apply restrict_injective Q.booleanEmbedding_isIso
  rw [comp_assoc, flatten_comp, comp_id, comp_assoc, naturality, ← comp_assoc,
    flatten_comp, id_comp]

end TopologyByExample.Forcing.CompleteEmbedding
