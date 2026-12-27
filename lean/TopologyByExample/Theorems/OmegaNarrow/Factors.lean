/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PSpaces
public import TopologyByExample.Theorems.SparseTwin005
public import Mathlib.Topology.Algebra.Group.Pointwise
import Mathlib.Topology.Compactness.Lindelof

/-!
# Real factorization on P-groups

Factoring a clopen indicator provides both small open subgroups and countable
translate covers. In particular every real continuous function has countable range.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

open Filter Set Topology

namespace TopologyByExample.OmegaNarrow

variable {H : Type*} [Group H] [TopologicalSpace H] [IsTopologicalGroup H] [PSpace H]

/-- An identity neighbourhood contains an open subgroup and has countably many
left translates covering the group. -/
theorem small_subgroup_and_cover (h : RFactorizableGroup H)
    {U : Set H} (hU : U ∈ 𝓝 (1 : H)) :
    (∃ K : Subgroup H, IsOpen (K : Set H) ∧ (K : Set H) ⊆ U) ∧
    ∃ s : Set H, s.Countable ∧ ∀ x, ∃ d ∈ s, d⁻¹ * x ∈ U := by
  classical
  obtain ⟨V, hV, h1, hVU⟩ := PSpace.exists_isClopen_subset hU
  let f := V.indicator (fun _ ↦ (1 : ℝ))
  obtain ⟨L, gL, tL, q, g, hL, ht, hs, hq, he, hg, hf⟩ :=
    h f (hV.continuous_indicator continuous_const)
  let B := {z | g z ≠ 0}
  have hB : IsOpen B := isOpen_ne_fun hg continuous_const
  have hB1 : (1 : L) ∈ B := by
    change g 1 ≠ 0
    rw [← map_one q, ← hf, show f 1 = 1 from indicator_of_mem h1 _]
    exact one_ne_zero
  have hBU (x : H) (hx : q x ∈ B) : x ∈ U := by
    apply hVU
    by_contra hn
    exact hx ((hf x).symm.trans (indicator_of_notMem hn _))
  refine ⟨⟨q.ker, PSpace.isOpen_fiber hq 1, fun x hx ↦ hBU x ?_⟩, ?_⟩
  · rw [show q x = 1 from hx]
    exact hB1
  let D (d : H) := {z | (q d)⁻¹ * z ∈ B}
  have ho (d : H) : IsOpen (D d) := hB.preimage (continuous_const.mul continuous_id)
  have hu : (univ : Set L) ⊆ ⋃ d, D d := by
    intro z _
    obtain ⟨d, rfl⟩ := he z
    exact mem_iUnion.mpr ⟨d, show (q d)⁻¹ * q d ∈ B by rwa [inv_mul_cancel]⟩
  obtain ⟨s, hs, hc⟩ := isLindelof_univ.elim_countable_subcover D ho hu
  refine ⟨s, hs, fun x ↦ ?_⟩
  obtain ⟨d, hd, hdx⟩ := mem_iUnion₂.mp (hc (mem_univ (q x)))
  exact ⟨d, hd, hBU _ (by rw [map_mul, map_inv]; exact hdx)⟩

/-- Every continuous real-valued function on an ℝ-factorizable P-group has countable range. -/
theorem countable_range_of_factorizable (h : RFactorizableGroup H)
    {f : H → ℝ} (hf : Continuous f) : (range f).Countable := by
  obtain ⟨L, gL, tL, p, g, hL, ht, hs, hp, -, -, he⟩ := h f hf
  have ho : IsOpen (p.ker : Set H) := PSpace.isOpen_fiber hp 1
  obtain ⟨s, hs, hc⟩ := (small_subgroup_and_cover h (ho.mem_nhds p.ker.one_mem)).2
  refine (hs.image f).mono ?_
  rintro _ ⟨x, rfl⟩
  obtain ⟨d, hd, hdx⟩ := hc x
  change p (d⁻¹ * x) = 1 at hdx
  rw [map_mul, map_inv, inv_mul_eq_one] at hdx
  exact ⟨d, hd, by rw [he, he x, hdx]⟩

end TopologyByExample.OmegaNarrow
