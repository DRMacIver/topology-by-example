/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaProductsFrechet
import all TopologyByExample.Theorems.AlphaProducts
import all TopologyByExample.Theorems.WeakBaseLimits

/-!
# Thinning rows when just one coordinate has a common limit

Encode the positions in the array by distinct points and give them
the topology induced by the second coordinate. Then α₃ there supplies
infinitely many infinite rows with only finitely many exceptions to
any given neighbourhood condition. The first coordinate can select
from these rows using the strong Fréchet–Urysohn property.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Function Topology

namespace TopologyByExample.Alpha.CompactProducts

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- In an array with every row converging to y, one can keep infinitely
many positions in infinitely many rows so that all but finitely many
retained entries belong to each neighbourhood of y, counting repetitions. -/
theorem thin (hy : Space .three Y) {s : ℕ → ℕ → Y} {y : Y}
    (hs : ∀ i, Tendsto (s i) atTop (𝓝 y)) :
    ∃ B : Set (ℕ × ℕ), {i | {j | (i, j) ∈ B}.Infinite}.Infinite ∧
      ∀ U ∈ 𝓝 y, {p ∈ B | s p.1 p.2 ∉ U}.Finite := by
  let f : Option (ℕ × ℕ) → Y := fun p ↦ p.elim y fun a ↦ s a.1 a.2
  let : TopologicalSpace (Option (ℕ × ℕ)) := .induced f ‹_›
  let r (i j : ℕ) := some (i, j)
  have hr (i) : Tendsto (r i) atTop (𝓝 none) :=
    (IsInducing.induced f).tendsto_nhds_iff.mpr (hs i)
  have hi (i) : Injective (r i) := fun _ _ h ↦ (Prod.mk.inj (Option.some.inj h)).2
  obtain ⟨A, -, -, ha, hh⟩ := capture_projection (.inr (.inl rfl)) hy
    (IsInducing.induced f).continuous none (fun i ↦ range (r i))
    (fun i ↦ ⟨countable_range _, infinite_range_of_injective (hi i),
      WeakLimits.range_converges (hr i)⟩)
  change {i | (range (r i) ∩ A).Infinite}.Infinite at hh
  have hin : Injective (@some (ℕ × ℕ)) := fun _ _ h ↦ Option.some.inj h
  refine ⟨some ⁻¹' A, hh.mono ?_, fun U hu ↦ (ha U hu).preimage hin.injOn⟩
  intro i h
  apply Set.Infinite.of_image (r i)
  refine h.mono ?_
  rintro _ ⟨⟨j, rfl⟩, hj⟩
  exact ⟨j, hj, rfl⟩

/-- A common second coordinate for the row limits suffices to collapse
two successive sequence limits to one. -/
theorem collapse (hx : StronglyFrechetUrysohn X) (hy : Space .three Y)
    {A : Set (X × Y)} {x : X} {y : Y} {v : ℕ → X} (ht : Tendsto v atTop (𝓝 x))
    (hv : ∀ n, (v n, y) ∈ seqClosure A) : (x, y) ∈ seqClosure A := by
  choose s hs hlim using hv
  obtain ⟨B, hb, hu⟩ := thin (s := fun i j ↦ (s i j).2) hy fun i ↦ (hlim i).snd_nhds
  let D (k : ℕ) := {z : X | ∃ i j, k ≤ i ∧ (i, j) ∈ B ∧ (s i j).1 = z}
  have hd : Antitone D := by
    rintro k l h _ ⟨i, j, hi, he, rfl⟩
    exact ⟨i, j, h.trans hi, he, rfl⟩
  have hc (k) : x ∈ closure (D k) := by
    refine mem_closure_iff.mpr fun U ho hux ↦ ?_
    obtain ⟨i, hi, hvi, hik⟩ := ((Nat.frequently_atTop_iff_infinite.mpr hb).and_eventually
      ((ht.eventually (ho.mem_nhds hux)).and (eventually_ge_atTop k))).exists
    obtain ⟨j, hj, hsj⟩ := ((Nat.frequently_atTop_iff_infinite.mpr hi).and_eventually
      ((hlim i).fst_nhds.eventually (ho.mem_nhds hvi))).exists
    exact ⟨_, hsj, i, j, hik, hj, rfl⟩
  obtain ⟨w, hw, hw'⟩ := hx D x hd hc
  choose i j hi hj he using hw
  have hfst : Tendsto (fun k ↦ (s (i k) (j k)).1) atTop (𝓝 x) :=
    hw'.congr' (Eventually.of_forall fun k ↦ (he k).symm)
  suffices hsnd : Tendsto (fun k ↦ (s (i k) (j k)).2) atTop (𝓝 y) from
    ⟨fun k ↦ s (i k) (j k), fun _ ↦ hs _ _, hfst.prodMk_nhds hsnd⟩
  refine tendsto_def.mpr fun U hU ↦ ?_
  obtain ⟨N, hn⟩ := ((hu U hU).image Prod.fst).bddAbove
  exact (eventually_gt_atTop N).mono fun k hk ↦ by_contra fun hn' ↦
    (hk.trans_le (hi k)).not_ge (hn (mem_image_of_mem _ (show (i k, j k) ∈
      {p ∈ B | (s p.1 p.2).2 ∉ U} from ⟨hj k, hn'⟩)))

end TopologyByExample.Alpha.CompactProducts
