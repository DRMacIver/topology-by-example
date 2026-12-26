/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module


public import TopologyByExample.OpenProblems.FrontierMined.RankedTriples01
public import TopologyByExample.OpenProblems.FrontierMined.RankedTriples02
public import TopologyByExample.OpenProblems.FrontierMined.RankedTriples03
import TopologyByExample.Theorems.NormalDimension
import TopologyByExample.Theorems.PolishSpacesExamples
import TopologyByExample.Theorems.PolishSpacesBrouwerDim
import TopologyByExample.Theorems.PolishSpacesSphereRP2

/-!
# Trees of convergent sequences

Let `Z` be a metric space. The points of `Tree Z` are well-founded trees, whose leaves are points
of `Z` and whose nodes carry a point `t` of `Z` and a sequence of trees. If the root labels of the
sequence converge to `t`, the sequence converges to the node. Each point has a base of open sets
that are countable and compact, and the root map to `Z` is continuous.

If countably many closed sets of trees have no common point, their images in `Z` have no common
point either, because a sequence that visits each of them infinitely often converges to a node in
all of them. Hence a countable open cover of trees is refined by the preimage of an open cover of
`Z`. The space of trees is therefore normal, has the covering dimension of `Z`, and is σ-connected
if `Z` is. The interval and the two-sphere give the examples.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the
direction of Deklan Webster.
-/

public section

open Set Filter Topology TopologicalSpace Function

namespace TopologyByExample.OpenProblems.Resolved.SequenceTrees

/-- Well-founded trees of sequences, labelled by points of `Z`. -/
inductive Tree (Z : Type) : Type
  /-- An isolated point. -/
  | leaf : Z → Tree Z
  /-- A label and a sequence of trees. -/
  | node : Z → (ℕ → Tree Z) → Tree Z

namespace Tree

variable {Z : Type} [MetricSpace Z]

/-- The label at the root. -/
@[expose] def root : Tree Z → Z
  | leaf z => z
  | node t _ => t

/-- The labels converge to `t`, and from the index `j` on they are close to `t`. -/
@[expose] def Far (t : Z) (e : ℕ → Tree Z) (k j : ℕ) : Prop :=
  Tendsto (fun i ↦ root (e i)) atTop (𝓝 t) ∧ k < j ∧
    ∀ i, j ≤ i → dist (root (e i)) t ≤ (1 / 2 : ℝ) ^ k

/-- The basic neighbourhoods. -/
@[expose] def N : Tree Z → ℕ → Set (Tree Z)
  | leaf z, _ => {leaf z}
  | node t e, k => {x | x = node t e ∨ ∃ j, Far t e k j ∧ x ∈ N (e j) j}

private theorem self_mem (x : Tree Z) (k : ℕ) : x ∈ N x k := by
  cases x with
  | leaf z => exact rfl
  | node t e => exact Or.inl rfl

private theorem far_mono {t : Z} {e : ℕ → Tree Z} {k m j : ℕ} (hkm : k ≤ m) (h : Far t e m j) :
    Far t e k j :=
  ⟨h.1, hkm.trans_lt h.2.1, fun i hi ↦ (h.2.2 i hi).trans
    (pow_le_pow_of_le_one (by norm_num) (by norm_num) hkm)⟩

private theorem N_mono (x : Tree Z) {k m : ℕ} (hkm : k ≤ m) : N x m ⊆ N x k := by
  cases x with
  | leaf z => exact Subset.rfl
  | node t e =>
    rintro y (rfl | ⟨j, hj, hy⟩)
    · exact Or.inl rfl
    · exact Or.inr ⟨j, far_mono hkm hj, hy⟩

instance : TopologicalSpace (Tree Z) where
  IsOpen U := ∀ x ∈ U, ∃ n, N x n ⊆ U
  isOpen_univ := fun _ _ ↦ ⟨0, subset_univ _⟩
  isOpen_inter U V hU hV x hx := by
    obtain ⟨n, hn⟩ := hU x hx.1
    obtain ⟨m, hm⟩ := hV x hx.2
    exact ⟨max n m, subset_inter ((N_mono x (le_max_left _ _)).trans hn)
      ((N_mono x (le_max_right _ _)).trans hm)⟩
  isOpen_sUnion S hS x hx := by
    obtain ⟨U, hU, hxU⟩ := hx
    obtain ⟨n, hn⟩ := hS U hU x hxU
    exact ⟨n, hn.trans (subset_sUnion_of_mem hU)⟩

private theorem isOpen_def {U : Set (Tree Z)} : IsOpen U ↔ ∀ x ∈ U, ∃ n, N x n ⊆ U := Iff.rfl

private theorem isOpen_N (x : Tree Z) : ∀ k, IsOpen (N x k) := by
  induction x with
  | leaf z =>
    rintro k _ rfl
    exact ⟨0, Subset.rfl⟩
  | node t e ih =>
    rintro k y (rfl | ⟨j, hj, hy⟩)
    · exact ⟨k, Subset.rfl⟩
    · obtain ⟨m, hm⟩ := ih j j y hy
      exact ⟨m, fun z hz ↦ Or.inr ⟨j, hj, hm hz⟩⟩

private theorem countable_N (x : Tree Z) : ∀ k, (N x k).Countable := by
  induction x with
  | leaf z => exact fun k ↦ countable_singleton _
  | node t e ih =>
    intro k
    refine Set.Countable.mono ?_ ((countable_iUnion fun j ↦ ih j j).insert (node t e))
    rintro y (rfl | ⟨j, -, hy⟩)
    · exact mem_insert _ _
    · exact mem_insert_of_mem _ (mem_iUnion.2 ⟨j, hy⟩)

private theorem exists_far {t : Z} {e : ℕ → Tree Z}
    (h : Tendsto (fun i ↦ root (e i)) atTop (𝓝 t)) (m : ℕ) : ∃ J, ∀ j, J ≤ j → Far t e m j := by
  obtain ⟨J, hJ⟩ := Metric.tendsto_atTop.1 h ((1 / 2 : ℝ) ^ m) (by positivity)
  exact ⟨max J (m + 1), fun j hj ↦ ⟨h, by
    have := (le_max_right J (m + 1)).trans hj
    omega, fun i hi ↦ (hJ i ((le_max_left _ _).trans (hj.trans hi))).le⟩⟩

private theorem isCompact_N (x : Tree Z) : ∀ k, IsCompact (N x k) := by
  induction x with
  | leaf z => exact fun k ↦ isCompact_singleton
  | node t e ih =>
    intro k
    refine isCompact_of_finite_subcover fun {ι} U hU hc ↦ ?_
    obtain ⟨i₀, hi₀⟩ := mem_iUnion.1 (hc (self_mem _ k))
    obtain ⟨m, hm⟩ := hU i₀ _ hi₀
    let F : Set ℕ := {j | Far t e k j ∧ ¬Far t e m j}
    have hF : F.Finite := by
      by_cases h : Tendsto (fun i ↦ root (e i)) atTop (𝓝 t)
      · obtain ⟨J, hJ⟩ := exists_far h m
        exact (finite_Iio J).subset fun j hj ↦ lt_of_not_ge fun hJj ↦ hj.2 (hJ j hJj)
      · exact finite_empty.subset fun j hj ↦ h hj.1.1
    have hK : IsCompact (⋃ j ∈ F, N (e j) j) := hF.isCompact_biUnion fun j _ ↦ ih j j
    obtain ⟨s, hs⟩ := hK.elim_finite_subcover U hU
      (iUnion₂_subset fun j hj y hy ↦ hc (Or.inr ⟨j, hj.1, hy⟩))
    classical
    refine ⟨insert i₀ s, ?_⟩
    rintro y (rfl | ⟨j, hj, hy⟩)
    · exact mem_iUnion₂.2 ⟨i₀, Finset.mem_insert_self _ _, hi₀⟩
    · by_cases hjm : Far t e m j
      · exact mem_iUnion₂.2 ⟨i₀, Finset.mem_insert_self _ _, hm (Or.inr ⟨j, hjm, hy⟩)⟩
      · obtain ⟨i, hi, hyi⟩ := mem_iUnion₂.1 (hs (mem_iUnion₂.2 ⟨j, ⟨hj, hjm⟩, hy⟩))
        exact mem_iUnion₂.2 ⟨i, Finset.mem_insert_of_mem hi, hyi⟩

private theorem dist_root (x : Tree Z) :
    ∀ k, ∀ y ∈ N x k, dist (root y) (root x) ≤ 2 * (1 / 2 : ℝ) ^ k := by
  induction x with
  | leaf z =>
    rintro k _ rfl
    rw [dist_self]
    positivity
  | node t e ih =>
    rintro k y (rfl | ⟨j, hj, hy⟩)
    · rw [dist_self]
      positivity
    · have h₁ := ih j j y hy
      have h₂ := hj.2.2 j le_rfl
      have h₃ : (1 / 2 : ℝ) ^ j ≤ (1 / 2) ^ (k + 1) :=
        pow_le_pow_of_le_one (by norm_num) (by norm_num) hj.2.1
      rw [pow_succ] at h₃
      have h₄ := dist_triangle (root y) (root (e j)) t
      change dist (root y) t ≤ _
      linarith

/-- The root label is continuous. -/
theorem continuous_root : Continuous (root : Tree Z → Z) := by
  refine continuous_def.2 fun V hV ↦ isOpen_def.2 fun x hx ↦ ?_
  obtain ⟨ε, hε, hb⟩ := Metric.isOpen_iff.1 hV _ hx
  obtain ⟨k, hk⟩ := exists_pow_lt_of_lt_one (half_pos hε) (by norm_num : (1 / 2 : ℝ) < 1)
  refine ⟨k, fun y hy ↦ hb ?_⟩
  have := dist_root x k y hy
  rw [Metric.mem_ball]
  linarith

omit [MetricSpace Z] in
/-- Each point of `Z` labels a leaf. -/
theorem root_surjective : Surjective (root : Tree Z → Z) := fun z ↦ ⟨leaf z, rfl⟩

instance : PrespectralSpace (Tree Z) := by
  refine ⟨isTopologicalBasis_of_isOpen_of_nhds (fun U hU ↦ hU.1) fun x U hx hU ↦ ?_⟩
  obtain ⟨n, hn⟩ := isOpen_def.1 hU x hx
  exact ⟨N x n, ⟨isOpen_N x n, isCompact_N x n⟩, self_mem x n, hn⟩

instance : LocallyCountableSpace (Tree Z) where
  out x := ⟨N x 0, (isOpen_N x 0).mem_nhds (self_mem x 0), countable_N x 0⟩

private theorem node_mem {F : Set (Tree Z)} (hF : IsClosed F) {t : Z} {e : ℕ → Tree Z}
    (h : Tendsto (fun i ↦ root (e i)) atTop (𝓝 t)) (hf : ∃ᶠ i in atTop, e i ∈ F) :
    node t e ∈ F := by
  by_contra hn
  obtain ⟨m, hm⟩ := isOpen_def.1 hF.isOpen_compl _ hn
  obtain ⟨J, hJ⟩ := exists_far h m
  obtain ⟨j, hj, hjF⟩ := frequently_atTop.1 hf J
  exact hm (Or.inr ⟨j, hJ j hj, self_mem _ _⟩) hjF

/-- The root map is closed. -/
theorem isClosed_image {F : Set (Tree Z)} (hF : IsClosed F) : IsClosed (root '' F) := by
  refine IsSeqClosed.isClosed fun u t hu ht ↦ ?_
  choose e he hr using hu
  exact ⟨node t e, node_mem hF (by simpa only [hr] using ht) (Frequently.of_forall he), rfl⟩

/-- Countably many closed sets whose images have a common point have a common point above it. -/
theorem exists_common {ι : Type*} [Countable ι] {F : ι → Set (Tree Z)} (hF : ∀ i, IsClosed (F i))
    {t : Z} (h : ∀ i, t ∈ root '' F i) : ∃ x, root x = t ∧ ∀ i, x ∈ F i := by
  rcases isEmpty_or_nonempty ι with hι | hι
  · exact ⟨leaf t, rfl, fun i ↦ hι.elim i⟩
  obtain ⟨f, hf⟩ := exists_surjective_nat ι
  choose x hx hr using h
  refine ⟨node t fun k ↦ x (f (Nat.unpair k).1), rfl, fun i ↦ node_mem (hF i) ?_ ?_⟩
  · simp only [hr]
    exact tendsto_const_nhds
  · obtain ⟨n, rfl⟩ := hf i
    refine frequently_atTop.2 fun m ↦ ⟨Nat.pair n m, Nat.right_le_pair n m, ?_⟩
    simp only [Nat.unpair_pair]
    exact hx _

private theorem disjoint_image {A B : Set (Tree Z)} (hA : IsClosed A) (hB : IsClosed B)
    (h : Disjoint A B) : Disjoint (root '' A) (root '' B) := by
  refine disjoint_left.2 fun t ha hb ↦ ?_
  obtain ⟨x, -, hx⟩ := exists_common (F := fun b : Bool ↦ if b then A else B)
    (by rintro (_ | _) <;> simpa) (t := t) (by rintro (_ | _) <;> simpa)
  exact disjoint_left.1 h (by simpa using hx true) (by simpa using hx false)

instance : NormalSpace (Tree Z) where
  normal _ _ hA hB h :=
    (normal_separation (isClosed_image hA) (isClosed_image hB)
      (disjoint_image hA hB h)).preimage continuous_root |>.mono
        (subset_preimage_image _ _) (subset_preimage_image _ _)

/-- The largest set of `Z` whose preimage lies in `U`. -/
private def core (U : Set (Tree Z)) : Set Z := (root '' Uᶜ)ᶜ

private theorem isOpen_core {U : Set (Tree Z)} (hU : IsOpen U) : IsOpen (core U) :=
  (isClosed_image hU.isClosed_compl).isOpen_compl

omit [MetricSpace Z] in
private theorem mem_of_core {U : Set (Tree Z)} {x : Tree Z} (h : root x ∈ core U) : x ∈ U := by
  by_contra hx
  exact h ⟨x, hx, rfl⟩

private theorem core_cover {ι : Type*} [Countable ι] {U : ι → Set (Tree Z)}
    (hU : ∀ i, IsOpen (U i)) (hc : ⋃ i, U i = univ) : ⋃ i, core (U i) = univ := by
  refine eq_univ_of_forall fun t ↦ ?_
  by_contra ht
  obtain ⟨x, -, hx⟩ := exists_common (fun i ↦ (hU i).isClosed_compl) (t := t)
    fun i ↦ not_not.1 fun hi ↦ ht (mem_iUnion.2 ⟨i, hi⟩)
  obtain ⟨i, hi⟩ := mem_iUnion.1 (hc.symm ▸ mem_univ x)
  exact hx i hi

/-- The space of trees has the covering dimension of `Z`. -/
theorem coveringDimLe_iff (n : ℕ) :
    TopologyByExample.CoveringDimLe (Tree Z) n ↔ TopologyByExample.CoveringDimLe Z n := by
  constructor
  · intro h m O hO hc
    obtain ⟨U, hU, hUO, hUc, hn⟩ := h m (fun i ↦ root ⁻¹' O i)
      (fun i ↦ (hO i).preimage continuous_root) (by rw [← preimage_iUnion, hc, preimage_univ])
    refine ⟨fun i ↦ core (U i), fun i ↦ isOpen_core (hU i), fun i t ht ↦ ?_, core_cover hU hUc,
      fun t ↦ ?_⟩
    · exact hUO i (mem_of_core (x := leaf t) ht)
    · exact (ncard_le_ncard (fun i hi ↦ mem_of_core (x := leaf t) hi) (toFinite _)).trans
        (hn (leaf t))
  · intro h m U hU hc
    obtain ⟨V, hV, hVU, hVc, hn⟩ := h m (fun i ↦ core (U i)) (fun i ↦ isOpen_core (hU i))
      (core_cover hU hc)
    exact ⟨fun i ↦ root ⁻¹' V i, fun i ↦ (hV i).preimage continuous_root,
      fun i x hx ↦ mem_of_core (hVU i hx), by rw [← preimage_iUnion, hVc, preimage_univ],
      fun x ↦ hn (root x)⟩

instance [h : FiniteDimensionalSpace Z] :
    FiniteDimensionalSpace (Tree Z) where
  out := h.out.imp fun n ↦ (coveringDimLe_iff n).2

/-- The space of trees is σ-connected if `Z` is. -/
theorem sigmaConnected (h : RadialMore.SigmaConnected Z) : RadialMore.SigmaConnected (Tree Z) where
  out f hf := by
    have key : ∀ x y : Tree Z, root x = root y → f x = f y := by
      intro x y hxy
      by_contra hne
      exact disjoint_left.1 (disjoint_image (hf (f x)) (hf (f y))
        (disjoint_left.2 fun z hz hz' ↦ hne (hz.symm.trans hz')))
        ⟨x, rfl, rfl⟩ ⟨y, rfl, hxy.symm⟩
    have hZ := h.out (fun t ↦ f (leaf t)) fun n ↦ by
      convert isClosed_image (hf n) using 1
      ext t
      exact ⟨fun ht ↦ ⟨leaf t, ht, rfl⟩, fun ⟨x, hx, hxt⟩ ↦ (key (leaf t) x hxt.symm).trans hx⟩
    intro x y
    rw [key x (leaf (root x)) rfl, key y (leaf (root y)) rfl]
    exact hZ _ _

end Tree

open SequenceTrees.Tree unitInterval

private instance : FiniteDimensionalSpace I :=
  ⟨1, PolishSpaces.unitInterval_dimAtMostOne.out⟩

private theorem sigma : RadialMore.SigmaConnected (Tree I) := sigmaConnected RadialMore.compact

private theorem clopen_const {U : Set (Tree I)} (hU : IsClopen U) {x y : Tree I} (hx : x ∈ U) :
    y ∈ U := by
  classical
  have := sigma.out (fun z ↦ if z ∈ U then 0 else 1) (fun n ↦ by
    rcases n with _ | _ | n
    · convert hU.isClosed using 1
      ext z
      simp
    · convert hU.compl.isClosed using 1
      ext z
      simp
    · convert isClosed_empty using 1
      ext z
      by_cases hz : z ∈ U <;> simp [hz]) x y
  by_contra hy
  simp [hx, hy] at this

private theorem zero_preimage {A : Set I} (hA : IsClosed A) (hn : A.Nonempty) :
    ZeroSets.IsZeroSet ((root : Tree I → I) ⁻¹' A) := by
  refine ⟨fun x ↦ Metric.infDist (root x) A,
    (Metric.continuous_infDist_pt A).comp continuous_root, ?_⟩
  ext x
  exact (hA.mem_iff_infDist_zero hn).symm

private theorem disjoint_fibres :
    Disjoint ((root : Tree I → I) ⁻¹' {0}) ((root : Tree I → I) ⁻¹' {1}) :=
  Disjoint.preimage _ (disjoint_singleton.2 zero_ne_one)

private theorem not_strong : ¬StronglyZeroDimensionalSpace (Tree I) := by
  intro h
  obtain ⟨U, hU, h0, h1⟩ := h.out _ _ (zero_preimage isClosed_singleton (singleton_nonempty _))
    (zero_preimage isClosed_singleton (singleton_nonempty _)) disjoint_fibres
  exact h1 (show root (leaf (1 : I)) = 1 from rfl)
    (clopen_const hU (h0 (show root (leaf (0 : I)) = 0 from rfl)))

private theorem not_ultranormal : ¬UltranormalSpace (Tree I) := by
  intro h
  obtain ⟨U, hU, h0, h1⟩ := h.out _ _ (isClosed_singleton.preimage continuous_root)
    (isClosed_singleton.preimage continuous_root) disjoint_fibres
  exact h1 (show root (leaf (1 : I)) = 1 from rfl)
    (clopen_const hU (h0 (show root (leaf (0 : I)) = 0 from rfl)))

private theorem not_zeroSetF : ¬ZeroSetFSpace (Tree I) := by
  intro h
  let c : I := ⟨1 / 2, by norm_num, by norm_num⟩
  obtain ⟨A, B, hA, hB, hUA, hVB, hd⟩ := h.out (root ⁻¹' Iio c) (root ⁻¹' Ioi c)
    (by rw [IsCozero, ← preimage_compl]; exact zero_preimage isOpen_Iio.isClosed_compl ⟨c, by simp⟩)
    (by rw [IsCozero, ← preimage_compl]; exact zero_preimage isOpen_Ioi.isClosed_compl ⟨c, by simp⟩)
    (Disjoint.preimage _ (disjoint_left.2 fun _ h₁ h₂ ↦ lt_asymm (mem_Iio.1 h₁) h₂))
  have h0 : (Iio c).Nonempty := ⟨0, show (0 : ℝ) < 1 / 2 by norm_num⟩
  have h1 : (Ioi c).Nonempty := ⟨1, show (1 / 2 : ℝ) < 1 by norm_num⟩
  have ha : c ∈ root '' A := by
    refine closure_minimal (s := Iio c) (fun t ht ↦ ?_) (isClosed_image hA.isClosed) ?_
    · exact ⟨leaf t, hUA ht, rfl⟩
    · rw [closure_Iio' h0]
      exact mem_Iic.2 le_rfl
  have hb : c ∈ root '' B := by
    refine closure_minimal (s := Ioi c) (fun t ht ↦ ?_) (isClosed_image hB.isClosed) ?_
    · exact ⟨leaf t, hVB ht, rfl⟩
    · rw [closure_Ioi' h1]
      exact mem_Ici.2 le_rfl
  exact disjoint_left.1 (disjoint_image hA.isClosed hB.isClosed hd) ha hb

private abbrev Sph : Type := Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1

private instance : FiniteDimensionalSpace Sph := PolishSpaces.sphere_finiteDimensional

private theorem sphere_dim : ¬DimAtMostOneSpace (Tree Sph) := fun h ↦
  PolishSpaces.not_dimAtMostOneSpace_sphere ⟨(coveringDimLe_iff 1).1 h.out⟩

private theorem weak (Z : Type) [MetricSpace Z] [FiniteDimensionalSpace Z] :
    WeaklyInfiniteDimensionalSpace (Tree Z) :=
  PolishSpaces.weaklyInfiniteDimensional_of_normal_finiteDimensional

open FrontierMined in
/-- A locally countable σ-connected space need not be an F-space in the zero-set sense. -/
theorem op11322 : RankedTriple0279 :=
  ⟨Tree I, inferInstance, inferInstance, sigma, not_zeroSetF⟩

open FrontierMined in
/-- A locally countable normal space may have covering dimension greater than one. -/
theorem op11340 : RankedTriple0388 :=
  ⟨Tree Sph, inferInstance, sphere_dim, inferInstance, inferInstance⟩

open FrontierMined in
/-- A locally countable weakly infinite-dimensional space need not be ultranormal. -/
theorem op11354 : RankedTriple0460 :=
  ⟨Tree I, inferInstance, inferInstance, not_ultranormal, weak I⟩

open FrontierMined in
/-- A weakly infinite-dimensional space with a base of compact open sets may have covering dimension
greater than one. -/
theorem op11374 : RankedTriple0538 :=
  ⟨Tree Sph, inferInstance, inferInstance, sphere_dim, weak Sph⟩

open FrontierMined in
/-- A finite-dimensional locally countable space need not be strongly zero-dimensional. -/
theorem op11474 : RankedTriple0878 :=
  ⟨Tree I, inferInstance, inferInstance, inferInstance, not_strong⟩

end TopologyByExample.OpenProblems.Resolved.SequenceTrees
