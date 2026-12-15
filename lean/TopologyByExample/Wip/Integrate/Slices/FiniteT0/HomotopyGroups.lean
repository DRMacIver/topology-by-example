/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Wip.Integrate.Theorems.HomotopyGroupInseparable
public import TopologyByExample.Slices.FiniteT0.McCordLift
public import TopologyByExample.Theorems.FiniteT0

/-!
# Homotopy groups of finite spaces

The homotopy groups of a finite space are those of a finite order complex:

* `FiniteT0.homeomorphWithUpperSet`: an Alexandrov-discrete T₀ space is its specialization order
  with the upper set topology;
* `exists_homotopyGroup_mulEquiv_realization`: every homotopy group `π_{n+1}(X, x)` of a finite
  space is isomorphic to `π_{n+1}` of the order complex of a finite partial order, and conversely
  (`exists_homotopyGroup_mulEquiv_of_realization`);
* `McCord.Realization.pathConnectedSpace`: the order complex of a finite partial order with
  connected upper set topology is path-connected.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Function Topology unitInterval

universe u

namespace TopologyByExample

/-! ### Finite T₀ spaces as order spaces -/

namespace FiniteT0

/-- An Alexandrov-discrete (for instance, finite) T₀ space is homeomorphic to its
specialization order with the upper set topology. -/
def homeomorphWithUpperSet (X : Type*) [TopologicalSpace X] [T0Space X] [AlexandrovDiscrete X] :
    letI := specializationOrder X
    X ≃ₜ WithUpperSet X :=
  letI := specializationOrder X
  letI := isUpperSet_specializationOrder X
  Topology.IsUpperSet.WithUpperSetHomeomorph.symm

/-- An Alexandrov-discrete (for instance, finite) T₀ space is homeomorphic to a partial order on
the same set with the upper set topology. -/
theorem exists_homeomorph_withUpperSet (X : Type*) [TopologicalSpace X] [T0Space X]
    [AlexandrovDiscrete X] : ∃ _ : PartialOrder X, Nonempty (X ≃ₜ WithUpperSet X) :=
  ⟨specializationOrder X, ⟨homeomorphWithUpperSet X⟩⟩

end FiniteT0

/-! ### Finite spaces and finite order complexes -/

section Finite

/-- The homotopy groups of a finite space are those of a finite partial order with the upper
set topology (its Kolmogorov quotient with the specialization order); a connected space gives
a connected order space. -/
private theorem exists_withUpperSet_aux (X : Type u) [TopologicalSpace X] [Finite X] (x : X)
    (n : ℕ) :
    ∃ (α : Type u) (_ : PartialOrder α) (_ : Fintype α) (a : WithUpperSet α),
      (ConnectedSpace X → ConnectedSpace (WithUpperSet α)) ∧
      Nonempty (HomotopyGroup.Pi (n + 1) X x ≃*
        HomotopyGroup.Pi (n + 1) (WithUpperSet α) a) := by
  let Q := SeparationQuotient X
  have : Finite Q := Finite.of_surjective _ SeparationQuotient.surjective_mk
  let : PartialOrder Q := specializationOrder Q
  let : Fintype Q := Fintype.ofFinite Q
  let e := FiniteT0.homeomorphWithUpperSet Q
  refine ⟨Q, inferInstance, inferInstance, e (SeparationQuotient.mk x), fun _ ↦ ?_,
    ⟨(homotopyGroupSeparationQuotientMulEquiv n x).trans
      (homotopyGroupMulEquivOfHomeomorph e _)⟩⟩
  have : ConnectedSpace Q :=
    SeparationQuotient.surjective_mk.connectedSpace SeparationQuotient.continuous_mk
  exact e.surjective.connectedSpace e.continuous

/-- Every homotopy group `π_{n+1}(X, x)` of a finite space is isomorphic to the homotopy group of
a finite partial order with the upper set topology. -/
theorem exists_homotopyGroup_mulEquiv_withUpperSet (X : Type u) [TopologicalSpace X] [Finite X]
    (x : X) (n : ℕ) :
    ∃ (α : Type u) (_ : PartialOrder α) (_ : Fintype α) (a : WithUpperSet α),
      Nonempty (HomotopyGroup.Pi (n + 1) X x ≃*
        HomotopyGroup.Pi (n + 1) (WithUpperSet α) a) := by
  obtain ⟨α, i₁, i₂, a, -, h⟩ := exists_withUpperSet_aux X x n
  exact ⟨α, i₁, i₂, a, h⟩

/-- A homotopy group of a finite partial order with the upper set topology is a homotopy group of
its order complex. -/
theorem exists_realization_of_withUpperSet {α : Type u} [PartialOrder α] [Fintype α]
    {G : Type*} [Group G] (n : ℕ) (a : WithUpperSet α)
    (E : G ≃* HomotopyGroup.Pi (n + 1) (WithUpperSet α) a) :
    ∃ w : McCord.Realization α,
      Nonempty (G ≃* HomotopyGroup.Pi (n + 1) (McCord.Realization α) w) := by
  obtain ⟨w, hw⟩ := McCord.Realization.comparison_surjective a
  have M := McCord.Realization.homotopyGroupMulEquiv n w
  rw [hw] at M
  exact ⟨w, ⟨E.trans M.symm⟩⟩

/-- Every homotopy group `π_{n+1}(X, x)` of a finite space is isomorphic to the homotopy group of
the order complex of a finite partial order. -/
theorem exists_homotopyGroup_mulEquiv_realization (X : Type u) [TopologicalSpace X] [Finite X]
    (x : X) (n : ℕ) :
    ∃ (α : Type u) (_ : PartialOrder α) (_ : Fintype α) (w : McCord.Realization α),
      Nonempty (HomotopyGroup.Pi (n + 1) X x ≃*
        HomotopyGroup.Pi (n + 1) (McCord.Realization α) w) := by
  obtain ⟨α, i₁, i₂, a, -, ⟨E⟩⟩ := exists_withUpperSet_aux X x n
  obtain ⟨w, h⟩ := exists_realization_of_withUpperSet n a E
  exact ⟨α, i₁, i₂, w, h⟩

/-- Every homotopy group `π_{n+1}(X, x)` of a connected finite space is isomorphic to the
homotopy group of the order complex of a finite partial order whose upper set topology is
connected. -/
theorem exists_homotopyGroup_mulEquiv_realization_of_connectedSpace (X : Type u)
    [TopologicalSpace X] [Finite X] [ConnectedSpace X] (x : X) (n : ℕ) :
    ∃ (α : Type u) (_ : PartialOrder α) (_ : Fintype α), ConnectedSpace (WithUpperSet α) ∧
      ∃ w : McCord.Realization α, Nonempty (HomotopyGroup.Pi (n + 1) X x ≃*
        HomotopyGroup.Pi (n + 1) (McCord.Realization α) w) := by
  obtain ⟨α, i₁, i₂, a, hc, ⟨E⟩⟩ := exists_withUpperSet_aux X x n
  exact ⟨α, i₁, i₂, hc inferInstance, exists_realization_of_withUpperSet n a E⟩

/-- Conversely, every homotopy group `π_{n+1}` of the order complex of a finite partial order is
isomorphic to a homotopy group of a finite space, namely the partial order with the upper set
topology. -/
theorem exists_homotopyGroup_mulEquiv_of_realization {α : Type u} [PartialOrder α] [Fintype α]
    (w : McCord.Realization α) (n : ℕ) :
    ∃ (X : Type u) (_ : TopologicalSpace X) (_ : Finite X) (x : X),
      Nonempty (HomotopyGroup.Pi (n + 1) (McCord.Realization α) w ≃*
        HomotopyGroup.Pi (n + 1) X x) :=
  ⟨WithUpperSet α, inferInstance, inferInstanceAs (Finite α),
    McCord.Realization.comparison w, ⟨McCord.Realization.homotopyGroupMulEquiv n w⟩⟩

end Finite

namespace McCord.Realization

/-- The order complex of a finite partial order whose upper set topology is connected is
path-connected. -/
theorem pathConnectedSpace (α : Type*) [PartialOrder α] [Fintype α]
    [ConnectedSpace (WithUpperSet α)] : PathConnectedSpace (Realization α) := by
  have : Finite (WithUpperSet α) := inferInstanceAs (Finite α)
  have : PathConnectedSpace (WithUpperSet α) := .of_locallyPathConnectedSpace
  obtain ⟨a⟩ := (inferInstance : Nonempty (WithUpperSet α))
  exact ⟨⟨vertex (WithUpperSet.ofUpperSet a)⟩, fun w z ↦
    (joined_iff_comparison_joined w z).2 (PathConnectedSpace.joined _ _)⟩

end McCord.Realization

end TopologyByExample
