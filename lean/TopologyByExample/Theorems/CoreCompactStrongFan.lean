/-
Copyright (c) 2026 David R. MacIver, Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver, Deklan Webster
-/
module

public import TopologyByExample.Theorems.CoreCompactFan
import all TopologyByExample.Theorems.CoverGames
public import Mathlib.Topology.Compactness.CountablyCompact

/-!
# Strong fan tightness from local control of cluster points

We adapt the argument of `CoreCompactFan` by assigning almost disjoint sets of
indices to different selections. After passing to countably many cluster points,
we can combine the corresponding selections without changing any of their tails.

This file was written by Codex (OpenAI's AI model) working under the direction of
Deklan Webster, adapting work by Codex under the direction of David R. MacIver.
The local criterion and countably compact application were added by Codex under
the direction of David R. MacIver.
-/

public section

open Set Filter Topology

namespace TopologyByExample.CoreCompactSpace

-- Encode initial segments. Two different selections agree on only finitely
-- many initial segments.
private theorem supports {B : ℕ → Type*} (hc : ∀ n, Countable (B n)) :
    ∃ I : (∀ n, B n) → ℕ → ℕ, ∀ f g, f ≠ g → ∀ᶠ k in atTop, I f k ∉ range (I g) := by
  choose q hq using fun n ↦ Countable.exists_injective_nat (B n)
  obtain ⟨enc, henc⟩ := Countable.exists_injective_nat (Σ n : ℕ, Fin n → ℕ)
  let I (f : ∀ n, B n) (k : ℕ) := enc ⟨k, fun j ↦ q j.val (f j.val)⟩
  refine ⟨I, fun f g hfg ↦ ?_⟩
  obtain ⟨n, hn⟩ := Function.ne_iff.mp hfg
  filter_upwards [eventually_gt_atTop n] with k hk
  rintro ⟨l, hl⟩
  obtain ⟨rfl, he⟩ := Sigma.mk.inj (henc hl)
  exact hn ((hq n) (congrFun (eq_of_heq he) ⟨n, hk⟩).symm)

-- Among the selections using a given index, give priority to the first.
private theorem combine {B : ℕ → Type*} {C : Type*} [Countable C]
    (d : ∀ n, B n) (f : C → ∀ n, B n)
    (I : (∀ n, B n) → ℕ → ℕ)
    (hi : ∀ f g, f ≠ g → ∀ᶠ k in atTop, I f k ∉ range (I g)) :
    ∃ g : ∀ n, B n, ∀ y, ∀ᶠ k in atTop, g (I (f y) k) = f y (I (f y) k) := by
  classical
  obtain ⟨e, he⟩ := Countable.exists_injective_nat C
  let D (n : ℕ) := {y : C | n ∈ range (I (f y))}
  have sel (n : ℕ) : ∃ v : B n, ∀ y ∈ D n, ∃ z ∈ D n, e z ≤ e y ∧ v = f z n := by
    by_cases h : (D n).Nonempty
    · have hne := h.image e
      obtain ⟨z, hz, hez⟩ := Nat.find_spec hne
      refine ⟨f z n, fun y hy ↦ ⟨z, hz, ?_, rfl⟩⟩
      rw [hez]
      exact Nat.find_min' hne (mem_image_of_mem e hy)
    exact ⟨d n, fun y hy ↦ (h ⟨y, hy⟩).elim⟩
  choose g hg using sel
  refine ⟨g, fun y ↦ ?_⟩
  have h : ∀ᶠ k in atTop, ∀ z ∈ e ⁻¹' Iic (e y), z ∈ D (I (f y) k) → f z = f y := by
    refine (eventually_all_finite ((finite_Iic _).preimage he.injOn)).mpr fun z _ ↦ ?_
    by_cases eq : f y = f z
    · exact Eventually.of_forall fun _ _ ↦ eq.symm
    filter_upwards [hi _ _ eq] with k hk
    exact fun hz ↦ (hk hz).elim
  filter_upwards [h] with k hk
  obtain ⟨z, hz, hle, eq⟩ := hg _ y (mem_range_self k)
  rw [eq, hk z hle hz]

variable {X : Type*} [TopologicalSpace X] [CoreCompactSpace X] [CountablyTightSpace X]

omit [CoreCompactSpace X] in
/-- For countably tight spaces it suffices to have smaller neighbourhoods whose
sequences always have a cluster point in the given neighbourhood. -/
theorem strongFanTightness_of_localClusters
    (h : ∀ U : Set X, IsOpen U → ∀ x ∈ U, ∃ V : Set X, IsOpen V ∧ x ∈ V ∧
      ∀ s : ℕ → X, (∀ n, s n ∈ V) → ∃ y ∈ U, MapClusterPt y atTop s) :
    FanTightness .one X := by
  constructor
  intro x A ha
  choose B hb hc hB using fun n ↦ CountablyTightSpace.out (A n) x (ha n)
  obtain ⟨I, hi⟩ := supports (B := fun n ↦ B n) (fun n ↦ hc n)
  let F (f : ∀ n, B n) (k : ℕ) := (f (I f k)).val
  let S := {y : X | ∃ f : ∀ n, B n, MapClusterPt y atTop (F f)}
  have hx : x ∈ closure S := by
    refine mem_closure_iff.mpr fun U hu hxu ↦ ?_
    obtain ⟨V, hv, hxv, hw⟩ := h U hu x hxu
    choose a ha' using fun n ↦ mem_closure_iff.mp (hB n) V hv hxv
    let f : ∀ n, B n := fun n ↦ ⟨a n, (ha' n).2⟩
    obtain ⟨y, hy, hyf⟩ := hw (F f) fun n ↦ (ha' (I f n)).1
    exact ⟨y, hy, f, hyf⟩
  obtain ⟨C, hC, hcc, hxC⟩ := CountablyTightSpace.out S x hx
  have : Countable C := hcc
  choose f hcl using fun y : C ↦ hC y.property
  choose a ha' using fun n ↦ mem_closure_iff.mp (hB n) univ isOpen_univ (mem_univ x)
  obtain ⟨g, hg⟩ := combine (fun n ↦ ⟨a n, (ha' n).2⟩) f I hi
  refine ⟨fun n ↦ {(g n).val}, fun n ↦ singleton_subset_iff.mpr (hb n (g n).property),
    fun n ↦ CoverGames.Size.allows_singleton _ _, closure_minimal (s := C) ?_ isClosed_closure hxC⟩
  intro z hz
  let y : C := ⟨z, hz⟩
  refine mem_closure_iff.mpr fun U hu hzu ↦ ?_
  obtain ⟨k, hk, heq⟩ := ((mapClusterPt_iff_frequently.mp (hcl y) U
    (hu.mem_nhds hzu)).and_eventually (hg y)).exists
  exact ⟨F (f y) k, hk, mem_iUnion.mpr ⟨I (f y) k, by rw [heq]; rfl⟩⟩

/-- Every countably tight core-compact space has countable strong fan tightness. -/
theorem strongFanTightness : FanTightness .one X := by
  refine strongFanTightness_of_localClusters fun U hu x hx ↦ ?_
  obtain ⟨V, hv, hxv, hw⟩ := exists_wayBelowOpen U hu x hx
  exact ⟨V, hv, hxv, fun _ hs ↦ hw.exists_mapClusterPt (Eventually.of_forall hs)⟩

end TopologyByExample.CoreCompactSpace

namespace TopologyByExample.FanTightness

variable {X : Type*} [TopologicalSpace X]

/-- A closed neighbourhood inside the given open set traps a cluster point. -/
theorem strong_of_regular_countablyCompact [RegularSpace X] [CountablyCompactSpace X]
    [CountablyTightSpace X] : FanTightness .one X := by
  refine CoreCompactSpace.strongFanTightness_of_localClusters fun U hu x hx ↦ ?_
  obtain ⟨C, hxC, hC, hCU⟩ := exists_mem_nhds_isClosed_subset (hu.mem_nhds hx)
  refine ⟨interior C, isOpen_interior, mem_interior_iff_mem_nhds.mpr hxC, fun s hs ↦ ?_⟩
  obtain ⟨y, hy, hys⟩ := hC.isCountablyCompact.seq_clusterPt s
    (Eventually.of_forall fun n ↦ interior_subset (hs n))
  exact ⟨y, hCU hy, hys⟩

end TopologyByExample.FanTightness
