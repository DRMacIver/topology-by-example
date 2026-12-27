/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.OmegaResolvable
public import TopologyByExample.Operators.DenseSetExtensions
public import TopologyByExample.Operators.LindelofExtension
public import TopologyByExample.Operators.CofinitePoint
public import TopologyByExample.Operators.CofiniteLayerDensity
public import Mathlib.Data.Nat.Pairing
import Mathlib.Tactic.TypeStar

/-!
# Resolution in extensions by exceptional sets

The old space is open in an extension by a cofinite or co-countable
point. It is dense exactly when the new point is not isolated.
An infinite cofinite layer supplies disjoint dense sets directly.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X]

namespace LindelofExtension

private theorem dense_point (hc : ¬ Countable X) :
    DenseRange (point : X → LindelofExtension X) := by
  rw [DenseRange, range_point, dense_compl_singleton_iff_not_open]
  exact fun ho ↦ hc (open_top_iff.mp ho)

/-- A one-point Lindelöf extension is resolvable precisely over an
uncountable resolvable space. -/
theorem resolvable_iff : ResolvableSpace (LindelofExtension X) ↔
    ResolvableSpace X ∧ ¬ Countable X := by
  refine ⟨fun h ↦ ⟨h.of_isOpenMap isOpenEmbedding_point.isOpenMap, fun hc ↦
    h.no_isolated (isolated_iff.mpr (.inl hc))⟩, ?_⟩
  rintro ⟨h, hc⟩
  exact h.map point_injective isOpenEmbedding_point.continuous (dense_point hc)

/-- A one-point Lindelöf extension is ω-resolvable precisely over an
uncountable ω-resolvable space. -/
theorem omegaResolvable_iff : OmegaResolvableSpace (LindelofExtension X) ↔
    OmegaResolvableSpace X ∧ ¬ Countable X := by
  refine ⟨fun h ↦ ⟨h.of_isOpenMap isOpenEmbedding_point.isOpenMap,
    (resolvable_iff.mp h.resolvable).2⟩, ?_⟩
  rintro ⟨h, hc⟩
  exact h.map isOpenEmbedding_point.continuous point_injective (dense_point hc)

end LindelofExtension

namespace CofinitePoint

private theorem dense_base (hf : ¬ Finite X) : DenseRange (base : X → CofinitePoint X) := by
  have : Infinite X := not_finite_iff_infinite.mp hf
  refine dense_iff_inter_open.mpr ?_
  rintro U hu ⟨z, hx⟩
  cases z with
  | base x => exact ⟨_, hx, mem_range_self x⟩
  | point =>
    obtain ⟨y, hy, hn⟩ := (infinite_range_of_injective base_injective).exists_notMem_finite
      (hu.2 hx)
    exact ⟨y, not_not.mp hn, hy⟩

/-- A cofinite-point extension is resolvable over exactly the infinite resolvable spaces. -/
theorem resolvable_iff : ResolvableSpace (CofinitePoint X) ↔ ResolvableSpace X ∧ ¬ Finite X := by
  refine ⟨fun h ↦ ⟨h.of_isOpenMap openEmbedding.isOpenMap, fun hf ↦
    h.no_isolated ⟨point, ?_⟩⟩, ?_⟩
  · have := finite_iff.mpr hf
    exact ⟨by simp [preimage], fun _ ↦ toFinite _⟩
  rintro ⟨h, hf⟩
  exact h.map base_injective openEmbedding.continuous (dense_base hf)

/-- The same criterion applies to a countable resolution. -/
theorem omegaResolvable_iff : OmegaResolvableSpace (CofinitePoint X) ↔
    OmegaResolvableSpace X ∧ ¬ Finite X := by
  refine ⟨fun h ↦ ⟨h.of_isOpenMap openEmbedding.isOpenMap,
    (resolvable_iff.mp h.resolvable).2⟩, ?_⟩
  rintro ⟨h, hf⟩
  exact h.map openEmbedding.continuous base_injective (dense_base hf)

/-- Adding a second cofinite point leaves the criterion unchanged. -/
theorem double_resolvable_iff :
    ResolvableSpace (CofinitePoint (CofinitePoint X)) ↔ ResolvableSpace X ∧ ¬ Finite X := by
  rw [resolvable_iff, resolvable_iff, finite_iff, and_assoc, and_self]

/-- Adding a second cofinite point leaves the countable criterion unchanged. -/
theorem double_omegaResolvable_iff : OmegaResolvableSpace (CofinitePoint (CofinitePoint X)) ↔
    OmegaResolvableSpace X ∧ ¬ Finite X := by
  rw [omegaResolvable_iff, omegaResolvable_iff, finite_iff, and_assoc, and_self]

end CofinitePoint

namespace CofiniteLayer

/-- The cofinite layer itself admits a sequence of disjoint dense sets. -/
theorem omegaResolvable {Y : Type*} [Infinite Y] : OmegaResolvableSpace (CofiniteLayer X Y) := by
  let e := Infinite.natEmbedding Y
  let D (i : ℕ) := range fun j ↦ e (Nat.pair i j)
  have hi (i : ℕ) : (D i).Infinite := infinite_range_of_injective fun _ _ he ↦
    (Nat.pair_eq_pair.mp (e.injective he)).2
  refine ⟨fun i ↦ fresh '' D i, fun i ↦ dense_of_infinite (hi i),
    fun i j hij ↦ disjoint_left.mpr ?_⟩
  rintro _ ⟨_, ⟨m, rfl⟩, rfl⟩ ⟨_, ⟨k, rfl⟩, he⟩
  exact hij (Nat.pair_eq_pair.mp (e.injective (fresh.inj he))).1.symm

end CofiniteLayer

end TopologyByExample
