/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.DenseGraphs
public import TopologyByExample.Theorems.WinningPoints

/-!
# Graphs over the Thomas corkscrew and over Mysior's space

Every point of the Thomas corkscrew and of Mysior's space has a countable neighbourhood base or a
neighbourhood that is contained in every other one up to a finite set. So all graphs over these
spaces are Fréchet–Urysohn, although they are not first countable.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology Filter

namespace TopologyByExample

/-- The first player wins at every point of Mysior's space. -/
theorem Mysior.isWinningPoint (z : Mysior) : IsWinningPoint z := by
  cases z with
  | infty =>
    exact isWinningPoint_of_isCountablyGenerated Mysior.hasBasis_nhds_infty.isCountablyGenerated
  | mk x y =>
    by_cases hy : y = 0
    · subst hy
      exact isWinningPoint_of_finite
        ((Mysior.isOpen_wedge x).mem_nhds (Mysior.mk_mem_wedge_self x))
        fun U hU ↦ (Mysior.mem_nhds_mk_zero_iff.1 hU).2
    · refine isWinningPoint_of_isCountablyGenerated ?_
      rw [Mysior.nhds_mk_of_ne_zero hy]
      infer_instance

namespace ThomasCorkscrew

open DoubleJones ThomasPlank
open scoped _root_.OnePoint

/-- The upper end of a chain has a countable neighbourhood base. -/
theorem isCountablyGenerated_nhds_pos {Y : Type*} [TopologicalSpace Y] :
    (𝓝 (Raw.pos : Raw Y)).IsCountablyGenerated := by
  have : (𝓝 (Raw.pos : Raw Y)).HasBasis (fun _ : ℤ ↦ True) Raw.upper := by
    refine ⟨fun U ↦ ⟨fun hU ↦ ?_, fun ⟨N, _, hN⟩ ↦
      mem_of_superset ((Raw.isClopen_upper N).isOpen.mem_nhds trivial) hN⟩⟩
    obtain ⟨V, hVU, hV, hp⟩ := mem_nhds_iff.1 hU
    obtain ⟨N, hN⟩ := (Raw.isOpen_iff.1 hV).2.2 hp
    refine ⟨N, trivial, ?_⟩
    rintro (_ | _ | ⟨n, y⟩) h
    exacts [False.elim h, hVU hp, hVU (hN n h y)]
  exact this.isCountablyGenerated

/-- The lower end of a chain has a countable neighbourhood base. -/
theorem isCountablyGenerated_nhds_neg {Y : Type*} [TopologicalSpace Y] :
    (𝓝 (Raw.neg : Raw Y)).IsCountablyGenerated := by
  have : (𝓝 (Raw.neg : Raw Y)).HasBasis (fun _ : ℤ ↦ True) Raw.lower := by
    refine ⟨fun U ↦ ⟨fun hU ↦ ?_, fun ⟨N, _, hN⟩ ↦
      mem_of_superset ((Raw.isClopen_lower N).isOpen.mem_nhds trivial) hN⟩⟩
    obtain ⟨V, hVU, hV, hp⟩ := mem_nhds_iff.1 hU
    obtain ⟨N, hN⟩ := (Raw.isOpen_iff.1 hV).2.1 hp
    refine ⟨N, trivial, ?_⟩
    rintro (_ | _ | ⟨n, y⟩) h
    exacts [hVU hp, False.elim h, hVU (hN n h y)]
  exact this.isCountablyGenerated

private theorem nhds_layer {Y : Type*} [TopologicalSpace Y] (n : ℤ) (y : Y) :
    𝓝 (Raw.layer n y) = map (Raw.layer n) (𝓝 y) :=
  ((Raw.isOpenMap_layer n).nhds_le y).antisymm ((Raw.continuous_layer n).tendsto y)

/-- Every point of the Thomas plank has a countable neighbourhood base, or it has a neighbourhood
that is contained in every other one up to a finite set. -/
private theorem plank_cases (y : ThomasPlank) : (𝓝 y).IsCountablyGenerated ∨
    ∃ N ∈ 𝓝 y, ∀ U ∈ 𝓝 y, (N \ U).Finite := by
  obtain ⟨⟨z, k⟩, hy⟩ := y
  induction z using OnePoint.rec with
  | coe r =>
    left
    have h := (isOpenEmbedding_mkCoe r).map_nhds_eq k
    have := FortSpaces.firstCountableTopology (X := ℕ)
    rw [← h]
    infer_instance
  | infty =>
    right
    induction k using OnePoint.rec with
    | infty => exact (hy rfl).elim
    | coe n =>
      have h : 𝓝 (mkNat ∞ n) = map (fun z ↦ mkNat z n) (𝓝 ∞) :=
        ((isOpenEmbedding_mkNat n).map_nhds_eq ∞).symm
      change ∃ N ∈ 𝓝 (mkNat ∞ n), ∀ U ∈ 𝓝 (mkNat ∞ n), (N \ U).Finite
      rw [h]
      refine ⟨_, range_mem_map, fun U hU ↦ ?_⟩
      obtain ⟨V, hVU, hV, hi⟩ := mem_nhds_iff.1 (mem_map.1 hU)
      have hf := (isCompact_iff_finite.1 ((OnePoint.isOpen_iff_of_mem hi).1 hV).2)
      refine (hf.image fun r : WithDiscreteTopology ℝ ↦ mkNat r n).subset ?_
      rintro _ ⟨⟨z, rfl⟩, hz⟩
      induction z using OnePoint.rec with
      | infty => exact (hz (hVU hi)).elim
      | coe r => exact ⟨r, fun h ↦ hz (hVU h), rfl⟩

/-- The first player wins at every point of the Thomas corkscrew. -/
theorem isWinningPoint (x : Space) : IsWinningPoint x := by
  have hc := gluing.isQuotientMap.continuous
  have hs := gluing.surjective_quotient
  have hq := gluing.isClosedMap
  have hfib := gluing.finite_fibre
  obtain ⟨z, rfl⟩ := hs x
  rcases z with _ | _ | ⟨n, y⟩
  · refine isWinningPoint_of_isCountablyGenerated
      (isCountablyGenerated_nhds_of_isClosedMap hq hc hs (hfib _) ?_)
    rintro (_ | _ | ⟨m, w⟩) h <;> cases h
    exact isCountablyGenerated_nhds_neg
  · refine isWinningPoint_of_isCountablyGenerated
      (isCountablyGenerated_nhds_of_isClosedMap hq hc hs (hfib _) ?_)
    rintro (_ | _ | ⟨m, w⟩) h <;> cases h
    exact isCountablyGenerated_nhds_pos
  · rcases plank_cases y with hy | ⟨N, hN, hU⟩
    · refine isWinningPoint_of_isCountablyGenerated
        (isCountablyGenerated_nhds_of_isClosedMap hq hc hs (hfib _) ?_)
      rintro (_ | _ | ⟨m, w⟩) h
      · cases h
      · cases h
      · obtain rfl := (Space.point.inj h).2
        rw [nhds_layer]
        infer_instance
    · obtain ⟨M, hM, h⟩ := exists_nhds_finite_of_isClosedMap hq hc hs
        (hfib (gluing.quotient (.layer n y))) (by
        rintro (_ | _ | ⟨m, w⟩) h
        · cases h
        · cases h
        · obtain rfl := (Space.point.inj h).2
          rw [nhds_layer]
          refine ⟨_, image_mem_map hN, fun U hV ↦ ((hU _ hV).image (Raw.layer m)).subset ?_⟩
          rintro _ ⟨⟨z, hz, rfl⟩, hzU⟩
          exact ⟨z, ⟨hz, hzU⟩, rfl⟩)
      exact isWinningPoint_of_finite hM h

end ThomasCorkscrew

/-- A graph with real edges is Fréchet–Urysohn if the first player wins at every point of the space
of vertices. -/
theorem DenseGraph.frechetUrysohnSpace_of_win {X : Type*} [TopologicalSpace X]
    (h : ∀ x : X, IsWinningPoint x) : FrechetUrysohnSpace (DenseGraph.onDense X) :=
  DenseGraph.edgeGraph.frechetUrysohnSpace h

/-- A graph with Bernstein edges is Fréchet–Urysohn if the first player wins at every point of the
space of vertices. -/
theorem DenseBernsteinGraph.frechetUrysohnSpace_of_win {X : Type*} [TopologicalSpace X]
    (h : ∀ x : X, IsWinningPoint x) : FrechetUrysohnSpace (DenseBernsteinGraph.onDense X) :=
  DenseBernsteinGraph.edgeGraph.frechetUrysohnSpace h

/-- A graph with pathless edges is Fréchet–Urysohn if the first player wins at every point of the
space of vertices. -/
theorem PathlessGraph.frechetUrysohnSpace_of_win {X : Type*} [TopologicalSpace X]
    (h : ∀ x : X, IsWinningPoint x) : FrechetUrysohnSpace (PathlessGraph.onDense X) :=
  PathlessGraph.edgeGraph.frechetUrysohnSpace h

/-- If the first player wins at every point of a space, then the first player wins at every point of
the three graphs over it, and these are Fréchet–Urysohn. -/
theorem isWinningPoint_graphs {X : Type*} [TopologicalSpace X] (h : ∀ x : X, IsWinningPoint x) :
    ((∀ z : DenseGraph.onDense X, IsWinningPoint z) ∧
      (∀ z : DenseBernsteinGraph.onDense X, IsWinningPoint z) ∧
      ∀ z : PathlessGraph.onDense X, IsWinningPoint z) ∧
      FrechetUrysohnSpace (DenseGraph.onDense X) ∧
      FrechetUrysohnSpace (DenseBernsteinGraph.onDense X) ∧
      FrechetUrysohnSpace (PathlessGraph.onDense X) :=
  ⟨⟨DenseGraph.edgeGraph.isWinningPoint h, DenseBernsteinGraph.edgeGraph.isWinningPoint h,
    PathlessGraph.edgeGraph.isWinningPoint h⟩, DenseGraph.frechetUrysohnSpace_of_win h,
    DenseBernsteinGraph.frechetUrysohnSpace_of_win h, PathlessGraph.frechetUrysohnSpace_of_win h⟩

end TopologyByExample
