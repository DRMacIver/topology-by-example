/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.CompactaAndHomogeneity
public import TopologyByExample.Spaces.CompactSuslinInterval
public import TopologyByExample.Axioms.Independence.BinarySouslinTree
import all TopologyByExample.OpenProblems.Resolved.SuslinSorgenfrey
import TopologyByExample.Theorems.CountableSpread
import TopologyByExample.Theorems.Separation
import TopologyByExample.Spaces.CompactHausdorffBatch7ChCorsonVariants
import Mathlib.Topology.Order.T5

/-!
# An uncountable hereditarily functionally countable subspace of a Souslin line

TBE-OP-2638 asks whether every first-countable Tychonoff hereditarily functionally countable space
is countable. It is consistent that it is not.

Let `K` be a compact dense linear order which is perfectly normal and not separable, such as a
compact interval of a Souslin line. Choose points `x α`, `α < ω₁`, each outside the closure of its
predecessors, and let `X` be the set of these points. A countable subset of `K` has metrizable
closure, so it meets `X` in a countable set. Given a real function on a subspace of `X`, the
suprema and infima of the order components of the open sets which define the preimages of basic
open sets of reals form a countable set `D`. The function is constant on the trace of each
component of the complement of the closure of `D`, and there are countably many such components.
Hence its range is countable.

This file was written by Claude Sonnet 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

namespace TopologyByExample.OpenProblems.Resolved.TbeOp2638

open Set Cardinal Topology TopologicalSpace
open TopologyByExample TopologyByExample.SuslinProductCone TopologyByExample.SuslinLine
open TopologyByExample.OpenProblems.CompactaAndHomogeneity

variable {K : Type} [LinearOrder K] [TopologicalSpace K] [OrderTopology K] [DenselyOrdered K]
    [CompactSpace K] [PerfectlyNormalSpace K]

omit [DenselyOrdered K] [CompactSpace K] [PerfectlyNormalSpace K] in
/-- The order components of an open set form a countable family. -/
private theorem countable_components [HereditarilyLindelofSpace K] {O : Set K} (hO : IsOpen O) :
    (ordConnectedComponent O '' O).Countable := by
  apply countableChainCondition_of_hereditarilyLindelofSpace
  · rintro _ ⟨z, hz, rfl⟩
    refine ⟨isOpen_iff_mem_nhds.mpr fun w hw ↦ ?_, z, self_mem_ordConnectedComponent.mpr hz⟩
    rw [ordConnectedComponent_eq (mem_ordConnectedComponent.mp hw)]
    exact ordConnectedComponent_mem_nhds.mpr
      (hO.mem_nhds (ordConnectedComponent_subset hw))
  · rintro _ ⟨a, _, rfl⟩ _ ⟨b, _, rfl⟩ hne
    refine disjoint_left.mpr fun w ha hb ↦ hne ?_
    exact (ordConnectedComponent_eq (mem_ordConnectedComponent.mp ha)).trans
      (ordConnectedComponent_eq (mem_ordConnectedComponent.mp hb)).symm

/-- There is an uncountable set which every countable set's closure meets countably. -/
private theorem exists_set [HereditarilyLindelofSpace K] (hK : ¬ SeparableSpace K) :
    ∃ X : Set K, ¬ X.Countable ∧ ∀ D : Set K, D.Countable → (X ∩ closure D).Countable := by
  let I := (aleph.{0} 1).ord.ToType
  have hI (i : I) : (Iio i).Countable := by
    have h : #(Iio i) < aleph 1 := by
      have e : ord #I = Ordinal.type (α := I) (· < ·) := by
        rw [mk_ord_toType, Ordinal.type_toType]
      have h := mk_Iio_lt i e
      rwa [mk_ord_toType] at h
    exact le_aleph0_iff_set_countable.mp (lt_aleph_one_iff.mp h)
  have hex (i : I) (g : Iio i → K) : ∃ p : K, p ∉ closure (range g) := by
    have := (hI i).to_subtype
    by_contra h
    push Not at h
    exact hK ⟨⟨range g, countable_range g, h⟩⟩
  let x : I → K := wellFounded_lt.fix fun i g ↦ (hex i fun j ↦ g j.val j.property).choose
  have hx (i : I) : x i ∉ closure (x '' Iio i) := by
    have h : x i = (hex i fun j ↦ x j.val).choose := wellFounded_lt.fix_eq _ i
    rw [image_eq_range, h]
    exact (hex i fun j ↦ x j.val).choose_spec
  have hne {i j : I} (h : i < j) : x i ≠ x j := fun e ↦
    hx j (e ▸ subset_closure (mem_image_of_mem x h))
  have hinj : Function.Injective x := by
    intro i j e
    rcases lt_trichotomy i j with h | h | h
    · exact (hne h e).elim
    · exact h
    · exact (hne h e.symm).elim
  refine ⟨range x, fun hc ↦ ?_, fun D hd ↦ ?_⟩
  · have := hc.to_subtype
    have : Countable I := (hinj.codRestrict (s := range x) mem_range_self).countable
    have h : #I ≤ ℵ₀ := mk_le_aleph0
    rw [show #I = aleph 1 from mk_ord_toType _] at h
    exact (aleph0_lt_aleph_one.trans_le h).false
  have : CountableSpread K := countableSpread_of_hereditarilyLindelof
  have := SuslinSorgenfrey.metric D hd
  have : CompactSpace (closure D) := isCompact_iff_compactSpace.mp isClosed_closure.isCompact
  obtain ⟨B, hb, _, hB⟩ := exists_countable_basis (closure D)
  let E := {i | x i ∈ closure D}
  have ho (i : E) : IsOpen {q : closure D | q.val ∉ closure (x '' Iio i.val)} :=
    isClosed_closure.isOpen_compl.preimage continuous_subtypeVal
  choose V hv hmem hsub using fun i : E ↦
    hB.exists_subset_of_mem_open (a := ⟨x i.val, i.property⟩) (hx i.val) (ho i)
  have key (i j : E) (h : i.val < j.val) (e : V i = V j) : False :=
    hsub j (e ▸ hmem i) (subset_closure (mem_image_of_mem x h))
  have hi : Function.Injective (fun i ↦ (⟨V i, hv i⟩ : B)) := by
    intro i j h
    have e : V i = V j := congrArg Subtype.val h
    rcases lt_trichotomy i.val j.val with h | h | h
    · exact (key i j h e).elim
    · exact Subtype.ext h
    · exact (key j i h e.symm).elim
  have := hb.to_subtype
  have : Countable E := hi.countable
  refine ((to_countable E).image x).mono ?_
  rintro _ ⟨⟨i, rfl⟩, h⟩
  exact ⟨i, h, rfl⟩

omit [DenselyOrdered K] [PerfectlyNormalSpace K] in
/-- A set meeting the closure of every countable set countably is hereditarily functionally
countable. -/
private theorem hfc [HereditarilyLindelofSpace K] (X : Set K)
    (hX : ∀ D : Set K, D.Countable → (X ∩ closure D).Countable) :
    IsHereditarilyFunctionallyCountable X := by
  intro S f
  let g : S → K := fun y ↦ y.val.val
  have hg : IsEmbedding g := IsEmbedding.subtypeVal.comp IsEmbedding.subtypeVal
  have hginj : Function.Injective g := hg.injective
  obtain ⟨B, hb, _, hB⟩ := exists_countable_basis ℝ
  have := hb.to_subtype
  choose O hO hOf using fun V : B ↦
    hg.isInducing.isOpen_iff.mp ((hB.isOpen V.property).preimage f.continuous)
  let D : Set K := ⋃ V : B, ⋃ C ∈ ordConnectedComponent (O V) '' O V,
    {a | IsLUB C a} ∪ {a | IsGLB C a}
  have hD : D.Countable := by
    refine countable_iUnion fun V ↦ (countable_components (hO V)).biUnion fun C _ ↦ ?_
    have h1 : {a | IsLUB C a}.Subsingleton := fun a ha b hb ↦ IsLUB.unique ha hb
    have h2 : {a | IsGLB C a}.Subsingleton := fun a ha b hb ↦ IsGLB.unique ha hb
    exact h1.countable.union h2.countable
  have const (y z : S) (h : uIcc (g y) (g z) ⊆ (closure D)ᶜ) : f y = f z := by
    by_contra hne
    obtain ⟨V, hV, hy, hz⟩ := hB.exists_subset_of_mem_open (a := f y) (u := {f z}ᶜ) hne
      isOpen_compl_singleton
    let W : B := ⟨V, hV⟩
    have hyO : g y ∈ O W := show y ∈ g ⁻¹' O W by rw [hOf]; exact hy
    have hzO : g z ∉ O W := by
      intro hm
      have : z ∈ g ⁻¹' O W := hm
      rw [hOf] at this
      exact hz this rfl
    let C := ordConnectedComponent (O W) (g y)
    have hyC : g y ∈ C := self_mem_ordConnectedComponent.mpr hyO
    have hzC (w : K) (hw : w ∈ C) : g z ∉ uIcc (g y) w := fun hm ↦
      hzO (mem_ordConnectedComponent.mp hw hm)
    have hmemD (a : K) (ha : IsLUB C a ∨ IsGLB C a) : a ∈ D :=
      mem_iUnion.mpr ⟨W, mem_iUnion₂.mpr ⟨C, mem_image_of_mem _ hyO, ha⟩⟩
    have hcl : IsCompact (closure C) := isClosed_closure.isCompact
    have hcn : (closure C).Nonempty := ⟨g y, subset_closure hyC⟩
    have bad (a : K) (ha : IsLUB C a ∨ IsGLB C a) (hm : a ∈ uIcc (g y) (g z)) : False :=
      h hm (subset_closure (hmemD a ha))
    rcases le_total (g y) (g z) with hle | hle
    · obtain ⟨a, _, ha⟩ := hcl.exists_isLUB hcn
      replace ha := (isLUB_iff_of_subset_of_subset_closure subset_closure Subset.rfl).mpr ha
      have hub : g z ∈ upperBounds C := by
        intro w hw
        by_contra hlt
        exact hzC w hw (mem_uIcc_of_le hle (le_of_not_ge hlt))
      exact bad a (Or.inl ha) (mem_uIcc_of_le (ha.1 hyC) (ha.2 hub))
    · obtain ⟨a, _, ha⟩ := hcl.exists_isGLB hcn
      replace ha := (isGLB_iff_of_subset_of_subset_closure subset_closure Subset.rfl).mpr ha
      have hlb : g z ∈ lowerBounds C := by
        intro w hw
        by_contra hlt
        exact hzC w hw (mem_uIcc_of_ge (le_of_not_ge hlt) hle)
      exact bad a (Or.inr ha) (mem_uIcc_of_ge (ha.2 hlb) (ha.1 hyC))
  have h1 : (g ⁻¹' closure D).Countable :=
    ((hX D hD).preimage hginj).mono fun y hy ↦ show g y ∈ X ∩ closure D from ⟨y.val.property, hy⟩
  let U := (closure D)ᶜ
  have h2 : (⋃ C ∈ ordConnectedComponent U '' U, f '' (g ⁻¹' C)).Countable := by
    refine (countable_components isClosed_closure.isOpen_compl).biUnion ?_
    rintro _ ⟨w, _, rfl⟩
    refine Set.Subsingleton.countable ?_
    rintro _ ⟨y, hy, rfl⟩ _ ⟨z, hz, rfl⟩
    exact const y z (mem_ordConnectedComponent.mp
      (mem_ordConnectedComponent_trans (mem_ordConnectedComponent_comm.mp hy) hz))
  refine ((h1.image f).union h2).mono ?_
  rintro _ ⟨y, rfl⟩
  by_cases hy : g y ∈ closure D
  · exact Or.inl (mem_image_of_mem f hy)
  · refine Or.inr (mem_iUnion₂.mpr ⟨_, mem_image_of_mem _ (show g y ∈ U from hy), ?_⟩)
    exact mem_image_of_mem f (show g y ∈ ordConnectedComponent U (g y) from
      self_mem_ordConnectedComponent.mpr hy)

/-- If there is a binary Souslin tree, then there is an uncountable first-countable Tychonoff
hereditarily functionally countable space. -/
theorem disproved (h : ExistsBinarySouslinTree) :
    ¬ GruenhageMooreFirstCountableHfcCountable := by
  intro H
  have : HereditarilyLindelofSpace (Interval h) :=
    hereditarilyLindelofSpace_of_lindelofSpace_of_perfectlyNormalSpace
  obtain ⟨X, hn, hX⟩ := exists_set (interval_not_separable h)
  have hc : Countable X := H X inferInstance inferInstance inferInstance (hfc X hX)
  exact hn (to_countable X)

/-- The hypothesis of `disproved` is consistent with ZFC. -/
noncomputable def hypothesisConsistent :
    TopologyByExample.Forcing.ConsistentWithZFC ExistsBinarySouslinTree :=
  TopologyByExample.Forcing.binarySouslinTreeIndependentOfZFC.toConsistentWithZFC

end TopologyByExample.OpenProblems.Resolved.TbeOp2638
