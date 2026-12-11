/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Wip.FiniteT0ReductionCollapse
public import TopologyByExample.Wip.FiniteT0FullAsphericalCertGraph

/-!
# Simplicial collapses to graphs

The barycentric realization of a finite one-dimensional complex with all vertices is a finite
graph. Combining its graph model with elementary simplicial collapses and McCord's comparison
gives an asphericity criterion for finite posets.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public noncomputable section

open scoped unitInterval
open Finset Set Topology
open TopologyByExample TopologyByExample.CWComplexes

namespace PreAbstractSimplicialComplex

variable {ι : Type*} [Fintype ι] [DecidableEq ι]
variable (K : PreAbstractSimplicialComplex ι)

/-- The graph whose edges are the two-element faces of the complex. -/
def faceGraph : FinGraph where
  V := Fin (Fintype.card ι)
  E := {p : Fin (Fintype.card ι) × Fin (Fintype.card ι) //
    p.1 < p.2 ∧ {(Fintype.equivFin ι).symm p.1, (Fintype.equivFin ι).symm p.2} ∈ K}
  fintypeE := Fintype.ofFinite _
  decEqE := Classical.decEq _
  src e := e.val.1
  tgt e := e.val.2

private def atVertex (h : ∀ a : ι, {a} ∈ K) (a : ι) : K.BarycentricRealization :=
  ⟨fun c ↦ if c = a then 1 else 0, fun c ↦ by dsimp only; split_ifs <;> norm_num, by simp, by
    convert h a using 1
    ext c
    by_cases he : c = a <;> simp [he]⟩

private theorem atVertex_val (h : ∀ a : ι, {a} ∈ K) (a c : ι) :
    (atVertex K h a).val c = if c = a then 1 else 0 :=
  rfl

private def atEdge {a b : ι} (h : {a, b} ∈ K) (t : I) : K.BarycentricRealization :=
  ⟨fun c ↦ (if c = a then 1 - (t : ℝ) else 0) + (if c = b then (t : ℝ) else 0),
    fun c ↦ add_nonneg (by split_ifs <;> linarith [t.property.2])
      (by by_cases hcb : c = b <;> simp [hcb, t.property.1]),
    by simp [Finset.sum_add_distrib],
    by
      refine (K.isRelLowerSet_faces h).2 ?_ ?_
      · intro c hc
        by_contra hn
        rw [Finset.mem_insert, Finset.mem_singleton, not_or] at hn
        rw [mem_barycentricSupport] at hc
        simp [hn.1, hn.2] at hc
      · by_cases ht : (t : ℝ) = 0
        · exact ⟨a, mem_barycentricSupport.mpr (by simp [ht])⟩
        · refine ⟨b, mem_barycentricSupport.mpr ?_⟩
          have ht' : 0 < (t : ℝ) := lt_of_le_of_ne t.property.1 (Ne.symm ht)
          rw [ite_eq_left (show b = b from rfl)]
          split_ifs <;> linarith⟩

private theorem atEdge_val {a b : ι} (h : {a, b} ∈ K) (t : I) (c : ι) :
    (atEdge K h t).val c =
      (if c = a then 1 - (t : ℝ) else 0) + (if c = b then (t : ℝ) else 0) :=
  rfl

private theorem atEdge_zero {a b : ι} (h : {a, b} ∈ K) (hs : ∀ c : ι, {c} ∈ K) :
    atEdge K h 0 = atVertex K hs a := by
  apply Subtype.ext
  funext c
  simp [atEdge_val, atVertex_val]

private theorem atEdge_one {a b : ι} (h : {a, b} ∈ K) (hs : ∀ c : ι, {c} ∈ K) :
    atEdge K h 1 = atVertex K hs b := by
  apply Subtype.ext
  funext c
  simp [atEdge_val, atVertex_val]

private theorem continuous_atEdge {a b : ι} (h : {a, b} ∈ K) : Continuous (atEdge K h) := by
  refine continuous_induced_rng.2 (continuous_pi fun c ↦ ?_)
  change Continuous (fun t ↦ (atEdge K h t).val c)
  simp only [atEdge_val]
  split_ifs <;> fun_prop

private def graphMap (hs : ∀ a : ι, {a} ∈ K) : K.faceGraph.Space → K.BarycentricRealization
  | .vtx v => atVertex K hs ((Fintype.equivFin ι).symm v)
  | .edgePt e t => atEdge K e.property.2 ⟨t, t.property.1.le, t.property.2.le⟩

private theorem continuous_graphMap (hs : ∀ a : ι, {a} ∈ K) : Continuous (graphMap K hs) := by
  refine (FinGraph.continuous_iff _).mpr fun e ↦ ?_
  have he : graphMap K hs ∘ K.faceGraph.edge e = atEdge K e.property.2 := by
    funext t
    rcases FinGraph.unitInterval_cases t with rfl | rfl | ⟨h0, h1⟩
    · rw [Function.comp_apply, FinGraph.edge_zero, atEdge_zero K _ hs]
      rfl
    · rw [Function.comp_apply, FinGraph.edge_one, atEdge_one K _ hs]
      rfl
    · rw [Function.comp_apply, FinGraph.edge_of_mem_Ioo e h0 h1]
      rfl
  rw [he]
  exact continuous_atEdge K _

private theorem atVertex_support (hs : ∀ a : ι, {a} ∈ K) (a : ι) :
    barycentricSupport (atVertex K hs a).val = {a} := by
  ext c
  by_cases he : c = a <;> simp [atVertex_val, he]

private theorem atEdge_support {a b : ι} (h : {a, b} ∈ K) {t : I}
    (h0 : 0 < (t : ℝ)) (h1 : (t : ℝ) < 1) :
    barycentricSupport (atEdge K h t).val = {a, b} := by
  ext c
  simp only [mem_barycentricSupport, atEdge_val, Finset.mem_insert, Finset.mem_singleton]
  by_cases ha : c = a
  · rw [ite_eq_left ha]
    by_cases hb : c = b
    · rw [ite_eq_left hb]
      exact iff_of_true (by linarith) (Or.inl ha)
    · rw [ite_eq_right hb, add_zero]
      exact iff_of_true (sub_pos.mpr h1) (Or.inl ha)
  · rw [ite_eq_right ha, zero_add]
    by_cases hb : c = b
    · rw [ite_eq_left hb]
      exact iff_of_true h0 (Or.inr hb)
    · rw [ite_eq_right hb]
      exact iff_of_false (lt_irrefl _) (not_or.mpr ⟨ha, hb⟩)

private theorem ordered_pair_eq_of_finset_eq {a b c d : ι}
    (hab : Fintype.equivFin ι a < Fintype.equivFin ι b)
    (hcd : Fintype.equivFin ι c < Fintype.equivFin ι d)
    (he : ({a, b} : Finset ι) = {c, d}) : a = c ∧ b = d := by
  have ha : a = c ∨ a = d := by
    have : a ∈ ({c, d} : Finset ι) := he ▸ Finset.mem_insert_self _ _
    simpa using this
  have hb : b = c ∨ b = d := by
    have : b ∈ ({c, d} : Finset ι) := he ▸ Finset.mem_insert_of_mem (Finset.mem_singleton_self b)
    simpa using this
  rcases ha with ha | ha <;> rcases hb with hb | hb
  · exact ((ha.trans hb.symm) ▸ hab).false.elim
  · exact ⟨ha, hb⟩
  · exact ((ha ▸ hb ▸ hab).trans hcd).false.elim
  · exact ((ha.trans hb.symm) ▸ hab).false.elim

private theorem graphMap_injective (hs : ∀ a : ι, {a} ∈ K) :
    Function.Injective (graphMap K hs) := by
  let e := Fintype.equivFin ι
  intro p q he
  have hsu := congrArg (fun w : K.BarycentricRealization ↦ barycentricSupport w.val) he
  rcases p with u | ⟨f, s⟩ <;> rcases q with v | ⟨g, t⟩
  · change barycentricSupport (atVertex K hs (e.symm u)).val =
      barycentricSupport (atVertex K hs (e.symm v)).val at hsu
    simp only [atVertex_support, Finset.singleton_inj] at hsu
    exact congrArg _ (e.symm.injective hsu)
  · change barycentricSupport (atVertex K hs (e.symm u)).val =
      barycentricSupport (atEdge K g.property.2 _).val at hsu
    rw [atVertex_support, atEdge_support K _ t.property.1 t.property.2] at hsu
    have hh := congrArg Finset.card hsu
    have hne : e.symm g.val.1 ≠ e.symm g.val.2 := fun h ↦ g.property.1.ne (e.symm.injective h)
    change 1 = ({e.symm g.val.1, e.symm g.val.2} : Finset ι).card at hh
    simp [Finset.card_insert_of_notMem, hne] at hh
  · change barycentricSupport (atEdge K f.property.2 _).val =
      barycentricSupport (atVertex K hs (e.symm v)).val at hsu
    rw [atEdge_support K _ s.property.1 s.property.2, atVertex_support] at hsu
    have hh := congrArg Finset.card hsu
    have hne : e.symm f.val.1 ≠ e.symm f.val.2 := fun h ↦ f.property.1.ne (e.symm.injective h)
    change ({e.symm f.val.1, e.symm f.val.2} : Finset ι).card = 1 at hh
    simp [Finset.card_insert_of_notMem, hne] at hh
  · change barycentricSupport (atEdge K f.property.2 _).val =
      barycentricSupport (atEdge K g.property.2 _).val at hsu
    rw [atEdge_support K _ s.property.1 s.property.2,
      atEdge_support K _ t.property.1 t.property.2] at hsu
    have hpair := ordered_pair_eq_of_finset_eq
      (by simpa [e] using f.property.1) (by simpa [e] using g.property.1) hsu
    have hfg : f = g := Subtype.ext (Prod.ext (e.symm.injective hpair.1)
      (e.symm.injective hpair.2))
    subst g
    have hst := congrArg (fun w : K.BarycentricRealization ↦ w.val (e.symm f.val.2)) he
    change (atEdge K f.property.2 _).val (e.symm f.val.2) =
      (atEdge K f.property.2 _).val (e.symm f.val.2) at hst
    have hne : e.symm f.val.2 ≠ e.symm f.val.1 := fun h ↦ f.property.1.ne' (e.symm.injective h)
    rw [atEdge_val, atEdge_val] at hst
    change ((if e.symm f.val.2 = e.symm f.val.1 then 1 - (s : ℝ) else 0) +
      (if e.symm f.val.2 = e.symm f.val.2 then (s : ℝ) else 0)) =
      ((if e.symm f.val.2 = e.symm f.val.1 then 1 - (t : ℝ) else 0) +
      (if e.symm f.val.2 = e.symm f.val.2 then (t : ℝ) else 0)) at hst
    have hEq : (s : ℝ) = t := by
      simpa only [hne, ite_true, ite_false, zero_add] using hst
    exact congrArg _ (Subtype.ext hEq)

private theorem graphMap_surjective (hs : ∀ a : ι, {a} ∈ K)
    (hd : ∀ s ∈ K, (s : Finset ι).card ≤ 2) : Function.Surjective (graphMap K hs) := by
  let e := Fintype.equivFin ι
  intro w
  let s := barycentricSupport w.val
  have hsK : s ∈ K := w.property.2.2
  have hsc := hd s hsK
  have hne := (K.isRelLowerSet_faces hsK).1
  have zero_outside (c : ι) (hc : c ∉ s) : w.val c = 0 :=
    le_antisymm (not_lt.mp (fun h ↦ hc (mem_barycentricSupport.mpr h))) (w.property.1 c)
  by_cases hsingle : s.card = 1
  · obtain ⟨a, ha⟩ := Finset.card_eq_one.mp hsingle
    have hw (c : ι) (hc : c ≠ a) : w.val c = 0 := zero_outside c (by simp [ha, hc])
    have hwa : w.val a = 1 := by
      exact (Fintype.sum_eq_single a hw).symm.trans w.property.2.1
    refine ⟨.vtx (e a), Subtype.ext (funext fun c ↦ ?_)⟩
    change (atVertex K hs (e.symm (e a))).val c = _
    by_cases hc : c = a <;> simp [atVertex_val, hc, hwa, hw]
  · have ht : s.card = 2 := by have := Finset.card_pos.mpr hne; omega
    obtain ⟨a, b, hab, he⟩ := Finset.card_eq_two.mp ht
    have ordered (a b : ι) (hlt : e a < e b) (he : s = {a, b}) :
        ∃ p, graphMap K hs p = w := by
      have ha : 0 < w.val a := mem_barycentricSupport.mp (show a ∈ s by simp [he])
      have hb : 0 < w.val b := mem_barycentricSupport.mp (show b ∈ s by simp [he])
      have hab : a ≠ b := fun h ↦ hlt.ne (congrArg e h)
      have hw (c : ι) (hca : c ≠ a) (hcb : c ≠ b) : w.val c = 0 :=
        zero_outside c (by simp [he, hca, hcb])
      have hsum : w.val a + w.val b = 1 := by
        exact (Fintype.sum_eq_add a b hab (fun c hc ↦ hw c hc.1 hc.2)).symm.trans w.property.2.1
      let f : K.faceGraph.E := ⟨(e a, e b), hlt, by simpa [← he, e] using hsK⟩
      refine ⟨.edgePt f ⟨w.val b, hb, by linarith⟩, Subtype.ext (funext fun c ↦ ?_)⟩
      change (atEdge K f.property.2 _).val c = _
      rw [atEdge_val]
      change (if c = e.symm (e a) then 1 - w.val b else 0) +
        (if c = e.symm (e b) then w.val b else 0) = w.val c
      rw [e.symm_apply_apply, e.symm_apply_apply]
      by_cases hca : c = a
      · subst c
        simp [hab]
        linarith
      · by_cases hcb : c = b
        · subst c
          simp [hca]
        · simp [hca, hcb, hw c hca hcb]
    rcases lt_or_gt_of_ne (fun h ↦ hab (e.injective h)) with hlt | hgt
    · exact ordered a b hlt he
    · exact ordered b a hgt (he.trans (Finset.pair_comm _ _))

/-- A finite complex with all singleton faces and no faces of size greater than two is
homeomorphic to the geometric realization of its graph. -/
def faceGraphHomeomorph (hs : ∀ a : ι, {a} ∈ K) (hd : ∀ s ∈ K, (s : Finset ι).card ≤ 2) :
    K.faceGraph.Space ≃ₜ K.BarycentricRealization :=
  have : T2Space K.BarycentricRealization := inferInstanceAs (T2Space {w : ι → ℝ //
    (∀ a, 0 ≤ w a) ∧ (∑ a, w a) = 1 ∧ barycentricSupport w ∈ K})
  Continuous.homeoOfEquivCompactToT2
    (f := Equiv.ofBijective _ ⟨graphMap_injective K hs, graphMap_surjective K hs hd⟩)
    (continuous_graphMap K hs)

end PreAbstractSimplicialComplex

namespace TopologyByExample.McCord

open PreAbstractSimplicialComplex

variable {α : Type*} [PartialOrder α] [Fintype α] [DecidableEq α]
variable {K : PreAbstractSimplicialComplex α}

private theorem pathConnectedSpace_of_homotopyEquiv {X Y : Type*}
    [TopologicalSpace X] [TopologicalSpace Y] [PathConnectedSpace X]
    (e : ContinuousMap.HomotopyEquiv X Y) : PathConnectedSpace Y := by
  obtain ⟨H⟩ := e.right_inv
  have hpath (y : Y) : Joined (e (e.invFun y)) y :=
    ⟨⟨⟨fun t ↦ H (t, y), H.continuous.comp (continuous_id.prodMk continuous_const)⟩,
      H.apply_zero y, H.apply_one y⟩⟩
  exact ⟨Nonempty.map e inferInstance, fun y z ↦ (hpath y).symm.trans
    (((PathConnectedSpace.joined (e.invFun y) (e.invFun z)).map e.continuous).trans (hpath z))⟩

/-- A connected finite poset whose order complex collapses to a graph has a realization
homotopy equivalent to a bouquet of circles. Its rank is the edge count of the residual
graph plus one minus its vertex count. -/
theorem homotopyEquiv_bouquet_of_collapses [PathConnectedSpace (WithUpperSet α)]
    (h : Relation.ReflTransGen ElementaryCollapse (orderComplex α) K)
    (hs : ∀ a : α, {a} ∈ K) (hd : ∀ s ∈ K, (s : Finset α).card ≤ 2) :
    Nonempty (ContinuousMap.HomotopyEquiv (Realization α)
      (Bouquet (Fin (Fintype.card K.faceGraph.E + 1 - Fintype.card K.faceGraph.V)))) := by
  let G := K.faceGraph
  obtain ⟨e⟩ := homotopyEquiv_of_collapses h
  let hG : ContinuousMap.HomotopyEquiv (Realization α) G.Space :=
    orderComplexHomeomorph.toHomotopyEquiv.trans (e.trans
      (K.faceGraphHomeomorph hs hd).symm.toHomotopyEquiv)
  have : PathConnectedSpace (Realization α) :=
    Realization.pathConnectedSpace_iff.mpr inferInstance
  have : PathConnectedSpace G.Space := pathConnectedSpace_of_homotopyEquiv hG
  have : Nonempty G.V := by
    cases (Classical.arbitrary G.Space) with
    | vtx v => exact ⟨v⟩
    | edgePt f _ => exact ⟨G.src f⟩
  obtain ⟨_, ⟨hB⟩⟩ := FinGraph.homotopyEquiv_bouquet_card (Fintype.card G.V) G rfl
  exact ⟨hG.trans hB⟩

/-- A collapse of the order complex to a graph certifies that the connected finite space is
aspherical and identifies its fundamental group as a free group of explicit rank. -/
theorem asphericalSpace_and_freeGroup_of_collapses [PathConnectedSpace (WithUpperSet α)]
    (h : Relation.ReflTransGen ElementaryCollapse (orderComplex α) K)
    (hs : ∀ a : α, {a} ∈ K) (hd : ∀ s ∈ K, (s : Finset α).card ≤ 2) :
    AsphericalSpace (WithUpperSet α) ∧ ∀ x : WithUpperSet α,
      Nonempty (FundamentalGroup (WithUpperSet α) x ≃*
        FreeGroup (Fin (Fintype.card K.faceGraph.E + 1 - Fintype.card K.faceGraph.V))) := by
  obtain ⟨e⟩ := homotopyEquiv_bouquet_of_collapses h hs hd
  refine ⟨Realization.asphericalSpace_iff.mp (asphericalSpace_of_homotopyEquiv e
    (hY := Bouquet.asphericalSpace)), fun x ↦ ?_⟩
  obtain ⟨w, rfl⟩ := Realization.comparison_surjective x
  exact ⟨(Realization.fundamentalGroupMulEquiv w).symm.trans
    ((homotopyEquivFundamentalGroupMulEquiv e w).trans (Bouquet.fundamentalGroupMulEquivAt _))⟩

end TopologyByExample.McCord

assert_standard_axioms TopologyByExample.McCord.asphericalSpace_and_freeGroup_of_collapses
