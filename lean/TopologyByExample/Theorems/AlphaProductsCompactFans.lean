/-
Copyright (c) 2026 David R. MacIver, Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver, Deklan Webster
-/
module

public import TopologyByExample.Theorems.AlphaProductsCompactControl
public import TopologyByExample.Theorems.CoreCompactStrongFan
import all TopologyByExample.Theorems.CoreCompactStrongFan
import all TopologyByExample.Theorems.CoverGames
import Mathlib.Data.Nat.Pairing

/-!
# Strong fan tightness from clustering selections

Adapt the almost disjoint coding from CoreCompactStrongFan to a
decreasing sequence of neighbourhoods. By pairing each code with
its length, we can ensure that the nth index is at least n.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, adapting work by Codex under the direction of Deklan Webster.
-/

public section

open Set Filter Topology

namespace TopologyByExample.Alpha.CompactProducts

variable {X : Type*} [TopologicalSpace X] [CountablyTightSpace X]

/-- If diagonal selections can be made to cluster in any given open
neighbourhood, countable tightness gives countable strong fan tightness. -/
theorem strong_fan (h : Clusters X) : FanTightness .one X := by
  constructor
  intro x A ha
  choose B hb hc hB using fun n ↦ CountablyTightSpace.out (A n) x (ha n)
  obtain ⟨J, hj⟩ := CoreCompactSpace.supports (B := fun n ↦ B n) (fun n ↦ hc n)
  let I (f : ∀ n, B n) (k : ℕ) := Nat.pair k (J f k)
  have hi : ∀ f g, f ≠ g → ∀ᶠ k in atTop, I f k ∉ range (I g) := by
    intro f g hfg
    filter_upwards [hj f g hfg] with k hk
    rintro ⟨l, hl⟩
    exact hk ⟨l, (Nat.pair_eq_pair.mp hl).2⟩
  let F (f : ∀ n, B n) (k : ℕ) := (f (I f k)).val
  let S := {y : X | ∃ f : ∀ n, B n, MapClusterPt y atTop (F f)}
  have hx : x ∈ closure S := by
    refine mem_closure_iff.mpr fun U hu hxu ↦ ?_
    obtain ⟨V, hd, hv, hw⟩ := h U hu x hxu
    choose a ha' using fun n ↦ mem_closure_iff_nhds.mp (hB n) _ (hv n)
    let f : ∀ n, B n := fun n ↦ ⟨a n, (ha' n).2⟩
    obtain ⟨y, hy, hyf⟩ := hw (F f) fun n ↦ hd (Nat.left_le_pair n _) (ha' (I f n)).1
    exact ⟨y, hy, f, hyf⟩
  obtain ⟨C, hC, hcc, hxC⟩ := CountablyTightSpace.out S x hx
  have : Countable C := hcc
  choose f hcl using fun y : C ↦ hC y.property
  choose a ha' using fun n ↦ mem_closure_iff.mp (hB n) univ isOpen_univ (mem_univ x)
  obtain ⟨g, hg⟩ := CoreCompactSpace.combine (fun n ↦ ⟨a n, (ha' n).2⟩) f I hi
  refine ⟨fun n ↦ {(g n).val}, fun n ↦ singleton_subset_iff.mpr (hb n (g n).property),
    fun n ↦ CoverGames.Size.allows_singleton _ _, closure_minimal (s := C) ?_ isClosed_closure hxC⟩
  intro z hz
  let y : C := ⟨z, hz⟩
  refine mem_closure_iff.mpr fun U hu hzu ↦ ?_
  obtain ⟨k, hk, heq⟩ := ((mapClusterPt_iff_frequently.mp (hcl y) U
    (hu.mem_nhds hzu)).and_eventually (hg y)).exists
  exact ⟨F (f y) k, hk, mem_iUnion.mpr ⟨I (f y) k, by rw [heq]; rfl⟩⟩

/-- Regular countably compact spaces of countable tightness have
countable strong fan tightness. -/
theorem fan_regular [RegularSpace X] [CountablyCompactSpace X] : FanTightness .one X :=
  strong_fan clusters_regular

/-- Preregular spaces of pointwise countable type and countable
tightness have countable strong fan tightness. -/
theorem fan_type [R1Space X] (h : PointwiseCountableType X) : FanTightness .one X :=
  strong_fan (clusters_type h)

end TopologyByExample.Alpha.CompactProducts
