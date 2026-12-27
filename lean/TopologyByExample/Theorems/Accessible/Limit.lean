/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Accessible.Region
import Mathlib.Topology.Separation.Hausdorff

/-!
# The pointed plane embedding

The nested regions have a unique point in common. Their upper continuity
gives a continuous plane map. Intersecting links have nearby contour
indices, hence nearby original labels, which proves injectivity. A link
meeting the upward ray also contains the origin.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology

namespace TopologyByExample.Accessible

variable {X : Type*} [MetricSpace X] {p : X} {S : System p}

namespace Tower

variable (T : Tower S)

theorem lower (n : ℕ) : n ≤ (T.stage n).node.a := by
  induction n with
  | zero => exact Nat.zero_le _
  | succ n ih => exact Nat.succ_le_of_lt (lt_of_le_of_lt ih (T.next n).lt)

theorem common (x : X) : ∃ z, ∀ n, z ∈ T.region n x := by
  obtain ⟨z, hz⟩ := IsCompact.nonempty_iInter_of_sequence_nonempty_isCompact_isClosed
    (fun n ↦ T.region n x) (fun n ↦ T.nested n x) (fun n ↦ T.nonempty n x) (T.compact 0 x)
      (fun n ↦ (T.compact n x).isClosed)
  exact ⟨z, mem_iInter.mp hz⟩

theorem unique {x : X} {z w : Plane} (hz : ∀ n, z ∈ T.region n x)
    (hw : ∀ n, w ∈ T.region n x) : z = w := by
  by_contra h
  obtain ⟨n, hn, he⟩ := mesh_small (dist_pos.mpr h)
  exact (he n le_rfl).not_ge (T.small hn x (hz n) (hw n)).le

theorem separated {x y : X} {z : Plane} (hx : ∀ n, z ∈ T.region n x)
    (hy : ∀ n, z ∈ T.region n y) : x = y := by
  by_contra h
  obtain ⟨n, hn, he⟩ := mesh_small (dist_pos.mpr h)
  obtain ⟨i, hi, hzi⟩ := T.mem_region.mp (hx n)
  obtain ⟨j, hj, hzj⟩ := T.mem_region.mp (hy n)
  have hsep := strip_separation hzi hzj
  have hd := ((T.stage n).node.shape.walk.lip _ _).trans hsep
  rw [(T.next n).value, (T.next n).value] at hd
  have hlt := (T.next n).lt.le
  have hxy := (S.frame (T.stage n).node.a).allows_fine
    (S.fine _ (lt_of_lt_of_le hn (T.lower n))) (S.bond_allows hlt hi) (S.bond_allows hlt hj) hd
  exact (he _ (T.lower n)).not_ge (hxy.le.trans (le_mul_of_one_le_left
    (mesh_pos _).le (by norm_num)))

theorem embed [CompactSpace X] (T : Tower S) :
    ∃ e : X → Plane, IsEmbedding e ∧ e p = (0, 0) ∧
      ∀ y : ℝ, 0 ≤ y → (0, y) ∈ range e → (0, y) = ((0, 0) : Plane) := by
  choose e he using T.common
  have hinj : Injective e := by
    intro x y h
    exact T.separated (he x) (by rw [h]; exact he y)
  have hcont : Continuous e := by
    refine continuous_iff_continuousAt.mpr fun x ↦ Metric.tendsto_nhds.mpr fun ε hε ↦ ?_
    obtain ⟨n, hn, he'⟩ := mesh_small hε
    exact (T.eventually_subset n x).mono fun y hy ↦
      (T.small hn x (hy (he y n)) (he x n)).trans (he' n le_rfl)
  refine ⟨e, (hcont.isClosedEmbedding hinj).isEmbedding, T.unique (he p) T.zero_mem,
    fun y hy h ↦ ?_⟩
  obtain ⟨x, hx⟩ := h
  have hmem (n : ℕ) : (0, y) ∈ T.region n x := hx ▸ he x n
  exact T.unique hmem (fun n ↦ T.ray hy (hmem n))

end Tower

/-- A compact metric continuum with arbitrarily fine interval charts
can be embedded in the plane with any prescribed point at the origin
and the open upward ray outside its image. -/
theorem pointed_embedding [CompactSpace X] [PreconnectedSpace X]
    (h : MeanChainable.IntervalCharts X) (p : X) :
    ∃ e : X → Plane, IsEmbedding e ∧ e p = (0, 0) ∧
      ∀ y : ℝ, 0 ≤ y → (0, y) ∈ range e → (0, y) = ((0, 0) : Plane) := by
  obtain ⟨S⟩ := system_exists h p
  obtain ⟨T⟩ := tower_exists S
  exact T.embed

/-- The Nadler–Quinn accessibility theorem. Every chosen point of an
arc-like metric continuum is accessible along a straight line segment
in a suitable plane embedding. -/
theorem accessible [CompactSpace X] [PreconnectedSpace X]
    (h : MeanChainable.IntervalCharts X) (p : X) :
    ∃ (e : X → ℝ × ℝ) (γ : unitInterval → ℝ × ℝ),
      IsEmbedding e ∧ IsEmbedding γ ∧ γ 0 = e p ∧ range γ ∩ range e = {e p} := by
  obtain ⟨e, he, hp, hmiss⟩ := pointed_embedding h p
  let γ (t : unitInterval) : Plane := (0, (t : ℝ))
  have hc : Continuous γ := continuous_const.prodMk continuous_subtypeVal
  have hi : Injective γ := fun _ _ heq ↦ Subtype.ext (congrArg Prod.snd heq)
  have hγ : γ 0 = e p := hp.symm
  refine ⟨e, γ, he, (hc.isClosedEmbedding hi).isEmbedding, hγ, ?_⟩
  ext z
  constructor
  · rintro ⟨⟨t, rfl⟩, h⟩
    exact (hmiss _ t.property.1 h).trans hp.symm
  rintro rfl
  exact ⟨⟨0, hγ⟩, p, rfl⟩

end TopologyByExample.Accessible
