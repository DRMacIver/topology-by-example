/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard03
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard05
import TopologyByExample.OpenProblems.Resolved.RigidSubset
import TopologyByExample.Theorems.KCSquare
import TopologyByExample.Theorems.UniqueSequentialLimits
import Mathlib.Topology.Algebra.Module.Cardinality
import TopologyByExample.Theorems.DomainTheoryOperatorTransfers
import TopologyByExample.Spaces.RigidSlots.Compact

/-!
# Rigid subspaces of the real line

There is a rigid dense subspace `L` of the real line that contains the rational numbers and has a
dense complement. Its topology is the order topology of the usual order, and its size is the
continuum. No point of `L` has a compact neighbourhood. In the one-point compactification of `L`
all compact sets are closed, and the point at infinity is the only point that cannot be separated
from other points, so the compactification is rigid. Its diagonal is compact and not closed.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

noncomputable section

open Set Filter Topology TopologicalSpace
open scoped Cardinal

namespace TopologyByExample.OpenProblems.Resolved.RigidSubset

open FrontierMined

private theorem exists_rigid_real : ∃ L : Set ℝ, TopologyByExample.RigidSpace L ∧ Dense L ∧
    (∀ O : Set ℝ, IsOpen O → O.Nonempty → (O \ L).Nonempty) ∧ #L = 𝔠 := by
  obtain ⟨d, hd⟩ := exists_dense_seq ℝ
  have hC (O : Set ℝ) (hO : IsOpen O) (hne : O.Nonempty) : 𝔠 ≤ #(O \ range d : Set ℝ) := by
    by_contra! h
    have h1 : #O ≤ #(O \ range d : Set ℝ) + #(range d) :=
      (Cardinal.mk_le_mk_of_subset (by simp)).trans (Cardinal.mk_union_le _ _)
    have h2 := (continuum_le_cardinal_of_isOpen ℝ hO hne).trans h1
    exact h2.not_gt (Cardinal.add_lt_of_lt Cardinal.aleph0_le_continuum h
      ((countable_range d).le_aleph0.trans_lt Cardinal.aleph0_lt_continuum))
  obtain ⟨L, hL, hr, hl, hc⟩ := exists_rigid Cardinal.mk_real.le hd Subset.rfl hC
  refine ⟨L, hr, hd.mono hL, hc, le_antisymm ((Cardinal.mk_set_le L).trans Cardinal.mk_real.le) ?_⟩
  refine (hl univ isOpen_univ univ_nonempty).trans (Cardinal.mk_le_mk_of_subset ?_)
  exact fun x hx ↦ hx.1.2

/-- There is a rigid linearly ordered space with exactly continuum many points. -/
public theorem op9202 : Curated100Frontier9202 := by
  obtain ⟨L, hr, hd, -, hc⟩ := exists_rigid_real
  refine ⟨L, _, hc, ⟨inferInstance, ?_⟩, hr⟩
  refine induced_orderTopology Subtype.val Iff.rfl fun {x y} h ↦ ?_
  obtain ⟨z, hz, hz'⟩ := hd.exists_between h
  exact ⟨⟨z, hz⟩, hz'⟩

/-- There is a rigid space in which compact sets are closed and whose square has a compact set
that is not closed. -/
public theorem op8090 : Curated100Frontier8090 := by
  obtain ⟨L, hr, hd, hO, -⟩ := exists_rigid_real
  -- compact subsets of `L` have no interior points
  have hK (K : Set L) (hK : IsCompact K) (x : L) : K ∉ 𝓝 x := by
    intro hx
    obtain ⟨u, hu, hu'⟩ := mem_nhds_induced _ _ _ |>.mp hx
    obtain ⟨O, hOu, hOo, hxO⟩ := mem_nhds_iff.mp hu
    have hOK : Subtype.val ⁻¹' O ⊆ K := (preimage_mono hOu).trans hu'
    obtain ⟨y, hy, hyL⟩ := hO O hOo ⟨_, hxO⟩
    have h1 : IsClosed (Subtype.val '' K) := (hK.image continuous_subtypeVal).isClosed
    have h2 : O ⊆ Subtype.val '' K := by
      refine (hd.open_subset_closure_inter hOo).trans (h1.closure_subset_iff.mpr ?_)
      exact fun z hz ↦ ⟨⟨z, hz.2⟩, hOK hz.1, rfl⟩
    obtain ⟨z, -, hz⟩ := h2 hy
    exact hyL (hz ▸ z.property)
  have hsep (x : L) : ¬ Disjoint (𝓝 (x : OnePoint L)) (𝓝 (OnePoint.infty : OnePoint L)) := by
    intro h
    have h1 := disjoint_comap (m := ((↑) : L → OnePoint L)) h
    rw [OnePoint.comap_coe_nhds_infty, ← OnePoint.isOpenEmbedding_coe.isInducing.nhds_eq_comap,
      hasBasis_coclosedCompact.disjoint_iff_right] at h1
    obtain ⟨K, ⟨-, hKc⟩, hx⟩ := h1
    exact hK K hKc x (by rwa [compl_compl] at hx)
  have hsep' (x y : L) (hxy : x ≠ y) : Disjoint (𝓝 (x : OnePoint L)) (𝓝 (y : OnePoint L)) := by
    rw [OnePoint.nhds_coe_eq, OnePoint.nhds_coe_eq, disjoint_map OnePoint.coe_injective]
    exact disjoint_nhds_nhds.mpr hxy
  have hfix (h : OnePoint L ≃ₜ OnePoint L) : h OnePoint.infty = OnePoint.infty := by
    by_contra hn
    obtain ⟨x, hx⟩ := OnePoint.ne_infty_iff_exists.mp hn
    obtain ⟨y, hy, hxy⟩ := hd.exists_gt x.val
    let y' : L := ⟨y, hy⟩
    have hne : x ≠ y' := fun h ↦ hxy.ne (congrArg Subtype.val h)
    have h1 : h.symm y' ≠ OnePoint.infty := fun h' ↦ by
      have h2 : (y' : OnePoint L) = x := by rw [hx, ← h', h.apply_symm_apply]
      exact hne (OnePoint.coe_injective h2).symm
    obtain ⟨z, hz⟩ := OnePoint.ne_infty_iff_exists.mp h1
    refine hsep z ?_
    have h2 := (hsep' x y' hne).symm
    rw [hx, ← h.apply_symm_apply (y' : OnePoint L), ← hz, ← h.map_nhds_eq, ← h.map_nhds_eq,
      disjoint_map h.injective] at h2
    exact h2
  refine ⟨OnePoint L, inferInstance, OnePoint.kcSpace_of_t2_of_firstCountable,
    OnePointFix.rigidSpace hfix, fun _ ↦ ?_⟩
  have h1 := t2Space_of_compactSpace_of_kcSquare (X := OnePoint L)
  obtain ⟨x, hx, -⟩ := hd.exists_gt 0
  exact hsep ⟨x, hx⟩ (disjoint_nhds_nhds.mpr (OnePoint.coe_ne_infty _))

end TopologyByExample.OpenProblems.Resolved.RigidSubset
