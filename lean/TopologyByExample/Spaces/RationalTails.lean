/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AttachedLineInjective
public import TopologyByExample.Theorems.UniqueSequentialLimits
public import TopologyByExample.Theorems.SeparationMore
public import TopologyByExample.Theorems.CompactTests
import all TopologyByExample.Theorems.CompactTests
import all TopologyByExample.Theorems.CutPointExamples
import all TopologyByExample.Theorems.AttachedLineLocal
import all TopologyByExample.Theorems.UniqueSequentialLimits
import TopologyByExample.Theorems.ArcPathTools
import Mathlib.Topology.Algebra.Module.Cardinality
import Mathlib.Topology.Instances.Irrational
import Mathlib.Topology.Subpath
import Mathlib.Tactic.TypeStar

/-!
# A common endpoint for the rational lines

Attach lines to the real line and add a point at positive infinity
along the lines based at rationals. Its neighbourhoods also contain
all the lines over a dense open set. This prevents arcs to the new
point from irrational lines while allowing injective paths.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Topology Set Filter
open scoped unitInterval

namespace TopologyByExample.RationalTails

open AttachedLines

/-- The attached lines with an extra point at the rational ends. -/
inductive Space
  /-- A point on one of the lines. -/
  | pt (z : AttachedLines ℝ)
  /-- The added point. -/
  | tip

open Space

instance : TopologicalSpace Space where
  IsOpen U := IsOpen (pt ⁻¹' U) ∧ (tip ∈ U →
    (∃ W : Set ℝ, IsOpen W ∧ Dense W ∧ ∀ x ∈ W, ∀ t, pt (line x t) ∈ U) ∧
    ∀ r : ℚ, ∀ᶠ t in atTop, pt (line (r : ℝ) t) ∈ U)
  isOpen_univ := ⟨by simp, fun _ ↦ ⟨⟨univ, isOpen_univ, dense_univ, fun _ _ _ ↦ trivial⟩,
    fun _ ↦ Eventually.of_forall fun _ ↦ trivial⟩⟩
  isOpen_inter U V hu hv := by
    refine ⟨hu.1.inter hv.1, fun h ↦ ?_⟩
    obtain ⟨⟨A, ha, da, hA⟩, ta⟩ := hu.2 h.1
    obtain ⟨⟨B, hb, db, hB⟩, tb⟩ := hv.2 h.2
    exact ⟨⟨A ∩ B, ha.inter hb, da.inter_of_isOpen_left db ha,
      fun x hx t ↦ ⟨hA x hx.1 t, hB x hx.2 t⟩⟩, fun r ↦ (ta r).and (tb r)⟩
  isOpen_sUnion S hs := by
    refine ⟨?_, fun h ↦ ?_⟩
    · rw [preimage_sUnion]
      exact isOpen_biUnion fun U hu ↦ (hs U hu).1
    obtain ⟨U, hu, hm⟩ := mem_sUnion.mp h
    obtain ⟨⟨A, ha, da, hA⟩, ta⟩ := (hs U hu).2 hm
    exact ⟨⟨A, ha, da, fun x hx t ↦ subset_sUnion_of_mem hu (hA x hx t)⟩,
      fun r ↦ (ta r).mono fun _ ht ↦ subset_sUnion_of_mem hu ht⟩

instance : Nontrivial Space := ⟨tip, pt (line 0 0), by simp⟩

private theorem continuous_pt : Continuous pt := continuous_def.mpr fun _ h ↦ h.1

private theorem open_pt : IsOpenMap pt := by
  intro U hu
  refine ⟨?_, fun h ↦ ?_⟩
  · rwa [preimage_image_eq _ (show Function.Injective pt from fun _ _ h ↦ pt.inj h)]
  · obtain ⟨_, _, he⟩ := h
    cases he

private def read : Space → AttachedLines ℝ
  | pt z => z
  | tip => line 0 0

private theorem continuousAt_read (z : AttachedLines ℝ) : ContinuousAt read (pt z) := by
  refine tendsto_def.mpr fun U hu ↦ ?_
  obtain ⟨V, hs, hv, hz⟩ := mem_nhds_iff.mp hu
  refine mem_of_superset ((open_pt V hv).mem_nhds (mem_image_of_mem pt hz)) ?_
  rintro _ ⟨x, hx, rfl⟩
  exact hs hx

private def outside (K : Set ℝ) (c : ℝ) : Set Space :=
  {z | z = tip ∨ (read z).base ∉ K ∨ c < (read z).height}

private theorem open_outside {K : Set ℝ} (hk : IsClosed K) (hc : K.Countable) (c : ℝ) :
    IsOpen (outside K c) := by
  refine ⟨?_, fun _ ↦ ⟨⟨Kᶜ, hk.isOpen_compl, hc.dense_compl ℝ,
    fun _ hx _ ↦ Or.inr (Or.inl hx)⟩, fun _ ↦ (eventually_gt_atTop c).mono
      fun _ ht ↦ Or.inr (Or.inr ht)⟩⟩
  have he : pt ⁻¹' outside K c = base ⁻¹' Kᶜ ∪ height ⁻¹' Ioi c := by
    ext z
    simp [outside, read]
  rw [he]
  exact (hk.isOpen_compl.preimage continuous_base).union (isOpen_Ioi.preimage continuous_height)

private theorem not_two {u : ℕ → Space} {z : AttachedLines ℝ}
    (hu : Tendsto u atTop (𝓝 (pt z))) (ht : Tendsto u atTop (𝓝 tip)) : False := by
  have hr := (continuousAt_read z).tendsto.comp hu
  have hb := (continuous_base.tendsto z).comp hr
  have hh := (continuous_height.tendsto z).comp hr
  let K := range (base ∘ read ∘ u) ∪ {z.base}
  have hk : IsClosed K := (isCompact_range_union_singleton_of_tendsto hb).isClosed
  have hc : K.Countable := (countable_range _).union (countable_singleton _)
  have hm := ht.eventually ((open_outside hk hc (z.height + 1)).eventually_mem (Or.inl rfl))
  have hp := hu.eventually ((open_pt univ isOpen_univ).eventually_mem
    (mem_image_of_mem pt (mem_univ z)))
  obtain ⟨n, hm, hp, hn⟩ := (hm.and (hp.and (hh.eventually
    (gt_mem_nhds (lt_add_one z.height))))).exists
  rcases hm with h | h | h
  · obtain ⟨w, _, he⟩ := hp
    cases he.trans h
  · exact h (Or.inl (mem_range_self n))
  · exact (not_lt_of_ge h.le) hn

/-- Convergent sequences in the old part have a closed countable set of projected
values after adjoining their limit. The new point can avoid all bounded heights there. -/
theorem unique : UniqueSequentialLimitsSpace Space := by
  let : T2Space (AttachedLines ℝ) := AttachedLines.t2
  constructor
  intro u a b ha hb
  cases a <;> cases b
  · exact congrArg pt (tendsto_nhds_unique ((continuousAt_read _).tendsto.comp ha)
      ((continuousAt_read _).tendsto.comp hb))
  · exact (not_two ha hb).elim
  · exact (not_two hb ha).elim
  · rfl

private theorem misses_pt (p : AttachedLines ℝ) :
    pt p ∉ interior (closure (outside {p.base} (p.height + 1))) := by
  let V := outside {p.base} (p.height + 1)
  intro h
  have h' : p ∈ interior (pt ⁻¹' closure V) :=
    preimage_interior_subset_interior_preimage continuous_pt h
  rw [open_pt.preimage_closure_eq_closure_preimage continuous_pt] at h'
  have hsub : line p.base ⁻¹' (pt ⁻¹' V) ⊆ Ici (p.height + 1) := by
    rintro t (he | hn | ht)
    · cases he
    · exact (hn rfl).elim
    · exact ht.le
  exact (lt_add_one p.height).not_ge
    (closure_minimal hsub isClosed_Ici
      (trace_interior_closure p.base _ (a := p.height) h'))

private theorem misses_tip (c : ℝ) :
    tip ∉ interior (closure (pt '' (height ⁻¹' Iio c))) := by
  let V : Set Space := pt '' (height ⁻¹' Iio c)
  intro h
  have he := (show IsOpen (interior (closure V)) from isOpen_interior).2 h |>.2 0
  obtain ⟨t, ht, ht'⟩ := (he.and (eventually_gt_atTop c)).exists
  have hmem : line ((0 : ℚ) : ℝ) t ∈ closure (pt ⁻¹' V) :=
    open_pt.preimage_closure_subset_closure_preimage
      (show pt (line ((0 : ℚ) : ℝ) t) ∈ closure V from interior_subset ht)
  have hsub : pt ⁻¹' V ⊆ height ⁻¹' Iic c := by
    rintro p ⟨q, hq, he⟩
    exact pt.inj he ▸ (show q ∈ height ⁻¹' Iic c from le_of_lt hq)
  exact ht'.not_ge (closure_minimal hsub (isClosed_Iic.preimage continuous_height) hmem)

/-- Regular open sets separate the added point from every point on the lines
in both directions. -/
theorem semiHausdorff : SemiHausdorffSpace Space := by
  let : T2Space (AttachedLines ℝ) := AttachedLines.t2
  constructor
  rintro (p | _) (q | _) hn
  · obtain ⟨U, V, hu, hv, hp, hq, hd⟩ := t2_separation (show p ≠ q from
      fun h ↦ hn (congrArg pt h))
    refine ⟨_, isRegularOpen_interior_closure (pt '' U),
      interior_maximal subset_closure (open_pt U hu) (mem_image_of_mem _ hp), ?_⟩
    intro h
    obtain ⟨_, ⟨x, hx, rfl⟩, y, hy, he⟩ := mem_closure_iff.mp (interior_subset h) _
      (open_pt V hv) (mem_image_of_mem _ hq)
    exact disjoint_left.mp hd hy (pt.inj he ▸ hx)
  · refine ⟨_, isRegularOpen_interior_closure _, ?_, misses_tip (p.height + 1)⟩
    exact interior_maximal subset_closure
      (open_pt _ (isOpen_Iio.preimage continuous_height)) (mem_image_of_mem _ (lt_add_one p.height))
  · refine ⟨_, isRegularOpen_interior_closure _, ?_, misses_pt q⟩
    exact interior_maximal subset_closure (open_outside isClosed_singleton (countable_singleton _)
      _) (Or.inl rfl)
  · exact (hn rfl).elim

private theorem open_away {x : ℝ} (hx : Irrational x) :
    IsOpen {z | z = tip ∨ (read z).base ≠ x} := by
  refine ⟨?_, fun _ ↦ ⟨⟨{x}ᶜ, isOpen_compl_singleton, dense_compl_singleton _,
    fun _ hy _ ↦ Or.inr hy⟩, fun r ↦ Eventually.of_forall fun _ ↦ Or.inr (hx.ne_rat r).symm⟩⟩
  simpa [preimage, read, compl_def] using
    (isOpen_compl_singleton (x := x)).preimage (continuous_base (X := ℝ))

private theorem no_arc {x : ℝ} (hx : Irrational x) (f : I → Space)
    (hf : IsEmbedding f) (h0 : f 0 = pt (line x 0)) (h1 : f 1 = tip) : False := by
  let g := base ∘ read ∘ f
  have hne (t : I) (ht : t < 1) : f t ≠ tip := fun h ↦
    ht.ne (hf.injective (h.trans h1.symm))
  have hc (t : I) (ht : t < 1) : g t = x := by
    obtain ⟨U, hu, he⟩ := hf.isInducing.isOpen_iff.mp (isOpen_Ioi (a := t))
    have hm : tip ∈ U := h1 ▸ (show (1 : I) ∈ f ⁻¹' U from he.symm ▸ ht)
    obtain ⟨W, -, hd, hw⟩ := (hu.2 hm).1
    have hcont : ContinuousOn g (Icc 0 t) := by
      intro s hs
      have hread : ContinuousAt read (f s) := by
        cases h : f s with
        | pt z => exact continuousAt_read z
        | tip => exact (hne s (hs.2.trans_lt ht) h).elim
      exact (continuous_base.continuousAt.comp
        (hread.comp hf.continuous.continuousAt)).continuousWithinAt
    have he0 : g 0 = x := by simp [g, h0, read, line]
    by_contra h
    obtain ⟨y, hy, hyw⟩ := hd.inter_open_nonempty (uIoo (g 0) (g t)) isOpen_Ioo
      (isConnected_uIoo (show g 0 ≠ g t by rwa [he0, ne_comm])).nonempty
    obtain ⟨s, hs, rfl⟩ := intermediate_value_uIcc
      (a := 0) (b := t) (by rwa [uIcc_of_le (show (0 : I) ≤ t from bot_le)] :
        ContinuousOn g (uIcc 0 t)) (uIoo_subset_uIcc_self hy)
    rw [uIcc_of_le (show (0 : I) ≤ t from bot_le)] at hs
    apply hs.2.not_gt
    rw [← mem_Ioi, ← he]
    have hpt := hw _ hyw (read (f s)).height
    change pt (line (read (f s)).base (read (f s)).height) ∈ U at hpt
    change f s ∈ U
    cases hfs : f s with
    | pt z => rw [hfs] at hpt; exact hpt
    | tip => exact hm
  obtain ⟨s, hs, hs1⟩ := (dense_compl_singleton (1 : I)).inter_open_nonempty _
    ((open_away hx).preimage hf.continuous) ⟨1, Or.inl h1⟩
  have hlt : s < 1 := lt_of_le_of_ne le_top hs1
  exact hs.elim (hne s hlt) (fun h ↦ h (hc s hlt))

/-- No neighbourhood of the added point is arc connected. -/
theorem not_localArc : ¬ LocallyArcConnectedSpace Space := by
  intro h
  obtain ⟨V, hv, hm, -, ha⟩ := h.exists_open tip univ isOpen_univ (mem_univ _)
  obtain ⟨W, hw, hd, hp⟩ := (hv.2 hm).1
  obtain ⟨x, hx, hi⟩ := dense_irrational.inter_open_nonempty _ hw hd.nonempty
  obtain ⟨p, he⟩ := ha.exists_arc ⟨pt (line x 0), hp x hx 0⟩ ⟨tip, hm⟩
    (fun h ↦ by cases congrArg Subtype.val h)
  exact no_arc hi _ (IsEmbedding.subtypeVal.comp he)
    (congrArg Subtype.val p.source) (congrArg Subtype.val p.target)

/-! ### Joining injective paths inside an open set -/

private def Reach (V : Set Space) (x y : Space) : Prop :=
  x = y ∨ ∃ p : Path x y, Function.Injective p ∧ ∀ t, p t ∈ V

variable {V : Set Space} {x y z : Space}

private theorem Reach.symm (h : Reach V x y) : Reach V y x := by
  rcases h with rfl | ⟨p, hp, hm⟩
  · exact Or.inl rfl
  · exact Or.inr ⟨p.symm, hp.comp unitInterval.symm_bijective.injective, fun _ ↦ hm _⟩

private theorem sub_inj {p : Path x y} (hp : Function.Injective p)
    {s t : I} (h : s ≠ t) : Function.Injective (p.subpath s t) := by
  intro a b he
  have he' : Icc.convexComb s t a = Icc.convexComb s t b := hp he
  have hm := congrArg Subtype.val he'
  simp only [Icc.coe_convexComb] at hm
  have hne : (t : ℝ) - s ≠ 0 := sub_ne_zero.mpr fun e ↦ h (Subtype.ext e.symm)
  exact Subtype.ext (mul_right_cancel₀ hne (by linarith))

private theorem Reach.trans (h : Reach V x y) (h' : Reach V y z) : Reach V x z := by
  rcases h with rfl | ⟨p, hp, hm⟩
  · exact h'
  rcases h' with rfl | ⟨q, hq, hn⟩
  · exact Or.inr ⟨p, hp, hm⟩
  let D := {a : I × I | p a.1 = q a.2}
  have hd : IsClosed D := by
    apply IsSeqClosed.isClosed
    intro u a hu ht
    have he : (p ∘ Prod.fst) ∘ u = (q ∘ Prod.snd) ∘ u := funext hu
    exact unique.eq_of_tendsto (((p.continuous.comp continuous_fst).tendsto a).comp ht)
      (he.symm ▸ (((q.continuous.comp continuous_snd).tendsto a).comp ht))
  have hne : (Prod.fst '' D).Nonempty :=
    ⟨1, (1, 0), p.target.trans q.source.symm, rfl⟩
  obtain ⟨_, ⟨⟨s, t⟩, hst, rfl⟩, hmin⟩ :=
    (hd.isCompact.image continuous_fst).exists_isLeast hne
  change p s = q t at hst
  let a := (p.subpath 0 s).cast p.source.symm hst.symm
  let b := (q.subpath t 1).cast rfl q.target.symm
  have ha (u : I) : a u ∈ V := hm _
  have hb (u : I) : b u ∈ V := hn _
  by_cases h0 : 0 = s
  · have hx : x = q t := p.source.symm.trans ((congrArg p h0).trans hst)
    by_cases h1 : t = 1
    · exact Or.inl (hx.trans ((congrArg q h1).trans q.target))
    exact Or.inr ⟨b.cast hx rfl, sub_inj hq h1, hb⟩
  by_cases h1 : t = 1
  · exact Or.inr ⟨a.cast rfl (q.target.symm.trans (congrArg q h1.symm)), sub_inj hp h0, ha⟩
  have hai : Function.Injective a := sub_inj hp h0
  have hbi : Function.Injective b := sub_inj hq h1
  refine Or.inr ⟨a.trans b, injective_trans hai hbi ?_, fun u ↦ ?_⟩
  · intro u v he
    have hle : s ≤ Icc.convexComb 0 s u := hmin
      ⟨(Icc.convexComb 0 s u, Icc.convexComb t 1 v), he, rfl⟩
    exact (congrArg p (le_antisymm (Icc.convexComb_le bot_le u) hle)).trans hst
  · rw [Path.trans_apply]
    split_ifs
    · exact ha _
    · exact hb _

private theorem reach_image {A : Type*} [TopologicalSpace A] {f : A → Space}
    (hf : Continuous f) (hi : Function.Injective f) {U : Set A}
    (hu : InjectivelyPathConnectedSpace U) (hs : MapsTo f U V)
    {a b : A} (ha : a ∈ U) (hb : b ∈ U) : Reach V (f a) (f b) := by
  by_cases h : a = b
  · exact Or.inl (congrArg _ h)
  obtain ⟨p, hp⟩ := hu.exists_injective_path ⟨a, ha⟩ ⟨b, hb⟩
    (fun he ↦ h (congrArg Subtype.val he))
  exact Or.inr ⟨p.map (hf.comp continuous_subtypeVal),
    hi.comp (Subtype.val_injective.comp hp), fun t ↦ hs (p t).property⟩

private theorem connected_of_reach (h : ∀ x ∈ V, Reach V x tip) :
    InjectivelyPathConnectedSpace V := by
  refine ⟨fun ⟨x, hx⟩ ⟨y, hy⟩ hxy ↦ ?_⟩
  obtain ⟨p, hp, hm⟩ := ((h x hx).trans (h y hy).symm).resolve_left
    (fun he ↦ hxy (Subtype.ext he))
  exact ⟨⟨⟨fun t ↦ ⟨p t, hm t⟩, p.continuous.subtype_mk hm⟩,
    Subtype.ext p.source, Subtype.ext p.target⟩, fun _ _ he ↦ hp (congrArg Subtype.val he)⟩

private theorem tail_reaches (r : ℚ) (c : ℝ) (hv : tip ∈ V)
    (h : ∀ t ≥ c, pt (line (r : ℝ) t) ∈ V) : Reach V (pt (line (r : ℝ) c)) tip := by
  let f : I → ℝ := fun t ↦ (1 - (t : ℝ))⁻¹ + (c - 1)
  let a := pt ∘ line (r : ℝ)
  let g : I → Space := fun t ↦ if t = 1 then tip else a (f t)
  have hpos (t : I) (ht : t ≠ 1) : 0 < 1 - (t : ℝ) :=
    sub_pos.mpr (lt_of_le_of_ne t.property.2 (fun he ↦ ht (Subtype.ext he)))
  have h1 : g 1 = tip := ite_eq_left rfl
  have hc : Continuous g := by
    apply continuous_iff_continuousAt.mpr
    intro t
    by_cases ht : t = 1
    · subst t
      apply continuousWithinAt_compl_self.mp
      have hf : Tendsto f (𝓝[≠] (1 : I)) atTop := by
        apply tendsto_atTop_add_const_right
        apply tendsto_inv_nhdsGT_zero.comp (f := fun t : I ↦ 1 - (t : ℝ))
        apply tendsto_nhdsWithin_iff.mpr
        refine ⟨?_, eventually_mem_nhdsWithin.mono fun t ht ↦ hpos t ht⟩
        have hv : Continuous (fun t : I ↦ 1 - (t : ℝ)) :=
          continuous_const.sub continuous_subtypeVal
        simpa using ((hv.tendsto 1).mono_left (nhdsWithin_le_nhds (s := {1}ᶜ)))
      have ha : Tendsto a atTop (𝓝 tip) := tendsto_nhds.mpr fun U hu hm ↦ (hu.2 hm).2 r
      unfold ContinuousWithinAt
      rw [h1]
      exact (ha.comp hf).congr' (eventually_mem_nhdsWithin.mono fun s hs ↦
        (ite_eq_right (show s ≠ 1 from hs)).symm)
    have hf : ContinuousAt f t :=
      ((continuousAt_const.sub continuous_subtypeVal.continuousAt).inv₀
        (hpos t ht).ne').add continuousAt_const
    exact ((continuous_pt.comp (continuous_line _)).continuousAt.comp hf).congr_of_eventuallyEq
      ((isOpen_compl_singleton.eventually_mem ht).mono fun s hs ↦ ite_eq_right hs)
  have hi : Function.Injective g := by
    intro s t he
    simp only [g, a, Function.comp_apply] at he
    split_ifs at he with hs ht ht
    · exact hs.trans ht.symm
    have hf : f s = f t := congrArg height (pt.inj he)
    exact Subtype.ext (sub_right_inj.mp (inv_injective (add_right_cancel hf)))
  have h0 : g 0 = pt (line (r : ℝ) c) := by simp [g, a, f, show 1 + (c - 1) = c by ring]
  refine Or.inr ⟨⟨⟨g, hc⟩, h0, h1⟩, hi, fun t ↦ ?_⟩
  change g t ∈ V
  by_cases ht : t = 1
  · exact ht ▸ h1.symm ▸ hv
  rw [show g t = a (f t) from ite_eq_right ht]
  apply h
  have := (one_le_inv₀ (hpos t ht)).mpr (sub_le_self _ t.property.1)
  unfold f
  linarith

private theorem over_reaches {W : Set ℝ} (ho : IsOpen W) (hv : tip ∈ V)
    (h : ∀ x ∈ W, ∀ t, pt (line x t) ∈ V) {x : ℝ} (hx : x ∈ W) (t : ℝ) :
    Reach V (pt (line x t)) tip := by
  obtain ⟨ε, he, hs⟩ := Metric.isOpen_iff.mp ho x hx
  have hxb : x ∈ Metric.ball x ε := Metric.mem_ball_self he
  obtain ⟨_, hr, r, rfl⟩ := Rat.denseRange_cast.inter_open_nonempty _
    Metric.isOpen_ball ⟨x, hxb⟩
  have ha : Reach V (pt (line x t)) (pt (line x 0)) :=
    reach_image (continuous_pt.comp (continuous_line x))
      (fun _ _ e ↦ congrArg height (pt.inj e)) (injectivelyPathConnectedSpace_of_convex
        (convex_univ (𝕜 := ℝ))) (fun u _ ↦ h x hx u) (mem_univ t) (mem_univ 0)
  have hb : Reach V (pt (line x 0)) (pt (line (r : ℝ) 0)) :=
    reach_image (continuous_pt.comp continuous_zeroSection)
      (fun _ _ e ↦ congrArg base (pt.inj e))
      (injectivelyPathConnectedSpace_of_convex (convex_ball x ε))
      (fun u hu ↦ h u (hs hu) 0) hxb hr
  exact ha.trans (hb.trans (tail_reaches r 0 hv (fun u _ ↦ h r (hs hr) u)))

/-- A neighbourhood basis at the added point is given by whole lines over
a dense open set together with positive tails of all the rational lines. -/
theorem locallyInjective : LocallyInjectivelyPathConnectedSpace Space := by
  constructor
  rintro (p | _) U hu hm
  · let : LocallyInjectivelyPathConnectedSpace ℝ :=
      locallyInjectivelyPathConnectedSpace_of_normedSpace
    obtain ⟨V, hv, hp, hs, hc⟩ := (AttachedLines.locallyInjective (X := ℝ)).exists_open
      p (pt ⁻¹' U) hu.1 hm
    exact ⟨pt '' V, open_pt _ hv, mem_image_of_mem _ hp, image_subset_iff.mpr hs,
      injectivelyPathConnectedSpace_image continuous_pt (fun _ _ h ↦ pt.inj h) _⟩
  obtain ⟨⟨W, ho, hd, hw⟩, ht⟩ := hu.2 hm
  have hc (r : ℚ) : ∃ c : ℝ, 0 < c ∧ ∀ t > c, pt (line (r : ℝ) t) ∈ U := by
    obtain ⟨c, hc⟩ := eventually_atTop.1 (ht r)
    exact ⟨max c 1, zero_lt_one.trans_le (le_max_right ..),
      fun t h ↦ hc t ((le_max_left ..).trans h.le)⟩
  choose c hc htail using hc
  let B := (base ⁻¹' W) ∪ ⋃ r : ℚ, line (r : ℝ) '' Ioi (c r)
  let V := insert tip (pt '' B)
  have hv : tip ∈ V := mem_insert _ _
  have ha (x : ℝ) (hx : x ∈ W) (t : ℝ) : pt (line x t) ∈ V :=
    Or.inr (mem_image_of_mem _ (Or.inl hx))
  have hb (r : ℚ) (t : ℝ) (ht : c r < t) : pt (line (r : ℝ) t) ∈ V :=
    Or.inr (mem_image_of_mem _ (Or.inr (mem_iUnion.mpr ⟨r, mem_image_of_mem _ ht⟩)))
  refine ⟨V, ⟨?_, fun _ ↦ ⟨⟨W, ho, hd, ha⟩,
    fun r ↦ (eventually_gt_atTop (c r)).mono (hb r)⟩⟩, hv, ?_, connected_of_reach ?_⟩
  · have he : pt ⁻¹' V = B := by ext; simp [V]
    rw [he]
    exact (ho.preimage continuous_base).union (isOpen_iUnion fun r ↦
      open_line_image _ isOpen_Ioi fun h ↦ (hc r).not_gt h)
  · rintro _ (rfl | ⟨z, hz | hz, rfl⟩)
    · exact hm
    · exact hw z.base hz z.height
    obtain ⟨r, t, ht, rfl⟩ := mem_iUnion.mp hz
    exact htail r t ht
  · rintro _ (rfl | ⟨z, hz | hz, rfl⟩)
    · exact Or.inl rfl
    · exact over_reaches ho hv ha (x := z.base) hz z.height
    obtain ⟨r, t, ht, rfl⟩ := mem_iUnion.mp hz
    exact tail_reaches r t hv (fun u hu ↦ hb r u (lt_of_lt_of_le ht hu))

/-! ### Coincidences on compact Hausdorff test spaces -/

private theorem closed_countable_image {D : Set (AttachedLines ℝ)}
    (hd : IsCompact D) (hc : D.Countable) : IsClosed (pt '' D) := by
  let : T2Space (AttachedLines ℝ) := AttachedLines.t2
  apply isOpen_compl_iff.mp
  refine ⟨?_, fun _ ↦ ?_⟩
  · rw [preimage_compl, preimage_image_eq _ (show Function.Injective pt from
      fun _ _ h ↦ pt.inj h)]
    exact hd.isClosed.isOpen_compl
  obtain ⟨c, h⟩ := (hd.image continuous_height).bddAbove
  refine ⟨⟨(base '' D)ᶜ, (hd.image continuous_base).isClosed.isOpen_compl,
    (hc.image base).dense_compl ℝ, fun x hx t ↦ ?_⟩, fun r ↦
      (eventually_gt_atTop c).mono fun t ht ↦ ?_⟩
  · rintro ⟨z, hz, he⟩
    exact hx ⟨z, hz, congrArg base (pt.inj he)⟩
  · rintro ⟨z, hz, he⟩
    exact ht.not_ge (h ⟨z, hz, congrArg height (pt.inj he)⟩)

private theorem closed_trace {K : Set Space} (hk : IsCompact K) :
    IsClosed (pt ⁻¹' K) := by
  let : T2Space (AttachedLines ℝ) := AttachedLines.t2
  have hs : IsSeqClosed (pt ⁻¹' K) := by
    intro u x hu hx
    let D := insert x (range u)
    have hc : IsClosed (pt '' D) :=
      closed_countable_image hx.isCompact_insert_range ((countable_range u).insert x)
    have he : IsEmbedding pt := (IsOpenEmbedding.of_continuous_injective_isOpenMap
      continuous_pt (fun _ _ h ↦ pt.inj h) open_pt).isEmbedding
    have hd : IsCompact (pt ⁻¹' K ∩ D) := by
      apply he.isCompact_iff.mpr
      rw [image_preimage_inter]
      exact hk.inter_right hc
    exact (hd.isClosed.mem_of_tendsto hx
      (.of_forall fun n ↦ ⟨hu n, Or.inr (mem_range_self n)⟩)).1
  apply isOpen_compl_iff.mp
  rw [open_iff, preimage_compl]
  refine ⟨(hs.preimage continuous_zeroSection.seqContinuous).isClosed.isOpen_compl, fun x ↦ ?_⟩
  rw [preimage_compl]
  exact (hs.preimage (continuous_line x).seqContinuous).isClosed.isOpen_compl

open CompactTests in
/-- Compact sets have closed traces on the attached lines. This suffices
to close the coincidence set of any two maps from a compact Hausdorff space. -/
theorem kTwoHausdorff : KTwoHausdorff Space := by
  let : SemiHausdorffSpace Space := semiHausdorff
  let : T1Space Space := SemiHausdorffSpace.t1
  have h (x : AttachedLines ℝ) (y : Space) (hne : y ≠ pt x) : Avoids (pt x) y := by
    refine ⟨_, compl_singleton_mem_nhds hne, fun K hk hs ↦ ?_⟩
    intro hm
    have ht : x ∈ closure (pt ⁻¹' K) := open_pt.preimage_closure_subset_closure_preimage hm
    exact hs ((closed_trace hk).closure_subset_iff.mpr Subset.rfl ht) rfl
  apply k2h_of_avoids
  rintro (x | _) (y | _) hne
  · exact Or.inl (h x _ hne.symm)
  · exact Or.inl (h x _ hne.symm)
  · exact Or.inr (h y _ hne)
  · exact (hne rfl).elim

end TopologyByExample.RationalTails
