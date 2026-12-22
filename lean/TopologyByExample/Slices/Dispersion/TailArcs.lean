/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Slices.Dispersion.TailPaths
import TopologyByExample.Theorems.PathToArc
import Mathlib.Topology.Order.Separable

/-!
# Embedded arcs in the finite-support cube with a point at infinity

A clock reads off time away from the vertex. An open interval containing time one
can be extended to a full tail neighbourhood. At ordinary points we work in
order-convex coordinate boxes.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Filter Function
open scoped unitInterval

namespace TopologyByExample.PilotTail

open Space

/-- The escape path with time recorded in coordinate k. -/
def toVertex (x : Y) (k : ℕ) : Path (pt x) vertex where
  toFun t := escape k t (pt x)
  continuous_toFun :=
    (continuous_escape k).comp (continuous_id.prodMk (continuous_const (y := pt x)))
  source' := escape_zero _ _
  target' := escape_one _ _

private def readTime (k : ℕ) : Space → I
  | vertex => 1
  | pt x => x.val k

private theorem readTime_path {x : Y} {k : ℕ} (hk : x.val k = 0) :
    LeftInverse (readTime k) (toVertex x k) := by
  intro t
  change readTime k (escape k t (pt x)) = t
  by_cases ht : t = 1
  · subst t
    rw [escape_one]
    rfl
  rw [escape, dite_eq_right ht]
  change max (x.val k) (rise k k t) = t
  rw [hk, rise_clock]
  exact max_eq_right t.property.1

private theorem extend_time (x : Y) (k : ℕ) (U : Set I) (hu : IsOpen U) :
    ∃ V : Set Space, IsOpen V ∧ readTime k ⁻¹' U ⊆ V ∧
      ∀ t : I, toVertex x k t ∈ V → t ∉ U → toVertex x k t ∈ readTime k ⁻¹' U := by
  have ho : IsOpen (pt ⁻¹' (readTime k ⁻¹' U)) :=
    hu.preimage ((continuous_apply k).comp continuous_subtypeVal)
  by_cases h : 1 ∈ U
  · obtain ⟨n, hn⟩ := rise_bound k hu.isClosed_compl.isCompact (notMem_compl_iff.mpr h)
    obtain ⟨m, hm⟩ := exists_E x
    let N := max n m
    refine ⟨readTime k ⁻¹' U ∪ (pt '' E N)ᶜ, ?_, subset_union_left, ?_⟩
    · apply (isOpen_iff _).mpr
      refine ⟨?_, fun _ ↦ ⟨N, fun y hy ↦ Or.inr ?_⟩⟩
      · rw [preimage_union]
        exact ho.union ((isOpen_tail N).preimage isOpenEmbedding_pt.continuous)
      · rintro ⟨z, hz, he⟩
        exact hy (pt_injective he ▸ hz)
    · rintro t (ht | ht) htu
      · exact ht
      exfalso
      have ht1 : t ≠ 1 := ne_of_mem_of_not_mem h htu |>.symm
      apply ht
      change escape k t (pt x) ∈ pt '' E N
      rw [escape, dite_eq_right ht1]
      refine mem_image_of_mem _ (show enlarge k t ht1 x ∈ E N from ?_)
      intro i hi
      change max (x.val i) (rise k i t) = 0
      rw [hm i ((le_max_right n m).trans hi), hn t htu i ((le_max_left n m).trans hi), max_self]
  · exact ⟨_, (isOpen_iff _).mpr ⟨ho, fun e ↦ (h e).elim⟩, Subset.rfl, fun _ ht _ ↦ ht⟩

/-- A free clock coordinate makes the path to the extra point an embedding. -/
theorem embedding_toVertex {x : Y} {k : ℕ} (hk : x.val k = 0) :
    IsEmbedding (toVertex x k) := by
  have inv := readTime_path hk
  refine ⟨⟨TopologicalSpace.ext (funext fun U ↦ propext ?_)⟩, inv.injective⟩
  rw [isOpen_induced_iff]
  constructor
  · intro hu
    obtain ⟨V, hv, hsub, he⟩ := extend_time x k U hu
    refine ⟨V, hv, ?_⟩
    ext t
    constructor
    · intro ht
      by_contra hn
      have h := he t ht hn
      exact hn (inv t ▸ (show readTime k (toVertex x k t) ∈ U from h))
    · intro ht
      exact hsub (show readTime k (toVertex x k t) ∈ U from (inv t).symm ▸ ht)
  · rintro ⟨W, hw, rfl⟩
    exact hw.preimage (toVertex x k).continuous


private def step (x y t : I) : I :=
  max (min x y) (max (min x (unitInterval.symm t)) (min y t))

private theorem step_mem (x y t : I) : step x y t ∈ uIcc x y := by
  change min x y ≤ step x y t ∧ step x y t ≤ max x y
  exact ⟨le_max_left _ _, max_le ((min_le_left _ _).trans (le_max_left _ _))
    (max_le ((min_le_left _ _).trans (le_max_left _ _))
      ((min_le_left _ _).trans (le_max_right _ _)))⟩

private theorem step_left (x y : I) : step x y 0 = x := by
  have hx : x ≤ 1 := x.property.2
  have hy : 0 ≤ y := y.property.1
  rw [step, unitInterval.symm_zero, min_eq_left hx, min_eq_right hy,
    max_eq_left (show (0 : I) ≤ x from x.property.1), max_eq_right (min_le_left _ _)]

private theorem step_right (x y : I) : step x y 1 = y := by
  have hx : 0 ≤ x := x.property.1
  have hy : y ≤ 1 := y.property.2
  rw [step, unitInterval.symm_one, min_eq_right hx, min_eq_left hy,
    max_eq_right (show (0 : I) ≤ y from y.property.1), max_eq_right (min_le_right _ _)]

private def between (x y : Y) : Path x y where
  toFun t := ⟨fun i ↦ step (x.val i) (y.val i) t,
    (x.property.union y.property).subset (by
      intro i hi
      by_contra hn
      have hx : x.val i = 0 := Classical.byContradiction fun h ↦ hn (Or.inl h)
      have hy : y.val i = 0 := Classical.byContradiction fun h ↦ hn (Or.inr h)
      have h := step_mem (x.val i) (y.val i) t
      rw [hx, hy, uIcc_self] at h
      exact hi (by change step (x.val i) (y.val i) t = 0; rw [hx, hy]; exact h))⟩
  continuous_toFun := by
    apply Continuous.subtype_mk
    apply continuous_pi
    intro i
    unfold step
    exact continuous_const.max ((continuous_const.min unitInterval.continuous_symm).max
      (continuous_const.min continuous_id))
  source' := Subtype.ext (funext fun _ ↦ step_left _ _)
  target' := Subtype.ext (funext fun _ ↦ step_right _ _)

private theorem between_out {n : ℕ} {x y : Y} (hx : x ∉ E n) (hy : y ∉ E n) (t : I) :
    between x y t ∉ E n := by
  by_cases ht : t = 1
  · rwa [ht, (between x y).target]
  intro he
  apply hx
  intro i hi
  by_contra h
  have hpos : 0 < min (x.val i) (unitInterval.symm t) :=
    lt_min (unitInterval.pos_iff_ne_zero.mpr h)
      (unitInterval.pos_iff_ne_zero.mpr (mt unitInterval.symm_eq_zero.mp ht))
  have hlt : (0 : I) < (between x y t).val i :=
    hpos.trans_le ((le_max_left _ _).trans (le_max_right _ _))
  exact hlt.ne' (he i hi)

private def ArcIn (U : Set Space) (x y : Space) : Prop :=
  ∃ p : Path x y, IsEmbedding p ∧ ∀ t, p t ∈ U

private theorem between_arc {U : Set Space} {x y : Y} (hne : pt x ≠ pt y)
    (h : ∀ t, pt (between x y t) ∈ U) : ArcIn U (pt x) (pt y) := by
  obtain ⟨q, hq, hm⟩ := PathLoopErasure.path_contains_injective (between x y)
    (fun e ↦ hne (congrArg pt e))
  refine ⟨q.map isOpenEmbedding_pt.continuous,
    isOpenEmbedding_pt.isEmbedding.comp (q.continuous.isClosedEmbedding hq).isEmbedding, ?_⟩
  intro t
  obtain ⟨s, hs⟩ := hm (mem_range_self t)
  change pt (q t) ∈ U
  rw [← hs]
  exact h s

private theorem arcs_of {U : Set Space}
    (h : ∀ x ∈ U, ∀ y ∈ U, x ≠ y → ArcIn U x y) : ArcConnectedSpace U := by
  refine ⟨fun x y hne ↦ ?_⟩
  obtain ⟨p, hp, hm⟩ := h x.val x.property y.val y.property (Subtype.val_injective.ne hne)
  let q : Path x y := {
    toFun := fun t ↦ ⟨p t, hm t⟩
    continuous_toFun := p.continuous.subtype_mk hm
    source' := Subtype.ext p.source
    target' := Subtype.ext p.target }
  exact ⟨q, IsEmbedding.subtypeVal.of_comp_iff.mp hp⟩

private theorem arcs_with_vertex {U : Set Space}
    (h1 : ∀ x : Y, pt x ∈ U → ∀ k t, escape k t (pt x) ∈ U)
    (h2 : ∀ x : Y, pt x ∈ U → ∀ y : Y, pt y ∈ U → ∀ t, pt (between x y t) ∈ U) :
    ArcConnectedSpace U := by
  refine arcs_of ?_
  have toV (x : Y) (hx : pt x ∈ U) : ArcIn U (pt x) vertex := by
    obtain ⟨k, hk⟩ := exists_E x
    exact ⟨_, embedding_toVertex (x := x) (k := k) (hk k le_rfl), h1 x hx k⟩
  intro x hx y hy hn
  cases x <;> cases y
  · exact (hn rfl).elim
  · obtain ⟨p, hp, hm⟩ := toV _ hy
    exact ⟨p.symm, hp.comp unitInterval.symmHomeomorph.isEmbedding,
      fun t ↦ hm (unitInterval.symm t)⟩
  · exact toV _ hx
  · exact between_arc hn (h2 _ hx _ hy)

/-- The enlarged cube is arc connected. -/
theorem arcConnectedSpace : ArcConnectedSpace Space := by
  apply (Homeomorph.arcConnectedSpace_iff (Homeomorph.Set.univ _)).mp
  exact arcs_with_vertex (by simp) (by simp)

/-- All the canonical neighbourhoods at infinity are arc connected. -/
theorem tail_arcConnectedSpace (n : ℕ) : ArcConnectedSpace ↥(pt '' E n)ᶜ := by
  refine arcs_with_vertex (fun _ hx k t ↦ escape_tail k n t hx) ?_
  intro x hx y hy t
  rintro ⟨z, hz, he⟩
  have h1 : x ∉ E n := fun h ↦ hx (mem_image_of_mem _ h)
  have h2 : y ∉ E n := fun h ↦ hy (mem_image_of_mem _ h)
  exact between_out h1 h2 t (pt_injective he ▸ hz)

/-- The enlarged cube has an open basis of arc-connected neighbourhoods. -/
theorem locallyArcConnectedSpace : LocallyArcConnectedSpace Space := by
  refine ⟨fun z U hu hz ↦ ?_⟩
  cases z with
  | vertex =>
    obtain ⟨n, hn⟩ := ((isOpen_iff U).mp hu).2 hz
    refine ⟨_, isOpen_tail n, by simp, ?_, tail_arcConnectedSpace n⟩
    rintro (_ | x) hx
    · exact hz
    · exact hn x (fun h ↦ hx (mem_image_of_mem _ h))
  | pt x =>
    obtain ⟨W, hw, he⟩ := IsEmbedding.subtypeVal.isInducing.isOpen_iff.mp
      (hu.preimage isOpenEmbedding_pt.continuous)
    have hxm : x.val ∈ W := show x ∈ Subtype.val ⁻¹' W from he.symm ▸ hz
    have hb := isTopologicalBasis_pi
      (fun _ : ℕ ↦ isTopologicalBasis_isOpen_ordConnected (α := I))
    obtain ⟨V, hv, hx, hs⟩ := hb.exists_subset_of_mem_open hxm hw
    refine ⟨_, isOpenEmbedding_pt.isOpenMap _ ((hb.isOpen hv).preimage continuous_subtypeVal),
      mem_image_of_mem pt hx, ?_, arcs_of ?_⟩
    · rintro _ ⟨y, hy, rfl⟩
      exact show y ∈ pt ⁻¹' U from he ▸ (show y ∈ Subtype.val ⁻¹' W from hs hy)
    · rintro _ ⟨a, ha, rfl⟩ _ ⟨b, hb', rfl⟩ hne
      refine between_arc hne fun t ↦ mem_image_of_mem pt ?_
      obtain ⟨S, F, hf, rfl⟩ := hv
      intro i hi
      exact (hf i hi).2.uIcc_subset (ha i hi) (hb' i hi) (step_mem _ _ _)

end TopologyByExample.PilotTail
