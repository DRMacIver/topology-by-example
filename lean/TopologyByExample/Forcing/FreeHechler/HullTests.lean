/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.FreeHechler.Submodel
import TopologyByExample.Forcing.Definability.Choice
import TopologyByExample.Forcing.LadderRows.HeightModel
import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# Reading a bit beyond the model of a point

For every index below ω₁ take a countable elementary submodel containing
the index and the same fixed parameters. Definability of Skolem hulls lets
us choose a single ground function assigning to each index the first bit
in the block at the height of its model.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.Book

open TransitiveModel

variable {M : CTM.{u}} {A f : ZFSet.{u}}

local notation "W" => aleph1In M.carrier

/-- Simultaneously assign the coordinates at which to test all the indices. -/
theorem exists_height_tests (B : Book M) (ha : A ∈ M.carrier) (xs : List ZFSet.{u})
    (hx : ∀ x ∈ xs, x ∈ M.carrier) (hf : f ∈ M.carrier)
    (hs : ZFSet.IsFunc (ZFSet.prod W ZFSet.omega) W f) :
    ∃ e ∈ M.carrier, ∀ i ∈ W, ∃ θ K, B.Submodel A θ K ∧ (∀ x ∈ xs, x ∈ K) ∧
      i ∈ K ∧ apply e i = apply f (ZFSet.pair (K ∩ W) ∅) := by
  obtain ⟨z, hz, hp⟩ := B.submodel_parameter ha xs hx
  obtain ⟨θ, hθ, hr, h1, hzD⟩ := exists_regular_uncountable_cardinal_with hz
  let D := heredCardLtIn M.carrier θ
  have hd : D ∈ M.carrier := heredCardLtIn_mem hθ
  have hoD : W ⊆ D := fun _ h ↦
    ordinal_mem_heredCardLtIn hθ hr.1 (hr.1.1.isTransitive.mem_trans h h1)
  have ho : W ∈ M.carrier := aleph1In_mem
  obtain ⟨R, hR, hw⟩ := exists_strictWellOrder_mem hd
  let K (i : ZFSet.{u}) := skolemHull D R {z, i}
  have hm (i) (hi : i ∈ W) :
      B.Submodel A θ (K i) ∧ (∀ x ∈ xs, x ∈ K i) ∧ i ∈ K i := by
    have hi' := trans ho hi
    have hsub : ({z, i} : ZFSet.{u}) ⊆ D := by
      intro y hy
      simp only [ZFSet.mem_insert_iff, ZFSet.mem_singleton] at hy
      rcases hy with rfl | rfl
      · exact hzD
      exact hoD hi
    have h := PPointLimit.model_hull hθ hr h1 hR hw (upair_mem hz hi') hsub
      (isCountableIn_upair hz hi')
    have hb : ({z, i} : ZFSet.{u}) ⊆ K i := skolemHull_subset_base hsub
    obtain ⟨hk, hk'⟩ := hp θ _ h (hb (by simp))
    exact ⟨hk, hk', hb (by simp)⟩
  obtain ⟨P, hP, hp'⟩ : ∃ P, Definable2 M.carrier P ∧ ∀ X L, P X L ↔ L = skolemHull D R X :=
    ⟨_, definable2_skolemHull hd hR, fun _ _ ↦ Iff.rfl⟩
  obtain ⟨e, he, -, he'⟩ := exists_selector_of_definable ho ho (P := fun i β ↦
    ∃ L ∈ M.carrier, P {z, i} L ∧ β = apply f (ZFSet.pair (L ∩ W) ∅))
    (by zfdef [hP]) fun i hi ↦ by
      have hk := (hm i hi).1
      have ht := ZFSet.pair_mem_prod.mpr ⟨hk.inter_aleph1_isOrdinal.2, ZFSet.omega_zero⟩
      exact ⟨_, apply_mem_codomain hs ht, K i, hk.internal, (hp' _ _).mpr rfl, rfl⟩
  refine ⟨e, he, fun i hi ↦ ?_⟩
  obtain ⟨L, -, hL, hβ⟩ := he' _ hi
  obtain ⟨hk, hx, hiK⟩ := hm _ hi
  rw [(hp' _ _).mp hL] at hβ
  exact ⟨θ, K i, hk, hx, hiK, hβ⟩

end TopologyByExample.Forcing.Book
