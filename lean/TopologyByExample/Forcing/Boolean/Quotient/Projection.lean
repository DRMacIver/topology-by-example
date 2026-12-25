/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Boolean.Quotient.Boolean
public import TopologyByExample.Forcing.Boolean.Retraction

/-!
# The projection computes reduction in the ground

A condition lies below the projection of a value precisely when every
refinement has image meeting that value. For principal values this says
exactly that the condition is a reduction. For arbitrary internal values
the same computation with positive Boolean codes shows that the projection
is internal, without assuming any external completeness of the internal
algebras.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CompleteEmbedding

open TransitiveModel ForcingPoset BooleanForcing

variable {M : Set ZFSet.{u}} [TransitiveModel M] {P Q R : ForcingPoset M}
  (i : CompleteEmbedding P Q) {a : Q.Values} {p q : ZFSet.{u}}

theorem mem_retract (s : P.Conditionsᵒᵈ) :
    s ∈ retract i.values a ↔ ∀ r ≤ s, i.values (RO.principal r) ⊓ a ≠ ⊥ := by
  refine ⟨fun h r hr ↦ compatible_of_le_retract (RO.principal_ne_bot _)
    (RO.principal_le_iff.mpr (RO.mem_of_le hr h)), fun h ↦ RO.mem_of_dense fun r hr ↦ ?_⟩
  obtain ⟨t, ht⟩ := RO.ne_bot_iff.mp ((compatible_iff i.values _ _).mp (h r hr))
  obtain ⟨v, hvt, hvr⟩ := RO.mem_principal_iff.mp (RO.mem_inf.mp ht).1 t le_rfl
  exact ⟨v, hvr, RO.mem_of_le hvt (RO.mem_inf.mp ht).2⟩

theorem reduces_iff_meets (j : CompleteEmbedding P R) (z : ZFSet.{u})
    (h : ∀ r, ∀ hr : r ∈ P.P, R.Compat (apply j.fn r) z ↔
      i.values (RO.principal (P.cond r hr)) ⊓ a ≠ ⊥) :
    j.Reduces p z ↔ p ∈ P.openCode (retract i.values a) := by
  constructor
  · intro hp
    refine (mem_openCode hp.1).mpr ((i.mem_retract _).mpr fun r hr ↦ ?_)
    have hm := (OrderDual.ofDual r).property
    exact (h _ hm).mp (hp.2 _ hm hr)
  · intro hp
    have hm := openCode_subset _ hp
    refine ⟨hm, fun r hr hrp ↦ (h _ hr).mpr ?_⟩
    exact (i.mem_retract _).mp ((mem_openCode hm).mp hp) (P.cond r hr) hrp

theorem reduces_iff_mem_retract (hq : q ∈ Q.P) :
    i.Reduces p q ↔ p ∈ P.openCode (retract i.values (RO.principal (Q.cond q hq))) := by
  refine i.reduces_iff_meets i q fun r hr ↦ ?_
  rw [i.values_cond hr, RO.inf_principal_ne_bot]
  exact ⟨fun ⟨s, hs, hsr, hsq⟩ ↦ ⟨Q.cond s hs, hsr, hsq⟩,
    fun ⟨s, hsr, hsq⟩ ↦ ⟨_, (OrderDual.ofDual s).property, hsr, hsq⟩⟩

theorem reduces_boolean_iff_mem_retract (ha : a ∈ Q.completion) :
    (Q.booleanEmbedding.comp i).Reduces p (Q.openCode a) ↔
      p ∈ P.openCode (retract i.values a) := by
  refine i.reduces_iff_meets _ _ fun r hr ↦ ?_
  rw [comp_apply _ _ hr, booleanEmbedding_apply (i.apply_mem_P hr),
    basicOpen_eq (i.apply_mem_P hr), i.values_cond hr,
    boolean_compat_openCode (principal_mem_completion (i.apply_mem_P hr)) ha]

theorem retract_mem (ha : a ∈ Q.completion) : retract i.values a ∈ P.completion := by
  let j := Q.booleanEmbedding.comp i
  have hd : Definable1 M (fun p ↦ j.Reduces p (Q.openCode a)) :=
    ((j.delta0_reduces 1 0).spec (mem_completion.mp ha)).toDefinable
  have he : P.openCode (retract i.values a) =
      ZFSet.sep (fun p ↦ j.Reduces p (Q.openCode a)) P.P := by
    ext p
    rw [ZFSet.mem_sep, ← i.reduces_boolean_iff_mem_retract ha]
    exact ⟨fun h ↦ ⟨h.1, h⟩, And.right⟩
  rw [mem_completion, he]
  exact sep_mem_of_definable hd P.P_mem

/-- The left adjoint on the internal algebras. -/
def internalRetract : Q.completion →o P.completion where
  toFun b := ⟨retract i.values b.val, i.retract_mem b.property⟩
  monotone' := fun _ _ h ↦ retract_mono i.values h

theorem internalRetract_adjoint : GaloisConnection i.internalRetract i.internalHom :=
  fun a b ↦ BooleanForcing.adjoint i.values a.val b.val

@[simp]
theorem internalRetract_image (b : P.completion) :
    i.internalRetract (i.internalHom b) = b :=
  Subtype.ext (retract_image i.values_injective b.val)

theorem internalRetract_comp (j : CompleteEmbedding Q R) (b : R.completion) :
    (j.comp i).internalRetract b = i.internalRetract (j.internalRetract b) := by
  apply Subtype.ext
  change retract (j.comp i).values b.val = retract i.values (retract j.values b.val)
  rw [values_comp, retract_comp]

end TopologyByExample.Forcing.CompleteEmbedding
