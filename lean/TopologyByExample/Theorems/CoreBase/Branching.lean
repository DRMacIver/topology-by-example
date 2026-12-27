/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CoreBase.Marks
import Mathlib.NumberTheory.Real.Irrational
import Mathlib.Topology.Order.IntermediateValue
import Mathlib.Tactic.NormNum

/-!
# Live successors and active marks

Off the whisker one can vary the grid point without changing any other
coordinate. Thus even the extra points have incomparable live successors
and infinitely many predecessors. Near time zero the predecessors of any
mark form an infinite supply of active marks.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology TopologicalSpace ContinuousMap

namespace TopologyByExample.CoreBase

/-! ## Punctures and cut points of the base

Where the fibre is reduced to one point, deleting it disconnects the
space. Without a reduced fibre we clip a grid coordinate to obtain a
connected dense subset of each puncture.
-/

section

namespace Space

variable {F : Type} {v : F × Grid} {P C Q : Bool}

/-- The fibre at any time in the whisker consists of just one point. -/
theorem whisker_unique (hQ : Q = true) {x y : Space v P C Q}
    (hx : 3 < x.time) (hy : x.time = y.time) : x = y := by
  have hy' : 3 < y.time := hx.trans_eq hy
  exact eq_of_coords hy ((x.whisker hQ hx).trans (y.whisker hQ hy').symm)
    ((x.ordinary_tag (lt_trans (by norm_num) hx).ne').trans
      (y.ordinary_tag (lt_trans (by norm_num) hy').ne').symm)

variable [TopologicalSpace F]

/-- An irrational time in the whisker gives a cut away from the marks. -/
theorem cut (hQ : Q = true) :
    ∃ x ∉ marks v P C Q, ¬ IsPreconnected ({x}ᶜ : Set (Space v P C Q)) := by
  obtain ⟨t, hi, h3, h4⟩ := exists_irrational_btwn (by norm_num : (3 : ℝ) < 4)
  have h0 : 0 < t := lt_trans (by norm_num) h3
  let x := axis v C Q t (P := P) ⟨h0.le, fun _ ↦ h4.le⟩
  let a := axis v C Q 0 (P := P) zero_allowed
  let b := axis v C Q 4 (P := P) ⟨by norm_num, fun _ ↦ le_rfl⟩
  refine ⟨x, hi, fun hc ↦ ?_⟩
  have ha : a ∈ ({x}ᶜ : Set (Space v P C Q)) := fun e ↦ h0.ne (congrArg time e)
  have hb : b ∈ ({x}ᶜ : Set (Space v P C Q)) := fun e ↦ h4.ne' (congrArg time e)
  obtain ⟨y, hy, he⟩ := hc.intermediate_value ha hb continuous_time.continuousOn
    (show t ∈ Icc a.time b.time from ⟨h0.le, h4.le⟩)
  exact hy (whisker_unique hQ (x := x) h3 he.symm).symm

private def clip (x : Space v P C Q) (hQ : Q = false) :
    C(Space v P C Q, Space v P C Q) where
  toFun y :=
    ⟨(y.time, (y.vertex.1, Grid.cap x.vertex.2 y.vertex.2), y.tag),
      y.allowed, fun e ↦ by simp [hQ] at e, y.extra⟩
  continuous_toFun :=
    (continuous_time.prodMk ((continuous_vertex.fst.prodMk
      ((Grid.cap x.vertex.2).continuous.comp continuous_vertex.snd)).prodMk
        continuous_tag)).subtype_mk _

/-- Without the whisker each puncture is connected and dense. -/
theorem puncture [ConnectedSpace (Space v P C Q)] (hQ : Q = false)
    (x : Space v P C Q) :
    IsPreconnected ({x}ᶜ : Set (Space v P C Q)) ∧ Dense ({x}ᶜ : Set (Space v P C Q)) := by
  let f := clip x hQ
  have hs : range f ⊆ {x}ᶜ := by
    rintro _ ⟨y, rfl⟩ e
    exact Grid.cap_ne x.vertex.2 y.vertex.2
      (congrArg (fun z : Space v P C Q ↦ z.vertex.2) e)
  have hd : Dense (range f) := by
    intro y
    have hr : f y ⤳ y := spec.mpr ⟨rfl, specializes_rfl.prod (Grid.cap_spec _ _), id⟩
    exact hr.mem_closed isClosed_closure (subset_closure (mem_range_self y))
  exact ⟨(isPreconnected_range f.continuous).subset_closure hs (fun y _ ↦ hd y), hd.mono hs⟩

end Space

end

namespace Space

variable {F : Type} {v : F × Grid} {P C Q : Bool}

private def regrid (x : Space v P C Q) (h : ¬(Q = true ∧ 3 < x.time)) (g : Grid) :
    Space v P C Q :=
  ⟨(x.time, (x.vertex.1, g), x.tag), x.allowed, fun hQ h3 ↦ (h ⟨hQ, h3⟩).elim, x.extra⟩

private theorem regrid_injective (x : Space v P C Q) (h : ¬(Q = true ∧ 3 < x.time)) :
    Injective (regrid x h) :=
  fun _ _ he ↦ congrArg (fun z : Space v P C Q ↦ z.vertex.2) he

/-- Activity is automatic near zero and can be extended to all marks. -/
def active (v : F × Grid) (P C Q N : Bool) : Set (marks v P C Q) :=
  {d | N = true ∨ d.val.time < 1}

variable {N : Bool}

/-- When requested all marks are active. -/
theorem active_all (hN : N = true) : active v P C Q N = univ :=
  eq_univ_of_forall fun _ ↦ Or.inl hN

variable [TopologicalSpace F]

private theorem regrid_spec (x : Space v P C Q) (h : ¬(Q = true ∧ 3 < x.time))
    {g k : Grid} : regrid x h g ⤳ regrid x h k ↔ g ⤳ k :=
  ⟨fun hs ↦ (spec.mp hs).2.1.snd, fun hg ↦ spec.mpr ⟨rfl, specializes_rfl.prod hg, id⟩⟩

private theorem regrid_live (x : Space v P C Q) (h : ¬(Q = true ∧ 3 < x.time))
    (g : Grid) : Live (regrid x h g) := by
  obtain ⟨f, e, hf⟩ := Grid.live g
  exact ⟨regrid x h ∘ f, congrArg (regrid x h) e, fun i ↦
    ⟨(regrid_spec x h).mpr (hf i).1, (regrid_injective x h).ne (hf i).2⟩⟩

/-- Every point of the base has no strict successor or has two incomparable
successors that start infinite strict specialization chains. -/
theorem branching (x : Space v P C Q) : (∀ y, x ⤳ y → x = y) ∨ Rich x := by
  by_cases h : Q = true ∧ 3 < x.time
  · exact Or.inl fun _ hs ↦ whisker_unique h.1 h.2 (spec_time hs)
  obtain ⟨y, z, hy, hz, hyz, hzy, _, _⟩ := Grid.rich x.vertex.2
  exact Or.inr ⟨regrid x h y, regrid x h z, (regrid_spec x h).mpr hy,
    (regrid_spec x h).mpr hz, mt (regrid_spec x h).mp hyz,
    mt (regrid_spec x h).mp hzy, regrid_live _ _ _, regrid_live _ _ _⟩

/-- Every nonempty open part of the region below time one contains
infinitely many active marks. -/
theorem active_many : ∃ U : Set (Space v P C Q), IsOpen U ∧ U.Nonempty ∧
    ∀ V : Set (Space v P C Q), IsOpen V → V.Nonempty → V ⊆ U →
    {d : marks v P C Q | d.val ∈ V ∧ d ∈ active v P C Q N}.Infinite := by
  refine ⟨time ⁻¹' Iio 1, isOpen_Iio.preimage continuous_time,
    ⟨axis v C Q 0 zero_allowed, zero_lt_one⟩, ?_⟩
  intro V hv hn hs
  obtain ⟨x, hx, hd⟩ := dense_marks.inter_open_nonempty _ hv hn
  have ht : x.time < 1 := hs hx
  have he : ¬(Q = true ∧ 3 < x.time) :=
    fun h ↦ (lt_trans h.2 ht).not_ge (by norm_num)
  obtain ⟨g, hg, hl⟩ := Grid.lower x.vertex.2
  let f : ℕ → marks v P C Q := fun n ↦ ⟨regrid x he (g n), hd⟩
  have hf : Injective f :=
    fun _ _ e ↦ hg (regrid_injective x he (congrArg Subtype.val e))
  refine (infinite_range_of_injective hf).mono ?_
  rintro _ ⟨n, rfl⟩
  exact ⟨((regrid_spec x he).mpr (hl n)).mem_open hv hx, Or.inr ht⟩

/-- If activity is restricted to marks below one, there is a nonempty
open set in a compact subspace missing them. -/
theorem inactive [AlexandrovDiscrete F] (hN : N = false) :
    ∃ K U : Set (Space v P C Q), IsCompact K ∧ IsOpen U ∧ U.Nonempty ∧ U ⊆ K ∧
      ∀ d : marks v P C Q, d.val ∈ U → d ∉ active v P C Q N := by
  let L := Icc (1 : ℝ) 3 ×ˢ (nhdsKer {v} ×ˢ ({False} : Set Prop))
  let K : Set (Space v P C Q) := Subtype.val ⁻¹' L
  let U : Set (Space v P C Q) := time ⁻¹' Ioo 1 3 ∩ vertex ⁻¹' nhdsKer {v}
  refine ⟨K, U, ?_, (isOpen_Ioo.preimage continuous_time).inter
    (isOpen_nhdsKer.preimage continuous_vertex), ?_, ?_, ?_⟩
  · have hs : L ⊆ range (Subtype.val : Space v P C Q → _) := by
      rintro ⟨t, w, u⟩ ⟨⟨h1, h3⟩, _, hu : u = False⟩
      subst u
      exact ⟨⟨(t, w, False), ⟨zero_le_one.trans h1, fun _ ↦ h3.trans (by norm_num)⟩,
        fun _ ht ↦ (ht.not_ge h3).elim, False.elim⟩, rfl⟩
    unfold K
    rw [Subtype.isCompact_iff, image_preimage_eq_of_subset hs]
    exact isCompact_Icc.prod (isCompact_singleton.nhdsKer.prod isCompact_singleton)
  · exact ⟨axis v C Q 2 ⟨by norm_num, fun _ ↦ by norm_num⟩,
      ⟨by norm_num [time, axis, ordinary], by norm_num [time, axis, ordinary]⟩,
      subset_nhdsKer (mem_singleton v)⟩
  · rintro x ⟨⟨h1, h3⟩, hv⟩
    exact ⟨⟨h1.le, h3.le⟩, hv, x.ordinary_tag (zero_lt_one.trans h1).ne'⟩
  · intro d hd ha
    exact ha.elim (fun he ↦ by simp [hN] at he) (not_lt.mpr hd.1.1.le)

end Space

end TopologyByExample.CoreBase
