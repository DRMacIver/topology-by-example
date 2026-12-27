/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CircleTurns
public import Mathlib.Topology.GDelta.Basic
import Mathlib.Analysis.Normed.Module.Connected
import Mathlib.LinearAlgebra.Complex.FiniteDimensional
import Mathlib.Topology.Connected.Clopen
import Mathlib.Topology.Separation.Hausdorff
import Mathlib.Order.Filter.CountableInter

/-!
# Rational and irrational rotations of the circle

Roots of unity form a dense set on the unit circle, but the
complement is residual. More generally, countable sets can be
avoided on a residual set in any nontrivial connected T₁ space.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Filter Metric Set Topology

namespace TopologyByExample

/-- In a nontrivial preconnected T₁ space the complement of any
countable set is residual. -/
theorem compl_mem_residual_of_preconnected {X : Type*} [TopologicalSpace X]
    [PreconnectedSpace X] [T1Space X] [Nontrivial X] {S : Set X} (hs : S.Countable) :
    Sᶜ ∈ residual X := by
  have : Countable S := hs.to_subtype
  have ho (x : X) : Dense ({x}ᶜ : Set X) := by
    rw [dense_compl_singleton_iff_not_open]
    intro h
    have he := IsClopen.eq_univ ⟨isClosed_singleton, h⟩ (singleton_nonempty x)
    obtain ⟨y, hy⟩ := exists_ne x
    exact hy (show y ∈ ({x} : Set X) by rw [he]; trivial)
  have h : (⋂ x : S, {x.val}ᶜ) ∈ residual X :=
    countable_iInter_mem.mpr fun x ↦ residual_of_dense_open isOpen_compl_singleton (ho x.val)
  exact mem_of_superset h fun x hx hh ↦ mem_iInter.mp hx ⟨x, hh⟩ rfl

/-- The points of finite multiplicative order are dense on the circle. -/
theorem dense_isOfFinOrder_sphere :
    Dense {z : sphere (0 : ℂ) 1 | IsOfFinOrder z.val} := by
  intro z
  apply closure_subtype.mpr
  have h : z.val ∈ closure {w : ℂ | IsOfFinOrder w} :=
    closure_setOf_isOfFinOrder_complex.ge z.property
  refine closure_mono ?_ h
  intro w hw
  have hm : w ∈ sphere (0 : ℂ) 1 :=
    closure_setOf_isOfFinOrder_complex.le (subset_closure hw)
  exact ⟨⟨w, hm⟩, hw, rfl⟩

/-- A residual set of unit directions have infinite multiplicative order. -/
theorem eventually_not_isOfFinOrder_sphere :
    ∀ᶠ z in residual ↥(sphere (0 : ℂ) 1), ¬ IsOfFinOrder z.val := by
  have : PreconnectedSpace (sphere (0 : ℂ) 1) := isPreconnected_iff_preconnectedSpace.mp
    (isConnected_sphere (by rw [Complex.rank_real_complex]; exact Cardinal.one_lt_two)
      0 zero_le_one).isPreconnected
  have : Nontrivial (sphere (0 : ℂ) 1) :=
    nontrivial_coe_sort.mpr ⟨1, by simp, -1, by simp, by norm_num⟩
  exact compl_mem_residual_of_preconnected
    ((countable_setOf_isOfFinOrder ℂ).preimage (f := fun z : sphere (0 : ℂ) 1 ↦ z.val)
      Subtype.val_injective)

end TopologyByExample
