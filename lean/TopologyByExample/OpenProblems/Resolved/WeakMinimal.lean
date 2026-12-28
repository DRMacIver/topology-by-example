/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.Resolved.WeakColumns
public import TopologyByExample.OpenProblems.Definitions
import Mathlib.Topology.Algebra.Group.Neighborhood

/-!
# Minimality from the compact set of tests

In any coarser Hausdorff group topology, all commutators of a sufficiently
small element with the compact set of tests vanish at once. This recovers
the discrete row. Commutators with fixed rows recover the weak column.
Removing the column then leaves just a central bit.
The compact test argument is adapted from `TransversalHeisenberg`, in the
solutions file `TopologicalGroups.lean`.

This file was written by Codex (OpenAI's GPT-6 model) working under the
direction of Evgenii Pavlov.
-/

open Set Filter Topology Function
open scoped commutatorElement

namespace TopologyByExample.OpenProblems.Resolved.WeakPair

variable {M : Type} [Group M]

private def bad (φ : G ≃* M) : Set M := (φ ∘ bit) '' ({0} : Set B)ᶜ

private theorem bad_closed [TopologicalSpace M] [T2Space M] (φ : G ≃* M) : IsClosed (bad φ) :=
  ((Set.toFinite _).image _).isClosed

private theorem one_good (φ : G ≃* M) : 1 ∉ bad φ := by
  rintro ⟨b, hb, h⟩
  exact hb (congrArg G.z (φ.injective (h.trans (map_one φ).symm)))

private theorem bit_good (φ : G ≃* M) {b : B} (h : φ (bit b) ∉ bad φ) : b = 0 := by
  by_contra hb
  exact h ⟨b, hb, rfl⟩

variable [TopologicalSpace M] [IsTopologicalGroup M] [T2Space M]

private theorem small_row (φ : G ≃* M) (hφ : Continuous φ) :
    ∀ᶠ m in 𝓝 (1 : M), (φ.symm m).d = 0 := by
  let q := fun p : M × G ↦ ⁅p.1, φ p.2⁆
  have hq : Continuous q := by
    simp only [q, commutatorElement_def]
    fun_prop
  have hsub : ({1} : Set M) ×ˢ tests ⊆ q ⁻¹' (bad φ)ᶜ := by
    rintro ⟨m, g⟩ ⟨hm, -⟩
    change m = 1 at hm
    change ⁅m, φ g⁆ ∉ bad φ
    rw [hm, commutatorElement_one_left]
    exact one_good φ
  obtain ⟨U, V, hU, -, h₁, hV, hs⟩ :=
    generalized_tube_lemma isCompact_singleton tests_compact
      ((bad_closed φ).isOpen_compl.preimage hq) hsub
  filter_upwards [hU.mem_nhds (h₁ (mem_singleton 1))] with m hm
  have he (e : D) (he : axis e ∈ tests) : pair e (φ.symm m).d = 0 := by
    rw [pair_comm]
    apply bit_good φ
    rw [← comm_axis, map_commutatorElement, φ.apply_symm_apply]
    exact hs (show (m, axis e) ∈ U ×ˢ V from ⟨hm, hV he⟩)
  apply Prod.ext <;> ext n
  · exact (test_left _ n).symm.trans (he _ (Or.inl (Or.inr ⟨n, rfl⟩)))
  · exact (test_right _ n).symm.trans (he _ (Or.inr (Or.inr ⟨n, rfl⟩)))

private theorem column_limits (φ : G ≃* M) (d : D) :
    Tendsto (fun m ↦ pair d (φ.symm m).e) (𝓝 1) (𝓝 0) := by
  have hq : Continuous (fun m : M ↦ ⁅φ (row d), m⁆) := by
    simp only [commutatorElement_def]
    fun_prop
  have h := hq.continuousAt (x := 1)
  have ht : ∀ᶠ m in 𝓝 (1 : M), ⁅φ (row d), m⁆ ∉ bad φ :=
    h.preimage_mem_nhds ((bad_closed φ).isOpen_compl.mem_nhds
      (by rw [commutatorElement_one_right]; exact one_good φ))
  apply tendsto_const_nhds.congr'
  filter_upwards [ht] with m hm
  symm
  apply bit_good φ
  rw [← comm_row, map_commutatorElement, φ.apply_symm_apply]
  exact hm

private theorem small_bit (φ : G ≃* M) (hφ : Continuous φ) :
    ∀ᶠ m in 𝓝 (1 : M), (φ.symm m).z = 0 := by
  have he : Tendsto (fun m ↦ axis (φ.symm m).e) (𝓝 1) (𝓝 1) :=
    tendsto_axis (column_limits φ)
  have ht : Tendsto (fun m ↦ (φ (axis (φ.symm m).e))⁻¹ * m) (𝓝 1) (𝓝 1) := by
    simpa using (hφ.continuousAt.tendsto.comp he).inv.mul
      (tendsto_id (α := M) (x := 𝓝 1))
  filter_upwards [small_row φ hφ,
    ht.eventually ((bad_closed φ).isOpen_compl.mem_nhds (one_good φ))] with m hm h
  have heq : (axis (φ.symm m).e)⁻¹ * φ.symm m = bit (φ.symm m).z := by
    simp [mul_mk, inv_mk, axis, bit, hm, zero_pair]
  apply bit_good φ
  rw [← heq, map_mul, map_inv, φ.apply_symm_apply]
  exact h

private theorem continuous_symm (φ : G ≃* M) (hφ : Continuous φ) : Continuous φ.symm := by
  apply continuous_of_continuousAt_one φ.symm
  rw [ContinuousAt, map_one]
  apply emb.tendsto_nhds_iff.mpr
  have he : Tendsto (fun m ↦ weak (φ.symm m).e) (𝓝 1) (𝓝 (weak 0)) := by
    rw [weak_zero]
    exact tendsto_pi_nhds.mpr (column_limits φ)
  have hd : Tendsto (fun m ↦ (φ.symm m).d) (𝓝 1) (𝓝 0) :=
    tendsto_const_nhds.congr' ((small_row φ hφ).mono fun _ h ↦ h.symm)
  have hz : Tendsto (fun m ↦ (φ.symm m).z) (𝓝 1) (𝓝 0) :=
    tendsto_const_nhds.congr' ((small_bit φ hφ).mono fun _ h ↦ h.symm)
  exact hd.prodMk_nhds (he.prodMk_nhds hz)

/-- The discrete-row, weak-column group is minimal. -/
public theorem minimal : IsMinimalGroup G := by
  refine ⟨inferInstance, inferInstance, fun t hle ht ht₂ ↦ le_antisymm ?_ hle⟩
  exact continuous_id_iff_le.mp (@continuous_symm G _ t ht ht₂ (MulEquiv.refl _)
    (continuous_id_of_le hle))

end TopologyByExample.OpenProblems.Resolved.WeakPair
