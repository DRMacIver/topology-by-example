/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.TorontoRanks
public import TopologyByExample.Theorems.EarlierFibres
public import TopologyByExample.Theorems.TorontoHomotopyPaths
import TopologyByExample.Theorems.ForcingBaseTwin092

/-!
# Compact images and paths in Toronto spaces of regular cardinality

When the power set of each smaller set is strictly smaller than the
power set of X, an uncountable compact image from a space with a
countable k-network must be dense and contain a sequence tending to
every point. The image itself cannot have a countable k-network.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set Topology TopologicalSpace Filter Cardinal

namespace TopologyByExample

universe u

variable {X : Type u} [TopologicalSpace X] {Y : Type*} [TopologicalSpace Y]

/-- An uncountable compact image of a space with a countable k-network
in a T₁ space ordered with closed initial segments in proper closed sets
is dense and admits a sequence tending to every point. The image itself
has no countable k-network. -/
theorem HasClosedInitialSegments.compact_image [T1Space X] [CompactSpace Y]
    [CountableKNetwork Y] {α : Type*} [LinearOrder α] {r : X → α}
    (hr : HasClosedInitialSegments r) (hi : Function.Injective r) {p : Y → X}
    (hp : Continuous p) (hu : ¬(range p).Countable) :
    DenseRange p ∧ ¬CountableKNetwork (range p) ∧
      ∃ y : ℕ → X, (∀ n, y n ∈ range p) ∧ ∀ z, Tendsto y atTop (𝓝 z) := by
  obtain ⟨y, hy, ht⟩ := hr.exists_sequence hi hp hu
  refine ⟨fun z ↦ mem_closure_of_tendsto (ht z) (Eventually.of_forall hy),
    fun _ ↦ hu (hr.countable_compact hi (isCompact_range hp)), y, hy, ht⟩

namespace TorontoSpace

variable [TorontoSpace X] [Infinite X] [T1Space X]

/-- Compact image restrictions for an infinite T₁ Toronto space of regular
cardinality, assuming the power set of each smaller set is strictly smaller. -/
theorem compact_image_of_gap [CompactSpace Y] [CountableKNetwork Y]
    (hi : ¬HasIsolatedPoint X) (hreg : (#X).IsRegular)
    (gap : ∀ A : Set X, #A < #X → (2 : Cardinal) ^ #A < (2 : Cardinal) ^ #X)
    {p : Y → X} (hp : Continuous p) (hu : ¬(range p).Countable) :
    DenseRange p ∧ ¬CountableKNetwork (range p) ∧
      ∃ y : ℕ → X, (∀ n, y n ∈ range p) ∧ ∀ z, Tendsto y atTop (𝓝 z) := by
  obtain ⟨r, hr⟩ := exists_rank hi hreg gap
  exact hr.compact_image r.injective hp hu

/-- Under GCH every nonconstant path in an infinite T₁ Toronto space of
regular cardinality is dense. Its range contains a sequence tending to all
points and has no countable k-network. -/
theorem path_image_gch (hreg : (#X).IsRegular) (hgch : Cardinals.GCH.{u})
    {p : unitInterval → X} (hp : Continuous p) (hne : ∃ s t, p s ≠ p t) :
    DenseRange p ∧ ¬CountableKNetwork (range p) ∧
      ∃ y : ℕ → X, (∀ n, y n ∈ range p) ∧ ∀ z, Tendsto y atTop (𝓝 z) := by
  obtain ⟨s, t, hst⟩ := hne
  let q : Path (p 0) (p 1) := ⟨⟨p, hp⟩, rfl, rfl⟩
  have hj (u : unitInterval) : Joined (p 0) (p u) := by
    change Joined (p 0) (q u)
    simpa only [Path.extend_zero, Path.extend_extends'] using
      (show Joined (q.extend 0) (q.extend u) from ⟨q.truncateOfLE u.property.1⟩)
  have : PathConnectedSpace X := pathConnected_of_joined hst ((hj s).symm.trans (hj t))
  have hi : ¬HasIsolatedPoint X := by
    rintro ⟨x, hx⟩
    have hs := small_compl_of_isOpen hx (singleton_nonempty _)
    have he := mk_compl_of_infinite _ hs
    rw [compl_compl, mk_singleton] at he
    exact one_lt_aleph0.not_ge ((aleph0_le_mk X).trans_eq he.symm)
  have := CountableKNetwork.of_secondCountable (X := unitInterval)
  apply compact_image_of_gap hi hreg (fun _ h ↦ TorontoTraces.gap_gch hgch h) hp
  intro hc
  have := hc.to_subtype
  exact hst (congrArg Subtype.val (PreconnectedSpace.constant_of_countable
    (x := s) (y := t) inferInstance hp.rangeFactorization))

end TorontoSpace

end TopologyByExample
