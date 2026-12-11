/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Slices.FiniteT0.Homology
public import TopologyByExample.Spaces.CWWedgeLandmarks
public import TopologyByExample.Theorems.CWCompact1D
public import TopologyByExample.Wip.FiniteT0FullAsphericalCertOpposite

/-!
# Finite posets of height at most one

A finite poset of height at most one (no chain has three elements) has as order complex a
graph: the vertices are the points and the edges are the strict relations `a < b`. The map
from the geometric realization of this graph, sending the edge `a < b` linearly onto the edgeSegment
between the vertices `a` and `b`, is a continuous bijection from a compact space onto a
Hausdorff space, hence a homeomorphism. A connected finite graph is homotopy equivalent to a
bouquet of circles, so by McCord's theorem a connected finite poset of height at most one is
aspherical with free fundamental group. The general case follows componentwise.

## Main results

* `TopologyByExample.FinitePoset.HeightAtMostOne`: no chain has three elements (decidable).
* `TopologyByExample.McCord.Realization.orderGraphHomeomorph`: the order complex of a poset of
  height at most one is homeomorphic to the realization of its comparability graph.
* `TopologyByExample.FinitePoset.asphericalSpace_of_heightAtMostOne`
* `TopologyByExample.FinitePoset.isFreeGroup_fundamentalGroup_of_heightAtMostOne`

## References

* J. A. Barmak, *Algebraic Topology of Finite Topological Spaces and Applications*, §1.4
  (McCord's theorem) and Remark 3.3.1 (the order complex of a connected finite T₀ space of
  height one is a connected graph).
* A. Hatcher, *Algebraic Topology*, Proposition 1A.2 (the fundamental group of a connected
  graph is free).

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Topology
open scoped unitInterval

namespace TopologyByExample

universe u

namespace FinitePoset

/-- A preorder has height at most one if no chain has three elements. -/
def HeightAtMostOne (α : Type*) [Preorder α] : Prop :=
  ∀ a b c : α, a < b → b < c → False

instance {α : Type*} [Preorder α] [Fintype α] [DecidableLE α] :
    Decidable (HeightAtMostOne α) :=
  let : DecidableLT α := fun _ _ ↦ decidable_of_iff _ lt_iff_le_not_ge.symm
  inferInstanceAs (Decidable (∀ a b c : α, a < b → b < c → False))

end FinitePoset

namespace McCord.Realization

open CWComplexes FinitePoset

variable {α : Type u} [PartialOrder α] [Fintype α]

open scoped Classical in
/-- The point of the segment from `a` to `b` at parameter `t`. -/
def edgeSegment (a b : α) (hab : a ≤ b) (t : I) : Realization α :=
  ⟨fun c ↦ (if c = a then 1 - (t : ℝ) else 0) + (if c = b then (t : ℝ) else 0), fun c ↦ by
    have := t.property.1
    have := t.property.2
    dsimp only
    split_ifs <;> linarith, by
    simp [Finset.sum_add_distrib], fun c d hc hd ↦ by
    have key (e : α) (he : 0 < (if e = a then 1 - (t : ℝ) else 0) +
        (if e = b then (t : ℝ) else 0)) : e = a ∨ e = b := by
      by_contra h
      push Not at h
      simp [h.1, h.2] at he
    rcases key c hc with rfl | rfl <;> rcases key d hd with rfl | rfl <;> simp [hab]⟩

open scoped Classical in
theorem edgeSegment_weight (a b : α) (hab : a ≤ b) (t : I) (c : α) :
    (edgeSegment a b hab t).weight c =
      (if c = a then 1 - (t : ℝ) else 0) + (if c = b then (t : ℝ) else 0) := rfl

theorem edgeSegment_weight_left {a b : α} (hab : a < b) (t : I) :
    (edgeSegment a b hab.le t).weight a = 1 - t := by
  classical
  simp [edgeSegment_weight, hab.ne]

theorem edgeSegment_weight_right {a b : α} (hab : a < b) (t : I) :
    (edgeSegment a b hab.le t).weight b = t := by
  classical
  simp [edgeSegment_weight, hab.ne']

theorem edgeSegment_weight_of_ne {a b c : α} (hab : a ≤ b) (t : I) (ha : c ≠ a) (hb : c ≠ b) :
    (edgeSegment a b hab t).weight c = 0 := by
  classical
  simp [edgeSegment_weight, ha, hb]

theorem ext_weight {w w' : Realization α} (h : ∀ c, w.weight c = w'.weight c) : w = w' :=
  Subtype.ext (funext h)

theorem edgeSegment_zero (a b : α) (hab : a ≤ b) : edgeSegment a b hab 0 = vertex a := by
  classical
  refine ext_weight fun c ↦ ?_
  simp [edgeSegment_weight]

theorem edgeSegment_one (a b : α) (hab : a ≤ b) : edgeSegment a b hab 1 = vertex b := by
  classical
  refine ext_weight fun c ↦ ?_
  simp [edgeSegment_weight]

theorem edgeSegment_congr {a b a' b' : α} (ha : a = a') (hb : b = b') (h : a ≤ b)
    (h' : a' ≤ b') (t : I) : edgeSegment a b h t = edgeSegment a' b' h' t := by
  subst ha
  subst hb
  rfl

theorem continuous_edgeSegment (a b : α) (hab : a ≤ b) : Continuous (edgeSegment a b hab) := by
  classical
  refine continuous_induced_rng.2 (continuous_pi fun c ↦ ?_)
  change Continuous fun t : I ↦ (edgeSegment a b hab t).weight c
  simp only [edgeSegment_weight]
  split_ifs <;> fun_prop

/-- The comparability graph of a finite poset, with one edge for each strict relation. -/
def orderGraph (α : Type u) [PartialOrder α] [Fintype α] : FinGraph where
  V := Fin (Fintype.card α)
  E := {p : Fin (Fintype.card α) × Fin (Fintype.card α) //
    (Fintype.equivFin α).symm p.1 < (Fintype.equivFin α).symm p.2}
  fintypeE := Fintype.ofFinite _
  decEqE := Classical.decEq _
  src e := e.val.1
  tgt e := e.val.2

/-- The map from the realization of the comparability graph to the order complex. -/
def orderGraphMap : (orderGraph α).Space → Realization α
  | .vtx v => vertex ((Fintype.equivFin α).symm v)
  | .edgePt e r => edgeSegment ((Fintype.equivFin α).symm e.val.1)
      ((Fintype.equivFin α).symm e.val.2) e.property.le ⟨r, r.property.1.le, r.property.2.le⟩

theorem orderGraphMap_comp_edge (e : (orderGraph α).E) :
    orderGraphMap ∘ (orderGraph α).edge e =
      edgeSegment ((Fintype.equivFin α).symm e.val.1) ((Fintype.equivFin α).symm e.val.2)
        e.property.le := by
  funext t
  rcases FinGraph.unitInterval_cases t with rfl | rfl | ⟨h0, h1⟩
  · simp only [Function.comp_apply, FinGraph.edge_zero, edgeSegment_zero]
    rfl
  · simp only [Function.comp_apply, FinGraph.edge_one, edgeSegment_one]
    rfl
  · simp only [Function.comp_apply, FinGraph.edge_of_mem_Ioo e h0 h1]
    rfl

theorem continuous_orderGraphMap : Continuous (orderGraphMap (α := α)) := by
  refine (FinGraph.continuous_iff _).mpr fun e ↦ ?_
  rw [orderGraphMap_comp_edge]
  exact continuous_edgeSegment _ _ _

theorem vertex_weight_self (a : α) : (vertex a).weight a = 1 := by
  classical
  simp

theorem vertex_weight_of_ne {a c : α} (h : c ≠ a) : (vertex a).weight c = 0 := by
  classical
  simp [h]

theorem vertex_injective : Function.Injective (vertex (α := α)) := by
  intro a b h
  by_contra hab
  have := congrArg (fun w ↦ w.weight a) h
  simp only [vertex_weight_self, vertex_weight_of_ne hab] at this
  exact one_ne_zero this

theorem vertex_ne_edgeSegment {a b c : α} (hab : a < b) (t : I) (h0 : 0 < (t : ℝ))
    (h1 : (t : ℝ) < 1) : vertex c ≠ edgeSegment a b hab.le t := by
  intro h
  have ha := congrArg (fun w ↦ w.weight a) h
  have hb := congrArg (fun w ↦ w.weight b) h
  simp only [edgeSegment_weight_left hab, edgeSegment_weight_right hab] at ha hb
  by_cases hac : a = c
  · subst hac
    rw [vertex_weight_of_ne hab.ne'] at hb
    linarith
  · rw [vertex_weight_of_ne hac] at ha
    linarith

variable (hα : HeightAtMostOne α)
include hα

omit [Fintype α] in
private theorem mem_pair_of_comparable {a b c : α} (hab : a < b) (hca : c ≤ a ∨ a ≤ c)
    (hcb : c ≤ b ∨ b ≤ c) : c = a ∨ c = b := by
  by_contra h
  push Not at h
  rcases hca with hca | hca <;> rcases hcb with hcb | hcb
  · exact hα c a b (lt_of_le_of_ne hca h.1) hab
  · exact absurd (hab.trans_le (hcb.trans hca)) (lt_irrefl a)
  · exact hα a c b (lt_of_le_of_ne hca (Ne.symm h.1)) (lt_of_le_of_ne hcb h.2)
  · exact hα a b c hab (lt_of_le_of_ne hcb (Ne.symm h.2))

omit hα in
theorem orderGraphMap_injective : Function.Injective (orderGraphMap (α := α)) := by
  let eq := Fintype.equivFin α
  rintro (u | ⟨e, r⟩) (v | ⟨f, s⟩) h
  · exact congrArg _ (eq.symm.injective (vertex_injective h))
  · exact absurd h (vertex_ne_edgeSegment f.property _ s.property.1 s.property.2)
  · exact absurd h.symm (vertex_ne_edgeSegment e.property _ r.property.1 r.property.2)
  · change edgeSegment _ _ e.property.le _ = edgeSegment _ _ f.property.le _ at h
    set a := eq.symm e.val.1
    set b := eq.symm e.val.2
    set a' := eq.symm f.val.1
    set b' := eq.symm f.val.2
    have hab : a < b := e.property
    have hab' : a' < b' := f.property
    have pos (c : α) (w : Realization α) (hw : 0 < w.weight c) (hc : c ≠ a') (hc' : c ≠ b')
        (heq : w = edgeSegment a' b' hab'.le ⟨s, s.property.1.le, s.property.2.le⟩) : False := by
      rw [heq, edgeSegment_weight_of_ne hab'.le _ hc hc'] at hw
      exact lt_irrefl _ hw
    have hpa : 0 < (edgeSegment a b hab.le ⟨r, r.property.1.le, r.property.2.le⟩).weight a := by
      rw [edgeSegment_weight_left hab]
      exact sub_pos.mpr r.property.2
    have hpb : 0 < (edgeSegment a b hab.le ⟨r, r.property.1.le, r.property.2.le⟩).weight b := by
      rw [edgeSegment_weight_right hab]
      exact r.property.1
    have ha : a = a' ∨ a = b' := by
      by_contra hc
      push Not at hc
      exact pos a _ hpa hc.1 hc.2 h
    have hb : b = a' ∨ b = b' := by
      by_contra hc
      push Not at hc
      exact pos b _ hpb hc.1 hc.2 h
    have haa : a = a' ∧ b = b' := by
      rcases ha with ha | ha <;> rcases hb with hb | hb
      · exact absurd (ha.trans hb.symm) hab.ne
      · exact ⟨ha, hb⟩
      · exact absurd (hab.trans (hb ▸ ha ▸ hab')) (lt_irrefl _)
      · exact absurd (ha.trans hb.symm) hab.ne
    have hr := congrArg (fun w ↦ w.weight b) h
    rw [edgeSegment_weight_right hab, haa.2, edgeSegment_weight_right hab'] at hr
    have hef : e = f := Subtype.ext (Prod.ext (eq.symm.injective haa.1)
      (eq.symm.injective haa.2))
    subst hef
    exact congrArg _ (Subtype.ext hr)

theorem orderGraphMap_surjective : Function.Surjective (orderGraphMap (α := α)) := by
  let eq := Fintype.equivFin α
  intro w
  by_cases hpair : ∃ a b, a < b ∧ 0 < w.weight a ∧ 0 < w.weight b
  · obtain ⟨a, b, hab, ha, hb⟩ := hpair
    have hzero (c : α) (hca : c ≠ a) (hcb : c ≠ b) : w.weight c = 0 := by
      refine le_antisymm (not_lt.mp fun hc ↦ ?_) (w.weight_nonneg c)
      rcases mem_pair_of_comparable hα hab (w.weight_comparable hc ha)
        (w.weight_comparable hc hb) with h | h
      exacts [hca h, hcb h]
    have hsum : w.weight a + w.weight b = 1 := by
      rw [← w.sum_weight, Fintype.sum_eq_add a b hab.ne fun c hc ↦ hzero c hc.1 hc.2]
    let ed : (orderGraph α).E := ⟨(eq a, eq b), by simpa [eq] using hab⟩
    refine ⟨.edgePt ed ⟨w.weight b, hb, by linarith⟩, ext_weight fun c ↦ ?_⟩
    change (edgeSegment _ _ ed.property.le _).weight c = _
    rw [edgeSegment_congr (eq.symm_apply_apply a) (eq.symm_apply_apply b) _ hab.le]
    by_cases hca : c = a
    · subst hca
      rw [edgeSegment_weight_left hab]
      change 1 - w.weight b = _
      linarith
    · by_cases hcb : c = b
      · subst hcb
        rw [edgeSegment_weight_right hab]
      · rw [edgeSegment_weight_of_ne hab.le _ hca hcb, hzero c hca hcb]
  · push Not at hpair
    obtain ⟨a, ha⟩ := w.exists_pos_weight
    have hzero (c : α) (hca : c ≠ a) : w.weight c = 0 := by
      refine le_antisymm (not_lt.mp fun hc ↦ ?_) (w.weight_nonneg c)
      rcases w.weight_comparable hc ha with h | h
      · exact (hpair c a (lt_of_le_of_ne h hca) hc).not_gt ha
      · exact (hpair a c (lt_of_le_of_ne h (Ne.symm hca)) ha).not_gt hc
    have hone : w.weight a = 1 := by
      rw [← w.sum_weight, Fintype.sum_eq_single a fun c hc ↦ hzero c hc]
    refine ⟨.vtx (eq a), ext_weight fun c ↦ ?_⟩
    change (vertex (eq.symm (eq a))).weight c = _
    rw [Equiv.symm_apply_apply]
    by_cases hca : c = a
    · subst hca
      rw [vertex_weight_self, hone]
    · rw [vertex_weight_of_ne hca, hzero c hca]

/-- The order complex of a finite poset of height at most one is homeomorphic to the realization
of its comparability graph. -/
def orderGraphHomeomorph : (orderGraph α).Space ≃ₜ Realization α :=
  have : T2Space (Realization α) :=
    inferInstanceAs (T2Space {w : α → ℝ // (∀ a, 0 ≤ w a) ∧ (∑ a, w a) = 1 ∧
      ∀ ⦃a b⦄, 0 < w a → 0 < w b → a ≤ b ∨ b ≤ a})
  Continuous.homeoOfEquivCompactToT2
    (f := Equiv.ofBijective _ ⟨orderGraphMap_injective, orderGraphMap_surjective hα⟩)
    continuous_orderGraphMap

end McCord.Realization

namespace FinitePoset

open CWComplexes

/-! ### Path components -/

section PathComponent

variable {X : Type*} [TopologicalSpace X]

/-- A space is aspherical when each of its path components is. -/
theorem asphericalSpace_of_forall_pathComponent
    (h : ∀ x : X, AsphericalSpace (pathComponent x)) : AsphericalSpace X := by
  refine ⟨fun x n hn ↦ ⟨fun a b ↦ ?_⟩⟩
  obtain ⟨p, rfl⟩ := Quotient.exists_rep a
  obtain ⟨q, rfl⟩ := Quotient.exists_rep b
  let S := pathComponent x
  let xS : S := ⟨x, mem_pathComponent_self x⟩
  have h0 : (fun _ : Fin n ↦ (0 : I)) ∈ Cube.boundary (Fin n) := ⟨⟨0, by omega⟩, Or.inl rfl⟩
  have : PathConnectedSpace I := isPathConnected_iff_pathConnectedSpace.mp
    ((convex_Icc (0 : ℝ) 1).isPathConnected (nonempty_Icc.mpr zero_le_one))
  have mem (r : GenLoop (Fin n) X x) (t : I^Fin n) : r t ∈ S := by
    have hj : Joined (r fun _ ↦ 0) (r t) :=
      (PathConnectedSpace.joined (fun _ : Fin n ↦ (0 : I)) t).map r.val.continuous
    have hx : r (fun _ ↦ 0) = x := r.property _ h0
    exact (congrArg (fun y ↦ Joined y (r t)) hx).mp hj
  let restrict (r : GenLoop (Fin n) X x) : GenLoop (Fin n) S xS :=
    ⟨⟨fun t ↦ ⟨r t, mem r t⟩, r.val.continuous.subtype_mk _⟩,
      fun t ht ↦ Subtype.ext (r.property t ht)⟩
  obtain ⟨H⟩ := Quotient.exact
    (((h x).out xS n hn).elim (Quotient.mk _ (restrict p)) (Quotient.mk _ (restrict q)))
  apply Quotient.sound
  let i : C(S, X) := ⟨Subtype.val, continuous_subtypeVal⟩
  exact ⟨(H.compContinuousMap i).cast (ContinuousMap.ext fun _ ↦ rfl)
    (ContinuousMap.ext fun _ ↦ rfl)⟩

end PathComponent

section Subtype

variable {α : Type*} [Preorder α] [TopologicalSpace α] [Topology.IsUpperSet α]

/-- Every subspace of a space with the upper-set topology carries the upper-set topology of the
induced order. -/
theorem isUpperSet_subtype_set (s : Set α) : Topology.IsUpperSet s := by
  refine ⟨TopologicalSpace.ext (funext fun U ↦ propext ?_)⟩
  change IsOpen U ↔ IsUpperSet U
  rw [isOpen_induced_iff]
  constructor
  · rintro ⟨V, hV, rfl⟩ x y hxy hx
    exact (Topology.IsUpperSet.isOpen_iff_isUpperSet.mp hV) hxy hx
  · intro hU
    refine ⟨{z | ∃ u ∈ U, (u : α) ≤ z}, Topology.IsUpperSet.isOpen_iff_isUpperSet.mpr
      fun y z hyz ⟨u, hu, huy⟩ ↦ ⟨u, hu, huy.trans hyz⟩, ?_⟩
    ext y
    exact ⟨fun ⟨u, hu, huy⟩ ↦ hU (show u ≤ y from huy) hu, fun hy ↦ ⟨y, hy, le_rfl⟩⟩

end Subtype

/-! ### Height at most one -/

variable {β : Type u} [PartialOrder β] [Finite β] [TopologicalSpace β] [Topology.IsUpperSet β]

/-- A path-connected finite poset of height at most one is aspherical with free fundamental
groups. -/
theorem asphericalSpace_and_isFreeGroup_of_heightAtMostOne_of_pathConnected
    [PathConnectedSpace β] (h : HeightAtMostOne β) :
    AsphericalSpace β ∧ ∀ b : β, IsFreeGroup (FundamentalGroup β b) := by
  let := Fintype.ofFinite β
  let G := McCord.Realization.orderGraph β
  let Ψ := McCord.Realization.orderGraphHomeomorph h
  let eW := Topology.IsUpperSet.WithUpperSetHomeomorph (α := β)
  have : PathConnectedSpace (WithUpperSet β) := eW.symm.surjective.pathConnectedSpace
    eW.symm.continuous
  have : PathConnectedSpace (McCord.Realization β) :=
    McCord.Realization.pathConnectedSpace_iff.mpr this
  have : PreconnectedSpace G.Space := Ψ.symm.surjective.denseRange.preconnectedSpace
    Ψ.symm.continuous
  have : Nonempty G.V := ⟨⟨0, Fintype.card_pos⟩⟩
  obtain ⟨_, ⟨hB⟩⟩ := FinGraph.homotopyEquiv_bouquet_card (Fintype.card G.V) G rfl
  have : AsphericalSpace (Bouquet (Fin (Fintype.card G.E + 1 - Fintype.card G.V))) :=
    Bouquet.asphericalSpace
  have hG : AsphericalSpace G.Space := asphericalSpace_of_homotopyEquiv hB
  have hR : AsphericalSpace (McCord.Realization β) := (Homeomorph.asphericalSpace_iff Ψ).mp hG
  have hW : AsphericalSpace (WithUpperSet β) := McCord.Realization.asphericalSpace_iff.mp hR
  refine ⟨(Homeomorph.asphericalSpace_iff eW).mp hW, fun b ↦ ?_⟩
  have freeG (g : G.Space) : IsFreeGroup (FundamentalGroup G.Space g) :=
    IsFreeGroup.ofMulEquiv ((homotopyEquivFundamentalGroupMulEquiv hB g).trans
      (Bouquet.fundamentalGroupMulEquivAt _)).symm
  have freeR (w : McCord.Realization β) : IsFreeGroup (FundamentalGroup _ w) := by
    obtain ⟨g, rfl⟩ := Ψ.surjective w
    have := freeG g
    exact IsFreeGroup.ofMulEquiv (Homeomorph.fundamentalGroupMulEquiv Ψ g)
  have freeW (x : WithUpperSet β) : IsFreeGroup (FundamentalGroup _ x) := by
    obtain ⟨w, rfl⟩ := McCord.Realization.comparison_surjective x
    have := freeR w
    exact IsFreeGroup.ofMulEquiv (McCord.Realization.fundamentalGroupMulEquiv w)
  obtain ⟨x, rfl⟩ := eW.surjective b
  have := freeW x
  exact IsFreeGroup.ofMulEquiv (Homeomorph.fundamentalGroupMulEquiv eW x)

private theorem pathComponent_facts (h : HeightAtMostOne β) (b : β) :
    AsphericalSpace (pathComponent b) ∧
      ∀ c : pathComponent b, IsFreeGroup (FundamentalGroup (pathComponent b) c) := by
  have := isUpperSet_subtype_set (pathComponent b)
  have : PathConnectedSpace (pathComponent b) :=
    isPathConnected_iff_pathConnectedSpace.mp isPathConnected_pathComponent
  exact asphericalSpace_and_isFreeGroup_of_heightAtMostOne_of_pathConnected
    fun x y z hxy hyz ↦ h x y z hxy hyz

/-- A finite poset of height at most one, with the upper-set topology, is aspherical. -/
theorem asphericalSpace_of_heightAtMostOne (h : HeightAtMostOne β) : AsphericalSpace β :=
  asphericalSpace_of_forall_pathComponent fun b ↦ (pathComponent_facts h b).1

/-- A finite poset of height at most one, with the upper-set topology, has free fundamental
groups. -/
theorem isFreeGroup_fundamentalGroup_of_heightAtMostOne (h : HeightAtMostOne β) (b : β) :
    IsFreeGroup (FundamentalGroup β b) := by
  have := (pathComponent_facts h b).2 ⟨b, mem_pathComponent_self b⟩
  exact IsFreeGroup.ofMulEquiv (FiniteT0.pathComponentFundamentalGroupEquiv b)

end FinitePoset

end TopologyByExample
