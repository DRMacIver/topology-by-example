/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ChartShrinking.Criteria
public import TopologyByExample.Theorems.ChartDiagonal.Components
public import TopologyByExample.Theorems.LocalHomotopy
public import TopologyByExample.Theorems.NormalCountablyMetacompact
public import TopologyByExample.Theorems.CompactHausdorffCore

/-!
# Shrinking in spaces of cardinality at most ℵ₁

The cardinality bound suffices by taking singleton pieces. Under CH
this applies in particular to spaces with open components, compact
neighbourhoods and countable local bases.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology

namespace TopologyByExample.ChartShrinking

open Cardinal hiding univ
open TopologicalSpace
open scoped Ordinal

universe u

variable {X : Type u} [TopologicalSpace X]

/-- Countable extent turns the local bound on components into a
cardinality bound for the entire space when components are open. -/
theorem components_card [T2Space X] [FirstCountableTopology X] [WeaklyLocallyCompactSpace X]
    (h : LocalHomotopy.OpenComponents X)
    (he : ∀ A : Set X, ¬ A.Countable → ∃ x, AccPt x (𝓟 A)) : #X ≤ 𝔠 := by
  let U := range (connectedComponent : X → Set X)
  have ho : ∀ u ∈ U, IsOpen u := forall_mem_range.mpr (LocalHomotopy.components_iff.mp h)
  have hc : ⋃₀ U = univ := eq_univ_of_forall fun x ↦
    mem_sUnion.mpr ⟨_, mem_range_self x, mem_connectedComponent⟩
  have hl : univ ⊆ low U := by
    intro x _
    refine (countable_singleton (connectedComponent x)).mono ?_
    rintro _ ⟨⟨y, rfl⟩, hy⟩
    exact connectedComponent_eq hy
  obtain ⟨A, ha, hn, he⟩ := select_low he ho hc hl
  have hA : #A ≤ 𝔠 := by
    let := hn.to_subtype
    exact mk_le_aleph0.trans aleph0_lt_continuum.le
  have hs (a : A) : #a ≤ 𝔠 := by
    obtain ⟨x, hx⟩ := ha a.property
    rw [← hx]
    exact ChartDiagonal.compact_component_card x
  rw [← mk_univ, ← univ_subset_iff.mp he]
  exact (mk_sUnion_le A).trans
    ((mul_le_mul' hA (ciSup_le' hs)).trans_eq continuum_mul_self)

/-- A small space is covered by ℵ₁ compact sets, including in higher
universes. -/
theorem compact_cover (h : #X ≤ ℵ₁) :
    ∃ K : OmegaOne → Set X, (∀ a, IsCompact (K a)) ∧ ∀ x, ∃ a, x ∈ K a := by
  have hm : #OmegaOne = ℵ₁ := by
    change #(ω₁ : Ordinal.{0}).ToType = _
    rw [mk_toType, Ordinal.card_omega]
  obtain ⟨f⟩ := Cardinal.lift_mk_le'.mp
    (show Cardinal.lift.{0} #X ≤ Cardinal.lift.{u} #OmegaOne by simpa [hm] using h)
  refine ⟨fun a ↦ {x | f x = a}, fun a ↦ Set.Subsingleton.isCompact ?_, fun x ↦ ⟨_, rfl⟩⟩
  exact fun _ hx _ hy ↦ f.injective (hx.trans hy.symm)

/-- In cardinality at most ℵ₁, countably tight normal Hausdorff spaces
of countable extent shrink whenever they are countably metacompact. -/
theorem small_shrinking [CountablyTightSpace X] [CountablyMetacompactSpace X]
    (ht : NormalSpace X ∧ T2Space X)
    (he : ∀ A : Set X, ¬ A.Countable → ∃ x, AccPt x (𝓟 A)) (h : #X ≤ ℵ₁) :
    ShrinkingSpace X := by
  have := ht.1
  have := ht.2
  have : CountablyParacompactSpace X := countablyParacompactSpace_of_normal_countablyMetacompact
  obtain ⟨K, hk, hc⟩ := compact_cover h
  exact shrinking_of_tight he K (fun a ↦ (hk a).isLindelof) hc

/-- The cardinality ℵ₁ case. -/
theorem aleph_one [CountablyTightSpace X] [CountablyMetacompactSpace X]
    (ht : NormalSpace X ∧ T2Space X)
    (he : ∀ A : Set X, ¬ A.Countable → ∃ x, AccPt x (𝓟 A)) (h : #X = ℵ₁) :
    ShrinkingSpace X :=
  small_shrinking ht he h.le

/-- The same criterion up to the continuum under CH. -/
theorem continuum [CountablyTightSpace X] [CountablyMetacompactSpace X]
    (ch : Cardinal.continuum.{0} = ℵ₁) (ht : NormalSpace X ∧ T2Space X)
    (he : ∀ A : Set X, ¬ A.Countable → ∃ x, AccPt x (𝓟 A)) (h : #X ≤ 𝔠) :
    ShrinkingSpace X :=
  small_shrinking ht he (h.trans_eq (by
    simpa using congrArg Cardinal.lift.{u, 0} ch))

/-- The CH conclusion in the setting of manifold charts, using only
open components, compact neighbourhoods and first countability. -/
theorem manifold [FirstCountableTopology X] [WeaklyLocallyCompactSpace X]
    [CountablyMetacompactSpace X] (ch : Cardinal.continuum.{0} = ℵ₁)
    (ht : NormalSpace X ∧ T2Space X)
    (h : LocalHomotopy.OpenComponents X)
    (he : ∀ A : Set X, ¬ A.Countable → ∃ x, AccPt x (𝓟 A)) :
    ShrinkingSpace X := by
  have := ht.2
  have : CountablyTightSpace X := CompactHausdorff.sequential_countablyTight
  exact continuum ch ht he (components_card h he)

end TopologyByExample.ChartShrinking
