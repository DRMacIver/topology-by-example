/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.QuasiOuter
import all TopologyByExample.Theorems.QuasiOuter
public import TopologyByExample.Theorems.CoherentLocalScottCompact

/-!
# Core compactness and convergent strategies

Finite levels of a tree of plays need only cover successively smaller
sets. Interpolating the way-below relation keeps a fixed open
neighbourhood in the resulting compact set.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Topology Set Filter TopologicalSpace

namespace TopologyByExample.ConvergentlyStronglyChoquetSpace

variable {X : Type*} [TopologicalSpace X]

/-- A sequence of sets, each way below its predecessor, admits a compact
enlargement of its intersection inside any open set containing the first term. -/
theorem exists_compact_between (h : ConvergentlyStronglyChoquetSpace X)
    {U : Set X} (hu : IsOpen U) (K : ℕ → Set X) (h₀ : K 0 ⊆ U)
    (hk : ∀ n, WayBelowOpen (K (n + 1)) (K n)) :
    ∃ L, (⋂ n, K n) ⊆ L ∧ L ⊆ U ∧ IsCompact L ∧ (𝓝ˢ L).IsCountablyGenerated := by
  classical
  obtain ⟨V, hv, hw⟩ := h
  let W (n : ℕ) (t : History X n) (p : X × Set X) :=
    if p.1 ∈ U then V n t p ∩ U else V n t p
  have hsub (n t p) : W n t p ⊆ V n t p := by
    unfold W
    split
    · exact inter_subset_left
    · exact Subset.rfl
  have hw' (n t p) (hm : p.2 ∈ 𝓝 p.1) : W n t p ∈ 𝓝 p.1 ∧ W n t p ⊆ p.2 := by
    refine ⟨?_, (hsub n t p).trans (hv n t p hm).2⟩
    unfold W
    split
    · exact inter_mem (hv n t p hm).1 (hu.mem_nhds ‹_›)
    · exact (hv n t p hm).1
  have shrink (n : ℕ) (G : K n → Set X) (ho : ∀ i, IsOpen (G i)) (hc : K n ⊆ ⋃ i, G i) :
      ∃ s : Finset (K n), K (n + 1) ⊆ ⋃ i ∈ s, G i := by
    obtain ⟨T, ht, hf, hs⟩ := (hk n).2 (G '' univ) (by
      rintro _ ⟨i, _, rfl⟩
      exact ho i) (by simpa using hc)
    obtain ⟨J, _, hj, rfl⟩ := hf.exists_subset_finite_image_eq ht
    refine ⟨hj.toFinset, fun x hx ↦ ?_⟩
    obtain ⟨_, ⟨i, hi, rfl⟩, h⟩ := mem_sUnion.mp (hs hx)
    exact mem_iUnion₂.mpr ⟨i, hj.mem_toFinset.mpr hi, h⟩
  obtain ⟨F, hf, hc, hp, hm⟩ := levelsBetween W hw' K shrink
  obtain ⟨hl, hb⟩ := compactTree W hw' (fun p hn hs ↦
    hw p hn fun n ↦ (hs n).trans (hsub n _ _)) F hf hp
  refine ⟨_, iInter_mono hc, ?_, hl, hb⟩
  intro x hx
  obtain ⟨t, ht, hx⟩ := mem_iUnion₂.mp (mem_iInter.mp hx 1)
  rw [region] at hx
  unfold W at hx
  rw [ite_eq_left (h₀ (hm 0 t ht))] at hx
  exact (interior_subset hx).2

/-- Interpolation keeps an open neighbourhood of each point inside
a compact set small enough to fit in a prescribed neighbourhood. -/
theorem locallyCompactSpace [CoreCompactSpace X] (h : ConvergentlyStronglyChoquetSpace X) :
    LocallyCompactSpace X where
  local_compact_nhds x N hn := by
    obtain ⟨U, hun, hu, hx⟩ := mem_nhds_iff.mp hn
    obtain ⟨V, hv, hxv, hw⟩ := CoreCompactSpace.exists_wayBelowOpen U hu x hx
    obtain ⟨K, he, -, hsub, hk⟩ := CoherentScott.exists_interpolating_seq hu hw
    obtain ⟨L, hl, hlu, hc, -⟩ := h.exists_compact_between hu K he.subset hk
    exact ⟨L, mem_nhds_iff.mpr ⟨V, (subset_iInter hsub).trans hl, hv, hxv⟩,
      hlu.trans hun, hc⟩

end TopologyByExample.ConvergentlyStronglyChoquetSpace
