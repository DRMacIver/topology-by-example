/-
Copyright (c) 2026 Lucas Alves de Almeida, David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Alves de Almeida, David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Solutions.DoubleMidset.Classical.PeanoPath
public import Mathlib.Topology.Connected.LocallyPathConnected
public import Mathlib.Topology.Metrizable.Basic

/-!
# Peano continua are locally path connected, part 3

A compact, locally connected metrizable space is locally path connected
(`locallyPathConnectedSpace_of_compact`). Consequently every quasi-Peano subspace is locally
path connected (`IsQuasiPeano.locallyPathConnectedSpace`), and so is every Peano continuum.

This is the classical theorem that Peano continua are locally path connected (in the article it
is used through the Hahn–Mazurkiewicz theorem); Hahn–Mazurkiewicz itself is not needed.

## Provenance

Adapted from Lucas Alves de Almeida, *The Double Midset Conjecture for Metric Continua*
(preprint, Zenodo doi:10.5281/zenodo.24447758, Palomar `PALOMAR-2026-11-22-000025` v1),
repository https://github.com/LucasAlves8Sp/Double-midset-conjecture-for-metric-continua,
commit `b675cf4ad3986e7ae48e7bebefa9d78e93b98d39`,
file `lean/DoubleMidset/Classical/PeanoLPC.lean`, released under the Apache License 2.0.
Changes: ported from Lean `v4.35.0-rc2` and Mathlib `v4.35.0-rc2` to this repository's pinned Lean
and Mathlib; namespace `DoubleMidset` moved to `TopologyByExample.DoubleMidset`; no statement of
the paper changed.

Per the upstream `AI_DISCLOSURE.md`, the upstream Lean code was written by Claude Opus 5.5 at the
request of Lucas Alves de Almeida (the mathematical proof and paper were developed with extensive
assistance from Claude Opus 5.5, ChatGPT Astra 6.2, and ChatGPT Sol 6.1). This port was made by
Antigravity (Google's AI model) working under the direction of David R. MacIver, following Lucas
Wiman's (`lucaswiman`) identification of the formalization; the upstream author has not reviewed
this port.
-/

@[expose] public section

open Set Filter Topology Metric TopologicalSpace

namespace TopologyByExample.DoubleMidset.Peano

/-- **Uniform local path connectedness.** In a compact, locally connected metric space, points
closer than some `δ` are joined by a path within `2ε` of the first point. -/
theorem exists_path_ball {X : Type*} [MetricSpace X] [CompactSpace X] [LocallyConnectedSpace X]
    {ε : ℝ} (hε : 0 < ε) :
    ∃ δ > 0, ∀ a b : X, dist a b < δ → ∃ γ : Path a b, ∀ t, dist a (γ t) < 2 * ε := by
  have hpos : ∀ n : ℕ, 0 < ε / 2 / 2 ^ n := fun n => by positivity
  choose δ' hδ' hconn using fun n => ulc_of_compact (X := X) (hpos n)
  let P : ULCData X :=
    { ε := fun n => ε / 2 / 2 ^ n
      δ := fun n => min (δ' n) (ε / 2 / 2 ^ n)
      δpos := fun n => lt_min (hδ' n) (hpos n)
      δle := fun n => min_le_right _ _
      conn := fun n a b h => hconn n a b (lt_of_lt_of_le h (min_le_left _ _)) }
  exact ⟨P.δ 0, P.δpos 0, fun a b hab => exists_path_near P a b hε (fun n => rfl) hab⟩

theorem locallyPathConnectedSpace_of_compact_metric {X : Type*} [MetricSpace X] [CompactSpace X]
    [LocallyConnectedSpace X] : LocallyPathConnectedSpace X := by
  rw [locallyPathConnectedSpace_iff_isOpen_pathComponentIn]
  intro x U hU
  rw [Metric.isOpen_iff]
  intro y hy
  have hyU : y ∈ U := pathComponentIn_subset hy
  obtain ⟨r, hr, hrU⟩ := Metric.isOpen_iff.1 hU y hyU
  obtain ⟨δ, hδ, hpath⟩ := exists_path_ball (X := X) (half_pos hr)
  refine ⟨δ, hδ, fun z hz => ?_⟩
  rw [mem_ball, dist_comm] at hz
  obtain ⟨γ, hγ⟩ := hpath y z hz
  have hyz : z ∈ pathComponentIn U y :=
    ⟨γ, fun t => hrU (by rw [mem_ball, dist_comm]; linarith [hγ t])⟩
  rwa [pathComponentIn_congr hy] at hyz

/-- **Compact, locally connected metrizable spaces are locally path connected.** -/
theorem locallyPathConnectedSpace_of_compact {X : Type*} [TopologicalSpace X] [CompactSpace X]
    [MetrizableSpace X] [LocallyConnectedSpace X] : LocallyPathConnectedSpace X := by
  let := TopologicalSpace.metrizableSpaceMetric X
  exact locallyPathConnectedSpace_of_compact_metric

end TopologyByExample.DoubleMidset.Peano

