/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.DenseGraphLaws
public import TopologyByExample.Theorems.PathlessGraph

/-!
# Covering properties and separation in graphs with pathless edges

The graph with pathless edges over `X` maps to the graph with real edges: on an edge with ends `p`
and `q` take the function `1 / dist z q - 1 / dist z p`.
It tends to `-∞` at `p` and to `∞` at `q`, and neighbourhoods of vertices are pulled back along this
map. So the results of `TopologyByExample.Theorems.DenseGraphLaws` apply.

## Main definitions

* `TopologyByExample.PathlessGraph.edgeGraph`: the graph with pathless edges as an `EdgeGraph`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology Filter TopologicalSpace

namespace TopologyByExample

universe u

variable {X : Type u} [TopologicalSpace X] {S : Set X}

namespace PathlessGraph

/-- The height of a point on an edge. -/
def height (z : B) : ℝ := (dist z.val q)⁻¹ - (dist z.val p)⁻¹

private theorem pos_p (z : B) : 0 < dist z.val p := dist_pos.mpr z.property.1

private theorem pos_q (z : B) : 0 < dist z.val q := dist_pos.mpr z.property.2

theorem continuous_height : Continuous height := by
  refine Continuous.sub (Continuous.inv₀ ?_ fun z ↦ (pos_q z).ne')
    (Continuous.inv₀ ?_ fun z ↦ (pos_p z).ne')
  · exact continuous_subtypeVal.dist continuous_const
  · exact continuous_subtypeVal.dist continuous_const

private theorem height_sub (z : B) (c : ℝ) : (height z - c) * (dist z.val p * dist z.val q) =
    dist z.val p - dist z.val q - c * (dist z.val p * dist z.val q) := by
  have h1 := (pos_p z).ne'
  have h2 := (pos_q z).ne'
  unfold height
  field_simp

private theorem lt_height {z : B} {c : ℝ} : c < height z ↔
    0 < dist z.val p - dist z.val q - c * (dist z.val p * dist z.val q) := by
  rw [← height_sub, mul_pos_iff_of_pos_right (mul_pos (pos_p z) (pos_q z)), sub_pos]

private theorem height_lt {z : B} {c : ℝ} : height z < c ↔
    dist z.val p - dist z.val q - c * (dist z.val p * dist z.val q) < 0 := by
  rw [← height_sub, ← sub_neg, mul_neg_iff]
  have := mul_pos (pos_p z) (pos_q z)
  exact ⟨fun h ↦ Or.inr ⟨h, this⟩, fun h ↦ h.elim (fun h ↦ (h.2.not_gt this).elim) And.left⟩

theorem height_surjective : Function.Surjective height := by
  intro c
  let g : E → ℝ := fun z ↦ dist z p - dist z q - c * (dist z p * dist z q)
  have hg : Continuous g := by fun_prop
  have hpq : 0 < dist p q := dist_pos.mpr ends
  have h1 : g p < 0 := by simp [g, hpq]
  have h2 : 0 < g q := by simp [g, dist_comm q p, hpq]
  obtain ⟨z, hz⟩ := mem_range_of_exists_le_of_exists_ge hg ⟨p, h1.le⟩ ⟨q, h2.le⟩
  let t : B := ⟨z, fun h ↦ h1.ne (h ▸ hz), fun h ↦ h2.ne' (h ▸ hz)⟩
  refine ⟨t, le_antisymm (not_lt.mp fun h ↦ ?_) (not_lt.mp fun h ↦ ?_)⟩
  · exact (lt_height.mp h).ne' hz
  · exact (height_lt.mp h).ne hz

/-- The map to the graph with real edges. -/
def project : PathlessGraph S → DenseGraph S
  | v x => .v x
  | edge i t => .edge i (height t)

theorem continuous_project : Continuous (project (S := S)) := by
  refine continuous_def.mpr fun W hW ↦ ⟨fun i ↦ ?_, fun x hx ↦ ?_⟩
  · exact (hW.preimage (DenseGraph.continuous_edge i)).preimage continuous_height
  obtain ⟨U, hU, hxU, r, hr, h⟩ := DenseGraph.tube_basis (hW.mem_nhds hx)
  have hpq : 0 < dist p q := dist_pos.mpr ends
  refine ⟨U, hU.mem_nhds hxU,
    {z | dist z p - dist z q - (-r) * (dist z p * dist z q) < 0}, ?_,
    {z | 0 < dist z p - dist z q - r * (dist z p * dist z q)}, ?_, ?_⟩
  · exact (isOpen_lt (by fun_prop) continuous_const).mem_nhds (by simp [hpq])
  · exact (isOpen_lt continuous_const (by fun_prop)).mem_nhds (by simp [dist_comm q p, hpq])
  · rintro (y | ⟨i, t⟩) hy
    · exact h hy
    · exact h (hy.imp_right (Or.imp (And.imp_right height_lt.mpr) (And.imp_right lt_height.mpr)))

theorem nhds_v {x : X} {W : Set (PathlessGraph S)} (hW : W ∈ 𝓝 (v x)) :
    ∃ U ∈ 𝓝 (DenseGraph.v (S := S) x), project ⁻¹' U ⊆ W := by
  obtain ⟨U, hU, P, hP, Q, hQ, h⟩ := tube_basis hW
  obtain ⟨V, hVU, hV, hx⟩ := mem_nhds_iff.mp hU
  obtain ⟨ε, hε, hεP⟩ := Metric.mem_nhds_iff.mp hP
  obtain ⟨δ, hδ, hδQ⟩ := Metric.mem_nhds_iff.mp hQ
  have hε' := inv_pos.mpr hε
  have hδ' := inv_pos.mpr hδ
  refine ⟨_, (DenseGraph.isOpen_tube hV (add_pos hε' hδ')).mem_nhds hx, Subset.trans ?_ h⟩
  rintro (y | ⟨i, t⟩) hy
  · exact hVU hy
  · have h1 := inv_pos.mpr (pos_p t)
    have h2 := inv_pos.mpr (pos_q t)
    rcases hy with k | ⟨k, l⟩ | ⟨k, l⟩
    · exact Or.inl ⟨hVU k.1, hVU k.2⟩
    · refine Or.inr (Or.inl ⟨hVU k, hεP (Metric.mem_ball.mpr ?_)⟩)
      exact (inv_lt_inv₀ hε (pos_p t)).mp (by unfold height at l; linarith)
    · refine Or.inr (Or.inr ⟨hVU k, hδQ (Metric.mem_ball.mpr ?_)⟩)
      exact (inv_lt_inv₀ hδ (pos_q t)).mp (by unfold height at l; linarith)

/-- The height is continuous, it takes all real values, and preimages of tubes form a
neighbourhood base at each vertex. -/
theorem height_tubes : Continuous height ∧ Function.Surjective height ∧
    ∀ (x : X) (W : Set (PathlessGraph S)), W ∈ 𝓝 (v x) ↔ ∃ U : Set X, IsOpen U ∧ x ∈ U ∧
      ∃ r : ℝ, 0 < r ∧ project ⁻¹' DenseGraph.tube S U r ⊆ W := by
  refine ⟨continuous_height, height_surjective, fun x W ↦ ⟨fun hW ↦ ?_, ?_⟩⟩
  · obtain ⟨U, hU, h⟩ := nhds_v hW
    obtain ⟨V, hV, hx, r, hr, h'⟩ := DenseGraph.tube_basis hU
    exact ⟨V, hV, hx, r, hr, (preimage_mono h').trans h⟩
  · rintro ⟨U, hU, hx, r, hr, h⟩
    exact mem_of_superset (((DenseGraph.isOpen_tube hU hr).preimage continuous_project).mem_nhds
      (show v x ∈ _ from hx)) h

/-- The graph with pathless edges. -/
def edgeGraph : EdgeGraph S B (PathlessGraph S) where
  v := .v
  e := .edge
  h := height
  π := project
  continuous_h := continuous_height
  surjective_h := height_surjective
  continuous_π := continuous_project
  π_v _ := rfl
  π_e _ _ := rfl
  cover z := by
    cases z with
    | v x => exact Or.inl ⟨x, rfl⟩
    | edge i t => exact Or.inr ⟨i, t, rfl⟩
  isClosedEmbedding_v := isClosedEmbedding_v
  isOpenEmbedding_e := isOpenEmbedding_edge
  nhds_v _ _ hW := nhds_v hW

instance [Nonempty X] : Nonempty (onDense X) := Nonempty.map v ‹_›

theorem not_pseudocompactSpace [T1Space X] [Nontrivial X] : ¬PseudocompactSpace (onDense X) :=
  edgeGraph.not_pseudocompactSpace DenseGraph.nonempty_edge.some

end PathlessGraph

end TopologyByExample
