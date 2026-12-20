/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.LeafBundle027
public import TopologyByExample.Theorems.SparseTwin047
import all TopologyByExample.Theorems.LeafBundle027
import all TopologyByExample.Theorems.SparseTwin047

/-!
# Hereditarily Lindelöf coherent core-compact d-spaces

The minimal set of indices in the proof of sequential compactness yields
a subsequence converging to every one of its cluster points, even without
compactness. This lets us use the directed cluster argument for core-compact
spaces without enumerating their points.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X] [HereditarilyLindelofSpace X]

namespace SequenceLimits

open CardinalCharacteristics

/-- One subsequence converges to all its cluster points simultaneously. -/
theorem converges_at_clusters (u : ℕ → X) :
    ∃ φ : ℕ → ℕ, StrictMono φ ∧
      ∀ x, MapClusterPt x atTop (u ∘ φ) → Tendsto (u ∘ φ) atTop (𝓝 x) := by
  obtain ⟨s, hs⟩ := minimal u
  obtain ⟨φ, hφ, hφs⟩ :=
    extraction_of_frequently_atTop (Nat.frequently_atTop_iff_infinite.2 s.property)
  have avoid (T : Set ℕ) (ht : T.Finite) : ∀ᶠ n in atTop, φ n ∉ T := by
    apply hφ.tendsto_atTop.eventually (p := fun n ↦ n ∉ T)
    rw [← Nat.cofinite_eq_atTop]
    exact ht.compl_mem_cofinite
  refine ⟨φ, hφ, fun x hx ↦ ?_⟩
  have hkeep : x ∉ omitted u s := by
    rintro ⟨W, hw, hxw, hfin⟩
    obtain ⟨i, hi, hn⟩ := ((mapClusterPt_iff_frequently.mp hx W (hw.mem_nhds hxw)).and_eventually
      (avoid _ (almostSubset_iff.mp hfin))).exists
    exact hn ⟨hφs i, fun h ↦ h hi⟩
  refine tendsto_nhds.mpr fun W hw hxw ↦ ?_
  have hfin : {n | n ∈ s.val ∧ u n ∉ W}.Finite := by
    by_contra hn
    let t : Indices := ⟨{n | n ∈ s.val ∧ u n ∉ W}, hn⟩
    exact hkeep (hs t (almostSubset_of_subset (fun _ h ↦ h.1))
      ⟨W, hw, hxw, almostSubset_of_subset (fun _ h ↦ h.2)⟩)
  exact (avoid _ hfin).mono fun i hi ↦ by_contra fun hn ↦ hi ⟨hφs i, hn⟩

end SequenceLimits

namespace LindelofCoherentCore

variable [CoherentSpace X] [DSpace X]

/-- The intersection is Lindelöf. Directedness of cluster sets gives countable
compactness. -/
theorem isCompact_sInter_of_wayBelow {B : Set (Set X)} (hne : B.Nonempty)
    (ho : ∀ O ∈ B, IsOpen O) (way : ∀ O ∈ B, WayBelowOpen (⋂₀ B) O) :
    IsCompact (⋂₀ B) := by
  obtain ⟨U, hu⟩ := hne
  let K := ⋂₀ B
  have hk : IsSaturated K := isSaturated_sInter fun O h ↦ IsOpen.isSaturated (ho O h)
  refine (HereditarilyLindelofSpace.isLindelof K).isCompact (IsCountablyCompact.of_seq_clusterPt ?_)
  intro s hs
  obtain ⟨f, hf, hfK⟩ := exists_seq_forall_of_frequently hs.frequently
  obtain ⟨φ, hφ, hlim⟩ := SequenceLimits.converges_at_clusters (s ∘ f)
  let t := (s ∘ f) ∘ φ
  have ht : ∀ n, t n ∈ K := fun n ↦ hfK (φ n)
  let D := {p | MapClusterPt p atTop t}
  have meet (O : Set X) (h : O ∈ B) : ∃ p ∈ O, p ∈ D :=
    (way O h).exists_mapClusterPt (Eventually.of_forall ht)
  by_contra! hbad
  have hmiss : ∀ p ∈ K, ¬ MapClusterPt p atTop t :=
    fun p hp h ↦ hbad p hp (h.of_comp (hf.comp hφ.tendsto_atTop))
  obtain ⟨p, _, hp⟩ := meet U hu
  obtain ⟨q, hq, hqc⟩ := DSpace.exists_lub_and_mem_closure D ⟨p, hp⟩
    (CountableCoherentCore.directed_clusters hk ht hlim hmiss)
  have hd : IsClosed D := isClosed_setOfPred_clusterPt
  rw [hd.closure_eq] at hqc
  apply hmiss q _ hqc
  intro O hO
  obtain ⟨z, hz, hzd⟩ := meet O hO
  exact specLE_iff_forall_isOpen.mp (hq.1 z hzd) O (ho O hO) hz

/-- A hereditarily Lindelöf coherent core-compact d-space is locally compact. -/
theorem locallyCompact_of_dSpace [CoreCompactSpace X] : LocallyCompactSpace X where
  local_compact_nhds x N hn := by
    obtain ⟨U, hu, ho, hx⟩ := mem_nhds_iff.mp hn
    obtain ⟨V, hv, hxv, hw⟩ := CoreCompactSpace.exists_wayBelowOpen _ ho x hx
    let B := {O : Set X | IsOpen O ∧ WayBelowOpen V O}
    let K := ⋂₀ B
    have hvk : V ⊆ K := fun _ hy _ h ↦ h.2.1 hy
    have hku : K ⊆ U := fun _ hy ↦ hy U ⟨ho, hw⟩
    have way (O : Set X) (h : O ∈ B) : WayBelowOpen K O := by
      obtain ⟨W, hW, hvw, hwo⟩ := CoreCompactSpace.interpolate h.1 h.2
      exact WayBelowOpen.mono (fun _ hy ↦ hy W ⟨hW, hvw⟩) hwo subset_rfl
    exact ⟨K, mem_of_superset (hv.mem_nhds hxv) hvk, hku.trans hu,
      isCompact_sInter_of_wayBelow (B := B) ⟨U, ho, hw⟩ (fun _ h ↦ h.1) way⟩

end LindelofCoherentCore

end TopologyByExample
