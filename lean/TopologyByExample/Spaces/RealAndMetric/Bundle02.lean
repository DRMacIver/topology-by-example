/-
Copyright (c) 2026 Deklan Webster et al. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster, David R. MacIver, Lucas Wiman, Evgenii Pavlov
-/
module

public import Mathlib.Analysis.Complex.Basic
public import Mathlib.Analysis.Complex.Exponential
public import Mathlib.Analysis.Normed.Group.FunctionSeries
public import Mathlib.Analysis.Normed.Module.Connected
public import Mathlib.Analysis.Normed.Module.Convex
public import Mathlib.Analysis.Real.Cardinality
public import Mathlib.Analysis.SpecialFunctions.Complex.Arg
public import Mathlib.Analysis.SpecificLimits.Basic
import Mathlib.LinearAlgebra.AffineSpace.AffineSubspace.Basic
public import Mathlib.LinearAlgebra.Complex.FiniteDimensional
import Mathlib.LinearAlgebra.FiniteDimensional.Basic
public import Mathlib.Logic.Equiv.Nat
public import Mathlib.NumberTheory.Real.Irrational
public import Mathlib.Topology.Algebra.Module.Cardinality
public import Mathlib.Topology.Algebra.Order.Archimedean
public import Mathlib.Topology.Baire.Lemmas
public import Mathlib.Topology.Compactness.CountablyCompact
public import Mathlib.Topology.Connected.LocallyPathConnected
public import Mathlib.Topology.Homeomorph.Lemmas
public import Mathlib.Topology.Homotopy.Contractible
public import Mathlib.Topology.Instances.AddCircle.DenseSubgroup
public import Mathlib.Topology.Instances.Rat
public import Mathlib.Topology.Instances.Real.Lemmas
public import Mathlib.Topology.MetricSpace.PiNat
public import Mathlib.Topology.MetricSpace.Polish
public import Mathlib.Topology.Metrizable.Urysohn
public import Mathlib.Topology.Order.UpperLowerSetTopology
public import Mathlib.Topology.UnitInterval
public import TopologyByExample.Spaces.MichaelLine
public import TopologyByExample.Spaces.NiemytzkiPlane
public import TopologyByExample.Theorems.ArcConnectedness
public import TopologyByExample.Theorems.CompactHausdorffProperties
public import TopologyByExample.Theorems.CountableDispersionSet
public import TopologyByExample.Theorems.DomainTheoryProperties
public import TopologyByExample.Theorems.GridProperties
public import TopologyByExample.Theorems.HomeomorphInvariance
public import TopologyByExample.Theorems.HomeomorphismGroupProperties
public import TopologyByExample.Theorems.Paracompactness
public import TopologyByExample.Theorems.PolishSpacesProperties
public import TopologyByExample.Theorems.Separation.Bundle01
public import TopologyByExample.Theorems.Submetrizable

/-!
# `TopologyByExample.Spaces.RealAndMetric.Bundle02`

Consolidated from 13 module(s) to reduce build overhead.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/
-- Source: TopologyByExample.Spaces.DoubledZeroLine
section _Consolidated_001

/-!
# A locally arc connected space with a countable dispersion set, not a d-space

The points are the reals together with one extra point `dup`. A set is open when its trace on
`ℝ` is open and, if it contains `0` or `dup`, it is the whole space. So `0` and `dup` have the
same neighbourhoods and the space is not `T₀`, hence not a d-space.

* The inclusion of `ℝ` is continuous, so segments are arcs; the map sending `t < 1` to `a + t` and
  `1` to `dup` is an arc from `a` to `dup`. Hence the space is arc connected, and since every
  proper open set misses `0` and `dup`, small open intervals avoiding `0` give arc-connected
  neighbourhoods elsewhere: the space is locally arc connected.
* Removing the countable set `ℚ ∪ {dup}` leaves the irrationals with their usual topology, which
  are totally disconnected (two irrationals are separated by a rational).

The declarations are in the namespace `TopologyByExample.DoubledZeroLine`.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology unitInterval

namespace TopologyByExample.DoubledZeroLine

/-- The reals with a duplicate of `0`. -/
inductive GP : Type
  /-- A real number. -/
  | re (r : ℝ) : GP
  /-- The duplicate of `0`. -/
  | dup : GP

open GP

theorem re_injective : Function.Injective re := fun _ _ h ↦ by cases h; rfl

/-- Open sets: open trace on `ℝ`, and the whole space if they contain `0` or `dup`. -/
instance : TopologicalSpace GP where
  IsOpen U := (re 0 ∈ U ∨ dup ∈ U → U = univ) ∧ IsOpen (re ⁻¹' U)
  isOpen_univ := ⟨fun _ ↦ rfl, isOpen_univ⟩
  isOpen_inter U V hU hV := by
    refine ⟨fun h ↦ ?_, hU.2.inter hV.2⟩
    rcases h with h | h
    · rw [hU.1 (Or.inl h.1), hV.1 (Or.inl h.2), univ_inter]
    · rw [hU.1 (Or.inr h.1), hV.1 (Or.inr h.2), univ_inter]
  isOpen_sUnion S hS := by
    refine ⟨fun h ↦ ?_, ?_⟩
    · rcases h with ⟨u, hu, h⟩ | ⟨u, hu, h⟩
      · exact eq_univ_of_univ_subset ((hS u hu).1 (Or.inl h) ▸ subset_sUnion_of_mem hu)
      · exact eq_univ_of_univ_subset ((hS u hu).1 (Or.inr h) ▸ subset_sUnion_of_mem hu)
    · rw [preimage_sUnion]
      exact isOpen_biUnion fun u hu ↦ (hS u hu).2

theorem isOpen_iff {U : Set GP} :
    IsOpen U ↔ (re 0 ∈ U ∨ dup ∈ U → U = univ) ∧ IsOpen (re ⁻¹' U) := Iff.rfl

theorem continuous_re : Continuous re := continuous_def.2 fun _ hU ↦ hU.2

/-- An open set of reals avoiding `0` is open in `GP`. -/
theorem isOpen_re_image {A : Set ℝ} (hA : IsOpen A) (h0 : (0 : ℝ) ∉ A) : IsOpen (re '' A) := by
  refine ⟨fun h ↦ ?_, by rwa [re_injective.preimage_image]⟩
  rcases h with ⟨a, ha, h⟩ | ⟨a, -, h⟩
  · exact (h0 (re_injective h ▸ ha)).elim
  · cases h

theorem not_dSpace : ¬ DSpace GP := by
  intro h
  have := h.t0
  have hins : Inseparable (re 0) dup := by
    rw [inseparable_iff_forall_isOpen]
    intro s hs
    constructor
    · intro h0; rw [hs.1 (Or.inl h0)]; trivial
    · intro h0; rw [hs.1 (Or.inr h0)]; trivial
  exact absurd hins.eq (by simp)

/-- The arc from `re a` to `dup`. -/
noncomputable def toDup (a : ℝ) : Path (re a) dup where
  toFun t := if (t : ℝ) = 1 then dup else re (a + t)
  continuous_toFun := by
    refine continuous_def.2 fun U hU ↦ ?_
    by_cases hUu : U = univ
    · simp [hUu]
    have hdup : dup ∉ U := fun h ↦ hUu (hU.1 (Or.inr h))
    have : (fun t : I ↦ if (t : ℝ) = 1 then dup else re (a + t)) ⁻¹' U =
        {t : I | (t : ℝ) ≠ 1} ∩ ((fun t : I ↦ a + t) ⁻¹' (re ⁻¹' U)) := by
      ext t
      by_cases ht : t = 1
      · subst ht; simp [hdup]
      · simp [ht]
    rw [this]
    exact (isOpen_ne_fun continuous_subtypeVal continuous_const).inter
      (hU.2.preimage (continuous_const.add continuous_subtypeVal))
  source' := by simp
  target' := by simp

theorem toDup_injective (a : ℝ) : Function.Injective (toDup a) := by
  intro s t h
  change (if (s : ℝ) = 1 then dup else re (a + s)) = if (t : ℝ) = 1 then dup else re (a + t) at h
  by_cases hs : (s : ℝ) = 1 <;> by_cases ht : (t : ℝ) = 1 <;> simp only [hs, ht, ↓reduceIte] at h
  · exact Subtype.ext (hs.trans ht.symm)
  · cases h
  · cases h
  · exact Subtype.ext (by simpa using re_injective h)

/-- The segment arc between two reals inside a convex set, pushed into `GP`. -/
theorem exists_segment {A : Set ℝ} (hA : Convex ℝ A) {a b : ℝ} (ha : a ∈ A) (hb : b ∈ A)
    (hab : a ≠ b) :
    ∃ p : Path (⟨re a, a, ha, rfl⟩ : re '' A) ⟨re b, b, hb, rfl⟩, Function.Injective p := by
  have hmem : ∀ t : I, a + (t : ℝ) * (b - a) ∈ A := fun t ↦ by
    simpa [smul_eq_mul] using hA.add_smul_sub_mem ha hb ⟨t.property.1, t.property.2⟩
  refine ⟨⟨⟨fun t ↦ ⟨re (a + t * (b - a)), _, hmem t, rfl⟩, ?_⟩, ?_, ?_⟩, ?_⟩
  · exact (continuous_re.comp (continuous_const.add
      (continuous_subtypeVal.mul continuous_const))).subtype_mk _
  · simp
  · simp
  · intro s t h
    have h' := re_injective (congrArg Subtype.val h)
    exact Subtype.ext (mul_right_cancel₀ (sub_ne_zero.2 (Ne.symm hab)) (by linarith))

instance : InjectivelyPathConnectedSpace GP := by
  have hre : ∀ a, ∀ y, re a ≠ y → ∃ p : Path (re a) y, Function.Injective p := by
    intro a y hy
    cases y with
    | dup => exact ⟨toDup a, toDup_injective a⟩
    | re b =>
      have hab : a ≠ b := fun h ↦ hy (h ▸ rfl)
      obtain ⟨p, hp⟩ := exists_segment convex_univ (mem_univ a) (mem_univ b) hab
      exact ⟨p.map continuous_subtypeVal, Subtype.val_injective.comp hp⟩
  refine ⟨fun x y hxy ↦ ?_⟩
  cases x with
  | re a => exact hre a y hxy
  | dup =>
    cases y with
    | dup => exact (hxy rfl).elim
    | re b =>
      obtain ⟨p, hp⟩ := hre b dup (by simp)
      exact ⟨p.symm, hp.comp (fun s t h ↦ by simpa using h)⟩

instance : LocallyInjectivelyPathConnectedSpace GP := by
  refine ⟨fun x U hU hxU ↦ ?_⟩
  by_cases hUu : U = univ
  · subst hUu
    exact ⟨univ, isOpen_univ, mem_univ x, subset_rfl,
      injectivelyPathConnectedSpace_of_homeomorph (Homeomorph.Set.univ GP).symm inferInstance⟩
  cases x with
  | dup => exact (hUu (hU.1 (Or.inr hxU))).elim
  | re r =>
    have hr : r ≠ 0 := fun h ↦ hUu (hU.1 (Or.inl (h ▸ hxU)))
    obtain ⟨δ, hδ, hball⟩ := Metric.isOpen_iff.1 hU.2 r hxU
    set ε := min δ |r| with hε
    have hεpos : 0 < ε := lt_min hδ (abs_pos.2 hr)
    have h0 : (0 : ℝ) ∉ Metric.ball r ε := by
      intro h
      rw [Metric.mem_ball, Real.dist_eq, zero_sub, abs_neg] at h
      exact absurd (h.trans_le (min_le_right _ _)) (lt_irrefl _)
    refine ⟨re '' Metric.ball r ε, isOpen_re_image Metric.isOpen_ball h0,
      ⟨r, Metric.mem_ball_self hεpos, rfl⟩, ?_, ⟨fun p q hpq ↦ ?_⟩⟩
    · rintro _ ⟨s, hs, rfl⟩
      exact hball (Metric.ball_subset_ball (min_le_left _ _) hs)
    · obtain ⟨_, a, ha, rfl⟩ := p
      obtain ⟨_, b, hb, rfl⟩ := q
      exact exists_segment (convex_ball r ε) ha hb (fun h ↦ hpq (by subst h; rfl))

theorem hasCountableDispersionSet : HasCountableDispersionSet GP := by
  refine ⟨insert dup (re '' range ((↑) : ℚ → ℝ)),
    ((countable_range _).image _).insert dup, ?_⟩
  have key : ∀ t ⊆ (insert dup (re '' range ((↑) : ℚ → ℝ)))ᶜ, IsPreconnected t →
      ∀ x y : ℝ, re x ∈ t → re y ∈ t → x < y → False := by
    intro t ht htc x y hx hy hxy
    obtain ⟨q, hxq, hqy⟩ := exists_rat_btwn hxy
    have hirr : ∀ r : ℝ, re r ∈ t → ∀ q' : ℚ, r ≠ q' := fun r hr q' h ↦
      ht hr (mem_insert_of_mem _ ⟨r, ⟨q', h.symm⟩, rfl⟩)
    have hz : ∀ r : ℝ, re r ∈ t → r ≠ 0 := fun r hr h ↦ hirr r hr 0 (by simp [h])
    obtain ⟨z, hzt, ⟨a, ⟨ha, -⟩, rfl⟩, ⟨b, ⟨hb, -⟩, hba⟩⟩ := htc
      (re '' {r | r < q ∧ r ≠ 0}) (re '' {r | (q : ℝ) < r ∧ r ≠ 0})
      (isOpen_re_image ((isOpen_lt continuous_id continuous_const).inter isOpen_ne) (by simp))
      (isOpen_re_image ((isOpen_lt continuous_const continuous_id).inter isOpen_ne) (by simp))
      (fun z hzt ↦ by
        cases z with
        | dup => exact (ht hzt (mem_insert _ _)).elim
        | re r =>
          rcases lt_or_gt_of_ne (hirr r hzt q) with h | h
          · exact Or.inl ⟨r, ⟨h, hz r hzt⟩, rfl⟩
          · exact Or.inr ⟨r, ⟨h, hz r hzt⟩, rfl⟩)
      ⟨re x, hx, x, ⟨hxq, hz x hx⟩, rfl⟩ ⟨re y, hy, y, ⟨hqy, hz y hy⟩, rfl⟩
    rw [re_injective hba] at hb
    linarith
  intro t ht htc p hp p' hp'
  cases p with
  | dup => exact (ht hp (mem_insert _ _)).elim
  | re x =>
    cases p' with
    | dup => exact (ht hp' (mem_insert _ _)).elim
    | re y =>
      rcases lt_trichotomy x y with h | rfl | h
      · exact (key t ht htc x y hp hp' h).elim
      · rfl
      · exact (key t ht htc y x hp' hp h).elim

end TopologyByExample.DoubledZeroLine

end

end _Consolidated_001

-- Source: TopologyByExample.Spaces.IrrationalWinding
section _Consolidated_002

/-!
# The irrational winding line

Give `ℝ` the topology induced by `t ↦ (t, √2 t)` into the torus `AddCircle 1 × AddCircle 1`.

* The map is an additive homomorphism, so translations are homeomorphisms and the space is
  homogeneous. The topology is coarser than the usual one, so straight segments are injective
  paths and the space is arc connected.
* Near `0` let `ℓ` lift a point of the circle to `[-1/2, 1/2)`, continuous away from `-1/2`. On
  the neighbourhood `U` of `0` where both coordinates lift into `(-1/4, 1/4)`, the continuous map
  `ℓ (√2 t) - √2 ℓ t` takes values in the countable set `√2 ℤ - ℤ`, so it vanishes on any
  connected neighbourhood `V ⊆ U` of `0`, which forces `V ⊆ (-1/4, 1/4)`. But irrational
  rotation is dense, so `V` contains a nonzero integer. Hence the space is not locally connected.

The declarations are in the namespace `TopologyByExample.IrrationalWinding`.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

open Set Filter Topology

namespace TopologyByExample.IrrationalWinding

local instance : Fact ((0 : ℝ) < 1) := ⟨one_pos⟩

/-- The circle `ℝ / ℤ`. -/
abbrev Circ : Type := AddCircle (1 : ℝ)

/-- The winding map into the torus. -/
def F (t : ℝ) : Circ × Circ := ((t : Circ), ((√2 * t : ℝ) : Circ))

theorem continuous_F : Continuous F :=
  (AddCircle.continuous_mk' 1).prodMk
    ((AddCircle.continuous_mk' 1).comp (continuous_const.mul continuous_id))

theorem F_add (s t : ℝ) : F (s + t) = F s + F t := by
  simp [F, mul_add]

/-- The real line with the topology induced by the winding map. -/
def Wind : Type := ℝ

/-- The identity from `ℝ`. -/
def ofR : ℝ → Wind := id

/-- The identity to `ℝ`. -/
def toR : Wind → ℝ := id

instance : TopologicalSpace Wind := TopologicalSpace.induced (F ∘ toR) inferInstance

theorem continuous_F_toR : Continuous (F ∘ toR) := continuous_induced_dom

theorem continuous_ofR : Continuous ofR := continuous_induced_rng.2 continuous_F

/-- Translation by `s`. -/
def translate (s : ℝ) : Wind ≃ₜ Wind where
  toFun t := ofR (toR t + s)
  invFun t := ofR (toR t - s)
  left_inv t := add_sub_cancel_right (toR t) s
  right_inv t := sub_add_cancel (toR t) s
  continuous_toFun := continuous_induced_rng.2 <| by
    have : ((F ∘ toR) ∘ fun t ↦ ofR (toR t + s)) = fun t ↦ (F ∘ toR) t + F s :=
      funext fun t ↦ F_add _ _
    rw [this]
    exact continuous_F_toR.add continuous_const
  continuous_invFun := continuous_induced_rng.2 <| by
    have : ((F ∘ toR) ∘ fun t ↦ ofR (toR t - s)) = fun t ↦ (F ∘ toR) t + F (-s) :=
      funext fun t ↦ F_add _ _
    rw [this]
    exact continuous_F_toR.add continuous_const

instance : HomogeneousSpace Wind :=
  ⟨fun x y ↦ ⟨translate (toR y - toR x), by
    change toR x + (toR y - toR x) = toR y
    ring⟩⟩

instance : InjectivelyPathConnectedSpace Wind := by
  refine ⟨fun x y hxy ↦ ?_⟩
  refine ⟨⟨⟨fun t ↦ ofR (toR x + (t : ℝ) * (toR y - toR x)),
    continuous_ofR.comp (by fun_prop)⟩, ?_, ?_⟩, ?_⟩
  · change toR x + ((0 : unitInterval) : ℝ) * (toR y - toR x) = toR x
    rw [Set.Icc.coe_zero, zero_mul, add_zero]
  · change toR x + ((1 : unitInterval) : ℝ) * (toR y - toR x) = toR y
    rw [Set.Icc.coe_one, one_mul, add_sub_cancel]
  intro s t hst
  have hd : toR y - toR x ≠ 0 := sub_ne_zero.2 fun h ↦ hxy h.symm
  have h1 : toR x + (s : ℝ) * (toR y - toR x) = toR x + t * (toR y - toR x) := hst
  exact Subtype.ext (mul_right_cancel₀ hd (add_left_cancel h1))

/-- The lift of the circle to `[-1/2, 1/2)`. -/
def ℓ (a : Circ) : ℝ := (AddCircle.equivIco 1 (-(1 / 2)) a : ℝ)

theorem continuousOn_ℓ : ContinuousOn ℓ {((-(1 / 2) : ℝ) : Circ)}ᶜ := fun _ hx ↦
  (continuous_subtypeVal.continuousAt.comp
    (AddCircle.continuousAt_equivIco 1 (-(1 / 2)) hx)).continuousWithinAt

theorem coe_ℓ (a : Circ) : ((ℓ a : ℝ) : Circ) = a := AddCircle.coe_equivIco

theorem ℓ_coe {x : ℝ} (hx : x ∈ Ico (-(1 / 2)) (1 / 2)) : ℓ x = x := by
  have hx' : x ∈ Ico (-(1 / 2)) (-(1 / 2) + 1) := by
    constructor <;> linarith [hx.1, hx.2]
  simp [ℓ, AddCircle.equivIco_coe_eq hx']

theorem ℓ_zero : ℓ 0 = 0 := by
  have := ℓ_coe (x := 0) ⟨by norm_num, by norm_num⟩
  simpa using this

theorem exists_int_of_coe_eq {x y : ℝ} (h : (x : Circ) = y) : ∃ n : ℤ, x - y = n := by
  obtain ⟨n, hn⟩ := (AddCircle.coe_eq_zero_iff (p := (1 : ℝ)) (x := x - y)).1
    (by rw [AddCircle.coe_sub, h, sub_self])
  exact ⟨n, by rw [← hn]; simp⟩

theorem ℓ_coe_sub (x : ℝ) : ∃ n : ℤ, ℓ x = x - n := by
  obtain ⟨n, hn⟩ := exists_int_of_coe_eq (coe_ℓ (x : Circ)).symm
  exact ⟨n, by linarith⟩

/-- The open set of the circle where the lift lies in `(-1/4, 1/4)`. -/
def O : Set Circ := {((-(1 / 2) : ℝ) : Circ)}ᶜ ∩ ℓ ⁻¹' Ioo (-(1 / 4)) (1 / 4)

theorem isOpen_O : IsOpen O :=
  continuousOn_ℓ.isOpen_inter_preimage isOpen_compl_singleton isOpen_Ioo

/-- The neighbourhood of `0` in the winding line. -/
def U : Set Wind := (F ∘ toR) ⁻¹' (O ×ˢ O)

theorem zero_mem_O : (0 : Circ) ∈ O := by
  refine ⟨fun h ↦ ?_, by simp [ℓ_zero]⟩
  have := congrArg ℓ h
  rw [ℓ_zero, ℓ_coe ⟨le_rfl, by norm_num⟩] at this
  norm_num at this

/-- A preconnected countable set of reals containing `a` is `{a}`. -/
theorem eq_of_isPreconnected_countable {s : Set ℝ} (hs : IsPreconnected s) (hc : s.Countable)
    {a b : ℝ} (ha : a ∈ s) (hb : b ∈ s) : b = a := by
  by_contra hne
  rcases lt_or_gt_of_ne hne with h | h
  · have := (hc.mono (hs.Icc_subset hb ha))
    have h' := Cardinal.mk_Icc_real h
    rw [← Cardinal.le_aleph0_iff_set_countable] at this
    exact absurd (h' ▸ this) (not_le.2 Cardinal.aleph0_lt_continuum)
  · have := (hc.mono (hs.Icc_subset ha hb))
    have h' := Cardinal.mk_Icc_real h
    rw [← Cardinal.le_aleph0_iff_set_countable] at this
    exact absurd (h' ▸ this) (not_le.2 Cardinal.aleph0_lt_continuum)

theorem not_locallyConnectedSpace : ¬LocallyConnectedSpace Wind := by
  intro hlc
  have hU : IsOpen U := (isOpen_O.prod isOpen_O).preimage continuous_F_toR
  have h0 : ofR 0 ∈ U := by
    change ((0 : ℝ) : Circ) ∈ O ∧ ((√2 * 0 : ℝ) : Circ) ∈ O
    simpa using zero_mem_O
  obtain ⟨V, ⟨hVo, h0V, hVc⟩, hVU⟩ :=
    (LocallyConnectedSpace.open_connected_basis (ofR 0)).mem_iff.1 (hU.mem_nhds h0)
  let g : Wind → ℝ := fun t ↦ ℓ ((√2 * toR t : ℝ) : Circ) - √2 * ℓ (toR t : Circ)
  have hg : ContinuousOn g U := by
    have h1 : ContinuousOn (fun t : Wind ↦ ℓ (toR t : Circ)) U :=
      continuousOn_ℓ.comp (continuous_fst.comp continuous_F_toR).continuousOn
        fun t ht ↦ ht.1.1
    have h2 : ContinuousOn (fun t : Wind ↦ ℓ ((√2 * toR t : ℝ) : Circ)) U :=
      continuousOn_ℓ.comp (continuous_snd.comp continuous_F_toR).continuousOn
        fun t ht ↦ ht.2.1
    exact h2.sub (continuousOn_const.mul h1)
  have hrange : g '' V ⊆ range fun p : ℤ × ℤ ↦ √2 * p.1 - p.2 := by
    rintro _ ⟨t, -, rfl⟩
    obtain ⟨k, hk⟩ := ℓ_coe_sub (toR t)
    obtain ⟨m, hm⟩ := ℓ_coe_sub (√2 * toR t)
    exact ⟨(k, m), by simp only [g, hk, hm]; ring⟩
  have hzero : ∀ t ∈ V, g t = 0 := fun t ht ↦ by
    have := eq_of_isPreconnected_countable (hVc.isPreconnected.image g (hg.mono hVU))
      ((countable_range _).mono hrange) (mem_image_of_mem g h0V) (mem_image_of_mem g ht)
    simpa [g, ofR, toR, ℓ_zero] using this
  -- points of `V` lie in `(-1/4, 1/4)`
  have hsmall : ∀ t ∈ V, ℓ (toR t : Circ) = toR t := fun t ht ↦ by
    obtain ⟨k, hk⟩ := ℓ_coe_sub (toR t)
    obtain ⟨m, hm⟩ := ℓ_coe_sub (√2 * toR t)
    have h := hzero t ht
    simp only [g, hk, hm] at h
    have hk0 : k = 0 := by
      by_contra hk0
      refine irrational_sqrt_two.ne_rational m k ?_
      field_simp
      linarith
    simp [hk, hk0]
  -- density of irrational rotation
  obtain ⟨W, hW, hVW⟩ := isOpen_induced_iff.1 hVo
  let N : Set Circ := (fun a ↦ ((0 : Circ), a)) ⁻¹' W
  have hN : IsOpen N := hW.preimage (continuous_const.prodMk continuous_id)
  have h0N : (0 : Circ) ∈ N := by
    have : ofR 0 ∈ (F ∘ toR) ⁻¹' W := hVW ▸ h0V
    have hF0 : F 0 = ((0 : Circ), (0 : Circ)) := by simp [F]
    change F 0 ∈ W at this
    rwa [hF0] at this
  obtain ⟨x, hx, hx0⟩ : ∃ x : ℝ, (x : Circ) ∈ N ∧ (x : Circ) ≠ 0 := by
    have hpre : IsOpen (((↑) : ℝ → Circ) ⁻¹' N) := hN.preimage (AddCircle.continuous_mk' 1)
    obtain ⟨δ, hδ, hball⟩ := Metric.isOpen_iff.1 hpre 0 (by simpa using h0N)
    refine ⟨min (δ / 2) (1 / 4), hball ?_, fun h ↦ ?_⟩
    · rw [Metric.mem_ball, Real.dist_eq, sub_zero, abs_of_pos (by positivity)]
      exact (min_le_left _ _).trans_lt (half_lt_self hδ)
    · have := congrArg ℓ h
      rw [ℓ_zero, ℓ_coe ⟨by linarith [(by positivity : 0 < min (δ / 2) (1 / 4))],
        (min_le_right _ _).trans_lt (by norm_num)⟩] at this
      exact (by positivity : (0 : ℝ) < min (δ / 2) (1 / 4)).ne' this
  have hd : DenseRange (· • ((√2 : ℝ) : Circ) : ℤ → Circ) :=
    AddCircle.denseRange_zsmul_coe_iff.2 (by simpa using irrational_sqrt_two)
  obtain ⟨k, hk⟩ := hd.exists_mem_open (hN.inter isOpen_compl_singleton) ⟨x, hx, hx0⟩
  have hkV : ofR (k : ℝ) ∈ V := by
    rw [← hVW]
    change F k ∈ W
    have h1 : ((k : ℝ) : Circ) = 0 :=
      (AddCircle.coe_eq_zero_iff (p := (1 : ℝ))).2 ⟨k, by simp⟩
    have h2 : ((√2 * k : ℝ) : Circ) = k • ((√2 : ℝ) : Circ) := by
      rw [← AddCircle.coe_zsmul, zsmul_eq_mul, mul_comm]
    have hF : F k = ((0 : Circ), k • ((√2 : ℝ) : Circ)) := by
      simp only [F, h1, h2]
    rw [hF]
    exact hk.1
  have := hsmall _ hkV
  have hk0 : (k : ℝ) = 0 := by
    have h1 : ((k : ℝ) : Circ) = 0 :=
      (AddCircle.coe_eq_zero_iff (p := (1 : ℝ))).2 ⟨k, by simp⟩
    change ℓ ((k : ℝ) : Circ) = k at this
    rw [h1, ℓ_zero] at this
    exact this.symm
  refine hk.2 ?_
  have : k = 0 := by exact_mod_cast hk0
  simp [this]

theorem not_locallyInjectivelyPathConnectedSpace : ¬LocallyInjectivelyPathConnectedSpace Wind
    := fun _ ↦
  not_locallyConnectedSpace inferInstance

end TopologyByExample.IrrationalWinding

end

end _Consolidated_002

-- Source: TopologyByExample.Spaces.IrrationalWindingLine
section _Consolidated_003

/-!
# The irrational winding line on the 2-torus

`TopologyByExample.IrrationalWindingLine` is `ℝ` equipped with the topology induced by the
injective homomorphism
`φ : ℝ → ℂ × ℂ`, `t ↦ (exp (2π i t), exp (2π i √2 t))`.

## Main results

* `TopologyByExample.IrrationalWindingLine.admitsTopologicalGroupStructure`
* `TopologyByExample.IrrationalWindingLine.homogeneousSpace`
* `TopologyByExample.IrrationalWindingLine.arcConnectedSpace`
* `TopologyByExample.IrrationalWindingLine.not_locallyConnectedSpace`
* `TopologyByExample.IrrationalWindingLine.not_locallyPathConnectedSpace`
* `TopologyByExample.IrrationalWindingLine.not_locallyArcConnectedSpace`

This file was written by Antigravity (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace Complex Real

namespace TopologyByExample

/-- The irrational winding line: underlying additive group `ℝ`, with the topology induced by
`t ↦ (exp (2π i t), exp (2π i √2 t)) ∈ ℂ × ℂ`. -/
def IrrationalWindingLine : Type := ℝ

namespace IrrationalWindingLine

/-- View a point of `IrrationalWindingLine` as a real number. -/
def toReal (t : IrrationalWindingLine) : ℝ := t

/-- View a real number as a point of `IrrationalWindingLine`. -/
def ofReal (r : ℝ) : IrrationalWindingLine := r

@[simp] theorem toReal_ofReal (r : ℝ) : (ofReal r).toReal = r := rfl

/-- The exponential map `t ↦ (exp (2π i t), exp (2π i √2 t))` into `ℂ × ℂ`. -/
noncomputable def windingMap (t : IrrationalWindingLine) : ℂ × ℂ :=
  (Complex.exp (2 * (Real.pi : ℂ) * Complex.I * (t.toReal : ℂ)),
   Complex.exp (2 * (Real.pi : ℂ) * Complex.I * ((Real.sqrt 2 * t.toReal : ℝ) : ℂ)))

private theorem continuous_windingMap_real :
    Continuous (fun t : ℝ ↦ windingMap (ofReal t)) := by
  refine Continuous.prodMk ?_ ?_
  · exact Complex.continuous_exp.comp (continuous_const.mul Complex.continuous_ofReal)
  · exact Complex.continuous_exp.comp
      (continuous_const.mul (Complex.continuous_ofReal.comp (continuous_const.mul continuous_id)))

instance : AddCommGroup IrrationalWindingLine := show AddCommGroup ℝ from inferInstance

@[simp] theorem toReal_zero : (0 : IrrationalWindingLine).toReal = 0 := rfl

@[simp] theorem toReal_add (x y : IrrationalWindingLine) :
    (x + y).toReal = x.toReal + y.toReal := rfl

@[simp] theorem toReal_neg (x : IrrationalWindingLine) : (-x).toReal = -x.toReal := rfl

@[simp] theorem windingMap_zero : windingMap 0 = (1, 1) := by
  simp [windingMap]

noncomputable instance : TopologicalSpace IrrationalWindingLine :=
  TopologicalSpace.induced windingMap inferInstance

/-- `IrrationalWindingLine` is a topological additive group. -/
instance : IsTopologicalAddGroup IrrationalWindingLine where
  continuous_add := by
    change Continuous (fun p : IrrationalWindingLine × IrrationalWindingLine ↦ p.1 + p.2)
    rw [continuous_induced_rng]
    have heq : (windingMap ∘ fun p : IrrationalWindingLine × IrrationalWindingLine ↦ p.1 + p.2) =
        fun p ↦ ((windingMap p.1).1 * (windingMap p.2).1,
                 (windingMap p.1).2 * (windingMap p.2).2) := by
      ext p <;> simp only [Function.comp_apply, windingMap, toReal_add, ← Complex.exp_add]
      · congr 1; push_cast; ring
      · congr 1; push_cast; ring
    rw [heq]
    have hwm : Continuous windingMap := continuous_induced_dom
    have h1 : Continuous (fun p : IrrationalWindingLine × IrrationalWindingLine ↦
        windingMap p.1) := hwm.comp continuous_fst
    have h2 : Continuous (fun p : IrrationalWindingLine × IrrationalWindingLine ↦
        windingMap p.2) := hwm.comp continuous_snd
    exact ((continuous_fst.comp h1).mul (continuous_fst.comp h2)).prodMk
      ((continuous_snd.comp h1).mul (continuous_snd.comp h2))
  continuous_neg := by
    change Continuous (fun x : IrrationalWindingLine ↦ -x)
    rw [continuous_induced_rng]
    have heq : (windingMap ∘ fun x : IrrationalWindingLine ↦ -x) =
        fun x ↦ ((windingMap x).1⁻¹, (windingMap x).2⁻¹) := by
      ext x <;> simp only [Function.comp_apply, windingMap, toReal_neg, ← Complex.exp_neg]
      · congr 1; push_cast; ring
      · congr 1; push_cast; ring
    rw [heq]
    have hwm : Continuous windingMap := continuous_induced_dom
    have h1 : Continuous (fun x : IrrationalWindingLine ↦ (windingMap x).1) :=
      continuous_fst.comp hwm
    have h2 : Continuous (fun x : IrrationalWindingLine ↦ (windingMap x).2) :=
      continuous_snd.comp hwm
    exact (h1.inv₀ fun x ↦ Complex.exp_ne_zero _).prodMk (h2.inv₀ fun x ↦ Complex.exp_ne_zero _)

/-- `IrrationalWindingLine` admits a topological group structure. -/
theorem admitsTopologicalGroupStructure :
    AdmitsTopologicalGroupStructure IrrationalWindingLine := by
  let g : Group IrrationalWindingLine :=
    { mul := (· + ·)
      one := 0
      inv := (- ·)
      mul_assoc := add_assoc
      one_mul := zero_add
      mul_one := add_zero
      inv_mul_cancel := neg_add_cancel }
  refine ⟨g, ?_⟩
  exact
    { continuous_mul := continuous_add
      continuous_inv := continuous_neg }

/-- `IrrationalWindingLine` is homogeneous (every topological group is homogeneous). -/
theorem homogeneousSpace : HomogeneousSpace IrrationalWindingLine where
  out x y := ⟨Homeomorph.addRight (y - x), by simp⟩

private theorem arg_exp_mul_I_sub (x : ℝ) :
    ∃ k : ℤ, Complex.arg (Complex.exp (2 * (Real.pi : ℂ) * Complex.I * (x : ℂ))) =
      2 * Real.pi * (x - (k : ℝ)) := by
  have heq : 2 * (Real.pi : ℂ) * Complex.I * (x : ℂ) = ((2 * Real.pi * x : ℝ) : ℂ) * Complex.I := by
    push_cast; ring
  rw [heq, Complex.arg_exp_mul_I]
  have htwo_pi : (0 : ℝ) < 2 * Real.pi := by positivity
  refine ⟨toIocDiv htwo_pi (-Real.pi) (2 * Real.pi * x), ?_⟩
  have hdiv := toIocMod_add_toIocDiv_zsmul htwo_pi (-Real.pi) (2 * Real.pi * x)
  rw [zsmul_eq_mul] at hdiv
  linarith

private theorem windingMap_injective : Function.Injective windingMap := by
  intro x y hxy
  have h1 : Complex.arg (windingMap x).1 = Complex.arg (windingMap y).1 :=
    congrArg (fun p : ℂ × ℂ ↦ Complex.arg p.1) hxy
  have h2 : Complex.arg (windingMap x).2 = Complex.arg (windingMap y).2 :=
    congrArg (fun p : ℂ × ℂ ↦ Complex.arg p.2) hxy
  obtain ⟨k₁, hk₁⟩ := arg_exp_mul_I_sub x.toReal
  obtain ⟨k₂, hk₂⟩ := arg_exp_mul_I_sub y.toReal
  obtain ⟨l₁, hl₁⟩ := arg_exp_mul_I_sub (Real.sqrt 2 * x.toReal)
  obtain ⟨l₂, hl₂⟩ := arg_exp_mul_I_sub (Real.sqrt 2 * y.toReal)
  dsimp only [windingMap] at h1 h2
  rw [hk₁, hk₂] at h1
  rw [hl₁, hl₂] at h2
  have htwo_pi : (2 * Real.pi : ℝ) ≠ 0 := by positivity
  have hmr : x.toReal - y.toReal = ((k₁ - k₂ : ℤ) : ℝ) := by
    have := mul_left_cancel₀ htwo_pi h1
    push_cast; linarith
  have hnr : Real.sqrt 2 * (x.toReal - y.toReal) = ((l₁ - l₂ : ℤ) : ℝ) := by
    have := mul_left_cancel₀ htwo_pi h2
    push_cast; linarith
  have hm0 : k₁ - k₂ = 0 := by
    by_contra hm_ne
    have hq : ((((l₁ - l₂ : ℤ) : ℚ) / ((k₁ - k₂ : ℤ) : ℚ) : ℚ) : ℝ) = Real.sqrt 2 := by
      have hm_r : ((k₁ - k₂ : ℤ) : ℝ) ≠ 0 := Int.cast_ne_zero.mpr hm_ne
      rw [hmr] at hnr
      push_cast
      rw [div_eq_iff (by exact_mod_cast hm_r)]
      push_cast at hnr
      linarith
    exact irrational_sqrt_two ⟨((l₁ - l₂ : ℤ) : ℚ) / ((k₁ - k₂ : ℤ) : ℚ), hq⟩
  rw [hm0, Int.cast_zero] at hmr
  change x.toReal = y.toReal
  linarith

/-- `IrrationalWindingLine` is arc connected: linear segments in `ℝ` give embedded arcs
in `IrrationalWindingLine`. -/
theorem arcConnectedSpace : ArcConnectedSpace IrrationalWindingLine where
  exists_arc x y hxy := by
    let x' : ℝ := x
    let y' : ℝ := y
    let f : unitInterval → IrrationalWindingLine :=
      fun t ↦ ofReal ((1 - (t : ℝ)) * x' + (t : ℝ) * y')
    have hf_std : Continuous (fun t : unitInterval ↦ (1 - (t : ℝ)) * x' + (t : ℝ) * y') :=
      ((continuous_const.sub continuous_subtypeVal).mul continuous_const).add
        (continuous_subtypeVal.mul continuous_const)
    have hf : Continuous f := by
      rw [continuous_induced_rng]
      exact continuous_windingMap_real.comp hf_std
    have hfinj : Function.Injective f := by
      intro s t hst
      apply Subtype.ext
      have h1 : ((s : ℝ) - (t : ℝ)) * (y' - x') = 0 := by
        have : (1 - (s : ℝ)) * x' + (s : ℝ) * y' =
            (1 - (t : ℝ)) * x' + (t : ℝ) * y' := hst
        linarith
      rcases mul_eq_zero.1 h1 with hst' | hyx
      · linarith
      · exact (hxy (by change x' = y'; linarith)).elim
    have : T2Space IrrationalWindingLine :=
      (Topology.IsEmbedding.mk ⟨rfl⟩ windingMap_injective).t2Space
    exact ⟨⟨⟨f, hf⟩, by change (1 - (0 : ℝ)) * x' + (0 : ℝ) * y' = x'; ring,
      by change (1 - (1 : ℝ)) * x' + (1 : ℝ) * y' = y'; ring⟩,
      (hf.isClosedEmbedding hfinj).isEmbedding⟩

/-- Pigeonhole lemma: for any `δ > 0`, there is a positive integer `n ≥ 1` such that
`√2 · n` is within `δ` of an integer. -/
private theorem exists_pos_nat_near_int {δ : ℝ} (hδ : 0 < δ) :
    ∃ n : ℕ, 0 < n ∧ ∃ m : ℤ, |Real.sqrt 2 * (n : ℝ) - (m : ℝ)| < δ := by
  obtain ⟨N, hN⟩ := exists_nat_gt (1 / δ)
  have hNpos : 0 < N := by
    by_contra h
    have h0 : N = 0 := Nat.eq_zero_of_not_pos h
    subst h0
    have : (0 : ℝ) < 1 / δ := by positivity
    linarith
  let box : Fin (N + 1) → Fin N := fun k ↦
    ⟨min (N - 1) ⌊(N : ℝ) * Int.fract (Real.sqrt 2 * (k.val : ℝ))⌋₊, by omega⟩
  have hnotinj : ¬ Function.Injective box := by
    intro hinj
    have := Fintype.card_le_of_injective box hinj
    simp at this
  rw [Function.Injective] at hnotinj
  push Not at hnotinj
  obtain ⟨i, j, hij, hne⟩ := hnotinj
  wlog hlt : i.val < j.val generalizing i j
  · exact this j i hij.symm hne.symm (lt_of_le_of_ne (not_lt.1 hlt) (fun h ↦ hne (Fin.ext h.symm)))
  have hfract_lt : ∀ k : Fin (N + 1),
      ⌊(N : ℝ) * Int.fract (Real.sqrt 2 * (k.val : ℝ))⌋₊ < N := fun k ↦ by
    have h1 : Int.fract (Real.sqrt 2 * (k.val : ℝ)) < 1 := Int.fract_lt_one _
    have h2 : (N : ℝ) * Int.fract (Real.sqrt 2 * (k.val : ℝ)) < (N : ℝ) := by
      have hN' : (0 : ℝ) < N := Nat.cast_pos.2 hNpos
      nlinarith
    exact Nat.floor_lt' (by positivity) |>.2 h2
  have hfloor_eq : ⌊(N : ℝ) * Int.fract (Real.sqrt 2 * (i.val : ℝ))⌋₊ =
      ⌊(N : ℝ) * Int.fract (Real.sqrt 2 * (j.val : ℝ))⌋₊ := by
    have h1 := congrArg Fin.val hij
    simp only [box] at h1
    have hi : ⌊(N : ℝ) * Int.fract (Real.sqrt 2 * (i.val : ℝ))⌋₊ ≤ N - 1 :=
      Nat.le_sub_one_of_lt (hfract_lt i)
    have hj : ⌊(N : ℝ) * Int.fract (Real.sqrt 2 * (j.val : ℝ))⌋₊ ≤ N - 1 :=
      Nat.le_sub_one_of_lt (hfract_lt j)
    omega
  have hdiff : |(N : ℝ) * Int.fract (Real.sqrt 2 * (j.val : ℝ)) -
      (N : ℝ) * Int.fract (Real.sqrt 2 * (i.val : ℝ))| < 1 := by
    have hnonneg_i : 0 ≤ (N : ℝ) * Int.fract (Real.sqrt 2 * (i.val : ℝ)) :=
      mul_nonneg (Nat.cast_nonneg N) (Int.fract_nonneg _)
    have hnonneg_j : 0 ≤ (N : ℝ) * Int.fract (Real.sqrt 2 * (j.val : ℝ)) :=
      mul_nonneg (Nat.cast_nonneg N) (Int.fract_nonneg _)
    have hi1 := Nat.floor_le hnonneg_i
    have hi2 := Nat.lt_floor_add_one ((N : ℝ) * Int.fract (Real.sqrt 2 * (i.val : ℝ)))
    have hj1 := Nat.floor_le hnonneg_j
    have hj2 := Nat.lt_floor_add_one ((N : ℝ) * Int.fract (Real.sqrt 2 * (j.val : ℝ)))
    rw [hfloor_eq] at hi1 hi2
    rw [abs_lt]
    constructor <;> linarith
  have hNposR : (0 : ℝ) < N := Nat.cast_pos.2 hNpos
  have hfract_diff : |Int.fract (Real.sqrt 2 * (j.val : ℝ)) -
      Int.fract (Real.sqrt 2 * (i.val : ℝ))| < δ := by
    have h1 : (N : ℝ) * |Int.fract (Real.sqrt 2 * (j.val : ℝ)) -
        Int.fract (Real.sqrt 2 * (i.val : ℝ))| < 1 := by
      rw [← abs_of_pos hNposR, ← abs_mul, mul_sub]
      exact hdiff
    have h2 : |Int.fract (Real.sqrt 2 * (j.val : ℝ)) -
        Int.fract (Real.sqrt 2 * (i.val : ℝ))| < 1 / (N : ℝ) := by
      rwa [lt_div_iff₀' hNposR]
    have h3 : 1 / (N : ℝ) < δ := by
      rw [div_lt_iff₀ hNposR]
      have : 1 < (N : ℝ) * δ := by rwa [div_lt_iff₀ hδ] at hN
      linarith
    exact h2.trans h3
  refine ⟨j.val - i.val, Nat.sub_pos_of_lt hlt,
    ⌊Real.sqrt 2 * (j.val : ℝ)⌋ - ⌊Real.sqrt 2 * (i.val : ℝ)⌋, ?_⟩
  have hcast : ((j.val - i.val : ℕ) : ℝ) = (j.val : ℝ) - (i.val : ℝ) := Nat.cast_sub hlt.le
  rw [hcast]
  have heq : Real.sqrt 2 * ((j.val : ℝ) - (i.val : ℝ)) -
      ((⌊Real.sqrt 2 * (j.val : ℝ)⌋ - ⌊Real.sqrt 2 * (i.val : ℝ)⌋ : ℤ) : ℝ) =
      Int.fract (Real.sqrt 2 * (j.val : ℝ)) - Int.fract (Real.sqrt 2 * (i.val : ℝ)) := by
    simp only [Int.fract, Int.cast_sub]
    ring
  rw [heq]
  exact hfract_diff

/-- `IrrationalWindingLine` is not locally connected: on the open neighbourhood `U` where both
coordinates have positive real part, `t ↦ arg (exp (2π i √2 t)) - √2 * arg (exp (2π i t))` is
continuous and valued in the countable set `{2π(b - √2 a) | a, b : ℤ}`, yet `V` contains
arbitrarily large integer points `t = n` where this function is nonzero. -/
theorem not_locallyConnectedSpace : ¬ LocallyConnectedSpace IrrationalWindingLine := by
  intro hlc
  let H : Set ℂ := {z : ℂ | 0 < z.re}
  have hHo : IsOpen H := isOpen_lt continuous_const Complex.continuous_re
  let U : Set IrrationalWindingLine := windingMap ⁻¹' (H ×ˢ H)
  have hUo : IsOpen U := (hHo.prod hHo).preimage continuous_induced_dom
  have h0U : (0 : IrrationalWindingLine) ∈ U := by
    change windingMap 0 ∈ H ×ˢ H
    simp [H]
  obtain ⟨V, ⟨hVo, h0V, hVc⟩, hVU⟩ := (hlc.open_connected_basis 0).mem_iff.1 (hUo.mem_nhds h0U)
  have hVnhds : V ∈ 𝓝 (0 : IrrationalWindingLine) := hVo.mem_nhds h0V
  rw [nhds_induced] at hVnhds
  obtain ⟨W, hWnhds, hWV⟩ := hVnhds
  rw [Metric.mem_nhds_iff] at hWnhds
  obtain ⟨ε, hεpos, hεsub⟩ := hWnhds
  -- Choose `δ > 0` small enough that `|r| < δ → ‖exp (2π i r) - 1‖ < ε` and `δ ≤ 1 / 4`.
  have hcont_at : ContinuousAt
      (fun r : ℝ ↦ Complex.exp (2 * (Real.pi : ℂ) * Complex.I * (r : ℂ))) 0 :=
    (Complex.continuous_exp.comp (continuous_const.mul Complex.continuous_ofReal)).continuousAt
  have hball := Metric.continuousAt_iff.1 hcont_at ε hεpos
  obtain ⟨δ₀, hδ₀pos, hδ₀⟩ := hball
  let δ : ℝ := min δ₀ (1 / 4)
  have hδpos : 0 < δ := lt_min hδ₀pos (by norm_num)
  obtain ⟨n, hn_pos, m, hm_lt⟩ := exists_pos_nat_near_int hδpos
  have hm_lt_δ₀ : |Real.sqrt 2 * (n : ℝ) - (m : ℝ)| < δ₀ := hm_lt.trans_le (min_le_left _ _)
  have hm_lt_quarter : |Real.sqrt 2 * (n : ℝ) - (m : ℝ)| < 1 / 4 :=
    hm_lt.trans_le (min_le_right _ _)
  have hn_in_V : ofReal (n : ℝ) ∈ V := by
    apply hWV
    apply hεsub
    rw [Metric.mem_ball, Prod.dist_eq, max_lt_iff]
    refine ⟨?_, ?_⟩
    · have h1 : Complex.exp (2 * (Real.pi : ℂ) * Complex.I * ((n : ℝ) : ℂ)) = 1 := by
        have : 2 * (Real.pi : ℂ) * Complex.I * ((n : ℝ) : ℂ) =
            (n : ℕ) * (2 * (Real.pi : ℂ) * Complex.I) := by
          push_cast; ring
        rw [this, Complex.exp_natCast_mul, Complex.exp_two_pi_mul_I, one_pow]
      rw [windingMap_zero]
      dsimp only [windingMap, toReal_ofReal]
      rw [h1]
      simpa using hεpos
    · have h2 : Complex.exp
          (2 * (Real.pi : ℂ) * Complex.I * ((Real.sqrt 2 * (n : ℝ) : ℝ) : ℂ)) =
          Complex.exp
            (2 * (Real.pi : ℂ) * Complex.I *
              ((Real.sqrt 2 * (n : ℝ) - (m : ℝ) : ℝ) : ℂ)) := by
        have hsum : 2 * (Real.pi : ℂ) * Complex.I * ((Real.sqrt 2 * (n : ℝ) : ℝ) : ℂ) =
            2 * (Real.pi : ℂ) * Complex.I *
              ((Real.sqrt 2 * (n : ℝ) - (m : ℝ) : ℝ) : ℂ) +
            (m : ℂ) * (2 * (Real.pi : ℂ) * Complex.I) := by
          push_cast; ring
        rw [hsum, Complex.exp_add, Complex.exp_int_mul_two_pi_mul_I, mul_one]
      have hdist := hδ₀ (show dist (Real.sqrt 2 * (n : ℝ) - (m : ℝ)) 0 < δ₀ by
        simpa [Real.dist_eq] using hm_lt_δ₀)
      rw [windingMap_zero]
      dsimp only [windingMap, toReal_ofReal]
      rw [h2]
      simpa using hdist
  -- Define `ψ : IrrationalWindingLine → ℝ` via `Complex.arg` on `U`.
  let ψ : IrrationalWindingLine → ℝ := fun t ↦
    Complex.arg (windingMap t).2 - Real.sqrt 2 * Complex.arg (windingMap t).1
  have harg_cont : ContinuousOn Complex.arg H := fun z hz ↦
    (Complex.continuousAt_arg (Or.inl hz)).continuousWithinAt
  have hψ_cont : ContinuousOn ψ U := by
    have h1 : ContinuousOn (fun t : IrrationalWindingLine ↦ Complex.arg (windingMap t).2) U :=
      harg_cont.comp (continuous_snd.comp continuous_induced_dom).continuousOn fun t ht ↦ ht.2
    have h2 : ContinuousOn (fun t : IrrationalWindingLine ↦ Complex.arg (windingMap t).1) U :=
      harg_cont.comp (continuous_fst.comp continuous_induced_dom).continuousOn fun t ht ↦ ht.1
    exact h1.sub (continuousOn_const.mul h2)
  have hψ_conn : IsPreconnected (ψ '' V) :=
    hVc.isPreconnected.image ψ (hψ_cont.mono hVU)
  let S : Set ℝ := ⋃ (a : ℤ) (b : ℤ), {2 * Real.pi * (Real.sqrt 2 * (a : ℝ) - (b : ℝ))}
  have hS_count : S.Countable :=
    countable_iUnion fun _ ↦ countable_iUnion fun _ ↦ countable_singleton _
  have hψ_mem : ∀ t : IrrationalWindingLine, ψ t ∈ S := fun t ↦ by
    obtain ⟨a, ha⟩ := arg_exp_mul_I_sub t.toReal
    obtain ⟨b, hb⟩ := arg_exp_mul_I_sub (Real.sqrt 2 * t.toReal)
    refine mem_iUnion.2 ⟨a, mem_iUnion.2 ⟨b, mem_singleton_iff.2 ?_⟩⟩
    dsimp [ψ, windingMap]
    rw [ha, hb]
    ring
  have hsub_S : ψ '' V ⊆ S := by rintro _ ⟨t, -, rfl⟩; exact hψ_mem t
  have hψ_eq : ψ (ofReal (n : ℝ)) = ψ 0 := by
    by_contra hne
    have hIcc_uncount : ∀ {x y : ℝ}, x < y → ¬ (Set.Icc x y).Countable := by
      intro x y hxy hc
      have hcard : Cardinal.mk (Set.Icc x y) ≤ Cardinal.aleph0 :=
        Cardinal.le_aleph0_iff_set_countable.2 hc
      rw [Cardinal.mk_Icc_real hxy] at hcard
      exact not_lt_of_ge hcard Cardinal.aleph0_lt_continuum
    rcases lt_or_gt_of_ne hne with hlt | hgt
    · exact hIcc_uncount hlt (hS_count.mono ((hψ_conn.Icc_subset
        ⟨ofReal (n : ℝ), hn_in_V, rfl⟩ ⟨0, h0V, rfl⟩).trans hsub_S))
    · exact hIcc_uncount hgt (hS_count.mono ((hψ_conn.Icc_subset
        ⟨0, h0V, rfl⟩ ⟨ofReal (n : ℝ), hn_in_V, rfl⟩).trans hsub_S))
  have hψ0 : ψ 0 = 0 := by simp [ψ]
  have hψn : ψ (ofReal (n : ℝ)) = 2 * Real.pi * (Real.sqrt 2 * (n : ℝ) - (m : ℝ)) := by
    have h1 : Complex.exp (2 * (Real.pi : ℂ) * Complex.I * ((n : ℝ) : ℂ)) = 1 := by
      have : 2 * (Real.pi : ℂ) * Complex.I * ((n : ℝ) : ℂ) =
          (n : ℕ) * (2 * (Real.pi : ℂ) * Complex.I) := by
        push_cast; ring
      rw [this, Complex.exp_natCast_mul, Complex.exp_two_pi_mul_I, one_pow]
    have h2 : Complex.exp (2 * (Real.pi : ℂ) * Complex.I * ((Real.sqrt 2 * (n : ℝ) : ℝ) : ℂ)) =
        Complex.exp (((2 * Real.pi * (Real.sqrt 2 * (n : ℝ) - (m : ℝ)) : ℝ) : ℂ) * Complex.I) := by
      have hsum : 2 * (Real.pi : ℂ) * Complex.I * ((Real.sqrt 2 * (n : ℝ) : ℝ) : ℂ) =
          ((2 * Real.pi * (Real.sqrt 2 * (n : ℝ) - (m : ℝ)) : ℝ) : ℂ) * Complex.I +
          (m : ℂ) * (2 * (Real.pi : ℂ) * Complex.I) := by
        push_cast; ring
      rw [hsum, Complex.exp_add, Complex.exp_int_mul_two_pi_mul_I, mul_one]
    have hrange : 2 * Real.pi * (Real.sqrt 2 * (n : ℝ) - (m : ℝ)) ∈ Ioc (-Real.pi) Real.pi := by
      have hpi : 0 < Real.pi := Real.pi_pos
      constructor <;> nlinarith [(abs_lt.1 hm_lt_quarter).1, (abs_lt.1 hm_lt_quarter).2]
    dsimp only [ψ, windingMap, toReal_ofReal]
    rw [h1, Complex.arg_one, mul_zero, sub_zero, h2, Complex.arg_exp_mul_I]
    exact (toIocMod_eq_self _).2 (by simpa [two_mul] using hrange)
  rw [hψ0, hψn] at hψ_eq
  have hzero : Real.sqrt 2 * (n : ℝ) - (m : ℝ) = 0 := by
    have hpi : (2 * Real.pi : ℝ) ≠ 0 := by positivity
    exact (mul_eq_zero.1 hψ_eq).resolve_left hpi
  have hrat : Real.sqrt 2 = ((m : ℚ) / (n : ℚ) : ℚ) := by
    push_cast
    have hn0 : (n : ℝ) ≠ 0 := Nat.cast_ne_zero.2 hn_pos.ne'
    field_simp [hn0]
    linarith
  exact irrational_sqrt_two ⟨(m : ℚ) / (n : ℚ), hrat.symm⟩

/-- `IrrationalWindingLine` is not locally path-connected. -/
theorem not_locallyPathConnectedSpace : ¬ LocallyPathConnectedSpace IrrationalWindingLine :=
  fun _ ↦ not_locallyConnectedSpace inferInstance

/-- `IrrationalWindingLine` is not locally arc-connected. -/
theorem not_locallyArcConnectedSpace : ¬ LocallyArcConnectedSpace IrrationalWindingLine :=
  fun _ ↦ not_locallyPathConnectedSpace inferInstance

end IrrationalWindingLine

end TopologyByExample

end

end _Consolidated_003

-- Source: TopologyByExample.Spaces.IsolatedRationalsLine
section _Consolidated_004

/-!
# The real line with isolated rationals and closed countable sets of irrationals

The space `TopologyByExample.IsolatedRationalsLine`.

Refine the usual topology of the real line by declaring every rational point isolated and every
countable set of irrational points closed. The new topology is finer than the usual one, so the
space is submetrizable. The rationals are still dense, since a neighbourhood of an irrational
point contains a usual neighbourhood minus countably many irrational points. The point `√2` lies
in the closure of the other irrational points (every usual interval is uncountable), but not in
the closure of any countable set of them, which is closed; so the space is not countably tight.
Finally the rationals and the rationals together with `√2` are countable dense sets, and no
autohomeomorphism maps the first onto the second, because it would make `√2` isolated.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample

/-- The real line with the rationals isolated and countable sets of irrationals closed. -/
@[ext]
structure IsolatedRationalsLine where
  /-- The underlying real number. -/
  val : ℝ

namespace IsolatedRationalsLine

/-- The usual topology, pulled back from `ℝ`. -/
@[instance_reducible]
def usualTopology : TopologicalSpace IsolatedRationalsLine :=
  TopologicalSpace.induced val inferInstance

/-- The topology whose open sets containing an irrational point are exactly the sets whose
complement is a countable set of irrational points; sets of rational points are open. -/
@[instance_reducible]
def cocountableIrrationalTopology : TopologicalSpace IsolatedRationalsLine where
  IsOpen s := (∃ x ∈ s, Irrational x.val) → (∀ y ∉ s, Irrational y.val) ∧ sᶜ.Countable
  isOpen_univ _ := ⟨fun _ hy ↦ (hy trivial).elim, by simp⟩
  isOpen_inter s t hs ht := by
    rintro ⟨x, ⟨hxs, hxt⟩, hx⟩
    obtain ⟨hs1, hs2⟩ := hs ⟨x, hxs, hx⟩
    obtain ⟨ht1, ht2⟩ := ht ⟨x, hxt, hx⟩
    refine ⟨fun y hy ↦ ?_, ?_⟩
    · by_cases hys : y ∈ s
      · exact ht1 y fun hyt ↦ hy ⟨hys, hyt⟩
      · exact hs1 y hys
    · rw [compl_inter]
      exact hs2.union ht2
  isOpen_sUnion S hS := by
    rintro ⟨x, hx, hxi⟩
    obtain ⟨s, hsS, hxs⟩ := mem_sUnion.1 hx
    obtain ⟨h1, h2⟩ := hS s hsS ⟨x, hxs, hxi⟩
    exact ⟨fun y hy ↦ h1 y fun hys ↦ hy (mem_sUnion_of_mem hys hsS),
      h2.mono (compl_subset_compl.2 (subset_sUnion_of_mem hsS))⟩

/-- The topology generated by the usual topology and `cocountableIrrationalTopology`. -/
instance : TopologicalSpace IsolatedRationalsLine :=
  usualTopology ⊓ cocountableIrrationalTopology

local notation "X" => IsolatedRationalsLine

/-- The rational points of the space. -/
def ratPoints : Set X := range fun q : ℚ ↦ (⟨q⟩ : X)

/-- A point is a rational point exactly when its value is not irrational. -/
theorem mem_ratPoints_iff {y : X} : y ∈ ratPoints ↔ ¬ Irrational y.val := by
  rw [Irrational, not_not]
  constructor
  · rintro ⟨q, rfl⟩
    exact ⟨q, rfl⟩
  · rintro ⟨q, hq⟩
    exact ⟨q, IsolatedRationalsLine.ext hq⟩

/-- There are countably many rational points. -/
theorem countable_ratPoints : ratPoints.Countable := countable_range _

/-- Sets open in `cocountableIrrationalTopology` are open. -/
theorem isOpen_of_isOpen_cocountableIrrational {s : Set X}
    (h : IsOpen[cocountableIrrationalTopology] s) : IsOpen s :=
  TopologicalSpace.le_def.1 (inf_le_right : (inferInstance : TopologicalSpace X) ≤ _) s h

/-- Neighbourhoods are intersections of a usual neighbourhood and a neighbourhood in
`cocountableIrrationalTopology`. -/
theorem nhds_eq (x : X) :
    𝓝 x = Filter.comap val (𝓝 x.val) ⊓ @nhds X cocountableIrrationalTopology x := by
  rw [← @nhds_induced ℝ X _ val x]
  exact @nhds_inf X usualTopology cocountableIrrationalTopology x

/-- Rational points are isolated. -/
theorem isOpen_singleton_of_mem_ratPoints {x : X} (hx : x ∈ ratPoints) : IsOpen ({x} : Set X) := by
  refine isOpen_of_isOpen_cocountableIrrational ?_
  rintro ⟨y, hy, hyi⟩
  rw [mem_singleton_iff] at hy
  subst hy
  exact (mem_ratPoints_iff.1 hx hyi).elim

/-- A countable set of irrational points is closed. -/
theorem isOpen_compl_of_countable {C : Set X} (hC : C.Countable)
    (hCi : ∀ y ∈ C, Irrational y.val) : IsOpen Cᶜ := by
  refine isOpen_of_isOpen_cocountableIrrational fun _ ↦ ⟨fun y hy ↦ hCi y (not_not.1 hy), ?_⟩
  rw [compl_compl]
  exact hC

/-- The rational points are dense. -/
theorem dense_ratPoints : Dense ratPoints := by
  intro x
  rw [mem_closure_iff_nhds]
  intro t ht
  rw [nhds_eq, Filter.mem_inf_iff] at ht
  obtain ⟨t₁, ht₁, t₂, ht₂, rfl⟩ := ht
  obtain ⟨u, hu, hut⟩ := Filter.mem_comap.1 ht₁
  obtain ⟨s, hst, hs, hxs⟩ := (@mem_nhds_iff X cocountableIrrationalTopology x t₂).1 ht₂
  by_cases hx : Irrational x.val
  · obtain ⟨_, ⟨q, rfl⟩, hy⟩ := Rat.denseRange_cast.inter_nhds_nonempty hu
    refine ⟨⟨q⟩, ⟨hut hy, hst ?_⟩, q, rfl⟩
    by_contra hq
    exact (hs ⟨x, hxs, hx⟩).1 _ hq ⟨q, rfl⟩
  · exact ⟨x, ⟨hut (show x.val ∈ u from mem_of_mem_nhds hu), hst hxs⟩, mem_ratPoints_iff.2 hx⟩

/-- The point `√2`. -/
noncomputable def sqrtTwo : X := ⟨√2⟩

/-- `√2` lies in the closure of the other irrational points. -/
theorem sqrtTwo_mem_closure :
    sqrtTwo ∈ closure {y : X | Irrational y.val ∧ y ≠ sqrtTwo} := by
  rw [mem_closure_iff_nhds]
  intro t ht
  rw [nhds_eq, Filter.mem_inf_iff] at ht
  obtain ⟨t₁, ht₁, t₂, ht₂, rfl⟩ := ht
  obtain ⟨u, hu, hut⟩ := Filter.mem_comap.1 ht₁
  obtain ⟨s, hst, hs, hxs⟩ := (@mem_nhds_iff X cocountableIrrationalTopology _ t₂).1 ht₂
  have hC : (val '' sᶜ ∪ range ((↑) : ℚ → ℝ) ∪ {√2}).Countable :=
    (((hs ⟨_, hxs, irrational_sqrt_two⟩).2.image val).union (countable_range _)).union
      (countable_singleton _)
  obtain ⟨r, hrC, hr⟩ := (hC.dense_compl ℝ).inter_nhds_nonempty hu
  simp only [compl_union, mem_inter_iff, mem_compl_iff, mem_singleton_iff] at hrC
  refine ⟨⟨r⟩, ⟨hut hr, hst ?_⟩, hrC.1.2, fun h ↦ hrC.2 (congrArg val h)⟩
  by_contra h
  exact hrC.1.1 ⟨⟨r⟩, h, rfl⟩

/-- `√2` is not an isolated point. -/
theorem not_isOpen_singleton_sqrtTwo : ¬ IsOpen ({sqrtTwo} : Set X) := by
  intro h
  obtain ⟨y, hy, hyA⟩ := mem_closure_iff.1 sqrtTwo_mem_closure _ h rfl
  exact hyA.2 hy

/-- The space is submetrizable. -/
theorem submetrizableSpace : SubmetrizableSpace X :=
  ⟨⟨usualTopology, inf_le_left, @Topology.IsEmbedding.metrizableSpace X ℝ usualTopology _ _ val
    (@Topology.IsEmbedding.mk X ℝ usualTopology _ val (@Topology.IsInducing.mk X ℝ usualTopology _
      val rfl) fun _ _ h ↦ IsolatedRationalsLine.ext h)⟩⟩

/-- The space is not countably tight. -/
theorem not_countablyTightSpace : ¬ CountablyTightSpace X := by
  rintro ⟨h⟩
  obtain ⟨C, hCA, hC, hxC⟩ := h _ _ sqrtTwo_mem_closure
  have ho := isOpen_compl_of_countable hC fun y hy ↦ (hCA hy).1
  obtain ⟨y, hy, hyC⟩ := mem_closure_iff.1 hxC _ ho fun h ↦ (hCA h).2 rfl
  exact hy hyC

/-- The space is not countable dense homogeneous. -/
theorem not_countableDenseHomogeneousSpace : ¬ CountableDenseHomogeneousSpace X := by
  rintro ⟨h⟩
  obtain ⟨f, hf⟩ := h ratPoints (insert sqrtTwo ratPoints) countable_ratPoints dense_ratPoints
    (countable_ratPoints.insert _) (dense_ratPoints.mono (subset_insert _ _))
  have hmem : sqrtTwo ∈ f '' ratPoints := hf ▸ mem_insert _ _
  obtain ⟨x, hx, hfx⟩ := hmem
  have := f.isOpenMap _ (isOpen_singleton_of_mem_ratPoints hx)
  rw [image_singleton, hfx] at this
  exact not_isOpen_singleton_sqrtTwo this

end IsolatedRationalsLine

end TopologyByExample

end

end _Consolidated_004

-- Source: TopologyByExample.Spaces.LineWithStickyPoint
section _Consolidated_005

/-!
# The real line with a sticky point

`TopologyByExample.LineWithStickyPoint` is the real line with one extra isolated point `p` that
lies in every neighbourhood of `0`. We realise it as the subspace `{q : ℝ × Prop | q.2 → q.1 = 0}`
of the product of the real line with Sierpiński space `Prop`: the points are `(x, False)` for
real `x` and `(0, True)`, the extra point.

* The homotopy `(t, (x, P)) ↦ ((1 - t) x, P ∧ t < 1)` contracts the space to `(0, False)`
  (`TopologyByExample.LineWithStickyPoint.contractibleSpace`).
* The first coordinate is an unbounded continuous real function, so the space is not
  pseudocompact (`TopologyByExample.LineWithStickyPoint.not_pseudocompactSpace`).
* The extra point is open, so an injective path ending there would make `{1}` open in `[0, 1]`;
  hence there is no injective path from `(0, False)` to `(0, True)`
  (`TopologyByExample.LineWithStickyPoint.not_injectivelyPathConnectedSpace`).

The example is elementary and is not claimed as new.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Topology unitInterval

namespace TopologyByExample

/-- The real line with an extra open point clinging to `0`, as a subspace of `ℝ × Prop`. -/
def LineWithStickyPoint : Type := {q : ℝ × Prop // q.2 → q.1 = 0}

namespace LineWithStickyPoint

instance : TopologicalSpace LineWithStickyPoint := instTopologicalSpaceSubtype

/-- The point `(0, False)`, the end of the contraction. -/
def zero : LineWithStickyPoint := ⟨(0, False), fun _ ↦ rfl⟩

/-- The extra point `(0, True)`. -/
def extra : LineWithStickyPoint := ⟨(0, True), fun _ ↦ rfl⟩

lemma eq_extra_iff (q : LineWithStickyPoint) : q = extra ↔ q.val.2 := by
  constructor
  · rintro rfl
    exact trivial
  · intro h
    exact Subtype.ext (Prod.ext (q.property h) (eq_true h))

lemma isOpen_singleton_extra : IsOpen ({extra} : Set LineWithStickyPoint) := by
  have : ({extra} : Set LineWithStickyPoint) = {q | q.val.2} := by
    ext q
    exact eq_extra_iff q
  rw [this, ← continuous_Prop]
  exact continuous_snd.comp continuous_subtypeVal

/-- The real coordinate, a continuous function. -/
def coord : C(LineWithStickyPoint, ℝ) :=
  ⟨fun q ↦ q.val.1, continuous_fst.comp continuous_subtypeVal⟩

/-- The contraction of the space to `zero`. -/
def contraction : ContinuousMap.Homotopy (ContinuousMap.id LineWithStickyPoint)
    (ContinuousMap.const LineWithStickyPoint zero) where
  toFun p := ⟨((1 - (p.1 : ℝ)) * p.2.val.1, p.2.val.2 ∧ (p.1 : ℝ) < 1), fun h ↦ by
    rw [p.2.property h.1, mul_zero]⟩
  continuous_toFun := by
    refine Continuous.subtype_mk (Continuous.prodMk ?_ ?_) _
    · exact (continuous_const.sub (continuous_subtypeVal.comp continuous_fst)).mul
        (continuous_fst.comp (continuous_subtypeVal.comp continuous_snd))
    · have h1 : Continuous fun p : I × LineWithStickyPoint ↦ p.2.val.2 :=
        continuous_snd.comp (continuous_subtypeVal.comp continuous_snd)
      rw [continuous_Prop]
      exact (continuous_Prop.1 h1).inter
        (isOpen_lt (continuous_subtypeVal.comp continuous_fst) continuous_const)
  map_zero_left q := by
    refine Subtype.ext (Prod.ext ?_ ?_)
    · simp
    · simp
  map_one_left q := by
    change _ = zero
    refine Subtype.ext (Prod.ext ?_ ?_)
    · simp [zero]
    · simp [zero]

theorem contractibleSpace : ContractibleSpace LineWithStickyPoint :=
  (contractible_iff_id_nullhomotopic _).2 ⟨zero, ⟨contraction⟩⟩

theorem not_pseudocompactSpace : ¬PseudocompactSpace LineWithStickyPoint := by
  intro h
  obtain ⟨⟨M, hM⟩, -⟩ := h.bddAbove_and_bddBelow_range coord
  have := hM ⟨⟨(M + 1, False), fun h ↦ h.elim⟩, rfl⟩
  change M + 1 ≤ M at this
  linarith

theorem not_injectivelyPathConnectedSpace : ¬InjectivelyPathConnectedSpace LineWithStickyPoint := by
  intro h
  have hne : zero ≠ extra := fun h ↦ by
    simpa [zero] using (eq_extra_iff zero).1 h
  obtain ⟨γ, hγ⟩ := h.exists_injective_path zero extra hne
  have hpre : γ ⁻¹' {extra} = {1} := by
    ext t
    simp only [mem_preimage, mem_singleton_iff]
    constructor
    · intro ht
      exact hγ (ht.trans γ.target.symm)
    · rintro rfl
      exact γ.target
  have hclopen : IsClopen ({1} : Set I) :=
    ⟨isClosed_singleton, hpre ▸ isOpen_singleton_extra.preimage γ.continuous⟩
  rcases isClopen_iff.1 hclopen with h1 | h1
  · exact (singleton_nonempty _).ne_empty h1
  · have : (0 : I) ∈ ({1} : Set I) := h1 ▸ mem_univ 0
    exact zero_ne_one (mem_singleton_iff.1 this)

end LineWithStickyPoint

end TopologyByExample

end

end _Consolidated_005

-- Source: TopologyByExample.Spaces.MichaelLineTimesIrrationals
section _Consolidated_006

/-!
# The Michael line times the irrationals

The product `TopologyByExample.MichaelLine × (ℕ → ℕ)` of the Michael line and the Baire space
`ℕ → ℕ` (which is homeomorphic to the space of irrational numbers) is the classical example of a
product of a paracompact space and a metrizable space that is not normal (E. Michael, 1963). We
show more: it is not even countably paracompact.

Instead of a homeomorphism between `ℕ → ℕ` and the irrationals, the proofs use one continuous map
`TopologyByExample.MichaelLineTimesIrrationals.engel : (ℕ → ℕ) → ℝ`, the value of an Engel-type
series, with three properties: it is continuous (`continuous_engel`), it takes only irrational
values (`irrational_engel`), and on every cylinder it comes arbitrarily close to a rational number
(`exists_mem_cylinder_abs_sub_lt`); `engel_spec` collects them.

## Main statements

* `TopologyByExample.MichaelLineTimesIrrationals.isMeagre_not_mem_closure`: the key lemma. If an
  open set `G` contains every point `(q, f)` with `q` rational and `|q - engel f| ≤ 1 / (n + 1)`,
  then for all `f` outside a meagre set the point `(engel f, f)` lies in the closure of `G`.
* `TopologyByExample.MichaelLineTimesIrrationals.not_normalSpace`: the product is not normal.
* `TopologyByExample.MichaelLineTimesIrrationals.not_countablyParacompactSpace`: the product is
  not countably paracompact.
* `TopologyByExample.MichaelLineTimesIrrationals.baireSpace`: the product is a Baire space.

## References

* E. Michael, *The product of a normal space and a metric space need not be normal*,
  Bull. Amer. Math. Soc. 69 (1963), 375–376.
* L. A. Steen and J. A. Seebach, *Counterexamples in Topology*, Example 85.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter TopologicalSpace PiNat
open scoped Topology

namespace TopologyByExample

namespace MichaelLineTimesIrrationals

/-! ### An Engel series -/

/-- The `k`-th digit `(k + 1) (f k + 3)` of the Engel series attached to `f`. -/
def digit (f : ℕ → ℕ) (k : ℕ) : ℕ := (k + 1) * (f k + 3)

/-- Every digit is at least `3`. -/
theorem three_le_digit (f : ℕ → ℕ) (k : ℕ) : 3 ≤ digit f k := by
  unfold digit; nlinarith

/-- The `k`-th term of the tail of the series from the `m`-th digit on:
`1 / (digit m * digit (m + 1) * ⋯ * digit (m + k))`. -/
def term (m : ℕ) (f : ℕ → ℕ) (k : ℕ) : ℝ :=
  ∏ i ∈ Finset.range (k + 1), ((digit f (m + i) : ℝ))⁻¹

/-- The terms are positive. -/
theorem term_pos (m : ℕ) (f : ℕ → ℕ) (k : ℕ) : 0 < term m f k :=
  Finset.prod_pos fun i _ ↦ inv_pos.2 (by have := three_le_digit f (m + i); positivity)

/-- The `k`-th term is at most `3^{-(k+1)}`. -/
theorem term_le (m : ℕ) (f : ℕ → ℕ) (k : ℕ) : term m f k ≤ (1 / 3) ^ (k + 1) := by
  rw [← Finset.card_range (k + 1), ← Finset.prod_const]
  refine Finset.prod_le_prod₀ (fun i _ ↦ ?_) fun i _ ↦ ?_
  · have := three_le_digit f (m + i); positivity
  · rw [one_div]
    exact inv_anti₀ (by norm_num) (by exact_mod_cast three_le_digit f (m + i))

/-- The geometric series `∑ (1/3)^(k+1)` is summable. -/
theorem summable_geometric_third : Summable fun k : ℕ ↦ ((1 : ℝ) / 3) ^ (k + 1) :=
  (summable_geometric_of_lt_one (by norm_num) (by norm_num)).comp_injective (add_left_injective 1)

/-- The terms are summable. -/
theorem summable_term (m : ℕ) (f : ℕ → ℕ) : Summable (term m f) :=
  .of_nonneg_of_le (fun k ↦ (term_pos m f k).le) (term_le m f) summable_geometric_third

/-- The first term of the tail from the `m`-th digit is `1 / digit m`. -/
theorem term_zero (m : ℕ) (f : ℕ → ℕ) : term m f 0 = ((digit f m : ℝ))⁻¹ := by
  simp [term]

/-- Each later term is `1 / digit m` times a term of the tail from the next digit. -/
theorem term_succ (m : ℕ) (f : ℕ → ℕ) (k : ℕ) :
    term m f (k + 1) = ((digit f m : ℝ))⁻¹ * term (m + 1) f k := by
  rw [term, Finset.prod_range_succ', mul_comm, term, add_zero]
  congr 1
  exact Finset.prod_congr rfl fun i _ ↦ by rw [show m + (i + 1) = m + 1 + i by omega]

/-- The tail of the series from the `m`-th digit on. -/
def tail (m : ℕ) (f : ℕ → ℕ) : ℝ := ∑' k, term m f k

/-- The tails are positive. -/
theorem tail_pos (m : ℕ) (f : ℕ → ℕ) : 0 < tail m f :=
  (summable_term m f).tsum_pos (fun k ↦ (term_pos m f k).le) 0 (term_pos m f 0)

/-- The tails are at most `1 / 2`. -/
theorem tail_le (m : ℕ) (f : ℕ → ℕ) : tail m f ≤ 1 / 2 := by
  calc tail m f ≤ ∑' k : ℕ, ((1 : ℝ) / 3) ^ (k + 1) :=
        (summable_term m f).tsum_le_tsum (term_le m f) summable_geometric_third
    _ = 1 / 2 := by
        simp_rw [pow_succ, tsum_mul_right, tsum_geometric_of_lt_one (by norm_num : (0 : ℝ) ≤ 1 / 3)
          (by norm_num)]
        norm_num

/-- The recursion `tail m = (1 + tail (m + 1)) / digit m`. -/
theorem tail_eq (m : ℕ) (f : ℕ → ℕ) :
    tail m f = ((digit f m : ℝ))⁻¹ * (1 + tail (m + 1) f) := by
  rw [tail, (summable_term m f).tsum_eq_zero_add, term_zero]
  simp_rw [term_succ]
  rw [tsum_mul_left, mul_add, mul_one, tail]

/-- The value `∑ₖ 1 / (digit 0 * ⋯ * digit k)` of the Engel series attached to `f`. -/
def engel (f : ℕ → ℕ) : ℝ := tail 0 f

/-- The product of the first `n` digits. -/
def den (n : ℕ) (f : ℕ → ℕ) : ℕ := ∏ i ∈ Finset.range n, digit f i

/-- The numerator of the `n`-th partial sum, over `den n f`. -/
def num : ℕ → (ℕ → ℕ) → ℕ
  | 0, _ => 0
  | n + 1, f => digit f n * num n f + 1

/-- The product of the first `n` digits is positive. -/
theorem den_pos (n : ℕ) (f : ℕ → ℕ) : 0 < den n f :=
  Finset.prod_pos fun i _ ↦ by have := three_le_digit f i; omega

/-- `den n f * engel f = num n f + tail n f`: the `n`-th partial sum is `num n f / den n f`
and the rest is `tail n f / den n f`. -/
theorem den_mul_engel (n : ℕ) (f : ℕ → ℕ) :
    (den n f : ℝ) * engel f = num n f + tail n f := by
  induction n with
  | zero => simp [den, num, engel]
  | succ n ih =>
    have hd : (digit f n : ℝ) ≠ 0 := by have := three_le_digit f n; positivity
    rw [den, Finset.prod_range_succ, ← den, Nat.cast_mul, mul_right_comm, ih, num, tail_eq n f]
    push_cast
    field_simp
    ring

/-- The Engel series takes only irrational values. -/
theorem irrational_engel (f : ℕ → ℕ) : Irrational (engel f) := by
  rintro ⟨r, hr⟩
  set q := r.den with hq_def
  have hq : 0 < q := r.den_pos
  have hdvd : q ∣ den q f := by
    have : q ∣ digit f (q - 1) := by
      unfold digit; rw [Nat.sub_add_cancel hq]; exact dvd_mul_right _ _
    exact this.trans (Finset.dvd_prod_of_mem _ (Finset.mem_range.2 (Nat.sub_lt hq one_pos)))
  obtain ⟨c, hc⟩ := hdvd
  have key := den_mul_engel q f
  rw [hc, ← hr, Rat.cast_def] at key
  have hq' : (q : ℝ) ≠ 0 := by positivity
  have ht : tail q f = ((c * r.num - num q f : ℤ) : ℝ) := by
    rw [← hq_def] at key
    field_simp at key
    push_cast at key ⊢
    rw [mul_assoc] at key
    linarith [mul_left_cancel₀ hq' key]
  have h1 := tail_pos q f
  have h2 := tail_le q f
  rw [ht] at h1 h2
  have : (0 : ℤ) < c * r.num - num q f := by exact_mod_cast h1
  have : (1 : ℝ) ≤ ((c * r.num - num q f : ℤ) : ℝ) := by exact_mod_cast this
  linarith

/-- The Engel series is continuous. -/
@[fun_prop]
theorem continuous_engel : Continuous engel := by
  refine continuous_tsum (fun k ↦ ?_) summable_geometric_third fun k f ↦ ?_
  · refine continuous_finsetProd _ fun i _ ↦ ?_
    exact (continuous_of_discreteTopology
      (f := fun n : ℕ ↦ (((0 + i + 1) * (n + 3) : ℕ) : ℝ)⁻¹)).comp (continuous_apply (0 + i))
  · rw [Real.norm_of_nonneg (term_pos 0 f k).le]
    exact term_le 0 f k

/-- The product of the first `n` digits depends only on the first `n` terms. -/
theorem den_congr {n : ℕ} {f g : ℕ → ℕ} (h : g ∈ cylinder f n) : den n g = den n f :=
  Finset.prod_congr rfl fun i hi ↦ by rw [digit, digit, h i (Finset.mem_range.1 hi)]

/-- The numerator of the `n`-th partial sum depends only on the first `n` terms. -/
theorem num_congr {n : ℕ} {f g : ℕ → ℕ} (h : g ∈ cylinder f n) : num n g = num n f := by
  induction n with
  | zero => rfl
  | succ n ih =>
    rw [num, num, ih (cylinder_anti f n.le_succ h), digit, digit, h n n.lt_succ_self]

/-- On every cylinder the Engel series comes arbitrarily close to the rational number
`num n f / den n f`. -/
theorem exists_mem_cylinder_abs_sub_lt (f : ℕ → ℕ) (n : ℕ) {ε : ℝ} (hε : 0 < ε) :
    ∃ g ∈ cylinder f n, |engel g - num n f / den n f| < ε := by
  have hden : (0 : ℝ) < den n f := by exact_mod_cast den_pos n f
  -- the tail from the `n`-th digit is at most `(3 / 2) / (g n + 3)`
  obtain ⟨j, hj⟩ := exists_nat_gt (3 / (2 * ε * den n f))
  set g := Function.update f n j
  have hg : g ∈ cylinder f n := update_mem_cylinder f n j
  refine ⟨g, hg, ?_⟩
  have key := den_mul_engel n g
  rw [den_congr hg, num_congr hg] at key
  have hval : engel g - num n f / den n f = tail n g / den n f := by
    field_simp
    linarith
  rw [hval, abs_of_pos (div_pos (tail_pos n g) hden), div_lt_iff₀ hden]
  have hdig : (j + 3 : ℝ) ≤ digit g n := by
    unfold digit
    simp only [g, Function.update_self]
    push_cast
    nlinarith
  have htail : tail n g ≤ (3 / 2) / (j + 3) := by
    rw [tail_eq, inv_mul_eq_div]
    have := tail_le (n + 1) g
    have := tail_pos (n + 1) g
    calc (1 + tail (n + 1) g) / digit g n ≤ (3 / 2) / digit g n := by gcongr; linarith
      _ ≤ (3 / 2) / (j + 3) := by gcongr
  calc tail n g ≤ (3 / 2) / (j + 3) := htail
    _ < ε * den n f := by
      rw [div_lt_iff₀ (by positivity)]
      rw [div_lt_iff₀ (by positivity)] at hj
      nlinarith

/-- The Engel series is continuous, takes only irrational values, and the closure of its image
of every cylinder contains a rational number. -/
theorem engel_spec : Continuous engel ∧ (∀ f, Irrational (engel f)) ∧
    ∀ f n, ∃ q : ℚ, (q : ℝ) ∈ closure (engel '' cylinder f n) := by
  refine ⟨continuous_engel, irrational_engel, fun f n ↦ ⟨num n f / den n f, ?_⟩⟩
  refine Metric.mem_closure_iff.2 fun ε hε ↦ ?_
  obtain ⟨g, hg, hgq⟩ := exists_mem_cylinder_abs_sub_lt f n hε
  refine ⟨engel g, mem_image_of_mem _ hg, ?_⟩
  rw [Real.dist_eq, abs_sub_comm]
  push_cast
  exact hgq

/-! ### The key lemma -/

open MichaelLine (toReal)

/-- A neighbourhood of a point of the Baire space contains a cylinder around it. -/
theorem exists_cylinder_subset {t : Set (ℕ → ℕ)} {f : ℕ → ℕ} (ht : t ∈ 𝓝 f) :
    ∃ j, cylinder f j ⊆ t := by
  obtain ⟨s, ⟨x, n, rfl⟩, hfs, hst⟩ :=
    (isTopologicalBasis_cylinders (E := fun _ : ℕ ↦ ℕ)).mem_nhds_iff.1 ht
  exact ⟨n, by rw [mem_cylinder_iff_eq.1 hfs]; exact hst⟩

/-- The points `(q, f)` with `q` rational and `|q - engel f| ≤ 1 / (n + 1)`. -/
def nearGraph (n : ℕ) : Set (MichaelLine × (ℕ → ℕ)) :=
  {z | ¬Irrational (toReal z.1) ∧ |toReal z.1 - engel z.2| ≤ 1 / (n + 1)}

/-- The point `(engel f, f)` of the graph of the Engel series. -/
def graphPoint (f : ℕ → ℕ) : MichaelLine × (ℕ → ℕ) := (toReal.symm (engel f), f)

/-- **The key lemma.** If an open set `G` contains every point `(q, f)` with `q` rational and
`|q - engel f| ≤ 1 / (n + 1)`, then the set of `f` for which `(engel f, f)` is not in the closure
of `G` is meagre. This is Michael's Baire category argument. -/
theorem isMeagre_not_mem_closure {n : ℕ} {G : Set (MichaelLine × (ℕ → ℕ))} (hG : IsOpen G)
    (hFG : nearGraph n ⊆ G) : IsMeagre {f | graphPoint f ∉ closure G} := by
  set E : ℕ → Set (ℕ → ℕ) := fun j ↦ {f | ∀ g ∈ cylinder f j, (toReal.symm (engel f), g) ∉ G}
  have hsub : {f | graphPoint f ∉ closure G} ⊆ ⋃ j, E j := by
    intro f hf
    have : (closure G)ᶜ ∈ 𝓝 (graphPoint f) := isClosed_closure.isOpen_compl.mem_nhds hf
    have hirr : Irrational (toReal (toReal.symm (engel f))) := by simpa using irrational_engel f
    rw [show graphPoint f = (toReal.symm (engel f), f) from rfl, nhds_prod_eq,
      MichaelLine.nhds_of_irrational hirr] at this
    obtain ⟨t₁, ht₁, t₂, ht₂, hts⟩ := mem_prod_iff.1 this
    obtain ⟨j, hj⟩ := exists_cylinder_subset ht₂
    exact mem_iUnion.2 ⟨j, fun g hg hgG ↦ hts ⟨mem_pure.1 ht₁, hj hg⟩ (subset_closure hgG)⟩
  refine (isMeagre_iUnion fun j ↦ IsNowhereDense.isMeagre ?_).mono hsub
  rw [IsNowhereDense, ← not_nonempty_iff_eq_empty]
  rintro ⟨f₀, hf₀⟩
  obtain ⟨m, hm⟩ := exists_cylinder_subset (isOpen_interior.mem_nhds hf₀)
  set k := max m j
  have hcyl : cylinder f₀ k ⊆ closure (E j) :=
    (cylinder_anti f₀ (le_max_left m j)).trans (hm.trans interior_subset)
  set q : ℝ := num k f₀ / den k f₀
  have hq : ¬Irrational q := by
    have : q = ((num k f₀ / den k f₀ : ℚ) : ℝ) := by push_cast; rfl
    rw [this]
    exact Rat.not_irrational _
  -- a point `(q, g₁)` of `nearGraph n`, with `g₁` in the cylinder
  obtain ⟨g₁, hg₁, hg₁q⟩ := exists_mem_cylinder_abs_sub_lt f₀ k
    (ε := 1 / (n + 1)) (by positivity)
  have hmem : (toReal.symm q, g₁) ∈ G :=
    hFG ⟨by simpa using hq, by simpa [abs_sub_comm] using hg₁q.le⟩
  have hGn : G ∈ 𝓝 (toReal.symm q, g₁) := hG.mem_nhds hmem
  rw [nhds_prod_eq, MichaelLine.nhds_of_not_irrational (by simpa using hq)] at hGn
  obtain ⟨t₁, ht₁, t₂, ht₂, hts⟩ := mem_prod_iff.1 hGn
  obtain ⟨u, hu, hut⟩ := mem_comap.1 ht₁
  obtain ⟨r, hr, hru⟩ := Metric.mem_nhds_iff.1 (by simpa using hu : u ∈ 𝓝 q)
  -- a point `f` of `E j` in the cylinder, with `engel f` close to `q`
  obtain ⟨g₂, hg₂, hg₂q⟩ := exists_mem_cylinder_abs_sub_lt f₀ k hr
  have hopen : IsOpen (cylinder f₀ k ∩ engel ⁻¹' Metric.ball q r) :=
    (isOpen_cylinder (E := fun _ : ℕ ↦ ℕ) f₀ k).inter (Metric.isOpen_ball.preimage continuous_engel)
  obtain ⟨f, ⟨hfc, hfb⟩, hfE⟩ := mem_closure_iff.1 (hcyl hg₂) _ hopen
    ⟨hg₂, by simpa [Metric.mem_ball, Real.dist_eq] using hg₂q⟩
  have hg₁f : g₁ ∈ cylinder f j := fun i hi ↦ by
    rw [hg₁ i (hi.trans_le (le_max_right m j)), hfc i (hi.trans_le (le_max_right m j))]
  exact hfE g₁ hg₁f (hts ⟨hut (by simpa using hru hfb), mem_of_mem_nhds ht₂⟩)

/-- Some point of the graph of the Engel series lies in the closure of an open set containing
`nearGraph n`. -/
theorem exists_graphPoint_mem_closure {n : ℕ} {G : Set (MichaelLine × (ℕ → ℕ))} (hG : IsOpen G)
    (hFG : nearGraph n ⊆ G) : ∃ f, graphPoint f ∈ closure G := by
  by_contra! h
  exact not_isMeagre_of_isOpen isOpen_univ univ_nonempty
    ((isMeagre_not_mem_closure hG hFG).mono fun f _ ↦ h f)

/-! ### Normality and countable paracompactness -/

/-- The rational points `ℚ × ℕ^ℕ` form a closed set. -/
theorem isClosed_rationals :
    IsClosed {z : MichaelLine × (ℕ → ℕ) | ¬Irrational (toReal z.1)} :=
  MichaelLine.isClosed_rationals.preimage continuous_fst

/-- The graph of the Engel series is closed. -/
theorem isClosed_graph : IsClosed {z : MichaelLine × (ℕ → ℕ) | toReal z.1 = engel z.2} :=
  isClosed_eq (MichaelLine.continuous_toReal.comp continuous_fst)
    (continuous_engel.comp continuous_snd)

/-- The product of the Michael line and the Baire space is not normal: the closed sets
`ℚ × ℕ^ℕ` and the graph of the Engel series are disjoint and cannot be separated. -/
theorem not_normalSpace : ¬NormalSpace (MichaelLine × (ℕ → ℕ)) := fun _ ↦ by
  have hAB : Disjoint {z : MichaelLine × (ℕ → ℕ) | ¬Irrational (toReal z.1)}
      {z | toReal z.1 = engel z.2} :=
    Set.disjoint_left.2 fun z hzA hzB ↦ hzA (hzB ▸ irrational_engel z.2)
  obtain ⟨U, V, hU, hV, hAU, hBV, hUV⟩ := normal_separation isClosed_rationals isClosed_graph hAB
  obtain ⟨f, hf⟩ := exists_graphPoint_mem_closure (n := 0) hU fun z hz ↦ hAU hz.1
  exact Set.disjoint_left.1 (hUV.closure_left hV) hf (hBV (by simp [graphPoint]))

/-- Each set `nearGraph n` is closed. -/
theorem isClosed_nearGraph (n : ℕ) : IsClosed (nearGraph n) :=
  isClosed_rationals.inter (isClosed_le (continuous_abs.comp
    ((MichaelLine.continuous_toReal.comp continuous_fst).sub
      (continuous_engel.comp continuous_snd))) continuous_const)

/-- The sets `nearGraph n` decrease. -/
theorem antitone_nearGraph : Antitone nearGraph := fun m n hmn _ hz ↦
  ⟨hz.1, hz.2.trans (by gcongr)⟩

/-- The sets `nearGraph n` have empty intersection, since the Engel series takes irrational
values. -/
theorem iInter_nearGraph : ⋂ n, nearGraph n = ∅ := by
  refine eq_empty_of_forall_notMem fun z hz ↦ ?_
  have hz' := mem_iInter.1 hz
  have heq : toReal z.1 = engel z.2 := by
    by_contra hne
    obtain ⟨n, hn⟩ := exists_nat_one_div_lt (abs_sub_pos.2 hne)
    exact (hz' n).2.not_gt hn
  exact (hz' 0).1 (heq ▸ irrational_engel z.2)

/-- The product of the Michael line and the Baire space is not countably paracompact: the closed
sets `nearGraph n` decrease to the empty set, but the closures of any open sets containing them
have a common point on the graph of the Engel series. -/
theorem not_countablyParacompactSpace :
    ¬CountablyParacompactSpace (MichaelLine × (ℕ → ℕ)) := fun _ ↦ by
  obtain ⟨G, hGo, hFG, -, hGe⟩ := CountablyParacompactSpace.exists_open_iInter_closure_eq_empty
    isClosed_nearGraph antitone_nearGraph iInter_nearGraph
  have hm : IsMeagre (⋃ n, {f | graphPoint f ∉ closure (G n)}) :=
    isMeagre_iUnion fun n ↦ isMeagre_not_mem_closure (hGo n) (hFG n)
  obtain ⟨f, hf⟩ : ∃ f, f ∉ ⋃ n, {f | graphPoint f ∉ closure (G n)} := by
    by_contra! h
    exact not_isMeagre_of_isOpen isOpen_univ univ_nonempty (hm.mono fun f _ ↦ h f)
  have : graphPoint f ∈ ⋂ n, closure (G n) := by
    simpa using hf
  rw [hGe] at this
  exact this

/-! ### The Baire property -/

/-- The product of the Michael line and the Baire space is a Baire space: every nonempty open set
contains an open set `{x} × O` with `x` irrational, which is a copy of an open subset of the Baire
space. -/
instance baireSpace : BaireSpace (MichaelLine × (ℕ → ℕ)) := ⟨fun D hDo hDd ↦ by
  refine dense_iff_inter_open.2 fun W hW ⟨z, hz⟩ ↦ ?_
  obtain ⟨t₁, ht₁, t₂, ht₂, hts⟩ := mem_prod_iff.1 (nhds_prod_eq (x := z.1) (y := z.2) ▸
    hW.mem_nhds hz)
  obtain ⟨x, hx1, hx⟩ := MichaelLine.dense_irrationals.inter_open_nonempty (interior t₁)
    isOpen_interior ⟨z.1, mem_interior_iff_mem_nhds.2 ht₁⟩
  have hD' : ∀ n, Dense ((fun g : ℕ → ℕ ↦ (x, g)) ⁻¹' D n) := fun n ↦ by
    refine dense_iff_inter_open.2 fun O hO ⟨g, hg⟩ ↦ ?_
    obtain ⟨p, ⟨hpx, hpO⟩, hpD⟩ := (hDd n).inter_open_nonempty ({x} ×ˢ O)
      ((MichaelLine.isOpen_singleton hx).prod hO) ⟨(x, g), rfl, hg⟩
    refine ⟨p.2, hpO, ?_⟩
    rw [mem_preimage, show (x, p.2) = p from Prod.ext (mem_singleton_iff.1 hpx).symm rfl]
    exact hpD
  have hBaire := dense_iInter_of_isOpen_nat
    (fun n ↦ (hDo n).preimage (Continuous.prodMk_right x)) hD'
  obtain ⟨g, hg1, hg2⟩ := hBaire.inter_open_nonempty (interior t₂) isOpen_interior
    ⟨z.2, mem_interior_iff_mem_nhds.2 ht₂⟩
  exact ⟨(x, g), hts ⟨interior_subset hx1, interior_subset hg1⟩,
    mem_iInter.2 fun n ↦ mem_iInter.1 hg2 n⟩⟩

end MichaelLineTimesIrrationals

end TopologyByExample

end

end _Consolidated_006

-- Source: TopologyByExample.Spaces.NiemytzkiOver
section _Consolidated_007

/-!
# The Niemytzki plane over a set of reals

For `A ⊆ ℝ`, the subspace `NiemytzkiOver A` of the Niemytzki plane consists of the open upper
half-plane together with the points `(a, 0)`, `a ∈ A`. It is Hausdorff, completely regular,
first countable and separable, and the points of the `x`-axis form a closed discrete subset of
cardinality `#A`.

If `A` is a `Q`-set (every subset of `A` is an `F_σ` of `A` in the Euclidean topology), the space
is perfectly normal, hence normal and (by Dowker's theorem) countably paracompact. The proof
uses the countable-cover criterion `hasSeparatingCovers_iff_separatedNhds`: for a set `S` and a
closed set `K` disjoint from it, the points of `S` off the axis are covered by countably many
Euclidean balls whose closures miss `K`, and the points of `S` on the axis, a countable union of
relatively closed sets `F n ∩ A`, by the unions of the half-size tangent discs at the points of
each `F n ∩ A`. The closure of such a union adds only axis points over the Euclidean closure of
`F n ∩ A` and points inside the full-size discs (`closure_iUnion_insert_disc_subset`).

The arguments are standard; nothing here is claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology Function TopologicalSpace
open scoped Cardinal

namespace TopologyByExample

namespace Niemytzki

/-- A point of a half-size tangent disc near a point `z` of the open upper half-plane forces `z`
into the full-size disc: if `q ∈ planeDisc x ρ` and `q` is within `z.2 / 12` of `z` (in the sup
metric), then `z ∈ planeDisc x (2 ρ)`. -/
theorem mem_planeDisc_two_mul_of_dist_lt {x ρ : ℝ} {q z : ℝ × ℝ} (hρ : 0 < ρ)
    (hq : q ∈ planeDisc x ρ) (hz : 0 < z.2) (hd : dist q z < z.2 / 12) :
    z ∈ planeDisc x (2 * ρ) := by
  have hb := pos_of_mem_planeDisc hq hρ.le
  simp only [planeDisc, mem_ofPred_eq] at hq ⊢
  rw [Prod.dist_eq, max_lt_iff, Real.dist_eq, Real.dist_eq] at hd
  obtain ⟨hs, ht⟩ := hd
  set η := z.2 / 12 with hη
  set e := q.1 - x with he_def
  set s := z.1 - q.1 with hs_def
  set t := z.2 - q.2 with ht_def
  have hηpos : 0 < η := by positivity
  have hs' : |s| < η := by rw [hs_def, abs_sub_comm]; exact hs
  have ht' : |t| < η := by rw [ht_def, abs_sub_comm]; exact ht
  have hb2 : q.2 < 2 * ρ := by nlinarith [sq_nonneg e]
  have he : |e| < ρ := abs_lt_of_sq_lt_sq (by nlinarith [sq_nonneg (ρ - q.2)]) hρ.le
  have hb11 : 11 * η < q.2 := by
    have h12 : z.2 = 12 * η := by rw [hη]; ring
    have h := le_abs_self t
    rw [ht_def] at h
    linarith
  have hηρ : η < ρ := by linarith
  have h1 : e * s ≤ ρ * η := by
    calc e * s ≤ |e * s| := le_abs_self _
      _ = |e| * |s| := abs_mul e s
      _ ≤ ρ * η := mul_le_mul he.le hs'.le (abs_nonneg _) hρ.le
  have h2 : q.2 * t ≤ q.2 * η := mul_le_mul_of_nonneg_left ((le_abs_self t).trans ht'.le) hb.le
  have h2' : q.2 * η ≤ 2 * ρ * η := mul_le_mul_of_nonneg_right hb2.le hηpos.le
  have h3 : -(ρ * η) ≤ ρ * t := by
    have h := mul_le_mul_of_nonneg_left (show -η ≤ t by linarith [neg_abs_le t]) hρ.le
    linarith
  have h4 : s ^ 2 ≤ η ^ 2 := by
    rw [← sq_abs s]; exact pow_le_pow_left₀ (abs_nonneg _) hs'.le 2
  have h5 : t ^ 2 ≤ η ^ 2 := by
    rw [← sq_abs t]; exact pow_le_pow_left₀ (abs_nonneg _) ht'.le 2
  have h6 : 11 * (ρ * η) < ρ * q.2 := by nlinarith
  have h7 : η ^ 2 < ρ * η := by nlinarith
  have hz1 : z.1 - x = e + s := by rw [he_def, hs_def]; ring
  have hz2 : z.2 = q.2 + t := by rw [ht_def]; ring
  rw [hz1, hz2]
  nlinarith

/-- **Closures of unions of tangent discs.** Let `C ⊆ ℝ` and let `r` take values in `(0, 1]` on
`C`. The closure of the union of the discs of radius `r x / 2` tangent at the points `x ∈ C`,
with their points of tangency, is contained in the union of the axis points over the Euclidean
closure of `C` and the discs of radius `r x`. -/
theorem closure_iUnion_insert_disc_subset {C : Set ℝ} {r : ℝ → ℝ} (hr : ∀ x ∈ C, 0 < r x)
    (hr1 : ∀ x ∈ C, r x ≤ 1) :
    closure (⋃ x ∈ C, insert (axisPt x) (disc x (r x / 2))) ⊆
      axisPt '' closure C ∪ ⋃ x ∈ C, disc x (r x) := by
  intro z hz
  by_contra hzn
  simp only [mem_union, mem_image, mem_iUnion, not_or, not_exists, not_and] at hzn
  obtain ⟨hz1, hz2⟩ := hzn
  rcases z.snd_nonneg.lt_or_eq with hpos | hzero
  · -- `z` lies in the open upper half-plane: a small Euclidean ball around it meets no
    -- half-size disc.
    set V := Metric.ball z.toPlane (z.toPlane.2 / 12)
    have hVpos : ∀ q ∈ V, 0 < q.2 := fun q hq ↦ by
      have h1 := Metric.mem_ball.1 hq
      rw [Prod.dist_eq] at h1
      have h2 : dist q.2 z.toPlane.2 < z.toPlane.2 / 12 := lt_of_le_of_lt (le_max_right _ _) h1
      rw [Real.dist_eq] at h2
      linarith [neg_abs_le (q.2 - z.toPlane.2)]
    have hU := isOpen_preimage_toPlane Metric.isOpen_ball hVpos
    obtain ⟨w, hwU, hw⟩ := mem_closure_iff.1 hz _ hU
      (Metric.mem_ball_self (by positivity) : z.toPlane ∈ V)
    simp only [mem_iUnion] at hw
    obtain ⟨x, hxC, hw⟩ := hw
    rcases hw with rfl | hw
    · have := hVpos _ hwU
      simp at this
    · refine hz2 x hxC ?_
      have hρ : 0 < r x / 2 := half_pos (hr x hxC)
      have := mem_planeDisc_two_mul_of_dist_lt hρ (q := w.toPlane) hw hpos hwU
      rwa [mul_div_cancel₀ _ two_ne_zero] at this
  · -- `z = (a, 0)` with `a` outside the closure of `C`.
    have hza : z = axisPt z.toPlane.1 := eq_axisPt hzero.symm
    set a := z.toPlane.1
    have ha : a ∉ closure C := fun h ↦ hz1 a h hza.symm
    obtain ⟨δ, hδ, hδC⟩ : ∃ δ > 0, ∀ x ∈ C, δ ≤ dist a x := by
      by_contra! h
      exact ha (Metric.mem_closure_iff.2 h)
    set s := min (δ / 4) (δ ^ 2 / 8)
    have hs : 0 < s := lt_min (by positivity) (by positivity)
    have hN := isOpen_insert_disc a hs
    rw [← hza] at hN
    obtain ⟨w, hwN, hw⟩ := mem_closure_iff.1 hz _ hN (mem_insert _ _)
    simp only [mem_iUnion] at hw
    obtain ⟨x, hxC, hw⟩ := hw
    have hxa : x ≠ a := fun h ↦ ha (h ▸ subset_closure hxC)
    rcases hwN with rfl | hwN
    · rcases hw with h | h
      · exact hxa (by simpa [a] using (congrArg (fun p ↦ p.toPlane.1) h).symm)
      · exact notMem_disc_of_mem_axis (show w ∈ axis from hzero.symm) h
    · rcases hw with rfl | hw
      · exact notMem_disc_of_mem_axis (show axisPt x ∈ axis by simp [axis]) hwN
      · have hv := pos_of_mem_disc hwN
        simp only [disc, mem_ofPred_eq] at hwN hw
        set u := w.toPlane.1
        set v := w.toPlane.2
        have hrx := hr1 x hxC
        have hs1 : s ≤ δ / 4 := min_le_left _ _
        have hs2 : s ≤ δ ^ 2 / 8 := min_le_right _ _
        have hv2 : v < 2 * s := by nlinarith [sq_nonneg (u - a)]
        have hua : |u - a| < δ / 2 := by
          refine abs_lt_of_sq_lt_sq ?_ (by positivity)
          nlinarith [sq_nonneg v]
        have hux : |u - x| < δ / 2 := by
          refine abs_lt_of_sq_lt_sq ?_ (by positivity)
          have : r x / 2 * v ≤ v / 2 := by nlinarith
          nlinarith [sq_nonneg v]
        have := hδC x hxC
        rw [Real.dist_eq] at this
        have htri : |a - x| ≤ |u - a| + |u - x| := by
          calc |a - x| = |(u - x) - (u - a)| := by ring_nf
            _ ≤ |u - x| + |u - a| := abs_sub _ _
            _ = |u - a| + |u - x| := add_comm _ _
        linarith

/-- The points of the Niemytzki plane over `A`: the open upper half-plane and the points `(a, 0)`
with `a ∈ A`. -/
def overSet (A : Set ℝ) : Set Niemytzki := {p | p.toPlane.2 = 0 → p.toPlane.1 ∈ A}

/-- The point `(a, 0)` lies over `A` when `a ∈ A`. -/
theorem axisPt_mem_overSet {A : Set ℝ} {a : ℝ} (ha : a ∈ A) : axisPt a ∈ overSet A := by
  simp [overSet, ha]

/-- The open upper half-plane lies over every set. -/
theorem compl_axis_subset_overSet (A : Set ℝ) : axisᶜ ⊆ overSet A := fun _ hp h ↦ (hp h).elim

end Niemytzki

open Niemytzki

/-- **The Niemytzki plane over a set of reals** `A`: the subspace of the Niemytzki plane consisting
of the open upper half-plane and the points `(a, 0)`, `a ∈ A`. -/
abbrev NiemytzkiOver (A : Set ℝ) : Type := ↥(Niemytzki.overSet A)

/-- A set `A ⊆ ℝ` is a *`Q`-set* if every subset of `A` is an `F_σ` of `A`, in the Euclidean
topology: the trace on `A` of a countable union of closed sets of `ℝ`. -/
def IsRealQSet (A : Set ℝ) : Prop :=
  ∀ S ⊆ A, ∃ F : ℕ → Set ℝ, (∀ n, IsClosed (F n)) ∧ S = ⋃ n, F n ∩ A

/-- A set covered by a countable family of open sets whose closures miss `t` has a separating
cover. -/
theorem HasSeparatingCover.of_countable {X ι : Type*} [TopologicalSpace X] {s t : Set X}
    {T : Set ι} (hT : T.Countable) (u : ι → Set X) (hcov : s ⊆ ⋃ i ∈ T, u i)
    (ho : ∀ i ∈ T, IsOpen (u i)) (hd : ∀ i ∈ T, Disjoint (closure (u i)) t) :
    HasSeparatingCover s t := by
  rcases T.eq_empty_or_nonempty with rfl | hne
  · simp only [mem_empty_iff_false, iUnion_of_empty, iUnion_empty, subset_empty_iff] at hcov
    exact hcov ▸ Set.hasSeparatingCover_empty_left t
  · obtain ⟨f, rfl⟩ := hT.exists_eq_range hne
    refine ⟨fun n ↦ u (f n), fun y hy ↦ ?_, fun n ↦ ⟨ho _ ⟨n, rfl⟩, hd _ ⟨n, rfl⟩⟩⟩
    obtain ⟨i, ⟨n, rfl⟩, hi⟩ := mem_iUnion₂.1 (hcov hy)
    exact mem_iUnion.2 ⟨n, hi⟩

/-- Separating covers of two sets combine to one of their union. -/
theorem HasSeparatingCover.union {X : Type*} [TopologicalSpace X] {s₁ s₂ t : Set X}
    (h₁ : HasSeparatingCover s₁ t) (h₂ : HasSeparatingCover s₂ t) :
    HasSeparatingCover (s₁ ∪ s₂) t := by
  obtain ⟨u, hu, hu'⟩ := h₁
  obtain ⟨v, hv, hv'⟩ := h₂
  refine ⟨fun n ↦ u n ∪ v n, union_subset (hu.trans ?_) (hv.trans ?_), fun n ↦
    ⟨(hu' n).1.union (hv' n).1, by rw [closure_union]; exact (hu' n).2.union_left (hv' n).2⟩⟩
  · exact iUnion_mono fun n ↦ subset_union_left
  · exact iUnion_mono fun n ↦ subset_union_right

namespace NiemytzkiOver

variable {A : Set ℝ}

/-- The open upper half-plane, with its Euclidean topology, maps into the Niemytzki plane over
`A`. -/
def ofUpper (A : Set ℝ) (q : {q : ℝ × ℝ // 0 < q.2}) : NiemytzkiOver A :=
  ⟨Niemytzki.ofUpper q, compl_axis_subset_overSet A (range_ofUpper ▸ mem_range_self q)⟩

/-- The inclusion of the open upper half-plane is continuous. -/
theorem continuous_ofUpper : Continuous (ofUpper A) :=
  isOpenEmbedding_ofUpper.continuous.subtype_mk _

/-- The open upper half-plane is dense in the Niemytzki plane over `A`. -/
theorem denseRange_ofUpper : DenseRange (ofUpper A) := by
  refine dense_iff_inter_open.2 fun U hU ⟨y, hy⟩ ↦ ?_
  obtain ⟨V, hV, rfl⟩ := isOpen_induced_iff.1 hU
  obtain ⟨p, hpV, q, rfl⟩ := Niemytzki.denseRange_ofUpper.inter_open_nonempty V hV ⟨y, hy⟩
  exact ⟨ofUpper A q, hpV, q, rfl⟩

/-- **The Niemytzki plane over `A` is separable**: the open upper half-plane is dense. -/
instance separableSpace : SeparableSpace (NiemytzkiOver A) :=
  denseRange_ofUpper.separableSpace continuous_ofUpper

/-- The points of the `x`-axis of the Niemytzki plane over `A`. -/
def axisOver (A : Set ℝ) : Set (NiemytzkiOver A) := {y | y.val.toPlane.2 = 0}

/-- The axis is closed. -/
theorem isClosed_axisOver : IsClosed (axisOver A) :=
  isClosed_axis.preimage continuous_subtypeVal

/-- **The axis is discrete**: `{(a, 0)} ∪ disc a 1` meets it only in `(a, 0)`. -/
theorem isDiscrete_axisOver : IsDiscrete (axisOver A) := by
  refine isDiscrete_iff_forall_mem_exists_isOpen.2 fun y hy ↦ ?_
  have hya : y.val = axisPt y.val.toPlane.1 := eq_axisPt hy
  refine ⟨Subtype.val ⁻¹' insert (axisPt y.val.toPlane.1) (disc y.val.toPlane.1 1),
    (isOpen_insert_disc _ one_pos).preimage continuous_subtypeVal, ?_⟩
  ext z
  simp only [mem_inter_iff, mem_preimage, mem_insert_iff, mem_singleton_iff, axisOver,
    mem_ofPred_eq]
  constructor
  · rintro ⟨h | h, hz⟩
    · exact Subtype.ext (h.trans hya.symm)
    · exact (notMem_disc_of_mem_axis (show z.val ∈ axis from hz) h).elim
  · rintro rfl
    exact ⟨Or.inl hya, hy⟩

/-- **The axis has cardinality `#A`.** -/
theorem mk_axisOver : #(axisOver A) = #A := by
  refine Equiv.cardinal_eq ⟨fun y ↦ ⟨y.val.val.toPlane.1, y.val.property y.property⟩,
    fun a ↦ ⟨⟨axisPt a, axisPt_mem_overSet a.property⟩, by simp [axisOver]⟩, ?_, ?_⟩
  · rintro ⟨y, hy⟩
    exact Subtype.ext (Subtype.ext (eq_axisPt hy).symm)
  · intro a
    simp

/-- The points of `S` off the axis are covered by countably many open sets whose closures miss
a closed set `K` disjoint from `S`. -/
theorem hasSeparatingCover_upper {S K : Set (NiemytzkiOver A)} (hK : IsClosed K)
    (hSK : Disjoint S K) : HasSeparatingCover (S ∩ (axisOver A)ᶜ) K := by
  have hpick : ∀ y ∈ S ∩ (axisOver A)ᶜ, ∃ ε > 0, ε < y.val.toPlane.2 ∧
      Disjoint (Subtype.val ⁻¹' (toPlane ⁻¹' Metric.closedBall y.val.toPlane ε)) K := by
    rintro y ⟨hyS, hy⟩
    have hpos : 0 < y.val.toPlane.2 := lt_of_le_of_ne y.val.snd_nonneg (Ne.symm hy)
    have hmem : Kᶜ ∈ 𝓝 y := hK.isOpen_compl.mem_nhds (disjoint_left.1 hSK hyS)
    rw [nhds_subtype, nhds_of_pos hpos, comap_comap,
      ((Metric.nhds_basis_ball).comap _).mem_iff] at hmem
    obtain ⟨ε, hε, hεK⟩ := hmem
    refine ⟨min (ε / 2) (y.val.toPlane.2 / 2), lt_min (half_pos hε) (half_pos hpos),
      (min_le_right _ _).trans_lt (half_lt_self hpos), disjoint_left.2 fun z hz hzK ↦ ?_⟩
    refine hεK ?_ hzK
    simp only [mem_preimage, comp_apply, Metric.mem_closedBall] at hz ⊢
    exact Metric.mem_ball.2 (hz.trans_lt ((min_le_left _ _).trans_lt (half_lt_self hε)))
  choose! ε hε hεy hεK using hpick
  set B : NiemytzkiOver A → Set (ℝ × ℝ) := fun y ↦ Metric.ball y.val.toPlane (ε y)
  obtain ⟨T, hTc, hT⟩ := isOpen_iUnion_countable (fun y : ↥(S ∩ (axisOver A)ᶜ) ↦ B y)
    fun _ ↦ Metric.isOpen_ball
  have hBpos : ∀ y ∈ S ∩ (axisOver A)ᶜ, ∀ q ∈ B y, 0 < q.2 := fun y hy q hq ↦ by
    have h2 := Metric.mem_ball.1 hq
    rw [Prod.dist_eq] at h2
    have h3 : dist q.2 y.val.toPlane.2 < ε y := lt_of_le_of_lt (le_max_right _ _) h2
    rw [Real.dist_eq] at h3
    linarith [neg_abs_le (q.2 - y.val.toPlane.2), hεy y hy]
  refine HasSeparatingCover.of_countable hTc
    (fun y : ↥(S ∩ (axisOver A)ᶜ) ↦ Subtype.val ⁻¹' (toPlane ⁻¹' B y)) ?_ ?_ ?_
  · intro z hz
    have hzB : z.val.toPlane ∈ ⋃ y : ↥(S ∩ (axisOver A)ᶜ), B y :=
      mem_iUnion.2 ⟨⟨z, hz⟩, Metric.mem_ball_self (hε z hz)⟩
    rw [← hT] at hzB
    obtain ⟨y, hyT, hy⟩ := mem_iUnion₂.1 hzB
    exact mem_iUnion₂.2 ⟨y, hyT, hy⟩
  · exact fun y _ ↦ (isOpen_preimage_toPlane Metric.isOpen_ball (hBpos y y.property)).preimage
      continuous_subtypeVal
  · intro y _
    refine (hεK y y.property).mono_left ?_
    refine closure_minimal (preimage_mono (preimage_mono Metric.ball_subset_closedBall)) ?_
    exact (Metric.isClosed_closedBall.preimage continuous_toPlane).preimage continuous_subtypeVal

/-- The points of `S` on the axis are covered by countably many open sets whose closures miss a
closed set `K` disjoint from `S`, if `A` is a `Q`-set. -/
theorem hasSeparatingCover_axis (hA : IsRealQSet A) {S K : Set (NiemytzkiOver A)} (hK : IsClosed K)
    (hSK : Disjoint S K) : HasSeparatingCover (S ∩ axisOver A) K := by
  set S₀ : Set ℝ := {x | ∃ h : axisPt x ∈ overSet A, (⟨axisPt x, h⟩ : NiemytzkiOver A) ∈ S}
  have hS₀A : S₀ ⊆ A := fun x ⟨h, _⟩ ↦ by simpa using h (by simp)
  obtain ⟨F, hFc, hFeq⟩ := hA S₀ hS₀A
  have hpick : ∀ x ∈ S₀, ∃ r > 0, r ≤ 1 ∧ Disjoint
      (Subtype.val ⁻¹' insert (axisPt x) (disc x r) : Set (NiemytzkiOver A)) K := by
    rintro x ⟨h, hxS⟩
    have hmem : Kᶜ ∈ 𝓝 (⟨axisPt x, h⟩ : NiemytzkiOver A) :=
      hK.isOpen_compl.mem_nhds (disjoint_left.1 hSK hxS)
    rw [nhds_subtype, ((hasBasis_nhds_axisPt x).comap _).mem_iff] at hmem
    obtain ⟨r, hr, hrK⟩ := hmem
    refine ⟨min r 1, lt_min hr one_pos, min_le_right _ _, disjoint_left.2 fun z hz hzK ↦ ?_⟩
    refine hrK ?_ hzK
    rcases hz with hz | hz
    · exact Or.inl hz
    · exact Or.inr (disc_mono (min_le_left _ _) hz)
  choose! r hr hr1 hrK using hpick
  have hCS : ∀ n, F n ∩ A ⊆ S₀ := fun n ↦ hFeq ▸ subset_iUnion (fun n ↦ F n ∩ A) n
  refine ⟨fun n ↦ Subtype.val ⁻¹' ⋃ x ∈ F n ∩ A, insert (axisPt x) (disc x (r x / 2)), ?_,
    fun n ↦ ⟨?_, ?_⟩⟩
  · rintro y ⟨hyS, hy⟩
    have hya : y.val = axisPt y.val.toPlane.1 := eq_axisPt hy
    have hyS₀ : y.val.toPlane.1 ∈ S₀ := ⟨hya ▸ y.property, by convert hyS; exact hya.symm⟩
    rw [hFeq] at hyS₀
    obtain ⟨n, hn⟩ := mem_iUnion.1 hyS₀
    exact mem_iUnion.2 ⟨n, mem_iUnion₂.2 ⟨_, hn, Or.inl hya⟩⟩
  · refine IsOpen.preimage continuous_subtypeVal (isOpen_biUnion fun x hx ↦ ?_)
    exact isOpen_insert_disc x (half_pos (hr x (hCS n hx)))
  · refine disjoint_left.2 fun y hy hyK ↦ ?_
    have hy' := continuous_subtypeVal.closure_preimage_subset _ hy
    have hsub := closure_iUnion_insert_disc_subset (C := F n ∩ A) (r := r)
      (fun x hx ↦ hr x (hCS n hx)) (fun x hx ↦ hr1 x (hCS n hx)) hy'
    rcases hsub with ⟨a, ha, hya⟩ | hy''
    · have haF : a ∈ F n := closure_minimal inter_subset_left (hFc n) ha
      have haA : a ∈ A := by
        have := y.property
        simp only [overSet, mem_ofPred_eq, ← hya, toPlane_axisPt] at this
        exact this trivial
      obtain ⟨h, haS⟩ := hCS n ⟨haF, haA⟩
      have : y = ⟨axisPt a, h⟩ := Subtype.ext hya.symm
      exact disjoint_left.1 hSK (this ▸ haS) hyK
    · obtain ⟨x, hx, hyx⟩ := mem_iUnion₂.1 hy''
      exact disjoint_left.1 (hrK x (hCS n hx)) (Or.inr hyx) hyK

/-- **Separating covers in the Niemytzki plane over a `Q`-set.** If `K` is closed and disjoint
from `S`, then `S` is covered by countably many open sets whose closures miss `K`. -/
theorem hasSeparatingCover (hA : IsRealQSet A) {S K : Set (NiemytzkiOver A)} (hK : IsClosed K)
    (hSK : Disjoint S K) : HasSeparatingCover S K := by
  have h := HasSeparatingCover.union (hasSeparatingCover_upper hK hSK)
    (hasSeparatingCover_axis hA hK hSK)
  refine h.mono (fun y hy ↦ ?_) subset_rfl
  by_cases hya : y ∈ axisOver A
  · exact Or.inr ⟨hy, hya⟩
  · exact Or.inl ⟨hy, hya⟩

/-- **The Niemytzki plane over a `Q`-set is normal.** -/
theorem normalSpace (hA : IsRealQSet A) : NormalSpace (NiemytzkiOver A) :=
  ⟨fun _ _ hs ht hst ↦ hasSeparatingCovers_iff_separatedNhds.1
    ⟨hasSeparatingCover hA ht hst, hasSeparatingCover hA hs hst.symm⟩⟩

/-- **The Niemytzki plane over a `Q`-set is perfectly normal**: the complement of a closed set
`h` is covered by countably many open sets whose closures miss `h`, so `h` is the intersection
of the complements of those closures. -/
theorem perfectlyNormalSpace (hA : IsRealQSet A) : PerfectlyNormalSpace (NiemytzkiOver A) := by
  have := normalSpace hA
  refine ⟨fun h hh ↦ ?_⟩
  obtain ⟨u, hu, hu'⟩ := hasSeparatingCover hA hh (disjoint_compl_left (a := h))
  convert IsGδ.iInter_of_isOpen fun n ↦ (isClosed_closure (s := u n)).isOpen_compl
  ext y
  simp only [mem_iInter, mem_compl_iff]
  constructor
  · exact fun hy n hyu ↦ disjoint_left.1 (hu' n).2 hyu hy
  · intro hy
    by_contra hyh
    obtain ⟨n, hn⟩ := mem_iUnion.1 (hu hyh)
    exact hy n (subset_closure hn)

/-- **The Niemytzki plane over a `Q`-set is countably paracompact** (Dowker's theorem, from
perfect normality). -/
theorem countablyParacompactSpace (hA : IsRealQSet A) :
    CountablyParacompactSpace (NiemytzkiOver A) :=
  have := perfectlyNormalSpace hA
  inferInstance

end NiemytzkiOver

end TopologyByExample

end

end _Consolidated_007

-- Source: TopologyByExample.Spaces.OverlappingInterval
section _Consolidated_008

/-!
# The overlapping interval topology

The *overlapping interval topology* on `[-1, 1]` is generated by the intervals `[-1, b)` with
`b > 0` and `(a, 1]` with `a < 0`. Every subbasic set contains `0`, so every nonempty open set
contains `0`; more precisely every open set is *star-shaped about `0`*: with a point `x` it
contains every `t * x`, `0 ≤ t ≤ 1`.

Consequences: any two nonempty open sets meet (the space is hyperconnected), a set containing
`0` is dense (the space is Baire), every open set is path connected along straight segments
(the space is locally path connected), and `0` lies in the closure of every point, which gives
a T₀ space that is not R₀. The topology is coarser than the Euclidean topology of `[-1, 1]`,
so the space is compact. The points `-1` and `1` have disjoint closures (the space is not
ultraconnected), and the rational subbasic sets generate the same topology (the space is second
countable). The underlying set is uncountable.

## Main definitions

* `TopologyByExample.OverlappingInterval`: a type synonym for `Set.Icc (-1 : ℝ) 1`, carrying the
  overlapping interval topology.
* `TopologyByExample.OverlappingInterval.toIcc`: the identity equivalence with `Set.Icc (-1) 1`.
* `TopologyByExample.OverlappingInterval.scale`: the point `t * x`.

## Main statements

* `TopologyByExample.OverlappingInterval.scale_mem`: open sets are star-shaped about `0`.
* `TopologyByExample.OverlappingInterval.zero_mem_of_isOpen`: every nonempty open set
  contains `0`.
* `TopologyByExample.OverlappingInterval.continuous_ofIcc`: the topology is coarser than the
  Euclidean one.
* `TopologyByExample.OverlappingInterval.instT0Space`, `.not_r0Space`, `.instCompactSpace`,
  `.instPreirreducibleSpace`, `.instSecondCountableTopology`, `.instLocallyPathConnectedSpace`,
  `.not_ultraconnectedSpace`, `.not_countable`, `.instBaireSpace`.

## Tags

overlapping interval topology, hyperconnected, T₀, not R₀, counterexample

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter TopologicalSpace
open scoped Topology unitInterval

namespace TopologyByExample

/-- The interval `[-1, 1]` with the *overlapping interval topology*, generated by the intervals
`[-1, b)` with `b > 0` and `(a, 1]` with `a < 0`. -/
def OverlappingInterval : Type := Icc (-1 : ℝ) 1

namespace OverlappingInterval

/-- The identity equivalence between the overlapping interval and `Set.Icc (-1 : ℝ) 1`. -/
def toIcc : OverlappingInterval ≃ Icc (-1 : ℝ) 1 := Equiv.refl _

/-- The real number underlying a point of the overlapping interval. -/
def toReal (x : OverlappingInterval) : ℝ := (toIcc x : ℝ)

/-- The real coordinate of a point lies in `[-1, 1]`. -/
theorem toReal_mem (x : OverlappingInterval) : toReal x ∈ Icc (-1 : ℝ) 1 := (toIcc x).property

/-- A point is determined by its real coordinate. -/
theorem toReal_injective : Function.Injective toReal :=
  Subtype.val_injective.comp toIcc.injective

/-- The subbasis of the overlapping interval topology: the sets `[-1, b)` with `b > 0` and
`(a, 1]` with `a < 0`. -/
def subbasis : Set (Set OverlappingInterval) :=
  {s | ∃ b : ℝ, 0 < b ∧ s = {x | toReal x < b}} ∪ {s | ∃ a : ℝ, a < 0 ∧ s = {x | a < toReal x}}

/-- The overlapping interval topology. -/
instance : TopologicalSpace OverlappingInterval := generateFrom subbasis

/-- The subbasic sets `[-1, b)`, `b > 0`, are open. -/
theorem isOpen_lt {b : ℝ} (hb : 0 < b) : IsOpen {x : OverlappingInterval | toReal x < b} :=
  isOpen_generateFrom_of_mem (.inl ⟨b, hb, rfl⟩)

/-- The subbasic sets `(a, 1]`, `a < 0`, are open. -/
theorem isOpen_gt {a : ℝ} (ha : a < 0) : IsOpen {x : OverlappingInterval | a < toReal x} :=
  isOpen_generateFrom_of_mem (.inr ⟨a, ha, rfl⟩)

/-- The point with real coordinate `r ∈ [-1, 1]`. -/
def mk (r : ℝ) (h : r ∈ Icc (-1 : ℝ) 1) : OverlappingInterval := toIcc.symm ⟨r, h⟩

/-- The real coordinate of `mk r h` is `r`. -/
@[simp] theorem toReal_mk (r : ℝ) (h : r ∈ Icc (-1 : ℝ) 1) : toReal (mk r h) = r := rfl

/-- The point `0`. -/
def zero : OverlappingInterval := mk 0 ⟨by norm_num, by norm_num⟩

/-- The overlapping interval is nonempty. -/
instance : Nonempty OverlappingInterval := ⟨zero⟩

/-- The point `t * x`, for `t ∈ [0, 1]`. -/
def scale (t : I) (x : OverlappingInterval) : OverlappingInterval :=
  mk (t * toReal x) <| by
    obtain ⟨h₁, h₂⟩ := toReal_mem x
    obtain ⟨ht₀, ht₁⟩ := t.property
    constructor <;> nlinarith

/-- The real coordinate of `t * x`. -/
@[simp] theorem toReal_scale (t : I) (x : OverlappingInterval) :
    toReal (scale t x) = t * toReal x := rfl

/-- Scaling by `0` gives the point `0`. -/
theorem scale_zero (x : OverlappingInterval) : scale 0 x = zero :=
  toReal_injective (by simp [zero])

/-- Scaling by `1` is the identity. -/
theorem scale_one (x : OverlappingInterval) : scale 1 x = x :=
  toReal_injective (by simp)

/-- Every open set of the overlapping interval topology is star-shaped about `0`: with a point
`x` it contains `t * x` for every `t ∈ [0, 1]`. -/
theorem scale_mem {U : Set OverlappingInterval} (hU : IsOpen U) {x : OverlappingInterval}
    (hx : x ∈ U) (t : I) : scale t x ∈ U := by
  have hU' : GenerateOpen subbasis U := hU
  clear hU
  induction hU' generalizing x with
  | basic s hs =>
    obtain ⟨ht₀, ht₁⟩ := t.property
    rcases hs with ⟨b, hb, rfl⟩ | ⟨a, ha, rfl⟩
    · change toReal x < b at hx
      change (t : ℝ) * toReal x < b
      rcases le_or_gt 0 (toReal x) with h | h <;> nlinarith
    · change a < toReal x at hx
      change a < (t : ℝ) * toReal x
      rcases le_or_gt 0 (toReal x) with h | h <;> nlinarith
  | univ => trivial
  | inter s u _ _ ihs ihu => exact ⟨ihs hx.1, ihu hx.2⟩
  | sUnion S _ ih =>
    obtain ⟨s, hs, hxs⟩ := hx
    exact ⟨s, hs, ih s hs hxs⟩

/-- Every nonempty open set of the overlapping interval topology contains `0`. -/
theorem zero_mem_of_isOpen {U : Set OverlappingInterval} (hU : IsOpen U) (hne : U.Nonempty) :
    zero ∈ U := by
  obtain ⟨x, hx⟩ := hne
  simpa [scale_zero] using scale_mem hU hx 0

/-- The overlapping interval topology is coarser than the Euclidean topology on `[-1, 1]`: the
identity from the Euclidean interval is continuous. -/
theorem continuous_ofIcc : Continuous (toIcc.symm : Icc (-1 : ℝ) 1 → OverlappingInterval) := by
  refine continuous_generateFrom_iff.2 ?_
  rintro s (⟨b, -, rfl⟩ | ⟨a, -, rfl⟩)
  · exact _root_.isOpen_lt continuous_subtypeVal continuous_const
  · exact _root_.isOpen_lt continuous_const continuous_subtypeVal

/-- The overlapping interval topology is T₀: of two distinct points, one lies in a subbasic set
that misses the other. -/
instance instT0Space : T0Space OverlappingInterval := by
  refine (t0Space_iff_inseparable _).2 fun x y h ↦ toReal_injective ?_
  have key (s : Set OverlappingInterval) (hs : IsOpen s) : x ∈ s ↔ y ∈ s :=
    inseparable_iff_forall_isOpen.1 h s hs
  by_contra hne
  rcases lt_or_gt_of_ne hne with hlt | hlt
  · by_cases hx : toReal x < 0
    · exact lt_irrefl (toReal x) ((key _ (isOpen_gt hx)).2 hlt)
    · exact lt_irrefl (toReal y) ((key _ (isOpen_lt (b := toReal y) (by linarith))).1 hlt)
  · by_cases hy : toReal y < 0
    · exact lt_irrefl (toReal y) ((key _ (isOpen_gt hy)).1 hlt)
    · exact lt_irrefl (toReal x) ((key _ (isOpen_lt (b := toReal x) (by linarith))).2 hlt)

/-- The point `1`. -/
def one : OverlappingInterval := mk 1 ⟨by norm_num, by norm_num⟩

/-- The point `-1`. -/
def negOne : OverlappingInterval := mk (-1) ⟨by norm_num, by norm_num⟩

/-- The overlapping interval topology is not R₀: `1` lies in the closure of `{0}` (every open set
containing `1` contains `0`), but `0` does not lie in the closure of `{1}`. -/
theorem not_r0Space : ¬R0Space OverlappingInterval := by
  intro h
  have h₁ : zero ⤳ one :=
    specializes_iff_forall_open.2 fun s hs hone ↦ zero_mem_of_isOpen hs ⟨one, hone⟩
  have h₂ : one ⤳ zero := h₁.symm
  have := specializes_iff_forall_open.1 h₂ _ (isOpen_lt (b := 1 / 2) (by norm_num))
    (by simp [zero])
  simp [one] at this
  norm_num at this

/-- The overlapping interval is compact, being a continuous image of the Euclidean `[-1, 1]`. -/
instance instCompactSpace : CompactSpace OverlappingInterval :=
  have : CompactSpace (Icc (-1 : ℝ) 1) := isCompact_iff_compactSpace.1 isCompact_Icc
  Function.Surjective.compactSpace continuous_ofIcc toIcc.symm.surjective

/-- The overlapping interval topology is hyperconnected: any two nonempty open sets contain `0`. -/
instance instPreirreducibleSpace : PreirreducibleSpace OverlappingInterval :=
  ⟨fun _ _ hU hV ⟨x, _, hxU⟩ ⟨y, _, hyV⟩ ↦
    ⟨zero, trivial, zero_mem_of_isOpen hU ⟨x, hxU⟩, zero_mem_of_isOpen hV ⟨y, hyV⟩⟩⟩

/-- The subbasic sets with rational endpoints. -/
def ratSubbasis : Set (Set OverlappingInterval) :=
  {s | ∃ q : ℚ, 0 < q ∧ s = {x | toReal x < q}} ∪ {s | ∃ q : ℚ, q < 0 ∧ s = {x | q < toReal x}}

/-- There are countably many rational subbasic sets. -/
theorem countable_ratSubbasis : ratSubbasis.Countable := by
  refine ((countable_range fun q : ℚ ↦ {x : OverlappingInterval | toReal x < q}).union
    (countable_range fun q : ℚ ↦ {x : OverlappingInterval | q < toReal x})).mono ?_
  rintro s (⟨q, -, rfl⟩ | ⟨q, -, rfl⟩)
  · exact Or.inl ⟨q, rfl⟩
  · exact Or.inr ⟨q, rfl⟩

/-- The rational subbasic sets generate the overlapping interval topology. -/
theorem generateFrom_ratSubbasis :
    generateFrom ratSubbasis = (inferInstance : TopologicalSpace OverlappingInterval) := by
  refine le_antisymm ?_ ?_
  · refine le_generateFrom_iff_subset_isOpen.2 ?_
    rintro s (⟨b, hb, rfl⟩ | ⟨a, ha, rfl⟩)
    · have : {x : OverlappingInterval | toReal x < b} =
          ⋃ q ∈ {q : ℚ | 0 < q ∧ (q : ℝ) < b}, {x | toReal x < q} := by
        ext x
        simp only [mem_ofPred_eq, mem_iUnion, exists_prop]
        refine ⟨fun hx ↦ ?_, fun ⟨q, ⟨_, hqb⟩, hxq⟩ ↦ hxq.trans hqb⟩
        obtain ⟨q, hq₁, hq₂⟩ := exists_rat_btwn (max_lt hx hb)
        exact ⟨q, ⟨by exact_mod_cast (le_max_right _ _).trans_lt hq₁, hq₂⟩,
          (le_max_left _ _).trans_lt hq₁⟩
      rw [this]
      let : TopologicalSpace OverlappingInterval := generateFrom ratSubbasis
      exact isOpen_biUnion fun q hq ↦ isOpen_generateFrom_of_mem (Or.inl ⟨q, hq.1, rfl⟩)
    · have : {x : OverlappingInterval | a < toReal x} =
          ⋃ q ∈ {q : ℚ | q < 0 ∧ a < (q : ℝ)}, {x | (q : ℝ) < toReal x} := by
        ext x
        simp only [mem_ofPred_eq, mem_iUnion, exists_prop]
        refine ⟨fun hx ↦ ?_, fun ⟨q, ⟨_, haq⟩, hqx⟩ ↦ haq.trans hqx⟩
        obtain ⟨q, hq₁, hq₂⟩ := exists_rat_btwn (lt_min hx ha)
        exact ⟨q, ⟨by exact_mod_cast hq₂.trans_le (min_le_right _ _), hq₁⟩,
          hq₂.trans_le (min_le_left _ _)⟩
      rw [this]
      let : TopologicalSpace OverlappingInterval := generateFrom ratSubbasis
      exact isOpen_biUnion fun q hq ↦ isOpen_generateFrom_of_mem (Or.inr ⟨q, hq.1, rfl⟩)
  · refine le_generateFrom_iff_subset_isOpen.2 ?_
    rintro s (⟨q, hq, rfl⟩ | ⟨q, hq, rfl⟩)
    · exact isOpen_lt (by exact_mod_cast hq)
    · exact isOpen_gt (by exact_mod_cast hq)

/-- The overlapping interval is second countable: the subbasic sets with rational endpoints
generate its topology. -/
instance instSecondCountableTopology : SecondCountableTopology OverlappingInterval :=
  ⟨⟨ratSubbasis, countable_ratSubbasis, generateFrom_ratSubbasis.symm⟩⟩

/-- In the overlapping interval topology every nonempty open set is path connected: the straight
segment from `0` to a point of the set stays in it. -/
theorem isPathConnected_of_isOpen {U : Set OverlappingInterval} (hU : IsOpen U)
    (hne : U.Nonempty) : IsPathConnected U := by
  refine ⟨zero, zero_mem_of_isOpen hU hne, fun {y} hy ↦ ?_⟩
  have hc : Continuous fun t : I ↦ scale t y := by
    refine continuous_ofIcc.comp ?_
    exact (continuous_subtypeVal.mul continuous_const).subtype_mk _
  exact ⟨⟨⟨fun t ↦ scale t y, hc⟩, scale_zero y, scale_one y⟩, fun t ↦ scale_mem hU hy t⟩

/-- The overlapping interval is locally path connected: its open sets are path connected. -/
instance instLocallyPathConnectedSpace : LocallyPathConnectedSpace OverlappingInterval :=
  .of_bases (fun x ↦ nhds_basis_opens x) fun _ _ h ↦ isPathConnected_of_isOpen h.2 ⟨_, h.1⟩

/-- The overlapping interval topology is not ultraconnected: the closures of `{-1}` and `{1}` lie
in the disjoint closed sets `[-1, -1/2]` and `[1/2, 1]`. -/
theorem not_ultraconnectedSpace : ¬UltraconnectedSpace OverlappingInterval := by
  intro h
  obtain ⟨z, hz₁, hz₂⟩ := h.closure_inter_closure_nonempty negOne one
  have h₁ : closure {negOne} ⊆ {x | -1 / 2 < toReal x}ᶜ := by
    refine closure_minimal ?_ (isOpen_gt (a := -1 / 2) (by norm_num)).isClosed_compl
    simp only [singleton_subset_iff, mem_compl_iff, mem_ofPred_eq, negOne, toReal_mk]
    norm_num
  have h₂ : closure {one} ⊆ {x | toReal x < 1 / 2}ᶜ := by
    refine closure_minimal ?_ (isOpen_lt (b := 1 / 2) (by norm_num)).isClosed_compl
    simp only [singleton_subset_iff, mem_compl_iff, mem_ofPred_eq, one, toReal_mk]
    norm_num
  have h₃ := h₁ hz₁
  have h₄ := h₂ hz₂
  simp only [mem_compl_iff, mem_ofPred_eq, not_lt] at h₃ h₄
  linarith

/-- The overlapping interval is uncountable. -/
theorem not_countable : ¬Countable OverlappingInterval := by
  intro h
  have : Countable (Icc (-1 : ℝ) 1) := h
  have h₁ := Cardinal.mk_le_aleph0 (α := Icc (-1 : ℝ) 1)
  rw [Cardinal.mk_Icc_real (by norm_num)] at h₁
  exact Cardinal.aleph0_lt_continuum.not_ge h₁

/-- In the overlapping interval, a set containing `0` is dense. -/
theorem dense_of_zero_mem {s : Set OverlappingInterval} (hs : zero ∈ s) : Dense s :=
  dense_iff_inter_open.2 fun _ hU hne ↦ ⟨zero, zero_mem_of_isOpen hU hne, hs⟩

/-- The overlapping interval is a Baire space: dense open sets contain `0`, so their intersection
contains `0` and is dense. -/
instance instBaireSpace : BaireSpace OverlappingInterval where
  baire_property _ hf hd := dense_of_zero_mem <| mem_iInter.2 fun n ↦
    zero_mem_of_isOpen (hf n) (hd n).nonempty

end OverlappingInterval

end TopologyByExample

end

end _Consolidated_008

-- Source: TopologyByExample.Spaces.PlaneApex
section _Consolidated_009

/-!
# A sequentially discrete space with the fixed-point property and no countable dispersion set

The space `TopologyByExample.PlaneApex`.

Refine the euclidean topology of the plane `ℂ` by allowing countable deletions from open sets, and
adjoin an apex whose neighbourhoods have countable complement. Countable sets are closed, so the
space is sequentially discrete. Nonempty open sets of the refined plane are uncountable, so every
neighbourhood of the apex meets every nonempty open set; hence the space is connected. If a
continuous self-map sends the apex to a plane point `x`, then (separating two plane points by
disjoint euclidean discs) no point can map to a plane point other than `x`, so the fibre of `x` is
clopen and the map is constant with value `x`, which is then fixed. Finally, removing any countable
set leaves the plane minus a countable set, which is euclidean connected; two refined open sets
splitting it would yield two euclidean open sets splitting it, so it stays connected.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample

/-- The plane with countable deletions, together with an apex. -/
def PlaneApex : Type := Option ℂ

namespace PlaneApex

/-- The plane points. -/
def e : ℂ → PlaneApex := Option.some

/-- The apex. -/
def p : PlaneApex := Option.none

theorem e_injective : Function.Injective e := Option.some_injective ℂ

theorem e_ne_p (z : ℂ) : e z ≠ p := Option.some_ne_none z

theorem eq_p_or_exists (w : PlaneApex) : w = p ∨ ∃ z, w = e z := by
  cases w with
  | none => exact .inl rfl
  | some z => exact .inr ⟨z, rfl⟩

/-- Plane points have euclidean neighbourhoods with countable deletions; neighbourhoods of the
apex have countable complement in the plane. -/
instance : TopologicalSpace PlaneApex where
  IsOpen O := (p ∈ O → (e ⁻¹' O)ᶜ.Countable) ∧
    ∀ z, e z ∈ O → ∃ U C : Set ℂ, IsOpen U ∧ C.Countable ∧ z ∈ U ∧ U \ C ⊆ e ⁻¹' O
  isOpen_univ := ⟨fun _ ↦ by simp, fun z _ ↦ ⟨univ, ∅, isOpen_univ, countable_empty,
    mem_univ z, fun _ _ ↦ mem_univ _⟩⟩
  isOpen_inter O W hO hW := by
    refine ⟨fun hp ↦ ?_, fun z hz ↦ ?_⟩
    · rw [preimage_inter, compl_inter]
      exact (hO.1 hp.1).union (hW.1 hp.2)
    · obtain ⟨U, C, hU, hC, hzU, hUC⟩ := hO.2 z hz.1
      obtain ⟨V, D, hV, hD, hzV, hVD⟩ := hW.2 z hz.2
      exact ⟨U ∩ V, C ∪ D, hU.inter hV, hC.union hD, ⟨hzU, hzV⟩, fun y hy ↦
        ⟨hUC ⟨hy.1.1, fun h ↦ hy.2 (Or.inl h)⟩, hVD ⟨hy.1.2, fun h ↦ hy.2 (Or.inr h)⟩⟩⟩
  isOpen_sUnion S hS := by
    refine ⟨fun ⟨O, hO, hp⟩ ↦ ((hS O hO).1 hp).mono
      (compl_subset_compl.2 (preimage_mono (subset_sUnion_of_mem hO))), ?_⟩
    rintro z ⟨O, hO, hz⟩
    obtain ⟨U, C, hU, hC, hzU, hUC⟩ := (hS O hO).2 z hz
    exact ⟨U, C, hU, hC, hzU, fun y hy ↦ ⟨O, hO, hUC hy⟩⟩

theorem isClosed_of_countable {K : Set PlaneApex} (hK : K.Countable) : IsClosed K := by
  refine ⟨fun _ ↦ ?_, fun z hz ↦ ⟨univ, e ⁻¹' K, isOpen_univ, hK.preimage e_injective,
    mem_univ z, fun y hy ↦ hy.2⟩⟩
  simpa [preimage_compl] using hK.preimage e_injective

theorem isOpen_image {U : Set ℂ} (hU : IsOpen U) : IsOpen (e '' U) := by
  refine ⟨fun ⟨z, _, hz⟩ ↦ (e_ne_p z hz).elim, fun z hz ↦ ⟨U, ∅, hU, countable_empty, ?_, ?_⟩⟩
  · obtain ⟨y, hy, hyz⟩ := hz
    exact e_injective hyz ▸ hy
  · exact fun y hy ↦ ⟨y, hy.1, rfl⟩

/-- An open set containing a plane point has uncountable plane part. -/
theorem not_countable_of_mem {O : Set PlaneApex} (hO : IsOpen O) {z : ℂ} (hz : e z ∈ O) :
    ¬ (e ⁻¹' O).Countable := by
  intro h
  obtain ⟨U, C, hU, hC, hzU, hUC⟩ := hO.2 z hz
  obtain ⟨y, hyU, hy⟩ := ((hC.union h).dense_compl ℝ).inter_open_nonempty U hU ⟨z, hzU⟩
  exact hy (Or.inr (hUC ⟨hyU, fun h ↦ hy (Or.inl h)⟩))

/-- A neighbourhood of the apex meets every open set containing a plane point. -/
theorem inter_nonempty {O W : Set PlaneApex} (hO : IsOpen O) (hp : p ∈ O) (hW : IsOpen W)
    {z : ℂ} (hz : e z ∈ W) : ∃ y, e y ∈ O ∧ e y ∈ W := by
  by_contra h
  push Not at h
  exact not_countable_of_mem hW hz ((hO.1 hp).mono
    (show e ⁻¹' W ⊆ (e ⁻¹' O)ᶜ from fun y hy hyO ↦ h y hyO hy))

theorem preconnectedSpace : PreconnectedSpace PlaneApex := by
  have key : ∀ C : Set PlaneApex, IsClopen C → p ∈ C → C = univ := by
    intro C hC hpC
    rw [eq_univ_iff_forall]
    intro w
    rcases eq_p_or_exists w with rfl | ⟨z, rfl⟩
    · exact hpC
    · by_contra hz
      obtain ⟨y, hy, hy'⟩ := inter_nonempty hC.isOpen hpC hC.compl.isOpen
        (show e z ∈ Cᶜ from hz)
      exact hy' hy
  rw [preconnectedSpace_iff_clopen]
  intro C hC
  by_cases hpC : p ∈ C
  · exact Or.inr (key C hC hpC)
  · left
    simpa using key Cᶜ hC.compl hpC

theorem fixedPointProperty : FixedPointProperty PlaneApex := by
  refine ⟨fun f hf ↦ ?_⟩
  rcases eq_p_or_exists (f p) with hfp | ⟨x, hx⟩
  · exact ⟨p, hfp⟩
  have himage : ∀ w, f w = p ∨ f w = e x := by
    intro w
    rcases eq_p_or_exists (f w) with h | ⟨y, hy⟩
    · exact Or.inl h
    by_cases hyx : y = x
    · exact Or.inr (hyx ▸ hy)
    exfalso
    obtain ⟨U, V, hU, hV, hyU, hxV, hUV⟩ := t2_separation hyx
    rcases eq_p_or_exists w with rfl | ⟨z, rfl⟩
    · exact hyx (e_injective (hy.symm.trans hx))
    obtain ⟨v, hv, hv'⟩ := inter_nonempty ((isOpen_image hV).preimage hf)
      (show f p ∈ e '' V from hx ▸ ⟨x, hxV, rfl⟩) ((isOpen_image hU).preimage hf)
      (show f (e z) ∈ e '' U from hy ▸ ⟨y, hyU, rfl⟩)
    obtain ⟨a, ha, ha'⟩ := hv
    obtain ⟨b, hb, hb'⟩ := hv'
    exact disjoint_left.1 hUV hb (e_injective (hb'.trans ha'.symm) ▸ ha)
  have hclopen : IsClopen (f ⁻¹' {e x}) := by
    refine ⟨(isClosed_of_countable (countable_singleton _)).preimage hf, ?_⟩
    have : f ⁻¹' {e x} = (f ⁻¹' {p})ᶜ := by
      ext w
      simp only [mem_preimage, mem_singleton_iff, mem_compl_iff]
      rcases himage w with h | h
      · rw [h]
        exact ⟨fun h' ↦ (e_ne_p x h'.symm).elim, fun h' ↦ (h' rfl).elim⟩
      · rw [h]
        exact ⟨fun _ ↦ e_ne_p x, fun _ ↦ rfl⟩
    rw [this]
    exact ((isClosed_of_countable (countable_singleton _)).preimage hf).isOpen_compl
  have := preconnectedSpace
  have huniv := hclopen.eq_univ ⟨p, hx⟩
  have : e x ∈ f ⁻¹' {e x} := huniv ▸ mem_univ _
  exact ⟨e x, this⟩

theorem sequentiallyDiscreteSpace : SequentiallyDiscreteSpace PlaneApex := by
  refine ⟨fun u x hu ↦ ?_⟩
  have hH : IsClosed {y | y ∈ range u ∧ y ≠ x} :=
    isClosed_of_countable ((countable_range u).mono fun _ h ↦ h.1)
  filter_upwards [hu (hH.isOpen_compl.mem_nhds fun h ↦ h.2 rfl)] with n hn
  by_contra h
  exact hn ⟨⟨n, rfl⟩, h⟩

theorem not_hasCountableDispersionSet : ¬ HasCountableDispersionSet PlaneApex := by
  rintro ⟨D, hD, hDt⟩
  let T : Set ℂ := (e ⁻¹' D)ᶜ
  have hDe : (e ⁻¹' D).Countable := hD.preimage e_injective
  have hT : IsPreconnected T := (hDe.isConnected_compl_of_one_lt_rank (by
    rw [Complex.rank_real_complex]; norm_num)).isPreconnected
  have hS : IsPreconnected (e '' T) := by
    intro P Q hP hQ hcov ⟨_, ⟨z₁, hz₁, rfl⟩, hz₁P⟩ ⟨_, ⟨z₂, hz₂, rfl⟩, hz₂Q⟩
    choose! U C hU hC hzU hUC using hP.2
    choose! U' C' hU' hC' hzU' hUC' using hQ.2
    obtain ⟨w, hwT, hwA, hwB⟩ := hT (⋃ z ∈ e ⁻¹' P, U z) (⋃ z ∈ e ⁻¹' Q, U' z)
      (isOpen_biUnion fun z hz ↦ hU z hz) (isOpen_biUnion fun z hz ↦ hU' z hz)
      (fun z hz ↦ by
        rcases hcov ⟨z, hz, rfl⟩ with h | h
        · exact Or.inl (mem_biUnion h (hzU z h))
        · exact Or.inr (mem_biUnion h (hzU' z h)))
      ⟨z₁, hz₁, mem_biUnion hz₁P (hzU z₁ hz₁P)⟩ ⟨z₂, hz₂, mem_biUnion hz₂Q (hzU' z₂ hz₂Q)⟩
    obtain ⟨a, ha, hwa⟩ := mem_iUnion₂.1 hwA
    obtain ⟨b, hb, hwb⟩ := mem_iUnion₂.1 hwB
    obtain ⟨v, ⟨hva, hvb⟩, hv⟩ := (((hC a ha).union ((hC' b hb).union hDe)).dense_compl
      ℝ).inter_open_nonempty _ ((hU a ha).inter (hU' b hb)) ⟨w, hwa, hwb⟩
    rw [mem_compl_iff, mem_union, mem_union, not_or, not_or] at hv
    exact ⟨e v, ⟨v, hv.2.2, rfl⟩, hUC a ha ⟨hva, hv.1⟩, hUC' b hb ⟨hvb, hv.2.1⟩⟩
  have hsub : e '' T ⊆ Dᶜ := by
    rintro _ ⟨z, hz, rfl⟩
    exact hz
  have hss := hDt _ hsub hS
  have hTc : T.Countable :=
    (hss.countable.preimage e_injective).mono (subset_preimage_image e T)
  have hdense := (hDe.union hTc).dense_compl ℝ
  rw [union_compl_self, compl_univ] at hdense
  have h0 := hdense (0 : ℂ)
  rw [closure_empty] at h0
  exact h0

end PlaneApex

end TopologyByExample

end

end _Consolidated_009

-- Source: TopologyByExample.Spaces.RationalAffinePlaneCoLineSpace
section _Consolidated_010

/-!
# TBE-OP-4948: a T₀ strongly 2-homogeneous space that is not strongly locally homogeneous

We prove `HomeomorphismGroupsFrontierStrongly2HomNotSlh`. On the rational plane `ℚ × ℚ`, take
the complements of affine lines (including degenerate lines, that is, points) as a subbasis.
Singletons are closed, so the space is T₁. Affine automorphisms are homeomorphisms and act
transitively on ordered pairs of distinct points. An open set meeting a line contains all but
finitely many of its points, so each line carries the cofinite topology; it follows that every
homeomorphism maps each line into a line. Let `W` be the complement of `{(1, 0), (2, 0)}`. A
homeomorphism that is the identity outside an open `U ⊆ W` fixes `(1, 0)` and `(2, 0)`, hence
maps the horizontal axis into itself, so it cannot move the origin to a point of the vertical
axis off the horizontal axis; such points lie in every neighbourhood `U` of the origin. Hence
strong local homogeneity fails at the origin.

The construction and the proof were found and formalized by an AI model (OpenAI's Codex,
GPT-6.2 Astra) and checked by Claude agents and by Lean. No published source recording this
answer was checked; the result is not claimed as new and may well be known.

This file was written by Codex (OpenAI's AI model, GPT-6.2 Astra) and checked and edited by
Claude (Anthropic's AI model), working under the direction of Lucas Wiman (lucaswiman).
-/
open Set TopologicalSpace

namespace TopologyByExample.Spaces.RationalAffinePlaneCoLineSpace

/-- Underlying rational affine plane `ℚ × ℚ`. -/
public abbrev Plane := ℚ × ℚ

/-- The affine line spanned by `a` and `b`. -/
public def spanLine (a b : Plane) : Set Plane := line[ℚ, a, b]

/-- Predicate for affine lines (including points) in `ℚ × ℚ`. -/
public def IsLine (L : Set Plane) : Prop := ∃ a b, L = spanLine a b

/-- Subbasis of complements of affine lines. -/
public def subbasis : Set (Set Plane) := {U | IsLine Uᶜ}

/-- The co-line topology on `ℚ × ℚ`. -/
public local instance planeTopology : TopologicalSpace Plane := generateFrom subbasis

private theorem closed_line {L : Set Plane} (hL : IsLine L) : IsClosed L :=
  isOpen_compl_iff.1 (GenerateOpen.basic _ (show IsLine Lᶜᶜ by simpa using hL))

private theorem finite_lines_at {U : Set Plane} (hU : IsOpen U) {p : Plane} (hp : p ∈ U) :
    ∃ F : Set (Set Plane), F.Finite ∧ (∀ L ∈ F, IsLine L ∧ p ∉ L) ∧ Uᶜ ⊆ ⋃₀ F := by
  have hb := isTopologicalBasis_of_subbasis (t := planeTopology) (s := subbasis) rfl
  obtain ⟨_, ⟨G, ⟨hG, hsub⟩, rfl⟩, hpG, hGU⟩ := hb.isOpen_iff.1 hU p hp
  refine ⟨compl '' G, hG.image _, ?_, ?_⟩
  · rintro _ ⟨S, hS, rfl⟩
    exact ⟨hsub hS, fun hn ↦ hn (mem_sInter.1 hpG _ hS)⟩
  · simpa only [compl_sInter, sUnion_image] using compl_subset_compl.mpr hGU

private theorem finite_inter_lines {L M : Set Plane} (hL : IsLine L) (hM : IsLine M)
    (hne : L ≠ M) : (L ∩ M).Finite := by
  obtain ⟨a, b, rfl⟩ := hL
  obtain ⟨c, d, rfl⟩ := hM
  apply Set.Subsingleton.finite
  intro x hx y hy
  by_contra hxy
  apply hne
  have h₁ := affineSpan_pair_eq_of_mem_of_mem_of_ne hx.1 hy.1 hxy
  have h₂ := affineSpan_pair_eq_of_mem_of_mem_of_ne hx.2 hy.2 hxy
  exact congrArg SetLike.coe (h₁.symm.trans h₂)

private theorem finite_line_sdiff {L U : Set Plane} (hL : IsLine L) (hU : IsOpen U)
    {p : Plane} (hpL : p ∈ L) (hpU : p ∈ U) : (L \ U).Finite := by
  obtain ⟨F, hF, hLines, hCov⟩ := finite_lines_at hU hpU
  have hf := hF.biUnion (t := fun M ↦ L ∩ M) fun M hM ↦
    finite_inter_lines hL (hLines M hM).1 (fun h ↦ (hLines M hM).2 (h ▸ hpL))
  apply hf.subset
  intro q hq
  obtain ⟨M, hM, hqM⟩ := mem_sUnion.1 (hCov hq.2)
  exact mem_iUnion₂.2 ⟨M, hM, hq.1, hqM⟩

private theorem preimage_spanLine (e : Plane ≃ᵃ[ℚ] Plane) (a b : Plane) :
    e ⁻¹' spanLine a b = spanLine (e.symm a) (e.symm b) := by
  change ((line[ℚ, a, b]).comap (e : Plane →ᵃ[ℚ] Plane) : Set Plane) = _
  rw [AffineSubspace.comap_span]
  simp [spanLine, ← e.image_symm]

private theorem continuous_affine (e : Plane ≃ᵃ[ℚ] Plane) : Continuous e := by
  apply continuous_generateFrom_iff.2
  intro U hU
  obtain ⟨a, b, hab⟩ := hU
  apply GenerateOpen.basic
  change IsLine (e ⁻¹' U)ᶜ
  rw [← preimage_compl, hab, preimage_spanLine]
  exact ⟨_, _, rfl⟩

private def affineHomeo (e : Plane ≃ᵃ[ℚ] Plane) : Plane ≃ₜ Plane where
  toEquiv := e.toEquiv
  continuous_toFun := continuous_affine e
  continuous_invFun := continuous_affine e.symm

private theorem double_transitive : StronglyTwoHomogeneousSpace Plane where
  out a b c d hab hcd := by
    let u := LinearEquiv.toSpanNonzeroSingleton ℚ Plane (b - a) (sub_ne_zero.mpr hab.symm)
    let v := LinearEquiv.toSpanNonzeroSingleton ℚ Plane (d - c) (sub_ne_zero.mpr hcd.symm)
    obtain ⟨g, hg⟩ := Submodule.exists_linearEquiv_restrict_eq (u.symm.trans v)
    have hdiff : g (b - a) = d - c := by
      have h := hg (u 1)
      rw [LinearEquiv.trans_apply, u.symm_apply_apply] at h
      simpa [u, v] using h.symm
    refine ⟨affineHomeo (AffineEquiv.ofLinearEquiv g a c), ?_, ?_⟩
    · change g (a - a) + c = c
      simp
    · change g (b - a) + c = d
      rw [hdiff, sub_add_cancel]

private theorem image_line_subset (e : Plane ≃ₜ Plane) {L : Set Plane} (hL : IsLine L)
    (hinf : L.Infinite) {p : Plane} (hp : p ∉ L) :
    ∃ M, IsLine M ∧ e '' L ⊆ M := by
  have hOpen := (e.isClosedMap L (closed_line hL)).isOpen_compl
  have hp' : e p ∈ (e '' L)ᶜ := fun ⟨_, hx, he⟩ ↦ hp (e.injective he ▸ hx)
  obtain ⟨F, hF, hLines, hCov⟩ := finite_lines_at hOpen hp'
  by_contra! hn
  have hfinite (M) (hM : M ∈ F) : (L ∩ e ⁻¹' M).Finite := by
    obtain ⟨_, ⟨q, hq, rfl⟩, hqM⟩ := not_subset.1 (hn M (hLines M hM).1)
    have hClosed := (closed_line (hLines M hM).1).preimage e.continuous
    simpa using finite_line_sdiff hL hClosed.isOpen_compl hq hqM
  apply hinf
  apply (hF.biUnion hfinite).subset
  intro x hx
  obtain ⟨M, hM, hxe⟩ := mem_sUnion.1 (hCov (not_not_intro (mem_image_of_mem e hx)))
  exact mem_iUnion₂.2 ⟨M, hM, hx, hxe⟩

private def horizontal : Set Plane := range fun t : ℚ ↦ (t, 0)
private def vertical : Set Plane := range fun t : ℚ ↦ (0, t)

private theorem horizontal_line : horizontal = spanLine 0 (1, 0) := by
  ext p
  change p ∈ range _ ↔ p ∈ line[ℚ, (0 : Plane), (1, 0)]
  rw [mem_affineSpan_pair_iff_exists_lineMap_eq]
  simp [AffineMap.lineMap_apply_module', Prod.smul_mk, smul_eq_mul, Set.mem_range]

private theorem vertical_line : vertical = spanLine 0 (0, 1) := by
  ext p
  change p ∈ range _ ↔ p ∈ line[ℚ, (0 : Plane), (0, 1)]
  rw [mem_affineSpan_pair_iff_exists_lineMap_eq]
  simp [AffineMap.lineMap_apply_module', Prod.smul_mk, smul_eq_mul, Set.mem_range]

private instance : T1Space Plane where
  t1 p := by
    apply closed_line
    exact ⟨p, p, by simp [spanLine]⟩

private theorem not_stronglyLocallyHomogeneous : ¬ StronglyLocallyHomogeneousSpace Plane := by
  intro h
  let a : Plane := (1, 0)
  let b : Plane := (2, 0)
  have hL : IsLine horizontal := ⟨_, _, horizontal_line⟩
  have hM : IsLine vertical := ⟨_, _, vertical_line⟩
  have hLinf : horizontal.Infinite := infinite_range_of_injective
    (fun _ _ h ↦ congrArg Prod.fst h)
  have hMinf : vertical.Infinite := infinite_range_of_injective
    (fun _ _ h ↦ congrArg Prod.snd h)
  have hpL : (0 : Plane) ∈ horizontal := ⟨0, rfl⟩
  have hpM : (0 : Plane) ∈ vertical := ⟨0, rfl⟩
  have hOut : ((0, 1) : Plane) ∉ horizontal := by
    rintro ⟨q, hq⟩
    norm_num at hq
  have hne : vertical ≠ horizontal := fun he ↦ hOut (he ▸ mem_range_self (f := fun t ↦ (0, t)) 1)
  let W : Set Plane := ({a, b} : Set Plane)ᶜ
  have hW : IsOpen W := ((finite_singleton b).insert a).isClosed.isOpen_compl
  have hpW : (0 : Plane) ∈ W := by norm_num [W, a, b, Prod.ext_iff]
  obtain ⟨U, hU, hpU, hUW, hmove⟩ := h.out 0 W hW hpW
  have hExc := (finite_line_sdiff hM hU hpM hpU).union (finite_inter_lines hM hL hne)
  obtain ⟨q, hqM, hq⟩ := hMinf.exists_notMem_finite hExc
  have hqU : q ∈ U := by_contra fun hn ↦ hq (.inl ⟨hqM, hn⟩)
  obtain ⟨e, hmove₀, hfix⟩ := hmove 0 hpU q hqU
  have ha : e a = a := hfix a fun ha ↦ hUW ha (by simp)
  have hb : e b = b := hfix b fun hb ↦ hUW hb (by simp)
  obtain ⟨_, ⟨c, d, rfl⟩, hImage⟩ := image_line_subset e hL hLinf hOut
  have haL : a ∈ horizontal := ⟨1, rfl⟩
  have hbL : b ∈ horizontal := ⟨2, rfl⟩
  have hab : a ≠ b := by norm_num [a, b]
  have habL : line[ℚ, a, b] = line[ℚ, (0 : Plane), (1, 0)] :=
    affineSpan_pair_eq_of_mem_of_mem_of_ne
      (show a ∈ spanLine 0 (1, 0) from horizontal_line ▸ haL)
      (show b ∈ spanLine 0 (1, 0) from horizontal_line ▸ hbL) hab
  have habI : line[ℚ, a, b] = line[ℚ, c, d] :=
    affineSpan_pair_eq_of_mem_of_mem_of_ne (hImage ⟨a, haL, ha⟩) (hImage ⟨b, hbL, hb⟩) hab
  have heq : horizontal = spanLine c d :=
    horizontal_line.trans (congrArg SetLike.coe (habL.symm.trans habI))
  exact hq (.inr ⟨hqM, heq.symm ▸ hImage ⟨0, hpL, hmove₀⟩⟩)

/-- The rational affine plane `ℚ × ℚ` with the complements of affine lines as a subbasis. -/
public structure Space where
  /-- The underlying point of `ℚ × ℚ`. -/
  val : ℚ × ℚ

public instance : TopologicalSpace Space :=
  TopologicalSpace.induced Space.val planeTopology

private def equivPlane : Space ≃ₜ Plane where
  toFun := Space.val
  invFun := Space.mk
  left_inv _ := rfl
  right_inv _ := rfl
  continuous_toFun := continuous_induced_dom
  continuous_invFun := continuous_induced_rng.mpr continuous_id

/-- The rational affine plane co-line space is `T₁`. -/
public theorem t1Space : T1Space Space :=
  ⟨fun x ↦ by
    have h : IsClosed ({equivPlane x} : Set Plane) := isClosed_singleton
    have heq : equivPlane ⁻¹' {equivPlane x} = {x} := by
      ext y; simp
    rw [← heq]
    exact h.preimage equivPlane.continuous⟩

/-- The rational affine plane co-line space is strongly 2-homogeneous. -/
public theorem stronglyTwoHomogeneousSpace : StronglyTwoHomogeneousSpace Space := by
  refine ⟨fun x₁ x₂ y₁ y₂ hx hy ↦ ?_⟩
  obtain ⟨e, he₁, he₂⟩ := double_transitive.out (equivPlane x₁) (equivPlane x₂)
    (equivPlane y₁) (equivPlane y₂) (equivPlane.injective.ne hx) (equivPlane.injective.ne hy)
  refine ⟨(equivPlane.trans e).trans equivPlane.symm, ?_, ?_⟩
  · simp [he₁]
  · simp [he₂]

/-- The rational affine plane co-line space is not strongly locally homogeneous. -/
public theorem not_stronglyLocallyHomogeneousSpace : ¬ StronglyLocallyHomogeneousSpace Space := by
  intro h
  apply not_stronglyLocallyHomogeneous
  refine ⟨fun x U hU hxU ↦ ?_⟩
  obtain ⟨V, hV, hxV, hVU, hmove⟩ := h.out (equivPlane.symm x) (equivPlane ⁻¹' U)
    (hU.preimage equivPlane.continuous) (by simpa using hxU)
  refine ⟨equivPlane.symm ⁻¹' V, hV.preimage equivPlane.symm.continuous, by simpa using hxV, ?_, ?_⟩
  · intro z hz
    have := hVU hz
    simpa using this
  · intro y₁ hy₁ y₂ hy₂
    obtain ⟨e, he, hfix⟩ := hmove (equivPlane.symm y₁) hy₁ (equivPlane.symm y₂) hy₂
    refine ⟨(equivPlane.symm.trans e).trans equivPlane, ?_, ?_⟩
    · simp [he]
    · intro z hz
      have := hfix (equivPlane.symm z) (by simpa using hz)
      simpa using congrArg equivPlane this

end TopologyByExample.Spaces.RationalAffinePlaneCoLineSpace

end _Consolidated_010

-- Source: TopologyByExample.Spaces.RationalIntervalsUpperSetSpace
section _Consolidated_011

/-!
# A homogeneous non-T₁ space with a compact-open topological homeomorphism group

Take the nonempty bounded open intervals with rational endpoints, ordered by inclusion
and given the upper-set topology. Positive affine transformations act transitively.
If an automorphism enlarges an interval and both intervals immediately adjacent to it
in a chosen three-interval partition, it fixes the middle interval. Indeed, no image of
a neighboring interval can overlap the image of the middle interval. Thus point stabilizers
are open in the compact-open topology. Each compact family of intervals has a finite
coinitial subset, so pointwise agreement on finite sets also controls every compact-open
neighborhood. Composition and inversion are consequently continuous.

This file was written by Codex (OpenAI, GPT-6) under the direction of Evgenii Pavlov.
-/
@[expose] public section

open Topology TopologicalSpace Set Filter Function

namespace TopologyByExample.Spaces.RationalIntervalsUpperSetSpace

/-- Nonempty bounded open rational intervals with the upper-set topology under inclusion. -/
public structure Interval where
  /-- Left endpoint of the open rational interval. -/
  l : ℚ
  /-- Right endpoint of the open rational interval. -/
  r : ℚ
  /-- Proof that the interval is nonempty. -/
  lt : l < r

/-- Extensionality for open rational intervals by endpoints. -/
public theorem endpoints {x y : Interval} (hl : x.l = y.l) (hr : x.r = y.r) : x = y := by
  cases x
  cases y
  simp_all

public instance : PartialOrder Interval where
  le x y := y.l ≤ x.l ∧ x.r ≤ y.r
  le_refl _ := ⟨le_rfl, le_rfl⟩
  le_trans _ _ _ h k := ⟨k.1.trans h.1, h.2.trans k.2⟩
  le_antisymm _ _ h k := endpoints (le_antisymm k.1 h.1) (le_antisymm h.2 k.2)

public instance : TopologicalSpace Interval := Topology.upperSet Interval
public instance : Topology.IsUpperSet Interval := ⟨rfl⟩

private theorem isOpen_up (x : Interval) : IsOpen (Ici x) :=
  Topology.IsUpperSet.isOpen_iff_isUpperSet.mpr (_root_.IsUpperSet.Ici x)

private theorem mono_of_homeo (f : Interval ≃ₜ Interval) : Monotone f := fun _ _ h =>
  Topology.IsUpperSet.specializes_iff_le.mp
    ((Topology.IsUpperSet.specializes_iff_le.mpr h).map f.continuous)

private theorem cont_of_mono {f : Interval → Interval} (hf : Monotone f) : Continuous f :=
  continuous_def.mpr fun _ hu => Topology.IsUpperSet.isOpen_iff_isUpperSet.mpr
    ((Topology.IsUpperSet.isOpen_iff_isUpperSet.mp hu).preimage hf)

/-- The rational open intervals upper-set space is homogeneous. -/
public theorem homogeneous : TopologyByExample.HomogeneousSpace Interval := by
  refine ⟨fun x y => ?_⟩
  let s := (y.r - y.l) / (x.r - x.l)
  have hs : 0 < s := div_pos (sub_pos.mpr y.lt) (sub_pos.mpr x.lt)
  let f (z : Interval) : Interval :=
    ⟨s * (z.l - x.l) + y.l, s * (z.r - x.l) + y.l, by linarith [mul_pos hs (sub_pos.mpr z.lt)]⟩
  let g (z : Interval) : Interval :=
    ⟨(z.l - y.l) / s + x.l, (z.r - y.l) / s + x.l, by gcongr; exact z.lt⟩
  have hf : Monotone f := fun a b h =>
    ⟨by dsimp [f]; gcongr; exact h.1, by dsimp [f]; gcongr; exact h.2⟩
  have hg : Monotone g := fun a b h =>
    ⟨by dsimp [g]; gcongr; exact h.1, by dsimp [g]; gcongr; exact h.2⟩
  let e : Interval ≃ₜ Interval := {
    toFun := f
    invFun := g
    left_inv := fun z => by apply endpoints <;> dsimp [g, f] <;> field_simp <;> ring
    right_inv := fun z => by apply endpoints <;> dsimp [g, f] <;> field_simp <;> ring
    continuous_toFun := cont_of_mono hf
    continuous_invFun := cont_of_mono hg }
  refine ⟨e, endpoints (by simp [e, f]) ?_⟩
  change s * (x.r - x.l) + y.l = y.r
  rw [show s * (x.r - x.l) = y.r - y.l from div_mul_cancel₀ _ (sub_ne_zero.mpr x.lt.ne')]
  ring

/-- The rational open intervals upper-set space is not `T₁`. -/
public theorem nonT1 : ¬ T1Space Interval := by
  intro h
  let x : Interval := ⟨0, 1, by norm_num⟩
  let y : Interval := ⟨0, 2, by norm_num⟩
  have hxy : x ≤ y := ⟨le_rfl, by norm_num [x, y]⟩
  have he := specializes_iff_eq.mp (Topology.IsUpperSet.specializes_iff_le.mpr hxy)
  have hr := congrArg Interval.r he
  norm_num [x, y] at hr

private def leftOf (x : Interval) : Interval := ⟨x.l - 1, x.l, by linarith⟩
private def rightOf (x : Interval) : Interval := ⟨x.r, x.r + 1, by linarith⟩

private theorem no_overlap (f : Interval ≃ₜ Interval) {a b : Interval} (hab : a.r ≤ b.l)
    (h₁ : (f a).l < (f b).r) (h₂ : (f b).l < (f a).r) : False := by
  let z : Interval := ⟨max (f a).l (f b).l, min (f a).r (f b).r,
    max_lt (lt_min (f a).lt h₁) (lt_min h₂ (f b).lt)⟩
  have hz₁ : z ≤ f a := ⟨le_max_left .., min_le_left ..⟩
  have hz₂ : z ≤ f b := ⟨le_max_right .., min_le_right ..⟩
  have ha : f.symm z ≤ a := by simpa using mono_of_homeo f.symm hz₁
  have hb : f.symm z ≤ b := by simpa using mono_of_homeo f.symm hz₂
  exact (f.symm z).lt.not_ge (ha.2.trans (hab.trans hb.1))

private theorem pinned (f : Interval ≃ₜ Interval) (x : Interval)
    (h : x ≤ f x) (hl : leftOf x ≤ f (leftOf x)) (hr : rightOf x ≤ f (rightOf x)) : f x = x := by
  apply endpoints
  · apply le_antisymm h.1
    by_contra! hn
    apply no_overlap f (a := leftOf x) (b := x) le_rfl
    · exact hl.1.trans_lt ((leftOf x).lt.trans (x.lt.trans_le h.2))
    · exact hn.trans_le hl.2
  · apply le_antisymm _ h.2
    by_contra! hn
    apply no_overlap f (a := x) (b := rightOf x) le_rfl
    · exact h.1.trans_lt (x.lt.trans ((rightOf x).lt.trans_le hr.2))
    · exact hr.1.trans_lt hn

private abbrev H := Interval ≃ₜ Interval

section
private instance : TopologicalSpace H := compactOpenHomeoTopology Interval

private theorem enlarges (h : H) (x : Interval) : ∀ᶠ k : H in 𝓝 h, h x ≤ k x := by
  have hev : Continuous (fun k : H => k x) :=
    (continuous_eval_const (F := C(Interval, Interval)) x).comp
      (show Continuous (Homeomorph.toContinuousMap : H → C(Interval, Interval)) from
        continuous_induced_dom)
  exact (hev.continuousAt.tendsto ((isOpen_up _).mem_nhds (Set.mem_Ici.mpr (le_refl (h x)))))

private theorem agrees (h : H) (x : Interval) : ∀ᶠ k : H in 𝓝 h, k x = h x := by
  filter_upwards [enlarges h x, enlarges h (leftOf x), enlarges h (rightOf x)] with k hx hl hr
  have pull (z : Interval) (hz : h z ≤ k z) : z ≤ (k.trans h.symm) z := by
    simpa using mono_of_homeo h.symm hz
  exact h.symm_apply_eq.mp (pinned (k.trans h.symm) x (pull _ hx) (pull _ hl) (pull _ hr))

private theorem cont_of_agrees {Y : Type} [TopologicalSpace Y] {f : Y → H}
    (hf : ∀ y x, ∀ᶠ z in 𝓝 y, f z x = f y x) : Continuous f := by
  rw [continuous_induced_rng, continuous_iff_continuousAt]
  intro y
  apply ContinuousMap.tendsto_nhds_compactOpen.mpr
  intro K hK U hU hKU
  obtain ⟨t, htK, hfin, hcover⟩ := hK.elim_finite_subcover_image (b := K) (c := Ici)
    (fun a _ => isOpen_up a) (fun a ha => mem_iUnion₂.mpr ⟨a, ha, Set.mem_Ici.mpr (le_refl a)⟩)
  filter_upwards [(eventually_all_finite hfin).mpr (fun x _ => hf y x)] with z hz
  intro k hk
  obtain ⟨i, hi, hik⟩ := mem_iUnion₂.mp (hcover hk)
  have hm : f z i ∈ U := hz i hi ▸ hKU (htK hi)
  exact (Topology.IsUpperSet.isOpen_iff_isUpperSet.mp hU) (mono_of_homeo (f z) hik) hm

/-- The homeomorphism group of `Interval` is topological in the compact-open topology. -/
public theorem compact_open : CompactOpenHomeoGroup Interval := by
  constructor
  · apply cont_of_agrees
    rintro ⟨h, k⟩ x
    filter_upwards [(continuous_fst.continuousAt (x := (h, k))).tendsto (agrees h x),
      (continuous_snd.continuousAt (x := (h, k))).tendsto (agrees k (h x))]
      with p hp hq
    change p.2 (p.1 x) = k (h x)
    rw [show p.1 x = h x from hp, show p.2 (h x) = k (h x) from hq]
  · apply cont_of_agrees
    intro h x
    filter_upwards [agrees h (h.symm x)] with k hk
    exact k.symm_apply_eq.mpr (by simpa using hk.symm)

end

/-- The rational open intervals upper-set space is `T₀`. -/
public theorem t0Space : T0Space Interval :=
  (t0Space_iff_inseparable _).2 fun _ _ hab ↦
    le_antisymm (Topology.IsUpperSet.specializes_iff_le.mp hab.symm.specializes)
      (Topology.IsUpperSet.specializes_iff_le.mp hab.specializes)

end TopologyByExample.Spaces.RationalIntervalsUpperSetSpace

end

end _Consolidated_011

-- Source: TopologyByExample.Spaces.RationalTangentDisc
section _Consolidated_012

/-!
# The rational tangent disc topology

In this file we define `TopologyByExample.RationalTangentDisc`, the subspace of the Niemytzki
plane consisting of the open upper half-plane together with the points `(q, 0)`, `q` rational, of
the `x`-axis. A point `(q, 0)` has the neighbourhoods `{(q, 0)} ∪ D`, `D` an open disc tangent to
the `x`-axis at `(q, 0)`; the other points have their Euclidean neighbourhoods.

Only countably many points have tangent discs, so the space is second countable; it is regular as
a subspace of the completely regular Niemytzki plane, hence metrizable by Urysohn's metrization
theorem. It is the union of the open upper half-plane, which is homeomorphic to an open subset of
the plane, and of the countable discrete set of its points on the `x`-axis; both are completely
metrizable, so the space is completely metrizable. It is σ-compact for the same reason, path
connected and locally path connected (the tangent discs, with their points of tangency, are path
connected subsets of the space), and no point of the `x`-axis has a compact neighbourhood.

## Main definitions

* `TopologyByExample.RationalTangentDisc`: the rational tangent disc topology.
* `TopologyByExample.RationalTangentDisc.carrier`: the underlying subset of the Niemytzki plane.

## Main statements

* Instances: `T2Space`, `RegularSpace`, `SecondCountableTopology`, `MetrizableSpace`,
  `SigmaCompactSpace`, `PathPreconnectedSpace`, `LocallyPathConnectedSpace`.
* `TopologyByExample.RationalTangentDisc.isEmbedding_val_and_denseRange_val`: the space is a
  dense subspace of the Niemytzki plane.
* `TopologyByExample.RationalTangentDisc.isCompletelyMetrizableSpace`.
* `TopologyByExample.RationalTangentDisc.not_weaklyLocallyCompactSpace`.

## References

* L. A. Steen and J. A. Seebach, *Counterexamples in Topology*, 2nd ed., Example 83.

## Tags

rational tangent disc topology, Niemytzki plane, completely metrizable space, counterexample

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology Function TopologicalSpace

namespace TopologyByExample

open Niemytzki

/-- The points of the Niemytzki plane that lie in the open upper half-plane or at a rational point
of the `x`-axis. -/
def RationalTangentDisc.carrier : Set Niemytzki :=
  {p | p.toPlane.2 ≠ 0 ∨ p.toPlane.1 ∈ range ((↑) : ℚ → ℝ)}

/-- The rational tangent disc topology: the subspace of the Niemytzki plane consisting of the open
upper half-plane and the rational points of the `x`-axis. -/
def RationalTangentDisc : Type := RationalTangentDisc.carrier

namespace RationalTangentDisc

/-- The rational tangent disc topology is the subspace topology from the Niemytzki plane. -/
instance instTopologicalSpace : TopologicalSpace RationalTangentDisc :=
  inferInstanceAs (TopologicalSpace carrier)

/-- The point of the Niemytzki plane underlying a point of the space. -/
def val (p : RationalTangentDisc) : Niemytzki := Subtype.val p

/-- The inclusion into the Niemytzki plane is an embedding. -/
theorem isEmbedding_val : IsEmbedding val := IsEmbedding.subtypeVal

/-- The inclusion into the Niemytzki plane is continuous. -/
theorem continuous_val : Continuous val := isEmbedding_val.continuous

/-- Distinct points have distinct images in the Niemytzki plane. -/
theorem val_injective : Injective val := Subtype.val_injective

/-- Every point lies in `carrier`. -/
theorem val_mem (p : RationalTangentDisc) : p.val ∈ carrier := Subtype.property p

/-- The neighbourhoods of a point are the traces of its neighbourhoods in the Niemytzki plane. -/
theorem nhds_eq_comap (p : RationalTangentDisc) : 𝓝 p = comap val (𝓝 p.val) :=
  nhds_subtype (s := carrier) p

/-- The space is Hausdorff. -/
instance : T2Space RationalTangentDisc := inferInstanceAs (T2Space carrier)

/-- **The space is regular**, as a subspace of the completely regular Niemytzki plane. -/
instance : RegularSpace RationalTangentDisc := inferInstanceAs (RegularSpace carrier)

/-- Points of the open upper half-plane lie in `carrier`. -/
theorem mem_carrier_of_pos {p : Niemytzki} (hp : 0 < p.toPlane.2) : p ∈ carrier :=
  Or.inl hp.ne'

/-- The rational points of the `x`-axis lie in `carrier`. -/
theorem axisPt_mem_carrier (q : ℚ) : axisPt q ∈ carrier := Or.inr ⟨q, by simp⟩

/-- A tangent disc at a rational point, with its point of tangency, lies in `carrier`. -/
theorem insert_disc_subset_carrier (q : ℚ) (r : ℝ) :
    insert (axisPt q) (disc q r) ⊆ carrier := by
  rintro p (rfl | hp)
  · exact axisPt_mem_carrier q
  · exact mem_carrier_of_pos (pos_of_mem_disc hp)

/-- A point of `carrier` on the `x`-axis is a rational point of the axis. -/
theorem exists_rat_of_mem_carrier {p : Niemytzki} (hp : p ∈ carrier) (h0 : p.toPlane.2 = 0) :
    ∃ q : ℚ, p = axisPt q := by
  rcases hp with hp | ⟨q, hq⟩
  · exact absurd h0 hp
  · exact ⟨q, hq ▸ eq_axisPt h0⟩

/-- The point `(q, 0)`, `q` rational. -/
def ofRat (q : ℚ) : RationalTangentDisc := ⟨axisPt q, axisPt_mem_carrier q⟩

/-- The space is nonempty. -/
instance : Nonempty RationalTangentDisc := ⟨ofRat 0⟩

/-- The inclusion of the open upper half-plane, with its Euclidean topology. -/
def ofHalfPlane (q : {q : ℝ × ℝ // 0 < q.2}) : RationalTangentDisc :=
  ⟨Niemytzki.ofUpper q, mem_carrier_of_pos (by simpa using q.property)⟩

/-- The inclusion of the open upper half-plane is continuous. -/
theorem continuous_ofHalfPlane : Continuous ofHalfPlane :=
  isOpenEmbedding_ofUpper.continuous.subtype_mk _

/-- Every point is in the open upper half-plane or a rational point of the axis. -/
theorem range_ofHalfPlane_union_range_ofRat : range ofHalfPlane ∪ range ofRat = univ := by
  refine eq_univ_of_forall fun p ↦ ?_
  by_cases h : p.val.toPlane.2 = 0
  · obtain ⟨q, hq⟩ := exists_rat_of_mem_carrier p.val_mem h
    exact Or.inr ⟨q, val_injective hq.symm⟩
  · refine Or.inl ⟨⟨p.val.toPlane, lt_of_le_of_ne p.val.snd_nonneg (Ne.symm h)⟩, ?_⟩
    exact val_injective (by simp [ofHalfPlane, val, Niemytzki.ofUpper])

/-- **The space is a dense subspace of the Niemytzki plane**: the inclusion is an embedding with
dense image. -/
theorem isEmbedding_val_and_denseRange_val : IsEmbedding val ∧ DenseRange val :=
  ⟨isEmbedding_val, Niemytzki.denseRange_ofUpper.mono (by
    rintro _ ⟨q, rfl⟩
    exact ⟨ofHalfPlane q, rfl⟩)⟩

/-! ### Second countability and metrizability -/

/-- The countable family of open sets used as a base: traces of the preimages of the members of a
countable base of the plane that lie in the open upper half-plane, and of the tangent discs of
radius `1 / (n + 1)` at rational points, with their points of tangency. -/
def countableBase : Set (Set RationalTangentDisc) :=
  (fun v ↦ val ⁻¹' (toPlane ⁻¹' v)) ''
      {v ∈ countableBasis (ℝ × ℝ) | v ⊆ {q : ℝ × ℝ | 0 < q.2}} ∪
    range fun qn : ℚ × ℕ ↦ val ⁻¹' insert (axisPt qn.1) (disc qn.1 (1 / (qn.2 + 1)))

/-- The family `countableBase` is countable. -/
theorem countable_countableBase : countableBase.Countable :=
  (((countable_countableBasis (ℝ × ℝ)).mono (sep_subset _ _)).image _).union (countable_range _)

/-- The family `countableBase` is a base of the topology. -/
theorem isTopologicalBasis_countableBase : IsTopologicalBasis countableBase := by
  refine isTopologicalBasis_of_isOpen_of_nhds ?_ fun a u hau hu ↦ ?_
  · rintro _ (⟨v, ⟨hv, hvpos⟩, rfl⟩ | ⟨⟨q, n⟩, rfl⟩)
    · exact (isOpen_preimage_toPlane ((isBasis_countableBasis _).isOpen hv) hvpos).preimage
        continuous_val
    · exact (isOpen_insert_disc _ Nat.one_div_pos_of_nat).preimage continuous_val
  obtain ⟨t, ht, htu⟩ := mem_comap.1 (nhds_eq_comap a ▸ hu.mem_nhds hau)
  by_cases h : a.val.toPlane.2 = 0
  · obtain ⟨q, hq⟩ := exists_rat_of_mem_carrier a.val_mem h
    rw [hq] at ht
    obtain ⟨r, hr, hrt⟩ := (hasBasis_nhds_axisPt q).mem_iff.1 ht
    obtain ⟨n, hn⟩ := exists_nat_one_div_lt hr
    refine ⟨_, Or.inr ⟨(q, n), rfl⟩, ?_, fun p hp ↦ htu (hrt (insert_subset_insert
      (disc_mono hn.le) hp))⟩
    rw [mem_preimage, hq]
    exact mem_insert _ _
  · have hpos : 0 < a.val.toPlane.2 := lt_of_le_of_ne a.val.snd_nonneg (Ne.symm h)
    rw [nhds_of_ne_zero h] at ht
    obtain ⟨w, hw, hwt⟩ := mem_comap.1 ht
    have hW : IsOpen (interior w ∩ {q : ℝ × ℝ | 0 < q.2}) :=
      isOpen_interior.inter (isOpen_lt continuous_const continuous_snd)
    obtain ⟨v, hv, hav, hvW⟩ := (isBasis_countableBasis (ℝ × ℝ)).exists_subset_of_mem_open
      (show a.val.toPlane ∈ interior w ∩ {q : ℝ × ℝ | 0 < q.2} from
        ⟨mem_interior_iff_mem_nhds.2 hw, hpos⟩) hW
    have hvmem : v ∈ countableBasis (ℝ × ℝ) ∧ v ⊆ {q : ℝ × ℝ | 0 < q.2} :=
      ⟨hv, fun q hq ↦ (hvW hq).2⟩
    exact ⟨_, Or.inl (mem_image_of_mem _ hvmem), hav, fun p hp ↦
      htu (hwt (show toPlane (val p) ∈ w from interior_subset (hvW hp).1))⟩

/-- **The space is second countable**: only countably many of its points have tangent discs. -/
instance : SecondCountableTopology RationalTangentDisc :=
  isTopologicalBasis_countableBase.secondCountableTopology countable_countableBase

/-- **The space is metrizable**, by Urysohn's metrization theorem: it is regular, Hausdorff and
second countable. -/
instance : MetrizableSpace RationalTangentDisc := metrizableSpace_of_t3_secondCountable _

/-! ### Complete metrizability -/

/-- The points off the `x`-axis. -/
def upper : Set RationalTangentDisc := {p | p.val.toPlane.2 ≠ 0}

/-- The points on the `x`-axis. -/
def axisPart : Set RationalTangentDisc := {p | p.val.toPlane.2 = 0}

/-- The point of the open upper half-plane underlying a point off the `x`-axis. -/
def upperToHalfPlane (p : upper) : {q : ℝ × ℝ // 0 < q.2} :=
  ⟨p.val.val.toPlane, lt_of_le_of_ne p.val.val.snd_nonneg (Ne.symm p.property)⟩

/-- A point of the open upper half-plane is a point of the space off the `x`-axis. -/
theorem ofHalfPlane_mem_upper (q : {q : ℝ × ℝ // 0 < q.2}) : ofHalfPlane q ∈ upper := by
  change (Niemytzki.ofUpper q).toPlane.2 ≠ 0
  rw [toPlane_ofUpper]
  exact q.property.ne'

/-- The points off the `x`-axis form a subspace homeomorphic to the open upper half-plane with its
Euclidean topology. -/
def upperHomeomorph : upper ≃ₜ {q : ℝ × ℝ // 0 < q.2} where
  toFun := upperToHalfPlane
  invFun q := ⟨ofHalfPlane q, ofHalfPlane_mem_upper q⟩
  left_inv p := Subtype.ext (val_injective (by
    simp [upperToHalfPlane, ofHalfPlane, val, Niemytzki.ofUpper]))
  right_inv q := Subtype.ext (by simp [upperToHalfPlane, ofHalfPlane, val])
  continuous_toFun :=
    ((continuous_toPlane.comp continuous_val).comp continuous_subtypeVal).subtype_mk _
  continuous_invFun := continuous_ofHalfPlane.subtype_mk _

/-- The points on the `x`-axis form a discrete subspace: they map injectively and continuously
into the `x`-axis of the Niemytzki plane, which is discrete. -/
instance : DiscreteTopology axisPart :=
  DiscreteTopology.of_continuous_injective (f := fun p : axisPart ↦ (⟨p.val.val, p.property⟩ :
    Niemytzki.axis)) ((continuous_val.comp continuous_subtypeVal).subtype_mk _)
    fun p q h ↦ Subtype.ext (val_injective (by have := congrArg Subtype.val h; exact this))

/-- **The rational tangent disc topology is completely metrizable**: it is metrizable, and the
union of the subspace of points off the `x`-axis, homeomorphic to the open upper half-plane (an
open subset of the plane), and of the discrete subspace of points on the axis; both are completely
metrizable. -/
theorem isCompletelyMetrizableSpace : IsCompletelyMetrizableSpace RationalTangentDisc := by
  have : IsCompletelyMetrizableSpace {q : ℝ × ℝ // 0 < q.2} :=
    (isOpen_lt continuous_const continuous_snd :
      IsOpen {q : ℝ × ℝ | 0 < q.2}).isCompletelyMetrizableSpace
  have : IsCompletelyMetrizableSpace upper :=
    (Homeomorph.isCompletelyMetrizableSpace_iff upperHomeomorph).2 this
  refine isCompletelyMetrizableSpace_of_union_eq_univ (A := upper) (B := axisPart) ?_
  refine eq_univ_of_forall fun p ↦ ?_
  by_cases h : p.val.toPlane.2 = 0
  · exact Or.inr h
  · exact Or.inl h

/-! ### σ-compactness -/

/-- **The space is σ-compact**: it is the union of the open upper half-plane, a locally compact
second countable space, and of countably many points. -/
instance : SigmaCompactSpace RationalTangentDisc := by
  have : LocallyCompactSpace {q : ℝ × ℝ // 0 < q.2} :=
    (isOpen_lt continuous_const continuous_snd : IsOpen {q : ℝ × ℝ | 0 < q.2}).locallyCompactSpace
  have h1 := isSigmaCompact_range continuous_ofHalfPlane
  have h2 : IsSigmaCompact (range ofRat) := by
    rw [← iUnion_singleton_eq_range]
    exact isSigmaCompact_iUnion _ fun q ↦ isCompact_singleton.isSigmaCompact
  rw [← isSigmaCompact_univ_iff, ← range_ofHalfPlane_union_range_ofRat, union_eq_iUnion]
  exact isSigmaCompact_iUnion _ fun b ↦ by cases b <;> assumption

/-! ### Path connectedness -/

/-- Every point of `carrier` is joined within `carrier` to the point `(0, 1)`. -/
theorem joinedIn_carrier {p : Niemytzki} (hp : p ∈ carrier) :
    JoinedIn carrier p (Niemytzki.ofPlane (0, 1)) := by
  have hsub : Niemytzki.ofPlane '' {q : ℝ × ℝ | 0 < q.2} ⊆ carrier := by
    rintro _ ⟨q, hq, rfl⟩
    exact mem_carrier_of_pos (by rwa [toPlane_ofPlane hq.le])
  have h01 : Niemytzki.ofPlane (0, 1) ∈ Niemytzki.ofPlane '' {q : ℝ × ℝ | 0 < q.2} :=
    ⟨(0, 1), by simp, rfl⟩
  have hup : ∀ q : ℝ × ℝ, 0 < q.2 → JoinedIn carrier (Niemytzki.ofPlane q)
      (Niemytzki.ofPlane (0, 1)) := fun q hq ↦
    (isPathConnected_compl_axis.joinedIn _ ⟨q, hq, rfl⟩ _ h01).mono hsub
  by_cases h : p.toPlane.2 = 0
  · obtain ⟨q, rfl⟩ := exists_rat_of_mem_carrier hp h
    have hc : Niemytzki.ofPlane ((q : ℝ), 1) ∈ disc q 1 := ofPlane_mem_disc one_pos (by norm_num)
    exact (((isPathConnected_insert_disc q one_pos).joinedIn _ (mem_insert _ _) _
      (mem_insert_of_mem _ hc)).mono (insert_disc_subset_carrier q 1)).trans (hup _ one_pos)
  · rw [← Niemytzki.ofPlane_toPlane p]
    exact hup _ (lt_of_le_of_ne p.snd_nonneg (Ne.symm h))

/-- **The space is path connected.** -/
instance : PathPreconnectedSpace RationalTangentDisc := by
  have h01 : Niemytzki.ofPlane (0, 1) ∈ carrier :=
    mem_carrier_of_pos (by rw [toPlane_ofPlane (by norm_num)]; norm_num)
  refine ⟨fun a b ↦ ?_⟩
  have key : ∀ c : RationalTangentDisc, Joined c ⟨_, h01⟩ := fun c ↦
    (joinedIn_iff_joined c.val_mem h01).1 (joinedIn_carrier c.val_mem)
  exact (key a).trans (key b).symm

/-- Every neighbourhood of a point of `carrier` in the Niemytzki plane contains a path connected
neighbourhood of the point lying in `carrier`. -/
theorem exists_isPathConnected_subset {p : Niemytzki} (hp : p ∈ carrier) {t : Set Niemytzki}
    (ht : t ∈ 𝓝 p) : ∃ c ∈ 𝓝 p, IsPathConnected c ∧ c ⊆ t ∧ c ⊆ carrier := by
  by_cases h : p.toPlane.2 = 0
  · obtain ⟨q, rfl⟩ := exists_rat_of_mem_carrier hp h
    obtain ⟨r, hr, hrt⟩ := (hasBasis_nhds_axisPt q).mem_iff.1 ht
    exact ⟨_, (hasBasis_nhds_axisPt q).mem_of_mem hr, isPathConnected_insert_disc q hr, hrt,
      insert_disc_subset_carrier q r⟩
  · have hpos : 0 < p.toPlane.2 := lt_of_le_of_ne p.snd_nonneg (Ne.symm h)
    have ht' : t ∈ comap toPlane (𝓝 p.toPlane) := nhds_of_ne_zero h ▸ ht
    obtain ⟨w, hw, hwt⟩ := mem_comap.1 ht'
    obtain ⟨ε, hε, hεw⟩ := Metric.mem_nhds_iff.1 hw
    set δ := min ε p.toPlane.2
    have hδ : 0 < δ := lt_min hε hpos
    have hBpos : ∀ q ∈ Metric.ball p.toPlane δ, 0 < q.2 := fun q hq ↦ by
      rw [Metric.mem_ball, Prod.dist_eq, Real.dist_eq, Real.dist_eq] at hq
      have := abs_sub_lt_iff.1 ((le_max_right _ _).trans_lt hq)
      linarith [min_le_right ε p.toPlane.2]
    refine ⟨Niemytzki.ofPlane '' Metric.ball p.toPlane δ, ?_, ?_, ?_, ?_⟩
    · rw [nhds_of_ne_zero h]
      exact mem_of_superset (preimage_mem_comap (Metric.ball_mem_nhds _ hδ))
        fun z hz ↦ ⟨z.toPlane, hz, Niemytzki.ofPlane_toPlane z⟩
    · exact ((convex_ball _ _).isPathConnected ⟨_, Metric.mem_ball_self hδ⟩).image'
        (continuousOn_ofPlane hBpos)
    · rintro _ ⟨q, hq, rfl⟩
      refine hwt (show toPlane (Niemytzki.ofPlane q) ∈ w from ?_)
      rw [toPlane_ofPlane (hBpos q hq).le]
      exact hεw (Metric.ball_subset_ball (min_le_left _ _) hq)
    · rintro _ ⟨q, hq, rfl⟩
      exact mem_carrier_of_pos (by rw [toPlane_ofPlane (hBpos q hq).le]; exact hBpos q hq)

/-- **The space is locally path connected**: at a rational point of the `x`-axis the tangent discs
with their point of tangency, and elsewhere small Euclidean balls, are path connected
neighbourhoods lying in the space. -/
instance : LocallyPathConnectedSpace RationalTangentDisc := by
  refine ⟨fun p ↦ ⟨fun s ↦ ⟨fun hs ↦ ?_, fun ⟨t, ⟨ht, _⟩, hts⟩ ↦ mem_of_superset ht hts⟩⟩⟩
  obtain ⟨t, ht, hts⟩ := mem_comap.1 (nhds_eq_comap p ▸ hs)
  obtain ⟨c, hc, hcp, hct, hcs⟩ := exists_isPathConnected_subset p.val_mem ht
  refine ⟨val ⁻¹' c, ⟨?_, hcp.preimage_coe hcs⟩, fun q hq ↦ hts (hct hq)⟩
  rw [nhds_eq_comap]
  exact preimage_mem_comap hc

/-! ### Local compactness -/

/-- **The rational tangent disc topology is not weakly locally compact**: the point `(0, 0)` has no
compact neighbourhood. If `K` were one, its image `K'` in the Niemytzki plane would be compact and
contain `{(0, 0)} ∪ disc 0 r` for some `r > 0`; then `K' \ ({(0, 0)} ∪ disc 0 (r / 2))` would be
compact, hence closed in the Euclidean plane, but it contains the points `(t, t ^ 2 / r)`,
`0 < t < r`, which converge to `(0, 0)` in the Euclidean plane. -/
theorem not_weaklyLocallyCompactSpace : ¬WeaklyLocallyCompactSpace RationalTangentDisc := by
  intro h
  obtain ⟨K₀, hK₀, hKn₀⟩ := h.exists_compact_mem_nhds (ofRat 0)
  obtain ⟨u, hu, huK⟩ := mem_comap.1 (nhds_eq_comap (ofRat 0) ▸ hKn₀)
  have hu' : u ∈ 𝓝 (axisPt 0) := by simpa [ofRat, val] using hu
  obtain ⟨r, hr, hru⟩ := (hasBasis_nhds_axisPt 0).mem_iff.1 hu'
  set K := val '' K₀
  have hK : IsCompact K := hK₀.image continuous_val
  have hsub : insert (axisPt 0) (disc 0 r) ⊆ carrier := by
    simpa using insert_disc_subset_carrier 0 r
  have hrK : insert (axisPt 0) (disc 0 r) ⊆ K := fun p hp ↦
    ⟨⟨p, hsub hp⟩, huK (hru hp), rfl⟩
  set U := insert (axisPt 0) (disc 0 (r / 2))
  have hcl : IsClosed (toPlane '' (K \ U)) :=
    ((hK.diff (isOpen_insert_disc 0 (half_pos hr))).image Niemytzki.continuous_toPlane).isClosed
  have hmem : ((0 : ℝ), (0 : ℝ)) ∈ closure (toPlane '' (K \ U)) := by
    refine Metric.mem_closure_iff.2 fun ε hε ↦ ?_
    set t := min (ε / 2) (r / 2)
    have ht : 0 < t := lt_min (half_pos hε) (half_pos hr)
    have htε : t ≤ ε / 2 := min_le_left _ _
    have htr : t ≤ r / 2 := min_le_right _ _
    set b := t ^ 2 / r
    have hbr : b * r = t ^ 2 := div_mul_cancel₀ _ hr.ne'
    have hb : 0 < b := by positivity
    have hbt : b < t := by
      by_contra! h
      nlinarith
    have hq : 0 ≤ (t, b).2 := hb.le
    refine ⟨(t, b), ⟨Niemytzki.ofPlane (t, b), ⟨hrK (Or.inr ((ofPlane_mem_disc_iff hq).2 ?_)),
      ?_⟩, toPlane_ofPlane hq⟩, ?_⟩
    · simp only [planeDisc, mem_ofPred_eq]
      nlinarith
    · rintro (h | h)
      · have := congrArg (fun p ↦ p.toPlane.2) h
        simp [toPlane_ofPlane hq] at this
        linarith
      · rw [ofPlane_mem_disc_iff hq] at h
        simp only [planeDisc, mem_ofPred_eq] at h
        nlinarith
    · rw [Prod.dist_eq, Real.dist_eq, Real.dist_eq]
      simp only [zero_sub, abs_neg, abs_of_pos ht, abs_of_pos hb]
      exact max_lt (by linarith) (by linarith)
  rw [hcl.closure_eq] at hmem
  obtain ⟨p, ⟨-, hpU⟩, hp⟩ := hmem
  refine hpU (Or.inl (Niemytzki.toPlane_injective ?_))
  rw [hp, toPlane_axisPt]

end RationalTangentDisc

end TopologyByExample

end

end _Consolidated_012

-- Source: TopologyByExample.Spaces.RationalsPower
section _Consolidated_013

/-!
# The countable power of the rationals

The space `ℕ → ℚ` of all rational sequences with the product topology. Its row of properties
follows from the transfer theorems of the countable power; this file proves the result about it
shown on its page:

* `TopologyByExample.RationalsPower.nonempty_homeomorph_prod`: it is homeomorphic to its square.

The homeomorphism splits a sequence into its terms of even and of odd index; it works for the
countable power of any space (`TopologyByExample.RationalsPower.piNatHomeomorphProd`). The general
statement, that the countable power of any space is homeomorphic to its square and to its own
countable power, is `TopologyByExample.RationalsPower.nonempty_homeomorph_prod_and_pi`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

namespace TopologyByExample

namespace RationalsPower

/-- The countable power of any space is homeomorphic to its square: a sequence corresponds to the
pair of its terms of even index and of odd index. -/
def piNatHomeomorphProd (X : Type*) [TopologicalSpace X] : (ℕ → X) ≃ₜ (ℕ → X) × (ℕ → X) :=
  (Homeomorph.piCongrLeft (Y := fun _ ↦ X) Equiv.natSumNatEquivNat.symm).trans
    Homeomorph.sumArrowHomeomorphProdArrow

/-- The countable power of any space is homeomorphic to its own countable power, through the
pairing bijection `ℕ × ℕ ≃ ℕ`. -/
def piNatHomeomorphPiNat (X : Type*) [TopologicalSpace X] : (ℕ → X) ≃ₜ (ℕ → ℕ → X) :=
  (Homeomorph.piCongrLeft (Y := fun _ ↦ X) Nat.pairEquiv.symm).trans Homeomorph.piCurry

/-- The countable power of any space is homeomorphic to its square and to its own countable
power. -/
theorem nonempty_homeomorph_prod_and_pi (X : Type*) [TopologicalSpace X] :
    Nonempty ((ℕ → X) ≃ₜ (ℕ → X) × (ℕ → X)) ∧ Nonempty ((ℕ → X) ≃ₜ (ℕ → ℕ → X)) :=
  ⟨⟨piNatHomeomorphProd X⟩, ⟨piNatHomeomorphPiNat X⟩⟩

/-- The countable power `ℕ → ℚ` of the rationals is homeomorphic to its square. -/
theorem nonempty_homeomorph_prod : Nonempty ((ℕ → ℚ) ≃ₜ (ℕ → ℚ) × (ℕ → ℚ)) :=
  ⟨piNatHomeomorphProd ℚ⟩

end RationalsPower

end TopologyByExample

end

end _Consolidated_013
