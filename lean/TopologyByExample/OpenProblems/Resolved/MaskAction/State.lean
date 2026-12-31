/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module


public import TopologyByExample.OpenProblems.Opit2Ch38To55
public import Mathlib.Topology.Compactification.OnePoint.Basic
import Mathlib.Tactic

/-!
# Masks with witnesses to local constancy

A child of a mask may take value one only where a designated neighborhood
of the argument has the specified constant color for its parent. A state
with enough such witnesses admits a jointly continuous shift action.

This file was written by Codex (OpenAI's AI model) working under the
direction of David R. MacIver.
-/

open Set Filter Topology Function

namespace TopologyByExample.OpenProblems.Resolved.MaskAction

open TopologicalSpace

@[expose] public section

variable {G : Type} [Group G] [TopologicalSpace G]

/-- The parameter of a convergent sequence of masks, including its limit. -/
abbrev Z := OnePoint ℕ

/-- A child specifies the color and neighborhood required of its parent. The patch
and real number give redundant copies for the extension construction. -/
structure Tag (G : Type) [Group G] [TopologicalSpace G] where
  /-- The value asserted for the parent. -/
  color : Bool
  /-- The neighbourhood on which the assertion holds after translation. -/
  around : {U : Set G // U ∈ 𝓝 (1 : G)}
  /-- A candidate clopen rectangle for the simultaneous extension. -/
  patch : Set (G × Z)
  /-- Index for choosing an unused copy outside a countable tree. -/
  copy : ℝ

/-- A node of the tree, with its most recent tag first. -/
abbrev Node (G : Type) [Group G] [TopologicalSpace G] := List (Tag G)

/-- A binary function on the group at each node. -/
abbrev State (G : Type) [Group G] [TopologicalSpace G] := Node G → G → Bool

/-- A set containing the parent of each non-root node in it. -/
def Tree (C : Set (Node G)) : Prop := ∀ i j, j :: i ∈ C → i ∈ C

/-- Ancestors of a family of nodes, including those nodes themselves. -/
def ancestors (C : Set (Node G)) : Set (Node G) :=
  ⋃ i ∈ C, {j | j ∈ i.tails}

theorem sub_ancestors (C : Set (Node G)) : C ⊆ ancestors C :=
  fun i hi => mem_biUnion hi ((List.mem_tails i i).mpr (List.suffix_refl _))

theorem tree_ancestors (C : Set (Node G)) : Tree (ancestors C) := by
  intro i j h
  obtain ⟨l, hl, h⟩ := mem_iUnion₂.mp h
  exact mem_biUnion hl ((List.mem_tails i l).mpr
    ((List.suffix_cons j i).trans ((List.mem_tails _ _).mp h)))

theorem finite_ancestors {C : Set (Node G)} (hc : C.Finite) : (ancestors C).Finite :=
  hc.biUnion fun _ _ => List.finite_toSet _

theorem countable_ancestors {C : Set (Node G)} (hc : C.Countable) :
    (ancestors C).Countable :=
  hc.biUnion fun _ _ => (List.finite_toSet _).countable

/-- The local rule at a child. -/
def Allowed (j : Tag G) (child parent : G → Bool) : Prop :=
  ∀ t, child t = true → ∀ u ∈ j.around.val, parent (u * t) = j.color

/-- Continuous masks satisfying all the local rules in a tree. -/
def ValidOn (C : Set (Node G)) (p : State G) : Prop :=
  (∀ i ∈ C, Continuous (p i)) ∧
  ∀ i j, j :: i ∈ C → Allowed j (p (j :: i)) (p i)

/-- States on the entire tree need not yet have enough active children. -/
abbrev Valid (p : State G) : Prop := ValidOn univ p

/-- Every bit of the state has a local certificate. -/
def Certified (p : State G) : Prop :=
  Valid p ∧ ∀ i t, ∃ j, p (j :: i) t = true

/-- The space of certified states, with pointwise convergence. -/
abbrev Board (G : Type) [Group G] [TopologicalSpace G] :=
  {p : State G // Certified p}

/-- The action by translation on all masks at once. -/
def shift (g : G) (p : State G) : State G := fun i t => p i (t * g)

variable [IsTopologicalGroup G]

theorem shift_valid (g : G) {p : State G} (hp : Valid p) : Valid (shift g p) := by
  refine ⟨fun i hi => (hp.1 i hi).comp (continuous_id.mul continuous_const), ?_⟩
  intro i j h t ht u hu
  change p i (u * t * g) = j.color
  rw [mul_assoc]
  exact hp.2 i j h _ ht u hu

/-- Restrict the shift to the space of certified states. -/
def act (g : G) (x : Board G) : Board G :=
  ⟨shift g x.val, shift_valid g x.property.1, fun i t => x.property.2 i (t * g)⟩

/-- One active child at the current argument suffices for joint continuity. -/
theorem action : Opit2Ch38To55.IsGAction (act (G := G)) := by
  refine ⟨?_, fun x => Subtype.ext (funext fun i => funext fun t => by simp [act, shift]),
    fun g h x => Subtype.ext (funext fun i =>
      funext fun t => congrArg (x.val i) (mul_assoc t g h).symm)⟩
  · apply Continuous.subtype_mk
    refine continuous_pi fun i => continuous_pi fun t => continuous_iff_continuousAt.mpr ?_
    rintro ⟨g, x⟩
    obtain ⟨j, hj⟩ := x.property.2 i (t * g)
    have eval : Continuous (fun p : G × Board G => p.2.val (j :: i) (t * g)) :=
      (continuous_apply _).comp ((continuous_apply _).comp
        (continuous_subtypeVal.comp continuous_snd))
    have ev : ∀ᶠ p : G × Board G in 𝓝 (g, x), p.2.val (j :: i) (t * g) = true :=
      (eval.continuousAt (x := (g, x))).eventually
        ((show IsOpen ({true} : Set Bool) from isOpen_discrete _).mem_nhds hj)
    have hu : Continuous (fun p : G × Board G => (t * p.1) / (t * g)) :=
      (continuous_const.mul continuous_fst).div' continuous_const
    have hv : ∀ᶠ p : G × Board G in 𝓝 (g, x), (t * p.1) / (t * g) ∈ j.around.val :=
      hu.continuousAt.preimage_mem_nhds (by simpa using j.around.property)
    apply tendsto_nhds_of_eventually_eq
    filter_upwards [ev, hv] with p hp h
    change p.2.val i (t * p.1) = x.val i (t * g)
    have h₁ := p.2.property.1.2 i j (mem_univ _) _ hp _ h
    have h₂ := x.property.1.2 i j (mem_univ _) _ hj 1 (mem_of_mem_nhds j.around.property)
    simpa using h₁.trans h₂.symm

end

end TopologyByExample.OpenProblems.Resolved.MaskAction
