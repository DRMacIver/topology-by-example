/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.GroupTheory.Torsion
public import Mathlib.Topology.Algebra.Group.Basic
import Mathlib.GroupTheory.FiniteAbelian.Basic
import Mathlib.Topology.Algebra.Group.Pointwise

/-!
# Compact open neighbourhoods in locally compact abelian torsion groups

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology
open scoped Pointwise

namespace TopologyByExample.Alpha.Feathered

variable {G : Type*} [TopologicalSpace G] [CommGroup G] [IsTopologicalGroup G]

/-- Any compact neighbourhood of the identity can be enlarged to a compact open set. -/
theorem compact_open_of_torsion (ht : IsMulTorsion G) (K : Set G)
    (hk : IsCompact K) (hn : K ∈ 𝓝 (1 : G)) :
    ∃ A : Set G, K ⊆ A ∧ IsCompact A ∧ IsOpen A := by
  obtain ⟨F, _, hf⟩ := (hk.mul hk).elim_nhds_subcover (fun x ↦ {x} * K)
    (fun x _ ↦ singleton_mul_mem_nhds_of_nhds_one x hn)
  let H := Subgroup.closure (F : Set G)
  have : Group.FG H := (Group.fg_iff_subgroup_fg H).mpr
    ((Subgroup.fg_iff H).mpr ⟨_, rfl, F.finite_toSet⟩)
  have : Finite H := CommGroup.finite_of_fg_isMulTorsion H fun x ↦ by
    obtain ⟨n, hn', he⟩ := isOfFinOrder_iff_pow_eq_one.mp (ht x.val)
    exact isOfFinOrder_iff_pow_eq_one.mpr ⟨n, hn', Subtype.ext (by simpa using he)⟩
  refine ⟨(H : Set G) * K, fun x hx ↦ ⟨1, H.one_mem, x, hx, one_mul x⟩,
    (Set.toFinite (H : Set G)).isCompact.mul hk, isOpen_iff_mem_nhds.mpr ?_⟩
  rintro _ ⟨h, hh, k, hK, rfl⟩
  refine mem_of_superset (singleton_mul_mem_nhds_of_nhds_one (h * k) hn) ?_
  rintro _ ⟨_, rfl : _ = h * k, y, hy, rfl⟩
  obtain ⟨f, hF, hf'⟩ := mem_iUnion₂.mp (hf (mul_mem_mul hK hy))
  obtain ⟨a, ha, z, hz, he⟩ := hf'
  change a = f at ha
  subst a
  exact ⟨h * f, H.mul_mem hh (Subgroup.subset_closure hF), z, hz,
    by
      change h * f * z = h * k * y
      change f * z = k * y at he
      rw [mul_assoc, he, mul_assoc]⟩

/-- Preconnected locally compact Hausdorff abelian torsion groups are compact. -/
theorem compact_of_preconnected_torsion [WeaklyLocallyCompactSpace G] [T2Space G]
    [PreconnectedSpace G]
    (ht : IsMulTorsion G) : CompactSpace G := by
  obtain ⟨K, hk, hn⟩ := exists_compact_mem_nhds (1 : G)
  obtain ⟨A, hs, ha, ho⟩ := compact_open_of_torsion ht K hk hn
  have hc : IsClopen A := ⟨ha.isClosed, ho⟩
  rw [hc.eq_univ ⟨1, hs (mem_of_mem_nhds hn)⟩] at ha
  exact ⟨ha⟩

end TopologyByExample.Alpha.Feathered
