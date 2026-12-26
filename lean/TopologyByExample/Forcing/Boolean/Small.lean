/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Boolean.Projection
public import TopologyByExample.Forcing.Boolean.Values
public import Mathlib.Order.Shrink

/-!
# Choice of universe for a forcing algebra

A set of conditions coded in ZFSet lives in a higher type universe than
its cardinality. Shrinking the type of conditions before taking regular
opens lets the same forcing be used with cardinal parameters in the original
universe. The comparison is an order isomorphism over individual conditions.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing

universe u v

namespace RO

variable {P : Type u} {Q : Type v} [Preorder P] [Preorder Q]

theorem projection_of_iso (e : P ≃o Q) : IsProjection e :=
  ⟨e.monotone, e.surjective, fun _ y h =>
    ⟨e.symm y, e.symm_apply_le.mpr h, (e.apply_symm_apply y).le⟩⟩

/-- Change of presentation along an order isomorphism. -/
def congr (e : P ≃o Q) : RO P ≃o RO Q where
  toFun := (projection_of_iso e.symm).pull
  invFun := (projection_of_iso e).pull
  left_inv a := by
    ext p
    rw [IsProjection.mem_pull, IsProjection.mem_pull, e.symm_apply_apply]
  right_inv a := by
    ext q
    rw [IsProjection.mem_pull, IsProjection.mem_pull, e.apply_symm_apply]
  map_rel_iff' := by
    intro a b
    change (projection_of_iso e.symm).pull a ≤ (projection_of_iso e.symm).pull b ↔ a ≤ b
    rw [le_iff, le_iff]
    simp only [IsProjection.mem_pull]
    exact ⟨fun h p hp => by simpa using h (p := e p) (by simpa using hp), fun h _ hp => h hp⟩

theorem mem_congr (e : P ≃o Q) (a : RO P) (q : Q) : q ∈ congr e a ↔ e.symm q ∈ a :=
  (projection_of_iso e.symm).mem_pull

theorem congr_principal (e : P ≃o Q) (p : P) : congr e (principal p) = principal (e p) := by
  apply le_antisymm
  · rw [← OrderIso.le_symm_apply, principal_le_iff]
    change p ∈ (projection_of_iso e).pull _
    rw [IsProjection.mem_pull]
    exact mem_principal _
  · rw [principal_le_iff, mem_congr, e.symm_apply_apply]
    exact mem_principal _

end RO

namespace ForcingPoset

variable {M : Set ZFSet.{u}} [TransitiveModel M] (P : ForcingPoset M)

/-- The regular open algebra in the universe of the ground cardinals. -/
abbrev SmallValues := RO (Shrink.{u} P.Conditions)ᵒᵈ

/-- Shrinking the conditions does not change the algebra. -/
def smallValuesIso : P.SmallValues ≃o P.Values :=
  RO.congr (orderIsoShrink.{u} P.Conditions).symm.dual

end ForcingPoset

end TopologyByExample.Forcing
