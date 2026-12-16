/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.CWComplex.Classical.Finite
public import TopologyByExample.Theorems.CWCompact1D

/-!
# `TopologyByExample.Theorems.SparseTwin035`

Sparse DAG bundle of 2 module(s) preserving tree sparsity for parallel builds.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TopologyByExample.Theorems.CWThetaDim
section _Consolidated_001

/-!
# Covering dimension of finite graphs

Choose one member of a finite open cover at each vertex and remove the vertex from
the other members. Shrink the resulting cover independently on each closed edge.
The shrunk covers automatically agree at the vertices, so they glue.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set
open scoped unitInterval

namespace TopologyByExample.CWComplexes.FinGraph

/-- A finite multigraph, allowing loops and isolated vertices, has dimension at most one. -/
theorem dimAtMostOneSpace (G : FinGraph) : DimAtMostOneSpace G.Space := by
  classical
  constructor
  intro m U hU hcov
  have hv : ∀ v : G.V, ∃ j, Space.vtx v ∈ U j :=
    fun v ↦ mem_iUnion.mp (hcov.symm ▸ mem_univ _)
  choose label hlabel using hv
  let A (j : Fin m) := U j \ Space.vtx '' {v : G.V | label v ≠ j}
  have hA : ∀ j, IsOpen (A j) := fun j ↦
    (hU j).sdiff ((Set.toFinite _).image _).isClosed
  have hAvert (v : G.V) (j : Fin m) : Space.vtx v ∈ A j ↔ label v = j := by
    simp only [A, mem_sdiff, mem_image, mem_ofPred_eq, Space.vtx.injEq, exists_eq_right,
      not_not, and_iff_right_iff_imp]
    rintro rfl
    exact hlabel v
  have hAcov : ⋃ j, A j = univ := by
    apply eq_univ_of_forall
    rintro (v | ⟨e, r⟩)
    · exact mem_iUnion.mpr ⟨label v, (hAvert v _).mpr rfl⟩
    · obtain ⟨j, hj⟩ := mem_iUnion.mp (show Space.edgePt e r ∈ ⋃ j, U j from
        hcov.symm ▸ mem_univ _)
      exact mem_iUnion.mpr ⟨j, hj, by simp⟩
  have href (e : G.E) := PolishSpaces.unitInterval_dimAtMostOne.out m
    (fun j ↦ G.edge e ⁻¹' A j) (fun j ↦ (hA j).preimage (continuous_edge e))
    (by rw [← preimage_iUnion, hAcov, preimage_univ])
  choose W hWo hWs hWc hWd using href
  have hvertex (e : G.E) (t : I) (v : G.V) (ht : G.edge e t = Space.vtx v) (j : Fin m) :
      t ∈ W e j ↔ label v = j := by
    have h (k : Fin m) (hk : t ∈ W e k) : label v = k := by
      apply (hAvert v k).mp
      rw [← ht]
      exact hWs e k hk
    refine ⟨h j, fun hj ↦ ?_⟩
    obtain ⟨k, hk⟩ := mem_iUnion.mp (show t ∈ ⋃ k, W e k by rw [hWc]; trivial)
    rwa [← hj, h k hk]
  let V (j : Fin m) : Set G.Space := {x | match x with
    | .vtx v => label v = j
    | .edgePt e r => (⟨r.val, r.property.1.le, r.property.2.le⟩ : I) ∈ W e j}
  have hglue (e : G.E) (j : Fin m) : G.edge e ⁻¹' V j = W e j := by
    ext t
    rw [mem_preimage]
    rcases unitInterval_cases t with rfl | rfl | ⟨h0, h1⟩
    · rw [edge_zero]
      exact (hvertex e 0 _ (edge_zero e) j).symm
    · rw [edge_one]
      exact (hvertex e 1 _ (edge_one e) j).symm
    · rw [edge_of_mem_Ioo e h0 h1]
      rfl
  refine ⟨V, fun j ↦ (isOpen_iff _).mpr fun e ↦ by rw [hglue]; exact hWo e j, ?_, ?_, ?_⟩
  · intro j x hx
    cases x with
    | vtx v =>
      change label v = j at hx
      exact hx ▸ hlabel v
    | edgePt e r =>
      let t : I := ⟨r.val, r.property.1.le, r.property.2.le⟩
      have ht : G.edge e t ∈ A j := hWs e j (show t ∈ W e j from hx)
      rw [edge_of_mem_Ioo e r.property.1 r.property.2] at ht
      exact ht.1
  · apply eq_univ_of_forall
    intro x
    cases x with
    | vtx v => exact mem_iUnion.mpr ⟨label v, rfl⟩
    | edgePt e r =>
      let t : I := ⟨r.val, r.property.1.le, r.property.2.le⟩
      obtain ⟨j, hj⟩ := mem_iUnion.mp (show t ∈ ⋃ j, W e j by rw [hWc]; trivial)
      exact mem_iUnion.mpr ⟨j, hj⟩
  · intro x
    cases x with
    | vtx v =>
      change {j | label v = j}.ncard ≤ _
      simp [eq_comm]
    | edgePt e r => exact hWd e ⟨r.val, r.property.1.le, r.property.2.le⟩

end TopologyByExample.CWComplexes.FinGraph

end
end _Consolidated_001

-- Source: TopologyByExample.Theorems.CWTwinCells
section _Consolidated_002

/-!
# The CW structure of a finite multigraph

The vertices are the zero-cells and the directed edges give characteristic maps of
the one-cells. Their endpoints may coincide.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology Metric
open scoped unitInterval

namespace TopologyByExample.CWComplexes.FinGraph

variable {G : FinGraph}

private def vertexCell (v : G.V) : PartialEquiv (Fin 0 → ℝ) G.Space where
  toFun _ := Space.vtx v
  invFun _ := 0
  source := ball 0 1
  target := {Space.vtx v}
  map_source' _ _ := rfl
  map_target' _ _ := by simp
  left_inv' _ _ := Subsingleton.elim _ _
  right_inv' _ hx := hx.symm

private def edgeParam (v : Fin 1 → ℝ) : I :=
  projIcc (0 : ℝ) 1 zero_le_one ((v 0 + 1) / 2)

private lemma edgeParam_mem {v : Fin 1 → ℝ} (h : v ∈ ball 0 1) :
    0 < (edgeParam v).val ∧ (edgeParam v).val < 1 ∧ (edgeParam v).val = (v 0 + 1) / 2 := by
  rw [mem_ball, dist_zero_right] at h
  obtain ⟨hl, hr⟩ := abs_lt.mp (show |v 0| < 1 from (norm_le_pi_norm v 0).trans_lt h)
  have hm : (v 0 + 1) / 2 ∈ Icc (0 : ℝ) 1 := ⟨by linarith, by linarith⟩
  rw [edgeParam, projIcc_of_mem zero_le_one hm]
  exact ⟨by dsimp; linarith, by dsimp; linarith, rfl⟩

private def edgeCell (e : G.E) : PartialEquiv (Fin 1 → ℝ) G.Space where
  toFun v := G.edge e (edgeParam v)
  invFun
    | .vtx _ => 0
    | .edgePt _ r => fun _ ↦ 2 * r.val - 1
  source := ball 0 1
  target := G.openEdge e
  map_source' _ hv := by
    obtain ⟨h₀, h₁, _⟩ := edgeParam_mem hv
    exact ⟨_, edge_of_mem_Ioo e h₀ h₁⟩
  map_target' := by
    rintro _ ⟨r, rfl⟩
    rw [mem_ball, dist_zero_right, pi_norm_lt_iff zero_lt_one]
    intro _
    exact abs_lt.mpr ⟨by linarith [r.property.1], by linarith [r.property.2]⟩
  left_inv' v hv := by
    obtain ⟨h₀, h₁, he⟩ := edgeParam_mem hv
    rw [edge_of_mem_Ioo e h₀ h₁]
    ext i
    rw [Fin.eq_zero i]
    change 2 * (edgeParam v).val - 1 = v 0
    linarith
  right_inv' := by
    rintro _ ⟨r, rfl⟩
    change G.edge e (projIcc _ _ _ ((2 * r.val - 1 + 1) / 2)) = _
    rw [show (2 * r.val - 1 + 1) / 2 = r.val by ring,
      projIcc_of_mem zero_le_one (Ioo_subset_Icc_self r.property)]
    exact edge_of_mem_Ioo e r.property.1 r.property.2

private lemma continuousOn_edgeCell_symm (e : G.E) :
    ContinuousOn (edgeCell e).symm (G.openEdge e) := by
  rw [continuousOn_open_iff (isOpen_openEdge e)]
  intro W hW
  rw [isOpen_iff]
  intro f
  have heq : G.edge f ⁻¹' (G.openEdge e ∩ (edgeCell e).symm ⁻¹' W) =
      (G.edge f ⁻¹' G.openEdge e) ∩ (fun t : I ↦ fun _ : Fin 1 ↦ 2 * t.val - 1) ⁻¹' W := by
    ext t
    simp only [mem_preimage, mem_inter_iff]
    apply and_congr_right
    rintro ⟨r, hr⟩
    rcases unitInterval_cases t with rfl | rfl | ⟨h₀, h₁⟩
    · rw [edge_zero] at hr
      exact nomatch hr
    · rw [edge_one] at hr
      exact nomatch hr
    · rw [edge_of_mem_Ioo f h₀ h₁]
      rfl
  rw [heq]
  exact ((isOpen_openEdge e).preimage (continuous_edge f)).inter
    (hW.preimage (continuous_pi fun _ ↦
      (continuous_const.mul continuous_subtypeVal).sub continuous_const))

private def cells (G : FinGraph) : ℕ → Type
  | 0 => G.V
  | 1 => G.E
  | _ + 2 => PEmpty

private def characteristic (G : FinGraph) :
    (n : ℕ) → cells G n → PartialEquiv (Fin n → ℝ) G.Space
  | 0 => vertexCell
  | 1 => edgeCell
  | _ + 2 => fun i ↦ i.elim

private lemma boundary_edge (e : G.E) {v : Fin 1 → ℝ} (hv : v ∈ sphere 0 1) :
    ∃ w : G.V, Space.vtx w = edgeCell e v := by
  rw [mem_sphere, dist_zero_right] at hv
  have hv₀ : |v 0| = 1 := by
    rw [← hv]
    refine le_antisymm (norm_le_pi_norm v 0) ?_
    rw [pi_norm_le_iff_of_nonneg (abs_nonneg _)]
    intro j
    rw [Fin.eq_zero j]
    rfl
  change ∃ w : G.V, Space.vtx w = G.edge e (projIcc _ _ _ ((v 0 + 1) / 2))
  rcases (abs_eq zero_le_one).mp hv₀ with h | h
  · rw [show (v 0 + 1) / 2 = 1 by linarith, projIcc_right]
    exact ⟨_, (edge_one e).symm⟩
  · rw [show (v 0 + 1) / 2 = 0 by linarith, projIcc_left]
    exact ⟨_, (edge_zero e).symm⟩

private lemma source_characteristic (n : ℕ) (c : cells G n) :
    (characteristic G n c).source = ball 0 1 := by
  rcases n with _ | _ | n
  · rfl
  · rfl
  · exact c.elim

private lemma unique_cell (n m : ℕ) (c : cells G n) (d : cells G m) (x : G.Space)
    (hc : x ∈ (characteristic G n c).target) (hd : x ∈ (characteristic G m d).target) :
    (⟨n, c⟩ : Σ k, cells G k) = ⟨m, d⟩ := by
  rcases n with _ | _ | n <;> rcases m with _ | _ | m
  · change x = Space.vtx c at hc
    change x = Space.vtx d at hd
    exact congrArg (Sigma.mk 0) (Space.vtx.inj (hc.symm.trans hd))
  · obtain ⟨r, hr⟩ := hd
    change x = Space.vtx c at hc
    rw [hc] at hr
    exact nomatch hr
  · exact d.elim
  · obtain ⟨r, hr⟩ := hc
    change x = Space.vtx d at hd
    rw [hd] at hr
    exact nomatch hr
  · obtain ⟨r, hr⟩ := hc
    obtain ⟨s, hs⟩ := hd
    exact congrArg (Sigma.mk 1) (Space.edgePt.inj (hr.symm.trans hs)).1
  · exact d.elim
  all_goals exact c.elim

/-- Every finite multigraph, including graphs with loops and isolated vertices, has
a CW realization with one cell for each vertex and one for each edge. -/
theorem markedVertices (G : FinGraph) :
    ∃ c : Topology.CWComplex (univ : Set G.Space), ∀ u : G.V, ∃ i, c.map 0 i 0 = Space.vtx u := by
  refine ⟨Topology.CWComplex.mkFinite univ (cells G) (characteristic G)
    ?_ ?_ ?_ ?_ ?_ ?_ ?_ ?_, fun u ↦ ⟨u, rfl⟩⟩
  · filter_upwards [eventually_ge_atTop 2] with n hn
    obtain ⟨m, rfl⟩ := Nat.exists_eq_add_of_le hn
    rw [Nat.add_comm]
    exact inferInstanceAs (IsEmpty PEmpty)
  · rintro (_ | _ | n)
    · exact inferInstanceAs (Finite G.V)
    · exact inferInstanceAs (Finite G.E)
    · exact inferInstanceAs (Finite PEmpty)
  · exact source_characteristic
  · rintro (_ | _ | n) c
    · exact continuousOn_const
    · exact ((continuous_edge (G := G) c).comp (continuous_projIcc.comp
        (((continuous_apply 0).add continuous_const).div_const 2))).continuousOn
    · exact c.elim
  · rintro (_ | _ | n) c
    · exact continuousOn_const
    · exact continuousOn_edgeCell_symm (G := G) c
    · exact c.elim
  · rintro ⟨n, c⟩ _ ⟨m, d⟩ _ hne
    dsimp only [Function.onFun]
    rw [Set.disjoint_left]
    rintro x ⟨v, hv, hx⟩ ⟨w, hw, hy⟩
    apply hne
    apply unique_cell n m c d x
    · rw [← hx]
      exact (characteristic G n c).map_source ((source_characteristic n c).symm ▸ hv)
    · rw [← hy]
      exact (characteristic G m d).map_source ((source_characteristic m d).symm ▸ hw)
  · rintro (_ | _ | n) c v hv
    · rw [mem_sphere, dist_zero_right, show v = 0 from Subsingleton.elim _ _, norm_zero] at hv
      exact (zero_ne_one hv).elim
    · obtain ⟨w, hw⟩ := boundary_edge (G := G) c hv
      exact mem_iUnion.mpr ⟨0, mem_iUnion.mpr ⟨Nat.zero_lt_one,
        mem_iUnion.mpr ⟨w, 0, by simp, hw⟩⟩⟩
    · exact c.elim
  · ext x
    simp only [mem_iUnion, mem_univ, iff_true]
    cases x with
    | vtx v => exact ⟨0, v, 0, by simp, rfl⟩
    | edgePt e r =>
      have hx : Space.edgePt e r ∈ (edgeCell (G := G) e).target := ⟨r, rfl⟩
      exact ⟨1, e, _, ball_subset_closedBall ((edgeCell e).map_target hx),
        (edgeCell e).right_inv hx⟩

/-- The realization of every finite multigraph is a CW-complex. -/
theorem cwComplexSpace (G : FinGraph) : CWComplexSpace G.Space :=
  ⟨inferInstance, ⟨G.markedVertices.choose⟩⟩

end TopologyByExample.CWComplexes.FinGraph

end
end _Consolidated_002
