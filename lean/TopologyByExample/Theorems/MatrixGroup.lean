/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.Theorems.SmallClasses
public import TopologyByExample.Theorems.PolishSpacesProperties
public import TopologyByExample.Spaces.OmegaOne
public import Mathlib.LinearAlgebra.Finsupp.LinearCombination
import TopologyByExample.Theorems.SparseTwin007
import TopologyByExample.Theorems.SparseTwin010

/-!
# An anticompact connected topological group

A symmetric real matrix realizes every assignment to countably many coordinates in a row,
and hence also in a column. The rows ensure that the subgroup they generate is connected.
The columns, used as tests on any countable family of integral combinations of the rows,
force compact subsets to be finite.

This file was written by Codex (OpenAI, GPT-6) under the direction of Evgenii Pavlov.
-/

@[expose] public section

noncomputable section
open Set Topology TopologicalSpace Cardinal

namespace TopologyByExample.MatrixGroup

variable {I : Type}

/-- Every restriction to a countable set of coordinates is realized. -/
def Full (S : Set (I → ℝ)) : Prop :=
  ∀ J : Set I, J.Countable → ∀ x : I → ℝ, ∃ y ∈ S, EqOn y x J

/-- A set with all countable projections full is dense. -/
theorem Full.dense {S : Set (I → ℝ)} (h : Full S) : Dense S := by
  rw [dense_iff_inter_open]
  rintro U ho ⟨x, hx⟩
  obtain ⟨F, A, hA, hsub⟩ := isOpen_pi_iff.mp ho x hx
  obtain ⟨y, hy, e⟩ := h F F.countable_toSet x
  exact ⟨y, hsub fun i hi ↦ (e hi).symm ▸ (hA i hi).2, hy⟩

/-- For an open set in a separable power, the closure is determined by countably many
coordinates. Choose one basic cylinder around each point of a dense sequence inside it. -/
private theorem depends [SeparableSpace (I → ℝ)] {U : Set (I → ℝ)} (ho : IsOpen U) :
    ∃ J : Set I, J.Countable ∧ ∀ x ∈ closure U, ∀ y, EqOn y x J → y ∈ closure U := by
  obtain ⟨D, hc, hd⟩ := exists_countable_dense (I → ℝ)
  have h : ∀ x : ↥(U ∩ D), ∃ F : Finset I, ∀ y, EqOn y x.val (↑F : Set I) → y ∈ U := by
    intro x
    obtain ⟨F, A, hA, hsub⟩ := isOpen_pi_iff.mp ho x.val x.property.1
    exact ⟨F, fun y e ↦ hsub fun i hi ↦ (e hi).symm ▸ (hA i hi).2⟩
  choose F hF using h
  have : Countable ↥(U ∩ D) := (hc.mono inter_subset_right).to_subtype
  let J := ⋃ x, (F x : Set I)
  refine ⟨J, countable_iUnion fun x ↦ (F x).countable_toSet, ?_⟩
  intro x hx y he
  let t : (I → ℝ) → I → ℝ := fun z ↦ y - x + z
  have ht : Continuous t := continuous_const.add continuous_id
  have hmap : MapsTo t (U ∩ D) U := by
    intro z hz
    refine hF ⟨z, hz⟩ _ (fun i hi ↦ ?_)
    have e := he (show i ∈ J from mem_iUnion.mpr ⟨⟨z, hz⟩, hi⟩)
    simp [t, e]
  have hh := hmap.closure ht (closure_minimal (hd.open_subset_closure_inter ho)
    isClosed_closure hx)
  simpa [t] using hh

/-- Any separation would give a point in the intersection of the two ambient closures.
Matching that point on countably many coordinates yields the same obstruction in the subset. -/
theorem Full.preconnected [SeparableSpace (I → ℝ)] {S : Set (I → ℝ)}
    (h : Full S) : IsPreconnected S := by
  rintro U V hu hv hsub ⟨x, -, hx⟩ ⟨y, -, hy⟩
  obtain ⟨A, hA, hU⟩ := depends hu
  obtain ⟨B, hB, hV⟩ := depends hv
  have hc : Set.univ ⊆ closure U ∪ closure V := by
    rw [← closure_union, ← h.dense.closure_eq]
    exact closure_mono hsub
  obtain ⟨z, -, hz, hz'⟩ := isPreconnected_closed_iff.mp isPreconnected_univ _ _
    isClosed_closure isClosed_closure hc ⟨x, mem_univ _, subset_closure hx⟩
      ⟨y, mem_univ _, subset_closure hy⟩
  obtain ⟨w, hw, ew⟩ := h _ (hA.union hB) z
  have h₁ := hU z hz w (ew.mono subset_union_left)
  have h₂ := hV z hz' w (ew.mono subset_union_right)
  have hn : (U ∩ V).Nonempty := by
    rcases hsub hw with hwu | hwv
    · exact mem_closure_iff.mp h₂ U hu hwu
    · rw [inter_comm]
      exact mem_closure_iff.mp h₁ V hv hwv
  obtain ⟨w, hw, hs⟩ := h.dense.inter_open_nonempty _ (hu.inter hv) hn
  exact ⟨w, hs, hw⟩

/-- Row and column indices. The higher rank determines the entry. -/
abbrev Index := OmegaOne × ℝ

private theorem card_index : #Index ≤ 𝔠 := by
  have h : #OmegaOne = ℵ₁ := by
    change #(Ordinal.omega 1 : Ordinal.{0}).ToType = _
    rw [Cardinal.mk_toType, Ordinal.card_omega]
  simp only [mk_prod, h, mk_real, lift_id]
  exact (mul_le_mul_left aleph_one_le_continuum 𝔠).trans_eq (mul_eq_self aleph0_le_continuum)

private theorem sep : SeparableSpace (Index → ℝ) := by
  have h : #Index ≤ #(ℕ → Bool) := by
    simp only [mk_arrow, mk_bool, mk_nat, lift_id, two_power_aleph0]
    exact card_index
  obtain ⟨e⟩ := h
  exact OpenProblems.Solutions.CompactAbelian.separableSpace_pi_of_injective e e.injective

private theorem code : ∃ d : ℝ → Index → ℝ, Full (range d) := by
  classical
  let P := (ℕ → Index) × (ℕ → ℝ)
  have h : #P ≤ #ℝ := by
    rw [mk_prod, mk_arrow, mk_arrow, mk_nat, mk_real]
    simp only [lift_id, continuum_power_aleph0]
    exact (mul_le_mul_left ((power_le_power_right card_index).trans_eq continuum_power_aleph0)
      𝔠).trans_eq (mul_eq_self aleph0_le_continuum)
  obtain ⟨e⟩ := h
  let r := Function.invFun (e : P → ℝ)
  let d := fun t ↦ Function.extend (r t).1 (r t).2 (0 : Index → ℝ)
  refine ⟨d, fun J hJ x ↦ ?_⟩
  obtain ⟨j, hj⟩ := (hJ.insert (Classical.arbitrary Index)).exists_eq_range
    (insert_nonempty _ _)
  let p : P := (j, x ∘ j)
  refine ⟨d (e p), mem_range_self _, fun i hi ↦ ?_⟩
  obtain ⟨m, rfl⟩ := show i ∈ range j from hj ▸ mem_insert_of_mem _ hi
  have hr : r (e p) = p := Function.leftInverse_invFun e.injective p
  have hf : (x ∘ j).FactorsThrough j := fun _ _ h ↦ congrArg x h
  unfold d
  rw [hr]
  exact hf.extend_apply _ _

/-- Every countable assignment occurs as a restriction of a row of a symmetric matrix. -/
theorem matrix : ∃ a : Index → Index → ℝ, (∀ i j, a i j = a j i) ∧ Full (range a) := by
  classical
  obtain ⟨d, hd⟩ := code
  let a (i j : Index) : ℝ :=
    if i.1 < j.1 then d j.2 i else if j.1 < i.1 then d i.2 j else 0
  refine ⟨a, ?_, ?_⟩
  · intro i j
    rcases lt_trichotomy i.1 j.1 with h | h | h
    · simp [a, h, not_lt.mpr h.le]
    · simp [a, h]
    · simp [a, h, not_lt.mpr h.le]
  · intro J hJ x
    obtain ⟨b, hb⟩ := OmegaOne.bddAbove_of_countable (hJ.image Prod.fst)
    obtain ⟨c, hc⟩ := exists_gt b
    obtain ⟨_, ⟨t, rfl⟩, ht⟩ := hd J hJ x
    refine ⟨a (c, t), mem_range_self _, fun i hi ↦ ?_⟩
    have h : i.1 < c := (hb (mem_image_of_mem _ hi)).trans_lt hc
    simpa [a, h, not_lt.mpr h.le] using ht hi

open Finsupp

/-- Pointwise bounded families of integer linear combinations involve only finitely many
indices. An interior box from the Baire theorem leaves every other coordinate unconstrained. -/
private theorem finite_support (f : ℕ → I →₀ ℤ)
    (hb : ∀ t : I → ℝ, ∃ C : ℝ, ∀ n, ‖linearCombination ℤ t (f n)‖ ≤ C) :
    ∃ F : Finset I, ∀ n i, i ∉ F → f n i = 0 := by
  classical
  let E := fun k : ℕ ↦ {t : I → ℝ | ∀ n, ‖linearCombination ℤ t (f n)‖ ≤ (k : ℝ)}
  have hcl (k : ℕ) : IsClosed (E k) := by
    unfold E
    rw [ofPred_forall]
    apply isClosed_iInter
    intro n
    apply isClosed_le _ continuous_const
    apply Continuous.norm
    simp only [linearCombination_apply, Finsupp.sum]
    exact continuous_finsetSum _ fun i _ ↦ (continuous_apply i).const_smul (f n i)
  have hcov : ⋃ k, E k = Set.univ := by
    refine eq_univ_of_forall fun t ↦ ?_
    obtain ⟨C, hc⟩ := hb t
    obtain ⟨k, hk⟩ := exists_nat_gt C
    exact mem_iUnion.mpr ⟨k, fun n ↦ (hc n).trans hk.le⟩
  have : BaireSpace (I → ℝ) := ProductRealBaire.baireSpace
  obtain ⟨k, x, hx⟩ := nonempty_interior_of_iUnion_of_closed hcl hcov
  obtain ⟨F, A, hA, hsub⟩ := isOpen_pi_iff.mp isOpen_interior x hx
  refine ⟨F, fun n i hi ↦ ?_⟩
  by_contra h
  have hne : (f n i : ℝ) ≠ 0 := by exact_mod_cast h
  let r := ((k : ℝ) + 1 - linearCombination ℤ x (f n)) / (f n i : ℝ)
  have hmem : x + Pi.single i r ∈ E k := by
    refine interior_subset (hsub (fun j hj ↦ ?_))
    have hji : j ≠ i := fun e ↦ hi (e ▸ hj)
    simpa [Pi.single_eq_of_ne hji] using (hA j hj).2
  have hh := hmem n
  have he : linearCombination ℤ (x + Pi.single i r) (f n) =
      linearCombination ℤ x (f n) + linearCombination ℤ (Pi.single i r) (f n) := by
    simp [linearCombination_apply, Finsupp.sum, smul_add, Finset.sum_add_distrib]
  rw [he, linearCombination_single_index, zsmul_eq_mul, mul_comm, show
    r * (f n i : ℝ) = (k : ℝ) + 1 - linearCombination ℤ x (f n) from div_mul_cancel₀ _ hne,
    Real.norm_eq_abs] at hh
  linarith [(abs_le.mp hh).2]

/-- Integer coefficients make the bounded possibilities on the remaining indices finite. -/
private theorem not_injective (f : ℕ → I →₀ ℤ)
    (hb : ∀ t : I → ℝ, ∃ C : ℝ, ∀ n, ‖linearCombination ℤ t (f n)‖ ≤ C) :
    ¬ Function.Injective f := by
  classical
  obtain ⟨F, hF⟩ := finite_support f hb
  have he (i : I) : ∃ k : ℤ, ∀ n, f n i ∈ Icc (-k) k := by
    obtain ⟨C, hC⟩ := hb (Pi.single i 1)
    obtain ⟨k, hk⟩ := exists_int_gt C
    refine ⟨k, fun n ↦ ?_⟩
    have h := (hC n).trans hk.le
    simp only [linearCombination_single_index, zsmul_eq_mul, mul_one, Real.norm_eq_abs] at h
    rw [mem_Icc]
    exact_mod_cast abs_le.mp h
  choose k hk using he
  let p : ℕ → ∀ i : ↥F, Icc (-k i.val) (k i.val) := fun n i ↦ ⟨_, hk i n⟩
  intro hinj
  have hp : Function.Injective p := by
    intro n m h
    apply hinj
    ext i
    by_cases hi : i ∈ F
    · exact congrArg Subtype.val (congrFun h ⟨i, hi⟩)
    · exact (hF _ _ hi).trans (hF _ _ hi).symm
  have := Finite.of_injective p hp
  exact _root_.not_finite ℕ

/-- Integral combinations of rows of a matrix. -/
def rows (a : I → I → ℝ) := (linearCombination ℤ a).range

/-- The column property forces any compact subset of the row group to be finite. -/
theorem anticompact {a : I → I → ℝ} (hc : Full (range fun j i ↦ a i j)) :
    AnticompactSpace (rows a) := by
  constructor
  intro K hK
  by_contra h
  let u := Set.Infinite.natEmbedding K h
  have hr (n : ℕ) : ∃ y, linearCombination ℤ a y = (u n).val.val := (u n).val.property
  choose f hf using hr
  have hinj : Function.Injective f := by
    intro n m e
    apply u.injective
    apply Subtype.ext
    apply Subtype.ext
    rw [← hf, ← hf, e]
  apply not_injective f _ hinj
  intro t
  obtain ⟨_, ⟨j, rfl⟩, hj⟩ := hc (⋃ n, ((f n).support : Set I))
    (countable_iUnion fun n ↦ (f n).support.countable_toSet) t
  obtain ⟨C, hC⟩ := hK.exists_bound_of_continuousOn
    (((continuous_apply j).comp continuous_subtypeVal).continuousOn)
  refine ⟨C, fun n ↦ ?_⟩
  have he : linearCombination ℤ t (f n) = (linearCombination ℤ a (f n)) j := by
    simp only [linearCombination_apply, Finsupp.sum, Finset.sum_apply, Pi.smul_apply]
    exact Finset.sum_congr rfl fun i hi ↦ congrArg (fun x : ℝ ↦ f n i • x)
      (hj (mem_iUnion.mpr ⟨n, hi⟩)).symm
  rw [he, hf]
  exact hC _ (u n).property

/-- Full rows give a preconnected row group. -/
theorem preconnected [SeparableSpace (I → ℝ)] {a : I → I → ℝ} (h : Full (range a)) :
    PreconnectedSpace (rows a) := by
  apply isPreconnected_iff_preconnectedSpace.mp
  apply Full.preconnected
  intro J hJ x
  obtain ⟨_, ⟨i, rfl⟩, hi⟩ := h J hJ x
  exact ⟨a i, ⟨Finsupp.single i 1, by simp⟩, hi⟩

/-- A connected, nontrivial, Hausdorff and anticompact group. -/
theorem witness : ∃ (X : Type) (_ : TopologicalSpace X), AdmitsTopologicalGroupStructure X ∧
    AnticompactSpace X ∧ ConnectedSpace X ∧ Nontrivial X ∧ T2Space X := by
  obtain ⟨a, hsym, h⟩ := matrix
  have hc : Full (range fun j i ↦ a i j) := by
    rwa [show (fun j i ↦ a i j) = a from funext fun i ↦ funext fun j ↦ hsym j i]
  have := sep
  have := preconnected h
  let G := ↥(rows a)
  refine ⟨G, inferInstance, ⟨inferInstanceAs (Group (Multiplicative G)),
    inferInstanceAs (IsTopologicalGroup (Multiplicative G))⟩, anticompact hc,
    ConnectedSpace.mk ⟨0⟩, ?_, inferInstance⟩
  let i : Index := Classical.arbitrary _
  obtain ⟨_, ⟨j, rfl⟩, hj⟩ := h {i} (countable_singleton _) (fun _ ↦ 1)
  let x : G := ⟨a j, ⟨Finsupp.single j 1, by simp⟩⟩
  refine ⟨⟨x, 0, fun he ↦ ?_⟩⟩
  exact one_ne_zero ((hj (mem_singleton i)).symm.trans (congrFun (congrArg Subtype.val he) i))

end TopologyByExample.MatrixGroup
