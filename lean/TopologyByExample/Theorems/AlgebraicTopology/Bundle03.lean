/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

import Mathlib.AlgebraicTopology.FundamentalGroupoid.InducedMaps
import Mathlib.GroupTheory.OrderOfElement
public import Mathlib.Order.Sum.Order
import Mathlib.Topology.Homotopy.Product
import Mathlib.Topology.InductiveDimension.Classes
import Mathlib.Topology.Subpath
import Mathlib.Topology.UrysohnsLemma
public import TopologyByExample.Spaces.CompactHausdorff.Bundle04
public import TopologyByExample.Spaces.OrderAndOrdinal.Bundle01
public import TopologyByExample.Spaces.General.Bundle01
public import TopologyByExample.Spaces.General.Bundle05
public import TopologyByExample.Spaces.RealAndMetric.Bundle05
public import TopologyByExample.Spaces.RealAndMetric.Bundle04
public import TopologyByExample.Spaces.OrderAndOrdinal.Bundle05
public import TopologyByExample.Spaces.General.Bundle02
public import TopologyByExample.Spaces.General.Bundle17
public import TopologyByExample.Spaces.RealAndMetric.Bundle09
public import TopologyByExample.Spaces.GroupsAndActions.Bundle08
public import TopologyByExample.Spaces.General.Bundle15
public import TopologyByExample.Theorems.AlgebraicTopology.Bundle01
public import TopologyByExample.Theorems.AlgebraicTopology.Bundle02
public import TopologyByExample.Theorems.CWCompact1D
public import TopologyByExample.Theorems.CWComplexExclusions
public import TopologyByExample.Theorems.CWComplexProperties
public import TopologyByExample.Theorems.CWComplexes.Bundle02
public import TopologyByExample.Theorems.Compactness.Bundle04
import TopologyByExample.Theorems.Compactness.Bundle06
public import TopologyByExample.Theorems.Compactness.Bundle07
public import TopologyByExample.Theorems.Connectedness.Bundle03
public import TopologyByExample.Theorems.Connectedness.Bundle04
public import TopologyByExample.Theorems.Connectedness.Bundle07
public import TopologyByExample.Theorems.Connectedness.Bundle12
public import TopologyByExample.Theorems.DomainTheory.Bundle04
public import TopologyByExample.Theorems.General.Bundle03
public import TopologyByExample.Theorems.General.Bundle14
import TopologyByExample.Theorems.General.Bundle21
public import TopologyByExample.Theorems.LocalHomotopy
import all TopologyByExample.Theorems.LocalHomotopy
public import TopologyByExample.Theorems.OrderAndOrdinal.Bundle06
import all TopologyByExample.Theorems.Polish.Bundle01
import TopologyByExample.Theorems.Polish.Bundle03
public import TopologyByExample.Theorems.Polish.Bundle18
public import TopologyByExample.Theorems.PolishSpacesAtlasV3
import all TopologyByExample.Theorems.PolishSpacesAtlasV3
public import TopologyByExample.Theorems.Separation.Bundle04
import TopologyByExample.Theorems.T1BiconnectedTPD

/-!
# `TopologyByExample.Theorems.AlgebraicTopology.Bundle03`

Consolidated from 7 module(s) to reduce build overhead.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/
-- Source: TopologyByExample.Theorems.HomotopyMoreCross
section _Consolidated_001

/-!
# Detecting nontrivial paths by open covers

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Topology Set Filter TopologicalSpace Function
open scoped unitInterval

namespace TopologyByExample.HomotopyMore

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- Two paths crossing a separated overlap in different pieces cannot be homotopic. -/
theorem obstruct {x y : X} {U V L R : Set X} (hu : IsOpen U) (hv : IsOpen V)
    (hl : IsOpen L) (hr : IsOpen R) (hc : ∀ z, z ∈ U ∨ z ∈ V)
    (hd : Disjoint L R) (hs : U ∩ V ⊆ L ∪ R) (hx : x ∈ L) (hy : y ∈ R)
    (p q : Path x y) (hp : ∀ t, p t ∈ U) (hq : ∀ t, q t ∈ V) : ¬p.Homotopic q := by
  rintro ⟨F⟩
  let A := {z : I × I | z.1 = 0} ∪ F ⁻¹' Vᶜ
  let B := {z : I × I | z.1 = 1} ∪ F ⁻¹' Uᶜ
  have ha : IsClosed A := (isClosed_eq continuous_fst continuous_const).union
    (hv.isClosed_compl.preimage F.continuous)
  have hb : IsClosed B := (isClosed_eq continuous_fst continuous_const).union
    (hu.isClosed_compl.preimage F.continuous)
  have hd' : Disjoint A B := by
    apply disjoint_left.mpr
    rintro ⟨t, u⟩ (ht | ht) (he | he)
    · exact zero_ne_one ((show t = 0 from ht).symm.trans he)
    · change t = 0 at ht
      subst t
      exact he (by simpa using hp u)
    · change t = 1 at he
      subst t
      exact ht (by simpa using hq u)
    · exact (hc (F (t,u))).elim he ht
  obtain ⟨f, hf, hf', _⟩ := exists_continuous_zero_one_of_isClosed ha hb hd'
  let K := {z | f z = 1/2}
  have hk : IsClosed K := isClosed_eq f.continuous continuous_const
  have hk' : K ⊆ (F ⁻¹' L) ∪ (F ⁻¹' R) := by
    intro z hz
    change f z = 1/2 at hz
    apply hs
    constructor
    · by_contra h
      have : f z = 1 := hf' (.inr h)
      linarith
    · by_contra h
      have : f z = 0 := hf (.inr h)
      linarith
  let C := {z : I × I | z.2 = 0} ∪ (K \ F ⁻¹' R)
  let D := {z : I × I | z.2 = 1} ∪ (K \ F ⁻¹' L)
  have hC : IsClosed C := (isClosed_eq continuous_snd continuous_const).union
    (hk.sdiff (hr.preimage F.continuous))
  have hD : IsClosed D := (isClosed_eq continuous_snd continuous_const).union
    (hk.sdiff (hl.preimage F.continuous))
  have hCD : Disjoint C D := by
    apply disjoint_left.mpr
    rintro ⟨t, u⟩ (ht | ht) (he | he)
    · exact zero_ne_one ((show u = 0 from ht).symm.trans he)
    · change u = 0 at ht
      subst u
      exact he.2 (by simpa using hx)
    · change u = 1 at he
      subst u
      exact ht.2 (by simpa using hy)
    exact (hk' ht.1).elim he.2 ht.2
  obtain ⟨g, hg, hg', _⟩ := exists_continuous_zero_one_of_isClosed hC hD hCD
  let G : C(I × I, ℂ) :=
    ⟨fun z ↦ ⟨f z - 1/2, g z - 1/2⟩, Complex.equivRealProdCLM.symm.continuous.comp
      ((f.continuous.sub continuous_const).prodMk (g.continuous.sub continuous_const))⟩
  obtain ⟨z, hz⟩ := RectangleIVT.exists_zero_of_strict_boundary_signs G
    (fun t ↦ by change f _ - 1/2 < 0; rw [show f (0,t) = 0 from hf (.inl rfl)]; norm_num)
    (fun t ↦ by change 0 < f _ - 1/2; rw [show f (1,t) = 1 from hf' (.inl rfl)]; norm_num)
    (fun t ↦ by change g _ - 1/2 < 0; rw [show g (t,0) = 0 from hg (.inl rfl)]; norm_num)
    (fun t ↦ by change 0 < g _ - 1/2; rw [show g (t,1) = 1 from hg' (.inl rfl)]; norm_num)
  have hz' : z ∈ K := sub_eq_zero.mp (congrArg Complex.re hz)
  have hz'' : g z = 1/2 := sub_eq_zero.mp (congrArg Complex.im hz)
  rcases hk' hz' with h | h
  · have : g z = 0 := hg (.inr ⟨hz', disjoint_left.mp hd h⟩)
    linarith
  · have : g z = 1 := hg' (.inr ⟨hz', disjoint_left.mp hd.symm h⟩)
    linarith

private theorem splitCover {x y : X} {U V L R : Set X} (hu : IsOpen U) (hv : IsOpen V)
    (hl : IsOpen L) (hr : IsOpen R) (hc : ∀ z, z ∈ U ∨ z ∈ V)
    (hd : Disjoint L R) (hs : U ∩ V ⊆ L ∪ R) (hx : x ∈ L) (hy : y ∈ R)
    (hp : JoinedIn U x y) (hq : JoinedIn V x y) : ¬SimplyConnectedSpace X := by
  intro h
  obtain ⟨p, hp⟩ := hp
  obtain ⟨q, hq⟩ := hq
  exact obstruct hu hv hl hr hc hd hs hx hy p q hp hq (SimplyConnectedSpace.paths_homotopic p q)

private theorem splitAt {x y : X} {U V : Set X} {f : X → ℝ} (hf : Continuous f)
    (hu : IsOpen U) (hv : IsOpen V) (hc : ∀ z, z ∈ U ∨ z ∈ V)
    (hs : ∀ z ∈ U ∩ V, f z ≠ 0) (hx : f x < 0) (hy : 0 < f y)
    (hp : JoinedIn U x y) (hq : JoinedIn V x y) : ¬SimplyConnectedSpace X :=
  splitCover hu hv (isOpen_Iio.preimage hf) (isOpen_Ioi.preimage hf) hc
    (disjoint_left.mpr fun _ h k ↦ (lt_asymm h k)) (fun z hz ↦ (hs z hz).lt_or_gt)
    hx hy hp hq

private theorem sheets [T1Space X] {f : X → ℝ} (hf : Continuous f)
    (i j : ℝ → X) (hi : Continuous i) (hj : Continuous j) (ho : IsOpen (range i))
    (hfi : LeftInverse f i) (hfj : LeftInverse f j) (hne : i 0 ≠ j 0)
    (he : ∀ t ≠ 0, i t = j t) : ¬SimplyConnectedSpace X := by
  refine splitAt (x := i (-1)) (y := i 1) hf ho
    (isClosed_singleton (x := i 0)).isOpen_compl
    (fun z ↦ (em (z = i 0)).imp_left fun h ↦ ⟨0, h.symm⟩) ?_
    ((hfi _).trans_lt (by norm_num)) ((hfi _).symm ▸ one_pos)
    ((isPathConnected_range hi).joinedIn _ (mem_range_self _) _ (mem_range_self _)) ?_
  · rintro _ ⟨⟨t, rfl⟩, h⟩ ht
    exact h (congrArg i ((hfi t).symm.trans ht))
  · rw [he _ (by norm_num : (-1 : ℝ) ≠ 0), he _ one_ne_zero]
    refine ((isPathConnected_range hj).joinedIn _ (mem_range_self _) _ (mem_range_self _)).mono ?_
    rintro _ ⟨t, rfl⟩ h
    have ht := (hfj t).symm.trans ((congrArg f (show j t = i 0 from h)).trans (hfi 0))
    exact hne (by rw [ht] at h; exact Eq.symm h)

open WithOrigins in
/-- Paths between opposite sides can use distinct origins. -/
theorem lines {J : Type*} [Nontrivial J] : ¬SimplyConnectedSpace (LineWithOrigins J) := by
  obtain ⟨i, j, hn⟩ := exists_pair_ne J
  exact sheets continuous_proj (chart i) (chart j) (continuous_chart _) (continuous_chart _)
    (isOpen_range_chart _) (fun _ ↦ rfl) (fun _ ↦ rfl)
    (fun h ↦ hn ((mk_eq_mk_iff.mp h).2 rfl)) (fun _ h ↦ mk_eq_mk_of_ne h _ _)

open EverywhereDoubledLine in
/-- Separate the lower line from the complement of one lower point. -/
theorem doubled : ¬SimplyConnectedSpace EverywhereDoubledLine := by
  have := t1Space
  refine sheets continuous_coord (chart (pt 0 false)) (chart (pt 0 true))
    (continuous_chart _) (continuous_chart _) (isOpenEmbedding_chart _).isOpen_range
    (coord_chart _) (coord_chart _) ?_ ?_
  · simp [chart_pt_false, show chart (pt 0 true) 0 = pt 0 true from chart_coord _, pt_injective]
  intro t h
  rw [chart_pt_false, chart_of_ne (show t ≠ coord (pt 0 true) from h)]

open Pseudocircle in
/-- The two minimal neighbourhoods meet in two isolated points. -/
theorem pseudo : ¬SimplyConnectedSpace Pseudocircle := by
  have h (a : Pseudocircle) (ha : IsLow a) : JoinedIn (Ici a) b₀ b₁ := by
    have h' (b : Pseudocircle) (hb : ¬IsLow b) : JoinedIn (Ici a) b a := by
      have hle := le_def.mpr (show a = b ∨ _ from .inr ⟨ha, hb⟩)
      exact (specializes_iff_forall_open.mpr fun _ ho hx ↦ (isOpen_iff.mp ho) hle hx).joinedIn
        hle self_mem_Ici
    exact (h' _ (by simp [IsLow])).trans (h' _ (by simp [IsLow])).symm
  have ho (a : Pseudocircle) : IsOpen (Ici a) := isOpen_iff.mpr (IsUpperSet.Ici a)
  refine splitCover (ho a₀) (ho a₁) (ho b₀) (ho b₁) ?_ ?_ ?_ self_mem_Ici self_mem_Ici
    (h _ trivial) (h _ trivial)
  · intro z; cases z <;> decide
  · apply disjoint_left.mpr
    intro z; cases z <;> simp [Pseudocircle.le_def, IsLow]
  intro z; cases z <;> decide

open Butterfly in
/-- The two wings can be joined through the vertex or in the upper half-plane. -/
theorem butterfly : ¬SimplyConnectedSpace Butterfly := by
  let a := ofPlane (-1,1)
  let b := ofPlane (1,1)
  let U := insert (axisPt 0) (wings 0 2)
  let V := ({axisPt 0} : Set Butterfly)ᶜ
  have ha : toPlane a = (-1,1) := toPlane_ofPlane (by norm_num)
  have hb : toPlane b = (1,1) := toPlane_ofPlane (by norm_num)
  refine splitAt (x := a) (y := b) continuous_toPlane.fst
    (show IsOpen U from isOpen_insert_wings _ (by norm_num))
    (show IsOpen V from isClosed_singleton.isOpen_compl)
    (fun z ↦ (em (z = axisPt 0)).imp_left fun h ↦ .inl h) ?_
    (by simp [ha]) (by simp [hb]) ?_ ?_
  · rintro z ⟨h, hv⟩
    simpa using (fst_ne_of_mem_wings (h.resolve_left hv)).ne'
  · refine (isPathConnected_insert_wings 0 2).joinedIn _ (.inr ?_) _ (.inr ?_)
    · norm_num [wings, ha]
    norm_num [wings, hb]
  · refine (isPathConnected_upper.joinedIn a ⟨(-1,1), by norm_num, rfl⟩ b
      ⟨(1,1), by norm_num, rfl⟩).mono ?_
    rintro _ ⟨q, hq, rfl⟩ he
    have ht := congrArg toPlane (show ofPlane q = axisPt 0 from he)
    rw [toPlane_ofPlane (show 0 < q.2 from hq).le, toPlane_axisPt] at ht
    exact (show 0 < q.2 from hq).ne' (congrArg Prod.snd ht)

/-- There is a nontrivial loop based at every point of the circle. -/
theorem badLoop (x : Circle) :
    ∃ p : Path x x, ¬p.Homotopic (.refl x) := by
  obtain ⟨e⟩ := Circle.nonempty_fundamentalGroup_mulEquiv_int x
  by_contra! h
  have he (a b : FundamentalGroup Circle x) : a = b := by
    suffices a.toPath = b.toPath from congrArg FundamentalGroup.fromPath this
    exact Path.Homotopic.Quotient.ind (motive := fun u ↦ u = b.toPath)
      (fun p ↦ Path.Homotopic.Quotient.ind (motive := fun v ↦ .mk p = v)
        (fun q ↦ Path.Homotopic.Quotient.eq.mpr ((h p).trans (h q).symm)) _) _
  exact (zero_ne_one : (0 : ℤ) ≠ 1) (Multiplicative.ofAdd.injective (e.symm.injective
    (he (e.symm (.ofAdd 0)) (e.symm (.ofAdd 1)))))

private theorem retractCircle (i : C(Circle, X)) (r : C(X, Circle)) (h : LeftInverse r i) :
    ¬SimplyConnectedSpace X := by
  intro _
  obtain ⟨p, hp⟩ := badLoop 1
  exact hp (LocalHomotopy.loop_map (p.map i.continuous) p r (h _).symm
    (SimplyConnectedSpace.paths_homotopic _ _) fun t ↦ (h _).symm)

open WheelWithoutHub in
/-- The rim is a circle retract. -/
theorem wheel : ¬SimplyConnectedSpace WheelWithoutHub :=
  retractCircle ⟨rim, continuous_rim⟩ ⟨direction, continuous_direction⟩
    fun u ↦ direction_radius u _

open WithOrigins in
/-- Use either sheet as a section. -/
theorem doubleCircle : ¬SimplyConnectedSpace CircleTwoOrigins :=
  retractCircle ⟨chart false, continuous_chart _⟩ ⟨proj, continuous_proj⟩ (fun _ ↦ rfl)

/-- The first two peaks bound a circle retract. -/
theorem extended : ¬SimplyConnectedSpace ExtendedTopologistsSineCurve := by
  obtain ⟨i, r, h⟩ := PolishSpaces.extendedSineCurve_exists_circle_retract
  exact retractCircle i r h


open Earring in
/-- The two halves of each small circle give a nontrivial loop. -/
theorem earring : ¬LocalHomotopy.SemiSimple HawaiianEarring := by
  let a : HawaiianEarring := ⟨(0,0), zero_mem_earring⟩
  intro h
  obtain ⟨S, hs, hh⟩ := h a
  rw [nhds_subtype, mem_comap] at hs
  obtain ⟨T, ht, he⟩ := hs
  obtain ⟨n, hn⟩ := (eventually_circle_subset ht).exists
  let r := radius n
  have hr : 0 < r := radius_pos n
  obtain ⟨c, ⟨hc, hc'⟩, hmiss⟩ := dense_iff_inter_open.mp
    ((countable_range (fun m ↦ 2 * radius m)).dense_compl ℝ) _
    isOpen_Ioo (nonempty_Ioo.mpr (show 0 < 2*r by positivity))
  have hm (z : HawaiianEarring) (hz : z.val.1 = c) : z.val.2 ≠ 0 := by
    intro hy
    obtain ⟨m, h⟩ := mem_iUnion.mp z.property
    have he := mem_circle_iff.mp h
    rw [hz, hy] at he
    exact hmiss ⟨m, (mul_right_cancel₀ hc.ne' (show 2 * radius m * c = c*c by nlinarith))⟩
  have hb : (2*r, (0 : ℝ)) ∈ circle n := mem_circle_iff.mpr (by
    change (2*r)^2 + (0 : ℝ)^2 = 2*r*(2*r)
    ring)
  let b : HawaiianEarring := ⟨_, mem_iUnion.mpr ⟨n, hb⟩⟩
  have paths (s : ℝ) (hs : s = 1 ∨ s = -1) :
      ∃ p : Path a b, (∀ t, p t ∈ S) ∧ ∀ t, 0 ≤ s * (p t).val.2 := by
    let x (t : I) := 2 * r * t.val
    have hx (t : I) : x t ∈ Icc 0 (2 * r) :=
      ⟨mul_nonneg (by positivity) t.property.1, mul_le_of_le_one_right (by positivity)
        t.property.2⟩
    have ha (t) : arc r s (x t) ∈ circle n := arc_mem_circle hs (hx t)
    let p (t : I) : HawaiianEarring := ⟨_, mem_iUnion.mpr ⟨n, ha t⟩⟩
    have hp : Continuous p :=
      ((continuous_arc r s).comp (continuous_const.mul continuous_subtypeVal)).subtype_mk _
    have hp0 : p 0 = a := Subtype.ext (by simp [p, x, a, r, arc_zero])
    have hp1 : p 1 = b := Subtype.ext (by
      simp [p, x, b, arc, r, show 2 * radius n * (2 * radius n) - (2 * radius n)^2 = 0 by ring])
    refine ⟨⟨⟨p, hp⟩, hp0, hp1⟩, fun t ↦ he (hn (ha t)), fun t ↦ ?_⟩
    change 0 ≤ s * (s * Real.sqrt _)
    rw [← mul_assoc]
    exact mul_nonneg (mul_self_nonneg _) (Real.sqrt_nonneg _)
  obtain ⟨p, hp, hp'⟩ := paths 1 (.inl rfl)
  obtain ⟨q, hq, hq'⟩ := paths (-1) (.inr rfl)
  have hcontr := hh (p.trans q.symm) (by
    intro t; rw [Path.trans_apply]; split
    · apply hp
    exact hq _)
  have hhom : p.Homotopic q :=
    (Path.Homotopic.trans_refl p).symm.trans
      (((Path.Homotopic.refl p).hcomp (Path.Homotopic.symm_trans q).symm).trans
        ((Path.Homotopic.trans_assoc p q.symm q).symm.trans
          ((hcontr.hcomp (Path.Homotopic.refl q)).trans (Path.Homotopic.refl_trans q))))
  have hx : Continuous fun z : HawaiianEarring ↦ z.val.1 := continuous_subtypeVal.fst
  have hy : Continuous fun z : HawaiianEarring ↦ z.val.2 := continuous_subtypeVal.snd
  have ho := (isClosed_singleton (x := c)).isOpen_compl.preimage hx
  refine obstruct (ho.union (isOpen_lt (continuous_const (y := (0 : ℝ))) hy))
    (ho.union (isOpen_lt hy (continuous_const (y := (0 : ℝ)))))
    (isOpen_Iio.preimage hx) (isOpen_Ioi.preimage hx) ?_
    (disjoint_left.mpr fun _ h k ↦ lt_asymm h k) ?_ (show a.val.1 < c from hc)
    (show c < b.val.1 from hc') p q ?_ ?_ hhom
  · intro z
    by_cases h : z.val.1 = c
    · rcases (hm z h).lt_or_gt with h | h
      · exact .inr (.inr h)
      exact .inl (.inr h)
    exact .inl (.inl h)
  · rintro z ⟨ha, hb⟩
    apply Ne.lt_or_gt
    intro h
    exact lt_asymm (ha.resolve_left (fun he ↦ he h)) (hb.resolve_left (fun he ↦ he h))
  · intro t
    by_cases h : (p t).val.1 = c
    · exact .inr (lt_of_le_of_ne (by simpa using hp' t) (hm _ h).symm)
    exact .inl h
  · intro t
    by_cases h : (q t).val.1 = c
    · exact .inr (lt_of_le_of_ne (by simpa using hq' t) (hm _ h))
    exact .inl h

end TopologyByExample.HomotopyMore

end

end _Consolidated_001

-- Source: TopologyByExample.Theorems.HomotopyMoreLocal
section _Consolidated_002

/-!
# Semilocal simple connectedness and the Warsaw circle

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Topology Set Filter TopologicalSpace Function
open scoped unitInterval

namespace TopologyByExample.HomotopyMore

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

attribute [local instance] UnitInterval.pathConnectedSpace

private theorem scalar {x : X} (p : Path x x) {f : range p → ℝ}
    (hc : Continuous f) (hi : Injective f) : p.Homotopic (.refl x) := by
  have : CompactSpace (range p) := isCompact_iff_compactSpace.mp (isCompact_range p.continuous)
  have : PathConnectedSpace (range p) := isPathConnected_iff_pathConnectedSpace.mp
    (isPathConnected_range p.continuous)
  have h := (hc.isClosedEmbedding hi).isEmbedding.toHomeomorph
  exact inside (s := range p) p (h.contractibleSpace_iff.mpr
    ((isPreconnected_range hc).convex.contractibleSpace (range_nonempty _))) mem_range_self

private theorem project {x : X} (p : Path x x) {f : X → ℝ}
    (hc : Continuous f) (hi : ∀ s t, f (p s) = f (p t) → p s = p t) :
    p.Homotopic (.refl x) := by
  apply scalar p (hc.comp continuous_subtypeVal)
  rintro ⟨_, ⟨s, rfl⟩⟩ ⟨_, ⟨t, rfl⟩⟩ he
  exact Subtype.ext (hi s t he)

private theorem joinedAt {x : X} (p : Path x x) (t : I) : Joined x (p t) := by
  simpa only [p.source] using (PathConnectedSpace.joined (0 : I) t).map p.continuous

private theorem constant {x : X} (p : Path x x) (h : ∀ t, p t = x) :
    p.Homotopic (.refl x) := by
  have he : p = .refl x := Path.ext (funext h)
  rw [he]

open LocalHomotopy

/-- The compact first projection of a loop is finite and connected. -/
theorem cocountable : SemiSimple (CocountableTopology ℝ × WithTopology Bool ⊤) := by
  intro x
  refine ⟨univ, univ_mem, fun p _ ↦ ?_⟩
  let S : Set (CocountableTopology ℝ × WithTopology Bool ⊤) := {x.1} ×ˢ univ
  have ht := CocountableTopology.isCompact_iff_finite.mp (isCompact_range p.continuous.fst)
  have he : ∀ t, (p t).1 = x.1 := by
    let T := {t : I | (p t).1 = x.1}
    have hc : IsClopen T := by
      refine ⟨isClosed_singleton.preimage p.continuous.fst, isClosed_compl_iff.mp ?_⟩
      have h : Tᶜ = (fun t ↦ (p t).1) ⁻¹' (range (fun t ↦ (p t).1) \ {x.1}) :=
        Set.ext fun t ↦ ⟨fun h ↦ ⟨mem_range_self t, h⟩, fun h ↦ h.2⟩
      rw [h]
      exact (ht.sdiff (t := {x.1})).isClosed.preimage p.continuous.fst
    exact fun t ↦ (show t ∈ T from (hc.eq_univ ⟨0, by simp [T]⟩).symm ▸ mem_univ t)
  have hh : HasFocalPoint S := by
    refine ⟨⟨⟨x, rfl, mem_univ _⟩, fun y ↦ IsInducing.subtypeVal.specializes_iff.mp ?_⟩⟩
    have hu : y.val.1 = x.1 := y.property.1
    have hi : IndiscreteTopology (WithTopology Bool ⊤) := inferInstance
    exact (show y.val.1 ⤳ x.1 by rw [hu]).prod
      (show y.val.2 ⤳ x.2 from specializes_iff_forall_open.mpr (by
        intro U ho hx
        rcases (IndiscreteTopology.isOpen_iff _).mp ho with rfl | rfl
        · exact hx.elim
        exact mem_univ _))
  refine inside (s := S) p HasFocalPoint.contractible fun t ↦ ⟨?_, mem_univ _⟩
  exact he t

/-- A closed upper ray in a single sheet is a contractible neighbourhood. -/
theorem rightProduct : SemiSimple (WithUpper ℝ × WithDiscreteTopology ℝ) := by
  intro x
  obtain ⟨a, ha⟩ : ∃ a : WithUpper ℝ, a < x.1 := exists_lt (show ℝ from x.1)
  let S := Ici a ×ˢ ({x.2} : Set (WithDiscreteTopology ℝ))
  have h : HasFocalPoint S := by
    refine ⟨⟨⟨(a,x.2), self_mem_Ici, rfl⟩, fun y ↦ IsInducing.subtypeVal.specializes_iff.mp ?_⟩⟩
    exact (IsUpper.specializes_iff.mpr (show a ≤ y.val.1 from y.property.1)).prod
      (show y.val.2 ⤳ x.2 by rw [show y.val.2 = x.2 from y.property.2])
  refine ⟨S, ?_, fun p hp ↦ inside (s := S) p HasFocalPoint.contractible hp⟩
  exact prod_mem_nhds (mem_of_superset (isOpen_Ioi.mem_nhds ha) Ioi_subset_Ici_self)
    ((isOpen_discrete _).mem_nhds rfl)

open AlexandroffPlank in
/-- A loop stays over one ordinal, where its second coordinate separates points. -/
theorem plank : SemiSimple AlexandroffPlank := by
  intro x
  refine ⟨univ, univ_mem, fun p _ ↦ ?_⟩
  have := totallyDisconnectedSpace_onePoint
  have h := isTotallyDisconnected_of_totallyDisconnectedSpace _
    _ (Subset.refl _) (isPreconnected_range (continuous_toP.comp p.continuous).fst)
  apply project p (continuous_subtypeVal.comp continuous_toP.snd)
  intro s t he
  exact (show Injective toP from fun _ _ h ↦ h) (Prod.ext
    (h (mem_range_self s) (mem_range_self t)) (Subtype.ext he))

open RealsCocountablePoint in
/-- The added point is separated from the open real subspace by paths. -/
theorem added : SemiSimple RealsCocountablePoint := by
  intro x
  refine ⟨univ, univ_mem, fun p _ ↦ ?_⟩
  rcases eq_infty_or_exists x with rfl | ⟨r, rfl⟩
  · apply constant p
    intro t
    rcases eq_infty_or_exists (p t) with h | ⟨r, h⟩
    · exact h
    exact (infty_notMem_range (Joined.mem_of_isOpen_of_isSeqClosed isOpen_range_ofReal
      isSeqClosed_range_ofReal (joinedAt p t).symm ⟨r,h.symm⟩)).elim
  · exact inside (s := range ofReal) p
      (isOpenEmbedding_ofReal.isEmbedding.toHomeomorph.contractibleSpace_iff.mp inferInstance)
      fun t ↦ Joined.mem_of_isOpen_of_isSeqClosed isOpen_range_ofReal isSeqClosed_range_ofReal
        (joinedAt p t) (mem_range_self r)

open SineCurves in
private theorem sineLoop {S : Set (ℝ × ℝ)} {x : S} (p : Path x x)
    (hz : ∀ y ∈ S, 0 ≤ y.1) (hg : ∀ y ∈ S, 0 < y.1 → y ∈ SineCurves.graph)
    (hj : ∀ y : S, Joined x y → (x.val.1 = 0 ↔ y.val.1 = 0)) :
    p.Homotopic (.refl x) := by
  by_cases h : x.val.1 = 0
  · apply project p continuous_subtypeVal.snd
    intro s t he
    exact Subtype.ext (Prod.ext (((hj _ (joinedAt p s)).mp h).trans
      ((hj _ (joinedAt p t)).mp h).symm) he)
  have he (t) := (of_mem_graph (hg _ (p t).property (lt_of_le_of_ne
    (hz _ (p t).property) (fun e ↦ h ((hj _ (joinedAt p t)).mpr e.symm))))).2
  apply project p continuous_subtypeVal.fst
  intro s t hx
  change (p s).val.1 = (p t).val.1 at hx
  exact Subtype.ext (Prod.ext hx (by rw [he, he, hx]))

open TopologistsSineCurve in
/-- A loop lies in the graph or at the origin. -/
theorem sine : SemiSimple TopologistsSineCurve := fun x ↦ ⟨univ, univ_mem,
  fun p _ ↦ sineLoop p (fun _ ↦ fst_nonneg) (fun _ ↦ mem_graph_of_pos)
    (fun y ↦ (joined_iff x y).mp)⟩

open ClosedTopologistsSineCurve in
/-- A loop lies in the graph or on the limit segment. -/
theorem closedSine : SemiSimple ClosedTopologistsSineCurve := fun x ↦ ⟨univ, univ_mem,
  fun p _ ↦ sineLoop p (fun _ ↦ fst_nonneg) (fun _ ↦ mem_graph_of_pos)
    (fun y ↦ (joined_iff x y).mp)⟩

open AlexandroffDuplicate in
/-- The isolated outer points cannot occur in a loop on the inner circle. -/
theorem concentric : SemiSimple ConcentricCircles := by
  intro x
  induction x using AlexandroffDuplicate.induction with
  | outer z =>
    exact ⟨_, (isOpen_singleton_outer z).mem_nhds rfl, fun p hp ↦ constant p hp⟩
  | inner z =>
    obtain ⟨e⟩ := Circle.nonempty_onePoint_real_homeomorph
    let g : ℝ → Circle := ((Homeomorph.mulLeft (z / e (0 : ℝ))) ∘ e) ∘ OnePoint.some
    have hg : IsOpenEmbedding g := ((Homeomorph.mulLeft _).isOpenEmbedding.comp
      e.isOpenEmbedding).comp OnePoint.isOpenEmbedding_coe
    have hi : IsEmbedding (inner : Circle → ConcentricCircles) :=
      IsEmbedding.of_comp continuous_inner AlexandroffDuplicate.continuous_fst IsEmbedding.id
    have hz : z ∈ range g := ⟨0, by simp [g]⟩
    refine ⟨_, (isOpen_fst_preimage hg.isOpen_range).mem_nhds (show fst (inner z) ∈ _ from hz),
      fun p hp ↦ inside (s := range (inner ∘ g)) p
        ((hi.comp hg.isEmbedding).toHomeomorph.contractibleSpace_iff.mp inferInstance)
        (fun t ↦ ?_)⟩
    have ht := hp t
    change fst (p t) ∈ range g at ht
    obtain ⟨r, hr⟩ := ht
    refine ⟨r, ?_⟩
    simp only [comp_apply, hr]
    generalize he : p t = q
    induction q using AlexandroffDuplicate.induction with
    | inner => rfl
    | outer w =>
      have hc := ((isClopen_singleton_outer w).preimage p.continuous).eq_univ ⟨t, he⟩
      have h : p 0 = outer w := (show 0 ∈ p ⁻¹' {outer w} from hc.symm ▸ mem_univ _)
      exact (inner_ne_outer _ _ (p.source.symm.trans h)).elim

open Broom in
/-- Near the origin use the star of bristles. Elsewhere the slope of
a path stays constant. -/
theorem broom : SemiSimple InfiniteBroom := by
  intro x
  by_cases h : x.val.1 < 1/2
  · have hs : StarConvex ℝ (0 : ℝ × ℝ) bristles := by
      intro y hy a b ha hb hab
      obtain ⟨n, ⟨h1,h2⟩, h3⟩ := mem_bristles.mp hy
      rw [smul_zero, zero_add]
      exact mem_bristles.mpr ⟨n, ⟨mul_nonneg hb h1, (mul_le_of_le_one_right hb h2).trans
        (by linarith)⟩, by simp [h3, mul_assoc]⟩
    let S := (Subtype.val : InfiniteBroom → ℝ × ℝ) ⁻¹' bristles
    have he : Subtype.val '' S = bristles := by
      exact Subset.antisymm (image_preimage_subset _ _) fun y hy ↦
        ⟨⟨y, .inl hy⟩, hy, rfl⟩
    have hc : ContractibleSpace S :=
      (IsEmbedding.subtypeVal.homeomorphImage S).contractibleSpace_iff.mpr
        (he.symm ▸ hs.contractibleSpace ⟨_, zero_mem_bristles⟩)
    refine ⟨S, mem_of_superset ((isOpen_lt (continuous_subtypeVal.fst)
      continuous_const).mem_nhds h) ?_, fun p hp ↦ inside p hc hp⟩
    intro y hy
    exact y.property.resolve_right fun h' ↦ (show y.val.1 < 1/2 from hy).not_ge h'.1.1.le
  · refine ⟨_, (isOpen_lt continuous_const continuous_subtypeVal.fst).mem_nhds
      (show 0 < x.val.1 by linarith), fun p hp ↦ ?_⟩
    have ho (t) : 0 < (p t).val.1 := hp t
    let s (t) := (p t).val.2 / (p t).val.1
    have hs : Continuous s := (continuous_subtypeVal.comp p.continuous).snd.div
      (continuous_subtypeVal.comp p.continuous).fst (fun t ↦ (ho t).ne')
    have ht : (range s).Countable := by
      refine ((countable_range (fun n : ℕ ↦ 1 / ((n : ℝ) + 1))).insert 0).mono ?_
      rintro _ ⟨t, rfl⟩
      rcases (p t).property with h | h
      · obtain ⟨n, _, he⟩ := mem_bristles.mp h
        exact .inr ⟨n, by simp [s, he, (ho t).ne']⟩
      exact .inl (by simp [s, show (p t).val.2 = 0 from h.2])
    have he := ht.isTotallyDisconnected _ (Subset.refl _) (isPreconnected_range hs)
    apply project p continuous_subtypeVal.fst
    intro a b h
    change (p a).val.1 = (p b).val.1 at h
    have hz := he (mem_range_self a) (mem_range_self b)
    unfold s at hz
    rw [h] at hz
    exact Subtype.ext (Prod.ext h ((div_left_inj₀ (ho b).ne').mp hz))

open NestedRectangles

private noncomputable def level (p : NestedRectangles) : ℝ :=
  max |p.val.1| (|p.val.2| / (|p.val.2| + 1))

private theorem cont_level : Continuous level :=
  continuous_subtypeVal.fst.abs.max (continuous_subtypeVal.snd.abs.div
    (continuous_subtypeVal.snd.abs.add continuous_const) fun _ ↦ by positivity)

private theorem levels (p : NestedRectangles) : level p ∈ widths := by
  have hp := (Set.ext_iff.mp nestedRectangles_eq p.val).mp p.property
  simp only [mem_union, mem_ofPred_eq] at hp
  rcases hp with ⟨hx, hy⟩ | ⟨⟨n, hn⟩, hy⟩
  · unfold level
    rw [max_eq_left ((div_le_iff₀ (show 0 < |p.val.2|+1 by positivity)).mpr (by nlinarith))]
    exact hx
  · unfold level
    rw [max_eq_right ((le_div_iff₀ (show 0 < |p.val.2|+1 by positivity)).mpr hy), ← hn]
    exact .inr ⟨n, by unfold halfWidth; ring⟩

private theorem corner {a b c d r : ℝ} (hab : max |a| |b| = r) (hcd : max |c| |d| = r)
    (ha : -r < a) (hb : -r < b) (hc : -r < c) (hd : -r < d) (he : a - b = c - d) :
    a = c ∧ b = d := by
  have h (x y : ℝ) (hx : -r < x) (hy : -r < y) (hz : max |x| |y| = r) :
      max x y = r := by
    rw [abs_eq_max_neg, abs_eq_max_neg] at hz
    exact le_antisymm (max_le ((le_max_left x (-x)).trans ((le_max_left _ _).trans hz.le))
      ((le_max_left y (-y)).trans ((le_max_right _ _).trans hz.le)))
      (le_of_not_gt (fun h ↦ by
        have := max_lt (max_lt (max_lt_iff.mp h).1 (by linarith : -x < r))
          (max_lt (max_lt_iff.mp h).2 (by linarith : -y < r))
        exact this.ne hz))
  have h₁ := h a b ha hb hab
  have h₂ := h c d hc hd hcd
  rcases max_choice a b with h₃ | h₃ <;> rcases max_choice c d with h₄ | h₄ <;>
    constructor <;> linarith [le_max_left a b, le_max_right a b, le_max_left c d, le_max_right c d]

/-- Compress the vertical coordinate to make the rectangles squares.
A loop in a small neighbourhood sees just two adjacent sides of one square. -/
theorem nested : SemiSimple NestedRectangles := by
  intro x
  let y (t : ℝ) := t / (|t| + 1)
  have hy : Continuous y := continuous_id.div (continuous_abs.add continuous_const)
    (fun t ↦ by positivity)
  have he (t : ℝ) : |y t| = |t| / (|t|+1) := by
    rw [show y t = _ from rfl, abs_div, abs_of_pos (show 0 < |t| + 1 by positivity)]
  have hi : Injective y := by
    intro a b h
    have h' := congrArg abs h
    rw [he, he] at h'
    have heq : |a| = |b| := by
      have := (div_eq_div_iff (by positivity) (by positivity)).mp h'
      nlinarith
    unfold y at h
    rw [heq] at h
    exact (div_left_inj₀ (by positivity)).mp h
  have hp : 0 < level x := by
    rcases levels x with h | ⟨n, h⟩
    · exact h.symm ▸ one_pos
    exact h ▸ halfWidth_pos n
  have flip (a : ℝ) : ∃ b : ℝ, |b| = 1 ∧ 0 ≤ b*a := by
    rcases le_total 0 a with h | h
    · exact ⟨1, by simp, by simpa⟩
    exact ⟨-1, by simp, by simpa⟩
  obtain ⟨s, hs, hs'⟩ := flip x.val.1
  obtain ⟨t, ht, ht'⟩ := flip (y x.val.2)
  let A (z : NestedRectangles) := s * z.val.1
  let B (z : NestedRectangles) := t * y z.val.2
  have ha : Continuous A := continuous_const.mul continuous_subtypeVal.fst
  have hb : Continuous B := continuous_const.mul (hy.comp continuous_subtypeVal.snd)
  refine ⟨_, ((isOpen_lt cont_level.neg ha).inter (isOpen_lt cont_level.neg hb)).mem_nhds
    (show -level x < A x ∧ -level x < B x from ⟨by exact (neg_lt_zero.mpr hp).trans_le hs',
      (neg_lt_zero.mpr hp).trans_le ht'⟩), fun p h ↦ ?_⟩
  have hl := countable_widths.isTotallyDisconnected _ (range_subset_iff.mpr
    fun u ↦ levels (p u)) (isPreconnected_range (cont_level.comp p.continuous))
  have hm (u) : max |A (p u)| |B (p u)| = level (p u) := by
    simp [A,B,abs_mul,hs,ht,he,level]
  apply project p (ha.sub hb)
  intro u v huv
  have h' : level (p v) = level (p u) := hl (mem_range_self _) (mem_range_self _)
  have hv : -level (p u) < A (p v) ∧ -level (p u) < B (p v) := by rw [← h']; exact h v
  obtain ⟨h₁,h₂⟩ := corner (hm u) ((hm v).trans h') (h u).1 (h u).2 hv.1 hv.2 huv
  exact Subtype.ext (Prod.ext (mul_left_cancel₀ (show s ≠ 0 by intro h; simp [h] at hs) h₁)
    (hi (mul_left_cancel₀ (show t ≠ 0 by intro h; simp [h] at ht) h₂)))

open SineCurves

private def number (p : ℝ × ℝ) : ℝ := 2*p.1 + (2*p.1 - 1)*(p.2+2)

private theorem number_inj : InjOn number warsawArc := by
  rintro ⟨x,y⟩ hx ⟨u,v⟩ hu h
  simp only [warsawArc, mem_union, mem_prod, mem_singleton_iff, mem_Icc] at hx hu
  simp only [number] at h
  rcases hx with (⟨rfl,_,_⟩ | ⟨⟨_,_⟩,rfl⟩) | ⟨rfl,_,_⟩ <;>
    rcases hu with (⟨rfl,_,_⟩ | ⟨⟨_,_⟩,rfl⟩) | ⟨rfl,_,_⟩ <;>
    apply Prod.ext <;> dsimp <;> linarith

private theorem number_le {p : ℝ × ℝ} (h : p ∈ warsawArc) :
    number p ≤ 4 + Real.sin 1 := by
  obtain ⟨x,y⟩ := p
  simp only [warsawArc, mem_union, mem_prod, mem_singleton_iff, mem_Icc] at h
  rcases h with (⟨rfl,_,_⟩ | ⟨⟨_,_⟩,rfl⟩) | ⟨rfl,_,_⟩ <;>
    simp only [number] <;> linarith [Real.neg_one_le_sin 1]

private theorem number_agree {p : ℝ × ℝ} (ha : p ∈ warsawArc)
    (hg : p ∈ SineCurves.graph) : number p = 5 + Real.sin 1 - p.1 := by
  obtain ⟨⟨hx,_⟩, hy⟩ := of_mem_graph hg
  simp only [warsawArc, mem_union, mem_prod, mem_singleton_iff, mem_Icc] at ha
  have := Real.neg_one_le_sin p.1⁻¹
  rcases ha with (⟨h, _⟩ | ⟨_, h⟩) | ⟨h,_⟩
  · linarith
  · linarith
  simp only [number, hy, h, inv_one]
  ring

/-- Every loop misses a tail of the graph, so its image embeds in
the real line by parametrizing the remaining arc. -/
theorem warsaw : SimplyConnectedSpace WarsawCircle := by
  classical
  refine simply_connected_iff_loops_nullhomotopic.mpr ⟨inferInstance, fun x p ↦ ?_⟩
  obtain ⟨d, hd, _, ht⟩ := PolishSpaces.warsawCircle_path_misses_tail p.toContinuousMap
  let z (q : range p) := q.val.val
  have hz : Continuous z := continuous_subtypeVal.comp continuous_subtypeVal
  have hi : Injective z := Subtype.val_injective.comp Subtype.val_injective
  let A := z ⁻¹' warsawArc
  let B := z ⁻¹' closedSineCurve ∩ {q | d ≤ (z q).1}
  have ha : IsClosed A := (((isClosed_singleton.prod isClosed_Icc).union
    (isClosed_Icc.prod isClosed_singleton)).union
      (isClosed_singleton.prod isClosed_Icc)).preimage hz
  have hb : IsClosed B := (isClosed_closedSineCurve.preimage hz).inter
    (isClosed_le continuous_const hz.fst)
  have hg (q : range p) (h : q ∈ B) : z q ∈ SineCurves.graph := by
    refine h.1.resolve_right fun ht ↦ ?_
    exact (hd.trans_le h.2).ne' ht.1
  have he : A ∪ B = univ := by
    apply eq_univ_of_forall
    rintro ⟨_, ⟨t,rfl⟩⟩
    rcases (Set.ext_iff.mp WarsawCircle.warsawCircle_eq (p t).val).mp (p t).property with h | h
    · obtain ⟨⟨h₁,_⟩, h₂⟩ := of_mem_graph h
      have hh : -3/2 < (p t).val.2 := by rw [h₂]; linarith [Real.neg_one_le_sin (p t).val.1⁻¹]
      exact .inr ⟨.inl h, le_of_not_gt fun k ↦ ht t ⟨h₁,k,hh⟩⟩
    exact .inl h
  let f (q : range p) := if q ∈ A then number (z q) else 5 + Real.sin 1 - (z q).1
  have hb' (q) (h : q ∈ B) : f q = 5 + Real.sin 1 - (z q).1 := by
    unfold f
    split
    · exact number_agree (by assumption) (hg _ h)
    rfl
  have hf : Continuous f := by
    rw [← continuousOn_univ, ← he, continuousOn_union_iff_of_isClosed ha hb]
    exact ⟨(show Continuous fun q ↦ number (z q) by unfold number; fun_prop).continuousOn.congr
      (fun _ h ↦ ite_eq_left h), (continuous_const.sub hz.fst).continuousOn.congr hb'⟩
  have hlt (q) (h : q ∉ A) : 4 + Real.sin 1 < f q := by
    have h' := (show q ∈ A ∪ B from he.symm ▸ mem_univ _).resolve_left h
    obtain ⟨⟨_, hx⟩,hy⟩ := of_mem_graph (hg _ h')
    rw [hb' q h']
    rcases hx.lt_or_eq with hx | hx
    · linarith
    rw [hx, inv_one] at hy
    exact (h (.inr ⟨hx, by rw [hy]; exact ⟨by linarith [Real.neg_one_le_sin 1], le_rfl⟩⟩)).elim
  apply scalar p hf
  intro q r h
  by_cases hq : q ∈ A
  · rw [show f q = number (z q) from ite_eq_left hq] at h
    by_cases hr : r ∈ A
    · rw [show f r = number (z r) from ite_eq_left hr] at h
      exact hi (number_inj hq hr h)
    exact ((hlt _ hr).not_ge (h ▸ number_le hq)).elim
  by_cases hr : r ∈ A
  · rw [show f r = number (z r) from ite_eq_left hr] at h
    exact ((hlt _ hq).not_ge (h.symm ▸ number_le hr)).elim
  obtain ⟨_, h₁⟩ := of_mem_graph (hg q ((show q ∈ A ∪ B from he.symm ▸ mem_univ _).resolve_left hq))
  obtain ⟨_, h₂⟩ := of_mem_graph (hg r ((show r ∈ A ∪ B from he.symm ▸ mem_univ _).resolve_left hr))
  simp only [f, ite_eq_right hq, ite_eq_right hr, sub_right_inj] at h
  exact hi (Prod.ext h (by rw [h₁,h₂,h]))

end TopologyByExample.HomotopyMore

end

end _Consolidated_002

-- Source: TopologyByExample.Theorems.LocalMoreCircle
section _Consolidated_003

/-!
# Cutting the long circle

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.LocalMore

open _root_.OnePoint Sum.Lex

private theorem compact_order {X Y : Type} [t : TopologicalSpace X] [CompactSpace X]
    [LinearOrder Y] [TopologicalSpace Y] [OrderTopology Y] (f : X → Y)
    (hf : Continuous f) (hi : Function.Injective f) :
    ∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder := by
  let g : ULift.{0} X → Y := f ∘ ULift.down
  let := LinearOrder.lift' g (hi.comp ULift.down_injective)
  let : TopologicalSpace (ULift.{0} X) := Preorder.topology _
  have : OrderTopology (ULift.{0} X) := ⟨rfl⟩
  let e : X ≃ ULift.{0} X := Equiv.ulift.symm
  have hc : Continuous e := OrderTopology.continuous_iff.mpr fun a ↦
    (OrderTopology.continuous_iff.mp hf) (g a)
  let h := e.toHomeomorphOfContinuousOpen hc
    (hc.isClosedEmbedding e.injective |>.isEmbedding.isOpenMap_of_surjective e.surjective)
  exact (Homeomorph.linearlyOrderable_iff h).mpr ⟨inferInstance, inferInstance⟩

private abbrev L := OpenLongRay
private abbrev Y := WithTop L ⊕ₗ L

private def cut (a : L) : OnePoint L → Y :=
  OnePoint.rec (toLex (.inl ⊤)) fun x ↦
    if x < a then toLex (.inr x) else toLex (.inl ↑x)

private theorem inj (a : L) : Function.Injective (cut a) := by
  intro x y
  cases x <;> cases y <;> simp only [cut, OnePoint.rec]
  all_goals try split_ifs
  all_goals simp

private instance : TopologicalSpace Y := Preorder.topology Y
private instance : OrderTopology Y := ⟨rfl⟩

private theorem ordinary (a x : L) (h : x ≠ a) : ContinuousAt (cut a) ↑x := by
  rw [OnePoint.continuousAt_coe]
  rcases h.lt_or_gt with h | h
  · have hc : Continuous (fun y : L ↦ (toLex (.inr y) : Y)) := by
      rw [OrderTopology.continuous_iff]
      intro z
      obtain ⟨b | b, rfl⟩ := toLex.surjective z
      · simp [preimage]
      · simpa [preimage, Iio, Ioi] using
          And.intro (isOpen_Ioi (a := b)) (isOpen_Iio (a := b))
    apply hc.continuousAt.congr
    filter_upwards [Iio_mem_nhds h] with y hy
    exact (ite_eq_left (show y < a from hy)).symm
  · have hc : Continuous (fun y : L ↦ (toLex (.inl ↑y) : Y)) := by
      rw [OrderTopology.continuous_iff]
      intro z
      obtain ⟨b | b, rfl⟩ := toLex.surjective z
      · induction b using WithTop.recTopCoe with
        | top => simp [preimage]
        | coe b =>
          simpa [preimage, Iio, Ioi] using
            And.intro (isOpen_Ioi (a := b)) (isOpen_Iio (a := b))
      · simp [preimage]
    apply hc.continuousAt.congr
    filter_upwards [Ioi_mem_nhds h] with y hy
    exact (ite_eq_right (show a < y from hy).not_gt).symm

private theorem endpoint (a : L) : ContinuousAt (cut a) ∞ := by
  change Tendsto (cut a) (𝓝 ∞) (𝓝 (toLex (.inl ⊤) : Y))
  rw [tendsto_order]
  constructor
  · intro z hz
    obtain ⟨b | b, rfl⟩ := toLex.surjective z
    swap
    · exact (not_inr_lt_inl hz).elim
    obtain ⟨b, rfl⟩ := WithTop.ne_top_iff_exists.mp (inl_lt_inl_iff.mp hz).ne
    filter_upwards [LongCircle.hasBasis_nhds_infty.mem_of_mem (i := (a, b)) trivial]
    rintro _ (⟨x, hx, rfl⟩ | rfl)
    · by_cases h : x < a
      · simp [cut, OnePoint.rec, h]
      · have h' : b < x := lt_of_not_ge fun he ↦ hx ⟨not_lt.mp h, he⟩
        simp [cut, OnePoint.rec, h, h']
    · exact hz
  · intro z hz
    obtain ⟨b | b, rfl⟩ := toLex.surjective z
    · exact (not_top_lt (inl_lt_inl_iff.mp hz)).elim
    filter_upwards [LongCircle.hasBasis_nhds_infty.mem_of_mem (i := (b, a)) trivial]
    rintro _ (⟨x, hx, rfl⟩ | rfl)
    · by_cases h : x < a
      · have h' : x < b := lt_of_not_ge fun he ↦ hx ⟨he, h.le⟩
        simp [cut, OnePoint.rec, h, h']
      · simp [cut, OnePoint.rec, h]
    · exact hz

/-- Remove an open interval from the long circle and put the upper tail
before the lower one, with infinity between them. -/
theorem circle : LocallyOrderableSpace (OnePoint OpenLongRay) := by
  constructor
  intro x
  cases x with
  | coe x =>
    have : LocallyOrderableSpace L := LocallyOrderableSpace.of_orderable
      ⟨inferInstance, inferInstance⟩
    exact LocallyOrderableSpace.image OnePoint.isOpenEmbedding_coe x
  | infty =>
    let a := OpenLongRay.r 0
    obtain ⟨b, hb⟩ := exists_lt a
    obtain ⟨c, hc⟩ := exists_gt a
    let S := (OnePoint.some '' Ioo b c)ᶜ
    have : CompactSpace S := isCompact_iff_compactSpace.mp
      (OnePoint.isOpenEmbedding_coe.isOpenMap _ isOpen_Ioo).isClosed_compl.isCompact
    refine ⟨S, mem_of_superset
      (LongCircle.hasBasis_nhds_infty.mem_of_mem (i := (b, c)) trivial) ?_,
      compact_order (cut a ∘ Subtype.val) ?_ ((inj _).comp Subtype.val_injective)⟩
    · rintro _ (⟨y, hy, rfl⟩ | rfl) ⟨z, hz, he⟩
      · obtain rfl := OnePoint.coe_injective he
        exact hy ⟨hz.1.le, hz.2.le⟩
      · cases he
    · apply continuous_iff_continuousAt.mpr
      rintro ⟨x, hx⟩
      refine ContinuousAt.comp ?_ continuous_subtypeVal.continuousAt
      cases x with
      | infty => exact endpoint a
      | coe x => exact ordinary a x (fun h ↦ hx ⟨a, ⟨hb, hc⟩, by rw [h]⟩)

end TopologyByExample.LocalMore

end

end _Consolidated_003

-- Source: TopologyByExample.Theorems.PairLoops
section _Consolidated_004

/-!
# Small loops, powers and clopen bases

Study semilocal simple connectedness under retractions, sums and products.
A clopen basis forces all positive homotopy groups to vanish, even without
a separation axiom.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Topology Function
open scoped unitInterval

namespace TopologyByExample.LocalHomotopy

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

private theorem contract_image {x : X} {y : Y} (p : Path x x) (q : Path y y)
    (f : C(X, Y)) (hf : f x = y) (hp : p.Homotopic (Path.refl x))
    (he : ∀ t, f (p t) = q t) : q.Homotopic (Path.refl y) := by
  exact loop_map p q f hf.symm hp fun t ↦ (he t).symm

private theorem contract_section (i : C(X, Y)) (r : C(Y, X)) (hir : LeftInverse r i)
    (x : X) (s : Set Y)
    (hc : ∀ p : Path (i x) (i x), (∀ t, p t ∈ s) → p.Homotopic (Path.refl (i x)))
    (p : Path x x) (hp : ∀ t, i (p t) ∈ s) : p.Homotopic (Path.refl x) :=
  contract_image _ p r (hir x) (hc (p.map i.continuous) hp) (fun t ↦ hir (p t))

/-- A retract of a semilocally simply connected space is semilocally simply connected. -/
theorem SemiSimple.of_retract (h : SemiSimple Y) (i : C(X, Y)) (r : C(Y, X))
    (hir : LeftInverse r i) : SemiSimple X := by
  intro x
  obtain ⟨s, hs, hc⟩ := h (i x)
  exact ⟨_, i.continuous.continuousAt.preimage_mem_nhds hs, contract_section i r hir x s hc⟩

private theorem semiSimple_open_retract (h : SemiSimple X) (i : C(X, Y)) (r : C(Y, X))
    (hir : LeftInverse r i) (hi : IsOpenMap i) (x : X) :
    ∃ s ∈ 𝓝 (i x), ∀ p : Path (i x) (i x),
      (∀ t, p t ∈ s) → p.Homotopic (Path.refl (i x)) := by
  obtain ⟨s, hs, hc⟩ := h (r (i x))
  refine ⟨i '' s, hi.image_mem_nhds (hir x ▸ hs), fun p hp ↦ ?_⟩
  refine contract_image (p.map r.continuous) p i (congrArg i (hir x)) (hc _ ?_) ?_
  · intro t
    change r (p t) ∈ s
    obtain ⟨z, hz, he⟩ := hp t
    rwa [← he, hir z]
  · intro t
    change i (r (p t)) = p t
    obtain ⟨z, _, he⟩ := hp t
    rw [← he, hir z]

/-- A sum is semilocally simply connected exactly when both summands are. -/
theorem sum_semiSimple_iff : SemiSimple (X ⊕ Y) ↔ SemiSimple X ∧ SemiSimple Y := by
  let l : C(X, X ⊕ Y) := ⟨Sum.inl, continuous_inl⟩
  let r : C(Y, X ⊕ Y) := ⟨Sum.inr, continuous_inr⟩
  let L (x : X) : C(X ⊕ Y, X) :=
    ⟨Sum.elim id (fun _ ↦ x), continuous_id.sumElim continuous_const⟩
  let R (y : Y) : C(X ⊕ Y, Y) :=
    ⟨Sum.elim (fun _ ↦ y) id, continuous_const.sumElim continuous_id⟩
  constructor
  · exact fun h ↦ ⟨fun x ↦ h.of_retract l (L x) (fun _ ↦ rfl) x,
      fun y ↦ h.of_retract r (R y) (fun _ ↦ rfl) y⟩
  · rintro ⟨hx, hy⟩ (x | y)
    · exact semiSimple_open_retract hx l (L x) (fun _ ↦ rfl) isOpenMap_inl x
    · exact semiSimple_open_retract hy r (R y) (fun _ ↦ rfl) isOpenMap_inr y

/-- A product of two semilocally simply connected spaces is semilocally simply connected. -/
theorem SemiSimple.prod (hx : SemiSimple X) (hy : SemiSimple Y) : SemiSimple (X × Y) := by
  rintro ⟨x, y⟩
  obtain ⟨s, hs, hc⟩ := hx x
  obtain ⟨t, ht, hd⟩ := hy y
  refine ⟨s ×ˢ t, prod_mem_nhds hs ht, fun p hp ↦ ?_⟩
  obtain ⟨H⟩ := hc (p.map continuous_fst) fun u ↦ (hp u).1
  obtain ⟨K⟩ := hd (p.map continuous_snd) fun u ↦ (hp u).2
  exact ⟨Path.Homotopic.prodHomotopy H K⟩

/-- Semilocal simple connectedness of a product of nonempty spaces is factorwise. -/
theorem prod_semiSimple_iff [Nonempty X] [Nonempty Y] :
    SemiSimple (X × Y) ↔ SemiSimple X ∧ SemiSimple Y := by
  obtain ⟨x⟩ := ‹Nonempty X›
  obtain ⟨y⟩ := ‹Nonempty Y›
  refine ⟨fun h ↦ ⟨?_, ?_⟩, fun h ↦ h.1.prod h.2⟩
  · exact h.of_retract ⟨fun z ↦ (z, y), continuous_id.prodMk continuous_const⟩
      ⟨Prod.fst, continuous_fst⟩ (fun _ ↦ rfl)
  · exact h.of_retract ⟨fun z ↦ (x, z), continuous_const.prodMk continuous_id⟩
      ⟨Prod.snd, continuous_snd⟩ (fun _ ↦ rfl)

private theorem trivial_piOne [hfin : FiniteFundamentalGroupSpace X]
    [htf : TorsionFreeFundamentalGroupSpace X] (x : X) (g : FundamentalGroup X x) :
    g = 1 := by
  have := hfin.out x
  exact htf.out x g (orderOf g) (orderOf_pos g).ne' (pow_orderOf_eq_one g)

private theorem null_loop [FiniteFundamentalGroupSpace X] [TorsionFreeFundamentalGroupSpace X]
    (x : X) (p : Path x x) : p.Homotopic (Path.refl x) := by
  have he : (⟦p⟧ : Path.Homotopic.Quotient x x) = ⟦Path.refl x⟧ :=
    congrArg CategoryTheory.End.asHom (trivial_piOne x (.of ⟦p⟧))
  exact Quotient.exact he

/-- Finite torsion-free fundamental groups suffice for semilocal simple connectedness. -/
theorem semiSimple_of_finite_torsionFree [FiniteFundamentalGroupSpace X]
    [TorsionFreeFundamentalGroupSpace X] : SemiSimple X :=
  fun x ↦ ⟨univ, Filter.univ_mem, fun p _ ↦ null_loop x p⟩

/-- Finite torsion-free fundamental groups are abelian. -/
theorem abelian_of_finite_torsionFree [FiniteFundamentalGroupSpace X]
    [TorsionFreeFundamentalGroupSpace X] : AbelianFundamentalGroupSpace X :=
  ⟨fun x a b ↦ (trivial_piOne x (a * b)).trans (trivial_piOne x (b * a)).symm⟩

private theorem subsingleton_of_loops (x : X) (hp : ∀ p : Path x x, p.Homotopic (Path.refl x)) :
    Subsingleton (FundamentalGroup X x) := by
  have he : ∀ g : FundamentalGroup X x, g = 1 := by
    rintro ⟨p⟩
    change CategoryTheory.End.of p = CategoryTheory.End.of ⟦Path.refl x⟧
    congr 1
    exact Quotient.inductionOn p fun γ ↦ Quotient.sound (hp γ)
  exact ⟨fun a b ↦ (he a).trans (he b).symm⟩

private theorem trivial_of_power (h : SemiSimple (ℕ → X)) (x : X) :
    Subsingleton (FundamentalGroup X x) := by
  obtain ⟨s, hs, hc⟩ := h fun _ ↦ x
  rw [nhds_pi, Filter.mem_pi] at hs
  obtain ⟨F, hF, U, hU, hsub⟩ := hs
  obtain ⟨n, hn⟩ := hF.exists_notMem
  let i : C(X, ℕ → X) := ⟨fun z m ↦ if m = n then z else x, continuous_pi fun m ↦ by
    by_cases hm : m = n
    · simp only [ite_eq_left hm]
      exact continuous_id
    · simp only [ite_eq_right hm]
      exact continuous_const⟩
  let r : C(ℕ → X, X) := ⟨fun u ↦ u n, continuous_apply n⟩
  have hir : LeftInverse r i := fun z ↦ ite_eq_left rfl
  have hix : i x = fun _ ↦ x := by ext; simp [i]
  rw [← hix] at hc
  have hp : ∀ p : Path x x, p.Homotopic (Path.refl x) := by
    intro p
    apply contract_section i r hir x s hc p
    intro t
    apply hsub
    intro m hm
    change (if m = n then p t else x) ∈ U m
    rw [ite_eq_right (show m ≠ n by exact fun he ↦ hn (he ▸ hm))]
    exact mem_of_mem_nhds (hU m)
  exact subsingleton_of_loops x hp

/-- A countable power is semilocally simply connected precisely when each fundamental group
of its factor is finite and torsion-free, equivalently trivial. -/
theorem semiSimple_piNat_iff :
    SemiSimple (ℕ → X) ↔ FiniteFundamentalGroupSpace X ∧ TorsionFreeFundamentalGroupSpace X := by
  constructor
  · intro h
    have := trivial_of_power h
    exact ⟨⟨fun x ↦ inferInstance⟩, ⟨fun _ _ _ _ _ ↦ Subsingleton.elim _ _⟩⟩
  · rintro ⟨hfin, htf⟩ x
    refine ⟨univ, Filter.univ_mem, fun p _ ↦ ?_⟩
    exact ⟨Path.Homotopic.piHomotopy (fun n ↦ p.map (continuous_apply n))
      (fun n ↦ Path.refl (x n)) fun n ↦ (null_loop (x n) _).some⟩

section Clopen

variable [ZeroDimensionalSpace X]

private theorem indistinguishable [PreconnectedSpace Y] (f : C(Y, X)) (y z : Y) :
    Inseparable (f y) (f z) := by
  have hb := zeroDimensionalSpace_iff_isTopologicalBasis_isClopen.mp
    (inferInstance : ZeroDimensionalSpace X)
  apply hb.inseparable_iff.mpr
  intro s hs
  change IsClopen s at hs
  change y ∈ f ⁻¹' s ↔ z ∈ f ⁻¹' s
  rcases isClopen_iff.mp (hs.preimage f.continuous) with h | h <;> simp [h]

private theorem trivial_cube (x : X) (n : ℕ) (hn : 0 < n) :
    Subsingleton (HomotopyGroup.Pi n X x) := by
  have h (p : GenLoop (Fin n) X x) (z : Fin n → I) : Inseparable (p.val z) x := by
    have he := p.property (fun _ ↦ 0) ⟨⟨0, hn⟩, Or.inl rfl⟩
    simpa only [he] using indistinguishable p.val z (fun _ ↦ 0)
  refine ⟨fun a b ↦ Quotient.inductionOn₂ a b fun p q ↦ Quotient.sound ?_⟩
  change p.val.HomotopicRel q.val (Cube.boundary (Fin n))
  refine ⟨{
    toFun := fun u ↦ if u.1 = 0 then p.val u.2 else q.val u.2
    continuous_toFun := ?_
    map_zero_left := fun _ ↦ ite_eq_left rfl
    map_one_left := fun _ ↦ ite_eq_right one_ne_zero
    prop' := ?_
  }⟩
  · refine (continuous_congr_of_inseparable (g := fun _ ↦ x) ?_).mpr continuous_const
    intro u
    split
    · exact h p _
    · exact h q _
  · intro t z hz
    change (if t = 0 then p.val z else q.val z) = p.val z
    simp only [p.property z hz, q.property z hz, ite_self]

private theorem trivial_fundamental (x : X) : Subsingleton (FundamentalGroup X x) := by
  have := trivial_cube x 1 Nat.one_pos
  exact (HomotopyGroup.pi1EquivFundamentalGroup (X := X) (x := x)).symm.injective.subsingleton

/-- A clopen basis forces the fundamental group at every basepoint to be finite. -/
theorem finite_of_zeroDimensional : FiniteFundamentalGroupSpace X :=
  ⟨fun x ↦ by have := trivial_fundamental x; infer_instance⟩

/-- A clopen basis forces the fundamental group at every basepoint to be abelian. -/
theorem abelian_of_zeroDimensional : AbelianFundamentalGroupSpace X :=
  ⟨fun x _ _ ↦ (trivial_fundamental x).allEq _ _⟩

/-- A clopen basis forces the fundamental group at every basepoint to be torsion-free. -/
theorem torsionFree_of_zeroDimensional : TorsionFreeFundamentalGroupSpace X :=
  ⟨fun x _ _ _ _ ↦ (trivial_fundamental x).allEq _ _⟩

/-- A space with a clopen basis is aspherical. -/
theorem aspherical_of_zeroDimensional : AsphericalSpace X :=
  ⟨fun x n hn ↦ trivial_cube x n (lt_of_lt_of_le (by decide : 0 < 2) hn)⟩

end Clopen

private theorem cancel_path {x y : X} (p : Path x x) (q : Path x y)
    (h : (p.trans q).Homotopic (q.trans (Path.refl y))) :
    p.Homotopic (Path.refl x) := by
  have h₁ := (Path.Homotopic.trans_refl p).symm
  have h₂ := (Path.Homotopic.refl p).hcomp (Path.Homotopic.trans_symm q).symm
  have h₃ := (Path.Homotopic.trans_assoc p q q.symm).symm
  have h₄ := (h.trans (Path.Homotopic.trans_refl q)).hcomp (Path.Homotopic.refl q.symm)
  exact (((h₁.trans h₂).trans h₃).trans h₄).trans (Path.Homotopic.trans_symm q)

/-- If neighbourhood inclusions are nullhomotopic, small loops contract fixing their endpoints. -/
theorem semiSimple_of_semiContractible (h : SemiContractible X) : SemiSimple X := by
  intro x
  obtain ⟨s, hs, y, ⟨H⟩⟩ := h x
  refine ⟨s, hs, fun p hp ↦ ?_⟩
  let hx := mem_of_mem_nhds hs
  exact cancel_path p (H.evalAt ⟨x, hx⟩)
    (Path.Homotopic.map_trans_evalAt H (liftLoop p hx hp))

private theorem orderable_loop {x : X}
    (ho : ∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder) (p : Path x x) :
    p.Homotopic (Path.refl x) := by
  have := linearlyOrderable_subsingleton_homotopyGroup ho x 1
  have : Subsingleton (FundamentalGroup X x) :=
    (HomotopyGroup.pi1EquivFundamentalGroup (X := X) (x := x)).symm.injective.subsingleton
  have he : (⟦p⟧ : Path.Homotopic.Quotient x x) = ⟦Path.refl x⟧ :=
    congrArg CategoryTheory.End.asHom
      (Subsingleton.elim (CategoryTheory.End.of ⟦p⟧ : FundamentalGroup X x) 1)
  exact Quotient.exact he

/-- A linearly orderable neighbourhood contracts each of its loops. -/
theorem semiSimple_of_locallyOrderable [h : LocallyOrderableSpace X] : SemiSimple X := by
  intro x
  obtain ⟨s, hs, ho⟩ := h.out x
  refine ⟨s, hs, fun p hp ↦ ?_⟩
  exact contract_image (liftLoop p (mem_of_mem_nhds hs) hp) p
    ⟨Subtype.val, continuous_subtypeVal⟩ rfl (orderable_loop ho _) (fun _ ↦ rfl)

/-- The topology of a compact GO-space is the order topology. -/
theorem orderable_of_compact_go [CompactSpace X] [h : GeneralizedOrderedSpace X] :
    ∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder := by
  obtain ⟨o, ho⟩ := h.out
  refine ⟨o, ⟨?_⟩⟩
  have hc : Continuous[‹TopologicalSpace X›, Preorder.topology X] id := by
    apply continuous_id_of_le
    apply le_generateFrom
    rintro _ ⟨a, rfl | rfl⟩
    · exact SatV1.isOpen_Ioi_of_convex_nhds ho a
    · exact SatV1.isOpen_Iio_of_convex_nhds ho a
  have ht : @T2Space X (Preorder.topology X) := by
    let := Preorder.topology X
    have : OrderTopology X := ⟨rfl⟩
    infer_instance
  have he := @Continuous.isClosedEmbedding X X _ (Preorder.topology X) _ ht id hc injective_id
  have hi := @IsClosedEmbedding.isInducing X X id _ (Preorder.topology X) he
  exact (@IsInducing.eq_induced X X _ (Preorder.topology X) id hi).trans
    (@induced_id X (Preorder.topology X))

private theorem trivial_go [GeneralizedOrderedSpace X] (x : X) :
    Subsingleton (FundamentalGroup X x) := by
  have hloop (p : Path x x) : p.Homotopic (Path.refl x) := by
    have : CompactSpace (range p) := isCompact_iff_compactSpace.mp
      (isCompact_range p.continuous)
    have : GeneralizedOrderedSpace (range p) :=
      generalizedOrdered_of_embedding IsEmbedding.subtypeVal
    have hx : x ∈ range p := ⟨0, p.source⟩
    exact contract_image (liftLoop p hx (fun t ↦ mem_range_self t)) p
      ⟨Subtype.val, continuous_subtypeVal⟩ rfl
      (orderable_loop orderable_of_compact_go _) (fun _ ↦ rfl)
  exact subsingleton_of_loops x hloop

/-- The fundamental groups of a GO-space are finite. -/
theorem finite_of_go [GeneralizedOrderedSpace X] : FiniteFundamentalGroupSpace X :=
  ⟨fun x ↦ by have := trivial_go x; infer_instance⟩

/-- The fundamental groups of a GO-space are torsion-free. -/
theorem torsionFree_of_go [GeneralizedOrderedSpace X] : TorsionFreeFundamentalGroupSpace X :=
  ⟨fun x _ _ _ _ ↦ (trivial_go x).allEq _ _⟩

private theorem principal_contractible (x : X) :
    ContractibleSpace (saturation ({x} : Set X)) := by
  have : HasFocalPoint (saturation ({x} : Set X)) := by
    refine ⟨⟨x, mem_saturation_singleton x⟩, fun y ↦ (subtype_specializes_iff _ _).mpr ?_⟩
    exact specLE_iff_specializes.mp (show SpecLE x y.val by
      simpa only [saturation_singleton_eq, mem_ofPred_eq] using y.property)
  exact HasFocalPoint.contractible

private theorem principal_subset {s : Set X} {x : X} (hs : IsOpen s) (hx : x ∈ s) :
    saturation ({x} : Set X) ⊆ s := by
  rw [saturation_singleton_eq]
  exact fun _ hy ↦ specLE_iff_forall_isOpen.mp hy _ hs hx

/-- Open principal upper sets give a basis of contractible neighbourhoods in a B-space. -/
theorem local_of_bSpace [h : BSpace X] : LocalContractible X := by
  intro x u hu
  obtain ⟨v, hvu, hv, hx⟩ := mem_nhds_iff.mp hu
  obtain ⟨y, hy, ho, he⟩ := h.exists_open_saturation _ hv _ hx
  exact ⟨_, ho.mem_nhds he, ho, (principal_subset hv hy).trans hvu, principal_contractible y⟩

private theorem contractible_basis [h : CSpace X] (x : X) {u : Set X} (hu : u ∈ 𝓝 x) :
    ∃ v ∈ 𝓝 x, v ⊆ u ∧ ContractibleSpace v := by
  obtain ⟨v, hvu, hv, hx⟩ := mem_nhds_iff.mp hu
  obtain ⟨y, hy, he⟩ := h.exists_mem_interior_saturation _ hv _ hx
  exact ⟨_, mem_interior_iff_mem_nhds.mp he, (principal_subset hv hy).trans hvu,
    principal_contractible y⟩

/-- In a C-space every point has a contractible neighbourhood. -/
theorem weak_of_cSpace [CSpace X] : WeakLocalContractible X := by
  intro x
  obtain ⟨v, hv, _, hc⟩ := contractible_basis x (u := univ) Filter.univ_mem
  exact ⟨v, hv, hc⟩

/-- In a C-space every neighbourhood contains a neighbourhood contracting inside it. -/
theorem lc_of_cSpace [CSpace X] : LocallyContractibleSpace X := by
  intro x u hu
  obtain ⟨v, hv, hsub, hc⟩ := contractible_basis x hu
  exact ⟨v, hsub, hv, (id_nullhomotopic v).comp_right (ContinuousMap.inclusion hsub)⟩

end TopologyByExample.LocalHomotopy

end

end _Consolidated_004

-- Source: TopologyByExample.Theorems.DispersionHomotopy
section _Consolidated_005

/-!
# Homotopy groups of biconnected spaces

A nonempty path-connected biconnected space contracts. Apply this in
each path component to obtain the vanishing of all positive homotopy
groups. Splitting off a nontrivial path component leaves a totally
disconnected complement, giving vanishing of positive singular homology
as well. In particular this applies to spaces with a dispersion point.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Topology
open scoped unitInterval

namespace TopologyByExample

open Cardinal

/-- A dispersion point is a cut point as soon as there are two other points. -/
theorem HasDispersionPoint.hasCutPoint_homotopy {X : Type*} [TopologicalSpace X]
    [HasDispersionPoint X]
    (h : 3 ≤ #X) : HasCutPoint X := by
  obtain ⟨p, hp⟩ := HasDispersionPoint.exists_point (X := X)
  refine ⟨⟨p, fun hc ↦ ?_⟩⟩
  have hle := mk_le_one_iff_set_subsingleton.mpr (hp _ Subset.rfl hc)
  have he : insert p ({p}ᶜ : Set X) = Set.univ := by simp [← Set.singleton_union]
  rw [← mk_univ, ← he, mk_insert (by simp)] at h
  exact (by norm_num : ¬(3 : Cardinal) ≤ 1 + 1) (h.trans (add_le_add_left hle _))

/-- Not every point of a nonempty biconnected space can be a cut point. -/
theorem BiconnectedSpace.not_cutPointSpace {X : Type*} [TopologicalSpace X]
    [BiconnectedSpace X] : ¬CutPointSpace X := by
  intro h
  have : HasCutPoint X := CutPointSpace.hasCutPoint
  have : HasDispersionPoint X := BiconnectedSpace.hasDispersionPoint_of_hasCutPoint
  obtain ⟨p, hp⟩ := HasDispersionPoint.exists_point (X := X)
  obtain ⟨q, hq⟩ : ({p}ᶜ : Set X).Nonempty := by
    by_contra hn
    exact h.cut p (Set.not_nonempty_iff_eq_empty.mp hn ▸ isPreconnected_empty)
  have hqc : ¬IsPreconnected (univ \ {q} : Set X) := by
    rw [show (univ \ {q} : Set X) = {q}ᶜ by ext; simp]
    exact h.cut q
  obtain ⟨u, v, hu, hv, hd, he, hc, hd'⟩ :=
    exists_preconnected_split_of_not_isPreconnected_diff isPreconnected_univ (mem_univ q) hqc
  have aux (s : Set X) (hs : s.Nonempty) (hn : s ⊆ univ \ {q})
      (hpre : IsPreconnected (insert q s)) : p ∈ s := by
    by_contra hmiss
    obtain ⟨r, hr⟩ := hs
    have hsub : insert q s ⊆ ({p}ᶜ : Set X) :=
      insert_subset hq (fun _ hm heq ↦ hmiss ((show _ = p from heq) ▸ hm))
    exact (hn hr).2 (hp _ hsub hpre (Or.inr hr) (mem_insert q s))
  exact disjoint_left.mp hd (aux u hu (he ▸ subset_union_left) hc)
    (aux v hv (he ▸ subset_union_right) hd')

namespace BiconnectedSpace

variable {X : Type*} [TopologicalSpace X] [BiconnectedSpace X]

/-- Without T₁ or a dispersion point, the space consists of three points
and every pair is connected. Consequently there is a generic point. -/
theorem generic_of_not_t1_of_not_dispersion (h : ¬T1Space X) (hd : ¬HasDispersionPoint X) :
    HasGenericPoint X := by
  have hc := card_eq_three_of_not_t1_biconnected_not_dispersion h hd
  have : Finite X := finite_of_not_t1_biconnected_not_dispersion h hd
  have : Nonempty X := (Nat.card_pos_iff.mp (by omega : 0 < Nat.card X)).1
  have : LocallyFiniteSpace X := LocallyFiniteSpace.of_finite
  have : QuasiSober X := LocallyFiniteSpace.quasiSober
  have : PreirreducibleSpace X := by
    apply PreirreducibleSpace.of_forall_nonempty_inter
    rintro u v hu hv ⟨x, hx⟩ ⟨y, hy⟩
    by_cases he : x = y
    · exact ⟨x, hx, he.symm ▸ hy⟩
    have hcard : ({x, y} : Set X)ᶜ.ncard = 1 := by
      rw [ncard_compl, ncard_pair he, hc]
    obtain ⟨z, hz⟩ := ncard_eq_one.mp hcard
    have hpair : IsPreconnected ({x, y} : Set X) := by
      simpa only [← hz, compl_compl] using
        isPreconnected_compl_singleton_of_biconnected_not_dispersion hd z
    obtain ⟨a, _, ha⟩ := hpair u v hu hv
      (insert_subset (Or.inl hx) (singleton_subset_iff.mpr (Or.inr hy)))
      ⟨x, by simp, hx⟩ ⟨y, by simp, hy⟩
    exact ⟨a, ha⟩
  exact HasGenericPoint.of_quasi_sober

/-- Nonempty path-connected biconnected spaces are contractible. -/
theorem contractible [PathPreconnectedSpace X] [Nonempty X] : ContractibleSpace X := by
  by_cases ht : T1Space X
  · have : Subsingleton X := subsingleton_of_t1Space_of_pathPreconnectedSpace
    infer_instance
  by_cases hd : HasDispersionPoint X
  · obtain ⟨p, hp⟩ := hd.exists_point
    rcases dispersion_specialization_dichotomy hp with h | h
    · have : HasGenericPoint X := ⟨p, h⟩
      exact HasGenericPoint.contractible
    · have : HasFocalPoint X := ⟨p, h⟩
      exact HasFocalPoint.contractible
  · have := generic_of_not_t1_of_not_dispersion ht hd
    exact HasGenericPoint.contractible

/-- Every nonempty path-connected subspace of a biconnected space contracts. -/
theorem contractible_subspace {s : Set X} (hs : IsPathConnected s) : ContractibleSpace s := by
  have : PathConnectedSpace s := isPathConnected_iff_pathConnectedSpace.mp hs
  have : BiconnectedSpace s := biconnectedSpace_of_isPreconnected hs.isConnected.isPreconnected
  exact contractible

private theorem component_pi (x : X) (n : ℕ) (hn : 0 < n) :
    Subsingleton (HomotopyGroup.Pi n (pathComponent x) ⟨x, mem_pathComponent_self x⟩) := by
  have : ContractibleSpace (pathComponent x) := contractible_subspace isPathConnected_pathComponent
  by_cases he : n = 1
  · subst n
    have : SimplyConnectedSpace (pathComponent x) := CWComplexes.contractible_simplyConnected
    let y : pathComponent x := ⟨x, mem_pathComponent_self x⟩
    have : Subsingleton (FundamentalGroup (pathComponent x) y) := by
      refine ⟨?_⟩
      rintro ⟨p⟩ ⟨q⟩
      congr 1
      exact Quotient.inductionOn₂ p q fun f g ↦ Quotient.sound
        (SimplyConnectedSpace.paths_homotopic f g)
    exact (HomotopyGroup.pi1EquivFundamentalGroup (x := y)).injective.subsingleton
  · exact CWComplexes.contractible_aspherical.out _ n (by omega)

/-- Every positive homotopy group of a biconnected space is trivial. -/
theorem subsingleton_homotopyGroup (x : X) (n : ℕ) (hn : 0 < n) :
    Subsingleton (HomotopyGroup.Pi n X x) := by
  let y : pathComponent x := ⟨x, mem_pathComponent_self x⟩
  have hv (p : GenLoop (Fin n) X x) (t : Fin n → I) : p.val t ∈ pathComponent x := by
    let : PathConnectedSpace I := isPathConnected_iff_pathConnectedSpace.mp
      ((convex_Icc (0 : ℝ) 1).isPathConnected (Set.nonempty_Icc.mpr zero_le_one))
    exact (isPathConnected_range p.val.continuous).subset_pathComponent
      ⟨0, p.property _ ⟨⟨0, hn⟩, Or.inl rfl⟩⟩ (mem_range_self t)
  let lift (p : GenLoop (Fin n) X x) : GenLoop (Fin n) (pathComponent x) y :=
    ⟨⟨fun t ↦ ⟨p.val t, hv p t⟩, p.val.continuous.subtype_mk _⟩,
      fun t ht ↦ Subtype.ext (p.property t ht)⟩
  refine ⟨fun a b ↦ Quotient.inductionOn₂ a b fun p q ↦ Quotient.sound ?_⟩
  have hh : GenLoop.Homotopic (lift p) (lift q) :=
    Quotient.exact ((component_pi x n hn).elim ⟦lift p⟧ ⟦lift q⟧)
  obtain ⟨H⟩ := hh
  change p.val.HomotopicRel q.val (Cube.boundary (Fin n))
  exact ⟨{
    toFun := fun u ↦ (H u).val
    continuous_toFun := continuous_subtypeVal.comp H.continuous
    map_zero_left := fun t ↦ congrArg Subtype.val (H.apply_zero t)
    map_one_left := fun t ↦ congrArg Subtype.val (H.apply_one t)
    prop' := fun s t ht ↦ congrArg Subtype.val (H.prop' s t ht)
  }⟩

private theorem trivial_piOne (x : X) : Subsingleton (FundamentalGroup X x) := by
  have := subsingleton_homotopyGroup x 1 Nat.one_pos
  exact (HomotopyGroup.pi1EquivFundamentalGroup (x := x)).symm.injective.subsingleton

/-- Every biconnected space has finite fundamental groups. -/
theorem finiteFundamentalGroup : FiniteFundamentalGroupSpace X :=
  ⟨fun x ↦ by have := trivial_piOne x; infer_instance⟩

/-- Every biconnected space has abelian fundamental groups. -/
theorem abelianFundamentalGroup : AbelianFundamentalGroupSpace X :=
  ⟨fun x _ _ ↦ (trivial_piOne x).elim _ _⟩

/-- Every biconnected space has torsion-free fundamental groups. -/
theorem torsionFreeFundamentalGroup : TorsionFreeFundamentalGroupSpace X :=
  ⟨fun x _ _ _ _ ↦ (trivial_piOne x).elim _ _⟩

/-- Every biconnected space is aspherical. -/
theorem aspherical : AsphericalSpace X :=
  ⟨fun x n hn ↦ subsingleton_homotopyGroup x n (by omega)⟩

/-- The entire biconnected space may be used as a neighbourhood for contracting loops. -/
theorem semiSimple : LocalHomotopy.SemiSimple X := by
  have : FiniteFundamentalGroupSpace X := finiteFundamentalGroup
  have : TorsionFreeFundamentalGroupSpace X := torsionFreeFundamentalGroup
  exact LocalHomotopy.semiSimple_of_finite_torsionFree

section Homology

open CategoryTheory AlgebraicTopology Convexity

universe u

variable {Y : Type u} [TopologicalSpace Y]

private noncomputable def simplexEquiv (y : Y) (D : Type*) [TopologicalSpace D]
    [PathConnectedSpace D] :
    C(D, pathComponent y ⊕ ((pathComponent y)ᶜ : Set Y)) ≃ C(D, Y) := by
  classical
  let e := Equiv.Set.sumCompl (pathComponent y)
  have he : Continuous e := continuous_subtypeVal.sumElim continuous_subtypeVal
  refine Equiv.ofBijective (fun f ↦ (⟨e, he⟩ : C(_, Y)).comp f) ⟨?_, ?_⟩
  · intro f g h
    exact ContinuousMap.ext fun t ↦ e.injective (DFunLike.congr_fun h t)
  · intro f
    by_cases h : ∃ t, f t ∈ pathComponent y
    · obtain ⟨s, hs⟩ := h
      have hm (t : D) : f t ∈ pathComponent y :=
        ((PathConnectedSpace.joined s t).map f.continuous).mem_pathComponent hs
      exact ⟨⟨fun t ↦ Sum.inl ⟨f t, hm t⟩,
        continuous_inl.comp (f.continuous.subtype_mk hm)⟩, rfl⟩
    · push Not at h
      have hm (t : D) : f t ∈ (pathComponent y)ᶜ := h t
      exact ⟨⟨fun t ↦ Sum.inr ⟨f t, hm t⟩,
        continuous_inr.comp (f.continuous.subtype_mk hm)⟩, rfl⟩

private noncomputable def singularIso (y : Y) :
    TopCat.toSSet.obj (TopCat.of (pathComponent y ⊕ ((pathComponent y)ᶜ : Set Y))) ≅
      TopCat.toSSet.obj (TopCat.of Y) :=
  NatIso.ofComponents (fun n ↦ Equiv.toIso
    (((TopCat.of _).toSSetObjEquiv n).trans
      ((simplexEquiv y (StdSimplex ℝ (Fin (n.unop.len + 1)))).trans
        ((TopCat.of Y).toSSetObjEquiv n).symm))) (by intros; rfl)

private noncomputable def sumIso (y : Y) (R : Type) [CommRing R] (n : ℕ) :
    SingularHomology R (pathComponent y ⊕ ((pathComponent y)ᶜ : Set Y)) n ≅
      SingularHomology R Y n :=
  HomologicalComplex.homologyMapIso
    (((SSet.chainComplexFunctor (ModuleCat.{u} R)).obj
      (ModuleCat.of R (ULift.{u} R))).mapIso (singularIso y)) n

/-- Positive singular homology of biconnected spaces vanishes over any commutative ring. -/
theorem subsingleton_singularHomology (R : Type) [CommRing R] {n : ℕ} (hn : 1 ≤ n) :
    Subsingleton (SingularHomology R X n) := by
  by_cases ht : TotallyPathDisconnectedSpace X
  · exact TotallyPathDisconnectedSpace.singularHomology_subsingleton R (by omega)
  rw [totallyPathDisconnectedSpace_iff] at ht
  push Not at ht
  obtain ⟨x, y, hxy, he⟩ := ht
  have : ContractibleSpace (pathComponent x) := contractible_subspace isPathConnected_pathComponent
  have : TotallyDisconnectedSpace ((pathComponent x)ᶜ : Set X) := by
    apply totallyDisconnectedSpace_subtype_iff.mpr
    intro s hs hc
    have hd : Disjoint (pathComponent x) s := disjoint_left.mpr fun _ ha hb ↦ hs hb ha
    exact (subsingleton_or_subsingleton isPathConnected_pathComponent.isConnected.isPreconnected
      hc hd).resolve_left fun h ↦ he (h (mem_pathComponent_self x) hxy)
  have : Subsingleton (SingularHomology R (pathComponent x) n) :=
    contractible_singularHomology_subsingleton R hn
  have : Subsingleton (SingularHomology R ((pathComponent x)ᶜ : Set X) n) :=
    totallyDisconnected_singularHomology_subsingleton R hn
  let e := (CWComplexes.sumHomologyEquiv R _ _ n).trans (sumIso x R n).toLinearEquiv
  exact e.symm.injective.subsingleton

/-- Every biconnected space has trivial first homology. -/
theorem trivialFirstHomology : TrivialFirstHomologySpace X :=
  ⟨subsingleton_singularHomology ℤ le_rfl⟩

/-- All integral homology groups of a biconnected space are torsion-free. -/
theorem torsionFreeHomology : TorsionFreeHomologySpace X := by
  refine ⟨fun n x k hk hx ↦ ?_⟩
  cases n with
  | zero =>
    let e := singularHomologyZeroEquivFinsupp ℤ X
    apply e.injective
    have h : k • e x = 0 := by rw [← map_nsmul, hx, map_zero]
    rw [map_zero]
    ext i
    simpa [hk] using congrArg (fun v : ZerothHomotopy X →₀ ℤ ↦ v i) h
  | succ n =>
    have := subsingleton_singularHomology (X := X) ℤ (n := n + 1) (by omega)
    exact Subsingleton.elim _ _

/-- A nonempty biconnected space cannot have vanishing Euler characteristic. -/
theorem not_eulerCharacteristicZero [Nonempty X] : ¬EulerCharacteristicZeroSpace X := by
  rintro ⟨N, hv, hf, he⟩
  have : Finite (ZerothHomotopy X) := by
    have := hf 0
    exact (Module.finite_finsupp_self_iff.mp
      (Module.Finite.equiv (singularHomologyZeroEquivFinsupp ℚ X))).resolve_left
        (not_subsingleton ℚ)
  have hpos : 0 < Module.finrank ℚ (SingularHomology ℚ X 0) := by
    let := Fintype.ofFinite (ZerothHomotopy X)
    rw [(singularHomologyZeroEquivFinsupp ℚ X).finrank_eq, Module.finrank_finsupp_self]
    exact Fintype.card_pos
  rw [Finset.sum_eq_single 0] at he
  · simp only [pow_zero, one_mul, Int.natCast_eq_zero] at he
    exact hpos.ne' he
  · intro n _ hn
    have := subsingleton_singularHomology (X := X) ℚ (n := n) (by omega)
    simp [Module.finrank_zero_of_subsingleton]
  · intro hn
    have := hv 0 (le_of_not_gt (mt Finset.mem_range.mpr hn))
    simp [Module.finrank_zero_of_subsingleton]

end Homology

end BiconnectedSpace

end TopologyByExample

end

end _Consolidated_005

-- Source: TopologyByExample.Theorems.UltraHomotopy
section _Consolidated_006

/-!
# Ultraparacompact spaces have the homotopy type of their component spaces

Every component has a least point in the specialization preorder. Selecting one
such point per component gives a continuous section of the component quotient.
The resulting retraction is homotopic to the identity.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X]

/-- The blocks of a partition topology give disjoint refinements. -/
theorem PartitionTopologySpace.ultraparacompact_homotopy [h : PartitionTopologySpace X] :
    UltraparacompactSpace X := by
  have hop (x : X) : IsOpen (closure {x}) :=
    isClosed_compl_iff.mp (h.closed _ isClosed_closure.isOpen_compl)
  have sub {x : X} {U : Set X} (ho : IsOpen U) (hx : x ∈ U) : closure {x} ⊆ U :=
    closure_minimal (singleton_subset_iff.mpr hx) (h.closed U ho)
  constructor
  intro U ho hc
  refine ⟨fun _ ↦ range (fun x : X ↦ closure {x}), fun _ ↦ ⟨?_, ?_, ?_⟩, ?_⟩
  · rintro _ ⟨x, rfl⟩
    exact hop x
  · exact eq_univ_of_forall fun x ↦ ⟨_, ⟨x, rfl⟩, subset_closure rfl⟩
  · rintro _ ⟨x, rfl⟩
    obtain ⟨u, hu, hx⟩ := Refinements.member hc x
    exact ⟨u, hu, sub (ho _ hu) hx⟩
  · rintro x _ ⟨⟨y, rfl⟩, hy⟩ _ ⟨⟨z, rfl⟩, hz⟩
    have he (a : X) (ha : x ∈ closure {a}) : closure {x} = closure {a} :=
      (sub (hop a) ha).antisymm (sub (hop x)
        ((specializes_iff_mem_closure.mpr ha).mem_open (hop x) (subset_closure rfl)))
    exact (he y hy).symm.trans (he z hz)

namespace UltraparacompactSpace

variable [h : UltraparacompactSpace X]

private theorem clopen_refinement (x : X) {U : Set (Set X)}
    (ho : ∀ u ∈ U, IsOpen u) (hc : ⋃₀ U = univ) :
    ∃ v : Set X, IsClopen v ∧ x ∈ v ∧ ∃ u ∈ U, v ⊆ u := by
  obtain ⟨V, hv, hd⟩ := h.refineCover U ho hc
  obtain ⟨v, hm, hx⟩ := Refinements.member (hv 0).cover x
  refine ⟨v, ⟨isOpen_compl_iff.mp ?_, (hv 0).isOpen v hm⟩, hx, (hv 0).refines _ hm⟩
  apply isOpen_iff_forall_mem_open.mpr
  intro y hy
  obtain ⟨w, hw, hyw⟩ := Refinements.member (hv 0).cover y
  refine ⟨w, fun z hz hzv ↦ hy ?_, (hv 0).isOpen _ hw, hyw⟩
  exact (hd z ⟨hw, hz⟩ ⟨hm, hzv⟩ : w = v) ▸ hyw

/-- Each component lies in a clopen subset of any open set containing it. -/
theorem clopen_component (x : X) {U : Set X} (ho : IsOpen U) (hu : connectedComponent x ⊆ U) :
    ∃ v : Set X, IsClopen v ∧ x ∈ v ∧ v ⊆ U := by
  obtain ⟨v, hv, hx, u, hm, hs⟩ := clopen_refinement x (U := {U, (connectedComponent x)ᶜ})
    (by
      rintro _ (rfl | rfl)
      · exact ho
      exact isClosed_connectedComponent.isOpen_compl)
    (eq_univ_of_forall fun y ↦ by
      by_cases hy : y ∈ connectedComponent x
      · exact ⟨U, Or.inl rfl, hu hy⟩
      · exact ⟨_, Or.inr rfl, hy⟩)
  rcases hm with rfl | rfl
  · exact ⟨v, hv, hx, hs⟩
  exact (hs hx mem_connectedComponent).elim

/-- Distinct components can be separated by a clopen set. -/
theorem connectedQuasicomponents : ConnectedQuasicomponents X := by
  constructor
  intro x y hy
  have hs : connectedComponent x ⊆ (connectedComponent y)ᶜ := by
    intro z hz hzy
    exact hy (connectedComponent_eq_iff_mem.mp
      ((connectedComponent_eq_iff_mem.mpr hzy).symm.trans (connectedComponent_eq_iff_mem.mpr hz)))
  obtain ⟨v, hv, hx, hvs⟩ := clopen_component x isClosed_connectedComponent.isOpen_compl hs
  exact ⟨v, hv, hx, fun h ↦ hvs h mem_connectedComponent⟩

/-- Every component has a point to which all its points specialize. -/
theorem least (x : X) : ∃ p : X, ∀ y ∈ connectedComponent x, y ⤳ p := by
  by_contra! hn
  let U := (fun y : X ↦ (closure {y})ᶜ) '' connectedComponent x
  obtain ⟨v, hv, hx, u, ⟨y, hy, rfl⟩, hs⟩ := clopen_refinement x (U := U)
    (by rintro _ ⟨_, _, rfl⟩; exact isClosed_closure.isOpen_compl)
    (eq_univ_of_forall fun p ↦ by
      obtain ⟨y, hy, hp⟩ := hn p
      exact ⟨_, ⟨y, hy, rfl⟩, fun h ↦ hp (specializes_iff_mem_closure.mpr h)⟩)
  exact hs (hv.connectedComponent_subset hx hy) (subset_closure rfl)

/-- A connected nonempty ultraparacompact space has a focal point. -/
theorem focal [PreconnectedSpace X] [Nonempty X] : HasFocalPoint X := by
  obtain ⟨x⟩ := ‹Nonempty X›
  obtain ⟨p, hp⟩ := least x
  rw [PreconnectedSpace.connectedComponent_eq_univ] at hp
  exact ⟨p, fun y ↦ hp y trivial⟩

/-- Selecting a least point in each component gives a homotopy inverse
to the quotient map onto connected components. -/
theorem homotopyEquiv : Nonempty (ContinuousMap.HomotopyEquiv X (ConnectedComponents X)) := by
  have hex (c : ConnectedComponents X) :
      ∃ p : X, ∀ x : X, ConnectedComponents.mk x = c → x ⤳ p := by
    obtain ⟨x, rfl⟩ := ConnectedComponents.surjective_coe c
    obtain ⟨p, hp⟩ := least x
    exact ⟨p, fun y hy ↦ hp y (ConnectedComponents.coe_eq_coe'.mp hy)⟩
  choose s hs using hex
  have sec (x : X) : s (ConnectedComponents.mk x) ∈ connectedComponent x :=
    closure_minimal (singleton_subset_iff.mpr mem_connectedComponent) isClosed_connectedComponent
      (specializes_iff_mem_closure.mp (hs _ x rfl))
  have hcont : Continuous s := by
    rw [ConnectedComponents.isQuotientMap_coe.continuous_iff, continuous_def]
    intro U hu
    apply isOpen_iff_forall_mem_open.mpr
    intro x hx
    have hsub : connectedComponent x ⊆ U := fun y hy ↦
      (hs _ y (ConnectedComponents.coe_eq_coe'.mpr hy)).mem_open hu hx
    obtain ⟨v, hv, hxv, hvU⟩ := clopen_component x hu hsub
    exact ⟨v, fun y hy ↦ hvU (hv.connectedComponent_subset hy (sec y)), hv.isOpen, hxv⟩
  let f : C(X, ConnectedComponents X) := ⟨_, ConnectedComponents.continuous_coe⟩
  let g : C(ConnectedComponents X, X) := ⟨s, hcont⟩
  have he : f.comp g = ContinuousMap.id _ := by
    ext c
    obtain ⟨x, rfl⟩ := ConnectedComponents.surjective_coe c
    exact ConnectedComponents.coe_eq_coe'.mpr (sec x)
  exact ⟨f, g, (SpecializationContractions.homotopic_of_specializes
    (f := ContinuousMap.id X) (g := g.comp f) fun x ↦ hs _ x rfl).symm,
    he.symm ▸ ContinuousMap.Homotopic.refl _⟩

/-- The fundamental group vanishes at every point. -/
theorem fundamental (x : X) : Subsingleton (FundamentalGroup X x) := by
  obtain ⟨e⟩ := homotopyEquiv (X := X)
  have := TotallyPathDisconnectedSpace.subsingleton_fundamentalGroup (e x)
  exact (CWComplexes.homotopyEquivFundamentalGroupMulEquiv e x).injective.subsingleton

/-- All fundamental groups are abelian. -/
theorem abelian : AbelianFundamentalGroupSpace X :=
  ⟨fun x _ _ ↦ (fundamental x).elim _ _⟩

/-- All fundamental groups are finite. -/
theorem finitePiOne : FiniteFundamentalGroupSpace X :=
  ⟨fun x ↦ by have := fundamental x; infer_instance⟩

/-- All fundamental groups are torsion-free. -/
theorem torsionFreePiOne : TorsionFreeFundamentalGroupSpace X :=
  ⟨fun x _ _ _ _ ↦ (fundamental x).elim _ _⟩

/-- Every loop contracts in the ambient space. -/
theorem semiSimple : LocalHomotopy.SemiSimple X := by
  have := finitePiOne (X := X)
  have := torsionFreePiOne (X := X)
  exact LocalHomotopy.semiSimple_of_finite_torsionFree

/-- All higher homotopy groups vanish. -/
theorem aspherical : AsphericalSpace X := by
  obtain ⟨e⟩ := homotopyEquiv (X := X)
  have : AsphericalSpace (ConnectedComponents X) := TotallyPathDisconnectedSpace.asphericalSpace
  exact CWComplexes.asphericalSpace_of_homotopyEquiv e

/-- Positive singular homology vanishes over any commutative coefficient ring. -/
theorem positiveHomology (R : Type) [CommRing R] {n : ℕ} (hn : n ≠ 0) :
    Subsingleton (SingularHomology R X n) := by
  obtain ⟨e⟩ := homotopyEquiv (X := X)
  have : Subsingleton (SingularHomology R (ConnectedComponents X) n) :=
    TotallyPathDisconnectedSpace.singularHomology_subsingleton R hn
  exact (CWComplexes.homotopyEquivSingularHomologyEquiv R e n).injective.subsingleton

/-- The first homology group vanishes. -/
theorem trivialFirst : TrivialFirstHomologySpace X :=
  ⟨positiveHomology ℤ one_ne_zero⟩

/-- Integer homology is torsion-free in every degree. -/
theorem torsionFree : TorsionFreeHomologySpace X := by
  obtain ⟨e⟩ := homotopyEquiv (X := X)
  exact (CWComplexes.torsionFreeHomologySpace_iff_of_homotopyEquiv e).mpr
    TotallyPathDisconnectedSpace.torsionFreeHomologySpace

/-- Integral homology is finitely generated precisely when there are finitely many components. -/
theorem fg_iff : FinitelyGeneratedHomologySpace X ↔ Finite (ConnectedComponents X) := by
  obtain ⟨e⟩ := homotopyEquiv (X := X)
  exact (CWComplexes.finitelyGeneratedHomologySpace_iff_of_homotopyEquiv e).trans
    TotallyPathDisconnectedSpace.finitelyGeneratedHomologySpace_iff_finite

/-- A nonempty ultraparacompact space cannot have Euler characteristic zero. -/
theorem not_eulerZero [Nonempty X] : ¬ EulerCharacteristicZeroSpace X := by
  obtain ⟨e⟩ := homotopyEquiv (X := X)
  exact mt (CWComplexes.eulerCharacteristicZeroSpace_iff_of_homotopyEquiv e).mp
    TotallyPathDisconnectedSpace.not_eulerCharacteristicZeroSpace

end UltraparacompactSpace

end TopologyByExample

end

end _Consolidated_006

-- Source: TopologyByExample.Theorems.WedgeAbelian
section _Consolidated_007

/-!
# Fundamental groups of summands of a closed-point wedge

Both inclusions are split by retractions, so a nonabelian fundamental group
in a summand obstructs commutativity in the wedge.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

namespace TopologyByExample.SatX2.Wedge

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]
  [HasClosedPoint X] [HasClosedPoint Y]

/-- Abelian fundamental groups pass to the left summand. -/
theorem abelian_left_of_wedge [AbelianFundamentalGroupSpace (ClosedPointWedge X Y)] :
    AbelianFundamentalGroupSpace X := by
  obtain ⟨i, r, h⟩ := exists_retract_left (X := X) (Y := Y)
  exact abelianFundamentalGroupSpace_of_retract i r h

/-- Abelian fundamental groups pass to the right summand. -/
theorem abelian_right_of_wedge [AbelianFundamentalGroupSpace (ClosedPointWedge X Y)] :
    AbelianFundamentalGroupSpace Y := by
  obtain ⟨i, r, h⟩ := exists_retract_right (X := X) (Y := Y)
  exact abelianFundamentalGroupSpace_of_retract i r h

end TopologyByExample.SatX2.Wedge

end

end _Consolidated_007
