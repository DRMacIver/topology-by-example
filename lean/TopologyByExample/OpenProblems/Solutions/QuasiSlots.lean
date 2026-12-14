/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.TopologicalGroups
import TopologyByExample.Theorems.PseudocompactProduct
import TopologyByExample.OpenProblems.Solutions.CompactAbelian.SeparableQuotientDense
import Mathlib.Topology.Instances.AddCircle.DenseSubgroup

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
  simp at this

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
    exact ⟨(⌊a * t n⌋₊ : ℤ), by simp⟩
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
