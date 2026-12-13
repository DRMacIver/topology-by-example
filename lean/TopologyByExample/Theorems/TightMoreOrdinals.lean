/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CompactHausdorffProperties
public import TopologyByExample.Theorems.UniqueSequentialLimits
public import TopologyByExample.Spaces.HartModifiedProperties
public import TopologyByExample.Spaces.CohenModifiedPlank
public import TopologyByExample.Spaces.AlteredLongRay
public import TopologyByExample.Spaces.CofiniteRightRayOmegaOnePlusOne
public import TopologyByExample.Spaces.FiniteSupportOrdinalPower
public import TopologyByExample.Spaces.OmegaOnePlusOneDoubledEndpoint
public import TopologyByExample.Spaces.BoxRealPower

/-!
# Countable witnesses and sequential limits in ordinal and related spaces

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Filter

namespace TopologyByExample

open _root_.OnePoint

/-- The attached copy of a convergent sequence has a nonconstant limit. -/
theorem HartModifiedCocountable.not_seq_discrete :
    ¬ SequentiallyDiscreteSpace HartModifiedCocountable := by
  intro h
  have ht := OnePoint.tendsto_coe_infty (X := ℕ)
  rw [coclosedCompact_eq_cocompact, cocompact_eq_cofinite, Nat.cofinite_eq_atTop] at ht
  obtain ⟨n, hn⟩ := (h.eventually_eq_of_tendsto _ _
    ((continuous_right.tendsto _).comp ht)).exists
  exact OnePoint.coe_ne_infty n (Sum.inr.inj hn)

/-- The real part is dense but its countable subsets are closed. -/
theorem HartModifiedCocountable.not_tight : ¬ CountablyTightSpace HartModifiedCocountable := by
  intro h
  have hd : right ∞ ∈ closure (range left) := by
    by_contra hn
    have hc := countable_of_isClosed_of_ne_univ isClosed_closure
      (fun he ↦ hn (he.symm ▸ mem_univ _))
    exact not_countable_univ (α := ℝ) ((hc.preimage (f := left) Sum.inl_injective).mono
      fun x _ ↦ show left x ∈ closure (range left) from subset_closure (mem_range_self x))
  obtain ⟨C, hs, hc, hm⟩ := h.out _ _ hd
  have he (y) : right y ∉ C := fun hy ↦ by
    obtain ⟨x,hx⟩ := hs hy
    exact Sum.inl_ne_inr hx
  have hh : IsClosed C := by
    apply isOpen_compl_iff.mp
    intro _
    exact ⟨by simpa using hc, by rw [eq_univ_of_forall (s := right ⁻¹' Cᶜ) he]; exact isOpen_univ⟩
  exact he _ (hh.closure_subset hm)

/-- A point on the top edge sees the interior, but no countable part of it. -/
theorem CohenModifiedPlank.not_tight : ¬ CountablyTightSpace CohenModifiedPlank := by
  intro h
  let A := {x | (toProd x).2 ≠ ⊤}
  have hd : edge ⊥ ∈ closure A := by
    refine mem_closure_iff.mpr fun U ho hm ↦ ?_
    obtain ⟨b, hb⟩ := exists_interior_mem_iInter ⊥ (fun _ ↦ U) fun _ ↦ ho.mem_nhds hm
    exact ⟨_, mem_iInter.mp hb 0, WithTop.coe_ne_top⟩
  obtain ⟨C, hs, hc, hm⟩ := h.out _ _ hd
  exact hs ((isClosed_of_countable_interior hc fun _ h ↦ hs h).closure_subset hm) rfl

open Prod.Lex in
/-- The final point of the altered long ray misses every bounded initial part. -/
theorem AlteredLongRay.not_tight : ¬ CountablyTightSpace AlteredLongRay := by
  intro h
  obtain ⟨C, hs, hc, hm⟩ := h.out _ _ (denseRange_ofLongRay infty)
  have hcount : (ofLongRay ⁻¹' C).Countable := hc.preimage ofLongRay_injective
  obtain ⟨b,hb⟩ := OmegaOne.bddAbove_of_countable
    (hcount.image fun x ↦ (ofLex x).1)
  obtain ⟨z,hz,hz'⟩ := (mem_closure_iff_nhds_basis' hasBasis_nhds_infty).mp hm
    (Order.succ b) trivial
  obtain ⟨p,rfl⟩ := hs hz'
  exact (Order.lt_succ b).not_ge ((ofLongRay_mem_U.mp hz).1.trans
    (hb ⟨p,hz',rfl⟩))

namespace CofiniteRightRayOmegaOnePlusOne

/-- Countable sets of countable ordinals cannot reach the endpoint. -/
theorem not_tight : ¬ CountablyTightSpace CofiniteRightRayOmegaOnePlusOne := by
  intro h
  have hd : ⊤ ∈ closure (range point) := by
    refine mem_closure_iff.mpr fun U ho hm ↦ ?_
    obtain ⟨a, ha⟩ := contains_tail ho ⟨_, hm⟩
    exact ⟨_, ha a le_rfl, mem_range_self _⟩
  obtain ⟨C, hs, hc, hm⟩ := h.out _ _ hd
  have hi : Function.Injective point := WithTop.coe_injective
  obtain ⟨b, hb⟩ := OmegaOne.bddAbove_of_countable (hc.preimage hi)
  have ho : IsOpen (Ici (point (Order.succ b)) \ ∅) :=
    isTopologicalBasis.isOpen ⟨_, _, finite_empty, rfl⟩
  obtain ⟨x,hx,hx'⟩ := mem_closure_iff.mp hm _ ho ⟨mem_Ici.mpr le_top, by simp⟩
  obtain ⟨z,rfl⟩ := hs hx'
  exact (Order.lt_succ b).not_ge ((WithTop.coe_le_coe.mp hx.1).trans (hb hx'))

/-- The finite ordinals converge to each term of the sequence. -/
theorem not_unique : ¬ UniqueSequentialLimitsSpace CofiniteRightRayOmegaOnePlusOne := by
  intro h
  let f (n : ℕ) := point (CofiniteLeftRayOmegaOne.nat n)
  have hf : StrictMono f := fun _ _ h ↦
    WithTop.coe_lt_coe.mpr (CofiniteLeftRayOmegaOne.nat_strictMono h)
  have ht (k : ℕ) : Tendsto f atTop (𝓝 (f k)) := by
    apply tendsto_nhds.mpr
    intro U ho hu
    obtain ⟨_, ⟨a,F,hF,rfl⟩,hx,hs⟩ := isTopologicalBasis.exists_subset_of_mem_open hu ho
    obtain ⟨b,hb⟩ := (hF.preimage hf.injective.injOn).bddAbove
    filter_upwards [eventually_ge_atTop k, eventually_gt_atTop b] with n hn hbn
    exact hs ⟨hx.1.trans (hf.monotone hn), fun hm ↦ hbn.not_ge (hb hm)⟩
  exact zero_ne_one (hf.injective (h.eq_of_tendsto (ht 0) (ht 1)))

end CofiniteRightRayOmegaOnePlusOne

/-- Restrict to the first axis and bound the countable set of first coordinates. -/
theorem FiniteSupportOrdinalPower.not_tight : ¬ CountablyTightSpace Space := by
  intro h
  let R := range ((↑) : OmegaOne → OnePoint OmegaOne)
  have hm : axis ∞ ∈ closure (axis '' R) :=
    image_closure_subset_closure_image continuous_axis ⟨∞, OnePoint.denseRange_coe ∞, rfl⟩
  obtain ⟨C, hs, hc, hz⟩ := h.out _ _ hm
  have hn : (ev 0 '' C) ⊆ R := by
    rintro _ ⟨z,hz,rfl⟩
    obtain ⟨x,hx,rfl⟩ := hs hz
    exact hx
  obtain ⟨b,hb⟩ := OmegaOne.bddAbove_of_countable
    ((hc.image (ev 0)).preimage OnePoint.coe_injective)
  have hk : IsClosed (OnePoint.some '' Iic b) :=
    ((OmegaOne.isCompact_Iic b).image continuous_coe).isClosed
  have hk' : ev 0 '' C ⊆ OnePoint.some '' Iic b := by
    intro z hz
    obtain ⟨x,rfl⟩ := hn hz
    exact ⟨x,hb hz,rfl⟩
  exact OnePoint.infty_notMem_image_coe (closure_minimal hk' hk
    (image_closure_subset_closure_image (continuous_ev 0) ⟨axis ∞,hz,ev_axis _⟩))

namespace OmegaOnePlusOneDoubledEndpoint

open WithOrigins

/-- Distinct limits would force a sequence of ordinary points approaching the endpoint. -/
theorem unique : UniqueSequentialLimitsSpace OmegaOnePlusOneDoubledEndpoint := by
  constructor
  intro u x y hx hy
  have ht := (continuous_proj.tendsto _).comp hx
  have he := tendsto_nhds_unique ht ((continuous_proj.tendsto _).comp hy)
  obtain ⟨p,i,rfl⟩ := exists_mk x
  obtain ⟨q,j,rfl⟩ := exists_mk y
  rw [proj_mk, proj_mk] at he
  subst q
  by_cases hp : p = ∞
  · subst p
    by_contra hn
    have ho (k : Bool) : range (chart k) ∈
        𝓝 (mk ∞ k : OmegaOnePlusOneDoubledEndpoint) :=
      (isOpenEmbedding_chart k).isOpen_range.mem_nhds (mem_range_self _)
    have hv := (hx.eventually (ho i)).and (hy.eventually (ho j))
    obtain ⟨n,hn'⟩ := eventually_atTop.1 hv
    have hmem (m : ℕ) :
        (proj ∘ u) (m+n) ∈ range (OnePoint.some : OmegaOne → OnePoint OmegaOne) := by
      obtain ⟨hi,hj⟩ := hn' (m+n) (by omega)
      obtain ⟨r,k,hk⟩ := exists_mk (u (m+n))
      rw [← hk] at hi hj
      rw [Function.comp_apply, ← hk, proj_mk]
      cases r with
      | coe z => exact mem_range_self _
      | infty =>
        have hij : i = j := (origin_mem_range_chart_iff.mp hi).symm.trans
          (origin_mem_range_chart_iff.mp hj)
        exact (hn (hij ▸ rfl)).elim
    exact OnePoint.infty_notMem_range_coe (OmegaOnePlusOne.isSeqClosed_range_coe hmem
      (ht.comp (tendsto_add_atTop_nat n)))
  exact mk_eq_mk_of_ne hp i j

end OmegaOnePlusOneDoubledEndpoint

/-- Positive sequences approach zero in the box topology, but a countable
family of them is avoided by one box about zero. -/
theorem BoxRealPower.not_tight : ¬ CountablyTightSpace Space := by
  intro h
  let z : Space := ⟨fun _ ↦ 0⟩
  let A : Set Space := {x | ∀ i, 0 < x.coord i}
  have hz : z ∈ closure A := by
    refine mem_closure_iff.mpr fun U ho hm ↦ ?_
    obtain ⟨_,⟨V,hV,rfl⟩,hv,hs⟩ := basis.exists_subset_of_mem_open hm ho
    have hh (n : ℕ) : ∃ t ∈ V n, 0 < t := by
      obtain ⟨δ,hd,hd'⟩ := Metric.mem_nhds_iff.mp ((hV n).mem_nhds (show (0 : ℝ) ∈ V n from hv n))
      refine ⟨δ/2, hd' ?_, by positivity⟩
      rw [Metric.mem_ball, Real.dist_eq, sub_zero, abs_of_pos (by positivity : 0 < δ / 2)]
      linarith
    choose f hf hf' using hh
    exact ⟨⟨f⟩, hs hf, hf'⟩
  obtain ⟨C, hs, hc, hm⟩ := h.out _ _ hz
  have hn : C.Nonempty := by
    by_contra h
    rw [not_nonempty_iff_eq_empty.mp h, closure_empty] at hm
    exact hm
  obtain ⟨u,rfl⟩ := hc.exists_eq_range hn
  have ho := isOpen_box (U := fun i ↦ Iio ((u i).coord i)) fun _ ↦ isOpen_Iio
  obtain ⟨p,hp,⟨n,rfl⟩⟩ := mem_closure_iff.mp hm _ ho (fun i ↦ hs (mem_range_self i) i)
  exact (lt_irrefl _ (hp n))

end TopologyByExample
