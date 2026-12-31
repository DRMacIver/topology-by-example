/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaTypeOneAvoid
public import TopologyByExample.Theorems.AlphaInjection
public import TopologyByExample.Theorems.StrongFrechetUrysohn
import all TopologyByExample.Theorems.AlphaInjection
import all TopologyByExample.Operators.AlphaTransfers
import TopologyByExample.Theorems.AlphaTypeOneBase

/-!
# Meta-Lindelöf selection at infinity

Under local relative compactness the choice of singletons gives strict
Fréchet selection. Choosing cofinite parts of the rows gives all five
α-properties at the new point.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace OnePoint

namespace TopologyByExample.Alpha

variable {X : Type*} [TopologicalSpace X]
  [LocallyRelativelyCompactSpace X] [MetaLindelofSpace X]

/-- Choosing one point at each step gives the strict Fréchet property at infinity. -/
private theorem strict_at_infty_meta
    (A : ℕ → Set (OnePoint X)) (hx : ∀ n, ∞ ∈ closure (A n)) :
    ∃ a : ℕ → OnePoint X, (∀ n, a n ∈ A n) ∧ Tendsto a atTop (𝓝 ∞) := by
  let P (n : ℕ) (S : Set (OnePoint X)) := ∃ x ∈ A n, S = {x}
  have hP (n : ℕ) (U : Set (OnePoint X)) (hu : U ∈ 𝓝 ∞) :
      ∃ S ⊆ U, S.Countable ∧ P n S := by
    obtain ⟨x, hxU, hxa⟩ := mem_closure_iff_nhds.mp (hx n) U hu
    exact ⟨{x}, singleton_subset_iff.mpr hxU, countable_singleton x, x, hxa, rfl⟩
  obtain ⟨a, ha, he⟩ := avoid_meta P hP
  choose f hf heq using ha
  refine ⟨f, hf, tendsto_def.mpr fun U hu ↦ ?_⟩
  exact (he U hu).mono fun n hn ↦ hn (by rw [heq n]; exact rfl)

/-- Fréchet–Urysohn selection is preserved. -/
theorem frechet_onePoint_relative_meta [FrechetUrysohnSpace X] :
    FrechetUrysohnSpace (OnePoint X) :=
  frechet_onePoint_of_escape fun A ha ↦ strict_at_infty_meta (fun _ ↦ A) fun _ ↦ ha

/-- Strong Fréchet–Urysohn selection is preserved. -/
theorem strong_onePoint_relative_meta (h : StronglyFrechetUrysohn X) :
    StronglyFrechetUrysohn (OnePoint X) := by
  intro A y hd hy
  induction y using OnePoint.rec with
  | infty => exact strict_at_infty_meta A hy
  | coe x => exact h.at_open_image continuous_coe isOpenMap_coe A x hd hy

/-- Strict Fréchet–Urysohn selection is preserved. -/
theorem strict_onePoint_relative_meta (h : StrictlyFrechetUrysohn X) :
    StrictlyFrechetUrysohn (OnePoint X) := by
  intro A y hy
  induction y using OnePoint.rec with
  | infty => exact strict_at_infty_meta A hy
  | coe x => exact h.at_open_image continuous_coe isOpenMap_coe A x hy

/-- Choose a cofinite part of each row. Each neighbourhood misses points
in only finitely many of the chosen parts. -/
private theorem selects_at_infty_meta {k : Kind} : Selects k (∞ : OnePoint X) := by
  intro s hs _
  let P (n : ℕ) (S : Set (OnePoint X)) := S ⊆ s n ∧ (s n \ S).Finite
  have hP (n : ℕ) (U : Set (OnePoint X)) (hu : U ∈ 𝓝 ∞) :
      ∃ S ⊆ U, S.Countable ∧ P n S := by
    refine ⟨s n ∩ U, inter_subset_right, (hs n).1.mono inter_subset_left, inter_subset_left, ?_⟩
    exact ((hs n).2.2 U hu).subset fun _ hx ↦ ⟨hx.1, fun hy ↦ hx.2 ⟨hx.1, hy⟩⟩
  obtain ⟨a, ha, he⟩ := avoid_meta P hP
  have hf (n : ℕ) : (s n \ ⋃ i, a i).Finite :=
    (ha n).2.subset (sdiff_subset_sdiff_right (subset_iUnion a n))
  have hsub := iUnion_mono (fun n ↦ (ha n).1)
  refine ⟨⋃ n, a n, hsub, (countable_iUnion fun n ↦ (hs n).1).mono hsub,
    (large_inter (hs 0).2.1 (hf 0)).mono inter_subset_right, ?_,
    capture_almost (fun n ↦ (hs n).2.1) hf⟩
  intro U hu
  obtain ⟨N, hn⟩ := eventually_atTop.1 (he U hu)
  refine ((finite_Iio N).biUnion (t := fun n ↦ s n \ U) fun n _ ↦
    (hs n).2.2 U hu).subset fun x hx ↦ ?_
  obtain ⟨i, hi⟩ := mem_iUnion.mp hx.1
  exact mem_iUnion₂.mpr ⟨i, lt_of_not_ge fun h ↦ hx.2 (hn i h hi), (ha i).1 hi, hx.2⟩

/-- A point-countable cover with compact closures permits each of the
five α-properties to pass to the one-point compactification. -/
theorem onePoint_relative_meta {k : Kind} (h : Space k X) :
    Space k (OnePoint X) := by
  constructor
  intro y
  induction y using OnePoint.rec with
  | infty => exact selects_at_infty_meta
  | coe x => exact amalgamate isOpenEmbedding_coe h x

end TopologyByExample.Alpha
