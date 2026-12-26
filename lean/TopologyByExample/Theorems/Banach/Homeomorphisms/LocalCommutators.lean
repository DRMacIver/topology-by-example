/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Banach.Homeomorphisms.Displacement
public import Mathlib.Topology.ContinuousMap.Algebra
public import Mathlib.Topology.UnitInterval
import Mathlib.Topology.UrysohnsLemma

/-!
# Localizing commutators of continuous maps

Suppose a normal subgroup of the group of continuous maps from a compact
Hausdorff space into a topological group contains all commutators
supported in sufficiently small neighbourhoods. Then it contains the
commutators of constant maps with values in the path component of one.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set
open scoped commutatorElement

namespace TopologyByExample.Banach

variable {X G : Type*} [TopologicalSpace X] [CompactSpace X] [T2Space X]
  [Group G] [TopologicalSpace G] [IsTopologicalGroup G]

private theorem exists_nested_cutoffs {x : X} {U : Set X} (ho : IsOpen U) (hx : x ∈ U) :
    ∃ (V : Set X) (u v : C(X, unitInterval)), IsOpen V ∧ x ∈ V ∧
      (∀ y ∈ V, u y = 1) ∧ (∀ y ∉ U, u y = 0 ∧ v y = 0) ∧
      ∀ y, u y ≠ 0 → v y = 1 := by
  obtain ⟨W, hw, hxw, hwu, hwc⟩ := exists_open_between_and_isCompact_closure
    isCompact_singleton ho (singleton_subset_iff.mpr hx)
  obtain ⟨V, hv, hxv, hvw, hvc⟩ := exists_open_between_and_isCompact_closure
    isCompact_singleton hw hxw
  obtain ⟨u, hu₀, hu₁, hu⟩ := exists_continuous_zero_one_of_isCompact' hvc hw.isClosed_compl
    (disjoint_compl_right.mono_left hvw)
  obtain ⟨v, hv₀, hv₁, hi⟩ := exists_continuous_zero_one_of_isCompact' hwc ho.isClosed_compl
    (disjoint_compl_right.mono_left hwu)
  refine ⟨V, ⟨fun y ↦ ⟨u y, hu y⟩, u.continuous.subtype_mk _⟩,
    ⟨fun y ↦ ⟨v y, hi y⟩, v.continuous.subtype_mk _⟩, hv, singleton_subset_iff.mp hxv,
    fun y hy ↦ Subtype.ext (hu₁ (subset_closure hy)), fun y hy ↦ ?_, fun y hy ↦ ?_⟩
  · exact ⟨Subtype.ext (hu₀ (fun h ↦ hy (hwu (subset_closure h)))), Subtype.ext (hv₀ hy)⟩
  · exact Subtype.ext (hv₁ (subset_closure (of_not_not fun h ↦ hy (Subtype.ext (hu₀ h)))))

/-- Local commutator containment implies global commutator containment
for constant maps in the identity path component. -/
theorem constant_commutator_mem (N : Subgroup C(X, G)) [N.Normal]
    (hloc : ∀ x : X, ∃ U : Set X, IsOpen U ∧ x ∈ U ∧
      ∀ a b : C(X, G), (∀ y ∉ U, a y = 1) → (∀ y ∉ U, b y = 1) → ⁅a, b⁆ ∈ N)
    (P Q : C(unitInterval, G)) (hp : P 0 = 1) (hq : Q 0 = 1) :
    ⁅ContinuousMap.const X (P 1), ContinuousMap.const X (Q 1)⁆ ∈ N := by
  classical
  choose U ho hu hm using hloc
  choose V u v hv hx h₁ h₀ hs using fun x ↦ exists_nested_cutoffs (ho x) (hu x)
  let B := ContinuousMap.const X (Q 1)
  have hstep (s : Finset X) : ∃ t : C(X, unitInterval),
      (∀ x ∈ s, ∀ y ∈ V x, t y = 1) ∧ ⁅P.comp t, B⁆ ∈ N := by
    induction s using Finset.induction_on with
    | empty =>
      refine ⟨ContinuousMap.const X 0, by simp, ?_⟩
      have he : P.comp (ContinuousMap.const X 0) = 1 := ContinuousMap.ext fun _ ↦ hp
      rw [he, commutatorElement_one_left]
      exact N.one_mem
    | @insert x s _ ih =>
      obtain ⟨t, ht, hmem⟩ := ih
      let r : C(X, unitInterval) :=
        ⟨fun y ↦ max (t y) (u x y), t.continuous.max (u x).continuous⟩
      let D := P.comp r * (P.comp t)⁻¹
      have hd (y : X) (hy : u x y = 0) : D y = 1 := by
        have he : r y = t y := by
          change max (t y) (u x y) = _
          rw [hy, max_eq_left unitInterval.nonneg']
        change P (r y) * (P (t y))⁻¹ = 1
        rw [he, mul_inv_cancel]
      have hc : ⁅D, B⁆ ∈ N := by
        have he : ⁅D, B⁆ = ⁅D, Q.comp (v x)⁆ := by
          ext y
          change ⁅D y, Q 1⁆ = ⁅D y, Q (v x y)⁆
          by_cases hy : u x y = 0
          · rw [hd y hy, commutatorElement_one_left, commutatorElement_one_left]
          · rw [hs x y hy]
        rw [he]
        exact hm x _ _ (fun y hy ↦ hd y (h₀ x y hy).1)
          (fun y hy ↦ by rw [ContinuousMap.comp_apply, (h₀ x y hy).2, hq])
      refine ⟨r, fun a ha y hy ↦ ?_, ?_⟩
      · change max (t y) (u x y) = 1
        rcases Finset.mem_insert.mp ha with rfl | ha
        · rw [h₁ _ y hy, max_eq_right unitInterval.le_one']
        · rw [ht a ha y hy, max_eq_left unitInterval.le_one']
      · simpa only [D, inv_mul_cancel_right, inv_mul_cancel_left, mul_assoc, mul_inv_cancel,
          inv_mul_cancel, mul_one] using commutator_mul_mem hc hmem
  obtain ⟨s, hs'⟩ := isCompact_univ.elim_finite_subcover V hv
    (fun y _ ↦ mem_iUnion.mpr ⟨y, hx y⟩)
  obtain ⟨t, ht, he⟩ := hstep s
  have ht' : t = ContinuousMap.const X 1 := by
    apply ContinuousMap.ext
    intro y
    obtain ⟨x, hxs, hy⟩ := mem_iUnion₂.mp (hs' (mem_univ y))
    exact ht x hxs y hy
  rw [ht'] at he
  exact he

end TopologyByExample.Banach
