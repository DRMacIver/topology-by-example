/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.SmallDiagonalClopen
public import TopologyByExample.Operators.KatetovExtension
public import TopologyByExample.Cardinals.OpenAlgebras

/-!
# Clopen sets and small diagonals in Katětov extensions

Every clopen set extends uniquely. Applied to discrete spaces
this gives a small diagonal, with no restriction on the size.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function

namespace TopologyByExample.KatetovExtension

variable {X : Type*} [TopologicalSpace X]

/-- Include the added traces whose representatives contain the set. -/
def extendSet (A : Set X) : Set (KatetovExtension X) :=
  {z | match z with
    | base x => x ∈ A
    | added p => A ∈ p.representative}

theorem trace_extendSet (A : Set X) : base ⁻¹' extendSet A = A := rfl

/-- Extending a set commutes with complementation. -/
theorem extendSet_compl (A : Set X) : extendSet Aᶜ = (extendSet A)ᶜ := by
  ext z
  cases z with
  | base x => exact Iff.rfl
  | added p => exact Ultrafilter.compl_mem_iff_notMem

/-- Extensions of open sets are open. -/
theorem isOpen_extendSet {A : Set X} (ha : IsOpen A) : IsOpen (extendSet A) :=
  ⟨ha, fun p hp ↦ p.mem_iff.mpr ⟨ha, hp⟩⟩

/-- Extensions of clopen sets are clopen. -/
theorem isClopen_extendSet {A : Set X} (ha : IsClopen A) : IsClopen (extendSet A) := by
  refine ⟨isOpen_compl_iff.mp ?_, isOpen_extendSet ha.isOpen⟩
  rw [← extendSet_compl]
  exact isOpen_extendSet ha.isClosed.isOpen_compl

/-- A clopen set is determined by its trace. -/
theorem extendSet_trace {U : Set (KatetovExtension X)} (hu : IsClopen U) :
    extendSet (base ⁻¹' U) = U := by
  ext z
  cases z with
  | base x => exact Iff.rfl
  | added p =>
    have h : added p ∈ U → base ⁻¹' U ∈ p.sets := hu.isOpen.2 p
    refine ⟨fun hm ↦ by_contra fun hn ↦ ?_, fun hp ↦ (p.mem_iff.mp (h hp)).2⟩
    exact Ultrafilter.compl_mem_iff_notMem.mp
      (p.mem_iff.mp (hu.isClosed.isOpen_compl.2 p hn)).2 hm

/-- Countability of the clopen algebra is preserved and reflected. -/
theorem countablyManyClopens_iff :
    CountablyManyClopenSets (KatetovExtension X) ↔ CountablyManyClopenSets X := by
  let r : {U : Set (KatetovExtension X) | IsClopen U} → {A : Set X | IsClopen A} :=
    fun U ↦ ⟨_, U.property.preimage embedding.continuous⟩
  let s : {A : Set X | IsClopen A} → {U : Set (KatetovExtension X) | IsClopen U} :=
    fun A ↦ ⟨_, isClopen_extendSet A.property⟩
  have hr : LeftInverse r s := fun _ ↦ rfl
  have hs : LeftInverse s r := fun U ↦ Subtype.ext (extendSet_trace U.property)
  exact ⟨fun _ ↦ hr.injective.countable, fun _ ↦ hs.injective.countable⟩

/-- Arbitrarily large discrete spaces have Katětov extensions with a small diagonal. -/
theorem smallDiagonal [DiscreteTopology X] : SmallDiagonal (KatetovExtension X) := by
  refine SmallDiagonal.of_clopen_traces embedding.isOpen_range.isClosed_compl
    discrete_remainder fun A ha _ ↦ ?_
  rw [compl_compl] at ha
  refine ⟨_, isClopen_extendSet (isClopen_discrete (base ⁻¹' A)), ?_⟩
  rw [compl_compl, ← image_preimage_eq_inter_range, trace_extendSet,
    image_preimage_eq_of_subset ha]

end TopologyByExample.KatetovExtension
