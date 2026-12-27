/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.SeparationMore
public import TopologyByExample.Theorems.Resolvability
public import TopologyByExample.Theorems.VolterraSpaces
import Mathlib.Tactic.TypeStar

/-!
# Spaces in which every subset is a Gδ

The property pulls back along continuous injections and in particular is
hereditary. In such a space two disjoint dense sets violate the weak Volterra
property, which gives isolated points under countable π-character.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample
/-- The Q-space condition. Every subset, equivalently every complement, is a Gδ. -/
def EverySubsetGDelta (X : Type*) [TopologicalSpace X] : Prop :=
  ∀ S : Set X, IsGδ S

namespace EverySubsetGDelta

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- Pull back the image of the subset. -/
theorem of_injective {f : X → Y} (hf : Continuous f) (hi : Function.Injective f)
    (h : EverySubsetGDelta Y) : EverySubsetGDelta X := by
  intro S
  exact preimage_image_eq S hi ▸ (h (f '' S)).preimage hf

/-- The condition that every subset is a Gδ is invariant under homeomorphism. -/
theorem invariant (e : X ≃ₜ Y) : EverySubsetGDelta X ↔ EverySubsetGDelta Y :=
  ⟨of_injective e.symm.continuous e.symm.injective, of_injective e.continuous e.injective⟩

/-- Every subset is a countable union of closed sets. -/
theorem closed_cover (h : EverySubsetGDelta X) (S : Set X) :
    ∃ F : ℕ → Set X, (∀ n, IsClosed (F n)) ∧ (⋃ n, F n) = S := by
  obtain ⟨U, ho, he⟩ := (h Sᶜ).eq_iInter_nat
  exact ⟨fun n ↦ (U n)ᶜ, fun n ↦ (ho n).isClosed_compl, by
    rw [← compl_iInter, ← he, compl_compl]⟩

/-- Closed sets in particular are Gδ. -/
theorem gDeltaSpace (h : EverySubsetGDelta X) : GDeltaSpace X :=
  ⟨fun {_} _ ↦ h _⟩

/-- A singleton written as a countable union of closed sets is closed. -/
theorem t1 (h : EverySubsetGDelta X) : T1Space X := by
  constructor
  intro x
  obtain ⟨F, hf, he⟩ := h.closed_cover {x}
  obtain ⟨i, hi⟩ := mem_iUnion.mp (he.symm ▸ mem_singleton x : x ∈ ⋃ n, F n)
  have hu : F i = {x} :=
    Subset.antisymm ((subset_iUnion F i).trans he.subset) (singleton_subset_iff.mpr hi)
  exact hu ▸ hf i

/-- In a Q-space the weak Volterra property precludes two disjoint dense sets. -/
theorem not_resolvable (h : EverySubsetGDelta X) (hv : WeaklyVolterraSpace X) :
    ¬ ResolvableSpace X := by
  rintro ⟨A, B, ha, hb, hd⟩
  obtain ⟨x, hxa, hxb⟩ := hv A B ha (h A) hb (h B)
  exact disjoint_left.mp hd hxa hxb

/-- Under countable π-character weak Volterra forces an isolated point. -/
theorem isolated [CountablePiCharacter X] (h : EverySubsetGDelta X)
    (hv : WeaklyVolterraSpace X) : HasIsolatedPoint X :=
  by_contra fun hn ↦ h.not_resolvable hv (ResolvableSpace.of_countablePiCharacter hn)

end EverySubsetGDelta

end TopologyByExample
