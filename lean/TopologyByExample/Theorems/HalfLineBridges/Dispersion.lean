/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.HalfLineBridges.Perfect
public import TopologyByExample.Theorems.HalfLineBridges.Ends
public import TopologyByExample.Theorems.CountableDispersionSet
public import TopologyByExample.Theorems.Disconnectedness

/-!
# A countable dispersion set

The centre space is scattered by the well-founded decomposition.
After deleting the exceptions and a countable dense set, a small arc
about any remaining noncentre separates it from any other point.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.HalfLineBridges

namespace Bands

open Circles

variable {X : Type} [TopologicalSpace X] (T : Layout X)

theorem isolated_in (h : Realizes T) (S : Set X) (x : X) (k : ℕ)
    (hs : (T.K x k ∩ S).Nonempty) : ∃ y ∈ S, ∃ U ∈ 𝓝 y, U ∩ S ⊆ {y} := by
  induction x using T.wf.induction generalizing k with
  | h x ih =>
    by_cases hx : T.K x k ∩ S ⊆ {x}
    · obtain ⟨y, hy⟩ := hs
      have he : y = x := hx hy
      exact ⟨x, he ▸ hy.2, _, (h x).mem_of_mem (i := k) trivial, hx⟩
    obtain ⟨y, ⟨hy, hy'⟩, hne⟩ := not_subset.mp hx
    by_cases hl : x ∈ T.leaf
    · rw [T.single x hl] at hy
      exact (hne hy).elim
    obtain ⟨n, -, hn⟩ := ((T.tail x hl k y).mp hy).resolve_left hne
    exact ih _ (T.earlier x hl n) _ ⟨y, hn, hy'⟩

theorem scattered (h : Realizes T) : ScatteredSpace X := by
  refine scatteredSpace_iff_exists_isolated.mpr ?_
  rintro S ⟨x, hx⟩
  exact isolated_in T h S x 0 ⟨x, mem_of_mem_nhds ((h x).mem_of_mem trivial), hx⟩

variable [Countable T.leaf]

theorem separable (h : Realizes T) : SeparableSpace (Space T) := by
  have := second_countable
  obtain ⟨D, hd, hs⟩ := (isSeparable_range (open_blocks T).continuous).union
    (isSeparable_range (open_bridges T).continuous)
  rw [← complement T] at hs
  exact ⟨D, hd, fun y ↦ closure_minimal hs isClosed_closure (dense_remainder T h y)⟩

variable [T1Space X]

theorem split (h : Realizes T) {D : Set (Space T)} (hd : Dense D) {y z : Space T}
    (hy : y ∈ ordinary T) (hn : y ≠ z) :
    ∃ V, IsOpen V ∧ y ∈ V ∧ z ∉ closure V ∧ closure V ⊆ V ∪ D := by
  have := t1 T
  have hu : ({z} : Set (Space T))ᶜ ∈ 𝓝 y := isOpen_compl_singleton.mem_nhds hn
  have hr := regular T h hy
  rcases (complement T).subset hy.1 with ha | hb
  · obtain ⟨V, hv, hy', hs, hcl⟩ :=
      closed_ends (ends hd (open_blocks T)) ha hr hu (open_blocks T).isOpen_range
    exact ⟨V, hv, hy', fun hz ↦ hs hz rfl, hcl⟩
  obtain ⟨V, hv, hy', hs, hcl⟩ :=
    closed_ends (ends hd (open_bridges T)) hb hr hu (open_bridges T).isOpen_range
  exact ⟨V, hv, hy', fun hz ↦ hs hz rfl, hcl⟩

theorem dispersion (h : Realizes T) : HasCountableDispersionSet (Space T) := by
  have := separable T h
  obtain ⟨D, hd, hd'⟩ := exists_countable_dense (Space T)
  refine ⟨D ∪ exceptions T, hd.union (exceptions_countable T), ?_⟩
  intro S hs hc
  by_cases hsub : S ⊆ range (embed T)
  · have := scattered T h
    exact ((embedding T h).isEmbedding.isTotallyDisconnected_range.mpr inferInstance) _ hsub hc
  obtain ⟨y, hy, hy'⟩ := not_subset.mp hsub
  have he : y ∈ ordinary T := ⟨hy', fun he ↦ hs hy (.inr he)⟩
  have hall (z : Space T) (hz : z ∈ S) : y = z := by
    by_contra hn
    obtain ⟨V, hv, hyv, hzv, hcl⟩ := split T h hd' he hn
    have hcov : S ⊆ V ∪ (closure V)ᶜ := by
      intro w hw
      by_cases hw' : w ∈ closure V
      · exact .inl ((hcl hw').resolve_right (fun hm ↦ hs hw (.inl hm)))
      exact .inr hw'
    obtain ⟨_, -, hw, hw'⟩ := hc _ _ hv isClosed_closure.isOpen_compl hcov
      ⟨y, hy, hyv⟩ ⟨z, hz, hzv⟩
    exact hw' (subset_closure hw)
  exact fun _ ha _ hb ↦ (hall _ ha).symm.trans (hall _ hb)

end Bands

end TopologyByExample.HalfLineBridges
