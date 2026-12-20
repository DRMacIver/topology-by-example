/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlephOneSequences
public import TopologyByExample.Theorems.NetworkHemicompact
public import TopologyByExample.Theorems.PolishSpacesProperties
import Mathlib.Topology.Compactness.CountablyCompact
import Mathlib.Tactic.TypeStar

/-!
# Finite selections from a strong Choquet play

In a coherent d-space of size ℵ₁ a losing play of open replies way below the
preceding moves would make every union of finite selections from those replies
compact. The k-Menger property would then give a compact neighbourhood.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology TopologicalSpace Filter

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X]

/-- If opens way below one another have empty intersection, selecting finitely
many points from each gives a compact union. -/
theorem SequenceLimits.compact_finite_blocks [CoherentSpace X] [DSpace X]
    (hsize : Cardinal.mk X = Cardinal.aleph 1)
    (V : ℕ → Set X) (ho : ∀ n, IsOpen (V n))
    (hw : ∀ n, WayBelowOpen (V (n + 1)) (V n))
    (hempty : ¬ ∃ p, ∀ n, p ∈ V n)
    (D : ℕ → Set X) (hf : ∀ n, (D n).Finite) (hs : ∀ n, D n ⊆ V n) :
    IsCompact (⋃ n, D n) := by
  have ha : Antitone V := antitone_nat_of_succ_le fun n ↦ (hw n).1
  have hc := countable_iUnion (fun n ↦ (hf n).countable)
  apply hc.isLindelof.isCompact
  refine IsCountablyCompact.of_seq_clusterPt fun u hu ↦ ?_
  by_contra! hn
  obtain ⟨φ, hφ, hmem⟩ := extraction_of_frequently_atTop hu.frequently
  let s := u ∘ φ
  have no (x) (hx : x ∈ ⋃ n, D n) : ¬ MapClusterPt x atTop s :=
    fun h ↦ hn x hx (h.of_comp hφ.tendsto_atTop)
  have avoid (x) (hx : x ∈ ⋃ n, D n) : ∀ᶠ i in atTop, s i ≠ x := by
    apply not_frequently.mp
    intro h
    refine no x hx <| mapClusterPt_iff_frequently.mpr fun U hU ↦ h.mono fun i hi ↦ ?_
    rw [hi]
    exact mem_of_mem_nhds hU
  have he (n) : ∀ᶠ k in atTop, s k ∈ V n := by
    have fin := (finite_Iio n).biUnion fun j _ ↦ hf j
    have ev : ∀ᶠ k in atTop, ∀ x ∈ ⋃ j ∈ Iio n, D j, s k ≠ x :=
      fin.eventually_all.mpr fun x hx ↦
        avoid x ((iUnion₂_subset fun j _ ↦ subset_iUnion D j) hx)
    filter_upwards [ev] with k hk
    obtain ⟨j, hj⟩ := mem_iUnion.mp (show s k ∈ ⋃ j, D j from hmem k)
    rcases le_or_gt n j with h | h
    · exact ha h (hs j hj)
    exact (hk _ (mem_iUnion₂.mpr ⟨j, h, hj⟩) rfl).elim
  exact hempty (common_point_of_sequence hsize V ho hw s he fun i ↦ no _ (hmem i))

open CoverGames

/-- A nowhere locally compact k-Menger coherent core-compact d-space of
cardinality ℵ₁ is strongly Choquet. -/
theorem StronglyChoquetSpace.of_kMenger_alephOne [CoherentSpace X] [DSpace X]
    [CoreCompactSpace X] [NowhereLocallyCompactSpace X]
    (hsize : Cardinal.mk X = Cardinal.aleph 1) (hm : Wins .compact .fin .sequence X) :
    StronglyChoquetSpace X := by
  apply StronglyChoquetSpace.tactic (fun _ _ U V ↦ IsOpen V ∧ WayBelowOpen V (interior U))
  · intro _ x U hu
    obtain ⟨V, ho, hx, hw⟩ := CoreCompactSpace.exists_wayBelowOpen _ isOpen_interior x
      (mem_interior_iff_mem_nhds.mpr hu)
    exact ⟨V, ho.mem_nhds hx, hw.1.trans interior_subset, ho, hw⟩
  intro x U _ _ h
  choose V hv hsub hr hn using h
  have hw (n) := WayBelowOpen.mono subset_rfl (hr (n + 1)).2 (interior_subset.trans (hn n))
  suffices ∃ p, ∀ n, p ∈ V n by
    obtain ⟨p, hp⟩ := this
    exact ⟨p, fun n ↦ hsub n (hp n)⟩
  by_contra hempty
  obtain ⟨n, C, hc, hs⟩ := compact_bound_of_finite_blocks hm V fun D hf hs ↦
    ⟨_, SequenceLimits.compact_finite_blocks hsize V (fun n ↦ (hr n).1) hw hempty D hf hs,
      Subset.rfl⟩
  exact nowhereLocallyCompactSpace_iff_no_compact_nhds.mp inferInstance (x n)
    ⟨C, mem_of_superset (hv n) hs, hc⟩

end TopologyByExample
