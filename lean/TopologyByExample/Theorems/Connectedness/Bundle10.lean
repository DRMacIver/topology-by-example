/-
Copyright (c) 2026 David R. MacIver, Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver, Deklan Webster
-/
module

public import Mathlib.Analysis.Complex.ExponentialBounds
public import Mathlib.Analysis.Normed.Module.Normalize
public import Mathlib.Analysis.Real.Cardinality
public import Mathlib.SetTheory.Cardinal.Continuum
public import Mathlib.Topology.Compactness.Lindelof
public import Mathlib.Topology.Connected.LocallyConnected
public import Mathlib.Topology.Instances.Irrational
public import Mathlib.Topology.Order.SuccPred
public import TopologyByExample.Operators.ConsolidatedPart01
public import TopologyByExample.Operators.ConsolidatedPart03
public import TopologyByExample.Operators.ConsolidatedPart05
public import TopologyByExample.Operators.Sum
public import TopologyByExample.Spaces.CompactHausdorff.Bundle01
public import TopologyByExample.Spaces.Polish.Bundle06
public import TopologyByExample.Spaces.General.Bundle01
public import TopologyByExample.Spaces.CWManifoldLandmarks
public import TopologyByExample.Spaces.CWComplexes.Bundle03
public import TopologyByExample.Spaces.CWWedgeLandmarks
public import TopologyByExample.Spaces.Circle
public import TopologyByExample.Spaces.General.Bundle05
public import TopologyByExample.Spaces.RealAndMetric.Bundle03
public import TopologyByExample.Spaces.OrderAndOrdinal.Bundle08
public import TopologyByExample.Spaces.General.Bundle17
public import TopologyByExample.Spaces.OrderAndOrdinal.Bundle05
public import TopologyByExample.Spaces.General.Bundle06
public import TopologyByExample.Spaces.RealAndMetric.Bundle01
public import TopologyByExample.Spaces.CofiniteAndFilter.Bundle01
public import TopologyByExample.Spaces.RealAndMetric.Bundle04
public import TopologyByExample.Spaces.General.Bundle21
public import TopologyByExample.Spaces.General.Bundle07
public import TopologyByExample.Spaces.General.Bundle02
public import TopologyByExample.Spaces.SetTheoretic.Bundle02
public import TopologyByExample.Spaces.KTopology
public import TopologyByExample.Spaces.OrderAndOrdinal.Bundle03
public import TopologyByExample.Spaces.LongLine
public import TopologyByExample.Spaces.LongRay
public import TopologyByExample.Spaces.NiemytzkiPlane
public import TopologyByExample.Spaces.General.Bundle26
public import TopologyByExample.Spaces.General.Bundle20
public import TopologyByExample.Spaces.GroupsAndActions.Bundle06
public import TopologyByExample.Spaces.Polish.Bundle09
public import TopologyByExample.Spaces.OrderAndOrdinal.Bundle07
public import TopologyByExample.Spaces.General.Bundle12
public import TopologyByExample.Spaces.General.Bundle09
public import TopologyByExample.Spaces.General.Bundle03
public import TopologyByExample.Theorems.AlgebraicTopology.Bundle02
public import TopologyByExample.Theorems.CompactHausdorffProperties
public import TopologyByExample.Theorems.Compactness.Bundle07
public import TopologyByExample.Theorems.Connectedness.Bundle01
public import TopologyByExample.Theorems.Connectedness.Bundle03
public import TopologyByExample.Theorems.Connectedness.Bundle04
public import TopologyByExample.Theorems.Connectedness.Bundle08
public import TopologyByExample.Theorems.ConnectednessExtremes
public import TopologyByExample.Theorems.CountableChainCondition
public import TopologyByExample.Theorems.CountableDispersionSet
public import TopologyByExample.Theorems.DomainTheoryProperties
public import TopologyByExample.Theorems.General.Bundle07
public import TopologyByExample.Theorems.General.Bundle13
public import TopologyByExample.Theorems.General.Bundle15
public import TopologyByExample.Theorems.General.Bundle21
public import TopologyByExample.Theorems.GridProperties
public import TopologyByExample.Theorems.HomeomorphismGroups.Bundle01
public import TopologyByExample.Theorems.LocalHomotopy
import all TopologyByExample.Theorems.LocalHomotopy
public import TopologyByExample.Theorems.MetricAndDimension.Bundle06
import all TopologyByExample.Theorems.MetricAndDimension.Bundle06
public import TopologyByExample.Theorems.Polish.Bundle08
public import TopologyByExample.Theorems.Separation.Bundle04
public import TopologyByExample.Theorems.SetTheoretic.Bundle11

/-!
# `TopologyByExample.Theorems.Connectedness.Bundle10`

Consolidated from 17 module(s) to reduce build overhead.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/
-- Source: TopologyByExample.Theorems.ClopenExamples
section _Consolidated_001

/-!
# Clopen bases on ordered spaces and a countable dense homogeneous space

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample

/-- In a T₁ space with a single nonisolated point, its neighbourhoods are clopen. -/
theorem zeroDimensional_of_almostDiscrete {X : Type*} [TopologicalSpace X] [T1Space X]
    [AlmostDiscreteSpace X] : ZeroDimensionalSpace X := by
  obtain ⟨p, _, hi⟩ := AlmostDiscreteSpace.exists_not_isOpen_singleton (X := X)
  apply ZeroDimensionalSpace.of_isTopologicalBasis (u := {s : Set X | IsClopen s}) (fun _ h ↦ h)
  apply isTopologicalBasis_of_isOpen_of_nhds (fun s hs ↦ IsClopen.isOpen hs)
  intro x U hx ho
  by_cases h : x = p
  · subst x
    refine ⟨U, ⟨isOpen_compl_iff.mp ?_, ho⟩, hx, Subset.rfl⟩
    apply isOpen_iff_mem_nhds.mpr
    intro y hy
    have hne : y ≠ p := fun e ↦ hy (e.symm ▸ hx)
    exact Filter.mem_of_superset ((hi y hne).mem_nhds rfl) (singleton_subset_iff.mpr hy)
  · exact ⟨{x}, ⟨isClosed_singleton, hi x h⟩, rfl, singleton_subset_iff.mpr hx⟩

/-- A linear order with successors has a clopen basis of left-open intervals
with a right endpoint, together with the singleton minimum when it exists. -/
theorem zeroDimensional_of_succOrder (X : Type*) [LinearOrder X] [SuccOrder X]
    [TopologicalSpace X] [OrderTopology X] : ZeroDimensionalSpace X := by
  apply ZeroDimensionalSpace.of_isTopologicalBasis (u := {s : Set X | IsClopen s}) (fun _ h ↦ h)
  apply isTopologicalBasis_of_isOpen_of_nhds (fun s hs ↦ IsClopen.isOpen hs)
  intro x U hx ho
  by_cases h : IsMin x
  · exact ⟨{x}, ⟨isClosed_singleton, SuccOrder.isOpen_singleton_of_isMin h⟩,
      rfl, singleton_subset_iff.mpr hx⟩
  obtain ⟨y, hy, hu⟩ := exists_Ioc_subset_of_mem_nhds (ho.mem_nhds hx) (not_isMin_iff.mp h)
  refine ⟨Ioc y x, ?_, ⟨hy, le_rfl⟩, hu⟩
  rw [← Ioi_inter_Iic]
  exact (show IsClopen (Ioi y) from
    ⟨isOpen_compl_iff.mp (by simpa using (SuccOrder.isOpen_Iic (a := y))), isOpen_Ioi⟩).inter
    ⟨isClosed_Iic, SuccOrder.isOpen_Iic⟩

open OpenProblems.Solutions

/-- Countable-cofinality ordinals form a subspace of a well order. -/
theorem countableCofinality_zeroDimensional :
    ZeroDimensionalSpace OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace := by
  have : ZeroDimensionalSpace Ordinal.{0} := zeroDimensional_of_succOrder _
  have : ZeroDimensionalSpace CountableCofinalityOrdinals.Big :=
    zeroDimensionalSpace_of_isInducing IsInducing.subtypeVal
  exact zeroDimensionalSpace_of_isInducing CountableCofinalityOrdinals.homeomorph.isInducing

/-- The scale construction gives a subspace of Baire space. -/
theorem cdhMetric_zeroDimensional :
    ZeroDimensionalSpace OpenProblemLiteratureSpaces.FitzpatrickZhouCdhNonPolishMetric :=
  zeroDimensionalSpace_of_isInducing IsInducing.subtypeVal

/-- Only the top point of the lexicographic order is nonisolated. -/
theorem lexTop_almostDiscrete :
    AlmostDiscreteSpace OpenProblemFrontierSpaces.LexOmegaOneIntTop := by
  refine ⟨⊤, ?_, fun _ hx ↦ TbeOp4855.isOpen_singleton_of_ne_top hx⟩
  intro ht
  have : DiscreteTopology TbeOp4855.Space := by
    refine discreteTopology_iff_isOpen_singleton.mpr fun x ↦ ?_
    by_cases hx : x = ⊤
    · exact hx.symm ▸ ht
    exact TbeOp4855.isOpen_singleton_of_ne_top hx
  exact TbeOp4855.not_firstCountableTopology inferInstance

end TopologyByExample

end

end _Consolidated_001

-- Source: TopologyByExample.Theorems.CofiniteConnected
section _Consolidated_002

/-!
# Connectedness of the cofinite-point extension

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.CofinitePoint

variable {X : Type*} [TopologicalSpace X]

/-- A continuous real function agrees with its value at the new point
outside a countable set. -/
theorem countable_range (f : C(CofinitePoint X, ℝ)) : (range f).Countable := by
  have h := countable_compl_ker (((f.continuous.tendsto point).mono_left cofinite_le).le_comap)
  rw [ker_comap, ker_nhds] at h
  refine ((h.image f).insert (f point)).mono ?_
  rintro _ ⟨x, rfl⟩
  by_cases he : f x = f point
  · exact Or.inl he
  exact Or.inr ⟨x, he, rfl⟩

/-- On these extensions connectedness forces every real-valued continuous function
to be constant. -/
theorem stronglyConnected [PreconnectedSpace (CofinitePoint X)] :
    StronglyConnectedSpace (CofinitePoint X) where
  apply_eq_apply f x y :=
    (countable_range f).isTotallyDisconnected _ subset_rfl (isPreconnected_range f.continuous)
      (mem_range_self x) (mem_range_self y)

/-- The original space is dense when infinite. -/
theorem dense_base [Infinite X] : DenseRange (base : X → CofinitePoint X) := by
  intro x
  rw [mem_closure_iff]
  intro U ho hx
  obtain ⟨a, ha⟩ := trace_nonempty ho ⟨x, hx⟩
  exact ⟨base a, ha, mem_range_self _⟩

/-- Adding the point preserves connectedness for infinite spaces. -/
theorem preconnected [Infinite X] [PreconnectedSpace X] :
    PreconnectedSpace (CofinitePoint X) := by
  rw [preconnectedSpace_iff_univ, ← (dense_base (X := X)).closure_range]
  exact (isPreconnected_range openEmbedding.continuous).closure

/-- An isolated old point stays isolated. -/
theorem isolated [HasIsolatedPoint X] : HasIsolatedPoint (CofinitePoint X) := by
  obtain ⟨x, hx⟩ := HasIsolatedPoint.exists_isOpen_singleton (X := X)
  exact ⟨base x, by simpa using openEmbedding.isOpenMap _ hx⟩

/-- In the infinite case every isolated point comes from the old space. -/
theorem reflectIsolated [Infinite X] (h : HasIsolatedPoint (CofinitePoint X)) :
    HasIsolatedPoint X := by
  obtain ⟨x, hx⟩ := h.exists_isOpen_singleton
  obtain ⟨a, ha⟩ := trace_nonempty hx (singleton_nonempty x)
  rw [← show base a = x from ha] at hx
  exact ⟨a, by simpa [Set.preimage_singleton] using openEmbedding.continuous.isOpen_preimage _ hx⟩

/-- The singleton consisting of the extra point is closed. -/
theorem hasClosedPoint : HasClosedPoint (CofinitePoint X) :=
  ⟨point, isOpen_compl_iff.mp ⟨by
    rw [show base ⁻¹' ({point}ᶜ : Set (CofinitePoint X)) = univ by ext; simp]
    exact isOpen_univ, by simp⟩⟩

/-- The countable chain condition is unchanged. -/
theorem ccc_iff :
    (∀ S : Set (Set (CofinitePoint X)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) →
      S.PairwiseDisjoint id → S.Countable) ↔
    (∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id →
      S.Countable) := by
  refine ⟨ccc_of_isOpenEmbedding openEmbedding, fun h S hs hd ↦ ?_⟩
  have hc := countable_setOf_preimage_nonempty_of_ccc openEmbedding.continuous h
    (fun s h ↦ (hs s h).1) hd
  refine (hc.insert {point}).mono fun s h ↦ ?_
  by_cases hx : (base ⁻¹' s).Nonempty
  · exact Or.inr ⟨h, hx⟩
  left
  have eq (x : CofinitePoint X) (hxs : x ∈ s) : x = point := by
    cases x with
    | point => rfl
    | base x => exact (hx ⟨x, hxs⟩).elim
  obtain ⟨x, hxs⟩ := (hs _ h).2
  exact Subset.antisymm (fun x hx ↦ eq x hx) (singleton_subset_iff.mpr (eq x hxs ▸ hxs))

private theorem sep_of_range {A B : Type*} [TopologicalSpace A] [TopologicalSpace B]
    [SeparableSpace A] {f : A → B} (hf : Continuous f) (hs : (range f)ᶜ.Subsingleton) :
    SeparableSpace B := by
  apply isSeparable_univ_iff.mp
  rw [← union_compl_self (range f)]
  exact (isSeparable_range hf).union hs.countable.isSeparable

omit [TopologicalSpace X] in
private theorem small_complement : (range (base : X → CofinitePoint X))ᶜ.Subsingleton := by
  rintro (_ | x) hx (_ | y) hy <;> simp_all

/-- The countable dense set only needs one more point. -/
theorem separable_iff : SeparableSpace (CofinitePoint X) ↔ SeparableSpace X :=
  ⟨fun _ ↦ openEmbedding.separableSpace, fun _ ↦
    sep_of_range openEmbedding.continuous small_complement⟩

/-- Hereditary separability is unchanged. -/
theorem hereditarilySeparable_iff :
    HereditarilySeparableSpace (CofinitePoint X) ↔ HereditarilySeparableSpace X := by
  constructor
  · intro h
    refine ⟨fun S ↦ ?_⟩
    let f : S → CofinitePoint X := fun x ↦ base x.val
    have he : IsEmbedding f := openEmbedding.isEmbedding.comp IsEmbedding.subtypeVal
    have := h.out (range f)
    exact (Homeomorph.separableSpace_iff he.toHomeomorph).mpr inferInstance
  · intro h
    refine ⟨fun S ↦ ?_⟩
    let f : (base ⁻¹' S) → S := fun x ↦ ⟨base x.val, x.property⟩
    have := h.out (base ⁻¹' S)
    refine sep_of_range (f := f)
      ((openEmbedding.continuous.comp continuous_subtypeVal).subtype_mk _) ?_
    have mem (x : S) (hx : x ∈ (range f)ᶜ) : x.val ∈ (range base)ᶜ := by
      rintro ⟨a, ha⟩
      exact hx ⟨⟨a, show base a ∈ S by rw [ha]; exact x.property⟩, Subtype.ext ha⟩
    exact fun x hx y hy ↦ Subtype.ext (small_complement (mem x hx) (mem y hy))

/-- An arbitrary subspace consists of a subspace of the original space
and at most one extra point. -/
theorem hereditarilyLindelof_iff :
    HereditarilyLindelofSpace (CofinitePoint X) ↔ HereditarilyLindelofSpace X := by
  constructor
  · intro h
    exact ⟨fun S _ ↦ openEmbedding.isEmbedding.isLindelof_iff.mpr
      (HereditarilyLindelofSpace.isLindelof _)⟩
  intro h
  refine ⟨fun S _ ↦ ?_⟩
  have ht := (HereditarilyLindelofSpace.isLindelof (base ⁻¹' S)).image openEmbedding.continuous
  have he : S = base '' (base ⁻¹' S) ∪ (S ∩ {point}) := by
    ext x
    cases x <;> simp
  rw [he]
  exact ht.union ((finite_singleton _).subset inter_subset_right).isCompact.isLindelof

/-- With no isolated points in a T₁ space, no nonempty open set is finite.
Thus there is no clopen piece avoiding the new point. -/
theorem preconnected_of_no_isolated [T1Space X] (h : ¬ HasIsolatedPoint X) :
    PreconnectedSpace (CofinitePoint X) := by
  have empty (S : Set (CofinitePoint X)) (hs : IsClopen S) (hp : point ∉ S) : S = ∅ := by
    have hf : S.Finite := by simpa using hs.compl.isOpen.2 hp
    have : T1Space (CofinitePoint X) := t1Space_iff.mpr inferInstance
    apply eq_empty_iff_forall_notMem.mpr
    rintro (_ | x) hx
    · exact hp hx
    have ho := hs.isOpen.sdiff (hf.sdiff (t := {base x})).isClosed
    rw [sdiff_sdiff_right_self, inter_eq_self_of_subset_right (singleton_subset_iff.mpr hx)] at ho
    exact h ⟨x, by simpa [Set.preimage_singleton] using
      openEmbedding.continuous.isOpen_preimage _ ho⟩
  apply preconnectedSpace_iff_clopen.mpr
  intro S hs
  by_cases hp : point ∈ S
  · exact Or.inr (compl_empty_iff.mp (empty _ hs.compl (not_not.mpr hp)))
  exact Or.inl (empty S hs hp)

/-- Every injection of the naturals into the extension tends to its added point. -/
theorem tendsto_point {f : ℕ → CofinitePoint X} (hf : Function.Injective f) :
    Tendsto f atTop (𝓝 point) := by
  rw [← Nat.cofinite_eq_atTop]
  exact hf.tendsto_cofinite.mono_right cofinite_le

/-- The new point always admits injective sequences in the infinite case. -/
theorem hasSequence [Infinite X] : HasNontrivialConvergentSequence (CofinitePoint X) :=
  let e := Infinite.natEmbedding X
  let hi := (openEmbedding (X := X)).injective.comp e.injective
  ⟨base ∘ e, point, hi, tendsto_point hi⟩

private theorem point_seq {A : Set (CofinitePoint X)} (ha : point ∈ closure A) :
    point ∈ seqClosure A := by
  rcases A.finite_or_infinite with h | h
  · have he : A = ⋃ a ∈ A, ({a} : Set (CofinitePoint X)) := by ext; simp
    rw [he, h.closure_biUnion] at ha
    obtain ⟨x, hx⟩ := mem_iUnion.mp ha
    obtain ⟨hxA, hx⟩ := mem_iUnion.mp hx
    exact ⟨fun _ ↦ x, fun _ ↦ hxA, tendsto_const_nhds.mono_right
      (specializes_iff_mem_closure.mpr hx)⟩
  let e := h.natEmbedding A
  exact ⟨fun n ↦ (e n).val, fun n ↦ (e n).property,
    tendsto_point (Subtype.val_injective.comp e.injective)⟩

/-- Every closure point can be reached by a sequence exactly when this holds on the base. -/
theorem frechet_iff : FrechetUrysohnSpace (CofinitePoint X) ↔ FrechetUrysohnSpace X := by
  refine ⟨fun _ ↦ openEmbedding.isEmbedding.isInducing.frechetUrysohnSpace, fun _ ↦ ⟨?_⟩⟩
  rintro A (_ | x) hx
  · exact point_seq hx
  have ht : x ∈ closure (base ⁻¹' A) :=
    openEmbedding.isOpenMap.preimage_closure_subset_closure_preimage hx
  obtain ⟨u, hu, hlim⟩ := mem_closure_iff_seq_limit.mp ht
  exact ⟨base ∘ u, hu, (openEmbedding.continuous.tendsto x).comp hlim⟩

/-- Countable tightness is unchanged. -/
theorem tight_iff : CountablyTightSpace (CofinitePoint X) ↔ CountablyTightSpace X := by
  constructor
  · intro h
    refine ⟨fun A x hx ↦ ?_⟩
    rw [openEmbedding.isEmbedding.closure_eq_preimage_closure_image] at hx
    obtain ⟨C, hC, hc, hx⟩ := h.out _ _ hx
    refine ⟨base ⁻¹' C,
      (preimage_mono hC).trans (preimage_image_eq _ (openEmbedding (X := X)).injective).subset,
      hc.preimage (openEmbedding (X := X)).injective, ?_⟩
    exact openEmbedding.isOpenMap.preimage_closure_subset_closure_preimage hx
  intro h
  constructor
  rintro A (_ | x) hx
  · obtain ⟨u, hu, ht⟩ := point_seq hx
    exact ⟨range u, range_subset_iff.mpr hu, Set.countable_range _,
      mem_closure_of_tendsto ht (Eventually.of_forall fun n ↦ mem_range_self n)⟩
  obtain ⟨C, hC, hc, hx⟩ := h.out (base ⁻¹' A) x
    (openEmbedding.isOpenMap.preimage_closure_subset_closure_preimage hx)
  exact ⟨base '' C, image_subset_iff.mpr hC, hc.image _,
    image_closure_subset_closure_image openEmbedding.continuous ⟨x, hx, rfl⟩⟩

/-- The cofinite-point extension preserves and reflects sequentiality. -/
theorem sequential_iff : SequentialSpace (CofinitePoint X) ↔ SequentialSpace X := by
  constructor
  · intro h
    constructor
    intro A ha
    have hc : IsSeqClosed (insert point (base '' A)) := by
      intro u x hu hx
      cases x with
      | point => exact mem_insert _ _
      | base x =>
        obtain ⟨N, hN⟩ := eventually_atTop.1
          (hx.eventually (openEmbedding.isOpen_range.eventually_mem (mem_range_self x)))
        have step (n : ℕ) : ∃ a ∈ A, base a = u (n + N) := by
          rcases hu (n + N) with e | e
          · obtain ⟨y, hy⟩ := hN (n + N) (by omega)
            exact (show base y ≠ point by simp) (hy.trans e) |>.elim
          exact e
        choose v hv he using step
        have ht : Tendsto v atTop (𝓝 x) := by
          rw [openEmbedding.isEmbedding.isInducing.tendsto_nhds_iff]
          simpa only [Function.comp_def, he] using hx.comp (tendsto_add_atTop_nat N)
        exact Or.inr ⟨x, ha hv ht, rfl⟩
    have he : base ⁻¹' insert point (base '' A) = A := by
      ext x
      simp
    exact he ▸ hc.isClosed.preimage openEmbedding.continuous
  intro h
  constructor
  intro A ha
  rw [← closure_subset_iff_isClosed]
  rintro (_ | x) hx
  · obtain ⟨u, hu, ht⟩ := point_seq hx
    exact ha hu ht
  have hc := (ha.preimage openEmbedding.continuous.seqContinuous).isClosed
  exact hc.closure_subset (openEmbedding.isOpenMap.preimage_closure_subset_closure_preimage hx)

/-- The new point is isolated over a finite space. -/
theorem isolatedPoint_of_finite (h : Finite X) : HasIsolatedPoint (CofinitePoint X) := by
  have : Finite (CofinitePoint X) := finite_iff.mpr h
  refine ⟨point, ?_, fun _ ↦ Set.toFinite _⟩
  rw [show base ⁻¹' ({point} : Set (CofinitePoint X)) = ∅ by ext; simp]
  exact isOpen_empty

end TopologyByExample.CofinitePoint

end

end _Consolidated_002

-- Source: TopologyByExample.Theorems.ContinuumSequentialFanWeight
section _Consolidated_003

/-!
# The continuum sequential fan has weight greater than the continuum

The continuum sequential fan has one spine for each `f : ℕ → ℕ`. Given at most continuum many
open sets containing the vertex, enumerate them by the spines; the open set that, on the spine of
`f`, omits the first point that the `f`-th listed set contains beyond its finitely many gaps, is a
neighbourhood of the vertex containing none of the listed sets. So no base has at most continuum
many members.

This diagonal argument is standard; nothing here is claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Cardinal TopologicalSpace

namespace TopologyByExample.CoreProductTransfers

open TopologyByExample TopologyByExample.CoreProductTransfers
open TopologyByExample.CoreProductTransfers.ContinuumSequentialFan

/-- The continuum sequential fan does not have a base of at most continuum many open sets. -/
theorem continuumSequentialFan_not_weightAtMostContinuum :
    ¬ WeightAtMostContinuum ContinuumSequentialFan := by
  rintro ⟨⟨B, hB, hcard⟩⟩
  let Bv : Set (Set ContinuumSequentialFan) := {b | b ∈ B ∧ vertex ∈ b}
  have hBv : #Bv ≤ #(ℕ → ℕ) := by
    have h1 : #Bv ≤ #B := mk_le_mk_of_subset fun b hb ↦ hb.1
    have h2 : #(ℕ → ℕ) = 𝔠 := by
      rw [← power_def, mk_nat, aleph0_power_aleph0]
    exact h1.trans (hcard.trans h2.ge)
  obtain ⟨b₀, hb₀B, hvb₀, -⟩ := hB.mem_nhds_iff.1 (Filter.univ_mem (f := nhds vertex))
  have : Nonempty Bv := ⟨⟨b₀, hb₀B, hvb₀⟩⟩
  obtain ⟨i⟩ := hBv
  let e : (ℕ → ℕ) → Bv := Function.invFun i
  have he : Function.Surjective e := Function.invFun_surjective i.injective
  -- the gaps of the listed sets along their own spines
  let S : (ℕ → ℕ) → Set ℕ := fun f ↦ {n | pt f n ∉ (e f : Set ContinuumSequentialFan)}
  have hS : ∀ f, (S f).Finite := fun f ↦
    isOpen_iff.1 (hB.isOpen (e f).property.1) (e f).property.2 f
  let N : (ℕ → ℕ) → ℕ := fun f ↦ sSup (S f) + 1
  have hN : ∀ f, pt f (N f) ∈ (e f : Set ContinuumSequentialFan) := by
    intro f
    by_contra h
    have : sSup (S f) + 1 ≤ sSup (S f) := le_csSup (hS f).bddAbove h
    omega
  let U : Set ContinuumSequentialFan := {x | ∀ f n, x = pt f n → N f < n}
  have hvU : vertex ∈ U := fun f n h ↦ (vertex_ne_pt f n h).elim
  have hU : IsOpen U := by
    refine isOpen_iff.2 fun _ g ↦ (Set.finite_Iic (N g)).subset ?_
    intro n hn
    simp only [U, mem_ofPred_eq, not_forall, not_lt] at hn
    obtain ⟨f, m, hfm, hle⟩ := hn
    obtain ⟨rfl, rfl⟩ := pt_inj.1 hfm
    exact hle
  obtain ⟨b, hbB, hvb, hbU⟩ := hB.mem_nhds_iff.1 (hU.mem_nhds hvU)
  obtain ⟨f, hf⟩ := he ⟨b, hbB, hvb⟩
  have hmem : pt f (N f) ∈ b := by
    have := hN f
    rw [hf] at this
    exact this
  exact lt_irrefl _ (hbU hmem f (N f) rfl)

end TopologyByExample.CoreProductTransfers

end

end _Consolidated_003

-- Source: TopologyByExample.Theorems.DendriteArcAttachments
section _Consolidated_004

/-!
# Actual attachment of an interval to a dendrite

The carrier is the union of the horizontal copy of a space and the vertical
interval above its chosen attachment point, inside the product with the unit
interval. The first-coordinate map is an actual monotone retraction. Closed
one-point gluing proves that attaching an interval to a dendrite gives a dendrite.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
noncomputable section

open Set Topology TopologicalSpace unitInterval

namespace TopologyByExample.DendriteTheory.ArcAttachment

variable {X : Type*} [TopologicalSpace X] (p : X)

/-- The actual carrier of an interval attached at a prescribed point. -/
def carrier : Set (X × I) := {z | z.2 = 0 ∨ z.1 = p}

/-- The attached space has the topology induced from the product. -/
abbrev Space := carrier p

/-- Include the original space as the horizontal piece. -/
def base : C(X, Space p) :=
  ⟨fun x ↦ ⟨(x, 0), Or.inl rfl⟩, (continuous_id.prodMk continuous_const).subtype_mk _⟩

/-- Parametrize the newly attached interval. -/
def arm : C(I, Space p) :=
  ⟨fun t ↦ ⟨(p, t), Or.inr rfl⟩, (continuous_const.prodMk continuous_id).subtype_mk _⟩

/-- Retract the attachment onto the original space by the first coordinate. -/
def projection : C(Space p, X) := ⟨fun z ↦ z.val.1, continuous_fst.comp continuous_subtypeVal⟩

/-- The height coordinate of the attached interval. -/
def height : C(Space p, I) := ⟨fun z ↦ z.val.2, continuous_snd.comp continuous_subtypeVal⟩

/-- The original space is included injectively. -/
theorem injective_base : Function.Injective (base p) :=
  fun _ _ h ↦ congrArg (fun z : Space p ↦ z.val.1) h

/-- The new interval is included injectively. -/
theorem injective_arm : Function.Injective (arm p) :=
  fun _ _ h ↦ congrArg (fun z : Space p ↦ z.val.2) h

/-- The new interval begins at the prescribed point. -/
theorem arm_zero : arm p 0 = base p p := rfl

/-- The projection fixes the original copy pointwise. -/
theorem projection_base (x : X) : projection p (base p x) = x := rfl

/-- The projection collapses the whole new interval to its attachment point. -/
theorem projection_arm (t : I) : projection p (arm p t) = p := rfl

/-- The projection is onto. -/
theorem surjective_projection : Function.Surjective (projection p) :=
  fun x ↦ ⟨base p x, rfl⟩

/-- Every point belongs to the old copy or the new interval. -/
theorem range_base_union_range_arm : range (base p) ∪ range (arm p) = univ := by
  apply eq_univ_of_forall
  intro z
  rcases z.property with ht | hx
  · exact Or.inl ⟨z.val.1, Subtype.ext (Prod.ext rfl ht.symm)⟩
  · exact Or.inr ⟨z.val.2, Subtype.ext (Prod.ext hx.symm rfl)⟩

/-- The old copy and new interval meet only at the attachment point. -/
theorem range_base_inter_range_arm : range (base p) ∩ range (arm p) = {base p p} := by
  ext z
  constructor
  · rintro ⟨⟨x, rfl⟩, t, he⟩
    have hx : p = x := congrArg (fun z : Space p ↦ z.val.1) he
    rw [hx]
    exact mem_singleton _
  · rintro rfl
    exact ⟨mem_range_self p, 0, arm_zero p⟩

/-- The exceptional fibre is the actual new interval. -/
theorem projection_fiber_center : projection p ⁻¹' {p} = range (arm p) := by
  ext z
  constructor
  · intro hz
    exact ⟨z.val.2, Subtype.ext (Prod.ext hz.symm rfl)⟩
  · rintro ⟨t, rfl⟩
    rfl

/-- Every other fibre is the original single point. -/
theorem projection_fiber_other {x : X} (hx : x ≠ p) :
    projection p ⁻¹' {x} = {base p x} := by
  ext z
  constructor
  · intro hz
    have hz' : z.val.1 = x := hz
    have ht : z.val.2 = 0 := z.property.resolve_right (fun hp ↦ hx (hz'.symm.trans hp))
    exact mem_singleton_iff.mpr (Subtype.ext (Prod.ext hz' ht))
  · rintro rfl
    rfl

/-- The projection has connected fibres. -/
theorem hasConnectedFibers_projection : HasConnectedFibers (projection p) := by
  intro x
  by_cases hx : x = p
  · subst x
    rw [projection_fiber_center]
    exact isPreconnected_range (arm p).continuous
  · rw [projection_fiber_other p hx]
    exact isPreconnected_singleton

variable [T2Space X]

/-- The attachment carrier is closed in the product. -/
theorem isClosed_carrier : IsClosed (carrier p) :=
  (isClosed_eq continuous_snd continuous_const).union
    (isClosed_eq continuous_fst continuous_const)

instance [CompactSpace X] : CompactSpace (Space p) :=
  isCompact_iff_compactSpace.mp (isClosed_carrier p).isCompact

variable [CompactSpace X]

/-- The old copy is a closed embedded subspace. -/
theorem isClosedEmbedding_base : IsClosedEmbedding (base p) :=
  (base p).continuous.isClosedEmbedding (injective_base p)

omit [CompactSpace X] in
/-- The new interval is a closed embedded subspace. -/
theorem isClosedEmbedding_arm : IsClosedEmbedding (arm p) :=
  (arm p).continuous.isClosedEmbedding (injective_arm p)

instance [PreconnectedSpace X] : ConnectedSpace (Space p) := by
  have hc := (isPreconnected_range (base p).continuous).union (base p p)
    (mem_range_self p) (show base p p ∈ range (arm p) from ⟨0, arm_zero p⟩)
      (isPreconnected_range (arm p).continuous)
  rw [range_base_union_range_arm] at hc
  let : PreconnectedSpace (Space p) := ⟨hc⟩
  exact ⟨⟨base p p⟩⟩

/-- The finite disjoint union maps continuously and onto the attachment. -/
def coverMap : C(X ⊕ I, Space p) :=
  ⟨Sum.elim (base p) (arm p), continuous_sum_dom.mpr ⟨(base p).continuous, (arm p).continuous⟩⟩

omit [T2Space X] [CompactSpace X] in
/-- The disjoint-union cover map is surjective. -/
theorem surjective_coverMap : Function.Surjective (coverMap p) := by
  intro z
  have hz : z ∈ range (base p) ∪ range (arm p) := range_base_union_range_arm p ▸ mem_univ z
  rcases hz with ⟨x, hx⟩ | ⟨t, ht⟩
  · exact ⟨Sum.inl x, hx⟩
  · exact ⟨Sum.inr t, ht⟩

instance [LocallyConnectedSpace X] : LocallyConnectedSpace (Space p) := by
  let : LocallyPathConnectedSpace I := (convex_Icc (0 : ℝ) 1).locallyPathConnectedSpace
  exact locallyConnectedSpace_of_compact_surjective
    (coverMap p).continuous (surjective_coverMap p)

/-- Attaching an arc preserves hereditary unicoherence. -/
theorem hereditarilyUnicoherentSpace (hX : HereditarilyUnicoherentSpace X) :
    HereditarilyUnicoherentSpace (Space p) := by
  apply hereditarilyUnicoherentSpace_closed_cover (isClosedEmbedding_base p).isClosed_range
    (isClosedEmbedding_arm p).isClosed_range (range_base_union_range_arm p)
  · rw [range_base_inter_range_arm]
    exact subsingleton_singleton
  · intro S T hS hSc hT hTc hSA hTA
    exact isPreconnected_inter_in_closedEmbedding (isClosedEmbedding_base p) hX
      hS hSc hT hTc hSA hTA
  · have hI : HereditarilyUnicoherentSpace I := fun _ _ _ hS _ hT ↦
      (hS.ordConnected.inter hT.ordConnected).isPreconnected
    intro S T hS hSc hT hTc hSB hTB
    exact isPreconnected_inter_in_closedEmbedding (isClosedEmbedding_arm p) hI
      hS hSc hT hTc hSB hTB

omit [T2Space X] [CompactSpace X] in
/-- The actual interval attachment of a dendrite is a dendrite. -/
theorem dendriteSpace (hX : DendriteSpace X) : DendriteSpace (Space p) := by
  let : CompactSpace X := hX.1
  let : MetrizableSpace X := hX.2.1
  let : ConnectedSpace X := hX.2.2.1
  let : LocallyConnectedSpace X := hX.2.2.2.1
  exact ⟨inferInstance, inferInstance, inferInstance, inferInstance,
    (hereditarilyUnicoherentSpace p hX.2.2.2.2.hereditarilyUnicoherentSpace).noSimpleClosedCurve⟩

end TopologyByExample.DendriteTheory.ArcAttachment

namespace TopologyByExample.DendriteTheory.ArcAttachment

variable {X : Type*} [TopologicalSpace X] [T2Space X] [CompactSpace X] (p : X)

/-- A connected set projecting nontrivially contains the old copy of every projected point. -/
theorem base_projection_mem {S : Set (Space p)} (hS : IsPreconnected S)
    (hSn : ¬(projection p '' S).Subsingleton) {z : Space p} (hz : z ∈ S) :
    base p (projection p z) ∈ S := by
  by_cases ht : height p z = 0
  · have he : base p (projection p z) = z := Subtype.ext (Prod.ext rfl ht.symm)
    exact he ▸ hz
  · have hp : projection p z = p := z.property.resolve_left ht
    have hw : ∃ w ∈ S, projection p w ≠ p := by
      by_contra h
      push Not at h
      apply hSn
      rintro x ⟨u, hu, rfl⟩ y ⟨v, hv, rfl⟩
      exact (h u hu).trans (h v hv).symm
    obtain ⟨w, hwS, hwp⟩ := hw
    have hwt : height p w = 0 := w.property.resolve_right hwp
    have hwA : w ∈ range (base p) :=
      ⟨projection p w, Subtype.ext (Prod.ext rfl hwt.symm)⟩
    have hzB : z ∈ range (arm p) := ⟨height p z, Subtype.ext (Prod.ext hp.symm rfl)⟩
    obtain ⟨q, hqS, hq⟩ := nonempty_inter_closed_pieces
      (isClosedEmbedding_base p).isClosed_range (isClosedEmbedding_arm p).isClosed_range
      (range_base_union_range_arm p) hS ⟨w, hwS, hwA⟩ ⟨z, hz, hzB⟩
    rw [range_base_inter_range_arm] at hq
    rw [hp]
    exact mem_singleton_iff.mp hq ▸ hqS

end TopologyByExample.DendriteTheory.ArcAttachment

end
end

end _Consolidated_004

-- Source: TopologyByExample.Theorems.ArcAttachmentMaps
section _Consolidated_005

/-!
# Extending maps over an actual attached interval

A map on the old space and a path starting at its attachment point glue to
an actual continuous map on the attachment. If the old map and new arc are
injective and meet only at their common endpoint, the extension is injective.
The formulas retain both pieces exactly.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
noncomputable section

open Set Topology unitInterval

namespace TopologyByExample.DendriteTheory.ArcAttachment

variable {X Y : Type*} [TopologicalSpace X] [T2Space X] [CompactSpace X]
variable [TopologicalSpace Y] (p : X) (f : C(X, Y)) (g : C(I, Y))

/-- The piecewise extension before bundling its continuity. -/
def extensionFun (z : Space p) : Y :=
  if height p z = 0 then f (projection p z) else g (height p z)

omit [T2Space X] [CompactSpace X] in
/-- The piecewise extension retains the old map. -/
theorem extensionFun_base (x : X) : extensionFun p f g (base p x) = f x := by
  simp [extensionFun, height, base, projection]

omit [T2Space X] [CompactSpace X] in
/-- The piecewise extension retains the new path when its endpoint agrees. -/
theorem extensionFun_arm (he : g 0 = f p) (t : I) : extensionFun p f g (arm p t) = g t := by
  by_cases ht : t = 0
  · subst t
    simpa only [arm_zero, extensionFun_base] using he.symm
  · simp [extensionFun, height, arm, ht]

/-- Agreement at the attachment point makes the extension continuous. -/
theorem continuous_extensionFun (he : g 0 = f p) : Continuous (extensionFun p f g) := by
  have hbase : ContinuousOn (extensionFun p f g) (range (base p)) := by
    apply ((f.continuous.comp (projection p).continuous).continuousOn).congr
    rintro z ⟨x, rfl⟩
    exact extensionFun_base p f g x
  have harm : ContinuousOn (extensionFun p f g) (range (arm p)) := by
    apply ((g.continuous.comp (height p).continuous).continuousOn).congr
    rintro z ⟨t, rfl⟩
    exact extensionFun_arm p f g he t
  apply continuousOn_univ.mp
  rw [← range_base_union_range_arm p]
  exact hbase.union_of_isClosed harm (isClosedEmbedding_base p).isClosed_range
    (isClosedEmbedding_arm p).isClosed_range

/-- The actual continuous extension across the new interval. -/
def extend (he : g 0 = f p) : C(Space p, Y) :=
  ⟨extensionFun p f g, continuous_extensionFun p f g he⟩

/-- The continuous extension agrees exactly with the old map. -/
theorem extend_base (he : g 0 = f p) (x : X) : extend p f g he (base p x) = f x :=
  extensionFun_base p f g x

/-- The continuous extension agrees exactly with the new path. -/
theorem extend_arm (he : g 0 = f p) (t : I) : extend p f g he (arm p t) = g t :=
  extensionFun_arm p f g he t

/-- The range of the extension is exactly the union of its two prescribed ranges. -/
theorem range_extend (he : g 0 = f p) : range (extend p f g he) = range f ∪ range g := by
  ext y
  constructor
  · rintro ⟨z, rfl⟩
    have hz : z ∈ range (base p) ∪ range (arm p) := range_base_union_range_arm p ▸ mem_univ z
    rcases hz with ⟨x, rfl⟩ | ⟨t, rfl⟩
    · rw [extend_base]
      exact Or.inl (mem_range_self x)
    · rw [extend_arm]
      exact Or.inr (mem_range_self t)
  · rintro (⟨x, rfl⟩ | ⟨t, rfl⟩)
    · exact ⟨base p x, extend_base p f g he x⟩
    · exact ⟨arm p t, extend_arm p f g he t⟩

/-- Gluing an injective old map to a disjoint new arc gives an injective extension. -/
theorem injective_extend (he : g 0 = f p) (hf : Function.Injective f)
    (hg : Function.Injective g) (hinter : range f ∩ range g ⊆ {f p}) :
    Function.Injective (extend p f g he) := by
  have hcross (x : X) (t : I) (hxt : f x = g t) : base p x = arm p t := by
    have hxf : f x = f p := mem_singleton_iff.mp (hinter
      ⟨mem_range_self x, t, hxt.symm⟩)
    have hx : x = p := hf hxf
    have ht : t = 0 := hg (hxt.symm.trans (hxf.trans he.symm))
    rw [hx, ht, arm_zero]
  intro z w hzw
  have hz : z ∈ range (base p) ∪ range (arm p) := range_base_union_range_arm p ▸ mem_univ z
  have hw : w ∈ range (base p) ∪ range (arm p) := range_base_union_range_arm p ▸ mem_univ w
  rcases hz with ⟨x, rfl⟩ | ⟨t, rfl⟩
  · rcases hw with ⟨y, rfl⟩ | ⟨u, rfl⟩
    · rw [extend_base, extend_base] at hzw
      exact congrArg (base p) (hf hzw)
    · rw [extend_base, extend_arm] at hzw
      exact hcross x u hzw
  · rcases hw with ⟨y, rfl⟩ | ⟨u, rfl⟩
    · rw [extend_arm, extend_base] at hzw
      exact (hcross y t hzw.symm).symm
    · rw [extend_arm, extend_arm] at hzw
      exact congrArg (arm p) (hg hzw)

end TopologyByExample.DendriteTheory.ArcAttachment

end
end

end _Consolidated_005

-- Source: TopologyByExample.Theorems.ArcAttachmentPorts
section _Consolidated_006

/-!
# Retained countable ports on successive arc attachments

The compact linear cover of the old space extends by adding the new interval.
Its rational-coordinate points are enumerated by retaining the old ports at
even indices and placing the rational points of the new interval at odd
indices. The resulting ports meet every nondegenerate subcontinuum.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
noncomputable section

open Set Topology unitInterval

namespace TopologyByExample.DendriteTheory

/-- The rational points of the closed unit interval. -/
def rationalIntervalSet : Set I := (Subtype.val : I → ℝ) ⁻¹' range (fun q : ℚ ↦ (q : ℝ))

/-- Rational interval points form a countable set. -/
theorem countable_rationalIntervalSet : rationalIntervalSet.Countable :=
  (countable_range (fun q : ℚ ↦ (q : ℝ))).preimage Subtype.val_injective

/-- Zero is a rational interval point. -/
theorem zero_mem_rationalIntervalSet : (0 : I) ∈ rationalIntervalSet := ⟨0, by simp⟩

/-- A sequence enumerating precisely all rational interval points. -/
def rationalIntervalPort : ℕ → I :=
  (countable_rationalIntervalSet.exists_eq_range ⟨0, zero_mem_rationalIntervalSet⟩).choose

/-- The rational port sequence has the specified range. -/
theorem range_rationalIntervalPort : range rationalIntervalPort = rationalIntervalSet :=
  (countable_rationalIntervalSet.exists_eq_range ⟨0, zero_mem_rationalIntervalSet⟩).choose_spec.symm

namespace ArcAttachment

variable {X : Type*} [MetricSpace X] [CompactSpace X]
variable (D : CountableLinearCover X) (p : X)

/-- The horizontal lift of an old compact cover member. -/
def basePiece (n : ℕ) : Set (Space p) := {z | height p z = 0 ∧ projection p z ∈ D.piece n}

omit [CompactSpace X] in
/-- Each horizontal cover member is closed. -/
theorem isClosed_basePiece (n : ℕ) : IsClosed (basePiece D p n) :=
  (isClosed_eq (height p).continuous continuous_const).inter
    ((D.compact n).isClosed.preimage (projection p).continuous)

/-- The old coordinate is continuous on the lifted piece. -/
def baseCoordinate (n : ℕ) : C(basePiece D p n, ℝ) :=
  (D.coordinate n).comp
    ⟨fun z ↦ ⟨projection p z.val, z.property.2⟩,
      ((projection p).continuous.comp continuous_subtypeVal).subtype_mk _⟩

omit [CompactSpace X] in
/-- The lifted coordinate is injective. -/
theorem injective_baseCoordinate (n : ℕ) : Function.Injective (baseCoordinate D p n) := by
  intro z w he
  have hx := congrArg Subtype.val (D.injective n he)
  exact Subtype.ext (Subtype.ext (Prod.ext hx (z.property.1.trans w.property.1.symm)))

/-- An actual compact linear cover of the attached space. -/
def linearCover : CountableLinearCover (Space p) where
  piece
    | 0 => projection p ⁻¹' {p}
    | n + 1 => basePiece D p n
  compact
    | 0 => (isClosed_singleton.preimage (projection p).continuous).isCompact
    | n + 1 => (isClosed_basePiece D p n).isCompact
  covers z := by
    rcases z.property with ht | hx
    · obtain ⟨n, hn⟩ := D.covers z.val.1
      exact ⟨n + 1, ht, hn⟩
    · exact ⟨0, hx⟩
  coordinate
    | 0 => ⟨fun z ↦ (height p z.val : ℝ),
        continuous_subtypeVal.comp ((height p).continuous.comp continuous_subtypeVal)⟩
    | n + 1 => baseCoordinate D p n
  injective
    | 0 => by
      intro z w he
      exact Subtype.ext (Subtype.ext
        (Prod.ext (z.property.trans w.property.symm) (Subtype.ext he)))
    | n + 1 => injective_baseCoordinate D p n

/-- Retain the old ports and enumerate the new interval's rational points. -/
def nextPort (q : ℕ → X) (n : ℕ) : Space p :=
  if n % 2 = 0 then base p (q (n / 2)) else arm p (rationalIntervalPort (n / 2))

omit [CompactSpace X] in
/-- Even ports retain the old points exactly. -/
theorem nextPort_even (q : ℕ → X) (n : ℕ) : nextPort p q (2 * n) = base p (q n) := by
  have hm : 2 * n % 2 = 0 := by omega
  have hd : 2 * n / 2 = n := by omega
  simp only [nextPort, hm, hd, ↓reduceIte]

omit [CompactSpace X] in
/-- Odd ports enumerate the new interval's rational points. -/
theorem nextPort_odd (q : ℕ → X) (n : ℕ) :
    nextPort p q (2 * n + 1) = arm p (rationalIntervalPort n) := by
  have hm : (2 * n + 1) % 2 ≠ 0 := by omega
  have hd : (2 * n + 1) / 2 = n := by omega
  simp only [nextPort, hm, hd, ↓reduceIte]

/-- The new ports contain all rational-coordinate points of the new cover. -/
theorem rationalSet_subset_range_nextPort (q : ℕ → X)
    (hq : D.rationalSet ⊆ range q) : (linearCover D p).rationalSet ⊆ range (nextPort p q) := by
  intro z hz
  obtain ⟨n, y, hy, rfl⟩ := mem_iUnion.mp hz
  cases n with
  | zero =>
    have hrat : height p y.val ∈ rationalIntervalSet := hy
    obtain ⟨k, hk⟩ := range_rationalIntervalPort ▸ hrat
    refine ⟨2 * k + 1, ?_⟩
    rw [nextPort_odd, hk]
    exact Subtype.ext (Prod.ext y.property.symm rfl)
  | succ n =>
    have hrat : projection p y.val ∈ D.rationalSet := mem_iUnion.mpr
      ⟨n, ⟨projection p y.val, y.property.2⟩, hy, rfl⟩
    obtain ⟨k, hk⟩ := hq hrat
    refine ⟨2 * k, ?_⟩
    rw [nextPort_even, hk]
    exact Subtype.ext (Prod.ext rfl y.property.1.symm)

end ArcAttachment
end TopologyByExample.DendriteTheory

end
end

end _Consolidated_006

-- Source: TopologyByExample.Theorems.DendriteGateAttachments
section _Consolidated_007

/-!
# Identifying finite hull extensions with actual interval attachments

Adjoining a point outside a closed connected subset adds exactly the arc
from its first-point gate. The resulting union is homeomorphic to the actual
interval-attachment carrier. This homeomorphism fixes the old subset and
intertwines the first-point retraction with the coordinate projection.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
noncomputable section

open Set Topology unitInterval

namespace TopologyByExample.DendriteTheory

variable {X : Type*} [TopologicalSpace X] [T2Space X] [CompactSpace X]
variable [LocallyPathConnectedSpace X] [InjectivelyPathConnectedSpace X]
variable (hX : NoSimpleClosedCurve X) (K : Set X) (hK : IsClosed K) (hne : K.Nonempty)
variable (y : X) (hy : y ∉ K)

/-- The chosen first-point gate, regarded as a point of the old subset. -/
def gatePoint : K := ⟨gateMap K hK hne y, (gateMap_isGate hK hne y).1⟩

omit [T2Space X] [CompactSpace X] [LocallyPathConnectedSpace X] in
include hy in
/-- A point outside the target differs from its gate. -/
theorem gatePoint_ne : (gatePoint K hK hne y).val ≠ y := by
  intro he
  exact hy (he ▸ (gatePoint K hK hne y).property)

/-- An actual injective path along the newly added gate arc. -/
def gateArc : Path (gatePoint K hK hne y).val y :=
  (InjectivelyPathConnectedSpace.exists_injective_path _ _ (gatePoint_ne K hK hne y hy)).choose

omit [T2Space X] [CompactSpace X] [LocallyPathConnectedSpace X] in
/-- The new gate arc is injective. -/
theorem injective_gateArc : Function.Injective (gateArc K hK hne y hy) :=
  (InjectivelyPathConnectedSpace.exists_injective_path _ _ (gatePoint_ne K hK hne y hy)).choose_spec

omit [CompactSpace X] in
include hX in
/-- The path parametrizes exactly the intrinsic arc from the gate to the new point. -/
theorem range_gateArc : range (gateArc K hK hne y hy) = arcHull (gatePoint K hK hne y).val y :=
  range_eq_arcHull hX _ (injective_gateArc K hK hne y hy)

omit [CompactSpace X] in
include hX in
/-- The new arc meets the old connected target only at its gate. -/
theorem gateArc_inter_target : range (gateArc K hK hne y hy) ∩ K =
    {(gatePoint K hK hne y).val} := by
  rw [range_gateArc hX, arcHull_comm]
  exact (gateMap_isGate hK hne y).2

/-- Glue the old subset and its new gate arc into the original space. -/
def gateAttachmentMap : C(ArcAttachment.Space (gatePoint K hK hne y), X) := by
  let : CompactSpace K := isCompact_iff_compactSpace.mp hK.isCompact
  exact ArcAttachment.extend (gatePoint K hK hne y) ⟨Subtype.val, continuous_subtypeVal⟩
    (gateArc K hK hne y hy).toContinuousMap (gateArc K hK hne y hy).source

omit [LocallyPathConnectedSpace X] in
/-- The gate attachment map fixes the old subset exactly. -/
theorem gateAttachmentMap_base (x : K) :
    gateAttachmentMap K hK hne y hy (ArcAttachment.base (gatePoint K hK hne y) x) = x.val :=
  ArcAttachment.extensionFun_base _ _ _ _

omit [LocallyPathConnectedSpace X] in
/-- The gate attachment map follows its prescribed new arc. -/
theorem gateAttachmentMap_arm (t : I) :
    gateAttachmentMap K hK hne y hy (ArcAttachment.arm (gatePoint K hK hne y) t) =
      gateArc K hK hne y hy t :=
  ArcAttachment.extensionFun_arm _ _ _ (gateArc K hK hne y hy).source t

include hX in
/-- The old subset and its gate arc are embedded without new identifications. -/
theorem injective_gateAttachmentMap : Function.Injective (gateAttachmentMap K hK hne y hy) := by
  let : CompactSpace K := isCompact_iff_compactSpace.mp hK.isCompact
  apply ArcAttachment.injective_extend _ _ _ (gateArc K hK hne y hy).source Subtype.val_injective
    (injective_gateArc K hK hne y hy)
  change range (Subtype.val : K → X) ∩ range (gateArc K hK hne y hy) ⊆ _
  rw [Subtype.range_val, inter_comm, gateArc_inter_target hX]
  exact subset_rfl

/-- The actual enlarged continuum obtained by adding the gate arc. -/
def gateAttachmentCarrier : Set X := K ∪ arcHull (gatePoint K hK hne y).val y

include hX in
/-- The map's range is exactly the enlarged continuum. -/
theorem range_gateAttachmentMap : range (gateAttachmentMap K hK hne y hy) =
    gateAttachmentCarrier K hK hne y := by
  let : CompactSpace K := isCompact_iff_compactSpace.mp hK.isCompact
  rw [gateAttachmentMap, ArcAttachment.range_extend]
  change range (Subtype.val : K → X) ∪ range (gateArc K hK hne y hy) = _
  rw [Subtype.range_val, range_gateArc hX]
  rfl

/-- The actual homeomorphism from an interval attachment to the enlarged subcontinuum. -/
def gateAttachmentHomeomorph :
    ArcAttachment.Space (gatePoint K hK hne y) ≃ₜ gateAttachmentCarrier K hK hne y := by
  let : CompactSpace K := isCompact_iff_compactSpace.mp hK.isCompact
  exact ((gateAttachmentMap K hK hne y hy).continuous.isClosedEmbedding
    (injective_gateAttachmentMap hX K hK hne y hy)).isEmbedding.toHomeomorph.trans
      (Homeomorph.setCongr (range_gateAttachmentMap hX K hK hne y hy))

/-- The homeomorphism fixes the old subset pointwise in the ambient space. -/
theorem gateAttachmentHomeomorph_base (x : K) :
    (gateAttachmentHomeomorph hX K hK hne y hy
      (ArcAttachment.base (gatePoint K hK hne y) x)).val = x.val :=
  gateAttachmentMap_base K hK hne y hy x

/-- The new endpoint is sent to the adjoined point. -/
theorem gateAttachmentHomeomorph_tip :
    (gateAttachmentHomeomorph hX K hK hne y hy
      (ArcAttachment.arm (gatePoint K hK hne y) 1)).val = y := by
  change gateAttachmentMap K hK hne y hy (ArcAttachment.arm (gatePoint K hK hne y) 1) = y
  rw [gateAttachmentMap_arm]
  exact (gateArc K hK hne y hy).target

include hX in
/-- The first-point retraction corresponds exactly to the attachment projection. -/
theorem gateMap_gateAttachmentMap (hconn : IsPreconnected K)
    (z : ArcAttachment.Space (gatePoint K hK hne y)) :
    gateMap K hK hne (gateAttachmentMap K hK hne y hy z) =
      (ArcAttachment.projection (gatePoint K hK hne y) z).val := by
  have hz : z ∈ range (ArcAttachment.base (gatePoint K hK hne y)) ∪
      range (ArcAttachment.arm (gatePoint K hK hne y)) :=
    ArcAttachment.range_base_union_range_arm (gatePoint K hK hne y) ▸ mem_univ z
  rcases hz with ⟨x, rfl⟩ | ⟨t, rfl⟩
  · rw [gateAttachmentMap_base]
    exact gateMap_eq_self hX hK hne hconn x.property
  · rw [gateAttachmentMap_arm]
    apply gateMap_eq_of_gate hX hK hne hconn
    apply IsGate.of_mem_arcHull hX (gateMap_isGate hK hne y)
    change gateArc K hK hne y hy t ∈ arcHull y (gatePoint K hK hne y).val
    rw [← arcHull_comm (gatePoint K hK hne y).val y, ← range_gateArc hX]
    exact mem_range_self t

end TopologyByExample.DendriteTheory

end
end

end _Consolidated_007

-- Source: TopologyByExample.Theorems.DispersionSetOnlyMainClosures
section _Consolidated_008

/-!
# Countable dispersion set closures for standalone base spaces

This file settles `HasCountableDispersionSet` (or its negation) on standalone base spaces whose
only remaining unknown main property is `has-countable-dispersion-set`.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Function Cardinal
open scoped unitInterval

namespace TopologyByExample.Theorems.DispersionSetOnlyMainClosures

/-! ### Reusable general criteria -/

/-- A helper for countable preimages under a map injective on a set `s`. -/
private theorem countable_inter_preimage {X Y : Type*} {f : X → Y} {s : Set X} {t : Set Y}
    (ht : t.Countable) (hinj : InjOn f s) : (s ∩ f ⁻¹' t).Countable := by
  have : Countable t := ht.to_subtype
  let g : ↥(s ∩ f ⁻¹' t) → t := fun x ↦ ⟨f x.val, x.property.2⟩
  have hg : Injective g := fun a b hab ↦
    Subtype.ext (hinj a.property.1 b.property.1 (congrArg Subtype.val hab))
  exact countable_coe_iff.mp hg.countable

/-- The irrationals are totally disconnected in `ℝ`. -/
theorem isTotallyDisconnected_compl_rat :
    IsTotallyDisconnected (range ((↑) : ℚ → ℝ))ᶜ := by
  intro s hs hconn x hx y hy
  by_contra hxy
  rcases lt_or_gt_of_ne hxy with hlt | hlt
  · obtain ⟨q, hxq, hqy⟩ := exists_rat_btwn hlt
    exact hs (hconn.Icc_subset hx hy ⟨hxq.le, hqy.le⟩) ⟨q, rfl⟩
  · obtain ⟨q, hyq, hqx⟩ := exists_rat_btwn hlt
    exact hs (hconn.Icc_subset hy hx ⟨hyq.le, hqx.le⟩) ⟨q, rfl⟩

/-- The real line has a countable dispersion set (the rationals). -/
theorem hasCountableDispersionSet_real : HasCountableDispersionSet ℝ :=
  ⟨range ((↑) : ℚ → ℝ), countable_range _, isTotallyDisconnected_compl_rat⟩

/-- A continuous injection into a space with a countable dispersion set has a countable dispersion
set. -/
theorem hasCountableDispersionSet_of_continuous_injective {X Y : Type*}
    [TopologicalSpace X] [TopologicalSpace Y] {f : X → Y}
    (hf : Continuous f) (hinj : Injective f) (hY : HasCountableDispersionSet Y) :
    HasCountableDispersionSet X := by
  obtain ⟨D, hDc, hDt⟩ := hY.exists_set
  refine ⟨f ⁻¹' D, hDc.preimage hinj, ?_⟩
  intro s hs hconn x hx y hy
  have hsub : f '' s ⊆ Dᶜ := by
    rintro _ ⟨z, hz, rfl⟩
    exact hs hz
  exact hinj (hDt (f '' s) hsub (hconn.image f hf.continuousOn)
    (mem_image_of_mem f hx) (mem_image_of_mem f hy))

/-- A continuous map to a space with a countable dispersion set whose preimage of the dispersion
set is countable and whose fibers outside it are totally disconnected yields a countable dispersion
set. -/
theorem hasCountableDispersionSet_of_continuous_fibers {X Y : Type*}
    [TopologicalSpace X] [TopologicalSpace Y] {f : X → Y} (hf : Continuous f)
    {D₀ : Set Y} (hD₀t : IsTotallyDisconnected D₀ᶜ)
    (hpre : (f ⁻¹' D₀).Countable)
    (hfib : ∀ y ∈ D₀ᶜ, IsTotallyDisconnected (f ⁻¹' {y})) :
    HasCountableDispersionSet X := by
  refine ⟨f ⁻¹' D₀, hpre, ?_⟩
  intro s hs hconn x hx y hy
  have hsub : f '' s ⊆ D₀ᶜ := by
    rintro _ ⟨z, hz, rfl⟩
    exact hs hz
  have hfx : f x ∈ D₀ᶜ := hs hx
  have hs_fib : s ⊆ f ⁻¹' {f x} := fun z hz ↦
    hD₀t (f '' s) hsub (hconn.image f hf.continuousOn)
      (mem_image_of_mem f hz) (mem_image_of_mem f hx)
  exact hfib (f x) hfx s hs_fib hconn hx hy

/-- If removing a countable set leaves a subspace admitting a continuous injection into a totally
disconnected space, the space has a countable dispersion set. -/
theorem hasCountableDispersionSet_of_compl_continuous_injective {X Y : Type*}
    [TopologicalSpace X] [TopologicalSpace Y] [TotallyDisconnectedSpace Y]
    {D : Set X} (hDc : D.Countable) {f : ↥Dᶜ → Y}
    (hf : Continuous f) (hinj : Injective f) :
    HasCountableDispersionSet X := by
  refine ⟨D, hDc, ?_⟩
  intro s hs hconn x hx y hy
  let s' : Set ↥Dᶜ := ((↑) : ↥Dᶜ → X) ⁻¹' s
  have hconn' : IsPreconnected s' := by
    rw [← Topology.IsInducing.subtypeVal.isPreconnected_image]
    have himg : ((↑) : ↥Dᶜ → X) '' s' = s := by
      ext z
      exact ⟨by rintro ⟨w, hw, rfl⟩; exact hw, fun hz ↦ ⟨⟨z, hs hz⟩, hz, rfl⟩⟩
    rwa [himg]
  have hsub := TotallyDisconnectedSpace.isTotallyDisconnected_univ (α := Y)
    (f '' s') (subset_univ _) (hconn'.image f hf.continuousOn)
  have heq : f ⟨x, hs hx⟩ = f ⟨y, hs hy⟩ :=
    hsub (mem_image_of_mem f hx) (mem_image_of_mem f hy)
  exact congrArg Subtype.val (hinj heq)

/-- Every countable subset of `ℝ` is totally disconnected. -/
theorem isTotallyDisconnected_of_countable_real {S : Set ℝ} (hS : S.Countable) :
    IsTotallyDisconnected S := by
  intro s hs hconn x hx y hy
  by_contra hxy
  rcases lt_or_gt_of_ne hxy with hlt | hlt
  · have hsub : Icc x y ⊆ S := (hconn.Icc_subset hx hy).trans hs
    have hunc : ¬ (Icc x y).Countable := by
      intro hc
      have hle : #(Icc x y) ≤ aleph0 := Cardinal.mk_le_aleph0_iff.mpr hc.to_subtype
      rw [Cardinal.mk_Icc_real hlt] at hle
      exact (not_le_of_gt Cardinal.aleph0_lt_continuum) hle
    exact hunc (hS.mono hsub)
  · have hsub : Icc y x ⊆ S := (hconn.Icc_subset hy hx).trans hs
    have hunc : ¬ (Icc y x).Countable := by
      intro hc
      have hle : #(Icc y x) ≤ aleph0 := Cardinal.mk_le_aleph0_iff.mpr hc.to_subtype
      rw [Cardinal.mk_Icc_real hlt] at hle
      exact (not_le_of_gt Cardinal.aleph0_lt_continuum) hle
    exact hunc (hS.mono hsub)

/-- A space containing uncountably many pairwise disjoint nondegenerate preconnected subsets has no
countable dispersion set. -/
theorem not_hasCountableDispersionSet_of_disjoint_family {X ι : Type*}
    [TopologicalSpace X] [Uncountable ι] {S : ι → Set X}
    (hdisj : Pairwise (Disjoint on S))
    (hconn : ∀ i, IsPreconnected (S i))
    (hnt : ∀ i, (S i).Nontrivial) :
    ¬ HasCountableDispersionSet X := by
  rintro ⟨D, hDc, hDt⟩
  let hit : Set ι := {i | (S i ∩ D).Nonempty}
  have hhit : hit.Countable := by
    have : Countable D := hDc.to_subtype
    let pick : hit → D := fun i ↦ ⟨i.property.choose, i.property.choose_spec.2⟩
    have hpinj : Injective pick := by
      intro i j hij
      apply Subtype.ext
      by_contra hne
      have hi : (pick i : X) ∈ S i.val := i.property.choose_spec.1
      have hj : (pick j : X) ∈ S j.val := j.property.choose_spec.1
      rw [hij] at hi
      exact Set.disjoint_left.mp (hdisj hne) hi hj
    exact countable_coe_iff.mp hpinj.countable
  have hnotuniv : hit ≠ Set.univ := fun h ↦
    not_countable (α := ι) (by rwa [← countable_univ_iff, ← h])
  obtain ⟨i, hi⟩ := (ne_univ_iff_exists_notMem _).mp hnotuniv
  have hsub : S i ⊆ Dᶜ := fun x hx hxD ↦ hi ⟨x, hx, hxD⟩
  exact (hnt i).not_subsingleton (hDt (S i) hsub (hconn i))

/-- A family of continuous maps from a nontrivial preconnected space, indexed by an uncountable
type and jointly injective, rules out a countable dispersion set. -/
theorem not_hasCountableDispersionSet_of_family_maps {X ι T : Type*}
    [TopologicalSpace X] [Uncountable ι] [TopologicalSpace T] [PreconnectedSpace T] [Nontrivial T]
    (f : ι → T → X) (hf : ∀ i, Continuous (f i))
    (hinj : Injective (fun p : ι × T ↦ f p.1 p.2)) :
    ¬ HasCountableDispersionSet X := by
  refine not_hasCountableDispersionSet_of_disjoint_family (S := fun i ↦ range (f i)) ?_ ?_ ?_
  · intro i j hij
    refine Set.disjoint_left.mpr ?_
    rintro _ ⟨t₁, rfl⟩ ⟨t₂, ht⟩
    have hpair : ((i, t₁) : ι × T) = (j, t₂) := hinj ht.symm
    exact hij (congrArg Prod.fst hpair)
  · intro i
    exact isPreconnected_range (hf i)
  · intro i
    obtain ⟨t₁, t₂, hne⟩ := exists_pair_ne T
    refine ⟨f i t₁, mem_range_self _, f i t₂, mem_range_self _, fun heq ↦ ?_⟩
    have hpair : ((i, t₁) : ι × T) = (i, t₂) := hinj heq
    exact hne (congrArg Prod.snd hpair)

/-- In a preconnected linear order with the order topology, every open interval is preconnected. -/
private theorem isPreconnected_Ioo_of_preconnectedSpace {X : Type*}
    [LinearOrder X] [TopologicalSpace X] [OrderTopology X] [PreconnectedSpace X] (a b : X) :
    IsPreconnected (Ioo a b) := by
  intro U V hU hV hcov hU_ne hV_ne
  by_contra hdisj
  obtain ⟨x, hxI, hxU⟩ := hU_ne
  obtain ⟨y, hyI, hyV⟩ := hV_ne
  have hxy : x ≠ y := fun h ↦ hdisj ⟨x, hxI, hxU, h ▸ hyV⟩
  have hcase : ∀ {U' V' : Set X} {x' y' : X}, IsOpen U' → IsOpen V' → Ioo a b ⊆ U' ∪ V' →
      ¬ (Ioo a b ∩ (U' ∩ V')).Nonempty → x' ∈ Ioo a b → y' ∈ Ioo a b →
      x' ∈ U' → y' ∈ V' → x' < y' → False := by
    intro U' V' x' y' hU' hV' hcov' hdisj' hxI' hyI' hxU' hyV' hlt
    let A : Set X := Iio x' ∪ (Ioo a y' ∩ U')
    let B : Set X := Ioi y' ∪ (Ioo x' b ∩ V')
    have hA : IsOpen A := isOpen_Iio.union (isOpen_Ioo.inter hU')
    have hB : IsOpen B := isOpen_Ioi.union (isOpen_Ioo.inter hV')
    have hAB_cov : Set.univ ⊆ A ∪ B := by
      intro z _
      rcases lt_or_ge z x' with hzx | hxz
      · exact Or.inl (Or.inl hzx)
      · rcases lt_or_ge y' z with hyz | hzy
        · exact Or.inr (Or.inl hyz)
        · have hzI : z ∈ Ioo a b := ⟨hxI'.1.trans_le hxz, hzy.trans_lt hyI'.2⟩
          rcases lt_or_eq_of_le hxz with hxz' | rfl
          · rcases lt_or_eq_of_le hzy with hzy' | rfl
            · rcases hcov' hzI with hzU | hzV
              · exact Or.inl (Or.inr ⟨⟨hzI.1, hzy'⟩, hzU⟩)
              · exact Or.inr (Or.inr ⟨⟨hxz', hzI.2⟩, hzV⟩)
            · exact Or.inr (Or.inr ⟨⟨hlt, hyI'.2⟩, hyV'⟩)
          · exact Or.inl (Or.inr ⟨⟨hxI'.1, hlt⟩, hxU'⟩)
    obtain ⟨w, _, hwA, hwB⟩ := isPreconnected_univ A B hA hB hAB_cov
      ⟨x', trivial, Or.inr ⟨⟨hxI'.1, hlt⟩, hxU'⟩⟩
      ⟨y', trivial, Or.inr ⟨⟨hlt, hyI'.2⟩, hyV'⟩⟩
    rcases hwA with hwx | ⟨⟨haw, hwy⟩, hwU⟩
    · rcases hwB with hwy | ⟨⟨hxw, _⟩, _⟩
      · exact (hwx.trans hlt).not_gt hwy
      · exact hwx.not_gt hxw
    · rcases hwB with hyw | ⟨⟨_, hwb⟩, hwV⟩
      · exact hwy.not_gt hyw
      · exact hdisj' ⟨w, ⟨haw, hwb⟩, hwU, hwV⟩
  rcases lt_or_gt_of_ne hxy with hlt | hlt
  · exact hcase hU hV hcov hdisj hxI hyI hxU hyV hlt
  · exact hcase hV hU (by simpa [union_comm] using hcov)
      (by simpa [inter_comm] using hdisj) hyI hxI hyV hxU hlt

/-- Any non-separable connected densely ordered linear order with the order topology has no
countable dispersion set. -/
theorem not_hasCountableDispersionSet_of_linearOrder_not_separable {X : Type*}
    [LinearOrder X] [TopologicalSpace X] [OrderTopology X] [DenselyOrdered X]
    [PreconnectedSpace X] (hns : ¬ SeparableSpace X) :
    ¬ HasCountableDispersionSet X := by
  rintro ⟨D, hDc, hDt⟩
  have hnd : ¬ Dense D := fun hd ↦ hns ⟨⟨D, hDc, hd⟩⟩
  have hne : (closure D)ᶜ.Nonempty := by
    rw [ne_empty_iff_nonempty.symm]
    intro he
    apply hnd
    rw [dense_iff_closure_eq]
    exact compl_empty_iff.mp he
  obtain ⟨x, hx⟩ := hne
  have hopen : IsOpen (closure D)ᶜ := isClosed_closure.isOpen_compl
  have hnhds : (closure D)ᶜ ∈ 𝓝 x := hopen.mem_nhds hx
  have hntX : Nontrivial X := by
    by_contra h
    rw [not_nontrivial_iff_subsingleton] at h
    exact hns inferInstance
  -- Find a point `y ∈ (closure D)ᶜ` that is neither top nor bottom of `X`
  have hex_mid : ∃ y ∈ (closure D)ᶜ, (∃ u : X, u < y) ∧ (∃ v : X, y < v) := by
    by_cases h1 : (∃ u : X, u < x) ∧ (∃ v : X, x < v)
    · exact ⟨x, hx, h1.1, h1.2⟩
    · have hnot_sub : ¬ ((closure D)ᶜ ⊆ {x}) := by
        intro hsub
        have hopen_x : IsOpen ({x} : Set X) := by
          have heq : (closure D)ᶜ = {x} := Subset.antisymm hsub (singleton_subset_iff.mpr hx)
          exact heq ▸ hopen
        have hcl_x : IsClosed ({x} : Set X) := isClosed_singleton
        obtain ⟨z, hzx⟩ := exists_ne x
        have hconn := isPreconnected_univ ({x} : Set X) ({x}ᶜ : Set X) hopen_x hcl_x.isOpen_compl
          (by intro w _; exact em (w = x)) ⟨x, trivial, rfl⟩ ⟨z, trivial, hzx⟩
        obtain ⟨w, _, hw1, hw2⟩ := hconn
        exact hw2 hw1
      obtain ⟨x', hx', hx'ne⟩ := not_subset.mp hnot_sub
      by_cases h2 : (∃ u : X, u < x') ∧ (∃ v : X, x' < v)
      · exact ⟨x', hx', h2.1, h2.2⟩
      · have hnot_pair : ¬ ((closure D)ᶜ ⊆ {x, x'}) := by
          intro hsub
          have hpair_open : IsOpen ((closure D)ᶜ) := hopen
          have hpair_closed : IsClosed ((closure D)ᶜ) :=
            ((Set.toFinite ({x, x'} : Set X)).subset hsub).isClosed
          have hne_pair : ({x, x'} : Set X) ≠ Set.univ := by
            intro huniv
            have hlt_xx' : x < x' ∨ x' < x := lt_or_gt_of_ne (Ne.symm hx'ne)
            rcases hlt_xx' with hlt | hlt
            · obtain ⟨m, hm1, hm2⟩ := exists_between hlt
              have hm : m ∈ ({x, x'} : Set X) := huniv.symm ▸ trivial
              rcases hm with rfl | rfl <;> exact lt_irrefl _ (by assumption)
            · obtain ⟨m, hm1, hm2⟩ := exists_between hlt
              have hm : m ∈ ({x, x'} : Set X) := huniv.symm ▸ trivial
              rcases hm with rfl | rfl <;> exact lt_irrefl _ (by assumption)
          obtain ⟨z, hz⟩ := (ne_univ_iff_exists_notMem _).mp hne_pair
          have hz_cl : z ∈ closure D := by
            by_contra hz'
            exact hz (hsub hz')
          have hconn := isPreconnected_univ (closure D)ᶜ (closure D) hpair_open
            (compl_compl (closure D) ▸ hpair_closed.isOpen_compl)
            (fun w _ ↦ (em (w ∈ closure D)).symm)
            ⟨x, trivial, hx⟩ ⟨z, trivial, hz_cl⟩
          obtain ⟨w, _, hw1, hw2⟩ := hconn
          exact hw1 hw2
        obtain ⟨y, hy, hypair⟩ := not_subset.mp hnot_pair
        have hyx : y ≠ x := fun h ↦ hypair (Or.inl h)
        have hyx' : y ≠ x' := fun h ↦ hypair (Or.inr h)
        refine ⟨y, hy, ?_, ?_⟩
        · by_contra hbot
          push Not at hbot
          have hxy : y < x := lt_of_le_of_ne (hbot x) hyx
          have hx'y : y < x' := lt_of_le_of_ne (hbot x') hyx'
          rcases lt_or_gt_of_ne (Ne.symm hx'ne) with hxx' | hx'x
          · exact h1 ⟨⟨y, hxy⟩, ⟨x', hxx'⟩⟩
          · exact h2 ⟨⟨y, hx'y⟩, ⟨x, hx'x⟩⟩
        · by_contra htop
          push Not at htop
          have hxy : x < y := lt_of_le_of_ne (htop x) (Ne.symm hyx)
          have hx'y : x' < y := lt_of_le_of_ne (htop x') (Ne.symm hyx')
          rcases lt_or_gt_of_ne (Ne.symm hx'ne) with hxx' | hx'x
          · exact h2 ⟨⟨x, hxx'⟩, ⟨y, hx'y⟩⟩
          · exact h1 ⟨⟨x', hx'x⟩, ⟨y, hxy⟩⟩
  obtain ⟨y, hy, ⟨u, hu⟩, ⟨v, hv⟩⟩ := hex_mid
  obtain ⟨a, b, ⟨hay, hyb⟩, hsub⟩ :=
    (mem_nhds_iff_exists_Ioo_subset' ⟨u, hu⟩ ⟨v, hv⟩).mp (hopen.mem_nhds hy)
  have hab : a < b := hay.trans hyb
  have hIoo_sub : Ioo a b ⊆ Dᶜ := hsub.trans (compl_subset_compl.mpr subset_closure)
  obtain ⟨c, hac, hcb⟩ := exists_between hab
  obtain ⟨d, hcd, hdb⟩ := exists_between hcb
  exact hcd.ne (hDt (Ioo a b) hIoo_sub (isPreconnected_Ioo_of_preconnectedSpace a b)
    ⟨hac, hcb⟩ ⟨hac.trans hcd, hdb⟩)

/-! ### Group 1: Finer than `ℝ` (`HasCountableDispersionSet` = true) -/

/-- The K-topology has a countable dispersion set (the rationals). -/
theorem kTopology_hasCountableDispersionSet : HasCountableDispersionSet KTopology :=
  hasCountableDispersionSet_of_continuous_injective
    KTopology.continuous_toReal KTopology.toReal.injective hasCountableDispersionSet_real

/-- The deleted sequence of intervals topology has a countable dispersion set. -/
theorem deletedSequenceOfIntervals_hasCountableDispersionSet :
    HasCountableDispersionSet DeletedSequenceOfIntervals :=
  hasCountableDispersionSet_of_continuous_injective
    DeletedSequenceOfIntervals.continuous_toReal
    DeletedSequenceOfIntervals.toReal.injective
    hasCountableDispersionSet_real

/-- The indiscrete rational extension of `ℝ` has a countable dispersion set. -/
theorem indiscreteRationalExtension_hasCountableDispersionSet :
    HasCountableDispersionSet IndiscreteRationalExtension :=
  hasCountableDispersionSet_of_continuous_injective
    IndiscreteExtension.continuous_toReal
    IndiscreteExtension.toReal.injective
    hasCountableDispersionSet_real

/-- The indiscrete irrational extension of `ℝ` has a countable dispersion set. -/
theorem indiscreteIrrationalExtension_hasCountableDispersionSet :
    HasCountableDispersionSet IndiscreteIrrationalExtension :=
  hasCountableDispersionSet_of_continuous_injective
    IndiscreteExtension.continuous_toReal
    IndiscreteExtension.toReal.injective
    hasCountableDispersionSet_real

/-- The pointed rational extension of `ℝ` has a countable dispersion set. -/
theorem pointedRationalExtension_hasCountableDispersionSet :
    HasCountableDispersionSet PointedRationalExtension :=
  hasCountableDispersionSet_of_continuous_injective
    PointedExtension.continuous_toReal
    PointedExtension.toReal.injective
    hasCountableDispersionSet_real

/-- The pointed irrational extension of `ℝ` has a countable dispersion set. -/
theorem pointedIrrationalExtension_hasCountableDispersionSet :
    HasCountableDispersionSet PointedIrrationalExtension :=
  hasCountableDispersionSet_of_continuous_injective
    PointedExtension.continuous_toReal
    PointedExtension.toReal.injective
    hasCountableDispersionSet_real

/-- Tangora's connected space has a countable dispersion set. -/
theorem tangora_hasCountableDispersionSet : HasCountableDispersionSet Tangora :=
  hasCountableDispersionSet_of_continuous_injective
    Tangora.continuous_toReal Tangora.toReal.injective hasCountableDispersionSet_real

/-! ### Group 2: Non-separable connected densely ordered linear orders (`false`) -/

/-- The long ray has no countable dispersion set. -/
theorem longRay_not_hasCountableDispersionSet : ¬ HasCountableDispersionSet LongRay :=
  not_hasCountableDispersionSet_of_linearOrder_not_separable fun _ ↦
    LongRay.not_countableChainCondition countableChainCondition_of_separableSpace

/-- The open long ray has no countable dispersion set. -/
theorem openLongRay_not_hasCountableDispersionSet : ¬ HasCountableDispersionSet OpenLongRay :=
  not_hasCountableDispersionSet_of_linearOrder_not_separable fun _ ↦
    OpenLongRay.not_countableChainCondition countableChainCondition_of_separableSpace

/-- The long line has no countable dispersion set. -/
theorem longLine_not_hasCountableDispersionSet : ¬ HasCountableDispersionSet LongLine :=
  not_hasCountableDispersionSet_of_linearOrder_not_separable fun _ ↦
    LongLine.not_countableChainCondition countableChainCondition_of_separableSpace

/-- The lexicographic square has no countable dispersion set. -/
theorem lexicographicSquare_not_hasCountableDispersionSet :
    ¬ HasCountableDispersionSet LexicographicSquare :=
  not_hasCountableDispersionSet_of_linearOrder_not_separable LexicographicSquare.not_separableSpace

/-- The lexicographic Hilbert cube has no countable dispersion set. -/
theorem lexicographicHilbertCube_not_hasCountableDispersionSet :
    ¬ HasCountableDispersionSet LexicographicHilbertCube :=
  not_hasCountableDispersionSet_of_linearOrder_not_separable fun _ ↦
    LexicographicHilbertCube.not_countableChainCondition countableChainCondition_of_separableSpace

/-- A Suslin line has no countable dispersion set. -/
theorem suslinLine_not_hasCountableDispersionSet (h : SuslinLine.ExistsBinarySouslinTree) :
    ¬ HasCountableDispersionSet (SuslinLine.Space h) :=
  not_hasCountableDispersionSet_of_linearOrder_not_separable (SuslinLine.not_separableSpace h)

/-- A compact Suslin interval has no countable dispersion set. -/
theorem compactSuslinInterval_not_hasCountableDispersionSet
    (h : SuslinLine.ExistsBinarySouslinTree) :
    ¬ HasCountableDispersionSet (SuslinProductCone.Interval h) :=
  not_hasCountableDispersionSet_of_linearOrder_not_separable
    (SuslinProductCone.interval_not_separable h)

/-! ### Group 3: Uncountable pairwise disjoint families of arcs/circles (`false`) -/

/-- The Alexandroff square has no countable dispersion set. -/
theorem alexandroffSquare_not_hasCountableDispersionSet :
    ¬ HasCountableDispersionSet AlexandroffSquare := by
  refine not_hasCountableDispersionSet_of_family_maps (ι := I) (T := I)
    (fun x t ↦ AlexandroffSquare.mk x t)
    (fun x ↦ AlexandroffSquare.continuous_vertical x) ?_
  rintro ⟨x₁, t₁⟩ ⟨x₂, t₂⟩ h
  have h' := AlexandroffSquare.mk_inj.mp h
  exact Prod.ext h'.1 h'.2

/-- The butterfly space has no countable dispersion set. -/
theorem butterfly_not_hasCountableDispersionSet :
    ¬ HasCountableDispersionSet Butterfly := by
  refine not_hasCountableDispersionSet_of_family_maps (ι := ℝ) (T := I)
    (fun x t ↦ Butterfly.ofUpper ⟨(x, (t : ℝ) + 1), by linarith [t.property.1]⟩)
    (fun x ↦ Butterfly.continuous_ofUpper.comp
      ((continuous_const.prodMk (continuous_subtypeVal.add continuous_const)).subtype_mk
        fun t ↦ by dsimp; linarith [t.property.1])) ?_
  rintro ⟨x₁, t₁⟩ ⟨x₂, t₂⟩ h
  have hv := congrArg Butterfly.toPlane h
  simp only [Butterfly.ofUpper, Butterfly.ofPlane, Butterfly.toPlane] at hv
  have h1 : x₁ = x₂ := congrArg Prod.fst hv
  have h2 : max ((t₁ : ℝ) + 1) 0 = max ((t₂ : ℝ) + 1) 0 := congrArg Prod.snd hv
  rw [max_eq_left (by linarith [t₁.property.1]), max_eq_left (by linarith [t₂.property.1])] at h2
  exact Prod.ext h1 (Subtype.ext (by linarith))

/-- The compact uncountable star has no countable dispersion set. -/
theorem compactUncountableStar_not_hasCountableDispersionSet :
    ¬ HasCountableDispersionSet CompactUncountableStar := by
  refine not_hasCountableDispersionSet_of_family_maps (ι := ℝ) (T := I)
    (fun r t ↦ (OnePoint.some ((WithTopology.toTopology (t := ⊥) r : WithTopology ℝ ⊥),
      ⟨(t : ℝ) / 2, by linarith [t.property.1], by linarith [t.property.2]⟩) :
      CompactUncountableStar))
    (fun r ↦ OnePoint.continuous_coe.comp
      (continuous_const.prodMk
        ((continuous_subtypeVal.div_const 2).subtype_mk
          fun t ↦ ⟨by linarith [t.property.1], by linarith [t.property.2]⟩))) ?_
  rintro ⟨r₁, t₁⟩ ⟨r₂, t₂⟩ h
  have h' := OnePoint.coe_eq_coe.mp h
  have h1 : r₁ = r₂ := congrArg (fun p ↦ WithTopology.ofTopology p.1) h'
  have h2 : (t₁ : ℝ) / 2 = (t₂ : ℝ) / 2 := congrArg (fun p ↦ (p.2 : ℝ)) h'
  exact Prod.ext h1 (Subtype.ext (by linarith))

/-- The cone over the lexicographic square has no countable dispersion set. -/
theorem coneLexicographicSquare_not_hasCountableDispersionSet :
    ¬ HasCountableDispersionSet ConeLexicographicSquare := by
  have : Uncountable LexicographicSquare := by
    rw [← not_countable_iff]
    intro h
    exact LexicographicSquare.not_separableSpace inferInstance
  let half : I → OnePoint (Iio (1 : I)) := fun t ↦
    OnePoint.some ⟨⟨(t : ℝ) / 2, by linarith [t.property.1], by linarith [t.property.2]⟩,
      show ((t : ℝ) / 2 : ℝ) < 1 by linarith [t.property.2]⟩
  have hhalf : Continuous half :=
    OnePoint.continuous_coe.comp
      (((continuous_subtypeVal.div_const 2).subtype_mk
        fun t ↦ ⟨by linarith [t.property.1], by linarith [t.property.2]⟩).subtype_mk
        fun t ↦ show ((t : ℝ) / 2 : ℝ) < 1 by linarith [t.property.2])
  refine not_hasCountableDispersionSet_of_family_maps (ι := LexicographicSquare) (T := I)
    (fun x t ↦ ConeLexicographicSquare.ray x (half t))
    (fun x ↦ (ConeLexicographicSquare.continuous_ray x).comp hhalf) ?_
  rintro ⟨x₁, t₁⟩ ⟨x₂, t₂⟩ h
  have h' : (x₁, (⟨⟨(t₁ : ℝ) / 2, by linarith [t₁.property.1], by linarith [t₁.property.2]⟩,
      show ((t₁ : ℝ) / 2 : ℝ) < 1 by linarith [t₁.property.2]⟩ : Iio (1 : I))) =
    (x₂, ⟨⟨(t₂ : ℝ) / 2, by linarith [t₂.property.1], by linarith [t₂.property.2]⟩,
      show ((t₂ : ℝ) / 2 : ℝ) < 1 by linarith [t₂.property.2]⟩) :=
    OnePoint.coe_eq_coe.mp h
  have h1 : x₁ = x₂ := congrArg Prod.fst h'
  have h2 : (t₁ : ℝ) / 2 = (t₂ : ℝ) / 2 := congrArg (fun p ↦ ((p.2 : I) : ℝ)) h'
  exact Prod.ext h1 (Subtype.ext (by linarith))

/-- The continuum cube `[0, 1]^[0, 1]` has no countable dispersion set. -/
theorem continuumCube_not_hasCountableDispersionSet :
    ¬ HasCountableDispersionSet ContinuumCube := by
  refine not_hasCountableDispersionSet_of_family_maps (ι := I) (T := I)
    (fun a t x ↦ if x = 0 then a else t)
    (fun a ↦ continuous_pi fun x ↦ by split_ifs; exacts [continuous_const, continuous_id]) ?_
  rintro ⟨a₁, t₁⟩ ⟨a₂, t₂⟩ h
  have h0 : a₁ = a₂ := by simpa using congrFun h 0
  have h1 : t₁ = t₂ := by simpa using congrFun h 1
  exact Prod.ext h0 h1

/-- The deleted diameter topology has no countable dispersion set. -/
theorem deletedDiameter_not_hasCountableDispersionSet :
    ¬ HasCountableDispersionSet DeletedDiameter := by
  refine not_hasCountableDispersionSet_of_family_maps (ι := ℝ) (T := ℝ)
    (fun x t ↦ DeletedDiameter.ofPlane ((x, 0) + t • (0, 1)))
    (fun x ↦ DeletedDiameter.continuous_line (x, 0) (by norm_num : (0, (1 : ℝ)).2 ≠ 0)) ?_
  rintro ⟨x₁, t₁⟩ ⟨x₂, t₂⟩ h
  have hv := congrArg DeletedDiameter.toPlane h
  simp only [DeletedDiameter.toPlane, DeletedDiameter.ofPlane, DeletedDiscPlane.toPlane_ofPlane,
    Prod.smul_mk, smul_eq_mul, mul_zero, mul_one, Prod.mk_add_mk, add_zero, zero_add] at hv
  exact hv

/-- The deleted radius topology has no countable dispersion set. -/
theorem deletedRadius_not_hasCountableDispersionSet :
    ¬ HasCountableDispersionSet DeletedRadius := by
  refine not_hasCountableDispersionSet_of_family_maps (ι := ℝ) (T := ℝ)
    (fun x t ↦ DeletedRadius.ofPlane ((x, 0) + t • (0, 1)))
    (fun x ↦ DeletedRadius.continuous_line (x, 0) (by norm_num : (0, (1 : ℝ)).2 ≠ 0)) ?_
  rintro ⟨x₁, t₁⟩ ⟨x₂, t₂⟩ h
  have hv := congrArg DeletedRadius.toPlane h
  simp only [DeletedRadius.toPlane, DeletedRadius.ofPlane, DeletedDiscPlane.toPlane_ofPlane,
    Prod.smul_mk, smul_eq_mul, mul_zero, mul_one, Prod.mk_add_mk, add_zero, zero_add] at hv
  exact hv

/-- The double origin plane has no countable dispersion set. -/
theorem doubleOriginPlane_not_hasCountableDispersionSet :
    ¬ HasCountableDispersionSet DoubleOriginPlane := by
  refine not_hasCountableDispersionSet_of_family_maps (ι := ℝ) (T := I)
    (fun x t ↦ DoubleOriginPlane.away ⟨(x, (t : ℝ) + 1), by
      intro h; have := congrArg Prod.snd h; simp at this; linarith [t.property.1]⟩)
    (fun x ↦ DoubleOriginPlane.isOpenEmbedding_away.continuous.comp
      ((continuous_const.prodMk (continuous_subtypeVal.add continuous_const)).subtype_mk
        fun t ↦ by intro h; have := congrArg Prod.snd h; simp at this; linarith [t.property.1])) ?_
  rintro ⟨x₁, t₁⟩ ⟨x₂, t₂⟩ h
  have h' := DoubleOriginPlane.isOpenEmbedding_away.injective h
  have hv := congrArg Subtype.val h'
  have h1 : x₁ = x₂ := congrArg Prod.fst hv
  have h2 : (t₁ : ℝ) + 1 = (t₂ : ℝ) + 1 := congrArg Prod.snd hv
  exact Prod.ext h1 (Subtype.ext (by linarith))

/-- Filippov's blown-up disk has no countable dispersion set (it contains uncountably many
pairwise disjoint circles, one over each point of the Luzin set). -/
theorem filippovDisk_not_hasCountableDispersionSet (hCH : continuum.{0} = aleph 1) :
    ¬ HasCountableDispersionSet (FilippovDisk hCH) := by
  have : Uncountable (FilippovDiskConstructions.luzinSet hCH) := by
    rw [← not_countable_iff]
    exact FilippovDiskConstructions.luzinSet_not_countable hCH
  have : PreconnectedSpace FilippovDiskConstructions.S1 := by
    have hsurj : Surjective (fun θ : ℝ ↦ (⟨Complex.exp (θ * Complex.I), by
        simp [Complex.norm_exp_ofReal_mul_I]⟩ :
        FilippovDiskConstructions.S1)) := by
      rintro ⟨z, hz⟩
      rw [Metric.mem_sphere, dist_zero_right] at hz
      refine ⟨Complex.arg z, Subtype.ext ?_⟩
      simpa [hz] using Complex.norm_mul_exp_arg_mul_I z
    have hcont : Continuous (fun θ : ℝ ↦ (⟨Complex.exp (θ * Complex.I), by
        simp [Complex.norm_exp_ofReal_mul_I]⟩ :
        FilippovDiskConstructions.S1)) :=
      Continuous.subtype_mk (Complex.continuous_exp.comp
        (Complex.continuous_ofReal.mul continuous_const)) _
    exact ⟨hsurj.range_eq ▸ isPreconnected_range hcont⟩
  have : Nontrivial FilippovDiskConstructions.S1 :=
    ⟨⟨⟨1, by simp⟩, ⟨-1, by simp⟩, by intro h; have := congrArg Subtype.val h; norm_num at this⟩⟩
  refine not_hasCountableDispersionSet_of_family_maps
    (ι := FilippovDiskConstructions.luzinSet hCH) (T := FilippovDiskConstructions.S1)
    (fun p u ↦ FilippovDiskConstructions.liftOn
      (FilippovDiskConstructions.luzinSet_subset_ball hCH) p u)
    (fun p ↦ FilippovDiskConstructions.continuous_liftOn
      (FilippovDiskConstructions.luzinSet_subset_ball hCH) p) ?_
  rintro ⟨p₁, u₁⟩ ⟨p₂, u₂⟩ h
  have hp : (p₁ : ℂ) = p₂ := by
    have := congrArg (fun z ↦ (FilippovDiskConstructions.proj z : ℂ)) h
    simpa [FilippovDiskConstructions.proj, FilippovDiskConstructions.liftOn] using this
  have hp' : p₁ = p₂ := Subtype.ext hp
  subst hp'
  have hu : u₁ = u₂ := by
    have := congrArg (fun z ↦ z.val.2 p₁) h
    simpa [FilippovDiskConstructions.liftOn] using this
  exact Prod.ext rfl hu

/-- Eventually-zero real sequences have no countable dispersion set. -/
theorem finiteSupportSequences_not_hasCountableDispersionSet :
    ¬ HasCountableDispersionSet FiniteSupportSequences := by
  let f : ℝ → ℝ → FiniteSupportSequences := fun a t ↦
    ⟨fun n ↦ if n = 0 then a else if n = 1 then t else 0,
      ⟨2, fun n hn ↦ by
        have h0 : n ≠ 0 := by omega
        have h1 : n ≠ 1 := by omega
        simp [h0, h1]⟩⟩
  refine not_hasCountableDispersionSet_of_family_maps (ι := ℝ) (T := ℝ) f
    (fun a ↦ Continuous.subtype_mk (continuous_pi fun n ↦ by
      split_ifs
      · exact continuous_const
      · exact continuous_id
      · exact continuous_const) _) ?_
  rintro ⟨a₁, t₁⟩ ⟨a₂, t₂⟩ h
  have hv := congrArg Subtype.val h
  have h0 : a₁ = a₂ := by simpa [f] using congrFun hv 0
  have h1 : t₁ = t₂ := by simpa [f] using congrFun hv 1
  exact Prod.ext h0 h1

/-- The half-disc topology has no countable dispersion set. -/
theorem halfDisc_not_hasCountableDispersionSet :
    ¬ HasCountableDispersionSet HalfDisc := by
  refine not_hasCountableDispersionSet_of_family_maps (ι := ℝ) (T := I)
    (fun x t ↦ HalfDisc.ofPlane (x, (t : ℝ) + 1))
    (fun x ↦ (HalfDisc.continuous_ofPlane_vertical x).comp
      (continuous_subtypeVal.add continuous_const)) ?_
  rintro ⟨x₁, t₁⟩ ⟨x₂, t₂⟩ h
  have hv := congrArg HalfDisc.toPlane h
  simp only [HalfDisc.ofPlane, HalfDisc.toPlane] at hv
  have h1 : x₁ = x₂ := congrArg Prod.fst hv
  have h2 : max ((t₁ : ℝ) + 1) 0 = max ((t₂ : ℝ) + 1) 0 := congrArg Prod.snd hv
  rw [max_eq_left (by linarith [t₁.property.1]), max_eq_left (by linarith [t₂.property.1])] at h2
  exact Prod.ext h1 (Subtype.ext (by linarith))

/-- Helly space has no countable dispersion set. -/
theorem helly_not_hasCountableDispersionSet :
    ¬ HasCountableDispersionSet Helly.Space := by
  let ι := Ioo (0 : ℝ) (1 / 2)
  have : Uncountable ι := by
    rw [← not_countable_iff, ← Cardinal.mk_le_aleph0_iff,
      Cardinal.mk_Ioo_real (by norm_num : (0 : ℝ) < 1 / 2)]
    exact not_le_of_gt Cardinal.aleph0_lt_continuum
  let g (a : ι) (t : I) (x : I) : I :=
    if (x : ℝ) < 1 / 3 then 0
    else if (x : ℝ) < 2 / 3 then ⟨a.val, a.property.1.le, by linarith [a.property.2]⟩
    else ⟨1 / 2 + (t : ℝ) / 2, by linarith [t.property.1], by linarith [t.property.2]⟩
  have hmono : ∀ (a : ι) (t : I), Monotone (g a t) := by
    intro a t x y hxy
    have hxy' : (x : ℝ) ≤ y := hxy
    change (g a t x : ℝ) ≤ g a t y
    simp only [g]
    split_ifs <;> simp only [Set.Icc.coe_zero] <;>
      linarith [a.property.1, a.property.2, t.property.1, t.property.2]
  refine not_hasCountableDispersionSet_of_family_maps (ι := ι) (T := I)
    (fun a t ↦ ⟨g a t, hmono a t⟩)
    (fun a ↦ Continuous.subtype_mk (continuous_pi fun x ↦ by
      simp only [g]
      split_ifs
      · exact continuous_const
      · exact continuous_const
      · exact Continuous.subtype_mk
          (continuous_const.add (continuous_subtypeVal.div_const 2)) _) _) ?_
  rintro ⟨a₁, t₁⟩ ⟨a₂, t₂⟩ h
  have hv := congrArg Subtype.val h
  have hmid : (g a₁ t₁ ⟨1 / 2, by norm_num, by norm_num⟩ : ℝ) =
      g a₂ t₂ ⟨1 / 2, by norm_num, by norm_num⟩ :=
    congrArg Subtype.val (congrFun hv ⟨1 / 2, by norm_num, by norm_num⟩)
  have htop : (g a₁ t₁ 1 : ℝ) = g a₂ t₂ 1 :=
    congrArg Subtype.val (congrFun hv 1)
  have ha : a₁ = a₂ := by
    apply Subtype.ext
    simp only [g] at hmid
    norm_num at hmid
    exact hmid
  have ht : t₁ = t₂ := by
    apply Subtype.ext
    simp only [g, Set.Icc.coe_one] at htop
    norm_num at htop
    linarith
  exact Prod.ext ha ht

/-- The Niemytzki plane has no countable dispersion set. -/
theorem niemytzki_not_hasCountableDispersionSet :
    ¬ HasCountableDispersionSet Niemytzki := by
  refine not_hasCountableDispersionSet_of_family_maps (ι := ℝ) (T := I)
    (fun x t ↦ Niemytzki.ofPlane (x, (t : ℝ) + 1))
    (fun x ↦ (Niemytzki.continuous_ofPlane_vertical x).comp
      (continuous_subtypeVal.add continuous_const)) ?_
  rintro ⟨x₁, t₁⟩ ⟨x₂, t₂⟩ h
  have hv := congrArg Niemytzki.toPlane h
  simp only [Niemytzki.ofPlane, Niemytzki.toPlane] at hv
  have h1 : x₁ = x₂ := congrArg Prod.fst hv
  have h2 : max ((t₁ : ℝ) + 1) 0 = max ((t₂ : ℝ) + 1) 0 := congrArg Prod.snd hv
  rw [max_eq_left (by linarith [t₁.property.1]), max_eq_left (by linarith [t₂.property.1])] at h2
  exact Prod.ext h1 (Subtype.ext (by linarith))

/-- The radial metric space has no countable dispersion set. -/
theorem radialMetric_not_hasCountableDispersionSet :
    ¬ HasCountableDispersionSet RadialMetric := by
  let ι := Ioo (0 : ℝ) 1
  have : Uncountable ι := by
    rw [← not_countable_iff, ← Cardinal.mk_le_aleph0_iff,
      Cardinal.mk_Ioo_real (by norm_num : (0 : ℝ) < 1)]
    exact not_le_of_gt Cardinal.aleph0_lt_continuum
  let dir (θ : ι) : ℂ := Complex.exp (θ.val * Complex.I)
  have hcoll : ∀ θ : ι, RadialMetric.Coll (dir θ) ((2 : ℝ) * dir θ) := by
    intro θ
    simp [RadialMetric.Coll]
    ring
  refine not_hasCountableDispersionSet_of_family_maps (ι := ι) (T := I)
    (fun θ t ↦ RadialMetric.toRad (RadialMetric.seg (dir θ) ((2 : ℝ) * dir θ) (t : ℝ)))
    (fun θ ↦ (RadialMetric.continuous_seg (hcoll θ)).comp continuous_subtypeVal) ?_
  rintro ⟨θ₁, t₁⟩ ⟨θ₂, t₂⟩ h
  have hv : RadialMetric.seg (dir θ₁) ((2 : ℝ) * dir θ₁) (t₁ : ℝ) =
      RadialMetric.seg (dir θ₂) ((2 : ℝ) * dir θ₂) (t₂ : ℝ) :=
    RadialMetric.toRad.injective h
  have hseg : ∀ (θ : ι) (t : I),
      RadialMetric.seg (dir θ) ((2 : ℝ) * dir θ) (t : ℝ) = ((1 + (t : ℝ) : ℝ) : ℂ) * dir θ := by
    intro θ t
    simp only [RadialMetric.seg]
    push_cast
    ring
  rw [hseg, hseg] at hv
  have hnorm : ‖((1 + (t₁ : ℝ) : ℝ) : ℂ) * dir θ₁‖ = ‖((1 + (t₂ : ℝ) : ℝ) : ℂ) * dir θ₂‖ :=
    congrArg norm hv
  have hdir_norm : ∀ θ : ι, ‖dir θ‖ = 1 := fun θ ↦ by
    simp [dir, Complex.norm_exp_ofReal_mul_I]
  rw [norm_mul, norm_mul, hdir_norm, hdir_norm, mul_one, mul_one,
    Complex.norm_real, Complex.norm_real, Real.norm_eq_abs, Real.norm_eq_abs,
    abs_of_pos (by linarith [t₁.property.1]), abs_of_pos (by linarith [t₂.property.1])] at hnorm
  have ht : t₁ = t₂ := Subtype.ext (by linarith)
  subst ht
  have hpos : (((1 + (t₁ : ℝ) : ℝ) : ℂ)) ≠ 0 := by
    exact_mod_cast (show (1 + (t₁ : ℝ)) ≠ 0 by linarith [t₁.property.1])
  have hexp : Complex.exp (θ₁.val * Complex.I) = Complex.exp (θ₂.val * Complex.I) :=
    mul_left_cancel₀ hpos hv
  have hcos : Real.cos θ₁.val = Real.cos θ₂.val := by
    have := congrArg Complex.re hexp
    simpa [Complex.exp_ofReal_mul_I_re] using this
  have hθ : θ₁ = θ₂ := by
    apply Subtype.ext
    exact Real.injOn_cos
      ⟨θ₁.property.1.le, θ₁.property.2.le.trans (by linarith [Real.two_le_pi])⟩
      ⟨θ₂.property.1.le, θ₂.property.2.le.trans (by linarith [Real.two_le_pi])⟩ hcos
  exact Prod.ext hθ rfl

/-- The rigid compact comb attachment space has no countable dispersion set. -/
theorem rigidCompactCombAttachment_not_hasCountableDispersionSet :
    ¬ HasCountableDispersionSet Spaces.RigidCompactCombAttachment.Space := by
  let f : I → I → Spaces.RigidCompactCombAttachment.Space := fun x t ↦
    RigidAttachment.baseIncl (d := Spaces.RigidCompactCombAttachment.combProdDenseSeq)
      (⟨((x : ℝ), 0), Or.inl ⟨x.property, rfl⟩⟩, t)
  refine not_hasCountableDispersionSet_of_family_maps (ι := I) (T := I) f
    (fun x ↦ Continuous.subtype_mk
      ((continuous_const.prodMk continuous_id).prodMk continuous_const) _) ?_
  rintro ⟨x₁, t₁⟩ ⟨x₂, t₂⟩ h
  have h' := congrArg RigidAttachment.baseRetract h
  simp only [f, RigidAttachment.baseRetract_baseIncl] at h'
  have h1 : x₁ = x₂ := Subtype.ext (congrArg (fun p ↦ p.1.val.1) h')
  have h2 : t₁ = t₂ := congrArg Prod.snd h'
  exact Prod.ext h1 h2

/-- The simplified Arens square has no countable dispersion set. -/
theorem simplifiedArensSquare_not_hasCountableDispersionSet :
    ¬ HasCountableDispersionSet SimplifiedArensSquare := by
  let ι := Ioo (0 : ℝ) 1
  have : Uncountable ι := by
    rw [← not_countable_iff, ← Cardinal.mk_le_aleph0_iff,
      Cardinal.mk_Ioo_real (by norm_num : (0 : ℝ) < 1)]
    exact not_le_of_gt Cardinal.aleph0_lt_continuum
  let g (x : ι) (t : I) : ℝ × ℝ := (x.val, ((t : ℝ) + 1) / 4)
  have hg_mem : ∀ x t, g x t ∈ simplifiedArensSet := fun x t ↦ by
    have ht0 : (0 : ℝ) ≤ t := unitInterval.nonneg t
    have ht1 : (t : ℝ) ≤ 1 := unitInterval.le_one t
    exact Or.inr (Or.inr ⟨x.property.1, x.property.2,
      by dsimp [g]; linarith, by dsimp [g]; linarith⟩)
  refine not_hasCountableDispersionSet_of_family_maps (ι := ι) (T := I)
    (fun x t ↦ SimplifiedArensSquare.ofPlane (g x t))
    (fun x ↦ SimplifiedArensSquare.continuousOn_ofPlane.comp_continuous
      (continuous_const.prodMk ((continuous_subtypeVal.add continuous_const).div_const 4))
      (fun t ↦ hg_mem x t)) ?_
  rintro ⟨x₁, t₁⟩ ⟨x₂, t₂⟩ h
  have hv := congrArg SimplifiedArensSquare.toPlane h
  have hto : ∀ x t, (SimplifiedArensSquare.ofPlane (g x t)).toPlane = g x t := fun x t ↦ by
    simp [SimplifiedArensSquare.ofPlane, SimplifiedArensSquare.toPlane, hg_mem x t]
  rw [hto, hto] at hv
  have h1 : x₁ = x₂ := Subtype.ext (congrArg Prod.fst hv)
  have h2 : ((t₁ : ℝ) + 1) / 4 = ((t₂ : ℝ) + 1) / 4 := congrArg Prod.snd hv
  exact Prod.ext h1 (Subtype.ext (by linarith))

/-- The Cantor cone over a compact Suslin interval has no countable dispersion set. -/
theorem suslinCantorCone_not_hasCountableDispersionSet
    (h : SuslinLine.ExistsBinarySouslinTree) :
    ¬ HasCountableDispersionSet (SuslinCantorCone.ConditionalSpace h) := by
  let L := SuslinLine.chosenLine h
  let H := SuslinCantorCone.Height L
  let T := Ioi (⊥ : H)
  have h0_lt : (⊥ : H) < (⊤ : H) := SuslinCantorCone.default_lt_upper L
  obtain ⟨m, hm1, hm2⟩ := exists_between h0_lt
  have : PreconnectedSpace T :=
    isPreconnected_iff_preconnectedSpace.mp isPreconnected_Ioi
  have : Nontrivial T := ⟨⟨⟨m, hm1⟩, ⟨⊤, h0_lt⟩, fun heq ↦ hm2.ne (congrArg Subtype.val heq)⟩⟩
  have : Uncountable (ℕ → Bool) := by
    rw [← not_countable_iff, ← Cardinal.mk_le_aleph0_iff]
    simp only [Cardinal.mk_arrow, Cardinal.mk_bool, Cardinal.mk_nat, Cardinal.lift_ofNat,
      Cardinal.lift_aleph0, Cardinal.two_power_aleph0]
    exact not_le_of_gt Cardinal.aleph0_lt_continuum
  refine not_hasCountableDispersionSet_of_family_maps (ι := ℕ → Bool) (T := T)
    (fun c t ↦ SuslinCantorCone.collapse (ℕ → Bool) H (c, t.val))
    (fun c ↦ SuslinCantorCone.continuous_collapse.comp
      (continuous_const.prodMk continuous_subtypeVal)) ?_
  rintro ⟨c₁, t₁⟩ ⟨c₂, t₂⟩ heq
  have hne1 : (c₁, t₁.val) ∉ SuslinCantorCone.bottomFiber (ℕ → Bool) H := ne_of_gt t₁.property
  have hne2 : (c₂, t₂.val) ∉ SuslinCantorCone.bottomFiber (ℕ → Bool) H := ne_of_gt t₂.property
  have h1 : SuslinCantorCone.collapse (ℕ → Bool) H (c₁, t₁.val) =
      OnePoint.some ⟨(c₁, t₁.val), hne1⟩ := by
    simp only [SuslinCantorCone.collapse, ClosedSetCollapse.collapse, dite_eq_right hne1]
  have h2 : SuslinCantorCone.collapse (ℕ → Bool) H (c₂, t₂.val) =
      OnePoint.some ⟨(c₂, t₂.val), hne2⟩ := by
    simp only [SuslinCantorCone.collapse, ClosedSetCollapse.collapse, dite_eq_right hne2]
  dsimp only at heq
  rw [h1, h2] at heq
  have hp : (c₁, t₁.val) = (c₂, t₂.val) := congrArg Subtype.val (OnePoint.coe_eq_coe.mp heq)
  rcases Prod.mk.inj hp with ⟨hc, ht⟩
  exact Prod.ext hc (Subtype.ext ht)

/-- The uncountable petal bouquet has no countable dispersion set. -/
theorem uncountablePetalBouquet_not_hasCountableDispersionSet :
    ¬ HasCountableDispersionSet UncountablePetalBouquet := by
  have : Uncountable OmegaOne := OmegaOne.instUncountable
  have : PreconnectedSpace (Ioc (0 : ℝ) 1) :=
    isPreconnected_iff_preconnectedSpace.mp isPreconnected_Ioc
  have : Nontrivial (Ioc (0 : ℝ) 1) :=
    ⟨⟨⟨1 / 2, by norm_num, by norm_num⟩, ⟨1, by norm_num, le_rfl⟩,
      by intro h; have := congrArg Subtype.val h; norm_num at this⟩⟩
  refine not_hasCountableDispersionSet_of_family_maps (ι := OmegaOne) (T := Ioc (0 : ℝ) 1)
    (fun α t ↦ OnePoint.some ⟨α, t⟩)
    (fun α ↦ OnePoint.continuous_coe.comp continuous_sigmaMk) ?_
  rintro ⟨α₁, t₁⟩ ⟨α₂, t₂⟩ h
  have h' := OnePoint.coe_eq_coe.mp h
  cases h'
  rfl

/-- The wheel without its hub has no countable dispersion set. -/
theorem wheelWithoutHub_not_hasCountableDispersionSet :
    ¬ HasCountableDispersionSet WheelWithoutHub := by
  let ι := Ioo (0 : ℝ) 1
  have : Uncountable ι := by
    rw [← not_countable_iff, ← Cardinal.mk_le_aleph0_iff,
      Cardinal.mk_Ioo_real (by norm_num : (0 : ℝ) < 1)]
    exact not_le_of_gt Cardinal.aleph0_lt_continuum
  let u (θ : ι) : ℂ := Complex.exp (θ.val * Complex.I)
  have hu_norm : ∀ θ : ι, ‖u θ‖ = 1 := fun θ ↦ by
    simp [u, Complex.norm_exp_ofReal_mul_I]
  let f (θ : ι) (t : I) : WheelWithoutHub :=
    ⟨(((t : ℝ) + 1) / 3 : ℝ) • u θ, by
      rw [norm_smul, hu_norm, mul_one, Real.norm_eq_abs, abs_of_pos (by linarith [t.property.1])]
      exact ⟨by linarith [t.property.1], by linarith [t.property.2]⟩⟩
  have hf_cont : ∀ θ : ι, Continuous (f θ) := by
    intro θ
    rw [continuous_generateFrom_iff]
    rintro U (⟨V, hV, rfl⟩ | ⟨v, a, b, hv, ha0, _, rfl⟩)
    · exact hV.preimage (((continuous_subtypeVal.add continuous_const).div_const 3).smul
        continuous_const)
    · by_cases huv : u θ = v
      · subst huv
        have heq : f θ ⁻¹' WheelWithoutHub.radialInterval (u θ) a b =
            {t : I | a < ((t : ℝ) + 1) / 3 ∧ ((t : ℝ) + 1) / 3 < b} := by
          ext t
          simp only [WheelWithoutHub.radialInterval, mem_ofPred_eq, f,
            WheelWithoutHub.val]
          constructor
          · rintro ⟨r, ha, hb, hr⟩
            have hne : u θ ≠ 0 := by
              intro h0; have := hu_norm θ; rw [h0, norm_zero] at this; norm_num at this
            have hreq : ((t : ℝ) + 1) / 3 = r := smul_left_injective ℝ hne hr
            rw [hreq]
            exact ⟨ha, hb⟩
          · rintro ⟨ha, hb⟩
            exact ⟨((t : ℝ) + 1) / 3, ha, hb, rfl⟩
        rw [heq]
        exact (isOpen_lt continuous_const
          ((continuous_subtypeVal.add continuous_const).div_const 3)).inter
          (isOpen_lt ((continuous_subtypeVal.add continuous_const).div_const 3) continuous_const)
      · have hempty : f θ ⁻¹' WheelWithoutHub.radialInterval v a b = ∅ := by
          ext t
          simp only [WheelWithoutHub.radialInterval, f,
            WheelWithoutHub.val, mem_empty_iff_false, iff_false]
          rintro ⟨r, ha, _, hr⟩
          have hpos : 0 < ((t : ℝ) + 1) / 3 := by linarith [t.property.1]
          have hrpos : 0 < r := ha0.trans_lt ha
          have hnorm := congrArg norm hr
          rw [norm_smul, norm_smul, hu_norm, hv, mul_one, mul_one,
            Real.norm_eq_abs, Real.norm_eq_abs, abs_of_pos hpos, abs_of_pos hrpos] at hnorm
          rw [← hnorm] at hr
          exact huv (smul_right_injective ℂ hpos.ne' hr)
        rw [hempty]
        exact isOpen_empty
  refine not_hasCountableDispersionSet_of_family_maps (ι := ι) (T := I) f hf_cont ?_
  rintro ⟨θ₁, t₁⟩ ⟨θ₂, t₂⟩ h
  have hv : (((t₁ : ℝ) + 1) / 3 : ℝ) • u θ₁ = (((t₂ : ℝ) + 1) / 3 : ℝ) • u θ₂ :=
    congrArg WheelWithoutHub.val h
  have hnorm := congrArg norm hv
  rw [norm_smul, norm_smul, hu_norm, hu_norm, mul_one, mul_one,
    Real.norm_eq_abs, Real.norm_eq_abs,
    abs_of_pos (by linarith [t₁.property.1]), abs_of_pos (by linarith [t₂.property.1])] at hnorm
  have ht : t₁ = t₂ := Subtype.ext (by linarith)
  subst ht
  have hpos : (((t₁ : ℝ) + 1) / 3 : ℝ) ≠ 0 := by linarith [t₁.property.1]
  have hu : u θ₁ = u θ₂ := smul_right_injective ℂ hpos hv
  have hcos : Real.cos θ₁.val = Real.cos θ₂.val := by
    have := congrArg Complex.re hu
    simpa [u, Complex.exp_ofReal_mul_I_re] using this
  have hθ : θ₁ = θ₂ := by
    apply Subtype.ext
    exact Real.injOn_cos
      ⟨θ₁.property.1.le, θ₁.property.2.le.trans (by linarith [Real.two_le_pi])⟩
      ⟨θ₂.property.1.le, θ₂.property.2.le.trans (by linarith [Real.two_le_pi])⟩ hcos
  exact Prod.ext hθ rfl

/-! ### Group 4: Bernstein's connected set (`false`) -/

/-- Every nondegenerate compact connected subset of `ℝ × ℝ` contains uncountably many distinct
nondegenerate closed connected subsets (via boundary bumping on closed balls of varying radii),
hence meets `BernsteinPlane.carrier` in uncountably many points. -/
private theorem bernstein_meets_diff_countable {D : Set (ℝ × ℝ)} (hDc : D.Countable)
    {K : Set (ℝ × ℝ)} (hK : IsCompact K) (hc : IsPreconnected K) (hnt : K.Nontrivial) :
    (K ∩ (BernsteinPlane.carrier \ D)).Nonempty := by
  obtain ⟨x, hxK, y, hyK, hxy⟩ := hnt
  have hd_pos : 0 < dist x y := dist_pos.mpr hxy
  let R := Ioo (0 : ℝ) (dist x y)
  have : Uncountable R := by
    rw [← not_countable_iff, ← Cardinal.mk_le_aleph0_iff, Cardinal.mk_Ioo_real hd_pos]
    exact not_le_of_gt Cardinal.aleph0_lt_continuum
  let comp (r : R) : Set (ℝ × ℝ) := connectedComponentIn (K ∩ Metric.closedBall x r.val) x
  have hcomp_closed : ∀ r : R, IsClosed (comp r) := by
    intro r
    have hxF : x ∈ K ∩ Metric.closedBall x r.val :=
      ⟨hxK, Metric.mem_closedBall_self r.property.1.le⟩
    have hcomp_eq : comp r = ((↑) : ↥(K ∩ Metric.closedBall x r.val) → ℝ × ℝ) ''
        connectedComponent (⟨x, hxF⟩ : ↥(K ∩ Metric.closedBall x r.val)) :=
      connectedComponentIn_eq_image hxF
    rw [hcomp_eq]
    have : CompactSpace ↥(K ∩ Metric.closedBall x r.val) :=
      isCompact_iff_compactSpace.mp (hK.inter_right Metric.isClosed_closedBall)
    exact (isClosed_connectedComponent.isCompact.image continuous_subtypeVal).isClosed
  have hcomp_conn : ∀ r : R, IsPreconnected (comp r) := fun r ↦
    isPreconnected_connectedComponentIn
  have hcomp_sub : ∀ r : R, comp r ⊆ K ∩ Metric.closedBall x r.val := fun r ↦
    connectedComponentIn_subset _ _
  have hcomp_sphere : ∀ r : R, ∃ z ∈ comp r, dist z x = r.val := by
    intro r
    have hU : IsOpen (Metric.closedBall x r.val)ᶜ := Metric.isClosed_closedBall.isOpen_compl
    have hKU : (K ∩ (Metric.closedBall x r.val)ᶜ).Nonempty := by
      refine ⟨y, hyK, ?_⟩
      simp only [mem_compl_iff, Metric.mem_closedBall, not_le]
      rw [dist_comm]
      exact r.property.2
    have hx_in : x ∈ K \ (Metric.closedBall x r.val)ᶜ := by
      rw [sdiff_compl]
      exact ⟨hxK, Metric.mem_closedBall_self r.property.1.le⟩
    obtain ⟨z, hzC, hzcl⟩ := _root_.connectedComponentIn_diff_inter_closure_nonempty
      hc hK hU hKU hx_in
    rw [sdiff_compl] at hzC
    refine ⟨z, hzC, le_antisymm ?_ ?_⟩
    · exact Metric.mem_closedBall.mp (hcomp_sub r hzC).2
    · by_contra hlt
      push Not at hlt
      have hball : Metric.ball x r.val ⊆ Metric.closedBall x r.val := Metric.ball_subset_closedBall
      have hdisj : Disjoint (Metric.ball x r.val) (Metric.closedBall x r.val)ᶜ :=
        Disjoint.mono_left hball disjoint_compl_right
      exact (mem_closure_iff.mp hzcl (Metric.ball x r.val) Metric.isOpen_ball hlt).elim fun w hw ↦
        Set.disjoint_left.mp hdisj hw.1 hw.2
  have hcomp_nt : ∀ r : R, (comp r).Nontrivial := by
    intro r
    obtain ⟨z, hz, hdz⟩ := hcomp_sphere r
    refine ⟨x, mem_connectedComponentIn ⟨hxK, Metric.mem_closedBall_self r.property.1.le⟩,
      z, hz, ?_⟩
    intro hxz
    rw [← hxz, dist_self] at hdz
    linarith [r.property.1]
  let mkCC (r : R) : BernsteinPlane.ClosedConnected :=
    ⟨comp r, hcomp_closed r, hcomp_conn r, hcomp_nt r⟩
  have hmkCC_inj : Injective mkCC := by
    intro r₁ r₂ heq
    have hset : comp r₁ = comp r₂ := congrArg Subtype.val heq
    apply Subtype.ext
    apply le_antisymm
    · obtain ⟨z, hz, hdz⟩ := hcomp_sphere r₁
      rw [hset] at hz
      have hle : dist z x ≤ r₂.val := Metric.mem_closedBall.mp (hcomp_sub r₂ hz).2
      linarith
    · obtain ⟨z, hz, hdz⟩ := hcomp_sphere r₂
      rw [← hset] at hz
      have hle : dist z x ≤ r₁.val := Metric.mem_closedBall.mp (hcomp_sub r₁ hz).2
      linarith
  let g : R → ℝ × ℝ := fun r ↦ (BernsteinPlane.pairs (BernsteinPlane.enumeration.symm (mkCC r))).1
  have hg_inj : Injective g :=
    (BernsteinRecursion.first_injective _ _).comp
      (BernsteinPlane.enumeration.symm.injective.comp hmkCC_inj)
  have hg_mem : ∀ r : R, g r ∈ K ∩ BernsteinPlane.carrier := by
    intro r
    have ha := BernsteinPlane.pairs_source_spec (BernsteinPlane.enumeration.symm (mkCC r))
    rw [Equiv.apply_symm_apply] at ha
    exact ⟨(hcomp_sub r ha.1).1, mem_range_self _⟩
  by_contra hempty
  have hsubD : range g ⊆ D := by
    rintro _ ⟨r, rfl⟩
    by_contra hrD
    exact hempty ⟨g r, (hg_mem r).1, (hg_mem r).2, hrD⟩
  have hrc : (range g).Countable := hDc.mono hsubD
  have hR_count : Countable R := by
    have : Countable (range g) := hrc.to_subtype
    have hrf_inj : Injective (rangeFactorization g) :=
      Injective.of_comp (f := Subtype.val) (by simpa [Function.comp_def] using hg_inj)
    exact hrf_inj.countable
  exact not_countable (α := R) hR_count

/-- Bernstein's connected set has no countable dispersion set (removing any countable set still
leaves a connected uncountable subspace). -/
theorem bernsteinConnectedSet_not_hasCountableDispersionSet :
    ¬ HasCountableDispersionSet BernsteinPlane.carrier := by
  rintro ⟨D, hDc, hDt⟩
  let D' : Set (ℝ × ℝ) := ((↑) : BernsteinPlane.carrier → ℝ × ℝ) '' D
  have hD'c : D'.Countable := hDc.image _
  let S : Set (ℝ × ℝ) := BernsteinPlane.carrier \ D'
  have hS_dense : Dense S := by
    refine dense_iff_inter_open.mpr fun U hU ⟨x, hx⟩ ↦ ?_
    obtain ⟨r, hr, hsub⟩ := Metric.isOpen_iff.mp hU x hx
    have hh : 0 < r / 2 := half_pos hr
    obtain ⟨y, hy⟩ := (NormedSpace.sphere_nonempty (x := x) (r := r / 2)).mpr hh.le
    have hxy : x ≠ y := by
      intro he; subst y; have : (0 : ℝ) = r / 2 := by simpa using hy
      linarith
    have hnt : (Metric.closedBall x (r / 2)).Nontrivial :=
      ⟨x, Metric.mem_closedBall_self hh.le, y, Metric.sphere_subset_closedBall hy, hxy⟩
    obtain ⟨z, hz, hzS⟩ := bernstein_meets_diff_countable hD'c
      (isCompact_closedBall x (r / 2)) Metric.isPreconnected_closedBall hnt
    exact ⟨z, hsub (Metric.closedBall_subset_ball (half_lt_self hr) hz), hzS⟩
  have hS_conn : IsPreconnected S := by
    intro U V hU hV hcover hSU hSV
    by_contra hempty
    have hd : Disjoint U V := by
      refine Set.disjoint_left.mpr fun x hxU hxV ↦ ?_
      obtain ⟨z, hz, hzS⟩ := hS_dense.inter_open_nonempty (U ∩ V) (hU.inter hV) ⟨x, hxU, hxV⟩
      exact hempty ⟨z, hzS, hz⟩
    obtain ⟨a, _, ha⟩ := hSU
    obtain ⟨b, _, hb⟩ := hSV
    obtain ⟨K, hK, hc, hnt, hsub⟩ := PlaneRectangle.exists_compact_connected_outside
      hU hV ⟨a, ha⟩ ⟨b, hb⟩ hd
    obtain ⟨x, hxK, hxS⟩ := bernstein_meets_diff_countable hD'c hK hc hnt
    exact hsub hxK (hcover hxS)
  have hDc_conn : IsPreconnected Dᶜ := by
    rw [← Topology.IsInducing.subtypeVal.isPreconnected_image]
    have himg : ((↑) : BernsteinPlane.carrier → ℝ × ℝ) '' Dᶜ = S := by
      ext z
      constructor
      · rintro ⟨w, hw, rfl⟩
        exact ⟨w.property, fun ⟨u, hu, huw⟩ ↦ hw (Subtype.ext huw ▸ hu)⟩
      · rintro ⟨hz, hzD'⟩
        exact ⟨⟨z, hz⟩, fun h ↦ hzD' ⟨⟨z, hz⟩, h, rfl⟩, rfl⟩
    rwa [himg]
  have hnt : Dᶜ.Nontrivial := by
    by_contra h
    rw [Set.not_nontrivial_iff] at h
    have hcar : (Set.univ : Set BernsteinPlane.carrier).Countable := by
      rw [← union_compl_self D]
      exact hDc.union h.countable
    rw [countable_univ_iff, ← Cardinal.mk_le_aleph0_iff, BernsteinPlane.cardinal_carrier] at hcar
    exact not_le_of_gt Cardinal.aleph0_lt_continuum hcar
  exact hnt.not_subsingleton (hDt Dᶜ Subset.rfl hDc_conn)

/-! ### Group 5: Spaces with countable dispersion sets (`true`) -/

/-- The circle has a countable dispersion set. -/
private theorem hasCountableDispersionSet_circle : HasCountableDispersionSet Circle :=
  PolishSpaces.circle_hasCountableDispersionSet

/-- The unit interval has a countable dispersion set. -/
private theorem hasCountableDispersionSet_unitInterval : HasCountableDispersionSet I :=
  hasCountableDispersionSet_of_continuous_injective
    continuous_subtypeVal Subtype.val_injective hasCountableDispersionSet_real

/-- `WithOrigins X x₀ I` has a countable dispersion set whenever `X` does and `I` is countable. -/
theorem withOrigins_hasCountableDispersionSet {X I₀ : Type*} [TopologicalSpace X]
    {x₀ : X} [Countable I₀] (hX : HasCountableDispersionSet X) :
    HasCountableDispersionSet (WithOrigins X x₀ I₀) := by
  obtain ⟨D₀, hD₀c, hD₀t⟩ := hX.exists_set
  let D : Set (WithOrigins X x₀ I₀) := WithOrigins.proj ⁻¹' insert x₀ D₀
  have hDc : D.Countable := by
    have : Countable (insert x₀ D₀ : Set X) := (hD₀c.insert x₀).to_subtype
    let g : I₀ × (insert x₀ D₀ : Set X) → WithOrigins X x₀ I₀ :=
      fun p ↦ WithOrigins.mk p.2.val p.1
    have hsub : D ⊆ range g := by
      intro z hz
      induction z using Quot.ind with
      | _ p =>
        exact ⟨(p.1, ⟨p.2, hz⟩), rfl⟩
    exact (countable_range g).mono hsub
  refine ⟨D, hDc, ?_⟩
  intro s hs hconn a ha b hb
  have hsub : WithOrigins.proj '' s ⊆ D₀ᶜ := by
    rintro _ ⟨z, hz, rfl⟩ hmem
    exact hs hz (Or.inr hmem)
  have hproj : WithOrigins.proj a = WithOrigins.proj b :=
    hD₀t _ hsub (hconn.image _ WithOrigins.continuous_proj.continuousOn)
      (mem_image_of_mem _ ha) (mem_image_of_mem _ hb)
  induction a using Quot.ind with
  | _ pa =>
    induction b using Quot.ind with
    | _ pb =>
      have hne : pa.2 ≠ x₀ := fun h ↦ hs ha (Or.inl h)
      have heq : pa.2 = pb.2 := hproj
      change WithOrigins.mk pa.2 pa.1 = WithOrigins.mk pb.2 pb.1
      rw [← heq]
      exact WithOrigins.mk_eq_mk_of_ne hne pa.1 pb.1

/-- The telophase space has a countable dispersion set. -/
theorem telophase_hasCountableDispersionSet : HasCountableDispersionSet Telophase :=
  withOrigins_hasCountableDispersionSet hasCountableDispersionSet_unitInterval

/-- The circle with two origins has a countable dispersion set. -/
theorem circleTwoOrigins_hasCountableDispersionSet : HasCountableDispersionSet CircleTwoOrigins :=
  withOrigins_hasCountableDispersionSet hasCountableDispersionSet_circle

/-- The everywhere doubled line has a countable dispersion set. -/
theorem everywhereDoubledLine_hasCountableDispersionSet :
    HasCountableDispersionSet EverywhereDoubledLine := by
  refine hasCountableDispersionSet_of_continuous_fibers
    EverywhereDoubledLine.continuous_coord isTotallyDisconnected_compl_rat ?_ ?_
  · have hsub : EverywhereDoubledLine.coord ⁻¹' range ((↑) : ℚ → ℝ) ⊆
        (fun p : ℚ × Bool ↦ EverywhereDoubledLine.pt p.1 p.2) '' Set.univ := by
      rintro z ⟨q, hq⟩
      refine ⟨(q, (EverywhereDoubledLine.toProd z).2), trivial, ?_⟩
      apply EverywhereDoubledLine.toProd.injective
      ext
      · exact hq
      · rfl
    exact (countable_univ.image _).mono hsub
  · intro x _
    have hfin : (EverywhereDoubledLine.coord ⁻¹' {x}).Finite := by
      have hsub : EverywhereDoubledLine.coord ⁻¹' {x} ⊆
          {EverywhereDoubledLine.pt x false, EverywhereDoubledLine.pt x true} := by
        intro z hz
        cases h : (EverywhereDoubledLine.toProd z).2
        · left
          apply EverywhereDoubledLine.toProd.injective
          exact Prod.ext hz h
        · right
          apply EverywhereDoubledLine.toProd.injective
          exact Prod.ext hz h
      exact (Set.toFinite _).subset hsub
    have : Finite (EverywhereDoubledLine.coord ⁻¹' {x} : Set EverywhereDoubledLine) :=
      hfin.to_subtype
    have : T1Space EverywhereDoubledLine := EverywhereDoubledLine.t1Space
    have : DiscreteTopology (EverywhereDoubledLine.coord ⁻¹' {x} : Set EverywhereDoubledLine) :=
      Finite.instDiscreteTopology
    exact totallyDisconnectedSpace_subtype_iff.mp inferInstance

/-- Any countable bouquet of circles has a countable dispersion set. -/
theorem bouquet_hasCountableDispersionSet {ι : Type*} [Countable ι] :
    HasCountableDispersionSet (Bouquet ι) := by
  obtain ⟨D₀, hD₀c, hD₀t⟩ := hasCountableDispersionSet_circle.exists_set
  let toCircle : Bouquet ι → Circle := fun z ↦ match z with
    | .center => 1
    | .pt _ r => Circle.exp (2 * Real.pi * r.val)
  have htoCircle : Continuous toCircle := by
    rw [Bouquet.continuous_iff]
    intro i
    have hcomp : toCircle ∘ Bouquet.petal i =
        fun t : I ↦ Circle.exp (2 * Real.pi * t.val) := by
      ext t
      simp only [Function.comp_apply, Bouquet.petal]
      split_ifs with h01
      · rfl
      · have h0_or_1 : t.val = 0 ∨ t.val = 1 := by
          have h0 : 0 ≤ t.val := unitInterval.nonneg t
          have h1 : t.val ≤ 1 := unitInterval.le_one t
          by_contra hne
          push Not at hne
          exact h01 ⟨lt_of_le_of_ne h0 (Ne.symm hne.1), lt_of_le_of_ne h1 hne.2⟩
        rcases h0_or_1 with h0 | h1
        · simp [toCircle, h0]
        · simp [toCircle, h1, Circle.exp_two_pi]
    rw [hcomp]
    exact Circle.exp.continuous.comp (continuous_const.mul continuous_subtypeVal)
  have htoCircle_inj : ∀ i, InjOn toCircle (Bouquet.openPetal i) := by
    rintro i _ ⟨r₁, rfl⟩ _ ⟨r₂, rfl⟩ heq
    simp only [toCircle] at heq
    have hsub : ∃ k : ℤ, 2 * Real.pi * (r₁ : ℝ) - 2 * Real.pi * (r₂ : ℝ) = k * (2 * Real.pi) := by
      have h1 : Complex.exp ((2 * Real.pi * (r₁ : ℝ) : ℝ) * Complex.I) =
          Complex.exp ((2 * Real.pi * (r₂ : ℝ) : ℝ) * Complex.I) := congrArg Subtype.val heq
      rw [Complex.exp_eq_exp_iff_exists_int] at h1
      obtain ⟨k, hk⟩ := h1
      refine ⟨k, ?_⟩
      have him := congrArg Complex.im hk
      simp at him
      linarith
    obtain ⟨k, hk⟩ := hsub
    have hpi : (2 : ℝ) * Real.pi ≠ 0 := by positivity [Real.pi_pos]
    have hdiff : (r₁ : ℝ) - (r₂ : ℝ) = k := by
      apply mul_left_cancel₀ hpi
      linarith
    have hk0 : k = 0 := by
      have hr10 : (0 : ℝ) < (r₁ : ℝ) := r₁.property.1
      have hr11 : (r₁ : ℝ) < 1 := r₁.property.2
      have hr20 : (0 : ℝ) < (r₂ : ℝ) := r₂.property.1
      have hr21 : (r₂ : ℝ) < 1 := r₂.property.2
      have h1 : (-1 : ℝ) < (k : ℝ) := by linarith
      have h2 : (k : ℝ) < 1 := by linarith
      have h1' : (-1 : ℤ) < k := by exact_mod_cast h1
      have h2' : k < (1 : ℤ) := by exact_mod_cast h2
      omega
    rw [hk0, Int.cast_zero] at hdiff
    exact congrArg (Bouquet.pt i) (Subtype.ext (by linarith))
  let D : Set (Bouquet ι) :=
    {Bouquet.center} ∪ ⋃ i : ι, (Bouquet.openPetal i ∩ toCircle ⁻¹' D₀)
  have hDc : D.Countable := by
    refine (countable_singleton _).union (countable_iUnion fun i ↦ ?_)
    exact countable_inter_preimage hD₀c (htoCircle_inj i)
  refine ⟨D, hDc, ?_⟩
  intro s hs hconn x hx y hy
  cases x with
  | center => exact absurd (Or.inl rfl) (hs hx)
  | pt i r =>
    let U : Set (Bouquet ι) := Bouquet.openPetal i
    let V : Set (Bouquet ι) := ⋃ (j : ι) (_ : j ≠ i), Bouquet.openPetal j
    have hU : IsOpen U := Bouquet.isOpen_openPetal i
    have hV : IsOpen V := isOpen_iUnion fun j ↦ isOpen_iUnion fun _ ↦
      Bouquet.isOpen_openPetal j
    have hs_sub : s ⊆ U := by
      intro z hz
      have hcov : s ⊆ U ∪ V := by
        intro w hw
        cases w with
        | center => exact absurd (Or.inl rfl) (hs hw)
        | pt j t =>
          by_cases hji : j = i
          · exact Or.inl ⟨t, by rw [hji]⟩
          · exact Or.inr (mem_iUnion₂.mpr ⟨j, hji, ⟨t, rfl⟩⟩)
      by_contra hzU
      have hzV : z ∈ V := (hcov hz).resolve_left hzU
      obtain ⟨w, _, hwU, hwV⟩ := hconn U V hU hV hcov ⟨_, hx, ⟨r, rfl⟩⟩ ⟨z, hz, hzV⟩
      rcases hwU with ⟨_, rfl⟩
      obtain ⟨j, hji, t, h⟩ := mem_iUnion₂.mp hwV
      cases h
      exact hji rfl
    have himg : toCircle '' s ⊆ D₀ᶜ := by
      rintro _ ⟨z, hz, rfl⟩ hmem
      exact hs hz (Or.inr (mem_iUnion.mpr ⟨i, hs_sub hz, hmem⟩))
    have heq := hD₀t _ himg (hconn.image toCircle htoCircle.continuousOn)
      (mem_image_of_mem toCircle hx) (mem_image_of_mem toCircle hy)
    exact htoCircle_inj i (hs_sub hx) (hs_sub hy) heq

/-- The figure eight has a countable dispersion set. -/
theorem figureEight_hasCountableDispersionSet : HasCountableDispersionSet FigureEight :=
  bouquet_hasCountableDispersionSet

/-- The countable bouquet of circles has a countable dispersion set. -/
theorem countableBouquet_hasCountableDispersionSet :
    HasCountableDispersionSet CountableBouquet :=
  (Homeomorph.hasCountableDispersionSet_iff countableBouquetHomeomorph).mpr
    bouquet_hasCountableDispersionSet

/-- The countable CW-star has a countable dispersion set. -/
theorem countableStar_hasCountableDispersionSet :
    HasCountableDispersionSet CountableStar := by
  let D : Set CountableStar :=
    {CWStar.center} ∪
      (fun p : ℕ × {q : ℚ // (0 : ℝ) < q ∧ (q : ℝ) ≤ 1} ↦
        CWStar.pt p.1 ⟨p.2.val, p.2.property.1, p.2.property.2⟩) '' univ
  have hDc : D.Countable := (countable_singleton _).union (countable_univ.image _)
  refine ⟨D, hDc, ?_⟩
  intro s hs hconn x hx y hy
  cases x with
  | center => exact absurd (Or.inl rfl) (hs hx)
  | pt i r =>
    let U : Set CountableStar := {z | ∃ t, z = CWStar.pt i t}
    let V : Set CountableStar := {z | ∃ j t, j ≠ i ∧ z = CWStar.pt j t}
    have hU : IsOpen U := by
      rw [CWStar.isOpen_iff]
      intro j
      by_cases hij : j = i
      · subst hij
        have heq : CWStar.spoke j ⁻¹' U = {t : I | (0 : ℝ) < t.val} := by
          ext t
          simp only [mem_preimage, U, mem_ofPred_eq, CWStar.spoke]
          split_ifs with h0
          · simp [h0]
          · constructor
            · rintro ⟨_, _⟩; exact lt_of_le_of_ne t.property.1 (Ne.symm h0)
            · intro _; exact ⟨_, rfl⟩
        rw [heq]
        exact isOpen_lt continuous_const continuous_subtypeVal
      · have heq : CWStar.spoke j ⁻¹' U = ∅ := by
          ext t
          simp only [mem_preimage, U, mem_ofPred_eq, CWStar.spoke, mem_empty_iff_false, iff_false]
          split_ifs
          · rintro ⟨_, h⟩; cases h
          · rintro ⟨_, h⟩; cases h; exact hij rfl
        rw [heq]
        exact isOpen_empty
    have hV : IsOpen V := by
      rw [CWStar.isOpen_iff]
      intro j
      by_cases hij : j = i
      · subst hij
        have heq : CWStar.spoke j ⁻¹' V = ∅ := by
          ext t
          simp only [mem_preimage, V, mem_ofPred_eq, CWStar.spoke, mem_empty_iff_false, iff_false]
          split_ifs
          · rintro ⟨_, _, _, h⟩; cases h
          · rintro ⟨_, _, hne, h⟩; cases h; exact hne rfl
        rw [heq]
        exact isOpen_empty
      · have heq : CWStar.spoke j ⁻¹' V = {t : I | (0 : ℝ) < t.val} := by
          ext t
          simp only [mem_preimage, V, mem_ofPred_eq, CWStar.spoke]
          split_ifs with h0
          · simp [h0]
          · constructor
            · intro _; exact lt_of_le_of_ne t.property.1 (Ne.symm h0)
            · intro _; exact ⟨j, _, hij, rfl⟩
        rw [heq]
        exact isOpen_lt continuous_const continuous_subtypeVal
    have hs_sub : s ⊆ U := by
      intro z hz
      have hcov : s ⊆ U ∪ V := by
        intro w hw
        cases w with
        | center => exact absurd (Or.inl rfl) (hs hw)
        | pt j t =>
          by_cases hji : j = i
          · exact Or.inl ⟨t, by rw [hji]⟩
          · exact Or.inr ⟨j, t, hji, rfl⟩
      by_contra hzU
      have hzV : z ∈ V := (hcov hz).resolve_left hzU
      obtain ⟨w, _, hwU, hwV⟩ := hconn U V hU hV hcov ⟨_, hx, ⟨r, rfl⟩⟩ ⟨z, hz, hzV⟩
      rcases hwU with ⟨_, rfl⟩
      rcases hwV with ⟨_, _, hne, h⟩
      cases h
      exact hne rfl
    let proj : CountableStar → ℝ := fun z ↦ match z with
      | CWStar.center => 0
      | CWStar.pt _ t => t.val
    have hproj : Continuous proj := by
      rw [continuous_def]
      intro W hW
      rw [CWStar.isOpen_iff]
      intro j
      have hcomp : CWStar.spoke j ⁻¹' (proj ⁻¹' W) = Subtype.val ⁻¹' W := by
        ext t
        simp only [mem_preimage, CWStar.spoke, proj]
        split_ifs with h0
        · simp [h0]
        · rfl
      rw [hcomp]
      exact hW.preimage continuous_subtypeVal
    have himg : proj '' s ⊆ (range ((↑) : ℚ → ℝ))ᶜ := by
      rintro _ ⟨z, hz, rfl⟩ ⟨q, hq⟩
      obtain ⟨t, rfl⟩ := hs_sub hz
      change (q : ℝ) = t.val at hq
      exact hs hz (Or.inr ⟨(i, ⟨q, by rw [hq]; exact t.property.1, by rw [hq]; exact t.property.2⟩),
        trivial, congrArg (CWStar.pt i) (Subtype.ext hq)⟩)
    have hpeq : proj (CWStar.pt i r) = proj y :=
      isTotallyDisconnected_compl_rat _ himg (hconn.image proj hproj.continuousOn)
        (mem_image_of_mem proj hx) (mem_image_of_mem proj hy)
    obtain ⟨t, rfl⟩ := hs_sub hy
    exact congrArg (CWStar.pt i) (Subtype.ext hpeq)

/-- The countable metric hedgehog has a countable dispersion set. -/
theorem countableMetricHedgehog_hasCountableDispersionSet :
    HasCountableDispersionSet Spaces.CountableMetricHedgehog.Hedgehog := by
  let D : Set Spaces.CountableMetricHedgehog.Hedgehog :=
    {x | ∃ q : ℚ, ‖x.val‖ = q}
  have hDc : D.Countable := by
    let g : ℕ × {q : ℚ // (0 : ℝ) < q ∧ (q : ℝ) ≤ 1} → Spaces.CountableMetricHedgehog.Hedgehog :=
      fun p ↦ ⟨lp.single 1 p.1 (p.2.val : ℝ), by
        refine ⟨fun i ↦ ?_, fun i j hij ↦ ?_⟩
        · by_cases hi : i = p.1
          · subst hi; simp [p.2.property.1.le, p.2.property.2]
          · simp [lp.single_apply, hi]
        · by_cases hi : i = p.1
          · subst hi; right; simp [lp.single_apply, hij.symm]
          · left; simp [lp.single_apply, hi]⟩
    have hsub : D ⊆ {⟨0, ⟨fun _ ↦ ⟨le_rfl, zero_le_one⟩, fun _ _ _ ↦ Or.inl rfl⟩⟩} ∪ range g := by
      intro x ⟨q, hq⟩
      by_cases hx0 : x.val = 0
      · left; exact Subtype.ext hx0
      · right
        have hpos : 0 < ‖x.val‖ := norm_pos_iff.mpr hx0
        have hex : ∃ i, x.val i ≠ 0 := by
          by_contra hall; push Not at hall
          exact hx0 (lp.ext (funext hall))
        obtain ⟨i, hi⟩ := hex
        have hother : ∀ j, j ≠ i → x.val j = 0 := fun j hji ↦
          (x.property.2 i j hji.symm).resolve_left hi
        have hx_eq : x.val = lp.single 1 i (x.val i) := by
          ext j
          by_cases hj : j = i
          · subst hj; rw [lp.single_apply, Pi.single_eq_same]
          · rw [lp.single_apply, Pi.single_eq_of_ne hj, hother j hj]
        have hnorm_eq : ‖x.val‖ = x.val i := by
          nth_rw 1 [hx_eq]
          rw [lp.norm_single (by norm_num), Real.norm_eq_abs, abs_of_nonneg (x.property.1 i).1]
        have hqpos : (0 : ℝ) < q := by linarith
        have hqle : (q : ℝ) ≤ 1 := by linarith [(x.property.1 i).2]
        refine ⟨(i, ⟨q, hqpos, hqle⟩), Subtype.ext ?_⟩
        dsimp [g]
        rw [hx_eq, ← hnorm_eq, hq]
    exact ((countable_singleton _).union (countable_range g)).mono hsub
  refine ⟨D, hDc, ?_⟩
  intro s hs hconn x hx y hy
  have hnorm_sub : (fun z : Spaces.CountableMetricHedgehog.Hedgehog ↦ ‖z.val‖) '' s ⊆
      (range ((↑) : ℚ → ℝ))ᶜ := by
    rintro _ ⟨z, hz, rfl⟩ ⟨q, hq⟩
    exact hs hz ⟨q, hq.symm⟩
  have hnorm_eq : ‖x.val‖ = ‖y.val‖ :=
    isTotallyDisconnected_compl_rat _ hnorm_sub
      (hconn.image _ continuous_subtypeVal.norm.continuousOn)
      (mem_image_of_mem _ hx) (mem_image_of_mem _ hy)
  have hx0 : x.val ≠ 0 := by
    intro h0; exact hs hx ⟨0, by simp [h0]⟩
  obtain ⟨i, hi⟩ : ∃ i, x.val i ≠ 0 := by
    by_contra hall; push Not at hall; exact hx0 (lp.ext (funext hall))
  have hproj_cont : Continuous (fun z : Spaces.CountableMetricHedgehog.Hedgehog ↦ z.val i) := by
    refine Metric.continuous_iff.mpr fun a ε hε ↦ ⟨ε, hε, fun b hab ↦ ?_⟩
    rw [Real.dist_eq]
    have hle : ‖b.val i - a.val i‖ ≤ ‖b.val - a.val‖ := by
      simpa using lp.norm_apply_le_norm (by norm_num : (1 : ENNReal) ≠ 0) (b.val - a.val) i
    exact (Real.norm_eq_abs _ ▸ hle).trans_lt (by simpa [Subtype.dist_eq, dist_eq_norm] using hab)
  have hproj_img : (fun z : Spaces.CountableMetricHedgehog.Hedgehog ↦ z.val i) '' s ⊆
      {0, ‖x.val‖} := by
    rintro _ ⟨z, hz, rfl⟩
    have hz_norm : ‖z.val‖ = ‖x.val‖ :=
      isTotallyDisconnected_compl_rat _ hnorm_sub
        (hconn.image _ continuous_subtypeVal.norm.continuousOn)
        (mem_image_of_mem _ hz) (mem_image_of_mem _ hx)
    by_cases hzi : z.val i = 0
    · exact Or.inl hzi
    · right
      have hother : ∀ j, j ≠ i → z.val j = 0 := fun j hji ↦
        (z.property.2 i j hji.symm).resolve_left hzi
      have hz_eq : z.val = lp.single 1 i (z.val i) := by
        ext j
        by_cases hj : j = i
        · subst hj; rw [lp.single_apply, Pi.single_eq_same]
        · rw [lp.single_apply, Pi.single_eq_of_ne hj, hother j hj]
      rw [← hz_norm]; nth_rw 1 [hz_eq]; rw [lp.norm_single (by norm_num), Real.norm_eq_abs,
        abs_of_nonneg (z.property.1 i).1]
      rfl
  have hxi_eq_yi : x.val i = y.val i :=
    (isTotallyDisconnected_of_countable_real (Set.toFinite _).countable) _ hproj_img
      (hconn.image _ hproj_cont.continuousOn)
      (mem_image_of_mem _ hx) (mem_image_of_mem _ hy)
  apply Subtype.ext
  apply lp.ext
  funext j
  by_cases hj : j = i
  · subst hj; exact hxi_eq_yi
  · have hxj : x.val j = 0 := (x.property.2 i j (Ne.symm hj)).resolve_left hi
    have hyj : y.val j = 0 :=
      (y.property.2 i j (Ne.symm hj)).resolve_left (by rw [← hxi_eq_yi]; exact hi)
    rw [hxj, hyj]

/-- The tadpole has a countable dispersion set. -/
theorem tadpole_hasCountableDispersionSet : HasCountableDispersionSet Tadpole := by
  obtain ⟨D₀, hD₀c, hD₀t⟩ := hasCountableDispersionSet_circle.exists_set
  let toCircle : Tadpole → Circle := fun z ↦ match z with
    | .branch => 1
    | .loopPt r => Circle.exp (2 * Real.pi * r.val)
    | .stemPt _ => 1
  have htoCircle : Continuous toCircle := by
    rw [Tadpole.continuous_iff]
    refine ⟨?_, ?_⟩
    · have hcomp : toCircle ∘ Tadpole.loop =
          fun t : I ↦ Circle.exp (2 * Real.pi * t.val) := by
        ext t
        simp only [Function.comp_apply, Tadpole.loop]
        split_ifs with h01
        · rfl
        · have h0_or_1 : t.val = 0 ∨ t.val = 1 := by
            have h0 : 0 ≤ t.val := unitInterval.nonneg t
            have h1 : t.val ≤ 1 := unitInterval.le_one t
            by_contra hne
            push Not at hne
            exact h01 ⟨lt_of_le_of_ne h0 (Ne.symm hne.1), lt_of_le_of_ne h1 hne.2⟩
          rcases h0_or_1 with h0 | h1
          · simp [toCircle, h0]
          · simp [toCircle, h1, Circle.exp_two_pi]
      rw [hcomp]
      exact Circle.exp.continuous.comp (continuous_const.mul continuous_subtypeVal)
    · have hcomp : toCircle ∘ Tadpole.stem = fun _ : I ↦ (1 : Circle) := by
        ext t
        simp only [Function.comp_apply, Tadpole.stem]
        split_ifs <;> rfl
      rw [hcomp]
      exact continuous_const
  have htoCircle_inj : InjOn toCircle Tadpole.openLoop := by
    rintro _ ⟨r₁, rfl⟩ _ ⟨r₂, rfl⟩ heq
    simp only [toCircle] at heq
    have h1 : Complex.exp ((2 * Real.pi * (r₁ : ℝ) : ℝ) * Complex.I) =
        Complex.exp ((2 * Real.pi * (r₂ : ℝ) : ℝ) * Complex.I) := congrArg Subtype.val heq
    rw [Complex.exp_eq_exp_iff_exists_int] at h1
    obtain ⟨k, hk⟩ := h1
    have him : 2 * Real.pi * (r₁ : ℝ) = 2 * Real.pi * (r₂ : ℝ) + k * (2 * Real.pi) := by
      have h := congrArg Complex.im hk
      simp only [Complex.mul_im, Complex.ofReal_re, Complex.I_im, mul_one, Complex.ofReal_im,
        Complex.I_re, mul_zero, add_zero, Complex.add_im, Complex.intCast_re, Complex.intCast_im,
        Complex.re_ofNat, Complex.im_ofNat, Complex.mul_re, sub_zero, zero_mul] at h
      linarith
    have hpi : (2 : ℝ) * Real.pi ≠ 0 := by positivity [Real.pi_pos]
    have hdiff : (r₁ : ℝ) - (r₂ : ℝ) = k := by apply mul_left_cancel₀ hpi; linarith
    have hk0 : k = 0 := by
      have hr10 : (0 : ℝ) < (r₁ : ℝ) := r₁.property.1
      have hr11 : (r₁ : ℝ) < 1 := r₁.property.2
      have hr20 : (0 : ℝ) < (r₂ : ℝ) := r₂.property.1
      have hr21 : (r₂ : ℝ) < 1 := r₂.property.2
      have h1' : (-1 : ℤ) < k := by exact_mod_cast (show (-1 : ℝ) < k by linarith)
      have h2' : k < (1 : ℤ) := by exact_mod_cast (show (k : ℝ) < 1 by linarith)
      omega
    rw [hk0, Int.cast_zero] at hdiff
    exact congrArg Tadpole.loopPt (Subtype.ext (by linarith))
  let stemCoord : Tadpole → ℝ := fun z ↦ match z with
    | .branch => 0
    | .loopPt _ => 0
    | .stemPt r => r.val
  have hstemCoord : Continuous stemCoord := by
    rw [Tadpole.continuous_iff]
    refine ⟨?_, ?_⟩
    · have hcomp : stemCoord ∘ Tadpole.loop = fun _ : I ↦ (0 : ℝ) := by
        ext t; simp only [Function.comp_apply, Tadpole.loop]; split_ifs <;> rfl
      rw [hcomp]; exact continuous_const
    · have hcomp : stemCoord ∘ Tadpole.stem = fun t : I ↦ (t : ℝ) := by
        ext t
        simp only [Function.comp_apply, Tadpole.stem]
        split_ifs with h0
        · rfl
        · have ht0 : t.val = 0 := le_antisymm (not_lt.mp h0) t.property.1
          simp [stemCoord, ht0]
      rw [hcomp]; exact continuous_subtypeVal
  let D : Set Tadpole :=
    {Tadpole.branch} ∪
      (Tadpole.openLoop ∩ toCircle ⁻¹' D₀) ∪
      (fun q : {q : ℚ // (0 : ℝ) < q ∧ (q : ℝ) ≤ 1} ↦
        Tadpole.stemPt ⟨q.val, q.property.1, q.property.2⟩) '' Set.univ
  have hDc : D.Countable :=
    ((countable_singleton _).union (countable_inter_preimage hD₀c htoCircle_inj)).union
      (countable_univ.image _)
  refine ⟨D, hDc, ?_⟩
  intro s hs hconn x hx y hy
  have hopenL : IsOpen Tadpole.openLoop := Tadpole.isOpen_openLoop
  have hopenS : IsOpen Tadpole.openStem := Tadpole.isOpen_openStem
  have hcov : s ⊆ Tadpole.openLoop ∪ Tadpole.openStem := by
    intro w hw
    cases w with
    | branch => exact absurd (Or.inl (Or.inl rfl)) (hs hw)
    | loopPt r => exact Or.inl ⟨r, rfl⟩
    | stemPt r => exact Or.inr ⟨r, rfl⟩
  cases x with
  | branch => exact absurd (Or.inl (Or.inl rfl)) (hs hx)
  | loopPt r =>
    have hs_sub : s ⊆ Tadpole.openLoop := by
      intro z hz
      by_contra hzL
      have hzS : z ∈ Tadpole.openStem := (hcov hz).resolve_left hzL
      obtain ⟨w, _, hwL, hwS⟩ := hconn _ _ hopenL hopenS hcov ⟨_, hx, ⟨r, rfl⟩⟩ ⟨z, hz, hzS⟩
      rcases hwL with ⟨_, rfl⟩
      rcases hwS with ⟨_, h⟩
      cases h
    have himg : toCircle '' s ⊆ D₀ᶜ := by
      rintro _ ⟨z, hz, rfl⟩ hmem
      exact hs hz (Or.inl (Or.inr ⟨hs_sub hz, hmem⟩))
    exact htoCircle_inj (hs_sub hx) (hs_sub hy)
      (hD₀t _ himg (hconn.image toCircle htoCircle.continuousOn)
        (mem_image_of_mem toCircle hx) (mem_image_of_mem toCircle hy))
  | stemPt r =>
    have hs_sub : s ⊆ Tadpole.openStem := by
      intro z hz
      by_contra hzS
      have hzL : z ∈ Tadpole.openLoop := (hcov hz).resolve_right hzS
      obtain ⟨w, _, hwL, hwS⟩ := hconn _ _ hopenL hopenS hcov ⟨z, hz, hzL⟩ ⟨_, hx, ⟨r, rfl⟩⟩
      rcases hwL with ⟨_, rfl⟩
      rcases hwS with ⟨_, h⟩
      cases h
    have himg : stemCoord '' s ⊆ (range ((↑) : ℚ → ℝ))ᶜ := by
      rintro _ ⟨z, hz, rfl⟩ ⟨q, hq⟩
      obtain ⟨t, rfl⟩ := hs_sub hz
      change (q : ℝ) = t.val at hq
      exact hs hz (Or.inr ⟨⟨q, by rw [hq]; exact t.property.1, by rw [hq]; exact t.property.2⟩,
        trivial, congrArg Tadpole.stemPt (Subtype.ext hq)⟩)
    have heq := isTotallyDisconnected_compl_rat _ himg
      (hconn.image stemCoord hstemCoord.continuousOn)
      (mem_image_of_mem stemCoord hx) (mem_image_of_mem stemCoord hy)
    obtain ⟨t, rfl⟩ := hs_sub hy
    exact congrArg Tadpole.stemPt (Subtype.ext heq)

/-- The infinite cage has a countable dispersion set. -/
theorem infiniteCage_hasCountableDispersionSet :
    HasCountableDispersionSet InfiniteCage := by
  let D : Set InfiniteCage :=
    {p | p.val.1 ∈ range ((↑) : ℚ → ℝ) ∧ p.val.2.1 ∈ range ((↑) : ℚ → ℝ)}
  have hDc : D.Countable := by
    let g₁ : ℚ × ℚ → ℝ × ℝ × ℝ := fun p ↦ (p.1, p.2, 0)
    let g₂ : ℕ × ℚ → ℝ × ℝ × ℝ := fun p ↦
      (p.2, 2 * ((p.1 : ℝ) + 1), (p.2 : ℝ) * (1 / ((p.1 : ℝ) + 1) - p.2))
    have hsub : ((↑) : InfiniteCage → ℝ × ℝ × ℝ) '' D ⊆ range g₁ ∪ range g₂ := by
      rintro _ ⟨p, ⟨⟨qx, hqx⟩, ⟨qy, hqy⟩⟩, rfl⟩
      obtain ⟨m, hm⟩ := mem_iUnion.mp p.property
      rcases hm with (hA | hB) | hC
      · left
        refine ⟨(qx, qy), ?_⟩
        exact Prod.ext hqx (Prod.ext hqy (InfiniteCage.mem_segA.mp hA).2.2.2.symm)
      · left
        refine ⟨(qx, qy), ?_⟩
        exact Prod.ext hqx (Prod.ext hqy (InfiniteCage.mem_segB.mp hB).2.2.2.symm)
      · right
        have hC' := InfiniteCage.mem_arcC.mp hC
        refine ⟨(m, qx), ?_⟩
        exact Prod.ext hqx (Prod.ext hC'.2.2.1.symm (by dsimp [g₂]; rw [hqx, hC'.2.2.2]))
    have himgc : (((↑) : InfiniteCage → ℝ × ℝ × ℝ) '' D).Countable :=
      ((countable_range g₁).union (countable_range g₂)).mono hsub
    exact (himgc.preimage Subtype.val_injective).mono (subset_preimage_image _ _)
  refine ⟨D, hDc, ?_⟩
  intro s hs hconn p hp q hq
  have hy_const : ((fun z : InfiniteCage ↦ z.val.2.1) '' s).Subsingleton := by
    by_contra hnt
    rw [not_subsingleton_iff] at hnt
    obtain ⟨y₁, hy₁, y₂, hy₂, hne⟩ := hnt
    have hconn_y := hconn.image (fun z : InfiniteCage ↦ z.val.2.1)
      (continuous_fst.comp (continuous_snd.comp continuous_subtypeVal)).continuousOn
    have hIcc : Icc (min y₁ y₂) (max y₁ y₂) ⊆ (fun z : InfiniteCage ↦ z.val.2.1) '' s := by
      rcases lt_or_gt_of_ne hne with hlt | hlt
      · simpa [min_eq_left hlt.le, max_eq_right hlt.le] using hconn_y.Icc_subset hy₁ hy₂
      · simpa [min_eq_right hlt.le, max_eq_left hlt.le] using hconn_y.Icc_subset hy₂ hy₁
    have hlt : min y₁ y₂ < max y₁ y₂ := lt_of_le_of_ne min_le_max (by
      intro heq
      rcases lt_or_gt_of_ne hne with h | h <;>
        simp only [min_eq_left, max_eq_right, min_eq_right, max_eq_left, h.le] at heq <;>
        exact h.ne heq)
    obtain ⟨r₁, hr₁a, hr₁b⟩ := exists_rat_btwn hlt
    have hex_q : ∃ r : ℚ, min y₁ y₂ < r ∧ (r : ℝ) < max y₁ y₂ ∧ ∀ k : ℤ, (r : ℝ) ≠ k := by
      by_cases h1 : ∀ k : ℤ, (r₁ : ℝ) ≠ k
      · exact ⟨r₁, hr₁a, hr₁b, h1⟩
      · push Not at h1
        obtain ⟨k₁, hk₁⟩ := h1
        obtain ⟨r₂, hr₂a, hr₂b⟩ := exists_rat_btwn
          (show (r₁ : ℝ) < min ((r₁ : ℝ) + 1) (max y₁ y₂) from lt_min (by linarith) hr₁b)
        refine ⟨r₂, hr₁a.trans hr₂a, hr₂b.trans_le (min_le_right _ _), fun k hk ↦ ?_⟩
        have hlt1 : (k₁ : ℝ) < k := by linarith
        have hlt2 : (k : ℝ) < (k₁ : ℝ) + 1 := by
          linarith [min_le_left ((r₁ : ℝ) + 1) (max y₁ y₂)]
        have hk_gt : k₁ < k := by exact_mod_cast hlt1
        have : (k₁ : ℝ) + 1 ≤ k := by exact_mod_cast hk_gt
        linarith
    obtain ⟨r, hra, hrb, hr_ne⟩ := hex_q
    obtain ⟨z, hz, hzy⟩ := hIcc ⟨hra.le, hrb.le⟩
    have hx_rat : z.val.1 ∈ range ((↑) : ℚ → ℝ) := by
      obtain ⟨m, hm⟩ := mem_iUnion.mp z.property
      rcases hm with (hA | hB) | hC
      · exact ⟨1 / ((m : ℚ) + 1), by push_cast; exact (InfiniteCage.mem_segA.mp hA).1.symm⟩
      · exact ⟨0, by simp [(InfiniteCage.mem_segB.mp hB).1]⟩
      · exfalso
        have hC' := InfiniteCage.mem_arcC.mp hC
        exact hr_ne (2 * (m + 1 : ℤ)) (by push_cast; linarith [hC'.2.2.1, hzy])
    exact hs hz ⟨hx_rat, ⟨r, hzy.symm⟩⟩
  have hx_const : ((fun z : InfiniteCage ↦ z.val.1) '' s).Subsingleton := by
    by_contra hnt
    rw [not_subsingleton_iff] at hnt
    obtain ⟨x₁, hx₁, x₂, hx₂, hne⟩ := hnt
    have hconn_x := hconn.image (fun z : InfiniteCage ↦ z.val.1)
      (continuous_fst.comp continuous_subtypeVal).continuousOn
    have hIcc : Icc (min x₁ x₂) (max x₁ x₂) ⊆ (fun z : InfiniteCage ↦ z.val.1) '' s := by
      rcases lt_or_gt_of_ne hne with hlt | hlt
      · simpa [min_eq_left hlt.le, max_eq_right hlt.le] using hconn_x.Icc_subset hx₁ hx₂
      · simpa [min_eq_right hlt.le, max_eq_left hlt.le] using hconn_x.Icc_subset hx₂ hx₁
    have hlt : min x₁ x₂ < max x₁ x₂ := lt_of_le_of_ne min_le_max (by
      intro heq
      rcases lt_or_gt_of_ne hne with h | h <;>
        simp only [min_eq_left, max_eq_right, min_eq_right, max_eq_left, h.le] at heq <;>
        exact h.ne heq)
    obtain ⟨ir, hir, hir_mem⟩ := dense_irrational.exists_between hlt
    obtain ⟨z₁, hz₁, hz₁x⟩ := hIcc ⟨hir_mem.1.le, hir_mem.2.le⟩
    have hy_rat : z₁.val.2.1 ∈ range ((↑) : ℚ → ℝ) := by
      obtain ⟨m, hm⟩ := mem_iUnion.mp z₁.property
      rcases hm with (hA | hB) | hC
      · exact absurd ⟨1 / ((m : ℚ) + 1), by
          push_cast; exact (hz₁x.symm.trans (InfiniteCage.mem_segA.mp hA).1).symm⟩ hir
      · exact absurd ⟨0, by simp [hz₁x.symm.trans (InfiniteCage.mem_segB.mp hB).1]⟩ hir
      · exact ⟨2 * ((m : ℚ) + 1), by push_cast; exact (InfiniteCage.mem_arcC.mp hC).2.2.1.symm⟩
    obtain ⟨r, hra, hrb⟩ := exists_rat_btwn hlt
    obtain ⟨z₂, hz₂, hz₂x⟩ := hIcc ⟨hra.le, hrb.le⟩
    have hy_eq : z₂.val.2.1 = z₁.val.2.1 :=
      hy_const (mem_image_of_mem _ hz₂) (mem_image_of_mem _ hz₁)
    exact hs hz₂ ⟨⟨r, hz₂x.symm⟩, hy_eq.symm ▸ hy_rat⟩
  have h1 : p.val.1 = q.val.1 := hx_const (mem_image_of_mem _ hp) (mem_image_of_mem _ hq)
  have h2 : p.val.2.1 = q.val.2.1 := hy_const (mem_image_of_mem _ hp) (mem_image_of_mem _ hq)
  have hz_img : ((fun z : InfiniteCage ↦ z.val.2.2) '' s).Countable := by
    let vals : Set ℝ := {0} ∪ range (fun m : ℕ ↦ p.val.1 * (1 / ((m : ℝ) + 1) - p.val.1))
    have hvals : vals.Countable := (countable_singleton 0).union (countable_range _)
    refine hvals.mono ?_
    rintro _ ⟨z, hz, rfl⟩
    have hzx : z.val.1 = p.val.1 := hx_const (mem_image_of_mem _ hz) (mem_image_of_mem _ hp)
    obtain ⟨m, hm⟩ := mem_iUnion.mp z.property
    rcases hm with (hA | hB) | hC
    · exact Or.inl (InfiniteCage.mem_segA.mp hA).2.2.2
    · exact Or.inl (InfiniteCage.mem_segB.mp hB).2.2.2
    · exact Or.inr ⟨m, by dsimp; rw [← hzx, (InfiniteCage.mem_arcC.mp hC).2.2.2]⟩
  have h3 : p.val.2.2 = q.val.2.2 :=
    isTotallyDisconnected_of_countable_real hz_img _ Subset.rfl
      (hconn.image _ (continuous_snd.comp (continuous_snd.comp continuous_subtypeVal)).continuousOn)
      (mem_image_of_mem _ hp) (mem_image_of_mem _ hq)
  exact Subtype.ext (Prod.ext h1 (Prod.ext h2 h3))

/-- Nested angles has a countable dispersion set. -/
theorem nestedAngles_hasCountableDispersionSet :
    HasCountableDispersionSet NestedAngles := by
  have hfib_countable : ∀ x : ℝ,
      ((fun p : NestedAngles ↦ p.val.1) ⁻¹' {x}).Countable := by
    intro x
    let vals : Set ℝ := {0} ∪
      range (fun m : ℕ ↦ 1 - x / ((m : ℝ) + 2)) ∪
      range (fun m : ℕ ↦ 1 / ((m : ℝ) + 2))
    have hvals : vals.Countable :=
      ((countable_singleton 0).union (countable_range _)).union (countable_range _)
    have hsub : (fun p : NestedAngles ↦ p.val.1) ⁻¹' {x} ⊆
        (fun p : NestedAngles ↦ p.val.2) ⁻¹' vals := by
      intro p hp
      have hpx : p.val.1 = x := hp
      rcases p.property with h | h
      · obtain ⟨m, hm⟩ := mem_iUnion.mp h
        rcases hm with hseg | hhl
        · exact Or.inl (Or.inr ⟨m, by rw [← hpx]; exact hseg.2.2.symm⟩)
        · exact Or.inr ⟨m, hhl.2.symm⟩
      · exact Or.inl (Or.inl h)
    have hinj : InjOn (fun p : NestedAngles ↦ p.val.2)
        ((fun p : NestedAngles ↦ p.val.1) ⁻¹' {x}) := by
      intro a ha b hb hab
      exact Subtype.ext (Prod.ext (ha.trans hb.symm) hab)
    have hfin_sub : (fun p : NestedAngles ↦ p.val.1) ⁻¹' {x} ⊆
        ((fun p : NestedAngles ↦ p.val.1) ⁻¹' {x}) ∩ (fun p : NestedAngles ↦ p.val.2) ⁻¹' vals :=
      fun p hp ↦ ⟨hp, hsub hp⟩
    exact (countable_inter_preimage hvals hinj).mono hfin_sub
  refine hasCountableDispersionSet_of_continuous_fibers
    (f := fun p : NestedAngles ↦ p.val.1)
    (continuous_fst.comp continuous_subtypeVal)
    isTotallyDisconnected_compl_rat ?_ ?_
  · have heq : (fun p : NestedAngles ↦ p.val.1) ⁻¹' range ((↑) : ℚ → ℝ) =
        ⋃ q : ℚ, (fun p : NestedAngles ↦ p.val.1) ⁻¹' {(q : ℝ)} := by
      ext p; simp [eq_comm]
    rw [heq]
    exact countable_iUnion fun q ↦ hfib_countable q
  · intro x _ s hs hconn a ha b hb
    have himg_c : ((fun p : NestedAngles ↦ p.val.2) '' s).Countable :=
      ((hfib_countable x).mono hs).image _
    have h2 : a.val.2 = b.val.2 :=
      isTotallyDisconnected_of_countable_real himg_c _ Subset.rfl
        (hconn.image _ (continuous_snd.comp continuous_subtypeVal).continuousOn)
        (mem_image_of_mem _ ha) (mem_image_of_mem _ hb)
    exact Subtype.ext (Prod.ext ((hs ha).trans (hs hb).symm) h2)

/-- Nested rectangles has a countable dispersion set. -/
theorem nestedRectangles_hasCountableDispersionSet :
    HasCountableDispersionSet NestedRectangles := by
  let D : Set NestedRectangles :=
    {p | p.val.1 ∈ range ((↑) : ℚ → ℝ) ∧ p.val.2 ∈ range ((↑) : ℚ → ℝ)}
  have hDc : D.Countable :=
    ((countable_range _).prod (countable_range _)).preimage Subtype.val_injective
  refine ⟨D, hDc, ?_⟩
  intro s hs hconn p hp q hq
  -- Same 2-step argument: `y` is constant on `s`, then `x` is constant on `s`.
  have hy_const : ((fun z : NestedRectangles ↦ z.val.2) '' s).Subsingleton := by
    by_contra hnt
    rw [not_subsingleton_iff] at hnt
    obtain ⟨y₁, hy₁, y₂, hy₂, hne⟩ := hnt
    have hconn_y := hconn.image (fun z : NestedRectangles ↦ z.val.2)
      (continuous_snd.comp continuous_subtypeVal).continuousOn
    have hIcc : Icc (min y₁ y₂) (max y₁ y₂) ⊆ (fun z : NestedRectangles ↦ z.val.2) '' s := by
      rcases lt_or_gt_of_ne hne with hlt | hlt
      · simpa [min_eq_left hlt.le, max_eq_right hlt.le] using hconn_y.Icc_subset hy₁ hy₂
      · simpa [min_eq_right hlt.le, max_eq_left hlt.le] using hconn_y.Icc_subset hy₂ hy₁
    have hlt : min y₁ y₂ < max y₁ y₂ := lt_of_le_of_ne min_le_max (by
      intro heq
      rcases lt_or_gt_of_ne hne with h | h <;>
        simp only [min_eq_left, max_eq_right, min_eq_right, max_eq_left, h.le] at heq <;>
        exact h.ne heq)
    -- Pick a non-integer rational `r ∈ (min y₁ y₂, max y₁ y₂)`
    obtain ⟨r₁, hr₁a, hr₁b⟩ := exists_rat_btwn hlt
    have hex_q : ∃ r : ℚ, min y₁ y₂ < r ∧ (r : ℝ) < max y₁ y₂ ∧ ∀ k : ℤ, (r : ℝ) ≠ k := by
      by_cases h1 : ∀ k : ℤ, (r₁ : ℝ) ≠ k
      · exact ⟨r₁, hr₁a, hr₁b, h1⟩
      · push Not at h1
        obtain ⟨k₁, hk₁⟩ := h1
        obtain ⟨r₂, hr₂a, hr₂b⟩ := exists_rat_btwn
          (show (r₁ : ℝ) < min ((r₁ : ℝ) + 1) (max y₁ y₂) from
          lt_min (by linarith) hr₁b)
        refine ⟨r₂, hr₁a.trans hr₂a, hr₂b.trans_le (min_le_right _ _), fun k hk ↦ ?_⟩
        have hlt1 : (k₁ : ℝ) < k := by linarith
        have hlt2 : (k : ℝ) < (k₁ : ℝ) + 1 := by
          linarith [min_le_left ((r₁ : ℝ) + 1) (max y₁ y₂)]
        have hk_gt : k₁ < k := by exact_mod_cast hlt1
        have : (k₁ : ℝ) + 1 ≤ k := by exact_mod_cast hk_gt
        linarith
    obtain ⟨r, hra, hrb, hr_ne⟩ := hex_q
    obtain ⟨z, hz, hzy⟩ := hIcc ⟨hra.le, hrb.le⟩
    have hx_rat : z.val.1 ∈ range ((↑) : ℚ → ℝ) := by
      rcases z.property with hline | hrect
      · rcases abs_eq (by norm_num : (0 : ℝ) ≤ 1) |>.mp hline with h1 | h1
        · exact ⟨1, by simp [h1]⟩
        · exact ⟨-1, by simp [h1]⟩
      · obtain ⟨n, hn⟩ := mem_iUnion.mp hrect
        rcases hn with ⟨habs, _⟩ | ⟨habs, _⟩
        · rcases abs_eq (NestedRectangles.halfWidth_pos n).le |>.mp habs with h1 | h1
          · exact ⟨((n : ℚ) + 1) / ((n : ℚ) + 2), by push_cast; exact h1.symm⟩
          · exact ⟨-(((n : ℚ) + 1) / ((n : ℚ) + 2)), by push_cast; exact h1.symm⟩
        · rcases abs_eq (by positivity : (0 : ℝ) ≤ (n : ℝ) + 1) |>.mp habs with h1 | h1
          · exact absurd (hzy.symm.trans h1) (by simpa using hr_ne (n + 1 : ℤ))
          · exact absurd (hzy.symm.trans h1) (by simpa using hr_ne (-(n + 1 : ℤ)))
    exact hs hz ⟨hx_rat, ⟨r, hzy.symm⟩⟩
  have hx_const : ((fun z : NestedRectangles ↦ z.val.1) '' s).Subsingleton := by
    by_contra hnt
    rw [not_subsingleton_iff] at hnt
    obtain ⟨x₁, hx₁, x₂, hx₂, hne⟩ := hnt
    have hconn_x := hconn.image (fun z : NestedRectangles ↦ z.val.1)
      (continuous_fst.comp continuous_subtypeVal).continuousOn
    have hIcc : Icc (min x₁ x₂) (max x₁ x₂) ⊆ (fun z : NestedRectangles ↦ z.val.1) '' s := by
      rcases lt_or_gt_of_ne hne with hlt | hlt
      · simpa [min_eq_left hlt.le, max_eq_right hlt.le] using hconn_x.Icc_subset hx₁ hx₂
      · simpa [min_eq_right hlt.le, max_eq_left hlt.le] using hconn_x.Icc_subset hx₂ hx₁
    have hlt : min x₁ x₂ < max x₁ x₂ := lt_of_le_of_ne min_le_max (by
      intro heq
      rcases lt_or_gt_of_ne hne with h | h <;>
        simp only [min_eq_left, max_eq_right, min_eq_right, max_eq_left, h.le] at heq <;>
        exact h.ne heq)
    obtain ⟨ir, hir, hir_mem⟩ := dense_irrational.exists_between hlt
    obtain ⟨z₁, hz₁, hz₁x⟩ := hIcc ⟨hir_mem.1.le, hir_mem.2.le⟩
    have hy_rat : z₁.val.2 ∈ range ((↑) : ℚ → ℝ) := by
      rcases z₁.property with hline | hrect
      · exfalso
        rcases abs_eq (by norm_num : (0 : ℝ) ≤ 1) |>.mp hline with h1 | h1
        · exact hir ⟨1, by simp [hz₁x.symm.trans h1]⟩
        · exact hir ⟨-1, by simp [hz₁x.symm.trans h1]⟩
      · obtain ⟨n, hn⟩ := mem_iUnion.mp hrect
        rcases hn with ⟨habs, _⟩ | ⟨habs, _⟩
        · exfalso
          rcases abs_eq (NestedRectangles.halfWidth_pos n).le |>.mp habs with h1 | h1
          · exact hir ⟨((n : ℚ) + 1) / ((n : ℚ) + 2), by push_cast; exact (hz₁x.symm.trans h1).symm⟩
          · exact hir ⟨-(((n : ℚ) + 1) / ((n : ℚ) + 2)),
              by push_cast; exact (hz₁x.symm.trans h1).symm⟩
        · rcases abs_eq (by positivity : (0 : ℝ) ≤ (n : ℝ) + 1) |>.mp habs with h1 | h1
          · exact ⟨(n : ℚ) + 1, by push_cast; exact h1.symm⟩
          · exact ⟨-((n : ℚ) + 1), by push_cast; exact h1.symm⟩
    obtain ⟨r, hra, hrb⟩ := exists_rat_btwn hlt
    obtain ⟨z₂, hz₂, hz₂x⟩ := hIcc ⟨hra.le, hrb.le⟩
    have hy_eq : z₂.val.2 = z₁.val.2 :=
      hy_const (mem_image_of_mem _ hz₂) (mem_image_of_mem _ hz₁)
    exact hs hz₂ ⟨⟨r, hz₂x.symm⟩, hy_eq.symm ▸ hy_rat⟩
  exact Subtype.ext (Prod.ext
    (hx_const (mem_image_of_mem _ hp) (mem_image_of_mem _ hq))
    (hy_const (mem_image_of_mem _ hp) (mem_image_of_mem _ hq)))

/-- The wheel with detached spokes has a countable dispersion set. -/
theorem wheelDetachedSpokes_hasCountableDispersionSet :
    HasCountableDispersionSet WheelDetachedSpokes := by
  let D : Set WheelDetachedSpokes :=
    {p | p.val = 0 ∨ ∃ n : ℕ, ∃ q : ℚ, p.val = WheelDetachedSpokes.pt n q}
  have hDc : D.Countable := by
    let g : ℕ × ℚ → ℝ × ℝ := fun p ↦ WheelDetachedSpokes.pt p.1 p.2
    have hsub : ((↑) : WheelDetachedSpokes → ℝ × ℝ) '' D ⊆ {0} ∪ range g := by
      rintro _ ⟨p, hp, rfl⟩
      rcases hp with h0 | ⟨n, q, hq⟩
      · exact Or.inl h0
      · exact Or.inr ⟨(n, q), hq.symm⟩
    have himgc : (((↑) : WheelDetachedSpokes → ℝ × ℝ) '' D).Countable :=
      ((countable_singleton 0).union (countable_range g)).mono hsub
    exact (himgc.preimage Subtype.val_injective).mono (subset_preimage_image _ _)
  refine ⟨D, hDc, ?_⟩
  intro s hs hconn x hx y hy
  have hpos : ∀ p ∈ ((↑) : WheelDetachedSpokes → ℝ × ℝ) '' s,
      0 < WheelDetachedSpokes.sqNorm p := by
    rintro _ ⟨z, hz, rfl⟩
    have hne : z.val ≠ 0 := fun h0 ↦ hs hz (Or.inl h0)
    have hsq : WheelDetachedSpokes.sqNorm z.val = z.val.1 ^ 2 + z.val.2 ^ 2 := rfl
    rw [hsq]
    by_contra hle
    push Not at hle
    have h1 : z.val.1 = 0 := by nlinarith [sq_nonneg z.val.1, sq_nonneg z.val.2]
    have h2 : z.val.2 = 0 := by nlinarith [sq_nonneg z.val.1, sq_nonneg z.val.2]
    exact hne (Prod.ext h1 h2)
  obtain ⟨n, hxn⟩ := WheelDetachedSpokes.exists_mem_spoke x.property
    (hpos x.val (mem_image_of_mem _ hx))
  have hs_spoke : ((↑) : WheelDetachedSpokes → ℝ × ℝ) '' s ⊆ WheelDetachedSpokes.spoke n :=
    WheelDetachedSpokes.subset_spoke_of_isPreconnected
      (hconn.image _ continuous_subtypeVal.continuousOn)
      (by rintro _ ⟨z, _, rfl⟩; exact z.property)
      hpos (mem_image_of_mem _ hx) hxn
  let rad : WheelDetachedSpokes → ℝ := fun z ↦ Real.sqrt (WheelDetachedSpokes.sqNorm z.val)
  have hrad : Continuous rad :=
    Real.continuous_sqrt.comp (WheelDetachedSpokes.continuous_sqNorm.comp continuous_subtypeVal)
  have himg : rad '' s ⊆ (range ((↑) : ℚ → ℝ))ᶜ := by
    rintro _ ⟨z, hz, rfl⟩ ⟨q, hq⟩
    obtain ⟨t, ht, hzt⟩ := hs_spoke (mem_image_of_mem _ hz)
    have htpos : 0 < t := (WheelDetachedSpokes.half_pow_pos n).trans_le ht.1
    have hrad_t : rad z = t := by
      simp only [rad, ← hzt, WheelDetachedSpokes.sqNorm_pt, Real.sqrt_sq htpos.le]
    have hqt : (q : ℝ) = t := hq.trans hrad_t
    exact hs hz (Or.inr ⟨n, q, by rw [← hzt, hqt]⟩)
  have hrad_eq : rad x = rad y :=
    isTotallyDisconnected_compl_rat _ himg (hconn.image rad hrad.continuousOn)
      (mem_image_of_mem rad hx) (mem_image_of_mem rad hy)
  obtain ⟨tx, htx, hxt⟩ := hs_spoke (mem_image_of_mem _ hx)
  obtain ⟨ty, hty, hyt⟩ := hs_spoke (mem_image_of_mem _ hy)
  have htx_pos : 0 < tx := (WheelDetachedSpokes.half_pow_pos n).trans_le htx.1
  have hty_pos : 0 < ty := (WheelDetachedSpokes.half_pow_pos n).trans_le hty.1
  have htx_eq : rad x = tx := by
    simp only [rad, ← hxt, WheelDetachedSpokes.sqNorm_pt, Real.sqrt_sq htx_pos.le]
  have hty_eq : rad y = ty := by
    simp only [rad, ← hyt, WheelDetachedSpokes.sqNorm_pt, Real.sqrt_sq hty_pos.le]
  apply Subtype.ext
  rw [← hxt, ← hyt, ← htx_eq, ← hty_eq, hrad_eq]

end TopologyByExample.Theorems.DispersionSetOnlyMainClosures

end

end _Consolidated_008

-- Source: TopologyByExample.Theorems.FiniteArcCovers
section _Consolidated_009

/-!
# Finite arc covers and the components they meet

A finite union of embedded arcs and singleton sets meets only finitely many
components of any one-point complement. Removing a point from an embedded
interval splits its parameter set into at most two connected pieces. This
finite bound supplies unused branches when extending a finite-tree embedding
at a point of infinite order.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
noncomputable section

open Set Topology unitInterval

namespace TopologyByExample.DendriteTheory

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- An interval map parametrizes either an embedded arc or a singleton. -/
def IsArcMap (f : C(I, X)) : Prop := Function.Injective f ∨ (range f).Subsingleton

/-- The space is covered by finitely many actual arcs and singleton sets. -/
def HasFiniteArcCover (X : Type*) [TopologicalSpace X] : Prop :=
  ∃ F : Finset C(I, X), (∀ f ∈ F, IsArcMap f) ∧ ∀ x, ∃ f ∈ F, x ∈ range f

/-- The unit interval has a one-arc cover. -/
theorem hasFiniteArcCover_unitInterval : HasFiniteArcCover I := by
  classical
  refine ⟨{ContinuousMap.id I}, ?_, ?_⟩
  · intro f hf
    have hf' : f = ContinuousMap.id I := Finset.mem_singleton.mp hf
    subst f
    exact Or.inl Function.injective_id
  · intro x
    exact ⟨ContinuousMap.id I, Finset.mem_singleton_self _, x, rfl⟩

/-- A singleton space has a one-piece constant arc cover. -/
theorem hasFiniteArcCover_of_subsingleton [Subsingleton X] [Nonempty X] : HasFiniteArcCover X := by
  classical
  let x : X := Classical.choice inferInstance
  refine ⟨{ContinuousMap.const I x}, ?_, ?_⟩
  · intro f _
    exact Or.inr (fun _ _ _ _ ↦ Subsingleton.elim _ _)
  · intro y
    exact ⟨ContinuousMap.const I x, Finset.mem_singleton_self _, 0, Subsingleton.elim _ _⟩

/-- Injective continuous maps preserve the arc-or-singleton condition. -/
theorem IsArcMap.comp {g : C(I, X)} (hg : IsArcMap g) (f : C(X, Y))
    (hf : Function.Injective f) : IsArcMap (f.comp g) := by
  rcases hg with hg | hg
  · exact Or.inl (hf.comp hg)
  · apply Or.inr
    change (range (f ∘ g)).Subsingleton
    rw [range_comp]
    exact hg.image f

/-- A continuous bijection transports finite arc covers. -/
theorem HasFiniteArcCover.map (hX : HasFiniteArcCover X) (f : C(X, Y))
    (hf : Function.Bijective f) : HasFiniteArcCover Y := by
  classical
  obtain ⟨F, hF, hcover⟩ := hX
  refine ⟨F.image (fun g ↦ f.comp g), ?_, ?_⟩
  · intro g hg
    obtain ⟨g₀, hg₀, he⟩ := Finset.mem_image.mp hg
    subst g
    exact (hF g₀ hg₀).comp f hf.1
  · intro y
    obtain ⟨x, rfl⟩ := hf.2 y
    obtain ⟨g, hg, t, ht⟩ := hcover x
    exact ⟨f.comp g, Finset.mem_image.mpr ⟨g, hg, rfl⟩, t, congrArg f ht⟩

/-- The connected components of a puncture which are met by a specified subset. -/
def componentTrace (c : X) (S : Set X) : Set (ConnectedComponents ({c}ᶜ : Set X)) :=
  ConnectedComponents.mk '' ((Subtype.val : ({c}ᶜ : Set X) → X) ⁻¹' S)

/-- Taking component traces commutes with unions. -/
theorem componentTrace_union (c : X) (S T : Set X) :
    componentTrace c (S ∪ T) = componentTrace c S ∪ componentTrace c T := by
  simp only [componentTrace, preimage_union, image_union]

/-- The punctured point itself makes no contribution to a component trace. -/
theorem componentTrace_diff_singleton (c : X) (S : Set X) :
    componentTrace c (S \ {c}) = componentTrace c S := by
  unfold componentTrace
  congr 1
  ext x
  exact and_iff_left x.property

/-- A finite set meets only finitely many puncture components. -/
theorem finite_componentTrace_of_finite (c : X) {S : Set X} (hS : S.Finite) :
    (componentTrace c S).Finite :=
  (hS.preimage Subtype.val_injective.injOn).image ConnectedComponents.mk

/-- A connected set avoiding the puncture meets at most one component. -/
theorem subsingleton_componentTrace (c : X) {S : Set X} (hS : IsPreconnected S)
    (hc : c ∉ S) : (componentTrace c S).Subsingleton := by
  have hsub : S ⊆ ({c} : Set X)ᶜ := fun x hx he ↦ hc ((mem_singleton_iff.mp he) ▸ hx)
  have hpre : IsPreconnected ((Subtype.val : ({c}ᶜ : Set X) → X) ⁻¹' S) := by
    apply Topology.IsInducing.subtypeVal.isPreconnected_image.mp
    rw [image_preimage_eq_inter_range, Subtype.range_val, inter_eq_left.mpr hsub]
    exact hS
  rintro a ⟨x, hx, rfl⟩ b ⟨y, hy, rfl⟩
  exact ConnectedComponents.coe_eq_coe'.mpr (hpre.subset_connectedComponent hy hx)

/-- An embedded arc meets only finitely many components of a one-point complement. -/
theorem finite_componentTrace_arc (c : X) (f : C(I, X)) (hf : Function.Injective f) :
    (componentTrace c (range f)).Finite := by
  by_cases hc : c ∈ range f
  · obtain ⟨t, rfl⟩ := hc
    have he : range f \ {f t} = f '' Iio t ∪ f '' Ioi t := by
      ext x
      constructor
      · rintro ⟨⟨u, rfl⟩, hu⟩
        have hut : u ≠ t := fun h ↦ hu (mem_singleton_iff.mpr (congrArg f h))
        rcases lt_or_gt_of_ne hut with h | h
        · exact Or.inl ⟨u, h, rfl⟩
        · exact Or.inr ⟨u, h, rfl⟩
      · rintro (⟨u, hu, rfl⟩ | ⟨u, hu, rfl⟩)
        · exact ⟨mem_range_self u, fun h ↦
            (ne_of_lt hu) (congrArg Subtype.val (hf (mem_singleton_iff.mp h)))⟩
        · exact ⟨mem_range_self u, fun h ↦
            (ne_of_gt hu) (congrArg Subtype.val (hf (mem_singleton_iff.mp h)))⟩
    rw [← componentTrace_diff_singleton, he, componentTrace_union]
    apply Set.Finite.union
    · apply (subsingleton_componentTrace (f t)
        (isPreconnected_Iio.image f f.continuous.continuousOn) ?_).finite
      rintro ⟨u, hu, huf⟩
      exact (ne_of_lt hu) (congrArg Subtype.val (hf huf))
    · apply (subsingleton_componentTrace (f t)
        (isPreconnected_Ioi.image f f.continuous.continuousOn) ?_).finite
      rintro ⟨u, hu, huf⟩
      exact (ne_of_gt hu) (congrArg Subtype.val (hf huf))
  · exact (subsingleton_componentTrace c (isPreconnected_range f.continuous) hc).finite

/-- An arc or singleton meets only finitely many puncture components. -/
theorem IsArcMap.finite_componentTrace {f : C(I, X)} (hf : IsArcMap f) (c : X) :
    (componentTrace c (range f)).Finite := by
  rcases hf with hf | hf
  · exact finite_componentTrace_arc c f hf
  · exact finite_componentTrace_of_finite c hf.finite

/-- A finite-arc image meets only finitely many components at any puncture of the target. -/
theorem HasFiniteArcCover.finite_componentTrace_image (hX : HasFiniteArcCover X)
    (f : C(X, Y)) (hf : Function.Injective f) (c : Y) :
    (componentTrace c (range f)).Finite := by
  obtain ⟨F, hF, hcover⟩ := hX
  have he : range f = ⋃ g ∈ F, range (f.comp g) := by
    ext y
    constructor
    · rintro ⟨x, rfl⟩
      obtain ⟨g, hg, t, ht⟩ := hcover x
      exact mem_iUnion₂.mpr ⟨g, hg, t, congrArg f ht⟩
    · intro hy
      obtain ⟨g, _, t, rfl⟩ := mem_iUnion₂.mp hy
      exact mem_range_self (g t)
  rw [he]
  simp only [componentTrace, preimage_iUnion, image_iUnion]
  exact F.finite_toSet.biUnion fun g hg ↦ ((hF g hg).comp f hf).finite_componentTrace c

/-- A union of two finite arc covers is again a finite arc cover. -/
theorem HasFiniteArcCover.union {S T : Set X} (hS : HasFiniteArcCover S)
    (hT : HasFiniteArcCover T) : HasFiniteArcCover (S ∪ T : Set X) := by
  classical
  obtain ⟨F, hF, hFc⟩ := hS
  obtain ⟨G, hG, hGc⟩ := hT
  let f : C(S, (S ∪ T : Set X)) :=
    ⟨fun x ↦ ⟨x.val, Or.inl x.property⟩, continuous_subtypeVal.subtype_mk _⟩
  let g : C(T, (S ∪ T : Set X)) :=
    ⟨fun x ↦ ⟨x.val, Or.inr x.property⟩, continuous_subtypeVal.subtype_mk _⟩
  have hf : Function.Injective f := fun _ _ he ↦
    Subtype.ext (congrArg (fun z : (S ∪ T : Set X) ↦ z.val) he)
  have hg : Function.Injective g := fun _ _ he ↦
    Subtype.ext (congrArg (fun z : (S ∪ T : Set X) ↦ z.val) he)
  refine ⟨F.image (fun a ↦ f.comp a) ∪ G.image (fun a ↦ g.comp a), ?_, ?_⟩
  · intro a ha
    rcases Finset.mem_union.mp ha with ha | ha
    · obtain ⟨b, hb, he⟩ := Finset.mem_image.mp ha
      subst a
      exact (hF b hb).comp f hf
    · obtain ⟨b, hb, he⟩ := Finset.mem_image.mp ha
      subst a
      exact (hG b hb).comp g hg
  · intro x
    rcases x.property with hx | hx
    · obtain ⟨a, ha, t, ht⟩ := hFc ⟨x.val, hx⟩
      refine ⟨f.comp a, Finset.mem_union_left _ (Finset.mem_image.mpr ⟨a, ha, rfl⟩), t, ?_⟩
      exact Subtype.ext (congrArg (fun z : S ↦ z.val) ht)
    · obtain ⟨a, ha, t, ht⟩ := hGc ⟨x.val, hx⟩
      refine ⟨g.comp a, Finset.mem_union_right _ (Finset.mem_image.mpr ⟨a, ha, rfl⟩), t, ?_⟩
      exact Subtype.ext (congrArg (fun z : T ↦ z.val) ht)

/-- Attaching one interval preserves a finite arc cover. -/
theorem HasFiniteArcCover.attachment (hX : HasFiniteArcCover X) (p : X) :
    HasFiniteArcCover (ArcAttachment.Space p) := by
  classical
  obtain ⟨F, hF, hcover⟩ := hX
  refine ⟨insert (ArcAttachment.arm p) (F.image (fun f ↦ (ArcAttachment.base p).comp f)),
    ?_, ?_⟩
  · intro f hf
    rcases Finset.mem_insert.mp hf with he | hf
    · subst f
      exact Or.inl (ArcAttachment.injective_arm p)
    · obtain ⟨g, hg, he⟩ := Finset.mem_image.mp hf
      subst f
      exact (hF g hg).comp _ (ArcAttachment.injective_base p)
  · intro z
    have hz : z ∈ range (ArcAttachment.base p) ∪ range (ArcAttachment.arm p) :=
      ArcAttachment.range_base_union_range_arm p ▸ mem_univ z
    rcases hz with ⟨x, rfl⟩ | ⟨t, rfl⟩
    · obtain ⟨f, hf, t, ht⟩ := hcover x
      exact ⟨(ArcAttachment.base p).comp f,
        Finset.mem_insert_of_mem (Finset.mem_image.mpr ⟨f, hf, rfl⟩), t,
        congrArg (ArcAttachment.base p) ht⟩
    · exact ⟨ArcAttachment.arm p, Finset.mem_insert_self _ _, t, rfl⟩

variable [T2Space X] [LocallyPathConnectedSpace X] [InjectivelyPathConnectedSpace X]
variable (hX : NoSimpleClosedCurve X)

include hX in
/-- The intrinsic arc between two points has a one-piece arc cover, including degeneracy. -/
theorem hasFiniteArcCover_arcHull (a b : X) : HasFiniteArcCover (arcHull a b) := by
  by_cases hab : a = b
  · subst b
    rw [arcHull_self]
    exact hasFiniteArcCover_of_subsingleton
  · obtain ⟨p, hp⟩ := InjectivelyPathConnectedSpace.exists_injective_path a b hab
    have hr := range_eq_arcHull hX p hp
    let f : C(I, arcHull a b) :=
      ⟨fun t ↦ ⟨p t, hr ▸ mem_range_self t⟩, p.continuous.subtype_mk _⟩
    apply hasFiniteArcCover_unitInterval.map f
    refine ⟨fun u v he ↦ hp (congrArg Subtype.val he), ?_⟩
    intro x
    have hx : x.val ∈ range p := by rw [hr]; exact x.property
    obtain ⟨t, ht⟩ := hx
    exact ⟨t, Subtype.ext ht⟩

include hX in
/-- Every rooted finite arc hull has a finite arc cover as an actual subspace. -/
theorem hasFiniteArcCover_finiteArcHull (a : X) (F : Finset X) :
    HasFiniteArcCover (finiteArcHull a F) := by
  classical
  induction F using Finset.induction_on with
  | empty =>
    rw [finiteArcHull_empty]
    exact hasFiniteArcCover_of_subsingleton
  | @insert b F _ ih =>
    rw [finiteArcHull_insert]
    exact (hasFiniteArcCover_arcHull hX a b).union ih

end TopologyByExample.DendriteTheory

end
end

end _Consolidated_009

-- Source: TopologyByExample.Theorems.DendritePrefixTrees
section _Consolidated_010

/-!
# A sequence adding at most one source arc at a time

Finite initial segments of a dense sequence determine rooted finite arc hulls.
At each step either the hull is unchanged or one actual gate arc is added.
The first-point retractions converge uniformly to the identity. The endpoints
and all future gate centers form a prescribed countable set, available before
any target embeddings are chosen.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
noncomputable section

open Set Topology Metric

namespace TopologyByExample.DendriteTheory

variable {X : Type*} [MetricSpace X] [LocallyPathConnectedSpace X]
variable [InjectivelyPathConnectedSpace X] (hX : NoSimpleClosedCurve X) (a : X) (d : ℕ → X)

/-- The endpoints occurring before a given index. -/
def prefixVertices (n : ℕ) : Finset X := by
  classical
  exact (Finset.range n).image d

/-- The finite hull generated by an initial segment of the chosen sequence. -/
def prefixCarrier (n : ℕ) : Set X := finiteArcHull a (prefixVertices d n)

/-- The actual subspace at a stage of the single-arc approximation. -/
abbrev PrefixStage (n : ℕ) := prefixCarrier a d n

include hX in
/-- Prefix hulls are compact. -/
theorem isCompact_prefixCarrier (n : ℕ) : IsCompact (prefixCarrier a d n) :=
  isCompact_finiteArcHull hX a _

include hX in
/-- The actual prefix subspace is compact. -/
theorem compactSpace_prefixStage (n : ℕ) : CompactSpace (PrefixStage a d n) :=
  isCompact_iff_compactSpace.mp (isCompact_prefixCarrier hX a d n)

omit [LocallyPathConnectedSpace X] [InjectivelyPathConnectedSpace X] in
/-- Each prefix hull contains the root. -/
theorem root_mem_prefixCarrier (n : ℕ) : a ∈ prefixCarrier a d n :=
  root_mem_finiteArcHull a _

instance (n : ℕ) : Nonempty (PrefixStage a d n) := ⟨⟨a, root_mem_prefixCarrier a d n⟩⟩

include hX in
/-- Prefix hulls are connected. -/
theorem isPreconnected_prefixCarrier (n : ℕ) : IsPreconnected (prefixCarrier a d n) :=
  isPreconnected_finiteArcHull hX a _

include hX in
/-- Prefix hulls have actual finite arc covers. -/
theorem hasFiniteArcCover_prefixCarrier (n : ℕ) : HasFiniteArcCover (PrefixStage a d n) :=
  hasFiniteArcCover_finiteArcHull hX a _

omit [MetricSpace X] [LocallyPathConnectedSpace X] [InjectivelyPathConnectedSpace X] in
/-- Prefix endpoint sets are increasing. -/
theorem monotone_prefixVertices : Monotone (prefixVertices d) := by
  classical
  intro m n hmn
  exact Finset.image_mono d (Finset.range_mono hmn)

omit [LocallyPathConnectedSpace X] [InjectivelyPathConnectedSpace X] in
/-- Prefix hulls are increasing. -/
theorem monotone_prefixCarrier : Monotone (prefixCarrier a d) := fun _ _ hmn ↦
  finiteArcHull_mono a (monotone_prefixVertices d hmn)

omit [LocallyPathConnectedSpace X] [InjectivelyPathConnectedSpace X] in
/-- The initial prefix hull consists only of its root. -/
theorem prefixCarrier_zero : prefixCarrier a d 0 = {a} := by
  simp [prefixCarrier, prefixVertices, finiteArcHull_empty]

omit [LocallyPathConnectedSpace X] [InjectivelyPathConnectedSpace X] in
/-- One step adds just the arc from the root to the next chosen point. -/
theorem prefixCarrier_succ (n : ℕ) :
    prefixCarrier a d (n + 1) = arcHull a (d n) ∪ prefixCarrier a d n := by
  classical
  simp only [prefixCarrier, prefixVertices, Finset.range_add_one, Finset.image_insert,
    finiteArcHull_insert]

include hX in
/-- A redundant chosen point leaves the prefix hull unchanged. -/
theorem prefixCarrier_succ_eq (n : ℕ) (hn : d n ∈ prefixCarrier a d n) :
    prefixCarrier a d (n + 1) = prefixCarrier a d n := by
  rw [prefixCarrier_succ]
  exact union_eq_right.mpr (arcHull_subset (isPreconnected_prefixCarrier hX a d n)
    (root_mem_prefixCarrier a d n) hn)

/-- The actual first-point retraction onto a prefix hull. -/
def prefixCoordinate (n : ℕ) : C(X, PrefixStage a d n) :=
  finiteTreeRetraction hX a (prefixVertices d n)

/-- Prefix retractions fix the prefix hull pointwise. -/
theorem prefixCoordinate_apply (n : ℕ) (x : PrefixStage a d n) :
    prefixCoordinate hX a d n x.val = x := finiteTreeRetraction_apply hX a _ x

/-- Every prefix retraction is onto. -/
theorem surjective_prefixCoordinate (n : ℕ) : Function.Surjective (prefixCoordinate hX a d n) :=
  surjective_finiteTreeRetraction hX a _

/-- Nested prefix retractions commute exactly. -/
theorem prefixCoordinate_comp {m n : ℕ} (hmn : m ≤ n) (x : X) :
    prefixCoordinate hX a d m (prefixCoordinate hX a d n x).val =
      prefixCoordinate hX a d m x :=
  finiteTreeRetraction_comp hX a (monotone_prefixVertices d hmn) x

/-- The next source attachment point is determined before any target embedding. -/
def prefixGate (n : ℕ) : PrefixStage a d n :=
  gatePoint (prefixCarrier a d n) (isCompact_prefixCarrier hX a d n).isClosed
    ⟨a, root_mem_prefixCarrier a d n⟩ (d n)

/-- The enlarged hull is exactly the old hull together with its new gate arc. -/
theorem prefixCarrier_succ_gate (n : ℕ) : prefixCarrier a d (n + 1) =
    gateAttachmentCarrier (prefixCarrier a d n) (isCompact_prefixCarrier hX a d n).isClosed
      ⟨a, root_mem_prefixCarrier a d n⟩ (d n) := by
  rw [prefixCarrier_succ, arcHull_union_eq_gateArc_union hX
    (isCompact_prefixCarrier hX a d n).isClosed ⟨a, root_mem_prefixCarrier a d n⟩
    (isPreconnected_prefixCarrier hX a d n) (root_mem_prefixCarrier a d n)]
  exact union_comm _ _

/-- Every future attachment center and chosen endpoint is in a fixed countable marked set. -/
def sourceMarks : Set X := range d ∪ range (fun n ↦ (prefixGate hX a d n).val) ∪ {a}

/-- The prescribed source marks are countable. -/
theorem countable_sourceMarks : (sourceMarks hX a d).Countable :=
  ((countable_range d).union (countable_range _)).union (countable_singleton a)

/-- Every new source endpoint is marked. -/
theorem endpoint_mem_sourceMarks (n : ℕ) : d n ∈ sourceMarks hX a d :=
  Or.inl (Or.inl (mem_range_self n))

/-- Every gate at which a future source arc is attached is marked. -/
theorem gate_mem_sourceMarks (n : ℕ) : (prefixGate hX a d n).val ∈ sourceMarks hX a d :=
  Or.inl (Or.inr (mem_range_self n))

/-- The initial source root is marked. -/
theorem root_mem_sourceMarks : a ∈ sourceMarks hX a d := Or.inr rfl

variable [CompactSpace X]

/-- Dense endpoints make every sufficiently late prefix retraction uniformly close to identity. -/
theorem prefixCoordinate_eventually_close (hd : DenseRange d) {ε : ℝ} (hε : 0 < ε) :
    ∃ N, ∀ n, N ≤ n → ∀ x : X, dist (prefixCoordinate hX a d n x).val x < ε := by
  classical
  obtain ⟨δ, hδ, hgate⟩ := exists_small_gate_radius hX hε
  have hcover : (univ : Set X) ⊆ ⋃ i, ball (d i) δ := by
    intro x _
    obtain ⟨i, hi⟩ := hd.exists_dist_lt x hδ
    exact mem_iUnion.mpr ⟨i, hi⟩
  obtain ⟨F, hF⟩ := (isCompact_univ : IsCompact (univ : Set X)).elim_finite_subcover
    (fun i ↦ ball (d i) δ) (fun _ ↦ isOpen_ball) hcover
  refine ⟨F.sup id + 1, ?_⟩
  intro n hn x
  apply hgate _ (isCompact_prefixCarrier hX a d n).isClosed
    ⟨a, root_mem_prefixCarrier a d n⟩ (isPreconnected_prefixCarrier hX a d n) ?_ x
  intro z
  obtain ⟨i, hi, hzi⟩ := mem_iUnion₂.mp (hF (mem_univ z))
  have hiN : i ≤ F.sup id := Finset.le_sup (f := id) hi
  have hin : i < n := by omega
  exact ⟨d i, mem_finiteArcHull
    (Finset.mem_image.mpr ⟨i, Finset.mem_range.mpr hin, rfl⟩), hzi⟩

/-- Every sufficiently late prefix coordinate has uniformly small fibers. -/
theorem prefixCoordinate_eventually_small (hd : DenseRange d) {ε : ℝ} (hε : 0 < ε) :
    ∃ N, ∀ n, N ≤ n → ArcLike.HasSmallFibers (prefixCoordinate hX a d n) ε := by
  obtain ⟨N, hN⟩ := prefixCoordinate_eventually_close hX a d hd (ε := ε / 3) (by positivity)
  refine ⟨N, fun n hn x y he ↦ ?_⟩
  have hx := hN n hn x
  have hy := hN n hn y
  have htri := dist_triangle x (prefixCoordinate hX a d n x).val y
  rw [dist_comm x (prefixCoordinate hX a d n x).val, he] at htri
  rw [he] at hx
  linarith

end TopologyByExample.DendriteTheory

end
end

end _Consolidated_010

-- Source: TopologyByExample.Theorems.DendritePrefixAttachments
section _Consolidated_011

/-!
# Exact attachment coordinates for a new prefix hull

A nonredundant step of the prefix construction is homeomorphic to attaching
one interval at its predetermined first-point gate. The homeomorphism fixes
the old hull, parametrizes the new arc, and identifies the old retraction
with the attachment projection.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
noncomputable section

open Set Topology unitInterval

namespace TopologyByExample.DendriteTheory

variable {X : Type*} [MetricSpace X] [CompactSpace X] [LocallyPathConnectedSpace X]
variable [InjectivelyPathConnectedSpace X] (hX : NoSimpleClosedCurve X) (a : X) (d : ℕ → X)
variable (n : ℕ) (hn : d n ∉ prefixCarrier a d n)

/-- The new source arc, with its actual injective parametrization. -/
def prefixArc : Path (prefixGate hX a d n).val (d n) :=
  gateArc (prefixCarrier a d n) (isCompact_prefixCarrier hX a d n).isClosed
    ⟨a, root_mem_prefixCarrier a d n⟩ (d n) hn

omit [CompactSpace X] in
/-- The new source parametrization is injective. -/
theorem injective_prefixArc : Function.Injective (prefixArc hX a d n hn) :=
  injective_gateArc _ _ _ _ hn

/-- A nonredundant prefix step is an actual single-interval attachment. -/
def prefixAttachmentHomeomorph :
    ArcAttachment.Space (prefixGate hX a d n) ≃ₜ PrefixStage a d (n + 1) :=
  (gateAttachmentHomeomorph hX (prefixCarrier a d n)
    (isCompact_prefixCarrier hX a d n).isClosed ⟨a, root_mem_prefixCarrier a d n⟩
      (d n) hn).trans (Homeomorph.setCongr (prefixCarrier_succ_gate hX a d n).symm)

/-- The attachment homeomorphism fixes every point of the old hull. -/
theorem prefixAttachmentHomeomorph_base (x : PrefixStage a d n) :
    (prefixAttachmentHomeomorph hX a d n hn
      (ArcAttachment.base (prefixGate hX a d n) x)).val = x.val :=
  gateAttachmentHomeomorph_base hX _ _ _ _ hn x

/-- The new arm follows its source gate arc exactly. -/
theorem prefixAttachmentHomeomorph_arm (t : I) :
    (prefixAttachmentHomeomorph hX a d n hn
      (ArcAttachment.arm (prefixGate hX a d n) t)).val = prefixArc hX a d n hn t :=
  gateAttachmentMap_arm _ _ _ _ hn t

/-- The old first-point retraction is precisely the attachment projection. -/
theorem prefixCoordinate_attachment (z : ArcAttachment.Space (prefixGate hX a d n)) :
    prefixCoordinate hX a d n (prefixAttachmentHomeomorph hX a d n hn z).val =
      ArcAttachment.projection (prefixGate hX a d n) z := by
  apply Subtype.ext
  exact gateMap_gateAttachmentMap hX _ _ _ _ hn (isPreconnected_prefixCarrier hX a d n) z

end TopologyByExample.DendriteTheory

end
end

end _Consolidated_011

-- Source: TopologyByExample.Theorems.LocalMoreBoundary
section _Consolidated_012

/-!
# Euclidean charts cannot cross a boundary

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.LocalMore

open LocalModels Metric

variable {E : Type} [NormedAddCommGroup E] [NormedSpace ℝ E]

private theorem retract_contra {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y]
    [ContractibleSpace Y] (i : X → Y) (r : Y → X) (hi : Continuous i) (hr : Continuous r)
    (hri : Function.LeftInverse r i) : ContractibleSpace X := by
  rw [contractible_iff_id_nullhomotopic]
  let f : C(X, Y) := ⟨i, hi⟩
  let g : C(Y, X) := ⟨r, hr⟩
  have he : g.comp ((ContinuousMap.id Y).comp f) = ContinuousMap.id X :=
    ContinuousMap.ext fun x ↦ hri x
  rw [← he]
  exact ((id_nullhomotopic Y).comp_left f).comp_right g

private def half (f : E →L[ℝ] ℝ) := {x : E | 0 ≤ f x}

private def origin (f : E →L[ℝ] ℝ) : half f := ⟨0, by simp [half]⟩

private theorem inside (f : E →L[ℝ] ℝ) {w : E} (hw : 0 < f w) {r : ℝ} (hr : 0 < r) :
    ∃ z ∈ ball (0 : E) r, 0 < f z := by
  have h : Continuous (fun t : ℝ ↦ t • w) := by fun_prop
  have ht := h.continuousAt (x := 0)
  obtain ⟨t, ht', ht''⟩ := Filter.nonempty_of_mem (inter_mem self_mem_nhdsWithin
    (mem_nhdsWithin_of_mem_nhds (ht (isOpen_ball.mem_nhds
      (show (0 : ℝ) • w ∈ ball (0 : E) r by simpa using hr)))) :
    Ioi (0 : ℝ) ∩ _ ∈ 𝓝[>] (0 : ℝ))
  exact ⟨t • w, ht'', by simpa using mul_pos (show 0 < t from ht') hw⟩

private theorem chart_interior (f : E →L[ℝ] ℝ) {x : half f} (hx : 0 < f x.val) : At x E := by
  let U := {z : E | 0 < f z}
  let g : U → half f := fun z ↦ ⟨z.val, (show 0 < f z.val from z.property).le⟩
  have ho : IsOpen U := isOpen_lt continuous_const f.continuous
  have hg : IsOpenEmbedding g := by
    refine ⟨IsEmbedding.of_comp (continuous_subtypeVal.subtype_mk _) continuous_subtypeVal
      IsEmbedding.subtypeVal, ?_⟩
    rw [show range g = Subtype.val ⁻¹' U by
      ext z
      exact ⟨by rintro ⟨w, rfl⟩; exact w.property, fun h ↦ ⟨⟨z, h⟩, rfl⟩⟩]
    exact ho.preimage continuous_subtypeVal
  exact (At.pull (x := (⟨x, hx⟩ : U)) ho.isOpenEmbedding_subtypeVal
    (LocalModels.self _)).push hg

private theorem ball_source (f : E →L[ℝ] ℝ) {U : Set (half f)} (hU : U ∈ 𝓝 (origin f)) :
    ∃ r > 0, ∀ x : half f, x.val ∈ ball (0 : E) r → x ∈ U := by
  obtain ⟨r, hr, hs⟩ := Metric.mem_nhds_iff.mp hU
  exact ⟨r, hr, fun _ hx ↦ hs hx⟩

private theorem move_chart (f : E →L[ℝ] ℝ) {w : E} (hw : 0 < f w)
    (h : Variable false (half f)) : At (origin f) E := by
  obtain ⟨n, hn⟩ := h.out (origin f)
  simp only [ModelAt, Bool.false_eq_true, ↓reduceIte] at hn
  obtain ⟨e, he⟩ := hn
  obtain ⟨r, hr, hs⟩ := ball_source f (e.open_source.mem_nhds he)
  obtain ⟨z, hz, hz'⟩ := inside f hw hr
  let y : half f := ⟨z, hz'.le⟩
  have hy := hs y hz
  obtain ⟨d, hd⟩ := chart_interior f (x := y) hz'
  let T := Homeomorph.addRight (e y - e (origin f))
  have hT : T (e (origin f)) = e y := add_sub_cancel _ _
  refine ⟨(e.transHomeomorph T).trans (e.symm.trans d), ?_⟩
  rw [OpenPartialHomeomorph.trans_source]
  refine ⟨he, ?_⟩
  change T (e (origin f)) ∈ (e.symm.trans d).source
  rw [hT, OpenPartialHomeomorph.trans_source]
  exact ⟨e.map_source hy, by simpa only [mem_preimage, e.left_inv hy] using hd⟩


open NormedSpace

private theorem obstruction (f : E →L[ℝ] ℝ) {w : E} (hw : 0 < f w)
    (hn : ¬ContractibleSpace (sphere (0 : E) 1)) : ¬Variable false (half f) := by
  intro h
  obtain ⟨e, he⟩ := move_chart f hw h
  obtain ⟨r, hr, hs⟩ := ball_source f (e.open_source.mem_nhds he)
  let P := {z : E | z ∈ ball (0 : E) r ∧ 0 ≤ f z ∧ z ≠ 0}
  obtain ⟨u, hu, hu'⟩ := inside f hw hr
  have hP : StarConvex ℝ u P := by
    intro y hy a b ha hb hab
    refine ⟨convex_ball (0 : E) r hu hy.1 ha hb hab, ?_, ?_⟩
    · simp only [map_add, map_smul, smul_eq_mul]
      exact add_nonneg (mul_nonneg ha hu'.le) (mul_nonneg hb hy.2.1)
    · rcases ha.eq_or_lt with h | h
      · simp [← h, show b = 1 by linarith, hy.2.2]
      · intro heq
        have hpos : 0 < f (a • u + b • y) := by
          simp only [map_add, map_smul, smul_eq_mul]
          exact add_pos_of_pos_of_nonneg (mul_pos h hu') (mul_nonneg hb hy.2.1)
        simp [heq] at hpos
  have : ContractibleSpace P := hP.contractibleSpace
    ⟨u, hu, hu'.le, fun hz ↦ by simp [hz] at hu'⟩
  let g : P → half f := fun z ↦ ⟨z.val, z.property.2.1⟩
  have hg : Continuous g := continuous_subtypeVal.subtype_mk _
  have hgs (z : P) : g z ∈ e.source := hs _ z.property.1
  let c := e (origin f)
  have hne (z : P) : e (g z) - c ≠ 0 :=
    sub_ne_zero.mpr fun heq ↦ z.property.2.2
      (congrArg Subtype.val (e.injOn (hgs z) he heq))
  let R : P → sphere (0 : E) 1 := fun z ↦ ⟨normalize (e (g z) - c), by
    rw [mem_sphere, dist_zero_right, norm_normalize (hne z)]⟩
  have hR : Continuous R := by
    have hh : Continuous (fun z ↦ e (g z) - c) :=
      (e.continuousOn.comp_continuous hg hgs).sub continuous_const
    exact ((hh.norm.inv₀ (fun z ↦ norm_ne_zero_iff.mpr (hne z))).smul hh).subtype_mk _
  have hct : c ∈ e.target := e.map_source he
  have hnear : {z | z ∈ e.target ∧ (e.symm z).val ∈ ball (0 : E) r} ∈ 𝓝 c := by
    change e.target ∩ (Subtype.val ∘ e.symm) ⁻¹' ball (0 : E) r ∈ 𝓝 c
    refine inter_mem (e.open_target.mem_nhds hct) ?_
    have ha := (continuous_subtypeVal.continuousAt.comp (e.symm.continuousAt hct))
    apply ha
    change ball (0 : E) r ∈ 𝓝 (e.symm (e (origin f))).val
    rw [e.left_inv he]
    exact ball_mem_nhds _ hr
  obtain ⟨δ, hδ, hd⟩ := Metric.mem_nhds_iff.mp hnear
  obtain ⟨t, ht, ht'⟩ := exists_between hδ
  let j (z : sphere (0 : E) 1) := c + t • z.val
  have hj (z) : dist (j z) c = t := by
    simp [j, dist_eq_norm, norm_smul, abs_of_pos ht, mem_sphere_zero_iff_norm.mp z.property]
  have htgt (z) : j z ∈ e.target := (hd ((mem_ball).mpr ((hj z).trans_lt ht'))).1
  let i : sphere (0 : E) 1 → P := fun z ↦ ⟨(e.symm (j z)).val,
    (hd ((mem_ball).mpr ((hj z).trans_lt ht'))).2, (e.symm (j z)).property, by
      intro hz
      have heq : e.symm (j z) = origin f := Subtype.ext hz
      have hjc : j z = c := (e.right_inv (htgt z)).symm.trans (congrArg e heq)
      exact ht.ne (by simpa [hjc] using hj z)⟩
  have hi : Continuous i := by
    have h' : Continuous j := continuous_const.add (continuous_const.smul continuous_subtypeVal)
    exact (continuous_subtypeVal.comp (e.continuousOn_symm.comp_continuous h' htgt)).subtype_mk _
  apply hn
  refine retract_contra i R hi hR fun z ↦ Subtype.ext ?_
  change normalize (e (e.symm (j z)) - c) = z.val
  rw [e.right_inv (htgt z)]
  simp only [j, add_sub_cancel_left, normalize_smul_of_pos ht]
  exact normalize_eq_self_of_norm_eq_one (mem_sphere_zero_iff_norm.mp z.property)


/-- The unit circle obstructs a chart at the edge of the closed half-plane. -/
theorem closedPlane : ¬Variable false (ℝ × Ico (0 : ℝ) 1) := by
  let e : half Complex.imCLM ≃ₜ {p : ℝ × ℝ | 0 ≤ p.2} :=
    Complex.equivRealProdCLM.toHomeomorph.subtype fun _ ↦ Iff.rfl
  have hn : ¬ContractibleSpace (sphere (0 : ℂ) 1) := CWManifolds.circle_not_contractible
  intro h
  exact obstruction Complex.imCLM (w := Complex.I) (by simp) hn
    ((variable_iff e).mpr ((variable_iff ClosedHalfPlane.homeomorphUpper).mp h))

private theorem real_sphere : ¬ContractibleSpace (sphere (0 : ℝ) 1) := by
  intro h
  have hc : IsPreconnected (sphere (0 : ℝ) 1) := isPreconnected_iff_preconnectedSpace.mpr
    inferInstance
  have hm : (-1 : ℝ) ∈ sphere (0 : ℝ) 1 := by simp
  have hp : (1 : ℝ) ∈ sphere (0 : ℝ) 1 := by simp
  have hz := hc.Icc_subset hm hp (show (0 : ℝ) ∈ Icc (-1) 1 by norm_num)
  simp at hz

/-- A chart at the undoubled endpoint would give an open real interval
there, impossible since the punctured interval has two components. -/
theorem telophase : ¬Variable false Telophase := by
  intro h
  let g : Ico (0 : ℝ) 1 → unitInterval := fun z ↦ ⟨z.val, z.property.1, z.property.2.le⟩
  have hg : IsOpenEmbedding g := by
    refine ⟨IsEmbedding.of_comp (continuous_subtypeVal.subtype_mk _) continuous_subtypeVal
      IsEmbedding.subtypeVal, ?_⟩
    rw [show range g = Iio (1 : unitInterval) by
      ext z
      exact ⟨by rintro ⟨w, rfl⟩; exact w.property.2, fun h ↦ ⟨⟨z, z.property.1, h⟩, rfl⟩⟩]
    exact isOpen_Iio
  have he : IsOpenEmbedding (fun z : Ici (0 : ℝ) ↦
      (WithOrigins.chart false (g (HalfOpenInterval.homeomorphIci.symm z)) : Telophase)) :=
    (WithOrigins.isOpenEmbedding_chart false).comp
      (hg.comp HalfOpenInterval.homeomorphIci.symm.isOpenEmbedding)
  apply obstruction (ContinuousLinearMap.id ℝ ℝ) (w := 1) (by simp) real_sphere
  constructor
  intro x
  obtain ⟨n, hn⟩ := h.out (WithOrigins.chart false (g (HalfOpenInterval.homeomorphIci.symm x)))
  refine ⟨n, ?_⟩
  simp only [ModelAt, Bool.false_eq_true, ↓reduceIte] at hn ⊢
  exact At.pull he hn

end TopologyByExample.LocalMore

end

end _Consolidated_012

-- Source: TopologyByExample.Theorems.LocallyOneEuclideanConnected
section _Consolidated_013

/-!
# Locally 1-Euclidean spaces are locally connected

A space in which every point has a chart onto an open subset of the real line is locally connected:
the images of small intervals under the inverse of a chart form a base of connected neighbourhoods.

## Main statements

* `TopologyByExample.locallyConnectedSpace_of_charts`: a locally 1-Euclidean space is locally
  connected.

## Tags

locally Euclidean, locally connected

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X]

/-- A locally 1-Euclidean space is locally connected. -/
theorem locallyConnectedSpace_of_charts (h : LocalModels.Charts X ℝ) : LocallyConnectedSpace X := by
  choose e he using fun x : X ↦
    (h.out x : ∃ e : OpenPartialHomeomorph X ℝ, x ∈ e.source)
  refine locallyConnectedSpace_of_connected_bases
    (fun x s ↦ (e x).symm '' s)
    (fun x (s : Set ℝ) ↦ (IsOpen s ∧ e x x ∈ s ∧ IsConnected s) ∧ s ⊆ (e x).target)
    (fun x ↦ ?_) fun x s hs ↦ ?_
  · have hy : e x x ∈ (e x).target := (e x).map_source (he x)
    have hb := ((LocallyConnectedSpace.open_connected_basis (e x x)).restrict_subset
      ((e x).open_target.mem_nhds hy)).map (e x).symm
    rwa [(e x).symm.map_nhds_eq hy, (e x).left_inv (he x)] at hb
  · exact hs.1.2.2.isPreconnected.image _ ((e x).continuousOn_symm.mono hs.2)

end TopologyByExample

end

end _Consolidated_013

-- Source: TopologyByExample.Theorems.LocallyRelativelyCompactStronglyParacompact
section _Consolidated_014

/-!
# Locally relatively compact Lindelöf spaces are strongly paracompact

A locally relatively compact Lindelöf space is exhausted by an increasing sequence of open sets
whose closures are compact and lie in the next open set. The shells between consecutive stages
give a star-finite open refinement of any open cover.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Topology

namespace TopologyByExample.SatJ

universe u

variable {X : Type u} [TopologicalSpace X]

/-- In a locally relatively compact space, every compact set lies in an open set with compact
closure. -/
theorem exists_open_compact_closure [LocallyRelativelyCompactSpace X] {K : Set X}
    (hK : IsCompact K) : ∃ G : Set X, IsOpen G ∧ K ⊆ G ∧ IsCompact (closure G) := by
  choose U hUo hxU hUc using
    LocallyRelativelyCompactSpace.exists_isOpen_isCompact_closure (X := X)
  obtain ⟨t, -, ht⟩ := hK.elim_nhds_subcover U fun x _ ↦ (hUo x).mem_nhds (hxU x)
  refine ⟨⋃ x ∈ t, U x, isOpen_biUnion fun x _ ↦ hUo x, ht, ?_⟩
  refine IsCompact.of_isClosed_subset (t.finite_toSet.isCompact_biUnion fun x _ ↦ hUc x)
    isClosed_closure ?_
  exact closure_minimal (iUnion₂_mono fun x _ ↦ subset_closure)
    (t.finite_toSet.isClosed_biUnion fun x _ ↦ isClosed_closure)

/-- A locally relatively compact Lindelöf space is an increasing union of open sets, each with
compact closure contained in the next. -/
theorem exists_exhaustion [LindelofSpace X] [LocallyRelativelyCompactSpace X] :
    ∃ H : ℕ → Set X, H 0 = ∅ ∧ (∀ n, IsOpen (H n)) ∧ (∀ n, IsCompact (closure (H n))) ∧
      (∀ n, closure (H n) ⊆ H (n + 1)) ∧ ⋃ n, H n = univ := by
  choose U hUo hxU hUc using
    LocallyRelativelyCompactSpace.exists_isOpen_isCompact_closure (X := X)
  obtain ⟨r, hr, hcov⟩ := (isLindelof_univ (X := X)).elim_countable_subcover
    (fun x : X ↦ U x) hUo (fun x _ ↦ mem_iUnion.mpr ⟨x, hxU x⟩)
  obtain ⟨f, hf⟩ := ((hr.image some).insert (none : Option X)).exists_eq_range
    (insert_nonempty _ _)
  let W : ℕ → Set X := fun n ↦ (f n).elim ∅ U
  have hWo : ∀ n, IsOpen (W n) := fun n ↦ by
    rcases h : f n with _ | x <;> simp [W, h, hUo]
  have hWc : ∀ n, IsCompact (closure (W n)) := fun n ↦ by
    rcases h : f n with _ | x <;> simp [W, h, hUc]
  have hWcov : ⋃ n, W n = univ := by
    refine univ_subset_iff.mp fun x _ ↦ ?_
    obtain ⟨y, hy, hxy⟩ := mem_iUnion₂.mp (hcov (mem_univ x))
    have : some y ∈ range f := hf ▸ mem_insert_of_mem _ (mem_image_of_mem _ hy)
    obtain ⟨n, hn⟩ := this
    exact mem_iUnion.mpr ⟨n, by simpa [W, hn] using hxy⟩
  choose step hstepo hstepK hstepc using fun K : {K : Set X // IsCompact K} ↦
    exists_open_compact_closure K.property
  let H : ℕ → {G : Set X // IsOpen G ∧ IsCompact (closure G)} := fun n ↦
    Nat.rec ⟨∅, isOpen_empty, by simp⟩ (fun n G ↦
      ⟨step ⟨closure G.val ∪ closure (W n), G.property.2.union (hWc n)⟩,
        hstepo _, hstepc _⟩) n
  refine ⟨fun n ↦ (H n).val, rfl, fun n ↦ (H n).property.1, fun n ↦ (H n).property.2,
    fun n ↦ ?_, ?_⟩
  · exact (subset_union_left.trans (hstepK ⟨closure (H n).val ∪ closure (W n), _⟩))
  · refine univ_subset_iff.mp fun x hx ↦ ?_
    obtain ⟨n, hn⟩ := mem_iUnion.mp (hWcov ▸ hx)
    exact mem_iUnion.mpr ⟨n + 1, (subset_closure.trans (subset_union_right.trans
      (hstepK ⟨closure (H n).val ∪ closure (W n), _⟩))) hn⟩

/-- A locally relatively compact Lindelöf space is strongly paracompact: the shells between
consecutive stages of an exhaustion by relatively compact open sets are compact, and each lies in
an open shell meeting only boundedly many others. -/
theorem stronglyParacompact_of_lindelof_lrc [LindelofSpace X] [LocallyRelativelyCompactSpace X] :
    StronglyParacompactSpace X := by
  classical
  obtain ⟨H, h0, ho, hc, hcl, hU⟩ := exists_exhaustion (X := X)
  have hmono : Monotone H := monotone_nat_of_le_succ fun n ↦ subset_closure.trans (hcl n)
  constructor
  intro U hUo hUc
  let A : ℕ → Set X := fun n ↦ closure (H (n + 1)) \ H n
  let O : ℕ → Set X := fun n ↦ H (n + 2) \ closure (H (n - 1))
  have hAc : ∀ n, IsCompact (A n) := fun n ↦ (hc (n + 1)).diff (ho n)
  have hOo : ∀ n, IsOpen (O n) := fun n ↦ (ho _).sdiff isClosed_closure
  have hAO : ∀ n, A n ⊆ O n := by
    intro n x ⟨hx1, hx2⟩
    refine ⟨hcl (n + 1) hx1, fun hx ↦ hx2 ?_⟩
    rcases n with _ | n
    · rw [show (0 : ℕ) - 1 = 0 from rfl, h0, closure_empty] at hx
      exact hx.elim
    · exact hcl n hx
  have hAcov : ∀ x, ∃ n, x ∈ A n := by
    intro x
    have hex : ∃ k, x ∈ H k := mem_iUnion.mp (hU ▸ mem_univ x)
    have hm : x ∈ H (Nat.find hex) := Nat.find_spec hex
    have hm0 : Nat.find hex ≠ 0 := fun h ↦ by rw [h, h0] at hm; exact hm
    obtain ⟨n, hn⟩ := Nat.exists_eq_succ_of_ne_zero hm0
    refine ⟨n, subset_closure ?_, Nat.find_min hex (by omega)⟩
    rw [hn] at hm
    exact hm
  have hsub : ∀ n, ∃ F : Finset ↥U, A n ⊆ ⋃ i ∈ F, (i.val ∩ O n) := fun n ↦
    (hAc n).elim_finite_subcover (fun i : ↥U ↦ i.val ∩ O n)
      (fun i ↦ (hUo _ i.property).inter (hOo n))
      (fun x hx ↦ by
        obtain ⟨u, hu, hxu⟩ := mem_sUnion.mp (hUc.ge (mem_univ x))
        exact mem_iUnion.mpr ⟨⟨u, hu⟩, hxu, hAO n hx⟩)
  choose F hF using hsub
  let V : Set (Set X) := {v | ∃ n, ∃ i ∈ F n, v = i.val ∩ O n}
  refine ⟨fun _ ↦ V, fun _ ↦ ⟨?_, ?_, ?_⟩, fun t ht ↦ ?_⟩
  · rintro v ⟨n, i, -, rfl⟩
    exact (hUo _ i.property).inter (hOo n)
  · refine univ_subset_iff.mp fun x _ ↦ ?_
    obtain ⟨n, hn⟩ := hAcov x
    obtain ⟨i, hi, hxi⟩ := mem_iUnion₂.mp (hF n hn)
    exact mem_sUnion.mpr ⟨_, ⟨n, i, hi, rfl⟩, hxi⟩
  · rintro v ⟨n, i, -, rfl⟩
    exact ⟨i.val, i.property, inter_subset_left⟩
  · obtain ⟨n, i, hi, rfl⟩ := ht
    refine (Set.Finite.biUnion (Finset.range (n + 3)).finite_toSet fun m _ ↦
      (F m).finite_toSet.image fun j : ↥U ↦ j.val ∩ O m).subset ?_
    rintro v ⟨⟨m, j, hj, rfl⟩, y, ⟨-, hym⟩, ⟨-, hyn⟩⟩
    refine mem_iUnion₂.mpr ⟨m, ?_, mem_image_of_mem _ hj⟩
    by_contra hm
    have h3 : n + 2 ≤ m - 1 := by simp at hm; omega
    exact hym.2 (subset_closure (hmono h3 hyn.1))

end TopologyByExample.SatJ

end

end _Consolidated_014

-- Source: TopologyByExample.Theorems.MarkedDendriteArcs
section _Consolidated_015

/-!
# Matching prescribed countable sets along arcs

A set meeting every nondegenerate subcontinuum meets every open subarc.
Consequently its inverse image along an embedded interval is dense, even
after both endpoints are removed. A countable set of prescribed interior
parameters can be augmented to a countable dense set and carried into these
ports by an endpoint-preserving homeomorphism.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
noncomputable section

open Set Topology unitInterval

namespace TopologyByExample.DendriteTheory

variable {X : Type*} [TopologicalSpace X]

/-- A set meets every nondegenerate compact connected subset. -/
def MeetsSubcontinua (P : Set X) : Prop :=
  ∀ C : Set X, IsCompact C → IsPreconnected C → ¬C.Subsingleton → (C ∩ P).Nonempty

/-- The interior ports of an embedded interval are dense in the whole interval. -/
theorem MeetsSubcontinua.dense_arc_preimage {P : Set X} (hP : MeetsSubcontinua P)
    (f : C(I, X)) (hf : Function.Injective f) : Dense (f ⁻¹' P ∩ Ioo 0 1) := by
  apply dense_iff_exists_between.mpr
  intro a b hab
  obtain ⟨u, hau, hub⟩ := exists_between hab
  obtain ⟨v, huv, hvb⟩ := exists_between hub
  have hnon : ¬(f '' Icc u v).Subsingleton := by
    intro hs
    have he := hf (hs (mem_image_of_mem f (left_mem_Icc.mpr huv.le))
      (mem_image_of_mem f (right_mem_Icc.mpr huv.le)))
    exact (ne_of_lt huv) he
  obtain ⟨x, ⟨t, ht, rfl⟩, hxP⟩ := hP (f '' Icc u v)
    (isCompact_Icc.image f.continuous) (isPreconnected_Icc.image f f.continuous.continuousOn)
      hnon
  have hat : a < t := hau.trans_le ht.1
  have htb : t < b := ht.2.trans_lt hvb
  exact ⟨t, ⟨hxP, lt_of_le_of_lt a.property.1 hat,
    lt_of_lt_of_le htb b.property.2⟩, hat, htb⟩

/-- Prescribed countably many interior parameters can all be mapped to ports. -/
theorem MeetsSubcontinua.exists_arc_reparametrization {P : Set X}
    (hP : MeetsSubcontinua P) (hPc : P.Countable) (f : C(I, X))
    (hf : Function.Injective f) {D : Set I} (hD : D.Countable)
    (hDint : D ⊆ Ioo 0 1) :
    ∃ e : I ≃ₜ I, e 0 = 0 ∧ e 1 = 1 ∧ ∀ t ∈ D, f (e t) ∈ P := by
  obtain ⟨Q, hQc, hQd⟩ := TopologicalSpace.exists_countable_dense I
  let E := Q ∩ Ioo (0 : I) 1
  have hEd : Dense E := by
    apply dense_iff_exists_between.mpr
    intro a b hab
    obtain ⟨t, ht, hat, htb⟩ := hQd.exists_between hab
    exact ⟨t, ⟨ht, lt_of_le_of_lt a.property.1 hat,
      lt_of_lt_of_le htb b.property.2⟩, hat, htb⟩
  obtain ⟨e, he0, he1, he⟩ := exists_interval_homeomorph_countable_dense
    (hD.union (hQc.mono inter_subset_left))
    ((hPc.preimage hf).mono inter_subset_left) (hEd.mono subset_union_right)
    (hP.dense_arc_preimage f hf)
    (fun t ht ↦ ht.elim (fun ht ↦ hDint ht) (fun ht ↦ ht.2))
    (fun _ ht ↦ ht.2)
  refine ⟨e, he0, he1, ?_⟩
  intro t ht
  have ht' : e t ∈ f ⁻¹' P ∩ Ioo 0 1 := he ▸ mem_image_of_mem e (Or.inl ht)
  exact ht'.1

end TopologyByExample.DendriteTheory

end
end

end _Consolidated_015

-- Source: TopologyByExample.Theorems.PathsWithoutSequences
section _Consolidated_016

/-!
# Paths without injective convergent sequences

An arc gives an injective convergent sequence, so local arc connectedness makes the space
discrete in their absence. Without injectivity a path can still have finite image, which
suffices for every continuous real function to agree at its endpoints.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

public section

open Set

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X]

/-- A locally arc-connected space without injective convergent sequences is discrete. -/
theorem discreteTopology_of_locallyInjectivelyPathConnected_of_no_injective_sequence
    [LocallyInjectivelyPathConnectedSpace X] (h : ¬ HasNontrivialConvergentSequence X) :
    DiscreteTopology X := by
  rw [discreteTopology_iff_isOpen_singleton]
  intro x
  obtain ⟨V, hVo, hxV, _, hV⟩
      := LocallyInjectivelyPathConnectedSpace.exists_open x univ isOpen_univ trivial
  have hn : ¬ HasNontrivialConvergentSequence V := by
    rintro ⟨f, a, hi, ht⟩
    exact h ⟨Subtype.val ∘ f, a.val, Subtype.val_injective.comp hi,
      (continuous_subtypeVal.tendsto a).comp ht⟩
  have := injectivelyPathConnected_not_hasNontrivialConvergentSequence_subsingleton hn
  have he : V = {x} := Set.eq_singleton_iff_unique_mem.mpr ⟨hxV, fun y hy ↦
    congrArg Subtype.val (Subsingleton.elim (⟨y, hy⟩ : V) ⟨x, hxV⟩)⟩
  rwa [← he]

/-- Without injective convergent sequences, every sequentially compact image is finite. -/
theorem finite_range_of_seqCompact_of_no_injective_sequence
    {Y : Type*} [TopologicalSpace Y] [SeqCompactSpace Y] {f : Y → X}
    (hf : Continuous f) (h : ¬ HasNontrivialConvergentSequence X) : (range f).Finite := by
  by_contra hi
  let e := Set.Infinite.natEmbedding (range f) hi
  choose u hu using fun n ↦ (e n).property
  have hinj : Function.Injective (f ∘ u) := by
    intro i j hij
    exact e.injective (Subtype.ext ((hu i).symm.trans (hij.trans (hu j))))
  obtain ⟨y, φ, hφ, hy⟩ := SeqCompactSpace.tendsto_subseq u
  exact h ⟨(f ∘ u) ∘ φ, f y, hinj.comp hφ.injective, (hf.tendsto y).comp hy⟩

/-- Path preconnectedness implies strong connectedness in the absence of injective
convergent sequences. -/
theorem stronglyConnectedSpace_of_pathPreconnected_of_no_injective_sequence
    [PathPreconnectedSpace X] (h : ¬ HasNontrivialConvergentSequence X) :
    StronglyConnectedSpace X := by
  refine ⟨fun f x y ↦ ?_⟩
  obtain ⟨p⟩ := PathPreconnectedSpace.joined x y
  have hp := finite_range_of_seqCompact_of_no_injective_sequence p.continuous h
  have hc := (isPreconnected_range p.continuous).image f f.continuous.continuousOn
  exact hc.isDiscrete_iff_subsingleton.mp (hp.image f).isDiscrete
    (mem_image_of_mem f ⟨0, p.source⟩) (mem_image_of_mem f ⟨1, p.target⟩)

end TopologyByExample

end

end _Consolidated_016

-- Source: TopologyByExample.Theorems.StronglyConnectedCovering
section _Consolidated_017

/-!
# Strongly connected spaces, normality without `T₁`, and related implications

* A connected strongly paracompact space is Lindelöf: a star-finite cover of a connected space
  by nonempty open sets is countable.
* A strongly connected shrinking space is compact (it is ultraconnected, and then every open cover
  contains the whole space).
* A normal strongly connected space is ultranormal.
* A countable chain condition together with hereditary collectionwise normality gives countable
  spread.
* A `C`-space has open path components.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Topology Filter

namespace TopologyByExample.SatM

universe u

variable {X : Type u} [TopologicalSpace X]

/-! ### Connected spaces and star-finite covers -/

/-- The finite "balls" around a fixed member of a cover: the members reachable by at most `n`
steps through intersecting members. -/
def ball (V : Set (Set X)) (s₀ : Set X) : ℕ → Set (Set X)
  | 0 => {s₀}
  | n + 1 => ball V s₀ n ∪ ⋃ t ∈ ball V s₀ n, {v ∈ V | (v ∩ t).Nonempty}

omit [TopologicalSpace X] in
theorem ball_subset {V : Set (Set X)} {s₀ : Set X} (h₀ : s₀ ∈ V) (n : ℕ) : ball V s₀ n ⊆ V := by
  induction n with
  | zero => simpa [ball] using h₀
  | succ n ih =>
    refine union_subset ih ?_
    exact iUnion₂_subset fun t _ v hv ↦ hv.1

omit [TopologicalSpace X] in
theorem ball_finite {V : Set (Set X)} (hV : ∀ t ∈ V, {v ∈ V | (v ∩ t).Nonempty}.Finite)
    {s₀ : Set X} (h₀ : s₀ ∈ V) (n : ℕ) : (ball V s₀ n).Finite := by
  induction n with
  | zero => exact finite_singleton _
  | succ n ih =>
    exact ih.union (ih.biUnion fun t ht ↦ hV t (ball_subset h₀ n ht))

omit [TopologicalSpace X] in
theorem ball_mono {V : Set (Set X)} {s₀ : Set X} {m n : ℕ} (h : m ≤ n) :
    ball V s₀ m ⊆ ball V s₀ n := by
  induction h with
  | refl => exact subset_rfl
  | step _ ih => exact ih.trans subset_union_left

/-- In a connected space, a star-finite open cover by nonempty sets is countable. -/
theorem countable_of_starFinite [PreconnectedSpace X] {V : Set (Set X)}
    (hopen : ∀ v ∈ V, IsOpen v) (hne : ∀ v ∈ V, v.Nonempty) (hcov : ⋃₀ V = univ)
    (hV : ∀ t ∈ V, {v ∈ V | (v ∩ t).Nonempty}.Finite) : V.Countable := by
  rcases V.eq_empty_or_nonempty with rfl | ⟨s₀, h₀⟩
  · exact countable_empty
  set C : Set X := ⋃ n, ⋃ t ∈ ball V s₀ n, t with hC
  have hmemC (y : X) : y ∈ C ↔ ∃ n, ∃ t ∈ ball V s₀ n, y ∈ t := by simp [hC]
  have hstep {n : ℕ} {t' t : Set X} (ht' : t' ∈ ball V s₀ n) (ht : t ∈ V)
      (hne : (t ∩ t').Nonempty) : t ∈ ball V s₀ (n + 1) := Or.inr (mem_iUnion₂.2 ⟨t', ht', ht, hne⟩)
  have hCo : IsOpen C :=
    isOpen_iUnion fun n ↦ isOpen_biUnion fun t ht ↦ hopen t (ball_subset h₀ n ht)
  have hCc : IsClosed C := by
    rw [← isOpen_compl_iff, isOpen_iff_forall_mem_open]
    intro x hx
    obtain ⟨t, ht, hxt⟩ := mem_sUnion.mp (hcov.symm ▸ mem_univ x)
    refine ⟨t, ?_, hopen t ht, hxt⟩
    intro y hyt hyC
    obtain ⟨n, t', ht', hyt'⟩ := (hmemC y).1 hyC
    exact hx ((hmemC x).2 ⟨n + 1, t, hstep ht' ht ⟨y, hyt, hyt'⟩, hxt⟩)
  obtain ⟨x₀, hx₀⟩ := hne s₀ h₀
  have hCu : C = univ := IsClopen.eq_univ ⟨hCc, hCo⟩ ⟨x₀, (hmemC x₀).2 ⟨0, s₀, rfl, hx₀⟩⟩
  have hsub : V ⊆ ⋃ n, ball V s₀ n := by
    intro t ht
    obtain ⟨x, hxt⟩ := hne t ht
    obtain ⟨n, t', ht', hxt'⟩ := (hmemC x).1 (hCu ▸ mem_univ x)
    exact mem_iUnion.2 ⟨n + 1, hstep ht' ht ⟨x, hxt, hxt'⟩⟩
  exact (countable_iUnion fun n ↦ (ball_finite hV h₀ n).countable).mono hsub

/-- A connected strongly paracompact space is Lindelöf. -/
theorem lindelofSpace_of_preconnected_stronglyParacompact [PreconnectedSpace X]
    [h : StronglyParacompactSpace X] : LindelofSpace X := by
  refine ⟨?_⟩
  rw [isLindelof_iff_countable_subcover]
  intro ι U hU hcov
  obtain ⟨V, hV, hstar⟩ := h.refineCover (range U)
    (by rintro _ ⟨i, rfl⟩; exact hU i) (by simpa [sUnion_range, univ_subset_iff] using hcov)
  set W : Set (Set X) := {v ∈ V 0 | v.Nonempty} with hW
  have hWc : W.Countable := by
    refine countable_of_starFinite (fun v hv ↦ (hV 0).isOpen v hv.1) (fun v hv ↦ hv.2) ?_ ?_
    · rw [eq_univ_iff_forall]
      intro x
      obtain ⟨v, hv, hxv⟩ := Refinements.member (hV 0).cover x
      exact mem_sUnion.2 ⟨v, ⟨hv, ⟨x, hxv⟩⟩, hxv⟩
    · intro t ht
      exact (hstar t ht.1).subset fun v hv ↦ ⟨hv.1.1, hv.2⟩
  have hch : ∀ v ∈ W, ∃ i, v ⊆ U i := by
    intro v hv
    obtain ⟨_, ⟨i, rfl⟩, hsub⟩ := (hV 0).refines v hv.1
    exact ⟨i, hsub⟩
  rcases isEmpty_or_nonempty ι with hι | hι
  · refine ⟨∅, countable_empty, fun x _ ↦ ?_⟩
    obtain ⟨i, -⟩ := mem_iUnion.1 (hcov (mem_univ x))
    exact isEmptyElim i
  choose! f hf using hch
  refine ⟨f '' W, hWc.image f, fun x _ ↦ ?_⟩
  obtain ⟨v, hv, hxv⟩ := Refinements.member (hV 0).cover x
  exact mem_iUnion₂.2 ⟨f v, mem_image_of_mem f ⟨hv, ⟨x, hxv⟩⟩, hf v ⟨hv, ⟨x, hxv⟩⟩ hxv⟩

/-! ### Strongly connected spaces -/

/-- A normal strongly connected space is ultranormal. -/
theorem ultranormalSpace_of_normal_stronglyConnected [NormalSpace X] [StronglyConnectedSpace X] :
    UltranormalSpace X := by
  have : UltraconnectedSpace X := ultraconnectedSpace_of_normalSpace_of_stronglyConnectedSpace
  refine ⟨fun A B hA hB hd ↦ ?_⟩
  rcases A.eq_empty_or_nonempty with rfl | ⟨a, ha⟩
  · exact ⟨∅, isClopen_empty, subset_rfl, by simp⟩
  rcases B.eq_empty_or_nonempty with rfl | ⟨b, hb⟩
  · exact ⟨univ, isClopen_univ, by simp, by simp⟩
  obtain ⟨z, haz, hbz⟩ := UltraconnectedSpace.exists_specializes a b
  exact (hd.ne_of_mem (haz.mem_closed hA ha) (hbz.mem_closed hB hb) rfl).elim

/-- In an ultraconnected shrinking space every open cover contains the whole space, unless the
space is empty. -/
theorem univ_mem_of_ultraconnected_shrinking [UltraconnectedSpace X] [ShrinkingSpace X]
    [Nonempty X] (U : Set (Set X)) (hU : ∀ u ∈ U, IsOpen u) (hc : ⋃₀ U = univ) : univ ∈ U := by
  obtain ⟨W, hW, hcov⟩ := ShrinkingSpace.shrink U hU hc
  by_contra hno
  obtain ⟨x⟩ := ‹Nonempty X›
  obtain ⟨u, hu, hxu⟩ := hcov x
  have hne : uᶜ.Nonempty := by
    rw [nonempty_compl]
    intro h
    exact hno (h ▸ hu)
  obtain ⟨y, hy⟩ := hne
  have hxc : x ∈ closure (W u) := subset_closure hxu
  obtain ⟨z, hxz, hyz⟩ := UltraconnectedSpace.exists_specializes x y
  have h1 : z ∈ closure (W u) := hxz.mem_closed isClosed_closure hxc
  have h2 : z ∈ uᶜ := hyz.mem_closed (hU u hu).isClosed_compl hy
  exact h2 ((hW u hu).2 h1)

/-- A strongly connected shrinking space is compact. -/
theorem compactSpace_of_shrinking_stronglyConnected [ShrinkingSpace X] [StronglyConnectedSpace X] :
    CompactSpace X := by
  have : NormalSpace X := normal_of_shrinking
  have : UltraconnectedSpace X := ultraconnectedSpace_of_normalSpace_of_stronglyConnectedSpace
  rcases isEmpty_or_nonempty X with h | h
  · infer_instance
  refine ⟨isCompact_of_finite_subcover fun {ι} U hU hcov ↦ ?_⟩
  obtain ⟨i, hi⟩ : univ ∈ range U := by
    refine univ_mem_of_ultraconnected_shrinking (range U) ?_ ?_
    · rintro _ ⟨i, rfl⟩
      exact hU i
    · simpa [sUnion_range, eq_univ_iff_forall, mem_iUnion] using hcov
  exact ⟨{i}, by simp [hi]⟩

/-- A nonempty strongly connected shrinking space has a point whose only open neighbourhood is
the whole space. -/
theorem exists_forall_isOpen_of_shrinking_stronglyConnected [ShrinkingSpace X]
    [StronglyConnectedSpace X] [Nonempty X] :
    ∃ x : X, ∀ U : Set X, IsOpen U → x ∈ U → U = univ := by
  have : NormalSpace X := normal_of_shrinking
  have : UltraconnectedSpace X := ultraconnectedSpace_of_normalSpace_of_stronglyConnectedSpace
  by_contra h
  push Not at h
  have := univ_mem_of_ultraconnected_shrinking {u : Set X | IsOpen u ∧ u ≠ univ}
    (fun u hu ↦ hu.1) (by
      rw [eq_univ_iff_forall]
      intro x
      obtain ⟨U, hU, hxU, hne⟩ := h x
      exact mem_sUnion.2 ⟨U, ⟨hU, hne⟩, hxU⟩)
  exact this.2 rfl

/-! ### Hereditary collectionwise normality and spread -/

/-- If every subspace is collectionwise normal and the space has the countable chain condition,
every discrete subspace is countable. -/
theorem countableSpread_of_ccc_hereditarilyCollectionwiseNormal
    [HereditarilyCollectionwiseNormalSpace X]
    (hccc : ∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id →
      S.Countable) : CountableSpread X := by
  refine ⟨fun D hD ↦ ?_⟩
  have := hD.to_subtype
  -- `D` is discrete: choose open sets `O d` meeting `D` only in `d`.
  have hD' : ∀ d : D, ∃ O : Set X, IsOpen O ∧ O ∩ D = {d.val} := by
    intro d
    have := (isOpen_discrete ({d} : Set D))
    obtain ⟨O, hO, hOd⟩ := isOpen_induced_iff.1 this
    refine ⟨O, hO, ?_⟩
    ext y
    constructor
    · rintro ⟨hyO, hyD⟩
      have : (⟨y, hyD⟩ : D) ∈ Subtype.val ⁻¹' O := hyO
      rw [hOd] at this
      simpa [Subtype.ext_iff] using this
    · rintro rfl
      have : d ∈ Subtype.val ⁻¹' O := by rw [hOd]; rfl
      exact ⟨this, d.property⟩
  choose O hO hOD using hD'
  set W : Set X := ⋃ d, O d with hW
  have hWo : IsOpen W := isOpen_iUnion hO
  have hdO (d : D) : d.val ∈ O d := by
    have : d.val ∈ O d ∩ D := by rw [hOD d]; rfl
    exact this.1
  -- If `y ∈ closure {d}` and `y ∈ O d'` then `d = d'`.
  have key (d d' : D) {y : X} (hy : y ∈ closure ({d.val} : Set X)) (hyO : y ∈ O d') : d = d' := by
    have hmem : d.val ∈ O d' := by
      obtain ⟨z, hz, hzd⟩ := mem_closure_iff.1 hy (O d') (hO d') hyO
      rw [mem_singleton_iff] at hzd
      exact hzd ▸ hz
    have : d.val ∈ O d' ∩ D := ⟨hmem, d.property⟩
    rw [hOD d'] at this
    exact Subtype.ext this
  let F : D → Set W := fun d ↦ Subtype.val ⁻¹' closure ({d.val} : Set X)
  let S : Set (Set W) := range F
  have hFinj : Function.Injective F := by
    intro d d' h
    have hd : (⟨d.val, mem_iUnion.2 ⟨d, hdO d⟩⟩ : W) ∈ F d := subset_closure rfl
    rw [h] at hd
    exact key d' d hd (hdO d) |>.symm
  have hSc : ∀ s ∈ S, IsClosed s := by
    rintro _ ⟨d, rfl⟩
    exact isClosed_closure.preimage continuous_subtypeVal
  have hSd : IsDiscreteFamily (fun s : S ↦ s.val) := by
    rintro ⟨x, hx⟩
    obtain ⟨d₀, hxd₀⟩ := mem_iUnion.1 hx
    refine ⟨Subtype.val ⁻¹' O d₀, (hO d₀).preimage continuous_subtypeVal, hxd₀, ?_⟩
    have hs (s : S) (hn : (Subtype.val ⁻¹' O d₀ ∩ s.val).Nonempty) : s.val = F d₀ := by
      obtain ⟨d, hd⟩ := s.property
      obtain ⟨⟨y, hyW⟩, hy1, hy2⟩ := hn
      rw [← hd] at hy2 ⊢
      have := key d d₀ (by simpa [F] using hy2) hy1
      rw [this]
    intro s t hs' ht'
    exact Subtype.ext ((hs s hs').trans (hs t ht').symm)
  obtain ⟨E, hEo, hEs, hEd⟩ := (HereditarilyCollectionwiseNormalSpace.subspace W).expand S hSc hSd
  -- Turn the expansions into pairwise disjoint nonempty open sets of `X`.
  have hdW (d : D) : (⟨d.val, mem_iUnion.2 ⟨d, hdO d⟩⟩ : W) ∈ F d := subset_closure rfl
  let G : D → Set X := fun d ↦ Subtype.val '' E ⟨F d, d, rfl⟩
  have hGo (d : D) : IsOpen (G d) := hWo.isOpenMap_subtypeVal _ (hEo _)
  have hGn (d : D) : (G d).Nonempty := ⟨d.val, _, hEs ⟨F d, d, rfl⟩ (hdW d), rfl⟩
  have hGd : Pairwise fun d d' ↦ Disjoint (G d) (G d') := by
    intro d d' hne
    have hne' : (⟨F d, d, rfl⟩ : S) ≠ ⟨F d', d', rfl⟩ :=
      fun h ↦ hne (hFinj (congrArg Subtype.val h))
    have : Disjoint (E ⟨F d, d, rfl⟩) (E ⟨F d', d', rfl⟩) := hEd hne'
    rw [Set.disjoint_left] at this ⊢
    rintro _ ⟨w, hw, rfl⟩ ⟨w', hw', hww'⟩
    exact this hw (by rwa [show w' = w from Subtype.ext hww'] at hw')
  have hGinj : Function.Injective G := by
    intro d d' h
    by_contra hne
    have : Disjoint (G d) (G d') := hGd hne
    rw [h] at this
    obtain ⟨x, hx⟩ := hGn d'
    exact this.le_bot ⟨hx, hx⟩
  have hcount := hccc (range G) (by rintro _ ⟨d, rfl⟩; exact ⟨hGo d, hGn d⟩)
    (by
      rintro _ ⟨d, rfl⟩ _ ⟨d', rfl⟩ hne
      exact hGd fun h ↦ hne (by rw [h]))
  have : Countable (range G) := hcount.to_subtype
  have : Countable D := (hGinj.codRestrict (fun d ↦ mem_range_self d)).countable
  exact countable_coe_iff.1 this

/-! ### `C`-spaces -/

/-- Every `C`-space has open path components. -/
theorem openPathComponents_of_cSpace [CSpace X] : LocalHomotopy.OpenPathComponents X := by
  change ∀ x : X, ∃ s ∈ 𝓝 x, IsPathConnected s
  intro x
  obtain ⟨y, -, hy⟩ := CSpace.exists_mem_interior_saturation univ isOpen_univ x (mem_univ x)
  refine ⟨saturation {y}, mem_interior_iff_mem_nhds.1 hy, ?_⟩
  refine ⟨y, mem_saturation_singleton y, fun z hz ↦ ?_⟩
  have hzy : SpecLE y z := by rwa [saturation_singleton_eq] at hz
  exact ((specLE_iff_specializes.1 hzy).joinedIn hz (mem_saturation_singleton y)).symm

end TopologyByExample.SatM

end

end _Consolidated_017
