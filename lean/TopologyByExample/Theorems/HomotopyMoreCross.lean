/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

import Mathlib.Topology.UrysohnsLemma
public import TopologyByExample.Spaces.ButterflySpace
public import TopologyByExample.Spaces.CircleTwoOrigins
public import TopologyByExample.Spaces.EverywhereDoubledLine
public import TopologyByExample.Spaces.Pseudocircle
public import TopologyByExample.Spaces.WheelWithoutHub
public import TopologyByExample.Theorems.LocalHomotopy
import all TopologyByExample.Theorems.LocalHomotopy
public import TopologyByExample.Theorems.PolishSpacesAtlasV3
import all TopologyByExample.Theorems.PolishSpacesAtlasV3
public import TopologyByExample.Theorems.SparseTwin050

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
