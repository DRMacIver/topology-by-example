/-
Copyright (c) 2026 David R. MacIver, Evgenii Pavlov, Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver, Evgenii Pavlov, Lucas Wiman
-/
module

public import Mathlib.Data.Nat.Pairing
public import Mathlib.Order.SetAccumulate
public import Mathlib.Topology.Compactness.CountablyCompact
public import Mathlib.Topology.EMetricSpace.Paracompact
public import Mathlib.Topology.MetricSpace.Basic
public import Mathlib.Topology.Metrizable.Basic
public import Mathlib.Topology.Metrizable.Uniformity
public import Mathlib.Topology.Order.T5
public import Mathlib.Topology.Separation.AlexandrovDiscrete
public import Mathlib.Topology.Separation.CompletelyRegular
public import Mathlib.Topology.Separation.GDelta
public import TopologyByExample.Axioms.ConsolidatedPart01
public import TopologyByExample.Axioms.ConsolidatedPart02
import all TopologyByExample.Axioms.ConsolidatedPart02
public import TopologyByExample.Axioms.ConsolidatedPart03
public import TopologyByExample.Operators.ConsolidatedPart01
public import TopologyByExample.Spaces.General.Bundle02
public import TopologyByExample.Spaces.MichaelLine
public import TopologyByExample.Spaces.NiemytzkiPlane
public import TopologyByExample.Spaces.OmegaOne
public import TopologyByExample.Spaces.RealAndMetric.Bundle04
public import TopologyByExample.Theorems.CompactAbelian.Bundle01
public import TopologyByExample.Theorems.Compactness
public import TopologyByExample.Theorems.Compactness.Bundle01
public import TopologyByExample.Theorems.Compactness.Bundle03
public import TopologyByExample.Theorems.Connectedness.Bundle05
public import TopologyByExample.Theorems.Disconnectedness
public import TopologyByExample.Theorems.General.Bundle01
import TopologyByExample.Theorems.General.Bundle02
public import TopologyByExample.Theorems.General.Bundle08
public import TopologyByExample.Theorems.General.Bundle10
public import TopologyByExample.Theorems.HomeomorphismGroups.Bundle02
public import TopologyByExample.Theorems.HomeomorphismGroups.Bundle04
public import TopologyByExample.Theorems.LocalProperties
public import TopologyByExample.Theorems.Metacompactness
public import TopologyByExample.Theorems.MetricAndDimension.Bundle03
public import TopologyByExample.Theorems.OrderAndOrdinal.Bundle04
public import TopologyByExample.Theorems.Paracompactness
import all TopologyByExample.Theorems.Polish.Bundle05
public import TopologyByExample.Theorems.PolishSpacesProperties
public import TopologyByExample.Theorems.Separation.Bundle02
public import TopologyByExample.Theorems.SigmaLocallyFiniteBase

/-!
# `TopologyByExample.Theorems.Compactness.Bundle04`

Consolidated from 21 module(s) to reduce build overhead.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/
-- Source: TopologyByExample.Theorems.ClubGuessingStarLevels
section _Consolidated_001

/-!
# Countably many stationary levels

An Ulam matrix splits any stationary subset of the first uncountable ordinal
into countably many pairwise disjoint stationary subsets. Filling the unused
points into the first piece supplies the finite levels of Good's construction.
This is a theorem of ZFC and uses no guessing hypothesis.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Order

namespace TopologyByExample.OrdinalCombinatorics

/-- An injection of each proper initial segment into the natural numbers. -/
def codeBelow (b : OmegaOne) : Iio b ↪ ℕ := by
  letI := Encodable.ofCountable (Iio b)
  exact ⟨Encodable.encode, Encodable.encode_injective⟩

/-- One entry of the Ulam matrix, restricted to a prescribed stationary set. -/
def ulamCell (S : Set OmegaOne) (a : OmegaOne) (n : ℕ) : Set OmegaOne :=
  {b | b ∈ S ∧ ∃ h : a < b, codeBelow b ⟨a, h⟩ = n}

/-- Along one column, the matrix partitions a tail of the stationary set. -/
theorem iUnion_ulamCell (S : Set OmegaOne) (a : OmegaOne) :
    ⋃ n, ulamCell S a n = S ∩ Ioi a := by
  ext b
  simp only [mem_iUnion, ulamCell, mem_ofPred_eq, mem_inter_iff, mem_Ioi]
  constructor
  · rintro ⟨_, hb, hab, _⟩
    exact ⟨hb, hab⟩
  · rintro ⟨hb, hab⟩
    exact ⟨codeBelow b ⟨a, hab⟩, hb, hab, rfl⟩

/-- A fixed matrix row consists of disjoint cells. -/
theorem ulamCell_disjoint (S : Set OmegaOne) (n : ℕ) {a b : OmegaOne} (hab : a ≠ b) :
    Disjoint (ulamCell S a n) (ulamCell S b n) := by
  apply disjoint_left.2
  rintro c ⟨_, ha, hca⟩ ⟨_, hb, hcb⟩
  exact hab (congrArg Subtype.val ((codeBelow c).injective (hca.trans hcb.symm)))

/-- Any stationary set contains countably many disjoint stationary subsets. -/
theorem exists_stationary_sequence {S : Set OmegaOne} (hS : IsStationary S) :
    ∃ T : ℕ → Set OmegaOne, (∀ n, IsStationary (T n) ∧ T n ⊆ S) ∧
      Pairwise (fun i j ↦ Disjoint (T i) (T j)) := by
  classical
  have hex (a : OmegaOne) : ∃ n, IsStationary (ulamCell S a n) := by
    apply (isStationary_iUnion_iff_of_countable omegaOne_cof_ne_aleph0).1
    rw [iUnion_ulamCell]
    exact isStationary_inter_club hS (isClub_Ioi a)
  choose row hrow using hex
  have hun : ∃ n, ¬({a : OmegaOne | row a = n}).Countable := by
    by_contra! hc
    have hh : (univ : Set OmegaOne).Countable := by
      convert countable_iUnion hc using 1
      ext a
      simp
    exact uncountable_of_isStationary IsStationary.univ hh
  obtain ⟨n, hn⟩ := hun
  let A := {a : OmegaOne | row a = n}
  have hAi : A.Infinite := fun h ↦ hn h.countable
  let : Infinite A := hAi.to_subtype
  let e : ℕ ↪ A := Infinite.natEmbedding A
  refine ⟨fun i ↦ ulamCell S (e i).val n, ?_, ?_⟩
  · intro i
    refine ⟨?_, fun _ h ↦ h.1⟩
    have he : row (e i).val = n := (e i).property
    simpa only [he] using hrow (e i).val
  · intro i j hij
    apply ulamCell_disjoint
    intro h
    exact hij (e.injective (Subtype.ext h))

/-- A level assignment all of whose fibres are stationary. -/
structure StationaryLevels where
  /-- The finite level assigned to an ordinal. -/
  level : OmegaOne → ℕ
  /-- Each level is stationary. -/
  stationary : ∀ n, IsStationary {a | level a = n}

/-- The first uncountable ordinal admits a partition into stationary finite levels. -/
theorem nonempty_stationaryLevels : Nonempty StationaryLevels := by
  classical
  obtain ⟨T, hT, hdis⟩ := exists_stationary_sequence (S := univ) IsStationary.univ
  let lev (a : OmegaOne) : ℕ := if h : ∃ n, a ∈ T n then h.choose else 0
  have hlev {a : OmegaOne} {n : ℕ} (ha : a ∈ T n) : lev a = n := by
    dsimp [lev]
    split_ifs with h
    · by_contra hn
      exact disjoint_left.1 (hdis hn) h.choose_spec ha
    · exact (h ⟨n, ha⟩).elim
  exact ⟨⟨lev, fun n ↦ (hT n).1.mono fun _ ha ↦ hlev ha⟩⟩

/-- A fixed stationary partition, chosen from the proved existence theorem. -/
def stationaryLevels : StationaryLevels := Classical.choice nonempty_stationaryLevels

end TopologyByExample.OrdinalCombinatorics

end

end _Consolidated_001

-- Source: TopologyByExample.Theorems.CompactAbelianFinite
section _Consolidated_002

/-!
# Finiteness of compact homogeneous spaces with abelian homeomorphism group

In a compatible group structure, sharp transitivity forces inversion to be the
identity. Characters then take only the values 1 and −1, so a nontrivial character
disconnects the space. Sharp transitivity now gives discreteness.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

namespace TopologyByExample.HomeoGroups

open OpenProblems.Solutions.CompactAbelian

variable {X : Type*} [TopologicalSpace X] [CompactSpace X] [T2Space X]

private theorem disconnected_of_exponent_two [CommGroup X] [IsTopologicalGroup X]
    [Nontrivial X] (h : ∀ x : X, x⁻¹ = x) : ¬PreconnectedSpace X := by
  obtain ⟨x, hx⟩ := exists_ne (1 : X)
  obtain ⟨χ, hχ⟩ := charsSeparate_of_compact X x hx
  let f (z : X) := (χ z : ℂ)
  have hf : Continuous f := continuous_subtypeVal.comp χ.continuous
  have hf1 : f 1 = 1 := by simp [f]
  have hx1 : f x ≠ 1 := fun e ↦ hχ (Circle.coe_eq_one.mp e)
  have dichotomy (z : X) : f z = 1 ∨ f z = -1 := by
    apply sq_eq_one_iff.mp
    have hz : z ^ 2 = 1 := by simpa only [sq, h z] using inv_mul_cancel z
    exact congrArg (fun w : Circle ↦ (w : ℂ))
      ((map_pow χ z 2).symm.trans ((congrArg χ hz).trans (map_one χ)))
  have hc : IsClopen {z | f z = 1} := by
    refine ⟨isClosed_eq hf continuous_const, ?_⟩
    have he : {z | f z = 1} = {z | f z ≠ -1} := by
      ext z
      exact ⟨fun hz ↦ by change f z = 1 at hz; change f z ≠ -1; rw [hz]; norm_num,
        fun hz ↦ (dichotomy z).resolve_right hz⟩
    rw [he]
    exact isOpen_ne_fun hf continuous_const
  intro hconn
  rcases preconnectedSpace_iff_clopen.mp hconn _ hc with hempty | huniv
  · exact Set.ne_empty_iff_nonempty.mpr ⟨1, hf1⟩ hempty
  · exact hx1 (show x ∈ {z | f z = 1} from huniv.symm ▸ Set.mem_univ x)

/-- A compact Hausdorff uniquely homogeneous space admitting a compatible group
structure is discrete. -/
theorem compact_t2_uniquelyHomogeneous_admitsGroup_discrete [UniquelyHomogeneousSpace X]
    [AdmitsTopologicalGroupStructure X] : DiscreteTopology X := by
  obtain ⟨g, hg⟩ := AdmitsTopologicalGroupStructure.out (X := X)
  have hi : Homeomorph.inv X = Homeomorph.refl X :=
    (UniquelyHomogeneousSpace.out 1 1).unique inv_one rfl
  have h (x : X) : x⁻¹ = x := DFunLike.congr_fun hi x
  rcases subsingleton_or_nontrivial X with _ | _
  · infer_instance
  have hc (x y : X) : x * y = y * x := by rw [← h (x * y), mul_inv_rev, h, h]
  let : CommGroup X := { g with mul_comm := hc }
  exact uniquelyHomogeneous_disconnected_discrete (disconnected_of_exponent_two h)

/-- A compact Hausdorff homogeneous space whose homeomorphism group is abelian
is finite. -/
theorem compact_t2_homogeneous_abelian_finite [HomogeneousSpace X]
    [AbelianHomeomorphismGroup X] : Finite X := by
  rcases isEmpty_or_nonempty X with _ | _
  · infer_instance
  have : UniquelyHomogeneousSpace X := homogeneous_abelian_uniquelyHomogeneous
  have : AdmitsTopologicalGroupStructure X := compact_t2_homogeneous_abelian_admitsGroup
  have : DiscreteTopology X := compact_t2_uniquelyHomogeneous_admitsGroup_discrete
  exact discrete_uniquelyHomogeneous_finite

end TopologyByExample.HomeoGroups

end

end _Consolidated_002

-- Source: TopologyByExample.Theorems.CompactComponentSums
section _Consolidated_003

/-!
# A noncompact connected summand

When the components of the other summand are compact, the noncompact
connected summand is invariant under every homeomorphism. This lets us
transfer countable dense homogeneity across the sum.

This file was written by Codex (OpenAI's AI model) working under the direction of Evgenii Pavlov.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample.HomeoGroups

open PolishSpaces

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- A noncompact connected summand is preserved when every component of the other
summand is compact. -/
theorem sum_invariant_of_compact_components [ConnectedSpace X] [Nonempty Y]
    (hx : ¬CompactSpace X) (hy : ∀ y : Y, IsCompact (connectedComponent y)) :
    ∀ h : X ⊕ Y ≃ₜ X ⊕ Y, h '' range Sum.inl = range Sum.inl := by
  obtain ⟨y₀⟩ := ‹Nonempty Y›
  let r : X ⊕ Y → Y := Sum.elim (fun _ ↦ y₀) id
  have hr : Continuous r := continuous_const.sumElim continuous_id
  have keep (h : X ⊕ Y ≃ₜ X ⊕ Y) : h '' range Sum.inl ⊆ range Sum.inl := by
    have hc : IsPreconnected (h '' range Sum.inl) :=
      (isPreconnected_range continuous_inl).image h h.continuous.continuousOn
    rcases isPreconnected_sum_subset_inl_or_inr hc with hs | hs
    · exact hs
    obtain ⟨x⟩ := (inferInstance : Nonempty X)
    let y := r (h (Sum.inl x))
    have hsub : r '' (h '' range Sum.inl) ⊆ connectedComponent y :=
      (hc.image r hr.continuousOn).subset_connectedComponent
        ⟨_, ⟨_, ⟨x, rfl⟩, rfl⟩, rfl⟩
    have hk : IsCompact (h '' range Sum.inl) := by
      refine ((hy y).image continuous_inr).of_isClosed_subset
        (h.isClosedMap _ IsClosedEmbedding.inl.isClosed_range) ?_
      intro z hz
      obtain ⟨b, rfl⟩ := hs hz
      exact ⟨b, hsub ⟨_, hz, rfl⟩, rfl⟩
    exfalso
    apply hx
    apply isCompact_univ_iff.mp
    have he : IsEmbedding (Sum.inl : X → X ⊕ Y) := .inl
    rw [he.isCompact_iff, image_univ, h.isEmbedding.isCompact_iff]
    exact hk
  intro h
  refine Subset.antisymm (keep h) ?_
  intro z hz
  exact ⟨_, keep h.symm (mem_image_of_mem _ hz), h.apply_symm_apply z⟩

/-- A countable summand allows countable dense homogeneity to be reflected
when every homeomorphism preserves the first summand. -/
theorem sum_cdh_left_of_inv_countable [Countable Y]
    (h : ∀ f : X ⊕ Y ≃ₜ X ⊕ Y, f '' range Sum.inl = range Sum.inl) :
    CountableDenseHomogeneousSpace (X ⊕ Y) → CountableDenseHomogeneousSpace X := by
  intro hc
  by_cases hx : SeparableSpace X
  · have keep (f : X ⊕ Y ≃ₜ X ⊕ Y) (x : X) : ∃ x', f (Sum.inl x) = Sum.inl x' := by
      obtain ⟨z, hz⟩ := (h f).subset (mem_image_of_mem _ (mem_range_self x))
      exact ⟨z, hz.symm⟩
    exact ((sum_cdh_iff_of_preserves_inl keep).mp hc).1
  exact ⟨fun D _ hd hd' _ _ ↦ (hx ⟨⟨D, hd, hd'⟩⟩).elim⟩

end TopologyByExample.HomeoGroups

end

end _Consolidated_003

-- Source: TopologyByExample.Theorems.CompactUniqueEffros
section _Consolidated_004

/-!
# Compact metrizable uniquely homogeneous spaces

In the compact case of the Barit–Renaud theorem, the Effros open mapping
theorem identifies the space with its homeomorphism group via an orbit map.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Topology TopologicalSpace

namespace TopologyByExample.HomeoGroups

open OpenProblems.Solutions.UniformlyPathConnected

private theorem admitsGroup_of_sharp_action {X : Type*} [MetricSpace X] [CompactSpace X]
    [UniquelyHomogeneousSpace X] (x : X) : AdmitsTopologicalGroupStructure X := by
  let act (g : HomeoPairs X) (z : X) := g.val.1 z
  have trans (z w : X) : ∃ g, act g z = w := by
    obtain ⟨f, hf, -⟩ := UniquelyHomogeneousSpace.out z w
    exact ⟨HomeoPairs.ofHomeomorph f, hf⟩
  have inj : Function.Injective (fun g ↦ act g x) := by
    intro g h he
    have heq : g.toHomeomorph = h.toHomeomorph :=
      (UniquelyHomogeneousSpace.out x (act h x)).unique he rfl
    exact Subtype.ext (Prod.ext (ContinuousMap.ext fun z ↦ DFunLike.congr_fun heq z)
      (ContinuousMap.ext fun z ↦ DFunLike.congr_fun (congrArg Homeomorph.symm heq) z))
  have ho : IsOpenMap (fun g ↦ act g x) := by
    intro U hu
    apply isOpen_iff_mem_nhds.mpr
    rintro _ ⟨g, hg, rfl⟩
    have hv := hu.preimage (continuous_mul_const g)
    have hn := effros_nhds_of_transitive act continuous_homeoPairs_act
      (fun _ ↦ rfl) (fun _ _ _ ↦ rfl) trans (act g x) hv (by simpa)
    apply Filter.mem_of_superset hn
    rintro _ ⟨f, hf, rfl⟩
    exact ⟨f * g, hf, rfl⟩
  let e := Equiv.ofBijective (fun g ↦ act g x) ⟨inj, trans x⟩
  have hc : Continuous (fun g ↦ act g x) :=
    continuous_homeoPairs_act.comp (continuous_id.prodMk continuous_const)
  exact (Homeomorph.admitsTopologicalGroupStructure_iff
    (e.toHomeomorphOfContinuousOpen hc ho)).mp ⟨inferInstance, inferInstance⟩

/-- Every compact metrizable uniquely homogeneous space is discrete. -/
theorem compact_metrizable_uniquelyHomogeneous_discrete {X : Type*} [TopologicalSpace X]
    [CompactSpace X] [MetrizableSpace X] [UniquelyHomogeneousSpace X] : DiscreteTopology X := by
  rcases isEmpty_or_nonempty X with h | h
  · infer_instance
  obtain ⟨x⟩ := h
  let : MetricSpace X := metrizableSpaceMetric X
  have : AdmitsTopologicalGroupStructure X := admitsGroup_of_sharp_action x
  exact compact_t2_uniquelyHomogeneous_admitsGroup_discrete

end TopologyByExample.HomeoGroups

end

end _Consolidated_004

-- Source: TopologyByExample.Theorems.DensePointMetacompact
section _Consolidated_005

/-!
# Metacompactness in spaces with a point in every nonempty open set

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
open Set Topology
namespace TopologyByExample

/-- A metacompact space with a point in every nonempty open set is compact. -/
theorem compactSpace_of_metacompact_of_dense_point {X : Type*} [TopologicalSpace X]
    [MetacompactSpace X] (p : X)
    (hp : ∀ U : Set X, IsOpen U → U.Nonempty → p ∈ U) : CompactSpace X := by
  classical
  refine ⟨isCompact_of_finite_subcover fun U hUo hU ↦ ?_⟩
  obtain ⟨V, hVo, hV, hVf, hVU⟩ := MetacompactSpace.pointFinite_refinement (range U)
    (forall_mem_range.2 hUo) (by rw [sUnion_range]; exact univ_subset_iff.1 hU)
  have hvu : ∀ v : V, ∃ i, (v : Set X) ⊆ U i := by
    intro v
    obtain ⟨_, ⟨i, rfl⟩, hi⟩ := hVU v v.property
    exact ⟨i, hi⟩
  choose f hf using hvu
  refine ⟨(hVf p).toFinset.image f, fun x _ ↦ ?_⟩
  have hx : x ∈ ⋃₀ V := by rw [hV]; trivial
  obtain ⟨v, hv, hxv⟩ := mem_sUnion.1 hx
  have hpv : p ∈ v := hp v (hVo v hv) ⟨x, hxv⟩
  exact mem_iUnion₂.2 ⟨f ⟨v, hv⟩,
    Finset.mem_image_of_mem f (by simpa using hpv), hf ⟨v, hv⟩ hxv⟩

/-- A metacompact closed extension is compact. -/
theorem ClosedExtension.compactSpace_of_metacompact {X : Type*} [TopologicalSpace X]
    [MetacompactSpace (ClosedExtension X)] : CompactSpace (ClosedExtension X) :=
  compactSpace_of_metacompact_of_dense_point point
    (fun _ ho hn ↦ point_mem_of_isOpen ho hn)

/-- Infinite particular point spaces are not metacompact. -/
theorem ClosedExtension.not_metacompact_of_infinite {X : Type*} [TopologicalSpace X]
    [DiscreteTopology X] [Infinite X] : ¬ MetacompactSpace (ClosedExtension X) := by
  intro h
  let : CompactSpace (ClosedExtension X) := compactSpace_of_metacompact
  let : Finite X := compactSpace_iff_finite.mp inferInstance
  exact _root_.not_finite X


/-- The countable-cover version of the common-point compactness argument. -/
theorem countablyCompactSpace_of_countablyMetacompact_of_dense_point
    {X : Type*} [TopologicalSpace X] [CountablyMetacompactSpace X] (p : X)
    (hp : ∀ U : Set X, IsOpen U → U.Nonempty → p ∈ U) : CountablyCompactSpace X := by
  classical
  refine ⟨isCountablyCompact_iff_countable_open_cover'.2 fun U hUo hU ↦ ?_⟩
  obtain ⟨V, hVo, hV, hVf, hVU⟩ := CountablyMetacompactSpace.pointFinite_refinement
    (range U) (countable_range U) (forall_mem_range.2 hUo)
    (by rw [sUnion_range]; exact univ_subset_iff.1 hU)
  have hvu : ∀ v : V, ∃ i, (v : Set X) ⊆ U i := by
    intro v
    obtain ⟨_, ⟨i, rfl⟩, hi⟩ := hVU v v.property
    exact ⟨i, hi⟩
  choose f hf using hvu
  refine ⟨f '' {v : V | p ∈ (v : Set X)}, (hVf p).image f, fun x _ ↦ ?_⟩
  have hx : x ∈ ⋃₀ V := by rw [hV]; trivial
  obtain ⟨v, hv, hxv⟩ := mem_sUnion.1 hx
  have hpv : p ∈ v := hp v (hVo v hv) ⟨x, hxv⟩
  exact mem_iUnion₂.2 ⟨f ⟨v, hv⟩, mem_image_of_mem f hpv, hf ⟨v, hv⟩ hxv⟩

/-- Infinite particular point spaces are not countably metacompact. -/
theorem ClosedExtension.not_countablyMetacompact_of_infinite
    {X : Type*} [TopologicalSpace X] [DiscreteTopology X] [Infinite X] :
    ¬ CountablyMetacompactSpace (ClosedExtension X) := by
  intro h
  let : CountablyCompactSpace (ClosedExtension X) :=
    countablyCompactSpace_of_countablyMetacompact_of_dense_point point
      (fun _ ho hn ↦ point_mem_of_isOpen ho hn)
  exact not_limitPointCompact_of_discreteTopology (X := X)
    (limitPointCompact_of_countablyCompactSpace (X := ClosedExtension X))

end TopologyByExample

end

end _Consolidated_005

-- Source: TopologyByExample.Theorems.DiscreteCompactExtensionTopology
section _Consolidated_006

/-!
# The compact-open extension on the original carrier

The sum-space construction is transported to the disjoint union of the original
carrier and its designated new points. The original inclusion is open, and the
construction preserves Hausdorffness, local compactness and first countability.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology

namespace TopologyByExample.DiscreteCompactExtension.Data

variable {X : Type*} [TopologicalSpace X] {ι : Type*}
variable (D : Data (X := X) (ι := ι))

/-- First countability is preserved by adjoining the new sequence limits. -/
theorem firstCountable_model [FirstCountableTopology X] : FirstCountableTopology D.Model := by
  constructor
  intro z
  obtain ⟨x, rfl⟩ := D.bijective_pointMap.surjective z
  rcases x with x | j
  · change IsCountablyGenerated (𝓝 (D.old x))
    rw [← D.isOpenEmbedding_old.map_nhds_eq]
    infer_instance
  · exact (D.hasBasis_nhds_added j).isCountablyGenerated

/-- Each point still has a compact neighbourhood. -/
theorem weaklyLocallyCompact_model [WeaklyLocallyCompactSpace X] :
    WeaklyLocallyCompactSpace D.Model := by
  constructor
  intro z
  obtain ⟨x, rfl⟩ := D.bijective_pointMap.surjective z
  rcases x with x | j
  · obtain ⟨K, hKc, hKx⟩ := exists_compact_mem_nhds x
    exact ⟨D.old '' K, hKc.image D.isOpenEmbedding_old.continuous,
      D.isOpenEmbedding_old.image_mem_nhds.2 hKx⟩
  · exact ⟨D.tail j 0, D.isCompact_tail j 0,
      (D.isOpen_tail j 0).mem_nhds (D.added_mem_tail j 0)⟩

/-- Hausdorffness is preserved by the extension. -/
theorem t2Space_model [T2Space X] : T2Space D.Model := by
  let (j : ι) : WeaklyLocallyCompactSpace (Σ n, D.piece (j, n)) :=
    weaklyLocallyCompactSpace_sigma _
  infer_instance

/-- Local compactness is preserved for Hausdorff original spaces. -/
theorem locallyCompact_model [T2Space X] [WeaklyLocallyCompactSpace X] :
    LocallyCompactSpace D.Model := by
  let := D.t2Space_model
  let := D.weaklyLocallyCompact_model
  infer_instance

/-- Compact clopen local bases are preserved by the extension. -/
theorem zeroDimensional_model [T2Space X] [WeaklyLocallyCompactSpace X]
    [ZeroDimensionalSpace X] : ZeroDimensionalSpace D.Model := by
  let := D.t2Space_model
  rw [zeroDimensionalSpace_iff_nhds_hasBasis_isClopen]
  intro z
  rw [hasBasis_iff]
  intro U
  constructor
  · intro hU
    obtain ⟨x, rfl⟩ := D.bijective_pointMap.surjective z
    rcases x with x | j
    · change U ∈ 𝓝 (D.old x) at hU
      obtain ⟨K, hK, hKU⟩ := ((nhds_basis_compact_isClopen x).map D.old).mem_iff.1
        ((D.isOpenEmbedding_old.map_nhds_eq x).symm ▸ hU)
      exact ⟨D.old '' K, ⟨⟨(hK.1.image D.isOpenEmbedding_old.continuous).isClosed,
        D.isOpenEmbedding_old.isOpenMap _ hK.2.1.isOpen⟩,
        mem_image_of_mem _ hK.2.2⟩, hKU⟩
    · obtain ⟨m, _, hm⟩ := (D.hasBasis_nhds_added j).mem_iff.1 hU
      exact ⟨D.tail j m, ⟨D.isClopen_tail j m, D.added_mem_tail j m⟩, hm⟩
  · rintro ⟨K, ⟨hKo, hxK⟩, hKU⟩
    exact mem_of_superset (hKo.isOpen.mem_nhds hxK) hKU

/-- The extension on the actual carrier consisting of old and designated new points. -/
def Extension (_D : Data (X := X) (ι := ι)) := X ⊕ ι

instance : TopologicalSpace D.Extension :=
  TopologicalSpace.induced D.pointEquiv inferInstance

/-- The carrier topology is identified with the explicit compactified-sum model. -/
def modelHomeomorph : D.Extension ≃ₜ D.Model :=
  (show D.Extension ≃ D.Model from D.pointEquiv).toHomeomorphOfIsInducing ⟨rfl⟩

/-- The old-point inclusion into the actual carrier. -/
def oldInclusion : X → D.Extension := Sum.inl

/-- The designated new point in the actual carrier. -/
def newPoint : ι → D.Extension := Sum.inr

/-- The model sends an old carrier point to its original-space image. -/
@[simp]
theorem modelHomeomorph_old (x : X) : D.modelHomeomorph (D.oldInclusion x) = D.old x := rfl

/-- The model sends a new carrier point to the corresponding sequence limit. -/
@[simp]
theorem modelHomeomorph_new (j : ι) : D.modelHomeomorph (D.newPoint j) = D.added j := rfl

/-- The old-point inclusion carries exactly the original topology and is open. -/
theorem isOpenEmbedding_oldInclusion : IsOpenEmbedding D.oldInclusion :=
  D.modelHomeomorph.isOpenEmbedding.of_comp D.oldInclusion D.isOpenEmbedding_old

/-- The original-carrier extension remains first countable. -/
instance [FirstCountableTopology X] : FirstCountableTopology D.Extension := by
  let := D.firstCountable_model
  exact D.modelHomeomorph.isEmbedding.firstCountableTopology

/-- The original-carrier extension remains Hausdorff. -/
instance [T2Space X] : T2Space D.Extension := by
  let := D.t2Space_model
  exact D.modelHomeomorph.isEmbedding.t2Space

/-- The original-carrier extension remains locally compact. -/
instance [T2Space X] [WeaklyLocallyCompactSpace X] : LocallyCompactSpace D.Extension := by
  let := D.locallyCompact_model
  exact D.modelHomeomorph.isOpenEmbedding.locallyCompactSpace

/-- The original-carrier extension retains a clopen basis. -/
instance [T2Space X] [WeaklyLocallyCompactSpace X] [ZeroDimensionalSpace X] :
    ZeroDimensionalSpace D.Extension := by
  let := D.zeroDimensional_model
  apply ZeroDimensionalSpace.of_hasBasis
  intro x
  refine ⟨Set D.Model, (fun U ↦ IsClopen U ∧ D.modelHomeomorph x ∈ U),
    (fun U ↦ D.modelHomeomorph ⁻¹' U), (fun U hU ↦ hU.1.preimage
      D.modelHomeomorph.continuous), ?_⟩
  rw [D.modelHomeomorph.isInducing.nhds_eq_comap]
  exact (nhds_basis_isClopen (D.modelHomeomorph x)).comap _

end TopologyByExample.DiscreteCompactExtension.Data

end

end _Consolidated_006

-- Source: TopologyByExample.Theorems.DiscreteCompactExtensionComponents
section _Consolidated_007

/-!
# Discrete tail families in a compact-open extension

The compactified sequences are a discrete family of open-and-closed components.
Consequently, arbitrary unions of selected tails are clopen. These unions define
the additional separation sets at a successor block of the Nyikos construction.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology
open scoped OnePoint

namespace TopologyByExample.DiscreteCompactExtension.Data

variable {X : Type*} [TopologicalSpace X] {ι : Type*}
variable (D : Data (X := X) (ι := ι))

/-- Different compactified components are disjoint. -/
theorem component_index_unique {i j : ι} {z : D.Model}
    (hi : z ∈ range (D.component i)) (hj : z ∈ range (D.component j)) : i = j := by
  obtain ⟨a, rfl⟩ := hi
  obtain ⟨b, he⟩ := hj
  exact (congrArg Sigma.fst (Sum.inr.inj he)).symm

/-- The compactified components form a discrete family throughout the extension. -/
theorem discrete_components : IsDiscreteFamily (fun j ↦ range (D.component j)) := by
  rintro (x | ⟨j, x⟩)
  · refine ⟨range Sum.inl, isOpen_range_inl, mem_range_self x, ?_⟩
    rintro i j ⟨y, ⟨a, rfl⟩, ⟨b, he⟩⟩ _
    simp [component] at he
  · refine ⟨range (D.component j), (D.isOpenEmbedding_component j).isOpen_range,
      mem_range_self x, ?_⟩
    rintro i k ⟨y, hyj, hyi⟩ ⟨z, hzj, hzk⟩
    exact (D.component_index_unique hyj hyi).symm.trans (D.component_index_unique hzj hzk)

/-- Choosing one tail in each sequence still gives a discrete family. -/
theorem discrete_tails (cut : ι → ℕ) : IsDiscreteFamily (fun j ↦ D.tail j (cut j)) :=
  D.discrete_components.mono fun _ ↦ image_subset_range _ _

/-- An arbitrary union of selected sequence tails is clopen. -/
theorem isClopen_biUnion_tails (cut : ι → ℕ) (S : Set ι) :
    IsClopen (⋃ j ∈ S, D.tail j (cut j)) :=
  ⟨(D.discrete_tails cut).isClosed_biUnion (fun j ↦ D.isClosed_tail j (cut j)) S,
    isOpen_iUnion fun j ↦ isOpen_iUnion fun _ ↦ D.isOpen_tail j (cut j)⟩

/-- A tail consists of its new point and the old points in sufficiently late pieces. -/
theorem mem_tail_iff (j : ι) (m : ℕ) (z : D.Model) :
    z ∈ D.tail j m ↔ z = D.added j ∨
      ∃ n, m ≤ n ∧ ∃ x : D.piece (j, n), z = D.old x.val := by
  constructor
  · rintro ⟨y, hy, rfl⟩
    induction y using OnePoint.rec with
    | infty => exact Or.inl rfl
    | coe y =>
      exact Or.inr ⟨y.1, (CompactSequence.coe_mem_tail _ m y).1 hy,
        y.2, (D.old_of_piece j y.1 y.2).symm⟩
  · rintro (rfl | ⟨n, hn, x, rfl⟩)
    · exact D.added_mem_tail j m
    · rw [D.old_of_piece]
      exact mem_image_of_mem _
        ((CompactSequence.coe_mem_tail (fun n ↦ D.piece (j, n)) m ⟨n, x⟩).2 hn)

/-- The old trace of a tail is exactly the union of the corresponding old pieces. -/
theorem old_mem_tail_iff (j : ι) (m : ℕ) (x : X) :
    D.old x ∈ D.tail j m ↔ ∃ n, m ≤ n ∧ x ∈ D.piece (j, n) := by
  rw [D.mem_tail_iff]
  constructor
  · rintro (h | ⟨n, hn, y, he⟩)
    · exact (D.old_ne_added x j h).elim
    · exact ⟨n, hn, D.isOpenEmbedding_old.injective he ▸ y.property⟩
  · rintro ⟨n, hn, hx⟩
    exact Or.inr ⟨n, hn, ⟨x, hx⟩, rfl⟩

end TopologyByExample.DiscreteCompactExtension.Data

end

end _Consolidated_007

-- Source: TopologyByExample.Theorems.DiscreteCompactExtensionHeight
section _Consolidated_008

/-!
# Height strips and separation sets in compact-open extensions

If the pieces converging to a new point lie at heights no greater than that
point's height, all finite-height initial strips stay open. Unions of the tails
at the lower new points give the separation set used to separate the two arms
left after removing an upper-right rectangle in the Nyikos construction.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology

namespace TopologyByExample.DiscreteCompactExtension.Data

variable {X : Type*} [TopologicalSpace X] {ι : Type*}
variable (D : Data (X := X) (ι := ι)) (hx : X → ℕ) (hj : ι → ℕ)

/-- The height function extended to old and new points. -/
def height : D.Model → ℕ := Sum.elim hx hj ∘ D.pointEquiv.symm

/-- Heights of old points are unchanged. -/
@[simp]
theorem height_old (x : X) : D.height hx hj (D.old x) = hx x := by
  change Sum.elim hx hj (D.pointEquiv.symm (D.pointEquiv (.inl x))) = _
  rw [D.pointEquiv.symm_apply_apply]
  rfl

/-- The new points have their designated heights. -/
@[simp]
theorem height_added (j : ι) : D.height hx hj (D.added j) = hj j := by
  change Sum.elim hx hj (D.pointEquiv.symm (D.pointEquiv (.inr j))) = _
  rw [D.pointEquiv.symm_apply_apply]
  rfl

/-- A tail stays at or below the height of its new point. -/
theorem height_le_of_mem_tail
    (hpiece : ∀ j n x, x ∈ D.piece (j, n) → hx x ≤ hj j)
    {j : ι} {m : ℕ} {z : D.Model} (hz : z ∈ D.tail j m) :
    D.height hx hj z ≤ hj j := by
  rcases (D.mem_tail_iff j m z).1 hz with rfl | ⟨n, _, x, rfl⟩
  · rw [D.height_added]
  · rw [D.height_old]
    exact hpiece j n x.val x.property

/-- Finite-height initial strips remain open. -/
theorem isOpen_height_lt (hopen : ∀ k, IsOpen {x | hx x < k})
    (hpiece : ∀ j n x, x ∈ D.piece (j, n) → hx x ≤ hj j) (k : ℕ) :
    IsOpen {z | D.height hx hj z < k} := by
  rw [isOpen_iff_mem_nhds]
  intro z hz
  obtain ⟨w, rfl⟩ := D.bijective_pointMap.surjective z
  rcases w with x | j
  · have hxo : IsOpen (D.old '' {y | hx y < k}) :=
      D.isOpenEmbedding_old.isOpenMap _ (hopen k)
    apply mem_of_superset (hxo.mem_nhds (mem_image_of_mem _ ?_))
    · rintro _ ⟨y, hy, rfl⟩
      simpa only [mem_ofPred_eq, D.height_old] using hy
    · simpa only [Sum.elim_inl, mem_ofPred_eq, D.height_old] using hz
  · have hjk : hj j < k := by
      simpa only [Sum.elim_inr, mem_ofPred_eq, D.height_added] using hz
    exact mem_of_superset ((D.isOpen_tail j 0).mem_nhds (D.added_mem_tail j 0))
      (fun _ h ↦ (D.height_le_of_mem_tail hx hj hpiece h).trans_lt hjk)

/-- Removing the new points at and above height `k` leaves an open set. -/
def lowerArms (k : ℕ) : Set D.Model :=
  range D.old ∪ ⋃ j ∈ {j | hj j < k}, range (D.component j)

/-- The deleted-rectangle domain is open. -/
theorem isOpen_lowerArms (k : ℕ) : IsOpen (D.lowerArms hj k) :=
  D.isOpenEmbedding_old.isOpen_range.union
    (isOpen_iUnion fun j ↦ isOpen_iUnion fun _ ↦ (D.isOpenEmbedding_component j).isOpen_range)

/-- An old point always belongs to the deleted-rectangle domain. -/
theorem old_mem_lowerArms (k : ℕ) (x : X) : D.old x ∈ D.lowerArms hj k :=
  Or.inl (mem_range_self x)

/-- A new point belongs to that domain exactly when it lies below the cut. -/
theorem added_mem_lowerArms_iff (k : ℕ) (j : ι) :
    D.added j ∈ D.lowerArms hj k ↔ hj j < k := by
  constructor
  · rintro (h | h)
    · obtain ⟨x, he⟩ := h
      exact (D.old_ne_added x j he).elim
    · obtain ⟨i, hi, hz⟩ := mem_iUnion₂.1 h
      have hij : i = j := D.component_index_unique hz (mem_range_self OnePoint.infty)
      exact hij ▸ hi
  · intro h
    exact Or.inr (mem_iUnion₂.2 ⟨j, h, mem_range_self OnePoint.infty⟩)

/-- The separation set left after removing the selected tails of the lower new points. -/
def separator (k : ℕ) : Set D.Model :=
  D.lowerArms hj k \ ⋃ j ∈ {j | hj j < k}, D.tail j k

/-- The separation set is open in the full extension. -/
theorem isOpen_separator (k : ℕ) : IsOpen (D.separator hj k) :=
  (D.isOpen_lowerArms hj k).sdiff
    (D.isClopen_biUnion_tails (fun _ ↦ k) {j | hj j < k}).isClosed

/-- The separation set contains only old points. -/
theorem separator_subset_old (k : ℕ) : D.separator hj k ⊆ range D.old := by
  intro z hz
  obtain ⟨w, rfl⟩ := D.bijective_pointMap.surjective z
  rcases w with x | j
  · exact mem_range_self x
  · exact False.elim (hz.2 (mem_iUnion₂.2 ⟨j,
      (D.added_mem_lowerArms_iff hj k j).1 hz.1, D.added_mem_tail j k⟩))

/-- Every old point above the height cut belongs to the separation set. -/
theorem old_mem_separator_of_le
    (hpiece : ∀ j n x, x ∈ D.piece (j, n) → hx x ≤ hj j)
    (k : ℕ) {x : X} (hkx : k ≤ hx x) : D.old x ∈ D.separator hj k := by
  refine ⟨D.old_mem_lowerArms hj k x, ?_⟩
  intro h
  obtain ⟨j, hjk, hxt⟩ := mem_iUnion₂.1 h
  have h := D.height_le_of_mem_tail hx hj hpiece hxt
  rw [D.height_old] at h
  exact (not_lt_of_ge hkx) (h.trans_lt hjk)

/-- Within a finite-height strip the separation set is the complement of the selected tails. -/
theorem separator_trace (k : ℕ) :
    {z : {z | D.height hx hj z < k} | z.val ∈ D.separator hj k} =
      ((Subtype.val : {z | D.height hx hj z < k} → D.Model) ⁻¹'
        (⋃ j ∈ {j | hj j < k}, D.tail j k))ᶜ := by
  ext z
  change (z.val ∈ D.lowerArms hj k ∧
    z.val ∉ (⋃ j ∈ {j | hj j < k}, D.tail j k)) ↔
    z.val ∉ (⋃ j ∈ {j | hj j < k}, D.tail j k)
  have hzA : z.val ∈ D.lowerArms hj k := by
    obtain ⟨w, hw⟩ := D.bijective_pointMap.surjective z.val
    rcases w with x | j
    · rw [← hw]
      exact D.old_mem_lowerArms hj k x
    · rw [← hw, Sum.elim_inr, D.added_mem_lowerArms_iff]
      simpa only [← hw, Sum.elim_inr, mem_ofPred_eq, D.height_added] using z.property
  exact and_iff_right hzA

/-- The separation set has clopen trace in every finite-height strip. -/
theorem isClopen_separator_trace (k : ℕ) :
    IsClopen {z : {z | D.height hx hj z < k} | z.val ∈ D.separator hj k} := by
  rw [D.separator_trace hx hj]
  exact ((D.isClopen_biUnion_tails (fun _ ↦ k) {j | hj j < k}).preimage
    continuous_subtypeVal).compl

end TopologyByExample.DiscreteCompactExtension.Data

end

end _Consolidated_008

-- Source: TopologyByExample.Theorems.DiscreteCompactExtensionHeightPreservation
section _Consolidated_009

/-!
# Preserving clopen traces in finite-height strips

Earlier separation sets need not stay closed in the whole extension. It suffices
to preserve their closed traces below a height cut. Only sequences whose new
points lie below that cut require eventual avoidance of the old separation set.
This is the invariant used for the Nyikos sets `W` and `G`.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology

namespace TopologyByExample.DiscreteCompactExtension.Data

variable {X : Type*} [TopologicalSpace X] {ι : Type*}
variable (D : Data (X := X) (ι := ι)) (hx : X → ℕ) (hj : ι → ℕ)

/-- The complement of an old separation set remains open below the cut if all
    new points below that cut have tails avoiding it. -/
theorem isOpen_height_sdiff_old_image {F : Set X} {k : ℕ}
    (hcompl : IsOpen {x | hx x < k ∧ x ∉ F})
    (hpiece : ∀ j n x, x ∈ D.piece (j, n) → hx x ≤ hj j)
    (havoid : ∀ j, hj j < k → ∃ m, ∀ n, m ≤ n → Disjoint F (D.piece (j, n))) :
    IsOpen {z | D.height hx hj z < k ∧ z ∉ D.old '' F} := by
  rw [isOpen_iff_mem_nhds]
  rintro z ⟨hz, hzF⟩
  obtain ⟨w, rfl⟩ := D.bijective_pointMap.surjective z
  rcases w with x | j
  · have hxk : hx x < k := by
      simpa only [Sum.elim_inl, D.height_old] using hz
    have hxF : x ∉ F := fun h ↦ hzF (mem_image_of_mem D.old h)
    have hV := D.isOpenEmbedding_old.isOpenMap _ hcompl
    refine mem_of_superset (hV.mem_nhds (mem_image_of_mem _ ⟨hxk, hxF⟩)) ?_
    rintro _ ⟨y, ⟨hyk, hyF⟩, rfl⟩
    exact ⟨by simpa only [D.height_old] using hyk,
      fun h ↦ hyF ((D.old_mem_image F y).1 h)⟩
  · have hjk : hj j < k := by
      simpa only [Sum.elim_inr, D.height_added] using hz
    obtain ⟨m, hm⟩ := havoid j hjk
    refine mem_of_superset ((D.isOpen_tail j m).mem_nhds (D.added_mem_tail j m)) ?_
    intro z hz
    refine ⟨(D.height_le_of_mem_tail hx hj hpiece hz).trans_lt hjk, ?_⟩
    rintro ⟨x, hxF, rfl⟩
    obtain ⟨n, hn, hxK⟩ := (D.old_mem_tail_iff j m x).1 hz
    exact disjoint_left.1 (hm n hn) hxF hxK

/-- Closed traces below a cut are preserved by eventual avoidance at the lower new points. -/
theorem isClosed_old_trace_of_eventually_disjoint {F : Set X} {k : ℕ}
    (hcompl : IsOpen {x | hx x < k ∧ x ∉ F})
    (hpiece : ∀ j n x, x ∈ D.piece (j, n) → hx x ≤ hj j)
    (havoid : ∀ j, hj j < k → ∃ m, ∀ n, m ≤ n → Disjoint F (D.piece (j, n))) :
    IsClosed {z : {z | D.height hx hj z < k} | z.val ∈ D.old '' F} := by
  rw [← isOpen_compl_iff]
  have h := (D.isOpen_height_sdiff_old_image hx hj hcompl hpiece havoid).preimage
    (continuous_subtypeVal : Continuous (Subtype.val : {z | D.height hx hj z < k} → D.Model))
  convert h using 1
  ext z
  simp only [mem_compl_iff, mem_ofPred_eq, mem_preimage]
  exact (and_iff_right z.property).symm

/-- Open separation sets retain clopen finite-height traces under the same condition. -/
theorem isClopen_old_trace_of_eventually_disjoint {F : Set X} {k : ℕ}
    (hFo : IsOpen F) (hcompl : IsOpen {x | hx x < k ∧ x ∉ F})
    (hpiece : ∀ j n x, x ∈ D.piece (j, n) → hx x ≤ hj j)
    (havoid : ∀ j, hj j < k → ∃ m, ∀ n, m ≤ n → Disjoint F (D.piece (j, n))) :
    IsClopen {z : {z | D.height hx hj z < k} | z.val ∈ D.old '' F} :=
  ⟨D.isClosed_old_trace_of_eventually_disjoint hx hj hcompl hpiece havoid,
    (D.isOpenEmbedding_old.isOpenMap _ hFo).preimage continuous_subtypeVal⟩

end TopologyByExample.DiscreteCompactExtension.Data

end

end _Consolidated_009

-- Source: TopologyByExample.Theorems.OmegaSmallSelection
section _Consolidated_010

/-!
# Omega-cover selections below the dominating number

Finite subsets of a space smaller than the dominating number still form a
family of that size. Coding finite subsets rather than individual points gives
omega-cover selections. Increasing finite-union covers also prove the
finite-gamma-to-omega implication into finite-union open-to-omega selection.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Cardinal Topology

namespace TopologyByExample.SelectionPrinciples

open CardinalCharacteristics

variable {X : Type} [TopologicalSpace X]

omit [TopologicalSpace X] in
/-- Taking finite subsets preserves the bound by an uncountable cardinal. -/
theorem mk_finset_lt_of_aleph0_lt {κ : Cardinal} (hκ : ℵ₀ < κ) (hX : #X < κ) :
    #(Finset X) < κ := by
  classical
  have hle : #(Finset X) ≤ #(List X) := mk_le_of_surjective List.toFinset_surjective
  exact (hle.trans (mk_list_le_max X)).trans_lt (max_lt hκ hX)

omit [TopologicalSpace X] in
/-- Finite initial unions increase with the cutoff. -/
theorem sUnion_initialSelection_mono (U : ℕ → Set X) :
    Monotone (fun k ↦ ⋃₀ (↑(initialSelection U k) : Set (Set X))) := by
  classical
  intro a b hab x hx
  obtain ⟨V, hV, hxV⟩ := hx
  obtain ⟨j, hj, rfl⟩ := Finset.mem_image.mp hV
  exact mem_sUnion_initialSelection ((Nat.le_of_lt_succ (Finset.mem_range.mp hj)).trans hab) hxV

/-- Finite gamma-to-omega selection yields finite-union open-to-omega selection. -/
theorem uFinite_open_omega_of_sFinite_gamma_omega [LindelofSpace X]
    (h : SFinite (gammaCovers X) (omegaCovers X)) :
    UFinite (openCovers X) (omegaCovers X) := by
  classical
  intro 𝒰 h𝒰 hn
  choose U hU hc using fun n ↦ (h𝒰 n).exists_enumeration
  let V (n k : ℕ) := ⋃₀ (↑(initialSelection (U n) k) : Set (Set X))
  have hV (n : ℕ) : range (V n) ∈ gammaCovers X :=
    gammaCovers_initial_unions (h𝒰 n) (hn n) (hU n) (hc n)
  obtain ⟨G, hG, hω⟩ := h (fun n ↦ range (V n)) hV
  choose k hk using fun n ↦
    exists_bound_finite_subfamily (sUnion_initialSelection_mono (U n)) (G n) (hG n)
  let F (n : ℕ) := initialSelection (U n) (k n)
  have hF (n : ℕ) : (↑(F n) : Set (Set X)) ⊆ 𝒰 n := initialSelection_subset (hU n) _
  have hfinite (A : Finset X) : ∃ n, (↑A : Set X) ⊆ V n (k n) := by
    obtain ⟨W, hW, hAW⟩ := hω.2.finite_subset A
    obtain ⟨n, hn⟩ := mem_iUnion.mp hW
    exact ⟨n, fun x hx ↦ hk n ⟨W, hn, hAW hx⟩⟩
  have hout : IsCover (range (fun n ↦ V n (k n))) := by
    refine ⟨range_nonempty _, ?_, ?_⟩
    · intro x
      obtain ⟨n, hx⟩ := hfinite {x}
      exact ⟨_, mem_range_self n, hx (Finset.mem_singleton_self x)⟩
    · rintro ⟨n, he⟩
      exact hn n (F n) (hF n) he
  refine ⟨F, hF, ⟨⟨hout, ?_⟩, ⟨hout, ?_⟩⟩⟩
  · rintro _ ⟨n, rfl⟩
    exact isOpen_sUnion_selection (h𝒰 n) (hF n)
  · intro A
    obtain ⟨n, hn⟩ := hfinite A
    exact ⟨_, mem_range_self n, hn⟩

/-- Finite-union open-to-omega selection implies Menger selection. -/
theorem menger_of_uFinite_open_omega
    (h : UFinite (openCovers X) (omegaCovers X)) : Menger X :=
  menger_of_uFinite_open_open (h.mono subset_rfl omegaCovers_subset_openCovers)

/-- On Lindelöf spaces, finite gamma-to-omega selection implies Menger selection. -/
theorem menger_of_sFinite_gamma_omega [LindelofSpace X]
    (h : SFinite (gammaCovers X) (omegaCovers X)) : Menger X :=
  menger_of_uFinite_open_omega (uFinite_open_omega_of_sFinite_gamma_omega h)

/-- On Lindelöf spaces, finite omega-to-omega selection implies Menger selection. -/
theorem menger_of_sFinite_omega_omega [LindelofSpace X]
    (h : SFinite (omegaCovers X) (omegaCovers X)) : Menger X :=
  menger_of_sFinite_gamma_omega (h.mono gammaCovers_subset_omegaCovers subset_rfl)

/-- Below d, single selections from gamma covers can form an omega cover. -/
theorem sOne_gamma_omega_of_cardinal_lt_dominatingNumber (hX : #X < dominatingNumber) :
    SOne (gammaCovers X) (omegaCovers X) := by
  classical
  intro 𝒰 h𝒰
  choose U hU hi using fun n ↦ (h𝒰 n).2.exists_injective_sequence
  have he (A : Finset X) (n : ℕ) : ∃ k, ∀ m ≥ k, (↑A : Set X) ⊆ U n m := by
    apply eventually_atTop.mp
    exact A.eventually_all.mpr fun x _ ↦
      (h𝒰 n).2.eventually_mem_of_injective (hU n) (hi n) x
  choose f hf using he
  have hcard : #(Finset X) < dominatingNumber := mk_finset_lt_of_aleph0_lt
    (aleph0_lt_boundingNumber.trans_le boundingNumber_le_dominatingNumber) hX
  obtain ⟨g, hg⟩ := exists_not_dominated_of_cardinal_lt (mk_range_le.trans_lt hcard :
    #(range f) < dominatingNumber)
  have hfinite (A : Finset X) : ∃ n, (↑A : Set X) ⊆ U n (g n) := by
    have hex : ∃ n, f A n ≤ g n := by
      by_contra! h
      exact hg (f A) (mem_range_self A) (Eventually.of_forall fun n ↦ (h n).le)
    obtain ⟨n, hn⟩ := hex
    exact ⟨n, hf A n (g n) hn⟩
  have hout : IsCover (range fun n ↦ U n (g n)) := by
    refine ⟨range_nonempty _, ?_, ?_⟩
    · intro x
      obtain ⟨n, hn⟩ := hfinite {x}
      exact ⟨_, mem_range_self n, hn (Finset.mem_singleton_self x)⟩
    · rintro ⟨n, hn⟩
      exact (h𝒰 n).1.not_univ (hn ▸ hU n (g n))
  refine ⟨fun n ↦ U n (g n), fun n ↦ hU n (g n), ⟨⟨hout, ?_⟩, ⟨hout, ?_⟩⟩⟩
  · rintro _ ⟨n, rfl⟩
    exact (h𝒰 n).1.isOpen _ (hU n (g n))
  · intro A
    obtain ⟨n, hn⟩ := hfinite A
    exact ⟨_, mem_range_self n, hn⟩

/-- Below d, second-countable spaces admit finite omega-to-omega selections. -/
theorem sFinite_omega_omega_of_cardinal_lt_dominatingNumber [SecondCountableTopology X]
    (hX : #X < dominatingNumber) : SFinite (omegaCovers X) (omegaCovers X) := by
  classical
  intro 𝒰 h𝒰
  choose U hU hc using fun n ↦ exists_omegaCover_enumeration (h𝒰 n).1 (h𝒰 n).2
  choose f hf using fun (A : Finset X) n ↦ hc n A
  have hcard : #(Finset X) < dominatingNumber := mk_finset_lt_of_aleph0_lt
    (aleph0_lt_boundingNumber.trans_le boundingNumber_le_dominatingNumber) hX
  obtain ⟨g, hg⟩ := exists_not_dominated_of_cardinal_lt (mk_range_le.trans_lt hcard :
    #(range f) < dominatingNumber)
  let F (n : ℕ) := initialSelection (U n) (g n)
  have hF (n : ℕ) : (↑(F n) : Set (Set X)) ⊆ 𝒰 n := initialSelection_subset (hU n) _
  have hfinite (A : Finset X) : ∃ n, ∃ W ∈ F n, (↑A : Set X) ⊆ W := by
    have hex : ∃ n, f A n ≤ g n := by
      by_contra! h
      exact hg (f A) (mem_range_self A) (Eventually.of_forall fun n ↦ (h n).le)
    obtain ⟨n, hn⟩ := hex
    refine ⟨n, U n (f A n), ?_, hf A n⟩
    exact Finset.mem_image.mpr ⟨f A n,
      Finset.mem_range.mpr (Nat.lt_succ_of_le hn), rfl⟩
  let : Nonempty X := (h𝒰 0).1.toIsCover.nonempty_type
  have hout := isOpenCover_iUnion_selections (fun n ↦ (h𝒰 n).1) F hF (fun x ↦ by
    obtain ⟨n, W, hW, hx⟩ := hfinite {x}
    exact ⟨n, W, hW, hx (Finset.mem_singleton_self x)⟩)
  refine ⟨F, hF, hout, hout.toIsCover, ?_⟩
  intro A
  obtain ⟨n, W, hW, hAW⟩ := hfinite A
  exact ⟨W, mem_iUnion.mpr ⟨n, hW⟩, hAW⟩

end TopologyByExample.SelectionPrinciples

end

end _Consolidated_010

-- Source: TopologyByExample.Theorems.OnePointCompactification
section _Consolidated_011

/-!
# Dense neighbourhoods and the one-point compactification

A point all of whose neighbourhoods are dense forces strong restrictions on a space: every
continuous map from the space to a Hausdorff space is constant, and the space is not semiregular
unless the point's only neighbourhood is the whole space. In the one-point compactification
`OnePoint X` the point at infinity has this property exactly when every closed compact subset of
`X` has empty interior. We also characterise when `OnePoint X` is connected and show that the
one-point compactification of a first countable space is sequentially compact.

## Main statements

* `TopologyByExample.apply_eq_of_forall_mem_nhds_dense`: if every neighbourhood of a point is
  dense, every continuous map to a Hausdorff space is constant.
* `TopologyByExample.not_semiregularSpace_of_forall_mem_nhds_dense`: if every neighbourhood of a
  point is dense and one of them is not the whole space, the space is not semiregular.
* `TopologyByExample.forall_mem_nhds_infty_dense_iff`: every neighbourhood of the point at
  infinity of `OnePoint X` is dense if and only if every closed compact subset of `X` has empty
  interior.
* `TopologyByExample.preconnectedSpace_onePoint_iff`: `OnePoint X` is connected if and only if the
  only compact clopen subset of `X` is the empty set.
* `TopologyByExample.seqCompactSpace_onePoint_of_firstCountableTopology`: the one-point
  compactification of a first countable space is sequentially compact.

## Tags

one-point compactification, dense neighbourhood, semiregular, connected, sequentially compact

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace OnePoint

namespace TopologyByExample

/-! ### Points all of whose neighbourhoods are dense -/

section DenseNhds

variable {X : Type*} [TopologicalSpace X]

/-- If every neighbourhood of `x` is dense, then every continuous map `f` from `X` to a Hausdorff
space is constant: if `f y ≠ f x`, disjoint open neighbourhoods of `f y` and `f x` would pull back
to a nonempty open set and a neighbourhood of `x` that do not meet. -/
theorem apply_eq_of_forall_mem_nhds_dense {Y : Type*} [TopologicalSpace Y] [T2Space Y] {x : X}
    (hx : ∀ s ∈ 𝓝 x, Dense s) {f : X → Y} (hf : Continuous f) (y : X) : f y = f x := by
  by_contra h
  obtain ⟨U, V, hU, hV, hyU, hxV, hUV⟩ := t2_separation h
  obtain ⟨z, hzU, hzV⟩ := (hx _ ((hV.preimage hf).mem_nhds hxV)).inter_open_nonempty _
    (hU.preimage hf) ⟨y, hyU⟩
  exact disjoint_left.1 hUV hzU hzV

/-- If every neighbourhood of `x` is dense and some neighbourhood of `x` is not the whole space,
then `X` is not semiregular: a regular open set containing `x` is dense, so it is the interior of
the whole space. -/
theorem not_semiregularSpace_of_forall_mem_nhds_dense {x : X} (hx : ∀ s ∈ 𝓝 x, Dense s)
    {s : Set X} (hs : s ∈ 𝓝 x) (hne : s ≠ univ) : ¬SemiregularSpace X := fun h ↦ by
  obtain ⟨t, ht, hxt, hts⟩ := h.isTopologicalBasis.mem_nhds_iff.1 hs
  have ht' : interior (closure t) = t := ht
  have hto : IsOpen t := ht' ▸ isOpen_interior
  rw [(hx t (hto.mem_nhds hxt)).closure_eq, interior_univ] at ht'
  exact hne (eq_univ_of_univ_subset (ht' ▸ hts))

end DenseNhds

/-! ### The one-point compactification -/

section OnePoint

variable {X : Type*} [TopologicalSpace X]

/-- Every neighbourhood of the point at infinity of `OnePoint X` is dense if and only if every
closed compact subset of `X` has empty interior. -/
theorem forall_mem_nhds_infty_dense_iff :
    (∀ s ∈ 𝓝 (∞ : OnePoint X), Dense s) ↔
      ∀ K : Set X, IsClosed K → IsCompact K → interior K = ∅ := by
  constructor
  · intro h K hKc hK
    by_contra hne
    obtain ⟨x, hx⟩ := ne_empty_iff_nonempty.1 hne
    have hW : ((↑) '' Kᶜ ∪ {∞} : Set (OnePoint X)) ∈ 𝓝 ∞ :=
      hasBasis_nhds_infty.mem_of_mem ⟨hKc, hK⟩
    obtain ⟨z, ⟨y, hy, rfl⟩, hzW⟩ := (h _ hW).inter_open_nonempty ((↑) '' interior K)
      (isOpen_image_coe.2 isOpen_interior) ⟨x, x, hx, rfl⟩
    rcases hzW with ⟨y', hy', hyy'⟩ | hinf
    · exact hy' (coe_injective hyy' ▸ interior_subset hy)
    · exact coe_ne_infty y hinf
  · intro h s hs
    obtain ⟨K, ⟨hKc, hK⟩, hKs⟩ := hasBasis_nhds_infty.mem_iff.1 hs
    refine Dense.mono hKs (dense_iff_inter_open.2 fun U hU ⟨z, hz⟩ ↦ ?_)
    cases z with
    | infty => exact ⟨∞, hz, Or.inr rfl⟩
    | coe x =>
      have hUo : IsOpen ((↑) ⁻¹' U : Set X) := hU.preimage continuous_coe
      have hnot : ¬((↑) ⁻¹' U : Set X) ⊆ K := fun hsub ↦ by
        have hint := interior_maximal hsub hUo
        rw [h K hKc hK] at hint
        exact hint hz
      obtain ⟨y, hyU, hyK⟩ := not_subset.1 hnot
      exact ⟨(y : OnePoint X), hyU, Or.inl ⟨y, hyK, rfl⟩⟩

/-- The one-point compactification of `X` is connected if and only if the only compact clopen
subset of `X` is the empty set. -/
theorem preconnectedSpace_onePoint_iff :
    PreconnectedSpace (OnePoint X) ↔ ∀ K : Set X, IsClopen K → IsCompact K → K = ∅ := by
  constructor
  · intro _ K hK hKc
    have hcl : IsClopen ((↑) '' K : Set (OnePoint X)) :=
      ⟨isClosed_image_coe.2 ⟨hK.isClosed, hKc⟩, isOpen_image_coe.2 hK.isOpen⟩
    rcases isClopen_iff.1 hcl with h | h
    · exact image_eq_empty.1 h
    · exact absurd (h ▸ mem_univ ∞) infty_notMem_image_coe
  · intro h
    have key : ∀ t : Set (OnePoint X), IsClopen t → ∞ ∉ t → t = ∅ := by
      intro t ht hinf
      have h0 := h ((↑) ⁻¹' t) ⟨ht.isClosed.preimage continuous_coe,
        ht.isOpen.preimage continuous_coe⟩ ((isClosed_iff_of_notMem hinf).1 ht.isClosed).2
      refine eq_empty_iff_forall_notMem.2 fun z hz ↦ ?_
      cases z with
      | infty => exact hinf hz
      | coe x =>
        have hx : x ∈ ((↑) ⁻¹' t : Set X) := hz
        rw [h0] at hx
        exact hx
    refine preconnectedSpace_iff_clopen.2 fun s hs ↦ ?_
    by_cases hinf : ∞ ∈ s
    · exact Or.inr (compl_empty_iff.1 (key sᶜ hs.compl (not_not_intro hinf)))
    · exact Or.inl (key s hs hinf)

/-- The one-point compactification of a first countable space is sequentially compact: a sequence
that does not converge to the point at infinity has infinitely many terms in a closed compact
subset of `X`, which is sequentially compact. -/
theorem seqCompactSpace_onePoint_of_firstCountableTopology [FirstCountableTopology X] :
    SeqCompactSpace (OnePoint X) := by
  refine ⟨fun u _ ↦ ?_⟩
  by_cases hu : Tendsto u atTop (𝓝 ∞)
  · exact ⟨∞, mem_univ _, id, strictMono_id, hu⟩
  · rw [hasBasis_nhds_infty.tendsto_right_iff] at hu
    push Not at hu
    obtain ⟨K, ⟨hKc, hK⟩, hfreq⟩ := hu
    have hsub : ∀ z : OnePoint X, z ∉ ((↑) '' Kᶜ ∪ {∞} : Set (OnePoint X)) →
        z ∈ ((↑) '' K : Set (OnePoint X)) := by
      intro z hz
      cases z with
      | infty => exact absurd (Or.inr rfl) hz
      | coe x =>
        by_contra hx
        exact hz (Or.inl ⟨x, fun hxK ↦ hx ⟨x, hxK, rfl⟩, rfl⟩)
    obtain ⟨a, -, φ, hφ, ha⟩ := (hK.isSeqCompact.image continuous_coe.seqContinuous)
      |>.subseq_of_frequently_in (hfreq.mono fun n hn ↦ hsub _ hn)
    exact ⟨a, mem_univ _, φ, hφ, ha⟩

end OnePoint

end TopologyByExample

end

end _Consolidated_011

-- Source: TopologyByExample.Theorems.OrderCountablyMetacompact
section _Consolidated_012

/-!
# Linearly ordered spaces are countably metacompact

A space is countably metacompact as soon as every increasing sequence of open sets `G n` covering
it can be shrunk to closed sets `C n ⊆ G n` that still cover it. A linearly ordered space has this
property, so it is countably metacompact and, being normal, countably paracompact.

For the shrinking, call two points equivalent if the interval between them lies in some `G n`.
The classes are open and convex, so they form a partition into clopen sets. Choose a point `p` in
each class. For each `m`, the set of points `y` of the class such that the interval from `p` to `y`
lies in `G m` is convex, so its closure adds at most a supremum and an infimum, and lies in some
later `G n`. The set `C n` collects, over all classes, those of these closures with `m ≤ n` that
lie in `G n`. It is closed because inside each class it is a finite union of closed sets.

## Main statements

* `TopologyByExample.countablyMetacompactSpace_of_exists_closed_shrinking`: the shrinking
  criterion for countable metacompactness.
* `TopologyByExample.isLUB_or_isGLB_of_mem_closure_of_notMem`: a point of the closure of an
  order-connected set that is not in the set is its supremum or its infimum.
* `TopologyByExample.exists_closed_shrinking_of_orderTopology`: increasing countable open covers
  of a linearly ordered space have closed shrinkings.
* `TopologyByExample.OrderTopology.countablyMetacompactSpace`: a linearly ordered space is
  countably metacompact.
* `TopologyByExample.OrderTopology.countablyParacompactSpace`: a linearly ordered space is
  countably paracompact.

## Tags

linearly ordered space, order topology, countably metacompact, countably paracompact

This file was written by Claude (Anthropic's AI model) and extended by Codex (OpenAI's AI
model) working under the direction of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Filter Topology
open scoped Interval

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X]

/-- A space in which every increasing sequence of open sets covering the space can be shrunk to a
sequence of closed sets covering the space is countably metacompact. -/
theorem countablyMetacompactSpace_of_exists_closed_shrinking
    (h : ∀ G : ℕ → Set X, Monotone G → (∀ n, IsOpen (G n)) → ⋃ n, G n = univ →
      ∃ C : ℕ → Set X, (∀ n, IsClosed (C n)) ∧ (∀ n, C n ⊆ G n) ∧ ⋃ n, C n = univ) :
    CountablyMetacompactSpace X := by
  classical
  refine ⟨fun U hUc hUo hU ↦ ?_⟩
  rcases U.eq_empty_or_nonempty with rfl | hne
  · exact ⟨∅, by simp, hU, fun x ↦ toFinite _, by simp⟩
  obtain ⟨f, rfl⟩ := hUc.exists_eq_range hne
  have hfo : ∀ n, IsOpen (f n) := fun n ↦ hUo _ (mem_range_self n)
  have hfu : ⋃ n, f n = univ := by rwa [sUnion_range] at hU
  obtain ⟨C, hCc, hCG, hCu⟩ := h (accumulate f) monotone_accumulate
    (fun n ↦ by
      rw [accumulate_def]
      exact isOpen_iUnion fun k ↦ isOpen_iUnion fun _ ↦ hfo k) (by rw [iUnion_accumulate, hfu])
  let E (n : ℕ) : Set X := ⋃ k ∈ Iio n, C k
  have hE (n : ℕ) : IsClosed (E n) := (finite_Iio n).isClosed_biUnion fun k _ ↦ hCc k
  let v (n : ℕ) : Set X := f n \ E n
  refine ⟨range v, ?_, ?_, ?_, ?_⟩
  · rintro _ ⟨n, rfl⟩
    exact (hfo n).sdiff (hE n)
  · refine eq_univ_of_forall fun x ↦ ?_
    have hx : ∃ n, x ∈ f n := mem_iUnion.1 (hfu.symm ▸ mem_univ x)
    refine mem_sUnion.2 ⟨v (Nat.find hx), mem_range_self _, Nat.find_spec hx, fun he ↦ ?_⟩
    obtain ⟨k, hk, hxk⟩ := mem_iUnion₂.1 he
    obtain ⟨j, hj, hxj⟩ := mem_accumulate.1 (hCG k hxk)
    exact Nat.find_min hx (lt_of_le_of_lt hj hk) hxj
  · intro x
    obtain ⟨m, hxm⟩ := mem_iUnion.1 (hCu.symm ▸ mem_univ x)
    apply Set.Finite.of_finite_image (f := Subtype.val) _ Subtype.val_injective.injOn
    apply ((finite_Iic m).image v).subset
    rintro _ ⟨⟨w, n, rfl⟩, hxw, rfl⟩
    refine ⟨n, ?_, rfl⟩
    by_contra hn
    exact hxw.2 (mem_iUnion₂.2 ⟨m, mem_Iio.2 (not_le.1 hn), hxm⟩)
  · rintro _ ⟨n, rfl⟩
    exact ⟨f n, mem_range_self n, sdiff_subset⟩

section Order

variable [LinearOrder X]

section Convex

variable [ClosedIicTopology X] [ClosedIciTopology X]

/-- With open rays, a point of the closure of an order-connected set that does not
belong to the set is its supremum or its infimum. -/
theorem isLUB_or_isGLB_of_mem_closure_of_notMem {S : Set X} [hS : OrdConnected S] {w : X}
    (hw : w ∈ closure S) (hwS : w ∉ S) : IsLUB S w ∨ IsGLB S w := by
  by_cases hup : ∀ s ∈ S, s ≤ w
  · refine Or.inl ⟨hup, fun u hu ↦ ?_⟩
    by_contra hlt
    obtain ⟨s, hsu, hsS⟩ := mem_closure_iff.1 hw (Ioi u) isOpen_Ioi (lt_of_not_ge hlt)
    exact (hu hsS).not_gt hsu
  · push Not at hup
    obtain ⟨s₀, hs₀, hws₀⟩ := hup
    have hlow : ∀ s ∈ S, w ≤ s := fun s hs ↦ by
      by_contra hlt
      exact hwS (hS.out hs hs₀ ⟨(lt_of_not_ge hlt).le, hws₀.le⟩)
    refine Or.inr ⟨hlow, fun u hu ↦ ?_⟩
    by_contra hlt
    obtain ⟨s, hsu, hsS⟩ := mem_closure_iff.1 hw (Iio u) isOpen_Iio (lt_of_not_ge hlt)
    exact (hu hsS).not_gt hsu

/-- With open rays and an increasing sequence of sets covering the space, the closure of an
order-connected subset of one of them is contained in a later one. -/
theorem exists_closure_subset_of_ordConnected {G : ℕ → Set X} (hG : Monotone G)
    (hGu : ⋃ n, G n = univ) {S : Set X} [OrdConnected S] {m : ℕ} (hS : S ⊆ G m) :
    ∃ n, closure S ⊆ G n := by
  have key : ∀ P : X → Prop, (∀ a b, P a → P b → a = b) → ∃ n, ∀ w, P w → w ∈ G n := by
    intro P hP
    by_cases h : ∃ w, P w
    · obtain ⟨w, hw⟩ := h
      obtain ⟨n, hn⟩ := mem_iUnion.1 (hGu.symm ▸ mem_univ w)
      exact ⟨n, fun w' hw' ↦ hP w w' hw hw' ▸ hn⟩
    · exact ⟨0, fun w hw ↦ (h ⟨w, hw⟩).elim⟩
  obtain ⟨n₁, h₁⟩ := key (IsLUB S) fun _ _ ha hb ↦ ha.unique hb
  obtain ⟨n₂, h₂⟩ := key (IsGLB S) fun _ _ ha hb ↦ ha.unique hb
  refine ⟨max m (max n₁ n₂), fun w hw ↦ ?_⟩
  by_cases hwS : w ∈ S
  · exact hG (le_max_left _ _) (hS hwS)
  · rcases isLUB_or_isGLB_of_mem_closure_of_notMem hw hwS with h | h
    · exact hG ((le_max_left _ _).trans (le_max_right _ _)) (h₁ w h)
    · exact hG ((le_max_right _ _).trans (le_max_right _ _)) (h₂ w h)

/-- Open rays and a convex neighbourhood basis suffice for closed shrinkings. -/
theorem exists_closed_shrinking_of_convex_basis
    (hb : ∀ x : X, ∀ U ∈ 𝓝 x, ∃ V ∈ 𝓝 x, OrdConnected V ∧ V ⊆ U)
    (G : ℕ → Set X) (hG : Monotone G)
    (hGo : ∀ n, IsOpen (G n)) (hGu : ⋃ n, G n = univ) :
    ∃ C : ℕ → Set X, (∀ n, IsClosed (C n)) ∧ (∀ n, C n ⊆ G n) ∧ ⋃ n, C n = univ := by
  -- Two points are equivalent if the interval between them lies in some `G n`.
  let r : Setoid X :=
    { r := fun x y ↦ ∃ n, [[x, y]] ⊆ G n
      iseqv :=
        { refl := fun x ↦ by
            obtain ⟨n, hn⟩ := mem_iUnion.1 (hGu.symm ▸ mem_univ x)
            exact ⟨n, by simpa using hn⟩
          symm := fun ⟨n, hn⟩ ↦ ⟨n, by rwa [uIcc_comm]⟩
          trans := fun ⟨n, hn⟩ ⟨m, hm⟩ ↦ ⟨max n m, uIcc_subset_uIcc_union_uIcc.trans
            (union_subset (hn.trans (hG (le_max_left _ _)))
              (hm.trans (hG (le_max_right _ _))))⟩ } }
  -- A representative of each class.
  let p : X → X := fun x ↦ (Quotient.mk r x).out
  have hp : ∀ x, ∃ n, [[p x, x]] ⊆ G n := fun x ↦ Quotient.mk_out (s := r) x
  have hp_eq : ∀ x y, (∃ n, [[x, y]] ⊆ G n) → p x = p y := fun x y h ↦
    congrArg Quotient.out (Quotient.sound (s := r) h)
  let T (m : ℕ) (q : X) : Set X := closure (ordConnectedComponent (G m) q)
  refine ⟨fun n ↦ {z | ∃ m ≤ n, z ∈ T m (p z) ∧ T m (p z) ⊆ G n}, fun n ↦ ?_, ?_, ?_⟩
  · -- Near `z` the set is a finite union of closed sets, because the class of `z` is open.
    refine isClosed_of_closure_subset fun z hz ↦ ?_
    obtain ⟨k, hk⟩ := mem_iUnion.1 (hGu.symm ▸ mem_univ z)
    obtain ⟨V, hv, hc, hsub⟩ := hb z _ ((hGo k).mem_nhds hk)
    have hN : ordConnectedComponent (G k) z ∈ 𝓝 z := mem_of_superset hv fun y hy ↦
      mem_ordConnectedComponent.mpr ((hc.uIcc_subset (mem_of_mem_nhds hv) hy).trans hsub)
    let F : Set X := ⋃ m ∈ {m | m ≤ n ∧ T m (p z) ⊆ G n}, T m (p z)
    have hfin : {m | m ≤ n ∧ T m (p z) ⊆ G n}.Finite := (finite_Iic n).subset fun m hm ↦ hm.1
    have hF : IsClosed F := hfin.isClosed_biUnion fun m _ ↦ isClosed_closure
    have hzF : z ∈ F := by
      refine hF.closure_subset (mem_closure_iff_nhds.2 fun t ht ↦ ?_)
      obtain ⟨y, ⟨hyt, hyN⟩, m, hmn, hym, hmG⟩ :=
        mem_closure_iff_nhds.1 hz _ (inter_mem ht hN)
      have hpy : p y = p z := (hp_eq z y ⟨k, mem_ordConnectedComponent.1 hyN⟩).symm
      rw [hpy] at hym hmG
      exact ⟨y, hyt, mem_iUnion₂.2 ⟨m, ⟨hmn, hmG⟩, hym⟩⟩
    obtain ⟨m, ⟨hmn, hmG⟩, hzm⟩ := mem_iUnion₂.1 hzF
    exact ⟨m, hmn, hzm, hmG⟩
  · rintro n z ⟨m, -, hzm, hmG⟩
    exact hmG hzm
  · refine eq_univ_of_forall fun z ↦ ?_
    obtain ⟨m, hm⟩ := hp z
    obtain ⟨n, hn⟩ := exists_closure_subset_of_ordConnected hG hGu
      (S := ordConnectedComponent (G m) (p z)) (m := m) ordConnectedComponent_subset
    exact mem_iUnion.2 ⟨max m n, m, le_max_left _ _,
      subset_closure (mem_ordConnectedComponent.2 hm), hn.trans (hG (le_max_right _ _))⟩

end Convex

variable [OrderTopology X]

/-- In a linearly ordered space, every increasing sequence of open sets covering the space can be
shrunk to a sequence of closed sets covering the space. -/
theorem exists_closed_shrinking_of_orderTopology (G : ℕ → Set X) (hG : Monotone G)
    (hGo : ∀ n, IsOpen (G n)) (hGu : ⋃ n, G n = univ) :
    ∃ C : ℕ → Set X, (∀ n, IsClosed (C n)) ∧ (∀ n, C n ⊆ G n) ∧ ⋃ n, C n = univ := by
  refine exists_closed_shrinking_of_convex_basis ?_ G hG hGo hGu
  intro x U hu
  exact ⟨_, ordConnectedComponent_mem_nhds.2 hu, inferInstance, ordConnectedComponent_subset⟩

/-- A linearly ordered space with the order topology is countably metacompact. -/
instance (priority := 100) OrderTopology.countablyMetacompactSpace :
    CountablyMetacompactSpace X :=
  countablyMetacompactSpace_of_exists_closed_shrinking exists_closed_shrinking_of_orderTopology

/-- A linearly ordered space with the order topology is countably paracompact. -/
instance (priority := 100) OrderTopology.countablyParacompactSpace :
    CountablyParacompactSpace X :=
  countablyParacompactSpace_of_normal_countablyMetacompact

end Order

end TopologyByExample

end

end _Consolidated_012

-- Source: TopologyByExample.Theorems.PseudoProperties
section _Consolidated_013

/-!
# Pseudometrizability and partition topologies

An Alexandrov topology satisfying R₀ is induced by the map to its discrete
Kolmogorov quotient. In particular the resulting partition topology admits
a pseudometric.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Topology TopologicalSpace Set Filter

namespace TopologyByExample

/-- Each point has a pseudometrizable neighbourhood. -/
class LocallyPseudoMetrizableSpace (X : Type*) [TopologicalSpace X] : Prop where
  /-- A neighbourhood with pseudometrizable subspace topology. -/
  out : ∀ x : X, ∃ s ∈ 𝓝 x, PseudoMetrizableSpace s

/-- Every open set is closed, equivalently the topology admits a partition as a base. -/
class PartitionTopologySpace (X : Type*) [TopologicalSpace X] : Prop where
  /-- Open sets are also closed. -/
  closed : ∀ s : Set X, IsOpen s → IsClosed s

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- Pseudometrizability is invariant under homeomorphism. -/
theorem Homeomorph.pseudoMetrizable_iff (e : X ≃ₜ Y) :
    PseudoMetrizableSpace X ↔ PseudoMetrizableSpace Y :=
  ⟨fun _ ↦ e.symm.isInducing.pseudoMetrizableSpace, fun _ ↦ e.isInducing.pseudoMetrizableSpace⟩

/-- Preregularity is invariant under homeomorphism. -/
theorem Homeomorph.r1_iff (e : X ≃ₜ Y) : R1Space X ↔ R1Space Y :=
  ⟨fun _ ↦ e.symm.isInducing.r1Space, fun _ ↦ e.isInducing.r1Space⟩

namespace LocallyPseudoMetrizableSpace

/-- The whole space is a neighbourhood of each point. -/
theorem of_pseudoMetrizable [PseudoMetrizableSpace X] : LocallyPseudoMetrizableSpace X :=
  ⟨fun _ ↦ ⟨univ, univ_mem, inferInstance⟩⟩

/-- Locally metrizable spaces are locally pseudometrizable. -/
theorem of_locallyMetrizable [h : LocallyMetrizableSpace X] : LocallyPseudoMetrizableSpace X := by
  constructor
  intro x
  obtain ⟨s, hs, hm⟩ := h.out x
  exact ⟨s, hs, inferInstance⟩

/-- A pseudometrizable neighbourhood in a T₀ space is metrizable. -/
theorem locallyMetrizable [h : LocallyPseudoMetrizableSpace X] [T0Space X] :
    LocallyMetrizableSpace X := by
  constructor
  intro x
  obtain ⟨s, hs, hm⟩ := h.out x
  exact ⟨s, hs, inferInstance⟩

/-- Countability of neighbourhood bases passes from neighbourhoods to the space. -/
theorem firstCountable [h : LocallyPseudoMetrizableSpace X] : FirstCountableTopology X := by
  constructor
  intro x
  obtain ⟨s, hs, hm⟩ := h.out x
  let z : s := ⟨x, mem_of_mem_nhds hs⟩
  rw [← nhdsWithin_eq_nhds.mpr hs, ← show map Subtype.val (𝓝 z) = 𝓝[s] x from
    map_nhds_subtypeVal z]
  infer_instance

/-- Pseudometrizable neighbourhoods pull back along embeddings. -/
theorem of_embedding {f : X → Y} (hf : IsEmbedding f) [h : LocallyPseudoMetrizableSpace Y] :
    LocallyPseudoMetrizableSpace X := by
  constructor
  intro x
  obtain ⟨s, hs, hm⟩ := h.out (f x)
  exact ⟨f ⁻¹' s, hf.continuous.continuousAt.preimage_mem_nhds hs,
    (hf.restrictPreimage s).isInducing.pseudoMetrizableSpace⟩

/-- Products of pseudometrizable neighbourhoods are pseudometrizable. -/
theorem prod [h : LocallyPseudoMetrizableSpace X] [k : LocallyPseudoMetrizableSpace Y] :
    LocallyPseudoMetrizableSpace (X × Y) := by
  constructor
  rintro ⟨x, y⟩
  obtain ⟨s, hs, hm⟩ := h.out x
  obtain ⟨t, ht, hn⟩ := k.out y
  exact ⟨s ×ˢ t, prod_mem_nhds hs ht, (Homeomorph.Set.prod s t).isInducing.pseudoMetrizableSpace⟩

/-- Nonempty products reflect local pseudometrizability in both factors. -/
theorem prod_iff [Nonempty X] [Nonempty Y] :
    LocallyPseudoMetrizableSpace (X × Y) ↔
      LocallyPseudoMetrizableSpace X ∧ LocallyPseudoMetrizableSpace Y := by
  constructor
  · intro h
    exact ⟨of_embedding (isEmbedding_prodMkLeft (Classical.arbitrary Y)),
      of_embedding (isEmbedding_prodMkRight (Classical.arbitrary X))⟩
  · rintro ⟨_, _⟩
    exact prod

end LocallyPseudoMetrizableSpace

/-- Local pseudometrizability is invariant under homeomorphism. -/
theorem Homeomorph.locallyPseudoMetrizable_iff (e : X ≃ₜ Y) :
    LocallyPseudoMetrizableSpace X ↔ LocallyPseudoMetrizableSpace Y :=
  ⟨fun _ ↦ LocallyPseudoMetrizableSpace.of_embedding e.symm.isEmbedding,
    fun _ ↦ LocallyPseudoMetrizableSpace.of_embedding e.isEmbedding⟩

namespace PartitionTopologySpace

/-- Partition topologies pull back along inducing maps. -/
theorem of_inducing {f : X → Y} (hf : IsInducing f) [PartitionTopologySpace Y] :
    PartitionTopologySpace X := by
  constructor
  intro s hs
  obtain ⟨t, ht, rfl⟩ := hf.isOpen_iff.mp hs
  exact (closed _ ht).preimage hf.continuous

/-- Discrete spaces have partition topologies. -/
theorem of_discrete [DiscreteTopology X] : PartitionTopologySpace X :=
  ⟨fun _ _ ↦ isClosed_discrete _⟩

/-- Indiscrete spaces have partition topologies. -/
theorem of_indiscrete [IndiscreteTopology X] : PartitionTopologySpace X := by
  constructor
  intro s hs
  rw [IndiscreteTopology.eq_top X, isOpen_top_iff] at hs
  rcases hs with rfl | rfl
  · exact isClosed_empty
  · exact isClosed_univ

/-- Intersections of open sets are open, being closed. -/
theorem alexandrov [PartitionTopologySpace X] : AlexandrovDiscrete X := by
  constructor
  intro S h
  have hc := isClosed_sInter fun s hs ↦ closed s (h s hs)
  exact isClosed_compl_iff.mp (closed _ hc.isOpen_compl)

/-- An open neighbourhood is already closed. -/
theorem regular [PartitionTopologySpace X] : RegularSpace X := by
  apply RegularSpace.of_exists_mem_nhds_isClosed_subset
  intro x s hs
  exact ⟨interior s, interior_mem_nhds.mpr hs, closed _ isOpen_interior, interior_subset⟩

private theorem quotientDiscrete [R0Space X] [AlexandrovDiscrete X] :
    DiscreteTopology (SeparationQuotient X) := by
  have : T1Space (SeparationQuotient X) := SeparationQuotient.t1Space_iff.mpr inferInstance
  have : AlexandrovDiscrete (SeparationQuotient X) := inferInstanceAs
    (AlexandrovDiscrete (Quotient (inseparableSetoid X)))
  infer_instance

/-- The Kolmogorov quotient is discrete. -/
theorem of_alexandrov_r0 [AlexandrovDiscrete X] [R0Space X] : PartitionTopologySpace X := by
  have := quotientDiscrete (X := X)
  have := of_discrete (X := SeparationQuotient X)
  exact of_inducing SeparationQuotient.isInducing_mk

/-- Pull the discrete metric back from the Kolmogorov quotient. -/
theorem pseudoMetrizable [PartitionTopologySpace X] : PseudoMetrizableSpace X := by
  have := regular (X := X)
  have := alexandrov (X := X)
  have := quotientDiscrete (X := X)
  exact SeparationQuotient.isInducing_mk.pseudoMetrizableSpace

/-- The product of two partition topologies is a partition topology. -/
theorem prod [PartitionTopologySpace X] [PartitionTopologySpace Y] :
    PartitionTopologySpace (X × Y) := by
  have := regular (X := X)
  have := regular (X := Y)
  have := alexandrov (X := X)
  have := alexandrov (X := Y)
  exact of_alexandrov_r0

/-- A disjoint sum of two partition spaces has a partition topology. -/
theorem sum [PartitionTopologySpace X] [PartitionTopologySpace Y] :
    PartitionTopologySpace (X ⊕ Y) :=
  ⟨fun _ hs ↦ isClosed_sum_iff.mpr
    ⟨closed _ (isOpen_sum_iff.mp hs).1, closed _ (isOpen_sum_iff.mp hs).2⟩⟩

end PartitionTopologySpace

/-- Having a partition topology is invariant under homeomorphism. -/
theorem Homeomorph.partitionTopology_iff (e : X ≃ₜ Y) :
    PartitionTopologySpace X ↔ PartitionTopologySpace Y :=
  ⟨fun _ ↦ PartitionTopologySpace.of_inducing e.symm.isInducing,
    fun _ ↦ PartitionTopologySpace.of_inducing e.isInducing⟩


/-- In a regular locally pseudometrizable space every closed countable set is Gδ. -/
theorem isGδ_of_countable_closed_locallyPseudoMetrizable [RegularSpace X]
    [h : LocallyPseudoMetrizableSpace X] {A : Set X} (ha : IsClosed A) (hc : A.Countable) :
    IsGδ A := by
  classical
  have hn (x : A) : ∃ F ∈ 𝓝 x.val, IsClosed F ∧ IsGδ (A ∪ Fᶜ) := by
    obtain ⟨s, hs, hm⟩ := h.out x
    obtain ⟨F, hf, hfc, hfs⟩ := exists_mem_nhds_isClosed_subset hs
    have : PseudoMetrizableSpace F := (IsEmbedding.inclusion hfs).isInducing.pseudoMetrizableSpace
    obtain ⟨U, ho, he⟩ := (ha.preimage (continuous_subtypeVal (p := (· ∈ F)))).isGδ.eq_iInter_nat
    choose V hv hV using fun i ↦ isOpen_induced_iff.mp (ho i)
    refine ⟨F, hf, hfc, isGδ_iff_eq_iInter_nat.mpr
      ⟨fun i ↦ V i ∪ Fᶜ, fun i ↦ (hv i).union hfc.isOpen_compl, ?_⟩⟩
    ext y
    by_cases hy : y ∈ F
    · have he' := Set.ext_iff.mp he (⟨y, hy⟩ : F)
      simpa [mem_iInter, ← hV, hy] using he'
    · simp [hy]
  choose F hf hfc hg using hn
  have : Countable A := hc.to_subtype
  have he : A = (⋃ x, interior (F x)) ∩ ⋂ x, (A ∪ (F x)ᶜ) := by
    ext y
    constructor
    · intro hy
      exact ⟨mem_iUnion.mpr ⟨⟨y, hy⟩, mem_interior_iff_mem_nhds.mpr (hf ⟨y, hy⟩)⟩,
        mem_iInter.mpr fun _ ↦ Or.inl hy⟩
    · rintro ⟨hy, hy'⟩
      obtain ⟨x, hx⟩ := mem_iUnion.mp hy
      exact (mem_iInter.mp hy' x).resolve_right fun h' ↦ h' (interior_subset hx)
  exact he.symm ▸ (isOpen_iUnion fun _ ↦ isOpen_interior).isGδ.inter (IsGδ.iInter hg)

/-- The closed rational subspace obstructs local pseudometrizability. -/
theorem MichaelLine.not_locallyPseudoMetrizable : ¬LocallyPseudoMetrizableSpace MichaelLine := by
  intro _
  apply not_isGδ_rationals
  apply isGδ_of_countable_closed_locallyPseudoMetrizable isClosed_rationals
  exact ((Set.countable_range ((↑) : ℚ → ℝ)).preimage toReal.injective).mono
    fun x hx ↦ by simpa [Irrational] using hx

/-- A preregular T₀ space is Hausdorff. -/
theorem t2_of_r1_t0 [R1Space X] [T0Space X] : T2Space X :=
  R1Space.t2Space_iff_t0Space.mpr inferInstance

/-- Pseudometrizability passes to and from nonempty products. -/
theorem pseudoMetrizable_prod_iff [Nonempty X] [Nonempty Y] :
    PseudoMetrizableSpace (X × Y) ↔ PseudoMetrizableSpace X ∧ PseudoMetrizableSpace Y := by
  constructor
  · intro h
    exact ⟨(isEmbedding_prodMkLeft (Classical.arbitrary Y)).isInducing.pseudoMetrizableSpace,
      (isEmbedding_prodMkRight (Classical.arbitrary X)).isInducing.pseudoMetrizableSpace⟩
  · rintro ⟨_, _⟩
    infer_instance

/-- Preregularity passes to and from nonempty products. -/
theorem r1_prod_iff [Nonempty X] [Nonempty Y] :
    R1Space (X × Y) ↔ R1Space X ∧ R1Space Y := by
  constructor
  · intro h
    exact ⟨(isEmbedding_prodMkLeft (Classical.arbitrary Y)).isInducing.r1Space,
      (isEmbedding_prodMkRight (Classical.arbitrary X)).isInducing.r1Space⟩
  · rintro ⟨_, _⟩
    infer_instance


namespace IndiscreteExtension
open RealExtension

/-- Adjoining a dense, codense open set to the real line leaves each point of the
complement without a regular neighbourhood. -/
theorem not_locallyPseudoMetrizable {D : Set ℝ} (hd : Dense D) (hc : Dense Dᶜ) :
    ¬LocallyPseudoMetrizableSpace (IndiscreteExtension D) := by
  intro h
  let e := (toReal : IndiscreteExtension D ≃ ℝ)
  obtain ⟨r, hr⟩ := hc.nonempty
  let x := e.symm r
  have hx : e x ∉ D := by simpa [x] using hr
  obtain ⟨s, hs, hm⟩ := h.out x
  have he : 𝓝 x = comap e (𝓝 (e x)) := by
    have hn : 𝓝 x = @nhds _ (induced e inferInstance) x ⊓
        @nhds _ (generateFrom {e ⁻¹' D}) x :=
      nhds_inf (t₁ := induced e inferInstance) (t₂ := generateFrom {e ⁻¹' D})
    rw [hn, nhds_induced, nhds_generateFrom]
    refine inf_eq_left.mpr (le_iInf₂ fun t ht ↦ ?_)
    obtain rfl := mem_singleton_iff.mp ht.2
    exact (hx ht.1).elim
  rw [he, mem_comap] at hs
  obtain ⟨V, hv, hvs⟩ := hs
  obtain ⟨t, ht, htv⟩ := hd.inter_nhds_nonempty (interior_mem_nhds.mpr hv)
  let y := e.symm t
  have hy : e y ∈ interior V := by simpa [y] using htv
  have hyd : e y ∈ D := by simpa [y] using ht
  have hys : s ∈ 𝓝 y := mem_of_superset
    (continuous_toReal.continuousAt.preimage_mem_nhds
      (mem_interior_iff_mem_nhds.mp hy)) hvs
  let z : s := ⟨y, mem_of_mem_nhds hys⟩
  have ho : IsOpen (Subtype.val ⁻¹' (e ⁻¹' D) : Set s) :=
    isOpen_preimage.preimage continuous_subtypeVal
  obtain ⟨C, hC, hCc, hCD⟩ := exists_mem_nhds_isClosed_subset (ho.mem_nhds (x := z) hyd)
  obtain ⟨F, hF, hFC⟩ := isClosed_induced_iff.mp hCc
  have hFn : F ∈ 𝓝 y := by
    rw [← nhdsWithin_eq_nhds.mpr hys]
    exact mem_of_superset (mem_nhds_subtype_iff_nhdsWithin.mp hC)
      (by rintro _ ⟨a, ha, rfl⟩; exact show a ∈ Subtype.val ⁻¹' F from hFC.symm ▸ ha)
  have hreg : y ∈ interior (closure (interior F)) :=
    interior_mono subset_closure (mem_interior_iff_mem_nhds.mpr (interior_mem_nhds.mpr hFn))
  rw [(denseTrace hd).closure_eq isOpen_interior, (denseTrace hd).interior_preimage
    isClosed_closure] at hreg
  obtain ⟨b, hb, hbV, hbF⟩ := hc.inter_nhds_nonempty (inter_mem
    (mem_interior_iff_mem_nhds.mp hy) (mem_interior_iff_mem_nhds.mp hreg))
  have hbs : e.symm b ∈ s := hvs (show e (e.symm b) ∈ V by simpa using hbV)
  have hb' : e.symm b ∈ closure (interior F) := by
    rw [(denseTrace hd).closure_eq isOpen_interior]
    simpa [e] using hbF
  have hbC : (⟨e.symm b, hbs⟩ : s) ∈ C := by
    rw [← hFC]
    exact closure_minimal interior_subset hF hb'
  exact hb (by simpa using (show e (e.symm b) ∈ D from hCD hbC))

end IndiscreteExtension

/-- The indiscrete rational extension is not locally pseudometrizable. -/
theorem IndiscreteRationalExtension.not_locallyPseudoMetrizable :
    ¬LocallyPseudoMetrizableSpace IndiscreteRationalExtension :=
  IndiscreteExtension.not_locallyPseudoMetrizable RealExtension.dense_range_ratCast
    RealExtension.dense_compl_range_ratCast

/-- The indiscrete irrational extension is not locally pseudometrizable. -/
theorem IndiscreteIrrationalExtension.not_locallyPseudoMetrizable :
    ¬LocallyPseudoMetrizableSpace IndiscreteIrrationalExtension :=
  IndiscreteExtension.not_locallyPseudoMetrizable dense_irrational
    RealExtension.dense_compl_setOf_irrational


/-- Local pseudometrizability suffices for symmetry of specialization. -/
theorem LocallyPseudoMetrizableSpace.r0 [h : LocallyPseudoMetrizableSpace X] : R0Space X := by
  refine ⟨⟨fun x y hxy ↦ ?_⟩⟩
  obtain ⟨s, hs, hm⟩ := h.out y
  let a : s := ⟨x, interior_subset (hxy.mem_open isOpen_interior
    (mem_interior_iff_mem_nhds.mpr hs))⟩
  let b : s := ⟨y, mem_of_mem_nhds hs⟩
  have hab : a ⤳ b := IsInducing.subtypeVal.specializes_iff.mp hxy
  exact IsInducing.subtypeVal.specializes_iff.mpr hab.symm

end TopologyByExample

end

end _Consolidated_013

-- Source: TopologyByExample.Theorems.RadialCountablyMetacompact
section _Consolidated_014

/-!
# Failure of countable metacompactness in the radial plane

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
open Set Function
namespace TopologyByExample.RadialPlane

/-- A sequence with no three collinear meets every line in finitely many points. -/
theorem finite_line_preimage_general_position (u : ℕ → ℝ × ℝ)
    (hu : ∀ i j k, i ≠ j → j ≠ k → k ≠ i → planeDet (u i) (u j) (u k) ≠ 0)
    (p v : ℝ × ℝ) (hv : v ≠ 0) :
    (line p v ⁻¹' (ofPlane '' range u)).Finite := by
  by_contra h
  let f := Set.Infinite.natEmbedding (line p v ⁻¹' (ofPlane '' range u)) h
  have hf (n : ℕ) : ∃ i, u i = p + (f n).val • v := by
    obtain ⟨q, ⟨i, rfl⟩, hq⟩ := (f n).property
    exact ⟨i, ofPlane_injective hq⟩
  choose idx hidx using hf
  have hi : Injective idx := by
    intro i j hij
    apply f.injective
    apply Subtype.ext
    apply smul_left_injective ℝ hv
    apply add_left_cancel (a := p)
    rw [← hidx i, ← hidx j, hij]
  have hz := hu (idx 0) (idx 1) (idx 2)
    (hi.ne (by decide)) (hi.ne (by decide)) (hi.ne (by decide))
  apply hz
  rw [hidx, hidx, hidx]
  simp only [planeDet, Prod.fst_add, Prod.snd_add, Prod.smul_fst, Prod.smul_snd,
    smul_eq_mul]
  ring

/-- The radial plane is not countably metacompact. -/
theorem not_countablyMetacompactSpace : ¬ CountablyMetacompactSpace RadialPlane := by
  obtain ⟨u, hui, hud, hu⟩ := exists_dense_sequence_general_position
  have hui' : Injective u := fun i j h ↦ hui (congrArg Prod.fst h)
  let F (n : ℕ) : Set RadialPlane := ofPlane '' (u '' Ici n)
  have hFc : ∀ n, IsClosed (F n) := by
    intro n
    apply isClosed_of_finite_line
    intro p v hv
    apply (finite_line_preimage_general_position u hu p v hv).subset
    exact preimage_mono (image_mono (image_subset_range _ _))
  have hFm : Antitone F := fun _ _ hij ↦ image_mono (image_mono (Ici_subset_Ici.mpr hij))
  have hF : ⋂ n, F n = ∅ := by
    apply eq_empty_iff_forall_notMem.mpr
    intro x hx
    obtain ⟨q, ⟨i, _, rfl⟩, hqi⟩ := mem_iInter.mp hx 0
    obtain ⟨r, ⟨j, hj, rfl⟩, hqj⟩ := mem_iInter.mp hx (i + 1)
    have hij := hui' (ofPlane_injective (hqi.trans hqj.symm))
    change i + 1 ≤ j at hj
    omega
  have hd : ∀ n, Dense (ofPlane ⁻¹' F n) := by
    intro n
    apply (hud.sdiff_finite ((finite_lt_nat n).image u)).mono
    rintro q ⟨⟨i, rfl⟩, hi⟩
    refine ⟨u i, ⟨i, ?_, rfl⟩, rfl⟩
    change n ≤ i
    by_contra hin
    exact hi ⟨i, lt_of_not_ge hin, rfl⟩
  exact not_countablyMetacompactSpace_of_plane_dense_closed_sets ofPlane
    continuous_horizontal continuous_vertical F hFc hFm hF hd

end TopologyByExample.RadialPlane

end

end _Consolidated_014

-- Source: TopologyByExample.Theorems.ScatteredMetricRefinement
section _Consolidated_015

/-!
# Scattered refinements over a metric target

The transfinite neighbourhood construction for the diamond scattered interval uses a metric
projection and a list of subsets to be accumulated at later stages. The same recursion applies
to other metric targets and other ways of listing subsets.

This file was adapted by Codex (OpenAI's AI model) from code written by Gemini (Google's AI
model) working under the direction of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Order Filter Topology TopologicalSpace Function
open scoped Cardinal

namespace TopologyByExample.Conj3ScatteredNormalZD

open OrdinalCombinatorics
local notation "OmegaOne" => OrdinalCombinatorics.OmegaOne

/-- Bottom element on `OmegaOne` from its well-founded linear order. -/
local instance : OrderBot OmegaOne := WellFoundedLT.toOrderBot OmegaOne
/-- Successor order on `OmegaOne` from its well-founded linear order. -/
local instance : SuccOrder OmegaOne := SuccOrder.ofLinearWellFoundedLT OmegaOne

theorem cof_omegaOne_ne_aleph0 : Order.cof OmegaOne ≠ ℵ₀ := by
  simpa only [RudinDowker.cof_index, Nat.cast_zero, zero_add] using
    Cardinal.aleph0_lt_aleph_one.ne'

/-! ### Carrier and ordinal layers -/

/-- A point of the scattered refinement, with its ordinal level and coordinate indices. -/
@[ext]
structure Point where
  /-- The ordinal level at which this point is adjoined. -/
  level : OmegaOne
  /-- The ordinal index of the coordinate in the target. -/
  coordIdx : OmegaOne
  /-- The copy index within the fibre over `(level, coordIdx)`. -/
  copy : ℕ
  /-- The coordinate index appears by this level. -/
  coordIdx_le : coordIdx ≤ level

/-- All points strictly below ordinal level `α`. -/
abbrev below (α : OmegaOne) : Set Point :=
  {p : Point | p.level < α}

/-- All points at ordinal level `α`. -/
abbrev layer (α : OmegaOne) : Set Point :=
  {p : Point | p.level = α}

theorem countable_below (α : OmegaOne) : (below α).Countable := by
  let f : below α → Iio α × Iio α × ℕ := fun p ↦
    (⟨p.val.level, p.property⟩, ⟨p.val.coordIdx, p.val.coordIdx_le.trans_lt p.property⟩, p.val.copy)
  have hf : Injective f := by
    rintro ⟨p, hp⟩ ⟨q, hq⟩ h
    have h1 : p.level = q.level := congrArg (fun t ↦ t.1.val) h
    have h2 : p.coordIdx = q.coordIdx := congrArg (fun t ↦ t.2.1.val) h
    have h3 : p.copy = q.copy := congrArg (fun t ↦ t.2.2) h
    exact Subtype.ext (Point.ext h1 h2 h3)
  exact Set.countable_coe_iff.1 hf.countable

theorem countable_Iic (α : OmegaOne) : (Iic α).Countable := by
  have hsub : Iic α ⊆ Iio (Order.succ α) := fun _ hx ↦
    mem_Iio.2 (Order.lt_succ_of_le (mem_Iic.1 hx))
  exact (Set.to_countable (Iio (Order.succ α))).mono hsub

theorem countable_layer (α : OmegaOne) : (layer α).Countable := by
  let f : layer α → Iic α × ℕ := fun p ↦
    (⟨p.val.coordIdx, mem_Iic.2 (p.val.coordIdx_le.trans_eq p.property)⟩, p.val.copy)
  have hf : Injective f := by
    rintro ⟨p, hp⟩ ⟨q, hq⟩ h
    have h1 : p.level = q.level := hp.trans hq.symm
    have h2 : p.coordIdx = q.coordIdx := congrArg (fun t ↦ t.1.val) h
    have h3 : p.copy = q.copy := congrArg (fun t ↦ t.2) h
    exact Subtype.ext (Point.ext h1 h2 h3)
  have : Countable (Iic α) := Set.countable_coe_iff.2 (countable_Iic α)
  exact Set.countable_coe_iff.1 hf.countable

theorem nonempty_equiv_layer (α : OmegaOne) : Nonempty (ℕ ≃ layer α) := by
  have hle : Cardinal.mk (layer α) ≤ ℵ₀ :=
    Cardinal.mk_le_aleph0_iff.2 (Set.countable_coe_iff.2 (countable_layer α))
  let g : ℕ → layer α := fun n ↦ ⟨⟨α, α, n, le_rfl⟩, rfl⟩
  have hg : Injective g := fun _ _ h ↦ congrArg (fun p ↦ p.val.copy) h
  have hge : ℵ₀ ≤ Cardinal.mk (layer α) := by
    simpa only [Cardinal.mk_nat] using Cardinal.mk_le_of_injective hg
  exact Cardinal.eq.1 (by rw [Cardinal.mk_nat]; exact (le_antisymm hle hge).symm)

theorem cardinal_point : Cardinal.mk Point = ℵ₁ := by
  let g : OmegaOne → Point := fun α ↦ ⟨α, α, 0, le_rfl⟩
  have hg : Injective g := fun _ _ h ↦ congrArg Point.level h
  have hge : ℵ₁ ≤ Cardinal.mk Point := by
    have hmk : Cardinal.mk OmegaOne = ℵ₁ := by
      simpa only [Nat.cast_zero, zero_add] using RudinDowker.cardinal_index 0
    exact hmk ▸ Cardinal.mk_le_of_injective hg
  let f : Point → OmegaOne × OmegaOne × ℕ := fun p ↦ (p.level, p.coordIdx, p.copy)
  have hf : Injective f := fun p q h ↦
    Point.ext (congrArg Prod.fst h) (congrArg (fun t ↦ t.2.1) h) (congrArg (fun t ↦ t.2.2) h)
  have hle : Cardinal.mk Point ≤ ℵ₁ := by
    have h1 : Cardinal.mk Point ≤ Cardinal.mk (OmegaOne × OmegaOne × ℕ) :=
      Cardinal.mk_le_of_injective hf
    have hmk : Cardinal.mk OmegaOne = ℵ₁ := by
      simpa only [Nat.cast_zero, zero_add] using RudinDowker.cardinal_index 0
    have h1ne : (ℵ₁ : Cardinal.{0}) ≠ 0 :=
      (Cardinal.aleph0_pos.trans Cardinal.aleph0_lt_aleph_one).ne'
    calc Cardinal.mk Point
        ≤ Cardinal.mk OmegaOne * (Cardinal.mk OmegaOne * Cardinal.mk ℕ) := by
          simpa [Cardinal.mk_prod, Cardinal.lift_id] using h1
      _ = ℵ₁ * (ℵ₁ * ℵ₀) := by rw [hmk, Cardinal.mk_nat]
      _ = ℵ₁ := by
          rw [Cardinal.mul_eq_left (Cardinal.aleph0_le_aleph 1)
            (Cardinal.aleph0_le_aleph 1) Cardinal.aleph0_ne_zero,
            Cardinal.mul_eq_left (Cardinal.aleph0_le_aleph 1) le_rfl h1ne]
  exact le_antisymm hle hge

theorem exists_bound_below_of_countable {S : Set Point} (hS : S.Countable) :
    ∃ α : OmegaOne, S ⊆ below α := by
  obtain ⟨α, hα⟩ := exists_bound_of_countable (hS.image Point.level)
  exact ⟨α, fun p hp ↦ hα (mem_image_of_mem Point.level hp)⟩

/-! ### Stage-by-stage invariants and transfinite construction -/

/-- Restrict a neighbourhood family `N` to `below α`, assigning `{q}` elsewhere. -/
def restrictBelow (α : OmegaOne) (N : Point → ℕ → Set Point) (q : Point) (k : ℕ) : Set Point :=
  if q.level < α then N q k else {q}

theorem restrictBelow_of_lt {α : OmegaOne} {N : Point → ℕ → Set Point} {q : Point}
    (hq : q.level < α) (k : ℕ) : restrictBelow α N q k = N q k := by
  simp [restrictBelow, hq]

theorem restrictBelow_congr {α : OmegaOne} {N₁ N₂ : Point → ℕ → Set Point}
    (heq : ∀ q, q.level < α → ∀ k, N₁ q k = N₂ q k) :
    restrictBelow α N₁ = restrictBelow α N₂ := by
  funext q k
  unfold restrictBelow
  split_ifs with hq
  · exact heq q hq k
  · rfl

/-- Closure of `A` inside `below α` computed from a neighbourhood family `N`. -/
def closureBelow (N : Point → ℕ → Set Point) (α : OmegaOne) (A : Set Point) : Set Point :=
  {w ∈ below α | ∀ k : ℕ, (N w k ∩ A).Nonempty}

/-- The fixed enumeration of `layer α`. -/
def layerEquiv (α : OmegaOne) : ℕ ≃ layer α :=
  Classical.choice (nonempty_equiv_layer α)

/-- A surjection `ℕ → {γ : OmegaOne // γ ≤ α}`. -/
def enumLe (α : OmegaOne) : ℕ → {γ : OmegaOne // γ ≤ α} := by
  have : Countable {γ : OmegaOne // γ ≤ α} := Set.countable_coe_iff.2 (countable_Iic α)
  have : Nonempty {γ : OmegaOne // γ ≤ α} := ⟨⟨α, le_rfl⟩⟩
  exact Classical.choose (exists_surjective_nat {γ : OmegaOne // γ ≤ α})

theorem enumLe_surjective (α : OmegaOne) : Surjective (enumLe α) := by
  have : Countable {γ : OmegaOne // γ ≤ α} := Set.countable_coe_iff.2 (countable_Iic α)
  have : Nonempty {γ : OmegaOne // γ ≤ α} := ⟨⟨α, le_rfl⟩⟩
  exact Classical.choose_spec (exists_surjective_nat {γ : OmegaOne // γ ≤ α})

/-- For `α ≠ ⊥`, a fixed surjection `ℕ → below α`. -/
def enumBelow (α : OmegaOne) (hα : α ≠ ⊥) : ℕ → below α := by
  have : Countable (below α) := Set.countable_coe_iff.2 (countable_below α)
  have hbot : (⊥ : OmegaOne) < α := bot_lt_iff_ne_bot.2 hα
  have : Nonempty (below α) := ⟨⟨⟨⊥, ⊥, 0, le_rfl⟩, hbot⟩⟩
  exact Classical.choose (exists_surjective_nat (below α))

theorem enumBelow_surjective (α : OmegaOne) (hα : α ≠ ⊥) : Surjective (enumBelow α hα) := by
  have : Countable (below α) := Set.countable_coe_iff.2 (countable_below α)
  have hbot : (⊥ : OmegaOne) < α := bot_lt_iff_ne_bot.2 hα
  have : Nonempty (below α) := ⟨⟨⟨⊥, ⊥, 0, le_rfl⟩, hbot⟩⟩
  exact Classical.choose_spec (exists_surjective_nat (below α))

/-- The `m`-th compact clopen piece of the exhaustion of `below α`. -/
def exhaust (N : Point → ℕ → Set Point) (α : OmegaOne) (hα : α ≠ ⊥) (m : ℕ) : Set Point :=
  ⋃ r ∈ Finset.range m, N (enumBelow α hα r).val 0

theorem exhaust_mono {N : Point → ℕ → Set Point} {α : OmegaOne} {hα : α ≠ ⊥} {m m' : ℕ}
    (h : m ≤ m') : exhaust N α hα m ⊆ exhaust N α hα m' :=
  biUnion_subset_biUnion_left (Finset.range_mono h)

theorem mem_exhaust_of_lt {N : Point → ℕ → Set Point} {α : OmegaOne}
    (hα : α ≠ ⊥) {p : Point} (hp : p.level < α) :
    ∃ r : ℕ, N p 0 ⊆ exhaust N α hα (r + 1) := by
  obtain ⟨r, hr⟩ := enumBelow_surjective α hα ⟨p, hp⟩
  refine ⟨r, fun q hq ↦ mem_biUnion (Finset.mem_range.2 (Nat.lt_succ_self r)) ?_⟩
  simpa [hr] using hq


end TopologyByExample.Conj3ScatteredNormalZD

open TopologyByExample.Conj3ScatteredNormalZD

namespace TopologyByExample.CHScattered

open OrdinalCombinatorics
local notation "OmegaOne" => OrdinalCombinatorics.OmegaOne

attribute [local instance] Conj3ScatteredNormalZD.instOrderBotOmegaOne
  Conj3ScatteredNormalZD.instSuccOrderOmegaOne

/-- Input to the neighbourhood recursion on the ordinal layers. -/
structure StageData (E : Type) where
  /-- Location of each point in the metric target. -/
  proj : Point → E
  /-- Earlier sets to be accumulated by points on later layers. -/
  guess : OmegaOne → Set Point

variable {E : Type} [PseudoMetricSpace E]

/-- `F` is non-compact near `t` in `below α` (relative to `N`) if no finite union of basic
neighbourhoods `N w 0` (`w ∈ below α`) covers `F ∩ proj⁻¹(ball t (1 / (k + 1)))`. -/
def NonCompactNear (D : StageData E) (N : Point → ℕ → Set Point) (α : OmegaOne)
    (F : Set Point) (t : E) : Prop :=
  ∀ (s : Finset Point) (k : ℕ), (∀ w ∈ s, w.level < α) →
    ∃ a ∈ F, a ∉ (⋃ w ∈ s, N w 0) ∧ dist (D.proj a) t < 1 / (k + 1 : ℝ)

/-- Validity of a neighbourhood family `N` on `below α`. -/
structure ValidBelow (D : StageData E) (N : Point → ℕ → Set Point) (α : OmegaOne) : Prop where
  mem : ∀ p, p.level < α → ∀ k, p ∈ N p k
  anti : ∀ p, p.level < α → ∀ {k k'}, k ≤ k' → N p k' ⊆ N p k
  sub_below : ∀ p, p.level < α → ∀ k, N p k ⊆ below p.level ∪ {p}
  proj_ball : ∀ p, p.level < α → ∀ k, ∀ q ∈ N p k, dist (D.proj q) (D.proj p) < 1 / (k + 1 : ℝ)
  open_like : ∀ p, p.level < α → ∀ k, ∀ q ∈ N p k, ∃ m, N q m ⊆ N p k
  closed_like : ∀ p, p.level < α → ∀ k, ∀ q, q.level < α → q ∉ N p k →
    ∃ m, Disjoint (N q m) (N p k)

/-- Validity of a neighbourhood family `N` on `{p | p.level ≤ α}`. -/
structure ValidLe (D : StageData E) (N : Point → ℕ → Set Point) (α : OmegaOne) : Prop where
  mem : ∀ p, p.level ≤ α → ∀ k, p ∈ N p k
  anti : ∀ p, p.level ≤ α → ∀ {k k'}, k ≤ k' → N p k' ⊆ N p k
  sub_below : ∀ p, p.level ≤ α → ∀ k, N p k ⊆ below p.level ∪ {p}
  proj_ball : ∀ p, p.level ≤ α → ∀ k, ∀ q ∈ N p k, dist (D.proj q) (D.proj p) < 1 / (k + 1 : ℝ)
  open_like : ∀ p, p.level ≤ α → ∀ k, ∀ q ∈ N p k, ∃ m, N q m ⊆ N p k
  closed_like : ∀ p, p.level ≤ α → ∀ k, ∀ q, q.level ≤ α → q ∉ N p k →
    ∃ m, Disjoint (N q m) (N p k)

theorem validBelow_of_forall_validLe {D : StageData E} {N : Point → ℕ → Set Point} {α : OmegaOne}
    (h : ∀ β < α, ValidLe D N β) : ValidBelow D N α where
  mem p hp k := (h p.level hp).mem p le_rfl k
  anti p hp _ _ hle := (h p.level hp).anti p le_rfl hle
  sub_below p hp k := (h p.level hp).sub_below p le_rfl k
  proj_ball p hp k q hq := (h p.level hp).proj_ball p le_rfl k q hq
  open_like p hp k q hq := (h p.level hp).open_like p le_rfl k q hq
  closed_like p hp k q hq hqn :=
    (h (max p.level q.level) (max_lt hp hq)).closed_like p (le_max_left _ _) k q
      (le_max_right _ _) hqn

theorem validBelow_restrictBelow_iff {D : StageData E} {N : Point → ℕ → Set Point}
    {α : OmegaOne} : ValidBelow D (restrictBelow α N) α ↔ ValidBelow D N α := by
  constructor <;> intro hv
  · refine ⟨fun p hp k ↦ by have h := hv.mem p hp k; rwa [restrictBelow_of_lt hp k] at h,
      fun p hp _ _ hle ↦ by
        have h := hv.anti p hp hle
        rwa [restrictBelow_of_lt hp, restrictBelow_of_lt hp] at h,
      fun p hp k ↦ by have h := hv.sub_below p hp k; rwa [restrictBelow_of_lt hp k] at h,
      fun p hp k q hq ↦ hv.proj_ball p hp k q (by rwa [restrictBelow_of_lt hp k]),
      fun p hp k q hq ↦ ?_,
      fun p hp k q hq hnot ↦ ?_⟩
    · have hqR : q ∈ restrictBelow α N p k := by rwa [restrictBelow_of_lt hp k]
      have hq : q.level < α := by
        rcases hv.sub_below p hp k hqR with hlt | rfl
        · exact lt_trans hlt hp
        · exact hp
      obtain ⟨m, hm⟩ := hv.open_like p hp k q hqR
      exact ⟨m, by rwa [restrictBelow_of_lt hq m, restrictBelow_of_lt hp k] at hm⟩
    · have hnotR : q ∉ restrictBelow α N p k := by rwa [restrictBelow_of_lt hp k]
      obtain ⟨m, hm⟩ := hv.closed_like p hp k q hq hnotR
      exact ⟨m, by rwa [restrictBelow_of_lt hq m, restrictBelow_of_lt hp k] at hm⟩
  · refine ⟨fun p hp k ↦ by rw [restrictBelow_of_lt hp k]; exact hv.mem p hp k,
      fun p hp _ _ hle ↦ by
        rw [restrictBelow_of_lt hp, restrictBelow_of_lt hp]; exact hv.anti p hp hle,
      fun p hp k ↦ by rw [restrictBelow_of_lt hp k]; exact hv.sub_below p hp k,
      fun p hp k q hq ↦ hv.proj_ball p hp k q (by rwa [restrictBelow_of_lt hp k] at hq),
      fun p hp k q hq ↦ ?_,
      fun p hp k q hq hnot ↦ ?_⟩
    · rw [restrictBelow_of_lt hp k] at hq
      have hqLt : q.level < α := by
        rcases hv.sub_below p hp k hq with hlt | rfl
        · exact lt_trans hlt hp
        · exact hp
      obtain ⟨m, hm⟩ := hv.open_like p hp k q hq
      exact ⟨m, by rw [restrictBelow_of_lt hqLt m, restrictBelow_of_lt hp k]; exact hm⟩
    · rw [restrictBelow_of_lt hp k] at hnot
      obtain ⟨m, hm⟩ := hv.closed_like p hp k q hq hnot
      exact ⟨m, by rw [restrictBelow_of_lt hq m, restrictBelow_of_lt hp k]; exact hm⟩

theorem exists_disjoint_exhaust_and_ball {D : StageData E} {N : Point → ℕ → Set Point}
    {α : OmegaOne} (hα : α ≠ ⊥) (hv : ValidBelow D N α) (m j : ℕ) (t : E)
    {a : Point} (ha : a.level < α) (han : a ∉ exhaust N α hα m)
    (hdist : dist (D.proj a) t < 1 / (j + 1 : ℝ)) :
    ∃ k : ℕ, Disjoint (N a k) (exhaust N α hα m) ∧
      ∀ u ∈ N a k, dist (D.proj u) t < 1 / (j + 1 : ℝ) := by
  have hex : ∀ r : Fin m, ∃ kr : ℕ, Disjoint (N a kr) (N (enumBelow α hα r.val).val 0) := by
    intro r
    have hnot : a ∉ N (enumBelow α hα r.val).val 0 := fun hmem ↦
      han (mem_biUnion (Finset.mem_range.2 r.isLt) hmem)
    exact hv.closed_like (enumBelow α hα r.val).val (enumBelow α hα r.val).property 0 a ha hnot
  choose kr hkr using hex
  have hδ : 0 < 1 / (j + 1 : ℝ) - dist (D.proj a) t := sub_pos.2 hdist
  obtain ⟨kπ, hkπ⟩ := exists_nat_one_div_lt hδ
  let K : ℕ := max kπ (Finset.univ.sup kr)
  refine ⟨K, ?_, ?_⟩
  · refine disjoint_iUnion₂_right.2 fun r hr ↦ ?_
    have hr' : r < m := Finset.mem_range.1 hr
    have hle : kr ⟨r, hr'⟩ ≤ K :=
      (Finset.le_sup (f := kr) (Finset.mem_univ ⟨r, hr'⟩)).trans (le_max_right _ _)
    exact (hkr ⟨r, hr'⟩).mono_left (hv.anti a ha hle)
  · intro u hu
    have h1 : dist (D.proj u) (D.proj a) < 1 / (kπ + 1 : ℝ) :=
      hv.proj_ball a ha kπ u (hv.anti a ha (le_max_left _ _) hu)
    have htri := dist_triangle (D.proj u) (D.proj a) t
    linarith

/-- One step of the `ℕ`-recursion inside a single ordinal stage `α ≠ ⊥`. -/
def stageStepData (D : StageData E) (N : Point → ℕ → Set Point) (α : OmegaOne) (hα : α ≠ ⊥)
    (hv : ValidBelow D N α) (s prevBound : ℕ) : ℕ × Option (Point × ℕ) := by
  classical
  let ij := Nat.unpair s
  let z : Point := (layerEquiv α ij.1).val
  let γ : OmegaOne := (enumLe α (Nat.unpair ij.2).1).val
  let F : Set Point := closureBelow N α (D.guess γ)
  exact if hnc : NonCompactNear D N α F (D.proj z) then
    let fin : Finset Point := (Finset.range prevBound).image (fun r ↦ (enumBelow α hα r).val)
    have hfin : ∀ w ∈ fin, w.level < α := by
      intro w hw
      obtain ⟨r, _, rfl⟩ := Finset.mem_image.1 hw
      exact (enumBelow α hα r).property
    have hexA : ∃ a ∈ F, a ∉ exhaust N α hα prevBound ∧
        dist (D.proj a) (D.proj z) < 1 / (ij.2 + 1 : ℝ) := by
      obtain ⟨a, haF, haNot, haDist⟩ := hnc fin ij.2 hfin
      refine ⟨a, haF, fun hmem ↦ haNot ?_, haDist⟩
      obtain ⟨r, hr, haN⟩ := mem_iUnion₂.1 hmem
      exact mem_iUnion₂.2 ⟨(enumBelow α hα r).val,
        Finset.mem_image.2 ⟨r, hr, rfl⟩, haN⟩
    let a : Point := Classical.choose hexA
    have haSpec := Classical.choose_spec hexA
    have haLt : a.level < α := haSpec.1.1
    have hkaEx := exists_disjoint_exhaust_and_ball hα hv prevBound ij.2 (D.proj z) haLt
      haSpec.2.1 haSpec.2.2
    let ka : ℕ := Classical.choose hkaEx
    have hraEx := mem_exhaust_of_lt (N := N) hα haLt
    let ra : ℕ := Classical.choose hraEx
    (max (prevBound + 1) (max (s + 1) (ra + 1)), some (a, ka))
  else
    (max (prevBound + 1) (s + 1), none)

/-- The `ℕ`-recursion at stage `α ≠ ⊥`, returning `(bound s, choice s)` at step `s`. -/
def stageRec (D : StageData E) (N : Point → ℕ → Set Point) (α : OmegaOne) (hα : α ≠ ⊥)
    (hv : ValidBelow D N α) : ℕ → ℕ × Option (Point × ℕ)
  | 0 => (0, none)
  | s + 1 => stageStepData D N α hα hv s (stageRec D N α hα hv s).1

/-- The `j`-th chosen piece for the `i`-th point of `layer α` (`α ≠ ⊥`). -/
def stageChoice (D : StageData E) (N : Point → ℕ → Set Point) (α : OmegaOne) (hα : α ≠ ⊥)
    (hv : ValidBelow D N α) (i j : ℕ) : Option (Point × ℕ) :=
  (stageRec D N α hα hv (Nat.pair i j + 1)).2

/-- The `j`-th piece set for the `i`-th point of `layer α` (`α ≠ ⊥`). -/
def stagePiece (D : StageData E) (N : Point → ℕ → Set Point) (α : OmegaOne) (hα : α ≠ ⊥)
    (hv : ValidBelow D N α) (i j : ℕ) : Set Point :=
  match stageChoice D N α hα hv i j with
  | none => ∅
  | some (a, ka) => N a ka

theorem stageRec_bound_ge (D : StageData E) (N : Point → ℕ → Set Point) (α : OmegaOne)
    (hα : α ≠ ⊥) (hv : ValidBelow D N α) (s : ℕ) :
    s ≤ (stageRec D N α hα hv s).1 := by
  cases s with
  | zero => exact le_rfl
  | succ s =>
    change s + 1 ≤ (stageStepData D N α hα hv s (stageRec D N α hα hv s).1).1
    unfold stageStepData
    dsimp only
    split_ifs
    · exact (le_max_left _ _).trans (le_max_right _ _)
    · exact le_max_right _ _

theorem stageRec_bound_strictMono (D : StageData E) (N : Point → ℕ → Set Point) (α : OmegaOne)
    (hα : α ≠ ⊥) (hv : ValidBelow D N α) :
    StrictMono (fun s ↦ (stageRec D N α hα hv s).1) := by
  refine strictMono_nat_of_lt_succ fun s ↦ ?_
  change (stageRec D N α hα hv s).1 <
    (stageStepData D N α hα hv s (stageRec D N α hα hv s).1).1
  unfold stageStepData
  dsimp only
  split_ifs
  · exact Nat.lt_of_succ_le (le_max_left _ _)
  · exact Nat.lt_of_succ_le (le_max_left _ _)

theorem stageStepData_spec (D : StageData E) (N : Point → ℕ → Set Point) (α : OmegaOne)
    (hα : α ≠ ⊥) (hv : ValidBelow D N α) (s : ℕ) :
    let ij := Nat.unpair s
    let z : Point := (layerEquiv α ij.1).val
    let γ : OmegaOne := (enumLe α (Nat.unpair ij.2).1).val
    let F : Set Point := closureBelow N α (D.guess γ)
    let res := stageRec D N α hα hv (s + 1)
    let prevB := (stageRec D N α hα hv s).1
    (∀ a ka, res.2 = some (a, ka) →
      a ∈ F ∧ a.level < α ∧
      Disjoint (N a ka) (exhaust N α hα prevB) ∧
      N a ka ⊆ exhaust N α hα res.1 ∧
      ∀ u ∈ N a ka, dist (D.proj u) (D.proj z) < 1 / (ij.2 + 1 : ℝ)) ∧
    (NonCompactNear D N α F (D.proj z) → ∃ a ka, res.2 = some (a, ka)) := by
  classical
  dsimp only [stageRec, stageStepData]
  set ij := Nat.unpair s
  set z : Point := (layerEquiv α ij.1).val
  set γ : OmegaOne := (enumLe α (Nat.unpair ij.2).1).val
  set F : Set Point := closureBelow N α (D.guess γ)
  set prevB := (stageRec D N α hα hv s).1
  split_ifs with hnc
  · set fin : Finset Point := (Finset.range prevB).image (fun r ↦ (enumBelow α hα r).val)
    have hfin : ∀ w ∈ fin, w.level < α := by
      intro w hw
      obtain ⟨r, _, rfl⟩ := Finset.mem_image.1 hw
      exact (enumBelow α hα r).property
    have hexA : ∃ a ∈ F, a ∉ exhaust N α hα prevB ∧
        dist (D.proj a) (D.proj z) < 1 / (ij.2 + 1 : ℝ) := by
      obtain ⟨a, haF, haNot, haDist⟩ := hnc fin ij.2 hfin
      refine ⟨a, haF, fun hmem ↦ haNot ?_, haDist⟩
      obtain ⟨r, hr, haN⟩ := mem_iUnion₂.1 hmem
      exact mem_iUnion₂.2 ⟨(enumBelow α hα r).val,
        Finset.mem_image.2 ⟨r, hr, rfl⟩, haN⟩
    set a := Classical.choose hexA
    have haSpec := Classical.choose_spec hexA
    have haLt : a.level < α := haSpec.1.1
    have hkaEx := exists_disjoint_exhaust_and_ball hα hv prevB ij.2 (D.proj z) haLt
      haSpec.2.1 haSpec.2.2
    set ka := Classical.choose hkaEx
    have hkaSpec := Classical.choose_spec hkaEx
    have hraEx := mem_exhaust_of_lt (N := N) hα haLt
    set ra := Classical.choose hraEx
    have hraSpec := Classical.choose_spec hraEx
    constructor
    · intro a' ka' hEq
      have hpair : (a, ka) = (a', ka') := Option.some.inj hEq
      cases hpair
      refine ⟨haSpec.1, haLt, hkaSpec.1, ?_, hkaSpec.2⟩
      exact (hv.anti a haLt (Nat.zero_le ka)).trans
        (hraSpec.trans (exhaust_mono ((le_max_right _ _).trans (le_max_right _ _))))
    · intro _
      exact ⟨a, ka, rfl⟩
  · constructor
    · intro a ka hEq; cases hEq
    · intro h; exact (hnc h).elim

/-- The stage-`α` neighbourhood definition for `p ∈ layer α`, normalized to depend only on `N` on
`below α`. -/
def stageNhd (D : StageData E) (N_raw : Point → ℕ → Set Point) (α : OmegaOne)
    (p : Point) (k : ℕ) : Set Point := by
  classical
  let N_lt := restrictBelow α N_raw
  exact if h : p.level = α then
    if hα : α ≠ ⊥ then
      if hv : ValidBelow D N_lt α then
        {p} ∪ ⋃ j ≥ k, stagePiece D N_lt α hα hv ((layerEquiv α).symm ⟨p, h⟩) j
      else {p}
    else {p}
  else {p}

/-- The well-founded recursion defining the basic neighbourhoods at each level `α`. -/
def layerNhd (D : StageData E) : OmegaOne → Point → ℕ → Set Point :=
  wellFounded_lt.fix fun α prev ↦
    let N_lt : Point → ℕ → Set Point := fun q k ↦
      if h : q.level < α then prev q.level h q k else {q}
    stageNhd D N_lt α

/-- The global basic neighbourhood `N D p k` of a point `p : Point` at radius index `k : ℕ`. -/
def N (D : StageData E) (p : Point) (k : ℕ) : Set Point :=
  layerNhd D p.level p k

theorem N_eq_stageNhd (D : StageData E) (p : Point) (k : ℕ) :
    N D p k = stageNhd D (N D) p.level p k := by
  have hfix : N D p k =
      stageNhd D (fun q m ↦ if q.level < p.level then N D q m else {q}) p.level p k := by
    unfold N
    conv_lhs => unfold layerNhd
    rw [WellFounded.fix_eq]
    rfl
  rw [hfix]
  unfold stageNhd
  have hres : restrictBelow p.level (fun q m ↦ if q.level < p.level then N D q m else {q}) =
      restrictBelow p.level (N D) :=
    restrictBelow_congr fun q hq m ↦ by simp [hq]
  rw [hres]

theorem stagePiece_disjoint {D : StageData E} {N_lt : Point → ℕ → Set Point} {α : OmegaOne}
    {hα : α ≠ ⊥} {hv : ValidBelow D N_lt α} {i₁ j₁ i₂ j₂ : ℕ}
    (hne : (i₁, j₁) ≠ (i₂, j₂)) :
    Disjoint (stagePiece D N_lt α hα hv i₁ j₁) (stagePiece D N_lt α hα hv i₂ j₂) := by
  have hsne : Nat.pair i₁ j₁ ≠ Nat.pair i₂ j₂ := fun h ↦ hne (by
    have := congrArg Nat.unpair h
    simpa [Nat.unpair_pair] using this)
  wlog hlt : Nat.pair i₁ j₁ < Nat.pair i₂ j₂ generalizing i₁ j₁ i₂ j₂
  · exact (this hne.symm hsne.symm (lt_of_le_of_ne (not_lt.1 hlt) hsne.symm)).symm
  let s₁ := Nat.pair i₁ j₁
  let s₂ := Nat.pair i₂ j₂
  unfold stagePiece stageChoice
  rcases h1 : (stageRec D N_lt α hα hv (s₁ + 1)).2 with _ | ⟨a₁, ka₁⟩
  · simp
  · rcases h2 : (stageRec D N_lt α hα hv (s₂ + 1)).2 with _ | ⟨a₂, ka₂⟩
    · simp
    · have hs1 := (stageStepData_spec D N_lt α hα hv s₁).1 a₁ ka₁ h1
      have hs2 := (stageStepData_spec D N_lt α hα hv s₂).1 a₂ ka₂ h2
      have hle : (stageRec D N_lt α hα hv (s₁ + 1)).1 ≤ (stageRec D N_lt α hα hv s₂).1 :=
        (stageRec_bound_strictMono D N_lt α hα hv).monotone (Nat.succ_le_of_lt hlt)
      exact hs2.2.2.1.symm.mono_left (hs1.2.2.2.1.trans (exhaust_mono hle))

private theorem validLe_step_closed_like (D : StageData E) (α : OmegaOne)
    (hv : ValidBelow D (N D) α) :
    ∀ p, p.level ≤ α → ∀ k, ∀ q, q.level ≤ α → q ∉ N D p k →
      ∃ m, Disjoint (N D q m) (N D p k) := by
  have hvR : ValidBelow D (restrictBelow α (N D)) α := validBelow_restrictBelow_iff.2 hv
  have hN_layer : ∀ (p : Point) (hp : p.level = α) (k : ℕ),
      N D p k = if hα : α ≠ ⊥ then
        {p} ∪ ⋃ j ≥ k, stagePiece D (restrictBelow α (N D)) α hα hvR
          ((layerEquiv α).symm ⟨p, hp⟩) j
      else {p} := by
    intro p hp k
    rw [N_eq_stageNhd]
    subst hp
    unfold stageNhd
    simp only [dite_true]
    split_ifs with hα
    · simp
    · rfl
  have hpiece_eq : ∀ (hα : α ≠ ⊥) i j,
      stagePiece D (restrictBelow α (N D)) α hα hvR i j =
        match stageChoice D (restrictBelow α (N D)) α hα hvR i j with
        | none => ∅
        | some (a, ka) => N D a ka := by
    intro hα i j
    unfold stagePiece
    rcases hc : stageChoice D (restrictBelow α (N D)) α hα hvR i j with _ | ⟨a, ka⟩
    · rfl
    · have hspec := (stageStepData_spec D (restrictBelow α (N D)) α hα hvR (Nat.pair i j)).1
        a ka hc
      exact restrictBelow_of_lt hspec.2.1 ka
  have hpiece_sub_below : ∀ (hα : α ≠ ⊥) i j,
      stagePiece D (restrictBelow α (N D)) α hα hvR i j ⊆ below α := by
    intro hα i j
    rw [hpiece_eq]
    rcases hc : stageChoice D (restrictBelow α (N D)) α hα hvR i j with _ | ⟨a, ka⟩
    · exact empty_subset _
    · have hspec := (stageStepData_spec D (restrictBelow α (N D)) α hα hvR (Nat.pair i j)).1
        a ka hc
      intro q hq
      rcases hv.sub_below a hspec.2.1 ka hq with hlt | rfl
      · exact lt_trans hlt hspec.2.1
      · exact hspec.2.1
  intro p hp k q hq hqn
  rcases lt_or_eq_of_le hp with hplt | hpeq <;> rcases lt_or_eq_of_le hq with hqlt | hqeq
  · exact hv.closed_like p hplt k q hqlt hqn
  · have hα : α ≠ ⊥ := ne_of_gt (bot_le.trans_lt hplt)
    obtain ⟨rp, hrp⟩ := mem_exhaust_of_lt (N := restrictBelow α (N D)) hα hplt
    have hNp_sub : N D p k ⊆ exhaust (restrictBelow α (N D)) α hα (rp + 1) := by
      have h1 : N D p k ⊆ N D p 0 := hv.anti p hplt (Nat.zero_le k)
      rw [← restrictBelow_of_lt (N := N D) hplt 0] at h1
      exact h1.trans hrp
    refine ⟨rp + 1, ?_⟩
    rw [hN_layer q hqeq (rp + 1), dite_eq_left_of_eq_true (eq_true hα)]
    rw [Set.disjoint_left]
    rintro u (rfl | hu) hup
    · exact hqn hup
    · obtain ⟨j, hj, huj⟩ := mem_iUnion₂.1 hu
      have hsge : rp + 1 ≤ (stageRec D (restrictBelow α (N D)) α hα hvR
          (Nat.pair ((layerEquiv α).symm ⟨q, hqeq⟩) j)).1 :=
        (hj.trans (Nat.right_le_pair _ j)).trans
          (stageRec_bound_ge D (restrictBelow α (N D)) α hα hvR _)
      unfold stagePiece at huj
      rcases hc : stageChoice D (restrictBelow α (N D)) α hα hvR
          ((layerEquiv α).symm ⟨q, hqeq⟩) j with _ | ⟨a, ka⟩
      · rw [hc] at huj; exact huj
      · rw [hc] at huj
        have hspec := (stageStepData_spec D (restrictBelow α (N D)) α hα hvR
          (Nat.pair ((layerEquiv α).symm ⟨q, hqeq⟩) j)).1 a ka hc
        exact Set.disjoint_left.1 hspec.2.2.1 huj (exhaust_mono hsge (hNp_sub hup))
  · have hα : α ≠ ⊥ := ne_of_gt (bot_le.trans_lt hqlt)
    obtain ⟨rq, hrq⟩ := mem_exhaust_of_lt (N := restrictBelow α (N D)) hα hqlt
    have hNq_sub : N D q 0 ⊆ exhaust (restrictBelow α (N D)) α hα (rq + 1) := by
      rw [← restrictBelow_of_lt (N := N D) hqlt 0]
      exact hrq
    have hfin : ∀ j : Fin (rq + 1), ∃ mj : ℕ,
        j.val ≥ k → Disjoint (N D q mj)
          (stagePiece D (restrictBelow α (N D)) α hα hvR
            ((layerEquiv α).symm ⟨p, hpeq⟩) j.val) := by
      intro j
      by_cases hjk : j.val ≥ k
      · rw [hpiece_eq]
        rcases hc : stageChoice D (restrictBelow α (N D)) α hα hvR
            ((layerEquiv α).symm ⟨p, hpeq⟩) j.val with _ | ⟨a, ka⟩
        · exact ⟨0, fun _ ↦ disjoint_empty _⟩
        · have hspec := (stageStepData_spec D (restrictBelow α (N D)) α hα hvR
            (Nat.pair ((layerEquiv α).symm ⟨p, hpeq⟩) j.val)).1 a ka hc
          have hq_not_a : q ∉ N D a ka := fun hmem ↦ by
            apply hqn
            rw [hN_layer p hpeq k, dite_eq_left_of_eq_true (eq_true hα)]
            refine Or.inr (mem_iUnion₂.2 ⟨j.val, hjk, ?_⟩)
            rw [hpiece_eq, hc]
            exact hmem
          obtain ⟨mj, hmj⟩ := hv.closed_like a hspec.2.1 ka q hqlt hq_not_a
          exact ⟨mj, fun _ ↦ hmj⟩
      · exact ⟨0, fun h ↦ (hjk h).elim⟩
    choose mj hmj using hfin
    let M : ℕ := Finset.univ.sup mj
    refine ⟨M, ?_⟩
    rw [hN_layer p hpeq k, dite_eq_left_of_eq_true (eq_true hα)]
    rw [Set.disjoint_left]
    rintro u huq (rfl | hup)
    · have hu_lt : u.level < α := by
        rcases hv.sub_below q hqlt M huq with hlt | rfl
        · exact lt_trans hlt hqlt
        · exact hqlt
      exact (ne_of_lt hu_lt) hpeq
    · obtain ⟨j, hjk, huj⟩ := mem_iUnion₂.1 hup
      by_cases hjlt : j < rq + 1
      · have hle : mj ⟨j, hjlt⟩ ≤ M :=
          Finset.le_sup (f := mj) (Finset.mem_univ (⟨j, hjlt⟩ : Fin (rq + 1)))
        exact Set.disjoint_left.1 (hmj ⟨j, hjlt⟩ hjk) (hv.anti q hqlt hle huq) huj
      · have hjge : rq + 1 ≤ j := not_lt.1 hjlt
        have hsge : rq + 1 ≤ (stageRec D (restrictBelow α (N D)) α hα hvR
            (Nat.pair ((layerEquiv α).symm ⟨p, hpeq⟩) j)).1 :=
          (hjge.trans (Nat.right_le_pair _ j)).trans
            (stageRec_bound_ge D (restrictBelow α (N D)) α hα hvR _)
        unfold stagePiece at huj
        rcases hc : stageChoice D (restrictBelow α (N D)) α hα hvR
            ((layerEquiv α).symm ⟨p, hpeq⟩) j with _ | ⟨a, ka⟩
        · rw [hc] at huj; exact huj
        · rw [hc] at huj
          have hspec := (stageStepData_spec D (restrictBelow α (N D)) α hα hvR
            (Nat.pair ((layerEquiv α).symm ⟨p, hpeq⟩) j)).1 a ka hc
          exact Set.disjoint_left.1 hspec.2.2.1 huj
            (exhaust_mono hsge (hNq_sub (hv.anti q hqlt (Nat.zero_le M) huq)))
  · have hqp : q ≠ p := fun h ↦ by
      apply hqn
      rw [h, hN_layer p hpeq k]
      split_ifs
      · exact Or.inl rfl
      · exact rfl
    refine ⟨0, ?_⟩
    rw [hN_layer q hqeq 0, hN_layer p hpeq k]
    split_ifs with hα
    · rw [Set.disjoint_left]
      rintro u (rfl | huq) (rfl | hup)
      · exact hqp rfl
      · obtain ⟨j, _, huj⟩ := mem_iUnion₂.1 hup
        exact (ne_of_lt (hpiece_sub_below hα _ j huj)) hqeq
      · obtain ⟨j, _, huj⟩ := mem_iUnion₂.1 huq
        exact (ne_of_lt (hpiece_sub_below hα _ j huj)) hpeq
      · obtain ⟨j₁, _, huj₁⟩ := mem_iUnion₂.1 huq
        obtain ⟨j₂, _, huj₂⟩ := mem_iUnion₂.1 hup
        have hine : (layerEquiv α).symm ⟨q, hqeq⟩ ≠ (layerEquiv α).symm ⟨p, hpeq⟩ := by
          intro h
          have := (layerEquiv α).symm.injective h
          exact hqp (congrArg Subtype.val this)
        exact Set.disjoint_left.1
          (stagePiece_disjoint (i₁ := (layerEquiv α).symm ⟨q, hqeq⟩) (j₁ := j₁)
            (i₂ := (layerEquiv α).symm ⟨p, hpeq⟩) (j₂ := j₂)
            (fun h ↦ hine (congrArg Prod.fst h)))
          huj₁ huj₂
    · exact disjoint_singleton.2 hqp

/-- All six neighbourhood invariants hold at every ordinal level `α`. -/
theorem validLe_all (D : StageData E) (α : OmegaOne) : ValidLe D (N D) α := by
  refine wellFounded_lt.induction α fun α ih ↦ ?_
  have hv : ValidBelow D (N D) α := validBelow_of_forall_validLe ih
  have hvR : ValidBelow D (restrictBelow α (N D)) α := validBelow_restrictBelow_iff.2 hv
  have hN_layer : ∀ (p : Point) (hp : p.level = α) (k : ℕ),
      N D p k = if hα : α ≠ ⊥ then
        {p} ∪ ⋃ j ≥ k, stagePiece D (restrictBelow α (N D)) α hα hvR
          ((layerEquiv α).symm ⟨p, hp⟩) j
      else {p} := by
    intro p hp k
    rw [N_eq_stageNhd]
    subst hp
    unfold stageNhd
    simp only [dite_true]
    split_ifs with hα
    · simp
    · rfl
  have hpiece_eq : ∀ (hα : α ≠ ⊥) i j,
      stagePiece D (restrictBelow α (N D)) α hα hvR i j =
        match stageChoice D (restrictBelow α (N D)) α hα hvR i j with
        | none => ∅
        | some (a, ka) => N D a ka := by
    intro hα i j
    unfold stagePiece
    rcases hc : stageChoice D (restrictBelow α (N D)) α hα hvR i j with _ | ⟨a, ka⟩
    · rfl
    · have hspec := (stageStepData_spec D (restrictBelow α (N D)) α hα hvR (Nat.pair i j)).1
        a ka hc
      exact restrictBelow_of_lt hspec.2.1 ka
  have hpiece_sub_below : ∀ (hα : α ≠ ⊥) i j,
      stagePiece D (restrictBelow α (N D)) α hα hvR i j ⊆ below α := by
    intro hα i j
    rw [hpiece_eq]
    rcases hc : stageChoice D (restrictBelow α (N D)) α hα hvR i j with _ | ⟨a, ka⟩
    · exact empty_subset _
    · have hspec := (stageStepData_spec D (restrictBelow α (N D)) α hα hvR (Nat.pair i j)).1
        a ka hc
      intro q hq
      rcases hv.sub_below a hspec.2.1 ka hq with hlt | rfl
      · exact lt_trans hlt hspec.2.1
      · exact hspec.2.1
  refine ⟨?_, ?_, ?_, ?_, ?_, validLe_step_closed_like D α hv⟩
  · -- mem
    intro p hp k
    rcases lt_or_eq_of_le hp with hlt | heq
    · exact hv.mem p hlt k
    · rw [hN_layer p heq k]
      split_ifs
      · exact Or.inl rfl
      · exact rfl
  · -- anti
    intro p hp k k' hkk'
    rcases lt_or_eq_of_le hp with hlt | heq
    · exact hv.anti p hlt hkk'
    · rw [hN_layer p heq k, hN_layer p heq k']
      split_ifs
      · exact union_subset_union_right _
          (iUnion₂_subset fun j hj ↦ subset_iUnion₂_of_subset j (hkk'.trans hj) Subset.rfl)
      · exact Subset.rfl
  · -- sub_below
    intro p hp k
    rcases lt_or_eq_of_le hp with hlt | heq
    · exact hv.sub_below p hlt k
    · rw [hN_layer p heq k]
      split_ifs with hα
      · rw [heq]
        rintro q (rfl | hq)
        · exact Or.inr rfl
        · obtain ⟨j, _, hqj⟩ := mem_iUnion₂.1 hq
          exact Or.inl (hpiece_sub_below hα _ j hqj)
      · exact subset_union_right
  · -- proj_ball
    intro p hp k q hq
    rcases lt_or_eq_of_le hp with hlt | heq
    · exact hv.proj_ball p hlt k q hq
    · rw [hN_layer p heq k] at hq
      split_ifs at hq with hα
      · rcases hq with rfl | hq
        · simp only [dist_self]; positivity
        · obtain ⟨j, hj, hqj⟩ := mem_iUnion₂.1 hq
          rw [hpiece_eq] at hqj
          rcases hc : stageChoice D (restrictBelow α (N D)) α hα hvR
              ((layerEquiv α).symm ⟨p, heq⟩) j with _ | ⟨a, ka⟩
          · rw [hc] at hqj; exact hqj.elim
          · rw [hc] at hqj
            have hspec := (stageStepData_spec D (restrictBelow α (N D)) α hα hvR
              (Nat.pair ((layerEquiv α).symm ⟨p, heq⟩) j)).1 a ka hc
            have hunp : Nat.unpair (Nat.pair ((layerEquiv α).symm ⟨p, heq⟩) j) =
                ((layerEquiv α).symm ⟨p, heq⟩, j) := Nat.unpair_pair _ _
            have hz : (layerEquiv α (Nat.unpair
                (Nat.pair ((layerEquiv α).symm ⟨p, heq⟩) j)).1).val = p := by
              rw [hunp]
              simp
            have hlt1 : dist (D.proj q) (D.proj p) < 1 / (j + 1 : ℝ) := by
              have h := hspec.2.2.2.2 q (by rw [restrictBelow_of_lt hspec.2.1 ka]; exact hqj)
              rwa [hz, hunp] at h
            have hle : (1 : ℝ) / (j + 1 : ℝ) ≤ 1 / (k + 1 : ℝ) := by
              apply one_div_le_one_div_of_le (by positivity)
              exact_mod_cast Nat.add_le_add_right hj 1
            exact lt_of_lt_of_le hlt1 hle
      · rcases hq with rfl
        simp only [dist_self]; positivity
  · -- open_like
    intro p hp k q hq
    rcases lt_or_eq_of_le hp with hlt | heq
    · exact hv.open_like p hlt k q hq
    · rw [hN_layer p heq k] at hq ⊢
      split_ifs at hq ⊢ with hα
      · rcases hq with hqp | hq
        · rw [mem_singleton_iff.1 hqp]
          refine ⟨k, ?_⟩
          rw [hN_layer p heq k]
          simp [hα]
        · obtain ⟨j, hj, hqj⟩ := mem_iUnion₂.1 hq
          rw [hpiece_eq] at hqj
          rcases hc : stageChoice D (restrictBelow α (N D)) α hα hvR
              ((layerEquiv α).symm ⟨p, heq⟩) j with _ | ⟨a, ka⟩
          · rw [hc] at hqj; exact hqj.elim
          · rw [hc] at hqj
            have hspec := (stageStepData_spec D (restrictBelow α (N D)) α hα hvR
              (Nat.pair ((layerEquiv α).symm ⟨p, heq⟩) j)).1 a ka hc
            obtain ⟨m, hm⟩ := hv.open_like a hspec.2.1 ka q hqj
            refine ⟨m, hm.trans fun u hu ↦ Or.inr (mem_iUnion₂.2 ⟨j, hj, ?_⟩)⟩
            rw [hpiece_eq, hc]
            exact hu
      · rw [mem_singleton_iff.1 hq]
        refine ⟨k, ?_⟩
        rw [hN_layer p heq k]
        simp [hα]

/-! ### Global topology and local properties -/

theorem validBelow_all (D : StageData E) (α : OmegaOne) : ValidBelow D (N D) α :=
  validBelow_of_forall_validLe fun β _ ↦ validLe_all D β

theorem mem_N (D : StageData E) (p : Point) (k : ℕ) : p ∈ N D p k :=
  (validLe_all D p.level).mem p le_rfl k

theorem anti_N (D : StageData E) (p : Point) {k k' : ℕ} (h : k ≤ k') :
    N D p k' ⊆ N D p k :=
  (validLe_all D p.level).anti p le_rfl h

theorem sub_below_N (D : StageData E) (p : Point) (k : ℕ) :
    N D p k ⊆ below p.level ∪ {p} :=
  (validLe_all D p.level).sub_below p le_rfl k

theorem proj_ball_N (D : StageData E) (p : Point) (k : ℕ) {q : Point} (hq : q ∈ N D p k) :
    dist (D.proj q) (D.proj p) < 1 / (k + 1 : ℝ) :=
  (validLe_all D p.level).proj_ball p le_rfl k q hq

theorem open_like_N (D : StageData E) (p : Point) (k : ℕ) {q : Point} (hq : q ∈ N D p k) :
    ∃ m : ℕ, N D q m ⊆ N D p k :=
  (validLe_all D p.level).open_like p le_rfl k q hq

theorem closed_like_N (D : StageData E) (p : Point) (k : ℕ) {q : Point} (hq : q ∉ N D p k) :
    ∃ m : ℕ, Disjoint (N D q m) (N D p k) :=
  (validLe_all D (max p.level q.level)).closed_like p (le_max_left _ _) k q
    (le_max_right _ _) hq

/-- The ordinal-layer space associated to a metric projection and a list of subsets. -/
def SpaceOf (_D : StageData E) : Type := Point

/-- The `k`-th basic neighbourhood of `p` viewed as a subset of `SpaceOf D`. -/
def nhdSet (D : StageData E) (p : SpaceOf D) (k : ℕ) : Set (SpaceOf D) := N D p k

/-- The projection from the refined space to its metric target. -/
def projOf (D : StageData E) (p : SpaceOf D) : E := D.proj p

/-- The open initial segment `below α` viewed as a subset of `SpaceOf D`. -/
def belowOf (D : StageData E) (α : OmegaOne) : Set (SpaceOf D) := below α

/-- The topology on `SpaceOf D`, generated by the neighbourhood bases `nhdSet D p k`. -/
instance instTopologicalSpaceSpaceOf (D : StageData E) : TopologicalSpace (SpaceOf D) where
  IsOpen s := ∀ p ∈ s, ∃ k : ℕ, nhdSet D p k ⊆ s
  isOpen_univ := fun _ _ ↦ ⟨0, subset_univ _⟩
  isOpen_inter s t hs ht := fun p ⟨hps, hpt⟩ ↦ by
    obtain ⟨k₁, hk₁⟩ := hs p hps
    obtain ⟨k₂, hk₂⟩ := ht p hpt
    exact ⟨max k₁ k₂, fun q hq ↦
      ⟨hk₁ (anti_N D p (le_max_left _ _) hq), hk₂ (anti_N D p (le_max_right _ _) hq)⟩⟩
  isOpen_sUnion S hS := fun p ⟨s, hsS, hps⟩ ↦ by
    obtain ⟨k, hk⟩ := hS s hsS p hps
    exact ⟨k, hk.trans (subset_sUnion_of_mem hsS)⟩

theorem isOpen_nhdSet (D : StageData E) (p : SpaceOf D) (k : ℕ) :
    IsOpen (nhdSet D p k) :=
  fun _ hq ↦ open_like_N D p k hq

theorem isClosed_nhdSet (D : StageData E) (p : SpaceOf D) (k : ℕ) :
    IsClosed (nhdSet D p k) := by
  rw [← isOpen_compl_iff]
  intro q hq
  obtain ⟨m, hm⟩ := closed_like_N D p k hq
  exact ⟨m, hm.subset_compl_right⟩

theorem isClopen_nhdSet (D : StageData E) (p : SpaceOf D) (k : ℕ) :
    IsClopen (nhdSet D p k) :=
  ⟨isClosed_nhdSet D p k, isOpen_nhdSet D p k⟩

theorem nhds_hasBasis_nhdSet (D : StageData E) (p : SpaceOf D) :
    (𝓝 p).HasBasis (fun _ : ℕ ↦ True) (fun k ↦ nhdSet D p k) := by
  refine ⟨fun s ↦ ⟨fun hs ↦ ?_, fun ⟨k, _, hks⟩ ↦ ?_⟩⟩
  · obtain ⟨U, hUs, hUo, hpU⟩ := mem_nhds_iff.1 hs
    obtain ⟨k, hk⟩ := hUo p hpU
    exact ⟨k, trivial, hk.trans hUs⟩
  · exact Filter.mem_of_superset ((isOpen_nhdSet D p k).mem_nhds (mem_N D p k)) hks

theorem isOpen_belowOf (D : StageData E) (α : OmegaOne) :
    IsOpen (belowOf D α) := by
  intro p hp
  have hp' : Point.level p < α := hp
  refine ⟨0, (sub_below_N D p 0).trans ?_⟩
  rintro q (hlt | rfl)
  · exact lt_trans (show Point.level q < Point.level p from hlt) hp'
  · exact hp'

theorem continuous_projOf (D : StageData E) : Continuous (projOf D) := by
  rw [continuous_iff_continuousAt]
  intro p
  rw [Metric.continuousAt_iff']
  intro ε hε
  obtain ⟨k, hk⟩ := exists_nat_one_div_lt hε
  refine Filter.mem_of_superset ((isOpen_nhdSet D p k).mem_nhds (mem_N D p k)) fun q hq ↦ ?_
  exact lt_trans (proj_ball_N D p k hq) hk

theorem isCompact_nhdSet (D : StageData E) (p : SpaceOf D) (k : ℕ) :
    IsCompact (nhdSet D p k) := by
  let P : OmegaOne → Prop := fun α ↦
    ∀ (p : Point), p.level = α → ∀ k : ℕ, IsCompact (nhdSet D p k)
  suffices h : ∀ α, P α from h (Point.level p) p rfl k
  intro α
  refine wellFounded_lt.induction α fun α ih ↦ ?_
  intro p hp k
  have hdef : nhdSet D p k = stageNhd D (N D) p.level p k := N_eq_stageNhd D p k
  rw [hdef]
  subst hp
  unfold stageNhd
  simp only [dite_true]
  split_ifs with hα hvR
  · refine isCompact_iff_finite_subcover.2 fun U hUo hcov ↦ ?_
    have hpU : (p : SpaceOf D) ∈ ⋃ i, U i := hcov (Or.inl rfl)
    obtain ⟨i₀, hi₀⟩ := mem_iUnion.1 hpU
    obtain ⟨m, hm⟩ := hUo i₀ p hi₀
    have hNm : nhdSet D p m ⊆ U i₀ := hm
    have hN_eq : ∀ r, (nhdSet D p r : Set (SpaceOf D)) =
        {(p : SpaceOf D)} ∪ ⋃ j ≥ r,
          (stagePiece D (restrictBelow p.level (N D)) p.level hα hvR
            ((layerEquiv p.level).symm ⟨p, rfl⟩) j : Set (SpaceOf D)) := fun r ↦ by
      have h1 := N_eq_stageNhd D p r
      unfold stageNhd at h1
      rw [dite_eq_left_of_eq_true (eq_true rfl), dite_eq_left_of_eq_true (eq_true hα),
        dite_eq_left_of_eq_true (eq_true hvR)] at h1
      exact h1
    let piece (j : ℕ) : Set (SpaceOf D) :=
      stagePiece D (restrictBelow p.level (N D)) p.level hα hvR
        ((layerEquiv p.level).symm ⟨p, rfl⟩) j
    have hcomp_piece : ∀ j : ℕ, IsCompact (piece j) := fun j ↦ by
      dsimp only [piece, stagePiece]
      rcases hc : stageChoice D (restrictBelow p.level (N D)) p.level hα hvR
          ((layerEquiv p.level).symm ⟨p, rfl⟩) j with _ | ⟨a, ka⟩
      · exact isCompact_empty
      · have hspec := (stageStepData_spec D (restrictBelow p.level (N D)) p.level
          hα hvR (Nat.pair ((layerEquiv p.level).symm ⟨p, rfl⟩) j)).1 a ka hc
        have hEq : (restrictBelow p.level (N D) a ka : Set (SpaceOf D)) = nhdSet D a ka :=
          restrictBelow_of_lt hspec.2.1 ka
        dsimp only
        rw [hEq]
        exact ih a.level hspec.2.1 a rfl ka
    have hfin_union : IsCompact (⋃ j ∈ Finset.Ico k (max k m), piece j) :=
      (Finset.finite_toSet _).isCompact_biUnion fun j _ ↦ hcomp_piece j
    have hsub_cov : (⋃ j ∈ Finset.Ico k (max k m), piece j) ⊆ ⋃ i, U i := by
      intro q hq
      obtain ⟨j, hj, hqj⟩ := mem_iUnion₂.1 hq
      exact hcov (Or.inr (mem_iUnion₂.2 ⟨j, (Finset.mem_Ico.1 hj).1, hqj⟩))
    obtain ⟨t, ht⟩ := isCompact_iff_finite_subcover.1 hfin_union U hUo hsub_cov
    classical
    refine ⟨insert i₀ t, ?_⟩
    rintro q (rfl | hq)
    · exact mem_iUnion₂.2 ⟨i₀, Finset.mem_insert_self i₀ t, hi₀⟩
    · obtain ⟨j, hjk, hqj⟩ := mem_iUnion₂.1 hq
      by_cases hjm : j < max k m
      · have hqU : q ∈ ⋃ i ∈ t, U i :=
          ht (mem_iUnion₂.2 ⟨j, Finset.mem_Ico.2 ⟨hjk, hjm⟩, hqj⟩)
        obtain ⟨i, hit, hqi⟩ := mem_iUnion₂.1 hqU
        exact mem_iUnion₂.2 ⟨i, Finset.mem_insert_of_mem hit, hqi⟩
      · have hmj : m ≤ j := (le_max_right k m).trans (not_lt.1 hjm)
        have hqNm : q ∈ nhdSet D p m := by
          rw [hN_eq m]
          exact Or.inr (mem_iUnion₂.2 ⟨j, hmj, hqj⟩)
        exact mem_iUnion₂.2 ⟨i₀, Finset.mem_insert_self i₀ t, hNm hqNm⟩
  · exact isCompact_singleton
  · exact isCompact_singleton

/-- `SpaceOf D` is Hausdorff. -/
instance instT2SpaceSpaceOf (D : StageData E) : T2Space (SpaceOf D) := by
  refine ⟨fun p q hpq ↦ ?_⟩
  have hnot : q ∉ nhdSet D p 0 ∨ p ∉ nhdSet D q 0 := by
    by_contra h
    push Not at h
    rcases sub_below_N D p 0 h.1 with hlt1 | hEq1
    · rcases sub_below_N D q 0 h.2 with hlt2 | hEq2
      · exact lt_asymm (show Point.level q < Point.level p from hlt1)
          (show Point.level p < Point.level q from hlt2)
      · exact hpq (mem_singleton_iff.1 hEq2)
    · exact hpq (mem_singleton_iff.1 hEq1).symm
  rcases hnot with hq | hp
  · obtain ⟨m, hm⟩ := closed_like_N D p 0 hq
    exact ⟨nhdSet D p 0, nhdSet D q m, isOpen_nhdSet D p 0, isOpen_nhdSet D q m,
      mem_N D p 0, mem_N D q m, hm.symm⟩
  · obtain ⟨m, hm⟩ := closed_like_N D q 0 hp
    exact ⟨nhdSet D p m, nhdSet D q 0, isOpen_nhdSet D p m, isOpen_nhdSet D q 0,
      mem_N D p m, mem_N D q 0, hm⟩

/-- `SpaceOf D` is zero-dimensional. -/
instance instZeroDimensionalSpaceSpaceOf (D : StageData E) : ZeroDimensionalSpace (SpaceOf D) := by
  rw [zeroDimensionalSpace_iff_nhds_hasBasis_isClopen]
  intro p
  refine ⟨fun s ↦ ⟨fun hs ↦ ?_, fun ⟨W, ⟨hWclop, hpW⟩, hWs⟩ ↦
    Filter.mem_of_superset (hWclop.isOpen.mem_nhds hpW) hWs⟩⟩
  obtain ⟨k, _, hk⟩ := (nhds_hasBasis_nhdSet D p).mem_iff.1 hs
  exact ⟨nhdSet D p k, ⟨isClopen_nhdSet D p k, mem_N D p k⟩, hk⟩

/-- `SpaceOf D` is scattered. -/
instance instScatteredSpaceSpaceOf (D : StageData E) : ScatteredSpace (SpaceOf D) := by
  refine scatteredSpace_iff_exists_isolated.2 fun S hS ↦ ?_
  obtain ⟨_, ⟨p, hpS, rfl⟩, hmin⟩ := wellFounded_lt.has_min (Point.level '' S) (hS.image _)
  refine ⟨p, hpS, nhdSet D p 0, (isOpen_nhdSet D p 0).mem_nhds (mem_N D p 0), ?_⟩
  rintro q ⟨hqN, hqS⟩
  rcases sub_below_N D p 0 hqN with hlt | rfl
  · exact (hmin (Point.level q) ⟨q, hqS, rfl⟩ hlt).elim
  · rfl

/-- The closure-hitting lemma: at stage `α ≠ ⊥`, if `closureBelow (N D) α (D.guess γ)` is
non-compact near `D.proj p` for `p ∈ layer α` and `γ ≤ α`, then every basic neighbourhood
`N D p k` meets `closureBelow (N D) α (D.guess γ)`. -/
theorem hits_closureBelow (D : StageData E) {α γ : OmegaOne} (hα : α ≠ ⊥) (hγα : γ ≤ α)
    {p : Point} (hp : p.level = α)
    (hnc : NonCompactNear D (N D) α (closureBelow (N D) α (D.guess γ)) (D.proj p))
    (k : ℕ) : (N D p k ∩ closureBelow (N D) α (D.guess γ)).Nonempty := by
  have hv : ValidBelow D (N D) α := validBelow_all D α
  have hvR : ValidBelow D (restrictBelow α (N D)) α := validBelow_restrictBelow_iff.2 hv
  obtain ⟨qIdx, hqIdx⟩ := enumLe_surjective α ⟨γ, hγα⟩
  let j : ℕ := Nat.pair qIdx k
  have hkj : k ≤ j := Nat.right_le_pair qIdx k
  let i : ℕ := (layerEquiv α).symm ⟨p, hp⟩
  let s : ℕ := Nat.pair i j
  have hcl_eq : closureBelow (restrictBelow α (N D)) α (D.guess γ) =
      closureBelow (N D) α (D.guess γ) := by
    ext w
    simp only [closureBelow, mem_ofPred_eq, below]
    refine and_congr_right fun hw ↦ forall_congr' fun m ↦ ?_
    rw [restrictBelow_of_lt hw m]
  have hncR : NonCompactNear D (restrictBelow α (N D)) α
      (closureBelow (restrictBelow α (N D)) α (D.guess γ)) (D.proj p) := by
    rw [hcl_eq]
    intro fin m hfin
    obtain ⟨a, haF, haNot, haDist⟩ := hnc fin m hfin
    refine ⟨a, haF, fun hmem ↦ haNot ?_, haDist⟩
    obtain ⟨w, hw, haw⟩ := mem_iUnion₂.1 hmem
    rw [restrictBelow_of_lt (hfin w hw) 0] at haw
    exact mem_iUnion₂.2 ⟨w, hw, haw⟩
  have hspec := stageStepData_spec D (restrictBelow α (N D)) α hα hvR s
  have hunp_s : Nat.unpair s = (i, j) := Nat.unpair_pair i j
  have hunp_j : Nat.unpair j = (qIdx, k) := Nat.unpair_pair qIdx k
  have hz : (layerEquiv α (Nat.unpair s).1).val = p := by
    rw [hunp_s]; simp [i]
  have hγeq : (enumLe α (Nat.unpair (Nat.unpair s).2).1).val = γ := by
    rw [hunp_s, hunp_j, hqIdx]
  have hnc' : NonCompactNear D (restrictBelow α (N D)) α
      (closureBelow (restrictBelow α (N D)) α
        (D.guess (enumLe α (Nat.unpair (Nat.unpair s).2).1).val))
      (D.proj (layerEquiv α (Nat.unpair s).1).val) := by
    rwa [hz, hγeq]
  obtain ⟨a, ka, hc⟩ := hspec.2 hnc'
  have haSpec := hspec.1 a ka hc
  have haF : a ∈ closureBelow (N D) α (D.guess γ) := by
    have := haSpec.1
    rw [hγeq, hcl_eq] at this
    exact this
  refine ⟨a, ?_, haF⟩
  rw [N_eq_stageNhd]
  subst hp
  unfold stageNhd
  rw [dite_eq_left_of_eq_true (eq_true rfl), dite_eq_left_of_eq_true (eq_true hα),
    dite_eq_left_of_eq_true (eq_true hvR)]
  refine Or.inr (mem_iUnion₂.2 ⟨j, hkj, ?_⟩)
  unfold stagePiece stageChoice
  change a ∈ match (stageRec D (restrictBelow p.level (N D)) p.level hα hvR (s + 1)).2 with
    | none => ∅
    | some (a', ka') => restrictBelow p.level (N D) a' ka'
  rw [hc]
  dsimp only
  rw [restrictBelow_of_lt haSpec.2.1 ka]
  exact mem_N D a ka

end TopologyByExample.CHScattered

end

end _Consolidated_015

-- Source: TopologyByExample.Theorems.SelectionDiagram
section _Consolidated_016

/-!
# The bounding and dominating nodes of the selection diagram

The gamma and finite-selection implications identify every bounding-number
and dominating-number critical cardinal in the open-cover diagram. The
minimum is taken over actual subsets of the reals, and its upper witnesses
come from the constructed real copies of extremal Baire-space families.
The pseudointersection and meagre-covering nodes are separate results.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Cardinal Topology

namespace TopologyByExample.SelectionPrinciples

open CardinalCharacteristics

/-- The least size of a real subset failing a specified property. -/
def criticalRealCardinal (P : Set ℝ → Prop) : Cardinal :=
  sInf {κ | ∃ S : Set ℝ, ¬P S ∧ #S = κ}

/-- A lower bound and an actual extremal real witness identify the critical cardinal. -/
theorem criticalRealCardinal_eq {P : Set ℝ → Prop} {κ : Cardinal}
    (hlower : ∀ S : Set ℝ, #S < κ → P S) (hupper : ∃ S : Set ℝ, #S = κ ∧ ¬P S) :
    criticalRealCardinal P = κ := by
  unfold criticalRealCardinal
  obtain ⟨S, hcard, hS⟩ := hupper
  apply le_antisymm
  · exact csInf_le' ⟨S, hS, hcard⟩
  · apply (le_csInf_iff_of_wellFoundedLT
      (s := {μ | ∃ T : Set ℝ, ¬P T ∧ #T = μ}) ⟨_, S, hS, hcard⟩).mpr
    rintro μ ⟨T, hT, rfl⟩
    exact le_of_not_gt fun hlt ↦ hT (hlower T hlt)

/-- Properties containing all small real sets and implying Menger have critical cardinal d. -/
theorem criticalRealCardinal_eq_dominatingNumber {P : Set ℝ → Prop}
    (hlower : ∀ S : Set ℝ, #S < dominatingNumber → P S) (hupper : ∀ S, P S → Menger S) :
    criticalRealCardinal P = dominatingNumber := by
  apply criticalRealCardinal_eq hlower
  obtain ⟨S, hc, hS⟩ := exists_real_not_menger_cardinal_eq
  exact ⟨S, hc, fun h ↦ hS (hupper S h)⟩

/-- Properties containing all small real sets and implying Hurewicz have critical cardinal b. -/
theorem criticalRealCardinal_eq_boundingNumber {P : Set ℝ → Prop}
    (hlower : ∀ S : Set ℝ, #S < boundingNumber → P S) (hupper : ∀ S, P S → Hurewicz S) :
    criticalRealCardinal P = boundingNumber := by
  apply criticalRealCardinal_eq hlower
  obtain ⟨S, hc, hS⟩ := exists_real_not_hurewicz_cardinal_eq
  exact ⟨S, hc, fun h ↦ hS (hupper S h)⟩

/-- The critical cardinal for single gamma-to-gamma selection is b. -/
theorem critical_sOne_gamma_gamma :
    criticalRealCardinal (fun S ↦ SOne (gammaCovers S) (gammaCovers S)) = boundingNumber :=
  criticalRealCardinal_eq_boundingNumber
    (fun _ h ↦ sOne_gamma_gamma_of_cardinal_lt_boundingNumber h)
    (fun _ h ↦ hurewicz_of_sOne_gamma_gamma h)

/-- The critical cardinal for single gamma-to-open selection is d. -/
theorem critical_sOne_gamma_open :
    criticalRealCardinal (fun S ↦ SOne (gammaCovers S) (openCovers S)) = dominatingNumber :=
  criticalRealCardinal_eq_dominatingNumber
    (fun _ h ↦ sOne_gamma_open_of_cardinal_lt_dominatingNumber h)
    (fun _ h ↦ menger_of_sOne_gamma_open h)

/-- The critical cardinal for single gamma-to-omega selection is d. -/
theorem critical_sOne_gamma_omega :
    criticalRealCardinal (fun S ↦ SOne (gammaCovers S) (omegaCovers S)) = dominatingNumber :=
  criticalRealCardinal_eq_dominatingNumber
    (fun _ h ↦ sOne_gamma_omega_of_cardinal_lt_dominatingNumber h)
    (fun _ h ↦ menger_of_sOne_gamma_open (h.mono subset_rfl omegaCovers_subset_openCovers))

/-- The critical cardinal for finite gamma-to-omega selection is d. -/
theorem critical_sFinite_gamma_omega :
    criticalRealCardinal (fun S ↦ SFinite (gammaCovers S) (omegaCovers S)) = dominatingNumber :=
  criticalRealCardinal_eq_dominatingNumber
    (fun _ h ↦ (sOne_gamma_omega_of_cardinal_lt_dominatingNumber h).sFinite)
    (fun _ h ↦ menger_of_sFinite_gamma_omega h)

/-- The critical cardinal for finite omega-to-omega selection is d. -/
theorem critical_sFinite_omega_omega :
    criticalRealCardinal (fun S ↦ SFinite (omegaCovers S) (omegaCovers S)) = dominatingNumber :=
  criticalRealCardinal_eq_dominatingNumber
    (fun _ h ↦ sFinite_omega_omega_of_cardinal_lt_dominatingNumber h)
    (fun _ h ↦ menger_of_sFinite_omega_omega h)

/-- The critical cardinal for finite-union open-to-omega selection is d. -/
theorem critical_uFinite_open_omega :
    criticalRealCardinal (fun S ↦ UFinite (openCovers S) (omegaCovers S)) = dominatingNumber :=
  criticalRealCardinal_eq_dominatingNumber
    (fun _ h ↦ uFinite_open_of_sOne_gamma (sOne_gamma_omega_of_cardinal_lt_dominatingNumber h))
    (fun _ h ↦ menger_of_uFinite_open_omega h)

/-- On Lindelöf spaces, the Gerlits–Nagy property implies Hurewicz selection. -/
theorem GerlitsNagy.hurewicz {X : Type} [TopologicalSpace X] [LindelofSpace X]
    (h : GerlitsNagy X) : Hurewicz X := hurewicz_of_sOne_gamma_gamma h.sOne_gamma_gamma

/-- Hurewicz selection also gives finite-union open-to-omega selection. -/
theorem Hurewicz.uFinite_open_omega {X : Type*} [TopologicalSpace X] (h : Hurewicz X) :
    UFinite (openCovers X) (omegaCovers X) :=
  h.mono subset_rfl gammaCovers_subset_omegaCovers

/-- Rothberger selection restricts to single gamma-to-open selection. -/
theorem Rothberger.sOne_gamma_open {X : Type*} [TopologicalSpace X] (h : Rothberger X) :
    SOne (gammaCovers X) (openCovers X) :=
  h.mono (fun _ h ↦ h.1) subset_rfl

end TopologyByExample.SelectionPrinciples

end

end _Consolidated_016

-- Source: TopologyByExample.Theorems.SelectionTransfers
section _Consolidated_017

/-!
# Selection properties under continuous surjections

Single gamma-to-open selection passes to continuous surjective images.
Distinct enumerated target covers have proper point-cofinite pullbacks, so
the family conventions and possible repeated selections remain explicit.
The bounded-image characterizations also transfer Menger and Hurewicz
selection to zero-dimensional Lindelof images.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology

namespace TopologyByExample.SelectionPrinciples

variable {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y]

/-- Single gamma-to-open selections pass through continuous surjections. -/
theorem sOne_gamma_open_of_continuous_surjective (f : X → Y) (hf : Continuous f)
    (hs : Function.Surjective f) (hX : SOne (gammaCovers X) (openCovers X)) :
    SOne (gammaCovers Y) (openCovers Y) := by
  classical
  intro 𝒰 h𝒰
  choose V hV hi using fun n ↦ (h𝒰 n).2.exists_injective_sequence
  let W (n k : ℕ) := f ⁻¹' V n k
  have hproper (n k : ℕ) : W n k ≠ Set.univ := by
    intro he
    have hfull : V n k = Set.univ := by
      apply Set.eq_univ_of_forall
      intro y
      obtain ⟨x, rfl⟩ := hs y
      exact (he.symm ▸ mem_univ x : x ∈ W n k)
    exact (h𝒰 n).1.not_univ (hfull ▸ hV n k)
  have hW (n : ℕ) : range (W n) ∈ gammaCovers X := by
    have hγ := isGammaCover_range_of_eventually (W n) (hproper n) fun x ↦
      (h𝒰 n).2.eventually_mem_of_injective (hV n) (hi n) (f x)
    refine ⟨⟨hγ.toIsCover, ?_⟩, hγ⟩
    rintro _ ⟨k, rfl⟩
    exact ((h𝒰 n).1.isOpen _ (hV n k)).preimage hf
  obtain ⟨R, hR, hc⟩ := hX (fun n ↦ range (W n)) hW
  choose k hk using hR
  refine ⟨fun n ↦ V n (k n), fun n ↦ hV n _, ⟨⟨range_nonempty _, ?_, ?_⟩, ?_⟩⟩
  · intro y
    obtain ⟨x, rfl⟩ := hs y
    obtain ⟨_, ⟨n, rfl⟩, hxn⟩ := hc.covers x
    refine ⟨V n (k n), mem_range_self n, ?_⟩
    change x ∈ W n (k n)
    rwa [hk n]
  · rintro ⟨n, hn⟩
    exact (h𝒰 n).1.not_univ (hn ▸ hV n (k n))
  · rintro _ ⟨n, rfl⟩
    exact (h𝒰 n).1.isOpen _ (hV n (k n))

variable [ZeroDimensionalSpace Y] [LindelofSpace Y]

/-- A continuous surjective image with the stated base conditions remains Hurewicz. -/
theorem hurewicz_of_continuous_surjective (f : X → Y) (hf : Continuous f)
    (hs : Function.Surjective f) (hX : Hurewicz X) : Hurewicz Y := by
  apply hurewicz_of_continuous_images_bounded
  intro Ψ hΨ
  have h := hX.isEventuallyBounded_range (hΨ.comp hf)
  rwa [hs.range_comp] at h

/-- A continuous surjective image with the stated base conditions remains Menger. -/
theorem menger_of_continuous_surjective (f : X → Y) (hf : Continuous f)
    (hs : Function.Surjective f) (hX : Menger X) : Menger Y := by
  apply menger_of_continuous_images_not_dominating
  intro Ψ hΨ
  have h := hX.not_isDominating_range (hΨ.comp hf)
  rwa [hs.range_comp] at h

end TopologyByExample.SelectionPrinciples

end

end _Consolidated_017

-- Source: TopologyByExample.Theorems.SigmaDiscreteBase
section _Consolidated_018

/-!
# Sigma-discrete bases from collectionwise normal developments

The discrete open refinements of development covers form a basis. Pairing their
two natural indices yields a sigma-discrete basis. Metric balls supply a
development, so every metrizable space has such a basis.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Metric

namespace TopologyByExample

/-- A topological basis which is a countable union of discrete families. -/
class SigmaDiscreteBase (X : Type*) [TopologicalSpace X] : Prop where
  /-- The discrete basis layers, with discreteness measured in the ambient space. -/
  exists_basis : ∃ B : ℕ → Set (Set X), IsTopologicalBasis (⋃ n, B n) ∧
    ∀ n, IsDiscreteFamily (fun b : B n ↦ b.val)

variable {X : Type*} [TopologicalSpace X]

/-- Discrete families are locally finite, so a sigma-discrete basis is sigma-locally finite. -/
instance (priority := 100) sigmaLocallyFiniteBase_of_sigmaDiscreteBase [SigmaDiscreteBase X] :
    SigmaLocallyFiniteBase X := by
  obtain ⟨B, hB, hBd⟩ := SigmaDiscreteBase.exists_basis (X := X)
  exact ⟨⟨B, hB, fun n ↦ (hBd n).locallyFinite⟩⟩

/-- A collectionwise-normal space with a development has a sigma-discrete basis. -/
theorem sigmaDiscreteBase_of_development [CollectionwiseNormalSpace X] (D : Development X) :
    SigmaDiscreteBase X := by
  classical
  have hex (m : ℕ) := D.exists_discrete_open_refinement
    (fun U : D.cover m ↦ U.val) (fun U ↦ D.isOpen m U U.property)
    (fun x ↦ by obtain ⟨U, hU, hxU⟩ := D.exists_mem m x; exact ⟨⟨U, hU⟩, hxU⟩)
  choose V hVo hVd hVU hVc using hex
  let B (k : ℕ) := range (V (Nat.unpair k).1 (Nat.unpair k).2)
  refine ⟨⟨B, ?_, fun k ↦ (hVd (Nat.unpair k).1 (Nat.unpair k).2).on_range⟩⟩
  apply isTopologicalBasis_of_isOpen_of_nhds
  · rintro W hW
    obtain ⟨k, U, rfl⟩ := mem_iUnion.1 hW
    exact hVo (Nat.unpair k).1 (Nat.unpair k).2 U
  · intro x U hxU hUo
    obtain ⟨m, hm⟩ := D.refines x U hUo hxU
    obtain ⟨n, W, hxW⟩ := mem_iUnion₂.1 (hVc m ▸ mem_univ x)
    refine ⟨V m n W, ?_, hxW, ?_⟩
    · apply mem_iUnion.2
      refine ⟨Nat.pair m n, ?_⟩
      change V m n W ∈ range (V (Nat.unpair (Nat.pair m n)).1
        (Nat.unpair (Nat.pair m n)).2)
      rw [Nat.unpair_pair]
      exact mem_range_self W
    · exact (hVU m n W).trans (hm W W.property (hVU m n W hxW))

section Metric

variable (X : Type*) [PseudoMetricSpace X]

/-- Balls of radius tending to zero form a development in any pseudometric space. -/
def metricDevelopment : Development X where
  cover n := range (fun x : X ↦ ball x (1 / ((n : ℝ) + 1)))
  isOpen _ _ h := by obtain ⟨x, rfl⟩ := h; exact isOpen_ball
  sUnion_eq n := by
    rw [sUnion_range, iUnion_eq_univ_iff]
    exact fun x ↦ ⟨x, mem_ball_self (by positivity)⟩
  refines x U hU hx := by
    obtain ⟨ε, hε, hball⟩ := Metric.isOpen_iff.1 hU x hx
    obtain ⟨n, hn⟩ := exists_nat_one_div_lt (half_pos hε)
    refine ⟨n, ?_⟩
    rintro _ ⟨y, rfl⟩ hxy z hzy
    apply hball
    have hx' := mem_ball.1 hxy
    have hz' := mem_ball.1 hzy
    have ht := dist_triangle z y x
    rw [dist_comm y x] at ht
    apply mem_ball.2
    linarith

end Metric

/-- Every metrizable space has a sigma-discrete basis. -/
theorem sigmaDiscreteBase_of_metrizableSpace [MetrizableSpace X] : SigmaDiscreteBase X := by
  let := TopologicalSpace.metrizableSpaceMetric X
  let := collectionwiseNormalSpace_of_paracompactSpace (X := X)
  exact sigmaDiscreteBase_of_development (metricDevelopment X)

end TopologyByExample

end

end _Consolidated_018

-- Source: TopologyByExample.Theorems.SmallCountablyCompact
section _Consolidated_019

/-!
# Countably compact spaces smaller than the tower number

Thin the indices of a sequence to avoid one neighbourhood at each point.
Below the tower number a single infinite set almost avoids all of them,
contradicting countable compactness. No separation axiom is needed.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Filter Cardinal Topology

namespace TopologyByExample

/-- A countably compact space of cardinality less than the tower number is
sequentially compact, with no separation assumption. -/
theorem seqCompactSpace_of_countablyCompactSpace_of_mk_lt_towerNumber
    {X : Type} [TopologicalSpace X] [CountablyCompactSpace X] (h : #X < towerNumber) :
    SeqCompactSpace X := by
  classical
  refine ⟨fun x _ ↦ ?_⟩
  by_contra! hcon
  let ι : Type := (#X).ord.ToType
  have hi : #ι = #X := Cardinal.mk_ord_toType _
  obtain ⟨e⟩ := Cardinal.eq.1 hi
  let P (i : ι) (B : Set ℕ) := ∃ U ∈ 𝓝 (e i), ∀ n ∈ B, x n ∉ U
  have step : ∀ (i : ι) (A : Set ℕ), A.Infinite →
      ∃ B ⊆ A, B.Infinite ∧ (A \ B).Infinite ∧ P i B := by
    intro i A hA
    obtain ⟨U, ho, he, hu⟩ : ∃ U, IsOpen U ∧ e i ∈ U ∧ {n | n ∈ A ∧ x n ∉ U}.Infinite := by
      by_contra! hu
      obtain ⟨φ, hφ, ht⟩ := exists_strictMono_tendsto_of_finite hA hu
      exact hcon (e i) (mem_univ _) φ hφ ht
    obtain ⟨B, hb, hbi, hd⟩ := exists_infinite_subset_infinite_sdiff hu
    have hdiff : (A \ B).Infinite := by
      apply hd.mono
      exact fun _ hn ↦ ⟨hn.1.1, hn.2⟩
    exact ⟨B, fun _ hn ↦ (hb hn).1, hbi, hdiff, U, ho.mem_nhds he,
      fun _ hn ↦ (hb hn).2⟩
  obtain ⟨Y, hy, hY⟩ := CardinalCharacteristics.exists_pseudoIntersection_of_step
    (hi.trans_lt h) P step
  obtain ⟨φ, hφ, hφY⟩ := extraction_of_frequently_atTop (Nat.frequently_atTop_iff_infinite.2 hy)
  obtain ⟨a, _, ha⟩ := isCountablyCompact_iff_seq_clusterPt.1
    (isCountablyCompact_univ_iff.2 ‹CountablyCompactSpace X›)
    (x ∘ φ) (Eventually.of_forall fun _ ↦ mem_univ _)
  obtain ⟨i, rfl⟩ := e.surjective a
  obtain ⟨B, ⟨U, hu, hb⟩, hYB⟩ := hY i
  have hf : ∀ᶠ n in atTop, n ∉ Y \ B := by
    rw [← Nat.cofinite_eq_atTop]
    exact (show (Y \ B).Finite from hYB).compl_mem_cofinite
  apply (mapClusterPt_iff_frequently.1 ha U hu)
  filter_upwards [hφ.tendsto_atTop.eventually hf] with n hn
  exact hb _ (Classical.byContradiction fun hnb ↦ hn ⟨hφY n, hnb⟩)

/-- Every infinite countably compact sequentially discrete space has at least
as many points as the tower number. -/
theorem towerNumber_le_mk_of_countablyCompactSpace_of_sequentiallyDiscreteSpace
    {X : Type} [TopologicalSpace X] [CountablyCompactSpace X] [SequentiallyDiscreteSpace X]
    [Infinite X] : towerNumber ≤ #X := by
  by_contra! h
  have := seqCompactSpace_of_countablyCompactSpace_of_mk_lt_towerNumber h
  have : Finite X := SequentiallyDiscreteSpace.finite
  exact _root_.not_finite X

end TopologyByExample

end

end _Consolidated_019

-- Source: TopologyByExample.Theorems.UpperPlaneMetacompactExamples
section _Consolidated_020

/-!
# Countable metacompactness of two upper half-plane topologies

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
open Set Topology TopologicalSpace
namespace TopologyByExample

/-- The Niemytzki plane is countably metacompact. -/
theorem Niemytzki.countablyMetacompactSpace : CountablyMetacompactSpace Niemytzki := by
  let : LocallyCompactSpace {q : ℝ × ℝ // 0 < q.2} :=
    (isOpen_lt continuous_const continuous_snd).locallyCompactSpace
  let e : {q : ℝ × ℝ // 0 < q.2} ≃ₜ (axisᶜ : Set Niemytzki) :=
    isOpenEmbedding_ofUpper.isEmbedding.toHomeomorph.trans (Homeomorph.setCongr range_ofUpper)
  let : LocallyCompactSpace (axisᶜ : Set Niemytzki) := e.symm.isOpenEmbedding.locallyCompactSpace
  let : SecondCountableTopology (axisᶜ : Set Niemytzki) :=
    e.symm.isInducing.secondCountableTopology
  exact countablyMetacompactSpace_of_closed_discrete_locallyCompact_compl
    isClosed_discreteTopology_mk_axis.1
    (isDiscrete_iff_discreteTopology.mpr isClosed_discreteTopology_mk_axis.2.1)

/-- The HalfDisc plane is countably metacompact. -/
theorem HalfDisc.countablyMetacompactSpace : CountablyMetacompactSpace HalfDisc := by
  let : LocallyCompactSpace {q : ℝ × ℝ // 0 < q.2} :=
    (isOpen_lt continuous_const continuous_snd).locallyCompactSpace
  let e : {q : ℝ × ℝ // 0 < q.2} ≃ₜ (axisᶜ : Set HalfDisc) :=
    isOpenEmbedding_ofUpper.isEmbedding.toHomeomorph.trans (Homeomorph.setCongr range_ofUpper)
  let : LocallyCompactSpace (axisᶜ : Set HalfDisc) := e.symm.isOpenEmbedding.locallyCompactSpace
  let : SecondCountableTopology (axisᶜ : Set HalfDisc) :=
    e.symm.isInducing.secondCountableTopology
  exact countablyMetacompactSpace_of_closed_discrete_locallyCompact_compl
    isClosed_discreteTopology_mk_axis.1
    (isDiscrete_iff_discreteTopology.mpr isClosed_discreteTopology_mk_axis.2.1)

end TopologyByExample

end

end _Consolidated_020

-- Source: TopologyByExample.Theorems.WeissCountablyCompact
section _Consolidated_021

/-!
# Weiss's theorem: countably compact perfect regular spaces are compact under `𝔭 > ℵ₁`

If every family of at most `ℵ₁` subsets of `ℕ` with the strong finite intersection property has
an infinite pseudo-intersection (that is, `ℵ₁ < 𝔭`), then every countably compact regular space
in which every closed set is a `G_δ` is Lindelöf, and hence compact. Since `MA(ℵ₁)` implies
`ℵ₁ < 𝔭`, under `MA(ℵ₁)` every countably compact perfectly normal space is compact. No `T₁`
assumption is needed: a perfectly normal space is regular.

Weiss states the theorem for `T₁` spaces, assuming that every family of fewer than `2^ℵ₀`
subsets of `ℕ` with the strong finite intersection property has an infinite pseudo-intersection,
together with `2^ℵ₀ > ℵ₁`. The argument below restructures his proof; it uses pseudo-intersections
only of families of size `ℵ₁`, and no separation axiom other than regularity.

## The argument

Suppose such a space `X` is not Lindelöf.

1. There are points `y α` and open sets `V α ∋ y α`, for `α < ω₁`, with `y β ∉ closure (V α)`
   whenever `α < β` (`exists_closure_rightSeparated`; this uses regularity).
2. The open set `⋃ α, V α` is a countable union of closed sets, one of which, `F`, contains
   `y α` for uncountably many `α`, say for `α` in `S`.
3. In a countably compact space whose closed sets are `G_δ`, there is no uncountable family of
   points `z i` with open sets `Q i ∋ z i` such that `Q i` contains no other `z j`
   (`false_of_separated`). It follows that some countable `C ⊆ S` has uncountably many of the
   points `y α` in the closure of `y '' C` (`exists_countable_closure_uncountable`).
4. Enumerate `y '' C` as `d : ℕ → X`. For each finite set `s` of countable ordinals, let `A s` be
   the set of `n` with `d n` outside `⋃ β ∈ s, V β`. If every `A s` is infinite, these `ℵ₁` sets
   have the strong finite intersection property, and a cluster point of `d` along an infinite
   pseudo-intersection lies in `F`, hence in some `V β`, which `d` almost avoids along that
   pseudo-intersection. If some `A s` is finite, the closure of `y '' C` lies in finitely many
   sets `closure (V β)`, which miss `y γ` for all large `γ`. Either way there is a contradiction
   (`false_of_pseudoIntersection`).

## Main results

* `TopologyByExample.lindelofSpace_of_countablyCompact_regular_perfect`: under `ℵ₁ < 𝔭`, a
  countably compact regular space whose closed sets are `G_δ` is Lindelöf.
* `TopologyByExample.compactSpace_of_countablyCompact_regular_perfect`: such a space is compact.
* `TopologyByExample.compactSpace_of_countablyCompact_perfectlyNormal_of_maAlephOne`: under
  `MA(ℵ₁)`, every countably compact perfectly normal space is compact; with the variants for
  sequentially compact spaces and the Lindelöf and `σ`-compact forms.

## References

* W. Weiss, *Countably compact spaces and Martin's axiom*, Canad. J. Math. 30 (1978), 243–249.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Filter Topology
open scoped Cardinal
open TopologyByExample.SetTheory TopologyByExample.CardinalCharacteristics

namespace TopologyByExample

universe u

variable {X : Type u} [TopologicalSpace X]

/-! ### A closure-right-separated `ω₁`-sequence -/

/-- A space that is not Lindelöf has an `ω₁`-sequence of points `y α` with open sets `U α ∋ y α`
such that `y β ∉ U α` whenever `α < β`. -/
theorem exists_rightSeparated_of_not_lindelofSpace (h : ¬LindelofSpace X) :
    ∃ (y : OmegaOne → X) (U : OmegaOne → Set X), (∀ α, IsOpen (U α)) ∧ (∀ α, y α ∈ U α) ∧
      ∀ α β, α < β → y β ∉ U α := by
  classical
  -- An open cover with no countable subcover.
  obtain ⟨𝒰, h𝒰o, h𝒰cov, hno⟩ : ∃ 𝒰 : Set (Set X), (∀ U ∈ 𝒰, IsOpen U) ∧ ⋃₀ 𝒰 = univ ∧
      ∀ 𝒱 ⊆ 𝒰, 𝒱.Countable → ⋃₀ 𝒱 ≠ univ := by
    by_contra! hall
    refine h ⟨isLindelof_of_countable_subcover fun {ι} U hUo _ ↦ ?_⟩
    obtain ⟨𝒱, h𝒱, h𝒱c, h𝒱cov⟩ := hall (range U) (by rintro _ ⟨i, rfl⟩; exact hUo i)
      (eq_univ_of_forall fun x ↦ by simpa using mem_iUnion.1 (‹univ ⊆ ⋃ i, U i› (mem_univ x)))
    choose idx hidx using fun W : 𝒱 ↦ h𝒱 W.property
    have : Countable 𝒱 := h𝒱c.to_subtype
    refine ⟨range idx, countable_range idx, fun x _ ↦ ?_⟩
    obtain ⟨W, hW, hxW⟩ := mem_sUnion.1 (h𝒱cov ▸ mem_univ x)
    exact mem_iUnion₂.2 ⟨idx ⟨W, hW⟩, mem_range_self _, by rwa [hidx ⟨W, hW⟩]⟩
  -- For each countable subfamily of the cover, a point it misses and a member containing it.
  have key : ∀ 𝒱 : Set (Set X), ∃ p : X × Set X, 𝒱 ⊆ 𝒰 → 𝒱.Countable →
      p.1 ∉ ⋃₀ 𝒱 ∧ p.2 ∈ 𝒰 ∧ p.1 ∈ p.2 := by
    intro 𝒱
    by_cases h𝒱 : 𝒱 ⊆ 𝒰 ∧ 𝒱.Countable
    · obtain ⟨x, hx⟩ := (ne_univ_iff_exists_notMem _).1 (hno 𝒱 h𝒱.1 h𝒱.2)
      obtain ⟨U, hU, hxU⟩ := mem_sUnion.1 (h𝒰cov ▸ mem_univ x)
      exact ⟨(x, U), fun _ _ ↦ ⟨hx, hU, hxU⟩⟩
    · obtain ⟨x⟩ : Nonempty X := by
        by_contra hX
        rw [not_nonempty_iff] at hX
        exact h inferInstance
      exact ⟨(x, univ), fun h1 h2 ↦ (h𝒱 ⟨h1, h2⟩).elim⟩
  choose g hg using key
  let seq : OmegaOne → X × Set X :=
    wellFounded_lt.fix fun α f ↦ g (range fun β : Iio α ↦ (f β.val β.property).2)
  have hseq : ∀ α, seq α = g (range fun β : Iio α ↦ (seq β.val).2) :=
    fun α ↦ wellFounded_lt.fix_eq _ α
  have hcnt : ∀ α, (range fun β : Iio α ↦ (seq β.val).2).Countable := fun α ↦
    have : Countable (Iio α) := (OmegaOne.countable_Iio α).to_subtype
    countable_range _
  have hmem : ∀ α, (seq α).2 ∈ 𝒰 := by
    intro α
    induction α using WellFoundedLT.induction with
    | ind α ih =>
      rw [hseq α]
      refine (hg _ ?_ (hcnt α)).2.1
      rintro _ ⟨β, rfl⟩
      exact ih β.val β.property
  have hsub : ∀ α, (range fun β : Iio α ↦ (seq β.val).2) ⊆ 𝒰 := by
    rintro α _ ⟨β, rfl⟩
    exact hmem β
  refine ⟨fun α ↦ (seq α).1, fun α ↦ (seq α).2, fun α ↦ h𝒰o _ (hmem α), fun α ↦ ?_,
    fun α β hαβ hβ ↦ ?_⟩
  · have := (hg _ (hsub α) (hcnt α)).2.2
    rwa [← hseq α] at this
  · have := (hg _ (hsub β) (hcnt β)).1
    rw [← hseq β] at this
    exact this (mem_sUnion.2 ⟨_, ⟨⟨α, hαβ⟩, rfl⟩, hβ⟩)

/-- **A closure-right-separated `ω₁`-sequence.** A regular space that is not Lindelöf has an
`ω₁`-sequence of points `y α` with open sets `V α ∋ y α` such that `y β ∉ closure (V α)` whenever
`α < β`. -/
theorem exists_closure_rightSeparated [RegularSpace X] (h : ¬LindelofSpace X) :
    ∃ (y : OmegaOne → X) (V : OmegaOne → Set X), (∀ α, IsOpen (V α)) ∧ (∀ α, y α ∈ V α) ∧
      ∀ α β, α < β → y β ∉ closure (V α) := by
  obtain ⟨y, U, hU, hyU, hsep⟩ := exists_rightSeparated_of_not_lindelofSpace h
  have hreg : ∀ α, ∃ V : Set X, IsOpen V ∧ y α ∈ V ∧ closure V ⊆ U α := fun α ↦ by
    obtain ⟨t, ht, htc, htU⟩ := exists_mem_nhds_isClosed_subset ((hU α).mem_nhds (hyU α))
    exact ⟨interior t, isOpen_interior, mem_interior_iff_mem_nhds.2 ht,
      (closure_minimal interior_subset htc).trans htU⟩
  choose V hVo hyV hVU using hreg
  exact ⟨y, V, hVo, hyV, fun α β hαβ hβ ↦ hsep α β hαβ (hVU α hβ)⟩

/-! ### No uncountable separated family -/

/-- An injective sequence takes any given value only finitely often. -/
private lemma not_frequently_eq_of_injective {α : Type*} {f : ℕ → α} (hf : f.Injective) (a : α) :
    ¬∃ᶠ k in atTop, f k = a := by
  rw [Nat.frequently_atTop_iff_infinite, not_infinite]
  exact Subsingleton.finite fun i hi j hj ↦ hf (hi.trans hj.symm)

/-- **No uncountable separated family.** In a countably compact space whose closed sets are
`G_δ`, there is no uncountable family of points `z i` with open sets `Q i ∋ z i` such that each
`Q i` contains no `z j` with `j ≠ i`. -/
theorem false_of_separated [CountablyCompactSpace X]
    (hperf : ∀ s : Set X, IsClosed s → IsGδ s) {ι : Type*} [Uncountable ι]
    (z : ι → X) (Q : ι → Set X) (hQ : ∀ i, IsOpen (Q i)) (hzQ : ∀ i, z i ∈ Q i)
    (hsep : ∀ i j, z j ∈ Q i → j = i) : False := by
  -- `⋃ Q i` is open, hence a countable union of closed sets `(G n)ᶜ`.
  obtain ⟨G, hGo, hG⟩ :=
    isGδ_iff_eq_iInter_nat.1 (hperf _ (isOpen_iUnion hQ).isClosed_compl)
  have hW : (⋃ i, Q i) = ⋃ n, (G n)ᶜ := by rw [← compl_iInter, ← hG, compl_compl]
  obtain ⟨n, hn⟩ : ∃ n, {i | z i ∈ (G n)ᶜ}.Infinite := by
    by_contra! hfin
    refine not_countable_univ (α := ι) ?_
    refine (countable_iUnion fun n ↦ (hfin n).countable).mono fun i _ ↦ ?_
    have : z i ∈ ⋃ n, (G n)ᶜ := hW ▸ mem_iUnion.2 ⟨i, hzQ i⟩
    simpa using this
  let e := hn.natEmbedding
  obtain ⟨x, hxG, hx⟩ := (hGo n).isClosed_compl.isCountablyCompact.seq_clusterPt
    (fun k ↦ z (e k)) (Eventually.of_forall fun k ↦ (e k).property)
  obtain ⟨i, hi⟩ := mem_iUnion.1 (hW ▸ mem_iUnion.2 ⟨n, hxG⟩ : x ∈ ⋃ i, Q i)
  have hfr := mapClusterPt_iff_frequently.1 hx _ ((hQ i).mem_nhds hi)
  refine not_frequently_eq_of_injective (f := fun k ↦ (e k : ι))
    (Subtype.val_injective.comp e.injective) i (hfr.mono fun k hk ↦ hsep i _ hk)

/-! ### A countable set with uncountably many points of the sequence in its closure -/

/-- In a countably compact space whose closed sets are `G_δ`, let `y α` be points and
`V α ∋ y α` open sets with `y β ∉ closure (V α)` whenever `α < β`. Then for every uncountable
`S`, some countable `C ⊆ S` has `y α` in the closure of `y '' C` for uncountably many
`α ∈ S`. -/
theorem exists_countable_closure_uncountable [CountablyCompactSpace X]
    (hperf : ∀ s : Set X, IsClosed s → IsGδ s)
    (y : OmegaOne → X) (V : OmegaOne → Set X) (hV : ∀ α, IsOpen (V α)) (hyV : ∀ α, y α ∈ V α)
    (hsep : ∀ α β, α < β → y β ∉ closure (V α)) {S : Set OmegaOne} (hS : ¬S.Countable) :
    ∃ C ⊆ S, C.Countable ∧ ¬{α ∈ S | y α ∈ closure (y '' C)}.Countable := by
  classical
  by_contra! H
  -- Above any countable `C ⊆ S` there is a point of `S` outside the closure of `y '' C`.
  have key : ∀ C : Set OmegaOne, ∃ μ : OmegaOne, C ⊆ S → C.Countable →
      μ ∈ S ∧ (∀ γ ∈ C, γ < μ) ∧ y μ ∉ closure (y '' C) := by
    intro C
    by_cases hC : C ⊆ S ∧ C.Countable
    · obtain ⟨b, hb⟩ := OmegaOne.bddAbove_of_countable hC.2
      have hcnt : ({α ∈ S | y α ∈ closure (y '' C)} ∪ Iic b).Countable :=
        (H C hC.1 hC.2).union (OmegaOne.countable_Iic b)
      obtain ⟨μ, hμS, hμ⟩ : (S \ ({α ∈ S | y α ∈ closure (y '' C)} ∪ Iic b)).Nonempty := by
        by_contra hne
        rw [not_nonempty_iff_eq_empty, sdiff_eq_empty] at hne
        exact hS (hcnt.mono hne)
      simp only [mem_union, mem_ofPred_eq, mem_Iic, not_or, not_and, not_le] at hμ
      exact ⟨μ, fun _ _ ↦ ⟨hμS, fun γ hγ ↦ (hb hγ).trans_lt hμ.2, hμ.1 hμS⟩⟩
    · exact ⟨⊥, fun h1 h2 ↦ (hC ⟨h1, h2⟩).elim⟩
  choose g hg using key
  -- A strictly increasing `ω₁`-sequence in `S`, each term avoiding the closure of the earlier
  -- points.
  let μ : OmegaOne → OmegaOne :=
    wellFounded_lt.fix fun ξ f ↦ g (range fun η : Iio ξ ↦ f η.val η.property)
  have hμ : ∀ ξ, μ ξ = g (range fun η : Iio ξ ↦ μ η.val) := fun ξ ↦ wellFounded_lt.fix_eq _ ξ
  have hcnt : ∀ ξ, (range fun η : Iio ξ ↦ μ η.val).Countable := fun ξ ↦
    have : Countable (Iio ξ) := (OmegaOne.countable_Iio ξ).to_subtype
    countable_range _
  have hμS : ∀ ξ, μ ξ ∈ S := by
    intro ξ
    induction ξ using WellFoundedLT.induction with
    | ind ξ ih =>
      rw [hμ ξ]
      refine (hg _ ?_ (hcnt ξ)).1
      rintro _ ⟨η, rfl⟩
      exact ih η.val η.property
  have hspec : ∀ ξ, (∀ γ ∈ range (fun η : Iio ξ ↦ μ η.val), γ < μ ξ) ∧
      y (μ ξ) ∉ closure (y '' range fun η : Iio ξ ↦ μ η.val) := by
    intro ξ
    have h := (hg _ (by rintro _ ⟨η, rfl⟩; exact hμS η.val) (hcnt ξ)).2
    rwa [← hμ ξ] at h
  have hmono : StrictMono μ := fun η ξ h ↦ (hspec ξ).1 _ ⟨⟨η, h⟩, rfl⟩
  refine false_of_separated hperf (fun ξ ↦ y (μ ξ))
    (fun ξ ↦ V (μ ξ) \ closure (y '' range fun η : Iio ξ ↦ μ η.val))
    (fun ξ ↦ (hV _).sdiff isClosed_closure) (fun ξ ↦ ⟨hyV _, (hspec ξ).2⟩) ?_
  intro ξ ζ hζ
  rcases lt_trichotomy ζ ξ with h | h | h
  · exact (hζ.2 (subset_closure ⟨μ ζ, ⟨⟨ζ, h⟩, rfl⟩, rfl⟩)).elim
  · exact h
  · exact (hsep _ _ (hmono h) (subset_closure hζ.1)).elim

/-! ### The pseudo-intersection step -/

/-- The type `OmegaOne` has cardinality `ℵ₁`. -/
theorem OmegaOne.mk_eq_aleph_one : #OmegaOne = ℵ₁ := by
  change #(Ordinal.omega 1 : Ordinal.{0}).ToType = _
  rw [Cardinal.mk_toType, Ordinal.card_omega]

/-- **The pseudo-intersection step.** Assume `ℵ₁ < 𝔭`. In a countably compact space, let
`y α` be points and `V α ∋ y α` open sets with `y β ∉ closure (V α)` whenever `α < β`, and let
`F` be a closed set covered by the sets `V α`. Then no countable `C` with `y '' C ⊆ F` has
uncountably many of the points `y α` in the closure of `y '' C`. -/
theorem false_of_pseudoIntersection [CountablyCompactSpace X]
    (hP : ℵ₁ < pseudoIntersectionNumber)
    (y : OmegaOne → X) (V : OmegaOne → Set X) (hV : ∀ α, IsOpen (V α)) (hyV : ∀ α, y α ∈ V α)
    (hsep : ∀ α β, α < β → y β ∉ closure (V α))
    {F : Set X} (hF : IsClosed F) (hFV : F ⊆ ⋃ α, V α)
    {C : Set OmegaOne} (hC : C.Countable) (hCF : y '' C ⊆ F)
    (hT : ¬{α | y α ∈ closure (y '' C)}.Countable) : False := by
  classical
  have hCne : C.Nonempty := by
    rw [← ne_empty_iff_nonempty]
    rintro rfl
    exact hT (by simp)
  obtain ⟨c, rfl⟩ := hC.exists_eq_range hCne
  -- `A s`: the indices `n` with `y (c n)` outside every `V β`, `β ∈ s`.
  let A : Finset OmegaOne → Set ℕ := fun s ↦ {n | ∀ β ∈ s, y (c n) ∉ V β}
  have hAanti : ∀ s t, s ⊆ t → A t ⊆ A s := fun s t hst n hn β hβ ↦ hn β (hst hβ)
  by_cases hinf : ∀ s, (A s).Infinite
  · have hsfip : HasSFIP (range A) := by
      intro G hG
      obtain ⟨s, hs⟩ : ∃ s, A s ⊆ ⋂ x ∈ G, x := by
        induction G using Finset.induction_on with
        | empty => exact ⟨∅, by simp⟩
        | insert a G _ ih =>
          obtain ⟨s, hs⟩ := ih ((Finset.coe_subset.2 (Finset.subset_insert a G)).trans hG)
          obtain ⟨t, rfl⟩ := hG (Finset.mem_coe.2 (Finset.mem_insert_self _ G))
          refine ⟨s ∪ t, ?_⟩
          rw [Finset.set_biInter_insert]
          exact subset_inter (hAanti _ _ Finset.subset_union_right)
            ((hAanti _ _ Finset.subset_union_left).trans hs)
      exact (hinf s).mono hs
    have hcard : #(range A) < pseudoIntersectionNumber :=
      calc #(range A) ≤ #(Finset OmegaOne) := Cardinal.mk_range_le
        _ = #OmegaOne := Cardinal.mk_finset_of_infinite _
        _ = ℵ₁ := OmegaOne.mk_eq_aleph_one
        _ < pseudoIntersectionNumber := hP
    obtain ⟨B, hBinf, hB⟩ := hasPseudoIntersection_of_mk_lt hsfip hcard
    -- A cluster point of `y ∘ c` along `B` lies in `F`, hence in some `V β`.
    let e := hBinf.natEmbedding
    obtain ⟨x, hxF, hx⟩ := hF.isCountablyCompact.seq_clusterPt (fun k ↦ y (c (e k)))
      (Eventually.of_forall fun k ↦ hCF ⟨c (e k), mem_range_self _, rfl⟩)
    obtain ⟨β, hβ⟩ := mem_iUnion.1 (hFV hxF)
    have hfr := mapClusterPt_iff_frequently.1 hx _ ((hV β).mem_nhds hβ)
    rw [Nat.frequently_atTop_iff_infinite] at hfr
    -- But `B ⊆* A {β}`, so `y (c n) ∈ V β` for only finitely many `n ∈ B`.
    have hfin : (B \ A {β}).Finite := hB _ (mem_range_self _)
    refine hfr ((hfin.preimage (f := fun k ↦ (e k : ℕ))
      (Subtype.val_injective.comp e.injective).injOn).subset fun k hk ↦ ?_)
    exact ⟨(e k).property, fun hA ↦ hA β (Finset.mem_singleton_self β) hk⟩
  · -- Some `A s` is finite: then the closure of `y '' C` lies in finitely many `closure (V β)`.
    simp only [not_forall, not_infinite] at hinf
    obtain ⟨s, hs⟩ := hinf
    let t : Set OmegaOne := ↑s ∪ c '' A s
    have ht : t.Finite := s.finite_toSet.union (hs.image c)
    have hclosed : IsClosed (⋃ β ∈ t, closure (V β)) :=
      ht.isClosed_biUnion fun _ _ ↦ isClosed_closure
    have hsub : y '' range c ⊆ ⋃ β ∈ t, closure (V β) := by
      rintro _ ⟨_, ⟨n, rfl⟩, rfl⟩
      by_cases hn : n ∈ A s
      · exact mem_biUnion (Or.inr ⟨n, hn, rfl⟩) (subset_closure (hyV _))
      · simp only [A, mem_ofPred_eq, not_forall, not_not] at hn
        obtain ⟨β, hβ, hβV⟩ := hn
        exact mem_biUnion (Or.inl hβ) (subset_closure hβV)
    obtain ⟨b, hb⟩ := ht.bddAbove
    obtain ⟨γ, hγT, hγb⟩ : ({α | y α ∈ closure (y '' range c)} \ Iic b).Nonempty := by
      by_contra hne
      rw [not_nonempty_iff_eq_empty, sdiff_eq_empty] at hne
      exact hT ((OmegaOne.countable_Iic b).mono hne)
    obtain ⟨β, hβt, hγβ⟩ := mem_iUnion₂.1 (closure_minimal hsub hclosed hγT)
    exact hsep β γ ((hb hβt).trans_lt (not_le.1 hγb)) hγβ

/-! ### The main theorem -/

/-- **Weiss's theorem.** Assume `ℵ₁ < 𝔭`. Then every countably compact regular space in which
every closed set is a `G_δ` is Lindelöf. -/
theorem lindelofSpace_of_countablyCompact_regular_perfect [CountablyCompactSpace X]
    [RegularSpace X] (hperf : ∀ s : Set X, IsClosed s → IsGδ s)
    (hP : ℵ₁ < pseudoIntersectionNumber) : LindelofSpace X := by
  by_contra hL
  obtain ⟨y, V, hV, hyV, hsep⟩ := exists_closure_rightSeparated hL
  -- `⋃ V α` is open, hence a countable union of closed sets `(G n)ᶜ`.
  obtain ⟨G, hGo, hG⟩ :=
    isGδ_iff_eq_iInter_nat.1 (hperf _ (isOpen_iUnion hV).isClosed_compl)
  have hW : (⋃ α, V α) = ⋃ n, (G n)ᶜ := by rw [← compl_iInter, ← hG, compl_compl]
  -- Some closed piece `(G m)ᶜ` contains uncountably many `y α`.
  have hcov : (univ : Set OmegaOne) = ⋃ n, {α | y α ∈ (G n)ᶜ} := by
    refine (eq_univ_of_forall fun α ↦ ?_).symm
    have : y α ∈ ⋃ n, (G n)ᶜ := hW ▸ mem_iUnion.2 ⟨α, hyV α⟩
    simpa using this
  obtain ⟨m, hm⟩ : ∃ m, ¬{α | y α ∈ (G m)ᶜ}.Countable := by
    by_contra! h
    exact not_countable_univ (hcov ▸ countable_iUnion h)
  obtain ⟨C, hCS, hCc, hT⟩ := exists_countable_closure_uncountable hperf y V hV hyV hsep hm
  refine false_of_pseudoIntersection hP y V hV hyV hsep (hGo m).isClosed_compl
    (hW ▸ subset_iUnion (fun n ↦ (G n)ᶜ) m) hCc ?_ (fun h ↦ hT (h.mono fun α hα ↦ hα.2))
  rintro _ ⟨β, hβ, rfl⟩
  exact hCS hβ

/-- **Weiss's theorem, compact form.** Assume `ℵ₁ < 𝔭`. Then every countably compact regular
space in which every closed set is a `G_δ` is compact. -/
theorem compactSpace_of_countablyCompact_regular_perfect [CountablyCompactSpace X]
    [RegularSpace X] (hperf : ∀ s : Set X, IsClosed s → IsGδ s)
    (hP : ℵ₁ < pseudoIntersectionNumber) : CompactSpace X :=
  have := lindelofSpace_of_countablyCompact_regular_perfect hperf hP
  LindelofSpace.compactSpace

/-! ### Corollaries for perfectly normal spaces under `MA(ℵ₁)` -/

/-- Under `MA(ℵ₁)`, every countably compact perfectly normal space is Lindelöf. -/
theorem lindelofSpace_of_countablyCompact_perfectlyNormal_of_maAlephOne
    [CountablyCompactSpace X] [PerfectlyNormalSpace X] (hMA : MartinsAxiomKappa ℵ₁) :
    LindelofSpace X :=
  lindelofSpace_of_countablyCompact_regular_perfect (fun _ hs ↦ hs.isGδ)
    (aleph_one_lt_pseudoIntersectionNumber_of_maAlephOne hMA)

/-- **Weiss.** Under `MA(ℵ₁)`, every countably compact perfectly normal space is compact. -/
theorem compactSpace_of_countablyCompact_perfectlyNormal_of_maAlephOne
    [CountablyCompactSpace X] [PerfectlyNormalSpace X] (hMA : MartinsAxiomKappa ℵ₁) :
    CompactSpace X :=
  have := lindelofSpace_of_countablyCompact_perfectlyNormal_of_maAlephOne (X := X) hMA
  LindelofSpace.compactSpace

/-- Under `MA(ℵ₁)`, every countably compact perfectly normal space is `σ`-compact. -/
theorem sigmaCompactSpace_of_countablyCompact_perfectlyNormal_of_maAlephOne
    [CountablyCompactSpace X] [PerfectlyNormalSpace X] (hMA : MartinsAxiomKappa ℵ₁) :
    SigmaCompactSpace X :=
  have := compactSpace_of_countablyCompact_perfectlyNormal_of_maAlephOne (X := X) hMA
  inferInstance

/-- Under `MA(ℵ₁)`, every sequentially compact perfectly normal space is Lindelöf. -/
theorem lindelofSpace_of_seqCompact_perfectlyNormal_of_maAlephOne
    [SeqCompactSpace X] [PerfectlyNormalSpace X] (hMA : MartinsAxiomKappa ℵ₁) :
    LindelofSpace X :=
  lindelofSpace_of_countablyCompact_perfectlyNormal_of_maAlephOne hMA

/-- Under `MA(ℵ₁)`, every sequentially compact perfectly normal space is compact. -/
theorem compactSpace_of_seqCompact_perfectlyNormal_of_maAlephOne
    [SeqCompactSpace X] [PerfectlyNormalSpace X] (hMA : MartinsAxiomKappa ℵ₁) :
    CompactSpace X :=
  compactSpace_of_countablyCompact_perfectlyNormal_of_maAlephOne hMA

/-- Under `MA(ℵ₁)`, every sequentially compact perfectly normal space is `σ`-compact. -/
theorem sigmaCompactSpace_of_seqCompact_perfectlyNormal_of_maAlephOne
    [SeqCompactSpace X] [PerfectlyNormalSpace X] (hMA : MartinsAxiomKappa ℵ₁) :
    SigmaCompactSpace X :=
  sigmaCompactSpace_of_countablyCompact_perfectlyNormal_of_maAlephOne hMA

end TopologyByExample

end

end _Consolidated_021
