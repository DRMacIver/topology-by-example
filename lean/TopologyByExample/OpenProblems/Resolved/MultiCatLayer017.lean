/-
Copyright (c) 2026 Lucas Wiman, Evgenii Pavlov, Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman, Evgenii Pavlov, Deklan Webster
-/
module

public import Mathlib.Topology.ShrinkingLemma
public import Mathlib.Topology.UrysohnsLemma
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard08
public import TopologyByExample.OpenProblems.Opit1GeneralContinuaAlgCp
public import TopologyByExample.OpenProblems.RecentProgress3Part2
public import TopologyByExample.OpenProblems.Resolved.ContinuaAndDimension
public import TopologyByExample.OpenProblems.Resolved.CpTheoryAndFunctionSpaces
public import TopologyByExample.OpenProblems.Resolved.Helpers.DimensionGap
public import TopologyByExample.OpenProblems.Resolved.Helpers.TbeOp0172
public import TopologyByExample.OpenProblems.Resolved.MultiCatLayer016
public import TopologyByExample.OpenProblems.Resolved.MultiCatLayer062
public import TopologyByExample.OpenProblems.Resolved.Opit1GeneralContinuaAlgCpPart02
public import TopologyByExample.OpenProblems.Resolved.Opit2Ch18To37Part02
public import TopologyByExample.OpenProblems.Resolved.QagtPartQ1
public import TopologyByExample.OpenProblems.Resolved.QagtPartQ2Part05
public import TopologyByExample.OpenProblems.Resolved.RecentProgress3Part1
public import TopologyByExample.OpenProblems.SetTheoreticFlagship
public import TopologyByExample.Spaces.CWManifoldLandmarks
public import TopologyByExample.Spaces.CWStar
public import TopologyByExample.Theorems.Consolidated.TbeOp0932
public import TopologyByExample.Theorems.Consolidated.TreeLike
public import TopologyByExample.Theorems.Consolidated.TreeLikePart02
public import TopologyByExample.Theorems.PolishSpacesBrouwerDim
public import TopologyByExample.Theorems.PolishSpacesKeller
public import TopologyByExample.Theorems.SparseTwin031

/-!
# `TopologyByExample.OpenProblems.Resolved.MultiCatLayer017`

DAG-level domain-clustered bundle of 9 module(s) for parallel build speed.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: AlexManifolds.lean
section _Consolidated_001

/-!
# Six Alexandroff manifold questions of Todorov and Valov

For both property C and weak infinite-dimensionality, every closed partition
of a compact Hausdorff space admits an ω-map into the class for every open
cover ω. Thus only spaces with at most one point can be Alexandroff manifolds
for these classes. This rules out compact Hausdorff examples in the C and WID
cases of Question 2.6.

The opposite faces of the Hilbert cube witness strong infinite-dimensionality.
We translate the formulation using closed partitions into the equivalent one
using disjoint open sets. The binary-cover test then rules out property C.
This gives a homogeneous counterexample to Question 2.4 and also rules out
nondegenerate subspaces as in Question 2.8.

This file was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

@[expose] public section

open Set Topology

namespace TopologyByExample.OpenProblems.Solutions.AlexManifolds

/-- Pass from open separators to the closed partitions used for Polish spaces. -/
theorem weaklyInfiniteDimensionalSpace {X : Type} [TopologicalSpace X]
    (hw : IsWeaklyInfiniteDimensional X) : WeaklyInfiniteDimensionalSpace X := by
  constructor
  intro A B hab
  obtain ⟨U, V, huv, he⟩ := hw A B hab
  refine ⟨fun n ↦ (U n ∪ V n)ᶜ, fun n ↦ ?_, he⟩
  obtain ⟨hu, hv, hd, ha, hb⟩ := huv n
  exact ⟨(hu.union hv).isClosed_compl, U n, V n, hu, hv, hd, ha, hb, (compl_compl _).symm⟩

/-- The Hilbert cube is a homogeneous metric continuum outside both classes. -/
theorem hilbertCube :
    IsMetricContinuum (ℕ → unitInterval) ∧ IsHomogeneousSpace (ℕ → unitInterval) ∧
    ¬ IsWeaklyInfiniteDimensional (ℕ → unitInterval) ∧
    ¬ QagtPartQ1.IsCSpace (ℕ → unitInterval) := by
  have h : ¬ IsWeaklyInfiniteDimensional (ℕ → unitInterval) := fun hw ↦
    PolishSpaces.not_weaklyInfiniteDimensionalSpace_hilbertCube (weaklyInfiniteDimensionalSpace hw)
  exact ⟨⟨⟨inferInstance, inferInstance, inferInstance, inferInstance⟩, inferInstance⟩,
    PolishSpaces.hilbertCube_homogeneous.out, h, fun hc ↦ h (CoverTests.weak_of_propertyC hc)⟩

open QagtPartQ1

/-- Compact Euclidean subspaces have property C, so they suffice as targets. -/
theorem subsingleton_c {X : Type} [TopologicalSpace X]
    (h : IsAlexandroffManifoldFor (fun Y t ↦ @IsCSpace Y t) X) : Subsingleton X :=
  AlexMap.subsingleton_of_alexandroff h fun _ _ Y _ ↦ AlexFinite.propertyC Y

/-- The same targets are also weakly infinite-dimensional. -/
theorem subsingleton_wid {X : Type} [TopologicalSpace X]
    (h : IsAlexandroffManifoldFor (fun Y t ↦ @IsWeaklyInfiniteDimensional Y t) X) :
    Subsingleton X :=
  AlexMap.subsingleton_of_alexandroff h fun _ _ Y _ ↦
    CoverTests.weak_of_propertyC (AlexFinite.propertyC Y)

/-- TBE-OP-2938, Question 2.4 for weak infinite-dimensionality. -/
theorem not_2938 : ¬ TodorovValovHomogeneousMetricContinuumIsAlexandroffWidManifold := by
  intro h
  obtain ⟨hm, hh, hw, _⟩ := hilbertCube
  exact not_subsingleton _ (subsingleton_wid (h _ hm hh hw))

/-- TBE-OP-3380, Question 2.4 for property C. -/
theorem not_3380 : ¬ TodorovValovHomogeneousMetricContinuumIsAlexandroffCManifold := by
  intro h
  obtain ⟨hm, hh, _, hc⟩ := hilbertCube
  exact not_subsingleton _ (subsingleton_c (h _ hm hh hc))

/-- TBE-OP-3657, Question 2.8 for property C, with nondegeneracy required. -/
theorem not_3657 : ¬ TodorovValovNonCMetricCompactumContainsAlexandroffCManifold := by
  intro h
  obtain ⟨M, _, hm, ha⟩ := h _ inferInstance inferInstance hilbertCube.2.2.2
  exact not_subsingleton ↥M (subsingleton_c ha)

/-- TBE-OP-3658, Question 2.8 for weak infinite-dimensionality, with nondegeneracy required. -/
theorem not_3658 : ¬ TodorovValovSidMetricCompactumContainsAlexandroffWidManifold := by
  intro h
  obtain ⟨M, _, hm, ha⟩ := h _ inferInstance inferInstance hilbertCube.2.2.1
  exact not_subsingleton ↥M (subsingleton_wid ha)

/-- TBE-OP-4498, Question 2.6 for property C. -/
theorem not_4498 : ¬ TodorovValovAlexandroffCManifoldNotMazurkiewicz := by
  rintro ⟨X, t, hc, hm, ha, hn⟩
  have := subsingleton_c ha
  exact hn (AlexMap.mazurkiewicz_of_subsingleton _)

/-- TBE-OP-4499, Question 2.6 for weak infinite-dimensionality. -/
theorem not_4499 : ¬ TodorovValovAlexandroffWidManifoldNotMazurkiewicz := by
  rintro ⟨X, t, hc, hm, ha, hn⟩
  have := subsingleton_wid ha
  exact hn (AlexMap.mazurkiewicz_of_subsingleton _)

end TopologyByExample.OpenProblems.Solutions.AlexManifolds

end

end _Consolidated_001

-- Source: CpDimensionQuotients/OutputCover.lean
section _Consolidated_002

/-!
# Testing covering dimension with finite coordinate families

An open cover of the compact output space can be tested by finitely many real-valued
functions. Any larger coordinate quotient with a dimension bound then supplies a
refinement of the original cover.

This file was written by Codex (OpenAI's AI model) working under the direction of Evgenii Pavlov.
-/

@[expose] public section

open Set Topology TopologyByExample.OpenProblems

namespace TopologyByExample.OpenProblems.Solutions.CpDimensionQuotients

/-- A finite open cover of a normal space can be refined by the positive sets
of finitely many real-valued continuous functions, one for each cover element. -/
theorem seed_coordinates {Y : Type} [TopologicalSpace Y] [NormalSpace Y]
    {k : ℕ} (U : Fin k → Set Y) (hU : ∀ i, IsOpen (U i)) (hc : (⋃ i, U i) = univ) :
    ∃ f : Fin k → CpSpace Y, (∀ y, ∃ i, 0 < (f i).val y) ∧
      ∀ i y, 0 < (f i).val y → y ∈ U i := by
  obtain ⟨F, hcov, hcl, hsub⟩ := exists_iUnion_eq_closed_subset hU (fun _ ↦ Set.toFinite _) hc
  choose g hg₀ hg₁ _ using fun i ↦ exists_continuous_zero_one_of_isClosed
    (hU i).isClosed_compl (hcl i) (disjoint_left.mpr fun _ h h' ↦ h (hsub i h'))
  refine ⟨fun i ↦ ⟨g i, (g i).continuous⟩, fun y ↦ ?_, fun i y hy ↦ ?_⟩
  · obtain ⟨i, hi⟩ := mem_iUnion.mp (hcov ▸ mem_univ y)
    exact ⟨i, zero_lt_one.trans_eq (hg₁ i hi).symm⟩
  · by_contra hn
    exact (hg₀ i hn).not_gt hy

/-- If each finite set of output coordinates is contained in a projection
whose image has covering dimension at most n, then the output space does too. -/
theorem coveringDimLe_of_low_images {Y : Type} [TopologicalSpace Y] [NormalSpace Y] {n : ℕ}
    (low : ∀ S : Set (CpSpace Y), S.Finite →
      ∃ B : Set (CpSpace Y), S ⊆ B ∧ CoveringDimLe n (Image B)) : CoveringDimLe n Y := by
  intro k U hU hc
  obtain ⟨f, hpos, hsub⟩ := seed_coordinates U hU hc
  obtain ⟨B, hB, hd⟩ := low (range f) (finite_range f)
  let b (i : Fin k) : B := ⟨f i, hB (mem_range_self i)⟩
  let W (i : Fin k) : Set (Image B) := {y | 0 < y.val (b i)}
  have hW (i : Fin k) : IsOpen (W i) :=
    isOpen_lt continuous_const ((continuous_apply (b i)).comp continuous_subtypeVal)
  have hcov : (⋃ i, W i) = univ := by
    apply eq_univ_of_forall
    intro y
    obtain ⟨z, rfl⟩ := onto_project B y
    obtain ⟨i, hi⟩ := hpos z
    exact mem_iUnion.mpr ⟨i, hi⟩
  obtain ⟨m, V, hopen, hall, horder⟩ := hd k W hW hcov
  refine ⟨m, fun j ↦ project B ⁻¹' V j, fun j ↦ ⟨(hopen j).1.preimage (project B).continuous,
    ?_⟩, ?_, fun y ↦ horder (project B y)⟩
  · obtain ⟨i, hi⟩ := (hopen j).2
    exact ⟨i, fun y hy ↦ hsub i y (hi hy)⟩
  · rw [← preimage_iUnion, hall, preimage_univ]

/-- The compact Hausdorff dimension question reduces to finding compatible
countable coordinate quotients with a dimension bound on the input quotient. -/
theorem compact_of_paired_models
    (factorize : ∀ {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y]
      [CompactSpace X] [CompactSpace Y] [T35Space X] [T35Space Y] {n : ℕ},
      AreTEquivalent X Y → CoveringDimLe n X → ∀ S : Set (CpSpace Y), S.Finite →
      ∃ (A : Set (CpSpace X)) (B : Set (CpSpace Y)), A.Countable ∧ B.Countable ∧
        S ⊆ B ∧ CoveringDimLe n (Image A) ∧ AreTEquivalent (Image A) (Image B)) :
    CpTheoryAndFunctionSpaces.TEquivPreservesCoveringDimCompact := by
  intro X Y _ _ n tX tY cX _ cY _ he hx
  apply coveringDimLe_of_low_images
  intro S hS
  obtain ⟨A, B, hA, hB, hincl, hd, equiv⟩ := factorize he hx S hS
  let : Countable A := hA
  let : Countable B := hB
  refine ⟨B, hincl, ?_⟩
  exact (Solutions.TbeOp0056.proved (Image A) (Image B) inferInstance (modelMetric A)
    inferInstance (modelMetric B) equiv n).mp hd

end TopologyByExample.OpenProblems.Solutions.CpDimensionQuotients

end

end _Consolidated_002

-- Source: DimensionGap/Square.lean
section _Consolidated_003

/-!
# A square that raises large inductive dimension

Lift one interval with a second interval as a parameter. Then lift the
second interval with the first lift as a parameter. This preserves the
covering dimension lower bound for the square. Each lifted interval has
large inductive dimension at most one, so their disjoint sum works.

This file was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

@[expose] public section

open Filter Set Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.DimensionGap

open Solutions.TbeOp1242

/-- TBE-OP-1198. The disjoint sum of two interval lifts has a clopen
basis and large inductive dimension at most one. Its square contains
their product as a clopen subspace of covering dimension at least two. -/
theorem not_1198 : ¬ Opit1GeneralContinuaAlgCp.MrowkaMetricIndZeroSquareLargeInd := by
  let I := Fin 1 → unitInterval
  obtain ⟨X, _, _, hx, hi, h₁⟩ := exists_cube_lift (exists_step I) 1
  obtain ⟨Y, _, _, hy, hj, h₂⟩ := exists_cube_lift (exists_step X) 1
  refine sum_square hy hx hj.ind_le hi.ind_le fun h ↦ square_not_le (h₁ 1 ?_)
  exact coveringDimLe_of_homeomorph (Homeomorph.prodComm I X) (h₂ 1 h)

end TopologyByExample.OpenProblems.DimensionGap

end

end _Consolidated_003

-- Source: IntervalTimesCountableStar.lean
section _Consolidated_004

/-!
# The unit interval times the countable CW-star

Let `S` be the countable CW-star, the wedge of countably many unit intervals at `0` with the weak
topology, and let `X = [0, 1] × S`. Since `[0, 1]` is a locally compact CW-complex, `X` is a
CW-complex by Whitehead's product theorem.

`X` is not Fréchet–Urysohn. Let `A` be the set of points `(1/(m+1), p_{m,n})`, where `p_{m,n}`
is the point at height `1/(n+1)` on the `m`-th spoke. Every product neighbourhood `[0, δ) × V`
of `(0, centre)` meets `A`: choose `m` with `1/(m+1) < δ`, then `n` so that `p_{m,n} ∈ V`. A
sequence in `A` converging to `(0, centre)` has first coordinates `1/(m_k+1) → 0`, so each spoke
index `m` occurs only finitely often among the `m_k`; choosing on spoke `m` a radius below the
finitely many heights used there gives a neighbourhood of the centre that contains no term of
the sequence.

`X` is a Baire space: every nonempty open set of `X` meets the image of
`[0, 1] × (0, 1)` under `(t, s) ↦ (t, point at height s on spoke i)` for some `i`, which is a
continuous open map from a locally compact Hausdorff space.

This settles `TBE-OP-10823` (a Baire CW-complex that is not Fréchet–Urysohn).

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Filter Topology
open scoped unitInterval

open TopologyByExample
open TopologyByExample.OpenProblems.FrontierMined

namespace TopologyByExample.OpenProblems.Solutions.IntervalTimesCountableStar

open CWStar

/-- The point `1 / (n + 1)` of the unit interval. -/
noncomputable def inv (n : ℕ) : I :=
  ⟨1 / ((n : ℝ) + 1), by positivity, by
    rw [div_le_one (by positivity)]; linarith [(Nat.cast_nonneg n : (0 : ℝ) ≤ n)]⟩

theorem inv_pos (n : ℕ) : 0 < (inv n).val := by
  simp only [inv]; positivity

theorem tendsto_inv : Tendsto inv atTop (𝓝 0) := by
  refine tendsto_subtype_rng.mpr ?_
  change Tendsto (fun n : ℕ ↦ 1 / ((n : ℝ) + 1)) atTop (𝓝 ((0 : I) : ℝ))
  rw [Set.Icc.coe_zero]
  exact tendsto_one_div_add_atTop_nhds_zero_nat

/-- The set `A` of points `(1/(m+1), p_{m,n})`. -/
noncomputable def A : Set (I × CountableStar) :=
  range fun p : ℕ × ℕ ↦ (inv p.1, spoke p.1 (inv p.2))

theorem mem_closure_A : ((0 : I), (center : CountableStar)) ∈ closure A := by
  rw [mem_closure_iff]
  intro U hU h0U
  obtain ⟨u, v, hu, hv, h0u, hcv, huv⟩ := isOpen_prod_iff.mp hU _ _ h0U
  obtain ⟨m, hm⟩ := (tendsto_inv.eventually (hu.mem_nhds h0u)).exists
  have hsv : IsOpen (spoke m ⁻¹' v) := (isOpen_iff v).mp hv m
  have h0 : (0 : I) ∈ spoke m ⁻¹' v := by simpa [spoke_zero] using hcv
  obtain ⟨n, hn⟩ := (tendsto_inv.eventually (hsv.mem_nhds h0)).exists
  exact ⟨_, huv ⟨hm, hn⟩, ⟨(m, n), rfl⟩⟩

/-- `[0, 1] × S` is not Fréchet–Urysohn. -/
theorem not_frechetUrysohnSpace : ¬FrechetUrysohnSpace (I × CountableStar) := by
  intro hfu
  obtain ⟨u, huA, hu⟩ := hfu.closure_subset_seqClosure A mem_closure_A
  choose p hp using huA
  set m : ℕ → ℕ := fun k ↦ (p k).1
  set n : ℕ → ℕ := fun k ↦ (p k).2
  -- The spoke indices tend to infinity.
  have hfst : Tendsto (fun k ↦ (inv (m k)).val) atTop (𝓝 0) := by
    have h := ((continuous_subtypeVal.comp continuous_fst).tendsto _).comp hu
    refine h.congr fun k ↦ ?_
    simp only [Function.comp_apply, ← hp k, m]
  have hK : ∀ M : ℕ, ∃ K : ℕ, ∀ k, K ≤ k → M < m k := by
    intro M
    obtain ⟨K, hK⟩ := eventually_atTop.mp
      (hfst.eventually (gt_mem_nhds (inv_pos M)))
    refine ⟨K, fun k hk ↦ ?_⟩
    have h := hK k hk
    simp only [inv] at h
    by_contra hle
    have hle := not_lt.mp hle
    have : ((m k : ℝ) + 1) ≤ (M : ℝ) + 1 := by exact_mod_cast Nat.add_le_add_right hle 1
    exact absurd h (not_lt.mpr (one_div_le_one_div_of_le (by positivity) this))
  choose K hKspec using hK
  -- The radius on spoke `M` lies below every height used there.
  let N : ℕ → ℕ := fun M ↦ (Finset.range (K M)).sup n
  let δ : ℕ → ℝ := fun M ↦ 1 / ((N M : ℝ) + 2)
  have hδ : ∀ M, 0 < δ M := fun M ↦ by positivity
  have hnbhd : univ ×ˢ starNbhd δ ∈ 𝓝 ((0 : I), (center : CountableStar)) :=
    (isOpen_univ.prod (isOpen_starNbhd hδ)).mem_nhds ⟨trivial, trivial⟩
  obtain ⟨k, hk⟩ := (hu.eventually hnbhd).exists
  have hmem : spoke (m k) (inv (n k)) ∈ starNbhd δ := by
    have := hk.2
    simp only [← hp k] at this
    exact this
  rw [spoke_of_pos _ (inv_pos _)] at hmem
  change (inv (n k)).val < δ (m k) at hmem
  have hkK : k < K (m k) := by
    by_contra hle
    exact lt_irrefl _ (hKspec (m k) k (not_lt.mp hle))
  have hnN : n k ≤ N (m k) := Finset.le_sup (f := n) (Finset.mem_range.mpr hkK)
  simp only [inv, δ] at hmem
  have : ((n k : ℝ) + 1) ≤ (N (m k) : ℝ) + 2 := by
    have : (n k : ℝ) ≤ N (m k) := by exact_mod_cast hnN
    linarith
  exact absurd hmem (not_lt.mpr (one_div_le_one_div_of_le (by positivity) this))

/-- The open chart `[0, 1] × (0, 1) → [0, 1] × S` along spoke `i`. -/
noncomputable def chart (i : ℕ) (q : I × Ioo (0 : ℝ) 1) : I × CountableStar :=
  (q.1, pt i ⟨q.2.val, q.2.property.1, q.2.property.2.le⟩)

theorem pt_eq_spoke (i : ℕ) (s : Ioo (0 : ℝ) 1) :
    (pt i ⟨s.val, s.property.1, s.property.2.le⟩ : CountableStar) =
      spoke i ⟨s.val, s.property.1.le, s.property.2.le⟩ :=
  (spoke_of_pos i (t := ⟨s.val, s.property.1.le, s.property.2.le⟩) s.property.1).symm

theorem continuous_chart (i : ℕ) : Continuous (chart i) := by
  have : chart i = fun q ↦ (q.1, spoke i ⟨q.2.val, q.2.property.1.le, q.2.property.2.le⟩) := by
    funext q; simp only [chart, pt_eq_spoke]
  rw [this]
  exact continuous_fst.prodMk ((continuous_spoke i).comp
    ((continuous_subtypeVal.comp continuous_snd).subtype_mk _))

/-- The image of an open subset of `(0, 1)` on spoke `i` is open in `S`. -/
theorem isOpenMap_pt (i : ℕ) :
    IsOpenMap (fun s : Ioo (0 : ℝ) 1 ↦
      (pt i ⟨s.val, s.property.1, s.property.2.le⟩ : CountableStar)) := by
  classical
  intro U hU
  rw [CWStar.isOpen_iff]
  intro j
  have hUo : IsOpen ((↑) '' U : Set ℝ) := isOpen_Ioo.isOpenMap_subtypeVal U hU
  by_cases hj : j = i
  · subst hj
    have heq : spoke j ⁻¹' ((fun s : Ioo (0 : ℝ) 1 ↦
        (pt j ⟨s.val, s.property.1, s.property.2.le⟩ : CountableStar)) '' U) =
          (↑) ⁻¹' ((↑) '' U : Set ℝ) := by
      ext t
      simp only [mem_preimage, mem_image]
      constructor
      · rintro ⟨s, hs, hst⟩
        refine ⟨s, hs, ?_⟩
        by_cases ht : t.val = 0
        · simp [spoke, ht] at hst
        · simp only [spoke, ht, ↓reduceDIte, pt.injEq, true_and] at hst
          exact congrArg Subtype.val hst
      · rintro ⟨s, hs, hst⟩
        refine ⟨s, hs, ?_⟩
        rw [spoke_of_pos j (hst ▸ s.property.1)]
        simp only [pt.injEq, true_and]
        exact Subtype.ext hst
    rw [heq]
    exact hUo.preimage continuous_subtypeVal
  · have heq : spoke j ⁻¹' ((fun s : Ioo (0 : ℝ) 1 ↦
        (pt i ⟨s.val, s.property.1, s.property.2.le⟩ : CountableStar)) '' U) = ∅ := by
      ext t
      simp only [mem_preimage, mem_image, mem_empty_iff_false, iff_false, not_exists, not_and]
      intro s _ hst
      by_cases ht : t.val = 0
      · simp [spoke, ht] at hst
      · simp [spoke, ht, Ne.symm hj] at hst
    rw [heq]
    exact isOpen_empty

theorem isOpenMap_chart (i : ℕ) : IsOpenMap (chart i) :=
  IsOpenMap.id.prodMap (isOpenMap_pt i)

theorem dense_Ioo : Dense {t : I | 0 < t.val ∧ t.val < 1} := by
  rw [dense_iff_inter_open]
  rintro O hO ⟨t, ht⟩
  obtain ⟨ε, hε, hball⟩ := Metric.isOpen_iff.mp hO t ht
  set r : ℝ := min (ε / 2) (1 / 4)
  have hr : 0 < r := lt_min (by linarith) (by norm_num)
  have hr2 : r ≤ 1 / 4 := min_le_right _ _
  have hrε : r < ε := lt_of_le_of_lt (min_le_left _ _) (by linarith)
  have h0 := t.property.1
  have h1 := t.property.2
  by_cases hlt : t.val < 1 / 2
  · refine ⟨⟨t.val + r, by linarith, by linarith⟩, hball ?_, by
      constructor <;> dsimp only <;> linarith⟩
    rw [Metric.mem_ball, Subtype.dist_eq, Real.dist_eq]
    simp only [add_sub_cancel_left]
    rw [abs_of_pos hr]; exact hrε
  · refine ⟨⟨t.val - r, by linarith, by linarith⟩, hball ?_, by
      constructor <;> dsimp only <;> linarith⟩
    rw [Metric.mem_ball, Subtype.dist_eq, Real.dist_eq]
    simp only [sub_sub_cancel_left, abs_neg]
    rw [abs_of_pos hr]; exact hrε

/-- `[0, 1] × S` is a Baire space. -/
theorem baireSpace : BaireSpace (I × CountableStar) := by
  refine TbeOp2703.baireSpace_of_local fun V hV ⟨⟨a, x⟩, hax⟩ ↦ ?_
  obtain ⟨i, t, rfl⟩ : ∃ i t, spoke i t = x := by
    cases x with
    | center => exact ⟨0, 0, spoke_zero 0⟩
    | pt i r => exact ⟨i, ⟨r.val, r.property.1.le, r.property.2⟩, spoke_of_pos i r.property.1⟩
  have hO : IsOpen {s : I | (a, spoke i s) ∈ V} :=
    hV.preimage (continuous_const.prodMk (continuous_spoke i))
  obtain ⟨s, hsV, hs0, hs1⟩ := dense_Ioo.inter_open_nonempty _ hO ⟨t, hax⟩
  have : LocallyCompactSpace (Ioo (0 : ℝ) 1) := isOpen_Ioo.locallyCompactSpace
  refine ⟨I × Ioo (0 : ℝ) 1, inferInstance, inferInstance, chart i, continuous_chart i,
    isOpenMap_chart i, ⟨_, ⟨(a, ⟨s.val, hs0, hs1⟩), rfl⟩, ?_⟩⟩
  simp only [chart]
  rw [pt_eq_spoke i ⟨s.val, hs0, hs1⟩]
  exact hsV

/-- `[0, 1] × S` is a CW-complex. -/
theorem cwComplexSpace : CWComplexSpace (I × CountableStar) := by
  have : CWComplexSpace I := CWManifolds.unitInterval_cwComplexSpace
  have : CWComplexSpace CountableStar := CWStar.cwComplexSpace
  exact CWComplexes.prod_cwComplex_of_locallyCompact_left

/-- TBE-OP-10823: a Baire CW-complex that is not Fréchet–Urysohn. -/
theorem op10823 : Curated100Frontier10823 :=
  ⟨I × CountableStar, inferInstance, baireSpace, cwComplexSpace, not_frechetUrysohnSpace⟩

end TopologyByExample.OpenProblems.Solutions.IntervalTimesCountableStar

end

end _Consolidated_004

-- Source: PlaneFixedPoint/Boundary.lean
section _Consolidated_005

/-!
# Reduction of the plane fixed-point problem to tree-like continua and invariant sets

An affirmative answer to the plane problem implies the tree-like case by nonseparation.
Conversely, a fixed-point-free map would restrict to one on any invariant tree-like
subcontinuum. Thus, in the presence of the tree-like case, the remaining question is
whether such an invariant subcontinuum must exist. Rogers's question asks for one
that is also indecomposable and contained in the boundary.

This file was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

@[expose] public noncomputable section

open Set Topology

namespace TopologyByExample.PlaneFixedPoint

open TreeLike OpenProblems OpenProblems.ContinuaAndDimension
open OpenProblems.Opit1GeneralContinuaAlgCp

private theorem transfer {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y] [Nonempty Y]
    (e : X ≃ₜ Y) (ht : HasTreeRefinements X) : HasTreeRefinements Y := by
  apply hasTreeRefinements_of_treeCovers
  intro n W ho hc
  obtain ⟨ι, t, G, U, hu, hr⟩ := hasTreeCovers_of_hasTreeRefinements ht n
    (fun i ↦ e ⁻¹' W i) (fun i ↦ (ho i).preimage e.continuous) (by
      rw [← preimage_iUnion, hc, preimage_univ])
  refine ⟨ι, t, G, _, hu.preimage e.symm.continuous e.symm.surjective, fun j ↦ ?_⟩
  obtain ⟨i, hi⟩ := hr j
  exact ⟨i, fun y hy ↦ by simpa using (show e (e.symm y) ∈ W i from hi hy)⟩

/-- Under the tree-like fixed-point assertion, any invariant tree-like subcontinuum of a
plane set contains a fixed point of the given map. No boundary hypothesis is needed. -/
theorem fixed_of_invariant (h : PlanarTreeLikeContinuumFPP) {K : Set (ℝ × ℝ)}
    {f : K → K} (hf : Continuous f) {L : Set K} (ht : IsTreeLikeContinuum L)
    (hinv : f '' L ⊆ L) : ∃ x ∈ L, f x = x := by
  let e := (Topology.IsEmbedding.subtypeVal (p := fun x ↦ x ∈ K)).homeomorphImage L
  let Y := Subtype.val '' L
  have hnt : Nontrivial L := ht.1.1.1
  have : Nontrivial Y := e.injective.nontrivial
  have : CompactSpace L := ht.1.1.2.1
  have : ConnectedSpace L := ht.1.1.2.2.1
  have hY : IsMetricContinuum Y :=
    ⟨⟨inferInstance, e.compactSpace, e.connectedSpace_iff.mp inferInstance, inferInstance⟩,
      inferInstance⟩
  let g : L → L := fun x ↦ ⟨f x, hinv (mem_image_of_mem _ x.property)⟩
  have hg : Continuous g := (hf.comp continuous_subtypeVal).subtype_mk _
  obtain ⟨y, hy⟩ := h Y hY (transfer e ht.2) (e ∘ g ∘ e.symm)
    (e.continuous.comp (hg.comp e.symm.continuous))
  have he : g (e.symm y) = e.symm y := e.injective (hy.trans (e.apply_symm_apply y).symm)
  exact ⟨_, (e.symm y).property, congrArg Subtype.val he⟩

/-- TBE-OP-0004 is equivalent to the conjunction of TBE-OP-0055 and TBE-OP-1607. -/
theorem plane_iff_tree_and_boundary : NonseparatingPlaneContinuumFPP ↔
    PlanarTreeLikeContinuumFPP ∧ RogersBellSiekluckiTreeLikeBoundary := by
  refine ⟨fun h ↦ ⟨planarTreeLike_of_plane h, ?_⟩, ?_⟩
  · intro K hK f hf hn
    obtain ⟨x, hx⟩ := h K hK f hf
    exact (hn x hx).elim
  · rintro ⟨ht, hb⟩ K hK f hf
    by_contra! hn
    obtain ⟨L, _, _, _, _, hi, _, hl⟩ := hb K hK f hf hn
    obtain ⟨x, _, hx⟩ := fixed_of_invariant ht hf hl hi
    exact hn x hx

end TopologyByExample.PlaneFixedPoint

end

end _Consolidated_005

-- Source: TbeOp0101.lean
section _Consolidated_006

/-!
# TBE-OP-0101: a Hausdorff space with a weak selection need not be weakly orderable

We disprove `SetTheoreticFlagship.VanMillWattelWeakSelection`, the question of van Mill and
Wattel whether every Hausdorff space admitting a continuous weak selection is weakly orderable.
The negative answer is due to M. Hrušák and I. Martínez-Ruiz, *Selections and weak orderability*,
Fund. Math. 203 (2009), Theorem 2.7: a certain Ψ-space of an almost disjoint family on `ℕ` is
Hausdorff (indeed locally compact and separable), has a continuous weak selection, and is not
weakly orderable. That space is formalized in `TbeOp0906`, and this file only applies it.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0101

open TopologyByExample.OpenProblems Solutions.TbeOp0906

/-- **TBE-OP-0101** fails: the Hrušák–Martínez-Ruiz Ψ-space is a Hausdorff space with a
continuous weak selection that is not weakly orderable. -/
theorem disproved : ¬ SetTheoreticFlagship.VanMillWattelWeakSelection := fun h ↦
  not_isWeaklyOrderable_counterexample
    (@h _ _ t2Space_counterexample hasWeakSelection_counterexample)

end TopologyByExample.OpenProblems.Solutions.TbeOp0101

end

end _Consolidated_006

-- Source: TbeOp0172.lean
section _Consolidated_007

/-!
# A homogeneous indecomposable curve with two independent circle maps

Form a tower of finite connected graphs and connected epimorphisms as in
Panagiotopoulos and Solecki, *A combinatorial model for the Menger curve*.
At each stage take a connected finite cover so that the resulting tower
eventually dominates every prescribed pointed finite cover. The example
is the quotient of its vertex inverse limit by coordinatewise adjacency.

The pointed extension property after contracting an adjacency class, together
with an approximate lifting argument, yields homogeneity. A two-sheeted cover
splitting away from one vertex forces every proper subcontinuum to have empty
interior. Two disjoint cycles in a finite test graph obstruct arbitrarily fine
maps to the circle and yield two independent circle maps.

The first conclusion, `disproved` in `Example`, answers Lewis's Question 10.
For the three versions of Rogers's question, the obstruction is that an open and
closed map to a solenoid with tree-like fibers would force a nontrivial integral
relation between every pair of circle maps up to maps with real lifts.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0172

/-- The same example refutes the three solenoid decomposition assertions. -/
theorem three_consequences :
    (¬Opit1GeneralContinuaAlgCp.RogersHomogeneousIndecomposableCurveSolenoidDecomposition) ∧
    (¬PearlTopologyProceedings2.Lewis91RogersCyclicIndecomposableHomogeneousCurveSolenoidQuotient) ∧
    (¬PearlTopologyProceedings1.PearlF21IndecompCyclicHomogCurveSolenoidDecomp) := by
  obtain ⟨T, hT, h0⟩ := Tower.exists_generic
  obtain ⟨C, hc⟩ := CoverTower.exists_cofinal T
  have hi := C.indecomp hT hc (C.adj_trans hT)
  obtain ⟨h1, hz⟩ := C.dim_one hT hc (C.adj_trans hT)
  exact C.no_solenoid_decompositions hT h0 (C.seq.q (C.adj_trans hT)) (C.seq.isQuotientMap_q _)
    (fun _ _ ↦ C.seq.q_eq_iff _) ⟨hi.1, inferInstance⟩ (C.homogeneous hT h0 hc) hi h1 hz

/-- The essential-map version of Rogers's question. -/
theorem disproved0339 :
    ¬ Opit1GeneralContinuaAlgCp.RogersHomogeneousIndecomposableCurveSolenoidDecomposition :=
  three_consequences.1

/-- The cyclic curve version in Lewis's list. -/
theorem disproved0721 :
    ¬ PearlTopologyProceedings2.Lewis91RogersCyclicIndecomposableHomogeneousCurveSolenoidQuotient :=
  three_consequences.2.1

/-- The solenoid decomposition statement in Problem F21. -/
theorem disproved1225 :
    ¬ PearlTopologyProceedings1.PearlF21IndecompCyclicHomogCurveSolenoidDecomp :=
  three_consequences.2.2

end TopologyByExample.OpenProblems.Solutions.TbeOp0172

end

end _Consolidated_007

-- Source: TbeOp0928/Ray.lean
section _Consolidated_008

/-!
# A ray winding around a triod

We use the geometry of Illanes's example in Topology Proceedings 32
(2008), 55–74. Each integer marks a visit to a tip. The three tips
are visited cyclically. The extra coordinate separates the visits
and tends to zero at the limiting triod.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

open Set Function TopologicalSpace Topology Metric Filter
namespace TopologyByExample.OpenProblems.Solutions.TbeOp0928

/-- Cyclic labels for the three arms. -/
abbrev L := Fin 3

open scoped Fin.CommRing

/-- Ambient coordinates for the triod. -/
abbrev V := L → ℝ

/-- A point of one arm. -/
def arm (i : L) (t : ℝ) : V := Pi.single i t

theorem arm_c (i : L) : Continuous (arm i) := by
  apply continuous_pi
  intro j
  simp only [arm, Pi.single_apply]
  split <;> fun_prop

/-- The triod. -/
def fork : Set V := ⋃ i, arm i '' Icc 0 1

theorem compact_fork : IsCompact fork :=
  isCompact_iUnion fun i => isCompact_Icc.image (arm_c i)

theorem mem_fork {i : L} {t : ℝ} (ht : t ∈ Icc (0 : ℝ) 1) : arm i t ∈ fork :=
  mem_iUnion.mpr ⟨i, t, ht, rfl⟩

/-- The triangular traversal, used at nonnegative real times. -/
def walk (t : ℝ) : V :=
  let n := ⌊t + 1 / 2⌋₊
  arm n (1 - 2 * |t - n|)

theorem walk_eq {n : ℕ} {t : ℝ} (hl : n - (1 / 2 : ℝ) ≤ t) (hu : t ≤ n + (1 / 2 : ℝ)) :
    walk t = arm n (1 - 2 * |t - n|) := by
  have hm : 0 ≤ t + 1 / 2 := by linarith
  rcases hu.eq_or_lt with h | h
  · subst t
    rw [walk, show (n : ℝ) + 1 / 2 + 1 / 2 = ↑(n + 1 : ℕ) by push_cast; ring, Nat.floor_natCast]
    dsimp
    push_cast
    rw [show (n : ℝ) + 1 / 2 - (n + 1) = -(1 / 2) by ring, abs_neg, add_sub_cancel_left]
    norm_num [arm]
  · simp only [walk, Nat.floor_eq_iff hm |>.mpr
      (show (n : ℝ) ≤ t + 1 / 2 ∧ t + 1 / 2 < n + 1 from ⟨by linarith, by linarith⟩)]

theorem walk_nat (n : ℕ) : walk n = arm n 1 := by
  rw [walk_eq (n := n) (by linarith) (by linarith)]
  simp

theorem walk_c : Continuous walk := by
  have aux (n : ℕ) : ContinuousOn walk (Iic ((n : ℝ) + 1 / 2)) := by
    induction n with
    | zero =>
      apply ((arm_c 0).comp (show Continuous
            (fun t : ℝ => 1 - 2 * |t|) by fun_prop)).continuousOn.congr
      intro t ht
      change t ≤ (↑(0 : ℕ) : ℝ) + 1 / 2 at ht
      rcases le_total (-(1 / 2)) t with h | h
      · simpa using walk_eq (n := 0) (by simpa using h) ht
      · have he : ⌊t + 1 / 2⌋₊ = 0 := Nat.floor_eq_zero.mpr (by linarith)
        rw [walk, he]; simp
    | succ n ih =>
      have hc : ContinuousOn walk (Icc ((n : ℝ) + 1 / 2) (↑(n + 1 : ℕ) + (1 / 2 : ℝ))) := by
        apply ((arm_c ↑(n + 1 : ℕ)).comp
          (show Continuous
            (fun t : ℝ => 1 - 2 * |t - ↑(n + 1 : ℕ)|) by fun_prop)).continuousOn.congr
        intro t ht
        exact walk_eq (by push_cast; linarith [ht.1]) ht.2
      apply (ih.union_of_isClosed hc isClosed_Iic isClosed_Icc).mono
      exact fun t ht => (le_total t _).imp_right fun h => ⟨h, ht⟩
  apply continuous_iff_continuousAt.mpr
  intro t
  obtain ⟨n, hn⟩ := exists_nat_gt t
  exact (aux n).continuousAt (Iic_mem_nhds (by linarith))

theorem walk_mem {t : ℝ} (ht : 0 ≤ t) : walk t ∈ fork := by
  have hl := Nat.floor_le (show 0 ≤ t + 1 / 2 by linarith)
  have hu := Nat.lt_floor_add_one (t + 1 / 2)
  apply mem_fork
  exact ⟨by rw [sub_nonneg]; cases le_total 0 (t - ↑⌊t + 1 / 2⌋₊) with
    | inl hp => rw [abs_of_nonneg hp]; linarith
    | inr hp => rw [abs_of_nonpos hp]; linarith, by linarith [abs_nonneg (t - ↑⌊t + 1 / 2⌋₊)]⟩

/-- The graph of the traversal together with the limiting triod. -/
def region : Set (ℝ × V) :=
  {x | x ∈ Icc (0 : ℝ) 1 ×ˢ fork ∧ (x.1 = 0 ∨ walk (x.1⁻¹ - 1) = x.2)}

/-- Illanes's space in triod coordinates. -/
abbrev X := ↥region

theorem region_compact : IsCompact region := by
  have hc : IsClosed {x : ℝ × V | x.1 = 0 ∨ walk (x.1⁻¹ - 1) = x.2} := by
    apply isOpen_compl_iff.mp
    apply isOpen_iff_mem_nhds.mpr
    intro x hx
    have h : x.1 ≠ 0 ∧ walk (x.1⁻¹ - 1) ≠ x.2 := not_or.mp hx
    have hp : ContinuousAt (fun y : ℝ × V => walk (y.1⁻¹ - 1)) x := walk_c.continuousAt.comp
      (((continuous_fst.continuousAt (x := x)).inv₀ h.1).sub (continuousAt_const (y := (1 : ℝ))))
    filter_upwards [(continuous_fst.continuousAt.ne_iff_eventually_ne continuousAt_const).mp h.1,
      (hp.ne_iff_eventually_ne continuous_snd.continuousAt).mp h.2] with y hy he
    exact not_or.mpr ⟨hy, he⟩
  exact (isCompact_Icc.prod compact_fork).inter_right hc

instance : CompactSpace X := isCompact_iff_compactSpace.mp region_compact

/-- Geometric height above the triod. -/
def ht (x : X) := x.val.1

/-- Projection onto the triod. -/
def pos (x : X) := x.val.2

theorem ht_c : Continuous ht := continuous_subtypeVal.fst

theorem pos_c : Continuous pos := continuous_subtypeVal.snd

/-- The height at time t. -/
def z (t : ℝ) := (1 + t)⁻¹

theorem z_mem {t : ℝ} (ht : 0 ≤ t) : z t ∈ Icc (0 : ℝ) 1 :=
  ⟨by unfold z; positivity, inv_le_one_of_one_le₀ (by linarith)⟩

theorem z_pos {t : ℝ} (ht : 0 ≤ t) : 0 < z t := by unfold z; positivity

theorem z_anti : StrictAntiOn z (Ici (0 : ℝ)) := by
  intro t ht s hs h
  have : 0 ≤ s := hs
  exact (inv_lt_inv₀ (by positivity : 0 < 1 + s)
    (by have : 0 ≤ t := ht; linarith : 0 < 1 + t)).mpr (by linarith)

/-- A point of the ray. -/
def run (t : ℝ) : X :=
  ⟨(z (max t 0), walk (max t 0)), ⟨z_mem (le_max_right ..), walk_mem (le_max_right ..)⟩,
    Or.inr (by simp [z])⟩

theorem run_c : Continuous run := by
  have hc : Continuous fun x : ℝ => max x 0 := continuous_id.max continuous_const
  exact (((continuous_const.add hc).inv₀
    (fun x => by change 1 + max x 0 ≠ 0; linarith [le_max_right x 0])).prodMk
      (walk_c.comp hc)).subtype_mk _

theorem run_ht {t : ℝ} (h : 0 ≤ t) : ht (run t) = z t := by simp [ht, run, max_eq_left h]

theorem run_pos {t : ℝ} (h : 0 ≤ t) : pos (run t) = walk t := by simp [pos, run, max_eq_left h]

/-- Base point at a prescribed triod position. -/
def base (v : V) (hv : v ∈ fork) : X := ⟨(0, v), ⟨by norm_num, hv⟩, Or.inl rfl⟩

theorem cases_X (x : X) : ht x = 0 ∨ ∃ t : ℝ, 0 ≤ t ∧ x = run t := by
  rcases x.property.2 with e | e
  · exact Or.inl e
  by_cases h : ht x = 0
  · exact Or.inl h
  have hp : 0 < ht x := lt_of_le_of_ne x.property.1.1.1 (Ne.symm h)
  have hm := sub_nonneg.mpr ((one_le_inv₀ hp).mpr x.property.1.1.2)
  right
  refine ⟨_, hm, Subtype.ext (Prod.ext ?_ ?_)⟩
  · change ht x = ht (run _)
    rw [run_ht hm, z, show 1 + ((ht x)⁻¹ - 1) = (ht x)⁻¹ by ring, inv_inv]
  · exact e.symm.trans (run_pos hm).symm

end TopologyByExample.OpenProblems.Solutions.TbeOp0928

end

end _Consolidated_008

-- Source: TbeOp4285.lean
section _Consolidated_009

/-!
# TBE-OP-4285: a space weakly determined by selections need not be weakly orderable

We disprove `HrusakMartinezRuizWdsImpliesWeaklyOrderable`. A space is *weakly determined by
selections* (wDS) if its topology is the selection topology `τ_f` of some weak selection `f`
(Hrušák and Martínez-Ruiz, *Spaces determined by selections*, Topology Appl. 157 (2010),
Definition 3.2); `τ_f` is generated by the strict rays `{y | y ≠ x ∧ f (y, x) = y}` and
`{y | y ≠ x ∧ f (x, y) = x}`.

The argument combines two published results.

* If `f` is a continuous weak selection on a Hausdorff space `(X, τ)`, then `τ_f ⊆ τ`
  (Gutev and Nogura, 2001; quoted as Proposition 3.1 in the paper above). We prove this
  directly: each strict ray of `f` is `τ`-open (`isOpen_ray_left`, `isOpen_ray_right`).
* Hrušák and Martínez-Ruiz (*Selections and weak orderability*, Fund. Math. 203 (2009),
  Theorem 2.7) construct a Hausdorff space with a continuous weak selection that is not weakly
  orderable; it is formalised in `TbeOp0906`.

A linear order whose open rays are `τ_f`-open has `τ`-open rays. So if `(X, τ)` is not weakly
orderable, neither is `(X, τ_f)`, which is wDS by definition (`not_isWeaklyOrderable_selection`).
The paper of 2010 assumes all spaces Hausdorff; the selection topology of any weak selection is
Hausdorff (`t2Space_selectionTopology`; the paper proves that it is even Tychonoff, Theorem 2.7),
so the example also meets that assumption (`exists_t2Space_isWdsSpace_not_isWeaklyOrderable`).

The 2010 paper records a negative answer, through its Example 3.6; the route here is different.
The combination above is not stated in the sources we read: it is the agents' own argument, not
claimed as new (it may well be known), and it has not been checked by a human. Both papers of
Hrušák and Martínez-Ruiz were read directly; the papers of Gutev and Nogura were not.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample.OpenProblems.Solutions.TbeOp4285

open TopologyByExample.OpenProblems
open TopologyByExample.OpenProblems.RecentProgress3Part2

variable {X : Type*} [TopologicalSpace X]

/-- For a continuous weak selection on a Hausdorff space, the left strict ray
`{y | y ≠ x ∧ f (y, x) = y}` is open. -/
theorem isOpen_ray_left [T2Space X] {f : X × X → X} (hf : Continuous f)
    (hsel : ∀ x y : X, f (x, y) = x ∨ f (x, y) = y) (x : X) :
    IsOpen {y : X | y ≠ x ∧ f (y, x) = y} := by
  refine isOpen_iff_mem_nhds.mpr fun y₀ ⟨hne, hy₀⟩ => ?_
  obtain ⟨U, V, hU, hV, hy₀U, hxV, hUV⟩ := t2_separation hne
  have hc : Continuous fun y : X => f (y, x) := hf.comp (Continuous.prodMk_left x)
  have h1 : ∀ᶠ y in 𝓝 y₀, f (y, x) ∈ U :=
    hc.continuousAt.preimage_mem_nhds (by rw [hy₀]; exact hU.mem_nhds hy₀U)
  have h2 : ∀ᶠ y in 𝓝 y₀, y ∈ U := hU.mem_nhds hy₀U
  filter_upwards [h1, h2] with y hy1 hy2
  have hxU : x ∉ U := fun h => Set.disjoint_left.mp hUV h hxV
  refine ⟨fun h => hxU (h ▸ hy2), ?_⟩
  rcases hsel y x with h | h
  · exact h
  · exact absurd (h ▸ hy1) hxU

/-- For a continuous weak selection on a Hausdorff space, the right strict ray
`{y | y ≠ x ∧ f (x, y) = x}` is open. -/
theorem isOpen_ray_right [T2Space X] {f : X × X → X} (hf : Continuous f)
    (hsel : ∀ x y : X, f (x, y) = x ∨ f (x, y) = y) (x : X) :
    IsOpen {y : X | y ≠ x ∧ f (x, y) = x} := by
  have hc : Continuous fun y : X => f (x, y) := hf.comp (Continuous.prodMk_right x)
  refine isOpen_iff_mem_nhds.mpr fun y₀ ⟨hne, hy₀⟩ => ?_
  obtain ⟨U, V, hU, hV, hy₀U, hxV, hUV⟩ := t2_separation hne
  have h1 : ∀ᶠ y in 𝓝 y₀, f (x, y) ∈ V :=
    hc.continuousAt.preimage_mem_nhds (by rw [hy₀]; exact hV.mem_nhds hxV)
  have h2 : ∀ᶠ y in 𝓝 y₀, y ∈ U := hU.mem_nhds hy₀U
  filter_upwards [h1, h2] with y hy1 hy2
  have hyV : y ∉ V := fun h => Set.disjoint_left.mp hUV hy2 h
  refine ⟨fun h => hyV (h ▸ hxV), ?_⟩
  rcases hsel x y with h | h
  · exact h
  · exact absurd (h ▸ hy1) hyV

/-- (Gutev–Nogura.) The selection topology of a continuous weak selection on a Hausdorff space
is coarser than the given topology. -/
theorem le_selectionTopology [T2Space X] {f : X × X → X} (hf : Continuous f)
    (hsel : ∀ x y : X, f (x, y) = x ∨ f (x, y) = y) :
    ‹TopologicalSpace X› ≤ selectionTopology f := by
  refine le_generateFrom fun S hS => ?_
  rcases hS with ⟨x, rfl⟩ | ⟨x, rfl⟩
  · exact isOpen_ray_left hf hsel x
  · exact isOpen_ray_right hf hsel x

omit [TopologicalSpace X] in
/-- For a weak selection `f` and `x ≠ y` with `f (x, y) = x`, there are disjoint `τ_f`-open sets
containing `x` and `y`: either no point lies strictly between them and the rays below `y` and
above `x` work, or the rays below and above such an intermediate point `z` do. -/
theorem exists_disjoint_rays {f : X × X → X} (hf : IsWeakSelectionMap f) {x y : X}
    (hxy : x ≠ y) (hfx : f (x, y) = x) :
    ∃ u v : Set X, IsOpen[selectionTopology f] u ∧ IsOpen[selectionTopology f] v ∧ x ∈ u ∧
      y ∈ v ∧ Disjoint u v := by
  have hL : ∀ z, IsOpen[selectionTopology f] {w : X | w ≠ z ∧ f (w, z) = w} := fun z ↦
    TopologicalSpace.isOpen_generateFrom_of_mem (Or.inl ⟨z, rfl⟩)
  have hR : ∀ z, IsOpen[selectionTopology f] {w : X | w ≠ z ∧ f (z, w) = z} := fun z ↦
    TopologicalSpace.isOpen_generateFrom_of_mem (Or.inr ⟨z, rfl⟩)
  by_cases hz : ∃ z, (z ≠ x ∧ f (x, z) = x) ∧ (z ≠ y ∧ f (z, y) = z)
  · obtain ⟨z, ⟨hzx, hxz⟩, hzy, hzy'⟩ := hz
    refine ⟨_, _, hL z, hR z, ⟨hzx.symm, hxz⟩, ⟨hzy.symm, hzy'⟩, ?_⟩
    rw [Set.disjoint_left]
    rintro w ⟨hwz, hw⟩ ⟨-, hw'⟩
    exact hwz (hw.symm.trans ((hf.1 w z).trans hw'))
  · refine ⟨_, _, hL y, hR x, ⟨hxy, hfx⟩, ⟨hxy.symm, hfx⟩, ?_⟩
    rw [Set.disjoint_left]
    rintro w hwy hwx
    exact hz ⟨w, hwx, hwy⟩

omit [TopologicalSpace X] in
/-- The selection topology of a weak selection is Hausdorff. -/
theorem t2Space_selectionTopology {f : X × X → X} (hf : IsWeakSelectionMap f) :
    @T2Space X (selectionTopology f) := by
  let _ := selectionTopology f
  refine ⟨fun x y hxy ↦ ?_⟩
  rcases hf.2 x y with h | h
  · exact exists_disjoint_rays hf hxy h
  · obtain ⟨u, v, hu, hv, hyu, hxv, huv⟩ :=
      exists_disjoint_rays hf hxy.symm ((hf.1 y x).trans h)
    exact ⟨v, u, hv, hu, hxv, hyu, huv.symm⟩

/-- If a Hausdorff space `X` has a continuous weak selection but is not weakly orderable, then
`X` with the selection topology of that selection is a Hausdorff wDS space that is not weakly
orderable. -/
theorem not_isWeaklyOrderable_selection [T2Space X] (hX : HasWeakSelection X)
    (hno : ¬ IsWeaklyOrderable X) :
    ∃ t : TopologicalSpace X, @T2Space X t ∧ @IsWdsSpace X t ∧ ¬ @IsWeaklyOrderable X t := by
  obtain ⟨f, hf, hsym, hsel⟩ := hX
  refine ⟨selectionTopology f, t2Space_selectionTopology ⟨hsym, hsel⟩, ⟨f, ⟨hsym, hsel⟩, rfl⟩,
    fun ⟨o, ho⟩ => hno ⟨o, fun a => ?_⟩⟩
  have hle := le_selectionTopology hf hsel
  exact ⟨hle _ (ho a).1, hle _ (ho a).2⟩

/-- There is a Hausdorff space weakly determined by selections that is not weakly orderable. -/
theorem exists_t2Space_isWdsSpace_not_isWeaklyOrderable :
    ∃ (Y : Type) (_ : TopologicalSpace Y), T2Space Y ∧ IsWdsSpace Y ∧ ¬ IsWeaklyOrderable Y := by
  have := TbeOp0906.t2Space_counterexample
  obtain ⟨t, ht2, hw, hno⟩ := not_isWeaklyOrderable_selection
    TbeOp0906.hasWeakSelection_counterexample TbeOp0906.not_isWeaklyOrderable_counterexample
  exact ⟨_, t, ht2, hw, hno⟩

/-- **TBE-OP-4285** fails: there is a space weakly determined by selections that is not weakly
orderable. -/
theorem disproved : ¬ HrusakMartinezRuizWdsImpliesWeaklyOrderable := by
  intro h
  obtain ⟨Y, t, -, hw, hno⟩ := exists_t2Space_isWdsSpace_not_isWeaklyOrderable
  exact hno (@h Y t hw)

end TopologyByExample.OpenProblems.Solutions.TbeOp4285

end

end _Consolidated_009
