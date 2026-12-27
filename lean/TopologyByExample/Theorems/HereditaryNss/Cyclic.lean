/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.HereditaryNss.AbelianSmall
public import TopologyByExample.Theorems.HereditaryNss.Power
public import Mathlib.GroupTheory.OrderOfElement

/-!
# Closed cyclic groups singled out by a character

If a character has infinite order at a point, its kernel misses the cyclic
subgroup. The local test on that subgroup forces its closure to have no
small subgroups.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

namespace TopologyByExample.HereditaryNss

open Set Topology Filter Function

open OpenProblems.Solutions.CompactAbelian

variable {A : Type} [CommGroup A] [TopologicalSpace A] [IsTopologicalGroup A]
  [T2Space A] [CompactSpace A]

local notation "Char" => ContinuousMonoidHom A Circle

/-- The circle has a test neighbourhood given by the right half-plane. -/
theorem small_circle : Small Circle := by
  refine ⟨halfPlane, isOpen_halfPlane.mem_nhds one_mem_halfPlane,
    fun H h ↦ bot_unique fun y hy ↦ Subgroup.mem_bot.mpr ?_⟩
  exact eq_one_of_forall_pow_mem_halfPlane y fun n _ ↦ h (H.pow_mem hy n)

omit [CompactSpace A] [T2Space A] in
/-- A character detecting every nonzero power yields a neighbourhood test on
the closed cyclic subgroup. -/
theorem small_cyclic (h : LocalTest A) (χ : Char) {x : A} (hx : ¬ IsOfFinOrder (χ x)) :
    Small (Subgroup.zpowers x).topologicalClosure := by
  let D := Subgroup.zpowers x
  let W := D.topologicalClosure
  obtain ⟨U, hu, ht⟩ := h D
  obtain ⟨V, hv, hc, hs⟩ := exists_mem_nhds_isClosed_subset hu
  have hw : χ ⁻¹' halfPlane ∈ 𝓝 (1 : A) :=
    χ.continuous.continuousAt.preimage_mem_nhds
      (by
        change halfPlane ∈ 𝓝 (χ 1)
        rw [map_one]
        exact isOpen_halfPlane.mem_nhds one_mem_halfPlane)
  refine ⟨W.subtype ⁻¹' (V ∩ χ ⁻¹' halfPlane),
    continuous_subtypeVal.continuousAt.preimage_mem_nhds (inter_mem hv hw), fun H hh ↦ ?_⟩
  let E := H.map W.subtype
  have he : (E : Set A) ⊆ V ∩ χ ⁻¹' halfPlane := by
    rintro _ ⟨y, hy, rfl⟩
    exact hh hy
  have hn : (E.topologicalClosure : Set A) ⊆ U :=
    (closure_minimal (he.trans inter_subset_left) hc).trans hs
  have hker : E.topologicalClosure ≤ χ.toMonoidHom.ker := by
    apply E.topologicalClosure_minimal _ (isClosed_eq χ.continuous continuous_const)
    intro y hy
    exact eq_one_of_forall_pow_mem_halfPlane (χ y) fun n _ ↦ by
      rw [← map_pow]
      exact (he (E.pow_mem hy n)).2
  have hd (y : A) (hy : y ∈ E.topologicalClosure) (hD : y ∈ D) : y = 1 := by
    obtain ⟨m, rfl⟩ := Subgroup.mem_zpowers_iff.mp hD
    have h₁ : χ (x ^ m) = 1 := hker hy
    rw [map_zpow] at h₁
    by_cases hm : m = 0
    · rw [hm, zpow_zero]
    exact (hx (isOfFinOrder_iff_zpow_eq_one.mpr ⟨m, hm, h₁⟩)).elim
  refine bot_unique fun y hy ↦ Subgroup.mem_bot.mpr (Subtype.ext ?_)
  exact ht _ inferInstance E.isClosed_topologicalClosure hn hd y
    (E.le_topologicalClosure ⟨y, hy, rfl⟩) y.property

end TopologyByExample.HereditaryNss
