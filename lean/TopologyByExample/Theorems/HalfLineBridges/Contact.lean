/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.HalfLineBridges.Collapse

/-!
# A point common to three neighbourhoods

Every arm contains infinitely many distinct junctions, so every
neighbourhood of a non-leaf meets every neighbourhood of the second
pole. The first pole forces a triple intersection.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.HalfLineBridges

namespace Bands

open Circles

variable {X : Type} (T : Layout X) [Countable T.leaf]

theorem passes (i j : T.leaf) :
    joint (i, j) ∈ ((supply T).links false i j).path.track := by
  change joint (i, j) ∈ (Route.cat (outward_join (X := X) (i, j))).track
  rw [Route.cat_track]
  exact Or.inl ((outward_last (i, j) false (X := X)) ▸ (outward X (i, j) false).last_mem)

theorem junctions {x : X} (hx : x ∉ T.leaf) {W : Set (Space T)}
    (hw : W ∈ 𝓝 (embed T x)) (N : ℕ) :
    ∃ ij : T.leaf × T.leaf, N ≤ number ij ∧ bridges T (block ij 0) ∈ W := by
  let D := supply T
  let A := Layout.arm hx (D.older x) 0 false
  let f : ℕ → T.leaf × T.leaf := fun n ↦
    ((A.piece n).tile.target, (A.piece (n + 1)).tile.source)
  have hf : Injective f := by
    intro i j hij
    by_contra hn
    apply disjoint_left.mp (A.apart hn) (A.piece i).tile.target_mem
    have he : (A.piece i).tile.target.val = (A.piece j).tile.target.val :=
      congrArg (fun q : T.leaf × T.leaf ↦ q.1.val) hij
    exact he.symm ▸ (A.piece j).tile.target_mem
  obtain ⟨M, hm⟩ := ((few N).preimage hf.injOn).bddAbove
  rw [nhds_eq] at hw
  let W' : Set (Carrier X T.leaf) := W
  change W' ∈ D.atCentre x at hw
  unfold Supply.atCentre at hw
  rw [D.tiles_branch hx, Ports.Pair.middle_filter, mem_sup] at hw
  obtain ⟨n, hn⟩ := eventually_atTop.mp ((Route.series_toLast (A.chained D.links)).mp hw.1).2
  let m := n + M + 1
  refine ⟨f m, le_of_not_gt (fun hh ↦ ?_), hn m (by unfold m; omega) ?_⟩
  · have : m ≤ M := hm (show m ∈ f ⁻¹' {i | number i < N} from hh)
    unfold m at this
    omega
  rw [Ports.Arm.steps, Ports.Tile.step_track]
  exact Or.inr (passes T (f m).1 (f m).2)

theorem closure_at_second {x : X} (hx : x ∉ T.leaf) {V : Set (Space T)}
    (hv : V ∈ 𝓝 (q T)) : embed T x ∈ closure V := by
  obtain ⟨N, hn⟩ := late (open_bridges T).continuous hv
  refine mem_closure_iff.mpr fun W ho hw ↦ ?_
  obtain ⟨ij, hi, hj⟩ := junctions T hx (ho.mem_nhds hw) N
  exact ⟨_, hj, hn _ hi 0 (by norm_num)⟩

theorem triple [TopologicalSpace X] [T1Space X] (h : Realizes T) {x : X}
    (hx : x ∉ T.leaf) {U V W : Set (Space T)} (hu : U ∈ 𝓝 (p T)) (hv : IsOpen V)
    (hv' : q T ∈ V) (hw : IsOpen W) (hw' : embed T x ∈ W) :
    ∃ y, y ∈ U ∧ y ∈ V ∧ y ∈ W := by
  have hx' := mem_interior_iff_mem_nhds.mpr (closure_at_first T h hx U hu)
  obtain ⟨y, ⟨hy, hy'⟩, hy''⟩ := mem_closure_iff.mp
    (closure_at_second T hx (hv.mem_nhds hv')) _ (hw.inter isOpen_interior) ⟨hw', hx'⟩
  obtain ⟨z, hz, hz'⟩ := mem_closure_iff.mp (interior_subset hy') _ (hv.inter hw) ⟨hy'', hy⟩
  exact ⟨z, hz', hz⟩

end Bands

end TopologyByExample.HalfLineBridges
