/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.FarRelationRows.Setting
public import TopologyByExample.Forcing.Sequence.NaturalNumbers
public import TopologyByExample.Forcing.SymmetricSystems.Far

/-!
# Lists of ultrafilters

We translate the lists of ultrafilters of `SymmetricSystems.Points`, which exist under the continuum
hypothesis, to the form used here. They keep their properties in each larger model with the same
sets of natural numbers.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.FarRelationRows

open TransitiveModel SymmetricSystems

variable {V K L : Set ZFSet.{u}} [TransitiveModel V] [TransitiveModel K] [TransitiveModel L]
variable {J R k : ZFSet.{u}}

/-- **A list of ultrafilters.** The pairs given by the points of a relation of being far are a list
as in the definition of `Setting`. -/
theorem ultraList (Q : Points V) : UltraList V (aleph1In V) Q.tab where
  filt_mem := Q.tab_mem
  filt_sub := ZFSet.sep_subset
  infinite h := (mem_infs.mp (Q.family.infs_of_mem (Q.mem_tab.mp h).1 (Q.mem_tab.mp h).2)).2
  inter h h' :=
    have hx := (Q.mem_tab.mp h).1
    Q.mem_tab.mpr ⟨hx, (Q.k_ultra _ hx).inter _ (Q.mem_tab.mp h).2 _ (Q.mem_tab.mp h').2⟩
  up h hW hs :=
    have hx := (Q.mem_tab.mp h).1
    Q.mem_tab.mpr ⟨hx, Q.family.mem_of_almost hx (Q.mem_tab.mp h).2 hW hs⟩
  ultra hξ hW := ((Q.k_ultra _ hξ).ultra _ (mem_reals.mp hW).1 (sub_omega hW)).imp
    (fun h ↦ Q.mem_tab.mpr ⟨hξ, h⟩) fun h ↦ Q.mem_tab.mpr ⟨hξ, h⟩
  exists_in hW hi :=
    let ⟨ξ, hξ, h⟩ := Q.k_cover _ (mem_infs.mpr ⟨(mem_reals.mp hW).1, hi⟩)
    ⟨ξ, hξ, Q.mem_tab.mpr ⟨hξ, h⟩⟩

/-- The relation of a list of points is one of being far. -/
theorem farRel (Q : Points V) : FarRel V Q.R := ⟨Q.R_mem, Q.far⟩

/-- A list of ultrafilters remains one in a larger model with the same sets of natural numbers. -/
theorem UltraList.mono (h : UltraList K J k) (hKL : K ⊆ L) (hr : realsIn L = realsIn K) :
    UltraList L J k where
  filt_mem := hKL h.filt_mem
  filt_sub := hr ▸ h.filt_sub
  infinite := h.infinite
  inter := h.inter
  up h1 h2 h3 := h.up h1 (hr ▸ h2) h3
  ultra h1 h2 := h.ultra h1 (hr ▸ h2)
  exists_in h1 h2 := h.exists_in (hr ▸ h1) h2

/-- A relation of being far remains one in a larger model with the same sets of natural numbers. -/
theorem FarRel.mono_model (h : FarRel K R) (hKL : K ⊆ L) (hr : realsIn L = realsIn K) : FarRel L
    R :=
  ⟨hKL h.rel_mem, hr ▸ h.far⟩

/-- The empty set is far from all sets for a splitting relation. -/
theorem FarRel.far_empty (S : FarRel V R) (hs : IsSplittingFarOn ZFSet.omega (realsIn V) R) :
    Far R ∅ ZFSet.omega := by
  obtain ⟨A, hA, B, hB, h, -⟩ := hs _ omega_reals fun N hN ↦
    ⟨insert N N, ZFSet.omega_succ hN, ZFSet.mem_insert _ _⟩
  have h0 : ∅ ∈ realsIn V := mem_reals.mpr ⟨empty_mem V, ZFSet.empty_subset _⟩
  obtain ⟨C, hC, h1, h2⟩ := S.between hA hB h
  have h3 := S.symm h0 hC (S.mono h0 hA hC (ZFSet.empty_subset _) h1)
  have h4 := S.mono_right (co_mem hC) h0 hB (ZFSet.empty_subset _) h2
  refine S.symm omega_reals h0 (S.mono omega_reals (union_reals hC (co_mem hC)) h0 (fun n hn ↦ ?_)
    (S.union hC (co_mem hC) h0 h3 h4))
  by_cases h : n ∈ C
  exacts [ZFSet.mem_union.mpr (.inl h), ZFSet.mem_union.mpr (.inr (mem_co.mpr ⟨hn, h⟩))]

end TopologyByExample.Forcing.FarRelationRows
