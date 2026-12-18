/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import Mathlib.Analysis.Complex.Tietze
public import Mathlib.Analysis.Convex.Topology
public import Mathlib.Analysis.SpecialFunctions.Complex.Circle
public import Mathlib.Topology.Instances.AddCircle.Real
public import TopologyByExample.OpenProblems.Resolved.Helpers.IllanesContinuum
public import TopologyByExample.OpenProblems.Resolved.Helpers.JonesTContinuous
public import Mathlib.Topology.Sets.VietorisTopology
import Mathlib.Analysis.InnerProductSpace.Basic
import Mathlib.LinearAlgebra.Complex.FiniteDimensional
import Mathlib.Topology.MetricSpace.Closeds

/-!
# Consolidated module `TopologyByExample.OpenProblems.Resolved.Helpers.KnasterHyperspace`

Consolidated from 3 open-problem solution module(s).

This file was consolidated by Antigravity (Google's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: KnasterHyperspace/CircleArcs.lean
section _Consolidated_001

/-!
# The hyperspace of subcontinua of a circle

A proper subcontinuum is an oriented closed arc. Its initial point and length parametrize the
hyperspace, with all full turns identified. This gives a closed disk and a relative extension
theorem for circle-valued hyperspace coordinates.

This file was written by Codex (OpenAI) under the direction of Evgenii Pavlov.
-/

@[expose] public section

open Set Topology
open TopologyByExample.OpenProblems
open TopologyByExample.OpenProblems.Solutions.JonesTContinuous
namespace TopologyByExample.OpenProblems.Solutions.Knaster54
/-- The additive circle with circumference one, with angles measured in turns. -/
abbrev C := UnitAddCircle
/-- The image of the closed interval from `a` to `b` under the quotient map to the circle. -/
def arc (a b : ℝ) : Set C := ((↑) : ℝ → C) '' Icc a b

theorem proper_arc (K : SubcontinuaHyperspace C) (hk : K.val.val ≠ univ) :
    ∃ a b : ℝ, a ≤ b ∧ b < a + 1 ∧ K.val.val = arc a b := by
  obtain ⟨p, hp⟩ := show ∃ p, p ∉ K.val.val from by simpa only [ne_eq, eq_univ_iff_forall,
      not_forall] using hk
  induction p using QuotientAddGroup.induction_on with | _ p =>
  let e := AddCircle.equivIco (1 : ℝ) p
  let g : C → ℝ := fun x => (e x).val
  have hg : ContinuousOn g K.val.val := by
    intro x hx
    exact (continuous_subtypeVal.continuousAt.comp (AddCircle.continuousAt_equivIco 1 p
      (show x ≠ (p : C) from fun he => hp (he ▸ hx)))).continuousWithinAt
  let L := g '' K.val.val
  have hlc : IsCompact L := K.property.1.image_of_continuousOn hg
  have hln : IsConnected L := K.property.2.image _ hg
  have hint : L = Icc (sInf L) (sSup L) := eq_Icc_of_connected_compact hln hlc
  have hmin := hlc.sInf_mem hln.nonempty
  have hmax := hlc.sSup_mem hln.nonempty
  have ord : sInf L ≤ sSup L := le_csSup hlc.bddAbove hmin
  have bound (t : ℝ) (ht : t ∈ L) : p ≤ t ∧ t < p + 1 := by
    obtain ⟨x, _, rfl⟩ := ht
    exact (e x).property
  refine ⟨_, _, ord, by linarith [(bound _ hmin).1, (bound _ hmax).2], ?_⟩
  rw [arc, ← hint]
  ext x
  constructor
  · intro hx
    exact ⟨g x, ⟨x, hx, rfl⟩, e.symm_apply_apply x⟩
  · rintro ⟨_, ⟨y, hy, rfl⟩, he⟩
    exact he ▸ ((show ((g y : ℝ) : C) = y from e.symm_apply_apply y).symm ▸ hy)

theorem arc_injective_on {a b : ℝ} (hb : b < a + 1) :
    InjOn ((↑) : ℝ → C) (Icc a b) := by
  intro x hx y hy heq
  exact (AddCircle.coe_eq_coe_iff_of_mem_Ico ⟨hx.1, hx.2.trans_lt hb⟩
    ⟨hy.1, hy.2.trans_lt hb⟩).mp heq

theorem forbidden {a b s : ℝ} (hb : b < s) (hs : s < a + 1) (ha : a ≤ b) :
    (s : C) ∉ arc a b := by
  rintro ⟨t, ht, he⟩
  have := (AddCircle.coe_eq_coe_iff_of_mem_Ico ⟨ht.1, by linarith [ht.2]⟩
    ⟨by linarith, hs⟩).mp he
  linarith [ht.2]

/-- Even with singleton arcs, the oriented start and the length of a proper
arc are unique. With a full turn only the length is determined. -/
theorem arc_unique {a b c d : ℝ} (hab : a ≤ b) (hcd : c ≤ d) (hlen : b < a + 1)
    (he : arc a b = arc c d) : (a : C) = (c : C) ∧ b - a = d - c := by
  have hc : (c : C) ∈ arc a b := he ▸ mem_image_of_mem _ (left_mem_Icc.mpr hcd)
  obtain ⟨t, ht, htc⟩ := hc
  let e := t + (d - c)
  have shift : arc t e = arc c d := by
    ext q
    constructor
    · rintro ⟨s, hs, rfl⟩
      refine ⟨c + (s - t), ⟨by linarith [hs.1], by dsimp [e] at hs; linarith [hs.2]⟩, ?_⟩
      simp only [QuotientAddGroup.mk_add, QuotientAddGroup.mk_sub, ← htc]
      abel
    · rintro ⟨s, hs, rfl⟩
      refine ⟨t + (s - c), ⟨by linarith [hs.1], by dsimp [e]; linarith [hs.2]⟩, ?_⟩
      simp only [QuotientAddGroup.mk_add, QuotientAddGroup.mk_sub, htc]
      abel
  have eq := he.trans shift.symm
  have hte : t ≤ e := by dsimp [e]; linarith
  have heb : e ≤ b := by
    by_contra! h
    obtain ⟨s, hs, hs'⟩ := exists_between (lt_min h hlen)
    have hm : (s : C) ∈ arc t e :=
      mem_image_of_mem _ ⟨ht.2.trans hs.le, (lt_min_iff.mp hs').1.le⟩
    exact forbidden hs (lt_min_iff.mp hs').2 hab (eq.symm ▸ hm)
  have inj := arc_injective_on hlen
  have hmem (x : ℝ) (hx : x ∈ Icc a b) : x ∈ Icc t e := by
    obtain ⟨y, hy, heq⟩ := eq ▸ (show (x : C) ∈ arc a b from ⟨x, hx, rfl⟩)
    exact inj ⟨ht.1.trans hy.1, hy.2.trans heb⟩ hx heq ▸ hy
  have hat := le_antisymm (hmem a ⟨le_rfl, hab⟩).1 ht.1
  have hbe := le_antisymm (hmem b ⟨hab, le_rfl⟩).2 heb
  exact ⟨hat ▸ htc, by dsimp [e] at hbe; linarith⟩
noncomputable section
open scoped unitInterval
/-- A starting point on the circle and the length of an oriented arc, measured in turns. -/
abbrev Params := C × unitInterval
/-- The point reached after traversing the fraction `s` of the oriented arc with parameters `v`.
-/
def atAngle (v : Params) (s : unitInterval) : C := v.1 + (((v.2 : ℝ) * (s : ℝ) : ℝ) : C)
theorem atAngle_cont : Continuous (Function.uncurry atAngle) := by
  exact continuous_fst.fst.add ((AddCircle.continuous_mk' 1).comp
    ((continuous_subtypeVal.comp continuous_fst.snd).mul
        (continuous_subtypeVal.comp continuous_snd)))

/-- The subcontinuum traced out by an oriented arc, including singletons and the whole circle.
-/
def param (v : Params) : SubcontinuaHyperspace C :=
  let hc : Continuous (atAngle v) := atAngle_cont.comp (continuous_const.prodMk continuous_id)
  let K := range (atAngle v)
  let hk : IsCompact K := isCompact_range hc
  ⟨⟨K, hk.isClosed, Set.range_nonempty _⟩, hk, isConnected_range hc⟩

theorem param_cont : Continuous param := by
  apply Continuous.subtype_mk
  apply continuous_vietoris_iff.mpr
  constructor <;> intro U hU
  · have h1 := isClosedMap_fst_of_compactSpace _
      (hU.isClosed_compl.preimage atAngle_cont)
    convert h1.isOpen_compl using 1
    ext v
    change range (atAngle v) ⊆ U ↔ v ∉ Prod.fst '' ((Function.uncurry atAngle) ⁻¹' Uᶜ)
    simp only [range_subset_iff, Subtype.forall, mem_Icc, forall_and_index, preimage_compl,
        mem_image, mem_compl_iff, mem_preimage, Function.uncurry, Prod.exists, exists_and_right,
        Subtype.exists, exists_eq_right, not_exists, not_not]
  · have h1 := isOpenMap_fst _ (hU.preimage atAngle_cont)
    convert h1 using 1
    ext v
    change (range (atAngle v) ∩ U).Nonempty ↔ v ∈ Prod.fst '' ((Function.uncurry atAngle) ⁻¹' U)
    constructor
    · rintro ⟨_, ⟨s, rfl⟩, hs⟩
      exact ⟨(v, s), hs, rfl⟩
    · rintro ⟨⟨_, s⟩, hs, rfl⟩
      exact ⟨_, mem_range_self s, hs⟩

theorem param_val (a : ℝ) (s : unitInterval) :
    (param ((a : C), s)).val.val = arc a (a + s) := by
  ext x
  constructor
  · rintro ⟨u, rfl⟩
    exact ⟨a + s * u, ⟨by nlinarith [s.property.1, u.property.1],
        by nlinarith [s.property.1, u.property.2]⟩, rfl⟩
  · rintro ⟨t, ht, rfl⟩
    by_cases hs : (s : ℝ) = 0
    · have := ht.2; have := ht.1; obtain rfl : t = a := by linarith
      exact ⟨0, by simp [atAngle]⟩
    have hp : 0 < (s : ℝ) := lt_of_le_of_ne s.property.1 (Ne.symm hs)
    let u : unitInterval := ⟨(t - a) / s, div_nonneg (sub_nonneg.mpr ht.1) hp.le,
      (div_le_one hp).2 (by linarith [ht.2])⟩
    refine ⟨u, ?_⟩
    change ((a + (s : ℝ) * ((t - a) / s) : ℝ) : C) = (t : C)
    congr 1
    field_simp
    ring

theorem param_full (a : ℝ) : (param ((a : C), 1)).val.val = univ := by
  rw [param_val]
  apply eq_univ_of_univ_subset
  rw [← AddCircle.coe_image_Ico_eq (1 : ℝ) a]
  exact image_mono Ico_subset_Icc_self

theorem param_surj : Function.Surjective param := by
  intro K
  by_cases hk : K.val.val = univ
  · exact ⟨((0 : ℝ), 1), Subtype.ext (Subtype.ext ((param_full 0).trans hk.symm))⟩
  obtain ⟨a, b, hab, hlen, he⟩ := proper_arc K hk
  refine ⟨((a : C), ⟨b - a, by constructor <;> linarith⟩), Subtype.ext (Subtype.ext ?_)⟩
  rw [param_val, he]
  congr 1
  change a + (b - a) = b
  ring

theorem param_fibers (p q : Params) :
    param p = param q ↔ p = q ∨ (p.2 = 1 ∧ q.2 = 1) := by
  obtain ⟨p, s⟩ := p
  obtain ⟨q, t⟩ := q
  induction p using QuotientAddGroup.induction_on with | _ a =>
  induction q using QuotientAddGroup.induction_on with | _ b =>
  constructor
  · intro he
    have he' := congrArg (fun K : SubcontinuaHyperspace C => K.val.val) he
    change (param ((a : C), s)).val.val = (param ((b : C), t)).val.val at he'
    rw [param_val, param_val] at he'
    have ord1 : a ≤ a + (s : ℝ) := by linarith [s.property.1]
    have ord2 : b ≤ b + (t : ℝ) := by linarith [t.property.1]
    by_cases hs : s = 1
    · by_cases ht : t = 1
      · exact Or.inr ⟨hs, ht⟩
      · have ht' : (t : ℝ) ≠ 1 := fun h => ht (Subtype.ext h)
        have h := (arc_unique ord2 ord1
            (by linarith [t.property.2, Ne.lt_of_le ht' t.property.2]) he'.symm).2
        subst s
        change b + (t : ℝ) - b = a + 1 - a at h
        exact False.elim (ht' (by linarith))
    · have hs' : (s : ℝ) ≠ 1 := fun h => hs (Subtype.ext h)
      obtain ⟨hc, hl⟩ := arc_unique ord1 ord2 (by linarith [Ne.lt_of_le hs' s.property.2]) he'
      exact Or.inl (Prod.ext hc (Subtype.ext (by dsimp; linarith)))
  · rintro (he|⟨hs, ht⟩)
    · exact congrArg param he
    · change s = 1 at hs
      change t = 1 at ht
      subst s; subst t
      exact Subtype.ext (Subtype.ext ((param_full a).trans (param_full b).symm))
end
noncomputable section
/-- The closed complex unit disk representing the hyperspace of circle subcontinua. -/
abbrev Disk := Metric.closedBall (0 : ℂ) 1
/-- The homeomorphism taking an additive angle in turns to the corresponding point of the unit
circle. -/
def angHomeo : C ≃ₜ Circle := AddCircle.homeomorphCircle one_ne_zero
/-- The radius of an arc in the disk model, equal to one minus its length in turns. -/
def rad (p : Params) : ℝ := 1 - p.2
theorem rad_nonneg (p : Params) : 0 ≤ rad p := sub_nonneg.mpr p.2.property.2
/-- The point of the disk whose direction is the starting angle and whose radius is one minus
the arc length. -/
def diskParam (p : Params) : Disk :=
  ⟨rad p • (angHomeo p.1 : ℂ), by
    rw [Metric.mem_closedBall, dist_zero_right, norm_smul, Real.norm_eq_abs,
      abs_of_nonneg (rad_nonneg p), Circle.norm_coe, mul_one]
    exact sub_le_self _ p.2.property.1⟩
theorem diskParam_cont : Continuous diskParam := by
  apply Continuous.subtype_mk
  exact (continuous_const.sub (continuous_subtypeVal.comp continuous_snd)).smul
    (continuous_subtypeVal.comp (angHomeo.continuous.comp continuous_fst))

theorem diskParam_surj : Function.Surjective diskParam := by
  intro z
  have hz : ‖(z : ℂ)‖ ≤ 1 := by simpa only [Metric.mem_closedBall, dist_zero_right] using z.property
  let t : unitInterval := ⟨1-‖(z : ℂ)‖, by constructor <;> linarith [norm_nonneg (z : ℂ)]⟩
  by_cases h : (z : ℂ) = 0
  · exact ⟨(0, 1), Subtype.ext (by simp [diskParam, rad, h])⟩
  have hn := norm_ne_zero_iff.mpr h
  let c : Circle := ⟨‖(z : ℂ)‖⁻¹ • (z : ℂ), by
    change ‖(z : ℂ)‖⁻¹ • (z : ℂ) ∈ Metric.sphere 0 1
    rw [mem_sphere_zero_iff_norm, norm_smul, Real.norm_eq_abs, abs_of_nonneg (by positivity)]
    exact inv_mul_cancel₀ hn⟩
  refine ⟨(angHomeo.symm c, t), Subtype.ext ?_⟩
  change (1 - (1-‖(z : ℂ)‖)) • ((angHomeo (angHomeo.symm c)) : ℂ) = z.val
  rw [angHomeo.apply_symm_apply, sub_sub_cancel]
  change ‖(z : ℂ)‖ • (‖(z : ℂ)‖⁻¹ • (z : ℂ)) = _
  rw [smul_smul, mul_inv_cancel₀ hn, one_smul]

theorem norm_diskParam (p : Params) : ‖(diskParam p : ℂ)‖ = rad p := by
  simp only [diskParam, Complex.real_smul, Complex.norm_mul, Complex.norm_real, Real.norm_eq_abs,
      abs_of_nonneg (rad_nonneg p), Circle.norm_coe, mul_one]

theorem disk_fibers (p q : Params) :
    diskParam p = diskParam q ↔ p = q ∨ (p.2 = 1 ∧ q.2 = 1) := by
  constructor
  · intro h
    have hn := congrArg (fun z : Disk => ‖(z : ℂ)‖) h
    change ‖(diskParam p : ℂ)‖ = ‖(diskParam q : ℂ)‖ at hn
    rw [norm_diskParam, norm_diskParam] at hn
    have ht : p.2 = q.2 := Subtype.ext (sub_right_injective hn)
    by_cases h0 : rad p = 0
    · have h1 : p.2 = 1 := Subtype.ext (sub_eq_zero.mp h0).symm
      exact Or.inr ⟨h1, ht ▸ h1⟩
    have he := congrArg Subtype.val h
    change rad p • (angHomeo p.1 : ℂ) = rad q • (angHomeo q.1 : ℂ) at he
    rw [← hn] at he
    have hc : (angHomeo p.1 : ℂ) = angHomeo q.1 := by
      have hh := congrArg ((rad p)⁻¹ • ·) he
      simpa only [Complex.real_smul, Complex.ofReal_inv, ne_eq, Complex.ofReal_eq_zero, h0,
          not_false_eq_true, inv_mul_cancel_left₀] using hh
    exact Or.inl (Prod.ext (angHomeo.injective (Subtype.ext hc)) ht)
  · rintro (rfl|⟨hp, hq⟩)
    · rfl
    · exact Subtype.ext (by simp [diskParam, rad, hp, hq])

/-- Surjective quotient maps with identical fibers give homeomorphic targets. -/
def homeoSameFibers {P A B : Type*} [TopologicalSpace P] [TopologicalSpace A]
    [TopologicalSpace B] {f : P → A} {g : P → B} (hf : IsQuotientMap f)
    (hg : IsQuotientMap g) (h : ∀ p q, f p = f q ↔ g p = g q) : A ≃ₜ B := by
  classical
  let u (a : A) := g ((hf.surjective a).choose)
  let v (b : B) := f ((hg.surjective b).choose)
  have hu (p : P) : u (f p) = g p := (h ..).mp (hf.surjective (f p)).choose_spec
  have hv (p : P) : v (g p) = f p := (h ..).mpr (hg.surjective (g p)).choose_spec
  refine ⟨⟨u, v, ?_, ?_⟩, ?_, ?_⟩
  · intro a; obtain ⟨p, rfl⟩ := hf.surjective a; rw [hu, hv]
  · intro b; obtain ⟨p, rfl⟩ := hg.surjective b; rw [hv, hu]
  · apply hf.continuous_iff.mpr
    simpa only [Function.comp_def, hu] using hg.continuous
  · apply hg.continuous_iff.mpr
    simpa only [Function.comp_def, hv] using hf.continuous

theorem t2hyp : T2Space (SubcontinuaHyperspace C) := by
  let g : SubcontinuaHyperspace C → SubcontinuumHyperspace C :=
    fun K => ⟨K.val, K.property.2⟩
  have hg : Continuous g := continuous_subtypeVal.subtype_mk _
  apply T2Space.of_injective_continuous (f := Solutions.IllanesContinuum.toNC ∘ g) _
    (Solutions.IllanesContinuum.continuous_toNC.comp hg)
  intro A B h
  exact Subtype.ext (Subtype.ext (congrArg
      (fun K : TopologicalSpace.NonemptyCompacts C => (K : Set C)) h))

/-- The Vietoris hyperspace of nonempty subcontinua of the circle is a closed disk. -/
def circleHypDisk : SubcontinuaHyperspace C ≃ₜ Disk := by
  let _ := t2hyp
  apply homeoSameFibers (IsQuotientMap.of_surjective_continuous param_surj param_cont)
    (IsQuotientMap.of_surjective_continuous diskParam_surj diskParam_cont)
  intro p q
  rw [param_fibers, disk_fibers]

end

/-- In a normal space containing a closed copy of the circle hyperspace, one
may retract onto that copy while sending a second closed set to a prescribed
member, if the two closed sets intersect only at that member. -/
theorem circleHyp_retract_relative {X : Type} [TopologicalSpace X] [NormalSpace X]
    (i : SubcontinuaHyperspace C → X) (hi : IsClosedEmbedding i)
    (F : Set X) (hF : IsClosed F) (c : SubcontinuaHyperspace C)
    (hcompat : ∀ k, i k ∈ F → k = c) :
    ∃ g : X → SubcontinuaHyperspace C, Continuous g ∧ (∀ k, g (i k) = k) ∧
      (∀ x ∈ F, g x = c) := by
  classical
  let _ : TietzeExtension.{0} Disk := Set.instTietzeExtensionUnitClosedBall (𝕜 := ℝ)
  let _ : TietzeExtension.{0} (SubcontinuaHyperspace C) := .of_homeo circleHypDisk
  obtain ⟨f, hf⟩ := (ContinuousMap.id (SubcontinuaHyperspace C)).exists_extension' hi
  have hleft (k) : f (i k) = k := congrFun hf k
  let r : X → SubcontinuaHyperspace C := fun x => if x ∈ F then c else f x
  have hr (x) (hx : x ∈ F) : r x = c := by simp [r, hx]
  have hi' (k) : r (i k) = k := by
    by_cases hh : i k ∈ F
    · exact (hr _ hh).trans (hcompat _ hh).symm
    · simpa [r, hh] using hleft k
  have hr1 : ContinuousOn r (range i) := f.continuous.continuousOn.congr (by
    rintro _ ⟨k, rfl⟩; exact (hi' k).trans (hleft k).symm)
  have hr2 : ContinuousOn r F := continuousOn_const.congr hr
  let S := range i ∪ F
  have hrr : ContinuousOn r S := hr1.union_of_isClosed hr2 hi.isClosed_range hF
  let u : ContinuousMap S (SubcontinuaHyperspace C) := ⟨_, hrr.domRestrict⟩
  obtain ⟨g, hg⟩ := u.exists_restrict_eq (hi.isClosed_range.union hF)
  have hgs (x : X) (hx : x ∈ S) : g x = r x := DFunLike.congr_fun hg ⟨x, hx⟩
  exact ⟨g, g.continuous, fun k => (hgs _ (Or.inl (mem_range_self k))).trans (hi' k),
    fun x hx => (hgs _ (Or.inr hx)).trans (hr x hx)⟩
end TopologyByExample.OpenProblems.Solutions.Knaster54

end
end _Consolidated_001

-- Source: KnasterHyperspace/HyperBridge.lean
section _Consolidated_002

/-!
# Images and closed embeddings of subcontinuum hyperspaces

The catalogue topology embeds into the Vietoris topology on nonempty compact sets. A closed
embedding induces a closed embedding on subcontinua.

This file was written by Codex (OpenAI) under the direction of Evgenii Pavlov.
-/

@[expose] public section

open Set Topology TopologicalSpace TopologyByExample.OpenProblems
open TopologyByExample.OpenProblems.Solutions
namespace TopologyByExample.OpenProblems.Solutions.Knaster54
noncomputable section
variable {Z : Type} [TopologicalSpace Z]

/-! ### The Vietoris topology on subcontinua -/

/-- The Vietoris hyperspace of nonempty compact connected subsets. -/
abbrev Hyp := SubcontinuaHyperspace

/-- A subcontinuum regarded as a nonempty compact set. -/
def asNC (K : Hyp Z) : NonemptyCompacts Z := ⟨⟨K.val.val, K.property.1⟩, K.val.property.2⟩

/-- The Vietoris topology on nonempty closed sets is the topology induced by the Vietoris
topology on the powerset. -/
theorem inducing_vietorisVal :
    @IsInducing (VietorisHyperspace Z) (Set Z) _ (TopologicalSpace.vietoris Z) Subtype.val := by
  refine @IsInducing.mk _ _ (instTopologicalSpaceVietoris Z) (TopologicalSpace.vietoris Z) _ ?_
  rw [instTopologicalSpaceVietoris, TopologicalSpace.vietoris]
  unfold VietorisHyperspace
  rw [induced_generateFrom_eq,
    image_union, image_image, image_image]
  congr 1
  ext S
  constructor
  · rintro (⟨U, hU, rfl⟩ | ⟨U, hU, rfl⟩)
    exacts [Or.inl ⟨U, hU, rfl⟩, Or.inr ⟨U, hU, rfl⟩]
  · rintro (⟨U, hU, rfl⟩ | ⟨U, hU, rfl⟩)
    exacts [Or.inl ⟨U, hU, rfl⟩, Or.inr ⟨U, hU, rfl⟩]

/-- Sending a subcontinuum to its underlying nonempty compact set is a topological embedding. -/
theorem embedding_asNC : IsEmbedding (asNC (Z := Z)) := by
  let _ := TopologicalSpace.vietoris Z
  apply NonemptyCompacts.isEmbedding_coe.of_comp_iff.mp
  exact ⟨inducing_vietorisVal.comp
    (⟨rfl⟩ : IsInducing (Subtype.val : Hyp Z → VietorisHyperspace Z)),
    fun _ _ h => Subtype.ext (Subtype.ext h)⟩

/-- The Vietoris hyperspace of subcontinua of a metrizable space is metrizable. -/
instance hypMetrizable [MetrizableSpace Z] : MetrizableSpace (Hyp Z) := by
  let _ := TopologicalSpace.metrizableSpaceMetric Z
  exact embedding_asNC.metrizableSpace

/-! ### Maps induced on hyperspaces -/

/-- The direct image of a subcontinuum under a continuous map to a Hausdorff space. -/
def hypMap {W : Type} [TopologicalSpace W] [T2Space W]
    (f : Z → W) (hf : Continuous f) (K : Hyp Z) : Hyp W :=
  let K' := f '' K.val.val
  let hc := K.property.1.image hf
  ⟨⟨K', hc.isClosed, K.val.property.2.image _⟩, hc, K.property.2.image _ hf.continuousOn⟩

theorem continuous_hypMap {W : Type} [TopologicalSpace W] [T2Space W]
    {f : Z → W} (hf : Continuous f) : Continuous (hypMap f hf) := by
  apply embedding_asNC.continuous_iff.mpr
  exact (hf.nonemptyCompacts_map).comp embedding_asNC.continuous

/-- A closed embedding induces a closed embedding of hyperspaces. Its image consists of the
subcontinua lying in the range of the original embedding. -/
theorem closedEmbedding_hypMap {W : Type} [TopologicalSpace W] [T2Space W]
    {f : Z → W} (hf : IsClosedEmbedding f) :
    IsClosedEmbedding (hypMap f hf.continuous) := by
  have emb : IsEmbedding (hypMap f hf.continuous) :=
    embedding_asNC.of_comp_iff.mp (hf.nonemptyCompacts_map.isEmbedding.comp embedding_asNC)
  have hr : range (hypMap f hf.continuous) = {K : Hyp W | K.val.val ⊆ range f} := by
    ext K
    constructor
    · rintro ⟨L, rfl⟩
      exact image_subset_range ..
    · intro hK
      let U := f ⁻¹' K.val.val
      have eqU : f '' U = K.val.val := image_preimage_eq_of_subset hK
      have hu := hf.isCompact_preimage K.property.1
      have hv : IsConnected U := ⟨image_nonempty.mp (eqU.symm ▸ K.property.2.nonempty),
        hf.isInducing.isPreconnected_image.mp (eqU.symm ▸ K.property.2.isPreconnected)⟩
      exact ⟨⟨⟨U, K.val.property.1.preimage hf.continuous, hv.nonempty⟩, hu, hv⟩,
        Subtype.ext (Subtype.ext eqU)⟩
  refine ⟨emb, ?_⟩
  rw [hr, ← isOpen_compl_iff]
  convert (WijsmanBaire.isOpen_lower hf.isClosed_range.isOpen_compl).preimage
    (continuous_subtypeVal (p := fun K : VietorisHyperspace W =>
      IsCompact K.val ∧ IsConnected K.val)) using 1
  ext K
  exact not_subset

/-- For a fixed subset of a T₁ space, the subcontinua containing that subset form a closed
family in the Vietoris topology. -/
theorem closed_contains [T1Space Z] (T : Set Z) : IsClosed {K : Hyp Z | T ⊆ K.val.val} := by
  have hx (x : Z) : IsClosed {K : Hyp Z | x ∈ K.val.val} := by
    rw [← isOpen_compl_iff]
    convert (WijsmanBaire.isOpen_upper (isOpen_compl_singleton (x := x))).preimage
      (continuous_subtypeVal (p := fun K : VietorisHyperspace Z =>
        IsCompact K.val ∧ IsConnected K.val)) using 1
    ext K
    simp only [mem_compl_iff, mem_ofPred_eq, subset_compl_singleton_iff, preimage_ofPred_eq]
  simpa only [subset_def, iInter_ofPred] using isClosed_biInter (fun x (_ : x ∈ T) => hx x)

end
end TopologyByExample.OpenProblems.Solutions.Knaster54

end
end _Consolidated_002

-- Source: KnasterHyperspace/ArcCoordinates.lean
section _Consolidated_003

/-!
# Coordinates for an oriented circle arc

The disk parametrization recovers the complementary length of an arc and, away from the full
circle, its initial point.

This file was written by Codex (OpenAI) under the direction of Evgenii Pavlov.
-/

@[expose] public section

open Set Topology
open TopologyByExample.OpenProblems
namespace TopologyByExample.OpenProblems.Solutions.Knaster54

noncomputable section
@[simp] theorem homeoSameFibers_apply {P A B : Type*} [TopologicalSpace P] [TopologicalSpace A]
    [TopologicalSpace B] {f : P → A} {g : P → B} (hf : IsQuotientMap f)
    (hg : IsQuotientMap g) (h : ∀ p q, f p = f q ↔ g p = g q) (p : P) :
    homeoSameFibers hf hg h (f p) = g p :=
  (h _ _).mp (hf.surjective (f p)).choose_spec
@[simp] theorem disk_param (p : Params) : circleHypDisk (param p) = diskParam p := by
  unfold circleHypDisk
  apply homeoSameFibers_apply
/-- The radius of the disk point representing a circle subcontinuum. It vanishes precisely for
the whole circle. -/
def arcRadius (A : SubcontinuaHyperspace C) : unitInterval :=
  ⟨‖(circleHypDisk A : ℂ)‖, norm_nonneg _, by
      simpa only [Metric.mem_closedBall, dist_zero_right] using (circleHypDisk A).property⟩
theorem arcRadius_cont : Continuous arcRadius :=
  (continuous_subtypeVal.comp circleHypDisk.continuous).norm.subtype_mk _
@[simp] theorem arcRadius_param (p : Params) : (arcRadius (param p) : ℝ) = 1 - p.2 := by
  change ‖(circleHypDisk (param p) : ℂ)‖ = _
  rw [disk_param, norm_diskParam, rad]
/-- The unit complex number in the direction of the disk point representing a proper arc. -/
def arcDir (A : SubcontinuaHyperspace C) (h : arcRadius A ≠ 0) : Circle :=
  let z : ℂ := circleHypDisk A
  ⟨‖z‖⁻¹ • z, by
    change ‖z‖⁻¹ • z ∈ Metric.sphere 0 1
    rw [mem_sphere_zero_iff_norm, norm_smul, Real.norm_eq_abs, abs_of_nonneg (by positivity)]
    exact inv_mul_cancel₀ (fun hh => h (Subtype.ext hh))⟩
/-- The starting angle, in turns, of the positively oriented proper arc representing the
subcontinuum. -/
def arcStart (A : SubcontinuaHyperspace C) (h : arcRadius A ≠ 0) : C := angHomeo.symm (arcDir A h)
theorem arcStart_cont : Continuous (fun x : {A : SubcontinuaHyperspace C // arcRadius A ≠ 0} =>
    arcStart x.val x.property) := by
  apply angHomeo.symm.continuous.comp
  apply Continuous.subtype_mk
  have hz := continuous_subtypeVal.comp (circleHypDisk.continuous.comp
    (continuous_subtypeVal (p := fun A => arcRadius A ≠ 0)))
  exact (hz.norm.inv₀ (fun x hh => x.property (Subtype.ext hh))).smul hz
theorem arcStart_param (p : Params) (h : arcRadius (param p) ≠ 0) :
    arcStart (param p) h = p.1 := by
  have hz : rad p ≠ 0 := fun hh => h (Subtype.ext ((arcRadius_param p).trans hh))
  apply angHomeo.injective
  rw [arcStart, angHomeo.apply_symm_apply]
  apply Subtype.ext
  change ‖(circleHypDisk (param p) : ℂ)‖⁻¹ • (circleHypDisk (param p) : ℂ) = _
  rw [disk_param, norm_diskParam]
  change (rad p)⁻¹ • (rad p • (angHomeo p.1 : ℂ)) = _
  rw [smul_smul, inv_mul_cancel₀ hz, one_smul]
theorem radius_zero_iff (A : SubcontinuaHyperspace C) : arcRadius A = 0 ↔ A.val.val = univ := by
  obtain ⟨⟨a, t⟩, rfl⟩ := param_surj A
  induction a using QuotientAddGroup.induction_on with | _ a =>
  have hr := arcRadius_param ((a : C), t)
  change (arcRadius (param ((a : C), t)) : ℝ) = 1 - (t : ℝ) at hr
  constructor
  · intro he
    rw [he] at hr
    change 0 = 1 - (t : ℝ) at hr
    have h : t = 1 := Subtype.ext (by change (t : ℝ) = 1; linarith)
    subst t
    exact param_full a
  · intro he
    have h : param ((a : C), t) = param ((a : C), 1) :=
        Subtype.ext (Subtype.ext (he.trans (param_full a).symm))
    have ht : t = 1 := by
      rcases (param_fibers ..).mp h with h|h
      · exact congrArg Prod.snd h
      · exact h.1
    exact Subtype.ext (by simpa only [ht, Set.Icc.coe_one, sub_self, Set.Icc.coe_zero] using hr)

end
end TopologyByExample.OpenProblems.Solutions.Knaster54

end
end _Consolidated_003
