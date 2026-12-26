/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.RayResolutionCharts
public import TopologyByExample.Theorems.RayResolutionBasis
import Mathlib.Topology.DiscreteSubset

/-!
# Compact neighbourhoods in a ray space

A neighbourhood meets all higher rays at a fixed positive height. This
forces the family of higher rays to be finite if the neighbourhood is
compact. Conversely, finitely many initial segments, each closed up by
the given point, can be adjoined to a compact interval on its own ray.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set Topology TopologicalSpace Filter

namespace TopologyByExample.RayResolution

open Space

variable {P : Type*} [PartialOrder P]

/-- A compact neighbourhood can see only finitely many higher rays. -/
theorem finite_Ioi_of_compact_nhds {x : Space P} {K : Set (Space P)}
    (hk : IsCompact K) (hn : K ∈ 𝓝 x) : (Ioi x.label).Finite := by
  obtain ⟨U, hu, ho, hx⟩ := mem_nhds_iff.mp hn
  obtain ⟨V, d, -, -, hd, hs⟩ := isOpen_iff.mp ho x hx
  obtain ⟨r, hr, hrd⟩ := exists_between hd
  have hf := (hk.inter_right (isClosed_level hr)).finite
    ((isDiscrete_level hr).mono inter_subset_right)
  exact (hf.image label).subset (fun p hp ↦ ⟨⟨p, r, hr⟩, ⟨hu (hs (.inr ⟨hp, hrd⟩)), rfl⟩, rfl⟩)

/-- At a point with finitely many higher rays, compact neighbourhoods
form a local base. -/
theorem compact_nhds_of_finite_Ioi {x : Space P} (hf : (Ioi x.label).Finite)
    {N : Set (Space P)} (hn : N ∈ 𝓝 x) : ∃ K ∈ 𝓝 x, K ⊆ N ∧ IsCompact K := by
  obtain ⟨U, hu, ho, hx⟩ := mem_nhds_iff.mp hn
  obtain ⟨V, d, hv, hm, hd, hs⟩ := isOpen_iff.mp ho x hx
  obtain ⟨r, hr, hrd⟩ := exists_between hd
  have : LocallyCompactSpace (Ioi (0 : ℝ)) := isOpen_Ioi.locallyCompactSpace
  obtain ⟨C, hc, hcv, hck⟩ := local_compact_nhds
    ((hv.preimage continuous_subtypeVal).mem_nhds (x := (⟨x.height, x.pos⟩ : Ioi (0 : ℝ))) hm)
  rw [nhds_subtype_eq_comap, mem_comap] at hc
  obtain ⟨B, hb, hbc⟩ := hc
  obtain ⟨W, hw, hwo, hwm⟩ := mem_nhds_iff.mp hb
  refine ⟨ray x.label '' C ∪ ⋃ q ∈ Ioi x.label, rise x q '' Icc 0 r, ?_, ?_, ?_⟩
  · apply mem_of_superset ((isOpen_region hwo hr).mem_nhds (x := x) (.inl ⟨rfl, hwm⟩))
    rintro y (⟨he, hy⟩ | ⟨hp, hy⟩)
    · exact .inl ⟨⟨y.height, y.pos⟩, hbc (hw hy), Space.ext he.symm rfl⟩
    refine .inr (mem_iUnion₂.mpr ⟨y.label, hp, y.height, ⟨y.pos.le, hy.le⟩, ?_⟩)
    simp [rise, y.pos]
  · apply Subset.trans _ (hs.trans hu)
    apply union_subset
    · rintro _ ⟨t, ht, rfl⟩
      exact .inl ⟨rfl, hcv ht⟩
    apply iUnion₂_subset
    rintro q hq _ ⟨t, ht, rfl⟩
    unfold rise
    split
    · exact .inr ⟨hq, ht.2.trans_lt hrd⟩
    exact .inl ⟨rfl, hm⟩
  exact (hck.image (isEmbedding_ray _).continuous).union
    (hf.isCompact_biUnion fun _ hq ↦ isCompact_Icc.image (continuous_rise hq))

/-- Weak local compactness is equivalent to finiteness of all strict upper cones. -/
theorem weaklyLocallyCompact_iff : WeaklyLocallyCompactSpace (Space P) ↔
    ∀ p : P, (Ioi p).Finite := by
  constructor
  · intro _ p
    obtain ⟨K, hk, hn⟩ := exists_compact_mem_nhds (⟨p, 1, zero_lt_one⟩ : Space P)
    exact finite_Ioi_of_compact_nhds hk hn
  intro h
  have : LocallyCompactSpace (Space P) :=
    ⟨fun x _ ↦ compact_nhds_of_finite_Ioi (h x.label)⟩
  infer_instance

/-- Local compactness is equivalent to finiteness of all strict upper cones. -/
theorem locallyCompact_iff : LocallyCompactSpace (Space P) ↔ ∀ p : P, (Ioi p).Finite :=
  ⟨fun _ ↦ weaklyLocallyCompact_iff.mp inferInstance,
    fun h ↦ ⟨fun x _ ↦ compact_nhds_of_finite_Ioi (h x.label)⟩⟩

end TopologyByExample.RayResolution
