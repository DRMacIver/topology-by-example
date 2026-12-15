/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FiniteZeroCover
public import TopologyByExample.Theorems.DimensionPairs
import TopologyByExample.Theorems.ClopenTranslationSwap
import Mathlib.Topology.ShrinkingLemma
import Mathlib.Topology.TietzeExtension
import all TopologyByExample.Theorems.EuclideanCharts
import all TopologyByExample.Theorems.PolishSpacesCore
import all TopologyByExample.Theorems.PolishSpacesBrouwerDim

/-!
# Euclidean embeddings and finite covering dimension

Separate the rationality patterns of the coordinates in a Euclidean
embedding. In a second-countable manifold these patterns can be
combined across countably many charts by the closed sum theorem.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public noncomputable section

open Set Topology TopologicalSpace

namespace TopologyByExample

open PolishSpaces

namespace EuclideanEmbeddable

variable {X : Type*} [TopologicalSpace X]

private def coordinate : Bool → Set ℝ
  | true => range ((↑) : ℚ → ℝ)
  | false => (range ((↑) : ℚ → ℝ))ᶜ

private theorem coord_zero (b) : ZeroDimensionalSpace (coordinate b) := by
  apply zeroDimensional_of_embedding_real_dense_compl IsEmbedding.subtypeVal
  rw [Subtype.range_coe]
  cases b with
  | false => rw [coordinate, compl_compl]; exact Rat.denseRange_cast
  | true => exact dense_irrational

/-- The rationality patterns in a product of real lines give a cover
by zero-dimensional subspaces. -/
theorem patterns {ι : Type} {f : X → ι → ℝ} (hf : IsEmbedding f) :
    ∃ A : (ι → Bool) → Set X, (⋃ i, A i) = univ ∧ ∀ i, ZeroDimensionalSpace (A i) := by
  classical
  let A (p : ι → Bool) := {x | ∀ i, f x i ∈ coordinate (p i)}
  refine ⟨A, eq_univ_of_forall fun x ↦ ?_, fun p ↦ ?_⟩
  · choose p hp using fun i ↦ (show ∃ b, f x i ∈ coordinate b by
      by_cases h : f x i ∈ coordinate true
      · exact ⟨true, h⟩
      exact ⟨false, h⟩)
    exact mem_iUnion.mpr ⟨p, hp⟩
  have : ∀ i, ZeroDimensionalSpace (coordinate (p i)) := fun i ↦ coord_zero _
  have : ZeroDimensionalSpace (∀ i, coordinate (p i)) :=
    OpenProblems.Solutions.ClopenTranslationSwap.zeroDimensionalSpace_pi
  let g : A p → ∀ i, coordinate (p i) := fun x i ↦ ⟨f x.val i, x.property i⟩
  have hg : IsInducing g := (IsInducing.piMap (fun i ↦
    IsInducing.subtypeVal (t := coordinate (p i)))).of_comp_iff.mp
      (hf.toIsInducing.comp IsInducing.subtypeVal)
  exact zeroDimensionalSpace_of_isInducing hg

/-- Subspaces of Euclidean spaces have finite covering dimension. -/
theorem finite_dimensional [h : EuclideanEmbeddable X] : FiniteDimensionalSpace X := by
  obtain ⟨ι, hi, f, hf⟩ := h.out
  apply (Homeomorph.finiteDimensionalSpace_iff hf.toHomeomorph).mpr
  have : Fintype ι := Fintype.ofFinite _
  obtain ⟨A, ha, hz⟩ := patterns (f := (Subtype.val : range f → ι → ℝ))
    IsEmbedding.subtypeVal
  exact finiteDimensional_of_finite_zero_cover A ha hz

/-- For a countable open cover with the same layers on each member,
assign every point to its first covering set and combine corresponding layers. -/
theorem combine {Y : Type*} [MetricSpace Y] [SecondCountableTopology Y]
    {J : Type} (U : ℕ → Set Y) (ho : ∀ i, IsOpen (U i)) (hc : ∀ y, ∃ i, y ∈ U i)
    (A : ∀ i, J → Set (U i)) (ha : ∀ i, (⋃ j, A i j) = univ)
    (hz : ∀ i j, ZeroDimensionalSpace (A i j)) :
    ∃ D : J → Set Y, (⋃ i, D i) = univ ∧ ∀ i, ZeroDimensionalSpace (D i) := by
  classical
  let w (y : Y) := Nat.find (hc y)
  have hw (y) : y ∈ U (w y) := Nat.find_spec (hc y)
  let D (j : J) := {y | (⟨y, hw y⟩ : U (w y)) ∈ A (w y) j}
  refine ⟨D, eq_univ_of_forall fun y ↦ ?_, fun j ↦ ?_⟩
  · obtain ⟨j, hj⟩ := mem_iUnion.mp
      (show (⟨y, hw y⟩ : U (w y)) ∈ ⋃ j, A (w y) j by rw [ha]; trivial)
    exact mem_iUnion.mpr ⟨j, hj⟩
  choose F hF hf hcov _ using fun i ↦ (ho i).exists_iUnion_isClosed
  let B (i k : ℕ) := F i k \ ⋃ n < i, U n
  let C (n : ℕ) := (Subtype.val : D j → Y) ⁻¹' B n.unpair.1 n.unpair.2
  have first (y : Y) (i k) (hy : y ∈ B i k) : w y = i :=
    (Nat.find_eq_iff (hc y)).mpr ⟨hf i k hy.1, fun n hn h ↦ hy.2 (mem_iUnion₂.mpr ⟨n, hn, h⟩)⟩
  refine zeroDimensionalSpace_of_countable_isClosed_union C (fun n ↦ ?_) ?_ fun n ↦ ?_
  · exact ((hF _ _).sdiff (isOpen_iUnion fun i ↦ isOpen_iUnion fun _ ↦ ho i)).preimage
      continuous_subtypeVal
  · refine eq_univ_of_forall fun y ↦ ?_
    obtain ⟨k, hk⟩ := mem_iUnion.mp (show y.val ∈ ⋃ k, F (w y.val) k by rw [hcov]; exact hw _)
    refine mem_iUnion.mpr ⟨Nat.pair (w y.val) k, ?_⟩
    simp only [C, Nat.unpair_pair, mem_preimage]
    refine ⟨hk, fun h ↦ ?_⟩
    obtain ⟨i, hi, hy⟩ := mem_iUnion₂.mp h
    exact Nat.find_min (hc y.val) hi hy
  let i := n.unpair.1
  have hmem (y : C n) : ∃ h : y.val.val ∈ U i, (⟨y.val.val, h⟩ : U i) ∈ A i j := by
    have he : w y.val.val = i := first _ _ n.unpair.2 y.property
    rw [← he]
    exact ⟨hw _, y.val.property⟩
  let f : C n → A i j := fun y ↦ ⟨⟨y.val.val, (hmem y).choose⟩, (hmem y).choose_spec⟩
  have hg : IsInducing ((Subtype.val : U i → Y) ∘ (Subtype.val : A i j → U i)) :=
    IsInducing.subtypeVal.comp IsInducing.subtypeVal
  have : ZeroDimensionalSpace (A i j) := hz i j
  have he : IsInducing ((Subtype.val : D j → Y) ∘ (Subtype.val : C n → D j)) :=
    IsInducing.subtypeVal.comp IsInducing.subtypeVal
  exact zeroDimensionalSpace_of_isInducing ((hg.of_comp_iff (f := f)).mp he)

private theorem thicken [CompletelyNormalSpace X] {S : Set X} {P : Set S}
    (hp : IsClopen P) : ∃ O : Set X, IsOpen O ∧ (∀ y ∈ P, y.val ∈ O) ∧
      ∀ y : S, y.val ∈ closure O → y ∈ P := by
  have hd : SeparatedNhds (Subtype.val '' P) (Subtype.val '' Pᶜ) := by
    rw [separatedNhds_iff_disjoint]
    apply completely_normal
    · refine disjoint_left.mpr ?_
      rintro _ hx ⟨y, hy, rfl⟩
      exact hy (hp.1.closure_eq ▸ closure_subtype.mpr hx)
    refine disjoint_left.mpr ?_
    rintro _ ⟨x, hx, rfl⟩ hy
    exact (show x ∈ Pᶜ from hp.compl.1.closure_eq ▸ closure_subtype.mpr hy) hx
  obtain ⟨O, V, ho, hv, hs, ht, hd⟩ := hd
  refine ⟨O, ho, fun y hy ↦ hs (mem_image_of_mem _ hy), fun y hy ↦ ?_⟩
  by_contra hn
  obtain ⟨x, hv, ho⟩ := mem_closure_iff.mp hy V hv (ht (mem_image_of_mem _ hn))
  exact disjoint_left.mp hd ho hv

/-- Near a zero-dimensional subspace of a regular second-countable space, any
countable open cover admits a disjoint open refinement covering the subspace. -/
theorem disjoint_cover [RegularSpace X] [SecondCountableTopology X] (S : Set X)
    [ZeroDimensionalSpace S] (U : ℕ → Set X) (ho : ∀ i, IsOpen (U i))
    (hc : ∀ x, ∃ i, x ∈ U i) :
    ∃ G : ℕ → Set X, (∀ i, IsOpen (G i)) ∧ (∀ i, ∃ j, G i ⊆ U j) ∧
      (∀ i j, i ≠ j → Disjoint (G i) (G j)) ∧ S ⊆ ⋃ i, G i := by
  classical
  rcases isEmpty_or_nonempty S with hs | hs
  · exact ⟨fun _ ↦ ∅, fun _ ↦ isOpen_empty, fun _ ↦ ⟨0, empty_subset _⟩, by simp,
      fun x hx ↦ isEmptyElim (⟨x, hx⟩ : S)⟩
  choose j hj using fun x : S ↦ hc x.val
  choose P hp hx ht using fun x : S ↦
    exists_isClopen_mem_of_isOpen ((ho (j x)).preimage continuous_subtypeVal) (x := x) (hj x)
  obtain ⟨f, hf⟩ := isLindelof_univ.indexed_countable_subcover P (fun x ↦ (hp x).2)
    (fun x _ ↦ mem_iUnion.mpr ⟨x, hx x⟩)
  choose O hO hs hv using fun i ↦ thicken (hp (f i))
  let G (i : ℕ) := (O i ∩ U (j (f i))) \ ⋃ k < i, closure (O k)
  have hd (i k : ℕ) (hik : i < k) : Disjoint (G i) (G k) :=
    disjoint_left.mpr fun _ hi hk ↦ hk.2 (mem_iUnion₂.mpr ⟨i, hik, subset_closure hi.1.1⟩)
  refine ⟨G, fun i ↦ ?_, fun i ↦ ⟨j (f i), sdiff_subset.trans inter_subset_right⟩, ?_, ?_⟩
  · exact ((hO i).inter (ho _)).sdiff ((finite_Iio i).isClosed_biUnion
      (fun _ _ ↦ isClosed_closure))
  · intro i k h
    exact (lt_or_gt_of_ne h).elim (hd i k) (fun e ↦ (hd k i e).symm)
  intro x h
  let y : S := ⟨x, h⟩
  have he : ∃ i, y ∈ P (f i) := mem_iUnion.mp (hf (mem_univ y))
  let i := Nat.find he
  have hi : y ∈ P (f i) := Nat.find_spec he
  refine mem_iUnion.mpr ⟨i, ⟨hs i _ hi, ht _ hi⟩, fun h ↦ ?_⟩
  obtain ⟨k, hk, hy⟩ := mem_iUnion₂.mp h
  exact Nat.find_min he hk (hv k y hy)

/-- A disjoint open union of countably many subspaces of the same Euclidean
space embeds with one additional real coordinate. -/
theorem disjoint_union {ι : Type} [Finite ι] (G : ℕ → Set X) (ho : ∀ i, IsOpen (G i))
    (hd : ∀ i j, i ≠ j → Disjoint (G i) (G j)) (f : ∀ i, G i → ι → ℝ)
    (hf : ∀ i, IsEmbedding (f i)) : EuclideanEmbeddable (⋃ i, G i) := by
  let e : (⋃ i, G i) ≃ₜ Σ i, G i :=
    _root_.Homeomorph.Set.iUnion fun i ↦ ⟨G i, (ho i).mem_nhdsSet.mpr Subset.rfl,
      fun j h ↦ hd i j h.symm⟩
  have he : IsEmbedding (Sigma.map id f : (Σ i, G i) → Σ _ : ℕ, ι → ℝ) :=
    (isEmbedding_sigmaMap Function.injective_id).mpr hf
  let h : (Σ _ : ℕ, ι → ℝ) ≃ₜ ℕ × (ι → ℝ) :=
    { Equiv.sigmaEquivProd ℕ (ι → ℝ) with
      continuous_toFun := continuous_sigma fun _ ↦ continuous_const.prodMk continuous_id
      continuous_invFun := by
        rw [continuous_prod_of_discrete_left]
        exact fun i ↦ continuous_sigmaMk (σ := fun _ : ℕ ↦ ι → ℝ) (i := i) }
  have : EmbeddableInRealLine ℕ := zeroDimensional_secondCountable_t1_embeddableInRealLine
  exact of_embedding (h.isEmbedding.comp (he.comp e.isEmbedding))
    (.prod of_real_line ⟨ι, inferInstance, id, IsEmbedding.id⟩)

/-- A finite open cover by Euclidean subspaces of a normal Hausdorff space
gives a single Euclidean embedding. -/
theorem finite_open_cover [NormalSpace X] [T1Space X] {I : Type} [Finite I]
    (U : I → Set X) (ho : ∀ i, IsOpen (U i)) (hc : (⋃ i, U i) = univ)
    (he : ∀ i, EuclideanEmbeddable (U i)) : EuclideanEmbeddable X := by
  classical
  obtain ⟨V, hv, hv', hs⟩ := exists_iUnion_eq_closure_subset ho (fun _ ↦ toFinite _) hc
  obtain ⟨K, hk, hk', ht⟩ := exists_iUnion_eq_closed_subset hv' (fun _ ↦ toFinite _) hv
  choose a ha hb _ using fun i ↦ exists_continuous_zero_one_of_isClosed
    (hv' i).isClosed_compl (hk' i) (disjoint_compl_left.mono_right (ht i))
  choose J hJ f hf using fun i ↦ (of_embedding (IsEmbedding.inclusion (hs i)) (he i)).out
  choose g hg using fun i ↦ ContinuousMap.exists_extension'
    (isClosed_closure (s := V i)).isClosedEmbedding_subtypeVal ⟨f i, (hf i).continuous⟩
  let L := I ⊕ Σ i, J i
  let F (x : X) : L → ℝ
    | .inl i => a i x
    | .inr ⟨i, k⟩ => g i x k
  have cont : Continuous F := by
    apply continuous_pi
    rintro (i | ⟨i, k⟩)
    · exact (a i).continuous
    exact (continuous_apply k).comp (g i).continuous
  have hind : IsInducing F := by
    rw [isInducing_iff]
    refine le_antisymm cont.le_induced ?_
    intro O hO
    apply (@isOpen_iff_forall_mem_open X (induced F inferInstance) O).mpr
    intro x hx
    obtain ⟨i, hi⟩ := mem_iUnion.mp (show x ∈ ⋃ i, K i by rw [hk]; trivial)
    obtain ⟨W, hw, heq⟩ := (hf i).isInducing.isOpen_iff.mp
      (hO.preimage (continuous_subtypeVal (p := fun y ↦ y ∈ closure (V i))))
    let B (z : L → ℝ) (k : J i) := z (.inr ⟨i, k⟩)
    let Q := {z : L → ℝ | z (.inl i) ≠ 0} ∩ B ⁻¹' W
    have hQ : IsOpen Q := (isOpen_ne_fun (continuous_apply _) continuous_const).inter
      (hw.preimage (continuous_pi fun k ↦ continuous_apply _))
    have iff (y : X) (hy : y ∈ closure (V i)) : B (F y) ∈ W ↔ y ∈ O := by
      have he : B (F y) = f i ⟨y, hy⟩ := congrFun (hg i) ⟨y, hy⟩
      rw [he]
      exact Set.ext_iff.mp heq ⟨y, hy⟩
    refine ⟨F ⁻¹' Q, fun y hy ↦ ?_, isOpen_induced_iff.mpr ⟨_, hQ, rfl⟩,
      fun h ↦ one_ne_zero ((show a i x = 1 from hb i hi).symm.trans h),
      (iff x (subset_closure (ht i hi))).mpr hx⟩
    have hy' : y ∈ V i := by_contra fun h ↦ hy.1 (ha i h)
    exact (iff y (subset_closure hy')).mp hy.2
  exact ⟨L, inferInstance, F, hind, hind.injective⟩

/-- A second-countable metric space covered by countably many open sets
embedding in the same Euclidean space itself embeds in a Euclidean space. -/
theorem countable_cover {Y : Type*} [MetricSpace Y] [SecondCountableTopology Y]
    {ι : Type} [Finite ι] (U : ℕ → Set Y) (ho : ∀ i, IsOpen (U i)) (hc : ∀ y, ∃ i, y ∈ U i)
    (f : ∀ i, U i → ι → ℝ) (hf : ∀ i, IsEmbedding (f i)) :
    EuclideanEmbeddable Y := by
  classical
  choose A ha hz using fun i ↦ patterns (hf i)
  obtain ⟨D, hd, hz⟩ := combine U ho hc A ha hz
  choose G hg hs hdis hcov using fun j ↦ disjoint_cover (D j) U ho hc
  refine finite_open_cover (fun j ↦ ⋃ i, G j i) (fun j ↦ isOpen_iUnion (hg j))
    (eq_univ_of_forall fun x ↦ ?_) fun j ↦ ?_
  · obtain ⟨j, hj⟩ := mem_iUnion.mp (show x ∈ ⋃ j, D j by rw [hd]; trivial)
    exact mem_iUnion.mpr ⟨j, hcov j hj⟩
  choose k hk using hs j
  exact disjoint_union (G j) (hg j) (hdis j)
    (fun i ↦ f (k i) ∘ inclusion (hk i))
    (fun i ↦ (hf (k i)).comp (IsEmbedding.inclusion (hk i)))

private theorem charts [T3Space X] [SecondCountableTopology X] {M : Type}
    [TopologicalSpace M] (h : ∀ x : X, LocalModels.At x M) (he : EuclideanEmbeddable M) :
    EuclideanEmbeddable X := by
  classical
  cases isEmpty_or_nonempty X with
  | inl he =>
    exact ⟨Unit, inferInstance, fun _ _ ↦ 0, .of_subsingleton _⟩
  | inr hn =>
    have : MetrizableSpace X := metrizableSpace_of_t3_secondCountable X
    let := metrizableSpaceMetric X
    obtain ⟨ι, hi, f, hf⟩ := he.out
    choose e he using (show ∀ x : X, ∃ e : OpenPartialHomeomorph X M, x ∈ e.source from h)
    obtain ⟨g, hg⟩ := isLindelof_univ.indexed_countable_subcover (fun x ↦ (e x).source)
      (fun x ↦ (e x).open_source) (fun x _ ↦ mem_iUnion.mpr ⟨x, he x⟩)
    let u (i : ℕ) := e (g i)
    exact countable_cover (fun i ↦ (u i).source) (fun i ↦ (u i).open_source)
      (fun x ↦ mem_iUnion.mp (hg (mem_univ x)))
      (fun i ↦ f ∘ Subtype.val ∘ (u i).toHomeomorphSourceTarget)
      (fun i ↦ hf.comp (IsEmbedding.subtypeVal.comp (u i).toHomeomorphSourceTarget.isEmbedding))

/-- A topological manifold with boundary embeds in a finite-dimensional
Euclidean space. -/
theorem manifold (h : LocalModels.Manifold true X) : EuclideanEmbeddable X := by
  unfold LocalModels.Manifold at h
  obtain ⟨hf, ht, hc⟩ := h
  have : LocallyCompactSpace X := LocalModels.compact_of_half hf.variable
  obtain ⟨n, hn⟩ := hf.out
  have hp (k) : EuclideanEmbeddable (Fin k → ℝ) := ⟨Fin k, inferInstance, id, IsEmbedding.id⟩
  cases n with
  | zero => exact charts hn (hp 0)
  | succ k =>
    exact charts (M := (Fin k → ℝ) × Ici (0 : ℝ)) hn
      (.prod (hp k) (.of_embedding IsEmbedding.subtypeVal .real))

end EuclideanEmbeddable

end TopologyByExample
