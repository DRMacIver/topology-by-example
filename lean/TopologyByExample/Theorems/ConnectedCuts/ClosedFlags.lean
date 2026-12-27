/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ConnectedCuts.ComponentCertificate
public import Mathlib.Topology.MetricSpace.Polish

/-!
# Binary codes for countable certificates

A closed subset is specified by marking the members of a countable
basis disjoint from it. Joint membership is a closed condition on a
code and a point. Two lists of these codes and a binary relation on the
natural numbers describe all the instructions in a certificate.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology

namespace TopologyByExample.ConnectedCuts

open TopologicalSpace
open scoped Function

namespace Components

/-- The flags marking basic opens to omit. -/
abbrev Flags (X : Type*) [TopologicalSpace X] [SecondCountableTopology X] :=
  countableBasis X → Bool

/-- Two sequences of closed sets and a dependency relation. -/
abbrev Code (X : Type*) [TopologicalSpace X] [SecondCountableTopology X] :=
  (ℕ → ℕ → Bool) × (ℕ → Flags X) × (ℕ → Flags X)

variable {X : Type*} [TopologicalSpace X] [SecondCountableTopology X]

theorem code_polish (X : Type*) [TopologicalSpace X] [SecondCountableTopology X] :
    PolishSpace (Code X) := by constructor

/-- All points outside the marked basic opens. -/
def closedOf (u : Flags X) : Set X := {x | ∀ i, u i = true → x ∉ i.val}

theorem closedOf_joint {Z : Type*} [TopologicalSpace Z] {u : Z → Flags X} {x : Z → X}
    (hu : Continuous u) (hx : Continuous x) :
    IsClosed {z | x z ∈ closedOf (u z)} := by
  have he : {z | x z ∈ closedOf (u z)}ᶜ =
      ⋃ i : countableBasis X, {z | u z i = true} ∩ x ⁻¹' i.val := by
    ext
    simp [closedOf]
  apply isOpen_compl_iff.mp
  rw [he]
  exact isOpen_iUnion fun i ↦
    ((isOpen_discrete ({true} : Set Bool)).preimage ((continuous_apply i).comp hu)).inter
      ((isOpen_of_mem_countableBasis i.property).preimage hx)

theorem closedOf_closed (u : Flags X) : IsClosed (closedOf u) :=
  closedOf_joint (u := fun _ : X ↦ u) continuous_const continuous_id

open Classical in
/-- Mark every basic open disjoint from the set. -/
def flagsOf (S : Set X) : Flags X := fun i ↦ decide (i.val ⊆ Sᶜ)

theorem closedOf_flagsOf {S : Set X} (h : IsClosed S) : closedOf (flagsOf S) = S := by
  classical
  ext x
  constructor
  · intro hx
    by_contra hn
    obtain ⟨U, hu, hm, hs⟩ := (isBasis_countableBasis X).exists_subset_of_mem_open hn
      h.isOpen_compl
    exact hx ⟨U, hu⟩ (by simp [flagsOf, hs]) hm
  intro hx i hi hm
  have hs : i.val ⊆ Sᶜ := of_decide_eq_true hi
  exact hs hm hx

/-- Read the dependency relation. -/
def earlier (c : Code X) (i j : ℕ) : Prop := c.1 i j = true

/-- Read both ambient closed sets of an instruction. -/
def sides (c : Code X) (i : ℕ) : Set X × Set X :=
  (closedOf (c.2.1 i), closedOf (c.2.2 i))

theorem coded_iff {Y : Set X} {x y : X} (hx : x ∈ Y) (hy : y ∈ Y) :
    y ∉ connectedComponentIn Y x ↔
      ∃ c : Code X, Certificate Y x y (earlier c) (sides c) := by
  classical
  rw [certificate_iff hx hy]
  constructor
  · rintro ⟨R, p, hp⟩
    let c : Code X := (fun i j ↦ decide (R i j), fun i ↦ flagsOf (p i).1,
      fun i ↦ flagsOf (p i).2)
    have hr : earlier c = R := by
      funext i j
      simp [earlier, c]
    have hs : sides c = p := by
      funext i
      exact Prod.ext (closedOf_flagsOf (hp.1.test i).left) (closedOf_flagsOf (hp.1.test i).right)
    exact ⟨c, by rw [hr, hs]; exact hp⟩
  exact fun ⟨_, hc⟩ ↦ ⟨_, _, hc⟩

end Components

end TopologyByExample.ConnectedCuts
