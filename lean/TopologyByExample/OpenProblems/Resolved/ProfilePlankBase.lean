/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.QagtPartQ1
public import TopologyByExample.Spaces.OmegaOne
public import TopologyByExample.Theorems.SparseTwin007
public import Mathlib.Topology.Compactification.OnePoint.Basic
import Mathlib.Tactic

/-!
# A plank with different dense sets on the sides

The base is a product of one-point compactifications of the naturals.
Take the points with all coordinates finite on the lower levels and
the points with an infinite coordinate on the last level.

This file was written by Codex (OpenAI's AI model) working under the
direction of David R. MacIver.
-/

open Set Filter Topology Function

namespace TopologyByExample.OpenProblems.Resolved.BoundedPlank


@[expose] public noncomputable section

open TopologicalSpace _root_.OnePoint QagtPartQ1

/-- Index set of the cube. -/
abbrev I := ℕ → Bool
/-- The subspace of finite-valued points. -/
abbrev S := I → ℕ
/-- The ambient compact cube. -/
abbrev K := I → OnePoint ℕ

theorem separableS : SeparableSpace S :=
  Solutions.CompactAbelian.separableSpace_pi_of_injective id injective_id

theorem outside {D : Set I} (hc : D.Countable) : ∃ i, i ∉ D := by
  by_contra! h
  obtain ⟨f,hf⟩ := hc.exists_eq_range ⟨_,h (fun _ => false)⟩
  obtain ⟨n,hn⟩ := hf ▸ h (fun n => !(f n n))
  have he := congrFun hn n
  simp at he

/-- Include finite-valued points in the compact cube. -/
def inc : S → K := Pi.map fun _ => _root_.OnePoint.some

theorem embedding : IsEmbedding inc :=
  IsEmbedding.piMap (fun _ => OnePoint.isOpenEmbedding_coe.isEmbedding)

theorem dense : DenseRange inc :=
  DenseRange.piMap (fun _ => OnePoint.denseRange_coe)

/-- The complement of the finite-valued points. -/
abbrev Y := {x : K // ∃ i, x i = ∞}

/-- The lower levels in the ambient product. -/
def lower : S × OmegaOne → K × WithTop OmegaOne := Prod.map inc WithTop.some

/-- The top level in the ambient product. -/
def upper (y : Y) : K × WithTop OmegaOne := (y.val,⊤)

/-- The plank with complementary dense sets on the two parts. -/
abbrev X := ↥(range lower ∪ range upper)

/-- A point on a lower level. -/
def low (u : S × OmegaOne) : X := ⟨lower u,.inl (mem_range_self _)⟩
/-- A point on the top level. -/
def high (y : Y) : X := ⟨upper y,.inr (mem_range_self _)⟩

/-- The first projection onto the cube. -/
def base (x : X) := x.val.1

/-- The ordinal coordinate. -/
def height (x : X) := x.val.2

theorem baseCont : Continuous base := continuous_subtypeVal.fst

theorem heightCont : Continuous height := continuous_subtypeVal.snd

theorem points (x : X) : x ∈ range low ∨ x ∈ range high := by
  rcases x.property with ⟨u,h⟩ | ⟨y,h⟩
  · exact .inl ⟨u,Subtype.ext h⟩
  exact .inr ⟨y,Subtype.ext h⟩

theorem lowAt (x : X) : x ∈ range low ↔ height x < ⊤ := by
  constructor
  · rintro ⟨u,rfl⟩
    exact WithTop.coe_lt_top _
  intro h
  rcases points x with hx | ⟨y,rfl⟩
  · exact hx
  exact (lt_irrefl _ h).elim

theorem lowEmb : IsOpenEmbedding low := by
  have he : IsEmbedding lower := embedding.prodMap WithTop.isOpenEmbedding_coe.isEmbedding
  refine ⟨he.codRestrict (range lower ∪ range upper) (fun u => .inl (mem_range_self u)), ?_⟩
  rw [show range low = height ⁻¹' Iio ⊤ from Set.ext lowAt]
  exact isOpen_Iio.preimage heightCont

theorem highCont : Continuous high :=
  (continuous_subtypeVal.prodMk continuous_const).subtype_mk _

theorem lowDense : DenseRange low := by
  have hd : DenseRange (WithTop.some : OmegaOne → WithTop OmegaOne) := by
    intro h
    cases h with
    | top =>
      exact mem_closure_of_tendsto (WithTop.tendsto_coe_atTop (ι := OmegaOne))
        (Eventually.of_forall fun _ => mem_range_self _)
    | coe a => exact subset_closure (mem_range_self a)
  have h : DenseRange lower := dense.prodMap hd
  intro x
  rw [Topology.IsEmbedding.subtypeVal.isInducing.closure_eq_preimage_closure_image]
  rw [← Set.range_comp]
  exact h _

theorem fixes {z : K} {U : Set K} (hu : U ∈ 𝓝 z) :
    ∃ F : Set I, F.Finite ∧ ∀ w : K, (∀ i ∈ F, w i = z i) → w ∈ U := by
  rw [nhds_pi] at hu
  obtain ⟨F,hF,t,ht,h⟩ := Filter.mem_pi.mp hu
  refine ⟨F,hF,fun w hw => h (fun i hi => ?_)⟩
  rw [hw _ hi]
  exact mem_of_mem_nhds (ht i)

open Classical in
/-- Replace a single coordinate by infinity. -/
def replace (i : I) (z : K) : Y :=
  ⟨Function.update z i ∞,i,Function.update_self _ _ _⟩

theorem replaceCont (i : I) : Continuous (replace i) := by
  classical
  apply Continuous.subtype_mk
  apply continuous_pi
  intro j
  rcases eq_or_ne j i with rfl | h
  · simp [continuous_const]
  simp only [Function.update_of_ne h]
  exact continuous_apply _

theorem upperDense : DenseRange (Subtype.val : Y → K) := by
  classical
  intro z
  apply mem_closure_iff_nhds.mpr
  intro U hu
  obtain ⟨F,hf,h⟩ := fixes hu
  obtain ⟨i,hi⟩ := outside hf.countable
  exact ⟨_,h _ (fun j hj => Function.update_of_ne (ne_of_mem_of_not_mem hj hi) _ _),
    mem_range_self (replace i z)⟩

theorem highBounded : IsBoundedSubset (range high) := by
  classical
  intro f
  by_contra! hu
  have hn (n : ℕ) : ∃ y : Y, n < |f (high y)| := by
    obtain ⟨_,⟨y,rfl⟩,hy⟩ := hu n
    exact ⟨_,hy⟩
  choose y hy using hn
  have h (n : ℕ) : ∃ F : Set I, F.Finite ∧ ∀ i ∉ F, n < |f (high (replace i (y n)))| := by
    have h' : ∀ᶠ z in 𝓝 (y n), n < |f (high z)| :=
      (((f.continuous.comp highCont).abs).tendsto _).eventually_const_lt (hy n)
    rw [nhds_subtype_eq_comap] at h'
    obtain ⟨V,hv,hsub⟩ := Filter.mem_comap.mp h'
    obtain ⟨F,hF,hv'⟩ := fixes hv
    refine ⟨F,hF,fun i hi => hsub (a := replace i (y n)) (hv' _ (fun j hj => ?_))⟩
    exact Function.update_of_ne (ne_of_mem_of_not_mem hj hi) _ _
  choose F hF h using h
  obtain ⟨i,hi⟩ := outside (countable_iUnion fun n => (hF n).countable)
  obtain ⟨M,hM⟩ := isCompact_univ.exists_bound_of_continuousOn
    ((f.continuous.comp (highCont.comp (replaceCont i))).continuousOn)
  obtain ⟨n,hn⟩ := exists_nat_gt M
  have h' := hM (y n).val (mem_univ _)
  rw [Real.norm_eq_abs] at h'
  exact (hn.trans (h n i (fun hi' => hi (mem_iUnion.mpr ⟨n,hi'⟩)))).not_ge h'

end

end TopologyByExample.OpenProblems.Resolved.BoundedPlank
