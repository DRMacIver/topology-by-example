/-
Copyright (c) 2026 David R. MacIver, contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov, Lucas Wiman, Deklan Webster, David R. MacIver
-/
module

public import Mathlib.Analysis.SpecialFunctions.Complex.Circle
public import Mathlib.Data.Finsupp.Basic
public import Mathlib.Data.Finsupp.Encodable
public import Mathlib.GroupTheory.SemidirectProduct
public import Mathlib.GroupTheory.SpecificGroups.Alternating.Centralizer
public import Mathlib.GroupTheory.Subgroup.Simple
public import Mathlib.Order.Filter.Ultrafilter.Cardinality
import Mathlib.Tactic
public import Mathlib.Topology.Algebra.ContinuousMonoidHom
public import Mathlib.Topology.Algebra.Group.Basic
import Mathlib.Topology.Instances.AddCircle.DenseSubgroup
public import Mathlib.Topology.Instances.ZMod
import Mathlib.Topology.Maps.Proper.Basic
public import TopologyByExample.OpenProblems.Resolved.Helpers.GeneralLayer016
public import TopologyByExample.OpenProblems.Resolved.Helpers.GeneralLayer013
public import TopologyByExample.OpenProblems.Resolved.Helpers.GeneralLayer007
public import TopologyByExample.OpenProblems.Resolved.Helpers.GeneralLayer010
public import TopologyByExample.OpenProblems.Resolved.Helpers.TbeOp1242
public import TopologyByExample.OpenProblems.Resolved.Helpers.TbeOp1242Part02
public import TopologyByExample.OpenProblems.TopologicalGroups
public import TopologyByExample.Spaces.SigmaProduct.PerfectGroup
public import TopologyByExample.Theorems.Consolidated.GeneralLayer011
public import TopologyByExample.Theorems.Consolidated.GeneralLayer024
public import TopologyByExample.Theorems.Consolidated.GeneralLayer026
public import TopologyByExample.Theorems.Consolidated.TbeOp0051
public import TopologyByExample.Theorems.Consolidated.TbeOp0326
public import TopologyByExample.Theorems.Consolidated.TbeOp3311
public import TopologyByExample.Theorems.DeLaVega
public import TopologyByExample.Theorems.EngelkingIntegration
public import TopologyByExample.Theorems.PolishSpacesClassic1

/-!
# Consolidated module `TopologyByExample.OpenProblems.Resolved.TopologicalGroups`

Consolidated from 33 open-problem solution module(s).

This file was consolidated by Antigravity (Google's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: QuasiSlots.lean
section _Consolidated_001

/-!
# A pseudocompact group whose identity component differs from its quasicomponent

Dikranjan and Lukács, *On the quasi-component of pseudocompact abelian groups*,
arXiv:1007.4285, Theorem 1.4, recall how to realize prescribed quasicomponents.
We use an array of finite cyclic groups and a circle coordinate z. All
but countably many rows converge to twice z.
Projection onto any countable subproduct is surjective. This
makes every continuous real function extend to the compact ambient group.

This file was written by Codex (OpenAI GPT-6) under the direction of Evgenii Pavlov.
-/

open Set Topology TopologicalSpace Filter

namespace TopologyByExample.OpenProblems.Solutions.QuasiSlots

section
variable {I K T : Type} [TopologicalSpace K] [TopologicalSpace T]
local notation "A" => ((I → K) × T)

private def agrees (D : Set I) (x y : A) : Prop :=
  x.2 = y.2 ∧ ∀ i ∈ D, x.1 i = y.1 i

private def full (S : Set A) : Prop :=
  ∀ D : Set I, D.Countable → ∀ x : A, ∃ y : S, agrees D x y.val

private theorem finite_box {x : A} {U : Set A} (hu : U ∈ 𝓝 x) :
    ∃ D : Set I, D.Finite ∧ ∀ y, agrees D x y → y ∈ U := by
  obtain ⟨u, hu, v, hv, h⟩ := mem_nhds_prod_iff.mp hu
  rw [nhds_pi, Filter.mem_pi] at hu
  obtain ⟨D, hD, t, ht, he⟩ := hu
  refine ⟨D, hD, fun y hy ↦ h ⟨he (fun i hi ↦ ?_), ?_⟩⟩
  · rw [← hy.2 i hi]
    exact mem_of_mem_nhds (ht i)
  · rw [← hy.1]
    exact mem_of_mem_nhds hv

private theorem full_dense {S : Set A} (hs : full S) : Dense S := by
  intro x
  apply mem_closure_iff.mpr
  intro U hu hx
  obtain ⟨D, hD, h⟩ := finite_box (hu.mem_nhds hx)
  obtain ⟨y, hy⟩ := hs D hD.countable x
  exact ⟨y.val, h _ hy, y.property⟩

/-- Open sets with disjoint traces cannot distinguish two points agreeing
on this countable set of coordinates. -/
private theorem separates [SeparableSpace A] {U : Set A} (hu : IsOpen U) :
    ∃ D : Set I, D.Countable ∧ ∀ x ∈ U, ∀ y, agrees D x y → y ∈ closure U := by
  classical
  obtain ⟨C, hc, hd⟩ := exists_countable_dense A
  let B := C ∩ U
  have : Countable B := (hc.mono inter_subset_left : B.Countable).to_subtype
  choose d hd' he using fun z : B ↦ finite_box (hu.mem_nhds z.property.2)
  let D := ⋃ z, d z
  refine ⟨D, countable_iUnion fun z ↦ (hd' z).countable, ?_⟩
  intro x hx y hy
  let p : A → A := fun a ↦ (fun i ↦ if i ∈ D then a.1 i else y.1 i, a.2)
  have hp : Continuous p := by
    refine Continuous.prodMk (continuous_pi fun i ↦ ?_) continuous_snd
    by_cases h : i ∈ D
    · simp only [ite_eq_left h]
      exact (continuous_apply i).comp continuous_fst
    · simp only [ite_eq_right h]
      exact continuous_const
  have hpx : p x = y := by
    refine Prod.ext (funext fun i ↦ ?_) hy.1
    by_cases h : i ∈ D
    · exact (ite_eq_left h).trans (hy.2 i h)
    · exact ite_eq_right h
  apply mem_closure_iff.mpr
  intro V hv hV
  obtain ⟨z, ⟨hz, hzv⟩, hzc⟩ := mem_closure_iff.mp (hd x) (U ∩ p ⁻¹' V)
    (hu.inter (hv.preimage hp)) ⟨hx, by simp only [mem_preimage, hpx, hV]⟩
  let b : B := ⟨z, hzc, hz⟩
  refine ⟨p z, hzv, he b _ ⟨rfl, fun i hi ↦ ?_⟩⟩
  exact (ite_eq_left (show i ∈ D from mem_iUnion.mpr ⟨b, hi⟩)).symm

private theorem determines [SeparableSpace A] {S : Set A} (hs : full S) {f : S → ℝ}
    (hf : Continuous f) (q : ℚ) :
    ∃ D : Set I, D.Countable ∧ ∀ x y : S, agrees D x.val y.val → f x < q → f y ≤ q := by
  obtain ⟨U, hu, he⟩ :=
    isOpen_induced_iff.mp ((show IsOpen (Iio (q : ℝ)) from isOpen_Iio).preimage hf)
  obtain ⟨V, hv, he'⟩ :=
    isOpen_induced_iff.mp ((show IsOpen (Ioi (q : ℝ)) from isOpen_Ioi).preimage hf)
  obtain ⟨D, hd, h⟩ := separates hu
  refine ⟨D, hd, fun x y hxy hx ↦ le_of_not_gt fun hy ↦ ?_⟩
  have hx' : x.val ∈ U := show x ∈ Subtype.val ⁻¹' U by rw [he]; exact hx
  have hy' : y.val ∈ V := show y ∈ Subtype.val ⁻¹' V by rw [he']; exact hy
  obtain ⟨z, hv', hu'⟩ := mem_closure_iff.mp (h x.val hx' _ hxy) V hv hy'
  obtain ⟨t, ⟨ht, hv''⟩, hts⟩ :=
    mem_closure_iff.mp (full_dense hs z) (U ∩ V) (hu.inter hv) ⟨hu', hv'⟩
  have ha : (⟨t, hts⟩ : S) ∈ Subtype.val ⁻¹' U := ht
  have hb : (⟨t, hts⟩ : S) ∈ Subtype.val ⁻¹' V := hv''
  rw [he] at ha
  rw [he'] at hb
  exact (lt_asymm (show f ⟨t, hts⟩ < q from ha)) hb

private theorem extend_real [SeparableSpace A] {S : Set A} (hs : full S) {f : S → ℝ}
    (hf : Continuous f) :
    ∃ g : A → ℝ, Continuous g ∧ ∀ x : S, g x.val = f x := by
  classical
  choose d hd he using determines hs hf
  let D := ⋃ q, d q
  have hD : D.Countable := countable_iUnion hd
  have hle (x y : S) (h : agrees D x.val y.val) : f y ≤ f x := by
    by_contra! hn
    obtain ⟨q, hq, hq'⟩ := exists_rat_btwn hn
    exact hq'.not_ge (he q x y ⟨h.1, fun i hi ↦ h.2 i (mem_iUnion.mpr ⟨q, hi⟩)⟩ hq)
  choose r hr using hs D hD
  have heq (x : A) (y : S) (h : agrees D x y.val) : f (r x) = f y := by
    exact le_antisymm
      (hle y _ ⟨h.1.symm.trans (hr x).1, fun i hi ↦ (h.2 i hi).symm.trans ((hr x).2 i hi)⟩)
      (hle _ y ⟨(hr x).1.symm.trans h.1, fun i hi ↦ ((hr x).2 i hi).symm.trans (h.2 i hi)⟩)
  refine ⟨fun x ↦ f (r x), continuous_def.mpr ?_, fun x ↦ heq _ _ ⟨rfl, fun _ _ ↦ rfl⟩⟩
  intro W hw
  apply isOpen_iff_mem_nhds.mpr
  intro x hx
  obtain ⟨U, hu, heU⟩ := isOpen_induced_iff.mp (hw.preimage hf)
  have hru : (r x).val ∈ U := show r x ∈ Subtype.val ⁻¹' U by rw [heU]; exact hx
  let p : A → A := fun a ↦ (fun i ↦ if i ∈ D then a.1 i else (r x).val.1 i, a.2)
  have hp : Continuous p := by
    refine Continuous.prodMk (continuous_pi fun i ↦ ?_) continuous_snd
    by_cases h : i ∈ D
    · simp only [ite_eq_left h]
      exact (continuous_apply i).comp continuous_fst
    · simp only [ite_eq_right h]
      exact continuous_const
  have hpx : p x = (r x).val := by
    refine Prod.ext (funext fun i ↦ ?_) (hr x).1
    by_cases h : i ∈ D
    · exact (ite_eq_left h).trans ((hr x).2 i h)
    · exact ite_eq_right h
  filter_upwards [((hu.preimage hp).mem_nhds (x := x) (show p x ∈ U by rwa [hpx]))] with a ha
  obtain ⟨E, hE, h⟩ := finite_box (hu.mem_nhds (show p a ∈ U from ha))
  obtain ⟨y, hy⟩ := hs (D ∪ E) (hD.union hE.countable) (p a)
  have hy' : y ∈ Subtype.val ⁻¹' U :=
    h y.val ⟨hy.1, fun i hi ↦ hy.2 i (Or.inr hi)⟩
  rw [heU] at hy'
  change f (r a) ∈ W
  rw [heq a y ⟨hy.1, fun i hi ↦ (ite_eq_left hi).symm.trans (hy.2 i (Or.inl hi))⟩]
  exact hy'

end

local notation "T" => AddCircle (1 : ℝ)

private def roots (n : ℕ) : AddSubgroup T where
  carrier := {t | (n+1) • t = 0}
  add_mem' := fun {x y} hx hy ↦ (smul_add (n+1) x y).trans (by rw [hx, hy, add_zero])
  zero_mem' := smul_zero _
  neg_mem' := fun {x} hx ↦ (smul_neg (n+1) x).trans (by rw [hx, neg_zero])

private instance (n : ℕ) : Finite (roots n) := by
  apply Set.finite_coe_iff.mpr
  refine ((finite_Iio (n+1)).image (fun m : ℕ ↦
    ((m / ((n+1 : ℕ) : ℝ) * 1 : ℝ) : T))).subset ?_
  intro u hu
  obtain ⟨m, hm, he⟩ := (AddCircle.nsmul_eq_zero_iff (u := u) (Nat.succ_pos n)).mp hu
  exact ⟨m, hm, he⟩

private abbrev Row := ∀ n : ℕ, roots n
private abbrev Ind := ℕ → Bool
private abbrev Ambient := (Ind → Row) × T

private instance : Uncountable Ind := by
  constructor
  intro h
  obtain ⟨f, hf⟩ := exists_surjective_nat Ind
  obtain ⟨n, hn⟩ := hf (fun k ↦ !(f k k))
  have := congrFun hn n
  simp only [Bool.eq_not_self] at this

private theorem row_limit (z : T) :
    ∃ x : Row, Tendsto (fun n ↦ (x n).val) atTop (𝓝 z) := by
  let a := (AddCircle.equivIco 1 0 z).val
  have ha : 0 ≤ a := (AddCircle.equivIco 1 0 z).property.1
  let t (n : ℕ) : ℝ := ((n+1 : ℕ) : ℝ)
  let r (n : ℕ) : ℝ := (⌊a * t n⌋₊ : ℝ) / t n
  have hr (n : ℕ) : (r n : T) ∈ roots n := by
    change (n+1) • (r n : T) = 0
    rw [← AddCircle.coe_nsmul, nsmul_eq_mul]
    have hn : t n ≠ 0 := by unfold t; positivity
    rw [show ((n+1 : ℕ) : ℝ) * r n = (⌊a * t n⌋₊ : ℝ) by
      exact mul_div_cancel₀ _ hn]
    rw [AddCircle.coe_eq_zero_iff]
    exact ⟨(⌊a * t n⌋₊ : ℤ), by simp only [zsmul_eq_mul, Int.cast_natCast, mul_one]⟩
  refine ⟨fun n ↦ ⟨_, hr n⟩, ?_⟩
  have ht : Tendsto t atTop atTop := tendsto_natCast_atTop_atTop.comp (tendsto_add_atTop_nat 1)
  have h : Tendsto r atTop (𝓝 a) := (tendsto_nat_floor_mul_div_atTop ha).comp ht
  have he : (a : T) = z := AddCircle.coe_equivIco
  rw [← he]
  exact ((AddCircle.continuous_mk' 1).tendsto a).comp h

/-- All but countably many rows converge to twice the last coordinate. -/
private def H : AddSubgroup Ambient where
  carrier := {x | ∃ D : Set Ind, D.Countable ∧ ∀ i ∉ D,
    Tendsto (fun n ↦ (x.1 i n).val) atTop (𝓝 (x.2 + x.2))}
  zero_mem' := by
    refine ⟨∅, countable_empty, fun _ _ ↦ ?_⟩
    change Tendsto (fun _ : ℕ ↦ (0 : T)) atTop (𝓝 (0 + 0))
    rw [add_zero]
    exact tendsto_const_nhds
  add_mem' := by
    rintro x y ⟨D, hd, hx⟩ ⟨E, he, hy⟩
    refine ⟨D ∪ E, hd.union he, fun i hi ↦ ?_⟩
    change Tendsto (fun n ↦ (x.1 i n).val + (y.1 i n).val) atTop
      (𝓝 ((x.2 + y.2) + (x.2 + y.2)))
    rw [add_add_add_comm]
    exact (hx i (fun h ↦ hi (.inl h))).add (hy i (fun h ↦ hi (.inr h)))
  neg_mem' := by
    rintro x ⟨D, hd, hx⟩
    refine ⟨D, hd, fun i hi ↦ ?_⟩
    change Tendsto (fun n ↦ -(x.1 i n).val) atTop (𝓝 (-x.2 + -x.2))
    rw [← neg_add]
    exact (hx i hi).neg

private theorem full_H : full (H : Set Ambient) := by
  classical
  intro D hd x
  obtain ⟨r, hr⟩ := row_limit (x.2 + x.2)
  let y : Ambient := (fun i ↦ if i ∈ D then x.1 i else r, x.2)
  have hy : y ∈ H := by
    refine ⟨D, hd, fun i hi ↦ ?_⟩
    simpa only [y, ite_eq_right hi] using hr
  exact ⟨⟨y, hy⟩, rfl, fun i hi ↦ (ite_eq_left hi).symm⟩

private instance : SeparableSpace (Ind → Row) :=
  CompactAbelian.separableSpace_pi_of_injective id Function.injective_id

private theorem pseudo : PseudocompactSpace H := by
  constructor
  intro f
  obtain ⟨g, hg, he⟩ := extend_real full_H f.continuous
  have hs : range f ⊆ range g := by
    rintro _ ⟨x, rfl⟩
    exact ⟨x.val, he x⟩
  exact ⟨(isCompact_range hg).bddAbove.mono hs, (isCompact_range hg).bddBelow.mono hs⟩

private theorem fibre (x : H) (hx : x.val.1 = 0) : x.val.2 ∈ roots 1 := by
  obtain ⟨D, hd, h⟩ := x.property
  obtain ⟨i, hi'⟩ : ∃ i, i ∉ D := by
    by_contra! hD
    exact not_countable_univ (hd.mono (fun i _ ↦ hD i))
  have hi := h i hi'
  rw [hx] at hi
  change (1 + 1 : ℕ) • x.val.2 = 0
  rw [add_smul, one_smul]
  exact tendsto_nhds_unique hi (tendsto_const_nhds (x := (0 : T)))

private theorem component_zero (x : H) (hx : x ∈ connectedComponent (0 : H)) :
    x.val.2 = 0 := by
  let C := connectedComponent (0 : H)
  have : PreconnectedSpace C := isPreconnected_iff_preconnectedSpace.mp
    isPreconnected_connectedComponent
  have hf : Continuous (fun x : H ↦ x.val.1) := continuous_fst.comp continuous_subtypeVal
  have h (y : C) : y.val.val.1 = 0 :=
    (isPreconnected_connectedComponent.image _ hf.continuousOn).subsingleton
      (mem_image_of_mem _ y.property) (mem_image_of_mem _ mem_connectedComponent)
  let p : C → roots 1 := fun y ↦ ⟨_, fibre y.val (h y)⟩
  have hp : Continuous p :=
    (continuous_snd.comp (continuous_subtypeVal.comp continuous_subtypeVal)).subtype_mk _
  exact congrArg Subtype.val ((isPreconnected_univ.image p hp.continuousOn).subsingleton
    (mem_image_of_mem _ (mem_univ (⟨x, hx⟩ : C)))
    (mem_image_of_mem _ (mem_univ (⟨0, mem_connectedComponent⟩ : C))))

private theorem clopen (x : H) (hx : x.val.1 = 0) (U : Set H) (hu : IsClopen U)
    (h0 : (0 : H) ∈ U) : x ∈ U := by
  by_contra hn
  let f : H → ℝ := U.indicator (fun _ ↦ (1 : ℝ))
  have hf : Continuous f := hu.continuous_indicator continuous_const
  obtain ⟨g, hg, he⟩ := extend_real full_H hf
  have ht (a : Ambient) : g a = 0 ∨ g a = 1 := by
    apply closure_minimal (t := {a | g a = 0} ∪ {a | g a = 1}) _
      ((isClosed_eq hg continuous_const).union (isClosed_eq hg continuous_const))
      (full_dense full_H a)
    intro b hb
    change g b = 0 ∨ g b = 1
    rw [show g b = f ⟨b, hb⟩ from he ⟨b, hb⟩]
    by_cases hm : (⟨b, hb⟩ : H) ∈ U <;> simp [f, hm]
  let p : T → Ambient := fun z ↦ (0, z)
  have hp : Continuous p := continuous_const.prodMk continuous_id
  have h1 : g (p 0) = 1 := (he 0).trans (indicator_of_mem h0 _)
  have h2 : g (p x.val.2) = 0 := by
    rw [show p x.val.2 = x.val from Prod.ext hx.symm rfl, he]
    exact indicator_of_notMem hn _
  obtain ⟨z, _, hz⟩ := isPreconnected_univ.intermediate_value (mem_univ x.val.2)
    (mem_univ (0 : T)) (hg.comp hp).continuousOn
    (show (1/2 : ℝ) ∈ Icc (g (p x.val.2)) (g (p 0)) by rw [h1, h2]; norm_num)
  change g (p z) = 1/2 at hz
  rcases ht (p z) with he'|he' <;> linarith

/-- The obstruction persists after taking a product with any compact Hausdorff group.
In particular the second factor can be the finite nonabelian group S₃. -/
public theorem with_compact_factor (F : Type) [Group F] [TopologicalSpace F]
    [CompactSpace F] :
    ∃ (B : Type) (_ : CommGroup B) (_ : TopologicalSpace B),
      IsTopologicalGroup B ∧ T2Space B ∧ PseudocompactSpace B ∧ PseudocompactSpace (B × F) ∧
      connectedComponent (1 : B × F) ≠ ⋂₀ {U : Set (B × F) | IsClopen U ∧ 1 ∈ U} := by
  let t : T := ((1 / (2 : ℕ) : ℝ) : T)
  have ho : addOrderOf t = 2 := AddCircle.addOrderOf_period_div (by decide)
  have ht : t + t = 0 := by
    rw [← two_nsmul, ← ho]
    exact addOrderOf_nsmul_eq_zero _
  let x : H := ⟨(0, t), ∅, countable_empty, fun _ _ ↦ by
    change Tendsto (fun _ : ℕ ↦ (0 : T)) atTop (𝓝 (t + t))
    rw [ht]
    exact tendsto_const_nhds⟩
  have hp : PseudocompactSpace (Multiplicative H) := pseudo
  refine ⟨Multiplicative H, inferInstance, inferInstance, inferInstance,
    inferInstanceAs (T2Space H), hp, PseudocompactSpace.prod_of_compactSpace, ?_⟩
  intro heq
  have hm : (Multiplicative.ofAdd x, (1 : F)) ∈
      connectedComponent (1 : Multiplicative H × F) := by
    rw [heq]
    intro U hu
    let i : H → Multiplicative H × F := fun b ↦ (Multiplicative.ofAdd b, 1)
    have hi : Continuous i := continuous_ofAdd.prodMk continuous_const
    exact clopen x rfl (i ⁻¹' U) (hu.1.preimage hi) hu.2
  have he : t = 0 := component_zero x (continuous_fst.mapsTo_connectedComponent _ hm)
  rw [he, addOrderOf_zero] at ho
  contradiction

/-- TBE-OP-0481. The half-period belongs to the quasicomponent but lies
outside the connected component of zero. -/
public theorem op0481 :
    ¬ TopologicalGroups.DikranjanShakhmatovPseudocompactComponentEqQuasicomponent := by
  obtain ⟨B, _, _, _, _, _, hp, hne⟩ := with_compact_factor Unit
  exact fun h ↦ hne (h _ inferInstance inferInstance hp)

end TopologyByExample.OpenProblems.Solutions.QuasiSlots

end _Consolidated_001

-- Source: TbeOp0080.lean
section _Consolidated_002

/-!
# TBE-OP-0080

The construction and proof are in `TopologyByExample.Theorems.DeLaVega`.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0080

/-- **TBE-OP-0080** holds: every compact Hausdorff homogeneous space of countable tightness has
cardinality at most `𝔠`. -/
theorem proved : TopologicalGroups.ArhangelskiiCompactHomogeneousCountablyTightCardLeC :=
  fun _ _ _ _ hX _ ↦ mk_le_continuum_of_isHomogeneousSpace hX

end TopologyByExample.OpenProblems.Solutions.TbeOp0080

end
end _Consolidated_002

-- Source: TbeOp0244/Wreath.lean
section _Consolidated_003

/-!
# A locally compact group with no infinite separable metrizable quotient

A discrete simple group larger than the continuum acts by shifts on its circle
power. Every homomorphism into a group of size at most the continuum kills the
simple group. For a continuous homomorphism this also kills every single-coordinate
function, by translating that coordinate away from any finite set, and thus kills
the entire circle power. The semidirect product contains a copy of the circle.

The topology follows the shift construction in `Solutions.CompactGeneration`.

This file was written by Codex (OpenAI's GPT-6 model) working under the direction of
Evgenii Pavlov.
-/

@[expose] public section
noncomputable section
open Set Function Topology Filter Cardinal TopologicalSpace
open TopologyByExample.OpenProblems.TopologicalGroups

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0244

private def shift (D : Type) [Group D] : D →* MulAut (D → Circle) where
  toFun g := {
    toFun := fun f i => f (i * g)
    invFun := fun f i => f (i * g⁻¹)
    left_inv := fun f => by funext i; simp only [inv_mul_cancel_right]
    right_inv := fun f => by funext i; simp only [mul_inv_cancel_right]
    map_mul' := fun _ _ => rfl }
  map_one' := by
    apply MulEquiv.ext
    intro f
    funext i
    change f (i * 1) = f i
    simp only [mul_one]
  map_mul' g h := by
    apply MulEquiv.ext
    intro f
    funext i
    change f (i * (g * h)) = f ((i * g) * h)
    rw [mul_assoc]

private abbrev W (D : Type) [Group D] := SemidirectProduct (D → Circle) D (shift D)

variable {D : Type} [Group D] [TopologicalSpace D] [DiscreteTopology D]

private abbrev coords : W D ≃ (D → Circle) × D := SemidirectProduct.equivProd
private abbrev space : TopologicalSpace (W D) := TopologicalSpace.induced coords inferInstance
attribute [local instance] space

omit [DiscreteTopology D] in
private theorem inducing : IsInducing (coords (D := D)) := ⟨rfl⟩

private theorem t2 : T2Space (W D) := coords.injective.isEmbedding_induced.t2Space
attribute [local instance] t2

private theorem lc : LocallyCompactSpace (W D) :=
  (coords.toHomeomorphOfIsInducing (inducing (D := D))).isClosedEmbedding.locallyCompactSpace

omit [DiscreteTopology D] in
private theorem left_cont : Continuous (SemidirectProduct.left : W D → D → Circle) :=
  continuous_fst.comp inducing.continuous

omit [DiscreteTopology D] in
private theorem right_cont : Continuous (SemidirectProduct.right : W D → D) :=
  continuous_snd.comp inducing.continuous

private theorem shift_cont : Continuous (fun p : D × (D → Circle) => shift D p.1 p.2) :=
  continuous_prod_of_discrete_left.mpr fun g => continuous_pi fun i => continuous_apply (i * g)

private theorem topGroup : IsTopologicalGroup (W D) where
  continuous_mul := by
    apply inducing.continuous_iff.mpr
    exact ((left_cont.comp continuous_fst).mul
      (shift_cont.comp ((right_cont.comp continuous_fst).prodMk
        (left_cont.comp continuous_snd)))).prodMk
      ((right_cont.comp continuous_fst).mul (right_cont.comp continuous_snd))
  continuous_inv := by
    apply inducing.continuous_iff.mpr
    exact (shift_cont.comp (right_cont.inv.prodMk left_cont.inv)).prodMk right_cont.inv

attribute [local instance] topGroup

private abbrev inl : (D → Circle) →* W D := SemidirectProduct.inl
private abbrev inr : D →* W D := SemidirectProduct.inr

omit [DiscreteTopology D] in
private theorem cont_inl : Continuous (inl (D := D)) :=
  inducing.continuous_iff.mpr (continuous_id.prodMk continuous_const)

private def pulse (n : D) (g : Circle) (i : D) : Circle := by
  classical exact if i = n then g else 1

omit [Group D] [TopologicalSpace D] [DiscreteTopology D] in
private theorem cont_pulse (i : D) : Continuous (pulse i) := by
  classical
  apply continuous_pi
  intro j
  by_cases h : j = i
  · simp only [pulse, ite_eq_left h]
    exact continuous_id
  · simpa only [pulse, h,
      ↓reduceIte] using (continuous_const : Continuous (fun _ : Circle => (1 : Circle)))

omit [DiscreteTopology D] in
private theorem not_totallyDisconnected : ¬ TotallyDisconnectedSpace (W D) := by
  intro h
  let f (g : Circle) : W D := inl (pulse 1 g)
  have hc : Continuous f := cont_inl.comp (cont_pulse 1)
  have hs := (isConnected_range hc).isPreconnected.subsingleton
  let a := Circle.exp Real.pi
  let b : Circle := 1
  have hab : a ≠ b := Circle.exp_pi_ne_one
  have hh := hs (mem_range_self a) (mem_range_self b)
  have hh' := congrArg (fun x : W D => x.left 1) hh
  change pulse (1 : D) a 1 = pulse (1 : D) b 1 at hh'
  exact hab (by simpa only [pulse, ↓reduceIte] using hh')

omit [DiscreteTopology D] in
private theorem noQuotient [IsSimpleGroup D] [Infinite D] (hD : 𝔠 < #D) :
    ¬ HasInfiniteSeparableMetrizableQuotient (W D) := by
  classical
  rintro ⟨H, _, _, _, _, hInf, _, hMet, f, hf, _, hsurj⟩
  let _ := TopologicalSpace.metrizableSpaceMetric H
  have hcard : #H ≤ 𝔠 := TopologyByExample.cardinal_mk_le_continuum_of_secondCountable_t0
  have hker : (f.comp inr).ker = ⊤ := by
    refine (IsSimpleGroup.eq_bot_or_eq_top_of_normal _).resolve_left (fun he => ?_)
    have hin := (MonoidHom.ker_eq_bot_iff _).mp he
    exact (hD.trans_le (mk_le_of_injective hin)) |>.not_ge hcard
  have killR (d : D) : f (inr d) = 1 := by
    have hm : d ∈ (f.comp inr).ker := hker ▸ Subgroup.mem_top d
    exact hm
  let g : (D → Circle) →* H := f.comp inl
  have hg : Continuous g := hf.comp cont_inl
  have same (d : D) (a : Circle) : g (pulse d a) = g (pulse 1 a) := by
    have hsh : shift D d (pulse d a) = pulse 1 a := by
      funext i
      change pulse d a (i * d) = pulse 1 a i
      simp only [pulse, _root_.mul_eq_right]
    change f (inl (pulse d a)) = f (inl (pulse 1 a))
    rw [← hsh, SemidirectProduct.inl_aut, map_mul, map_mul, killR, killR, one_mul, mul_one]
  have killP (d : D) (a : Circle) : g (pulse d a) = 1 := by
    have ht : Tendsto (fun j : D => pulse j a) cofinite (𝓝 1) := by
      apply tendsto_pi_nhds.mpr
      intro i
      apply tendsto_const_nhds.congr'
      filter_upwards [eventually_cofinite_ne i] with j hj
      simp only [Pi.one_apply, pulse, Ne.symm hj, ↓reduceIte]
    rw [same d a]
    apply tendsto_nhds_unique (f := fun j : D => g (pulse j a)) (l := cofinite)
    · exact tendsto_const_nhds.congr' (Eventually.of_forall fun j => (same j a).symm)
    · simpa only [map_one, Function.comp_def] using (hg.continuousAt (x := 1)).tendsto.comp ht
  have killL (x : D → Circle) : g x = 1 := by
    let y (F : Finset D) (i : D) : Circle := if i ∈ F then x i else 1
    have hz (F : Finset D) : g (y F) = 1 := by
      induction F using Finset.induction_on with
      | empty =>
        have he : y ∅ = 1 := by funext i; simp only [Finset.notMem_empty, ↓reduceIte, Pi.one_apply,
            y]
        rw [he, map_one]
      | @insert i F hi ih =>
        have he : y (insert i F) = pulse i (x i) * y F := by
          funext j
          by_cases h : j = i
          · subst j; simp only [Finset.mem_insert, hi, or_false, ↓reduceIte, Pi.mul_apply, pulse,
              mul_one, y]
          · simp only [Finset.mem_insert, h, false_or, Pi.mul_apply, pulse, ↓reduceIte, mul_ite,
              one_mul, mul_one, y]
        rw [he, map_mul, killP, ih, mul_one]
    have ht : Tendsto y atTop (𝓝 x) := by
      apply tendsto_pi_nhds.mpr
      intro i
      apply tendsto_const_nhds.congr'
      filter_upwards [eventually_ge_atTop ({i} : Finset D)] with F hF
      simp only [Finset.singleton_subset_iff.mp hF, ↓reduceIte, y]
    apply tendsto_nhds_unique (hg.continuousAt.tendsto.comp ht)
    exact tendsto_const_nhds.congr' (Eventually.of_forall fun F => (hz F).symm)
  obtain ⟨a, ha⟩ := exists_ne (1 : H)
  obtain ⟨w, rfl⟩ := hsurj a
  apply ha
  rw [← SemidirectProduct.inl_left_mul_inr_right w, map_mul, killR, mul_one]
  exact killL w.left

/-- A simple group larger than the continuum gives a counterexample by its shift action. -/
theorem disproved_of_large_simple (D : Type) [Group D] [IsSimpleGroup D] (hD : 𝔠 < #D) :
    ¬ LeidermanMorrisTkachenkoSeparableQuotientLocallyCompact := by
  let _ : TopologicalSpace D := ⊥
  let _ : DiscreteTopology D := ⟨rfl⟩
  let _ : Infinite D := Cardinal.aleph0_le_mk_iff.mp (Cardinal.aleph0_le_continuum.trans hD.le)
  intro h
  exact noQuotient hD (h (W D) topGroup t2 lc not_totallyDisconnected)

end TopologyByExample.OpenProblems.Solutions.TbeOp0244

end
end
end _Consolidated_003

-- Source: TbeOp0327.lean
section _Consolidated_004

/-!
# A pseudocompact group with no proper dense pseudocompact subgroup

Take the countable-support subgroup of an uncountable power of a nontrivial finite
perfect group, with the topology inherited from the product of discrete groups. Every
sequence lies in a compact subspace, and every countable set misses some coordinate.

A dense pseudocompact subgroup realizes every countable coordinate pattern of the group.
Given two elements, first match the first element on the support of the second, then
match the second on the support of the first match. The resulting commutator is exactly
the original one. Perfectness and finiteness of the factor now give the whole group. These
general facts are in `SigmaProduct.PerfectGroup`; this file applies them to the catalogue
statement.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

open Set Function Filter TopologicalSpace
open scoped Cardinal
open TopologyByExample.SigmaProduct

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0327

/-- Countably many elements cannot be dense when the index set is uncountable. -/
theorem uncountable_weight (ι F : Type) [Uncountable ι] [Group F] [TopologicalSpace F]
    [T2Space F] [Nontrivial F] : ℵ₀ < topWeight (sigmaProduct ι F) := by
  by_contra! hw
  have : SecondCountableTopology (sigmaProduct ι F) :=
    CompactAbelian.topWeight_lt_aleph_one_iff.mp (Cardinal.lt_aleph_one_iff.mpr hw)
  obtain ⟨D, hD, hd⟩ := exists_countable_dense (sigmaProduct ι F)
  obtain ⟨s, hs, hx⟩ := common_support hD
  obtain ⟨t, ht⟩ := exists_ne (1 : F)
  apply not_countable_univ (α := ι)
  apply hs.mono
  intro i _
  by_contra hi
  have he : Continuous (fun x : sigmaProduct ι F ↦ x.val i) :=
    (continuous_apply i).comp continuous_subtypeVal
  have h : (diagonalOn (countable_singleton i) t).val i = 1 :=
    hd.denseRange_subtypeVal.induction_on (p := fun x ↦ x.val i = 1) _
      (isClosed_eq he continuous_const) (fun x ↦ by_contra fun hne ↦ hi (hx _ x.property hne))
  exact ht ((mulIndicator_of_mem (mem_singleton i) (fun _ ↦ t)).symm.trans h)

/-- A negative answer to Comfort's Question 2B.1 (TBE-OP-0327), witnessed by the
countable-support subgroup of the power of the alternating group on five letters
indexed by the real numbers. -/
theorem not_comfortNonAbelianPseudocompactProperDenseSubgroup :
    ¬ TopologicalGroups.ComfortNonAbelianPseudocompactProperDenseSubgroup := by
  intro h
  let F := alternatingGroup (Fin 5)
  let : TopologicalSpace F := ⊥
  have : DiscreteTopology F := ⟨rfl⟩
  obtain ⟨H, hne, hd, hp⟩ := h (sigmaProduct ℝ F) inferInstance inferInstance inferInstance
    (uncountable_weight ℝ F)
  have hF : commutator F = ⊤ := commutator_alternatingGroup_eq_top (by simp)
  exact hne (eq_univ_of_dense_pseudocompact hF hd hp)

end TopologyByExample.OpenProblems.Solutions.TbeOp0327

end
end _Consolidated_004

-- Source: TbeOp2874/Fibers.lean
section _Consolidated_005

/-!
# Countable groups encoding individual ultrafilters

In a countable free abelian group, a neighborhood of zero can require that all the support
lie in a specified member of a free ultrafilter. The only free parameter giving a limit of
a sequence of different generators must map to this ultrafilter in the Rudin–Keisler order.

The proof was written by OpenAI's Codex (GPT-6.2 Astra) and checked by Claude agents and by
Lean.

This file was written by OpenAI's Codex (GPT-6.2 Astra) and Claude (Anthropic's AI model) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Cardinal
open scoped Cardinal

namespace TopologyByExample.OpenProblems.Solutions.TbeOp2874

/-- For every ultrafilter there is a free ultrafilter outside its Rudin–Keisler images. -/
theorem exists_outside (p : Ultrafilter ℕ) :
    ∃ q : BetaNatRemainder, ∀ f : ℕ → ℕ, p.map f ≠ q.val := by
  have hns : ¬ Function.Surjective (fun f : ℕ → ℕ ↦ p.map f) := by
    intro h
    have hc := mk_le_of_surjective h
    rw [mk_ultrafilter_of_infinite, mk_arrow, lift_id, mk_nat, two_power_aleph0,
      aleph0_power_aleph0] at hc
    exact (cantor 𝔠).not_ge hc
  obtain ⟨q, hq⟩ := Classical.not_forall.mp hns
  rcases q.le_cofinite_or_eq_pure with hfree | ⟨k, rfl⟩
  · exact ⟨⟨q, hfree⟩, fun f hf ↦ hq ⟨f, hf⟩⟩
  · exact (hq ⟨fun _ ↦ k, Ultrafilter.coe_injective Filter.map_const⟩).elim

/-- The countable free abelian group with topology determined by the ultrafilter. -/
def Fiber (_q : BetaNatRemainder) := ℕ →₀ ℤ

/-- The fiber has the pointwise abelian group law on finitely supported integer functions. -/
instance (q : BetaNatRemainder) : AddCommGroup (Fiber q) :=
  inferInstanceAs (AddCommGroup (ℕ →₀ ℤ))

/-- Each fiber is countable. -/
instance (q : BetaNatRemainder) : Countable (Fiber q) :=
  inferInstanceAs (Countable (ℕ →₀ ℤ))

/-- In this file, finitely supported integer sequences carry the discrete topology; it is used
only as the codomain of the restriction maps `views`. -/
local instance discreteFinsupp : TopologicalSpace (ℕ →₀ ℤ) := ⊥
/-- The local topology on finitely supported integer sequences is discrete. -/
local instance discreteTopologyFinsupp : DiscreteTopology (ℕ →₀ ℤ) := ⟨rfl⟩

/-- All restrictions to complements of members of the ultrafilter, observed discretely. -/
def views (q : BetaNatRemainder) : Fiber q →+ ({A : Set ℕ // A ∈ q.val} → (ℕ →₀ ℤ)) := by
  classical
  exact {
    toFun := fun x A ↦ (x : ℕ →₀ ℤ).filter (fun n ↦ n ∉ A.val)
    map_zero' := by funext A; exact Finsupp.filter_zero _
    map_add' := by intro x y; funext A; exact Finsupp.filter_add }

/-- The discrete coordinate restrictions induce the fiber topology. -/
instance (q : BetaNatRemainder) : TopologicalSpace (Fiber q) :=
  .induced (views q) inferInstance

/-- Addition and negation are continuous in the induced group topology. -/
instance (q : BetaNatRemainder) : IsTopologicalAddGroup (Fiber q) :=
  isTopologicalAddGroup_induced (views q)

/-- The coordinate restrictions separate elements of the fiber. -/
instance (q : BetaNatRemainder) : T2Space (Fiber q) := by
  classical
  have he : IsEmbedding (views q) := by
    refine ⟨⟨rfl⟩, ?_⟩
    intro x y hxy
    apply Finsupp.ext
    intro n
    let A : {s : Set ℕ // s ∈ q.val} :=
      ⟨{n}ᶜ, q.property ((finite_singleton n).compl_mem_cofinite)⟩
    have h := congrArg (fun f ↦ (f A : ℕ →₀ ℤ) n) hxy
    have hmem : n ∉ A.val := by simp only [mem_compl_iff, mem_singleton_iff, not_true_eq_false,
        not_false_eq_true, A]
    simpa only [views, Finsupp.filter, ite_not, AddMonoidHom.coe_mk, ZeroHom.coe_mk,
        Finsupp.coe_mk, hmem, ↓reduceIte] using h
  exact he.t2Space

/-- The nth coordinate generator in the group associated to q. -/
def point (q : BetaNatRemainder) (n : ℕ) : Fiber q := Finsupp.single n 1

/-- The generators differ from the identity. -/
theorem point_ne_zero (q : BetaNatRemainder) (n : ℕ) : point q n ≠ 0 := by
  change Finsupp.single n (1 : ℤ) ≠ 0
  simp only [ne_eq, Finsupp.single_eq_zero, one_ne_zero, not_false_eq_true]

open Classical in
private theorem view_point (q : BetaNatRemainder) (A : {s : Set ℕ // s ∈ q.val}) (n : ℕ) :
    views q (point q n) A = if n ∈ A.val then 0 else Finsupp.single n 1 := by
  classical
  ext k
  change (Finsupp.single n (1 : ℤ)).filter (fun i ↦ i ∉ A.val) k = _
  by_cases hk : n = k
  · subst k
    by_cases h : n ∈ A.val <;> simp [h]
  · by_cases h : n ∈ A.val <;> simp [hk, h]

/-- The generators tend to zero along their defining ultrafilter. -/
theorem tendsto_point (q : BetaNatRemainder) : Tendsto (point q) q.val (𝓝 0) := by
  classical
  have hi : IsInducing (views q) := ⟨rfl⟩
  apply hi.tendsto_nhds_iff.mpr
  apply tendsto_pi_nhds.mpr
  intro A
  apply tendsto_const_nhds.congr'
  filter_upwards [A.property] with n hn
  simp only [map_zero, Pi.zero_apply, Function.comp_apply, view_point, hn, ↓reduceIte]

/-- If a sequence of generators has a p-limit and is not p-almost constant, its indices push
p forward to the ultrafilter defining the group. -/
theorem map_eq_of_tendsto {q : BetaNatRemainder} {p : Ultrafilter ℕ} {f : ℕ → ℕ}
    {x : Fiber q} (h : Tendsto (point q ∘ f) p (𝓝 x))
    (hn : ∀ k, ¬ ∀ᶠ j in p, f j = k) : p.map f = q.val := by
  classical
  apply Ultrafilter.eq_of_le
  intro A hA
  let B : {s : Set ℕ // s ∈ q.val} := ⟨A, hA⟩
  have hc := (continuous_apply B).comp (continuous_induced_dom (f := views q))
  have hev := (hc.continuousAt.tendsto.comp h).eventually_mem
    (IsOpen.mem_nhds (isOpen_discrete _) (mem_singleton (views q x B)))
  change ∀ᶠ j in p, f j ∈ A
  by_contra hh
  have hout : ∀ᶠ j in p, f j ∉ A := p.compl_mem_iff_notMem.mpr hh
  have hconst : ∀ᶠ j in p, Finsupp.single (f j) (1 : ℤ) = views q x B := by
    filter_upwards [hev, hout] with j hj ha
    change views q (point q (f j)) B = views q x B at hj
    simpa [view_point, B, ha] using hj
  obtain ⟨i, hi⟩ := hconst.exists
  apply hn (f i)
  filter_upwards [hconst] with j hj
  exact Finsupp.single_left_injective (one_ne_zero : (1 : ℤ) ≠ 0) (hj.trans hi.symm)

end TopologyByExample.OpenProblems.Solutions.TbeOp2874

end
end _Consolidated_005

-- Source: TransversalHeisenberg/Group.lean
section _Consolidated_006

/-!
# A Boolean Heisenberg group

We pair a countable product of two-element groups with its continuous characters. The center
coordinate records the value of a character on the other element's product coordinate.

This file was written by Codex (OpenAI, GPT-6) under the direction of Evgenii Pavlov.
-/

@[expose] public section
noncomputable section
open Set Filter TopologicalSpace Topology Function
namespace TopologyByExample.OpenProblems.Solutions.TransversalHeisenberg

/-- The two-element discrete field. -/
abbrev B := ZMod 2
/-- The compact Boolean product. -/
abbrev E := ℕ → B
/-- Continuous characters with values in the two-element field. -/
abbrev D := E →ₜ+ B

/-- The Heisenberg group of the evaluation pairing. -/
structure H where
  /-- Character coordinate. -/
  d : D
  /-- Compact product coordinate. -/
  e : E
  /-- Central coordinate. -/
  z : B

/-- Coordinates of the underlying set. -/
def coord : H ≃ D × E × B where
  toFun p := (p.d, p.e, p.z)
  invFun p := ⟨p.1, p.2.1, p.2.2⟩
  left_inv _ := rfl
  right_inv _ := rfl

instance : Mul H := ⟨fun p q => ⟨p.d + q.d, p.e + q.e, p.z + q.z + p.d q.e⟩⟩
instance : One H := ⟨⟨0, 0, 0⟩⟩
instance : Inv H := ⟨fun p => ⟨-p.d, -p.e, -p.z + p.d p.e⟩⟩
lemma mul_mk (p q : H) : p * q = ⟨p.d + q.d, p.e + q.e, p.z + q.z + p.d q.e⟩ := rfl

lemma inv_mk (p : H) : p⁻¹ = ⟨-p.d, -p.e, -p.z + p.d p.e⟩ := rfl
lemma d_neg (d : D) (e : E) : (-d) e = -d e := rfl
lemma d_zero (e : E) : (0 : D) e = 0 := rfl

instance : Group H where
  mul_assoc a b c := by
    simp only [mul_mk, H.mk.injEq, ContinuousAddMonoidHom.add_apply, map_add]
    exact ⟨add_assoc .., add_assoc .., by abel⟩
  one_mul p := by cases p; simp [mul_mk, show (1 : H) = ⟨0, 0, 0⟩ from rfl]
  mul_one p := by cases p; simp only [show (1 : H) = ⟨0, 0, 0⟩ from rfl, mul_mk, add_zero, map_zero]
  inv_mul_cancel p := by
    rw [mul_mk, inv_mk, show (1 : H) = ⟨0, 0, 0⟩ from rfl]
    simp only [H.mk.injEq, d_neg, neg_add_cancel, true_and]
    abel

/-- The copy of the compact product. -/
def axis (e : E) : H := ⟨0, e, 0⟩
/-- The subgroup detected by vanishing character coordinate. -/
def K : Subgroup H where
  carrier := {g | g.d = 0}
  one_mem' := rfl
  mul_mem' := by intro p q hp hq; change p.d + q.d = 0; rw [hp, hq, zero_add]
  inv_mem' := by intro p hp; change -p.d = 0; rw [hp, neg_zero]

/-- Commutator with a product coordinate determines the evaluation of the character. -/
lemma comm_axis (p : H) (e : E) :
    p * axis e * p⁻¹ * (axis e)⁻¹ = ⟨0, 0, p.d e⟩ := by
  simp only [mul_mk, inv_mk, axis, H.mk.injEq,
    map_neg, add_zero, d_zero, neg_zero, add_neg_cancel, true_and]
  constructor <;> abel

/-- Different coordinate projections are distinct characters. -/
def χ (i : ℕ) : D := ⟨Pi.evalAddMonoidHom (fun _ : ℕ => B) i, continuous_apply i⟩

lemma chi_injective : Injective χ := by
  intro i j h
  by_contra hn
  have hh := DFunLike.congr_fun h (Pi.single i (1 : B))
  change (Pi.single i 1 : E) i = (Pi.single i 1 : E) j at hh
  simp only [Pi.single_eq_same, ne_eq, hn, not_false_eq_true, Pi.single_eq_of_ne',
      one_ne_zero] at hh

end TopologyByExample.OpenProblems.Solutions.TransversalHeisenberg

end
end
end _Consolidated_006

-- Source: Projective.lean
section _Consolidated_007

/-!
# A projectively universal Polish group

This is the positive solution to TBE-OP-0117 due to Longyun Ding,
*On surjectively universal Polish groups*, Adv. Math. 231 (2012),
2557–2572, [arXiv:1109.2283](https://arxiv.org/abs/1109.2283).
We give a variant of the countable-group construction in Vladimir G. Pestov
and Vladimir V. Uspenskij, *Projectively universal countable metrizable
groups*, [arXiv:1409.4108v2](https://arxiv.org/pdf/1409.4108), §§2–3.

We take a countably generated free group with neighbourhoods controlled by
all homomorphisms satisfying fixed algebraic estimates. For each Polish
group there is such a homomorphism with the images of the identity
neighbourhoods dense in corresponding neighbourhoods of the target.
It extends to the two-sided completion. By the nested open sets argument
in the companion module, this extension is an open surjection.

The proof was written by Codex (OpenAI GPT-6) under the direction of Evgenii Pavlov.
-/

open Set Filter Topology Function
namespace TopologyByExample.OpenProblems.Solutions.Projective

/-- Every Polish topological group is a quotient of a single Polish group. -/
public theorem op0117 : TopologicalGroups.PestovProjectivelyUniversalPolishGroup := by
  obtain ⟨G, _, _, _, _, _, hG⟩ := free_model
  obtain ⟨K, _, _, j, ht, hT, hP, hj, hK⟩ := completion G
  refine ⟨K, inferInstance, inferInstance, ht, hT, hP, ?_⟩
  intro H _ _ _ _ _
  obtain ⟨φ, hφ, hden, hcl⟩ := hG H
  obtain ⟨ψ, hψ, he⟩ := hK H φ hφ
  have hd : DenseRange ψ := by
    intro y
    exact closure_mono (show range φ ⊆ range ψ from by
      rintro _ ⟨g, rfl⟩; exact ⟨j g, he g⟩) (hden y)
  refine ⟨ψ, hψ, quotient ψ hψ hd ?_⟩
  intro U hU
  have h : j ⁻¹' U ∈ 𝓝 (1 : G) :=
    hj.continuous.continuousAt.preimage_mem_nhds (by simpa only [map_one])
  refine mem_of_superset (hcl _ h) (closure_mono ?_)
  rintro _ ⟨g, hg, rfl⟩
  exact ⟨j g, hg, he g⟩

end TopologyByExample.OpenProblems.Solutions.Projective

end _Consolidated_007

-- Source: TbeOp0244.lean
section _Consolidated_008

/-!
# Failure of the separable metrizable quotient property

Peng's Theorem A.2 in arXiv:2211.06831 gives stronger cardinal bounds for quotients.
For the catalogue question, a circle power acted on by a large discrete simple group suffices.

This file was written by Codex (OpenAI's AI model) working under the direction of Evgenii Pavlov.
-/

public section
namespace TopologyByExample.OpenProblems.Solutions.TbeOp0244

/-- A locally compact Hausdorff group containing a circle need not admit any
infinite separable metrizable quotient group. -/
theorem disproved :
    ¬ TopologicalGroups.LeidermanMorrisTkachenkoSeparableQuotientLocallyCompact := by
  obtain ⟨D, _, hs, hc⟩ := exists_large_simple_group
  exact disproved_of_large_simple D hc

end TopologyByExample.OpenProblems.Solutions.TbeOp0244

end
end _Consolidated_008

-- Source: TbeOp0688.lean
section _Consolidated_009

/-!
# TBE-OP-0688: the Sorgenfrey line is not a closed subspace of a Lindelöf group

We prove `disproved : ¬ ComfortSorgenfreyLineClosedInLindelofGroup`: no topological group whose
underlying space is Lindelöf contains a closed copy of the Sorgenfrey line `S`. (Neither the
Hausdorff property of the group nor commutativity is used.)

Suppose `e : S → G` is a closed embedding. Put `P t = e t` and `N t = e (-t)`. The cocountable
filter on `[0, 1]` is closed under countable intersections, so its image under `t ↦ P t * N t`
has a cluster point `y` in the Lindelöf space `G`; refine to an ultrafilter `F` along which
`P t * N t → y`. It contains no singleton and has a usual limit `a ∈ [0, 1]`. If `t > a` along
`F`, then `t → a` in `S`, so `P t → e a` and `N t = (P t)⁻¹ * (P t * N t) → (e a)⁻¹ * y`. As the
image of `e` is closed and `e` is an embedding, `-t` would converge in `S`, which is impossible
since `-t → -a` from below. The case `t < a` is symmetric.

Arhangel'skii states the question as Problem 24 in *Some problems and lines of investigation
in general topology*, Comment. Math. Univ. Carolin. 29 (1988), p. 621.

No published source recording this answer was found.

The argument and the Lean proof were written by OpenAI's Codex (GPT-6.2 Astra) and checked by
Claude agents and by Lean.

This file was written by OpenAI's Codex (GPT-6.2 Astra) and Claude (Anthropic's AI model) working
under the direction of Lucas Wiman (lucaswiman).
-/

public noncomputable section

open Set Filter Function Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0688

private theorem limit_in_domain {G : Type} [TopologicalSpace G]
    {e : SorgenfreyLine → G} (he : IsClosedEmbedding e) {F : Ultrafilter ℝ}
    {u : ℝ → SorgenfreyLine} {y : G} (hy : Tendsto (e ∘ u) F (𝓝 y)) :
    ∃ x, Tendsto u F (𝓝 x) := by
  obtain ⟨x, rfl⟩ := he.isClosed_range.mem_of_tendsto hy
    (Eventually.of_forall fun t => mem_range_self (u t))
  exact ⟨x, he.tendsto_nhds_iff.mpr hy⟩

/-- A closed copy of the lower-limit real line is impossible in a Lindelöf topological group. -/
theorem disproved : ¬ TopologicalGroups.ComfortSorgenfreyLineClosedInLindelofGroup := by
  rintro ⟨G, _, _, ht, h₂, hL, e, he⟩
  let P (t : ℝ) := e (SorgenfreyLine.toReal.symm t)
  let N (t : ℝ) := e (SorgenfreyLine.toReal.symm (-t))
  obtain ⟨F, a, y, ha, hy, hf⟩ := exists_joint_limit (fun t => P t * N t)
  rcases one_sided F a ha hf with ⟨hp, hn⟩ | ⟨hn, hp⟩
  · have hP : Tendsto P F (𝓝 (P a)) := (he.continuous.tendsto _).comp hp
    have hN : Tendsto N F (𝓝 ((P a)⁻¹ * y)) := by
      simpa only [inv_mul_cancel_left] using hP.inv.mul hy
    obtain ⟨z, hz⟩ := limit_in_domain he hN
    exact hn z hz
  · have hN : Tendsto N F (𝓝 (N a)) := (he.continuous.tendsto _).comp hn
    have hP : Tendsto P F (𝓝 (y * (N a)⁻¹)) := by
      simpa only [mul_inv_cancel_right] using hy.mul hN.inv
    obtain ⟨z, hz⟩ := limit_in_domain he hP
    exact hp z hz

end TopologyByExample.OpenProblems.Solutions.TbeOp0688

end
end _Consolidated_009

-- Source: TbeOp0692.lean
section _Consolidated_010

/-!
# Two obstructions to embedding metric spaces in finite-dimensional groups

The covering-dimension version of Mishchenko's problem (TBE-OP-0692) fails for a
completely metrizable hedgehog with continuum many spines. For the closed embedding
question of Dikranjan and Shakhmatov (TBE-OP-2454) countably many spines suffice.
Both counterexamples use the dimension bound one. Both embeddings would provide
maps of arbitrarily high-dimensional cubes separating the images of opposite faces.

J. Kulesza, *Spaces which do not embed in topological groups of the same dimension*,
Topology Appl. 50 (1993), 139–145, proved the obstruction for the hedgehog with ℵ₁
spines. This attribution is based on the abstract and the discussion after Remark 1.6
in T. Banakh and L. Zdomskyy, *Closed locally path-connected subspaces of
finite-dimensional groups are locally compact*. We did not consult Kulesza's full
proof. The countable closed-embedding example is Corollary 1.4 of Banakh and Zdomskyy.
Here we specialize the product construction of their Key Lemma 1.1 (§3) and
Dimension Lemma 2.1 to maps of finite cubes.

This file was written by Codex (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Topology TopologicalSpace Metric Filter
open scoped unitInterval

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0692

variable {G : Type} [TopologicalSpace G]

/-- In the uncountable case pull the parametrized subset back to the hedgehog.
A subspace of the parameter space is still separable, so it misses a punctured spine.
In the closed case the pullback is compact and must miss a point on each positive level. -/
private theorem misses_embedded_level {ι X : Type} [DecidableEq ι] [Zero ι] [Infinite ι]
    [TopologicalSpace X] [SecondCountableTopology X] [CompactSpace X]
    {f : Hedgehog ι → G} (hf : IsEmbedding f) (h : Uncountable ι ∨ IsClosedEmbedding f)
    (g : X → G) (hg : Continuous g) (u : I) (hu : u ≠ 0) :
    ∃ i, f (spine i u) ∉ range g := by
  rcases h with hi | hc
  · let D := g ⁻¹' range f
    have hpre (x : D) : ∃ y, f y = g x := x.property
    choose p hp using hpre
    have hpc : Continuous p := by
      rw [hf.continuous_iff, show f ∘ p = g ∘ Subtype.val from funext hp]
      exact hg.comp continuous_subtypeVal
    obtain ⟨i, hi⟩ := misses_spine p hpc
    refine ⟨i, ?_⟩
    rintro ⟨x, hx⟩
    let z : D := ⟨x, spine i u, hx.symm⟩
    exact hi u hu ⟨z, hf.injective ((hp z).trans hx)⟩
  · exact misses_level (hc.isCompact_preimage (isCompact_range hg)) u hu

variable [Group G] [IsTopologicalGroup G] [T2Space G]

private abbrev Box (d : ℕ) := Fin d → I

/-- Compactness of the faces makes separation uniform under small, independently
chosen changes of the right multiplier on each face. -/
private theorem separate_multipliers {d : ℕ} (F : Box d → G) (hF : Continuous F)
    (hs : ∀ (i : Fin d) (x y : Box d), x i = 0 → y i = 1 → F x ≠ F y) (c : G) :
    ∃ W ∈ 𝓝 c, ∀ (i : Fin d) (x y : Box d), x i = 0 → y i = 1 →
      ∀ a ∈ W, ∀ b ∈ W, F x * a ≠ F y * b := by
  let B (i : Fin d) : Set ((G × G) × Box d × Box d) :=
    {p | p.2.1 i = 0 ∧ p.2.2 i = 1 ∧ F p.2.1 * p.1.1 = F p.2.2 * p.1.2}
  have hc (i) : IsClosed (B i) :=
    (isClosed_eq ((continuous_apply i).comp continuous_snd.fst) continuous_const).inter
      ((isClosed_eq ((continuous_apply i).comp continuous_snd.snd) continuous_const).inter
        (isClosed_eq ((hF.comp continuous_snd.fst).mul continuous_fst.fst)
          ((hF.comp continuous_snd.snd).mul continuous_fst.snd)))
  have hgood : (⋂ i, (Prod.fst '' B i)ᶜ) ∈ 𝓝 (c, c) := by
    apply iInter_mem.mpr
    intro i
    apply (isClosedMap_fst_of_compactSpace (B i) (hc i)).isOpen_compl.mem_nhds
    rintro ⟨⟨⟨a, b⟩, x, y⟩, ⟨hx, hy, he⟩, hab⟩
    obtain ⟨rfl, rfl⟩ := Prod.mk.inj hab
    exact hs i x y hx hy (mul_right_cancel he)
  obtain ⟨U, hU, V, hV, hUV⟩ := mem_nhds_prod_iff.mp hgood
  refine ⟨U ∩ V, inter_mem hU hV, fun i x y hx hy a ha b hb he ↦ ?_⟩
  exact mem_iInter.mp (hUV (show (a, b) ∈ U ×ˢ V from ⟨ha.1, hb.2⟩)) i
    ⟨((a, b), x, y), ⟨hx, hy, he⟩, rfl⟩

variable {ι : Type} [DecidableEq ι] [Zero ι] [Infinite ι] {f : Hedgehog ι → G}

/-- Each step multiplies the previous map by the image of one short spine.
The new endpoint avoids every possible collision of the two new faces. -/
private theorem separated_cubes (hf : IsEmbedding f) (h : Uncountable ι ∨ IsClosedEmbedding f)
    (d : ℕ) : ∃ F : Box d → G, Continuous F ∧
      ∀ (i : Fin d) (x y : Box d), x i = 0 → y i = 1 → F x ≠ F y := by
  induction d with
  | zero => exact ⟨fun _ ↦ 1, continuous_const, fun i ↦ Fin.elim0 i⟩
  | succ d ih =>
    obtain ⟨F, hF, hs⟩ := ih
    obtain ⟨W, hW, hsep⟩ := separate_multipliers F hF hs (f vertex)
    obtain ⟨ε, hε, hball⟩ := Metric.mem_nhds_iff.mp (hf.continuous.continuousAt hW)
    obtain ⟨r, hpos, hr⟩ := exists_between (lt_min hε zero_lt_one)
    let u : I := ⟨r, hpos.le, (lt_min_iff.mp hr).2.le⟩
    let g (x : Box d × Box d) := (F x.1)⁻¹ * (F x.2 * f vertex)
    have hg : Continuous g :=
      (hF.comp continuous_fst).inv.mul ((hF.comp continuous_snd).mul continuous_const)
    obtain ⟨j, hj⟩ := misses_embedded_level hf h g hg u (unitInterval.coe_ne_zero.mp hpos.ne')
    let β (t : I) := f (spine j (u * t))
    have hb : Continuous β :=
      hf.continuous.comp ((continuous_spine j).comp (continuous_const.mul continuous_id))
    have hw (t : I) : β t ∈ W := by
      apply hball
      rw [mem_ball, height]
      exact lt_of_le_of_lt (show ((u * t : I) : ℝ) ≤ r from unitInterval.mul_le_left)
        (lt_min_iff.mp hr).1
    let tail (x : Box (d + 1)) : Box d := fun i ↦ x i.succ
    have ht : Continuous tail := continuous_pi fun i ↦ continuous_apply i.succ
    refine ⟨fun x ↦ F (tail x) * β (x 0), (hF.comp ht).mul (hb.comp (continuous_apply 0)), ?_⟩
    intro i x y hx hy
    cases i using Fin.cases with
    | zero =>
      intro he
      refine hj ⟨(tail y, tail x), ?_⟩
      simp only [hx, hy, β, mul_zero, spine_zero, mul_one] at he
      change (F (tail y))⁻¹ * (F (tail x) * f vertex) = f (spine j u)
      rw [he, inv_mul_cancel_left]
    | succ i => exact hsep i (tail x) (tail y) hx hy _ (hw _) _ (hw _)

/-- In finite covering dimension an embedded infinite metric hedgehog must have
countably many spines and a nonclosed image. -/
theorem no_embedding {n : ℕ} (hG : CoveringDimLe n G) (hf : IsEmbedding f)
    (h : Uncountable ι ∨ IsClosedEmbedding f) : False := by
  obtain ⟨F, hF, hs⟩ := separated_cubes hf h (n + 1)
  exact no_cube hG F hF hs

/-- TBE-OP-0692, the covering-dimension version of Mishchenko's problem, fails at `n = 1`. -/
theorem not_moscowMishchenkoCompleteMetricEmbedPreservingDim :
    ¬ TopologicalGroups.MoscowMishchenkoCompleteMetricEmbedPreservingDim := by
  intro h
  have := complete_hedgehog (ι := ℝ)
  obtain ⟨G, _, _, _, _, _, hG, f, hf⟩ := h 1 (Hedgehog ℝ) inferInstance dim_hedgehog
  exact no_embedding hG hf (.inl inferInstance)

/-- TBE-OP-2454, the closed embedding question of Dikranjan and Shakhmatov,
fails already for a metric hedgehog with countably many spines. -/
theorem not_dikranjanShakhmatovSeparableMetricClosedEmbedDim2nPlus1 :
    ¬ TopologicalGroups.DikranjanShakhmatovSeparableMetricClosedEmbedDim2nPlus1 := by
  intro h
  obtain ⟨G, _, _, _, _, _, _, hG, f, hf⟩ :=
    h 1 (Hedgehog ℕ) separable_hedgehog inferInstance dim_hedgehog
  exact no_embedding hG hf.isEmbedding (.inr hf)

end TopologyByExample.OpenProblems.Solutions.TbeOp0692

end
end _Consolidated_010

-- Source: TbeOp0478.lean
section _Consolidated_011

/-!
# TBE-OP-0478: no universal one-dimensional separable metrizable Abelian group

There is no separable metrizable Abelian Hausdorff topological group `G` of covering dimension at
most one into which every separable metrizable Abelian Hausdorff topological group of covering
dimension at most one embeds as a topological subgroup (`disproved`).

Suppose `G` were one. The real line `L` (written multiplicatively) and the circle `C` both have
covering dimension at most one, so they embed in `G` as subgroups. A locally compact subgroup of a
Hausdorff group is closed, so the copy of `L` is closed; its intersection with the compact copy of
`C` is then a compact subgroup of the line, hence trivial. Consequently
`(s, t) ↦ φ s * ψ (exp (π i t))` is a continuous injection of the square `[0, 1]²` into `G`, a
closed embedding since the square is compact. But the square does not have covering dimension at
most one (`not_coveringDimLe_one_of_isClosedEmbedding`, via Brouwer's theorem on the dimension of
cubes), and covering dimension passes to closed subspaces. The facts that the line and the circle
have covering dimension at most one are `realLine_coveringDimLe_one` and
`circle_coveringDimLe_one`; the refinement and shrinking forms of covering dimension are translated
by `TbeOp1242.coveringDimLe_of_coveringDimLe_shrink` and its converse.

The source read is D. Dikranjan and D. Shakhmatov, "Selected topics from the structure theory of
topological groups", *Open Problems in Topology II* (2007), Ch. 41, Question 7, p. 390, which asks,
for each infinite cardinal `τ` and natural number `n`, for an (Abelian) group of dimension at most
`n` and weight at most `τ` containing a copy of every such group; the case `τ = ω` is attributed
there to Arhangel'skii. The statement formalized here is the countable-weight Abelian case, with
all `n` taken together; it is refuted at `n = 1`. The same argument, with `ℝⁿ` in place of the
line, works for every `n ≥ 1` (this is not formalized); the case `n = 0` is not addressed
here. The answer is elementary for the question as printed.

The argument was proposed by an AI model (OpenAI's Codex, GPT-6.2 Astra) and checked by the agents
and by Lean. No published source recording this answer was found. Not claimed as new (it may well
be known); not checked by a human.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Topology Filter Real TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0478

/-- The real line has covering dimension at most one. -/
theorem realLine_coveringDimLe_one : OpenProblems.CoveringDimLe 1 ℝ := by
  have : EmbeddableInRealLine ℝ := ⟨⟨id, IsEmbedding.id⟩⟩
  exact TbeOp1242.coveringDimLe_of_coveringDimLe_shrink
    (PolishSpaces.embeddableInRealLine_dimAtMostOne (X := ℝ)).out

/-- The circle has covering dimension at most one. -/
theorem circle_coveringDimLe_one : OpenProblems.CoveringDimLe 1 Circle :=
  TbeOp1242.coveringDimLe_of_coveringDimLe_shrink PolishSpaces.circle_dimAtMostOne.out

/-- A space containing a closed copy of the square `[0, 1]²` does not have covering dimension at
most one. -/
theorem not_coveringDimLe_one_of_isClosedEmbedding {X : Type*} [TopologicalSpace X]
    {f : (Fin 2 → unitInterval) → X}
    (hf : IsClosedEmbedding f) : ¬OpenProblems.CoveringDimLe 1 X := fun h ↦
  PolishSpaces.not_coveringDimLe_fin_unitInterval 1
    (PolishSpaces.coveringDimLe_of_isClosedEmbedding hf
      (TbeOp1242.coveringDimLe_shrink_of_coveringDimLe h))

/-- The range of an embedding of a locally compact space into a Hausdorff space is locally closed
at each of its points. -/
theorem isLocallyClosedAt_range {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]
    [LocallyCompactSpace X] [T2Space Y] {f : X → Y} (hf : IsEmbedding f) (x : X) :
    IsLocallyClosedAt (range f) (f x) := by
  obtain ⟨K, hK, hKx⟩ := exists_compact_mem_nhds x
  rw [hf.isInducing.nhds_eq_comap] at hKx
  obtain ⟨U, hU, hUK⟩ := mem_comap.1 hKx
  have hfK : IsClosed (f '' K) := (hK.image hf.continuous).isClosed
  refine isLocallyClosedAt_iff_exists_inter_closure_subset.2
    ⟨interior U, interior_mem_nhds.2 hU, ?_⟩
  calc interior U ∩ closure (range f) ⊆ closure (interior U ∩ range f) :=
        isOpen_interior.inter_closure
    _ ⊆ f '' K := by
        refine hfK.closure_subset_iff.2 ?_
        rintro _ ⟨hy, z, rfl⟩
        exact ⟨z, hUK (show f z ∈ U from interior_subset hy), rfl⟩
    _ ⊆ range f := image_subset_range f K

/-- The image of a locally compact group under an embedding homomorphism into a Hausdorff group
is closed. -/
theorem isClosed_range_of_isEmbedding {H G : Type*} [Group H] [TopologicalSpace H]
    [LocallyCompactSpace H] [Group G] [TopologicalSpace G] [IsTopologicalGroup G] [T2Space G]
    (φ : H →* G) (hφ : IsEmbedding φ) : IsClosed (range φ) := by
  have h := φ.range.isClosed_of_isLocallyClosedAt (x := φ 1) ⟨1, rfl⟩
  rw [MonoidHom.coe_range] at h
  exact h (isLocallyClosedAt_range hφ 1)

/-- A compact subgroup of the real line (written multiplicatively) is trivial. -/
theorem eq_one_of_isCompact {S : Subgroup (Multiplicative ℝ)}
    (hS : IsCompact (S : Set (Multiplicative ℝ))) {a : Multiplicative ℝ} (ha : a ∈ S) : a = 1 := by
  obtain ⟨C, hC⟩ := hS.exists_bound_of_continuousOn
    (f := fun b : Multiplicative ℝ ↦ b.toAdd) continuous_toAdd.continuousOn
  by_contra hne
  have hpos : 0 < ‖a.toAdd‖ := norm_pos_iff.2 fun h ↦ hne (toAdd_eq_zero.1 h)
  obtain ⟨n, hn⟩ := exists_nat_gt (C / ‖a.toAdd‖)
  have hb := hC (a ^ n) (S.pow_mem ha n)
  rw [toAdd_pow, nsmul_eq_mul, norm_mul, Real.norm_natCast] at hb
  rw [div_lt_iff₀ hpos] at hn
  linarith

/-- If the line and the circle embed as subgroups of a Hausdorff group, the two copies meet only
in the identity. -/
theorem eq_one_of_mem_range {G : Type*} [Group G] [TopologicalSpace G] [IsTopologicalGroup G]
    [T2Space G] (φ : Multiplicative ℝ →* G) (hφ : IsEmbedding φ) (ψ : Circle →* G)
    (hψ : Continuous ψ) {a : Multiplicative ℝ} (ha : φ a ∈ range ψ) : a = 1 := by
  let S : Subgroup (Multiplicative ℝ) := ψ.range.comap φ
  have hcpt : IsCompact (φ '' (S : Set (Multiplicative ℝ))) := by
    have : φ '' (S : Set (Multiplicative ℝ)) = range ψ ∩ range φ := by
      ext y
      constructor
      · rintro ⟨b, hb, rfl⟩
        exact ⟨hb, b, rfl⟩
      · rintro ⟨hy, b, rfl⟩
        exact ⟨b, hy, rfl⟩
    rw [this]
    exact (isCompact_range hψ).inter_right (isClosed_range_of_isEmbedding φ hφ)
  exact eq_one_of_isCompact (hφ.isInducing.isCompact_iff.2 hcpt) (S := S) ha

/-- If the line and the circle embed as subgroups of a commutative Hausdorff group `G`, then the
square `[0, 1]²` has a closed embedding into `G`. -/
theorem exists_isClosedEmbedding_square {G : Type*} [CommGroup G] [TopologicalSpace G]
    [IsTopologicalGroup G] [T2Space G] (φ : Multiplicative ℝ →* G) (hφ : IsEmbedding φ)
    (ψ : Circle →* G) (hψ : IsEmbedding ψ) :
    ∃ f : (Fin 2 → unitInterval) → G, IsClosedEmbedding f := by
  let f : (Fin 2 → unitInterval) → G := fun x ↦
    φ (Multiplicative.ofAdd (x 0 : ℝ)) * ψ (Circle.exp (π * (x 1 : ℝ)))
  have hf : Continuous f := by
    refine (hφ.continuous.comp ?_).mul (hψ.continuous.comp ?_)
    · exact continuous_ofAdd.comp (continuous_subtypeVal.comp (continuous_apply 0))
    · exact Circle.exp.continuous.comp
        (continuous_const.mul (continuous_subtypeVal.comp (continuous_apply 1)))
  refine ⟨f, hf.isClosedEmbedding fun x y hxy ↦ ?_⟩
  have hφψ : φ (Multiplicative.ofAdd (x 0 : ℝ) / Multiplicative.ofAdd (y 0 : ℝ)) =
      ψ (Circle.exp (π * (y 1 : ℝ)) / Circle.exp (π * (x 1 : ℝ))) := by
    rw [map_div, map_div, div_eq_div_iff_mul_eq_mul]
    simpa only [f, mul_comm] using hxy
  have h0 := eq_one_of_mem_range φ hφ ψ hψ.continuous ⟨_, hφψ.symm⟩
  rw [div_eq_one] at h0
  have h0' : x 0 = y 0 := Subtype.ext (Multiplicative.ofAdd.injective h0)
  rw [h0, div_self', map_one, eq_comm, map_div, div_eq_one] at hφψ
  have h1 := Circle.exp_injOn_Icc (a := 0) (b := π) (by linarith [pi_pos])
    ⟨mul_nonneg pi_pos.le (x 1).property.1, mul_le_of_le_one_right pi_pos.le (x 1).property.2⟩
    ⟨mul_nonneg pi_pos.le (y 1).property.1, mul_le_of_le_one_right pi_pos.le (y 1).property.2⟩
    (hψ.injective hφψ.symm)
  have h1' : x 1 = y 1 := Subtype.ext (mul_left_cancel₀ pi_pos.ne' h1)
  funext i
  fin_cases i
  · exact h0'
  · exact h1'

/-- **TBE-OP-0478.** There is no separable metrizable Abelian Hausdorff topological group of
covering dimension at most one that contains a copy of every such group as a topological
subgroup: the real line and the circle would force a closed copy of the square. -/
theorem disproved : ¬TopologicalGroups.ArhangelskiiUniversalSeparableMetricAbelianGroupDimN := by
  intro h
  obtain ⟨G, _, _, _, _, _, _, hdim, huniv⟩ := h 1
  have : T2Space (Multiplicative ℝ) := inferInstanceAs (T2Space ℝ)
  have : SeparableSpace (Multiplicative ℝ) := inferInstanceAs (SeparableSpace ℝ)
  have : MetrizableSpace (Multiplicative ℝ) := inferInstanceAs (MetrizableSpace ℝ)
  obtain ⟨φ, hφ⟩ := huniv (Multiplicative ℝ) inferInstance inferInstance inferInstance
    inferInstance realLine_coveringDimLe_one
  obtain ⟨ψ, hψ⟩ := huniv Circle inferInstance inferInstance inferInstance inferInstance
    circle_coveringDimLe_one
  obtain ⟨f, hf⟩ := exists_isClosedEmbedding_square φ hφ ψ hψ
  exact not_coveringDimLe_one_of_isClosedEmbedding hf hdim

end TopologyByExample.OpenProblems.Solutions.TbeOp0478

end
end _Consolidated_011

-- Source: TbeOp2874.lean
section _Consolidated_012

/-!
# TBE-OP-2874: a countably tight group which is not `p`-sequential for any `p`

We prove `disproved : ¬ TopologicalGroups.ComfortCountablyTightGroupIsPSequential`, a negative
answer to Comfort's Question 1A.12 in *Open Problems in Topology* (1990), as printed there: a
Hausdorff topological group of countable tightness need not be `p`-sequential for any free
ultrafilter `p` on `ℕ`.

For each free ultrafilter `q` let `H q` be the group `ℕ →₀ ℤ` with the group topology in which
`x ↦ x` restricted to `ℕ \ A` (into the discrete group) is continuous for every `A ∈ q`; the
basis vectors `eₙ` tend to `0` along `q`, and a sequence of basis vectors that is not
`p`-almost constant can have a `p`-limit only if its index map sends `p` to `q`. The group `G`
is the subgroup of countably supported elements of `∏_q H q`, with the product topology. It has
countable tightness because every factor is countable (a countable set of points realising
every finite pattern on the coordinates of a countable support is enough). Given `p`, choose
`q` outside the `𝔠` many Rudin–Keisler images of `p` (there are `2^𝔠` free ultrafilters); then
the copy of `{eₙ}` on the `q`-axis is not closed but contains the `p`-limits of all its
sequences. The group has cardinality greater than `𝔠`, as it must by García-Ferreira's theorem
recorded beside the question. No published source recording this answer was found; the
argument may well be known or folklore.

The proof was written by OpenAI's Codex (GPT-6.2 Astra) and checked by Claude agents and by
Lean.

This file was written by OpenAI's Codex (GPT-6.2 Astra) and Claude (Anthropic's AI model) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

open Set Filter Topology

namespace TopologyByExample.OpenProblems.Solutions.TbeOp2874

/-- The subgroup of elements with countable support in the product of the ultrafilter groups. -/
def sigmaGroup : AddSubgroup (∀ q, Fiber q) where
  carrier := {v | {q | v q ≠ 0}.Countable}
  zero_mem' := by simp only [ne_eq, mem_ofPred_eq, Pi.zero_apply, not_true_eq_false, ofPred_false,
      countable_empty]
  add_mem' := by
    intro x y hx hy
    exact (hx.union hy).mono fun q hq ↦ by
      by_contra h
      apply hq
      simp_all only [ne_eq, mem_ofPred_eq, Pi.add_apply, mem_union, not_or, not_not, add_zero]
  neg_mem' := by intro x hx; simpa only [ne_eq, mem_ofPred_eq, Pi.neg_apply, neg_eq_zero] using hx

private theorem tight : CountablyTightSpace sigmaGroup :=
  countable_tightness IsInducing.subtypeVal 0 (fun x ↦ x.property)

/-- Inclusion of one coordinate group into the subgroup with countable support. -/
def axis (q : BetaNatRemainder) (x : Fiber q) : sigmaGroup := by
  classical
  refine ⟨Pi.single q x, (countable_singleton q).mono fun i h ↦ ?_⟩
  by_contra hn
  exact h (Pi.single_eq_of_ne hn _)

private theorem continuous_axis (q : BetaNatRemainder) : Continuous (axis q) := by
  classical
  apply IsInducing.subtypeVal.continuous_iff.mpr
  apply continuous_pi
  intro i
  by_cases h : i = q
  · subst i
    simp only [axis, Function.comp_apply, Pi.single_eq_same]
    exact continuous_id
  · simpa [axis, Pi.single_eq_of_ne h] using
      (continuous_const : Continuous (fun _ : Fiber q ↦ (0 : Fiber i)))

private theorem refutes (p : BetaNatRemainder) :
    ∃ F : Set sigmaGroup, ¬ IsClosed F ∧
      ∀ (s : ℕ → sigmaGroup) y, (∀ n, s n ∈ F) → Tendsto s p.val (𝓝 y) → y ∈ F := by
  classical
  obtain ⟨q, hq⟩ := exists_outside p.val
  let f := axis q ∘ point q
  refine ⟨range f, ?_, ?_⟩
  · intro hc
    have hz := hc.mem_of_tendsto
      ((continuous_axis q).continuousAt.tendsto.comp (tendsto_point q))
      (Eventually.of_forall fun n ↦ mem_range_self (f := f) n)
    obtain ⟨n, hn⟩ := hz
    have he := congrArg (fun y : sigmaGroup ↦ y.val q) hn
    exact point_ne_zero q n (by simpa [f, axis] using he)
  · intro s y hs hlim
    choose u hu using hs
    have he : s = f ∘ u := funext fun j ↦ (hu j).symm
    rw [he] at hlim
    by_cases h : ∃ k, ∀ᶠ j in p.val, u j = k
    · obtain ⟨k, hk⟩ := h
      have ht : Tendsto (f ∘ u) p.val (𝓝 (f k)) :=
        tendsto_const_nhds.congr' (hk.mono fun j hj ↦ by simp only [Function.comp_apply, hj])
      exact ⟨k, (tendsto_nhds_unique hlim ht).symm⟩
    · have hπ := ((continuous_apply q).comp
        (continuous_subtypeVal : Continuous (Subtype.val : sigmaGroup → _))).continuousAt (x := y)
      have ht : Tendsto (point q ∘ u) p.val (𝓝 (y.val q)) := by
        simpa [Function.comp_def, f, axis] using hπ.tendsto.comp hlim
      exact (hq u (map_eq_of_tendsto ht fun k hk ↦ h ⟨k, hk⟩)).elim

/-- The countably supported product is a Hausdorff topological group of countable tightness,
but no free ultrafilter detects its closed subsets by sequence limits. -/
theorem disproved : ¬ TopologicalGroups.ComfortCountablyTightGroupIsPSequential := by
  intro h
  have ht : @IsTopologicalGroup (Multiplicative sigmaGroup)
      (inferInstance : TopologicalSpace sigmaGroup) _ :=
    { continuous_mul := (continuous_add : Continuous fun p : sigmaGroup × sigmaGroup ↦ p.1 + p.2)
      continuous_inv := (continuous_neg : Continuous fun x : sigmaGroup ↦ -x) }
  obtain ⟨p, hp⟩ := @h (Multiplicative sigmaGroup) _ (inferInstance : TopologicalSpace sigmaGroup)
    ht (inferInstance : T2Space sigmaGroup) tight
  obtain ⟨F, hn, hF⟩ := refutes p
  exact hn (hp F hF)

end TopologyByExample.OpenProblems.Solutions.TbeOp2874

end
end _Consolidated_012

-- Source: TransversalHeisenberg/Topologies.lean
section _Consolidated_013

/-!
# Two topologies on the Boolean Heisenberg group

Either the character coordinate or its compact partner may be made discrete. On the other
coordinate we keep exactly the continuity needed for evaluation.

This file was written by Codex (OpenAI, GPT-6) under the direction of Evgenii Pavlov.
-/

@[expose] public section
noncomputable section
open Set Filter TopologicalSpace Topology Function
namespace TopologyByExample.OpenProblems.Solutions.TransversalHeisenberg

/-- A product topology given by topologies on the two noncentral coordinates. -/
@[instance_reducible] def top (tD : TopologicalSpace D) (tE : TopologicalSpace E)
    : TopologicalSpace H :=
  .induced coord inferInstance

section
-- Both coordinates will carry two different topologies.
set_option linter.concreteInstances false
variable [tD : TopologicalSpace D] [tE : TopologicalSpace E]
/-- The group topology in this section uses the two specified factor topologies. -/
local instance : TopologicalSpace H := top tD tE

lemma coord_emb : IsEmbedding coord := ⟨⟨rfl⟩, coord.injective⟩

lemma cont_d : Continuous H.d := continuous_fst.comp coord_emb.continuous
lemma cont_e : Continuous H.e := continuous_fst.comp (continuous_snd.comp coord_emb.continuous)
lemma cont_z : Continuous H.z := continuous_snd.comp (continuous_snd.comp coord_emb.continuous)

theorem top_t2 [T2Space D] [T2Space E] : T2Space H := coord_emb.t2Space

theorem top_group [IsTopologicalAddGroup D] [IsTopologicalAddGroup E]
    (hev : Continuous fun p : D × E => p.1 p.2) : IsTopologicalGroup H where
  continuous_mul := by
    apply coord_emb.continuous_iff.mpr
    exact ((cont_d.comp continuous_fst).add (cont_d.comp continuous_snd)).prodMk
      (((cont_e.comp continuous_fst).add (cont_e.comp continuous_snd)).prodMk
        (((cont_z.comp continuous_fst).add (cont_z.comp continuous_snd)).add
          (hev.comp ((cont_d.comp continuous_fst).prodMk (cont_e.comp continuous_snd)))))
  continuous_inv := by
    apply coord_emb.continuous_iff.mpr
    exact cont_d.neg.prodMk (cont_e.neg.prodMk (cont_z.neg.add (hev.comp (cont_d.prodMk cont_e))))

end

/-- The first topology makes characters discrete and the product coordinate compact. -/
@[instance_reducible] def first : TopologicalSpace H := @top ⊥ inferInstance

theorem first_group : @IsTopologicalGroup H first _ := by
  let : TopologicalSpace D := ⊥
  have : DiscreteTopology D := ⟨rfl⟩
  exact top_group (continuous_prod_of_discrete_left.mpr fun d : D => d.continuous)

theorem first_t2 : @T2Space H first := by
  let : TopologicalSpace D := ⊥
  have : DiscreteTopology D := ⟨rfl⟩
  exact top_t2

/-- Pointwise convergence of all characters on the product. -/
@[instance_reducible] def weak : TopologicalSpace D :=
  .induced (fun d : D => (d : E → B)) inferInstance

section
/-- The character topology in this section is pointwise convergence. -/
local instance : TopologicalSpace D := weak
lemma weak_emb : IsEmbedding (fun d : D => (d : E → B)) := ⟨⟨rfl⟩, DFunLike.coe_injective⟩
theorem weak_t2 : T2Space D := weak_emb.t2Space
theorem weak_group : IsTopologicalAddGroup D where
  continuous_add := by
    apply weak_emb.continuous_iff.mpr
    exact (weak_emb.continuous.comp continuous_fst).add (weak_emb.continuous.comp continuous_snd)
  continuous_neg := by
    apply weak_emb.continuous_iff.mpr
    exact weak_emb.continuous.neg
theorem weak_eval (e : E) : Continuous fun d : D => d e :=
  (continuous_apply e).comp weak_emb.continuous
end

/-- The second topology makes the product coordinate discrete and the characters pointwise. -/
@[instance_reducible] def second : TopologicalSpace H := @top weak ⊥

theorem second_group : @IsTopologicalGroup H second _ := by
  let : TopologicalSpace D := weak
  have : IsTopologicalAddGroup D := weak_group
  let : TopologicalSpace E := ⊥
  have : DiscreteTopology E := ⟨rfl⟩
  exact top_group (continuous_prod_of_discrete_right.mpr weak_eval)

theorem second_t2 : @T2Space H second := by
  let : TopologicalSpace D := weak
  have : T2Space D := weak_t2
  let : TopologicalSpace E := ⊥
  have : DiscreteTopology E := ⟨rfl⟩
  exact top_t2

end TopologyByExample.OpenProblems.Solutions.TransversalHeisenberg

end
end
end _Consolidated_013

-- Source: TbeOp0052.lean
section _Consolidated_014

/-!
# An unconditionally closed subset that is not algebraic

The witness is a set of involutions in a central extension over the field with two
elements. It is closed in every Hausdorff group topology, while the identity is a
point of its Zariski closure outside the set.

Poór and Rinot, *A Shelah group in ZFC* (2025), prove the same existence statement
with a different group. The proof here constructs its witness directly.

This file was written by Codex (OpenAI) under the direction of Evgenii Pavlov.
-/

public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0052

open MarkovWitness GroupTopologies

/-- There is a group with an unconditionally closed subset that is not algebraic. -/
theorem proved : TopologicalGroups.MoscowZfcUnconditionallyClosedNonAlgebraic := by
  refine ⟨G, inferInstance, A, isClosed_A, ?_⟩
  intro h
  exact Words.not_closed_of_fresh A one_not_mem fresh (isClosed_zariskiTopology_iff.mpr h)

end TopologyByExample.OpenProblems.Solutions.TbeOp0052

end
end _Consolidated_014

-- Source: MarkovSubgroup.lean
section _Consolidated_015

/-!
# Failure of subgroup heredity for equality of the Markov and Zariski topologies

The regular action realizes the Markov witness group as a subgroup of a symmetric
group. Equality of the two topologies holds in the ambient group, while the
unconditionally closed set of involutions in the subgroup is not algebraic.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Function Set Topology TopologyByExample.GroupTopologies
namespace TopologyByExample.OpenProblems.Solutions.MarkovSubgroup
open MarkovWitness

private theorem closed_image {X Y : Type} [Group X] [Group Y] (e : X ≃* Y)
    {D : Set X} (h : IsUnconditionallyClosed D) : IsUnconditionallyClosed (e.symm ⁻¹' D) := by
  intro t ht ht2
  let : TopologicalSpace X := TopologicalSpace.induced e t
  have hind : Topology.IsInducing e := ⟨rfl⟩
  have hEmb : Topology.IsEmbedding e := ⟨hind, e.injective⟩
  let homeo := e.toEquiv.toHomeomorphOfIsInducing hind
  exact (h _ (isTopologicalGroup_induced e) hEmb.t2Space).preimage homeo.symm.continuous

private theorem not_closed_image {Y : Type} [Group Y] (e : G ≃* Y) :
    ¬ IsClosed[zariskiTopology Y] (e.symm ⁻¹' A) := by
  classical
  apply Words.not_closed_of_fresh
  · simpa only [mem_preimage, map_one] using one_not_mem
  · intro S
    obtain ⟨a, ha, ha2, haS, hc⟩ := fresh (S.image e.symm)
    refine ⟨e a, by simpa using ha, by simp [← map_mul, ha2], ?_, ?_⟩
    · intro hS
      exact haS (Finset.mem_image.mpr ⟨e a, hS, e.symm_apply_apply a⟩)
    · intro g hg
      simpa only [
          MulEquiv.apply_symm_apply] using (hc (e.symm g) (Finset.mem_image_of_mem _ hg)).map e

private theorem witness_infinite : Infinite G := by
  classical
  apply Infinite.of_not_fintype
  intro hf
  obtain ⟨b, _, _, hb, _⟩ := fresh Finset.univ
  exact hb (Finset.mem_univ b)

private abbrev Algebraic {X : Type} [Group X] (F : Set X) :=
  ∃ ℱ : Set (Finset (List (X ⊕ Bool))), F = ⋂ S ∈ ℱ, ⋃ w ∈ S,
    {x : X | w.foldl (fun (a : X) t => a * match t with
      | Sum.inl c => c | Sum.inr true => x | Sum.inr false => x⁻¹) 1 = 1}

private theorem algebraic_iff {X : Type} [Group X] {F : Set X} :
    Algebraic F ↔ IsClosed[zariskiTopology X] F := by
  rw [isClosed_zariskiTopology_iff]
  rfl

private theorem subgroup_obstruction {X : Type} [Infinite X]
    (H : Subgroup (Equiv.Perm X)) (e : G ≃* H)
    (h : TopologicalGroups.DikranjanShakhmatovClassMClosedUnderSubgroups) : False := by
  apply not_closed_image e
  apply algebraic_iff.mp
  obtain ⟨ℱ, hℱ⟩ := h (Equiv.Perm X) (fun _ hF => algebraic_iff.mpr
    (isClosed_zariskiTopology_perm_of_isUnconditionallyClosed hF)) H _ (closed_image e isClosed_A)
  refine ⟨ℱ, hℱ.trans ?_⟩
  refine Set.iInter₂_congr fun S _ => Set.iUnion₂_congr fun w _ => Set.ext fun x => ?_
  refine Iff.of_eq (congrArg (· = 1) (List.foldl_ext _ _ _ fun acc t _ => ?_))
  rcases t with c | _ | _ <;> rfl

/-- The regular representation embeds a group outside class M into a group in class M. -/
theorem disproved : ¬ TopologicalGroups.DikranjanShakhmatovClassMClosedUnderSubgroups := by
  let := witness_infinite
  let φ := MulAction.toPermHom G G
  have hi : Injective φ := by
    intro a b hab
    simpa [φ] using congrArg (fun f : Equiv.Perm G => f 1) hab
  exact subgroup_obstruction φ.range (MonoidHom.ofInjective hi)

end TopologyByExample.OpenProblems.Solutions.MarkovSubgroup

end
end _Consolidated_015

-- Source: TbeOp2455.lean
section _Consolidated_016

/-!
# The Zariski and Markov topologies of the symmetric group on `ℵ₁` points coincide

Problem TBE-OP-2455 (Dikranjan and Shakhmatov, Question 38) asks whether, for a set `X` of
cardinality `ℵ₁`, every unconditionally closed subset of the symmetric group `Equiv.Perm X` (one
closed in every Hausdorff group topology) is closed in the Zariski topology, that is, is an
intersection of finite unions of solution sets of one-variable equations with constants.

The answer is yes, by a theorem of Banakh, Guran and Protasov (2012, Theorem 2.1 and
Corollary 3.1): for every infinite `X`, the Zariski topology of `Equiv.Perm X` equals the
topology of pointwise convergence, which is a Hausdorff group topology; hence the Zariski,
Markov and pointwise topologies all coincide. The general results are in
`TopologyByExample.OpenProblems.Solutions.PermTopology`; here they are specialised to the problem.

Sections 1–4 of the arXiv version of the paper of Banakh, Guran and Protasov were read directly
in writing these files; Dikranjan and Shakhmatov's question was checked only through its citation
in that paper.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Cardinal TopologyByExample.GroupTopologies

namespace TopologyByExample.OpenProblems.Solutions.TbeOp2455

/-- **TBE-OP-2455** holds: for `#X = ℵ₁` (indeed for every infinite `X`), every
unconditionally closed subset of `Equiv.Perm X` is Zariski-closed. -/
theorem proved :
    TopologicalGroups.DikranjanShakhmatovSymmetricGroupUncountableZariskiEqMarkov := by
  intro X hX F hF
  have hinf : ℵ₀ ≤ #X := by
    rw [hX]
    exact aleph0_le_aleph 1
  have : Infinite X := Cardinal.infinite_iff.2 hinf
  obtain ⟨ℱ, hℱ⟩ := isClosed_zariskiTopology_iff.1
    (isClosed_zariskiTopology_perm_of_isUnconditionallyClosed hF)
  refine ⟨ℱ, hℱ.trans ?_⟩
  refine Set.iInter₂_congr fun S _ => Set.iUnion₂_congr fun w _ => Set.ext fun x => ?_
  refine Iff.of_eq (congrArg (· = 1) (List.foldl_ext _ _ _ fun acc t _ => ?_))
  rcases t with c | _ | _ <;> rfl

end TopologyByExample.OpenProblems.Solutions.TbeOp2455

end
end _Consolidated_016

-- Source: TbeOp2456.lean
section _Consolidated_017

/-!
# A compactum with a separately continuous Mal'tsev operation but no continuous one

Problem TBE-OP-2456 (Moscow Question 2.12, Open Problems in Topology II, attributed to
E. A. Reznichenko and V. V. Uspenskij) asks whether a compact Hausdorff space admitting a separately
continuous Mal'tsev operation must admit a jointly continuous one. The answer is no: the figure
eight, the union `W` of the two coordinate circles in the torus, is a counterexample.

There is a retraction of the torus onto `W` that is continuous on every horizontal and every
vertical circle (`exists_pinch`): one coordinate of the image runs once around the circle along an
interval whose position depends on the other coordinate, and the interval shrinks to a point from
one side. Composing it with `(x, y, z) ↦ x - y + z` gives a separately continuous Mal'tsev
operation on `W`. A jointly continuous Mal'tsev operation `M` would give the continuous retraction
`(s, t) ↦ M((s, 0), (0, 0), (0, t))` of the torus onto `W`, which does not exist
(`noRetraction`, proved by lifting to the square and Brouwer's fixed point theorem).

The witness is compact and metrizable. The printed wording of the source question was not read;
the statement follows the catalogue's description.

The construction and proof were written by an AI model (OpenAI's Codex, GPT-6.2 Astra) and
checked by Claude agents and by Lean. No published source recording this answer was found. Not
claimed as new (it may well be known); not checked by a human.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

public section

open Set Topology

namespace TopologyByExample.OpenProblems.Solutions.TbeOp2456

private theorem continuous_axes {Z : Type*} [TopologicalSpace Z] (f : C₁ × C₁ → Z)
    (h : Continuous (fun t ↦ f (t, 0))) (v : Continuous (fun t ↦ f (0, t))) :
    Continuous (fun p : W ↦ f p.val) := by
  let A := {p : W | p.val.1 = 0}
  let B := {p : W | p.val.2 = 0}
  have ha : IsClosed A := isClosed_eq (continuous_fst.comp continuous_subtypeVal) continuous_const
  have hb : IsClosed B := isClosed_eq (continuous_snd.comp continuous_subtypeVal) continuous_const
  have hu : A ∪ B = univ := eq_univ_iff_forall.mpr fun p ↦ p.property
  rw [← continuousOn_univ, ← hu]
  apply ContinuousOn.union_of_isClosed _ _ ha hb
  · apply (v.comp (continuous_snd.comp continuous_subtypeVal)).continuousOn.congr
    rintro ⟨⟨x,y⟩, he⟩ hx
    change x = 0 at hx
    subst x
    rfl
  · apply (h.comp (continuous_fst.comp continuous_subtypeVal)).continuousOn.congr
    rintro ⟨⟨x,y⟩, he⟩ hy
    change y = 0 at hy
    subst y
    rfl

private def hor (x : C₁) : W := ⟨(x,0), Or.inr rfl⟩
private def ver (x : C₁) : W := ⟨(0,x), Or.inl rfl⟩

private theorem continuous_hor : Continuous hor :=
  (continuous_id.prodMk continuous_const).subtype_mk _
private theorem continuous_ver : Continuous ver :=
  (continuous_const.prodMk continuous_id).subtype_mk _

/-- The figure eight admits a separately continuous Mal'tsev operation and no jointly
continuous Mal'tsev operation. -/
theorem disproved : ¬ TopologicalGroups.MoscowCompactSeparatelyContinuousMaltsevIsMaltsev := by
  intro claim
  have closed : IsClosed {p : C₁ × C₁ | p.1 = 0 ∨ p.2 = 0} :=
    (isClosed_eq continuous_fst continuous_const).union
      (isClosed_eq continuous_snd continuous_const)
  have cmp : CompactSpace W := isCompact_iff_compactSpace.mp closed.isCompact
  obtain ⟨r, hr, hs, hfix⟩ := exists_pinch
  let R (p : C₁ × C₁) := r p.1 p.2
  let m (x y z : W) := R (x.val - y.val + z.val)
  have left (x y : W) : m x y y = x := by simpa [m] using hfix x
  have right (x y : W) : m x x y = y := by simpa [m] using hfix y
  have addR (b : C₁ × C₁) : Continuous (fun x : W ↦ R (x.val + b)) := by
    apply continuous_axes (fun p ↦ R (p + b))
    · simpa [R, Function.comp_def] using (hr b.2).comp (continuous_id.add_const b.1)
    · simpa [R, Function.comp_def] using (hs b.1).comp (continuous_id.add_const b.2)
  have subR (b : C₁ × C₁) : Continuous (fun x : W ↦ R (b - x.val)) := by
    apply continuous_axes (fun p ↦ R (b - p))
    · simpa [R, Function.comp_def] using (hr b.2).comp
        (continuous_const.sub continuous_id (f := fun _ ↦ b.1))
    · simpa [R, Function.comp_def] using (hs b.1).comp
        (continuous_const.sub continuous_id (f := fun _ ↦ b.2))
  have hfirst (y z : W) : Continuous (fun x ↦ m x y z) := by
    apply (addR (z.val - y.val)).congr
    intro x
    exact congrArg R (by abel)
  have hmiddle (x z : W) : Continuous (fun y ↦ m x y z) := by
    apply (subR (x.val + z.val)).congr
    intro y
    exact congrArg R (by abel)
  have hlast (x y : W) : Continuous (m x y) := by
    apply (addR (x.val - y.val)).congr
    intro z
    exact congrArg R (add_comm _ _)
  obtain ⟨M, hl, hk, hM⟩ := claim W cmp inferInstance ⟨m, left, right, hfirst, hmiddle, hlast⟩
  let F (p : C₁ × C₁) := M (hor p.1) (hor 0) (ver p.2)
  apply noRetraction F (hM.comp ((continuous_hor.comp continuous_fst).prodMk
    (continuous_const.prodMk (continuous_ver.comp continuous_snd))))
  rintro ⟨⟨x,y⟩, hx | hy⟩
  · change x = 0 at hx
    subst x
    exact hk _ _
  · change y = 0 at hy
    subst y
    exact hl _ _

end TopologyByExample.OpenProblems.Solutions.TbeOp2456

end
end _Consolidated_017

-- Source: TbeOp2878.lean
section _Consolidated_018

/-!
# Countable groups without involutions are resolvable

The question, attributed to I. V. Protasov and recorded in A. Arhangel'skii and M. Tkachenko,
*Topological Groups and Related Structures* (2008), Chapter 4 (not read), asks whether every
nondiscrete countable Hausdorff topological group with no elements of order `2` is resolvable. The
answer is yes. This is a published theorem: Y. Zelenyuk, *Regular homeomorphisms of finite order on
countable spaces*, Canad. J. Math. 61 (2009), 708–720, Corollary 3.4 (every countable nondiscrete
topological group with no open Boolean subgroup is `ω`-resolvable, derived there from Theorem 3.1
and Proposition 3.2), first proved in Y. Zelenyuk, Topology Appl. 126 (2002), 327–339 (not read).

The proof formalized here is not Zelenyuk's, which goes through a structure theorem. It is a
direct two-colouring argument using the reflections `y ↦ x y⁻¹ x`: such a group has no isolated
points, and each open set `P ∋ x` splits at `x` along the reflection through `x`
(`exists_isSplit`), so the general construction `isResolvableSpace_of_split` applies. The argument
was proposed by an AI model (OpenAI's Codex, GPT-6.2 Astra) asked for help on this problem, and
checked by the agents and by Lean. Not claimed as new. Not checked by a human.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Topology

namespace TopologyByExample.OpenProblems.Solutions.TbeOp2878

open TopologyByExample.OpenProblems TopologyByExample.OpenProblems.TopologicalGroups
  TopologyByExample.ResolvableSplit

/-- Every nondiscrete countable Hausdorff topological group with no elements of order `2` is
resolvable. -/
theorem proved : ProtasovNoInvolutionCountableGroupResolvable := by
  intro G _ _ hG _ _ hnd hinv
  have hiso : ∀ y : G, ∀ W, IsOpen W → y ∈ W → ∃ z ∈ W, z ≠ y := by
    intro y W hW hyW
    by_contra! h
    have hW1 : W = {y} := Set.eq_singleton_iff_unique_mem.2 ⟨hyW, h⟩
    refine hnd (discreteTopology_of_isOpen_singleton_one ?_)
    have : ((y * ·) ⁻¹' W : Set G) = {1} := by
      ext z
      simp only [hW1, preimage_mul_left_singleton, inv_mul_cancel, mem_singleton_iff]
    rw [← this]
    exact hW.preimage (by fun_prop)
  exact isResolvableSpace_of_split hiso fun P hP x hx =>
    ⟨reflection x, exists_isSplit hinv hP hx⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp2878

end
end _Consolidated_018

-- Source: TransversalHeisenberg/Minimal.lean
section _Consolidated_019

/-!
# Minimality of the compact-by-discrete topology

In any coarser Hausdorff group topology, compactness of the product factor makes its commutators
with small elements uniformly small. They take values in the finite center, so they vanish.
The resulting compact open subgroup determines the original topology.

This file was written by Codex (OpenAI, GPT-6) under the direction of Evgenii Pavlov.
-/

@[expose] public section
noncomputable section
open Set Filter TopologicalSpace Topology Function
namespace TopologyByExample.OpenProblems.Solutions.TransversalHeisenberg

/-- A compact neighborhood for a finer group topology determines it if the compact set is
still a neighborhood in the coarser Hausdorff group topology. -/
theorem eq_of_compact_neighborhood {G : Type*} [Group G]
    (t₀ t : TopologicalSpace G) (hle : t₀ ≤ t) (h₀ : @IsTopologicalGroup G t₀ _)
    (h₁ : @IsTopologicalGroup G t _) (h₂ : @T2Space G t)
    (K : Set G) (hc : @IsCompact G t₀ K) (hn : K ∈ @nhds _ t 1) : t = t₀ := by
  apply le_antisymm _ hle
  intro U hU
  apply isOpen_iff_mem_nhds.mpr
  intro g hg
  let L := (fun x : G => g * x) '' K
  have hL : L ∈ 𝓝 g := by
    have hmap := (Homeomorph.mulLeft g).map_nhds_eq (1 : G)
    change map (fun x => g * x) (𝓝 1) = 𝓝 (g * 1) at hmap
    rw [mul_one] at hmap
    rw [← hmap]
    exact Filter.image_mem_map hn
  have hL₀ : @IsCompact G t₀ L := by
    let : TopologicalSpace G := t₀
    exact hc.image (continuous_const.mul continuous_id)
  have hC₀ : @IsCompact G t₀ (L \ U) := @IsCompact.diff _ t₀ _ _ hL₀ hU
  have hC : IsClosed (L \ U) := by
    have hid : @Continuous G G t₀ t id := continuous_id_of_le hle
    simpa only [image_id] using (@IsCompact.image _ _ t₀ t _ _ hC₀ hid).isClosed
  filter_upwards [hL,hC.isOpen_compl.mem_nhds (show g ∈ (L \ U)ᶜ from fun h => h.2 hg)]
    with x hx hx'
  exact Classical.byContradiction fun hu => hx' ⟨hx,hu⟩

lemma compact_K : @IsCompact H first (K : Set H) := by
  let : TopologicalSpace D := ⊥
  let : TopologicalSpace H := first
  let f := fun p : E × B => H.mk 0 p.1 p.2
  have hf : Continuous f := coord_emb.continuous_iff.mpr
    (continuous_const.prodMk (continuous_fst.prodMk continuous_snd))
  have he : range f = (K : Set H) := by
    ext g
    constructor
    · rintro ⟨p,rfl⟩
      rfl
    · intro hg
      refine ⟨(g.e,g.z),?_⟩
      have h : g.d = 0 := hg
      cases g
      simp_all only [SetLike.mem_coe, f]
  rw [← he]
  exact isCompact_range hf

lemma axis_cont : @Continuous E H _ first axis := by
  let : TopologicalSpace D := ⊥
  let : TopologicalSpace H := first
  exact coord_emb.continuous_iff.mpr (continuous_const.prodMk
    (continuous_id.prodMk continuous_const))

theorem first_minimal : @IsMinimalGroup H _ first := by
  refine ⟨first_group, first_t2, ?_⟩
  intro t hle ht h₂
  apply eq_of_compact_neighborhood first t hle first_group ht h₂ K compact_K
  let a : B → H := fun z => ⟨0,0,z⟩
  let C := a '' ({0} : Set B)ᶜ
  have hC : IsClosed C := (Set.toFinite _).image a |>.isClosed
  let q := fun p : H × E => p.1 * axis p.2 * p.1⁻¹ * (axis p.2)⁻¹
  have ha : Continuous (fun e : E => axis e) :=
    @Continuous.comp _ _ _ _ first t _ id (continuous_id_of_le hle) axis_cont
  have hq : Continuous q := by
    dsimp only [q]
    fun_prop
  have hzero : ({1} : Set H) ×ˢ (univ : Set E) ⊆ q ⁻¹' Cᶜ := by
    rintro ⟨g,e⟩ ⟨hg,_⟩ ⟨z,hz,he⟩
    change g = 1 at hg
    subst g
    rw [show q (1,e) = 1 by simp only [one_mul, inv_one, mul_one, mul_inv_cancel, q]] at he
    exact hz (congrArg H.z he)
  obtain ⟨U,V,hU,_,h₁,hV,hs⟩ := generalized_tube_lemma isCompact_singleton isCompact_univ
    (hC.isOpen_compl.preimage hq) hzero
  filter_upwards [hU.mem_nhds (h₁ (mem_singleton 1))] with g hg
  change g.d = 0
  ext e
  by_contra hne
  have h := hs (show (g,e) ∈ U ×ˢ V from ⟨hg,hV (mem_univ _)⟩)
  apply h
  refine ⟨g.d e, hne, ?_⟩
  exact (comm_axis g e).symm

end TopologyByExample.OpenProblems.Solutions.TransversalHeisenberg

end
end
end _Consolidated_019

-- Source: TbeOp0898.lean
section _Consolidated_020

/-!
# TBE-OP-0898: the square of a countably compact minimal group is minimal

`proved`: if `G` is a countably compact minimal Hausdorff topological group, then `G × G` is
minimal. No commutativity is assumed.

The proof:

* `G` is a dense topological subgroup of a compact Hausdorff group `K`
  (`exists_compact_completion`).
* For a dense subgroup of a compact group, minimality is equivalent to meeting every
  nontrivial closed normal subgroup nontrivially (`essential_of_minimal`,
  `minimal_of_essential`).
* Every nontrivial closed central subgroup of `K × K` is a nontrivial compact abelian group, so
  it contains a nontrivial closed first-countable subgroup
  (`exists_closed_firstCountable_subgroup`); with this, countable compactness of `G` shows that
  `G × G` meets every nontrivial closed normal subgroup of `K × K` (`square_essential`), and
  `G × G` is minimal (`minimal_square_of_compact_subgroups`).
* Minimality is transported along the topological isomorphisms between `G` and its image in `K`
  and between `G × G` and its image in `K × K` (`isMinimalGroup_of_mulEquiv`).

The conclusion follows from Dikranjan and Megrelishvili, *Minimality conditions in
topological groups*, Theorem 3.20, or Dikranjan and Uspenskij, *Countably compact groups
having minimal infinite powers*, Lemma 2.7. Both results apply to nonabelian groups and
require sequential completeness in place of countable compactness.
The minimality criterion for dense
subgroups of compact groups is standard. The criterion `minimal_of_essential` and the square
argument `square_essential` were written by OpenAI's Codex (GPT-6.2 Astra); the compact
completion, the metrizable subgroups and the transfers were written by Claude.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

open Set Function Topology

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0898

/-- The topology induced by a group isomorphism from a Hausdorff group topology is a Hausdorff
group topology. -/
theorem induced_isTopologicalGroup_t2 {X Y : Type} [Group X] [Group Y] (t : TopologicalSpace Y)
    [IsTopologicalGroup Y] [T2Space Y] (e : X ≃* Y) :
    @IsTopologicalGroup X (t.induced e) _ ∧ @T2Space X (t.induced e) :=
  ⟨isTopologicalGroup_induced (e : X →* Y), by
    let _ : TopologicalSpace X := t.induced e
    exact (IsEmbedding.induced e.injective).t2Space⟩

/-- Two topologies with the same topology induced along an equivalence are equal. -/
theorem eq_of_induced_eq {X Y : Type} (e : X ≃ Y) (t₁ t₂ : TopologicalSpace Y)
    (h : t₁.induced e = t₂.induced e) : t₁ = t₂ := by
  have ecomp : (e ∘ e.symm : Y → Y) = id := funext e.apply_symm_apply
  have := congrArg (fun t => t.induced e.symm) h
  simp only [induced_compose, ecomp, induced_id] at this
  exact this

/-- Minimality transfers along an isomorphism of groups which is a topological inducing map
(hence a homeomorphism). -/
theorem isMinimalGroup_of_mulEquiv {X Y : Type} [Group X] [tX : TopologicalSpace X] [Group Y]
    [tY : TopologicalSpace Y] [IsTopologicalGroup Y] [T2Space Y] (e : X ≃* Y)
    (he : IsInducing e) (hX : IsMinimalGroup X) : IsMinimalGroup Y := by
  have hX' : tX = tY.induced e := he.eq_induced
  refine ⟨inferInstance, inferInstance, fun t' hle htg ht2 => ?_⟩
  have h1 : t'.induced e = tX := by
    refine hX.2.2 _ ?_ ?_ ?_
    · rw [hX']
      exact induced_mono hle
    · exact (@induced_isTopologicalGroup_t2 X Y _ _ t' htg ht2 e).1
    · exact (@induced_isTopologicalGroup_t2 X Y _ _ t' htg ht2 e).2
  exact eq_of_induced_eq e.toEquiv t' tY (h1.trans hX')

/-- Minimality transfers back along an isomorphism of groups which is a topological inducing
map. -/
theorem isMinimalGroup_of_mulEquiv_symm {X Y : Type} [Group X] [tX : TopologicalSpace X]
    [IsTopologicalGroup X] [T2Space X] [Group Y] [tY : TopologicalSpace Y] (e : X ≃* Y)
    (he : IsInducing e) (hY : IsMinimalGroup Y) : IsMinimalGroup X := by
  have ecomp : (e ∘ e.symm : Y → Y) = id := funext e.apply_symm_apply
  refine isMinimalGroup_of_mulEquiv e.symm ⟨?_⟩ hY
  rw [he.eq_induced, induced_compose, ecomp, induced_id]

/-- In a compact Hausdorff group `L`, every nontrivial closed central subgroup contains a
nontrivial compact first-countable subgroup. -/
theorem exists_compact_firstCountable_of_central {L : Type} [Group L] [TopologicalSpace L]
    [IsTopologicalGroup L] [CompactSpace L] [T2Space L] (N : Subgroup L)
    (hN : IsClosed (N : Set L)) (hc : N ≤ Subgroup.center L) (hne : N ≠ ⊥) :
    ∃ C : Subgroup L, C ≤ N ∧ C ≠ ⊥ ∧ IsCompact (C : Set L) ∧ FirstCountableTopology C := by
  let _ : CommGroup N :=
    { (inferInstance : Group N) with
      mul_comm := fun a b => Subtype.ext (Subgroup.mem_center_iff.mp (hc b.property) a) }
  have _ : CompactSpace N := isCompact_iff_compactSpace.mp hN.isCompact
  obtain ⟨a, ha⟩ := (Subgroup.ne_bot_iff_exists_ne_one).mp hne
  obtain ⟨C', hC'c, hC'ne, _⟩ := exists_closed_firstCountable_subgroup (A := N) ha
  refine ⟨C'.map N.subtype, Subgroup.map_subtype_le _, ?_, ?_, ?_⟩
  · intro h
    exact hC'ne ((Subgroup.map_eq_bot_iff_of_injective _ N.subtype_injective).mp h)
  · rw [Subgroup.coe_map]
    exact hC'c.isCompact.image continuous_subtypeVal
  · let g : C'.map N.subtype → C' := fun x =>
      ⟨⟨x.val, Subgroup.map_subtype_le _ x.property⟩, by
        obtain ⟨y, hy, hyx⟩ := Subgroup.mem_map.mp x.property
        have : y = ⟨x.val, Subgroup.map_subtype_le _ x.property⟩ := Subtype.ext hyx
        exact this ▸ hy⟩
    have hind : IsInducing ((Subtype.val : N → L) ∘ (Subtype.val : C' → N)) :=
      IsInducing.subtypeVal.comp IsInducing.subtypeVal
    have hg : IsInducing g := by
      rw [← hind.of_comp_iff]
      exact IsInducing.subtypeVal
    exact hg.firstCountableTopology

/-- Positive answer to `TBE-OP-0898`: the square of a countably compact minimal Hausdorff
topological group is minimal. -/
theorem proved : TopologicalGroups.DikranjanHePengMinimalCountablyCompactSquareMinimal := by
  intro G _ _ hG _
  have _ : IsTopologicalGroup G := hG.1
  have _ : T2Space G := hG.2.1
  obtain ⟨K, _, _, _, _, _, ι, hemb, hdense⟩ := exists_compact_completion G
  let H : Subgroup K := ι.range
  let e : G ≃* H := MulEquiv.ofBijective ι.rangeRestrict
    ⟨MonoidHom.rangeRestrict_injective_iff.mpr hemb.injective, ι.rangeRestrict_surjective⟩
  have heInd : IsInducing e := by
    rw [← IsInducing.subtypeVal.of_comp_iff]
    exact hemb.isInducing
  have hHmin : IsMinimalGroup H := isMinimalGroup_of_mulEquiv e heInd hG
  have hHd : Dense (H : Set K) := by
    rw [MonoidHom.coe_range]
    exact hdense
  have hHcc : IsCountablyCompact (H : Set K) := by
    rw [MonoidHom.coe_range, ← image_univ]
    exact (CountablyCompactSpace.isCountablyCompact_univ).image hemb.continuous
  have hsq := minimal_square_of_compact_subgroups H hHd hHmin hHcc
    (fun N hN hc hne => exists_compact_firstCountable_of_central N hN hc hne)
  let e2 : G × G ≃* H.prod H := (e.prodCongr e).trans (Subgroup.prodEquiv H H).symm
  have he2 : IsInducing e2 := by
    rw [← IsInducing.subtypeVal.of_comp_iff]
    exact hemb.isInducing.prodMap hemb.isInducing
  exact isMinimalGroup_of_mulEquiv_symm e2 he2 hsq

end TopologyByExample.OpenProblems.Solutions.TbeOp0898

end
end _Consolidated_020

-- Source: TbeOp0081/Evaluation.lean
section _Consolidated_021

/-!
# Dimension of the group generated by evaluations

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Function
open TopologyByExample.OpenProblems.Solutions.TbeOp1242

namespace TopologyByExample.OpenProblems.TierS.Op0081

variable {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y]

/-- Small inductive dimension bounds pass to arbitrary subspaces. -/
theorem smallInductiveDimLe_of_embedding {n : ℕ} {f : X → Y} (hf : IsEmbedding f)
    (h : SmallInductiveDimLe n Y) : SmallInductiveDimLe n X := by
  induction n generalizing X Y with
  | zero =>
    intro x U hU hx
    obtain ⟨V, hV, rfl⟩ := hf.isInducing.isOpen_iff.1 hU
    obtain ⟨W, hW, hxW, hWV, hb⟩ := h (f x) V hV hx
    refine ⟨_, hW.preimage hf.continuous, hxW, preimage_mono hWV, ?_⟩
    exact subset_empty_iff.1 ((hf.continuous.frontier_preimage_subset W).trans (by simp [hb]))
  | succ n ih =>
    intro x U hU hx
    obtain ⟨V, hV, rfl⟩ := hf.isInducing.isOpen_iff.1 hU
    obtain ⟨W, hW, hxW, hWV, hb⟩ := h (f x) V hV hx
    refine ⟨_, hW.preimage hf.continuous, hxW, preimage_mono hWV, ?_⟩
    exact ih ((hf.comp IsEmbedding.subtypeVal).codRestrict (frontier W)
      (fun x ↦ hf.continuous.frontier_preimage_subset W x.property)) hb

/-- Finite powers of a cosmic space have countable networks. -/
theorem cosmic_power (h : IsCosmicSpace X) (k : ℕ) : IsCosmicSpace (Fin k → X) := by
  obtain ⟨hr, ht, B, hc, hb⟩ := h
  have : Countable B := hc.to_subtype
  let boxes (b : Fin k → B) := univ.pi (fun i ↦ (b i).val)
  refine ⟨inferInstance, inferInstance, range boxes, countable_range _, fun U hU x hx ↦ ?_⟩
  obtain ⟨u, hu, hs⟩ := isOpen_pi_iff'.mp hU x hx
  choose b hB hxB hBu using fun i ↦ hb (u i) (hu i).1 (x i) (hu i).2
  exact ⟨_, mem_range_self (f := boxes) (fun i ↦ ⟨b i, hB i⟩), fun i _ ↦ hxB i,
    (Set.pi_mono fun i _ ↦ hBu i).trans hs⟩

private theorem network_of_homeomorph (e : X ≃ₜ Y) (h : IsCosmicSpace X) :
    ∃ B : Set (Set Y), B.Countable ∧ IsNetwork B := by
  obtain ⟨_, _, B, hc, hb⟩ := h
  refine ⟨_, hc.image (fun b ↦ e.symm ⁻¹' b), fun U hU y hy ↦ ?_⟩
  obtain ⟨b, hB, hyb, hbu⟩ := hb _ (hU.preimage e.continuous) (e.symm y) (by simpa)
  exact ⟨_, mem_image_of_mem _ hB, hyb, fun z hz ↦ by simpa using hbu hz⟩

/-- The integral span in the product of real lines indexed by continuous functions. -/
def evalSpan (X : Type) [TopologicalSpace X] : Submodule ℤ (C(X, ℝ) → ℝ) :=
  Submodule.span ℤ (range realEvaluation)

/-- The canonical evaluation map with codomain restricted to the span. -/
def generator (x : X) : evalSpan X :=
  ⟨realEvaluation x, Submodule.subset_span (mem_range_self x)⟩

/-- In a Tychonoff Lindelöf space evaluation embeds the space as a closed subset of the
group it generates. -/
theorem closedEmbedding_generator [RealcompactSpace X] :
    IsClosedEmbedding (generator (X := X)) :=
  IsClosedEmbedding.of_comp IsEmbedding.subtypeVal
    RealcompactSpace.isClosedEmbedding_realEvaluation

variable {k : ℕ}

private def box (F : Fin k → Set X) : Set (Fin k → X) := ⋂ i, (fun x ↦ x i) ⁻¹' F i

private theorem closed_box {F : Fin k → Set X} (hc : ∀ i, IsClosed (F i)) :
    IsClosed (box F) :=
  isClosed_iInter fun i ↦ (hc i).preimage (continuous_apply i)

/-- A sum with nonzero integer coefficients over pairwise disjoint closed sets is a
closed embedding. The multiplication by a separating function on each slot recovers the
product evaluation. The latter is a closed embedding by realcompactness. -/
private theorem closedEmbedding_sum [RealcompactSpace X] [NormalSpace X]
    (a : Fin k → ℤ) (ha : ∀ i, a i ≠ 0) (F : Fin k → Set X)
    (hc : ∀ i, IsClosed (F i)) (hd : Pairwise (Disjoint on F)) :
    IsClosedEmbedding (fun x : box F ↦ ∑ i, a i • generator (x.val i)) := by
  let s (x : box F) := ∑ i, a i • generator (x.val i)
  have hs : Continuous s := continuous_finsetSum _ fun i _ ↦
    (closedEmbedding_generator.continuous.comp
      ((continuous_apply i).comp continuous_subtypeVal)).zsmul _
  obtain ⟨U, ho, hFU, hU⟩ := exists_pairwise_disjoint_open_nhds F hc hd
  choose u hu0 hu1 _ using fun i ↦ exists_continuous_zero_one_of_isClosed
    (ho i).isClosed_compl (hc i) (disjoint_compl_left.mono_right (hFU i))
  let r (z : evalSpan X) (i : Fin k) (g : C(X, ℝ)) := z.val (u i * g) / (a i : ℝ)
  have hr : Continuous r := continuous_pi fun i ↦ continuous_pi fun g ↦
    ((continuous_apply (u i * g)).comp continuous_subtypeVal).div_const _
  have rs : r ∘ s = (Pi.map (fun _ : Fin k ↦ realEvaluation (X := X))) ∘ Subtype.val := by
    funext x i g
    have hx (j : Fin k) : x.val j ∈ F j := mem_iInter.mp x.prop j
    change ((evalSpan X).subtype (∑ j, a j • generator (x.val j))) (u i * g) /
      (a i : ℝ) = g (x.val i)
    rw [map_sum, Finset.sum_apply, Finset.sum_eq_single i]
    · have hi : u i (x.val i) = 1 := hu1 i (hx i)
      change ((a i • realEvaluation (x.val i)) (u i * g)) / (a i : ℝ) = _
      simp only [Pi.smul_apply, realEvaluation, ContinuousMap.mul_apply, hi, one_mul, zsmul_eq_mul,
          ne_eq, Int.cast_eq_zero, ha i, not_false_eq_true, mul_div_cancel_left₀]
    · intro j _ hji
      have hj : u i (x.val j) = 0 := hu0 i (show x.val j ∈ (U i)ᶜ from
        fun hi ↦ disjoint_left.mp (hU hji) (hFU j (hx j)) hi)
      change ((a j • realEvaluation (x.val j)) (u i * g)) = 0
      simp only [Pi.smul_apply, realEvaluation, ContinuousMap.mul_apply, hj, zero_mul, smul_zero]
    · simp only [Finset.mem_univ, not_true_eq_false, map_smul, Submodule.subtype_apply,
        Pi.smul_apply, zsmul_eq_mul, mul_eq_zero, Int.cast_eq_zero, IsEmpty.forall_iff]
  have hclosed : IsClosedEmbedding (r ∘ s) := by
    rw [rs]
    exact (IsClosedEmbedding.piMap fun _ ↦ RealcompactSpace.isClosedEmbedding_realEvaluation).comp
      (closed_box hc).isClosedEmbedding_subtypeVal
  exact .of_continuous_injective_isClosedMap hs (Injective.of_comp hclosed.injective)
    (isProperMap_of_comp_of_t2 hs hr hclosed.isProperMap).isClosedMap

private theorem exists_closed_network (h : IsCosmicSpace X) :
    ∃ B : Set (Set X), B.Countable ∧ IsNetwork B ∧ ∀ b ∈ B, IsClosed b := by
  obtain ⟨hr, _, B, hc, hb⟩ := h
  refine ⟨_, hc.image closure, fun U hU x hx ↦ ?_, ?_⟩
  · obtain ⟨V, hv, hv', hVU⟩ := exists_mem_nhds_isClosed_subset (hU.mem_nhds hx)
    obtain ⟨b, hB, hxb, hbi⟩ := hb _ isOpen_interior _ (mem_interior_iff_mem_nhds.mpr hv)
    exact ⟨_, mem_image_of_mem _ hB, subset_closure hxb,
      (closure_minimal (hbi.trans interior_subset) hv').trans hVU⟩
  · rintro _ ⟨b, _, rfl⟩
    exact isClosed_closure

private theorem sum_representation (z : evalSpan X) :
    ∃ (k : ℕ) (x : Fin k → X) (a : Fin k → ℤ), Injective x ∧
      (∀ i, a i ≠ 0) ∧ (∑ i, a i • generator (x i)) = z := by
  classical
  obtain ⟨c, hc⟩ := Finsupp.mem_span_range_iff_exists_finsupp.mp z.prop
  let e := (Fintype.equivFin c.support).symm
  refine ⟨_, fun i ↦ (e i).val, fun i ↦ c (e i), Subtype.val_injective.comp e.injective,
    fun i ↦ Finsupp.mem_support_iff.mp (e i).property, Subtype.ext ?_⟩
  change (evalSpan X).subtype (∑ i, c (e i) • generator (e i).val) = z.val
  rw [map_sum]
  refine (e.sum_comp (fun x ↦ c x.val • realEvaluation x.val)).trans ?_
  exact (Finset.sum_coe_sort _ (fun x ↦ c x • realEvaluation x)).trans hc

private abbrev Label (B : Set (Set X)) :=
  {p : (Σ k, (Fin k → ℤ) × (Fin k → B)) //
    (∀ i, p.2.1 i ≠ 0) ∧ Pairwise (Disjoint on fun i ↦ (p.2.2 i).val)}

private def piece {B : Set (Set X)} (p : Label B) : Set (evalSpan X) :=
  range (fun x : box (fun i ↦ (p.val.2.2 i).val) ↦ ∑ i, p.val.2.1 i • generator (x.val i))

private theorem covers [T4Space X] {B : Set (Set X)} (hb : IsNetwork B) (z : evalSpan X) :
    ∃ p : Label B, z ∈ piece p := by
  obtain ⟨k, x, a, hx, ha, hz⟩ := sum_representation z
  obtain ⟨U, hU, hxu, hdis⟩ := exists_pairwise_disjoint_open_nhds (fun i ↦ {x i})
    (fun _ ↦ isClosed_singleton) (fun _ _ hij ↦ disjoint_singleton.mpr (hx.ne hij))
  choose b hB hxb hbu using fun i ↦ hb _ (hU i) (x i) (hxu i rfl)
  let p : Label B := ⟨⟨k, a, fun i ↦ ⟨b i, hB i⟩⟩, ha,
    fun i j hij ↦ (hdis hij).mono (hbu i) (hbu j)⟩
  exact ⟨p, ⟨x, mem_iInter.mpr hxb⟩, hz⟩

/-- The evaluation group of a cosmic space is cosmic. If all finite powers have covering
dimension at most `n`, the group has covering dimension at most `n` too. -/
theorem cosmic_dim_evalSpan (h : IsCosmicSpace X) {n : ℕ}
    (hd : ∀ k : ℕ, CoveringDimLe n (Fin k → X)) :
    IsCosmicSpace (evalSpan X) ∧ CoveringDimLe n (evalSpan X) := by
  have := h.1
  have := h.2.1
  have := lindelofSpace_of_isCosmicSpace h
  have := completelyNormalSpace_of_isCosmicSpace h
  have : RealcompactSpace X := realcompactSpace_of_lindelofSpace
  obtain ⟨B, hc, hb, hcl⟩ := exists_closed_network h
  have : Countable B := hc.to_subtype
  have : Nonempty (Label B) := ⟨(covers hb 0).choose⟩
  obtain ⟨p, hp⟩ := exists_surjective_nat (Label B)
  have cov : ⋃ j, piece (p j) = univ := by
    rw [hp.iUnion_comp piece]
    exact eq_univ_of_forall fun z ↦ mem_iUnion.mpr (covers hb z)
  have key (q : Label B) : IsClosed (piece q) ∧
      (∃ N : Set (Set (piece q)), N.Countable ∧ IsNetwork N) ∧ CoveringDimLe n (piece q) := by
    obtain ⟨⟨k, a, b⟩, ha, hdis⟩ := q
    have hF (i : Fin k) : IsClosed (b i).val := hcl _ (b i).property
    have he := closedEmbedding_sum a ha _ hF hdis
    exact ⟨he.isClosed_range, network_of_homeomorph he.isEmbedding.toHomeomorph
      (isCosmicSpace_subspace (cosmic_power h k) _),
      coveringDimLe_of_homeomorph he.isEmbedding.toHomeomorph
        (coveringDimLe_subspace_of_isClosed (hd k) (closed_box hF))⟩
  have hG := isCosmicSpace_of_iUnion (fun j ↦ piece (p j)) cov (fun j ↦ (key _).2.1)
  have := completelyNormalSpace_of_isCosmicSpace hG
  exact ⟨hG, Solutions.DimensionSum.coveringDimLe_of_closed_cover _ (fun j ↦ (key _).1)
    cov (fun j ↦ (key _).2.2)⟩

/-- The proposed group equality would force a dimension bound on every cosmic space with
the corresponding uniform covering dimension bound on its finite powers. -/
theorem disproof_of_finite_powers (h : IsCosmicSpace X) {n : ℕ}
    (hd : ∀ k : ℕ, CoveringDimLe n (Fin k → X)) (hi : ¬ SmallInductiveDimLe n X) :
    ¬ TopologicalGroups.ArhangelskiiCountableNetworkGroupIndEqDim := by
  have := h.1
  have := h.2.1
  have := lindelofSpace_of_isCosmicSpace h
  have := completelyNormalSpace_of_isCosmicSpace h
  have : RealcompactSpace X := realcompactSpace_of_lindelofSpace
  obtain ⟨hc, hg⟩ := cosmic_dim_evalSpan h hd
  intro hEq
  have hG : SmallInductiveDimLe n (evalSpan X) :=
    (hEq (Multiplicative (evalSpan X)) inferInstance (inferInstanceAs (T2Space (evalSpan X)))
      hc.2.2 n).2 hg
  exact hi (smallInductiveDimLe_of_embedding closedEmbedding_generator.isEmbedding hG)

end TopologyByExample.OpenProblems.TierS.Op0081

end
end _Consolidated_021

-- Source: TbeOp2453.lean
section _Consolidated_022

/-!
# A minimal Hausdorff group with a transversal Hausdorff group topology

For Question 57(i) of Dikranjan and Shakhmatov, take the Heisenberg group built from the
evaluation of characters on the product of countably many two-element groups. Making the
character coordinate discrete gives a minimal group topology. Instead making the product
coordinate discrete and giving the characters their pointwise topology yields a transversal
group topology. Neither is discrete.

Boolean Heisenberg groups with a discrete character factor and a compact dual factor are
standard. Compare Megrelishvili and Shlossberg, *Notes on non-archimedean topological groups*
(2012), Theorem 4.1, for their minimality. We prove the minimality needed here directly; the
second topology uses pointwise convergence on characters.

This file was written by Codex (OpenAI, GPT-6) under the direction of Evgenii Pavlov.
-/

@[expose] public section
noncomputable section
open Set Filter TopologicalSpace Topology Function
namespace TopologyByExample.OpenProblems.Solutions.TransversalHeisenberg

lemma first_nondiscrete : ¬ @DiscreteTopology H first := by
  intro h
  have : DiscreteTopology E := @DiscreteTopology.of_continuous_injective _ _ _ first h _
    axis_cont (fun _ _ he => congrArg H.e he)
  have hfin : Finite E := finite_of_compact_of_discrete
  exact not_finite_iff_infinite.mpr inferInstance hfin

/-- No finite family of evaluations can separate all characters in a neighborhood of zero. -/
lemma weak_nondiscrete : ¬ @DiscreteTopology D weak := by
  intro hd
  let : TopologicalSpace D := weak
  classical
  have hn : ({0} : Set D) ∈ 𝓝 0 := (isOpen_discrete _).mem_nhds rfl
  obtain ⟨V,hV,hsub⟩ := (mem_nhds_induced _ _ _).mp hn
  rw [nhds_pi] at hV
  obtain ⟨F,S,hS,hs⟩ := Filter.mem_pi'.mp hV
  let signature (i : ℕ) (e : F) := χ i e
  obtain ⟨i,j,hne,hij⟩ := Finite.exists_ne_map_eq_of_infinite signature
  have hz : χ i - χ j ∈ ({0} : Set D) := hsub (hs (by
    intro e he
    have eqv : χ i e = χ j e := congrFun hij ⟨e,he⟩
    change χ i e - χ j e ∈ S e
    rw [eqv,sub_self]
    exact mem_of_mem_nhds (hS e)))
  exact hne (chi_injective (sub_eq_zero.mp hz))

lemma second_nondiscrete : ¬ @DiscreteTopology H second := by
  intro h
  let : TopologicalSpace D := weak
  let : TopologicalSpace E := ⊥
  let : TopologicalSpace H := second
  let f := fun d : D => H.mk d 0 0
  have hf : Continuous f := coord_emb.continuous_iff.mpr
    (continuous_id.prodMk (continuous_const.prodMk continuous_const))
  exact weak_nondiscrete (.of_continuous_injective hf (fun _ _ he => congrArg H.d he))

theorem transversal : first ⊓ second = ⊥ := by
  have hd : @Continuous H D first ⊥ H.d := @cont_d ⊥ inferInstance
  have he : @Continuous H E second ⊥ H.e := @cont_e weak ⊥
  have hz : @Continuous H B first _ H.z := @cont_z ⊥ inferInstance
  let : TopologicalSpace D := ⊥
  let : TopologicalSpace E := ⊥
  have : DiscreteTopology D := ⟨rfl⟩
  have : DiscreteTopology E := ⟨rfl⟩
  let : TopologicalSpace H := first ⊓ second
  have h₁ := @Continuous.comp H H D _ first ⊥ id H.d hd (continuous_id_of_le inf_le_left)
  have h₂ := @Continuous.comp H H E _ second ⊥ id H.e he (continuous_id_of_le inf_le_right)
  have h₃ := @Continuous.comp H H B _ first _ id H.z hz (continuous_id_of_le inf_le_left)
  have h : Continuous coord := h₁.prodMk (h₂.prodMk h₃)
  have : DiscreteTopology H := .of_continuous_injective h coord.injective
  exact DiscreteTopology.eq_bot

/-- The existential catalogue assertion holds, giving a counterexample to the universal
nonexistence question in the printed source. -/
theorem proved : TopologicalGroups.DikranjanShakhmatovMinimalGroupAdmitsTransversalTopology := by
  refine ⟨H, inferInstance, first, ?_, first_nondiscrete, first_minimal, second,
    second_group, second_t2, second_nondiscrete, transversal⟩
  exact ⟨⟨1, H.mk 0 0 1, fun h => zero_ne_one (congrArg H.z h)⟩⟩

end TopologyByExample.OpenProblems.Solutions.TransversalHeisenberg

end
end
end _Consolidated_022

-- Source: TbeOp0051.lean
section _Consolidated_023

/-!
# TBE-OP-0051: a single countably compact group with non-countably-compact square in ZFC

Problem TBE-OP-0051 asks whether there is, in ZFC, a Hausdorff countably compact topological group
`G` whose square `G × G` is not countably compact (the case `α = 2` of Comfort's Question 1A.3).
The answer is yes. On the account of A. H. Tomita, *A van Douwen-like ZFC theorem for small powers
of countably compact groups without non-trivial convergent sequences*, Topology Appl. 259 (2019)
347–364 (arXiv:1909.03357), the ZFC answer follows from the Boolean countably compact group
without non-trivial convergent sequences of Hrušák, van Mill, Ramos-García and Shelah, combined
with Tomita's Theorem 20 for groups of prime order (Example 22 of that paper). The introduction of
that paper also recalls Tomita's earlier theorem (Topology Appl. 153 (2005) 107–122) that a
countably compact abelian group without non-trivial convergent sequences yields a countably
compact abelian group whose square is not countably compact.

The formal proof takes a different route through the same paper: it proves the case `M = 1` of
Tomita's Theorem 10 (the non-torsion case) for torsion-free groups and applies it to the countably
compact group topology on the free abelian group of rank continuum without nontrivial convergent
sequences constructed in `TopologyByExample.Wallace` (a port of the Lean companion of J. T. Fraga
and V. de O. Rodrigues, arXiv:2608.17317, preprint). This combination is not stated in Tomita's
paper, and the ZFC existence proved here depends on that formalized but unrefereed construction.
See `TopologyByExample.Tomita` for the departures from Tomita's argument. The resulting group is
free abelian and is written multiplicatively here. Not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0051

open TopologyByExample.OpenProblems.TopologicalGroups

/-- There is a Hausdorff countably compact topological group whose square is not countably
compact. -/
theorem proved : HartVanMillSingleCountablyCompactGroupNonCCSquare := by
  obtain ⟨G, _, _, _, hG2, hcc, hsq⟩ :=
    TopologyByExample.Tomita.exists_countablyCompact_group_not_countablyCompact_sq
  exact ⟨Multiplicative G, inferInstance, inferInstance, inferInstance, hG2, hcc, hsq⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp0051

end
end _Consolidated_023

-- Source: TbeOp0326/Group.lean
section _Consolidated_024

/-!
# Why countable tightness fails in the square

For each ordinal take the pair of generators given by the two standard basis vectors
at that row. High rows of sufficiently large degree meet every basic neighborhood of
the origin. A single test at a column above any countable selection of rows excludes
every selected pair, since each color has at least one nonzero coordinate.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

noncomputable section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0326

open Set Topology MooreLSpace

variable {d : Ω → ℕ} {c : Ω → Ω → Color}

/-- The pair of generators in row `α`. -/
def rowPair (α : Ω) : Rows × Rows :=
  (Finsupp.single α (1, 0), Finsupp.single α (0, 1))

theorem rowPair_injective : Function.Injective rowPair := by
  intro α β h
  exact Finsupp.single_left_injective (b := ((1, 0) : Row)) (by decide) (congrArg Prod.fst h)

theorem single_mem_basic {n : ℕ} {α : Ω} {F : Finset Ω}
    (hn : n ≤ d α) (hF : ∀ β ∈ F, β ≤ α) (v : Row) :
    Finsupp.single α v ∈ basic d c n F := by
  constructor
  · intro γ hγ
    have : γ = α := Finset.mem_singleton.mp (Finsupp.support_single_subset hγ)
    exact this.symm ▸ hn
  · intro β hβ
    rw [test_single, weight, ite_eq_right (not_lt.mpr (hF β hβ))]
    simp only [dot, Prod.fst_zero, mul_zero, Prod.snd_zero, add_zero, AddMonoidHom.coe_mk,
        ZeroHom.coe_mk]

theorem not_tight_square (hc : RowPattern d c) :
    letI := (rowBasis d c).topology
    ¬ CountablyTightSpace (Rows × Rows) := by
  let := (rowBasis d c).topology
  have h := (rowBasis d c).nhds_zero_hasBasis
  have hprod := h.prod_nhds h
  have hcl : ((0, 0) : Rows × Rows) ∈ closure (range rowPair) := by
    rw [mem_closure_iff_frequently, hprod.frequently_iff]
    rintro ⟨_, _⟩ ⟨⟨n, E, rfl⟩, ⟨m, F, rfl⟩⟩
    obtain ⟨α, hα, hd⟩ := hc.1 (max n m) ((E ∪ F).sup id)
    have hle (β) (hβ : β ∈ E ∪ F) : β ≤ α :=
      (Finset.le_sup (f := id) hβ).trans hα.le
    exact ⟨rowPair α,
      ⟨single_mem_basic ((le_max_left _ _).trans hd)
        (fun β hβ ↦ hle β (Finset.mem_union_left _ hβ)) _,
       single_mem_basic ((le_max_right _ _).trans hd)
        (fun β hβ ↦ hle β (Finset.mem_union_right _ hβ)) _⟩, mem_range_self α⟩
  intro ht
  obtain ⟨C, hC, hcount, hzero⟩ := ht.out _ _ hcl
  obtain ⟨γ, hγ⟩ := OmegaOne.bddAbove_of_countable (hcount.preimage rowPair_injective)
  obtain ⟨β, hβ⟩ := exists_gt γ
  have hbase : (basic d c 0 {β} : Set Rows) ∈ rowBasis d c := ⟨0, {β}, rfl⟩
  rw [mem_closure_iff_frequently, hprod.frequently_iff] at hzero
  obtain ⟨p, ⟨hp, hq⟩, hpC⟩ :=
    hzero (basic d c 0 {β}, basic d c 0 {β}) ⟨hbase, hbase⟩
  obtain ⟨α, rfl⟩ := hC hpC
  have hlt : α < β := (hγ hpC).trans_lt hβ
  have h₁ : test c β (Finsupp.single α (1, 0)) = 0 := hp.2 _ (Finset.mem_singleton_self _)
  have h₂ : test c β (Finsupp.single α (0, 1)) = 0 := hq.2 _ (Finset.mem_singleton_self _)
  refine (c α β).property (Prod.ext ?_ ?_)
  · simpa only [ne_eq, Prod.fst_zero, test_single, dot, weight, hlt, ↓reduceIte,
      AddMonoidHom.coe_mk, ZeroHom.coe_mk, one_mul, zero_mul, add_zero] using h₁
  · simpa only [ne_eq, Prod.snd_zero, test_single, dot, weight, hlt, ↓reduceIte,
      AddMonoidHom.coe_mk, ZeroHom.coe_mk, zero_mul, one_mul, zero_add] using h₂

/-- A coloring with the row degree property gives the required Hausdorff topological
group. We use multiplicative notation only at the interface with the question. -/
theorem comfort_of_rowPattern (hc : RowPattern d c) :
    TopologicalGroups.ComfortCountablyTightGroupNonCountablyTightSquare := by
  let := (rowBasis d c).topology
  have : IsTopologicalAddGroup Rows := (rowBasis d c).isTopologicalAddGroup
  exact ⟨Multiplicative Rows, inferInstance, inferInstance, inferInstance, rowBasis_t2 d c,
    rows_countablyTight hc, not_tight_square hc⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp0326

end
end
end _Consolidated_024

-- Source: TbeOp0328.lean
section _Consolidated_025

/-!
# TBE-OP-0328: a totally disconnected topological field need not be zero-dimensional

Shell's question, as posed by Comfort (van Mill–Reed, *Open Problems in Topology*, 1990, Chapter 21,
Question 3M.3, pp. 337–338): is every totally disconnected topological field zero-dimensional?
The answer is no, in ZFC. The witness is the field `ℚ(X_α : α < 𝔠)` with the topology induced by
an embedding into `ℝ × ℂ` whose values on the generators are chosen by transfinite recursion so
that the image meets the boundary of every open set `V ∋ 0` inside the unit ball
(`TopologyByExample.OpenProblems.Solutions.TbeOp0328.Construction`); the first coordinate of the
embedding is injective with image missing the dense set `c + ℚ` for a fixed transcendental `c`,
which makes the field totally disconnected
(`TopologyByExample.OpenProblems.Solutions.TbeOp0328.Topology`).

The construction was proposed by an AI model (OpenAI's Codex, GPT-6.2 Astra) asked for help on this
problem, and checked by the agents and by Lean; it is not taken from a published source that was
read. The agents re-derived and simplified it: a fixed real `c` transcendental over `ℚ` replaces the
proposal's `√2` as the excluded value of the first coordinate, the boundary point is found on a
connected segment rather than as the first exit point of a ray, and the final separation uses
complete normality of `ℝ × ℂ` instead of explicit distance functions. M. I. Ursul (*On dimension
theory of topological fields*, Izv. Akad. Nauk Mold. SSR, Ser. Fiz.-Tekh. Mat. Nauk 1987, no. 3,
47–48) announced totally disconnected separable metrizable topological fields of positive inductive
dimension; only the zbMATH review of that note (Zbl 0659.12020) was read, not the note itself. The
statement of the question on pp. 337–338 of van Mill–Reed was read. Not claimed as new; not checked
by a human.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0328

/-- **TBE-OP-0328 is disproved.** There is a totally disconnected Hausdorff topological field that
is not zero-dimensional. -/
theorem disproved : ¬ TopologicalGroups.ShellTotallyDisconnectedTopologicalFieldZeroDim :=
  fun h => not_zeroDimensional_K (h K inferInstance continuous_add_K continuous_neg_K
    continuous_mul_K continuousOn_inv_K totallyDisconnected_K)

end TopologyByExample.OpenProblems.Solutions.TbeOp0328

end
end _Consolidated_025

-- Source: TbeOp0081/Coordinates.lean
section _Consolidated_026

/-!
# Countably supported covers and rational coordinates

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Function Filter
open TopologyByExample.OpenProblems.Solutions.TbeOp1242

namespace TopologyByExample.OpenProblems.TierS.Op0081

variable {X I : Type} [TopologicalSpace X]

/-- At most one rational coordinate is permitted in each tuple. -/
def Sparse (u : I → ℝ) : Prop :=
  ∀ i j : I, ∀ a b : ℚ, u i = a → u j = b → i = j

private theorem clopen_preimage (f : X → ℝ) (hf : Continuous f)
    (avoid : (∀ x : X, ∀ a : ℚ, f x ≠ a) ∨ ∀ x y : X, f x = f y)
    (x : X) (U : Set ℝ) (ho : IsOpen U) (hx : f x ∈ U) :
    ∃ V : Set X, IsClopen V ∧ x ∈ V ∧ V ⊆ f ⁻¹' U := by
  rcases avoid with h | h
  · obtain ⟨ε, hε, hsub⟩ := Metric.isOpen_iff.1 ho _ hx
    obtain ⟨a, ha, ha'⟩ := exists_rat_btwn (show f x - ε < f x by linarith)
    obtain ⟨b, hb, hb'⟩ := exists_rat_btwn (show f x < f x + ε by linarith)
    refine ⟨f ⁻¹' Ioo (a : ℝ) (b : ℝ), ⟨?_, isOpen_Ioo.preimage hf⟩, ⟨ha', hb⟩, ?_⟩
    · have eq : f ⁻¹' Ioo (a : ℝ) (b : ℝ) = f ⁻¹' Icc (a : ℝ) (b : ℝ) :=
        Subset.antisymm (preimage_mono Ioo_subset_Icc_self) fun y hy ↦
          ⟨lt_of_le_of_ne hy.1 (h y a).symm, lt_of_le_of_ne hy.2 (h y b)⟩
      rw [eq]
      exact isClosed_Icc.preimage hf
    · intro y hy
      apply hsub
      rw [Metric.mem_ball, Real.dist_eq, abs_lt]
      constructor <;> linarith [ha.trans hy.1, hy.2.trans hb']
  · exact ⟨univ, isClopen_univ, trivial, fun y _ ↦ (show f y ∈ U from (h x y) ▸ hx)⟩

private theorem zeroDimensional_of_axes {e : X → I → ℝ} (he : IsInducing e)
    (h : ∀ i, (∀ x : X, ∀ a : ℚ, e x i ≠ a) ∨ ∀ x y : X, e x i = e y i) :
    ZeroDimensionalSpace X := by
  rw [← smallInductiveDimLe_zero_iff]
  intro x U hU hx
  obtain ⟨W, hW, rfl⟩ := he.isOpen_iff.1 hU
  obtain ⟨F, V, ho, hs⟩ := isOpen_pi_iff.mp hW _ hx
  choose C hc hxc hsub using fun i : F ↦ clopen_preimage (fun z ↦ e z i.val)
    ((continuous_apply i.val).comp he.continuous) (h i.val) x _ (ho i i.prop).1 (ho i i.prop).2
  have hcl := isClopen_iInter_of_finite hc
  exact ⟨_, hcl.isOpen, mem_iInter.mpr hxc, fun y hy ↦ hs fun i hi ↦
    hsub ⟨i, hi⟩ (mem_iInter.mp hy _), hcl.frontier_eq⟩

/-- A subspace of a countable power of the reals avoiding simultaneous rational entries
has covering dimension at most one. -/
theorem coveringDimLe_of_sparse [Countable I] {e : X → I → ℝ}
    (he : IsEmbedding e) (h : ∀ x, Sparse (e x)) : CoveringDimLe 1 X := by
  have := he.t35Space
  have := he.isInducing.secondCountableTopology
  let Z : Set X := {x | ∀ i, ∀ a : ℚ, e x i ≠ a}
  have : ZeroDimensionalSpace Z := zeroDimensional_of_axes
    (he.isInducing.comp IsInducing.subtypeVal) fun i ↦ Or.inl fun x ↦ x.prop i
  have := completelyNormalSpace_of_isCosmicSpace (isCosmicSpace_of_secondCountable (X := X))
  refine coveringDimLe_one_of_closed_disjoint Z fun F _ hd ↦ ?_
  let P (i : I × ℚ) := {x : F | e x.val i.1 = (i.2 : ℝ)}
  refine zeroDimensionalSpace_of_iUnion_closed_countable P ?_ ?_ ?_
  · intro i
    exact isClosed_eq ((continuous_apply _).comp (he.continuous.comp continuous_subtypeVal))
      continuous_const
  · refine eq_univ_of_forall fun x ↦ ?_
    by_contra hm
    exact disjoint_left.mp hd x.prop (fun i a ha ↦ hm (mem_iUnion.mpr ⟨(i, a), ha⟩))
  · intro i
    refine zeroDimensional_of_axes
      (he.isInducing.comp (IsInducing.subtypeVal.comp IsInducing.subtypeVal)) fun j ↦ ?_
    by_cases hj : j = i.1
    · subst j
      exact Or.inr fun x y ↦ x.prop.trans y.prop.symm
    · exact Or.inl fun x a ha ↦ hj (h x.val.val j i.1 a i.2 ha x.property)

/-- Every point of the set lies in an open coordinate box using only indices in `J`. -/
def Supported (e : X → I → ℝ) (J : Set I) (U : Set X) : Prop :=
  ∀ x ∈ U, ∃ (F : Finset I) (V : I → Set ℝ), (↑F : Set I) ⊆ J ∧
    (∀ i ∈ F, IsOpen (V i) ∧ e x i ∈ V i) ∧ e ⁻¹' (↑F : Set I).pi V ⊆ U

/-- Hereditary Lindelöfness reduces each open set to countably many coordinates. -/
theorem countable_support [HereditarilyLindelofSpace X] {e : X → I → ℝ}
    (he : IsInducing e) {U : Set X} (hU : IsOpen U) :
    ∃ J : Set I, J.Countable ∧ Supported e J U := by
  obtain ⟨W, hW, hpre⟩ := he.isOpen_iff.mp hU
  choose F V ho hs using fun x : U ↦ isOpen_pi_iff.mp hW (e x.val)
    (show x.val ∈ e ⁻¹' W from hpre.symm ▸ x.prop)
  let A (x : U) := e ⁻¹' (↑(F x) : Set I).pi (V x)
  have hA (x : U) : IsOpen (A x) :=
    (isOpen_set_pi (F x).finite_toSet (fun i hi ↦ (ho x i hi).1)).preimage he.continuous
  obtain ⟨D, hc, hD⟩ := (HereditarilyLindelofSpace.isLindelof U).elim_countable_subcover
    A hA (fun x hx ↦ mem_iUnion.mpr ⟨⟨x, hx⟩, fun i hi ↦ (ho _ i hi).2⟩)
  refine ⟨_, hc.biUnion fun x _ ↦ (F x).finite_toSet.countable, fun x hx ↦ ?_⟩
  obtain ⟨d, hd, hxd⟩ := mem_iUnion₂.mp (hD hx)
  exact ⟨F d, V d, fun _ hi ↦ mem_iUnion₂.mpr ⟨d, hd, hi⟩,
    fun i hi ↦ ⟨(ho d i hi).1, hxd i hi⟩, hpre ▸ preimage_mono (hs d)⟩

end TopologyByExample.OpenProblems.TierS.Op0081

end
end _Consolidated_026

-- Source: TbeOp0081/Separator.lean
section _Consolidated_027

/-!
# A planar separator criterion for small inductive dimension

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Function Filter Metric
open TopologyByExample.OpenProblems.Solutions.TbeOp1242

namespace TopologyByExample.OpenProblems.TierS.Op0081

variable {X I : Type} [TopologicalSpace X]

/-- The largest Euclidean open set whose inverse image lies in `U`. -/
def star (p : X → ℝ × ℝ) (U : Set X) := (closure (p '' Uᶜ))ᶜ

omit [TopologicalSpace X] in
private theorem star_max {p : X → ℝ × ℝ} {U : Set X} {V : Set (ℝ × ℝ)}
    (ho : IsOpen V) (h : p ⁻¹' V ⊆ U) : V ⊆ star p U := by
  have hs : p '' Uᶜ ⊆ Vᶜ := by
    rintro _ ⟨x, hx, rfl⟩ hxv
    exact hx (h hxv)
  exact fun _ hv hc ↦ closure_minimal hs ho.isClosed_compl hc hv

/-- Continuity of a coordinate at `x` for the topology induced by the planar projection. -/
def PlanarAt (p : X → ℝ × ℝ) (f : X → ℝ) (x : X) :=
  ∀ U : Set ℝ, IsOpen U → f x ∈ U → p x ∈ star p (f ⁻¹' U)

omit [TopologicalSpace X] in
private theorem star_mem {p : X → ℝ × ℝ} {e : X → I → ℝ} {J : Set I} {U : Set X}
    (hs : Supported e J U) {x : X} (hx : x ∈ U)
    (hc : ∀ i ∈ J, PlanarAt p (fun y ↦ e y i) x) : p x ∈ star p U := by
  obtain ⟨F, V, hF, ho, hsub⟩ := hs x hx
  let W (i : F) := star p {y | e y i ∈ V i}
  have h : p ⁻¹' (⋂ i, W i) ⊆ U := by
    intro y hy
    apply hsub
    intro i hi
    by_contra hn
    exact mem_iInter.mp hy ⟨i, hi⟩ (subset_closure ⟨y, hn, rfl⟩)
  exact star_max (isOpen_iInter_of_finite fun _ ↦ isClosed_closure.isOpen_compl) h
    (mem_iInter.mpr fun i ↦ hc _ (hF i.prop) _ (ho _ i.prop).1 (ho _ i.prop).2)

private theorem star_exceptions [HereditarilyLindelofSpace X] {p : X → ℝ × ℝ}
    {e : X → I → ℝ} (he : IsInducing e)
    (hc : ∀ i, {x | ¬ PlanarAt p (fun y ↦ e y i) x}.Countable)
    {U : Set X} (hU : IsOpen U) : (U \ p ⁻¹' star p U).Countable := by
  obtain ⟨J, hj, hs⟩ := countable_support he hU
  refine (hj.biUnion fun i _ ↦ hc i).mono fun x hx ↦ ?_
  by_contra h
  exact hx.2 (star_mem hs hx.1 fun i hi ↦ by_contra fun hn ↦ h (mem_iUnion₂.mpr ⟨i, hi, hn⟩))

private theorem planar_separator {U V : Set (ℝ × ℝ)} (ho : IsOpen U) (hv : IsOpen V)
    (hd : Disjoint U V) {p : ℝ × ℝ} (hp : p ∈ U) (he : (closedBall p 1)ᶜ ⊆ V) :
    IsCompact (U ∪ V)ᶜ ∧ (interior (Prod.fst '' (U ∪ V)ᶜ)).Nonempty := by
  have hsub : (U ∪ V)ᶜ ⊆ closedBall p 1 :=
    fun _ h ↦ by_contra fun hn ↦ h (Or.inr (he hn))
  refine ⟨(isCompact_closedBall p 1).of_isClosed_subset (ho.union hv).isClosed_compl hsub,
    p.1, interior_maximal ?_ (isOpenMap_fst U ho) ⟨p, hp, rfl⟩⟩
  rintro _ ⟨z, hz, rfl⟩
  by_contra h
  let L : ℝ → ℝ × ℝ := fun t ↦ (z.1, t)
  have hl : Continuous L := continuous_const.prodMk continuous_id
  have cov : (univ : Set ℝ) ⊆ (L ⁻¹' U) ∪ (L ⁻¹' V) :=
    fun t _ ↦ by_contra fun hn ↦ h ⟨L t, hn, rfl⟩
  have sub := isPreconnected_univ.subset_left_of_subset_union (ho.preimage hl) (hv.preimage hl)
    (disjoint_left.mpr fun _ h1 h2 ↦ disjoint_left.mp hd h1 h2) cov ⟨z.2, trivial, hz⟩
  apply disjoint_left.mp hd (sub (mem_univ (p.2 + 2)))
  apply he
  rw [mem_compl_iff, mem_closedBall, Prod.dist_eq, max_le_iff]
  intro h'
  have ht : dist (p.2 + 2) p.2 ≤ 1 := h'.2
  rw [Real.dist_eq, abs_le] at ht
  linarith

private theorem zero_of_countable_remainder (h : IsCosmicSpace X)
    {F K : Set X} (hf : IsClosed F) (hz : ZeroDimensionalSpace F) (hc : (K \ F).Countable) :
    ZeroDimensionalSpace K := by
  have := h.1
  have := h.2.1
  have := lindelofSpace_of_isCosmicSpace (isCosmicSpace_subspace h K)
  have := hc.to_subtype
  let B : Option (K \ F : Set X) → Set K
    | none => Subtype.val ⁻¹' F
    | some x => {y | y.val = x.val}
  refine zeroDimensionalSpace_of_iUnion_closed_countable B ?_ ?_ ?_
  · rintro (_ | x)
    · exact hf.preimage continuous_subtypeVal
    · exact isClosed_eq continuous_subtypeVal continuous_const
  · refine eq_univ_of_forall fun x ↦ mem_iUnion.mpr ?_
    by_cases hx : x.val ∈ F
    · exact ⟨none, hx⟩
    · exact ⟨some ⟨_, x.prop, hx⟩, rfl⟩
  · rintro (_ | x)
    · exact zeroDimensionalSpace_of_isInducing
        ((IsEmbedding.subtypeVal.comp IsEmbedding.subtypeVal).codRestrict F
          (fun y ↦ y.prop)).isInducing
    · exact zeroDimensionalSpace_of_countable_set
        (Set.Subsingleton.countable fun _ hu _ hv ↦ Subtype.val_injective (hu.trans hv.symm))

/-- A refined dense plane subspace has small inductive dimension greater than one if
each coordinate has only countably many exceptional points, some point is ordinary
for every coordinate, and compact sets projecting over an interval always have a
nonzero-dimensional trace. -/
theorem not_smallInductiveDimLe_of_plane (h : IsCosmicSpace X)
    {e : X → I → ℝ} (he : IsInducing e)
    {p : X → ℝ × ℝ} (hp : Continuous p) (hd : DenseRange p)
    (hc : ∀ i, {x | ¬ PlanarAt p (fun y ↦ e y i) x}.Countable)
    (hx : ∃ x, ∀ i, PlanarAt p (fun y ↦ e y i) x)
    (ht : ∀ K : Set (ℝ × ℝ), IsCompact K → (interior (Prod.fst '' K)).Nonempty →
      ¬ ZeroDimensionalSpace (p ⁻¹' K)) : ¬ SmallInductiveDimLe 1 X := by
  have := hereditarilyLindelofSpace_of_isCosmicSpace h
  obtain ⟨x, hx⟩ := hx
  intro hi
  obtain ⟨U, ho, hu, hs, hf⟩ := hi x (p ⁻¹' ball (p x) 1) (isOpen_ball.preimage hp)
    (mem_ball_self one_pos)
  let V := (closure U)ᶜ
  have hv : IsOpen V := isClosed_closure.isOpen_compl
  have hu' : IsOpen (star p U) := isClosed_closure.isOpen_compl
  have hv' : IsOpen (star p V) := isClosed_closure.isOpen_compl
  have hdis : Disjoint (star p U) (star p V) := by
    refine disjoint_left.mpr fun z h1 h2 ↦ ?_
    obtain ⟨y, hy, hy'⟩ := hd.exists_mem_open (hu'.inter hv') ⟨z, h1, h2⟩
    have hyU : y ∈ U := by_contra fun hn ↦ hy (subset_closure ⟨y, hn, rfl⟩)
    exact hy' (subset_closure ⟨y, fun hyV ↦ hyV (subset_closure hyU), rfl⟩)
  obtain ⟨_, _, hsupp⟩ := countable_support he ho
  have hext : (closedBall (p x) 1)ᶜ ⊆ star p V := by
    apply star_max isClosed_closedBall.isOpen_compl
    exact fun _ hy hcl ↦ hy (closure_minimal (hs.trans (preimage_mono ball_subset_closedBall))
      (isClosed_closedBall.preimage hp) hcl)
  obtain ⟨hK, hpr⟩ := planar_separator hu' hv' hdis
    (star_mem hsupp hu fun i _ ↦ hx i) hext
  apply ht _ hK hpr
  refine zero_of_countable_remainder h isClosed_frontier
    (smallInductiveDimLe_zero_iff.mp hf) ?_
  refine ((star_exceptions he hc ho).union (star_exceptions he hc hv)).mono ?_
  rintro y ⟨hy, hnf⟩
  by_cases hyu : y ∈ U
  · exact Or.inl ⟨hyu, fun h' ↦ hy (Or.inl h')⟩
  · refine Or.inr ⟨fun hcl ↦ hnf ?_, fun h' ↦ hy (Or.inr h')⟩
    rw [ho.frontier_eq]
    exact ⟨hcl, hyu⟩

end TopologyByExample.OpenProblems.TierS.Op0081

end
end _Consolidated_027

-- Source: TbeOp0081/Thinning.lean
section _Consolidated_028

/-!
# Simultaneously avoiding double rational entries

Enumerate continuum many tests and continuum many sets to be met. At a stage, select one
point in the given set while preserving all earlier tests. Then select a translation for
the new test which keeps every entry of every tuple selected so far irrational. Substituting
the same point into several slots is allowed. The cardinal estimates only require that
a union of strictly fewer than continuum many countable sets has size below the continuum.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

open Set Function Cardinal TopologicalSpace

namespace TopologyByExample.OpenProblems.TierS.Op0081

variable {Y J : Type} {k : ℕ}

/-- Complete all the unfilled slots with the same point. -/
def fill (u : Fin k → Option Y) (x : Y) (i : Fin k) := (u i).elim x id

/-- The projection of a fiber is countable whenever the same variable
occupies all the unfilled slots and two distinct row values are prescribed. -/
def PairFibers (p : Y → ℝ) (R : (Fin k → Y) → J → ℝ) : Prop :=
  ∀ u : Fin k → Option Y, (∃ i, u i = none) → ∀ a b : J, a ≠ b →
    ∀ s t : ℝ, (p '' {x | R (fill u x) a = s ∧ R (fill u x) b = t}).Countable

/-- Translate all rows by the same amount. -/
def shift (v : J → ℝ) (b : ℝ) (j : J) := v j + b

/-- For fixed earlier entries and a fixed shift, only countably many projected
values of a new point can cause two distinct rows to be rational. -/
theorem PairFibers.countable_exceptions [Countable J] {R : (Fin k → Y) → J → ℝ}
    (p : Y → ℝ) (h : PairFibers p R) (u : Fin k → Option Y) (hu : ∃ i, u i = none) (b : ℝ) :
    (p '' {x | ¬ Sparse (shift (R (fill u x)) b)}).Countable := by
  let F (a : {p : J × J // p.1 ≠ p.2}) (r : ℚ × ℚ) :=
    p '' {x | R (fill u x) a.val.1 = r.1 - b ∧ R (fill u x) a.val.2 = r.2 - b}
  have hc (a) (r) : (F a r).Countable := h u hu _ _ a.prop _ _
  refine (countable_iUnion fun p ↦ countable_iUnion (hc p)).mono ?_
  rintro _ ⟨x, hx, rfl⟩
  by_contra hn
  exact hx fun i j a d hi hj ↦ by_contra fun hij ↦ hn (mem_iUnion₂.mpr
    ⟨⟨(i, j), hij⟩, (a, d), x, ⟨eq_sub_of_add_eq hi, eq_sub_of_add_eq hj⟩, rfl⟩)

private theorem small_union {A : Type} (F : A → Set Y) {κ : Cardinal}
    (hk : ℵ₀ ≤ κ) (ha : #A ≤ κ) (hf : ∀ a, #(F a) ≤ κ) : #(⋃ a, F a) ≤ κ :=
  (mk_iUnion_le _).trans (mul_le_of_le hk ha (ciSup_le' hf))

private theorem small_tuples {A : Type} {κ : Cardinal} (hk : ℵ₀ ≤ κ) (ha : #A ≤ κ) (m : ℕ) :
    #(Fin m → A) ≤ κ := by
  rw [mk_arrow, lift_id, lift_id, mk_fin, power_natCast]
  exact (pow_le_pow_left' ha m).trans (power_nat_le hk)

/-- Stages of a recursion of length continuum. -/
abbrev Stage := (continuum.{0}).ord.ToType

private theorem small_past (j : Stage) : #(Iio j) < 𝔠 := by
  have ht : #Stage = 𝔠 := mk_ord_toType _
  simpa only [ht] using mk_Iio_lt j (by rw [ht, Ordinal.type_toType])

private theorem pick_translation [Countable J] (R : (Fin k → Y) → J → ℝ)
    (A : Set Y) (ha : #A < 𝔠) :
    ∃ b : ℝ, ∀ x : Fin k → Y, (∀ i, x i ∈ A) → Sparse (shift (R x) b) := by
  let f (u : (Fin k → A) × J × ℚ) : ℝ := u.2.2 - R (fun i ↦ (u.1 i).val) u.2.1
  have hc : #(range f) < 𝔠 := by
    refine mk_range_le.trans_lt ?_
    rw [mk_prod, lift_id, lift_id]
    exact mul_lt_of_lt aleph0_le_continuum
      ((small_tuples (κ := max ℵ₀ #A) (le_max_left _ _) (le_max_right _ _) k).trans_lt
        (max_lt aleph0_lt_continuum ha))
      (mk_le_aleph0.trans_lt aleph0_lt_continuum)
  have hn : range f ≠ Set.univ := fun h ↦ hc.ne (by rw [h, mk_univ, mk_real])
  obtain ⟨b, hb⟩ := (ne_univ_iff_exists_notMem _).mp hn
  refine ⟨b, fun x hx i _ q _ hi _ ↦ (hb ?_).elim⟩
  exact ⟨(fun j ↦ ⟨x j, hx j⟩, i, q), (eq_sub_of_add_eq' hi).symm⟩

variable {k' : Stage → ℕ} {J' : Stage → Type} [∀ i, Countable (J' i)]
  (R : ∀ i, (Fin (k' i) → Y) → J' i → ℝ)

/-- The choices made at one stage, relative to the preceding values. -/
private def Good (B : Stage → Set Y) (i : Stage) (past : Iio i → Y × ℝ) (z : Y × ℝ) : Prop :=
  z.1 ∈ B i ∧
  (∀ j : Iio i, ∀ u : Fin (k' j) → Option (Iio i), (∃ a, u a = none) →
    Sparse (shift (R j (fill (fun a ↦ (u a).map fun t ↦ (past t).1) z.1)) (past j).2)) ∧
  ∀ x : Fin (k' i) → Y, (∀ a, x a ∈ insert z.1 (range fun t ↦ (past t).1)) →
    Sparse (shift (R i x) z.2)

private theorem step (p : Y → ℝ) (B : Stage → Set Y) (hb : ∀ i, 𝔠 ≤ #(p '' B i))
    (hr : ∀ i, PairFibers p (R i)) (i : Stage) (past : Iio i → Y × ℝ) :
    ∃ z : Y × ℝ, Good R B i past z := by
  let U (j : Iio i) := {u : Fin (k' j) → Option (Iio i) // ∃ a, u a = none}
  let bad (j : Iio i) (u : U j) := p '' {x : Y |
    ¬ Sparse (shift (R j (fill (fun a ↦ (u.val a).map fun t ↦ (past t).1) x)) (past j).2)}
  have hc (j) (u) : (bad j u).Countable := by
    apply (hr _).countable_exceptions
    obtain ⟨a, ha⟩ := u.prop
    exact ⟨a, by simp only [ha, Option.map_none]⟩
  let κ := max ℵ₀ #(Option (Iio i))
  have hκ : ℵ₀ ≤ κ := le_max_left _ _
  have hlt : κ < 𝔠 := max_lt aleph0_lt_continuum (by
    rw [mk_option]
    exact add_lt_of_lt aleph0_le_continuum (small_past i) (by simpa using nat_lt_continuum 1))
  have hbnd : #(⋃ j, ⋃ u, bad j u) ≤ κ := by
    apply small_union _ hκ
    · exact (mk_le_of_injective (Option.some_injective _)).trans (le_max_right _ _)
    intro j
    exact small_union _ hκ ((mk_subtype_le _).trans (small_tuples hκ (le_max_right _ _) _))
      fun u ↦ (hc j u).le_aleph0.trans hκ
  have hn : ¬ p '' B i ⊆ ⋃ j, ⋃ u, bad j u :=
    fun hs ↦ hlt.not_ge ((hb i).trans ((mk_le_mk_of_subset hs).trans hbnd))
  obtain ⟨_, ⟨x, hx, rfl⟩, hx'⟩ := not_subset.mp hn
  have hA : #(insert x (range fun t ↦ (past t).1) : Set Y) < 𝔠 := mk_insert_le.trans_lt
    (add_lt_of_lt aleph0_le_continuum (mk_range_le.trans_lt (small_past i))
      (by simpa only [Nat.cast_one] using nat_lt_continuum 1))
  obtain ⟨b, hb'⟩ := pick_translation (R i) _ hA
  exact ⟨(x, b), hx, fun j u hu ↦ by_contra fun he ↦
    hx' (mem_iUnion₂.mpr ⟨j, ⟨u, hu⟩, x, he, rfl⟩), hb'⟩

/-- The simultaneous selection lemma. Choose a set meeting every listed large set.
For every listed test, one translation avoids double rational entries on all remaining
tuples, including tuples with repetitions. -/
theorem simultaneous_selection (p : Y → ℝ) (B : Stage → Set Y) (hb : ∀ i, 𝔠 ≤ #(p '' B i))
    (hr : ∀ i, PairFibers p (R i)) :
    ∃ S : Set Y, (∀ i, (S ∩ B i).Nonempty) ∧
      ∀ i, ∃ b : ℝ, ∀ x : Fin (k' i) → Y, (∀ a, x a ∈ S) → Sparse (shift (R i x) b) := by
  choose next hn using step R p B hb hr
  let f (i : Stage) (past : ∀ j : Stage, j < i → Y × ℝ) :=
    next i (fun j ↦ past j.val j.prop)
  let z := wellFounded_lt.fix (C := fun _ ↦ Y × ℝ) f
  have hz (i : Stage) : Good R B i (fun j ↦ z j.val) (z i) := by
    have : z i = next i (fun j ↦ z j.val) := WellFounded.fix_eq _ _ _
    rw [this]
    exact hn i _
  refine ⟨range (fun i ↦ (z i).1), fun i ↦ ⟨_, mem_range_self i, (hz i).1⟩,
    fun j ↦ ⟨(z j).2, fun x hx ↦ ?_⟩⟩
  choose t ht using hx
  by_cases h : ∀ a, t a ≤ j
  · refine (hz j).2.2 x fun a ↦ ?_
    rw [← ht a]
    rcases (h a).eq_or_lt with he | hl
    · exact Or.inl (congrArg (fun i ↦ (z i).1) he)
    · exact Or.inr ⟨⟨t a, hl⟩, rfl⟩
  push Not at h
  obtain ⟨a, ha⟩ := h
  obtain ⟨m, _, hmax⟩ := Finset.exists_max_image Finset.univ t ⟨a, Finset.mem_univ a⟩
  let u (i : Fin (k' j)) : Option (Iio (t m)) := if h : t i < t m then some ⟨t i, h⟩ else none
  have heq : fill (fun i ↦ (u i).map fun q ↦ (z q.val).1) (z (t m)).1 = x := by
    funext i
    by_cases hi : t i < t m
    · simpa [fill, u, hi] using ht i
    · have hti := (hmax i (Finset.mem_univ i)).eq_or_lt.resolve_right hi
      simp only [fill, hti, lt_self_iff_false, ↓reduceDIte, Option.map_none, Option.elim_none,
          ← ht i, u]
  rw [← heq]
  exact (hz (t m)).2.1 ⟨j, ha.trans_le (hmax a (Finset.mem_univ _))⟩ u
    ⟨m, by simp only [lt_self_iff_false, ↓reduceDIte, u]⟩

/-- There are only continuum many Borel sets in a second-countable space. -/
theorem borel_bound (A : Type) [TopologicalSpace A] [MeasurableSpace A] [BorelSpace A]
    [SecondCountableTopology A] : #{B : Set A // MeasurableSet B} ≤ 𝔠 := by
  have := (countable_countableBasis A).to_subtype
  have h := MeasurableSpace.cardinal_measurableSet_le_continuum
    (s := countableBasis A) (mk_le_aleph0.trans aleph0_le_continuum)
  rw [← (isBasis_countableBasis A).borel_eq_generateFrom, ← BorelSpace.measurable_eq] at h
  exact h

private theorem stage_surj (A : Type) [Nonempty A] (h : #A ≤ 𝔠) :
    ∃ f : Stage → A, Surjective f := by
  obtain ⟨f⟩ := (Cardinal.le_def A Stage).mp (by rwa [show #Stage = 𝔠 from mk_ord_toType _])
  exact ⟨_, invFun_surjective f.injective⟩

/-- The plane points retained by the simultaneous construction meet every Borel set whose
horizontal projection has cardinality continuum. -/
def Rich (S : Set (ℝ × ℝ)) : Prop :=
  ∀ B : Set (ℝ × ℝ), MeasurableSet B → 𝔠 ≤ #(Prod.fst '' B) → (S ∩ B).Nonempty

/-- Every finite Borel row system with countable projected pair fibers admits a shift
on the selected tuples, with at most one rational coordinate at every tuple. -/
def AvoidsPairs (S : Set (ℝ × ℝ)) : Prop :=
  ∀ {n : ℕ} {A : Type} [Finite A] (R : (Fin n → ℝ × ℝ) → A → ℝ),
    (∀ i, Measurable fun x ↦ R x i) → PairFibers Prod.fst R →
    ∃ b : ℝ, ∀ x, (∀ i, x i ∈ S) → Sparse (shift (R x) b)

private abbrev Tests (n m : ℕ) :=
  {R : (Fin n → ℝ × ℝ) → Fin m → ℝ //
    (∀ i, Measurable fun x ↦ R x i) ∧ PairFibers Prod.fst R}

private theorem tests_bound (n m : ℕ) : #(Tests n m) ≤ 𝔠 := by
  let A := (Fin n → ℝ × ℝ) × ℝ
  let F (R : Tests n m) (i : Fin m) : {B : Set A // MeasurableSet B} :=
    ⟨{x | x.2 = R.val x.1 i}, measurableSet_graph (R.prop.1 i)⟩
  refine (mk_le_of_injective (f := F) ?_).trans
    (small_tuples aleph0_le_continuum (borel_bound A) _)
  intro R Q he
  apply Subtype.ext
  funext x i
  have h : (x, R.val x i) ∈ (F Q i).val := by rw [← he]; exact rfl
  exact h

private theorem sum_nat_bound (F : ℕ → Type) (h : ∀ i, #(F i) ≤ 𝔠) : #(Σ n, F n) ≤ 𝔠 := by
  rw [mk_sigma]
  exact (sum_le_mk_mul_iSup _).trans
    (mul_le_of_le aleph0_le_continuum (by rw [mk_nat]; exact aleph0_le_continuum) (ciSup_le' h))

/-- A single selection made before choosing any graph coordinates suffices for all
finite Borel row systems. -/
theorem exists_rich_avoidsPairs : ∃ S : Set (ℝ × ℝ), Rich S ∧ AvoidsPairs S := by
  let Large := {B : {B : Set (ℝ × ℝ) // MeasurableSet B} // 𝔠 ≤ #(Prod.fst '' B.val)}
  have : Nonempty Large := by
    refine ⟨⟨⟨Set.univ, MeasurableSet.univ⟩, ?_⟩⟩
    have he : Prod.fst '' (Set.univ : Set (ℝ × ℝ)) = Set.univ :=
      eq_univ_of_forall fun x ↦ ⟨(x, 0), trivial, rfl⟩
    change 𝔠 ≤ #(Prod.fst '' (Set.univ : Set (ℝ × ℝ)))
    rw [he, mk_univ, mk_real]
  obtain ⟨B, hb⟩ := stage_surj Large ((mk_subtype_le _).trans (borel_bound _))
  let Test := Σ n, Σ m, Tests n m
  have : Nonempty Test :=
    ⟨⟨0, 0, fun _ _ ↦ 0, fun _ ↦ measurable_const, fun _ _ i ↦ i.elim0⟩⟩
  obtain ⟨T, ht⟩ := stage_surj Test (sum_nat_bound _ fun n ↦ sum_nat_bound _ (tests_bound n))
  let R (j : Stage) := (T j).2.2.val
  obtain ⟨S, hB, hR⟩ := simultaneous_selection R Prod.fst (fun i ↦ (B i).val.val)
    (fun i ↦ (B i).prop) (fun i ↦ (T i).2.2.prop.2)
  refine ⟨S, fun C hC hc ↦ ?_, ?_⟩
  · obtain ⟨i, hi⟩ := hb ⟨⟨C, hC⟩, hc⟩
    simpa only [hi] using hB i
  · intro n A hA f hf hp
    let := Fintype.ofFinite A
    let e := (Fintype.equivFin A).symm
    let t : Test := ⟨n, Fintype.card A, fun x i ↦ f x (e i), fun i ↦ hf _,
      fun u hu i j h ↦ hp u hu _ _ (e.injective.ne h)⟩
    obtain ⟨i, hi⟩ := ht t
    have hr := hR i
    unfold R at hr
    rw [hi] at hr
    obtain ⟨b, h⟩ := hr
    refine ⟨b, fun x hx a d r s ha hd ↦ ?_⟩
    obtain ⟨a, rfl⟩ := e.surjective a
    obtain ⟨d, rfl⟩ := e.surjective d
    exact congrArg e (h x hx a d r s ha hd)

end TopologyByExample.OpenProblems.TierS.Op0081

end
end _Consolidated_028

-- Source: TbeOp0081/Segments.lean
section _Consolidated_029

/-!
# Thinning the vertical segment construction

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Function Filter
open TopologyByExample.OpenProblems.Solutions.TbeOp1242

namespace TopologyByExample.OpenProblems.TierS.Op0081

/-- The retained points meet every copy of the Cantor set in their closure. -/
def HitsCantor (S : Set (ℝ × ℝ)) : Prop :=
  ∀ f : (ℕ → Bool) → ℝ × ℝ, Continuous f → Injective f →
    range f ⊆ closure S → ∃ t, f t ∈ S

/-- A countable relatively closed subset of the retained points has countable closure.
The remaining part of the closure would otherwise contain an entire copy of Cantor space. -/
theorem HitsCantor.countable_closure {S : Set (ℝ × ℝ)} (h : HitsCantor S)
    (Q : Set S) (hc : Q.Countable) (hcl : IsClosed Q) :
    (closure (Subtype.val '' Q : Set (ℝ × ℝ))).Countable := by
  let A := (Subtype.val '' Q : Set (ℝ × ℝ))
  let B := closure A ∩ Aᶜ
  have hA : A.Countable := hc.image _
  have : PolishSpace B := (isClosed_closure.isGδ.inter hA.isGδ_compl).polishSpace
  have hB : B.Countable := by
    by_contra hn
    have hu : ¬ (univ : Set B).Countable := fun h' ↦ hn (by simpa using h'.image Subtype.val)
    obtain ⟨f, _, hf, hi⟩ := isClosed_univ.exists_nat_bool_injection_of_not_countable hu
    have hsub : closure A ⊆ closure S := closure_mono (by rintro _ ⟨x, _, rfl⟩; exact x.prop)
    obtain ⟨t, ht⟩ := h (Subtype.val ∘ f) (continuous_subtypeVal.comp hf)
      (Subtype.val_injective.comp hi) (range_subset_iff.mpr fun t ↦ hsub (f t).prop.1)
    refine (f t).prop.2 ⟨⟨_, ht⟩, hcl.closure_subset ?_, rfl⟩
    rw [IsInducing.subtypeVal.closure_eq_preimage_closure_image]
    exact (f t).prop.1
  exact (hA.union hB).mono fun x hx ↦ or_iff_not_imp_left.mpr fun ha ↦ ⟨hx, ha⟩

/-- Countable nonempty closed sets in the retained subspace have isolated points. -/
theorem HitsCantor.isolated {S : Set (ℝ × ℝ)} (h : HitsCantor S) (Q : Set S)
    (hc : Q.Countable) (hn : Q.Nonempty) (hcl : IsClosed Q) :
    ∃ x ∈ Q, ∃ U : Set S, IsOpen U ∧ U ∩ Q = {x} := by
  obtain ⟨y, hy, V, ho, hv⟩ := exists_isolated_of_polish (h.countable_closure Q hc hcl)
    (hn.image _).closure isClosed_closure
  have hyV : y ∈ V :=
    (show y ∈ V ∩ closure (Subtype.val '' Q) by rw [hv]; exact rfl).1
  obtain ⟨_, hxV, x, hx, rfl⟩ := mem_closure_iff.mp hy V ho hyV
  refine ⟨x, hx, _, ho.preimage continuous_subtypeVal, Subset.antisymm ?_
    (singleton_subset_iff.mpr ⟨hxV, hx⟩)⟩
  rintro z ⟨hzV, hz⟩
  have key (w : S) (hwV : w.val ∈ V) (hw : w ∈ Q) : w.val = y := by
    have hw' : w.val ∈ V ∩ closure (Subtype.val '' Q) :=
      ⟨hwV, subset_closure (mem_image_of_mem _ hw)⟩
    rw [hv] at hw'
    exact hw'
  exact Subtype.val_injective ((key z hzV hz).trans (key x hxV hx).symm)

/-- The vertical segments over retained nodes and the sequences realizing their two
halves. The closure and convergence here are for the ordinary Euclidean subspace. -/
structure Segments (S : Set (ℝ × ℝ)) (g : S → ℝ) where
  /-- Nodes at which the vertical fiber is allowed to be nontrivial. -/
  D : Set S
  /-- A closed relation containing the vertical segments. -/
  T : Set (S × ℝ)
  /-- Left endpoint. -/
  l : S → ℝ
  /-- Right endpoint. -/
  r : S → ℝ
  /-- The children of each node. -/
  seq : S → ℕ → S
  countable : D.Countable
  closed : IsClosed T
  bounded : T ⊆ univ ×ˢ Icc 0 1
  unique : ∀ p ∈ T, p.1 ∈ D ∨ p.2 = g p.1
  segment : ∀ y ∈ D, {y} ×ˢ Icc (l y) (r y) ⊆ T
  lower : ∀ y ∈ D, l y ≤ g y
  upper : ∀ y ∈ D, g y ≤ r y
  children : ∀ y ∈ D, ∀ n, seq y n ∈ D
  distinct : ∀ y ∈ D, ∀ n, seq y n ≠ y
  even : ∀ y ∈ D, ∀ n, l (seq y (2 * n)) = g y ∧ r (seq y (2 * n)) = r y
  odd : ∀ y ∈ D, ∀ n, l (seq y (2 * n + 1)) = l y ∧ r (seq y (2 * n + 1)) = g y
  converges : ∀ y ∈ D, Tendsto (seq y) atTop (𝓝 y)
  root : ∃ d ∈ D, g d < r d

variable {X I : Type} [TopologicalSpace X]

/-- The graph obstruction survives thinning, even when the retained set is no longer Polish.
On the trace all coordinates other than the designated one are Euclidean continuous. -/
theorem nonzero_of_segments {e : X → I → ℝ} (he : IsInducing e)
    {p : X → ℝ × ℝ} (hp : Continuous p)
    {K S : Set (ℝ × ℝ)} (hs : S ⊆ K) (h : HitsCantor S)
    (f : S → X) (hf : ∀ x, p (f x) = x.val) (i : I)
    (hc : ∀ j, j ≠ i → Continuous fun x ↦ e (f x) j)
    (data : Segments S (fun x ↦ e (f x) i)) : ¬ ZeroDimensionalSpace (p ⁻¹' K) := by
  let g : S → ℝ := fun x ↦ e (f x) i
  obtain ⟨d, hd, hrd⟩ := data.root
  have hneg := not_largeInductiveDimLe_zero data.D univ g data.T data.l data.r data.seq
    data.countable (subset_univ _) data.closed data.bounded
    (fun q hq ↦ (data.unique q hq).imp_right fun heq ↦ ⟨trivial, heq⟩)
    data.segment data.lower data.upper data.children data.distinct data.even data.odd
    data.converges h.isolated d hd hrd
  let A := (univ : Set S)
  let tA : TopologicalSpace A := @instTopologicalSpaceSubtype S (· ∈ A)
    ((inferInstance : TopologicalSpace S) ⊓ induced g inferInstance)
  have hg : IsInducing (fun x : A ↦ (x.val, g x.val)) := isInducing_graph_map A g
  have := hg.secondCountableTopology
  let m (x : A) := f x.val
  have hm : Continuous m := by
    apply he.continuous_iff.mpr
    refine continuous_pi fun j ↦ ?_
    by_cases hj : j = i
    · subst j
      exact continuous_snd.comp hg.continuous
    · exact (hc j hj).comp (continuous_fst.comp hg.continuous)
  let r (x : X) := (p x, e x i)
  have hr : Continuous r := hp.prodMk ((continuous_apply i).comp he.continuous)
  have heq : r ∘ m = (fun z : S × ℝ ↦ (z.1.val, z.2)) ∘ (fun x : A ↦ (x.val, g x.val)) := by
    funext x
    exact Prod.ext (hf _) rfl
  have hi : IsInducing m := by
    apply IsInducing.of_comp hm hr
    rw [heq]
    exact (IsInducing.subtypeVal.prodMap IsInducing.id).comp hg
  intro hz
  have : ZeroDimensionalSpace A :=
    zeroDimensionalSpace_of_isInducing (hi.codRestrict (s := p ⁻¹' K) fun x ↦
      show p (f x.val) ∈ K by rw [hf]; exact hs x.val.prop)
  exact hneg largeInductiveDimLe_zero_of_lindelof

end TopologyByExample.OpenProblems.TierS.Op0081

end
end _Consolidated_029

-- Source: TbeOp0081/Mixing.lean
section _Consolidated_030

/-!
# Mixing the horizontal coordinates

For a finite family, subtract an extension of the vertical coordinate on the union of the
compact graph supports. Set the corrected ordinate to zero over their projections even
away from the retained set. At each point, at most one distinct value of the resulting
observables lies outside a fixed countable set. Add a different positive multiple of the
sum of the horizontal coordinates to each observable on each slot. These rows have
countable projected pair fibers, so the simultaneous selection lemma supplies a shift.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

open Set Function Topology TopologicalSpace
open TopologyByExample.OpenProblems.Solutions.TbeOp1242

namespace TopologyByExample.OpenProblems.TierS.Op0081

variable {J X : Type} {k : ℕ}

/-- At a given point there is at most one distinct value outside the countable set. -/
def FewValues (v : J → ℝ × ℝ → ℝ) : Prop :=
  ∃ C : Set ℝ, C.Countable ∧
    ∀ p i j, v i p ∈ C ∨ v j p ∈ C ∨ v i p = v j p

private def total (x : Fin k → ℝ × ℝ) := ∑ i, (x i).1

private def mix (v : J → ℝ × ℝ → ℝ) (d : Fin k × J → ℝ) (x : Fin k → ℝ × ℝ)
    (i : Fin k × J) := v i.2 (x i.1) + d i * total x

private theorem total_strict (u : Fin k → Option (ℝ × ℝ)) (hu : ∃ i, u i = none) :
    StrictMono fun r : ℝ ↦ total (fill u (r, 0)) := by
  intro a b hab
  obtain ⟨i, hi⟩ := hu
  refine Finset.sum_lt_sum (fun j _ ↦ ?_) ⟨i, Finset.mem_univ _, ?_⟩
  · cases h : u j <;> simp [fill, h, hab.le]
  · simpa only [fill, hi, Option.elim_none] using hab

private theorem total_eq (u : Fin k → Option (ℝ × ℝ)) (p : ℝ × ℝ) :
    total (fill u (p.1, 0)) = total (fill u p) := by
  refine Finset.sum_congr rfl fun i _ ↦ ?_
  cases h : u i <;> simp [fill, h]

/-- Distinct nonzero mixing coefficients suffice. No generic choice of linear maps is
required. -/
private theorem mix_fibers {v : J → ℝ × ℝ → ℝ} (hv : FewValues v)
    (d : Fin k × J → ℝ) (hd : Injective d) (hd0 : ∀ i, d i ≠ 0) :
    PairFibers Prod.fst (mix v d) := by
  obtain ⟨C, hc, h⟩ := hv
  intro u hu i j hij a b
  let B (l : Fin k × J) := C ∪ {(u l.1).elim 0 (v l.2)}
  have hc' (l) : (B l).Countable := hc.union (countable_singleton _)
  let H := ((fun r ↦ (a - r) / d i) '' B i) ∪ ((fun r ↦ (b - r) / d j) '' B j) ∪
    {(a - b) / (d i - d j)}
  have hH : H.Countable := (((hc' i).image _).union ((hc' j).image _)).union
    (countable_singleton _)
  refine (hH.preimage (total_strict u hu).injective).mono ?_
  rintro _ ⟨p, ⟨hi, hj⟩, rfl⟩
  change total (fill u (p.1, 0)) ∈ H
  rw [total_eq]
  have cases' : v i.2 (fill u p i.1) ∈ B i ∨ v j.2 (fill u p j.1) ∈ B j ∨
      v i.2 (fill u p i.1) = v j.2 (fill u p j.1) := by
    cases h₁ : u i.1 with
    | some y => exact Or.inl (Or.inr (by simp [fill, h₁]))
    | none =>
      cases h₂ : u j.1 with
      | some z => exact Or.inr (Or.inl (Or.inr (by simp [fill, h₂])))
      | none =>
        simp only [fill, h₁, h₂, Option.elim_none]
        exact (h p _ _).imp (fun h ↦ Or.inl h) (Or.imp_left fun h ↦ Or.inl h)
  unfold mix at hi hj
  rcases cases' with h₁ | h₂ | h₃
  · exact Or.inl (Or.inl ⟨_, h₁, (div_eq_iff (hd0 i)).mpr (by linarith)⟩)
  · exact Or.inl (Or.inr ⟨_, h₂, (div_eq_iff (hd0 j)).mpr (by linarith)⟩)
  · right
    rw [mem_singleton_iff, eq_div_iff (sub_ne_zero.mpr (hd.ne hij))]
    linarith

private def rows (v : J → ℝ × ℝ → ℝ) (x : Fin k → ℝ × ℝ) :
    Fin k ⊕ (Fin k × J) → ℝ :=
  Sum.elim (fun i ↦ (x i).1) fun i ↦ v i.2 (x i.1)

private def shear (d : Fin k × J → ℝ) (b : ℝ)
    (w : Fin k ⊕ (Fin k × J) → ℝ) : Fin k ⊕ (Fin k × J) → ℝ :=
  Sum.elim (fun i ↦ w (.inl i)) fun i ↦ (w (.inr i) + d i * ∑ a, w (.inl a)) + b

private theorem embedding_shear (d : Fin k × J → ℝ) (b : ℝ) :
    IsEmbedding (shear d b) := by
  have hc (d' : Fin k × J → ℝ) (b' : ℝ) : Continuous (shear d' b') := by
    refine continuous_pi ?_
    rintro (i | i)
    · exact continuous_apply _
    · simp only [shear, Sum.elim_inr]
      fun_prop
  have hl : LeftInverse (shear (-d) (-b)) (shear d b) := by
    intro w
    funext i
    cases i <;> simp [shear]
    ring
  exact (hl.isClosedEmbedding (hc _ _) (hc _ _)).isEmbedding

/-- The corrected finite rows give the covering dimension bound. -/
private theorem dim_of_mixed_rows [Finite J] [TopologicalSpace X] {S : Set (ℝ × ℝ)}
    (h : AvoidsPairs S) {v : J → ℝ × ℝ → ℝ} (hv : FewValues v)
    (hm : ∀ i, Measurable (v i)) (x : X → Fin k → ℝ × ℝ)
    (hx : ∀ y i, x y i ∈ S) (hi : ∀ y i, Irrational (x y i).1)
    (he : IsEmbedding (rows v ∘ x)) : CoveringDimLe 1 X := by
  let := Fintype.ofFinite J
  let e := Fintype.equivFin (Fin k × J)
  let d (i : Fin k × J) := ((e i).val : ℝ) + 1
  have hd : Injective d := by
    intro i j hij
    exact e.injective (Fin.ext (Nat.cast_injective (add_right_cancel hij)))
  have hd0 (i) : d i ≠ 0 := by unfold d; positivity
  have hm' (i) : Measurable fun z ↦ mix v d z i :=
    ((hm _).comp (measurable_pi_apply _)).add (measurable_const.mul
      (Finset.measurable_fun_sum _ fun _ _ ↦ measurable_fst.comp (measurable_pi_apply _)))
  obtain ⟨b, hb⟩ := h _ hm' (mix_fibers hv d hd hd0)
  refine coveringDimLe_of_sparse ((embedding_shear d b).comp he) ?_
  intro y
  rintro (i | i) (j | j) a c ha hc
  · exact (hi y i ⟨a, ha.symm⟩).elim
  · exact (hi y i ⟨a, ha.symm⟩).elim
  · exact (hi y j ⟨c, hc.symm⟩).elim
  · exact congrArg Sum.inr (hb (x y) (hx y) i j a c ha hc)

private theorem extension {E : Set (ℝ × ℝ)} (hc : IsCompact E) (hi : InjOn Prod.fst E) :
    ∃ g : C(ℝ, ℝ), ∀ p ∈ E, g p.1 = p.2 := by
  have : CompactSpace E := isCompact_iff_compactSpace.mp hc
  let q : E → ℝ := fun x ↦ x.val.1
  have hq : IsClosedEmbedding q := (continuous_fst.comp continuous_subtypeVal).isClosedEmbedding
    fun x y he ↦ Subtype.ext (hi x.prop y.prop he)
  obtain ⟨g, hg⟩ := ContinuousMap.exists_extension hq
    (⟨fun x ↦ x.val.2, continuous_snd.comp continuous_subtypeVal⟩ : C(E, ℝ))
  exact ⟨g, fun p hp ↦ DFunLike.congr_fun hg ⟨p, hp⟩⟩

/-- The data used for a finite family of graph coordinates. Each additional coordinate
has countable range away from its compact support. The supports lie on a common graph
and are disjoint. -/
structure GraphFamily (J : Type) where
  /-- Compact supports of graph coordinates. -/
  E : J → Set (ℝ × ℝ)
  /-- Borel extensions of the graph coordinates to all plane points. -/
  g : J → ℝ × ℝ → ℝ
  compact : ∀ i, IsCompact (E i)
  disjoint : Pairwise (Disjoint on E)
  horizontal : InjOn Prod.fst (⋃ i, E i)
  measurable : ∀ i, Measurable (g i)
  exceptions : ∀ i, (g i '' (E i)ᶜ).Countable

namespace GraphFamily

variable (P : GraphFamily J)

private theorem finite_correction [Finite J] :
    ∃ (w : C(ℝ, ℝ)) (v : Option J → ℝ × ℝ → ℝ), FewValues v ∧
      (∀ i, Measurable (v i)) ∧ (∀ i, v (some i) = P.g i) ∧
      ∀ z, (z.1 ∈ Prod.fst '' (⋃ i, P.E i) → z ∈ ⋃ i, P.E i) →
        v none z = z.2 - w z.1 := by
  classical
  let E := ⋃ i, P.E i
  have hE : IsCompact E := by
    simpa only [mem_univ,
        iUnion_true] using (finite_univ (α := J)).isCompact_biUnion (fun i _ ↦ P.compact i)
  obtain ⟨w, hw⟩ := extension hE P.horizontal
  let v : Option J → ℝ × ℝ → ℝ
    | none => fun z ↦ if z.1 ∈ Prod.fst '' E then 0 else z.2 - w z.1
    | some i => P.g i
  refine ⟨w, v, ?_, ?_, fun _ ↦ rfl, ?_⟩
  · let C := insert (0 : ℝ) (⋃ i, P.g i '' (P.E i)ᶜ)
    have hC : C.Countable := (countable_iUnion P.exceptions).insert _
    have hva (z : ℝ × ℝ) (i : Option J) (hi : v i z ∉ C) :
        (i = none ∧ z ∉ E) ∨ ∃ j, i = some j ∧ z ∈ P.E j := by
      cases i with
      | none =>
        refine Or.inl ⟨rfl, fun hz ↦ hi ?_⟩
        have hze := mem_image_of_mem Prod.fst hz
        exact Or.inl (ite_eq_left hze)
      | some i =>
        exact Or.inr ⟨i, rfl, by_contra fun hn ↦
          hi (Or.inr (mem_iUnion.mpr ⟨i, mem_image_of_mem _ hn⟩))⟩
    refine ⟨C, hC, fun z i j ↦ or_iff_not_imp_left.mpr fun hi ↦
      or_iff_not_imp_left.mpr fun hj ↦ ?_⟩
    rcases hva z i hi with ⟨rfl, hn⟩ | ⟨i, rfl, hzi⟩ <;>
      rcases hva z j hj with ⟨rfl, hn'⟩ | ⟨j, rfl, hzj⟩
    · rfl
    · exact (hn (mem_iUnion.mpr ⟨j, hzj⟩)).elim
    · exact (hn' (mem_iUnion.mpr ⟨i, hzi⟩)).elim
    · have heq : i = j := by_contra fun he ↦ disjoint_left.mp (P.disjoint he) hzi hzj
      rw [heq]
  · rintro (_ | i)
    · exact Measurable.ite ((hE.image continuous_fst).isClosed.measurableSet.preimage
        measurable_fst) measurable_const (measurable_snd.sub (w.continuous.measurable.comp
          measurable_fst))
    · exact P.measurable i
  · intro z hz
    by_cases ha : z.1 ∈ Prod.fst '' E
    · simp only [v, ite_eq_left ha, hw z (hz ha), sub_self]
    · exact ite_eq_right ha

/-- Simultaneous graph of all coordinates on a tuple of planar points. -/
def view (x : Fin k → ℝ × ℝ) (i : J) (a : Fin k) := (x a, P.g i (x a))

private theorem finite_dim [Finite J] [Nonempty J] [TopologicalSpace X]
    {S : Set (ℝ × ℝ)} (h : AvoidsPairs S) (x : X → Fin k → ℝ × ℝ)
    (hx : ∀ y i, x y i ∈ S) (hi : ∀ y i, Irrational (x y i).1)
    (hs : ∀ y i, (x y i).1 ∈ Prod.fst '' (⋃ j, P.E j) → x y i ∈ ⋃ j, P.E j)
    (he : IsEmbedding (P.view ∘ x)) : CoveringDimLe 1 X := by
  obtain ⟨w, v, hv, hm, hv', hw⟩ := P.finite_correction
  obtain ⟨j₀⟩ := ‹Nonempty J›
  have ct (j : J) (a : Fin k) : Continuous fun y ↦ (x y a, P.g j (x y a)) :=
    (continuous_apply a).comp ((continuous_apply j).comp he.continuous)
  have ht (a : Fin k) : Continuous fun y ↦ x y a := (ct j₀ a).fst
  let m := rows v ∘ x
  let r (z : Fin k ⊕ (Fin k × Option J) → ℝ) (j : J) (a : Fin k) :=
    ((z (.inl a), z (.inr (a, none)) + w (z (.inl a))), z (.inr (a, some j)))
  have hc : Continuous m := by
    refine continuous_pi ?_
    rintro (a | ⟨a, _ | j⟩)
    · exact (ht a).fst
    · change Continuous (fun y ↦ v none (x y a))
      simp_rw [fun y ↦ hw _ (hs y a)]
      exact (ht a).snd.sub (w.continuous.comp (ht a).fst)
    · change Continuous (fun y ↦ v (some j) (x y a))
      rw [hv']
      exact (ct j a).snd
  have hr : Continuous r := by unfold r; fun_prop
  have heq : r ∘ m = P.view ∘ x := by
    funext y j a
    simp only [r, m, rows, view, comp_apply, Sum.elim_inl, Sum.elim_inr, hv',
      hw _ (hs y a), sub_add_cancel]
  exact dim_of_mixed_rows h hv hm x hx hi (.of_comp hc hr (heq.symm ▸ he))


/-- Restrict the graph family to a set of labels. -/
def restrict (A : Set J) : GraphFamily A where
  E i := P.E i.val
  g i := P.g i.val
  compact i := P.compact i.val
  disjoint _ _ h := P.disjoint (Subtype.val_injective.ne h)
  horizontal := P.horizontal.mono (iUnion_subset fun i ↦ subset_iUnion P.E i.val)
  measurable i := P.measurable i.val
  exceptions i := P.exceptions i.val

private theorem stage_embedding (A : Set J) (hne : A.Nonempty)
    {x : X → Fin k → ℝ × ℝ} (hx : Injective x) :
    @IsEmbedding X _ (⨅ j ∈ A, induced (fun y ↦ P.view (x y) j) inferInstance) _
      ((P.restrict A).view ∘ x) := by
  let t : TopologicalSpace X := ⨅ j ∈ A, induced (fun y ↦ P.view (x y) j) inferInstance
  refine ⟨⟨?_⟩, fun y z h ↦ hx ?_⟩
  · change _ = induced _ (⨅ i : A, induced (fun w : A → Fin k → (ℝ × ℝ) × ℝ ↦ w i)
      inferInstance)
    rw [induced_iInf]
    simp_rw [induced_compose]
    exact le_antisymm (le_iInf fun i ↦ iInf₂_le i.val i.prop)
      (le_iInf₂ fun j hj ↦ iInf_le _ (⟨j, hj⟩ : A))
  · funext a
    exact congrArg Prod.fst (congrFun (congrFun h ⟨hne.some, hne.some_mem⟩) a)

private theorem dim_of_view [Nonempty J] [TopologicalSpace X] [HereditarilyLindelofSpace X]
    {S : Set (ℝ × ℝ)} (h : AvoidsPairs S) (x : X → Fin k → ℝ × ℝ)
    (hx : ∀ y i, x y i ∈ S) (hi : ∀ y i, Irrational (x y i).1)
    (hs : ∀ y i, x y i ∈ ⋃ j, P.E j)
    (he : IsEmbedding (P.view ∘ x)) : CoveringDimLe 1 X := by
  let σ (i : J) := induced (fun y ↦ P.view (x y) i) inferInstance
  have htop : ‹TopologicalSpace X› = ⨅ i, σ i := by
    rw [he.isInducing.eq_induced]
    change induced _ (⨅ i : J, induced (fun w : J → Fin k → (ℝ × ℝ) × ℝ ↦ w i)
      inferInstance) = _
    rw [induced_iInf]
    simp_rw [induced_compose]
    rfl
  have hinj : Injective x := Injective.of_comp he.injective
  have hl : @HereditarilyLindelofSpace X (⨅ i, σ i) := htop ▸ ‹HereditarilyLindelofSpace X›
  rw [htop]
  refine coveringDimLe_one_iInf_family σ ?_ ?_ hl
  · intro s hne
    let t : TopologicalSpace X := ⨅ i ∈ s, σ i
    have : Nonempty (s : Set J) := (show (s : Set J).Nonempty from hne).to_subtype
    have he' : IsEmbedding ((P.restrict (s : Set J)).view ∘ x) :=
      P.stage_embedding s hne hinj
    refine ⟨he'.metrizableSpace, (P.restrict (s : Set J)).finite_dim h x hx hi ?_ he'⟩
    rintro y i ⟨z, hz, heq⟩
    have hz' : z ∈ ⋃ j, P.E j := (iUnion_subset
      (fun j : (s : Set J) ↦ subset_iUnion P.E j.val)) hz
    exact P.horizontal hz' (hs y i) heq ▸ hz
  · intro A hc hn
    let t : TopologicalSpace X := ⨅ i ∈ A, σ i
    have := hc.to_subtype
    have := (P.stage_embedding A hn hinj).metrizableSpace
    exact inferInstanceAs (NormalSpace X)

/-- All finite powers satisfy the covering dimension bound if the original topology is
induced by the simultaneous graph and the retained points lie in the compact supports. -/
theorem dim_powers [Nonempty J] [TopologicalSpace X] (hc : IsCosmicSpace X)
    {S : Set (ℝ × ℝ)} (h : AvoidsPairs S) (p : X → ℝ × ℝ)
    (hx : ∀ y, p y ∈ S) (hi : ∀ y, Irrational (p y).1)
    (hs : ∀ y, p y ∈ ⋃ j, P.E j)
    (he : IsEmbedding fun y i ↦ (p y, P.g i (p y))) (k : ℕ) :
    CoveringDimLe 1 (Fin k → X) := by
  have := hereditarilyLindelofSpace_of_isCosmicSpace (cosmic_power hc k)
  refine P.dim_of_view h (fun x i ↦ p (x i)) (fun _ _ ↦ hx _) (fun _ _ ↦ hi _)
    (fun _ _ ↦ hs _) ?_
  have hpow := IsEmbedding.piMap (ι := Fin k) fun _ ↦ he
  let r := fun w : J → Fin k → (ℝ × ℝ) × ℝ ↦ fun a i ↦ w i a
  apply IsEmbedding.of_comp (g := r) _ _ hpow
  · exact continuous_pi fun i ↦ continuous_pi fun a ↦
      (continuous_apply i).comp ((continuous_apply a).comp hpow.continuous)
  · exact continuous_pi fun a ↦ continuous_pi fun i ↦ (continuous_apply a).comp (continuous_apply i)

end GraphFamily

end TopologyByExample.OpenProblems.TierS.Op0081

end
end _Consolidated_030

-- Source: TbeOp0081/Reduction.lean
section _Consolidated_031

/-!
# A criterion for a dimension gap in a cosmic group

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Function Filter
open TopologyByExample.OpenProblems.Solutions.TbeOp1242

namespace TopologyByExample.OpenProblems.TierS.Op0081

variable {J : Type} {S : Set (ℝ × ℝ)}

/-- Injective first projection turns the planar selection property into the
Cantor-set condition for the thinned graph. -/
theorem Rich.hitsCantor (h : Rich S) {E : Set (ℝ × ℝ)}
    (hc : IsClosed E) (hi : InjOn Prod.fst E) : HitsCantor (S ∩ E) := by
  intro f hf inj hs
  have hr := hs.trans (closure_minimal inter_subset_right hc)
  have hi' : Injective (Prod.fst ∘ f) :=
    fun x y he ↦ inj (hi (hr (mem_range_self x)) (hr (mem_range_self y)) he)
  have hcard : Cardinal.continuum ≤ Cardinal.mk (Prod.fst '' range f) := by
    rw [← range_comp, Cardinal.mk_range_eq _ hi', Cardinal.mk_arrow,
      Cardinal.lift_id, Cardinal.lift_id, Cardinal.mk_bool, Cardinal.mk_nat,
      Cardinal.two_power_aleph0]
  obtain ⟨_, hz, t, rfl⟩ := h _ (isCompact_range hf).measurableSet hcard
  exact ⟨t, hz, hr (mem_range_self t)⟩

/-- Geometric data for the remaining construction. All topologies mentioned in the
input are Euclidean. The refined topology and the group are constructed in the proof. -/
structure PlanarFamily (J : Type) (S : Set (ℝ × ℝ)) extends GraphFamily J where
  /-- The countable exceptional sets. -/
  D : J → Set (ℝ × ℝ)
  nodes : ∀ i, D i ⊆ E i
  countable : ∀ i, (D i).Countable
  ordinary : ∀ i, ∀ z ∈ S ∩ ⋃ j, E j, z ∉ D i →
    ContinuousWithinAt (g i) (S ∩ ⋃ j, E j) z
  irrational : ∀ i, ∀ z ∈ E i, Irrational z.1
  /-- The common countable cover on which all coordinates are continuous. -/
  layers : ∃ L : ℕ → Set (ℝ × ℝ), S ∩ (⋃ i, E i) ⊆ ⋃ n, L n ∧
    ∀ n i, ContinuousOn (g i) (L n)
  /-- Each trace has the prescribed vertical intervals and attached sequences. -/
  segments : ∀ i, Nonempty (Segments (S ∩ E i) (fun x ↦ g i x.val))
  /-- Every potential separator contains a support. -/
  hits : ∀ K : Set (ℝ × ℝ), IsCompact K → (interior (Prod.fst '' K)).Nonempty →
    ∃ i, E i ⊆ K

namespace PlanarFamily

variable (P : PlanarFamily J S)

/-- Underlying subset with its unrefined topology. -/
def base := S ∩ ⋃ i, P.E i

private def chart (z : ℝ × ℝ) : Bool ⊕ J → ℝ :=
  Sum.elim (fun b ↦ if b then z.1 else z.2) fun i ↦ P.g i z

private theorem chart_ordinary {z : ℝ × ℝ} {A : Set (ℝ × ℝ)} (i : Bool ⊕ J)
    (h : ∀ j, i = Sum.inr j → ContinuousWithinAt (P.g j) A z) :
    ContinuousWithinAt (fun x ↦ P.chart x i) A z := by
  rcases i with ((_ | _) | i)
  · exact continuous_snd.continuousWithinAt
  · exact continuous_fst.continuousWithinAt
  · exact h i rfl

private theorem cosmic {X : Type} [TopologicalSpace X] {p : X → ℝ × ℝ}
    (hp : Continuous p) (hr : ∀ x, p x ∈ P.base)
    (he : IsEmbedding (P.chart ∘ p)) : IsCosmicSpace X := by
  have := he.t35Space
  obtain ⟨L, hL, hc⟩ := P.layers
  let A (n) := p ⁻¹' L n
  have hA : ⋃ n, A n = univ := by
    rw [show (⋃ n, A n) = p ⁻¹' (⋃ n, L n) from (preimage_iUnion).symm]
    exact eq_univ_of_forall fun x ↦ hL (hr x)
  refine isCosmicSpace_of_iUnion A hA fun n ↦ ?_
  let q : A n → L n := fun x ↦ ⟨p x, x.prop⟩
  let g : L n → Bool ⊕ J → ℝ := fun z ↦ P.chart z
  have hq : Continuous q := (hp.comp continuous_subtypeVal).subtype_mk _
  have hg : Continuous g := continuous_pi fun i ↦
    (continuousOn_iff_continuous_domRestrict.mp
      (show ContinuousOn (fun z ↦ P.chart z i) (L n) from
        fun z hz ↦ P.chart_ordinary i fun j _ ↦ hc n j z hz))
  have := (IsInducing.of_comp hq hg (he.isInducing.comp
    (IsInducing.subtypeVal (t := A n)))).secondCountableTopology
  exact exists_countable_network_of_secondCountable

private theorem trace {X : Type} [TopologicalSpace X] {p : X → ℝ × ℝ}
    (hS : Rich S) (hp : Continuous p) (hr : ∀ z ∈ P.base, ∃ x, p x = z)
    (he : IsEmbedding (P.chart ∘ p)) (i : J)
    {K : Set (ℝ × ℝ)} (hK : P.E i ⊆ K) : ¬ ZeroDimensionalSpace (p ⁻¹' K) := by
  have ha : S ∩ P.E i ⊆ P.base := inter_subset_inter_right _ (subset_iUnion _ i)
  choose f hf using fun z : ↥(S ∩ P.E i) ↦ hr z (ha z.prop)
  have hhit := hS.hitsCantor (P.compact i).isClosed
    (P.horizontal.mono (subset_iUnion P.E i))
  refine nonzero_of_segments he.isInducing hp (inter_subset_right.trans hK) hhit f hf
    (.inr i) ?_ ?_
  · intro j hj
    simp only [comp_apply, hf]
    apply ContinuousOn.domRestrict (s := S ∩ P.E i) (f := fun z ↦ P.chart z j)
    intro z hz
    apply P.chart_ordinary
    intro b hb
    have hn : z ∉ P.D b := fun hm ↦ disjoint_left.mp
      (P.disjoint (show b ≠ i from fun heq ↦ hj (hb.trans (congrArg Sum.inr heq))))
      (P.nodes b hm) hz.2
    exact (P.ordinary b z (ha hz) hn).mono ha
  · simp only [comp_apply, hf]
    exact Classical.choice (P.segments i)

private theorem chart_planarAt {X : Type} {p : X → ℝ × ℝ} (hr : ∀ x, p x ∈ P.base)
    {x : X} {i : Bool ⊕ J} (h : ∀ j, i = Sum.inr j → p x ∉ P.D j) :
    PlanarAt p (fun y ↦ (P.chart ∘ p) y i) x := by
  have hc := P.chart_ordinary (A := P.base) (z := p x) i
    fun j hj ↦ P.ordinary j (p x) (hr x) (h j hj)
  intro U ho hu
  obtain ⟨V, hv, hx, hs⟩ := mem_nhdsWithin.mp
    (hc.preimage_mem_nhdsWithin (ho.mem_nhds hu))
  intro hcl
  obtain ⟨_, hy, y, hny, rfl⟩ := mem_closure_iff.mp hcl V hv hx
  exact hny (hs ⟨hy, hr y⟩)


private theorem ball_support (z : ℝ × ℝ) {ε : ℝ} (hε : 0 < ε) :
    ∃ i, P.E i ⊆ Metric.ball z ε := by
  obtain ⟨i, hi⟩ := P.hits _ (isCompact_closedBall z (ε / 2))
    ⟨z.1, interior_maximal (image_mono Metric.ball_subset_closedBall)
      (isOpenMap_fst _ Metric.isOpen_ball) ⟨z, Metric.mem_ball_self (half_pos hε), rfl⟩⟩
  exact ⟨i, hi.trans (Metric.closedBall_subset_ball (half_lt_self hε))⟩

include P in
/-- Construct the refined topology and the counterexample group from the geometric data. -/
theorem disproof (hS : Rich S) (hA : AvoidsPairs S) :
    ¬ TopologicalGroups.ArhangelskiiCountableNetworkGroupIndEqDim := by
  obtain ⟨j₀, _⟩ := P.ball_support (0, 0) one_pos
  have : Nonempty J := ⟨j₀⟩
  let p : P.base → ℝ × ℝ := Subtype.val
  let t : TopologicalSpace P.base := induced (P.chart ∘ p) inferInstance
  have he : IsEmbedding (P.chart ∘ p) := IsEmbedding.induced (by
    intro x y he
    exact Subtype.ext (Prod.ext (congrFun he (.inl true)) (congrFun he (.inl false))))
  have hp : Continuous p :=
    ((continuous_apply (Sum.inl true : Bool ⊕ J)).comp he.continuous).prodMk
      ((continuous_apply (Sum.inl false : Bool ⊕ J)).comp he.continuous)
  have hr (x : P.base) : p x ∈ P.base := x.prop
  have hsurj : ∀ z ∈ P.base, ∃ x, p x = z := fun z hz ↦ ⟨⟨z, hz⟩, rfl⟩
  have hc := P.cosmic hp hr he
  have hgr : IsEmbedding fun x i ↦ (p x, P.g i (p x)) := by
    let r (w : J → (ℝ × ℝ) × ℝ) : Bool ⊕ J → ℝ :=
      Sum.elim (fun b ↦ if b then (w j₀).1.1 else (w j₀).1.2) fun i ↦ (w i).2
    have cr : Continuous r := by
      refine continuous_pi ?_
      rintro ((_ | _) | i)
      · exact (continuous_apply j₀).fst.snd
      · exact (continuous_apply j₀).fst.fst
      · exact (continuous_apply i).snd
    exact .of_comp (continuous_pi fun i ↦ hp.prodMk ((continuous_apply (Sum.inr i : Bool ⊕ J)).comp
      he.continuous)) cr he
  have hi (x) : Irrational (p x).1 := by
    obtain ⟨i, h⟩ := mem_iUnion.mp (hr x).2
    exact P.irrational i _ h
  refine disproof_of_finite_powers hc
    (P.dim_powers hc hA p (fun x ↦ (hr x).1) hi (fun x ↦ (hr x).2) hgr)
    (not_smallInductiveDimLe_of_plane hc he.isInducing hp ?_ ?_ ?_ ?_)
  · intro z
    rw [Metric.mem_closure_iff]
    intro ε hε
    obtain ⟨i, hi⟩ := P.ball_support z hε
    obtain ⟨a, _⟩ := (Classical.choice (P.segments i)).root
    obtain ⟨x, hx⟩ := hsurj a ⟨a.prop.1, mem_iUnion.mpr ⟨i, a.prop.2⟩⟩
    exact ⟨_, mem_range_self x, by rw [hx, dist_comm]; exact hi a.prop.2⟩
  · rintro (b | i)
    · exact (countable_empty).mono fun _ hx ↦ hx (P.chart_planarAt hr fun _ hj ↦
        (Sum.inl_ne_inr hj).elim)
    · refine ((P.countable i).preimage (show Injective p from Subtype.val_injective)).mono
        fun x hx ↦ by_contra fun hn ↦ hx (P.chart_planarAt hr fun j hj ↦ ?_)
      exact Sum.inr.inj hj ▸ hn
  · have hn := P.trace hS hp hsurj he j₀ (Subset.refl _)
    have hne : ¬ p ⁻¹' P.E j₀ ⊆ p ⁻¹' P.D j₀ := by
      intro hsub
      have := hc.1
      have := hc.2.1
      exact hn (zeroDimensionalSpace_of_countable_set (((P.countable _).preimage
        (show Injective p from Subtype.val_injective)).mono hsub))
    obtain ⟨x, hx, hx'⟩ := not_subset.mp hne
    refine ⟨x, fun i ↦ P.chart_planarAt hr fun j _ hj ↦ ?_⟩
    by_cases h : j₀ = j
    · subst j
      exact hx' hj
    · exact disjoint_left.mp (P.disjoint h) hx (P.nodes j hj)
  · intro K hK hk
    obtain ⟨i, hi⟩ := P.hits K hK hk
    exact P.trace hS hp hsurj he i hi

end PlanarFamily

/-- Reduction to the existence of compatible compactly supported graphs on a planar
set meeting every Borel set with continuum many distinct first coordinates. -/
theorem disproof_of_planar_families
    (h : ∀ S : Set (ℝ × ℝ), Rich S → ∃ J : Type, Nonempty (PlanarFamily J S)) :
    ¬ TopologicalGroups.ArhangelskiiCountableNetworkGroupIndEqDim := by
  obtain ⟨S, hr, ha⟩ := exists_rich_avoidsPairs
  obtain ⟨_, ⟨P⟩⟩ := h S hr
  exact P.disproof hr ha

end TopologyByExample.OpenProblems.TierS.Op0081

end
end _Consolidated_031

-- Source: TbeOp3311.lean
section _Consolidated_032

/-!
# Homeomorphic discrete abelian groups need not have homeomorphic Bohr topologies

Problem TBE-OP-3311 (Comfort, Trigos-Arrieta) asks whether two locally compact abelian groups
that are homeomorphic must have homeomorphic Bohr topologies. The answer is no, by a theorem of
Kunen: the countably infinite Boolean group `V₂ = ⊕_ℕ ℤ/2` and the group `V₃ = ⊕_ℕ ℤ/3`, both
discrete, are homeomorphic (each is a countably infinite discrete space), but there is not even
a continuous injection from the Bohr topology of `V₂` into that of `V₃`.

The Bohr topology of a discrete module over `ZMod p` is the initial topology of its linear
functionals to `ZMod p` (`TopologyByExample.Bohr.bohr_eq_linTop`). Kunen's argument applies a
normal form theorem for sequences of vectors, indexed by finite increasing tuples, to the values
of a continuous map on sums of four basis vectors, and a Ramsey-type case analysis shows that two
of these values coincide.

The theorem is due to K. Kunen (Bohr topologies and partition theorems for vector spaces,
Topology Appl. 90 (1998)); it answers van Douwen's question whether abelian groups of the same
cardinality have homeomorphic Bohr topologies (Comfort's Question 3F.3), of which the present
question (Question 3F.4) is the extension to locally compact abelian groups. Independently,
D. Dikranjan and S. Watson obtained non-homeomorphic Bohr topologies for groups of very large
uncountable cardinality.

The proof here follows Kunen's, with these departures:
* Kunen's normal form theorem (his Theorem 3.4) is proved with a Ramsey ultrafilter, and the
  set-theoretic hypothesis is then removed by an absoluteness argument. Here an arbitrary
  nonprincipal ultrafilter is used: membership of the infinite set in the ultrafilter is replaced
  by *conditions* (an ultrafilter set for each finite set of indices), and an infinite set all of
  whose finite subsets satisfy the condition is extracted by an explicit recursion.
* Kunen's Lemmas 3.5 and 3.7 are combined into one statement.
* Kunen's Theorem 4.1 is proved only for `k = 4`, `p = 2`, `q = 3`, in the weaker form that the
  map vanishes at some tuple, which is all that the non-homeomorphism needs; for systems of arity
  at least two, Kunen's Lemma 4.3 is replaced by its special case for `4`-tuples, with the
  required permutation patterns found by a finite check carried out by kernel computation.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp3311

open TopologyByExample.Bohr

/-- **TBE-OP-3311 is disproved.** Homeomorphic locally compact abelian groups need not have
homeomorphic Bohr topologies: `⊕_ℕ ℤ/2` and `⊕_ℕ ℤ/3`, discrete, are a counterexample. -/
theorem disproved :
    ¬ TopologicalGroups.ComfortTrigosLcaHomeomorphicImpliesBohrHomeomorphic := by
  intro h
  let t2 : TopologicalSpace (Multiplicative (ℕ →₀ ZMod 2)) := ⊥
  let t3 : TopologicalSpace (Multiplicative (ℕ →₀ ZMod 3)) := ⊥
  have : DiscreteTopology (Multiplicative (ℕ →₀ ZMod 2)) := ⟨rfl⟩
  have : DiscreteTopology (Multiplicative (ℕ →₀ ZMod 3)) := ⟨rfl⟩
  have : Infinite (ℕ →₀ ZMod 2) := Finsupp.infinite_of_left
  have : Infinite (ℕ →₀ ZMod 3) := Finsupp.infinite_of_left
  have e : Multiplicative (ℕ →₀ ZMod 2) ≃ Multiplicative (ℕ →₀ ZMod 3) :=
    (Cardinal.eq.1 ((Cardinal.mk_eq_aleph0 (ℕ →₀ ZMod 2)).trans
      (Cardinal.mk_eq_aleph0 (ℕ →₀ ZMod 3)).symm)).some
  have hb := h _ _ isTopologicalGroup_of_discreteTopology inferInstance inferInstance
    isTopologicalGroup_of_discreteTopology inferInstance inferInstance
    ⟨e.toHomeomorphOfDiscrete⟩
  rw [bohr_eq_linTop (p := 2), bohr_eq_linTop (p := 3)] at hb
  exact not_nonempty_homeomorph hb

end TopologyByExample.OpenProblems.Solutions.TbeOp3311

end
end _Consolidated_032

-- Source: TbeOp0081/Tree.lean
section _Consolidated_033

/-!
# Compactly supported graph coordinates

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Function Filter Metric
open TopologyByExample.OpenProblems.Solutions.TbeOp1242

namespace TopologyByExample.OpenProblems.TierS.Op0081

/-- Closed planar neighbourhoods and horizontal strips supporting a tree of points.
The strips separate siblings and avoid the layer of the parent. -/
structure StripTree (L : ℕ → Set ℝ) where
  /-- Nodes. -/
  d : List ℕ → ℝ × ℝ
  /-- Layer at a node. -/
  k : List ℕ → ℕ
  /-- Open horizontal intervals, clopen among irrationals. -/
  U : List ℕ → Set ℝ
  /-- Closed planar neighbourhoods. -/
  B : List ℕ → Set (ℝ × ℝ)
  belongs : ∀ t, (d t).1 ∈ L (k t)
  root : U [] = univ
  opened : ∀ t, IsOpen (U t)
  clopen : ∀ t x, Irrational x → x ∈ closure (U t) → x ∈ U t
  closed : ∀ t, IsClosed (B t)
  center : ∀ t, d t ∈ B t
  strip : ∀ t, B t ⊆ Prod.fst ⁻¹' U t
  nested : ∀ t n, B (n :: t) ⊆ B t
  sub : ∀ t n, U (n :: t) ⊆ U t
  away : ∀ t n, Disjoint (U (n :: t)) (L (k t))
  siblings : ∀ t, Pairwise (Disjoint on fun n ↦ U (n :: t))
  small : ∀ t n, B (n :: t) ⊆ ball (d (n :: t)) ((1 / 2 : ℝ) ^ t.length)
  narrow : ∀ t n, U (n :: t) ⊆ ball (d (n :: t)).1 ((1 / 2 : ℝ) ^ t.length)
  accum : ∀ t V, IsOpen V → d t ∈ V → ∀ᶠ n in atTop, B (n :: t) ⊆ V
  collects : ∀ t V, IsOpen V → (d t).1 ∈ V → ∀ᶠ n in atTop, closure (U (n :: t)) ⊆ V

namespace StripTree

variable {L : ℕ → Set ℝ} (A : StripTree L) {x : ℝ} {u v : List ℕ}

/-- The compact support. -/
def E := treeCl (fun t ↦ {A.d t}) []

/-- Every node belongs to the support. -/
theorem subset_E (t : List ℕ) : A.d t ∈ A.E :=
  subset_treeCl (fun t ↦ {A.d t}) t [] (by simp only [List.append_nil, mem_singleton_iff])

/-- A closed set containing all the nodes contains the support. -/
theorem E_subset {K : Set (ℝ × ℝ)} (hc : IsClosed K) (hd : ∀ t, A.d t ∈ K) :
    A.E ⊆ K :=
  closure_minimal (iUnion_subset fun _ ↦ singleton_subset_iff.mpr (hd _)) hc

private theorem memU (t : List ℕ) : (A.d t).1 ∈ A.U t :=
  A.strip _ (A.center t)

/-- A point leaves the tree at the given node. -/
def Stops (x : ℝ) (t : List ℕ) := x ∈ A.U t ∧ ∀ n, x ∉ A.U (n :: t)

private theorem stops (t : List ℕ) : A.Stops (A.d t).1 t :=
  ⟨A.memU t, fun n h ↦ disjoint_left.mp (A.away _ n) h (A.belongs t)⟩

private theorem level (hu : x ∈ A.U u) (hv : x ∈ A.U v)
    (hl : u.length = v.length) : u = v := by
  induction u generalizing v with
  | nil => exact (List.length_eq_zero_iff.mp hl.symm).symm
  | cons i u ih =>
    cases v with
    | nil => simp only [List.length_cons, List.length_nil, Nat.add_eq_zero_iff,
        List.length_eq_zero_iff, one_ne_zero, and_false] at hl
    | cons j v =>
      obtain rfl := ih (A.sub _ _ hu) (A.sub _ _ hv) (by simpa using hl)
      obtain rfl : i = j := by_contra fun hn ↦ disjoint_left.mp (A.siblings _ hn) hu hv
      rfl

private theorem descend (hu : x ∈ A.U u) (hv : x ∈ A.U v)
    (hl : u.length ≤ v.length) :
    Icc (lft v) (rgt v) ⊆ Icc (lft u) (rgt u) ∧ (A.Stops x u → u = v) := by
  induction v with
  | nil =>
    obtain rfl := A.level hu hv (by simp at hl; simp [hl])
    exact ⟨Subset.rfl, fun _ ↦ rfl⟩
  | cons n v ih =>
    rcases hl.eq_or_lt with he | he
    · obtain rfl := A.level hu hv he
      exact ⟨Subset.rfl, fun _ ↦ rfl⟩
    obtain ⟨hs, ht⟩ := ih (A.sub _ _ hv) (Nat.le_of_lt_succ he)
    refine ⟨(Icc_cons_subset _ _).trans hs, fun h ↦ ?_⟩
    obtain rfl := ht h
    exact (h.2 n hv).elim

private theorem stops_unique (hu : A.Stops x u) (hv : A.Stops x v) : u = v := by
  rcases le_total u.length v.length with h | h
  · exact (A.descend hu.1 hv.1 h).2 hu
  · exact ((A.descend hv.1 hu.1 h).2 hv).symm

private theorem long (h : ¬ ∃ t, A.Stops x t) (m : ℕ) :
    ∃ t, x ∈ A.U t ∧ t.length = m := by
  induction m with
  | zero => exact ⟨[], by simp only [A.root, mem_univ], rfl⟩
  | succ m ih =>
    obtain ⟨t, hx, ht⟩ := ih
    obtain ⟨i, hi⟩ := not_forall_not.mp fun hn ↦ h ⟨t, hx, hn⟩
    exact ⟨i :: t, hi, by simp [ht]⟩

private theorem limit_mem (hc : IsCompact A.E) (h : ¬ ∃ t, A.Stops x t) :
    x ∈ Prod.fst '' A.E := by
  apply (hc.image continuous_fst).isClosed.closure_subset
  rw [Metric.mem_closure_iff]
  intro ε hε
  obtain ⟨m, hm⟩ := exists_pow_lt_of_lt_one hε (show (1 / 2 : ℝ) < 1 by norm_num)
  obtain ⟨_ | ⟨n, t⟩, hx, ht⟩ := A.long h (m + 1)
  · simp only [List.length_nil, Nat.right_eq_add, Nat.add_eq_zero_iff, one_ne_zero, and_false] at ht
  simp only [List.length_cons, Nat.add_right_cancel_iff] at ht
  exact ⟨_, mem_image_of_mem _ (A.subset_E (n :: t)),
    lt_trans (mem_ball.mp (A.narrow t n hx)) (ht.symm ▸ hm)⟩

private theorem follows {z : ℝ × ℝ} (hz : z ∈ A.E) (hx : z.1 ∈ A.U u) :
    z ∈ treeCl (fun t ↦ {A.d t}) u := by
  induction u with
  | nil => exact hz
  | cons n t ih =>
    have h := ih (A.sub _ _ hx)
    rw [treeCl_eq (fun _ ↦ isClosed_singleton) A.closed
      (fun s ↦ singleton_subset_iff.mpr (A.center s)) A.nested
      (fun s U ho hs ↦ A.accum _ U ho (singleton_subset_iff.mp hs))] at h
    rcases h with rfl | h
    · exact ((A.stops _).2 n hx).elim
    obtain ⟨i, hi⟩ := mem_iUnion.mp h
    have hi' : z.1 ∈ A.U (i :: t) := A.strip _
      (treeCl_subset A.closed (fun s ↦ singleton_subset_iff.mpr (A.center s)) A.nested _ hi)
    obtain rfl : i = n := by_contra fun hn ↦ disjoint_left.mp (A.siblings _ hn) hi' hx
    exact hi

private theorem at_stop {z : ℝ × ℝ} (hz : z ∈ A.E) (hx : A.Stops z.1 u) :
    z = A.d u := by
  have h := A.follows hz hx.1
  rw [treeCl_eq (fun _ ↦ isClosed_singleton) A.closed
    (fun s ↦ singleton_subset_iff.mpr (A.center s)) A.nested
    (fun s U ho hs ↦ A.accum _ U ho (singleton_subset_iff.mp hs))] at h
  rcases h with h | h
  · exact h
  obtain ⟨i, hi⟩ := mem_iUnion.mp h
  exact (hx.2 i (A.strip _ (treeCl_subset A.closed
    (fun s ↦ singleton_subset_iff.mpr (A.center s)) A.nested _ hi))).elim

/-- The first coordinate determines either a node or a unique branch limit. -/
theorem horizontal : InjOn Prod.fst A.E := by
  intro z hz w hw he
  change z.1 = w.1 at he
  by_cases h : ∃ t, A.Stops z.1 t
  · obtain ⟨t, ht⟩ := h
    exact (A.at_stop hz ht).trans (A.at_stop hw (he ▸ ht)).symm
  by_contra hn
  obtain ⟨m, hm⟩ := exists_pow_lt_of_lt_one (half_pos (dist_pos.mpr hn))
    (show (1 / 2 : ℝ) < 1 by norm_num)
  obtain ⟨_ | ⟨n, t⟩, hx, ht⟩ := A.long h (m + 1)
  · simp only [List.length_nil, Nat.right_eq_add, Nat.add_eq_zero_iff, one_ne_zero, and_false] at ht
  simp only [List.length_cons, Nat.add_right_cancel_iff] at ht
  subst m
  have hb := treeCl_subset A.closed
    (fun s ↦ singleton_subset_iff.mpr (A.center s)) A.nested (n :: t)
  have h₁ := mem_ball.mp (A.small t n (hb (A.follows hz hx)))
  have h₂ := mem_ball.mp (A.small t n (hb (A.follows hw (he ▸ hx))))
  linarith [dist_triangle_right z w (A.d (n :: t))]

/-- Assign the midpoint where the point leaves the tree, and use the common
point of the shrinking intervals along an infinite branch. -/
def f (x : ℝ) : ℝ := by
  classical
  exact if h : ∃ t, A.Stops x t then mid h.choose
    else sSup (lft '' {u | x ∈ A.U u})

private theorem f_stop (h : A.Stops x u) : A.f x = mid u := by
  have h' : ∃ t, A.Stops x t := ⟨u, h⟩
  rw [f, dite_eq_left h', A.stops_unique h'.choose_spec h]

private theorem inside_stop (h : A.Stops x u) (hv : x ∈ A.U v) :
    Icc (lft u) (rgt u) ⊆ Icc (lft v) (rgt v) := by
  rcases le_total v.length u.length with hl | hl
  · exact (A.descend hv h.1 hl).1
  · rw [(A.descend h.1 hv hl).2 h]

private theorem inside (hu : x ∈ A.U u) : A.f x ∈ Icc (lft u) (rgt u) := by
  by_cases h : ∃ t, A.Stops x t
  · obtain ⟨t, ht⟩ := h
    rw [A.f_stop ht]
    exact A.inside_stop ht hu ⟨lft_le_mid _, mid_le_rgt _⟩
  rw [f, dite_eq_right h]
  have he : lft u ∈ lft '' {v | x ∈ A.U v} := ⟨u, hu, rfl⟩
  have hb : rgt u ∈ upperBounds (lft '' {v | x ∈ A.U v}) := by
    rintro _ ⟨v, hv, rfl⟩
    rcases le_total u.length v.length with hl | hl
    · exact ((A.descend hu hv hl).1
        (left_mem_Icc.mpr ((lft_le_mid _).trans (mid_le_rgt _)))).2
    · exact ((A.descend hv hu hl).1
        (right_mem_Icc.mpr ((lft_le_mid _).trans (mid_le_rgt _)))).1
  exact ⟨le_csSup ⟨_, hb⟩ he, csSup_le ⟨_, he⟩ hb⟩

private theorem narrow_height (hu : x ∈ A.U u) {y : ℝ} (hy : y ∈ Icc (lft u) (rgt u)) :
    dist y (A.f x) ≤ (1 / 2 : ℝ) ^ u.length := by
  rw [← rgt_sub_lft, Real.dist_eq, abs_le]
  have ⟨h₁, h₂⟩ := A.inside hu
  exact ⟨by linarith [hy.1], by linarith [hy.2]⟩

private theorem f_cont {B : Set ℝ} (hi : Irrational x)
    (h : ∀ t, x = (A.d t).1 → B ⊆ L (A.k t)) : ContinuousWithinAt A.f B x := by
  rw [Metric.continuousWithinAt_iff]
  intro ε hε
  by_cases hs : ∃ t, A.Stops x t
  · obtain ⟨t, ht⟩ := hs
    have hn : ∀ᶠ y in 𝓝 x, y ∈ B → A.Stops y t := by
      by_cases he : x = (A.d t).1
      · filter_upwards [(A.opened t).mem_nhds ht.1] with y hy hy'
        exact ⟨hy, fun n hn ↦ disjoint_left.mp (A.away _ _) hn (h _ he hy')⟩
      have hc : IsClosed ({(A.d t).1} ∪ ⋃ n, closure (A.U (n :: t))) :=
        isClosed_union_iUnion_of_eventually isClosed_singleton (fun _ ↦ isClosed_closure)
          fun U ho hs ↦ A.collects _ _ ho (singleton_subset_iff.mp hs)
      have hx : x ∈ ({(A.d t).1} ∪ ⋃ n, closure (A.U (n :: t)))ᶜ :=
        fun hm ↦ hm.elim he fun hm' ↦ by
          obtain ⟨n, hn⟩ := mem_iUnion.mp hm'
          exact ht.2 n (A.clopen _ _ hi hn)
      filter_upwards [(A.opened t).mem_nhds ht.1, hc.isOpen_compl.mem_nhds hx] with y hy hy' _
      exact ⟨hy, fun n hn ↦ hy' (Or.inr (mem_iUnion.mpr ⟨n, subset_closure hn⟩))⟩
    obtain ⟨δ, hδ, hd⟩ := Metric.mem_nhds_iff.mp hn
    refine ⟨δ, hδ, fun y hy hy' ↦ ?_⟩
    rw [A.f_stop (hd (mem_ball.mpr hy') hy), A.f_stop ht, dist_self]
    exact hε
  obtain ⟨m, hm⟩ := exists_pow_lt_of_lt_one hε (show (1 / 2 : ℝ) < 1 by norm_num)
  obtain ⟨t, ht, rfl⟩ := A.long hs m
  obtain ⟨δ, hδ, hd⟩ := Metric.mem_nhds_iff.mp ((A.opened t).mem_nhds ht)
  exact ⟨δ, hδ, fun y _ hy ↦ (A.narrow_height ht (A.inside (hd hy))).trans_lt hm⟩

private theorem meas_f : Measurable A.f := by
  let D := range (fun q : ℚ ↦ (q : ℝ)) ∪ range (fun t ↦ (A.d t).1)
  apply measurable_of_measurable_on_compl_countable D
    ((countable_range _).union (countable_range _))
  apply Continuous.measurable
  apply continuousOn_iff_continuous_domRestrict.mp
  exact fun x hx ↦ A.f_cont (fun h ↦ hx (Or.inl h)) fun t he ↦
    (hx (Or.inr ⟨t, he.symm⟩)).elim

/-- Only the points of the compact support itself require unrestricted values.
Omit other points in those vertical fibers from the extension. -/
def g (z : ℝ × ℝ) : ℝ := by
  classical
  exact if z.1 ∈ Prod.fst '' A.E ∧ z ∉ A.E then 0 else A.f z.1

/-- The graph coordinate is Borel whenever the support is compact. -/
theorem measurable (hc : IsCompact A.E) : Measurable A.g := by
  classical
  exact Measurable.ite (((hc.image continuous_fst).measurableSet.preimage measurable_fst).inter
    hc.measurableSet.compl) measurable_const (A.meas_f.comp measurable_fst)

/-- Outside the compact support the only values are zero and node midpoints. -/
theorem exceptions (hc : IsCompact A.E) : (A.g '' A.Eᶜ).Countable := by
  refine ((countable_singleton (0 : ℝ)).union (countable_range mid)).mono ?_
  rintro _ ⟨z, hz, rfl⟩
  unfold g
  split
  · exact Or.inl rfl
  · rename_i hn
    obtain ⟨t, ht⟩ := by_contra (fun hh ↦ hn ⟨A.limit_mem hc hh, hz⟩)
    exact Or.inr ⟨t, (A.f_stop ht).symm⟩

/-- On a partial graph over the irrationals, the coordinate is continuous
away from nodes and continuous at each node within its layer. -/
theorem continuous {Z : Set (ℝ × ℝ)} (hh : InjOn Prod.fst (A.E ∪ Z))
    {z : ℝ × ℝ} (hz : z ∈ Z) (hi : Irrational z.1)
    (hl : ∀ t, z = A.d t → Prod.fst '' Z ⊆ L (A.k t)) :
    ContinuousWithinAt A.g Z z := by
  have he (w) (hw : w ∈ Z) : A.g w = A.f w.1 := by
    unfold g
    split
    · rename_i h
      obtain ⟨⟨v, hv, hv'⟩, hn⟩ := h
      exact (hn (hh (Or.inl hv) (Or.inr hw) hv' ▸ hv)).elim
    · rfl
  have hf := A.f_cont (B := Prod.fst '' Z) hi fun t ht ↦ hl t
    (hh (Or.inr hz) (Or.inl (A.subset_E _)) ht)
  exact (hf.comp continuous_fst.continuousWithinAt
    (mapsTo_image _ _)).congr he (he _ hz)

/-- The intervals attached to the tree give a closed relation with vertical
segments at the nodes, even on a trace retaining only some branch limits. -/
theorem segments {S : Set (ℝ × ℝ)} (hs : ∀ t, A.d t ∈ S) :
    Nonempty (Segments (S ∩ A.E) (fun x ↦ A.g x.val)) := by
  let C := S ∩ A.E
  let D (t : List ℕ) : C := ⟨A.d t, hs _, A.subset_E _⟩
  have hi : Injective D := by
    intro t u h
    have he : (A.d t).1 = (A.d u).1 := congrArg (fun p : C ↦ p.val.1) h
    exact A.stops_unique (A.stops t) (he.symm ▸ A.stops u)
  let idx := invFun D
  have hi' (t) : idx (D t) = t := leftInverse_invFun hi t
  let R (t : List ℕ) := {p : C × ℝ | p.1.val.1 ∈ A.U t → p.2 ∈ Icc (lft t) (rgt t)}
  have hg (z : C) : A.g z.val = A.f z.val.1 := by
    unfold g
    split
    · rename_i h
      exact (h.2 z.prop.2).elim
    · rfl
  have hm (t) : A.g (D t).val = mid t := (hg _).trans (A.f_stop (A.stops t))
  refine ⟨{
    D := range D
    T := ⋂ t, R t
    l := lft ∘ idx
    r := rgt ∘ idx
    seq := fun z n ↦ D (n :: idx z)
    countable := countable_range _
    closed := isClosed_iInter fun t ↦ isClosed_imp
      ((A.opened t).preimage (continuous_subtypeVal.comp continuous_fst).fst)
      (isClosed_Icc.preimage continuous_snd)
    bounded := fun p hp ↦ ⟨trivial, Icc_subset_unit []
      ((mem_iInter.mp hp []) (by simp only [A.root, mem_univ]))⟩
    unique := ?_
    segment := ?_
    lower := ?_
    upper := ?_
    children := fun _ _ _ ↦ mem_range_self _
    distinct := ?_
    even := ?_
    odd := ?_
    converges := ?_
    root := ⟨D [], mem_range_self _, by rw [hm, comp_apply, hi']; exact mid_lt_rgt _⟩
  }⟩
  · intro p hp
    by_cases h : ∃ t, A.Stops p.1.val.1 t
    · obtain ⟨t, ht⟩ := h
      exact Or.inl ⟨t, Subtype.ext (A.at_stop p.1.prop.2 ht).symm⟩
    right
    rw [hg]
    by_contra hn
    obtain ⟨m, hm⟩ := exists_pow_lt_of_lt_one (dist_pos.mpr hn)
      (show (1 / 2 : ℝ) < 1 by norm_num)
    obtain ⟨t, ht, rfl⟩ := A.long h m
    exact hm.not_ge (A.narrow_height ht (mem_iInter.mp hp t ht))
  · rintro _ ⟨t, rfl⟩ ⟨z, y⟩ ⟨hz, hy⟩
    change z = D t at hz
    subst z
    simp only [comp_apply, hi'] at hy
    exact mem_iInter.mpr fun u hu ↦ A.inside_stop (A.stops t) hu hy
  · rintro _ ⟨t, rfl⟩
    rw [comp_apply, hi', hm]
    exact lft_le_mid _
  · rintro _ ⟨t, rfl⟩
    rw [comp_apply, hi', hm]
    exact mid_le_rgt _
  · rintro _ ⟨t, rfl⟩ n he
    rw [hi'] at he
    have := congrArg List.length (hi he)
    simp only [List.length_cons, Nat.add_eq_left, one_ne_zero] at this
  · rintro _ ⟨t, rfl⟩ n
    have he : Even (2 * n) := even_two_mul _
    simp only [comp_apply, hi', hm, lft_cons_even he, rgt_cons_even he, and_self]
  · rintro _ ⟨t, rfl⟩ n
    have ho : ¬ Even (2 * n + 1) := by simp only [Nat.not_even_bit1, not_false_eq_true]
    simp only [comp_apply, hi', hm, lft_cons_odd ho, rgt_cons_odd ho, and_self]
  · rintro _ ⟨t, rfl⟩
    rw [hi', IsInducing.subtypeVal.tendsto_nhds_iff]
    apply _root_.tendsto_nhds.mpr
    intro W ho hz
    filter_upwards [A.accum t W ho hz] with n hn
    exact hn (A.center _)

end StripTree

/-- Family of compacta relevant to the separator argument. -/
abbrev Obstacles := {K : Set (ℝ × ℝ) // IsCompact K ∧ (interior (Prod.fst '' K)).Nonempty}

/-- Reserved subsets of the obstacles, arranged on a common countable set of
layers. Every nonempty relatively open set still admits nodes off any one layer. -/
structure Reserves where
  /-- Countably many closed layers. -/
  L : ℕ → Set ℝ
  /-- The portion of each obstacle used. -/
  C : Obstacles → Set (ℝ × ℝ)
  closed : ∀ n, IsClosed (L n)
  disjoint : Pairwise (Disjoint on L)
  compact : ∀ i, IsCompact (C i)
  nonempty : ∀ i, (C i).Nonempty
  sub : ∀ i, C i ⊆ i.val
  irr : ∀ i, ∀ z ∈ C i, Irrational z.1
  apart : Pairwise (Disjoint on fun i ↦ Prod.fst '' C i)
  select : ∀ S : Set (ℝ × ℝ), Rich S → ∀ i V, IsOpen V → (V ∩ C i).Nonempty →
    ∀ n, ∃ z ∈ V ∩ C i, z ∈ S ∧ z.1 ∉ L n ∧ ∃ m, z.1 ∈ L m

namespace Reserves

variable (R : Reserves) {S : Set (ℝ × ℝ)}

include R in
/-- Construct the graph functions on an entire family of trees simultaneously. -/
theorem planarFamily (A : Obstacles → StripTree R.L)
    (hs : ∀ i t, (A i).d t ∈ S ∩ R.C i) : Nonempty (PlanarFamily Obstacles S) := by
  let E (i) := (A i).E
  have hE (i) : E i ⊆ R.C i := (A i).E_subset (R.compact i).isClosed fun t ↦ (hs i t).2
  have hc (i) : IsCompact (E i) :=
    (R.compact i).of_isClosed_subset (isClosed_treeCl _ _) (hE i)
  have hh : InjOn Prod.fst (⋃ i, E i) := by
    intro z hz w hw he
    obtain ⟨i, hi⟩ := mem_iUnion.mp hz
    obtain ⟨j, hj⟩ := mem_iUnion.mp hw
    obtain rfl : i = j := by_contra fun hn ↦ disjoint_left.mp (R.apart hn)
      (mem_image_of_mem _ (hE _ hi)) ⟨w, hE _ hj, he.symm⟩
    exact (A i).horizontal hi hj he
  let Z := S ∩ ⋃ i, E i
  have cont (Y : Set (ℝ × ℝ)) (hY : Y ⊆ Z) (i : Obstacles) (z : ℝ × ℝ) (hz : z ∈ Y)
      (hl : ∀ t, z = (A i).d t → Prod.fst '' Y ⊆ R.L ((A i).k t)) :
      ContinuousWithinAt (A i).g Y z := by
    obtain ⟨j, hj⟩ := mem_iUnion.mp (hY hz).2
    exact (A i).continuous (hh.mono (union_subset (subset_iUnion E i)
      (hY.trans inter_subset_right))) hz (R.irr j _ (hE _ hj)) hl
  refine ⟨{
    E := E
    g := fun i ↦ (A i).g
    compact := hc
    disjoint := fun i j hij ↦ disjoint_left.mpr fun z hz hw ↦
      disjoint_left.mp (R.apart hij) (mem_image_of_mem _ (hE i hz)) (mem_image_of_mem _ (hE j hw))
    horizontal := hh
    measurable := fun i ↦ (A i).measurable (hc i)
    exceptions := fun i ↦ (A i).exceptions (hc i)
    D := fun i ↦ range (A i).d
    nodes := fun i ↦ range_subset_iff.mpr (A i).subset_E
    countable := fun _ ↦ countable_range _
    ordinary := fun i z hz hn ↦ cont Z (Subset.refl _) i z hz fun t he ↦ (hn ⟨t, he.symm⟩).elim
    irrational := fun i z hz ↦ R.irr i z (hE i hz)
    layers := ?_
    segments := fun i ↦ (A i).segments fun t ↦ (hs i t).1
    hits := fun K hk hi ↦ ⟨⟨K, hk, hi⟩, (hE _).trans (R.sub _)⟩
  }⟩
  let Y : ℕ → Set (ℝ × ℝ)
    | 0 => Z \ Prod.fst ⁻¹' (⋃ n, R.L n)
    | n + 1 => Z ∩ Prod.fst ⁻¹' R.L n
  refine ⟨Y, ?_, ?_⟩
  · intro z hz
    by_cases h : z.1 ∈ ⋃ n, R.L n
    · obtain ⟨n, hn⟩ := mem_iUnion.mp h
      exact mem_iUnion.mpr ⟨n + 1, hz, hn⟩
    · exact mem_iUnion.mpr ⟨0, hz, h⟩
  · rintro (_ | n) i z hz
    · refine cont _ sdiff_subset i z hz ?_
      rintro t rfl
      exact (hz.2 (mem_iUnion.mpr ⟨_, (A i).belongs t⟩)).elim
    · refine cont _ inter_subset_left i z hz ?_
      rintro t rfl
      obtain rfl : n = (A i).k t := by_contra fun hn ↦
        disjoint_left.mp (R.disjoint hn) hz.2 ((A i).belongs _)
      exact image_subset_iff.mpr inter_subset_right

end Reserves

end TopologyByExample.OpenProblems.TierS.Op0081

end
end _Consolidated_033
