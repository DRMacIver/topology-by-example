/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import Mathlib.Topology.Separation.GDelta
public import TopologyByExample.Theorems.CompactHausdorffProperties
public import TopologyByExample.Theorems.Submetrizable

/-!
# Radial spaces with Gδ points

A well-ordered net converging to a Gδ point outside its range has a cofinal
sequence. For each of countably many open sets whose intersection is the
singleton, choose an index beyond which the net stays in that open set. Take
the running maxima of these indices.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Filter

namespace TopologyByExample

/-- A radial space with Gδ points is Fréchet–Urysohn. -/
theorem RadialSpace.frechetUrysohn_of_isGδ {X : Type*} [TopologicalSpace X] [hr : RadialSpace X]
    (hg : ∀ x : X, IsGδ ({x} : Set X)) : FrechetUrysohnSpace X := by
  refine ⟨fun A x hx ↦ ?_⟩
  by_cases ha : x ∈ A
  · exact ⟨fun _ ↦ x, fun _ ↦ ha, tendsto_const_nhds⟩
  obtain ⟨S, _, _, _, hs, ht⟩ := hr.out A x hx
  obtain ⟨U, ho, he⟩ := (hg x).eq_iInter_nat
  have hxU : ∀ n, x ∈ U n := mem_iInter.mp (he ▸ mem_singleton x)
  choose s h using fun n ↦ mem_atTop_sets.mp (tendsto_nhds.mp ht (U n) (ho n) (hxU n))
  let r (n : ℕ) := (Finset.range (n + 1)).sup' ⟨n, Finset.mem_range.mpr (Nat.lt_succ_self n)⟩ s
  have hr' : Tendsto r atTop atTop := by
    refine tendsto_atTop.mpr fun t ↦ ?_
    have hne : t.val ∉ ⋂ n, U n := by
      rw [← he, mem_singleton_iff]
      exact fun htx ↦ ha (htx ▸ hs t.prop)
    obtain ⟨n, hn⟩ := not_forall.mp (mt mem_iInter.mpr hne)
    have hlt : t < s n := lt_of_not_ge (fun hle ↦ hn (h n t hle))
    exact eventually_atTop.mpr ⟨n, fun m hm ↦ hlt.le.trans <|
      Finset.le_sup' s (Finset.mem_range.mpr (Nat.lt_succ_of_le hm))⟩
  exact ⟨fun n ↦ (r n).val, fun n ↦ hs (r n).prop, ht.comp hr'⟩

/-- Every submetrizable radial space is Fréchet–Urysohn. -/
theorem RadialSpace.frechetUrysohn_of_submetrizable {X : Type*} [τ : TopologicalSpace X]
    [RadialSpace X] [h : SubmetrizableSpace X] : FrechetUrysohnSpace X := by
  apply RadialSpace.frechetUrysohn_of_isGδ
  intro x
  obtain ⟨t, ht, hm⟩ := h.exists_metrizable_le
  have hg : @IsGδ X t ({x} : Set X) := by
    let := t
    exact IsGδ.singleton x
  exact @IsGδ.preimage X X τ t id _ (@continuous_id_of_le X τ t ht) hg

end TopologyByExample
