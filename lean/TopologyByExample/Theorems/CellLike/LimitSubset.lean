/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CellLike.FinitePrefix

/-!
# Subsets of an inverse limit cut out stage by stage

Closed nonempty subsets preserved by the bonding maps
give a closed nonempty family of compatible threads.
This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open scoped unitInterval
open Function

namespace TopologyByExample.CellLike

open Set SequentialInverseLimit Topology TopologicalSpace

namespace Inverse

variable {X : ℕ → Type*} [∀ i, TopologicalSpace (X i)]
  (f : ∀ i, C(X (i + 1), X i))

/-- Threads whose coordinates lie in prescribed subsets. -/
def threads (S : ∀ i, Set (X i)) : Set (Limit f) :=
  {x | ∀ i, x.val i ∈ S i}

variable {S : ∀ i, Set (X i)}

theorem closed_threads (hc : ∀ i, IsClosed (S i)) : IsClosed (threads f S) := by
  simp only [threads, ofPred_forall]
  exact isClosed_iInter fun i ↦ (hc i).preimage (projection f i).continuous

theorem nonempty_threads [∀ i, T2Space (X i)] [∀ i, CompactSpace (X i)]
    (hc : ∀ i, IsClosed (S i)) (he : ∀ i, (S i).Nonempty)
    (hm : ∀ i, MapsTo (f i) (S (i + 1)) (S i)) : (threads f S).Nonempty := by
  have : ∀ i, Nonempty (S i) := fun i ↦ (he i).to_subtype
  have : ∀ i, CompactSpace (S i) := fun i ↦ isCompact_iff_compactSpace.mp (hc i).isCompact
  let g : ∀ i, C(↥(S (i + 1)), ↥(S i)) := fun i ↦
    ⟨fun x ↦ ⟨f i x.val, hm i x.property⟩,
      ((f i).continuous.comp continuous_subtypeVal).subtype_mk _⟩
  obtain ⟨x, hx⟩ := nonempty_carrier (X := fun i ↦ ↥(S i)) g
  exact ⟨⟨fun i ↦ (x i).val, fun i ↦ congrArg Subtype.val (hx i)⟩,
    fun i ↦ (x i).property⟩

end Inverse

end TopologyByExample.CellLike
