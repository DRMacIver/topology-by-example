/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaOneKernelTrace
import all TopologyByExample.Theorems.AlphaProperties
import all TopologyByExample.Theorems.AlphaInjection
import all TopologyByExample.Theorems.AlphaOneCoverFan

/-!
# Selection from countable traces at infinity

A countable base on each countable trace allows simultaneous diagonal
selection. Countable tightness lets us use the same bases to take one
point from each of a sequence of sets accumulating at infinity.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace OnePoint

namespace TopologyByExample.OnePointTests

open Alpha

variable {X : Type*} [TopologicalSpace X]

/-- Use a single countable trace for the union of the rows. -/
theorem alpha_of_traces
    (h : ∀ S : Set (OnePoint X), S.Countable → (𝓝[S] ∞).IsCountablyGenerated)
    {k : Kind} (ha : Space k X) : Space k (OnePoint X) := by
  refine alpha_of_infty ?_ ha
  intro s hs _
  obtain ⟨A, ha, hc, hi, hu, hf⟩ := Alpha.diagonal ∞ s hs h
  exact ⟨A, ha, hc, hi, hu, capture_almost (fun n ↦ (hs n).2.1) hf⟩

/-- First pass to a countable witness in each set. -/
theorem strict_of_traces [CountablyTightSpace (OnePoint X)]
    (h : ∀ S : Set (OnePoint X), S.Countable → (𝓝[S] ∞).IsCountablyGenerated)
    (A : ℕ → Set (OnePoint X)) (hx : ∀ n, ∞ ∈ closure (A n)) :
    ∃ a : ℕ → OnePoint X, (∀ n, a n ∈ A n) ∧ Tendsto a atTop (𝓝 ∞) := by
  choose B hb hc hp using fun n ↦ CountablyTightSpace.out (A n) ∞ (hx n)
  let S := ⋃ n, B n
  have := h S (countable_iUnion hc)
  obtain ⟨V, hv⟩ := (𝓝[S] (∞ : OnePoint X)).exists_antitone_basis
  have hex (n) : ∃ x ∈ V n, x ∈ B n := by
    obtain ⟨U, hu, hsub⟩ := mem_nhdsWithin_iff_exists_mem_nhds_inter.mp (hv.mem n)
    obtain ⟨x, hx, hx'⟩ := mem_closure_iff_nhds.mp (hp n) _ hu
    exact ⟨x, hsub ⟨hx, subset_iUnion B n hx'⟩, hx'⟩
  choose a ha hm using hex
  refine ⟨a, fun n ↦ hb n (hm n), Tendsto.mono_right ?_ (nhdsWithin_le_nhds (s := S))⟩
  exact hv.toHasBasis.tendsto_right_iff.mpr fun n _ ↦
    (eventually_ge_atTop n).mono fun i hi ↦ hv.antitone hi (ha i)

/-- Countable bases on countable traces at infinity preserve the α-properties
and, under countable tightness, allow diagonal selection of single points. -/
theorem of_traces
    (h : ∀ S : Set (OnePoint X), S.Countable → (𝓝[S] ∞).IsCountablyGenerated) :
    (∀ k : Kind, Space k X → Space k (OnePoint X)) ∧
    (CountablyTightSpace (OnePoint X) → ∀ A : ℕ → Set (OnePoint X),
      (∀ n, ∞ ∈ closure (A n)) →
        ∃ a : ℕ → OnePoint X, (∀ n, a n ∈ A n) ∧ Tendsto a atTop (𝓝 ∞)) :=
  ⟨fun _ ha ↦ alpha_of_traces h ha, fun _ A hx ↦ strict_of_traces h A hx⟩

variable [CollectionwiseHausdorffSpace X] [WeaklyLocallyCompactSpace X]

/-- Preserve each of the five α-properties. -/
theorem alpha_local_dSpace (hd : VanDouwenDSpace X) {k : Kind} (ha : Space k X) :
    Space k (OnePoint X) :=
  alpha_of_traces (trace_dSpace hd) ha

/-- The ordinary Fréchet property supplies countable tightness. -/
theorem frechet_local_dSpace (hd : VanDouwenDSpace X) [FrechetUrysohnSpace X] :
    FrechetUrysohnSpace (OnePoint X) := by
  have := (transfers_d hd).tight CompactHausdorff.sequential_countablyTight
  exact frechet_onePoint_of_escape fun A ha ↦
    strict_of_traces (trace_dSpace hd) (fun _ ↦ A) fun _ ↦ ha

/-- Both forms of fan tightness supply countable tightness. -/
theorem fan_local_dSpace (hd : VanDouwenDSpace X) {r : CoverGames.Size}
    (h : FanTightness r X) : FanTightness r (OnePoint X) := by
  have hf : FanTightness .fin X := by
    cases r with
    | one => exact h.of_strong
    | fin => exact h
  have := (transfers_d hd).tight hf.countablyTight
  refine fan_of_points ?_ h
  intro A ha
  obtain ⟨f, hm, ht⟩ := strict_of_traces (trace_dSpace hd) A ha
  exact ⟨f, hm, mem_closure_of_tendsto ht (Eventually.of_forall fun n ↦ mem_range_self n)⟩

end TopologyByExample.OnePointTests
