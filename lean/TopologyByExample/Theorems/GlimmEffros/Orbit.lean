/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Algebra.MulAction
public import Mathlib.Topology.MetricSpace.Polish
public import Mathlib.Topology.GDelta.MetrizableSpace

/-!
# Orbit closure and the Gδ alternative

Membership of a point in another point's orbit closure is Gδ, by testing
a countable base of the space. In particular, failure of the Gδ alternative
gives two distinct orbits with a common closure.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology

namespace TopologyByExample.GlimmEffros

open MulAction

open TopologicalSpace

variable (G : Type*) {X : Type*} [Group G] [TopologicalSpace X] [MulAction G X]
  [ContinuousConstSMul G X]

/-- The orbit equivalence relation considered as a set of pairs. -/
def relation (X : Type*) [MulAction G X] : Set (X × X) :=
  {p | p.2 ∈ orbit G p.1}

/-- Meeting an open set is an open condition on the starting point. -/
theorem isOpen_visits {U : Set X} (hU : IsOpen U) :
    IsOpen {x : X | (U ∩ orbit G x).Nonempty} := by
  have he : {x : X | (U ∩ orbit G x).Nonempty} =
      ⋃ g : G, (fun x : X ↦ g • x) ⁻¹' U := by
    ext x
    constructor
    · rintro ⟨_, h, g, rfl⟩
      exact mem_iUnion.mpr ⟨g, h⟩
    · intro h
      obtain ⟨g, hg⟩ := mem_iUnion.mp h
      exact ⟨_, hg, mem_orbit x g⟩
  rw [he]
  exact isOpen_iUnion fun g ↦ hU.preimage (continuous_const_smul g)

/-- The orbit closure relation is Gδ. -/
theorem isGδ_closure [PolishSpace X] :
    IsGδ {p : X × X | p.1 ∈ closure (orbit G p.2)} := by
  let V (U : Set X) := {x : X | (U ∩ orbit G x).Nonempty}
  have he : {p : X × X | p.1 ∈ closure (orbit G p.2)} =
      ⋂ U ∈ countableBasis X, (Prod.fst ⁻¹' U)ᶜ ∪ (Prod.snd ⁻¹' V U) := by
    ext p
    simp only [mem_ofPred_eq, (isBasis_countableBasis X).mem_closure_iff, mem_iInter,
      mem_union, mem_compl_iff, mem_preimage, V, imp_iff_not_or]
  rw [he]
  refine IsGδ.biInter (countable_countableBasis X) fun U hU ↦ ?_
  have ho := isOpen_of_mem_countableBasis hU
  have hf : Continuous (Prod.fst : X × X → X) := continuous_fst
  exact (ho.preimage hf).isClosed_compl.isGδ.union
    ((isOpen_visits G ho).preimage continuous_snd).isGδ

/-- An obstruction to the Gδ alternative. -/
structure Pair (X : Type*) [TopologicalSpace X] [MulAction G X] where
  /-- Point whose translates will approximate the embedding. -/
  x : X
  /-- A point with the same orbit closure and disjoint orbit. -/
  y : X
  /-- The two points are in distinct orbits. -/
  apart : y ∉ orbit G x
  /-- The first point is approximated by translates of the second. -/
  left : x ∈ closure (orbit G y)
  /-- The second point is approximated by translates of the first. -/
  right : y ∈ closure (orbit G x)

theorem isGδ_or_pair [PolishSpace X] :
    IsGδ (relation G X) ∨ Nonempty (Pair G X) := by
  refine or_iff_not_imp_right.mpr fun h ↦ ?_
  let R := {p : X × X | p.1 ∈ closure (orbit G p.2)}
  have he : relation G X = R ∩ Prod.swap ⁻¹' R := by
    ext ⟨x, y⟩
    constructor
    · intro hxy
      exact ⟨subset_closure (mem_orbit_symm.mp hxy), subset_closure hxy⟩
    · rintro ⟨hx, hy⟩
      by_contra hn
      exact h ⟨⟨x, y, hn, hx, hy⟩⟩
  rw [he]
  exact (isGδ_closure G).inter ((isGδ_closure G).preimage continuous_swap)

variable {G}

theorem Pair.smul_right (p : Pair G X) (g : G) :
    g • p.y ∈ closure (orbit G p.x) :=
  (mapsTo_smul_orbit g p.x).closure (continuous_const_smul g) p.right

end TopologyByExample.GlimmEffros
