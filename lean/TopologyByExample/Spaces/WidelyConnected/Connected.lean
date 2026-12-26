/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.WidelyConnected.Band

/-!
# Connectedness of the residual suspension

A separation of the residual space would give two closed sets covering the suspension.
Their overlap lies in a countable union of closed graphs. The Baire theorem localizes
the overlap to one graph, where vertical constancy rules out the proposed separation.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology TopologicalSpace
open TopologyByExample.PolishBiconnectedVL

namespace TopologyByExample.LiphamSuspension

variable {A B : Set K} {x : Cantor} {t : ℝ} {U : Set Cantor} {V : Set ℝ}

theorem preconnected_suspension : IsPreconnected (univ : Set K) := by
  let x : Cantor := fun _ ↦ false
  rw [← (dense_leaf x).closure_eq]
  exact (isPreconnected_leaf x).closure

/-- A neighbourhood of an interior point of the suspension may be tested on the
open product chart. -/
theorem nearby (ht : t ∈ Ioo 0 1) (hp : atHeight x t ∈ closure A)
    (hu : IsOpen U) (hx : x ∈ U) (hv : IsOpen V) (ht' : t ∈ V) :
    ∃ y ∈ U, ∃ s ∈ V, atHeight y s ∈ A := by
  let R := U ×ˢ ((Subtype.val : Ioo (0 : ℝ) 1 → ℝ) ⁻¹' V)
  have ho : IsOpen (openChart '' R) :=
    isOpenEmbedding_openChart.isOpenMap _ (hu.prod (hv.preimage continuous_subtypeVal))
  have he (y : Cantor) (s : Ioo (0 : ℝ) 1) : openChart (y, s) = atHeight y s.val :=
    (atHeight_mkK y ⟨s.val, Ioo_subset_Icc_self s.property⟩).symm
  obtain ⟨_, ⟨⟨y, s⟩, hs, rfl⟩, ha⟩ :=
    mem_closure_iff.mp hp _ ho ⟨(x, ⟨t, ht⟩), ⟨hx, ht'⟩, he _ _⟩
  exact ⟨y, hs.1, s.val, hs.2, (he y s) ▸ ha⟩

/-- If a level on one fibre avoids the left closure, then the left set cannot
accumulate anywhere in the same vertical interval. -/
theorem Band.avoids {j : ℕ} (h : Band (closure A) (closure B) U V j)
    (ha : ∀ p ∈ A, p ∉ closure B) (hv : IsOpen V)
    (hx : x ∈ U) (ht : t ∈ Ioo 0 1) (ht' : t ∈ V)
    {r : ℝ} (hr : r ∈ V) (he : atHeight x r ∉ closure A) :
    atHeight x t ∉ closure A := by
  intro hp
  have ho := h.base.inter (h.left.isOpen_compl.preimage (continuous_atHeight_left r))
  obtain ⟨y, ⟨hy, hyr⟩, s, hs, hys⟩ := nearby ht hp ho ⟨hx, he⟩ hv ht'
  exact h.vertical hy hr hs hyr (ha _ hys)

/-- The Baire theorem applied to the closed overlap supplies an open patch in
which a single pair of endpoint graphs accounts for the entire overlap. -/
theorem local_graph {D : Set K} (hc : IsClosed D) (hne : D.Nonempty)
    (hd : ∀ x ∈ D, x ∉ carrier) :
    ∃ (j : Level) (O : Set K), IsOpen O ∧ (D ∩ O).Nonempty ∧ D ∩ O ⊆ deleted j := by
  let C (j : Level) := (Subtype.val : D → K) ⁻¹' deleted j
  have hC (j) : IsClosed (C j) := (isClosed_deleted j).preimage continuous_subtypeVal
  have hcov : (⋃ j, C j) = univ := by
    refine eq_univ_of_forall fun x ↦ ?_
    by_contra hm
    exact hd x.val x.property (mem_iInter.mpr fun j hj ↦ hm (mem_iUnion.mpr ⟨j, hj⟩))
  have : Nonempty D := hne.to_subtype
  have : PolishSpace D := hc.isGδ.polishSpace
  obtain ⟨j, p, hp⟩ := nonempty_interior_of_iUnion_of_closed hC hcov
  obtain ⟨O, ho, he⟩ := isOpen_induced_iff.mp (isOpen_interior (s := C j))
  refine ⟨j, O, ho, ⟨p.val, p.property, ?_⟩, ?_⟩
  · exact (show p ∈ (Subtype.val : D → K) ⁻¹' O by rwa [he])
  · rintro q ⟨hq, hq'⟩
    have hm : (⟨q, hq⟩ : D) ∈ (Subtype.val : D → K) ⁻¹' O := hq'
    rw [he] at hm
    exact (show (⟨q, hq⟩ : D) ∈ C j from interior_subset hm)

/-- Every common point would yield an impossible vertical band. -/
theorem overlap_impossible (ha : A ⊆ carrier) (hb : B ⊆ carrier)
    (hcov : ∀ p, p ∈ closure A ∨ p ∈ closure B)
    (hd : ∀ x ∈ closure A ∩ closure B, x ∉ carrier)
    (hne : (closure A ∩ closure B).Nonempty) : False := by
  obtain ⟨j, O, ho, ⟨p, hp, hpo⟩, hsub⟩ :=
    local_graph (isClosed_closure.inter isClosed_closure) hne hd
  obtain ⟨x, s, _, rfl⟩ := exists_rep_Ico p
  have he := (mkK_mem_deleted j x s).mp (hsub ⟨hp, hpo⟩)
  have hs : s.val ∈ Ioo (0 : ℝ) 1 := by
    rcases he with e | e <;> constructor <;>
      linarith [(j.property x).1, (j.property x).2, jumpL_le_jumpU j.val x]
  rw [← atHeight_mkK] at hp hpo
  obtain ⟨U, W, hu, hw, hx, hs', huw⟩ := isOpen_prod_iff.mp
    (ho.preimage continuous_atHeight) x s.val hpo
  obtain ⟨a, b, hsab, hab⟩ := mem_nhds_iff_exists_Ioo_subset.mp (hw.mem_nhds hs')
  have hband : Band (closure A) (closure B) U (Ioo a b) j.val := by
    refine ⟨isClosed_closure, isClosed_closure, hcov, hu, ordConnected_Ioo, ?_⟩
    intro y hy t ht hl hr
    have hy' := huw (show (y, t) ∈ U ×ˢ W from ⟨hy, hab ht⟩)
    exact (atHeight_mem_deleted j y t).mp (hsub ⟨⟨hl, hr⟩, hy'⟩)
  obtain ⟨r, hr, hrc⟩ := (dense_heights x).inter_open_nonempty (Ioo a b) isOpen_Ioo ⟨_, hsab⟩
  have ha' (y) (hy : y ∈ A) : y ∉ closure B := fun hy' ↦ hd _ ⟨subset_closure hy, hy'⟩ (ha hy)
  have hb' (y) (hy : y ∈ B) : y ∉ closure A := fun hy' ↦ hd _ ⟨hy', subset_closure hy⟩ (hb hy)
  by_cases hrA : atHeight x r ∈ closure A
  · have hrB : atHeight x r ∉ closure B := fun h ↦ hd _ ⟨hrA, h⟩ hrc
    exact hband.symm.avoids hb' isOpen_Ioo hx hs hsab hr hrB hp.2
  · exact hband.avoids ha' isOpen_Ioo hx hs hsab hr hrA hp.1

theorem preconnected_carrier : IsPreconnected carrier := by
  rw [isPreconnected_closed_iff]
  intro C D hc hd hcov hne hne'
  by_contra hn
  let A := carrier ∩ C
  let B := carrier ∩ D
  have hall : closure A ∪ closure B = univ := by
    rw [← closure_union]
    apply (dense_carrier.mono _).closure_eq
    exact fun x hx ↦ (hcov hx).elim (fun h ↦ .inl ⟨hx, h⟩) (fun h ↦ .inr ⟨hx, h⟩)
  have hfull (p : K) : p ∈ closure A ∨ p ∈ closure B := by
    change p ∈ closure A ∪ closure B
    rw [hall]
    trivial
  obtain ⟨p, -, hp⟩ := isPreconnected_closed_iff.mp preconnected_suspension
    (closure A) (closure B) isClosed_closure isClosed_closure (fun p _ ↦ hfull p)
    (by rw [univ_inter]; exact hne.mono subset_closure)
    (by rw [univ_inter]; exact hne'.mono subset_closure)
  refine overlap_impossible inter_subset_left inter_subset_left hfull ?_ ⟨p, hp⟩
  rintro x ⟨ha, hb⟩ hx
  exact hn ⟨x, hx, closure_minimal inter_subset_right hc ha,
    closure_minimal inter_subset_right hd hb⟩

end TopologyByExample.LiphamSuspension
