/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaWRegularTrace
public import TopologyByExample.Theorems.AlphaCwhTypeFan
import all TopologyByExample.Theorems.AlphaTypeThreeFrechet
import all TopologyByExample.Theorems.CoverGames

/-!
# Fan tightness at infinity and the W-game

If every neighbourhood of a point accumulates at infinity, then
the W-game gives shrinking countable sets with the same property.
Finite selections together with the point form a countable compact
set. If it has compact closure this contradicts fan tightness.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace OnePoint

namespace TopologyByExample.WSpace

variable {X : Type*} [TopologicalSpace X] [WSpace X]
  [hf : FanTightness .fin (OnePoint X)]

/-- Countable tightness at infinity supplies the countable witnesses
for the neighbourhood test. -/
private theorem infty_test (x : X)
    (h : ¬ ∃ V, IsOpen V ∧ x ∈ V ∧ IsCompact (closure V)) :
    ∃ B : ℕ → Set X, Antitone B ∧
      (∀ n, (B n).Countable ∧ ∞ ∈ closure (((↑) : X → OnePoint X) '' B n)) ∧
      ∀ U ∈ 𝓝 x, ∃ n, B n ⊆ U := by
  let j := ((↑) : X → OnePoint X)
  let P (A : Set X) := ∞ ∈ closure (j '' A)
  refine decreasing_witnesses (P := P) x (fun _ _ he hp ↦ closure_mono (image_mono he) hp) ?_
  intro U hu
  have ha : ∞ ∈ closure (j '' U) := by
    by_contra hh
    obtain ⟨F, ⟨hc, hk⟩, hs⟩ := hasBasis_nhds_infty.mem_iff.mp
      (isClosed_closure.isOpen_compl.mem_nhds hh)
    refine h ⟨interior U, isOpen_interior, mem_interior_iff_mem_nhds.mpr hu,
      hk.of_isClosed_subset isClosed_closure (closure_minimal (interior_subset.trans ?_) hc)⟩
    intro y hy
    by_contra hn
    exact hs (Or.inl ⟨y, hn, rfl⟩) (subset_closure ⟨y, hy, rfl⟩)
  have := hf.countablyTight
  obtain ⟨A, hA, hc, hh⟩ := CountablyTightSpace.out _ _ ha
  refine ⟨j ⁻¹' A, ?_, hc.preimage coe_injective, ?_⟩
  · have hs := preimage_mono (f := j) hA
    rwa [preimage_image_eq _ coe_injective] at hs
  exact closure_mono (fun y hy ↦ by
    obtain ⟨z, -, rfl⟩ := hA hy
    exact ⟨z, hy, rfl⟩) hh

/-- Only compact closures of countable compact sets are needed. -/
theorem relative_of_fan
    (hc : ∀ K : Set X, K.Countable → IsCompact K → IsCompact (closure K)) :
    LocallyRelativelyCompactSpace X := by
  constructor
  intro x
  by_contra hn
  obtain ⟨V, hv, he, hb⟩ := infty_test x hn
  let j := ((↑) : X → OnePoint X)
  obtain ⟨B, hs, hfin, hacc⟩ := hf.out ∞ _ (fun n ↦ (he n).2)
  let L n := j ⁻¹' B n
  have hsub (n) : L n ⊆ V n := by
    have h := preimage_mono (f := j) (hs n)
    rwa [preimage_image_eq _ coe_injective] at h
  have hcnt : ({x} ∪ ⋃ n, L n).Countable :=
    (countable_singleton x).union (countable_iUnion fun n ↦ (he n).1.mono (hsub n))
  have hcomp : IsCompact ({x} ∪ ⋃ n, L n) := by
    refine Alpha.compact_pieces isCompact_singleton (fun n ↦ ?_) fun W hw ↦ ?_
    · exact ((show (B n).Finite from hfin n).preimage coe_injective.injOn).isCompact
    rw [nhdsSet_singleton] at hw
    obtain ⟨m, hm⟩ := hb W hw
    exact (eventually_ge_atTop m).mono fun n hn ↦ (hsub n).trans ((hv hn).trans hm)
  have hcl := isClosed_image_coe.mpr ⟨isClosed_closure, hc _ hcnt hcomp⟩
  refine infty_notMem_image_coe (hcl.closure_subset (closure_mono ?_ hacc))
  intro y hy
  obtain ⟨n, hn⟩ := mem_iUnion.mp hy
  obtain ⟨z, -, rfl⟩ := hs n hn
  exact ⟨z, subset_closure (.inr (mem_iUnion.mpr ⟨n, hn⟩)), rfl⟩

/-- Preregular spaces have compact closures of compact sets. -/
theorem relative_fan_r1 [R1Space X] : LocallyRelativelyCompactSpace X :=
  relative_of_fan fun _ _ hk ↦ hk.closure

end TopologyByExample.WSpace
