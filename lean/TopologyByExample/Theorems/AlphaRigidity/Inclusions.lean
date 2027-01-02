/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaRigidity.Labels

/-!
# Inclusions of compactified Ψ-spaces over all the Cantor labels

Inject the isolated points while preserving membership in each trace.
Extending by the identity on the labels and at infinity gives a closed
embedding which leaves the entire first derivative unchanged.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace OnePoint
open Cardinal hiding univ

namespace TopologyByExample.Alpha.Labelled

open PsiPartitions PsiSpace

/-- A natural point in the compactum. -/
def ground (A : Labelled) (n : ℕ) : A.compactum := ↑(A.data.pt n)

/-- A labelled tip in the compactum. -/
def tip (A : Labelled) (x : Bits) : A.compactum := ↑(A.data.tip x)

/-- Every point is either infinity, a tip or a natural point. -/
theorem cases_compactum (A : Labelled) (z : A.compactum) :
    z = ∞ ∨ (∃ x, z = A.tip x) ∨ ∃ n, z = A.ground n := by
  induction z using OnePoint.rec with
  | infty => exact .inl rfl
  | coe z =>
    rcases A.data.cases_space z with ⟨n, rfl⟩ | ⟨x, rfl⟩
    · exact .inr (.inr ⟨n, rfl⟩)
    exact .inr (.inl ⟨x, rfl⟩)

/-- Embedding data in which tips are identified by their labels. -/
structure Inclusion (A B : Labelled) where
  /-- The injection of the ground sets. -/
  send : ℕ ↪ ℕ
  /-- The induced traces on the smaller ground set. -/
  trace : ∀ x n, send n ∈ B.data.trace x ↔ n ∈ A.data.trace x

namespace Inclusion

variable {A B : Labelled} (i : Inclusion A B)

/-- The inclusion on the punctures. -/
def puncture : A.data.Space → B.data.Space
  | nat n => B.data.pt (i.send n)
  | point a => B.data.tip a.property.choose

/-- The included label is unchanged. -/
theorem puncture_tip (x : Bits) : i.puncture (A.data.tip x) = B.data.tip x := by
  let a : range A.data.trace := ⟨_, mem_range_self x⟩
  exact congrArg B.data.tip (A.data.injective a.property.choose_spec)

/-- The extension to the tips is injective. -/
theorem puncture_injective : Injective i.puncture := by
  intro x y h
  rcases A.data.cases_space x with ⟨m, rfl⟩ | ⟨a, rfl⟩ <;>
    rcases A.data.cases_space y with ⟨n, rfl⟩ | ⟨b, rfl⟩
  · exact congrArg A.data.pt (i.send.injective (nat.inj h))
  · rw [puncture_tip] at h
    contradiction
  · rw [puncture_tip] at h
    contradiction
  rw [puncture_tip, puncture_tip] at h
  exact congrArg A.data.tip (B.data.injective_tip h)

/-- The trace criterion gives continuity and closedness of the inclusion. -/
theorem closedEmbedding_puncture : IsClosedEmbedding i.puncture := by
  refine IsClosedEmbedding.isClosedEmbedding_iff_continuous_injective_isClosedMap.mpr
    ⟨continuous_def.mpr ?_, i.puncture_injective, ?_⟩
  · intro U hu
    apply A.data.isOpen_iff.mpr
    intro x hx
    rw [mem_preimage, puncture_tip] at hx
    exact ((B.data.isOpen_iff.mp hu x hx).preimage i.send.injective.injOn).subset
      fun n hn ↦ ⟨(i.trace x n).mpr hn.1, hn.2⟩
  intro F hF
  apply isOpen_compl_iff.mp
  apply B.data.isOpen_iff.mpr
  intro x hx
  have hx' : A.data.tip x ∈ Fᶜ := fun h ↦ hx ⟨A.data.tip x, h, i.puncture_tip x⟩
  refine ((A.data.isOpen_iff.mp hF.isOpen_compl x hx').image i.send).subset ?_
  rintro n ⟨hn, h⟩
  obtain ⟨z, hz, he⟩ := not_not.mp h
  rcases A.data.cases_space z with ⟨m, rfl⟩ | ⟨y, rfl⟩
  · obtain rfl : i.send m = n := nat.inj he
    exact ⟨m, ⟨(i.trace x _).mp hn, not_not.mpr hz⟩, rfl⟩
  rw [puncture_tip] at he
  contradiction

/-- The map on compactifications preserves the top point. -/
def map := OnePoint.map i.puncture

/-- Behaviour on the isolated points. -/
theorem map_ground (n : ℕ) : i.map (A.ground n) = B.ground (i.send n) := rfl

/-- Behaviour on the tips. -/
theorem map_tip (x : Bits) : i.map (A.tip x) = B.tip x :=
  congrArg OnePoint.some (i.puncture_tip x)

/-- The inclusion of compactifications is a closed embedding. -/
theorem closedEmbedding : IsClosedEmbedding i.map := by
  have : T2Space A.data.Space := A.data.t2Space
  have : T2Space B.data.Space := B.data.t2Space
  have : T2Space B.compactum := B.profile.2.1
  have hc : Continuous i.map := by
    apply OnePoint.continuous_map i.closedEmbedding_puncture.continuous
    rw [coclosedCompact_eq_cocompact, coclosedCompact_eq_cocompact]
    exact i.closedEmbedding_puncture.tendsto_cocompact
  apply hc.isClosedEmbedding
  intro x y h
  cases x using OnePoint.rec <;> cases y using OnePoint.rec
  · rfl
  · contradiction
  · contradiction
  exact congrArg OnePoint.some (i.puncture_injective (coe_injective h))

/-- Every label occurs in the image, along with exactly the prescribed
natural points. -/
theorem range_map :
    range i.map = insert ∞ (range B.tip) ∪ B.ground '' range i.send := by
  ext z
  constructor
  · rintro ⟨p, rfl⟩
    rcases A.cases_compactum p with rfl | ⟨x, rfl⟩ | ⟨n, rfl⟩
    · exact .inl (.inl rfl)
    · exact .inl (.inr ⟨x, (i.map_tip x).symm⟩)
    exact .inr ⟨_, mem_range_self n, rfl⟩
  rintro ((rfl | ⟨x, rfl⟩) | ⟨_, ⟨n, rfl⟩, rfl⟩)
  · exact ⟨∞, rfl⟩
  · exact ⟨A.tip x, i.map_tip x⟩
  exact ⟨A.ground n, i.map_ground n⟩

end Inclusion

end TopologyByExample.Alpha.Labelled
