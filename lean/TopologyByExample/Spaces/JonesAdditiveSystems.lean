/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.JonesAdditiveFreedom
public import TopologyByExample.Spaces.JonesAdditiveUnions
public import TopologyByExample.Spaces.JonesGraphRecursion

/-!
# Chains of compatible systems for additive graphs

The union of a chain stays compatible, even if the chain is
uncountable. At a countable stage one can pin a point of any
plane set having uncountable horizontal projection.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.JonesAdditive

open JonesGraph Cardinal

/-- A solvable system including the additive law. -/
abbrev System := {A : Set Law // Solvable A ∧ Law.add ∈ A}

namespace System

/-- Start with additivity as the sole requirement. -/
def start : System :=
  ⟨{.add}, ⟨fun _ ↦ 0, by
    rintro l (rfl : l = Law.add) x y z _
    simp [Law.residual, Law.linear, Law.offset]⟩, rfl⟩

theorem upper : UpperBounds (fun A : System ↦ #A.val) := by
  intro I _ _ f hf
  have hm : Monotone fun i ↦ (f i).val := fun _ _ h ↦ hf h
  obtain ⟨i⟩ := ‹Nonempty I›
  refine ⟨⟨_, solvable_iUnion hm (fun j ↦ (f j).property.1),
    mem_iUnion.mpr ⟨i, (f i).property.2⟩⟩, fun j ↦ subset_iUnion (fun k ↦ (f k).val) j,
    fun κ hk hi ha ↦ ?_⟩
  exact (mk_iUnion_le _).trans (mul_le_of_le hk hi (ciSup_le' ha))

/-- The graph as a plane set. -/
def graph (f : ℝ → ℝ) : Set Plane := {p | f p.1 = p.2}

/-- All solutions meet a given set if its projection is uncountable. -/
def Meets (C : Set Plane) (A : System) : Prop :=
  ∀ f, Models A.val f → ¬(Prod.fst '' C).Countable → (graph f ∩ C).Nonempty

theorem meets_mono (C : Set Plane) : Monotone (Meets C) :=
  fun _ _ h ha f hf ↦ ha f (hf.mono h)

theorem meet {A : System} (ha : A.val.Countable) (C : Set Plane) :
    ∃ B : System, A ≤ B ∧ B.val.Countable ∧ Meets C B := by
  by_cases hc : (Prod.fst '' C).Countable
  · exact ⟨A, le_rfl, ha, fun _ _ h ↦ (h hc).elim⟩
  obtain ⟨x, ⟨p, hp, rfl⟩, hx⟩ := not_subset.mp
    (mt (countable_exceptions A.property.1 ha).mono hc)
  have hs : Solvable (insert (.pin p) A.val) := by
    by_contra hn
    exact hx ⟨p.2, hn⟩
  exact ⟨⟨_, hs, mem_insert_of_mem _ A.property.2⟩, subset_insert _ _, ha.insert _,
    fun _ hf _ ↦ ⟨p, hf.pinned (mem_insert _ _), hp⟩⟩

end System

end TopologyByExample.JonesAdditive
