/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Order.Filter.Ultrafilter.Basic
public import Mathlib.SetTheory.Cardinal.Arithmetic
public import Mathlib.Topology.Compactification.StoneCech
public import TopologyByExample.Spaces.StoneCechNaturals
public import TopologyByExample.Theorems.Disconnectedness
public import TopologyByExample.Theorems.PolishSpacesProperties

/-!
# The branch-ultrafilter subspace of `βℕ`

We construct the subspace `Space = ℕ ∪ range branchUltrafilter ⊆ βℕ` (`Ultrafilter ℕ`) using the
continuum-sized family of nonprincipal branch ultrafilters from `StoneCechNaturals`:
* **`#Space = 𝔠`:** union of a countable set (`ℕ`) and `range branchUltrafilter` of cardinality `𝔠`.
* **Sequentially discrete:** subspace of `Ultrafilter ℕ`, which is extremally disconnected
  (`StoneCechNaturals.extremallyDisconnected`) and hence sequentially discrete
  (`SequentiallyDiscreteSpace.of_extremallyDisconnected`).
* **Not countable dense homogeneous:** `D₁ = ℕ` and `D₂ = ℕ ∪ {p}` (for any branch ultrafilter `p`)
  are both countable dense subsets of `Space`, yet every point of `D₁` is isolated in `Space`
  whereas `p` is not, so no autohomeomorphism of `Space` can map `D₁` onto `D₂`.

This file was written by Antigravity (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it. It was factored out of
`OpenProblems.Solutions.TbeOp11100` by Antigravity working under the direction of David R. MacIver.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace Cardinal
open TopologyByExample
open TopologyByExample.StoneCechNaturals

namespace TopologyByExample.BetaNatBranchSubspace

/-- The subspace `ℕ ∪ range branchUltrafilter ⊆ Ultrafilter ℕ`. -/
noncomputable def carrier : Set (Ultrafilter ℕ) :=
  range (pure : ℕ → Ultrafilter ℕ) ∪ range branchUltrafilter

/-- The branch-ultrafilter subspace of `βℕ`. -/
abbrev Space : Type := ↥carrier

/-- The branch-ultrafilter subspace has cardinality `𝔠`. -/
theorem card_space : #Space = 𝔠 := by
  apply le_antisymm
  · have h1 : #carrier ≤ #(range (pure : ℕ → Ultrafilter ℕ)) + #(range branchUltrafilter) :=
      Cardinal.mk_union_le _ _
    have h2 : #(range (pure : ℕ → Ultrafilter ℕ)) ≤ ℵ₀ := by
      simpa using Cardinal.mk_range_le (f := (pure : ℕ → Ultrafilter ℕ))
    have h3 : #(range branchUltrafilter) ≤ 𝔠 := mk_range_branchUltrafilter.le
    calc #Space ≤ ℵ₀ + 𝔠 := h1.trans (add_le_add h2 h3)
      _ = 𝔠 := Cardinal.add_eq_right Cardinal.aleph0_le_continuum Cardinal.aleph0_le_continuum
  · rw [← mk_range_branchUltrafilter]
    exact Cardinal.mk_le_mk_of_subset subset_union_right

/-- The branch-ultrafilter subspace is sequentially discrete. -/
theorem sequentiallyDiscreteSpace : SequentiallyDiscreteSpace Space := by
  have _ : ExtremallyDisconnected (Ultrafilter ℕ) := StoneCechNaturals.extremallyDisconnected
  have hβ : SequentiallyDiscreteSpace (Ultrafilter ℕ) :=
    SequentiallyDiscreteSpace.of_extremallyDisconnected
  refine ⟨fun u x ht ↦ ?_⟩
  have ht' : Tendsto (fun n ↦ (u n).val) atTop (𝓝 x.val) :=
    continuous_subtypeVal.continuousAt.tendsto.comp ht
  filter_upwards [hβ.eventually_eq_of_tendsto _ x.val ht'] with n hn
  exact Subtype.ext hn

/-- The branch-ultrafilter subspace is not countable dense homogeneous. -/
theorem not_countableDenseHomogeneousSpace : ¬ CountableDenseHomogeneousSpace Space := by
  intro hCDH
  let D₁ : Set Space := {z | z.val ∈ range (pure : ℕ → Ultrafilter ℕ)}
  let f₀ : ℕ → Bool := fun _ ↦ false
  let p : Space := ⟨branchUltrafilter f₀, Or.inr ⟨f₀, rfl⟩⟩
  let D₂ : Set Space := insert p D₁
  have hD₁_cnt : D₁.Countable := by
    have : D₁ = (fun n : ℕ ↦ (⟨pure n, Or.inl ⟨n, rfl⟩⟩ : Space)) '' univ := by
      ext ⟨z, hz⟩
      simp only [D₁, mem_ofPred_eq, mem_image, mem_univ, true_and, mem_range]
      constructor
      · rintro ⟨n, rfl⟩; exact ⟨n, rfl⟩
      · rintro ⟨n, hn⟩; exact ⟨n, congrArg Subtype.val hn⟩
    rw [this]
    exact countable_univ.image _
  have hD₁_dense : Dense D₁ := by
    intro z
    rw [mem_closure_iff]
    intro U hU hzU
    obtain ⟨V, hV, rfl⟩ := isOpen_induced_iff.1 hU
    have hne : (V ∩ range (pure : ℕ → Ultrafilter ℕ)).Nonempty :=
      denseRange_pure.inter_open_nonempty V hV ⟨z.val, hzU⟩
    obtain ⟨_, hwV, n, rfl⟩ := hne
    exact ⟨⟨pure n, Or.inl ⟨n, rfl⟩⟩, hwV, n, rfl⟩
  have hD₂_cnt : D₂.Countable := hD₁_cnt.insert p
  have hD₂_dense : Dense D₂ := hD₁_dense.mono (subset_insert p D₁)
  obtain ⟨h, hh⟩ := hCDH.out D₁ D₂ hD₁_cnt hD₁_dense hD₂_cnt hD₂_dense
  have hp_mem : p ∈ h '' D₁ := hh.symm ▸ mem_insert p D₁
  obtain ⟨q, hqD₁, hqp⟩ := hp_mem
  obtain ⟨n, hqn⟩ := hqD₁
  have hq_iso : IsOpen ({q} : Set Space) := by
    have hopenβ : IsOpen ({u : Ultrafilter ℕ | ({n} : Set ℕ) ∈ u}) :=
      ultrafilter_isOpen_basic {n}
    have hpre : (Subtype.val : Space → Ultrafilter ℕ) ⁻¹' {u : Ultrafilter ℕ | ({n} : Set ℕ) ∈ u} =
        {q} := by
      ext z
      simp only [mem_preimage, mem_ofPred_eq, mem_singleton_iff]
      constructor
      · intro hz
        obtain ⟨m, hm, hzm⟩ := Ultrafilter.eq_pure_of_finite_mem (finite_singleton n) hz
        rw [mem_singleton_iff] at hm
        subst hm
        exact Subtype.ext (hzm.trans hqn)
      · rintro rfl
        rw [← hqn]
        simp
    rw [← hpre]
    exact hopenβ.preimage continuous_subtypeVal
  have hp_iso : IsOpen ({p} : Set Space) := by
    have himg : h '' {q} = {p} := by rw [image_singleton, hqp]
    rw [← himg]
    exact h.isOpenMap {q} hq_iso
  obtain ⟨z, hz_eq, hzD₁⟩ := (mem_closure_iff.1 (hD₁_dense p)) {p} hp_iso rfl
  rw [mem_singleton_iff] at hz_eq
  subst hz_eq
  obtain ⟨m, hm⟩ := hzD₁
  have hmem : ({m} : Set ℕ) ∈ branchUltrafilter f₀ := by
    change ({m} : Set ℕ) ∈ p.val
    rw [← hm]
    simp
  exact notMem_branchUltrafilter_of_finite f₀ (finite_singleton m) hmem

end TopologyByExample.BetaNatBranchSubspace
