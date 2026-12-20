/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CompactTests
public import TopologyByExample.Theorems.RadialMore
public import TopologyByExample.Theorems.GridProperties
public import TopologyByExample.Theorems.HereditaryCovering
public import TopologyByExample.Theorems.ClosedRetracts
import Mathlib.Topology.MetricSpace.HausdorffDistance

/-!
# A plane with a cocountable point on its horizontal axis

A neighbourhood of the extra point contains all but countably many points
of the horizontal axis. The transverse coordinate allows regular open
refinements without changing the topology induced on the extended axis.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Metric

namespace TopologyByExample.CocountableAxis

open RealsCocountablePoint

/-- The plane with one extra point. -/
def Space := Option (ℝ × ℝ)

/-- Inclusion of the plane. -/
def plane : ℝ × ℝ → Space := Option.some

/-- The additional point. -/
def point : Space := Option.none

/-- Inclusion of the extended horizontal axis. -/
def axis : RealsCocountablePoint → Space := Option.map (fun x ↦ (x, 0))

instance : Nonempty Space := ⟨point⟩

instance : TopologicalSpace Space :=
  coinduced plane inferInstance ⊔ coinduced axis inferInstance

private theorem open_iff {U : Set Space} :
    IsOpen U ↔ IsOpen (plane ⁻¹' U) ∧ IsOpen (axis ⁻¹' U) := by
  refine (isOpen_sup (t₁ := coinduced plane inferInstance)
    (t₂ := coinduced axis inferInstance)).trans ?_
  exact and_congr isOpen_coinduced isOpen_coinduced

private theorem cPlane : Continuous plane := continuous_def.mpr fun _ h ↦ (open_iff.mp h).1

private theorem cAxis : Continuous axis := continuous_def.mpr fun _ h ↦ (open_iff.mp h).2

private theorem basic {U : Set Space} (ho : IsOpen (plane ⁻¹' U))
    (hc : point ∈ U → ((fun x : ℝ ↦ plane (x, 0)) ⁻¹' U)ᶜ.Countable) : IsOpen U :=
  open_iff.mpr ⟨ho, RealsCocountablePoint.isOpen_iff.mpr
    ⟨ho.preimage (continuous_id.prodMk continuous_const), hc⟩⟩

private theorem emb : IsOpenEmbedding plane :=
  .of_continuous_injective_isOpenMap cPlane (Option.some_injective _) fun U ho ↦
    basic (by rw [(show Function.Injective plane from Option.some_injective _).preimage_image]
              exact ho) fun ⟨_, _, he⟩ ↦ (Option.some_ne_none _ he).elim

/-- Pseudoradiality can be tested in the plane and on the extended axis. -/
theorem pseudo : RadialMore.Pseudo Space := by
  refine ⟨fun A h ↦ isOpen_compl_iff.mp (open_iff.mpr ⟨?_, ?_⟩)⟩
  · exact (RadialMore.pseudo_seq.out _ (h.preimage cPlane)).isOpen_compl
  · exact (RadialMore.pseudo_reals.out _ (h.preimage cAxis)).isOpen_compl

/-- The second countable plane and a single point suffice for hereditary separability. -/
theorem hereditarilySeparable : HereditarilySeparableSpace Space := by
  refine hereditarilySeparableSpace_of_forall_subset_closure fun S ↦ ?_
  obtain ⟨D, hd, hD, hc⟩ := exists_countable_dense_subset (plane ⁻¹' S)
  refine ⟨plane '' D ∪ (S ∩ {point}), union_subset (image_subset_iff.mpr hD)
    inter_subset_left, (hd.image _).union ((countable_singleton _).mono inter_subset_right), ?_⟩
  intro p hp
  cases p with
  | none => exact subset_closure (.inr ⟨hp, rfl⟩)
  | some v =>
    exact closure_mono subset_union_left
      (image_closure_subset_closure_image cPlane ⟨v, hc hp, rfl⟩)

/-- The extended axis retracts from the space. -/
theorem not_weakHausdorff : ¬ WeakHausdorffSpace Space := by
  intro h
  have hi : Function.Injective axis := by
    have hl : Function.LeftInverse (Option.map Prod.fst : Space → RealsCocountablePoint)
        axis := by intro x; cases x <;> rfl
    exact hl.injective
  apply RealsCocountablePoint.not_weakHausdorff
  refine ⟨fun K _ _ _ f hf ↦ ?_⟩
  have hc := (h.out K _ (cAxis.comp hf)).preimage cAxis
  rwa [range_comp, hi.preimage_image] at hc

private def horizontal : Space → RealsCocountablePoint := Option.map Prod.fst

private def vertical : Space → ℝ := fun p ↦ Option.elim p 0 Prod.snd

private theorem cont {Z : Type} [TopologicalSpace Z] {f : Space → Z}
    (hp : Continuous (f ∘ plane)) (ha : Continuous (f ∘ axis)) : Continuous f :=
  continuous_def.mpr fun _ hu ↦ open_iff.mpr ⟨hu.preimage hp, hu.preimage ha⟩

/-- The two coordinate projections separate points, and each target is k₂-Hausdorff. -/
theorem kTwoHausdorff : CompactTests.KTwoHausdorff Space := by
  have ch : Continuous horizontal := cont (continuous_ofReal.comp continuous_fst)
    (by convert continuous_id (X := RealsCocountablePoint) using 1
        funext x; cases x <;> rfl)
  have cv : Continuous vertical := cont continuous_snd
    (by convert (continuous_const (X := RealsCocountablePoint) (y := (0 : ℝ))) using 1
        funext x; cases x <;> rfl)
  have inj (p q : Space) : horizontal p = horizontal q → vertical p = vertical q → p = q := by
    intro h k
    cases p with
    | none =>
      cases q with
      | none => rfl
      | some v => exact (ofReal_ne_infty v.1 h.symm).elim
    | some u =>
      cases q with
      | none => exact (ofReal_ne_infty u.1 h).elim
      | some v => exact congrArg plane (Prod.ext (ofReal_injective h) k)
  constructor
  intro K _ _ _ f g hf hg
  convert (CompactTests.reals_k2h.out K _ _ (ch.comp hf) (ch.comp hg)).inter
    (isClosed_eq (cv.comp hf) (cv.comp hg)) using 1
  ext z
  exact ⟨fun he ↦ ⟨congrArg horizontal he, congrArg vertical he⟩,
    fun h ↦ inj _ _ h.1 h.2⟩

private theorem at_plane {U : Set Space} {z : ℝ × ℝ} (hu : IsOpen U) (hz : plane z ∈ U) :
    ∃ V : Set Space, IsOpen V ∧ plane z ∈ V ∧ interior (closure V) ⊆ U := by
  obtain ⟨a,ha⟩ := exists_ne z.1
  have hne : z ≠ (a, 0) := fun he ↦ ha (congrArg Prod.fst he.symm)
  obtain ⟨W,hw,hc,hs⟩ := exists_mem_nhds_isClosed_subset
    (Filter.inter_mem ((hu.preimage cPlane).mem_nhds (show z ∈ plane ⁻¹' U from hz))
      (compl_singleton_mem_nhds hne))
  let V := plane '' interior W
  have htrace : plane ⁻¹' closure V ⊆ W := by
    rw [emb.isOpenMap.preimage_closure_eq_closure_preimage cPlane,
      show V = plane '' interior W from rfl, emb.injective.preimage_image]
    exact closure_minimal interior_subset hc
  refine ⟨V, emb.isOpenMap _ isOpen_interior, mem_image_of_mem _ (mem_interior_iff_mem_nhds.mpr hw),
    fun q hq ↦ ?_⟩
  cases q with
  | some v =>
    exact (hs (htrace (show v ∈ plane ⁻¹' closure V from
      (interior_subset hq : plane v ∈ closure V)))).1
  | none =>
    have hh : axis ⁻¹' interior (closure V) ∈ 𝓝 infty :=
      (isOpen_interior.preimage cAxis).mem_nhds hq
    have hd := dense_of_mem_nhds_infty hh (ofReal a)
    have hm := closure_minimal (preimage_mono interior_subset)
      (isClosed_closure.preimage cAxis) hd
    exact ((hs (htrace (show (a, 0) ∈ plane ⁻¹' closure V from hm))).2 rfl).elim

private theorem at_point {U : Set Space} (hu : IsOpen U) (hp : point ∈ U) :
    ∃ V : Set Space, IsOpen V ∧ point ∈ V ∧ interior (closure V) ⊆ U := by
  let F := (plane ⁻¹' U)ᶜ
  have hf : IsClosed F := (hu.preimage cPlane).isClosed_compl
  rcases F.eq_empty_or_nonempty with he | hn
  · refine ⟨univ, isOpen_univ, mem_univ _, fun p _ ↦ ?_⟩
    cases p with
    | none => exact hp
    | some z => exact by_contra fun h ↦ (show z ∈ F from h) |> he.subset
  let W := {z : ℝ × ℝ | 2 * |z.2| < infDist z F}
  have hw : IsOpen W :=
    isOpen_lt (continuous_const.mul continuous_snd.abs) (continuous_infDist_pt F)
  let V := insert point (plane '' W)
  have ht : plane ⁻¹' V = W := by
    ext z
    exact ⟨fun h ↦ emb.injective.mem_set_image.mp
      ((mem_insert_iff.mp h).resolve_left (Option.some_ne_none z)),
      fun h ↦ mem_insert_of_mem _ (mem_image_of_mem _ h)⟩
  have hv : IsOpen V := by
    refine basic (ht.symm ▸ hw) fun _ ↦ (((open_iff.mp hu).2).2 hp).mono ?_
    intro a ha ha'
    have h : (a, (0 : ℝ)) ∉ closure F := by
      rw [hf.closure_eq]
      exact fun h ↦ h ha'
    have hpos := (infDist_pos_iff_notMem_closure hn).mp h
    exact ha (show (a, (0 : ℝ)) ∈ plane ⁻¹' V from ht.symm ▸
      (show (a, (0 : ℝ)) ∈ W by simpa [W] using hpos))
  refine ⟨V, hv, mem_insert _ _, fun p h ↦ ?_⟩
  cases p with
  | none => exact hp
  | some z =>
    by_contra hmiss
    have hz : z ∈ F := hmiss
    have hc : closure W ⊆ {v : ℝ × ℝ | 2 * |v.2| ≤ infDist v F} :=
      closure_minimal (fun v h ↦ (show 2 * |v.2| < infDist v F from h).le)
        (isClosed_le (continuous_const.mul continuous_snd.abs) (continuous_infDist_pt F))
    have hi : z ∈ interior (closure W) := by
      have hh : z ∈ plane ⁻¹' interior (closure V) := h
      rwa [emb.isOpenMap.preimage_interior_eq_interior_preimage cPlane,
        emb.isOpenMap.preimage_closure_eq_closure_preimage cPlane, ht] at hh
    have hb : 2 * |z.2| ≤ infDist z F := hc (interior_subset hi)
    rw [infDist_zero_of_mem hz] at hb
    have hzero : z.2 = 0 := abs_eq_zero.mp (le_antisymm (by linarith) (abs_nonneg _))
    obtain ⟨r,hr,hrw⟩ := Metric.mem_nhds_iff.mp (mem_interior_iff_mem_nhds.mp hi)
    obtain ⟨t,ht0,htr⟩ := exists_between hr
    have he : dist (z.1, t) z = t := by
      simp [Prod.dist_eq, hzero, abs_of_pos ht0, ht0.le]
    have hx : 2 * |t| ≤ infDist (z.1, t) F := hc (hrw (show (z.1,t) ∈ ball z r by
      rwa [mem_ball, he]))
    have hh := hx.trans (infDist_le_dist_of_mem hz)
    rw [abs_of_pos ht0, he] at hh
    linarith

/-- The transverse direction provides a base of regular open neighbourhoods. -/
theorem semiregular : SemiregularSpace Space := by
  refine semiregularSpace_iff_isRegularOpen.mpr
    (isTopologicalBasis_of_isOpen_of_nhds (fun _ h ↦ h.isOpen) ?_)
  intro x U hx hu
  obtain ⟨V, hv, hy, hs⟩ :
      ∃ V : Set Space, IsOpen V ∧ x ∈ V ∧ interior (closure V) ⊆ U := by
    cases x with
    | none => exact at_point hu hx
    | some x => exact at_plane hu hx
  refine ⟨interior (closure V), ?_, interior_maximal subset_closure hv hy, hs⟩
  refine Subset.antisymm (interior_mono ?_) (interior_maximal subset_closure isOpen_interior)
  exact closure_minimal interior_subset isClosed_closure

end TopologyByExample.CocountableAxis
