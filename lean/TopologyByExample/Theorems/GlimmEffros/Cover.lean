/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.GlimmEffros.Orbit
public import Mathlib.Topology.Maps.Proper.Basic
public import Mathlib.Topology.Compactness.SigmaCompact
public import Mathlib.Order.SetAccumulate

/-!
# Closed approximations to orbit equivalence

For a σ-compact acting group, restrict the action graph to an increasing
compact cover of the group. Projection away from each compact factor is
closed, so the orbit relation is Fσ.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology

namespace TopologyByExample.GlimmEffros

open MulAction

/-- An increasing closed exhaustion of the orbit relation containing the
diagonal at every stage. -/
structure Cover (G X : Type*) [Group G] [TopologicalSpace X] [MulAction G X] where
  /-- The closed approximations. -/
  R : ℕ → Set (X × X)
  /-- Each approximation is closed. -/
  closed : ∀ n, IsClosed (R n)
  /-- The approximations increase. -/
  mono : Monotone R
  /-- Every approximation contains the diagonal. -/
  refl : ∀ n x, (x, x) ∈ R n
  /-- The approximations exhaust orbit equivalence. -/
  cover : ∀ x y, y ∈ orbit G x ↔ ∃ n, (x, y) ∈ R n

variable {G X : Type*} [Group G] [TopologicalSpace X] [MulAction G X]

theorem Cover.subset (C : Cover G X) (n : ℕ) : C.R n ⊆ relation G X :=
  fun p h ↦ (C.cover p.1 p.2).mpr ⟨n, h⟩

/-- Turn any presentation as a countable union of closed sets into an
increasing closed exhaustion containing the diagonal. -/
theorem cover_of_closed [T2Space X] (R : ℕ → Set (X × X)) (hR : ∀ n, IsClosed (R n))
    (he : relation G X = ⋃ n, R n) : Nonempty (Cover G X) := by
  refine ⟨⟨fun n ↦ diagonal X ∪ accumulate R n, fun n ↦ isClosed_diagonal.union ?_,
    fun _ _ h ↦ union_subset_union_right _ (monotone_accumulate h),
    fun _ _ ↦ Or.inl rfl, ?_⟩⟩
  · rw [accumulate_def]
    exact (finite_Iic n).isClosed_biUnion fun i _ ↦ hR i
  · intro x y
    change (x, y) ∈ relation G X ↔ _
    rw [he]
    constructor
    · intro h
      obtain ⟨n, hn⟩ := mem_iUnion.mp h
      exact ⟨n, Or.inr (subset_accumulate hn)⟩
    · rintro ⟨n, h | h⟩
      · change x = y at h
        subst y
        rw [← he]
        exact mem_orbit_self x
      · exact accumulate_subset_iUnion n h

variable [TopologicalSpace G] [ContinuousSMul G X] [T2Space X]

private theorem isClosed_restricted {K : Set G} (hK : IsCompact K) :
    IsClosed {p : X × X | ∃ g ∈ K, g • p.1 = p.2} := by
  have : CompactSpace K := isCompact_iff_compactSpace.mp hK
  let R : Set ((X × X) × K) := {w | w.2.val • w.1.1 = w.1.2}
  have hc : IsClosed R :=
    isClosed_eq ((continuous_subtypeVal.comp continuous_snd).smul continuous_fst.fst)
      continuous_fst.snd
  have he : {p : X × X | ∃ g ∈ K, g • p.1 = p.2} = Prod.fst '' R := by
    ext p
    constructor
    · exact fun ⟨g, hg, he⟩ ↦ ⟨(p, ⟨g, hg⟩), he, rfl⟩
    · rintro ⟨⟨q, g⟩, h, rfl⟩
      exact ⟨g.val, g.property, h⟩
  rw [he]
  exact isClosedMap_fst_of_compactSpace _ hc

/-- Every continuous action of a σ-compact group on a Hausdorff space
has an Fσ orbit equivalence relation. -/
theorem cover_of_sigmaCompact [SigmaCompactSpace G] : Nonempty (Cover G X) := by
  refine cover_of_closed _ (fun n ↦ isClosed_restricted (isCompact_compactCovering G n)) ?_
  ext ⟨x, y⟩
  change y ∈ orbit G x ↔ _
  constructor
  · rintro ⟨g, rfl⟩
    obtain ⟨n, hn⟩ := exists_mem_compactCovering g
    exact mem_iUnion.mpr ⟨n, g, hn, rfl⟩
  · intro h
    obtain ⟨n, g, _, he⟩ := mem_iUnion.mp h
    exact ⟨g, he⟩

end TopologyByExample.GlimmEffros
