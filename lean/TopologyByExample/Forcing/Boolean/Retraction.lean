/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Order.Hom.CompleteLattice
public import TopologyByExample.Forcing.Boolean.Projection




/-!
# The projection associated to a complete Boolean embedding

The map from the smaller algebra to the larger one preserves all
Boolean operations. Its left adjoint in the opposite direction preserves
joins and commutes with restriction to an event in the smaller algebra.
We use this weaker property to compute compatibility and reductions.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing

universe u v w

namespace BooleanForcing

variable {A : Type u} {B : Type v} {C : Type w}
    [CompleteBooleanAlgebra A] [CompleteBooleanAlgebra B] [CompleteBooleanAlgebra C]

/-- The least element whose image covers the given value. -/
def retract (φ : CompleteLatticeHom A B) (b : B) : A := ⨅ a, ⨅ _ : b ≤ φ a, a

theorem le_retract (φ : CompleteLatticeHom A B) (b : B) : b ≤ φ (retract φ b) := by
  unfold retract
  rw [map_iInf]
  refine le_iInf fun a => ?_
  rw [map_iInf]
  exact le_iInf fun h => h

variable {φ : CompleteLatticeHom A B} {a : A} {b : B}

theorem retract_le_iff : retract φ b ≤ a ↔ b ≤ φ a :=
  ⟨fun h => (le_retract φ b).trans (OrderHomClass.mono φ h),
    fun h => iInf₂_le_of_le a h le_rfl⟩

theorem adjoint (φ : CompleteLatticeHom A B) : GaloisConnection (retract φ) φ :=
  fun _ _ => retract_le_iff

theorem retract_mono (φ : CompleteLatticeHom A B) : Monotone (retract φ) :=
  (adjoint φ).monotone_l

theorem retract_iSup {ι : Sort*} (φ : CompleteLatticeHom A B) (f : ι → B) :
    retract φ (⨆ i, f i) = ⨆ i, retract φ (f i) :=
  (adjoint φ).l_iSup

@[simp]
theorem retract_bot (φ : CompleteLatticeHom A B) : retract φ ⊥ = ⊥ :=
  bot_unique (retract_le_iff.mpr bot_le)

theorem retract_ne_bot (hb : b ≠ ⊥) : retract φ b ≠ ⊥ := by
  intro h
  have hh := le_retract φ b
  rw [h, map_bot] at hh
  exact hb (bot_unique hh)

theorem retract_image (h : Function.Injective φ) (a : A) : retract φ (φ a) = a :=
  h (le_antisymm (OrderHomClass.mono φ (retract_le_iff.mpr le_rfl)) (le_retract _ _))

@[simp]
theorem retract_id (a : A) : retract (CompleteLatticeHom.id A) a = a :=
  retract_image Function.injective_id a

/-- Composing embeddings composes the projections in reverse order. -/
theorem retract_comp (φ : CompleteLatticeHom A B) (ψ : CompleteLatticeHom B C) (c : C) :
    retract (ψ.comp φ) c = retract φ (retract ψ c) := by
  apply eq_of_forall_ge_iff
  intro a
  rw [retract_le_iff, retract_le_iff, retract_le_iff]
  rfl

/-- Frobenius reciprocity for complete Boolean homomorphisms. -/
theorem retract_inf (φ : CompleteLatticeHom A B) (b : B) (a : A) :
    retract φ (b ⊓ φ a) = retract φ b ⊓ a := by
  apply eq_of_forall_ge_iff
  intro c
  rw [retract_le_iff, ← le_himp_iff, ← le_himp_iff, retract_le_iff, himp_eq, himp_eq,
    map_sup, map_compl']

/-- A value meets an image precisely when its projection meets the source. -/
theorem compatible_iff (φ : CompleteLatticeHom A B) (a : A) (b : B) :
    φ a ⊓ b ≠ ⊥ ↔ a ⊓ retract φ b ≠ ⊥ := by
  rw [inf_comm, inf_comm a, ← retract_inf]
  exact ⟨retract_ne_bot, fun h e => h (e ▸ retract_bot _)⟩

/-- The projection of a condition is a reduction in the sense of a
complete embedding of forcing orders. -/
theorem compatible_of_le_retract (ha : a ≠ ⊥) (h : a ≤ retract φ b) : φ a ⊓ b ≠ ⊥ := by
  rw [compatible_iff, inf_eq_left.mpr h]
  exact ha

end BooleanForcing

end TopologyByExample.Forcing
