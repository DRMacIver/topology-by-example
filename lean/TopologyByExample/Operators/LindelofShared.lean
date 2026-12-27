/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.LindelofSpecializes
public import TopologyByExample.Operators.SparseTwin001
public import TopologyByExample.Theorems.SharedExtension
import TopologyByExample.Theorems.LindelofPoint
import TopologyByExample.Theorems.AlsterConsequences

/-!
# Covering conditions of two extensions with a shared point

The original copy is closed, and over a nonempty base each additional point
specializes to an original one. For the empty base only countably many points remain.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Function Topology

namespace TopologyByExample

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

private theorem of_pair_alster (h : Alster X) (k : Alster Y) :
    LindelofProductAgreement X Y :=
  ⟨iff_of_true h k, iff_of_true h.productive k.productive, iff_of_true h.powerful k.powerful,
    iff_of_true (.of_omega h.powerful.omega) (.of_omega k.powerful.omega)⟩

namespace SharedExtension

/-- The shared extension preserves and reflects all four covering conditions. -/
theorem productAgreement : LindelofProductAgreement (SharedExtension X) X := by
  rcases isEmpty_or_nonempty X with h | h
  · have : Countable (SharedExtension X) := by
      refine (show Surjective (hub : ℕ → SharedExtension X) from ?_).countable
      rintro (x | x | n)
      · exact isEmptyElim x
      · exact isEmptyElim x
      · exact ⟨n, rfl⟩
    exact of_pair_alster (.of_cocountable_point (hub 0) fun _ _ _ ↦ to_countable _)
      .of_compact
  apply LindelofProductAgreement.of_specialization embedding
  rintro (x | x | n)
  · exact ⟨x, specializes_refl _⟩
  · exact ⟨x, specializes_iff_forall_open.mpr fun _ ho hx ↦ (ho.2 x hx).1⟩
  obtain ⟨x⟩ := h
  exact ⟨x, specializes_iff_forall_open.mpr fun _ ho hx ↦ (ho.2 x hx).2 n⟩

end SharedExtension

namespace ClosedExtension

/-- Adjoining a point to all nonempty open sets preserves and reflects all four conditions. -/
theorem productAgreement : LindelofProductAgreement (ClosedExtension X) X := by
  rcases isEmpty_or_nonempty X with h | h
  · exact of_pair_alster (.of_cocountable_point point fun _ _ _ ↦ to_countable _)
      .of_compact
  obtain ⟨x⟩ := h
  apply LindelofProductAgreement.of_specialization isClosedEmbedding_some
  intro y
  induction y using ClosedExtension.rec with
  | point => exact ⟨x, point_specializes _⟩
  | coe z => exact ⟨z, specializes_refl _⟩

end ClosedExtension

end TopologyByExample
