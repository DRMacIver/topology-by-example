/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.QagtPartQ1
public import TopologyByExample.Theorems.PolishSpacesProperties
public import TopologyByExample.Theorems.FiniteZeroCover
import all TopologyByExample.Theorems.PolishSpacesCore
import TopologyByExample.Theorems.CoveringDimCountableSum
import TopologyByExample.Theorems.EuclideanRecognition
import TopologyByExample.OpenProblems.Resolved.Frames
import TopologyByExample.OpenProblems.Resolved.Basic
import Mathlib.Tactic

/-!
# Finite-dimensional sets and their complements

Let `X` be a compact metrizable space and let `B` be a countable union of closed sets of covering
dimension at most `n`. If the closed sets which do not meet `B` have dimension at most `m`, then `X`
has finite covering dimension.

For the proof `B` is embedded in a cube, and the embedding is extended to a set whose complement is
a countable union of closed sets, by a compactness argument with the closure of the graph. This is a
form of the enlargement theorem of Tumarkin.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Resolved.Enlarge

open PolishSpaces

/-- The reals embed in the unit interval. -/
theorem exists_isEmbedding_real : ∃ f : ℝ → unitInterval, IsEmbedding f := by
  let h := (orderIsoIooNegOneOne ℝ).toHomeomorph
  have hm : ∀ x, ((h x : ℝ) + 1) / 2 ∈ unitInterval := fun x ↦ by
    have := (h x).property
    constructor <;> linarith [this.1, this.2]
  refine ⟨fun x ↦ ⟨((h x : ℝ) + 1) / 2, hm x⟩, ?_⟩
  have hc : Continuous fun x ↦ ((h x : ℝ) + 1) / 2 := by
    have := h.continuous
    fun_prop
  refine IsEmbedding.of_comp (hc.subtype_mk _) continuous_subtypeVal ?_
  let a : ℝ ≃ₜ ℝ := (Homeomorph.addRight 1).trans (Homeomorph.mulRight₀ (2⁻¹ : ℝ) (by norm_num))
  exact a.isEmbedding.comp (IsEmbedding.subtypeVal.comp h.isEmbedding)

/-- The points of a cube with rational coordinates exactly at the given places. -/
def cell {N : ℕ} (S : Set (Fin N)) : Set (Fin N → unitInterval) :=
  {x | ∀ i, (x i : ℝ) ∈ range ((↑) : ℚ → ℝ) ↔ i ∈ S}

theorem zeroDimensionalSpace_cell {N : ℕ} (S : Set (Fin N)) : ZeroDimensionalSpace (cell S) := by
  classical
  let T : Fin N → Set ℝ := fun i ↦ if i ∈ S then range ((↑) : ℚ → ℝ) else (range ((↑) : ℚ → ℝ))ᶜ
  have hT : ∀ i, ZeroDimensionalSpace (T i) := fun i ↦ by
    by_cases hi : i ∈ S
    · have : T i = range ((↑) : ℚ → ℝ) := ite_eq_left hi
      rw [this]
      have : Countable (range ((↑) : ℚ → ℝ)) := countable_range _
      infer_instance
    · have h : T i = (range ((↑) : ℚ → ℝ))ᶜ := ite_eq_right hi
      rw [h]
      refine zeroDimensional_of_embedding_real_dense_compl
        (IsEmbedding.subtypeVal : IsEmbedding ((↑) : ((range ((↑) : ℚ → ℝ))ᶜ : Set ℝ) → ℝ)) ?_
      rw [Subtype.range_coe, compl_compl]
      exact Rat.denseRange_cast
  let f : cell S → ∀ i, T i := fun x i ↦ ⟨(x.val i : ℝ), by
    by_cases hi : i ∈ S
    · simp only [T, hi, ite_true]
      exact (x.property i).2 hi
    · simp only [T, hi, ite_false]
      exact fun h ↦ hi ((x.property i).1 h)⟩
  have hf : Continuous f := continuous_pi fun i ↦
    (continuous_subtypeVal.comp ((continuous_apply i).comp continuous_subtypeVal)).subtype_mk _
  have hg : Continuous fun (y : ∀ i, T i) (i : Fin N) ↦ (y i : ℝ) :=
    continuous_pi fun i ↦ continuous_subtypeVal.comp (continuous_apply i)
  have h : IsInducing ((fun (y : ∀ i, T i) (i : Fin N) ↦ (y i : ℝ)) ∘ f) :=
    (IsEmbedding.piMap fun _ : Fin N ↦ (IsEmbedding.subtypeVal :
      IsEmbedding ((↑) : unitInterval → ℝ))).isInducing.comp IsInducing.subtypeVal
  exact (IsInducing.of_comp hf hg h).hasSmallInductiveDimensionLT inferInstance

/-- A space which embeds in a cube is a finite union of zero-dimensional subspaces. -/
theorem hasFiniteZeroCover_of_isEmbedding {X : Type*} [TopologicalSpace X] {N : ℕ}
    {e : X → (Fin N → unitInterval)} (he : IsEmbedding e) : HasFiniteZeroCover X := by
  refine ⟨Set (Fin N), inferInstance, fun S ↦ e ⁻¹' cell S, eq_univ_of_forall fun x ↦
    mem_iUnion.2 ⟨{i | (e x i : ℝ) ∈ range ((↑) : ℚ → ℝ)}, fun i ↦ Iff.rfl⟩, fun S ↦ ?_⟩
  have := zeroDimensionalSpace_cell S
  have h : IsInducing ((cell S).restrictPreimage e) := he.isInducing.restrictPreimage _
  exact h.hasSmallInductiveDimensionLT inferInstance

theorem exists_isEmbedding_cube {X : Type*} [TopologicalSpace X] [MetrizableSpace X]
    [SecondCountableTopology X] {n : ℕ} (h : TopologyByExample.CoveringDimLe X n) :
    ∃ (N : ℕ) (e : X → (Fin N → unitInterval)), IsEmbedding e := by
  obtain ⟨f, hf⟩ := EuclideanRecognition.mengerNobeling h
  obtain ⟨g, hg⟩ := exists_isEmbedding_real
  exact ⟨_, _, (IsEmbedding.piMap fun _ ↦ hg).comp hf⟩

/-- The enlargement: a finite-dimensional subset is contained in a set which embeds in a cube, and
whose complement is a countable union of closed sets. -/
theorem exists_enlargement {X : Type} [TopologicalSpace X] [CompactSpace X] [MetrizableSpace X]
    {B : Set X} {n : ℕ} (hB : TopologyByExample.CoveringDimLe B n) :
    ∃ (B' : Set X) (N : ℕ) (e : B' → (Fin N → unitInterval)) (F : ℕ → Set X), B ⊆ B' ∧
      IsEmbedding e ∧ (∀ k, IsClosed (F k)) ∧ B'ᶜ = ⋃ k, F k := by
  let _ : MetricSpace X := metrizableSpaceMetric X
  obtain ⟨N, e, he⟩ := exists_isEmbedding_cube hB
  let J := Fin N → unitInterval
  let Γ : Set (X × J) := closure (range fun b : B ↦ (b.val, e b))
  have hΓ : IsCompact Γ := isClosed_closure.isCompact
  -- over the points of `B`, and over their images, the graph is not enlarged
  have h1 : ∀ (b : B) (y : J), (b.val, y) ∈ Γ → y = e b := fun b y hy ↦ by
    by_contra hne
    obtain ⟨U, V, hU, hV, hyU, heV, hUV⟩ := t2_separation hne
    obtain ⟨W, hW, hWV⟩ := isOpen_induced_iff.1 (hV.preimage he.continuous)
    have hbW : b.val ∈ W := by
      have : b ∈ (Subtype.val ⁻¹' W : Set B) := hWV ▸ heV
      exact this
    obtain ⟨-, ⟨hcW, hcU⟩, c, rfl⟩ := mem_closure_iff.1 hy (W ×ˢ U) (hW.prod hU) ⟨hbW, hyU⟩
    have hcV : c ∈ e ⁻¹' V := hWV ▸ hcW
    exact Set.disjoint_left.1 hUV hcU hcV
  have h2 : ∀ (b : B) (x : X), (x, e b) ∈ Γ → x = b.val := fun b x hx ↦ by
    by_contra hne
    obtain ⟨U, V, hU, hV, hxU, hbV, hUV⟩ := t2_separation hne
    obtain ⟨W, hW, hWV⟩ := he.isInducing.isOpen_iff.1 (hV.preimage continuous_subtypeVal)
    have hbW : e b ∈ W := by
      have : b ∈ e ⁻¹' W := hWV ▸ hbV
      exact this
    obtain ⟨-, ⟨hcU, hcW⟩, c, rfl⟩ := mem_closure_iff.1 hx (U ×ˢ W) (hU.prod hW) ⟨hxU, hbW⟩
    have hcV : c ∈ (Subtype.val ⁻¹' V : Set B) := hWV ▸ hcW
    exact Set.disjoint_left.1 hUV hcU hcV
  let P : ℕ → Set X := fun k ↦ (fun p : (X × J) × J ↦ p.1.1) ''
    {p | p.1 ∈ Γ ∧ (p.1.1, p.2) ∈ Γ ∧ 1 / ((k : ℝ) + 1) ≤ dist p.1.2 p.2}
  let Q : ℕ → Set X := fun k ↦ (fun p : (X × J) × X ↦ p.1.1) ''
    {p | p.1 ∈ Γ ∧ (p.2, p.1.2) ∈ Γ ∧ 1 / ((k : ℝ) + 1) ≤ dist p.1.1 p.2}
  have hΓc : IsClosed Γ := isClosed_closure
  have hP : ∀ k, IsClosed (P k) := fun k ↦ by
    have h₁ : IsClosed {p : (X × J) × J | p.1 ∈ Γ} := hΓc.preimage continuous_fst
    have h₂ : IsClosed {p : (X × J) × J | (p.1.1, p.2) ∈ Γ} :=
      hΓc.preimage (f := fun p : (X × J) × J ↦ (p.1.1, p.2)) (by fun_prop)
    have h₃ : IsClosed {p : (X × J) × J | 1 / ((k : ℝ) + 1) ≤ dist p.1.2 p.2} :=
      isClosed_le continuous_const (by fun_prop)
    exact ((h₁.inter (h₂.inter h₃)).isCompact.image (continuous_fst.comp continuous_fst)).isClosed
  have hQ : ∀ k, IsClosed (Q k) := fun k ↦ by
    have h₁ : IsClosed {p : (X × J) × X | p.1 ∈ Γ} := hΓc.preimage continuous_fst
    have h₂ : IsClosed {p : (X × J) × X | (p.2, p.1.2) ∈ Γ} :=
      hΓc.preimage (f := fun p : (X × J) × X ↦ (p.2, p.1.2)) (by fun_prop)
    have h₃ : IsClosed {p : (X × J) × X | 1 / ((k : ℝ) + 1) ≤ dist p.1.1 p.2} :=
      isClosed_le continuous_const (by fun_prop)
    exact ((h₁.inter (h₂.inter h₃)).isCompact.image (continuous_fst.comp continuous_fst)).isClosed
  let R : Set X := Prod.fst '' Γ
  have hR : IsClosed R := (hΓ.image continuous_fst).isClosed
  obtain ⟨O, hO, -, hOR, -⟩ := hR.isOpen_compl.exists_iUnion_isClosed
  let B' : Set X := {x | x ∈ R ∧ (∀ k, x ∉ P k) ∧ ∀ k, x ∉ Q k}
  have hP' : ∀ {x y y'}, x ∈ B' → (x, y) ∈ Γ → (x, y') ∈ Γ → y = y' := fun {x y y'} hx h h' ↦ by
    by_contra hne
    obtain ⟨k, hk⟩ := exists_nat_one_div_lt (dist_pos.2 hne)
    exact hx.2.1 k ⟨((x, y), y'), ⟨h, h', hk.le⟩, rfl⟩
  have hQ' : ∀ {x y x'}, x ∈ B' → (x, y) ∈ Γ → (x', y) ∈ Γ → x = x' := fun {x y x'} hx h h' ↦ by
    by_contra hne
    obtain ⟨k, hk⟩ := exists_nat_one_div_lt (dist_pos.2 hne)
    exact hx.2.2 k ⟨((x, y), x'), ⟨h, h', hk.le⟩, rfl⟩
  choose! v hv using fun x (hx : x ∈ B') ↦ (show ∃ y, (x, y) ∈ Γ from by
    obtain ⟨p, hp, rfl⟩ := hx.1
    exact ⟨p.2, hp⟩)
  refine ⟨B', N, fun x ↦ v x.val, fun k ↦ O k ∪ (P k ∪ Q k), fun x hx ↦ ?_, ?_, fun k ↦
    (hO k).union ((hP k).union (hQ k)), ?_⟩
  · refine ⟨⟨_, subset_closure ⟨⟨x, hx⟩, rfl⟩, rfl⟩, fun k ↦ ?_, fun k ↦ ?_⟩
    · rintro ⟨⟨⟨x₁, y⟩, y'⟩, ⟨h, h', hd⟩, rfl⟩
      dsimp only at h h' hd
      rw [h1 ⟨_, hx⟩ y h, h1 ⟨_, hx⟩ y' h', dist_self] at hd
      exact absurd hd (not_le.2 Nat.one_div_pos_of_nat)
    · rintro ⟨⟨⟨x₁, y⟩, x'⟩, ⟨h, h', hd⟩, rfl⟩
      dsimp only at h h' hd
      rw [h1 ⟨_, hx⟩ y h] at h'
      rw [h2 ⟨_, hx⟩ x' h', dist_self] at hd
      exact absurd hd (not_le.2 Nat.one_div_pos_of_nat)
  · -- closed sets of `B'` and closed sets of the image correspond
    have hinj : Function.Injective fun x : B' ↦ v x.val := fun x x' h ↦ by
      have h' : v x.val = v x'.val := h
      exact Subtype.ext (hQ' x.property (hv x x.property) (h' ▸ hv x' x'.property))
    refine ⟨isInducing_iff_nhds.2 fun x ↦ le_antisymm ?_ ?_, hinj⟩
    · rw [← Filter.map_le_iff_le_comap]
      change Filter.Tendsto (fun x : B' ↦ v x.val) (𝓝 x) (𝓝 (v x.val))
      rw [tendsto_nhds]
      intro U hU hxU
      have hK : IsClosed (Prod.fst '' (Γ ∩ Prod.snd ⁻¹' Uᶜ)) :=
        ((hΓ.inter_right (hU.isClosed_compl.preimage continuous_snd)).image continuous_fst).isClosed
      have hxK : x.val ∉ Prod.fst '' (Γ ∩ Prod.snd ⁻¹' Uᶜ) := by
        rintro ⟨⟨x', y⟩, ⟨h, hy⟩, h'⟩
        dsimp only at h'
        subst h'
        exact hy (hP' x.property (hv _ x.property) h ▸ hxU)
      filter_upwards [(hK.isOpen_compl.preimage continuous_subtypeVal).mem_nhds hxK] with z hz
      by_contra hzU
      exact hz ⟨(z.val, v z.val), ⟨hv _ z.property, hzU⟩, rfl⟩
    · intro s hs
      obtain ⟨U, hUs, hU, hxU⟩ := mem_nhds_iff.1 hs
      obtain ⟨W, hW, rfl⟩ := isOpen_induced_iff.1 hU
      have hK : IsClosed (Prod.snd '' (Γ ∩ Prod.fst ⁻¹' Wᶜ)) :=
        ((hΓ.inter_right (hW.isClosed_compl.preimage continuous_fst)).image continuous_snd).isClosed
      have hxK : v x.val ∉ Prod.snd '' (Γ ∩ Prod.fst ⁻¹' Wᶜ) := by
        rintro ⟨⟨x', y⟩, ⟨h, hy⟩, h'⟩
        dsimp only at h'
        subst h'
        exact hy (hQ' x.property (hv _ x.property) h ▸ hxU)
      refine Filter.mem_comap.2 ⟨_, hK.isOpen_compl.mem_nhds hxK, fun z hz ↦ hUs ?_⟩
      by_contra hzW
      exact hz ⟨(z.val, v z.val), ⟨hv _ z.property, hzW⟩, rfl⟩
  · ext x
    simp only [mem_compl_iff, mem_iUnion, mem_union]
    have hxO : x ∉ R ↔ ∃ k, x ∈ O k := by rw [← mem_compl_iff, ← hOR, mem_iUnion]
    constructor
    · intro hx
      by_contra hc
      push Not at hc
      exact hx ⟨by_contra fun h ↦ (hxO.1 h).elim fun k hk ↦ (hc k).1 hk, fun k ↦ (hc k).2.1,
        fun k ↦ (hc k).2.2⟩
    · rintro ⟨k, h | h | h⟩ hx
      · exact hxO.2 ⟨k, h⟩ hx.1
      · exact hx.2.1 k h
      · exact hx.2.2 k h

/-- The main theorem of this file. -/
theorem exists_coveringDimLe {X : Type} [TopologicalSpace X] [CompactSpace X] [MetrizableSpace X]
    {E : ℕ → Set X} (hE : ∀ i, IsClosed (E i)) {n m : ℕ}
    (hEn : ∀ i, TopologyByExample.CoveringDimLe (E i) n)
    (hF : ∀ F : Set X, IsClosed F → (∀ i, Disjoint F (E i)) → TopologyByExample.CoveringDimLe F m) :
    ∃ d, TopologyByExample.CoveringDimLe X d := by
  let _ : MetricSpace X := metrizableSpaceMetric X
  have key : ∀ (F : ℕ → Set X) (S : Set X) (k : ℕ), (∀ i, IsClosed (F i)) → S = ⋃ i, F i →
      (∀ i, TopologyByExample.CoveringDimLe (F i) k) → TopologyByExample.CoveringDimLe S k := by
    intro F S k hFc hS hFk
    refine coveringDimLe_of_iUnion_isClosed (fun i ↦ (Subtype.val ⁻¹' F i : Set S))
      (fun i ↦ (hFc i).preimage continuous_subtypeVal) ?_ fun i ↦ ?_
    · refine eq_univ_of_forall fun x ↦ ?_
      obtain ⟨i, hi⟩ := mem_iUnion.1 (hS.subset x.property)
      exact mem_iUnion.2 ⟨i, hi⟩
    · have hsub : F i ⊆ S := hS ▸ subset_iUnion F i
      let h : (Subtype.val ⁻¹' F i : Set S) ≃ₜ F i :=
        { toFun := fun x ↦ ⟨x.val.val, x.property⟩
          invFun := fun x ↦ ⟨⟨x.val, hsub x.property⟩, x.property⟩
          left_inv := fun _ ↦ rfl
          right_inv := fun _ ↦ rfl
          continuous_toFun := by fun_prop
          continuous_invFun := by fun_prop }
      exact PolishSpaces.coveringDimLe_of_isClosedEmbedding h.isClosedEmbedding (hFk i)
  obtain ⟨B', N, e, F, hBB', he, hFc, hB'⟩ := exists_enlargement (key E _ n hE rfl hEn)
  have hdF : ∀ k, TopologyByExample.CoveringDimLe (F k) m := fun k ↦ hF _ (hFc k) fun i ↦
    Set.disjoint_left.2 fun x hx hxE ↦ by
      have : x ∈ B'ᶜ := hB' ▸ mem_iUnion.2 ⟨k, hx⟩
      exact this (hBB' (mem_iUnion.2 ⟨i, hxE⟩))
  obtain ⟨N', e', he'⟩ := exists_isEmbedding_cube (key F _ m hFc hB' hdF)
  obtain ⟨ι, _, U, hU, hUz⟩ := hasFiniteZeroCover_of_isEmbedding he
  obtain ⟨ι', _, U', hU', hUz'⟩ := hasFiniteZeroCover_of_isEmbedding he'
  have := finiteDimensional_of_finite_zero_cover (X := X) (ι := ι ⊕ ι')
    (Sum.elim (fun i ↦ Subtype.val '' U i) fun i ↦ Subtype.val '' U' i)
    (eq_univ_of_forall fun x ↦ by
      by_cases hx : x ∈ B'
      · obtain ⟨i, hi⟩ := mem_iUnion.1 (hU ▸ mem_univ (⟨x, hx⟩ : B'))
        exact mem_iUnion.2 ⟨Sum.inl i, _, hi, rfl⟩
      · obtain ⟨i, hi⟩ := mem_iUnion.1 (hU' ▸ mem_univ (⟨x, hx⟩ : (B'ᶜ : Set X)))
        exact mem_iUnion.2 ⟨Sum.inr i, _, hi, rfl⟩)
    (by
      rintro (i | i)
      · have := hUz i
        exact zeroDimensionalSpace_image_of_isEmbedding IsEmbedding.subtypeVal
      · have := hUz' i
        exact zeroDimensionalSpace_image_of_isEmbedding IsEmbedding.subtypeVal)
  exact FiniteDimensionalSpace.out

end TopologyByExample.OpenProblems.Resolved.Enlarge
