/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.RigidHI.Walk
public import Mathlib.Topology.MetricSpace.Thickening
public import Mathlib.Topology.Connected.LocallyPathConnected
public import Mathlib.Topology.Algebra.Order.Field
public import Mathlib.Topology.DenseEmbedding
import Mathlib.Data.Nat.Pairing

/-!
# An oscillating curve with prescribed cluster continuum

Run through a dense sequence with every entry repeated infinitely
often. Each successive pair of points is joined inside a shrinking
neighborhood of the continuum. The reciprocal of the distance to
the exceptional point will supply the time parameter.
This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology TopologicalSpace

namespace TopologyByExample.RigidHI

open scoped unitInterval
open Filter

variable {Y : Type*}

/-- A continuous curve on positive radii whose limit set at zero is S. -/
structure Oscillation [TopologicalSpace Y] (S : Set Y) where
  /-- Values at positive radii. -/
  w : ℝ → Y
  cont : ContinuousOn w (Ioi 0)
  near : ∀ U, IsOpen U → S ⊆ U → ∃ δ > 0, ∀ r ∈ Ioo 0 δ, w r ∈ U
  cluster : ∀ K : Set (ℝ × Y), IsClosed K →
    ∀ R : ℝ, 0 < R → (∀ r ∈ Ioc 0 R, (r, w r) ∈ K) → ∀ y ∈ S, (0, y) ∈ K

namespace Oscillation

private theorem cluster_of_visits [TopologicalSpace Y] {S : Set Y} (e : ℕ → S)
    (he : DenseRange e) (w : ℝ → Y)
    (hw : ∀ n : ℕ, w (n : ℝ)⁻¹ = (e n.unpair.1).val)
    (K : Set (ℝ × Y)) (hk : IsClosed K) (R : ℝ) (hr : 0 < R)
    (h : ∀ r ∈ Ioc 0 R, (r, w r) ∈ K) : ∀ y ∈ S, (0, y) ∈ K := by
  intro y hy
  suffices ∀ z : S, (0, z.val) ∈ K from this ⟨y, hy⟩
  refine isClosed_property he (hk.preimage (continuous_const.prodMk continuous_subtypeVal)) ?_
  intro k
  let n := fun j ↦ Nat.pair k (j + 1)
  have hn : Tendsto n atTop atTop := tendsto_atTop_mono
    (fun j ↦ (Nat.le_succ j).trans (Nat.right_le_pair k (j + 1))) tendsto_id
  have ht : Tendsto (fun j ↦ (n j : ℝ)⁻¹) atTop (𝓝 0) :=
    tendsto_inv_atTop_zero.comp (tendsto_natCast_atTop_atTop.comp hn)
  apply hk.mem_of_tendsto (ht.prodMk_nhds tendsto_const_nhds)
  filter_upwards [ht.eventually (ge_mem_nhds hr)] with j hj
  have hp : 0 < (n j : ℝ) := by
    exact_mod_cast lt_of_lt_of_le (Nat.succ_pos j) (Nat.right_le_pair k (j + 1))
  have hm := h _ ⟨inv_pos.mpr hp, hj⟩
  rw [hw] at hm
  simpa [n] using hm

open Metric

variable [MetricSpace Y] [LocallyPathConnectedSpace Y] {S : Set Y}

theorem path_near (hc : IsPreconnected S) {U : Set Y} (ho : IsOpen U) (hu : S ⊆ U)
    {x y : Y} (hx : x ∈ S) (hy : y ∈ S) : JoinedIn U x y := by
  have h : IsPathConnected (connectedComponentIn U x) :=
    ho.connectedComponentIn.isConnected_iff_isPathConnected.mp
      ⟨⟨x, mem_connectedComponentIn (hu hx)⟩, isPreconnected_connectedComponentIn⟩
  have hs := hc.subset_connectedComponentIn hx hu
  exact (h.joinedIn x (hs hx) y (hs hy)).mono (connectedComponentIn_subset _ _)

theorem exists_of_connected (hc : IsConnected S) (hk : IsCompact S) :
    Nonempty (Oscillation S) := by
  have : Nonempty S := hc.nonempty.to_subtype
  have : CompactSpace S := isCompact_iff_compactSpace.mp hk
  let d := fun n : ℕ ↦ (denseSeq S n.unpair.1).val
  have hd (n) : d n ∈ S := (denseSeq S _).property
  choose p hp using fun n : ℕ ↦ path_near hc.isPreconnected isOpen_thickening
    (self_subset_thickening (show 0 < ((n : ℝ) + 1)⁻¹ by positivity) S)
    (hd n) (hd (n + 1))
  let w := fun r : ℝ ↦ Walk.walk p r⁻¹
  refine ⟨⟨w, (Walk.continuous_walk p).comp (continuousOn_id.inv₀
    (fun r h ↦ (show 0 < r from h).ne')) (fun _ hr ↦ inv_pos.mpr hr), ?_,
    cluster_of_visits _ (denseRange_denseSeq S) w ?_⟩⟩
  · intro U ho hu
    obtain ⟨δ, hδ, hs⟩ := hk.exists_thickening_subset_open ho hu
    refine ⟨δ, hδ, fun r hr ↦ hs ?_⟩
    have h : (↑⌊r⁻¹⌋₊ + 1 : ℝ)⁻¹ < r :=
      (inv_lt_comm₀ (by positivity) hr.1).mpr (Nat.lt_floor_add_one _)
    exact thickening_mono (h.trans hr.2).le _ (hp _ _)
  · intro n
    unfold w
    rw [inv_inv, Walk.walk_nat]

end Oscillation

end TopologyByExample.RigidHI
