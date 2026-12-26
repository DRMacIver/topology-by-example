/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Definitions
public import TopologyByExample.Theorems.PolishSpacesProperties
import TopologyByExample.OpenProblems.Resolved.Helpers.DimensionGap
import TopologyByExample.OpenProblems.Resolved.Helpers.TbeOp0316
import TopologyByExample.OpenProblems.Resolved.Helpers.TbeOp1242
import TopologyByExample.Theorems.Consolidated.Deep
import TopologyByExample.Theorems.LeafBundle003
import all TopologyByExample.Theorems.PolishSpacesCore
import TopologyByExample.OpenProblems.Resolved.Basic
import Mathlib.Tactic

/-!
# The decomposition theorem for compact metrizable spaces

A compact metrizable space of covering dimension at most `n` is the union of `n + 1` subsets of
dimension zero, so its large and small inductive dimensions are at most `n`. By the Baire category
theorem there is an embedding in a countable product of lines such that no point has more than `n`
rational coordinates. The points with exactly `k` rational coordinates form a set of dimension zero.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Topology TopologicalSpace Filter

namespace TopologyByExample.OpenProblems.Resolved.Decomposition

open OpenProblems.Solutions

/-! ### Functions without a common value -/

/-- A partition between two sets is the zero set of a function which is close to a given one. -/
theorem exists_close_of_partition {X : Type} [MetricSpace X] {h : X → ℝ} (hh : Continuous h)
    {ε : ℝ} (hε : 0 < ε) {L : Set X}
    (hL : IsPartitionBetween L {x | h x ≤ -ε} {x | ε ≤ h x}) :
    ∃ g : X → ℝ, Continuous g ∧ (∀ x, |g x - h x| ≤ 2 * ε) ∧ ∀ x, g x = 0 → x ∈ L := by
  classical
  obtain ⟨hLc, U, V, hU, hV, hUV, hAU, hBV, hUVL⟩ := hL
  obtain ⟨d, hd, hd0, hdL⟩ : ∃ d : X → ℝ, Continuous d ∧ (∀ x, 0 ≤ d x) ∧
      ∀ x, d x = 0 ↔ x ∈ L := by
    rcases L.eq_empty_or_nonempty with rfl | hne
    · exact ⟨fun _ ↦ 1, continuous_const, fun _ ↦ zero_le_one, fun x ↦ by simp⟩
    · exact ⟨fun x ↦ Metric.infDist x L, Metric.continuous_infDist_pt L,
        fun x ↦ Metric.infDist_nonneg, fun x ↦ (hLc.mem_iff_infDist_zero hne).symm⟩
  have hxU : ∀ x ∈ U, h x < ε := fun x hx ↦
    not_le.1 fun h ↦ Set.disjoint_left.1 hUV hx (hBV h)
  have hxnU : ∀ x ∉ U, -ε < h x := fun x hx ↦ not_le.1 fun h ↦ hx (hAU h)
  let a : X → ℝ := fun x ↦ -min (d x) ε - max (-h x - ε) 0
  let b : X → ℝ := fun x ↦ min (d x) ε + max (h x - ε) 0
  have hUL : ∀ x ∈ frontier U, x ∈ L := fun x hx ↦ by
    by_contra hxL
    have hx' : x ∈ U ∪ V := hUVL ▸ hxL
    rcases hx' with h | h
    · exact hx.2 (hU.interior_eq.symm ▸ h)
    · obtain ⟨y, hyV, hyU⟩ := mem_closure_iff.1 hx.1 V hV h
      exact Set.disjoint_left.1 hUV hyU hyV
  have hLU : ∀ x ∈ L, x ∉ U ∧ x ∉ V := fun x hx ↦ by
    constructor <;> intro h <;> have : x ∈ Lᶜ := hUVL ▸ (by simp [h]) <;> exact this hx
  refine ⟨U.piecewise a b, Continuous.piecewise (fun x hx ↦ ?_) (by fun_prop) (by fun_prop),
    fun x ↦ ?_, fun x hx ↦ ?_⟩
  · have hxL := hUL x hx
    have h1 := hxnU x (hLU x hxL).1
    have h2 : h x < ε := not_le.1 fun h ↦ (hLU x hxL).2 (hBV h)
    simp only [a, b, (hdL x).2 hxL]
    rw [min_eq_left hε.le, max_eq_right (by linarith), max_eq_right (by linarith)]
    norm_num
  · have h3 : 0 ≤ min (d x) ε := le_min (hd0 x) hε.le
    have h4 : min (d x) ε ≤ ε := min_le_right _ _
    by_cases hx : x ∈ U
    · rw [piecewise_eq_of_mem _ _ _ hx]
      have := hxU x hx
      simp only [a]
      rcases le_total (-h x - ε) 0 with h5 | h5
      · rw [max_eq_right h5, abs_le]
        constructor <;> linarith
      · rw [max_eq_left h5, abs_le]
        constructor <;> linarith
    · rw [piecewise_eq_of_notMem _ _ _ hx]
      have := hxnU x hx
      simp only [b]
      rcases le_total (h x - ε) 0 with h5 | h5
      · rw [max_eq_right h5, abs_le]
        constructor <;> linarith
      · rw [max_eq_left h5, abs_le]
        constructor <;> linarith
  · by_contra hxL
    have h3 : 0 < min (d x) ε := lt_min ((hd0 x).lt_of_ne fun h ↦ hxL ((hdL x).1 h.symm)) hε
    by_cases hxU' : x ∈ U
    · rw [piecewise_eq_of_mem _ _ _ hxU'] at hx
      simp only [a] at hx
      linarith [le_max_right (-h x - ε) 0]
    · rw [piecewise_eq_of_notMem _ _ _ hxU'] at hx
      simp only [b] at hx
      linarith [le_max_right (h x - ε) 0]

/-- In a space of covering dimension at most `n`, functions can be changed slightly such that they
do not take given values at the same point. -/
theorem exists_avoiding {X : Type} [MetricSpace X] {n : ℕ}
    (hX : TopologyByExample.CoveringDimLe X n) (h : Fin (n + 1) → C(X, ℝ)) (q : Fin (n + 1) → ℝ)
    {ε : ℝ} (hε : 0 < ε) : ∃ g : Fin (n + 1) → C(X, ℝ), (∀ i x, |g i x - h i x| ≤ ε) ∧
      ∀ x, ∃ i, g i x ≠ q i := by
  have hε2 : 0 < ε / 2 := half_pos hε
  open OpenProblems.Solutions.Deep1PolishHighDimTD in
  obtain ⟨L, hL, hLe⟩ := exists_empty_iInter_partitions_of_coveringDimLe hX
     (fun i ↦ {x | h i x - q i ≤ -(ε / 2)}) (fun i ↦ {x | ε / 2 ≤ h i x - q i}) fun i ↦
      ⟨isClosed_le (by fun_prop) continuous_const, isClosed_le continuous_const (by fun_prop),
        Set.disjoint_left.2 fun x hx hx' ↦ by
          have h1 : h i x - q i ≤ -(ε / 2) := hx
          have h2 : ε / 2 ≤ h i x - q i := hx'
          linarith⟩
  choose g hg hgh hgL using fun i ↦ exists_close_of_partition
    (h := fun x ↦ h i x - q i) (by fun_prop) hε2 (hL i)
  refine ⟨fun i ↦ ⟨fun x ↦ g i x + q i, (hg i).add continuous_const⟩, fun i x ↦ ?_, fun x ↦ ?_⟩
  · have := hgh i x
    change |g i x + q i - h i x| ≤ ε
    rw [show g i x + q i - h i x = g i x - (h i x - q i) by ring]
    linarith
  · by_contra! hcon
    have : x ∈ ⋂ i, L i := mem_iInter.2 fun i ↦ hgL i x (by
      have h' : g i x + q i = q i := hcon i
      linarith)
    rw [hLe] at this
    exact this

/-! ### The embedding -/

section Compact

variable {X : Type} [MetricSpace X] [CompactSpace X]

/-- Approximation in the product of the function spaces. -/
theorem mem_closure_of_approx {O : Set (ℕ → C(X, ℝ))} {f : ℕ → C(X, ℝ)}
    (h : ∀ k : ℕ, ∃ g ∈ O, ∀ j ≤ k, ∀ x, |g j x - f j x| ≤ 1 / ((k : ℝ) + 1)) : f ∈ closure O := by
  choose g hgO hg using h
  refine mem_closure_of_tendsto (f := g) (b := atTop) ?_ (Eventually.of_forall hgO)
  refine tendsto_pi_nhds.2 fun j ↦ ?_
  refine squeeze_zero' (Eventually.of_forall fun _ ↦ dist_nonneg) ?_
    tendsto_one_div_add_atTop_nhds_zero_nat |> tendsto_iff_dist_tendsto_zero.2
  filter_upwards [eventually_ge_atTop j] with k hk
  exact (ContinuousMap.dist_le (by positivity)).2 fun x ↦ by
    rw [Real.dist_eq]
    exact hg k j hk x

theorem isOpen_avoid {n : ℕ} (S : Fin (n + 1) → ℕ) (q : Fin (n + 1) → ℝ) :
    IsOpen {f : ℕ → C(X, ℝ) | ∀ x, ∃ i, f (S i) x ≠ q i} := by
  have hc : IsClosed {p : (ℕ → C(X, ℝ)) × X | ∀ i, p.1 (S i) p.2 = q i} := by
    simp only [ofPred_forall]
    exact isClosed_iInter fun i ↦ isClosed_eq (by fun_prop) continuous_const
  convert (isClosedMap_fst_of_compactSpace _ hc).isOpen_compl using 1
  ext f
  simp only [mem_ofPred_eq, mem_compl_iff, mem_image, Prod.exists, exists_and_right,
    exists_eq_right, not_exists, not_forall, ne_eq]

theorem dense_avoid {n : ℕ} (hX : TopologyByExample.CoveringDimLe X n) {S : Fin (n + 1) → ℕ}
    (hS : Function.Injective S) (q : Fin (n + 1) → ℝ) :
    Dense {f : ℕ → C(X, ℝ) | ∀ x, ∃ i, f (S i) x ≠ q i} := fun f ↦ by
  classical
  refine mem_closure_of_approx fun k ↦ ?_
  have hk : (0 : ℝ) < 1 / ((k : ℝ) + 1) := Nat.one_div_pos_of_nat
  obtain ⟨g, hg, hgq⟩ := exists_avoiding hX (fun i ↦ f (S i)) q hk
  refine ⟨fun j ↦ if h : ∃ i, S i = j then g h.choose else f j, fun x ↦ ?_, fun j _ x ↦ ?_⟩
  · obtain ⟨i, hi⟩ := hgq x
    have h : ∃ i', S i' = S i := ⟨i, rfl⟩
    refine ⟨i, ?_⟩
    simp only [h, dite_true]
    rwa [hS h.choose_spec]
  · by_cases h : ∃ i, S i = j
    · simp only [h, dite_true]
      have := hg h.choose x
      rwa [h.choose_spec] at this
    · simp only [h, dite_false, sub_self, abs_zero]
      exact hk.le

theorem isOpen_separate {K L : Set X} (hK : IsClosed K) (hL : IsClosed L) :
    IsOpen {f : ℕ → C(X, ℝ) | ∀ x ∈ K, ∀ y ∈ L, ∃ i, f i x ≠ f i y} := by
  have hc : IsClosed {p : (ℕ → C(X, ℝ)) × (X × X) |
      p.2.1 ∈ K ∧ p.2.2 ∈ L ∧ ∀ i, p.1 i p.2.1 = p.1 i p.2.2} := by
    have h₁ : IsClosed {p : (ℕ → C(X, ℝ)) × (X × X) | p.2.1 ∈ K} := hK.preimage (by fun_prop)
    have h₂ : IsClosed {p : (ℕ → C(X, ℝ)) × (X × X) | p.2.2 ∈ L} := hL.preimage (by fun_prop)
    have h₃ : IsClosed {p : (ℕ → C(X, ℝ)) × (X × X) | ∀ i, p.1 i p.2.1 = p.1 i p.2.2} := by
      simp only [ofPred_forall]
      exact isClosed_iInter fun i ↦ isClosed_eq (by fun_prop) (by fun_prop)
    exact h₁.inter (h₂.inter h₃)
  convert (isClosedMap_fst_of_compactSpace _ hc).isOpen_compl using 1
  ext f
  simp only [mem_ofPred_eq, mem_compl_iff, mem_image, Prod.exists, not_exists]
  constructor
  · rintro h f' x y ⟨⟨hx, hy, he⟩, hff⟩
    subst hff
    obtain ⟨i, hi⟩ := h x hx y hy
    exact hi (he i)
  · intro h x hx y hy
    by_contra! hcon
    exact h f x y ⟨⟨hx, hy, hcon⟩, rfl⟩

theorem dense_separate {K L : Set X} (hK : IsClosed K) (hL : IsClosed L) (hKL : Disjoint K L) :
    Dense {f : ℕ → C(X, ℝ) | ∀ x ∈ K, ∀ y ∈ L, ∃ i, f i x ≠ f i y} := fun f ↦ by
  classical
  obtain ⟨u, hu0, hu1, -⟩ := exists_continuous_zero_one_of_isClosed hK hL hKL
  refine mem_closure_of_approx fun k ↦ ⟨fun j ↦ if j = k + 1 then u else f j, fun x hx y hy ↦
    ⟨k + 1, ?_⟩, fun j hj x ↦ ?_⟩
  · simp only [ite_true]
    rw [hu0 hx, hu1 hy]
    exact zero_ne_one
  · have : j ≠ k + 1 := by omega
    simp only [this, ite_false, sub_self, abs_zero]
    exact Nat.one_div_pos_of_nat.le

variable (X) in
/-- Countably many dense open conditions on a sequence of functions which ensure that it separates
the points. -/
theorem exists_separating_conditions : ∃ O : ℕ → Set (ℕ → C(X, ℝ)), (∀ k, IsOpen (O k)) ∧
    (∀ k, Dense (O k)) ∧ ∀ f, (∀ k, f ∈ O k) → ∀ x y, (∀ i, f i x = f i y) → x = y := by
  classical
  obtain ⟨B, hBc, -, hB⟩ := exists_countable_basis X
  let J := {p : Set X × Set X // p.1 ∈ B ∧ p.2 ∈ B ∧ Disjoint (closure p.1) (closure p.2)}
  have : Countable J := by
    have : Countable (B ×ˢ B : Set (Set X × Set X)) := (hBc.prod hBc).to_subtype
    exact Function.Injective.countable (f := fun p : J ↦
      (⟨p.val, p.property.1, p.property.2.1⟩ : (B ×ˢ B : Set (Set X × Set X)))) fun p p' h ↦
        Subtype.ext (congrArg (fun z ↦ z.val) h)
  let O : Option J → Set (ℕ → C(X, ℝ)) := fun p ↦ p.elim univ fun p ↦
    {f | ∀ x ∈ closure p.val.1, ∀ y ∈ closure p.val.2, ∃ i, f i x ≠ f i y}
  obtain ⟨e, he⟩ := exists_surjective_nat (Option J)
  have hO : ∀ p, IsOpen (O p) ∧ Dense (O p) := by
    rintro (_ | p)
    · exact ⟨isOpen_univ, dense_univ⟩
    · exact ⟨isOpen_separate isClosed_closure isClosed_closure,
        dense_separate isClosed_closure isClosed_closure p.property.2.2⟩
  refine ⟨fun k ↦ O (e k), fun k ↦ (hO _).1, fun k ↦ (hO _).2, fun f hf x y hxy ↦ ?_⟩
  by_contra hne
  obtain ⟨U, V, hU, hV, hxU, hyV, hUV⟩ := t2_separation hne
  obtain ⟨U', hU', hxU', hUU'⟩ := hB.exists_closure_subset (hU.mem_nhds hxU)
  obtain ⟨V', hV', hyV', hVV'⟩ := hB.exists_closure_subset (hV.mem_nhds hyV)
  obtain ⟨k, hk⟩ := he (some ⟨(U', V'), hU', hV', hUV.mono hUU' hVV'⟩)
  have h1 : f ∈ O (e k) := hf k
  rw [hk] at h1
  obtain ⟨i, hi⟩ := h1 x (subset_closure hxU') y (subset_closure hyV')
  exact hi (hxy i)

/-- An embedding in the countable product of lines such that no point has more than `n` rational
coordinates. -/
theorem exists_embedding {n : ℕ} (hX : TopologyByExample.CoveringDimLe X n) :
    ∃ f : X → ℕ → ℝ, IsClosedEmbedding f ∧ ∀ (S : Fin (n + 1) → ℕ) (q : Fin (n + 1) → ℚ) (x : X),
      Function.Injective S → ∃ i, f x (S i) ≠ q i := by
  classical
  obtain ⟨O', hO', hOd', hsep⟩ := exists_separating_conditions X
  let I := {S : Fin (n + 1) → ℕ // Function.Injective S} × (Fin (n + 1) → ℚ)
  let O : I ⊕ ℕ → Set (ℕ → C(X, ℝ)) := Sum.elim
    (fun p ↦ {f | ∀ x, ∃ i, f (p.1.val i) x ≠ (p.2 i : ℝ)}) O'
  have hO : Dense (⋂ i, O i) := by
    refine dense_iInter_of_isOpen ?_ ?_
    · rintro (p | k)
      · exact isOpen_avoid _ _
      · exact hO' k
    · rintro (p | k)
      · exact dense_avoid hX p.1.property _
      · exact hOd' k
  obtain ⟨f, hf⟩ := hO.nonempty
  have hf' : ∀ i, f ∈ O i := mem_iInter.1 hf
  exact ⟨fun x i ↦ f i x, Continuous.isClosedEmbedding (by fun_prop) fun x y hxy ↦
    hsep f (fun k ↦ hf' (Sum.inr k)) x y (congrFun hxy),
    fun S q x hS ↦ hf' (Sum.inl ⟨⟨S, hS⟩, q⟩) x⟩

end Compact

/-! ### The pieces -/

/-- The set of the rational coordinates. -/
def ratSet (x : ℕ → ℝ) : Set ℕ := {i | x i ∈ range ((↑) : ℚ → ℝ)}

/-- The points for which the set of the rational coordinates is given form a zero-dimensional
set. -/
theorem zeroDimensionalSpace_ratSet (S : Set ℕ) : ZeroDimensionalSpace {x | ratSet x = S} := by
  classical
  let T : ℕ → Set ℝ := fun i ↦ if i ∈ S then range ((↑) : ℚ → ℝ) else (range ((↑) : ℚ → ℝ))ᶜ
  have hT : ∀ i, ZeroDimensionalSpace (T i) := fun i ↦ by
    by_cases hi : i ∈ S
    · have : T i = range ((↑) : ℚ → ℝ) := ite_eq_left hi
      rw [this]
      have : Countable (range ((↑) : ℚ → ℝ)) := countable_range _
      infer_instance
    · have h : T i = (range ((↑) : ℚ → ℝ))ᶜ := ite_eq_right hi
      rw [h]
      refine PolishSpaces.zeroDimensional_of_embedding_real_dense_compl
        (IsEmbedding.subtypeVal : IsEmbedding ((↑) : ((range ((↑) : ℚ → ℝ))ᶜ : Set ℝ) → ℝ)) ?_
      rw [Subtype.range_coe, compl_compl]
      exact Rat.denseRange_cast
  let f : {x | ratSet x = S} → ∀ i, T i := fun x i ↦ ⟨x.val i, by
    have hx : i ∈ ratSet x.val ↔ i ∈ S := by rw [show ratSet x.val = S from x.property]
    by_cases hi : i ∈ S
    · simp only [T, hi, ite_true]
      exact hx.2 hi
    · simp only [T, hi, ite_false]
      exact fun h ↦ hi (hx.1 h)⟩
  have hf : Continuous f := continuous_pi fun i ↦
    ((continuous_apply i).comp continuous_subtypeVal).subtype_mk _
  have hg : Continuous fun (y : ∀ i, T i) (i : ℕ) ↦ (y i : ℝ) :=
    continuous_pi fun i ↦ continuous_subtypeVal.comp (continuous_apply i)
  exact (IsInducing.of_comp hf hg IsInducing.subtypeVal).hasSmallInductiveDimensionLT inferInstance

/-- Sets of points with a given finite number of rational coordinates have dimension zero. -/
theorem largeInductiveDimLe_zero {X : Type} [TopologicalSpace X] {f : X → ℕ → ℝ}
    (hf : IsEmbedding f) {k : ℕ} {T : Set X}
    (hT : ∀ x ∈ T, (ratSet (f x)).Finite ∧ (ratSet (f x)).ncard = k) :
    LargeInductiveDimLe 0 T := by
  classical
  have : MetrizableSpace X := hf.metrizableSpace
  have : SecondCountableTopology X := hf.secondCountableTopology
  let I := Σ S : Finset ℕ, S → ℚ
  let C : I → Set T := fun p ↦ {x | ∀ i : p.1, f x.val i = (p.2 i : ℝ)}
  obtain ⟨e, he⟩ := exists_surjective_nat (Option I)
  let F : ℕ → Set T := fun m ↦ (e m).elim ∅ fun p ↦ if p.1.card = k then C p else ∅
  refine TbeOp1242.largeInductiveDimLe_zero_of_iUnion_nat F (fun m ↦ ?_) ?_ fun m ↦ ?_
  · change IsClosed ((e m).elim ∅ fun p ↦ if p.1.card = k then C p else ∅)
    rcases e m with _ | p
    · exact isClosed_empty
    · change IsClosed (if p.1.card = k then C p else ∅)
      split_ifs
      · have hc := hf.continuous
        simp only [C, ofPred_forall]
        exact isClosed_iInter fun i ↦ isClosed_eq (by fun_prop) continuous_const
      · exact isClosed_empty
  · refine eq_univ_of_forall fun x ↦ ?_
    obtain ⟨hfin, hcard⟩ := hT x.val x.property
    choose q hq using fun i : hfin.toFinset ↦ (hfin.mem_toFinset.1 i.property)
    obtain ⟨m, hm⟩ := he (some ⟨hfin.toFinset, q⟩)
    refine mem_iUnion.2 ⟨m, ?_⟩
    change x ∈ (e m).elim ∅ fun p ↦ if p.1.card = k then C p else ∅
    rw [hm]
    change x ∈ if hfin.toFinset.card = k then C ⟨hfin.toFinset, q⟩ else ∅
    rw [ite_eq_left (by rw [← ncard_eq_toFinset_card _ hfin, hcard])]
    exact fun i ↦ (hq i).symm
  · have hzero : ∀ p : I, p.1.card = k → ZeroDimensionalSpace (C p) := fun p hp ↦ by
      have := zeroDimensionalSpace_ratSet (p.1 : Set ℕ)
      let g : C p → {x | ratSet x = (p.1 : Set ℕ)} := fun x ↦ ⟨f x.val.val, by
        obtain ⟨hfin, hcard⟩ := hT x.val.val x.val.property
        refine (eq_of_subset_of_ncard_le (fun i hi ↦ ?_) ?_ hfin).symm
        · exact ⟨p.2 ⟨i, hi⟩, (x.property ⟨i, hi⟩).symm⟩
        · rw [hcard, ncard_coe_finset, hp]⟩
      have hg : IsInducing g := by
        refine IsInducing.of_comp ?_ continuous_subtypeVal
          (hf.isInducing.comp (IsInducing.subtypeVal.comp IsInducing.subtypeVal))
        exact (hf.continuous.comp (continuous_subtypeVal.comp continuous_subtypeVal)).subtype_mk _
      exact hg.hasSmallInductiveDimensionLT inferInstance
    change LargeInductiveDimLe 0 ((e m).elim ∅ fun p ↦ if p.1.card = k then C p else ∅ : Set T)
    rcases e m with _ | p
    · have : IsEmpty (∅ : Set T) := isEmpty_coe_sort.2 rfl
      exact TbeOp1242.largeInductiveDimLe_of_isEmpty 0 (∅ : Set T)
    · by_cases hp : p.1.card = k
      · have := hzero p hp
        have h : (some p).elim (∅ : Set T) (fun p ↦ if p.1.card = k then C p else ∅) = C p :=
          ite_eq_left hp
        rw [h]
        exact TbeOp1242.largeInductiveDimLe_zero_of_lindelof
      · have h : (some p).elim (∅ : Set T) (fun p ↦ if p.1.card = k then C p else ∅) = ∅ :=
          ite_eq_right hp
        rw [h]
        have : IsEmpty (∅ : Set T) := isEmpty_coe_sort.2 rfl
        exact TbeOp1242.largeInductiveDimLe_of_isEmpty 0 (∅ : Set T)

/-- A space which is embedded in the countable product of lines such that no point has more than `n`
rational coordinates has large inductive dimension at most `n`. -/
theorem largeInductiveDimLe_of_embedding {X : Type} [TopologicalSpace X] {n : ℕ}
    {f : X → ℕ → ℝ} (hf : IsEmbedding f) (hfS : ∀ (S : Fin (n + 1) → ℕ) (q : Fin (n + 1) → ℚ)
      (x : X), Function.Injective S → ∃ i, f x (S i) ≠ q i) : LargeInductiveDimLe n X := by
  classical
  have : MetrizableSpace X := hf.metrizableSpace
  have hfin : ∀ x, (ratSet (f x)).Finite ∧ (ratSet (f x)).ncard ≤ n := fun x ↦ by
    by_contra hcon
    have : ∃ s : Finset ℕ, (s : Set ℕ) ⊆ ratSet (f x) ∧ s.card = n + 1 := by
      by_cases hi : (ratSet (f x)).Finite
      · have hc : n + 1 ≤ hi.toFinset.card := by
          rw [← ncard_eq_toFinset_card _ hi]
          by_contra h
          exact hcon ⟨hi, by omega⟩
        obtain ⟨s, hs, hsc⟩ := Finset.exists_subset_card_eq hc
        exact ⟨s, fun i hi' ↦ hi.mem_toFinset.1 (hs hi'), hsc⟩
      · obtain ⟨s, hs, hsc⟩ := Set.Infinite.exists_subset_card_eq hi (n + 1)
        exact ⟨s, hs, hsc⟩
    obtain ⟨s, hs, hsc⟩ := this
    let S : Fin (n + 1) → ℕ := fun i ↦ s.orderEmbOfFin hsc i
    choose q hq using fun i ↦ hs (Finset.orderEmbOfFin_mem s hsc i)
    obtain ⟨i, hi⟩ := hfS S q x (s.orderEmbOfFin hsc).injective
    exact hi (hq i).symm
  refine DimensionGap.ind_of_fin_cover (n := n + 1) (fun k ↦ {x | (ratSet (f x)).ncard = k})
    (fun x ↦ ⟨⟨_, Nat.lt_succ_of_le (hfin x).2⟩, rfl⟩) fun k T hT ↦ ?_
  exact largeInductiveDimLe_zero hf fun x hx ↦ ⟨(hfin x).1, hT hx⟩

/-- The large inductive dimension of a compact metrizable space is at most its covering
dimension. -/
theorem largeInductiveDimLe_of_coveringDimLe {X : Type} [TopologicalSpace X] [CompactSpace X]
    [MetrizableSpace X] {n : ℕ} (hX : TopologyByExample.CoveringDimLe X n) :
    LargeInductiveDimLe n X := by
  let _ : MetricSpace X := metrizableSpaceMetric X
  obtain ⟨f, hf, hfS⟩ := exists_embedding hX
  exact largeInductiveDimLe_of_embedding hf.isEmbedding hfS

/-- For compact metrizable spaces the covering dimension and the small inductive dimension are
equal. -/
theorem coveringDimLe_iff_small {X : Type} [TopologicalSpace X] [CompactSpace X]
    [MetrizableSpace X] {n : ℕ} :
    OpenProblems.CoveringDimLe n X ↔ SmallInductiveDimLe n X :=
  ⟨fun h ↦ TbeOp1242.smallInductiveDimLe_of_largeInductiveDimLe
    (largeInductiveDimLe_of_coveringDimLe (DimBasic.coveringDimLe_iff.1 h)),
    TbeOp0316.dim_of_small⟩

end TopologyByExample.OpenProblems.Resolved.Decomposition
