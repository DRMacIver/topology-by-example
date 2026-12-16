/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Analysis.SpecificLimits.Basic
public import Mathlib.Order.Interval.Finset.Basic
public import Mathlib.Topology.Algebra.Module.Cardinality
public import Mathlib.Topology.Baire.Lemmas
public import Mathlib.Topology.Compactness.CompactlyCoherentSpace
public import Mathlib.Topology.Constructions.SumProd
public import Mathlib.Topology.Instances.Real.Lemmas
public import Mathlib.Topology.Order.Compact
public import Mathlib.Topology.Order.IntermediateValue
public import Mathlib.Topology.Order.IsLUB
public import TopologyByExample.Spaces.DomainTheoryFrontierSpaces
public import TopologyByExample.Spaces.Ellentuck
public import TopologyByExample.Spaces.FiniteRSWSum
public import TopologyByExample.Spaces.HewittCondensedCorkscrew
public import TopologyByExample.Theorems.BiconnectedObstructions
public import TopologyByExample.Theorems.Category
public import TopologyByExample.Theorems.ConnectednessExtremes
public import TopologyByExample.Theorems.CountableDispersionSet
public import TopologyByExample.Theorems.DiamondLadders
public import TopologyByExample.Theorems.DispersionPoint
public import TopologyByExample.Theorems.ErdosFamilyDimension
public import TopologyByExample.Theorems.LuzinSets
public import TopologyByExample.Theorems.MoreCompressions
public import TopologyByExample.Theorems.PolishBiconnectedVL.MetricIdentification
public import TopologyByExample.Theorems.PolishSpacesProperties
public import TopologyByExample.Theorems.SparseTwin044
public import TopologyByExample.Theorems.StoneCechClosedCopies

/-!
# `TopologyByExample.Spaces.LeafBundle021`

Sparse DAG bundle of 8 module(s) preserving tree sparsity for parallel builds.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TopologyByExample.Spaces.EllentuckBaire
section _Consolidated_001

/-!
# Fusion in the Ellentuck topology

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
open Set Topology TopologicalSpace
namespace TopologyByExample.Ellentuck

/-- A nonempty basic neighborhood, with its stem and reservoir. -/
structure FusionState where
  /-- The finite set that every point of the neighborhood must contain. -/
  stem : Finset ℕ
  /-- The infinite upper bound for points in the neighborhood. -/
  reservoir : Ellentuck
  /-- The stem is contained in the reservoir. -/
  subset : (stem : Set ℕ) ⊆ val reservoir

/-- A dense open set admits a refinement with an enlarged stem. -/
theorem exists_fusion_step (q : FusionState) (n : ℕ) {U : Set Ellentuck}
    (ho : IsOpen U) (hd : Dense U) :
    ∃ r : FusionState, q.stem ⊆ r.stem ∧ val r.reservoir ⊆ val q.reservoir ∧
      basic r.stem (val r.reservoir) ⊆ U ∧ ∃ k ∈ r.stem, n < k := by
  classical
  obtain ⟨C, hCU, hC⟩ := hd.exists_mem_open (isOpen_basic q.stem (val q.reservoir))
    ⟨q.reservoir, q.subset, subset_rfl⟩
  obtain ⟨t, ht, htU⟩ := ho C hCU
  obtain ⟨k, hk, hnk⟩ := (infinite_val C).exists_gt n
  refine ⟨⟨insert k (q.stem ∪ t), C, ?_⟩, ?_, hC.2, ?_, k, by simp, hnk⟩
  · intro j hj
    simp only [Finset.mem_coe, Finset.mem_insert, Finset.mem_union] at hj
    rcases hj with rfl | hj | hj
    · exact hk
    · exact hC.1 hj
    · exact ht hj
  · intro j hj
    simp [hj]
  · intro B hB
    exact htU ⟨fun j hj ↦ hB.1 (by simp [hj]), hB.2⟩

/-- Every countable intersection of dense open sets meets every basic neighborhood. -/
theorem fusion_meets (q₀ : FusionState) (U : ℕ → Set Ellentuck)
    (ho : ∀ n, IsOpen (U n)) (hd : ∀ n, Dense (U n)) :
    ∃ B ∈ basic q₀.stem (val q₀.reservoir), ∀ n, B ∈ U n := by
  classical
  choose step hstep using fun n q ↦ exists_fusion_step q n (ho n) (hd n)
  let q : ℕ → FusionState := fun n ↦ Nat.rec q₀ (fun n r ↦ step n r) n
  have hq (n : ℕ) : q (n + 1) = step n (q n) := rfl
  have hs (n : ℕ) : (q n).stem ⊆ (q (n + 1)).stem := by
    rw [hq]; exact (hstep n (q n)).1
  have hr (n : ℕ) : val (q (n + 1)).reservoir ⊆ val (q n).reservoir := by
    rw [hq]; exact (hstep n (q n)).2.1
  have hsm : Monotone (fun n ↦ (q n).stem) := monotone_nat_of_le_succ hs
  have hrm : Antitone (fun n ↦ val (q n).reservoir) := antitone_nat_of_succ_le hr
  let A : Set ℕ := ⋃ n, ((q n).stem : Set ℕ)
  have hAi : A.Infinite := by
    apply Set.infinite_of_forall_exists_gt
    intro n
    obtain ⟨k, hk, hnk⟩ := (hstep n (q n)).2.2.2
    exact ⟨k, mem_iUnion.mpr ⟨n + 1, by simpa only [hq, Finset.mem_coe] using hk⟩, hnk⟩
  let B : Ellentuck := ⟨A, hAi⟩
  have hBs (n : ℕ) : ((q n).stem : Set ℕ) ⊆ val B := fun k hk ↦
    mem_iUnion.mpr ⟨n, hk⟩
  have hBr (n : ℕ) : val B ⊆ val (q n).reservoir := by
    intro k hk
    obtain ⟨m, hm⟩ := mem_iUnion.mp hk
    rcases le_total m n with hmn | hnm
    · exact (q n).subset (hsm hmn hm)
    · exact hrm hnm ((q m).subset hm)
  refine ⟨B, ⟨hBs 0, hBr 0⟩, fun n ↦ ?_⟩
  apply (hstep n (q n)).2.2.1
  rw [← hq]
  exact ⟨hBs (n + 1), hBr (n + 1)⟩

/-- The Ellentuck topology is a Baire space. -/
instance instBaireSpace : BaireSpace Ellentuck where
  baire_property U ho hd := by
    apply dense_iff_inter_open.mpr
    intro V hVo ⟨C, hCV⟩
    obtain ⟨s, hs, hsV⟩ := hVo C hCV
    obtain ⟨B, hB, hBU⟩ := fusion_meets ⟨s, C, hs⟩ U ho hd
    exact ⟨B, hsV hB, mem_iInter.mpr hBU⟩

end TopologyByExample.Ellentuck

end
end _Consolidated_001

-- Source: TopologyByExample.Spaces.ErdosStars
section _Consolidated_002

/-!
# Three Erdős stars of different dimensions

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

namespace TopologyByExample

open TopologicalSpace FiniteRSW

namespace ErdosStar

local instance : IsCompletelyMetrizableSpace RSWSpace := rswSpace_completelyMetrizable
local instance : TotallyDisconnectedSpace RSWSpace := rswSpace_totallyDisconnected
local instance : Nonempty RSWSpace :=
  let ⟨x, _⟩ := rswSpace_hasIsolatedPoint.exists_isOpen_singleton
  ⟨x⟩

/-- The complete metric on the label space. -/
@[expose, instance_reducible] public noncomputable def labelMetric : MetricSpace RSWSpace :=
  @completelyMetrizableMetric RSWSpace _ rswSpace_completelyMetrizable

attribute [local instance high] labelMetric

noncomputable local instance (priority := high) : UniformSpace RSWSpace :=
  labelMetric.toUniformSpace

local instance : CompleteSpace RSWSpace := complete_completelyMetrizableMetric _

/-- The star labelled by two copies of the Rubin–Schori–Walsh–Pol space. -/
public abbrev Space := @ErdosFamily.Space RSWSpace labelMetric

/-- The common point of the branches. -/
public noncomputable def tip : Space := ErdosFamily.tip RSWSpace

/-- The star is completely metrizable. -/
public theorem isCompletelyMetrizableSpace : IsCompletelyMetrizableSpace Space :=
  ErdosFamily.isCompletelyMetrizableSpace

/-- The star is separable. -/
public theorem separableSpace : SeparableSpace Space := ErdosFamily.separableSpace

/-- Removing the tip leaves a totally disconnected space. -/
public theorem hasDispersionPoint : HasDispersionPoint Space := ErdosFamily.hasDispersionPoint

/-- Exchanging the label copies moves a point. -/
public theorem not_rigid : ¬ RigidSpace Space := ErdosFamily.not_rigid

/-- Every continuous self-map fixes a point. -/
public theorem fixedPointProperty : FixedPointProperty Space := ErdosFamily.fixedPointProperty

/-- The star contains a closed strongly infinite-dimensional subspace. -/
public theorem not_weaklyInfiniteDimensional : ¬ WeaklyInfiniteDimensionalSpace Space :=
  fun _ ↦ rswSpace_not_weaklyInfiniteDimensional
    (PolishSpaces.weaklyInfiniteDimensionalSpace_of_isClosedEmbedding
      (ErdosFamily.closed_label (X := RSWSpace)))

end ErdosStar

namespace FiniteErdosStar

/-- The complete metric on the label space. -/
@[expose, instance_reducible] public noncomputable def labelMetric : MetricSpace (Cut 2) :=
  completelyMetrizableMetric _

attribute [local instance high] labelMetric

noncomputable local instance (priority := high) : UniformSpace (Cut 2) :=
  labelMetric.toUniformSpace

local instance : CompleteSpace (Cut 2) := complete_completelyMetrizableMetric _

/-- The star labelled by two copies of the two-coordinate section. -/
public abbrev Space := @ErdosFamily.Space (Cut 2) labelMetric

/-- The common point of the branches. -/
public noncomputable def tip : Space := ErdosFamily.tip (Cut 2)

/-- The star is completely metrizable. -/
public theorem isCompletelyMetrizableSpace : IsCompletelyMetrizableSpace Space :=
  ErdosFamily.isCompletelyMetrizableSpace

/-- The star is separable. -/
public theorem separableSpace : SeparableSpace Space := ErdosFamily.separableSpace

/-- Removing the tip leaves a totally disconnected space. -/
public theorem hasDispersionPoint : HasDispersionPoint Space := ErdosFamily.hasDispersionPoint

/-- Exchanging the label copies moves a point. -/
public theorem not_rigid : ¬ RigidSpace Space := ErdosFamily.not_rigid

/-- Every continuous self-map fixes a point. -/
public theorem fixedPointProperty : FixedPointProperty Space := ErdosFamily.fixedPointProperty

/-- A finite cover of the section gives a finite-dimensional star. -/
public theorem finiteDimensional : FiniteDimensionalSpace Space := by
  obtain ⟨ι, _, U, hc, hz⟩ := finite_cover 2
  exact ErdosFamily.finiteDimensional U hc hz

/-- The section obstructs dimension at most one. -/
public theorem not_dimAtMostOne : ¬ DimAtMostOneSpace Space :=
  fun h ↦ not_coveringDimLe 1 (ErdosFamily.dimension_lower h.out)

end FiniteErdosStar

namespace CountableErdosStar

/-- The complete metric on the label space. -/
@[expose, instance_reducible] public noncomputable def labelMetric : MetricSpace SumSpace :=
  completelyMetrizableMetric _

attribute [local instance high] labelMetric

noncomputable local instance (priority := high) : UniformSpace SumSpace :=
  labelMetric.toUniformSpace

local instance : CompleteSpace SumSpace := complete_completelyMetrizableMetric _

/-- The star labelled by two copies of the sum of the finite sections. -/
public abbrev Space := @ErdosFamily.Space SumSpace labelMetric

/-- The common point of the branches. -/
public noncomputable def tip : Space := ErdosFamily.tip SumSpace

/-- The star is completely metrizable. -/
public theorem isCompletelyMetrizableSpace : IsCompletelyMetrizableSpace Space :=
  ErdosFamily.isCompletelyMetrizableSpace

/-- The star is separable. -/
public theorem separableSpace : SeparableSpace Space := ErdosFamily.separableSpace

/-- Removing the tip leaves a totally disconnected space. -/
public theorem hasDispersionPoint : HasDispersionPoint Space := ErdosFamily.hasDispersionPoint

/-- Exchanging the label copies moves a point. -/
public theorem not_rigid : ¬ RigidSpace Space := ErdosFamily.not_rigid

/-- Every continuous self-map fixes a point. -/
public theorem fixedPointProperty : FixedPointProperty Space := ErdosFamily.fixedPointProperty

/-- The sum of the sections gives a countable-dimensional star. -/
public theorem countableDimensional : CountableDimensionalSpace Space :=
  ErdosFamily.countableDimensional

/-- The closed slice has unbounded dimension. -/
public theorem not_finiteDimensional : ¬ FiniteDimensionalSpace Space := by
  intro h
  obtain ⟨n, hn⟩ := h.out
  exact FiniteRSW.not_finiteDimensional ⟨n, ErdosFamily.dimension_lower hn⟩

end CountableErdosStar

end TopologyByExample

end _Consolidated_002

-- Source: TopologyByExample.Spaces.HewittBiconnected
section _Consolidated_003

/-!
# Two strongly connected parts of Hewitt's condensed corkscrew

For the given enumeration of pairs, choose a partition of the component
indices with connecting corkscrews of either colour available between every
two points of that colour.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
open Set Topology TopologicalSpace
namespace TopologyByExample.HewittCondensedCorkscrew

private noncomputable def middle (i : OmegaOne) : Space :=
  ⟨i, 0, DeletedTychonoffPlank.mkCoe ⊥ (0 : ℕ)⟩

private noncomputable def link (x : Space) (j : OmegaOne) := pairs.symm (x, middle j)

private theorem link_injective (x : Space) : Function.Injective (link x) := by
  intro i j h
  exact congrArg (fun p : Space × Space ↦ p.2.index) (pairs.symm.injective h)

private noncomputable def tags (a j : OmegaOne) : Set OmegaOne :=
  {j, link (pairs a).1 j, link (pairs a).2 j}

private theorem tags_finite (a j : OmegaOne) : (tags a j).Finite := by simp [tags]

private theorem fresh (a : OmegaOne) {D : Set OmegaOne} (hD : D.Countable) :
    ∃ j, Disjoint (tags a j) D := by
  let E := D ∪ link (pairs a).1 ⁻¹' D ∪ link (pairs a).2 ⁻¹' D
  have he : E.Countable := (hD.union (hD.preimage (link_injective _))).union
    (hD.preimage (link_injective _))
  obtain ⟨j, hj⟩ : Eᶜ.Nonempty := by
    by_contra h
    exact not_countable_univ ((compl_empty_iff.mp (not_nonempty_iff_eq_empty.mp h)) ▸ he)
  refine ⟨j, disjoint_left.mpr ?_⟩
  rintro _ (rfl | rfl | rfl) h
  exacts [hj (Or.inl (Or.inl h)), hj (Or.inl (Or.inr h)), hj (Or.inr h)]

private theorem choose_stage (a : OmegaOne) (prev : ∀ b, b < a → Bool → OmegaOne) :
    ∃ f : Bool → OmegaOne, Disjoint (tags a (f false)) (tags a (f true)) ∧
      ∀ b (h : b < a) c d, Disjoint (tags a (f c)) (tags b (prev b h d)) := by
  classical
  let D := ⋃ b : Iio a, ⋃ c : Bool, tags b.val (prev b.val b.property c)
  have : Countable (Iio a) := (OmegaOne.countable_Iio a).to_subtype
  have hD : D.Countable := countable_iUnion fun b ↦ countable_iUnion fun c ↦
    (tags_finite _ _).countable
  obtain ⟨u, hu⟩ := fresh a hD
  obtain ⟨v, hv⟩ := fresh a (hD.union (tags_finite a u).countable)
  let f : Bool → OmegaOne | false => u | true => v
  refine ⟨f, (hv.mono_right subset_union_right).symm, ?_⟩
  intro b hb c d
  have hs : tags b (prev b hb d) ⊆ D := fun z hz ↦ mem_iUnion₂.mpr ⟨⟨b,hb⟩,d,hz⟩
  cases c with
  | false => exact hu.mono_right hs
  | true => exact hv.mono_right (hs.trans subset_union_left)

private noncomputable def choice : OmegaOne → Bool → OmegaOne :=
  wellFounded_lt.fix fun a prev ↦ (choose_stage a prev).choose

private theorem choice_spec (a : OmegaOne) :
    Disjoint (tags a (choice a false)) (tags a (choice a true)) ∧
      ∀ b (_ : b < a) c d, Disjoint (tags a (choice a c)) (tags b (choice b d)) := by
  have he : choice a = (choose_stage a (fun b _ ↦ choice b)).choose := by
    rw [choice, WellFounded.fix_eq]
  simpa only [he] using (choose_stage a (fun b _ ↦ choice b)).choose_spec

private noncomputable def colours : Bool → Set OmegaOne
  | true => ⋃ a, tags a (choice a true)
  | false => (⋃ a, tags a (choice a true))ᶜ

private theorem tags_subset (a : OmegaOne) (c : Bool) : tags a (choice a c) ⊆ colours c := by
  cases c with
  | true => exact fun _ h ↦ mem_iUnion.mpr ⟨a,h⟩
  | false =>
    intro z hz h
    obtain ⟨b,hb⟩ := mem_iUnion.mp h
    rcases lt_trichotomy a b with hab | rfl | hba
    · exact disjoint_left.mp ((choice_spec b).2 a hab true false) hb hz
    · exact disjoint_left.mp (choice_spec a).1 hz hb
    · exact disjoint_left.mp ((choice_spec a).2 b hba false true) hz hb

private noncomputable def sector (c : Bool) := Space.index ⁻¹' colours c

private theorem sector_strong (c : Bool) : StronglyConnectedSpace (sector c) := by
  refine ⟨fun f x y ↦ ?_⟩
  let a := pairs.symm (x.val, y.val)
  let j := choice a c
  have he : pairs a = (x.val,y.val) := pairs.apply_symm_apply _
  have hj : j ∈ colours c := tags_subset a c (Or.inl rfl)
  let z : sector c := ⟨middle j, hj⟩
  have join (u : sector c) (h : link u.val j ∈ colours c) : f u = f z := by
    let i := link u.val j
    have hi : pairs i = (u.val, middle j) := pairs.apply_symm_apply _
    have hm (t : TychonoffCorkscrew.Space) : copy i t ∈ sector c := by
      cases t with
      | neg => simpa only [copy, hi] using (show middle j ∈ sector c from hj)
      | pos => simpa only [copy, hi] using u.property
      | point k v => exact h
    let e (t : TychonoffCorkscrew.Space) : sector c := ⟨copy i t, hm t⟩
    have hc : Continuous e := (continuous_copy i).subtype_mk _
    have hh := TychonoffCorkscrew.ideal_values_eq (f.continuous.comp hc)
    have epos : e .pos = u := Subtype.ext (congrArg Prod.fst hi)
    have eneg : e .neg = z := Subtype.ext (congrArg Prod.snd hi)
    simpa only [Function.comp_apply, epos, eneg] using hh.symm
  apply (join x ?_).trans (join y ?_).symm
  · apply tags_subset a c
    exact Or.inr (Or.inl (by rw [he]))
  · apply tags_subset a c
    exact Or.inr (Or.inr (by change link y.val j = _; rw [he]))

private theorem sector_not_subsingleton (c : Bool) : ¬(sector c).Subsingleton := by
  let j := choice ⊥ c
  have hj : j ∈ colours c := tags_subset ⊥ c (Or.inl rfl)
  let x := middle j
  let y : Space := ⟨j,1,x.coord⟩
  intro h
  exact (by norm_num : (0 : ℤ) ≠ 1) (congrArg Space.level (h (x := x) hj (y := y) hj))

/-- The component labels split into two parts whose spaces of ordinary points
are both strongly connected and have at least two points. -/
theorem exists_partition_stronglyConnected :
    ∃ s : Set Space, StronglyConnectedSpace s ∧ StronglyConnectedSpace ↥(sᶜ) ∧
      ¬s.Subsingleton ∧ ¬sᶜ.Subsingleton :=
  ⟨sector true, sector_strong true, sector_strong false,
    sector_not_subsingleton true, sector_not_subsingleton false⟩

/-- Hewitt's condensed corkscrew is not biconnected. -/
theorem not_biconnectedSpace : ¬BiconnectedSpace Space := by
  intro _
  obtain ⟨s, hs, ht, hns, hnt⟩ := exists_partition_stronglyConnected
  let _ := hs
  let _ := ht
  have hpre : IsPreconnected s := isPreconnected_iff_preconnectedSpace.mpr inferInstance
  have hpre' : IsPreconnected sᶜ := isPreconnected_iff_preconnectedSpace.mpr inferInstance
  exact (BiconnectedSpace.subsingleton_or_subsingleton hpre hpre' disjoint_compl_right).elim hns hnt

end TopologyByExample.HewittCondensedCorkscrew

end
end _Consolidated_003

-- Source: TopologyByExample.Spaces.UltraHeights
section _Consolidated_004

/-!
# Core compactness without generation by compact subspaces

A variation of the Hofmann–Lawson construction with base βℕ. Delete
at most one height per fibre, preserving the frame of open sets.
A diagonal choice of deletions makes all compact projections finite.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Cardinal

namespace TopologyByExample.UltraHeights

/-- An indexed family of sets at least as large as the index set
admits distinct representatives. -/
theorem representatives {I Y : Type} (A : I → Set Y) (hA : ∀ i, #I ≤ #(A i)) :
    ∃ f : I → Y, Function.Injective f ∧ ∀ i, f i ∈ A i := by
  classical
  obtain ⟨e⟩ : Nonempty ((#I).ord.ToType ≃ I) := Cardinal.eq.mp (mk_ord_toType _)
  have fresh (i : (#I).ord.ToType) (f : ∀ j, j < i → Y) :
      ∃ y ∈ A (e i), ∀ j hj, y ≠ f j hj := by
    have h := mk_Iio_lt i (by simp)
    rw [mk_ord_toType] at h
    let F (j : Iio i) := f j j.property
    obtain ⟨y, hy, hn⟩ := not_subset.mp (show ¬ A (e i) ⊆ range F from fun hs ↦
      (h.trans_le (hA (e i))).not_ge ((mk_le_mk_of_subset hs).trans mk_range_le))
    exact ⟨y, hy, fun j hj he ↦ hn ⟨⟨j, hj⟩, he.symm⟩⟩
  let F : (#I).ord.ToType → Y := wellFounded_lt.fix fun i f ↦ (fresh i f).choose
  have hf (i) : F i ∈ A (e i) ∧ ∀ j, j < i → F i ≠ F j := by
    have eq : F i = (fresh i (fun j _ ↦ F j)).choose := WellFounded.fix_eq _ _ _
    rw [eq]
    exact (fresh i (fun j _ ↦ F j)).choose_spec
  have hin : Function.Injective F := by
    intro i j he
    rcases lt_trichotomy i j with h | h | h
    · exact ((hf j).2 i h he.symm).elim
    · exact h
    exact ((hf i).2 j h he).elim
  exact ⟨F ∘ e.symm, hin.comp e.symm.injective, fun i ↦ by simpa using (hf (e.symm i)).1⟩

/-- The horizontal space βℕ. -/
abbrev Base := Ultrafilter ℕ

/-- Each family of closed cuts with infinite zeroth member gets one coordinate. -/
abbrev Family := {E : ℚ → Closeds Base // (E 0).carrier.Infinite}

private theorem closeds_bound : #(Closeds Base) ≤ 2 ^ 𝔠 := by
  let d (C : Closeds Base) := {s : Set ℕ | {u : Base | s ∈ u} ⊆ C.carrierᶜ}
  have mono (C D : Closeds Base) (h : d C = d D) : C.carrierᶜ ⊆ D.carrierᶜ := by
    intro x hx
    obtain ⟨_, ⟨s, rfl⟩, hm, hs⟩ := ultrafilterBasis_is_basis.exists_subset_of_mem_open
      hx C.isClosed.isOpen_compl
    have hd : s ∈ d D := h ▸ (show s ∈ d C from hs)
    exact hd hm
  have hi : Function.Injective d := fun C D h ↦
    Closeds.ext (compl_injective (Subset.antisymm (mono C D h) (mono D C h.symm)))
  exact (mk_le_of_injective hi).trans_eq (by simp [mk_set])

private theorem family_bound : #Family ≤ 2 ^ 𝔠 := by
  refine (mk_subtype_le _).trans ?_
  rw [mk_arrow, mk_eq_aleph0 ℚ, lift_id, lift_id]
  exact (power_le_power_right closeds_bound).trans_eq (by
    rw [← power_mul,
      Cardinal.mul_eq_left aleph0_lt_continuum.le aleph0_lt_continuum.le aleph0_ne_zero])

/-- The closed cuts admit distinct representatives at height zero. -/
theorem existence : ∃ f : Family → Base, Function.Injective f ∧
    ∀ E, f E ∈ (E.val 0).carrier := by
  refine representatives _ (fun E ↦ family_bound.trans ?_)
  obtain ⟨f, hf⟩ := StoneCechNaturals.exists_closedEmbedding_of_infinite_isClosed
    E.property (E.val 0).isClosed
  have h := mk_le_of_injective hf.injective
  rw [mk_ultrafilter_of_infinite, mk_nat, two_power_aleph0] at h
  exact h

/-- A chosen point of the zeroth member, distinct for different families. -/
def point : Family → Base := existence.choose

/-- A height described by the closed cuts at its chosen coordinate. -/
def Cut (E : Family) (t : ℝ) : Prop := ∀ q : ℚ, point E ∈ (E.val q).carrier ↔ (q : ℝ) ≤ t

/-- Vertically, omit any height described by its assigned family of cuts. -/
abbrev Space := {p : Base × LowerOpenUnit // ∀ E, p.1 = point E → ¬ Cut E p.2.val.val}

private theorem between (x : Base) {a b : ℝ} (ha : 0 ≤ a) (hb : b ≤ 1) (h : a < b) :
    ∃ p : Space, p.val.1 = x ∧ a < p.val.2.val.val ∧ p.val.2.val.val < b := by
  obtain ⟨r, hr, hr'⟩ := exists_between h
  obtain ⟨s, hs, hs'⟩ := exists_between hr'
  let m : LowerOpenUnit := ⟨⟨r, ha.trans_lt hr, hr'.trans_le hb⟩⟩
  let n : LowerOpenUnit := ⟨⟨s, ha.trans_lt (hr.trans hs), hs'.trans_le hb⟩⟩
  by_cases he : ∀ E, x = point E → ¬ Cut E r
  · exact ⟨⟨(x, m), he⟩, rfl, hr, hr'⟩
  push Not at he
  obtain ⟨E, rfl, he⟩ := he
  refine ⟨⟨(point E, n), ?_⟩, rfl, hr.trans hs, hs'⟩
  intro D h hd
  obtain rfl := existence.choose_spec.1 h
  obtain ⟨q, hq, hq'⟩ := exists_rat_btwn hs
  exact hq.not_ge ((he q).mp ((hd q).mpr hq'.le))

private theorem onto (x : Base) : ∃ p : Space, p.val.1 = x := by
  obtain ⟨p, hp, _⟩ := between x le_rfl le_rfl zero_lt_one
  exact ⟨p, hp⟩

instance : Nontrivial Space := by
  have : Nontrivial Base := Ultrafilter.pure_injective.nontrivial
  exact Function.Surjective.nontrivial
    (show Function.Surjective (fun p : Space ↦ p.val.1) from onto)

private theorem reflects {U V : Set (Base × LowerOpenUnit)} (hu : IsOpen U) (hv : IsOpen V)
    (hs : (Subtype.val : Space → _) ⁻¹' U ⊆ Subtype.val ⁻¹' V) : U ⊆ V := by
  rintro ⟨x, y⟩ h
  obtain ⟨G, H, _, hh, hx, hy, hg⟩ := isOpen_prod_iff.mp hu x y h
  obtain ⟨a, ha, rfl⟩ := LowerOpenUnit.isOpen_iff.mp hh
  obtain ⟨⟨⟨_, z⟩, hz⟩, rfl, hyz, hza⟩ := between x y.val.property.1.le ha.2 hy
  have hm : (_, z) ∈ V := hs (a := ⟨(_, z), hz⟩) (hg ⟨hx, hza⟩)
  obtain ⟨P, Q, _, hq, hp, hzq, ht⟩ := isOpen_prod_iff.mp hv _ z hm
  obtain ⟨b, _, rfl⟩ := LowerOpenUnit.isOpen_iff.mp hq
  exact ht ⟨hp, lt_trans hyz hzq⟩

/-- Core compactness passes to an embedded subspace on which taking
traces of open sets reflects inclusion. -/
theorem core_of_reflects {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]
    [CoreCompactSpace Y] {f : X → Y} (hf : IsEmbedding f)
    (hr : ∀ U V : Set Y, IsOpen U → IsOpen V → f ⁻¹' U ⊆ f ⁻¹' V → U ⊆ V) :
    CoreCompactSpace X := by
  constructor
  intro U hu x hx
  obtain ⟨W, hw, rfl⟩ := hf.isInducing.isOpen_iff.mp hu
  obtain ⟨V, hv, hm, hs, ht⟩ := CoreCompactSpace.exists_wayBelowOpen _ hw _ hx
  refine ⟨_, hv.preimage hf.continuous, hm, preimage_mono hs, fun C hc hcov ↦ ?_⟩
  choose G hg he using fun s : C ↦ hf.isInducing.isOpen_iff.mp (hc _ s.property)
  have hsub : W ⊆ ⋃₀ range G := by
    apply hr _ _ hw (isOpen_sUnion (forall_mem_range.mpr hg))
    intro y hy
    obtain ⟨s, hsc, hys⟩ := mem_sUnion.mp (hcov hy)
    refine mem_sUnion.mpr ⟨_, mem_range_self (⟨s, hsc⟩ : C), ?_⟩
    exact (Set.ext_iff.mp (he ⟨s, hsc⟩) y).mpr hys
  obtain ⟨D, hd, hfin, hVD⟩ := ht _ (forall_mem_range.mpr hg) hsub
  refine ⟨preimage f '' D, ?_, hfin.image _, fun y hy ↦ ?_⟩
  · rintro _ ⟨s, hs, rfl⟩
    obtain ⟨t, rfl⟩ := hd hs
    exact (he t).symm ▸ t.property
  obtain ⟨s, hs, hys⟩ := mem_sUnion.mp (hVD hy)
  exact mem_sUnion.mpr ⟨f ⁻¹' s, mem_image_of_mem _ hs, hys⟩

/-- Vertical omissions preserve core compactness. -/
theorem core : CoreCompactSpace Space := by
  have : CoreCompactSpace (Base × LowerOpenUnit) := coreCompactSpace_of_locallyCompactSpace
  exact core_of_reflects IsEmbedding.subtypeVal fun _ _ ↦ reflects

private def proj (p : Space) : Base := p.val.1

private theorem cont : Continuous proj := continuous_fst.comp continuous_subtypeVal

private theorem height_cont : Continuous (fun p : Space ↦ p.val.2) :=
  continuous_snd.comp continuous_subtypeVal

/-- Every compact subspace meets just finitely many vertical fibres. -/
theorem projection_finite (K : Set Space) (hk : IsCompact K) :
    ((fun p : Space ↦ p.val.1) '' K).Finite := by
  let D (q : ℚ) := K ∩ {p : Space | (q : ℝ) ≤ p.val.2.val.val}
  have hd (q) : IsCompact (D q) := by
    have he : {p : Space | (q : ℝ) ≤ p.val.2.val.val} =
        ((fun p : Space ↦ p.val.2) ⁻¹' {y : LowerOpenUnit | y.val.val < (q : ℝ)})ᶜ := by
      ext
      simp
    exact hk.inter_right (he ▸ ((LowerOpenUnit.isOpen_lt q).preimage height_cont).isClosed_compl)
  let E (q : ℚ) : Closeds Base := ⟨proj '' D q, ((hd q).image cont).isClosed⟩
  by_contra hinf
  have hzero : (E 0).carrier.Infinite := by
    refine (show (proj '' K).Infinite from hinf).mono (image_mono fun p hp ↦ ⟨hp, ?_⟩)
    exact_mod_cast p.val.2.val.property.1.le
  let A : Family := ⟨E, hzero⟩
  let x := point A
  obtain ⟨p, hp, hpx⟩ := (show x ∈ proj '' D 0 from existence.choose_spec.2 A)
  let F := K ∩ {p | proj p = x}
  have hf : IsCompact F := hk.inter_right (isClosed_eq cont continuous_const)
  obtain ⟨_, ⟨z, hz, rfl⟩, hmax⟩ := LowerOpenUnit.exists_max_of_isCompact
    (hf.image height_cont) ⟨p.val.2, p, ⟨hp.1, hpx⟩, rfl⟩
  refine z.property A hz.2 fun q ↦ ?_
  change x ∈ proj '' D q ↔ _
  constructor
  · rintro ⟨u, hu, he⟩
    exact le_trans hu.2 (hmax u.val.2 ⟨u, ⟨hu.1, he⟩, rfl⟩)
  exact fun h ↦ ⟨z, ⟨hz.1, h⟩, hz.2⟩

private theorem proj_open : IsOpenMap proj := by
  rintro U hu
  obtain ⟨V, hv, rfl⟩ := isOpen_induced_iff.mp hu
  refine isOpen_iff_forall_mem_open.mpr ?_
  rintro _ ⟨⟨⟨x, y⟩, hy⟩, h, rfl⟩
  obtain ⟨G, H, hg, hh, hx, hy, ht⟩ := isOpen_prod_iff.mp hv x y h
  obtain ⟨a, ha, rfl⟩ := LowerOpenUnit.isOpen_iff.mp hh
  refine ⟨G, fun u hu ↦ ?_, hg, hx⟩
  obtain ⟨⟨⟨_, z⟩, hz⟩, rfl, _, hza⟩ := between u y.val.property.1.le ha.2 hy
  exact ⟨⟨(_, z), hz⟩, ht ⟨hu, hza⟩, rfl⟩

/-- Every inverse image from the base is closed on compact subspaces,
but the base itself is not discrete. -/
theorem not_one : ¬ CompactlyCoherentSpace Space := by
  intro h
  have closed (C : Set Base) : IsClosed (proj ⁻¹' C) := by
    apply (CompactlyCoherentSpace.isClosed_iff _).mpr
    intro K hk
    have hc : IsClosed (proj '' K ∩ C) := ((projection_finite K hk).inter_of_left _).isClosed
    have he : (Subtype.val : K → _) ⁻¹' (proj ⁻¹' C) =
        (proj ∘ Subtype.val) ⁻¹' (proj '' K ∩ C) := by
      ext y
      exact ⟨fun hy ↦ ⟨mem_image_of_mem _ y.property, hy⟩, fun hy ↦ hy.2⟩
    rw [he]
    exact hc.preimage (cont.comp continuous_subtypeVal)
  have disc : DiscreteTopology Base := discreteTopology_iff_isOpen_singleton.mpr fun x ↦ by
    have ho : IsOpen (proj ⁻¹' {x}) := isClosed_compl_iff.mp (closed {x}ᶜ)
    rw [← image_preimage_eq {x} (show Function.Surjective proj from onto)]
    exact proj_open _ ho
  have inf : Infinite Base := Infinite.of_injective _ (Ultrafilter.pure_injective (α := ℕ))
  have : Finite Base := finite_of_compact_of_discrete
  exact inf.false

end TopologyByExample.UltraHeights

end
end _Consolidated_004

-- Source: TopologyByExample.Spaces.LuzinLevels
section _Consolidated_005

/-!
# A Dowker space with a continuous injection into the line

The Luzin levels and separation argument are inspired by Juhász, Kunen
and Rudin. Here diamond chooses two convergent sequences at each point,
forcing simultaneous closure whenever two levels have the same region of
condensation. Initial segments are clopen.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace Order
open scoped Cardinal

namespace TopologyByExample.LuzinLevels

open OrdinalCombinatorics

/-- Countable ordinal ranks. -/
abbrev Stage := OrdinalCombinatorics.OmegaOne

/-- The least countable ordinal is the initial stage. -/
local instance : OrderBot Stage := WellFoundedLT.toOrderBot Stage

variable (h : Diamond)

/-- Points at countable ordinal ranks and finite heights. -/
structure Space (_h : Diamond) where
  /-- The ordinal rank. -/
  rank : OrdinalCombinatorics.OmegaOne
  /-- The finite height. -/
  ht : ℕ
  /-- Number in a dense set of labels. -/
  num : ℕ

instance : Nontrivial (Space h) := ⟨⟨⊥,0,0⟩, ⟨⊥,1,0⟩, by simp⟩

/-- A countable basis without empty members exists. -/
theorem basis_exists :
    ∃ B : ℕ → Set ℝ, (∀ i, IsOpen (B i)) ∧ (∀ i, (B i).Nonempty) ∧
      ∀ (x : ℝ) U, IsOpen U → x ∈ U → ∃ i, x ∈ B i ∧ B i ⊆ U := by
  obtain ⟨B, hc, _, hb⟩ := exists_countable_basis ℝ
  let T := {s ∈ B | s.Nonempty}
  obtain ⟨V, hv, hx, _⟩ := hb.exists_subset_of_mem_open (mem_univ (0 : ℝ)) isOpen_univ
  obtain ⟨f, hf⟩ := (hc.mono (show T ⊆ B from sep_subset _ _)).exists_eq_range
    ⟨V, hv, 0, hx⟩
  have hm (n : ℕ) : f n ∈ T := hf.symm ▸ mem_range_self n
  refine ⟨f, fun i ↦ hb.isOpen (hm i).1, fun i ↦ (hm i).2, fun x U ho hu ↦ ?_⟩
  obtain ⟨s, hs, hx, hsub⟩ := hb.exists_subset_of_mem_open hu ho
  obtain ⟨i,rfl⟩ : s ∈ range f := hf ▸ (show s ∈ T from ⟨hs, x, hx⟩)
  exact ⟨i,hx,hsub⟩

/-- A countable basis of nonempty open subsets of the line. -/
def B := basis_exists.choose

private theorem card : Cardinal.mk (Space h) = Cardinal.aleph 1 := by
  let e : Space h ≃ Stage × ℕ × ℕ :=
    ⟨fun x ↦ (x.rank,x.ht,x.num), fun y ↦ ⟨y.1,y.2.1,y.2.2⟩, fun _ ↦ rfl, fun _ ↦ rfl⟩
  rw [Cardinal.mk_congr e, Cardinal.mk_prod, Cardinal.mk_eq_aleph0 (ℕ × ℕ),
    Cardinal.lift_id, Cardinal.lift_id, RudinDowker.cardinal_index]
  simp

/-- Points on two sides can be coded below the first uncountable ordinal. -/
theorem code_exists : Nonempty ((Bool × Space h) ↪ Stage) := by
  change Cardinal.mk (Bool × Space h) ≤ Cardinal.mk Stage
  rw [Cardinal.mk_prod, Cardinal.lift_id, Cardinal.lift_id, card, RudinDowker.cardinal_index]
  simp only [Cardinal.mk_fintype, Fintype.card_bool, Nat.cast_ofNat, CharP.cast_eq_zero, zero_add]
  rw [Cardinal.mul_eq_right (Cardinal.aleph0_le_aleph _)
    ((show (2 : Cardinal) ≤ Cardinal.aleph0 by simp).trans (Cardinal.aleph0_le_aleph _)) (by simp)]

/-- Coding points with one of two tags. -/
def code := (code_exists h).some

private theorem countable_initial (a : Stage) : {x : Space h | x.rank ≤ a}.Countable := by
  apply MapsTo.countable_of_injOn (f := fun x : Space h ↦ (x.rank,x.ht,x.num))
    (t := Iic a ×ˢ (univ : Set (ℕ × ℕ))) (fun x hx ↦ ⟨hx, trivial⟩)
  · rintro ⟨u,v,w⟩ _ ⟨u',v',w'⟩ _ he
    simpa using he
  obtain ⟨b,hb⟩ := exists_gt a
  exact ((to_countable (Iio b)).mono (Iic_subset_Iio.mpr hb)).prod (to_countable _)

/-- Distinct real labels, dense at each rank and height, meeting every
closed nowhere dense set only countably often. -/
structure Labels where
  /-- Projection to the ordinary line. -/
  val : Space h → ℝ
  /-- No two points have the same label. -/
  inj : Injective val
  /-- Density on every block. -/
  dense : ∀ a n, DenseRange fun k ↦ val ⟨a,n,k⟩
  /-- The Luzin condition for closed nowhere dense sets. -/
  luzin : ∀ F : Set ℝ, IsClosed F → IsNowhereDense F → (val ⁻¹' F).Countable

/-- Diamond permits a simultaneous choice of all the labels. -/
theorem exists_labels : Nonempty (Labels h) := by
  obtain ⟨e⟩ : Nonempty (Stage ≃ OmegaOne) := Cardinal.eq.mp (by
    rw [OrdinalCardinalities.omegaOne, RudinDowker.cardinal_index]
    simp)
  obtain ⟨f,hf⟩ := LuzinCH.exists_enumeration (X := ℝ) h.continuum_hypothesis
  let F := f ∘ e
  have hf : Surjective F := hf.comp e.surjective
  let M (x : Space h) := ⋃ a ∈ Iic x.rank, (F a).val
  have hc (a : Stage) : (Iic a).Countable := by
    obtain ⟨b,hb⟩ := exists_gt a
    exact (to_countable (Iio b)).mono (Iic_subset_Iio.mpr hb)
  let U (x : Space h) := B x.num \ M x
  have hu (x) : Cardinal.mk (Space h) ≤ Cardinal.mk (U x) := by
    rw [card, Cardinal.aleph_one_le_iff]
    apply lt_of_not_ge
    intro hle
    have : Countable (U x) := Cardinal.mk_le_aleph0_iff.mp hle
    apply not_isMeagre_of_isOpen (basis_exists.choose_spec.1 x.num)
      (basis_exists.choose_spec.2.1 x.num)
    have hm : IsMeagre (M x) := isMeagre_biUnion (hc _) fun i _ ↦ (F i).property.2.isMeagre
    exact (hm.union (LuzinCH.isMeagre_of_countable (to_countable (U x)))).mono
      fun y hy ↦ (em (y ∈ M x)).imp_right fun hn ↦ ⟨hy, hn⟩
  obtain ⟨f, hi, hu⟩ := UltraHeights.representatives U hu
  refine ⟨f,hi,fun a n y ↦ mem_closure_iff.mpr ?_, fun S hs hd ↦ ?_⟩
  · intro V hv hy
    obtain ⟨i, _, hs⟩ := basis_exists.choose_spec.2.2 y V hv hy
    exact ⟨_, hs (hu ⟨a,n,i⟩).1, mem_range_self i⟩
  obtain ⟨a, ha⟩ := hf ⟨S,hs,hd⟩
  have he : (F a).val = S := congrArg Subtype.val ha
  apply (countable_initial h a).mono
  intro x hx
  change x.rank ≤ a
  exact le_of_not_gt fun hlt ↦ (hu x).2 (mem_iUnion₂.mpr ⟨a, hlt.le, he.symm ▸ hx⟩)

/-- Use the same labels throughout. -/
def labels : Labels h := Classical.choice (exists_labels h)

/-- The real coordinate of a point. -/
def label (x : Space h) := (labels h).val x

/-- A sequence with no increase in rank or height, converging to the
prescribed real label and escaping all earlier initial segments. -/
def Suitable (x : Space h) (u : ℕ → Space h) : Prop :=
  Tendsto (label h ∘ u) atTop (𝓝 (label h x)) ∧
  (∀ k, (u k).rank ≤ x.rank ∧ (u k).ht ≤ x.ht) ∧
    ∀ b < x.rank, ∀ᶠ k in atTop, b < (u k).rank

/-- Earlier points guessed on a given side. -/
def read (x : Space h) (j : Bool) : Set (Space h) :=
  {y | y.rank < x.rank ∧ code h (j,y) ∈ h.some.guess x.rank}

/-- Use a guessed sequence if possible. -/
theorem seq_exists (x : Space h) (j : Bool) :
    ∃ u, Suitable h x u ∧ ((∃ v, Suitable h x v ∧ range v ⊆ read h x j) →
        range u ⊆ read h x j) := by
  by_cases he : ∃ v, Suitable h x v ∧ range v ⊆ read h x j
  · exact ⟨_, he.choose_spec.1, fun _ ↦ he.choose_spec.2⟩
  exact ⟨fun _ ↦ x, ⟨tendsto_const_nhds, fun _ ↦ ⟨le_rfl,le_rfl⟩,
    fun _ h ↦ Eventually.of_forall fun _ ↦ h⟩, fun h ↦ (he h).elim⟩

/-- The chosen sequence on a given side. -/
def strand (x : Space h) (j : Bool) := (seq_exists h x j).choose

private theorem spec (x : Space h) (j : Bool) : Suitable h x (strand h x j) :=
  (seq_exists h x j).choose_spec.1

instance : TopologicalSpace (Space h) where
  IsOpen S := ∀ x ∈ S, ∀ j, ∀ᶠ i in atTop, strand h x j i ∈ S
  isOpen_univ := by simp
  isOpen_inter U V hu hv x hx j := (hu x hx.1 j).and (hv x hx.2 j)
  isOpen_sUnion S hs x hx j := by
    obtain ⟨U,hu,hx⟩ := hx
    exact (hs U hu x hx j).mono fun _ hi ↦ mem_sUnion_of_mem hi hu

private theorem conv (x : Space h) (j : Bool) :
    Tendsto (strand h x j) atTop (𝓝 x) :=
  tendsto_nhds.mpr fun _ hu hx ↦ hu x hx j

/-- The projection to the line is continuous. -/
theorem cont : Continuous (label h) :=
  continuous_def.mpr fun _ ho x hx j ↦ (spec h x j).1 (ho.mem_nhds hx)

instance : T2Space (Space h) := T2Space.of_injective_continuous (labels h).inj (cont h)

/-- The subspace topology on the real labels is a separable compression. -/
theorem compression : SeparableCompression (Space h) := by
  exact SeparableCompression.of_injection (cont h) (labels h).inj

private theorem initial (a : Stage) : IsClopen {x : Space h | x.rank ≤ a} := by
  constructor
  · apply isOpen_compl_iff.mp
    intro x hx j
    exact ((spec h x j).2.2 a (lt_of_not_ge hx)).mono fun _ h ↦ h.not_ge
  intro x hx j
  exact Eventually.of_forall fun k ↦ ((spec h x j).2.1 k).1.trans hx

private theorem bounded (A : Set (Space h)) (ha : A.Countable) :
    ∃ a : Stage, A ⊆ {x : Space h | x.rank ≤ a} := by
  obtain ⟨a,hb⟩ := exists_bound_of_countable (ha.image Space.rank)
  exact ⟨a, fun x hx ↦ (show x.rank < a from hb (mem_image_of_mem _ hx)).le⟩

/-- The points of the set up to a prescribed height in a region. -/
def part (A : Set (Space h)) (n : ℕ) (U : Set ℝ) :=
  {x ∈ A | x.ht ≤ n ∧ label h x ∈ U}

private def small (A : Set (Space h)) (n : ℕ) :=
  ⋃ i : ℕ, ⋃ (_ : (part h A n (B i)).Countable), B i

private def region (A : Set (Space h)) (n : ℕ) := (closure (small h A n))ᶜ

private theorem few (A : Set (Space h)) (n) :
    (part h A n (region h A n)ᶜ).Countable := by
  let F := small h A n
  have ho : IsOpen F := isOpen_iUnion fun i ↦ isOpen_iUnion fun _ ↦
    basis_exists.choose_spec.1 i
  have hf : IsClosed (closure F \ F) := isClosed_closure.sdiff ho
  have hd : IsNowhereDense (closure F \ F) := by
    rw [IsNowhereDense, hf.closure_eq]
    apply eq_empty_of_forall_notMem
    intro x hx
    obtain ⟨y, hy, hyf⟩ := mem_closure_iff.mp (interior_subset hx).1 _
      isOpen_interior hx
    exact (interior_subset hy).2 hyf
  have hc : (part h A n F).Countable := by
    apply (countable_iUnion fun i : ℕ ↦ countable_iUnion
      fun hi : (part h A n (B i)).Countable ↦ hi).mono
    rintro x ⟨hx, hn, ht⟩
    obtain ⟨i, hi, hxi⟩ := mem_iUnion₂.mp ht
    exact mem_iUnion₂.mpr ⟨i, hi, hx, hn, hxi⟩
  apply (hc.union ((labels h).luzin _ hf hd)).mono
  rintro x ⟨hx, hn, he⟩
  by_cases hF : label h x ∈ F
  · exact Or.inl ⟨hx, hn, hF⟩
  exact Or.inr ⟨not_not.mp he,hF⟩

private theorem hit (A : Set (Space h)) (n : ℕ) (W : Set ℝ) (hW : W ⊆ region h A n)
    (i) (hi : B i ⊆ W) : ¬ (part h A n (B i)).Countable := by
  intro hc
  obtain ⟨x,hx⟩ := basis_exists.choose_spec.2.1 i
  exact hW (hi hx) (subset_closure (mem_iUnion₂.mpr ⟨i,hc,hx⟩))

private theorem use_guess (x : Space h) (j : Bool) (hx : IsSuccLimit x.rank)
    (hu : ∀ a < x.rank, ∀ V : Set ℝ, IsOpen V → label h x ∈ V →
      ∃ y ∈ read h x j, a < y.rank ∧ y.ht ≤ x.ht ∧ label h y ∈ V) :
    range (strand h x j) ⊆ read h x j := by
  apply (seq_exists h x j).choose_spec.2
  let L := (exists_ladder ⟨x.rank,hx⟩).some
  let r (i : ℕ) : ℝ := 1 / (i + 1)
  choose u hm hr ht he using fun i ↦ hu _ (L.below i) (Metric.ball (label h x) (r i))
    Metric.isOpen_ball (Metric.mem_ball_self (by unfold r; positivity))
  refine ⟨u, ⟨Metric.tendsto_nhds.mpr ?_, fun i ↦ ⟨(hm i).1.le, ht i⟩, ?_⟩,
    range_subset_iff.mpr hm⟩
  · intro ε hε
    have h₀ : Tendsto r atTop (𝓝 0) := tendsto_one_div_add_atTop_nhds_zero_nat
    filter_upwards [h₀.eventually (gt_mem_nhds hε)] with i hi
    exact lt_trans (Metric.mem_ball.mp (he i)) hi
  intro b hb
  obtain ⟨i,hi⟩ := L.cofinal b hb
  filter_upwards [eventually_ge_atTop i] with k hk
  exact (hi.trans_le (L.strictMono.monotone hk)).trans (hr k)

private theorem witnesses (A : Bool → Set (Space h)) (n : Bool → ℕ)
    (W : Set ℝ) (hs : ∀ j i, B i ⊆ W → ¬(part h (A j) (n j) (B i)).Countable) (b : Stage) :
    ∃ f : Stage, ∀ j i, B i ⊆ W → ∃ y ∈ part h (A j) (n j) (B i),
      b < y.rank ∧ y.rank < f ∧ code h (j,y) < f := by
  have he (p : Bool × {i : ℕ // B i ⊆ W}) :
      ∃ y ∈ part h (A p.1) (n p.1) (B p.2.val), b < y.rank := by
    by_contra! hn
    exact hs p.1 _ p.2.property ((countable_initial h b).mono fun _ hx ↦
      hn _ hx)
  choose y hy hb using he
  obtain ⟨c,hc⟩ := exists_bound_of_countable
    ((countable_range fun p ↦ (y p).rank).union (countable_range fun p ↦ code h (p.1,y p)))
  refine ⟨c, fun j i hi ↦ ?_⟩
  let p : Bool × {i : ℕ // B i ⊆ W} := (j,⟨i,hi⟩)
  exact ⟨y p, hy p, hb p, hc (Or.inl (mem_range_self p)), hc (Or.inr (mem_range_self p))⟩

/-- Two sets with a common open region of condensation at bounded heights
have a common limit at any prescribed greater or equal height. -/
theorem simultaneous (A : Bool → Set (Space h)) (n : Bool → ℕ)
    (m : ℕ) (hm : ∀ j, n j ≤ m) (W : Set ℝ) (ho : IsOpen W) (hw : W.Nonempty)
    (hs : ∀ j i, B i ⊆ W → ¬(part h (A j) (n j) (B i)).Countable) :
    ∃ x : Space h, x.ht = m ∧ ∀ j, x ∈ closure (A j) := by
  choose f hf using witnesses h A n W hs
  have hcf : Order.cof Stage ≠ Cardinal.aleph0 := by
    simpa only [RudinDowker.cof_index, Nat.cast_zero, zero_add] using
      Cardinal.aleph0_lt_aleph_one.ne'
  have hC : IsClub {a : Stage | ∀ b < a, f b < a} :=
    IsClub.diag hcf fun b ↦ isClub_Ioi (f b)
  let D := code h '' {p | p.2 ∈ A p.1}
  obtain ⟨a, ha, hc, hal⟩ := h.some.stationary D (hC.inter hcf isClub_limitStages)
  obtain ⟨k,hk⟩ := (labels h).dense a m |>.exists_mem_open ho hw
  let x : Space h := ⟨a,m,k⟩
  have he (j) : range (strand h x j) ⊆ read h x j := by
    apply use_guess h x j hal
    intro b hb V hv hx
    obtain ⟨i, _, hi⟩ := basis_exists.choose_spec.2.2 (label h x) _
      (hv.inter ho) ⟨hx,hk⟩
    obtain ⟨y, hy, hb', hr, he⟩ := hf b j i (hi.trans inter_subset_right)
    have hh := hc b hb
    refine ⟨y, ⟨hr.trans hh, ?_⟩, hb', hy.2.1.trans (hm j), (hi hy.2.2).1⟩
    change code h (j,y) ∈ h.some.guess a
    rw [ha]
    exact ⟨mem_image_of_mem _ (show (j,y) ∈ {p | p.2 ∈ A p.1} from hy.1), he.trans hh⟩
  refine ⟨x, rfl, fun j ↦ mem_closure_of_tendsto (conv h _ j) ?_⟩
  apply Eventually.of_forall
  intro i
  have hD : code h (j,strand h x j i) ∈ D ∩ Iio a :=
    ha ▸ (show code h (j,strand h x j i) ∈ h.some.guess a from (he j (mem_range_self i)).2)
  exact ((code h).injective.mem_set_image).mp hD.1

private structure Pair where
  left : Set (Space h)
  right : Set (Space h)
  cl : IsClosed left
  cr : IsClosed right
  dis : Disjoint left right

private def packet (x : Space h) (j : Bool) := insert x (range (strand h x j))

private theorem extend_left (P : Pair h) (x : Space h) (j : Bool) (hx : x ∉ P.right) :
    ∃ Q : Pair h, P.left ⊆ Q.left ∧ P.right ⊆ Q.right ∧
      packet h x j ⊆ Q.left ∪ Q.right := by
  let u := strand h x j
  classical
  let v (i) := if u i ∈ P.right then x else u i
  have he : Tendsto v atTop (𝓝 x) := by
    apply (conv h x j).congr'
    filter_upwards [(conv h x j).eventually (P.cr.isOpen_compl.mem_nhds hx)] with i hi
    exact (ite_eq_right (show u i ∉ P.right from hi)).symm
  have hd : Disjoint (insert x (range v)) P.right := by
    apply disjoint_left.mpr
    rintro _ (rfl | ⟨i,rfl⟩) hy
    · exact hx hy
    unfold v at hy
    split at hy
    · exact hx hy
    contradiction
  refine ⟨⟨_, _, P.cl.union he.isCompact_insert_range.isClosed, P.cr,
    disjoint_union_left.mpr ⟨P.dis,hd⟩⟩, subset_union_left, subset_rfl, ?_⟩
  rintro _ (rfl | ⟨i,rfl⟩)
  · exact Or.inl (Or.inr (mem_insert _ _))
  by_cases h : u i ∈ P.right
  · exact Or.inr h
  exact Or.inl (Or.inr (mem_insert_of_mem _ (mem_range.mpr ⟨i,ite_eq_right h⟩)))

private theorem extend (P : Pair h) (x : Space h) (j : Bool) :
    ∃ Q : Pair h, P.left ⊆ Q.left ∧ P.right ⊆ Q.right ∧
      packet h x j ⊆ Q.left ∪ Q.right := by
  by_cases hx : x ∈ P.right
  · obtain ⟨Q,hr,hl,hs⟩ := extend_left h ⟨_,_,P.cr,P.cl,P.dis.symm⟩ x j
      (fun hy ↦ disjoint_left.mp P.dis hy hx)
    exact ⟨⟨_,_,Q.cr,Q.cl,Q.dis.symm⟩,hl,hr,hs.trans (le_of_eq (union_comm _ _))⟩
  exact extend_left h P x j hx

private theorem separate_initial (a : Stage) (P : Pair h) :
    ∃ U V, IsOpen U ∧ IsOpen V ∧ Disjoint U V ∧
      (∀ x, x.rank ≤ a → x ∈ P.left → x ∈ U) ∧ (∀ x, x.rank ≤ a → x ∈ P.right → x ∈ V) := by
  let D := {x : Space h | x.rank ≤ a}
  have hc : (D ×ˢ (univ : Set Bool)).Countable := (countable_initial h a).prod (to_countable _)
  obtain ⟨f,hf⟩ := hc.exists_eq_range ⟨(⟨a,0,0⟩,true), (show a ≤ a from le_rfl),trivial⟩
  choose g hl hr hs using fun n Q ↦ extend h Q (f n).1 (f n).2
  let p (n : ℕ) : Pair h := Nat.rec P g n
  have hL : Monotone fun n ↦ (p n).left := monotone_nat_of_le_succ fun i ↦ hl i _
  have hR : Monotone fun n ↦ (p n).right := monotone_nat_of_le_succ fun i ↦ hr i _
  let U := ⋃ n, (p n).left
  let V := ⋃ n, (p n).right
  have hd : Disjoint U V := by
    apply disjoint_left.mpr
    intro x hx hy
    obtain ⟨i,hi⟩ := mem_iUnion.mp hx
    obtain ⟨k,hk⟩ := mem_iUnion.mp hy
    exact disjoint_left.mp (p (max i k)).dis (hL (le_max_left _ _) hi) (hR (le_max_right _ _) hk)
  have cover (x : Space h) (hx : x ∈ D) (j) :
      ∃ n, packet h x j ⊆ (p n).left ∪ (p n).right := by
    obtain ⟨i,hi⟩ : (x,j) ∈ range f := hf ▸ (show (x,j) ∈ D ×ˢ univ from ⟨hx,trivial⟩)
    have hi' := hs i (p i)
    rw [hi] at hi'
    exact ⟨i+1,hi'⟩
  refine ⟨D ∩ U, D ∩ V, ?_, ?_,
    hd.mono inter_subset_right inter_subset_right, ?_, ?_⟩
  · intro x hx j
    obtain ⟨n,hn⟩ := cover x hx.1 j
    have he : x ∉ (p n).right := fun h ↦ disjoint_left.mp hd hx.2 (mem_iUnion.mpr ⟨n,h⟩)
    filter_upwards [(conv h x j).eventually ((p n).cr.isOpen_compl.mem_nhds he)] with i hi
    exact ⟨((spec h x j).2.1 i).1.trans hx.1,
      mem_iUnion.mpr ⟨n, (hn (mem_insert_of_mem _ (mem_range_self i))).resolve_right hi⟩⟩
  · intro x hx j
    obtain ⟨n,hn⟩ := cover x hx.1 j
    have he : x ∉ (p n).left := fun h ↦ disjoint_left.mp hd (mem_iUnion.mpr ⟨n,h⟩) hx.2
    filter_upwards [(conv h x j).eventually ((p n).cl.isOpen_compl.mem_nhds he)] with i hi
    exact ⟨((spec h x j).2.1 i).1.trans hx.1,
      mem_iUnion.mpr ⟨n, (hn (mem_insert_of_mem _ (mem_range_self i))).resolve_left hi⟩⟩
  · exact fun x hx h ↦ ⟨hx, mem_iUnion.mpr ⟨0,h⟩⟩
  exact fun x hx h ↦ ⟨hx, mem_iUnion.mpr ⟨0,h⟩⟩

private def side (A : Set (Space h)) := ⋃ n, region h A n

private theorem open_side (A : Set (Space h)) : IsOpen (side h A) :=
  isOpen_iUnion fun _ ↦ isClosed_closure.isOpen_compl

private theorem outside (A : Set (Space h)) : (A \ label h ⁻¹' side h A).Countable := by
  apply (countable_iUnion (few h A)).mono
  rintro x ⟨hx,hn⟩
  exact mem_iUnion.mpr ⟨x.ht, hx, le_rfl, fun hc ↦ hn (mem_iUnion.mpr ⟨x.ht, hc⟩)⟩

private theorem side_disjoint (P : Pair h) : Disjoint (side h P.left) (side h P.right) := by
  apply disjoint_left.mpr
  intro x hx hy
  obtain ⟨n,hn⟩ := mem_iUnion.mp hx
  obtain ⟨m,hm⟩ := mem_iUnion.mp hy
  let A : Bool → Set (Space h) := fun b ↦ if b then P.left else P.right
  let N : Bool → ℕ := fun b ↦ if b then n else m
  let W := region h P.left n ∩ region h P.right m
  have ho : IsOpen W := isClosed_closure.isOpen_compl.inter isClosed_closure.isOpen_compl
  obtain ⟨y,_,hY⟩ := simultaneous h A N (max n m)
    (by
      rintro (_|_)
      · exact le_max_right _ _
      · exact le_max_left _ _) W ho ⟨x,hn,hm⟩
    (fun j ↦ hit h _ _ _ (by
      cases j
      · exact inter_subset_right
      · exact inter_subset_left))
  exact disjoint_left.mp P.dis (P.cl.closure_subset (hY true)) (P.cr.closure_subset (hY false))

/-- Countable exceptions are handled on a clopen initial segment. -/
theorem normal : NormalSpace (Space h) := by
  constructor
  intro H K hc hd he
  let P : Pair h := ⟨H,K,hc,hd,he⟩
  obtain ⟨a,ha⟩ := bounded h _ ((outside h H).union (outside h K))
  obtain ⟨U,V,hu,hv,hdis,hH,hK⟩ := separate_initial h a P
  let D := {x : Space h | x.rank ≤ a}
  let W (A : Set (Space h)) := Dᶜ ∩ label h ⁻¹' side h A
  have ho (A) : IsOpen (W A) :=
    (initial h a).isClosed.isOpen_compl.inter ((open_side h A).preimage (cont h))
  refine ⟨(U ∩ D) ∪ W H, (V ∩ D) ∪ W K, (hu.inter (initial h a).isOpen).union (ho _),
    (hv.inter (initial h a).isOpen).union (ho _), ?_, ?_, ?_⟩
  · intro x hx
    by_cases hx' : x ∈ D
    · exact Or.inl ⟨hH _ hx' hx,hx'⟩
    exact Or.inr ⟨hx',by_contra fun hn ↦ hx' (ha (Or.inl ⟨hx,hn⟩))⟩
  · intro x hx
    by_cases hx' : x ∈ D
    · exact Or.inl ⟨hK _ hx' hx,hx'⟩
    exact Or.inr ⟨hx',by_contra fun hn ↦ hx' (ha (Or.inr ⟨hx,hn⟩))⟩
  apply disjoint_left.mpr
  rintro x (hx|hx) (hy|hy)
  · exact disjoint_left.mp hdis hx.1 hy.1
  · exact hy.1 hx.2
  · exact hx.1 hy.2
  exact disjoint_left.mp (side_disjoint h P) hx.2 hy.2

private theorem lower (m : ℕ) (U : Set (Space h)) (hu : IsOpen U)
    (hm : ∀ x, m ≤ x.ht → x ∈ U) : {x : Space h | x.ht = 0 ∧ x ∉ U}.Countable := by
  have hn : ¬(region h Uᶜ 0).Nonempty := by
    intro hw
    obtain ⟨x,hx,ha⟩ := simultaneous h (fun _ ↦ Uᶜ) (fun _ ↦ 0) m
      (fun _ ↦ Nat.zero_le _) _ isClosed_closure.isOpen_compl hw
      (fun _ ↦ hit h _ _ _ Subset.rfl)
    exact hu.isClosed_compl.closure_subset (ha true) (hm x hx.ge)
  apply (few h Uᶜ 0).mono
  intro x hx
  exact ⟨hx.2,hx.1.le,fun hh ↦ hn ⟨_,hh⟩⟩

/-- Open supersets of the tails must have a common point at height zero. -/
theorem not_countablyMetacompact : ¬ CountablyMetacompactSpace (Space h) := by
  intro hc
  let F (n : ℕ) := {x : Space h | n ≤ x.ht}
  have hf (n) : IsClosed (F n) := by
    apply isOpen_compl_iff.mp
    intro x hx j
    exact Eventually.of_forall fun i hi ↦ hx (hi.trans ((spec h x j).2.1 i).2)
  have he : ⋂ n, F n = ∅ := eq_empty_of_forall_notMem fun x hx ↦
    Nat.not_succ_le_self _ (mem_iInter.mp hx (x.ht+1))
  obtain ⟨U,hu,ht,hn⟩ := exists_open_supersets_of_countablyMetacompactSpace F hf
    (fun _ _ h _ hx ↦ h.trans hx) he
  obtain ⟨a,ha⟩ := bounded h _ (countable_iUnion fun i ↦ lower h i (U i) (hu i)
    (fun _ hx ↦ ht i hx))
  obtain ⟨b,hb⟩ := exists_gt a
  apply eq_empty_iff_forall_notMem.mp hn (⟨b,0,0⟩ : Space h)
  exact mem_iInter.mpr fun i ↦ by_contra fun hi ↦ hb.not_ge (ha (mem_iUnion.mpr ⟨i,rfl,hi⟩))

/-- All but countably many points lie over open regions where the
set up to some finite height has uncountable traces. -/
theorem regions (A : Set (Space h)) : ∃ V : ℕ → Set ℝ, (∀ n, IsOpen (V n)) ∧
    (A \ label h ⁻¹' (⋃ n, V n)).Countable ∧
    ∀ n i, B i ⊆ V n → ¬ (part h A n (B i)).Countable :=
  ⟨region h A, fun _ ↦ isClosed_closure.isOpen_compl, outside h A,
    fun n ↦ hit h A n _ Subset.rfl⟩

/-- The portions of two disjoint closed sets on any bounded initial
segment have disjoint open neighbourhoods. -/
theorem segments (a : Stage) :
    IsClopen {x : Space h | x.rank ≤ a} ∧
    ∀ H K : Set (Space h), IsClosed H → IsClosed K → Disjoint H K →
      ∃ U V, IsOpen U ∧ IsOpen V ∧ Disjoint U V ∧
        (∀ x, x.rank ≤ a → x ∈ H → x ∈ U) ∧ (∀ x, x.rank ≤ a → x ∈ K → x ∈ V) :=
  ⟨initial h a, fun H K hc hd he ↦ separate_initial h a ⟨H,K,hc,hd,he⟩⟩

end TopologyByExample.LuzinLevels

end
end _Consolidated_005

-- Source: TopologyByExample.Spaces.PolishBiconnectedVL
section _Consolidated_006

/-!
# Section 7 and Theorem 1: A Polish biconnected space without a dispersion point under `V = L`

Completes the formalisation of Vinicius de Oliveira Rodrigues's construction of a Polish
biconnected space without a dispersion point under `VidnyanszkyCoanalyticInduction` (which follows
from Gödel's axiom of constructibility `V = L`):

* `isConnected_compl_finite`: for every finite `E ⊆ QuotX data`, the complement `Eᶜ` is connected
  (so `QuotX data` is connected and has no dispersion point).
* `exists_two_marks_of_isConnected_nontrivial`: every nondegenerate connected subset of
  `QuotX data` meets `setDX data` in at least two points.
* `exists_common_mark_of_isConnected_nontrivial`: any two nondegenerate connected subsets of
  `QuotX data` share a point of `setDX data` (so `QuotX data` is biconnected).
* `Space h`: for `h : VidnyanszkyCoanalyticInduction`, a nondegenerate Polish biconnected space
  with no dispersion point and with a countable dispersion set `setDX (spaceData h)`.

This file was written by Antigravity (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Filter

namespace TopologyByExample.PolishBiconnectedVL

/-! ### Section 7a: Finite-puncture connectedness and no dispersion point -/

/-- For each fixed index `lam`, the slice map `v ↦ quotMap data (lam, v)` is injective on
`ZSpace`. -/
theorem slice_quotMap_injective (data : TestFamilyData) (lam : TestIndex) :
    Function.Injective (fun v : ZSpace ↦ quotMap data (lam, v)) := by
  intro v₁ v₂ hEq
  dsimp only at hEq
  by_cases h1 : (lam, v₁) ∈ setA <;> by_cases h2 : (lam, v₂) ∈ setA
  · rw [quotMap_of_mem_setA data h1, quotMap_of_mem_setA data h2] at hEq
    have hlab : labelY data (lam, v₁) = labelY data (lam, v₂) := QuotX.mark_injective hEq
    obtain ⟨m₁, rfl⟩ := h1.2
    obtain ⟨m₂, rfl⟩ := h2.2
    have h1' : labelY data (lam, ePt m₁) = data.ℓ lam m₁ := labelY_ePt data lam m₁
    have h2' : labelY data (lam, ePt m₂) = data.ℓ lam m₂ := labelY_ePt data lam m₂
    rw [h1', h2'] at hlab
    have hmark : data.h lam (bPt 0 m₁) = data.h lam (bPt 0 m₂) := by
      rw [data.h_mark lam m₁, data.h_mark lam m₂, hlab]
    have hb : bPt 0 m₁ = bPt 0 m₂ := (data.h_emb lam).injective hmark
    exact congrArg ePt (bPt_injective_right 0 hb)
  · rw [quotMap_of_mem_setA data h1, quotMap_of_not_mem_setA data h2] at hEq
    cases hEq
  · rw [quotMap_of_not_mem_setA data h1, quotMap_of_mem_setA data h2] at hEq
    cases hEq
  · rw [quotMap_of_not_mem_setA data h1, quotMap_of_not_mem_setA data h2] at hEq
    have hsub := QuotX.unm_injective hEq
    exact congrArg Prod.snd (congrArg Subtype.val hsub)

/-- Any continuous `Bool`-valued function on `Eᶜ` (for finite `E ⊆ QuotX data`) is constant on the
surviving marked points `setDX data \ E`. -/
private theorem continuous_bool_const_on_marks (data : TestFamilyData) {E : Set (QuotX data)}
    (hE : E.Finite) (f : ↥(Eᶜ : Set (QuotX data)) → Bool) (hf : Continuous f) :
    ∃ b₀ : Bool, ∀ d : ℕ, ∀ hd : QuotX.mark d ∉ E, f ⟨.mark d, hd⟩ = b₀ := by
  classical
  let F : Finset ℕ := (hE.preimage QuotX.mark_injective.injOn).toFinset
  have hF_iff : ∀ d : ℕ, d ∈ F ↔ QuotX.mark d ∈ E := fun d ↦ by
    simp [F]
  let c : ℕ → Bool := fun d ↦ if h : QuotX.mark d ∈ E then false else f ⟨.mark d, h⟩
  have hconst : ∀ d₁ d₂ : ℕ, d₁ ∉ F → d₂ ∉ F → c d₁ = c d₂ := by
    intro d₁ d₂ hd₁ hd₂
    by_contra hne
    have h01 : (∃ m ∉ F, c m = false) ∧ (∃ n ∉ F, c n = true) := by
      cases hc1 : c d₁ <;> cases hc2 : c d₂
      · exact (hne (hc1.trans hc2.symm)).elim
      · exact ⟨⟨d₁, hd₁, hc1⟩, ⟨d₂, hd₂, hc2⟩⟩
      · exact ⟨⟨d₂, hd₂, hc2⟩, ⟨d₁, hd₁, hc1⟩⟩
      · exact (hne (hc1.trans hc2.symm)).elim
    have hinf := data.h_test F c h01.1 h01.2
    let badLam : Set TestIndex :=
      {lam | ∃ y : ↥(setAᶜ : Set BaseY), y.val.1 = lam ∧ QuotX.unm y ∈ E}
    have hbad_fin : badLam.Finite := by
      let proj : QuotX data → Option TestIndex := fun x ↦
        match x with
        | .unm y => some y.val.1
        | .mark _ => none
      have hsub : some '' badLam ⊆ proj '' E := by
        rintro _ ⟨lam, ⟨y, rfl, hyE⟩, rfl⟩
        exact ⟨.unm y, hyE, rfl⟩
      exact (hE.image proj).subset hsub |>.of_finite_image (Option.some_injective _).injOn
    obtain ⟨lam, ⟨havoid, hno_cont⟩, hnot_bad⟩ := (hinf.sdiff hbad_fin).nonempty
    have hslice_miss : ∀ v : ZSpace, quotMap data (lam, v) ∉ E := by
      intro v hvE
      by_cases hA : (lam, v) ∈ setA
      · rw [quotMap_of_mem_setA data hA] at hvE
        obtain ⟨m, rfl⟩ := hA.2
        rw [labelY_ePt] at hvE
        exact havoid m ((hF_iff _).mpr hvE)
      · rw [quotMap_of_not_mem_setA data hA] at hvE
        exact hnot_bad ⟨⟨(lam, v), hA⟩, rfl, hvE⟩
    let g : ZSpace → Bool := fun v ↦ f ⟨quotMap data (lam, v), hslice_miss v⟩
    have hg_cont : Continuous g :=
      hf.comp (Continuous.subtype_mk
        ((continuous_quotMap data).comp (continuous_const.prodMk continuous_id))
        (fun v ↦ hslice_miss v))
    refine hno_cont g hg_cont fun m ↦ ?_
    have hqm : quotMap data (lam, ePt m) = .mark (data.ℓ lam m) := by
      rw [quotMap_of_mem_setA data ⟨mem_univ lam, mem_range_self m⟩, labelY_ePt]
    have hnotE : QuotX.mark (data.ℓ lam m) ∉ E := fun h ↦ havoid m ((hF_iff _).mpr h)
    simp only [g, c, hnotE, ↓reduceDIte]
    congr 1
    exact Subtype.ext hqm
  obtain ⟨d₀, hd₀⟩ := (Set.infinite_univ.sdiff F.finite_toSet).nonempty
  have hd₀F : d₀ ∉ F := hd₀.2
  refine ⟨c d₀, fun d hd ↦ ?_⟩
  have hdF : d ∉ F := fun h ↦ hd ((hF_iff d).mp h)
  have hEq := hconst d d₀ hdF hd₀F
  simpa [c, hd] using hEq

/-- Section 7, Step 1: deleting any finite set `E` from `QuotX data` leaves a connected subspace. -/
theorem isConnected_compl_finite (data : TestFamilyData) {E : Set (QuotX data)} (hE : E.Finite) :
    IsConnected (Eᶜ : Set (QuotX data)) := by
  have hne : (Eᶜ : Set (QuotX data)).Nonempty := by
    have hinf : (range (QuotX.mark (data := data))).Infinite :=
      Set.infinite_range_of_injective QuotX.mark_injective
    obtain ⟨x, -, hxE⟩ := (hinf.sdiff hE).nonempty
    exact ⟨x, hxE⟩
  refine ⟨hne, ?_⟩
  rw [isPreconnected_iff_preconnectedSpace]
  rw [preconnectedSpace_iff_clopen]
  intro U hUclopen
  by_contra hneither
  push Not at hneither
  obtain ⟨hUne, hUuniv⟩ := hneither
  classical
  let f : ↥(Eᶜ : Set (QuotX data)) → Bool := fun x ↦ decide (x ∈ U)
  have hf : Continuous f := by
    rw [continuous_discrete_rng]
    intro b
    cases b
    · have hEq : f ⁻¹' {false} = Uᶜ := by ext x; simp [f]
      rw [hEq]; exact hUclopen.1.isOpen_compl
    · have hEq : f ⁻¹' {true} = U := by ext x; simp [f]
      rw [hEq]; exact hUclopen.2
  obtain ⟨b₀, hb₀⟩ := continuous_bool_const_on_marks data hE f hf
  have hconst_all : ∀ x : ↥(Eᶜ : Set (QuotX data)), f x = b₀ := by
    intro x
    cases hx : x.val with
    | mark d =>
      have hd : QuotX.mark d ∉ E := hx ▸ x.property
      have hxEq : x = ⟨.mark d, hd⟩ := Subtype.ext hx
      rw [hxEq]
      exact hb₀ d hd
    | unm y =>
      rcases y with ⟨⟨lam, v⟩, hvA⟩
      let φ : ZSpace → QuotX data := fun z ↦ quotMap data (lam, z)
      have hφ_cont : Continuous φ :=
        (continuous_quotMap data).comp (continuous_const.prodMk continuous_id)
      have hφ_inj : Function.Injective φ := slice_quotMap_injective data lam
      let E_lam : Set ZSpace := φ ⁻¹' E
      have hElam_fin : E_lam.Finite := hE.preimage hφ_inj.injOn
      let f_lam : ↥(E_lamᶜ : Set ZSpace) → Bool := fun z ↦ f ⟨φ z.val, z.property⟩
      have hflam_cont : Continuous f_lam :=
        hf.comp (Continuous.subtype_mk (hφ_cont.comp continuous_subtypeVal) fun z ↦ z.property)
      have hv_notE : v ∉ E_lam := by
        change quotMap data (lam, v) ∉ E
        rw [quotMap_of_not_mem_setA data hvA, ← hx]
        exact x.property
      have hdet := (strip_coloring_detection hElam_fin f_lam hflam_cont).1 (f x)
        ⟨⟨v, hv_notE⟩, by
          dsimp only [f_lam]
          congr 1
          apply Subtype.ext
          change quotMap data (lam, v) = x.val
          rw [quotMap_of_not_mem_setA data hvA, hx]⟩
      obtain ⟨n, hnE, hfn⟩ := hdet
      have hqn : φ (ePt n) = .mark (data.ℓ lam n) := by
        change quotMap data (lam, ePt n) = .mark (data.ℓ lam n)
        rw [quotMap_of_mem_setA data ⟨mem_univ lam, mem_range_self n⟩, labelY_ePt]
      have hmark_notE : QuotX.mark (data.ℓ lam n) ∉ E := hqn ▸ hnE
      have h1 : f_lam ⟨ePt n, hnE⟩ = b₀ := by
        dsimp only [f_lam]
        have hsub : (⟨φ (ePt n), hnE⟩ : ↥(Eᶜ : Set (QuotX data))) =
            ⟨.mark (data.ℓ lam n), hmark_notE⟩ := Subtype.ext hqn
        rw [hsub]
        exact hb₀ (data.ℓ lam n) hmark_notE
      exact hfn.symm.trans h1
  cases hb : b₀
  · obtain ⟨x, hxU⟩ := hUne
    have := hconst_all x
    simp [f, hxU, hb] at this
  · apply hUuniv
    ext x
    simp only [mem_univ, iff_true]
    have := hconst_all x
    simpa [f, hb] using this

instance instNontrivialQuotX (data : TestFamilyData) : Nontrivial (QuotX data) :=
  ⟨⟨.mark 0, .mark 1, fun h ↦ Nat.zero_ne_one (QuotX.mark_injective h)⟩⟩

instance instConnectedSpaceQuotX (data : TestFamilyData) : ConnectedSpace (QuotX data) := by
  have h := isConnected_compl_finite data (E := ∅) finite_empty
  rw [compl_empty] at h
  exact connectedSpace_iff_univ.mpr h

/-- `QuotX data` has no dispersion point. -/
theorem not_hasDispersionPoint_quotX (data : TestFamilyData) :
    ¬HasDispersionPoint (QuotX data) := by
  intro hdisp
  obtain ⟨p, hp⟩ := hdisp.exists_point
  have hconn := isConnected_compl_finite data (E := {p}) (finite_singleton p)
  have hsub : ({p}ᶜ : Set (QuotX data)).Subsingleton := hp ({p}ᶜ) Subset.rfl hconn.isPreconnected
  have hinf : (range (QuotX.mark (data := data)) \ {p}).Infinite :=
    (Set.infinite_range_of_injective QuotX.mark_injective).sdiff (finite_singleton p)
  obtain ⟨a, ha, b, hb, hab⟩ := hinf.nontrivial
  exact hab (hsub ha.2 hb.2)

/-! ### Section 7b: Every nondegenerate connected set meets `D_X` in at least two points -/

/-- Every open neighborhood of `lam` in `TestIndex` contains a clopen neighborhood of `lam`. -/
private theorem exists_clopen_nhd_testIndex {U : Set TestIndex} (hUo : IsOpen U) {lam : TestIndex}
    (hlam : lam ∈ U) : ∃ N : Set TestIndex, IsClopen N ∧ lam ∈ N ∧ N ⊆ U := by
  obtain ⟨V, W, hVo, _, hlam1, hlam2, hVW⟩ := isOpen_prod_iff.mp hUo lam.1 lam.2 hlam
  obtain ⟨s, hsfin, T, hT, hsub⟩ :=
    Filter.mem_pi.mp ((nhds_pi (a := lam.1)).symm ▸ hVo.mem_nhds hlam1)
  let V₀ : Set (ℕ → ℕ) := {α | ∀ i ∈ hsfin.toFinset, α i = lam.1 i}
  have hV₀_clopen : IsClopen V₀ := by
    have hEq : V₀ = ⋂ i ∈ hsfin.toFinset, (fun α : ℕ → ℕ ↦ α i) ⁻¹' {lam.1 i} := by
      ext α; simp [V₀]
    rw [hEq]
    refine ⟨isClosed_biInter fun i _ ↦ isClosed_singleton.preimage (continuous_apply i),
      isOpen_biInter_finset fun i _ ↦ (isOpen_discrete {lam.1 i}).preimage (continuous_apply i)⟩
  have hW₀_clopen : IsClopen ({lam.2} : Set ℕ) := ⟨isClosed_singleton, isOpen_discrete _⟩
  refine ⟨V₀ ×ˢ {lam.2}, hV₀_clopen.prod hW₀_clopen, ⟨fun _ _ ↦ rfl, rfl⟩, ?_⟩
  rintro ⟨α, k⟩ ⟨hα, hk⟩
  dsimp only at hα hk
  apply hVW
  refine ⟨hsub fun i hi ↦ ?_, by rwa [mem_singleton_iff.mp hk]⟩
  change α i ∈ T i
  rw [hα i (hsfin.mem_toFinset.mpr hi)]
  exact mem_of_mem_nhds (hT i)

/-- Two disjoint nonempty compact sets in `K` have a positive `distK`-separation. -/
private theorem exists_pos_distK_sep {A₁ A₂ : Set K} (hA₁ : IsCompact A₁) (hA₂ : IsCompact A₂)
    (hA₁ne : A₁.Nonempty) (hA₂ne : A₂.Nonempty) (hdisj : Disjoint A₁ A₂) :
    ∃ r > 0, ∀ a ∈ A₁, ∀ b ∈ A₂, 2 * r ≤ distK a b := by
  let := TopologicalSpace.upgradeIsCompletelyMetrizable K
  have hcont : ContinuousOn (fun p : K × K ↦ distK p.1 p.2) (A₁ ×ˢ A₂) :=
    (continuous_fst.dist continuous_snd).continuousOn
  obtain ⟨⟨a₀, b₀⟩, ⟨ha₀, hb₀⟩, hmin⟩ := (hA₁.prod hA₂).exists_isMinOn (hA₁ne.prod hA₂ne) hcont
  have hne : a₀ ≠ b₀ := fun h ↦ Set.disjoint_left.mp hdisj ha₀ (h ▸ hb₀)
  have hpos : 0 < distK a₀ b₀ := dist_pos.mpr hne
  refine ⟨distK a₀ b₀ / 2, half_pos hpos, fun a ha b hb ↦ ?_⟩
  have hle : distK a₀ b₀ ≤ distK a b := hmin (show (a, b) ∈ A₁ ×ˢ A₂ from ⟨ha, hb⟩)
  linarith

/-- Section 7, Step 2: every nondegenerate connected subset of `QuotX data` contains at least two
distinct marked points of `setDX data`. -/
theorem exists_two_marks_of_isConnected_nontrivial (data : TestFamilyData) {H : Set (QuotX data)}
    (hH : IsConnected H) (hnt : H.Nontrivial) :
    ∃ d₁ d₂ : ℕ, d₁ ≠ d₂ ∧ QuotX.mark d₁ ∈ H ∧ QuotX.mark d₂ ∈ H := by
  -- First, `H` cannot be disjoint from `setDX data`, since `(setDX data)ᶜ ≃ₜ setAᶜ ⊆ BaseY` is
  -- totally disconnected.
  have hmeet : (H ∩ setDX data).Nonempty := by
    by_contra hemp
    rw [not_nonempty_iff_eq_empty] at hemp
    have hsub : H ⊆ range (QuotX.unm (data := data)) := by
      intro x hx
      cases x with
      | unm y => exact mem_range_self y
      | mark d =>
        exfalso
        have : QuotX.mark d ∈ H ∩ setDX data := ⟨hx, mem_range_self d⟩
        rw [hemp] at this; exact this
    have hpre_conn : IsPreconnected (QuotX.unm (data := data) ⁻¹' H) := by
      have himg : QuotX.unm '' (QuotX.unm (data := data) ⁻¹' H) = H :=
        image_preimage_eq_iff.mpr hsub
      exact ((isOpenEmbedding_unm data).isEmbedding.isPreconnected_image).mp
        (himg.symm ▸ hH.isPreconnected)
    have htd : TotallyDisconnectedSpace ↥(setAᶜ : Set BaseY) := inferInstance
    have hpre_sub : (QuotX.unm (data := data) ⁻¹' H).Subsingleton :=
      htd.isTotallyDisconnected_univ _ (subset_univ _) hpre_conn
    have hH_sub : H.Subsingleton := by
      have himg : QuotX.unm '' (QuotX.unm (data := data) ⁻¹' H) = H :=
        image_preimage_eq_iff.mpr hsub
      rw [← himg]
      exact hpre_sub.image _
    exact hnt.not_subsingleton hH_sub
  -- Suppose for contradiction that `H ∩ setDX data` is a singleton `{.mark d}`.
  by_contra hnot_two
  obtain ⟨_, hdH, d, rfl⟩ := hmeet
  have huniq : ∀ d' : ℕ, QuotX.mark d' ∈ H → d' = d := fun d' hd'H ↦ by
    by_contra hne
    exact hnot_two ⟨d', d, hne, hd'H, hdH⟩
  -- Pick `w₀ ∈ H` distinct from `.mark d`; then `w₀ = .unm u₀`.
  obtain ⟨w₀, hw₀H, hw₀ne⟩ := hnt.exists_ne (.mark d)
  have hw₀_unm : ∃ u₀ : ↥(setAᶜ : Set BaseY), w₀ = .unm u₀ := by
    cases hw : w₀ with
    | unm u₀ => exact ⟨u₀, rfl⟩
    | mark d' =>
      have := huniq d' (hw ▸ hw₀H)
      exact (hw₀ne (hw.trans (congrArg QuotX.mark this))).elim
  obtain ⟨u₀, rfl⟩ := hw₀_unm
  let lam : TestIndex := u₀.val.1
  let x₀ : Cantor := projZ u₀.val.2
  have hpi_ne : data.h lam x₀ ≠ markedPt d := by
    intro hEq
    have h1 : piX data (.unm u₀) = markedPt d := hEq
    have h2 : (QuotX.unm u₀ : QuotX data) ∈ piX data ⁻¹' {markedPt d} := h1
    rw [piX_preimage_markedPt data d, mem_singleton_iff] at h2
    cases h2
  -- Pick a clopen cylinder `C₀ = cylinder word` around `x₀` whose `data.h lam`-image avoids
  -- `markedPt d`.
  have hopen_ne : IsOpen {x : Cantor | data.h lam x ≠ markedPt d} :=
    isClosed_singleton.isOpen_compl.preimage (data.h_emb lam).continuous
  obtain ⟨word, hx₀w, hword_ne⟩ := exists_cylinder_subset_of_isOpen hopen_ne hpi_ne
  let A₁ : Set K := data.h lam '' cylinder word
  let A₂ : Set K := insert (markedPt d) (data.h lam '' (cylinder word)ᶜ)
  have hA₁_comp : IsCompact A₁ :=
    (isClosed_cylinder word).isCompact.image (data.h_emb lam).continuous
  have hA₂_comp : IsCompact A₂ :=
    isCompact_singleton.union ((isOpen_cylinder word).isClosed_compl.isCompact.image
      (data.h_emb lam).continuous)
  have hdisj : Disjoint A₁ A₂ := by
    rw [Set.disjoint_left]
    rintro _ ⟨x, hxC, rfl⟩ (hmk | ⟨y, hyC, hxy⟩)
    · exact hword_ne hxC hmk
    · exact hyC (((data.h_emb lam).injective hxy) ▸ hxC)
  obtain ⟨r, hr_pos, hsep⟩ := exists_pos_distK_sep hA₁_comp hA₂_comp
    ⟨data.h lam x₀, mem_image_of_mem _ hx₀w⟩ ⟨markedPt d, mem_insert _ _⟩ hdisj
  let := TopologicalSpace.upgradeIsCompletelyMetrizable K
  let O : Set K := ⋃ a ∈ A₁, Metric.ball a r
  have hO_open : IsOpen O := isOpen_biUnion fun _ _ ↦ Metric.isOpen_ball
  have hA₁_sub_O : A₁ ⊆ O := fun a ha ↦ mem_biUnion ha (Metric.mem_ball_self hr_pos)
  have hA₂_miss_clO : ∀ b ∈ A₂, b ∉ closure O := by
    intro b hb hcl
    obtain ⟨z, hzO, hzB⟩ := Metric.mem_closure_iff.mp hcl r hr_pos
    obtain ⟨a, haA₁, hza⟩ := mem_iUnion₂.mp hzO
    have htri : distK a b ≤ distK a z + distK z b := dist_triangle a z b
    have hza' : distK a z < r := by change dist a z < r; rw [dist_comm]; exact hza
    have hzb' : distK z b < r := by change dist z b < r; rw [dist_comm]; exact hzB
    linarith [hsep a haA₁ b hb]
  have hmk_not_clO : markedPt d ∉ closure O := hA₂_miss_clO _ (mem_insert _ _)
  have hlam_miss_fr : ∀ x : Cantor, data.h lam x ∉ frontier O := by
    intro x hfr
    by_cases hx : x ∈ cylinder word
    · exact hfr.2 (hO_open.interior_eq.symm ▸ hA₁_sub_O (mem_image_of_mem _ hx))
    · exact hA₂_miss_clO _ (mem_insert_of_mem _ (mem_image_of_mem _ hx)) hfr.1
  -- Tube lemma: find an open (hence clopen) neighborhood `N` of `lam` avoiding `frontier O`.
  let U_tube : Set (TestIndex × Cantor) := (fun p ↦ data.h p.1 p.2) ⁻¹' (frontier O)ᶜ
  have hUtube_open : IsOpen U_tube := isClosed_frontier.isOpen_compl.preimage data.h_cont
  have htube_sub : ({lam} : Set TestIndex) ×ˢ (univ : Set Cantor) ⊆ U_tube := by
    rintro ⟨μ, x⟩ ⟨hμ, -⟩
    dsimp only at hμ
    rw [mem_singleton_iff.mp hμ]
    exact hlam_miss_fr x
  obtain ⟨N₀, V₀, hN₀o, _, hlamN₀, hunivV₀, hNVsub⟩ :=
    generalized_tube_lemma isCompact_singleton isCompact_univ hUtube_open htube_sub
  obtain ⟨N, hNclopen, hlamN, hNN₀⟩ :=
    exists_clopen_nhd_testIndex hN₀o (hlamN₀ (mem_singleton lam))
  have hN_miss_fr : ∀ μ ∈ N, ∀ x : Cantor, data.h μ x ∉ frontier O := fun μ hμ x ↦
    hNVsub (show (μ, x) ∈ N₀ ×ˢ V₀ from ⟨hNN₀ hμ, hunivV₀ (mem_univ x)⟩)
  -- Build the separating open sets `U₁, U₂` in `QuotX data`!
  let U₁ : Set (QuotX data) :=
    QuotX.unm '' {u : ↥(setAᶜ : Set BaseY) | u.val.1 ∈ N} ∩ piX data ⁻¹' O
  let U₂ : Set (QuotX data) :=
    QuotX.unm '' {u : ↥(setAᶜ : Set BaseY) | u.val.1 ∈ Nᶜ} ∪ piX data ⁻¹' (closure O)ᶜ
  have hU₁_open : IsOpen U₁ :=
    ((isOpenEmbedding_unm data).isOpenMap _
      ((hNclopen.2.preimage continuous_fst).preimage continuous_subtypeVal)).inter
      (hO_open.preimage (continuous_piX data))
  have hU₂_open : IsOpen U₂ :=
    ((isOpenEmbedding_unm data).isOpenMap _
      ((hNclopen.1.isOpen_compl.preimage continuous_fst).preimage continuous_subtypeVal)).union
      (isClosed_closure.isOpen_compl.preimage (continuous_piX data))
  have hH_sub : H ⊆ U₁ ∪ U₂ := by
    intro w hwH
    cases w with
    | mark d' =>
      right; right
      have hd' : d' = d := huniq d' hwH
      subst hd'
      exact hmk_not_clO
    | unm u =>
      by_cases huN : u.val.1 ∈ N
      · by_cases hpiO : piX data (.unm u) ∈ O
        · left; exact ⟨mem_image_of_mem _ huN, hpiO⟩
        · right; right
          intro hcl
          have hfr : piX data (.unm u) ∈ frontier O := ⟨hcl, hO_open.interior_eq.symm ▸ hpiO⟩
          exact hN_miss_fr u.val.1 huN (projZ u.val.2) hfr
      · right; left; exact mem_image_of_mem _ huN
  have hHU₁ : (H ∩ U₁).Nonempty :=
    ⟨.unm u₀, hw₀H, mem_image_of_mem _ hlamN, hA₁_sub_O (mem_image_of_mem _ hx₀w)⟩
  have hHU₂ : (H ∩ U₂).Nonempty := ⟨.mark d, hdH, Or.inr hmk_not_clO⟩
  obtain ⟨w, -, ⟨⟨u, huN, rfl⟩, hwO⟩, hwU₂⟩ :=
    hH.isPreconnected U₁ U₂ hU₁_open hU₂_open hH_sub hHU₁ hHU₂
  rcases hwU₂ with ⟨u', hu'Nc, huEq⟩ | hw_not_cl
  · exact hu'Nc ((QuotX.unm_injective huEq) ▸ huN)
  · exact hw_not_cl (subset_closure hwO)

/-! ### Section 7c: Biconnectedness and countable dispersion set -/

/-- Section 7, Step 3: any two nondegenerate connected subsets of `QuotX data` share a marked point
in `setDX data`. -/
theorem exists_common_mark_of_isConnected_nontrivial (data : TestFamilyData)
    {H₀ H₁ : Set (QuotX data)} (hH₀ : IsConnected H₀) (hnt₀ : H₀.Nontrivial)
    (hH₁ : IsConnected H₁) (hnt₁ : H₁.Nontrivial) :
    ∃ d : ℕ, QuotX.mark d ∈ H₀ ∧ QuotX.mark d ∈ H₁ := by
  -- For any nondegenerate connected `H`, `piX '' H` is dense in `K`.
  have hdense_pi : ∀ H : Set (QuotX data), IsConnected H → H.Nontrivial →
      Dense (piX data '' H) := fun H hH hnt ↦ by
    obtain ⟨d₁, d₂, hne, hd₁, hd₂⟩ := exists_two_marks_of_isConnected_nontrivial data hH hnt
    have hL₁ : markedPt d₁ ∈ leaf (pickPt d₁) :=
      (mem_leaf_iff_orbit (pickPt d₁) (pickPt d₁) _).mpr ⟨0, by simp⟩
    have hL₂ : markedPt d₂ ∈ leaf (pickPt d₂) :=
      (mem_leaf_iff_orbit (pickPt d₂) (pickPt d₂) _).mpr ⟨0, by simp⟩
    have hLne : leaf (pickPt d₁) ≠ leaf (pickPt d₂) := by
      intro hLeq
      have h1 : markedPt d₂ ∈ leaf (pickPt d₁) := hLeq ▸ hL₂
      have hEq := leaf_inter_D_subsingleton (pickPt d₁)
        ⟨hL₁, mem_range_self d₁⟩ ⟨h1, mem_range_self d₂⟩
      exact hne (markedPt_injective hEq)
    exact dense_of_isPreconnected_two_leaves
      (hH.isPreconnected.image (piX data) (continuous_piX data).continuousOn)
      hLne ⟨markedPt d₁, ⟨.mark d₁, hd₁, rfl⟩, hL₁⟩
      ⟨markedPt d₂, ⟨.mark d₂, hd₂, rfl⟩, hL₂⟩
  by_contra hno_common
  push Not at hno_common
  classical
  let c : ℕ → Bool := fun d ↦ decide (QuotX.mark d ∈ H₀)
  obtain ⟨J, hJM₀, b, hJb⟩ := data.hPair c
  have hmeet₀ := J.dense_connected_meets
    (hH₀.isPreconnected.image (piX data) (continuous_piX data).continuousOn)
    (hdense_pi H₀ hH₀ hnt₀)
  have hmeet₁ := J.dense_connected_meets
    (hH₁.isPreconnected.image (piX data) (continuous_piX data).continuousOn)
    (hdense_pi H₁ hH₁ hnt₁)
  obtain ⟨_, ⟨x₀, hx₀H₀, rfl⟩, hx₀J⟩ := hmeet₀
  obtain ⟨_, ⟨x₁, hx₁H₁, rfl⟩, hx₁J⟩ := hmeet₁
  have hx₀D : piX data x₀ ∈ D :=
    ((Set.ext_iff.mp hJM₀ (piX data x₀)).mp ⟨hx₀J, piX_mem_M0 data x₀⟩).2
  have hx₁D : piX data x₁ ∈ D :=
    ((Set.ext_iff.mp hJM₀ (piX data x₁)).mp ⟨hx₁J, piX_mem_M0 data x₁⟩).2
  obtain ⟨r₀, hr₀⟩ := hx₀D
  obtain ⟨r₁, hr₁⟩ := hx₁D
  have hx₀_eq : x₀ = .mark r₀ := by
    have : x₀ ∈ piX data ⁻¹' {markedPt r₀} := hr₀.symm
    rwa [piX_preimage_markedPt, mem_singleton_iff] at this
  have hx₁_eq : x₁ = .mark r₁ := by
    have : x₁ ∈ piX data ⁻¹' {markedPt r₁} := hr₁.symm
    rwa [piX_preimage_markedPt, mem_singleton_iff] at this
  have hr₀_H₀ : QuotX.mark r₀ ∈ H₀ := hx₀_eq ▸ hx₀H₀
  have hr₁_H₁ : QuotX.mark r₁ ∈ H₁ := hx₁_eq ▸ hx₁H₁
  have hr₁_notH₀ : QuotX.mark r₁ ∉ H₀ := fun h ↦ hno_common r₁ h hr₁_H₁
  have hb_true : true = b := by
    have := hJb r₀ (hr₀ ▸ hx₀J)
    simpa [c, hr₀_H₀] using this
  have hb_false : false = b := by
    have := hJb r₁ (hr₁ ▸ hx₁J)
    simpa [c, hr₁_notH₀] using this
  exact Bool.noConfusion (hb_true.trans hb_false.symm)

instance instBiconnectedSpaceQuotX (data : TestFamilyData) : BiconnectedSpace (QuotX data) where
  isPreconnected_univ := (instConnectedSpaceQuotX data).isPreconnected_univ
  partition_subsingleton s t hs ht hdisj _ := by
    by_contra hnot
    push Not at hnot
    obtain ⟨hsnt, htnt⟩ := hnot
    obtain ⟨d, hd_s, hd_t⟩ := exists_common_mark_of_isConnected_nontrivial data
      ⟨hsnt.nonempty, hs⟩ hsnt ⟨htnt.nonempty, ht⟩ htnt
    exact Set.disjoint_left.mp hdisj hd_s hd_t

instance instHasCountableDispersionSetQuotX (data : TestFamilyData) :
    HasCountableDispersionSet (QuotX data) where
  exists_set := by
    refine ⟨setDX data, Set.countable_range QuotX.mark, ?_⟩
    have hEq : (setDX data)ᶜ = range (QuotX.unm (data := data)) := by
      ext x
      cases x with
      | unm y => simp [setDX]
      | mark d => simp [setDX]
    rw [hEq, ← image_univ]
    have htd : TotallyDisconnectedSpace ↥(setAᶜ : Set BaseY) := inferInstance
    exact (isOpenEmbedding_unm data).isEmbedding.isTotallyDisconnected_image.mpr
      htd.isTotallyDisconnected_univ

/-- `QuotX data` is not compact (since `setDX data` is an infinite closed discrete subset). -/
theorem not_compactSpace_quotX (data : TestFamilyData) : ¬CompactSpace (QuotX data) := by
  intro hcomp
  have hDX_comp : IsCompact (setDX data) := (isClosed_setDX data).isCompact
  have hcov : setDX data ⊆ ⋃ d : ℕ, Metric.ball (QuotX.mark d : QuotX data) (1 / 2) := by
    rintro _ ⟨d, rfl⟩
    exact mem_iUnion.mpr ⟨d, Metric.mem_ball_self (by norm_num)⟩
  obtain ⟨t, ht⟩ := hDX_comp.elim_finite_subcover
    (fun d : ℕ ↦ Metric.ball (QuotX.mark d : QuotX data) (1 / 2))
    (fun _ ↦ Metric.isOpen_ball) hcov
  obtain ⟨d₀, hd₀⟩ := (Set.infinite_univ.sdiff t.finite_toSet).nonempty
  have hmem := ht (mem_range_self d₀)
  simp only [mem_iUnion, exists_prop] at hmem
  obtain ⟨d₁, hd₁t, hdist⟩ := hmem
  rw [Metric.mem_ball] at hdist
  have hne : d₀ ≠ d₁ := fun h ↦ hd₀.2 (h ▸ hd₁t)
  rw [dist_mark_mark data hne] at hdist
  norm_num at hdist

/-! ### Theorem 1: The space instantiated from `VidnyanszkyCoanalyticInduction` -/

/-- A fixed `TestFamilyData` witness extracted from `VidnyanszkyCoanalyticInduction`. -/
def spaceData (h : VidnyanszkyCoanalyticInduction) : TestFamilyData :=
  Classical.choice (nonempty_testFamilyData h)

/-- Rodrigues's Polish biconnected space without a dispersion point, constructed from
`VidnyanszkyCoanalyticInduction` (which holds under `V = L`). -/
abbrev Space (h : VidnyanszkyCoanalyticInduction) : Type :=
  QuotX (spaceData h)

namespace Space

variable (h : VidnyanszkyCoanalyticInduction)

/-- `Space h` is Polish. -/
theorem polishSpace : PolishSpace (Space h) := inferInstance

/-- `Space h` is completely metrizable. -/
theorem isCompletelyMetrizableSpace : IsCompletelyMetrizableSpace (Space h) := inferInstance

/-- `Space h` is separable. -/
theorem separableSpace : SeparableSpace (Space h) := inferInstance

/-- `Space h` is nonempty. -/
theorem nonempty : Nonempty (Space h) := inferInstance

/-- `Space h` is nondegenerate (has at least two points). -/
theorem nontrivial : Nontrivial (Space h) := inferInstance

/-- `Space h` is connected. -/
theorem connectedSpace : ConnectedSpace (Space h) := inferInstance

/-- `Space h` is biconnected. -/
theorem biconnectedSpace : BiconnectedSpace (Space h) := inferInstance

/-- `Space h` has no dispersion point. -/
theorem not_hasDispersionPoint : ¬HasDispersionPoint (Space h) :=
  not_hasDispersionPoint_quotX (spaceData h)

/-- `Space h` has a countable dispersion set. -/
theorem hasCountableDispersionSet : HasCountableDispersionSet (Space h) := inferInstance

/-- `Space h` is not compact. -/
theorem not_compactSpace : ¬CompactSpace (Space h) :=
  not_compactSpace_quotX (spaceData h)

end Space

end TopologyByExample.PolishBiconnectedVL

end
end _Consolidated_006

-- Source: TopologyByExample.Spaces.PolishLineGap
section _Consolidated_007

/-!
# The line with a sequence of positive points deleted

Delete the reciprocals of the positive integers, keeping their limit. The
result is a dense, completely metrizable and σ-compact subspace of the real
line which fails local compactness at zero.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Topology TopologicalSpace Filter

namespace TopologyByExample.PolishLineGap

/-- The deleted points. -/
noncomputable def puncture (n : ℕ) : ℝ := 1 / ((n : ℝ) + 1)

/-- The line with the reciprocals of the positive integers removed. -/
abbrev Space := ↥((range puncture)ᶜ)

/-- Each deleted point lies to the right of zero. -/
theorem puncture_pos (n : ℕ) : 0 < puncture n := by
  unfold puncture
  positivity

/-- The deleted points converge to zero. -/
theorem tendsto_puncture : Tendsto puncture atTop (𝓝 0) :=
  tendsto_one_div_add_atTop_nhds_zero_nat

/-- Zero is retained. -/
theorem zero_mem : (0 : ℝ) ∈ (range puncture)ᶜ := by
  rintro ⟨n, h⟩
  exact (puncture_pos n).ne' h

/-- The space contains zero. -/
theorem nonempty : Nonempty Space := ⟨⟨0, zero_mem⟩⟩

/-- The complement of the convergent sequence together with its limit is open. -/
theorem isOpen_off_zero : IsOpen (insert 0 (range puncture))ᶜ :=
  tendsto_puncture.isCompact_insert_range.isClosed.isOpen_compl

/-- Apart from zero, each surviving point is interior in the real line. -/
theorem mem_interior {x : ℝ} (hx : x ∈ (range puncture)ᶜ) (hne : x ≠ 0) :
    x ∈ interior (range puncture)ᶜ :=
  mem_interior_iff_mem_nhds.mpr (mem_of_superset
    (isOpen_off_zero.mem_nhds (show x ∈ (insert 0 (range puncture))ᶜ from
      fun h ↦ h.elim hne hx)) (compl_subset_compl.mpr (subset_insert _ _)))

/-- The inclusion is an embedding. -/
theorem embeddableInRealLine : EmbeddableInRealLine Space :=
  ⟨Subtype.val, IsEmbedding.subtypeVal⟩

/-- The deleted set is countable, so the remaining subspace is completely metrizable. -/
theorem completelyMetrizable : IsCompletelyMetrizableSpace Space :=
  (countable_range puncture).isGδ_compl.isCompletelyMetrizableSpace

/-- An open subspace of the line together with a single point is σ-compact. -/
theorem sigmaCompact : SigmaCompactSpace Space := by
  have := isOpen_off_zero.locallyCompactSpace
  obtain ⟨K, hk, he⟩ := isSigmaCompact_iff_sigmaCompactSpace.mpr
    (inferInstance : SigmaCompactSpace ↥((insert 0 (range puncture))ᶜ))
  apply isSigmaCompact_iff_sigmaCompactSpace.mp
  refine ⟨fun n ↦ insert 0 (K n), fun n ↦ (hk n).insert _, ?_⟩
  ext x
  have hx := Set.ext_iff.mp he x
  simp only [mem_iUnion, mem_insert_iff, mem_compl_iff] at hx ⊢
  by_cases h : x = 0
  · subst x
    exact iff_of_true ⟨0, Or.inl rfl⟩ zero_mem
  · simpa [h] using hx

/-- Even after deleting one additional point the remaining set is dense. -/
theorem not_hasIsolatedPoint : ¬ HasIsolatedPoint Space := by
  intro h
  obtain ⟨x, hx⟩ := h.exists_isOpen_singleton
  obtain ⟨U, ho, he⟩ := isOpen_induced_iff.mp hx
  have hxU : x.val ∈ U := show x ∈ Subtype.val ⁻¹' U from he.symm ▸ mem_singleton x
  obtain ⟨y, hy, hne⟩ := ((countable_range puncture).insert x.val).dense_compl ℝ
    |>.inter_open_nonempty U ho ⟨x.val, hxU⟩
  let z : Space := ⟨y, fun hm ↦ hne (Or.inr hm)⟩
  have hz : z ∈ Subtype.val ⁻¹' U := hy
  rw [he] at hz
  exact hne (Or.inl (congrArg Subtype.val (mem_singleton_iff.mp hz)))

/-- A dense locally compact subspace would be open, but the deleted points
converge to a point of the subspace. -/
theorem not_locallyCompact : ¬ LocallyCompactSpace Space := by
  intro h
  have ho := isOpen_range_of_isDenseInducing
    ((countable_range puncture).dense_compl ℝ).isDenseInducing_val
  rw [Subtype.range_coe] at ho
  obtain ⟨n, hn⟩ := (tendsto_puncture.eventually (ho.mem_nhds zero_mem)).exists
  exact hn (mem_range_self n)

/-- The entire negative ray survives. -/
theorem not_totallyDisconnected : ¬ TotallyDisconnectedSpace Space := by
  intro h
  have hs : Iic (0 : ℝ) ⊆ (range puncture)ᶜ := by
    rintro _ hx ⟨n, rfl⟩
    exact (puncture_pos n).not_ge hx
  have ht := totallyDisconnectedSpace_subtype_iff.mp h _ hs isPreconnected_Iic
  exact (show (-1 : ℝ) ≠ 0 by norm_num)
    (ht (show (-1 : ℝ) ∈ Iic 0 by simp) (show (0 : ℝ) ∈ Iic 0 from le_rfl))

end TopologyByExample.PolishLineGap

end
end _Consolidated_007

-- Source: TopologyByExample.Spaces.PolishLineGapCompact
section _Consolidated_008

/-!
# A real line with gaps and a compact summand

Suppose that each point of a dense subset of the line has a nontrivial interval
immediately to its left in the subset. In any compatible linear order no such point
can be adjacent to a compact summand, since the interval would have to absorb nearby
points from the right as well.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Topology

namespace TopologyByExample.PolishLineGap

variable {s : Set ℝ}

private theorem larger_point (hd : Dense s) {x : s} {U : Set s} (hu : IsOpen U) (hx : x ∈ U) :
    ∃ y ∈ U, x.val < y.val := by
  obtain ⟨V, hv, hvu⟩ := isOpen_induced_iff.mp hu
  rw [← hvu] at hx ⊢
  obtain ⟨l, r, ⟨hl, hr⟩, hsub⟩ :=
    mem_nhds_iff_exists_Ioo_subset.mp (hv.mem_nhds (show x.val ∈ V from hx))
  obtain ⟨y, hy, hxy, hyr⟩ := hd.exists_between hr
  exact ⟨⟨y, hy⟩, hsub ⟨hl.trans hxy, hyr⟩, hxy⟩

private theorem no_last_before {Y : Type*} [TopologicalSpace Y] [LinearOrder Y]
    [OrderTopology Y] (hd : Dense s) (hl : ∀ x ∈ s, ∃ a, a < x ∧ Icc a x ⊆ s)
    {f : s → Y} (hf : Continuous f) (hi : Function.Injective f)
    {p : Y} (hp : p ∉ range f) {x : s} (hx : f x < p)
    (hmax : f x ∈ upperBounds (range f ∩ Iic p)) : False := by
  obtain ⟨a, ha, hs⟩ := hl x x.property
  let u : s := ⟨a, hs (left_mem_Icc.mpr ha.le)⟩
  let T : Set s := Subtype.val ⁻¹' Icc a x.val
  have hu : u ∈ T := left_mem_Icc.mpr ha.le
  have ht : x ∈ T := right_mem_Icc.mpr ha.le
  have hc : IsPreconnected T := by
    unfold T
    rw [← IsInducing.subtypeVal.isPreconnected_image,
      image_preimage_eq_of_subset (by rw [Subtype.range_val]; exact hs)]
    exact isPreconnected_Icc
  have hc' := hc.image f hf.continuousOn
  have h1 := mem_image_of_mem f hu
  have h2 := mem_image_of_mem f ht
  have hle : f u ≤ p := by
    refine le_of_not_gt fun h ↦ hp ?_
    exact image_subset_range _ _ (hc'.Icc_subset h2 h1 ⟨hx.le, h.le⟩)
  have hlt : f u < f x := lt_of_le_of_ne (hmax ⟨mem_range_self u, hle⟩)
    (fun h ↦ ha.ne (congrArg Subtype.val (hi h)))
  obtain ⟨y, hy, hxy⟩ := larger_point hd (isOpen_Ioo.preimage hf)
    (show x ∈ f ⁻¹' Ioo (f u) p from ⟨hlt, hx⟩)
  obtain ⟨z, hz, hzy⟩ := hc'.Icc_subset h1 h2
    (show f y ∈ Icc (f u) (f x) from ⟨hy.1.le, hmax ⟨mem_range_self y, hy.2.le⟩⟩)
  exact hxy.not_ge ((hi hzy) ▸ (show z.val ≤ x.val from hz.2))

private theorem no_complement_above {Y : Type*} [TopologicalSpace Y] [LinearOrder Y]
    [OrderTopology Y] (hd : Dense s) (hl : ∀ x ∈ s, ∃ a, a < x ∧ Icc a x ⊆ s)
    {f : s → Y} (hf : Continuous f) (hi : Function.Injective f)
    (hc : IsClosed (range f)) (hk : IsCompact (range f)ᶜ)
    {x y : Y} (hx : x ∈ range f) (hy : y ∉ range f) (hxy : x ≤ y) : False := by
  obtain ⟨p, hp⟩ := (hk.inter_right isClosed_Ici).exists_isLeast ⟨y, hy, hxy⟩
  have hn : p ∉ range f := hp.1.1
  have hx' : x ∈ range f ∩ Iic p := ⟨hx, hp.1.2⟩
  have hlub : IsLUB (range f ∩ Iic p) p := by
    refine ⟨fun _ h ↦ h.2, ?_⟩
    intro b hb
    by_contra! h
    have hmem : b ∈ range f := by
      by_contra hnot
      exact h.not_ge (hp.2 ⟨hnot, hb hx'⟩)
    obtain ⟨z, rfl⟩ := hmem
    exact no_last_before hd hl hf hi hn h hb
  exact hn (hlub.mem_of_isClosed ⟨x, hx'⟩ (hc.inter isClosed_Iic)).1

private theorem compact_complement_empty {Y : Type*} [TopologicalSpace Y] [LinearOrder Y]
    [OrderTopology Y] (hd : Dense s) (hl : ∀ x ∈ s, ∃ a, a < x ∧ Icc a x ⊆ s)
    {f : s → Y} (hf : Continuous f) (hi : Function.Injective f)
    (hc : IsClosed (range f)) (hk : IsCompact (range f)ᶜ) {y : Y} (hy : y ∉ range f) :
    False := by
  obtain ⟨x, hx⟩ := hd.nonempty
  have hx' := mem_range_self (f := f) (⟨x, hx⟩ : s)
  rcases le_total (f ⟨x, hx⟩) y with h | h
  · exact no_complement_above hd hl hf hi hc hk hx' hy h
  · exact no_complement_above (Y := Yᵒᵈ) hd hl hf hi hc hk hx' hy h

/-- Adding a nonempty compact summand to a dense subspace of the real line
containing a nontrivial left interval at each point prevents linear orderability. -/
theorem denseSumCompact_not_linearlyOrderable {K : Type*} [TopologicalSpace K]
    [Nonempty K] [CompactSpace K] (hd : Dense s) (hl : ∀ x ∈ s, ∃ a, a < x ∧ Icc a x ⊆ s) :
    ¬∃ o : LinearOrder (s ⊕ K), @OrderTopology (s ⊕ K) _ o.toPreorder := by
  rintro ⟨o, ho⟩
  obtain ⟨k⟩ := ‹Nonempty K›
  refine @compact_complement_empty s (s ⊕ K) _ o ho hd hl Sum.inl continuous_inl
    Sum.inl_injective isClosed_range_inl ?_ (Sum.inr k) ?_
  · rw [compl_range_inl]
    exact isCompact_range continuous_inr
  · rintro ⟨x, h⟩
    exact Sum.inl_ne_inr h

/-- The line with positive reciprocal integers removed ceases to be linearly
orderable on adding any nonempty compact summand. -/
theorem sumCompact_not_linearlyOrderable {K : Type*} [TopologicalSpace K] [Nonempty K]
    [CompactSpace K] :
    ¬∃ o : LinearOrder (Space ⊕ K), @OrderTopology (Space ⊕ K) _ o.toPreorder := by
  refine denseSumCompact_not_linearlyOrderable ((countable_range puncture).dense_compl ℝ) ?_
  intro x hx
  by_cases h : x = 0
  · subst x
    refine ⟨-1, neg_one_lt_zero, ?_⟩
    rintro y hy ⟨n, rfl⟩
    exact (puncture_pos n).not_ge hy.2
  obtain ⟨l, r, ⟨hl, hr⟩, hsub⟩ := mem_nhds_iff_exists_Ioo_subset.mp
    (mem_interior_iff_mem_nhds.mp (mem_interior hx h))
  obtain ⟨a, hla, hax⟩ := exists_between hl
  exact ⟨a, hax, fun _ hy ↦ hsub ⟨hla.trans_le hy.1, hy.2.trans_lt hr⟩⟩

end TopologyByExample.PolishLineGap

end
end _Consolidated_008
