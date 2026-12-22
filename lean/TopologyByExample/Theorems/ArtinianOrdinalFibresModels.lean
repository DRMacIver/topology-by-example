/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ArtinianOrdinalFibresGroups
public import TopologyByExample.Theorems.ArtinianOrdinalFibresPoints
public import TopologyByExample.Theorems.ArtinianOrdinalFibresSize

/-!
# Realising prescribed cardinalities of the levels of an ordinal

The criteria for the topology, cardinality and homeomorphism group apply
simultaneously to any ordinal sequence of nonzero cardinals.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Topology TopologicalSpace
open Cardinal hiding univ
open Ordinal hiding univ

namespace TopologyByExample.OrdinalFibres

universe u

variable {a : Ordinal.{u}}

/-- Properties of an ordinal with positive fibre sizes `m` indexed from the
first level `b`, with at least one nonsingleton fibre. -/
structure RealizesSizes (m : LowerOrdinal a → Cardinal.{u}) (b : LowerOrdinal a)
    (X : Type u) [TopologicalSpace X] : Prop where
  /-- Descending chains of open sets stabilise. -/
  artinian : ArtinianSpace X
  /-- The open sets form a chain. -/
  hereditarilyConnected : HereditarilyConnectedSpace X
  /-- Some two points are topologically indistinguishable. -/
  not_t0 : ¬T0Space X
  /-- The space is indiscrete exactly for one level. -/
  indiscrete : IndiscreteTopology X ↔ a.card ≤ 1
  /-- The cardinality of the disjoint union. -/
  cardinality : #X = Cardinal.sum m
  /-- A test for each infinite upper bound on the cardinality. -/
  bound : ∀ κ : Cardinal.{u}, ℵ₀ ≤ κ → (#X ≤ κ ↔ a.card ≤ κ ∧ ∀ i, m i ≤ κ)
  /-- Finiteness of the topology. -/
  finiteOpens : Finite (Opens X) ↔ a.card < ℵ₀
  /-- Existence of a countable basis. -/
  secondCountable : SecondCountableTopology X ↔ a.card ≤ ℵ₀
  /-- A continuum bound on the size of a basis. -/
  weight : WeightAtMostContinuum X ↔ a.card ≤ 𝔠
  /-- Finiteness of the underlying set. -/
  finite : Finite X ↔ a.card < ℵ₀ ∧ ∀ i, m i < ℵ₀
  /-- Finiteness of the least neighbourhoods. -/
  locallyFinite : LocallyFiniteSpace X ↔ a ≤ ω ∧ ∀ i, m i < ℵ₀
  /-- Countability of the least neighbourhoods. -/
  locallyCountable : LocallyCountableSpace X ↔ a ≤ ω₁ ∧ ∀ i, m i ≤ ℵ₀
  /-- The finite subcover condition. -/
  compact : CompactSpace X ↔ a.cof < ℵ₀
  /-- The countable subcover condition. -/
  lindelof : LindelofSpace X ↔ a.cof ≤ ℵ₀
  /-- Isolation of a point at the first level. -/
  isolated : HasIsolatedPoint X ↔ m b = 1
  /-- Existence of a closed point at a final level. -/
  closed : HasClosedPoint X ↔ ∃ i, IsTop i ∧ m i = 1
  /-- A point of the least fibre is generic. -/
  generic : HasGenericPoint X
  /-- Existence of a focal point at a final level. -/
  focal : HasFocalPoint X ↔ ∃ i : LowerOrdinal a, IsTop i
  /-- Existence of injective paths between arbitrary distinct points. -/
  injectivePaths : InjectivelyPathConnectedSpace X ↔ 𝔠 ≤ m b
  /-- Existence of a basis of injectively path connected neighbourhoods. -/
  localInjectivePaths : LocallyInjectivelyPathConnectedSpace X ↔ 𝔠 ≤ m b
  /-- Fixed points of self-homeomorphisms. -/
  fixed : HomeomorphismFixedPointProperty X ↔ ∃ i, m i = 1
  /-- Nontriviality of every point stabilizer. -/
  stabilizers : (∀ x : X, ∃ e : X ≃ₜ X, e x = x ∧ e ≠ Homeomorph.refl _) ↔
    (∃ i, 2 < m i) ∨ ∃ i j, i ≠ j ∧ 1 < m i ∧ 1 < m j
  /-- Commutativity of the homeomorphism group. -/
  abelian : AbelianHomeomorphismGroup X ↔ ∀ i, m i ≤ 2
  /-- Periodicity of every self-homeomorphism. -/
  torsion : TorsionHomeomorphismGroup X ↔ ∃ n : ℕ, ∀ i, m i ≤ n
  /-- Countability of the group. -/
  countableGroup : CountableHomeomorphismGroup X ↔
    (∀ i, m i < ℵ₀) ∧ {i | 1 < m i}.Finite
  /-- Finiteness of the group. -/
  finiteGroup : FiniteHomeomorphismGroup X ↔
    (∀ i, m i < ℵ₀) ∧ {i | 1 < m i}.Finite

/-- Realise a prescribed family of positive cardinals, at least one greater
than one, by a non-T₀ hereditarily connected Artinian space. -/
theorem exists_with_sizes (m : LowerOrdinal a → Cardinal.{u}) (hp : ∀ i, 0 < m i)
    (hn : ∃ i, 1 < m i) {b : LowerOrdinal a} (hb : IsBot b) :
    ∃ (X : Type u) (_ : TopologicalSpace X), RealizesSizes m b X := by
  let F (i : LowerOrdinal a) := (m i).out
  have he (i) : #(F i) = m i := mk_out _
  have hne (i) : Nonempty (F i) := mk_ne_zero_iff.mp (by rw [he]; exact (hp i).ne')
  have hs (i) : Subsingleton (F i) ↔ m i = 1 := by
    rw [← le_one_iff_subsingleton, he]
    exact ⟨fun h ↦ le_antisymm h (Cardinal.one_le_iff_pos.mpr (hp i)), Eq.le⟩
  have ht (i) : Nontrivial (F i) ↔ 1 < m i := by rw [← one_lt_iff_nontrivial, he]
  have hf (i) : Finite (F i) ↔ m i < ℵ₀ := by rw [← mk_lt_aleph0_iff, he]
  have hc (i) : Countable (F i) ↔ m i ≤ ℵ₀ := by rw [← mk_le_aleph0_iff, he]
  obtain ⟨i, hi⟩ := hn
  have : Nontrivial (F i) := (ht i).mpr hi
  have : Nontrivial (OrdinalFibres F) := (point_injective (F := F) i).nontrivial
  obtain ⟨hiso, hcl, hgen, hfoc⟩ := endpoints (F := F)
  obtain ⟨hlocal, hpath⟩ := injective_paths (F := F) hb
  refine ⟨OrdinalFibres F, inferInstance, ?_⟩
  exact {
    artinian := inferInstance
    hereditarilyConnected := inferInstance
    not_t0 := fun h ↦ hi.ne' ((hs i).mp (t0_iff.mp h i))
    indiscrete := by rw [indiscrete_iff, ← LowerOrdinal.cardinality, le_one_iff_subsingleton]
    cardinality := by rw [cardinality, funext he]
    bound := fun _ h ↦ by simp only [cardinality_le_iff h, he]
    finiteOpens := finiteOpens_iff
    secondCountable := secondCountable_iff
    weight := weight_iff
    finite := by simp only [finite_iff, hf]
    locallyFinite := by simp only [locallyFinite_iff, hf]
    locallyCountable := by simp only [locallyCountable_iff, hc]
    compact := compact_iff
    lindelof := lindelof_iff
    isolated := by
      rw [hiso]
      exact ⟨fun ⟨j, hj, h⟩ ↦ (hs b).mp (le_antisymm (hj b) (hb j) ▸ h),
        fun h ↦ ⟨b, hb, (hs b).mpr h⟩⟩
    closed := by simp only [hcl, hs]
    generic := hgen.mpr ⟨b, hb⟩
    focal := hfoc
    injectivePaths := by rwa [he] at hpath
    localInjectivePaths := by rwa [he] at hlocal
    fixed := by simp only [hfpp_iff, hs]
    stabilizers := by simp only [stabilizers, ht, he]
    abelian := by simp only [abelian_iff, he]
    torsion := by simp only [torsion_iff, he]
    countableGroup := by simp only [size_group.1, hf, ht]
    finiteGroup := by simp only [size_group.2, hf, ht]
  }

end TopologyByExample.OrdinalFibres
