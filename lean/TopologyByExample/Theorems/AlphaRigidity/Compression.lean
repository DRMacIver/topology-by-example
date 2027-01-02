/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaRigidity.Transition
public import TopologyByExample.Theorems.AlphaRigidity.Scales
public import TopologyByExample.Theorems.AlphaOnePointReal
public import TopologyByExample.Spaces.PsiBranchMap
import TopologyByExample.Operators.OnePoint
import TopologyByExample.Spaces.RealExtensions
import TopologyByExample.Theorems.AlphaInfinity
import TopologyByExample.Theorems.UltranormalAndRealcompact
import all TopologyByExample.Theorems.AlphaThreeCriterion

/-!
# Compactifications with arbitrary branch labels

Use binary labels for the isolated points that converge to distinct limits
along the almost disjoint family. This yields a continuous injection into
a metrizable space. No Q-set is needed to obtain both middle gaps among
hereditarily realcompact Hausdorff compacta of rank at most three.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

open Set Function Filter Topology TopologicalSpace
open Cardinal hiding univ

namespace TopologyByExample.PsiPartitions.Data

open PsiSpace

variable {I : Type} (A : Data I) {Y : Type*} [TopologicalSpace Y]
    {u : ℕ → Y} {v : I → Y}

/-- Extend ground labels to the prescribed tip labels. -/
private def labels (u : ℕ → Y) (v : I → Y) : A.Space → Y
  | nat n => u n
  | point a => v a.property.choose

omit [TopologicalSpace Y] in
/-- The label at a tip uses the unique index for its trace. -/
private theorem labels_tip (i : I) : A.labels u v (A.tip i) = v i := by
  let a : range A.trace := ⟨_, mem_range_self i⟩
  exact congrArg v (A.injective a.property.choose_spec)

/-- A family of distinct tip labels approached along the corresponding
traces gives a continuous injection after adding a Cantor coordinate. -/
theorem continuous_injection_of_labels (hv : Injective v)
    (hu : ∀ i U, IsOpen U → v i ∈ U → (A.trace i \ u ⁻¹' U).Finite) :
    ∃ g : A.Space → Y × Bits, Continuous g ∧ Injective g := by
  have hl : Continuous (A.labels u v) := by
    refine continuous_def.mpr fun U ho ↦ A.isOpen_iff.mpr fun i hi ↦ ?_
    rw [mem_preimage, labels_tip] at hi
    exact hu i U ho hi
  let tag (z : A.Space) (n : ℕ) := ({nat n} : Set A.Space).boolIndicator z
  have ht : Continuous tag :=
    continuous_pi fun n ↦ (continuous_boolIndicator_iff_isClopen _).mpr
      ⟨isClosed_singleton, isOpen_singleton_nat n⟩
  have he {z : A.Space} {n : ℕ} (h : tag z = tag (nat n)) : z = nat n := by
    have hm : tag (nat n) n = true := (mem_iff_boolIndicator _ _).mp (mem_singleton _)
    exact (mem_iff_boolIndicator _ _).mpr ((congrFun h n).trans hm)
  refine ⟨fun z ↦ (A.labels u v z, tag z), hl.prodMk ht, fun a b h ↦ ?_⟩
  obtain ⟨hy, hz⟩ := Prod.mk.inj h
  rcases A.cases_space b with ⟨n, rfl⟩ | ⟨j, rfl⟩
  · exact he hz
  rcases A.cases_space a with ⟨n, rfl⟩ | ⟨i, rfl⟩
  · exact (he hz.symm).symm
  rw [labels_tip, labels_tip] at hy
  exact congrArg A.tip (hv hy)

end TopologyByExample.PsiPartitions.Data

namespace TopologyByExample.Alpha

/-- Common consequences of Cantor labels in the compactified Ψ-space. -/
theorem profile_of_injection {I : Type} (A : PsiPartitions.Data I)
    (h : ∃ g : A.Space → PsiPartitions.Bits × PsiPartitions.Bits, Continuous g ∧ Injective g) :
    let X := OnePoint A.Space
    CompactSpace X ∧ T2Space X ∧ SeparableSpace X ∧ HereditarilyRealcompactSpace X ∧
      cbDerivedSetIter 3 (univ : Set X) = ∅ ∧ StronglyFrechetUrysohn X ∧ Space .three X := by
  obtain ⟨g, hg, hi⟩ := h
  have : T2Space A.Space := A.t2Space
  have : SeparableSpace A.Space := A.separableSpace
  have : PrespectralSpace A.Space := A.compactOpenBasis
  have : SubmetrizableSpace A.Space :=
    RealExtension.submetrizableSpace_of_continuous_injective hg hi
  have : HereditarilyRealcompactSpace A.Space :=
    SatV3.hereditarilyRealcompactSpace_of_submetrizable
      (A.cardinality_le.trans (Cardinal.cantor _).le)
  refine ⟨inferInstance, inferInstance, inferInstance, hereditary_realcompact_onePoint,
    third_derivative_empty A, ?_, three_onePoint_submetrizable⟩
  exact StrictlyFrechetUrysohn.of_firstCountable.strong.onePoint_of_compact_fibres hg
    (fun _ ↦ (subsingleton_singleton.preimage hi).finite.isCompact)

namespace PrefixIntervals

open CardinalCharacteristics Ellentuck PsiPartitions

variable {I : Type} {T : Set Bits} (e : I ↪ T) (f : I → ℕ → ℕ)
    {r : ℕ → ℕ} (hr : ∀ k, r k ≤ k)

/-- A binary extension of a prefix agrees with its branch on every fixed
coordinate once the prefix is long enough. -/
theorem label_limit (x : Bits) :
    Tendsto (fun n ↦ (FullTree.repr (prefixCode x n)).1) atTop (𝓝 x) := by
  refine tendsto_pi_nhds.mpr fun j ↦ tendsto_const_nhds.congr' ?_
  filter_upwards [eventually_gt_atTop j] with n hn
  exact (prefixCode_agree (k := j) (FullTree.repr_code x n) (by
    rw [FullTree.repr_length]
    exact hn)).symm

/-- Over a prefix, use its chosen extension as the label. -/
def groundLabel (p : ℕ) := (FullTree.repr (Nat.unpair p).1).1

/-- The labels converge along each interval trace. -/
theorem limit_groundLabel (i : I) (U : Set Bits) (ho : IsOpen U) (h : (e i).val ∈ U) :
    ((family e f hr).trace i \ groundLabel ⁻¹' U).Finite := by
  obtain ⟨N, hn⟩ := eventually_atTop.mp
    ((label_limit (e i).val).eventually (ho.mem_nhds h))
  refine ((finite_Iio N).biUnion (t := fun n ↦
    Nat.pair (prefixCode (e i).val n) '' Icc (r (f i n)) (f i n))
    (fun n _ ↦ (finite_Icc _ _).image _)).subset ?_
  intro p hp
  obtain ⟨n, j, hj, rfl⟩ := mem_iUnion.mp hp.1
  refine mem_iUnion₂.mpr ⟨n, mem_Iio.mpr (lt_of_not_ge fun h' ↦ hp.2 ?_), j, hj, rfl⟩
  rw [mem_preimage]
  unfold groundLabel
  rw [Nat.unpair_pair]
  exact hn n h'

/-- A continuous injection for the interval family, for arbitrary labels. -/
theorem continuous_injection :
    ∃ g : (family e f hr).Space → Bits × Bits, Continuous g ∧ Injective g :=
  (family e f hr).continuous_injection_of_labels
    (u := groundLabel) (Subtype.val_injective.comp e.injective) (limit_groundLabel e f hr)

/-- All interval families give hereditarily realcompact, strongly Fréchet
compacta with α₃, regardless of the choice of labels and endpoints. -/
theorem profile :
    let X := OnePoint (family e f hr).Space
    CompactSpace X ∧ T2Space X ∧ SeparableSpace X ∧ HereditarilyRealcompactSpace X ∧
      cbDerivedSetIter 3 (univ : Set X) = ∅ ∧ StronglyFrechetUrysohn X ∧ Space .three X := by
  exact profile_of_injection _ (continuous_injection e f hr)

/-- The second gap in a separable hereditarily realcompact Hausdorff
compactum of finite rank. No Q-set assumption is required. -/
theorem exists_compact_hereditary_two_not_half
    (h : towerNumber = boundingNumber ∨ boundingNumber < dominatingNumber) :
    ∃ (X : Type) (_ : TopologicalSpace X), CompactSpace X ∧ T2Space X ∧ SeparableSpace X ∧
      HereditarilyRealcompactSpace X ∧ cbDerivedSetIter 3 (univ : Set X) = ∅ ∧
      StrictlyFrechetUrysohn X ∧ Space .two X ∧ ¬Space .half X := by
  obtain ⟨f, hf, hu, hd⟩ := ScaleSets.exists_unbounded_tower_of_eq_or_lt h
  obtain ⟨e⟩ : Nonempty (BoundingIndex ↪ (univ : Set Bits)) :=
    cardinal_boundingIndex.le.trans (boundingNumber_le_continuum.trans_eq cardinality_fullTree.symm)
  have hr (k : ℕ) : id k ≤ k := le_rfl
  obtain ⟨hc, h2, hs, hR, he, hstrong, _⟩ := profile e f hr
  have ha := two_of_tendsto e hr hf hu hd cardinal_initial_boundingIndex tendsto_id
  have := hstrong.frechet
  exact ⟨_, _, hc, h2, hs, hR, he, StrictlyFrechetUrysohn.of_alphaTwo, ha,
    not_half e f hr hf hu⟩

end PrefixIntervals

end TopologyByExample.Alpha
