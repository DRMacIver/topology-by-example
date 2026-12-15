/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard05
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard07
public import TopologyByExample.Theorems.ConnectednessExtremes
public import TopologyByExample.Theorems.T1BiconnectedBingMainClosures

/-!
# Ultrafilter-doubled spaces are not sober

`UltrafilterDoubleSpace U` contains an open copy of `ℕ` on which a nonempty set is open exactly
when it belongs to a fixed free ultrafilter. Every open set meeting this copy therefore meets it
in a member of the ultrafilter, so any two such open sets meet inside it: the copy of `ℕ` is
preirreducible, and its closure is an irreducible closed set. That closed set has more than one
point, while in a `T₁` space the closure of a point is the point itself; so it has no generic
point, and a `T₁` ultrafilter-doubled space is not sober.

Such a space is also not extremally disconnected when it is connected and its base space `U` has
two points with disjoint neighbourhoods: an extremally disconnected connected space is
preirreducible, but the copies in the base sheet of two disjoint nonempty open sets of `U` are
disjoint nonempty open sets.

Applied to the ultrafilter-doubled product of Rudin's Dowker space with the rationals, which is
`T₁`, biconnected and fails the countable chain condition, this settles `TBE-OP-10201` (biconnected,
not ccc, not sober) and `TBE-OP-9057` (biconnected, not extremally disconnected, not sober).

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Filter

open TopologyByExample
open TopologyByExample.T1NonLocallyConnectedBiconnected
open TopologyByExample.OpenProblems.FrontierMined

namespace TopologyByExample.OpenProblems.Solutions.UltrafilterDoubleNotSober

variable {U : Type*} [TopologicalSpace U]

/-- The copy of `ℕ` in an ultrafilter-doubled space is preirreducible. -/
theorem isPreirreducible_range_nat :
    IsPreirreducible (range (UltrafilterDoubleSpace.nat : ℕ → UltrafilterDoubleSpace U)) := by
  rintro u v hu hv ⟨_, ⟨m, rfl⟩, hmu⟩ ⟨_, ⟨k, rfl⟩, hkv⟩
  obtain ⟨n, hnu, hnv⟩ := Filter.nonempty_of_mem (Filter.inter_mem
    (UltrafilterDoubleSpace.nat_preimage_mem_of_isOpen hu hmu)
    (UltrafilterDoubleSpace.nat_preimage_mem_of_isOpen hv hkv))
  exact ⟨UltrafilterDoubleSpace.nat n, ⟨n, rfl⟩, hnu, hnv⟩

/-- A `T₁` ultrafilter-doubled space is not quasi-sober. -/
theorem not_quasiSober [T1Space (UltrafilterDoubleSpace U)] :
    ¬QuasiSober (UltrafilterDoubleSpace U) := by
  intro _
  have hirr : IsIrreducible (closure (range (UltrafilterDoubleSpace.nat :
      ℕ → UltrafilterDoubleSpace U))) :=
    ⟨⟨_, subset_closure ⟨0, rfl⟩⟩, isPreirreducible_range_nat.closure⟩
  obtain ⟨x, hx⟩ := QuasiSober.sober hirr isClosed_closure
  rw [IsGenericPoint, closure_singleton] at hx
  have h0 : UltrafilterDoubleSpace.nat 0 ∈ ({x} : Set (UltrafilterDoubleSpace U)) :=
    hx ▸ subset_closure ⟨0, rfl⟩
  have h1 : UltrafilterDoubleSpace.nat 1 ∈ ({x} : Set (UltrafilterDoubleSpace U)) :=
    hx ▸ subset_closure ⟨1, rfl⟩
  have h01 : (UltrafilterDoubleSpace.nat 0 : UltrafilterDoubleSpace U) =
      UltrafilterDoubleSpace.nat 1 := h0.trans h1.symm
  cases h01

/-- A preconnected ultrafilter-doubled space over a space with two points having disjoint
neighbourhoods is not extremally disconnected. -/
theorem not_extremallyDisconnected [PreconnectedSpace (UltrafilterDoubleSpace U)] {a b : U}
    {V W : Set U} (hV : IsOpen V) (hW : IsOpen W) (ha : a ∈ V) (hb : b ∈ W)
    (hVW : Disjoint V W) : ¬ExtremallyDisconnected (UltrafilterDoubleSpace U) := by
  intro _
  have := preirreducibleSpace_of_extremallyDisconnected_of_preconnectedSpace
    (X := UltrafilterDoubleSpace U)
  have hb' := UltrafilterDoubleSpace.isOpenEmbedding_base (U := U)
  obtain ⟨_, -, ⟨v, hvV, rfl⟩, ⟨w, hwW, hvw⟩⟩ :=
    PreirreducibleSpace.isPreirreducible_univ (X := UltrafilterDoubleSpace U) _ _
      (hb'.isOpenMap V hV) (hb'.isOpenMap W hW) ⟨_, trivial, a, ha, rfl⟩
      ⟨_, trivial, b, hb, rfl⟩
  cases hb'.injective hvw
  exact hVW.notMem_of_mem_left hvV hwW

open TopologyByExample.Theorems in
/-- TBE-OP-10201: a biconnected space that fails the countable chain condition and is not
sober. -/
theorem op10201 : Curated100Frontier10201 := by
  have := UltrafilterDoubledRudinRationals.t1Space
  have hccc :=
    T1BiconnectedBingMainClosures.UltrafilterDoubledRudinRationals.not_countableChainCondition
  exact ⟨UltrafilterDoubledRudinRationals, inferInstance,
    UltrafilterDoubledRudinRationals.biconnectedSpace, hccc,
    fun h ↦ not_quasiSober h.toQuasiSober⟩

/-- TBE-OP-9057: a biconnected space that is neither extremally disconnected nor sober. -/
theorem op9057 : Curated100Frontier9057 := by
  have := UltrafilterDoubledRudinRationals.t1Space
  have := UltrafilterDoubledRudinRationals.biconnectedSpace
  obtain ⟨V, W, hV, hW, hpV, hqW, hVW⟩ :=
    t2_separation (X := RudinDowker.Space × ℚ)
      (x := (Classical.arbitrary RudinDowker.Space, 0))
      (y := (Classical.arbitrary RudinDowker.Space, 1)) (by simp)
  exact ⟨UltrafilterDoubledRudinRationals, inferInstance, this,
    not_extremallyDisconnected hV hW hpV hqW hVW,
    fun h ↦ not_quasiSober h.toQuasiSober⟩

end TopologyByExample.OpenProblems.Solutions.UltrafilterDoubleNotSober
