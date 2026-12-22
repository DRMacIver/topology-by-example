/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CountableDispersionSet
public import TopologyByExample.Theorems.Connectedness
public import TopologyByExample.Theorems.ForcingBaseTwin092
public import TopologyByExample.Theorems.LeafBundle009
public import TopologyByExample.Theorems.SparseTwin008
public import TopologyByExample.Theorems.TinyBundle011
public import Mathlib.Analysis.Convex.PathConnected
public import Mathlib.Analysis.Convex.Topology
public import Mathlib.Topology.Algebra.Module.LocallyConvex
public import Mathlib.Topology.Connected.LocallyPathConnected
import Mathlib.Topology.Algebra.Module.Cardinality

/-!
# A dense fan of segments

Countably many two-segment branches in a countable power of the line share a single
endpoint. The pairs of endpoints of the outer segments are dense in the square of
the ambient space, giving local connectedness. Sierpiński's theorem prevents paths
away from the origin from switching branches. Countably many coordinate levels
disperse the fan.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Filter Function

namespace TopologyByExample.DenseSegmentFan

/-- Labels of the branches and coordinates in the product. -/
abbrev Index := ℕ × ℕ

/-- The ambient space with its product topology. -/
abbrev E := Index → ℝ

/-- Keep all coordinates below level `j.1`, then use a single marker at `j`. -/
def mark (j : Index) (v : E) : E := fun i ↦
  if i.1 < j.1 then v i else if i = j then 1 else 0

/-- The elbow of a branch. -/
def a (j : Index) : E := mark j (denseSeq (E × E) j.2).1

/-- The tip of a branch. -/
def b (j : Index) : E := mark j (denseSeq (E × E) j.2).2

/-- Two segments forming a branch. -/
def branch (j : Index) : Set E := segment ℝ 0 (a j) ∪ segment ℝ (a j) (b j)

/-- The union of the branches. -/
def fan : Set E := ⋃ j, branch j

/-- The dense segment fan with its subspace topology. -/
abbrev Space := ↥fan

private theorem zero_branch (j : Index) : 0 ∈ branch j :=
  Or.inl (left_mem_segment _ _ _)

private theorem a_branch (j : Index) : a j ∈ branch j :=
  Or.inl (right_mem_segment _ _ _)

private theorem a_ne (j : Index) : a j ≠ 0 := by
  intro h
  simpa [a, mark] using congrFun h j

private theorem branch_subset (j : Index) : branch j ⊆ fan := subset_iUnion branch j

instance : Nontrivial Space :=
  ⟨⟨⟨a 0, branch_subset 0 (a_branch 0)⟩, ⟨0, branch_subset 0 (zero_branch 0)⟩,
    fun h ↦ a_ne 0 (congrArg Subtype.val h)⟩⟩

private theorem segment_compact (x y : E) : IsCompact (segment ℝ x y) := by
  rw [segment_eq_image]
  exact isCompact_Icc.image (by fun_prop)

private theorem compact_branch (j : Index) : IsCompact (branch j) :=
  (segment_compact _ _).union (segment_compact _ _)

instance : SigmaCompactSpace Space :=
  isSigmaCompact_iff_sigmaCompactSpace.mp (isSigmaCompact_iUnion_of_isCompact _ compact_branch)

private theorem branch_path (j : Index) : IsPathConnected (branch j) :=
  ((convex_segment _ _).isPathConnected ⟨_, left_mem_segment _ _ _⟩).union
    ((convex_segment _ _).isPathConnected ⟨_, left_mem_segment _ _ _⟩)
    ⟨a j, right_mem_segment _ _ _, left_mem_segment _ _ _⟩

instance : PathPreconnectedSpace Space := by
  apply pathPreconnectedSpace_iff_pathConnectedSpace.mpr
  apply isPathConnected_iff_pathConnectedSpace.mp
  refine ⟨0, branch_subset 0 (zero_branch 0), ?_⟩
  intro x hx
  obtain ⟨j, hj⟩ := mem_iUnion.mp hx
  exact ((branch_path j).joinedIn _ (zero_branch j) _ hj).mono (branch_subset j)

private theorem limit_mark (k : ℕ) (x : E) : Tendsto (fun n ↦ mark (n, k) x) atTop (𝓝 x) := by
  apply tendsto_pi_nhds.mpr
  intro i
  apply tendsto_const_nhds.congr'
  filter_upwards [eventually_gt_atTop i.1] with n hn
  simp [mark, hn]

private theorem bridge {s t : Set E} (hs : IsOpen s) (ht : IsOpen t)
    (hs' : s.Nonempty) (ht' : t.Nonempty) (N : ℕ) :
    ∃ j : Index, N < j.1 ∧ a j ∈ s ∧ b j ∈ t := by
  obtain ⟨_, ⟨k, rfl⟩, hk⟩ := Dense.exists_mem_open (denseRange_denseSeq (E × E))
    (hs.prod ht) (hs'.prod ht')
  have h₁ := (limit_mark k _).eventually (hs.mem_nhds hk.1)
  have h₂ := (limit_mark k _).eventually (ht.mem_nhds hk.2)
  obtain ⟨n, hn, ha, hb⟩ := ((eventually_gt_atTop N).and (h₁.and h₂)).exists
  exact ⟨(n, k), hn, ha, hb⟩

private theorem trace_connected {U : Set E} (ho : IsOpen U) (hc : Convex ℝ U) :
    IsPreconnected (U ∩ fan) := by
  intro s t hs ht hcov h₁ h₂
  obtain ⟨x, ⟨hxu, _⟩, hxs⟩ := h₁
  obtain ⟨y, ⟨hyu, _⟩, hyt⟩ := h₂
  obtain ⟨j, _, ⟨ha, has⟩, hb, hbt⟩ :=
    bridge (ho.inter hs) (ho.inter ht) ⟨x, hxu, hxs⟩ ⟨y, hyu, hyt⟩ 0
  have hsub : segment ℝ (a j) (b j) ⊆ U ∩ fan :=
    fun _ hz ↦ ⟨hc.segment_subset ha hb hz, branch_subset j (Or.inr hz)⟩
  obtain ⟨z, hz, hst⟩ := (convex_segment _ _).isPreconnected s t hs ht
    (hsub.trans hcov) ⟨a j, left_mem_segment _ _ _, has⟩ ⟨b j, right_mem_segment _ _ _, hbt⟩
  exact ⟨z, hsub hz, hst⟩

instance : LocallyConnectedSpace Space := by
  apply locallyConnectedSpace_iff_connected_subsets.mpr
  intro x U hU
  obtain ⟨V, hV, ho, hx⟩ := mem_nhds_iff.mp hU
  obtain ⟨W, hW, rfl⟩ := isOpen_induced_iff.mp ho
  obtain ⟨B, ⟨hb, hc⟩, hsub⟩ :=
    (LocallyConvexSpace.convex_basis (𝕜 := ℝ) x.val).mem_iff.mp (hW.mem_nhds hx)
  refine ⟨Subtype.val ⁻¹' interior B, (isOpen_interior.preimage continuous_subtypeVal).mem_nhds
    (show x.val ∈ interior B from mem_interior_iff_mem_nhds.mpr hb), ?_,
    fun _ h ↦ hV (hsub (interior_subset h))⟩
  rw [← IsInducing.subtypeVal.isPreconnected_image, image_preimage_eq_inter_range,
    Subtype.range_val]
  exact trace_connected isOpen_interior hc.interior

private theorem marker_zero {x : E} {j k : Index} (hx : x ∈ branch j)
    (hne : j ≠ k) (hle : j.1 ≤ k.1) : x k = 0 := by
  rcases hx with (⟨u, v, _, _, _, rfl⟩ | ⟨u, v, _, _, _, rfl⟩) <;>
    simp [a, b, mark, not_lt.mpr hle, Ne.symm hne]

private theorem zero_of_marker_zero {x : E} {k : Index} (hx : x ∈ branch k) (h : x k = 0) :
    x = 0 := by
  rcases hx with (⟨u, v, _, _, _, rfl⟩ | ⟨u, v, _, _, huv, rfl⟩)
  · have hv : v = 0 := by simpa [a, mark] using h
    simp [hv]
  · have h' : u + v = 0 := by simpa [a, b, mark] using h
    exact (one_ne_zero (huv.symm.trans h')).elim

private theorem zero_of_branches {x : E} {j k : Index}
    (hj : x ∈ branch j) (hk : x ∈ branch k) (hne : j ≠ k) : x = 0 := by
  rcases le_total j.1 k.1 with h | h
  · exact zero_of_marker_zero hk (marker_zero hj hne h)
  · exact zero_of_marker_zero hj (marker_zero hk (Ne.symm hne) h)

private theorem branch_nowhere_dense (j : Index) :
    IsNowhereDense ((Subtype.val : Space → E) ⁻¹' branch j) := by
  rw [((compact_branch j).isClosed.preimage continuous_subtypeVal).isNowhereDense_iff,
    interior_eq_empty_iff_dense_compl, dense_iff_inter_open]
  intro V ho hV
  obtain ⟨U, hU, rfl⟩ := isOpen_induced_iff.mp ho
  obtain ⟨x, hx⟩ := hV
  obtain ⟨k, hlt, ha, _⟩ := bridge hU hU ⟨x.val, hx⟩ ⟨x.val, hx⟩ j.1
  have hne : j ≠ k := fun he ↦ hlt.ne (congrArg Prod.fst he)
  exact ⟨⟨a k, branch_subset k (a_branch k)⟩, ha,
    fun h ↦ a_ne k (zero_of_branches h (a_branch k) hne)⟩

/-- The countably many branches are all nowhere dense. -/
theorem meagre : IsMeagre (univ : Set Space) := by
  apply (isMeagre_iUnion fun j ↦ (branch_nowhere_dense j).isMeagre).mono
  intro x _
  obtain ⟨j, hj⟩ := mem_iUnion.mp x.property
  exact mem_iUnion.mpr ⟨j, hj⟩

private theorem one_branch {U : Set Space} (hu : IsPathConnected U)
    (h0 : ∀ x ∈ U, x.val ≠ 0) {j : Index} {x : Space}
    (hx : x ∈ U) (hxj : x.val ∈ branch j) :
    U ⊆ Subtype.val ⁻¹' branch j := by
  intro y hy
  obtain ⟨γ, hγ⟩ := hu.joinedIn _ hx _ hy
  let F (i : Index) := (fun t ↦ (γ t).val) ⁻¹' branch i
  have hc (i) : IsClosed (F i) := (compact_branch i).isClosed.preimage
    (continuous_subtypeVal.comp γ.continuous)
  have hd : Pairwise (Disjoint on F) := by
    intro i k hik
    exact disjoint_left.mpr fun t ht ht' ↦ h0 _ (hγ t) (zero_of_branches ht ht' hik)
  have hcov : ⋃ i, F i = univ := by
    apply eq_univ_of_forall
    intro t
    obtain ⟨k, hk⟩ := mem_iUnion.mp (γ t).property
    exact mem_iUnion.mpr ⟨k, hk⟩
  have hsingle := PreconnectedSpace.subsingleton_setOf_nonempty_of_iUnion_eq_univ hc hd hcov
  obtain ⟨k, hk⟩ := mem_iUnion.mp y.property
  have he : j = k := hsingle ⟨0, show (γ 0).val ∈ branch j by rwa [γ.source]⟩
    ⟨1, show (γ 1).val ∈ branch k by rwa [γ.target]⟩
  exact he.symm ▸ hk

/-- Path-connected sets away from the common endpoint have empty interior. -/
theorem not_locallyPathConnectedSpace : ¬LocallyPathConnectedSpace Space := by
  intro h
  let x : Space := ⟨a 0, branch_subset 0 (a_branch 0)⟩
  have hU : Subtype.val ⁻¹' ({0} : Set E)ᶜ ∈ 𝓝 x :=
    (isOpen_compl_singleton.preimage continuous_subtypeVal).mem_nhds (a_ne 0)
  obtain ⟨V, ⟨hv, hp⟩, hsub⟩ := (path_connected_basis x).mem_iff.mp hU
  have hV := one_branch hp (fun _ hy ↦ hsub hy) (mem_of_mem_nhds hv) (a_branch 0)
  have hx := mem_interior_iff_mem_nhds.mpr (mem_of_superset hv hV)
  rw [((compact_branch 0).isClosed.preimage continuous_subtypeVal).isNowhereDense_iff.mp
    (branch_nowhere_dense 0)] at hx
  exact hx

private theorem segment_level (x y : E) (i : Index) (d : ℝ) (hd : d ≠ x i) :
    (segment ℝ x y ∩ {z | z i = d}).Countable := by
  rw [segment_eq_image]
  apply Set.Subsingleton.countable
  rintro _ ⟨⟨t, _, rfl⟩, ht⟩ _ ⟨⟨s, _, rfl⟩, hs⟩
  change (1 - t) * x i + t * y i = d at ht
  change (1 - s) * x i + s * y i = d at hs
  have hne : y i - x i ≠ 0 := by
    intro h
    apply hd
    rw [sub_eq_zero.mp h] at ht
    linarith
  have he : (s - t) * (y i - x i) = 0 := by linarith
  rw [sub_eq_zero.mp ((mul_eq_zero.mp he).resolve_right hne)]

private theorem coordinate_cuts (i : Index) :
    ∃ S : Set ℝ, Dense S ∧ {x : Space | x.val i ∈ S}.Countable := by
  have hcount := (countable_range (fun j ↦ a j i)).insert 0
  obtain ⟨D, hD, hc, hd⟩ := (hcount.dense_compl ℝ).exists_countable_dense_subset
  refine ⟨D, hd, ?_⟩
  let A := ⋃ j, ⋃ d ∈ D, branch j ∩ {z | z i = d}
  have hA : A.Countable := by
    refine countable_iUnion fun j ↦ hc.biUnion fun d h ↦ ?_
    rw [branch, union_inter_distrib_right]
    exact (segment_level _ _ _ _ (fun he ↦ hD h (Or.inl he))).union
      (segment_level _ _ _ _ (fun he ↦ hD h (Or.inr ⟨j, he.symm⟩)))
  apply (hA.preimage Subtype.val_injective).mono
  intro x hx
  obtain ⟨j, hj⟩ := mem_iUnion.mp x.property
  exact mem_iUnion.mpr ⟨j, mem_iUnion₂.mpr ⟨x.val i, hx, hj, rfl⟩⟩

instance : HasCountableDispersionSet Space := by
  choose D hd hc using coordinate_cuts
  refine ⟨⋃ i, {x : Space | x.val i ∈ D i}, countable_iUnion hc, ?_⟩
  intro S hS hs x hx y hy
  apply Subtype.ext
  funext i
  have hle {u v : Space} (hu : u ∈ S) (hv : v ∈ S) : u.val i ≤ v.val i := by
    by_contra! hlt
    obtain ⟨d, hm, h₁, h₂⟩ := (hd i).exists_between hlt
    have hcont : Continuous (fun t : Space ↦ t.val i) :=
      (continuous_apply i).comp continuous_subtypeVal
    obtain ⟨z, hz, rfl⟩ := hs.intermediate_value hv hu hcont.continuousOn
      (show d ∈ Icc (v.val i) (u.val i) from ⟨h₁.le, h₂.le⟩)
    exact hS hz (mem_iUnion.mpr ⟨i, hm⟩)
  exact le_antisymm (hle hx hy) (hle hy hx)

end TopologyByExample.DenseSegmentFan
