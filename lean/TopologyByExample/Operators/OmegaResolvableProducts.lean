/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.OmegaResolvable
public import Mathlib.Data.Nat.Pairing
import Mathlib.Tactic.TypeStar

/-!
# Countable resolvability in sums and products

Countable resolvability is tested summand by summand. A single
ω-resolvable factor suffices for a product. A countable power admits
disjoint dense sets by prescribing tails when two values are available.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.OmegaResolvableSpace

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- A disjoint union has a countable resolution exactly when both summands do. -/
theorem sum_iff :
    OmegaResolvableSpace (X ⊕ Y) ↔ OmegaResolvableSpace X ∧ OmegaResolvableSpace Y := by
  refine ⟨fun h ↦ ⟨h.of_isOpenMap isOpenMap_inl, h.of_isOpenMap isOpenMap_inr⟩, ?_⟩
  rintro ⟨⟨A, ha, hd⟩, ⟨B, hb, he⟩⟩
  let D (i : ℕ) := {z | Sum.elim (· ∈ A i) (· ∈ B i) z}
  refine ⟨D, fun i ↦ ?_, fun i j hij ↦ disjoint_left.mpr ?_⟩
  · rintro (x | y)
    · exact (continuous_inl.closure_preimage_subset (D i)) (ha i x)
    exact (continuous_inr.closure_preimage_subset (D i)) (hb i y)
  rintro (x | y)
  · exact fun hx hy ↦ disjoint_left.mp (hd hij) hx hy
  exact fun hx hy ↦ disjoint_left.mp (he hij) hx hy

/-- A product with an ω-resolvable factor is ω-resolvable. -/
theorem prod_left : OmegaResolvableSpace X → OmegaResolvableSpace (X × Y) :=
  of_isOpenMap isOpenMap_fst

/-- A section over an isolated point is an open map. -/
theorem of_prod : OmegaResolvableSpace (X × Y) → HasIsolatedPoint Y → OmegaResolvableSpace X := by
  rintro h ⟨y, hy⟩
  refine h.of_isOpenMap (f := fun x ↦ (x, y)) fun A ha ↦ ?_
  rw [← prod_singleton]
  exact ha.prod hy

private theorem dense_tail (a : ℕ → X) :
    Dense {f : ℕ → X | ∀ᶠ i in atTop, f i = a i} := by
  intro f
  let g (k i : ℕ) := if i < k then f i else a i
  have hg : Tendsto g atTop (𝓝 f) := tendsto_pi_nhds.mpr fun i ↦
    tendsto_const_nhds.congr' ((eventually_gt_atTop i).mono fun k hk ↦ (ite_eq_left hk).symm)
  exact mem_closure_of_tendsto hg (Eventually.of_forall fun k ↦
    (eventually_ge_atTop k).mono fun i hi ↦ ite_eq_right (not_lt.mpr hi))

/-- Distinct eventually prescribed tails give countably many disjoint dense sets. -/
theorem countablePower (h : Nontrivial X) : OmegaResolvableSpace (ℕ → X) := by
  obtain ⟨a, b, hab⟩ := exists_pair_ne X
  let t (n k : ℕ) := if k.unpair.1 = n then a else b
  refine ⟨fun n ↦ {f | ∀ᶠ k in atTop, f k = t n k}, fun n ↦ dense_tail (t n),
    fun i j hij ↦ disjoint_left.mpr ?_⟩
  intro f hi hj
  obtain ⟨N, hN⟩ := eventually_atTop.mp (Eventually.and hi hj)
  obtain ⟨hl, hr⟩ := hN (Nat.pair i N) (Nat.right_le_pair _ _)
  exact hab (by simpa [t, hij] using hl.symm.trans hr)

/-- In the nonempty case the singleton power gives the only exception. -/
theorem countablePower_iff [Nonempty X] : OmegaResolvableSpace (ℕ → X) ↔ Nontrivial X := by
  refine ⟨fun h ↦ ?_, countablePower⟩
  by_contra hn
  have : Subsingleton X := not_nontrivial_iff_subsingleton.mp hn
  exact h.infinite_open isOpen_univ univ_nonempty (toFinite _)

/-- Restricting disjoint dense sets from the quotient to their preimages. -/
theorem of_kolmogorov :
    OmegaResolvableSpace (SeparationQuotient X) → OmegaResolvableSpace X :=
  of_isOpenMap SeparationQuotient.isOpenMap_mk

/-- A nonempty space with an ω-resolvable countable power has two distinct points. -/
theorem of_countablePower [Nonempty X] : OmegaResolvableSpace (ℕ → X) → Nontrivial X :=
  countablePower_iff.mp

end TopologyByExample.OmegaResolvableSpace
