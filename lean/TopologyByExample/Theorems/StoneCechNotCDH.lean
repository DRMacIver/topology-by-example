/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Spaces.StoneCechNaturals
public import TopologyByExample.Theorems.CompactHausdorffProperties
public import TopologyByExample.Theorems.GridProperties
public import TopologyByExample.Theorems.PolishSpacesProperties

/-!
# `βℕ` is compact, sequentially discrete and not countable dense homogeneous

The Stone–Čech compactification `βℕ` (`Ultrafilter ℕ`) is compact and, being extremally
disconnected and Hausdorff, sequentially discrete. It is not countable dense homogeneous: the set
`D₁` of principal ultrafilters and `D₂ = D₁ ∪ {p}`, for a free ultrafilter `p`, are countable and
dense, but every point of `D₁` is isolated while `p` is not, so no autohomeomorphism maps `D₁`
onto `D₂`.

The declarations are in the namespace `TopologyByExample.StoneCechNotCDH`.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology
open TopologyByExample TopologyByExample.StoneCechNaturals

namespace TopologyByExample.StoneCechNotCDH

/-- `βℕ` is not countable dense homogeneous. -/
theorem not_countableDenseHomogeneousSpace_ultrafilter :
    ¬ CountableDenseHomogeneousSpace (Ultrafilter ℕ) := by
  intro hCDH
  let D₁ : Set (Ultrafilter ℕ) := range (pure : ℕ → Ultrafilter ℕ)
  let p : Ultrafilter ℕ := branchUltrafilter fun _ ↦ false
  have hD₁c : D₁.Countable := countable_range _
  have hD₁d : Dense D₁ := denseRange_pure
  obtain ⟨h, hh⟩ := hCDH.out D₁ (insert p D₁) hD₁c hD₁d (hD₁c.insert p)
    (hD₁d.mono (subset_insert p D₁))
  obtain ⟨q, ⟨n, rfl⟩, hqp⟩ : p ∈ h '' D₁ := hh.symm ▸ mem_insert p D₁
  have hq : IsOpen ({pure n} : Set (Ultrafilter ℕ)) := by
    have hpre : {u : Ultrafilter ℕ | ({n} : Set ℕ) ∈ u} = {pure n} := by
      ext u
      simp only [mem_ofPred_eq, mem_singleton_iff]
      constructor
      · intro hu
        obtain ⟨m, hm, hum⟩ := Ultrafilter.eq_pure_of_finite_mem (finite_singleton n) hu
        rw [mem_singleton_iff] at hm
        exact hm ▸ hum
      · rintro rfl
        simp
    exact hpre ▸ ultrafilter_isOpen_basic {n}
  have hp : IsOpen ({p} : Set (Ultrafilter ℕ)) := by
    rw [← hqp, ← image_singleton]
    exact h.isOpenMap _ hq
  obtain ⟨z, hz, m, rfl⟩ := (mem_closure_iff.1 (hD₁d p)) {p} hp rfl
  rw [mem_singleton_iff] at hz
  have hmem : ({m} : Set ℕ) ∈ p := by rw [← hz]; simp
  exact notMem_branchUltrafilter_of_finite _ (finite_singleton m) hmem

end TopologyByExample.StoneCechNotCDH
