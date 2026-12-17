/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CompleteErdosInfinityHomeomorphisms
public import TopologyByExample.Spaces.DispersionDouble
public import TopologyByExample.Spaces.UniformBridgeTree
public import TopologyByExample.Theorems.CollectionwiseNormal

/-!
# `TopologyByExample.Spaces.TinyBundle018`

Antichain bundle of 2 small modules to reduce per-file Lean startup overhead.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TopologyByExample.Spaces.DispersionDoubleHomeomorphisms
section _Consolidated_001

/-!
# Compact-open composition on the two-point Erdős dispersion double

A norm-preserving homeomorphism of complete dyadic Erdős space, extended over the point at
infinity, preserves the distances to infinity and to the image of the zero vector. So it
preserves the displacement used to build the double, and it acts on both copies at once. The
composition argument for the complete Erdős dispersion space therefore applies to the double:
composition in `Homeo(X)` is not continuous for the compact-open topology.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology Metric

namespace TopologyByExample.DispersionDouble

open CompleteErdosSpace CompleteErdosInfinity

/-- The distance from an original point to the image of the zero vector depends only on the
norm. -/
theorem dist_ofErdos_join (x : CompleteErdosSpace) :
    dist (ofErdos x) join = max (NormInfinity.height x.val ^ 2 * ‖x.val‖)
      |NormInfinity.height x.val - 1| := by
  change dist (NormInfinity.embed x.val) (NormInfinity.embed (0 : CompleteErdosSpace).val) = _
  rw [Prod.dist_eq]
  have h0 : NormInfinity.height ((0 : CompleteErdosSpace).val) = 1 := by
    simp [NormInfinity.height]
    rfl
  change max (dist (NormInfinity.height x.val ^ 2 • x.val)
    (NormInfinity.height (0 : CompleteErdosSpace).val ^ 2 • (0 : CompleteErdosSpace).val))
    (dist (NormInfinity.height x.val) (NormInfinity.height (0 : CompleteErdosSpace).val)) = _
  rw [h0, show (0 : CompleteErdosSpace).val = 0 from rfl, smul_zero, dist_zero_right, norm_smul,
    Real.norm_of_nonneg (sq_nonneg _), Real.dist_eq]

/-- An extended norm-preserving homeomorphism preserves the displacement. -/
theorem displacement_extend (T : CompleteErdosSpace ≃ₜ CompleteErdosSpace)
    (hT : ∀ x, ‖(T x).val‖ = ‖x.val‖) (z : Seed) :
    displacement (extend T hT z) = displacement z := by
  unfold displacement
  rw [dist_extend_point]
  congr 1
  obtain rfl | ⟨c, rfl⟩ := eq_point_or_mem_range z
  · rw [extend_point]
  · rw [extend_ofErdos, dist_ofErdos_join, dist_ofErdos_join, hT]
    simp [NormInfinity.height, hT]

/-- A self-map of the seed preserving the displacement acts on the double. -/
def liftFun (F : Seed → Seed) (hF : ∀ z, displacement (F z) = displacement z) (z : Space) :
    Space :=
  ⟨(F z.val.1, z.val.2), by
    rcases z.property with h | h
    · exact Or.inl (by rw [hF]; exact h)
    · exact Or.inr (by rw [hF]; exact h)⟩

/-- A displacement-preserving homeomorphism of the seed acts on the double. -/
def lift (F : Seed ≃ₜ Seed) (hF : ∀ z, displacement (F z) = displacement z) :
    Space ≃ₜ Space where
  toFun := liftFun F hF
  invFun := liftFun F.symm fun z ↦ by rw [← hF (F.symm z), F.apply_symm_apply]
  left_inv z := Subtype.ext (Prod.ext (F.symm_apply_apply _) rfl)
  right_inv z := Subtype.ext (Prod.ext (F.apply_symm_apply _) rfl)
  continuous_toFun := (((F.continuous.comp continuous_fst).prodMk continuous_snd).comp
    continuous_subtypeVal).subtype_mk _
  continuous_invFun := (((F.symm.continuous.comp continuous_fst).prodMk continuous_snd).comp
    continuous_subtypeVal).subtype_mk _

/-- A lifted homeomorphism moves a point exactly as far as its projection is moved. -/
theorem dist_lift (F : Seed ≃ₜ Seed) (hF : ∀ z, displacement (F z) = displacement z)
    (z : Space) : dist (lift F hF z) z = dist (F (projection z)) (projection z) := by
  change dist (F z.val.1, z.val.2) z.val = _
  rw [Prod.dist_eq, dist_self, max_eq_left dist_nonneg]
  rfl

/-- The two-point Erdős dispersion double does not have a compact-open topological
homeomorphism group: composition is discontinuous. -/
theorem not_compactOpenHomeoGroup : ¬ CompactOpenHomeoGroup Space := by
  set x₀ := ofErdos geometricPoint
  have hh₀pos : 0 < dist x₀ CompleteErdosInfinity.point := dist_pos.mpr (ofErdos_ne_point _)
  refine HomeoGroups.not_compactOpenHomeoGroup_of_uniform_composition Topology.IsInducing.id
    (upper x₀) (W := ball (upper x₀) (dist x₀ CompleteErdosInfinity.point ^ 2 / 2)) isOpen_ball
    (mem_ball_self (by positivity)) ?_
  intro K hK V hV
  obtain ⟨ε, hε, hεV⟩ := mem_uniformity_dist.mp hV
  obtain ⟨T, S, hT, hS, h₁, h₂, h₃⟩ :=
    exists_swaps (projection '' K) (hK.image continuous_projection) hε
  refine ⟨lift (extend T hT) (displacement_extend T hT), lift (extend S hS)
    (displacement_extend S hS), fun k hk ↦ hεV ?_, fun k hk ↦ hεV ?_, fun h ↦ ?_⟩
  · rw [id, id, dist_lift]
    exact h₁ _ ⟨k, hk, rfl⟩
  · rw [id, id, dist_lift]
    exact h₂ _ ⟨k, hk, rfl⟩
  · rw [mem_ball] at h
    have hd : dist (lift (extend S hS) (displacement_extend S hS)
        (lift (extend T hT) (displacement_extend T hT) (upper x₀))) (upper x₀) ≥
        dist (extend S hS (extend T hT x₀)) x₀ := by
      change dist (extend S hS (extend T hT x₀), (upper x₀).val.2) (x₀, (upper x₀).val.2) ≥ _
      rw [Prod.dist_eq]
      exact le_max_left _ _
    linarith

end TopologyByExample.DispersionDouble
end

end _Consolidated_001

-- Source: TopologyByExample.Spaces.UniformBridgeTreeSeparation
section _Consolidated_002

/-!
# Collectionwise normality of the uniform bridge tree

Give each vertex at most one label, respecting an arbitrary discrete closed
family. At a shared mark prescribe the label of the apex. At almost every foot
prescribe the label of its parent. The resulting open expansions on each row
determine compatible labels for the next generation.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Topology Filter
open TopologyByExample.BiconnectedBridge TopologyByExample.UniformUltrafilterOmegaOne

namespace TopologyByExample.UniformBridgeTree

variable {ι : Type} {F : ι → Set UniformBridgeTree}

/-- A vertex has at most one label and keeps the label of any set containing it. -/
private abbrev Colour (F : ι → Set UniformBridgeTree) (x : UniformBridgeTree) :=
  {c : Set ι // c.Subsingleton ∧ ∀ j, x ∈ F j → j ∈ c}

/-- The minimal label at a vertex. -/
private def initial (hd : IsDiscreteFamily F) (x : UniformBridgeTree) : Colour F x :=
  ⟨{j | x ∈ F j}, fun _ hi _ hj ↦ by
    by_contra hn
    exact disjoint_left.mp (hd.pairwiseDisjoint hn) hi hj, fun _ h ↦ h⟩

/-- A row can be labelled with open colour classes, respecting the prescribed marks. -/
private theorem colour_row (hc : ∀ j, IsClosed (F j)) (hd : IsDiscreteFamily F)
    (w : UniformBridgeTree) (i : I) (c : Colour F w) :
    ∃ f : ∀ z : Z, Colour F (row w i z),
      (∀ j, IsOpen {z | j ∈ (f z).val}) ∧
      (f q).val = (initial hd (apex i)).val ∧
      ((∀ j, row w i p ∈ F j → j ∈ c.val) → c.val ⊆ (f p).val) := by
  classical
  let R := row w i
  let E (j : ι) := R ⁻¹' F j
  let S := ∀ j, R p ∈ F j → j ∈ c.val
  let H (j : ι) := E j ∪ {z | z = p ∧ S ∧ j ∈ c.val}
  have hpair : Pairwise (fun j k ↦ Disjoint (H j) (H k)) := by
    intro j k hjk
    apply disjoint_left.mpr
    rintro z (hj | ⟨rfl, hs, hj⟩) (hk | ⟨hz, hs', hk⟩)
    · exact disjoint_left.mp (hd.pairwiseDisjoint hjk) hj hk
    · subst z
      exact hjk (c.property.1 (hs' j hj) hk)
    · exact hjk (c.property.1 hj (hs k hk))
    · exact hjk (c.property.1 hj hk)
  have hclosed (J : Set ι) : IsClosed (⋃ j ∈ J, H j) := by
    have he : (⋃ j ∈ J, H j) =
        (R ⁻¹' ⋃ j ∈ J, F j) ∪ {z | z = p ∧ S ∧ ∃ j ∈ J, j ∈ c.val} := by
      ext z
      simp only [mem_iUnion, mem_union, mem_preimage, mem_ofPred, H, E]
      grind
    rw [he]
    refine ((hd.isClosed_biUnion hc J).preimage (continuous_row w i)).union ?_
    apply Set.Finite.isClosed
    exact (Set.finite_singleton p).subset (fun _ h ↦ h.1)
  have hH := isDiscreteFamily_of_pairwiseDisjoint_of_isClosed_biUnion hpair hclosed
  have : CollectionwiseNormalSpace Z := collectionwiseNormalSpace_of_paracompactSpace
  obtain ⟨U, hUo, hHU, hUd⟩ := CollectionwiseNormalSpace.disjoint_open_expansion H
    (fun j ↦ by simpa using hclosed {j}) hH
  let V (j : ι) := if apex i ∈ F j then U j else U j \ {q}
  have hVU (j) : V j ⊆ U j := by unfold V; split; exacts [subset_rfl, sdiff_subset]
  have hsub (j) : H j ⊆ V j := by
    intro z hz
    unfold V
    split
    · exact hHU _ hz
    rename_i hn
    refine ⟨hHU _ hz, ?_⟩
    rintro rfl
    rcases hz with h | h
    · change row w i q ∈ F j at h
      exact hn (by rwa [row_q] at h)
    · exact p_ne_q h.1.symm
  let f (z : Z) : Colour F (R z) :=
    ⟨{j | z ∈ V j}, fun j hj k hk ↦ by
      by_contra h
      exact disjoint_left.mp (hUd h) (hVU j hj) (hVU k hk), fun j hj ↦ hsub j (Or.inl hj)⟩
  refine ⟨f, fun j ↦ ?_, ?_, fun hs j hj ↦ hsub j (Or.inr ⟨rfl, hs, hj⟩)⟩
  · change IsOpen (V j)
    unfold V
    split
    · exact hUo j
    · exact (hUo j).sdiff isClosed_singleton
  · ext j
    change q ∈ V j ↔ apex i ∈ F j
    constructor
    · intro h
      by_contra hn
      simp [V, hn] at h
    · intro h
      exact hsub j (Or.inl (show row w i q ∈ F j by rwa [row_q]))

instance : CollectionwiseNormalSpace UniformBridgeTree where
  expand S hc hd := by
    classical
    let H := fun j : S ↦ j.val
    have hc' (j : S) : IsClosed (H j) := hc _ j.property
    choose g hg hq hp using colour_row hc' hd
    let f (x : UniformBridgeTree) : Colour H x :=
      x.rec (motive := fun w ↦ Colour H w) (fun i ↦ initial hd (apex i))
        (fun w i z c ↦ ⟨(g w i c z.val).val, (g w i c z.val).property.1,
          fun j h ↦ (g w i c z.val).property.2 j (by rwa [row_ne _ _ z.property])⟩)
    have hstep (w : UniformBridgeTree) (i : I) (z : Z) :
        (f (row w i z)).val = (g w i (f w) z).val := by
      by_cases hz : z = q
      · subst z
        exact (congrArg (fun x ↦ (f x).val) (row_q w i)).trans (hq w i (f w)).symm
      exact congrArg (fun x ↦ (f x).val) (row_ne w i hz)
    refine ⟨fun j ↦ {x | j ∈ (f x).val}, fun j ↦ ?_, fun j x hx ↦ (f x).property.2 j hx,
      fun j k hjk ↦ disjoint_left.mpr fun x hj hk ↦ hjk ((f x).property.1 hj hk)⟩
    apply isOpen_iff.mpr
    refine ⟨fun w i ↦ ?_, fun w hw ↦ ?_⟩
    · convert hg w i (f w) j using 1
      ext z
      simp only [mem_preimage, mem_ofPred, hstep]
    · let J := (f w).valᶜ
      have hn : w ∉ ⋃ k ∈ J, H k := by
        intro h
        obtain ⟨k, hk, hkw⟩ := mem_iUnion₂.mp h
        exact hk ((f w).property.2 k hkw)
      refine mem_of_superset ((isClosed_iff.mp (hd.isClosed_biUnion hc' J)).2 w hn) fun i hi ↦ ?_
      change j ∈ (f (row w i p)).val
      rw [hstep]
      refine hp w i (f w) ?_ hw
      intro k hk
      by_contra hn'
      exact hi (mem_iUnion₂.mpr ⟨k, hn', hk⟩)

end TopologyByExample.UniformBridgeTree
end

end _Consolidated_002
