/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.SetTheory.Cardinal.Ordinal
public import Mathlib.Topology.Algebra.Group.Defs
public import Mathlib.Topology.Compactness.Compact
public import Mathlib.Topology.GDelta.MetrizableSpace
import Mathlib.Topology.ShrinkingLemma
public import Mathlib.Topology.UrysohnsLemma
public import TopologyByExample.Operators.CofinitePoint
public import TopologyByExample.Operators.PointwiseFunctionSpace
public import TopologyByExample.Operators.SparseTwin001
public import TopologyByExample.Spaces.BaloghSpaces
public import TopologyByExample.Spaces.CompactUltrafilterSpaces
public import TopologyByExample.Spaces.FreeUltrafilterTopology
public import TopologyByExample.Spaces.HausdorffNormalCompactParacompactSpaces
public import TopologyByExample.Spaces.KnasterDeletedCorkscrewBouquet
public import TopologyByExample.Spaces.KnasterDeletedPlankBouquet
public import TopologyByExample.Spaces.KnasterNonUrysohnBouquet
public import TopologyByExample.Spaces.KnasterNyikosBouquet
public import TopologyByExample.Spaces.KnasterOmegaOneBouquet
public import TopologyByExample.Spaces.KnasterOmegaOneDispersionSpaces
public import TopologyByExample.Spaces.KnasterRudinBouquet
public import TopologyByExample.Spaces.KnasterTychonoffCorkscrewBouquet
public import TopologyByExample.Spaces.KnasterTychonoffPlankBouquet
public import TopologyByExample.Spaces.LexicographicIntegerOmegaOne
public import TopologyByExample.Spaces.NaturalsSupercontinuumPower
public import TopologyByExample.Spaces.RealsCocountablePoint
public import TopologyByExample.Spaces.StoneCechRemainder
public import TopologyByExample.Spaces.StrongUltrafilter
public import TopologyByExample.Theorems.BouquetClassical
import all TopologyByExample.Theorems.BridgeClassicalProfiles
public import TopologyByExample.Theorems.CWComplexProperties
public import TopologyByExample.Theorems.Collectionwise
import all TopologyByExample.Theorems.Collectionwise
public import TopologyByExample.Theorems.CompactCharacter
import all TopologyByExample.Theorems.CompactHausdorffBatch3Transfers
public import TopologyByExample.Theorems.CompactHausdorffCore
public import TopologyByExample.Theorems.CompactHausdorffDyadicTheorems
public import TopologyByExample.Theorems.ConnectednessExtremes
public import TopologyByExample.Theorems.CoverGames
import all TopologyByExample.Theorems.CoverGames
public import TopologyByExample.Theorems.DispersionPoint
public import TopologyByExample.Theorems.DowkerCompactProduct
public import TopologyByExample.Theorems.HasClosedPoint
import TopologyByExample.Theorems.HomeomorphInvariance
public import TopologyByExample.Theorems.IndiscreteFactorArcs
public import TopologyByExample.Theorems.KCSquare
public import TopologyByExample.Theorems.PerfectCardinality
public import TopologyByExample.Theorems.PolishSpacesProperties
public import TopologyByExample.Theorems.ProximalCovers
import all TopologyByExample.Theorems.ProximalCovers
public import TopologyByExample.Theorems.SampleTrivialResolutions
public import TopologyByExample.Theorems.SmallCardinalities
public import TopologyByExample.Theorems.SmallClasses
public import TopologyByExample.Theorems.SparseTwin012
public import TopologyByExample.Theorems.SpecialPoints
public import TopologyByExample.Theorems.WeakConvergence
public import TopologyByExample.Vendor.TallIdealPart01

/-!
# `TopologyByExample.Theorems.LeafBundle016`

Sparse DAG bundle of 18 module(s) preserving tree sparsity for parallel builds.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TopologyByExample.Theorems.AuxiliaryStudyTheorems
section _Consolidated_001

/-!
# Auxiliary study theorems for ultraconnected spaces with a closed point

* `TopologyByExample.compactSpace_of_ultraconnectedSpace_of_hasClosedPoint`: every ultraconnected
  space that has a closed point is compact.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Topology

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X]

/-- Every ultraconnected space with a closed point is compact. -/
theorem compactSpace_of_ultraconnectedSpace_of_hasClosedPoint
    [UltraconnectedSpace X] [HasClosedPoint X] : CompactSpace X := by
  obtain ⟨p, hp⟩ := HasClosedPoint.exists_isClosed (X := X)
  refine ⟨isCompact_iff_finite_subcover.mpr fun U hUo hcov ↦ ?_⟩
  obtain ⟨i₀, hi₀⟩ := mem_iUnion.mp (hcov (mem_univ p))
  refine ⟨{i₀}, fun x _ ↦ ?_⟩
  simp only [Finset.mem_singleton, iUnion_iUnion_eq_left]
  by_contra hx
  obtain ⟨z, hzp, hzx⟩ := UltraconnectedSpace.closure_inter_closure_nonempty p x
  rw [hp.closure_eq, mem_singleton_iff] at hzp
  have hsub : closure ({x} : Set X) ⊆ (U i₀)ᶜ :=
    closure_minimal (singleton_subset_iff.mpr hx) (hUo i₀).isClosed_compl
  exact hsub (hzp ▸ hzx) hi₀

end TopologyByExample

end
end _Consolidated_001

-- Source: TopologyByExample.Theorems.BouquetClassicalProfiles
section _Consolidated_002

/-!
# Size and tightness for bouquets over particular index spaces

The closed embedding of the base transports the obstruction to countable
tightness from the closed ordinal interval.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public noncomputable section

open Set Filter Topology Cardinal

namespace TopologyByExample.BouquetClassical

open KnasterDowkerBouquet BridgeProfiles OrdinalCombinatorics

local instance : Nonempty NonUrysohn := ⟨NonUrysohn.pole false⟩

private theorem size {D : Type} [Nonempty D] (h : #D ≤ 𝔠) :
    #(KnasterDowkerBouquet D) = 𝔠 := card.trans (max_eq_right h)

theorem omega_card : #KnasterOmegaOneBouquet = 𝔠 := size omega_le

theorem closed_card : #KnasterOmegaOnePlusOneBouquet = 𝔠 := size closed_le

theorem plank_card : #KnasterTychonoffPlankBouquet = 𝔠 := size plank_le

theorem sum_card : #KnasterOmegaOneTychonoffBouquet = 𝔠 :=
  size (sum_le omega_le plank_le)

theorem deleted_card : #KnasterDeletedPlankBouquet = 𝔠 := size deleted_le

theorem cork_card : #KnasterTychonoffCorkscrewBouquet = 𝔠 := size cork_le

theorem deleted_cork_card : #KnasterDeletedCorkscrewBouquet = 𝔠 := size deleted_cork_le

theorem non_card : #KnasterNonUrysohnBouquet = 𝔠 := size small

theorem balogh_card : #Balogh.Bouquet = 𝔠 := size balogh_le

theorem nyikos_card (h : Diamond) : #(KnasterNyikosBouquet h) = 𝔠 :=
  size (NyikosDowker.cardinal_space_continuum h).le

theorem rudin_card : #KnasterRudinBouquet = #RudinDowker.Space :=
  card.trans (max_eq_left RudinDowker.continuum_le_cardinal)

theorem closed_not_tight : ¬ CountablyTightSpace KnasterOmegaOnePlusOneBouquet :=
  not_tight isClosedEmbedding_base.isEmbedding

theorem plank_not_tight : ¬ CountablyTightSpace KnasterTychonoffPlankBouquet :=
  not_tight (isClosedEmbedding_base.isEmbedding.comp plank)

theorem sum_not_tight : ¬ CountablyTightSpace KnasterOmegaOneTychonoffBouquet :=
  not_tight (isClosedEmbedding_base.isEmbedding.comp (IsEmbedding.inr.comp plank))

theorem deleted_not_tight : ¬ CountablyTightSpace KnasterDeletedPlankBouquet :=
  not_tight (isClosedEmbedding_base.isEmbedding.comp deleted)

theorem cork_not_tight : ¬ CountablyTightSpace KnasterTychonoffCorkscrewBouquet :=
  not_tight (isClosedEmbedding_base.isEmbedding.comp
    ((TychonoffCorkscrew.closedEmbedding_chart 0).isEmbedding.comp deleted))

theorem deleted_cork_not_tight : ¬ CountablyTightSpace KnasterDeletedCorkscrewBouquet :=
  not_tight (isClosedEmbedding_base.isEmbedding.comp
    ((DeletedTychonoffCorkscrew.closedEmbedding_chart 0).isEmbedding.comp deleted))

theorem balogh_large : 𝔠 ≤ #Balogh.Space := by
  let f : Set ℕ → Balogh.Space := fun s ↦ ⟨s,0⟩
  rw [← mk_set_nat]
  exact mk_le_of_injective (f := f) fun _ _ h ↦ congrArg (fun x : Balogh.Space ↦ x.index) h

theorem omega_un : Uncountable OmegaOne :=
  aleph0_lt_mk_iff.mp (by rw [OrdinalCardinalities.omegaOne]; exact aleph0_lt_aleph_one)

theorem closed_un : Uncountable (OnePoint OmegaOne) := by
  have := omega_un
  exact OnePoint.coe_injective.uncountable

theorem plank_un : Uncountable (OnePoint OmegaOne × OnePoint ℕ) := by
  have := closed_un
  exact plank.injective.uncountable

theorem sum_un : Uncountable OmegaOneSumTychonoffPlank := by
  have := omega_un
  exact Function.Injective.uncountable Sum.inl_injective

theorem deleted_un : Uncountable DeletedTychonoffPlank := by
  have := closed_un
  exact deleted.injective.uncountable

theorem cork_un : Uncountable TychonoffCorkscrew.Space := by
  have := deleted_un
  exact (TychonoffCorkscrew.closedEmbedding_chart 0).injective.uncountable

theorem deleted_cork_un : Uncountable DeletedTychonoffCorkscrew.Space := by
  have := deleted_un
  exact (DeletedTychonoffCorkscrew.closedEmbedding_chart 0).injective.uncountable

theorem balogh_un : Uncountable Balogh.Space :=
  aleph0_lt_mk_iff.mp (aleph0_lt_continuum.trans_le balogh_large)

theorem rudin_un : Uncountable RudinDowker.Space :=
  aleph0_lt_mk_iff.mp (aleph0_lt_continuum.trans_le RudinDowker.continuum_le_cardinal)

theorem nyikos_un (h : Diamond) : Uncountable (NyikosDowker.Space h) :=
  aleph0_lt_mk_iff.mp (aleph0_lt_continuum.trans_le
    (NyikosDowker.cardinal_space_continuum h).ge)


theorem non_baire : BaireSpace KnasterNonUrysohnBouquet := baire

theorem non_sequence : HasNontrivialConvergentSequence KnasterNonUrysohnBouquet := sequence

theorem rudin_not_tight : ¬ CountablyTightSpace KnasterRudinBouquet := by
  intro h
  have hc := CompactHausdorff.countablyTightSpace_of_embedding
    (KnasterDowkerBouquet.isClosedEmbedding_base (D := RudinDowker.Space)).isEmbedding
  have : DiscreteTopology RudinDowker.Space := PSpace.discrete_of_countablyTight
  exact RudinDowker.not_countablyParacompactSpace inferInstance

theorem non_dim : CountableDimensionalSpace KnasterNonUrysohnBouquet := by
  have : CountableDimensionalSpace NonUrysohn := countableDimensionalSpace_of_countable
  exact dim

theorem jones_dim {Y : Type*} [TopologicalSpace Y] [ZeroDimensionalSpace Y]
    (d : DoubleJones.Data Y) : CountableDimensionalSpace (DoubleJones.Space d) := by
  let G : Bool ⊕ ℤ → Set (DoubleJones.Space d)
    | .inl false => {.neg}
    | .inl true => {.pos}
    | .inr n => range (d.chart n)
  have hz : ∀ i, ZeroDimensionalSpace (G i) := by
    rintro ((_ | _)|n)
    · exact inferInstanceAs (ZeroDimensionalSpace ({.neg} : Set (DoubleJones.Space d)))
    · exact inferInstanceAs (ZeroDimensionalSpace ({.pos} : Set (DoubleJones.Space d)))
    exact (Homeomorph.zeroDimensionalSpace_iff
      (d.closedEmbedding_chart n).isEmbedding.toHomeomorph).mp inferInstance
  obtain ⟨e,he⟩ := exists_surjective_nat (Bool ⊕ ℤ)
  refine ⟨G ∘ e,eq_univ_of_forall fun x ↦ mem_iUnion.mpr ?_,fun n ↦ hz _⟩
  obtain ⟨z,rfl⟩ := d.surjective_quotient x
  obtain ⟨i,hi⟩ : ∃ i, d.quotient z ∈ G i := by
    cases z with
    | neg => exact ⟨.inl false,rfl⟩
    | pos => exact ⟨.inl true,rfl⟩
    | layer n y => exact ⟨.inr n,y,rfl⟩
  obtain ⟨n,rfl⟩ := he i
  exact ⟨n,hi⟩

theorem cork_dim : CountableDimensionalSpace TychonoffCorkscrew.Space :=
  jones_dim TychonoffCorkscrew.gluing

theorem deleted_cork_dim : CountableDimensionalSpace DeletedTychonoffCorkscrew.Space := by
  have := cork_dim
  exact PolishSpaces.countableDimensionalSpace_of_isEmbedding IsEmbedding.subtypeVal

theorem cork_bouquet_dim : CountableDimensionalSpace KnasterTychonoffCorkscrewBouquet := by
  have := cork_dim
  exact dim

theorem deleted_cork_bouquet_dim :
    CountableDimensionalSpace KnasterDeletedCorkscrewBouquet := by
  have := deleted_cork_dim
  exact dim

open TopologicalSpace in
theorem second {D : Type} [TopologicalSpace D] [FirstCountableTopology D] [Countable D] :
    SecondCountableTopology (KnasterDowkerBouquet D) := by
  have : FirstCountableTopology (KnasterDowkerBouquet D) := first
  choose V hv hb using fun x : KnasterDowkerBouquet D ↦
    (nhds_basis_opens x).exists_antitone_subbasis
  let s := insert apex (range (base (D := D)))
  let B := (⋃ x ∈ s, range (V x)) ∪
    (⋃ d : D, (fun U ↦ petal d '' U) '' countableBasis KInner)
  have hc : B.Countable := (((countable_range _).insert _).biUnion fun _ _ ↦
    countable_range _).union (countable_iUnion fun _ ↦ (countable_countableBasis _).image _)
  suffices h : IsTopologicalBasis B from h.secondCountableTopology hc
  apply isTopologicalBasis_of_isOpen_of_nhds
  · rintro U (h|h)
    · obtain ⟨x,_,n,rfl⟩ := mem_iUnion₂.mp h
      exact (hv x n).2
    obtain ⟨d,V,hV,rfl⟩ := mem_iUnion.mp h
    exact (isOpenEmbedding_petal d).isOpenMap _ (isOpen_of_mem_countableBasis hV)
  intro x U hx hu
  by_cases hs : x ∈ s
  · obtain ⟨n,_,hn⟩ := (hb x).toHasBasis.mem_iff.mp (hu.mem_nhds hx)
    exact ⟨V x n,.inl (mem_iUnion₂.mpr ⟨x,hs,mem_range_self _⟩),(hv x n).1,hn⟩
  cases x with
  | apex => exact (hs (mem_insert _ _)).elim
  | base d => exact (hs (mem_insert_of_mem _ (mem_range_self _))).elim
  | petal d z =>
    obtain ⟨W,hw,hz,he⟩ := (isBasis_countableBasis KInner).isOpen_iff.mp
      (hu.preimage (continuous_petal d)) z hx
    exact ⟨_,.inr (mem_iUnion.mpr ⟨d,W,hw,rfl⟩),mem_image_of_mem _ hz,image_subset_iff.mpr he⟩

private theorem obstruct {D : Type} [TopologicalSpace D] {f : OnePoint OmegaOne → D}
    (he : IsEmbedding f) : ¬ RadialSpace (KnasterDowkerBouquet D) :=
  fun _ ↦ not_tight he tight_of_radial

theorem closed_not_radial : ¬ RadialSpace KnasterOmegaOnePlusOneBouquet :=
  obstruct IsEmbedding.id

theorem plank_not_radial : ¬ RadialSpace KnasterTychonoffPlankBouquet :=
  obstruct plank

theorem sum_not_radial : ¬ RadialSpace KnasterOmegaOneTychonoffBouquet :=
  obstruct (IsEmbedding.inr.comp plank)

theorem deleted_not_radial : ¬ RadialSpace KnasterDeletedPlankBouquet :=
  obstruct deleted

theorem cork_not_radial : ¬ RadialSpace KnasterTychonoffCorkscrewBouquet :=
  obstruct ((TychonoffCorkscrew.closedEmbedding_chart 0).isEmbedding.comp deleted)

theorem deleted_cork_not_radial : ¬ RadialSpace KnasterDeletedCorkscrewBouquet :=
  obstruct ((DeletedTychonoffCorkscrew.closedEmbedding_chart 0).isEmbedding.comp deleted)

theorem rudin_not_radial : ¬ RadialSpace KnasterRudinBouquet := by
  intro h
  have : CountablyTightSpace RudinDowker.Space := tight_of_radial
  have : DiscreteTopology RudinDowker.Space := PSpace.discrete_of_countablyTight
  exact RudinDowker.not_countablyParacompactSpace inferInstance

end TopologyByExample.BouquetClassical

end
end _Consolidated_002

-- Source: TopologyByExample.Theorems.GdeltaSplitting
section _Consolidated_003

/-!
# Closed G-delta splitting under a lower character bound

An intersection of fewer than kappa closed G-delta sets cannot be a singleton
when kappa is uncountable and every local character is at least kappa. Two
points in such an intersection can be separated by disjoint closed G-delta
sets, using a continuous real-valued separator.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology Cardinal

namespace TopologyByExample.CardinalFunctions

universe u
variable {X : Type u} [TopologicalSpace X] [CompactSpace X] [T2Space X]

/-- A singleton intersection of G-delta sets has a character bound from the indexing cardinal. -/
theorem localCharacter_le_of_iInter_gdelta_eq_singleton {ι : Type u} {x : X}
    (F : ι → Set X) (hF : ∀ i, IsGδ (F i)) (heq : ⋂ i, F i = {x}) :
    localCharacter x ≤ max ℵ₀ #ι := by
  classical
  choose U hU hFU using fun i => isGδ_iff_eq_iInter_nat.mp (hF i)
  have hcard : #(ι × ℕ) ≤ max ℵ₀ #ι := by
    calc
      #(ι × ℕ) = #ι * ℵ₀ := by simp
      _ ≤ max ℵ₀ #ι * max ℵ₀ #ι := mul_le_mul' (le_max_right _ _) (le_max_left _ _)
      _ = max ℵ₀ #ι := mul_eq_self (le_max_left _ _)
  apply localCharacter_le_of_iInter_eq_singleton (le_max_left _ _) hcard
    (fun p : ι × ℕ => U p.1 p.2) (fun p => hU p.1 p.2)
  ext y
  rw [← heq]
  simp only [mem_iInter, hFU, Prod.forall]

/-- Fewer than kappa G-delta conditions cannot isolate a point of character at least kappa. -/
theorem nontrivial_iInter_gdelta {κ : Cardinal.{u}} (hκ : ℵ₀ < κ)
    (hχ : ∀ x : X, κ ≤ localCharacter x) {ι : Type u} (hι : #ι < κ)
    (F : ι → Set X) (hF : ∀ i, IsGδ (F i)) (hne : (⋂ i, F i).Nonempty) :
    (⋂ i, F i).Nontrivial := by
  classical
  by_contra hn
  have hs : (⋂ i, F i).Subsingleton := not_nontrivial_iff.mp hn
  obtain ⟨x, hx⟩ := hne
  have heq : ⋂ i, F i = {x} := hs.eq_singleton_of_mem hx
  have hsmall := (localCharacter_le_of_iInter_gdelta_eq_singleton F hF heq).trans_lt
    (max_lt hκ hι)
  exact hsmall.not_ge (hχ x)

namespace GdeltaSplitting

/-- A pair of disjoint closed G-delta sets. -/
structure Cuts (X : Type u) [TopologicalSpace X] where
  /-- The set on each of the two sides. -/
  carrier : Bool → Set X
  /-- Both sets are closed. -/
  isClosed : ∀ b, IsClosed (carrier b)
  /-- Both sets are countable intersections of opens. -/
  isGdelta : ∀ b, IsGδ (carrier b)
  /-- The two sides are disjoint. -/
  disjoint : Disjoint (carrier false) (carrier true)

/-- A harmless pair of empty sets, used only off the valid recursive histories. -/
def Cuts.empty : Cuts X :=
  ⟨fun _ => ∅, fun _ => isClosed_empty, fun _ => isOpen_empty.isGδ, disjoint_self.mpr rfl⟩

/-- Any two distinct points lie on opposite sides of a closed G-delta pair. -/
theorem exists_cuts {x y : X} (hxy : x ≠ y) :
    ∃ C : Cuts X, x ∈ C.carrier false ∧ y ∈ C.carrier true := by
  obtain ⟨f, hfx, hfy, _⟩ := exists_continuous_zero_one_of_isClosed
    (isClosed_singleton (x := x)) (isClosed_singleton (x := y))
    (disjoint_singleton.mpr hxy)
  have hzero : f x = 0 := hfx (mem_singleton x)
  have hone : f y = 1 := hfy (mem_singleton y)
  let C : Cuts X :=
    { carrier := fun b => f ⁻¹' {if b then (1 : ℝ) else 0}
      isClosed := fun _ => isClosed_singleton.preimage f.continuous
      isGdelta := fun _ => isClosed_singleton.isGδ.preimage f.continuous
      disjoint := by
        apply Set.disjoint_left.mpr
        intro z hz0 hz1
        have h0 : f z = 0 := hz0
        have h1 : f z = 1 := hz1
        exact zero_ne_one (h0.symm.trans h1) }
  exact ⟨C, hzero, hone⟩

/-- A nontrivial set meets both members of a suitable closed G-delta pair. -/
theorem exists_cuts_meeting {S : Set X} (hS : S.Nontrivial) :
    ∃ C : Cuts X, ∀ b, (S ∩ C.carrier b).Nonempty := by
  obtain ⟨x, hx, y, hy, hxy⟩ := hS
  obtain ⟨C, hxC, hyC⟩ := exists_cuts hxy
  refine ⟨C, fun b => ?_⟩
  cases b
  · exact ⟨x, hx, hxC⟩
  · exact ⟨y, hy, hyC⟩

end GdeltaSplitting

end TopologyByExample.CardinalFunctions

end
end _Consolidated_003

-- Source: TopologyByExample.Theorems.BinaryClosedTree
section _Consolidated_004

/-!
# Transfinite binary splitting histories and their branches

Splitting histories record global closed G-delta cuts. A node is the
intersection of the cuts selected by its prefix. Finite subsets of a branch
have a last index; the splitting property at that index and compactness give
all branch intersections. Well-founded induction proves branch separation.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Topology Function

namespace TopologyByExample.CardinalFunctions.BinaryClosedTree

universe u
variable {I X : Type u} [LinearOrder I] [TopologicalSpace X]

/-- The binary choices strictly before a stage. -/
abbrev Prefix (a : I) := Iio a → Bool

/-- Restrict a prefix to an earlier stage. -/
def restrict {a : I} (s : Prefix a) (b : Iio a) : Prefix b.val :=
  fun c => s ⟨c.val, c.property.trans b.property⟩

/-- The cuts prescribed for all nodes before the current stage. -/
abbrev History (X : Type u) [TopologicalSpace X] (a : I) :=
  ∀ b : Iio a, Prefix b.val → GdeltaSplitting.Cuts X

/-- Restrict a history to an earlier stage. -/
def before {a : I} (old : History X a) (b : Iio a) : History X b.val :=
  fun c => old ⟨c.val, c.property.trans b.property⟩

/-- The closed set determined by all choices in a prefix. -/
def piece {a : I} (old : History X a) (s : Prefix a) : Set X :=
  ⋂ b : Iio a, (old b (restrict s b)).carrier (s b)

/-- Every earlier cut meets the node to which it belongs on both sides. -/
def Good {a : I} (old : History X a) : Prop :=
  ∀ b : Iio a, ∀ s : Prefix b.val, ∀ v : Bool,
    (piece (before old b) s ∩ (old b s).carrier v).Nonempty

/-- Every node is closed because all its defining cuts are closed. -/
theorem isClosed_piece {a : I} (old : History X a) (s : Prefix a) :
    IsClosed (piece old s) :=
  isClosed_iInter fun b => (old b (restrict s b)).isClosed (s b)

variable [CompactSpace X] [Nonempty X]

/-- A valid history gives a nonempty node at every prefix, including limit stages. -/
theorem piece_nonempty {a : I} (old : History X a) (hg : Good old) (s : Prefix a) :
    (piece old s).Nonempty := by
  classical
  apply CompactSpace.iInter_nonempty
  · intro b
    exact (old b (restrict s b)).isClosed (s b)
  · intro E
    by_cases he : E.Nonempty
    · let b : Iio a := E.max' he
      obtain ⟨x, hx, hxb⟩ := hg b (restrict s b) (s b)
      refine ⟨x, mem_iInter₂.mpr fun c hc => ?_⟩
      have hcb : c ≤ b := Finset.le_max' E c hc
      rcases lt_or_eq_of_le hcb with hlt | rfl
      · exact mem_iInter.mp hx ⟨c.val, hlt⟩
      · exact hxb
    · have heq : E = ∅ := Finset.not_nonempty_iff_eq_empty.mp he
      simpa only [heq, Finset.notMem_empty, iInter_of_empty, iInter_univ] using
        (univ_nonempty : (Set.univ : Set X).Nonempty)

/-- A full binary cut system on the given well-order. -/
abbrev Tree (I X : Type u) [LinearOrder I] [TopologicalSpace X] :=
  ∀ a : I, Prefix a → GdeltaSplitting.Cuts X

/-- The full tree restricted to all predecessors of one stage. -/
def history (T : Tree I X) (a : I) : History X a := fun b => T b.val

/-- At every node each successor side meets that node. -/
def Valid (T : Tree I X) : Prop :=
  ∀ a : I, ∀ s : Prefix a, ∀ v : Bool,
    (piece (history T a) s ∩ (T a s).carrier v).Nonempty

omit [CompactSpace X] [Nonempty X] in
/-- A valid full tree has a good history at every stage. -/
theorem Valid.good_history {T : Tree I X} (hT : Valid T) (a : I) : Good (history T a) :=
  fun b s v => hT b.val s v

/-- The intersection selected by a complete binary branch. -/
def branch (T : Tree I X) (s : I → Bool) : Set X :=
  ⋂ a, (T a (fun b => s b.val)).carrier (s a)

/-- Every complete branch of a valid tree has a nonempty compact intersection. -/
theorem branch_nonempty {T : Tree I X} (hT : Valid T) (s : I → Bool) :
    (branch T s).Nonempty := by
  classical
  apply CompactSpace.iInter_nonempty
  · intro a
    exact (T a (fun b => s b.val)).isClosed (s a)
  · intro E
    by_cases he : E.Nonempty
    · let a : I := E.max' he
      obtain ⟨x, hx, hxa⟩ := hT a (fun b => s b.val) (s a)
      refine ⟨x, mem_iInter₂.mpr fun b hb => ?_⟩
      have hba : b ≤ a := Finset.le_max' E b hb
      rcases lt_or_eq_of_le hba with hlt | rfl
      · exact mem_iInter.mp hx ⟨b, hlt⟩
      · exact hxa
    · have heq : E = ∅ := Finset.not_nonempty_iff_eq_empty.mp he
      simpa only [heq, Finset.notMem_empty, iInter_of_empty, iInter_univ] using
        (univ_nonempty : (Set.univ : Set X).Nonempty)

/-- Select a point from each full branch intersection. -/
def point {T : Tree I X} (hT : Valid T) (s : I → Bool) : X :=
  (branch_nonempty hT s).choose

/-- The selected branch point belongs to every one of its cuts. -/
theorem point_mem {T : Tree I X} (hT : Valid T) (s : I → Bool) (a : I) :
    point hT s ∈ (T a (fun b => s b.val)).carrier (s a) :=
  mem_iInter.mp (branch_nonempty hT s).choose_spec a

omit [CompactSpace X] [Nonempty X] in
/-- A point cannot belong to two different sides of one cut. -/
theorem eq_of_mem_cuts (C : GdeltaSplitting.Cuts X) {b c : Bool} {x : X}
    (hb : x ∈ C.carrier b) (hc : x ∈ C.carrier c) : b = c := by
  cases b <;> cases c
  · rfl
  · exact (Set.disjoint_left.mp C.disjoint hb hc).elim
  · exact (Set.disjoint_left.mp C.disjoint hc hb).elim
  · rfl

/-- Distinct binary branches give distinct points in a well-ordered valid tree. -/
theorem point_injective [WellFoundedLT I] {T : Tree I X} (hT : Valid T) :
    Injective (point hT) := by
  intro s t hst
  funext a
  induction a using (wellFounded_lt : WellFounded ((· < ·) : I → I → Prop)).induction with
  | h a ih =>
    have hp : (fun b : Iio a => s b.val) = (fun b : Iio a => t b.val) :=
      funext fun b => ih b.val b.property
    apply eq_of_mem_cuts (T a (fun b => s b.val)) (point_mem hT s a)
    rw [hp, hst]
    exact point_mem hT t a

end TopologyByExample.CardinalFunctions.BinaryClosedTree

end
end _Consolidated_004

-- Source: TopologyByExample.Theorems.CechPospisil
section _Consolidated_005

/-!
# The Čech–Pospíšil lower-character theorem

For uncountable kappa, transfinite recursion constructs closed G-delta cuts
at every binary prefix below the initial ordinal of kappa. A node cannot be
a singleton because fewer than kappa G-delta conditions give smaller local
character. Compactness supplies the limit nodes and all full branches. The
countable case uses perfect-set splitting. No regularity of kappa is needed.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Topology Cardinal Function
open scoped Ordinal

namespace TopologyByExample.CardinalFunctions

namespace CechPospisil

open BinaryClosedTree

universe u
variable {X : Type u} [TopologicalSpace X] [CompactSpace X] [T2Space X] [Nonempty X]
    {κ : Cardinal.{u}}

/-- Stages run through the initial ordinal of the lower character bound. -/
abbrev Index (κ : Cardinal.{u}) := κ.ord.ToType

omit [TopologicalSpace X] [CompactSpace X] [T2Space X] [Nonempty X] in
/-- The index type has the prescribed cardinality. -/
theorem cardinal_index (κ : Cardinal.{u}) : #(Index κ) = κ := mk_ord_toType κ

omit [TopologicalSpace X] [CompactSpace X] [T2Space X] [Nonempty X] in
/-- Every proper initial segment has cardinality below the lower character bound. -/
theorem cardinal_initial (a : Index κ) : #(Iio a) < κ := by
  have he : Cardinal.ord #(Index κ) = typeLT (Index κ) := by
    rw [cardinal_index, Ordinal.type_toType]
  simpa only [cardinal_index] using Cardinal.mk_Iio_lt a he

/-- A valid history can be split at every prefix of its next level. -/
theorem exists_next (hκ : ℵ₀ < κ) (hχ : ∀ x : X, κ ≤ localCharacter x)
    (a : Index κ) (old : History X a) (hg : Good old) (s : Prefix a) :
    ∃ C : GdeltaSplitting.Cuts X, ∀ v, (piece old s ∩ C.carrier v).Nonempty := by
  apply GdeltaSplitting.exists_cuts_meeting
  exact nontrivial_iInter_gdelta hκ hχ (cardinal_initial a)
    (fun b => (old b (restrict s b)).carrier (s b))
    (fun b => (old b (restrict s b)).isGdelta (s b)) (piece_nonempty old hg s)

/-- Choose the next full level, with empty cuts only for invalid histories. -/
def next (hκ : ℵ₀ < κ) (hχ : ∀ x : X, κ ≤ localCharacter x)
    (a : Index κ) (old : History X a) : Prefix a → GdeltaSplitting.Cuts X := by
  classical
  exact if hg : Good old then fun s => (exists_next hκ hχ a old hg s).choose
    else fun _ => GdeltaSplitting.Cuts.empty

/-- Every cut chosen on a valid history meets its node on both sides. -/
theorem next_spec (hκ : ℵ₀ < κ) (hχ : ∀ x : X, κ ≤ localCharacter x)
    (a : Index κ) (old : History X a) (hg : Good old) (s : Prefix a) (v : Bool) :
    (piece old s ∩ (next hκ hχ a old s).carrier v).Nonempty := by
  simp only [next, dite_eq_left hg]
  exact (exists_next hκ hχ a old hg s).choose_spec v

/-- The actual transfinite binary splitting construction. -/
def cuts (hκ : ℵ₀ < κ) (hχ : ∀ x : X, κ ≤ localCharacter x) : Tree (Index κ) X :=
  wellFounded_lt.fix fun a old => next hκ hχ a (fun b => old b.val b.property)

/-- The recursive equation at each level of the constructed tree. -/
theorem cuts_eq (hκ : ℵ₀ < κ) (hχ : ∀ x : X, κ ≤ localCharacter x) (a : Index κ) :
    cuts hκ hχ a = next hκ hχ a (history (cuts hκ hχ) a) := by
  rw [cuts, WellFounded.fix_eq]
  rfl

/-- Well-founded induction validates every level, including singular-length limit histories. -/
theorem cuts_valid (hκ : ℵ₀ < κ) (hχ : ∀ x : X, κ ≤ localCharacter x) :
    Valid (cuts hκ hχ) := by
  intro a
  induction a using (wellFounded_lt : WellFounded ((· < ·) : Index κ → Index κ → Prop)).induction
      with
  | h a ih =>
    have hg : Good (history (cuts hκ hχ) a) := fun b s v => ih b.val b.property s v
    intro s v
    rw [cuts_eq]
    exact next_spec hκ hχ a (history (cuts hκ hχ) a) hg s v

/-- The uncountable instance of the lower-character theorem. -/
theorem two_power_le_cardinal (hκ : ℵ₀ < κ) (hχ : ∀ x : X, κ ≤ localCharacter x) :
    2 ^ κ ≤ #X := by
  have hinj := point_injective (cuts_valid hκ hχ)
  calc
    2 ^ κ = #(Index κ → Bool) := by simp
    _ ≤ #X := mk_le_of_injective hinj

end CechPospisil

universe u
variable {X : Type u} [TopologicalSpace X] [CompactSpace X] [T2Space X] [Nonempty X]
    {κ : Cardinal.{u}}

/-- Čech–Pospíšil: compact Hausdorff spaces with character at least kappa everywhere have 2^kappa
points. -/
theorem two_power_le_cardinal_of_le_localCharacter (hκ : ℵ₀ ≤ κ)
    (hχ : ∀ x : X, κ ≤ localCharacter x) : 2 ^ κ ≤ #X := by
  rcases lt_or_eq_of_le hκ with hlt | heq
  · exact CechPospisil.two_power_le_cardinal hlt hχ
  · subst κ
    simpa only [two_power_aleph0] using continuum_le_cardinal_of_aleph0_le_localCharacter hχ

end TopologyByExample.CardinalFunctions

end
end _Consolidated_005

-- Source: TopologyByExample.Theorems.ClosedExtensionObstructions
section _Consolidated_006

/-!
# Arc and biconnectedness obstructions for closed extensions

The new point is isolated and belongs to every nonempty open set. This excludes
arc connectedness and local arc connectedness whenever the original space is nonempty.
Biconnectedness of the extension descends to a preconnected original space.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Topology

namespace TopologyByExample

private theorem not_injectivelyPathConnectedSpace_of_isOpen_singleton {X : Type*}
    [TopologicalSpace X]
    [Nontrivial X] (p : X) (hp : IsOpen ({p} : Set X)) : ¬InjectivelyPathConnectedSpace X := by
  intro h
  obtain ⟨a, ha, b, hb, hab⟩ := nontrivial_open_of_injectivelyPathConnectedSpace hp
      (singleton_nonempty p)
  exact hab (ha.trans hb.symm)

namespace ClosedExtension

variable {X : Type*} [TopologicalSpace X]

/-- The closed extension of a nonempty space is not arc connected. -/
theorem not_injectivelyPathConnectedSpace [Nonempty X] : ¬InjectivelyPathConnectedSpace
    (ClosedExtension X) := by
  obtain ⟨x⟩ := ‹Nonempty X›
  let : Nontrivial (ClosedExtension X) := ⟨⟨point, some x, point_ne_some x⟩⟩
  exact not_injectivelyPathConnectedSpace_of_isOpen_singleton point isOpen_singleton_point

/-- The closed extension of a nonempty space is not locally arc connected. -/
theorem not_locallyInjectivelyPathConnectedSpace [Nonempty X] :
    ¬LocallyInjectivelyPathConnectedSpace (ClosedExtension X) := by
  intro h
  obtain ⟨x⟩ := ‹Nonempty X›
  obtain ⟨V, hV, hxV, -, hA⟩ :=
    h.exists_open (some x) univ isOpen_univ (mem_univ _)
  have hpV : point ∈ V := point_mem_of_isOpen hV ⟨some x, hxV⟩
  let p : V := ⟨point, hpV⟩
  let : Nontrivial V := ⟨⟨p, ⟨some x, hxV⟩,
    fun he ↦ point_ne_some x (congrArg Subtype.val he)⟩⟩
  have hp : IsOpen ({p} : Set V) := by
    convert (isOpen_singleton_point (X := X)).preimage continuous_subtypeVal using 1
    ext z
    simp [p, Subtype.ext_iff]
  exact not_injectivelyPathConnectedSpace_of_isOpen_singleton p hp hA

/-- Failure of total path disconnectedness supplies the nonempty base needed to
exclude arcs in a closed extension. -/
theorem not_injectivelyPathConnectedSpace_of_not_totallyPathDisconnected
    (hX : ¬TotallyPathDisconnectedSpace X) : ¬InjectivelyPathConnectedSpace (ClosedExtension X)
        := by
  rcases isEmpty_or_nonempty X with h | h
  · let := h
    exact (hX inferInstance).elim
  · let := h
    exact not_injectivelyPathConnectedSpace

/-- Failure of total path disconnectedness supplies the nonempty base needed to
exclude local arc connectedness in a closed extension. -/
theorem not_locallyInjectivelyPathConnectedSpace_of_not_totallyPathDisconnected
    (hX : ¬TotallyPathDisconnectedSpace X) : ¬LocallyInjectivelyPathConnectedSpace
        (ClosedExtension X) := by
  rcases isEmpty_or_nonempty X with h | h
  · let := h
    exact (hX inferInstance).elim
  · let := h
    exact not_locallyInjectivelyPathConnectedSpace

/-- A preconnected space whose closed extension is biconnected is biconnected. -/
theorem biconnectedSpace_of_closedExtension [PreconnectedSpace X]
    [BiconnectedSpace (ClosedExtension X)] : BiconnectedSpace X where
  partition_subsingleton s t hs _ht hd hu := by
    have hA : IsPreconnected (some '' s : Set (ClosedExtension X)) :=
      hs.image _ continuous_some.continuousOn
    have hB : IsPreconnected (insert point (some '' t) : Set (ClosedExtension X)) := by
      apply isPreconnected_singleton.subset_closure (singleton_subset_iff.mpr (mem_insert _ _))
      rw [closure_singleton_point]
      exact subset_univ _
    have hdis : Disjoint (some '' s : Set (ClosedExtension X)) (insert point (some '' t)) := by
      apply Set.disjoint_left.mpr
      rintro z ⟨x, hx, rfl⟩ hz
      rcases hz with hz | ⟨y, hy, he⟩
      · exact some_ne_point x hz
      · exact Set.disjoint_left.mp hd hx (some_injective he ▸ hy)
    have hcover : (some '' s ∪ insert point (some '' t) : Set (ClosedExtension X)) = univ := by
      apply eq_univ_of_forall
      intro z
      induction z using ClosedExtension.rec with
      | point => exact Or.inr (mem_insert _ _)
      | coe x =>
        have hx : x ∈ s ∪ t := hu ▸ mem_univ x
        exact hx.elim (fun h ↦ Or.inl ⟨x, h, rfl⟩)
          (fun h ↦ Or.inr (mem_insert_of_mem _ ⟨x, h, rfl⟩))
    rcases BiconnectedSpace.partition_subsingleton _ _ hA hB hdis hcover with h | h
    · exact Or.inl fun x hx y hy ↦ some_injective (h ⟨x, hx, rfl⟩ ⟨y, hy, rfl⟩)
    · exact Or.inr fun x hx y hy ↦ some_injective
        (h (mem_insert_of_mem _ ⟨x, hx, rfl⟩) (mem_insert_of_mem _ ⟨y, hy, rfl⟩))

end ClosedExtension

end TopologyByExample

end
end _Consolidated_006

-- Source: TopologyByExample.Theorems.HSpaceProducts
section _Consolidated_007

/-!
# H-spaces, pointed retracts, products and sums

A section through the unit lets us project the multiplication and both relative unit
homotopies onto a retract. Each factor of a product has such a section.
For a sum it suffices that one summand carry an H-space structure.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

namespace TopologyByExample

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- A retract inherits an H-space structure when its section passes through the unit. -/
theorem admitsHSpace_of_pointed_retract (H : HSpace X) (s : C(Y, X)) (r : C(X, Y))
    (h : Function.LeftInverse r s) (he : s (r H.e) = H.e) : AdmitsHSpaceStructure Y := by
  exact ⟨⟨{
    hmul := ⟨fun p ↦ r (H.hmul (s p.1, s p.2)), by fun_prop⟩
    e := r H.e
    hmul_e_e := by simp [he, H.hmul_e_e]
    eHmul := {
      toContinuousMap := ⟨fun q ↦ r (H.eHmul (q.1, s q.2)), by fun_prop⟩
      map_zero_left := fun y ↦ by simp [he]
      map_one_left := fun y ↦ by simp [h y]
      prop' := fun t y hy ↦ by
        rw [Set.mem_singleton_iff] at hy
        subst y
        change r (H.eHmul (t, s (r H.e))) = r (H.hmul (s (r H.e), s (r H.e)))
        rw [he]
        exact congrArg r (H.eHmul.prop' t H.e (Set.mem_singleton _))
    }
    hmulE := {
      toContinuousMap := ⟨fun q ↦ r (H.hmulE (q.1, s q.2)), by fun_prop⟩
      map_zero_left := fun y ↦ by simp [he]
      map_one_left := fun y ↦ by simp [h y]
      prop' := fun t y hy ↦ by
        rw [Set.mem_singleton_iff] at hy
        subst y
        change r (H.hmulE (t, s (r H.e))) = r (H.hmul (s (r H.e), s (r H.e)))
        rw [he]
        exact congrArg r (H.hmulE.prop' t H.e (Set.mem_singleton _))
    }
  }⟩⟩

/-- Homogeneity lets us arrange for a given section to pass through the unit. -/
theorem admitsHSpace_of_homogeneous_retract [HomogeneousSpace X] [hX : AdmitsHSpaceStructure X]
    (s : C(Y, X)) (r : C(X, Y)) (h : Function.LeftInverse r s) : AdmitsHSpaceStructure Y := by
  obtain ⟨H⟩ := hX.out
  let y := r H.e
  obtain ⟨f, hf⟩ := HomogeneousSpace.out (s y) H.e
  apply admitsHSpace_of_pointed_retract H (f.toContinuousMap.comp s) (r.comp f.symm.toContinuousMap)
  · intro z
    simp [h z]
  · change f (s (r (f.symm H.e))) = H.e
    rw [f.symm_apply_eq.mpr hf.symm, h y, hf]

/-- An arbitrary product admits an H-space structure exactly when all its factors do. -/
theorem pi_admitsHSpaceStructure_iff {ι : Type*} {Z : ι → Type*}
    [∀ i, TopologicalSpace (Z i)] :
    AdmitsHSpaceStructure (∀ i, Z i) ↔ ∀ i, AdmitsHSpaceStructure (Z i) := by
  constructor
  · intro hp i
    classical
    obtain ⟨H⟩ := hp.out
    let s : C(Z i, ∀ j, Z j) := ⟨fun x ↦ Function.update H.e i x, by
      apply continuous_pi
      intro j
      by_cases h : j = i
      · subst j
        simp only [Function.update_self]
        exact continuous_id
      · simp only [Function.update_of_ne h]
        exact continuous_const⟩
    exact admitsHSpace_of_pointed_retract H s ⟨fun g ↦ g i, continuous_apply i⟩
      (fun x ↦ Function.update_self ..) (Function.update_eq_self ..)
  · intro h
    let H (i : ι) : HSpace (Z i) := Classical.choice (h i).out
    exact ⟨⟨{
      hmul := ⟨fun p i ↦ (H i).hmul (p.1 i, p.2 i), continuous_pi fun i ↦ by fun_prop⟩
      e := fun i ↦ (H i).e
      hmul_e_e := funext fun i ↦ (H i).hmul_e_e
      eHmul := {
        toContinuousMap := ⟨fun q i ↦ (H i).eHmul (q.1, q.2 i),
          continuous_pi fun i ↦ by fun_prop⟩
        map_zero_left := fun x ↦ funext fun i ↦ (H i).eHmul.map_zero_left (x i)
        map_one_left := fun x ↦ funext fun i ↦ (H i).eHmul.map_one_left (x i)
        prop' := fun t x hx ↦ by
          rw [Set.mem_singleton_iff] at hx
          subst x
          exact funext fun i ↦ (H i).eHmul.prop' t (H i).e (Set.mem_singleton _)
      }
      hmulE := {
        toContinuousMap := ⟨fun q i ↦ (H i).hmulE (q.1, q.2 i),
          continuous_pi fun i ↦ by fun_prop⟩
        map_zero_left := fun x ↦ funext fun i ↦ (H i).hmulE.map_zero_left (x i)
        map_one_left := fun x ↦ funext fun i ↦ (H i).hmulE.map_one_left (x i)
        prop' := fun t x hx ↦ by
          rw [Set.mem_singleton_iff] at hx
          subst x
          exact funext fun i ↦ (H i).hmulE.prop' t (H i).e (Set.mem_singleton _)
      }
    }⟩⟩

/-- A power indexed by a nonempty set admits an H-space structure iff the base does. -/
theorem power_admitsHSpaceStructure_iff {ι : Type*} [Nonempty ι] :
    AdmitsHSpaceStructure (ι → X) ↔ AdmitsHSpaceStructure X :=
  pi_admitsHSpaceStructure_iff.trans (forall_const ι)

/-- The countable power preserves and reflects admission of an H-space structure. -/
theorem countablePower_admitsHSpaceStructure_iff :
    AdmitsHSpaceStructure (ℕ → X) ↔ AdmitsHSpaceStructure X :=
  power_admitsHSpaceStructure_iff

private theorem continuous_hSpace_sum_right {A B : Type*} [TopologicalSpace A] [TopologicalSpace B]
    {f : A × (X ⊕ Y) → B} (hl : Continuous fun p : A × X ↦ f (p.1, .inl p.2))
    (hr : Continuous fun p : A × Y ↦ f (p.1, .inr p.2)) : Continuous f := by
  let e : A × (X ⊕ Y) ≃ₜ (A × X) ⊕ (A × Y) := Homeomorph.prodSumDistrib
  have h : Continuous (f ∘ e.symm) := continuous_sum_dom.mpr ⟨hl, hr⟩
  simpa [Function.comp_def] using h.comp e.continuous

private theorem continuous_hSpace_sum_left {A B : Type*} [TopologicalSpace A] [TopologicalSpace B]
    {f : (X ⊕ Y) × A → B} (hl : Continuous fun p : X × A ↦ f (.inl p.1, p.2))
    (hr : Continuous fun p : Y × A ↦ f (.inr p.1, p.2)) : Continuous f := by
  let e : (X ⊕ Y) × A ≃ₜ (X × A) ⊕ (Y × A) := Homeomorph.sumProdDistrib
  have h : Continuous (f ∘ e.symm) := continuous_sum_dom.mpr ⟨hl, hr⟩
  simpa [Function.comp_def] using h.comp e.continuous

/-- Extend a multiplication to a disjoint sum by returning the first input in the new summand
whenever at least one input belongs to it. -/
theorem sum_admitsHSpaceStructure_of_left (hX : AdmitsHSpaceStructure X) :
    AdmitsHSpaceStructure (X ⊕ Y) := by
  obtain ⟨H⟩ := hX.out
  exact ⟨⟨{
    hmul := ⟨fun p ↦ Sum.elim
      (fun x ↦ Sum.elim (fun z ↦ Sum.inl (H.hmul (x, z))) Sum.inr p.2) Sum.inr p.1, by
        apply continuous_hSpace_sum_left
        · apply continuous_hSpace_sum_right
          · exact continuous_inl.comp H.hmul.continuous
          · exact continuous_inr.comp continuous_snd
        · exact continuous_inr.comp continuous_fst⟩
    e := Sum.inl H.e
    hmul_e_e := congrArg Sum.inl H.hmul_e_e
    eHmul := {
      toContinuousMap := ⟨fun p ↦ Sum.map (fun x ↦ H.eHmul (p.1, x)) id p.2, by
        apply continuous_hSpace_sum_right
        · exact continuous_inl.comp H.eHmul.continuous
        · exact continuous_inr.comp continuous_snd⟩
      map_zero_left := fun z ↦ by
        cases z with
        | inl x => exact congrArg Sum.inl (H.eHmul.map_zero_left x)
        | inr _ => rfl
      map_one_left := fun z ↦ by
        cases z with
        | inl x => exact congrArg Sum.inl (H.eHmul.map_one_left x)
        | inr _ => rfl
      prop' := fun t z hz ↦ by
        rw [Set.mem_singleton_iff] at hz
        subst z
        exact congrArg Sum.inl (H.eHmul.prop' t H.e (Set.mem_singleton _))
    }
    hmulE := {
      toContinuousMap := ⟨fun p ↦ Sum.map (fun x ↦ H.hmulE (p.1, x)) id p.2, by
        apply continuous_hSpace_sum_right
        · exact continuous_inl.comp H.hmulE.continuous
        · exact continuous_inr.comp continuous_snd⟩
      map_zero_left := fun z ↦ by
        cases z with
        | inl x => exact congrArg Sum.inl (H.hmulE.map_zero_left x)
        | inr _ => rfl
      map_one_left := fun z ↦ by
        cases z with
        | inl x => exact congrArg Sum.inl (H.hmulE.map_one_left x)
        | inr _ => rfl
      prop' := fun t z hz ↦ by
        rw [Set.mem_singleton_iff] at hz
        subst z
        exact congrArg Sum.inl (H.hmulE.prop' t H.e (Set.mem_singleton _))
    }
  }⟩⟩

/-- A disjoint sum admits an H-space structure iff at least one summand does. -/
theorem sum_admitsHSpaceStructure_iff :
    AdmitsHSpaceStructure (X ⊕ Y) ↔ AdmitsHSpaceStructure X ∨ AdmitsHSpaceStructure Y := by
  constructor
  · intro h
    obtain ⟨H⟩ := h.out
    cases he : H.e with
    | inl x =>
      left
      exact admitsHSpace_of_pointed_retract H ⟨Sum.inl, continuous_inl⟩
        ⟨Sum.elim id (fun _ ↦ x), continuous_id.sumElim continuous_const⟩
        (fun _ ↦ rfl) (by rw [he]; rfl)
    | inr y =>
      right
      exact admitsHSpace_of_pointed_retract H ⟨Sum.inr, continuous_inr⟩
        ⟨Sum.elim (fun _ ↦ y) id, continuous_const.sumElim continuous_id⟩
        (fun _ ↦ rfl) (by rw [he]; rfl)
  · rintro (hx | hy)
    · exact sum_admitsHSpaceStructure_of_left hx
    · exact (Homeomorph.admitsHSpaceStructure_iff (Homeomorph.sumComm Y X)).mp
        (sum_admitsHSpaceStructure_of_left hy)

end TopologyByExample

end
end _Consolidated_007

-- Source: TopologyByExample.Theorems.MiscMore
section _Consolidated_008

/-!
# Coherent selection and pointwise group operations

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Filter

namespace TopologyByExample

namespace LexicographicIntegerOmegaOne

/-- The order topology supports coordinatewise addition. -/
theorem admitsGroup : AdmitsTopologicalGroupStructure LexicographicIntegerOmegaOne := by
  let : Group LexicographicIntegerOmegaOne :=
    inferInstanceAs (Group (Multiplicative (OmegaOne → ℤ)))
  refine ⟨⟨inferInstance, ?_⟩⟩
  refine { continuous_mul := ?_, continuous_inv := ?_ }
  · refine continuous_iff_continuousAt.2 fun x ↦ ?_
    apply (nhds_basis (x.1 * x.2)).tendsto_right_iff.2
    intro a _
    filter_upwards [(isOpen_cylinder x.1 a).prod (isOpen_cylinder x.2 a) |>.mem_nhds
      (x := x) ⟨fun _ _ ↦ rfl, fun _ _ ↦ rfl⟩] with y hy i hi
    change y.1 i + y.2 i = x.1 i + x.2 i
    rw [hy.1 i hi, hy.2 i hi]
  · refine continuous_iff_continuousAt.2 fun x ↦ ?_
    apply (nhds_basis x⁻¹).tendsto_right_iff.2
    intro a _
    filter_upwards [(isOpen_cylinder x a).mem_nhds (x := x) (fun _ _ ↦ rfl)] with y hy i hi
    exact congrArg Neg.neg (hy i hi)

end LexicographicIntegerOmegaOne

namespace ClosedExtension

/-- Extending a nontrivial indiscrete space does not create a closed point. -/
theorem noClosedPoint {X : Type*} [TopologicalSpace X] [IndiscreteTopology X] [Nontrivial X] :
    ¬ HasClosedPoint (ClosedExtension X) := by
  rintro ⟨x, hx⟩
  cases x with
  | point =>
    obtain ⟨y⟩ := (inferInstance : Nonempty X)
    exact point_mem_of_isOpen hx.isOpen_compl ⟨some y, some_ne_point _⟩ rfl
  | coe x =>
    have h := hx.preimage continuous_some
    rcases (IndiscreteTopology.isClosed_iff _).1 h with h | h
    · exact (show (some ⁻¹' ({some x} : Set (ClosedExtension X))).Nonempty from ⟨x, rfl⟩).ne_empty h
    · obtain ⟨y, hy⟩ := exists_ne x
      exact hy (some_injective ((Set.eq_univ_iff_forall.mp h) y))

/-- Neither of the original points nor the new point is closed. -/
theorem pair_noClosedPoint : ¬ HasClosedPoint (ClosedExtension (WithTopology Bool ⊤)) :=
  noClosedPoint

end ClosedExtension

namespace Fortissimo

open CoverGames OmegaOne

private def extras (a b : OmegaOne) (n : ℕ) :=
  {i | i < a ∧ coherentSeq a i ≤ n} ∪
    {i | i < a ∧ i < b ∧ coherentSeq a i ≠ coherentSeq b i}

private theorem finite_extras (a b : OmegaOne) (n : ℕ) : (extras a b n).Finite := by
  apply (finite_coherentSeq_le a n).union
  rcases lt_trichotomy a b with h | rfl | h
  · exact (finite_coherentSeq_ne h).subset fun _ hi ↦ ⟨hi.1, Ne.symm hi.2.2⟩
  · simp
  · exact (finite_coherentSeq_ne h).subset fun _ hi ↦ hi.2

/-- Remembering just the last cover suffices to stabilize the coherent ranks
of points missed so far. -/
theorem twoMarkov : Wins .point .fin .two (Fortissimo OmegaOne) := by
  classical
  have hsel (u : Set (Set (Fortissimo OmegaOne))) (x : Fortissimo OmegaOne) :
      ∃ s, Legal .point u → s ∈ u ∧ x ∈ s := by
    by_cases h : Legal .point u
    · obtain ⟨s, hs, hx⟩ := h.2.2.2 {x} ⟨x, rfl⟩
      exact ⟨s, fun _ ↦ ⟨hs, hx rfl⟩⟩
    · exact ⟨∅, fun hu ↦ (h hu).elim⟩
  choose f hf using hsel
  have hb (u : Set (Set (Fortissimo OmegaOne))) :
      ∃ a : OmegaOne, Legal .point u → ∀ i, some i ∉ f u point → i < a := by
    by_cases h : Legal .point u
    · obtain ⟨hs, hp⟩ := hf u point h
      obtain ⟨a, ha⟩ := bddAbove_of_countable (isOpen_iff.mp (h.2.1 _ hs) hp)
      obtain ⟨b, hab⟩ := exists_gt a
      exact ⟨b, fun _ _ hx ↦ (ha hx).trans_lt hab⟩
    · exact ⟨⊥, fun hu ↦ (h hu).elim⟩
  choose a ha using hb
  let F := fun (U : ℕ → Set (Set (Fortissimo OmegaOne))) (n : ℕ) ↦
    insert (f (U n) point) ((fun i ↦ f (U n) (some i)) ''
      extras (a (U n)) (a (U (n - 1))) n)
  refine ⟨F, ?_, fun U hU ↦ ⟨fun n ↦ ?_, ?_⟩⟩
  · intro U V n h
    have e := h (n - 1) (by change n - 1 = n ∨ n - 1 + 1 = n; omega)
    unfold F
    rw [h n (Or.inl rfl), e]
  · refine ⟨?_, ((finite_extras _ _ _).image _).insert _⟩
    rintro s (rfl | ⟨i, _, rfl⟩)
    · exact (hf _ _ (hU n)).1
    · exact (hf _ _ (hU n)).1
  · rintro s ⟨x, rfl⟩
    by_contra! h
    have miss (n : ℕ) : x ∉ f (U n) point :=
      fun hx ↦ h _ (mem_iUnion.mpr ⟨n, Or.inl rfl⟩) (singleton_subset_iff.mpr hx)
    cases x with
    | point => exact miss 0 (hf _ _ (hU 0)).2
    | coe i =>
      have hi n := ha _ (hU n) i (miss n)
      have out (n : ℕ) : i ∉ extras (a (U n)) (a (U (n - 1))) n :=
        fun he ↦ h _ (mem_iUnion.mpr ⟨n, Or.inr ⟨i, he, rfl⟩⟩)
          (singleton_subset_iff.mpr (hf _ (some i) (hU n)).2)
      have eq (n : ℕ) : coherentSeq (a (U n)) i = coherentSeq (a (U 0)) i := by
        induction n with
        | zero => rfl
        | succ n ih =>
          exact Eq.trans (not_ne_iff.mp fun hn ↦ out (n + 1) (Or.inr ⟨hi _, hi n, hn⟩)) ih
      exact out _ (Or.inl ⟨hi _, (eq _).le⟩)

end Fortissimo

end TopologyByExample

end
end _Consolidated_008

-- Source: TopologyByExample.Theorems.MiscMorePol
section _Consolidated_009

/-!
# Perfect normality of Pol’s space

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Filter

namespace TopologyByExample

namespace Pol

private theorem sigma_clopen {U : Set Space} (ho : IsOpen U) :
    ∃ B : ℕ → Set Space, (∀ n, IsClopen (B n)) ∧ U = ⋃ n, B n := by
  choose G hg hc using countable_cells (fun x _ ↦ x ∈ U)
  let k (n : ℕ) := n.unpair.1
  let j (n : ℕ) := n.unpair.2
  let B (n : ℕ) := {x | x ∈ G (k n) (pre (k n) x) (j n)}
  have hB (n : ℕ) : IsClopen (B n) := by
    have hopen (F : (Fin (k n) → Level) → Set Space) (hF : ∀ p, IsOpen (F p)) :
        IsOpen {x | x ∈ F (pre (k n) x)} := by
      apply isOpen_iff_forall_mem_open.mpr
      intro x hx
      refine ⟨{y | pre (k n) y = pre (k n) x} ∩ F (pre (k n) x),
        fun y hy ↦ ?_, (pre_clopen _ _).isOpen.inter (hF _), rfl, hx⟩
      change y ∈ F (pre (k n) y)
      rw [show pre (k n) y = pre (k n) x from hy.1]
      exact hy.2
    exact ⟨isOpen_compl_iff.mp (hopen (fun p ↦ (G _ p (j n))ᶜ)
      fun p ↦ (hg _ _ _).1.isClosed.isOpen_compl),
      hopen (fun p ↦ G _ p (j n)) fun p ↦ (hg _ _ _).1.isOpen⟩
  refine ⟨B, hB, Subset.antisymm (fun x hx ↦ ?_) (iUnion_subset fun n x hx ↦ ?_)⟩
  · obtain ⟨l, a, ha, hsub⟩ := local_basis ho hx
    obtain ⟨i, hi⟩ := hc l (pre l x) a (fun _ hy _ _ ↦ hsub hy)
      x ⟨ha, fun _ ↦ rfl⟩
    have he := congrArg (fun a : ℕ × ℕ ↦ x ∈ G a.1 (pre a.1 x) a.2) (Nat.unpair_pair l i)
    exact mem_iUnion.mpr ⟨Nat.pair l i, he.mpr hi⟩
  · exact (hg (k n) (pre (k n) x) (j n)).2 x hx x hx

/-- Every open set is a countable union of clopens. -/
theorem perfectlyNormalT1 : PerfectlyNormalSpace Space ∧ T1Space Space := by
  let _ := strongCollectionwise
  let _ := collectionwise_of_strongCollectionwise (X := Space)
  refine ⟨{ closed_gdelta := ?_ }, ⟨fun x ↦ ?_⟩⟩
  · intro F hF
    obtain ⟨B, hB, he⟩ := sigma_clopen hF.isOpen_compl
    rw [← compl_compl F, he, compl_iUnion]
    exact IsGδ.iInter fun n ↦ (hB n).isClosed.isOpen_compl.isGδ
  · have he : ({x} : Set Space) = ⋂ k : ℕ, {y | pre k y = pre k x} := by
      ext y
      refine ⟨fun h ↦ mem_iInter.mpr fun _ ↦ congrArg _ (show y = x from h), fun h ↦ ?_⟩
      have eq : y.coord = x.coord :=
        funext fun n ↦ congrFun (mem_iInter.mp h (n+1)) ⟨n, Nat.lt_succ_self _⟩
      cases x
      cases y
      cases eq
      rfl
    rw [he]
    exact isClosed_iInter fun k ↦ (pre_clopen _ _).isClosed

end Pol

end TopologyByExample

end
end _Consolidated_009

-- Source: TopologyByExample.Theorems.PointwiseHSpace
section _Consolidated_010

/-!
# H-space structures on pointwise function spaces

The multiplication and the two unit homotopies on the codomain act pointwise on continuous
maps. Continuity of these operations can be tested at each evaluation.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

namespace TopologyByExample.PointwiseFunctionSpace

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- An H-space structure on the codomain induces one on the pointwise function space. -/
theorem admitsHSpaceStructure (h : AdmitsHSpaceStructure Y) :
    AdmitsHSpaceStructure (PointwiseFunctionSpace X Y) := by
  obtain ⟨H⟩ := h.out
  have ev (x : X) : Continuous fun f : PointwiseFunctionSpace X Y ↦ f.toFun x :=
    (continuous_apply x).comp isEmbedding_toFun.continuous
  exact ⟨⟨{
    hmul := ⟨fun p ↦ ⟨H.hmul.comp (p.1.toContinuousMap.prodMk p.2.toContinuousMap)⟩,
      continuous_induced_rng.mpr (continuous_pi fun x ↦
        H.hmul.continuous.comp (((ev x).comp continuous_fst).prodMk
          ((ev x).comp continuous_snd)))⟩
    e := ⟨ContinuousMap.const X H.e⟩
    hmul_e_e := isEmbedding_toFun.injective (funext fun _ ↦ H.hmul_e_e)
    eHmul := {
      toContinuousMap := ⟨fun p ↦ ⟨⟨fun x ↦ H.eHmul (p.1, p.2.toFun x),
        H.eHmul.continuous.comp (continuous_const.prodMk p.2.toContinuousMap.continuous)⟩⟩,
        continuous_induced_rng.mpr (continuous_pi fun x ↦
          H.eHmul.continuous.comp (continuous_fst.prodMk ((ev x).comp continuous_snd)))⟩
      map_zero_left := fun f ↦ isEmbedding_toFun.injective
        (funext fun x ↦ H.eHmul.map_zero_left (f.toFun x))
      map_one_left := fun f ↦ isEmbedding_toFun.injective
        (funext fun x ↦ H.eHmul.map_one_left (f.toFun x))
      prop' := fun t f hf ↦ by
        rw [Set.mem_singleton_iff] at hf
        subst f
        exact isEmbedding_toFun.injective
          (funext fun _ ↦ H.eHmul.prop' t H.e (Set.mem_singleton _))
    }
    hmulE := {
      toContinuousMap := ⟨fun p ↦ ⟨⟨fun x ↦ H.hmulE (p.1, p.2.toFun x),
        H.hmulE.continuous.comp (continuous_const.prodMk p.2.toContinuousMap.continuous)⟩⟩,
        continuous_induced_rng.mpr (continuous_pi fun x ↦
          H.hmulE.continuous.comp (continuous_fst.prodMk ((ev x).comp continuous_snd)))⟩
      map_zero_left := fun f ↦ isEmbedding_toFun.injective
        (funext fun x ↦ H.hmulE.map_zero_left (f.toFun x))
      map_one_left := fun f ↦ isEmbedding_toFun.injective
        (funext fun x ↦ H.hmulE.map_one_left (f.toFun x))
      prop' := fun t f hf ↦ by
        rw [Set.mem_singleton_iff] at hf
        subst f
        exact isEmbedding_toFun.injective
          (funext fun _ ↦ H.hmulE.prop' t H.e (Set.mem_singleton _))
    }
  }⟩⟩

end TopologyByExample.PointwiseFunctionSpace

end
end _Consolidated_010

-- Source: TopologyByExample.Theorems.ProductTransfersExtra
section _Consolidated_011

/-!
# Additional product transfer theorems

This file exposes two high-yield product transfers:

* `locallyInjectivelyPathConnectedSpace_preconnected_prod_indiscrete` (and its symmetric form):
  the product of a nontrivial connected locally arc-connected space with an indiscrete
  space is locally arc connected.
* `normalSpace_prod_of_compact_regular_secondCountable_left`: symmetric form of
  Dowker's compact-metric product normality theorem.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Topology

namespace TopologyByExample

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- Every nonempty open subset of a nontrivial connected T₁ space has at least two points. -/
theorem nontrivial_open_of_t1_preconnected [T1Space X] [PreconnectedSpace X] [Nontrivial X]
    {U : Set X} (hU : IsOpen U) (hne : U.Nonempty) : U.Nontrivial := by
  by_contra h
  obtain ⟨x, hx⟩ := hne
  have hs : U.Subsingleton := fun a ha b hb ↦ by
    by_contra hab
    exact h ⟨a, ha, b, hb, hab⟩
  have heq : U = {x} := Subset.antisymm (fun y hy ↦ hs hy hx) (singleton_subset_iff.mpr hx)
  have hcl : IsClosed U := heq ▸ isClosed_singleton
  have hall : U = univ := IsClopen.eq_univ ⟨hcl, hU⟩ ⟨x, hx⟩
  obtain ⟨y, hy⟩ := exists_ne x
  have : y ∈ ({x} : Set X) := heq ▸ (hall ▸ mem_univ y)
  exact hy this

/-- A nontrivial connected T₁ locally arc-connected space remains locally arc connected
when multiplied by an indiscrete space. -/
theorem locallyInjectivelyPathConnectedSpace_t1_preconnected_prod_indiscrete
    [T1Space X] [PreconnectedSpace X] [LocallyInjectivelyPathConnectedSpace X] [Nontrivial X]
    [IndiscreteTopology Y] : LocallyInjectivelyPathConnectedSpace (X × Y) :=
  locallyInjectivelyPathConnectedSpace_prod_indiscrete fun _ hU hne ↦
    nontrivial_open_of_t1_preconnected hU hne

/-- An indiscrete space times a nontrivial connected T₁ locally arc-connected space is
locally arc connected. -/
theorem locallyInjectivelyPathConnectedSpace_indiscrete_prod_t1_preconnected
    [IndiscreteTopology X] [T1Space Y] [PreconnectedSpace Y]
        [LocallyInjectivelyPathConnectedSpace Y]
    [Nontrivial Y] : LocallyInjectivelyPathConnectedSpace (X × Y) :=
  (Homeomorph.locallyInjectivelyPathConnectedSpace_iff (Homeomorph.prodComm X Y)).mpr
    locallyInjectivelyPathConnectedSpace_t1_preconnected_prod_indiscrete

/-- Symmetric form of Dowker's compact-metric product normality theorem. -/
theorem normalSpace_prod_of_compact_regular_secondCountable_left
    [CompactSpace X] [RegularSpace X] [SecondCountableTopology X]
    [NormalSpace Y] [CountablyParacompactSpace Y] : NormalSpace (X × Y) :=
  (Homeomorph.normalSpace_iff (Homeomorph.prodComm X Y)).mpr
    normalSpace_prod_of_countablyParacompactSpace

end TopologyByExample

end
end _Consolidated_011

-- Source: TopologyByExample.Theorems.ProximalDiagonal
section _Consolidated_012

/-!
# Proximal spaces are strongly collectionwise normal

Run the winning strategy on two plays which agree in every even round.
A locally finite splitting can stop when a set has its square inside the
given diagonal neighbourhood. On an infinite branch the two plays must
have a common limit, which rules out bad pairs on every odd round.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

noncomputable section

open Filter Set Topology TopologicalSpace UniformSpace
open scoped Uniformity

namespace TopologyByExample.ProximalSpace

universe u

variable {X : Type u} [TopologicalSpace X]

private theorem root_of_small_cover {ι : Type*} [NormalSpace X] (R : X → X → Prop)
    (U : ι → Set X) (ho : ∀ i, IsOpen (U i)) (hu : ⋃ i, U i = univ)
    (hf : LocallyFinite U) (hs : ∀ i, ∀ x ∈ U i, ∀ y ∈ U i, R x y) :
    ∃ S, DiagonalNeighbourhood S ∧ ∀ x y z, S x y → S y z → R x z := by
  obtain ⟨C, hc, hC, hsub⟩ := exists_iUnion_eq_closed_subset ho hf.point_finite hu
  let S (x y : X) := ∀ i, (x ∈ C i → y ∈ U i) ∧ (y ∈ C i → x ∈ U i)
  refine ⟨S, fun x ↦ ?_, fun x y z hxy hyz ↦ ?_⟩
  · let A := {i | x ∈ C i}
    let W := (⋂ i ∈ A, U i) ∩ (⋃ i : ↥(Aᶜ), C i)ᶜ
    have hf' := hf.subset hsub
    have hw : IsOpen W := ((hf'.point_finite x).isOpen_biInter fun i _ ↦ ho i).inter
      (((hf'.comp_injective (g := fun i : ↥(Aᶜ) ↦ i.val) Subtype.val_injective).isClosed_iUnion
        (fun _ ↦ hC _)).isOpen_compl)
    refine ⟨W, hw, ⟨mem_iInter₂.mpr (fun i hi ↦ hsub i hi), ?_⟩, fun y hy z hz i ↦ ?_⟩
    · exact fun h ↦ by obtain ⟨i, hi⟩ := mem_iUnion.mp h; exact i.property hi
    have aux (a b : X) (ha : a ∈ W) (hb : b ∈ W) (h : a ∈ C i) : b ∈ U i := by
      have hi : i ∈ A := by_contra fun hn ↦ ha.2 (mem_iUnion.mpr ⟨⟨i, hn⟩, h⟩)
      exact mem_iInter₂.mp hb.1 i hi
    exact ⟨aux y z hy hz, aux z y hz hy⟩
  obtain ⟨i, hi⟩ := iUnion_eq_univ_iff.mp hc y
  exact hs i x ((hxy i).2 hi) z ((hyz i).1 hi)

private def mix (s : ℕ → X × X) (n : ℕ) : X :=
  if n % 2 = 0 then (s n).1 else (s n).2

private theorem common [RegularSpace X] (R : X → X → Prop) (hr : DiagonalNeighbourhood R)
    (s : ℕ → X × X) {a b : X}
    (ha : Tendsto (fun n ↦ (s n).1) atTop (𝓝 a))
    (hb : Tendsto (mix s) atTop (𝓝 b)) : ∃ n, R (s n).1 (s n).2 := by
  have ht : Tendsto (fun n : ℕ ↦ 2 * n) atTop atTop :=
    tendsto_atTop_mono (fun n ↦ by change n ≤ 2 * n; omega) tendsto_id
  have he : (fun n : ℕ ↦ (s n).1) ∘ (fun n ↦ 2 * n) = mix s ∘ (fun n ↦ 2 * n) := by
    ext n
    simp [mix]
  have h := ha.comp ht
  rw [he] at h
  have heq : 𝓝 a = 𝓝 b := tendsto_nhds_unique_inseparable h (hb.comp ht)
  rw [← heq] at hb
  obtain ⟨U, ho, hu, hU⟩ := hr a
  obtain ⟨k, hk⟩ := eventually_atTop.mp
    ((ha.eventually (ho.eventually_mem hu)).and (hb.eventually (ho.eventually_mem hu)))
  let n := 2 * k + 1
  obtain ⟨h₁, h₂⟩ := hk n (by unfold n; omega)
  rw [mix, ite_eq_right (by unfold n; omega)] at h₂
  exact ⟨n, hU _ h₁ _ h₂⟩

private theorem prod_finite {V : X → Set X} (hf : LocallyFinite V) :
    LocallyFinite (fun i : X × X ↦ V i.1 ×ˢ V i.2) := by
  rintro ⟨x, y⟩
  obtain ⟨U, hu, hU⟩ := hf x
  obtain ⟨W, hw, hW⟩ := hf y
  refine ⟨U ×ˢ W, prod_mem_nhds hu hw, (hU.prod hW).subset ?_⟩
  rintro i ⟨p, hp, hp'⟩
  exact ⟨⟨p.1, hp.1, hp'.1⟩, ⟨p.2, hp.2, hp'.2⟩⟩

private def diag (L : Set (X × X)) : Set X := {x | (x, x) ∈ L}

/-- Every diagonal neighbourhood on a proximal space admits a locally finite
open cover by sets whose squares are inside the neighbourhood. -/
public theorem diagonal_cover [h : ProximalSpace X] (R : X → X → Prop)
    (hr : DiagonalNeighbourhood R) :
    ∃ (ι : Type u) (U : ι → Set X), (∀ i, IsOpen (U i)) ∧ ⋃ i, U i = univ ∧
      LocallyFinite U ∧ ∀ i, ∀ x ∈ U i, ∀ y ∈ U i, R x y := by
  classical
  cases isEmpty_or_nonempty X with
  | inl he =>
    exact ⟨X, fun _ ↦ ∅, fun _ ↦ isOpen_empty, eq_univ_of_forall fun x ↦ isEmptyElim x,
      fun x ↦ isEmptyElim x, fun i ↦ isEmptyElim i⟩
  | inr he =>
  let x₀ := he.some
  obtain ⟨u, heq, D, hu, win⟩ := h.out
  subst_vars
  choose V ho hv hf hs using fun n (t : ℕ → X × X) ↦ small_cover
    (inter_mem (hu n (past (fun k ↦ (t k).1) n)) (hu n (past (mix t) n)))
  let stop (L : Set (X × X)) := ∀ x ∈ diag L, ∀ y ∈ diag L, R x y
  have ex (L : Set (X × X)) : ∃ p : X × X, ¬stop L →
      p.1 ∈ diag L ∧ p.2 ∈ diag L ∧ ¬R p.1 p.2 := by
    by_cases hl : stop L
    · exact ⟨(x₀, x₀), fun hn ↦ (hn hl).elim⟩
    unfold stop at hl
    push Not at hl
    obtain ⟨x, hx, y, hy, hn⟩ := hl
    exact ⟨(x, y), fun _ ↦ ⟨hx, hy, hn⟩⟩
  choose pick hp using ex
  let T : Splitting (X × X) :=
    ⟨fun n t i ↦ V n t i.1 ×ˢ V n t i.2, stop, fun _ ↦ pick,
      fun n t i ↦ (ho n t i.1).prod (ho n t i.2),
      fun n t ↦ iUnion_eq_univ_iff.mpr fun p ↦ by
        obtain ⟨i, hi⟩ := iUnion_eq_univ_iff.mp (hv n t) p.1
        obtain ⟨j, hj⟩ := iUnion_eq_univ_iff.mp (hv n t) p.2
        exact ⟨(i, j), hi, hj⟩, fun n t ↦ prod_finite (hf n t)⟩
  let t₀ : ℕ → X × X := fun _ ↦ (x₀, x₀)
  have good (z : X) : T.Good (z, z) 0 t₀ univ := by
    by_contra hb
    obtain ⟨s, U, hall⟩ := T.branch hb
    let a (n : ℕ) := (s n).1
    let b := mix s
    have pair (n : ℕ) :
        a n ∈ diag (U (n + 1)) ∧ b n ∈ diag (U (n + 1)) ∧ ¬R (s n).1 (s n).2 := by
      obtain ⟨hn, _, _, _, he⟩ := hall n
      have hh := hp _ hn
      change s n = pick _ at he
      unfold a b mix
      rw [he]
      split <;> exact ⟨hh.1, by tauto, hh.2.2⟩
    have legal (n : ℕ) (x y : X) (hx : x ∈ diag (U (n + 1)))
        (hy : (y, y) ∈ closure (U (n + 1))) :
        (x, y) ∈ D n (past a n) ∩ D n (past b n) := by
      obtain ⟨i, hi⟩ := (hall n).2.2.2.1
      let t := fun k ↦ if k < n then s k else t₀ k
      have ha : past (fun k ↦ (t k).1) n = past a n := by
        ext k
        simp [past, t, a]
      have hb : past (mix t) n = past b n := by
        ext k
        simp [past, t, b, mix]
      rw [← ha, ← hb]
      have hy' : (y, y) ∈ closure (V n t i.1 ×ˢ V n t i.2) := closure_mono hi hy
      rw [closure_prod_eq] at hy'
      exact hs n t i.1 _ (subset_closure (hi (a := (x, x)) hx).1) _ hy'.1
    obtain ⟨x, hx⟩ := win a (fun n ↦ (legal n _ _ (pair n).1
      (subset_closure ((hall (n + 1)).2.2.1 (pair (n + 1)).1))).1) z
      fun n ↦ (legal n _ _ (pair n).1 (hall n).2.1).1
    obtain ⟨y, hy⟩ := win b (fun n ↦ (legal n _ _ (pair n).2.1
      (subset_closure ((hall (n + 1)).2.2.1 (pair (n + 1)).2.1))).2) z
      fun n ↦ (legal n _ _ (pair n).2.1 (hall n).2.1).2
    obtain ⟨n, hn⟩ := common R hr s hx hy
    exact (pair n).2.2 hn
  let F := {L | T.Leaf 0 t₀ univ L}
  refine ⟨F, fun L ↦ diag L.val, fun L ↦ ?_, iUnion_eq_univ_iff.mpr fun z ↦ ?_,
    fun z ↦ ?_, fun L ↦ (T.leaf_spec L.property isOpen_univ).2.2⟩
  · exact (T.leaf_spec L.property isOpen_univ).2.1.preimage (continuous_id.prodMk continuous_id)
  · obtain ⟨L, hL, hz⟩ := (good z).1 trivial
    exact ⟨⟨L, hL⟩, hz⟩
  obtain ⟨W, hw, hfin⟩ := (good z).2
  refine ⟨diag W, (continuous_id.prodMk continuous_id).continuousAt hw,
    (hfin.preimage (f := fun L : F ↦ L.val) Subtype.val_injective.injOn).subset ?_⟩
  rintro L ⟨p, hp, hp'⟩
  exact ⟨L.property, (p, p), hp, hp'⟩

/-- Proximal spaces are strongly collectionwise normal. -/
public theorem stronglyCollectionwiseNormal [ProximalSpace X] :
    StronglyCollectionwiseNormalSpace X := by
  have := collectionwiseNormal (X := X)
  constructor
  intro R hr
  obtain ⟨_, U, ho, hu, hf, hs⟩ := diagonal_cover R hr
  exact root_of_small_cover R U ho hu hf hs

end TopologyByExample.ProximalSpace

end
end _Consolidated_012

-- Source: TopologyByExample.Theorems.SelectivePoints
section _Consolidated_013

/-!
# Selectivity and P-points of the remainder

A selective free ultrafilter is a P-point of the Stone–Čech remainder, and hence
a weak P-point. These implications do not identify the three notions and do
not assert the existence of a selective ultrafilter.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section
open Set Filter Topology
namespace TopologyByExample.UltrafilterProperties
open StoneCechRemainder SpecialPoints

/-- A selective free ultrafilter is a topological P-point of the remainder. -/
theorem IsSelective.isPPoint {p : StoneCechRemainder} (hp : IsSelective p.val) : IsPPoint p := by
  classical
  refine ⟨fun S hS hSn ↦ ?_⟩
  cases S.eq_empty_or_nonempty with
  | inl h => simp [h]
  | inr h =>
    let : Countable S := hS.to_subtype
    let : Nonempty S := h.to_subtype
    let : Encodable S := Encodable.ofCountable S
    let e : ℕ → S := fun n ↦ (Encodable.decode (α := S) n).getD (Classical.arbitrary S)
    have he : Function.Surjective e := fun s ↦ ⟨Encodable.encode s, by simp [e]⟩
    have hb (s : S) : ∃ A : Set ℕ, A ∈ p.val ∧ basicSet A ⊆ s.val := by
      obtain ⟨_, ⟨A, rfl⟩, hpA, hAs⟩ :=
        isTopologicalBasis_basic.mem_nhds_iff.mp (hSn s.val s.property)
      exact ⟨A, hpA, hAs⟩
    choose A hA hAs using hb
    obtain ⟨H, hH, hHA⟩ := hp.pseudointersection (fun n ↦ A (e n)) (fun n ↦ hA (e n))
    apply mem_of_superset ((isClopen_basicSet H).isOpen.mem_nhds hH)
    intro q hq
    apply mem_sInter.mpr
    intro s hs
    obtain ⟨n, hn⟩ := he ⟨s, hs⟩
    exact hAs ⟨s, hs⟩ ((basic_subset_iff H (A ⟨s, hs⟩)).mpr
      (by simpa only [hn] using hHA n) hq)

/-- A selective free ultrafilter is also a weak P-point of the remainder. -/
theorem IsSelective.isWeakPPoint {p : StoneCechRemainder} (hp : IsSelective p.val) :
    IsWeakPPoint p := hp.isPPoint.isWeakPPoint

end TopologyByExample.UltrafilterProperties

end
end _Consolidated_013

-- Source: TopologyByExample.Theorems.DistanceRamsey
section _Consolidated_014

/-!
# Distance colourings detect selectivity

Following Mira, *ℤ-Ramsey ultrafilters, distinct distances, and selectivity*
(https://github.com/Mira-Cult/math/tree/8bc23435450aedaf8129b23060f337bc13eb6cc9/notes/set-theory/z-ramsey-ultrafilters),
we prove the natural-number and integer versions. A ternary colouring forces eventual
congruence. A second colouring then gives a member on which each positive
distance identifies its endpoints. This is an independent formalization.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Filter
namespace TopologyByExample.UltrafilterProperties

/-- Every two-colouring of distances is constant on the positive gaps of some member. -/
def IsDistanceRamsey (U : Ultrafilter ℕ) : Prop :=
  ∀ C : Set ℕ, ∃ A ∈ U, ∃ b : Prop, ∀ x ∈ A, ∀ y ∈ A, x < y → (y - x ∈ C ↔ b)

private def digit (n : ℕ) : Prop :=
  if 0 < n ∧ n % 3 = 0 then digit (n / 3) else n % 3 = 1
termination_by n
decreasing_by omega

/-- Two gaps with the same first nonzero ternary digit cannot cancel at that digit. -/
private theorem no_cancel {a b : ℕ} (ha : 0 < a) (hb : 0 < b)
    (he : digit a ↔ digit b) (k : ℕ) (hs : 3 ^ k ∣ a + b) : 3 ^ k ∣ a := by
  induction k generalizing a b with
  | zero => simp
  | succ k ih =>
    rw [pow_succ'] at hs ⊢
    obtain ⟨t, ht⟩ := hs
    rw [mul_assoc] at ht
    have h : (a + b) % 3 = 0 := by rw [ht, Nat.mul_mod_right]
    rw [digit.eq_def a, digit.eq_def b] at he
    have ha' : a % 3 = 0 := by
      by_contra hn
      rw [ite_eq_right (by omega), ite_eq_right (by omega)] at he
      omega
    have hb' : b % 3 = 0 := by omega
    rw [ite_eq_left ⟨ha, ha'⟩, ite_eq_left ⟨hb, hb'⟩] at he
    obtain ⟨u, hu⟩ := ih (a := a / 3) (b := b / 3) (by omega) (by omega) he
      ⟨t, by omega⟩
    exact ⟨u, by rw [mul_assoc]; omega⟩

open StoneCechRemainder

private theorem later {p : StoneCechRemainder} {A : Set ℕ} (hA : A ∈ p.val) (n : ℕ) :
    ∃ x ∈ A, n < x :=
  (show A.Infinite from fun hf ↦ notMem_of_finite p hf hA).exists_gt n

private theorem congruent_tail {p : StoneCechRemainder} (hp : IsDistanceRamsey p.val) :
    ∃ A ∈ p.val, ∀ k : ℕ, ∃ N : ℕ, ∀ x ∈ A, ∀ y ∈ A,
      N < x → x < y → 3 ^ k ∣ y - x := by
  obtain ⟨A, hA, b, h⟩ := hp {n | digit n}
  refine ⟨A, hA, fun k ↦ ?_⟩
  let r (x : ℕ) : Fin (3 ^ k) := ⟨x % 3 ^ k, Nat.mod_lt _ (by positivity)⟩
  obtain ⟨i, hi⟩ := exists_constant_member (U := p.val) r
  obtain ⟨u, hu, -⟩ := later (p := p) (inter_mem hA hi) 0
  have aux (v : ℕ) (hv : v ∈ A) (huv : u < v) : 3 ^ k ∣ v - u := by
    obtain ⟨w, hw, hvw⟩ := later (p := p) (inter_mem hA hi) v
    have hm : u ≡ w [MOD 3 ^ k] :=
      congrArg Fin.val ((show r u = i from hu.2).trans (show r w = i from hw.2).symm)
    apply no_cancel (b := w - v) (by omega) (by omega)
      ((h u hu.1 v hv huv).trans (h v hv w hw.1 hvw).symm)
    rw [show v - u + (w - v) = w - u by omega]
    exact (Nat.modEq_iff_dvd' (by omega : u ≤ w)).mp hm
  refine ⟨u, fun x hx y hy hux hxy ↦ ?_⟩
  rw [show y - x = y - u - (x - u) by omega]
  exact Nat.dvd_sub (aux y hy (by omega)) (aux x hx hux)

/-- On a suitable member every increasing pair more than doubles. -/
theorem IsDistanceRamsey.doubling {p : StoneCechRemainder} (hp : IsDistanceRamsey p.val) :
    ∃ H ∈ p.val, ∀ x ∈ H, ∀ y ∈ H, x < y → 2 * x < y := by
  obtain ⟨A, hA, ht⟩ := congruent_tail hp
  let C := {d : ℕ | ∃ x ∈ A, ∃ y ∈ A, x < y ∧ y ≤ 2 * x ∧ y - x = d}
  obtain ⟨B, hB, b, h⟩ := hp C
  have hn : ¬ b := by
    intro hb
    obtain ⟨x, hx, -⟩ := later (p := p) hB 0
    obtain ⟨y, hy, hxy⟩ := later (p := p) hB x
    obtain ⟨N, hN⟩ := ht y
    obtain ⟨z, hz, hz'⟩ := later (p := p) hB (N + y)
    have aux (u : ℕ) (hu : u ∈ B) (hu' : u ≤ y) : 3 ^ y ∣ z - u := by
      obtain ⟨v, hv, w, hw, hvw, _, he⟩ := (h u hu z hz (by omega)).mpr hb
      rw [← he]
      exact hN v hv w hw (by omega) hvw
    have hd := Nat.dvd_sub (aux x hx hxy.le) (aux y hy le_rfl)
    rw [show z - x - (z - y) = y - x by omega] at hd
    have := Nat.le_of_dvd (by omega : 0 < y - x) hd
    have := Nat.lt_two_pow_self (n := y)
    have := Nat.pow_le_pow_left (by decide : 2 ≤ 3) y
    omega
  refine ⟨A ∩ B, inter_mem hA hB, fun x hx y hy hxy ↦ ?_⟩
  exact lt_of_not_ge fun he ↦ hn ((h x hx.2 y hy.2 hxy).mp ⟨x, hx.1, y, hy.1, hxy, he, rfl⟩)

/-- A distance colouring can encode equality of function values on a doubling set. -/
theorem IsDistanceRamsey.isSelective {p : StoneCechRemainder} (hp : IsDistanceRamsey p.val) :
    IsSelective p.val := by
  intro f
  obtain ⟨A, hA, gap⟩ := hp.doubling
  let C := {d : ℕ | ∃ u ∈ A, ∃ v ∈ A, u < v ∧ f u = f v ∧ v - u = d}
  obtain ⟨B, hB, b, h⟩ := hp C
  have decode (x : ℕ) (hx : x ∈ A ∩ B) (y : ℕ) (hy : y ∈ A ∩ B) (hlt : x < y) :
      f x = f y ↔ b := by
    rw [← h x hx.2 y hy.2 hlt]
    refine ⟨fun he ↦ ⟨x, hx.1, y, hy.1, hlt, he, rfl⟩, ?_⟩
    rintro ⟨u, hu, v, hv, huv, he, hd⟩
    have h₁ := gap x hx.1 y hy.1 hlt
    have h₂ := gap u hu v hv huv
    have hvy : v = y := by
      rcases lt_trichotomy v y with hl | heq | hl
      · have := gap v hv y hy.1 hl
        omega
      · exact heq
      · have := gap y hy.1 v hv hl
        omega
    rwa [show x = u by omega, ← hvy]
  have test (x : ℕ) (hx : x ∈ A ∩ B) (y : ℕ) (hy : y ∈ A ∩ B) (hne : x ≠ y) :
      f x = f y ↔ b := by
    rcases lt_or_gt_of_ne hne with hlt | hlt
    · exact decode x hx y hy hlt
    · exact eq_comm.trans (decode y hy x hx hlt)
  refine ⟨A ∩ B, inter_mem hA hB, ?_⟩
  by_cases hb : b
  · obtain ⟨x, hx⟩ := Ultrafilter.nonempty_of_mem (inter_mem hA hB)
    refine Or.inl ⟨f x, fun y hy ↦ ?_⟩
    by_cases he : y = x
    · rw [he]
    exact (test y hy x hx he).mpr hb
  · exact Or.inr fun x hx y hy he ↦ by_contra fun hn ↦ hb ((test x hx y hy hn).mp he)

/-- For free ultrafilters on the naturals, binary distance tests suffice for selectivity. -/
theorem distanceRamsey_iff_selective (p : StoneCechRemainder) :
    IsDistanceRamsey p.val ↔ IsSelective p.val := by
  classical
  refine ⟨IsDistanceRamsey.isSelective, fun hs C ↦ ?_⟩
  let c (s : Finset ℕ) : Fin 2 :=
    if ∃ x ∈ s, ∃ y ∈ s, x < y ∧ y - x ∈ C then 0 else 1
  obtain ⟨A, hA, i, hi⟩ := (isSelective_iff_finiteRamsey _).mp hs 2 2 c
  refine ⟨A, hA, i = 0, fun x hx y hy hxy ↦ ?_⟩
  have he := hi {x, y} (by simpa only [Finset.coe_insert, Finset.coe_singleton,
    insert_subset_iff, singleton_subset_iff] using And.intro hx hy) (Finset.card_pair hxy.ne)
  rw [← he]
  simp [c, hxy, not_lt_of_ge hxy.le]

/-- Metric Ramsey ultrafilters are topological P-points in the Stone–Čech remainder. -/
theorem IsDistanceRamsey.isPPoint {p : StoneCechRemainder} (hp : IsDistanceRamsey p.val) :
    SpecialPoints.IsPPoint p := hp.isSelective.isPPoint

/-- A binary colouring of unordered integer pairs invariant under translations
is determined by the absolute difference of the endpoints. -/
def IsIntegerRamsey (U : Ultrafilter ℤ) : Prop :=
  ∀ C : Set ℕ, ∃ A ∈ U, ∃ b : Prop, ∀ x ∈ A, ∀ y ∈ A, x ≠ y → ((y - x).natAbs ∈ C ↔ b)

private theorem half_line (U : Ultrafilter ℤ) :
    ∃ S ∈ U, ∃ e : ℕ → ℤ, ∀ z ∈ S, e z.natAbs = z ∧
      ∀ w ∈ S, z.natAbs < w.natAbs → (w - z).natAbs = w.natAbs - z.natAbs := by
  rcases U.mem_or_compl_mem {z | 0 ≤ z} with h | h
  · refine ⟨_, h, fun n ↦ n, fun z hz ↦ ?_⟩
    change 0 ≤ z at hz
    exact ⟨by dsimp; omega, fun w hw _ ↦ by change 0 ≤ w at hw; omega⟩
  · refine ⟨_, h, fun n ↦ -(n : ℤ), fun z hz ↦ ?_⟩
    change ¬ 0 ≤ z at hz
    exact ⟨by dsimp; omega, fun w hw _ ↦ by change ¬ 0 ≤ w at hw; omega⟩

/-- Absolute value takes a free ℤ-Ramsey ultrafilter to a selective point of ℕ*.
The original ultrafilter is selective as well. -/
theorem IsIntegerRamsey.selective {U : Ultrafilter ℤ} (h : IsIntegerRamsey U)
    (hf : U ∉ range (pure : ℤ → Ultrafilter ℤ)) :
    (∃ p : StoneCechRemainder, p.val = U.map Int.natAbs ∧ IsSelective p.val) ∧
      ∀ f : ℤ → ℕ, ∃ A ∈ U, (∃ k, ∀ z ∈ A, f z = k) ∨ InjOn f A := by
  obtain ⟨S, hS, e, he⟩ := half_line U
  have free : U.map Int.natAbs ∉ range (pure : ℕ → Ultrafilter ℕ) := by
    rintro ⟨n, hn⟩
    have hn' : {n} ∈ U.map Int.natAbs := hn ▸ Ultrafilter.mem_pure.mpr rfl
    have hm : {e n} ∈ U := by
      apply mem_of_superset (inter_mem hS (Ultrafilter.mem_map.mp hn'))
      rintro z ⟨hz, hz'⟩
      change z.natAbs = n at hz'
      exact show z = e n by rw [← hz', (he z hz).1]
    obtain ⟨z, _, hz⟩ := Ultrafilter.eq_pure_of_finite_mem (finite_singleton _) hm
    exact hf ⟨z, hz.symm⟩
  let p : StoneCechRemainder := ⟨U.map Int.natAbs, free⟩
  have hp : IsDistanceRamsey p.val := by
    intro C
    obtain ⟨A, hA, b, hb⟩ := h C
    refine ⟨Int.natAbs '' (S ∩ A), Ultrafilter.mem_map.mpr
      (mem_of_superset (inter_mem hS hA) (subset_preimage_image _ _)), b, ?_⟩
    rintro _ ⟨z, hz, rfl⟩ _ ⟨w, hw, rfl⟩ hlt
    rw [← (he z hz.1).2 w hw.1 hlt]
    exact hb z hz.2 w hw.2 (by omega)
  refine ⟨⟨p, rfl, hp.isSelective⟩, fun f ↦ ?_⟩
  obtain ⟨B, hB, hc⟩ := hp.isSelective (f ∘ e)
  refine ⟨S ∩ Int.natAbs ⁻¹' B, inter_mem hS (Ultrafilter.mem_map.mp hB), ?_⟩
  rcases hc with ⟨k, hk⟩ | hi
  · refine Or.inl ⟨k, ?_⟩
    intro z hz
    simpa only [Function.comp_apply, (he z hz.1).1] using hk z.natAbs hz.2
  · right
    intro z hz w hw hzw
    have heq : z.natAbs = w.natAbs := hi hz.2 hw.2 (by
      simp only [Function.comp_apply, (he z hz.1).1, (he w hw.1).1, hzw])
    exact (he z hz.1).1.symm.trans ((congrArg e heq).trans (he w hw.1).1)

end TopologyByExample.UltrafilterProperties

end
end _Consolidated_014

-- Source: TopologyByExample.Theorems.SelectiveAvoidance
section _Consolidated_015

/-!
# Avoiding selective points of the Stone–Čech remainder

A family of free ultrafilters determines the ideal of subsets of ℕ missed
by every member. Nowhere density gives tallness, while selectivity gives the
hereditary positive Ramsey property. Mira's theorem then rules out analyticity.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Filter MeasureTheory

namespace TopologyByExample.UltrafilterProperties
open StoneCechRemainder

/-- The sets whose corresponding basic clopen misses a family of free ultrafilters. -/
def avoidanceIdeal (F : Set StoneCechRemainder) : Set (Set ℕ) :=
  {A | ∀ p ∈ F, A ∉ p.val}

/-- A nonempty family gives a proper ideal containing all finite sets. -/
theorem avoidanceIdeal_law {F : Set StoneCechRemainder} (hne : F.Nonempty) :
    TallIdeal.Law (avoidanceIdeal F) where
  proper := by
    obtain ⟨p, hp⟩ := hne
    exact fun h ↦ h p hp univ_mem
  lower := fun hst ht p hp hs ↦ ht p hp (mem_of_superset hs hst)
  union := fun hs ht p hp h ↦ (Ultrafilter.union_mem_iff.mp h).elim (hs p hp) (ht p hp)
  finite := fun hs p _ ↦ notMem_of_finite p hs

/-- Every infinite set can be thinned to avoid a nowhere dense family. -/
theorem avoidanceIdeal_tall {F : Set StoneCechRemainder} (hd : IsNowhereDense F) :
    TallIdeal.Tall (avoidanceIdeal F) := by
  intro A hA
  obtain ⟨ho, hden⟩ := isClosed_isNowhereDense_iff_compl.mp ⟨isClosed_closure, hd.closure⟩
  obtain ⟨p, hp, hp'⟩ := hden.inter_open_nonempty (basicSet A)
    (isClopen_basicSet A).isOpen (basic_nonempty_of_infinite hA)
  obtain ⟨_, ⟨B, rfl⟩, hb, hsub⟩ := isTopologicalBasis_basic.mem_nhds_iff.mp (ho.mem_nhds hp')
  refine ⟨A ∩ B, inter_subset_left, (basicSet_nonempty_iff _).mp ⟨p, inter_mem hp hb⟩, ?_⟩
  exact fun q hq h ↦ hsub (show q ∈ basicSet B from mem_of_superset h inter_subset_right)
    (subset_closure hq)

/-- A positive set belongs to one of the selective ultrafilters. Use diagonal
selection there to find a homogeneous subset that is still positive. -/
theorem avoidanceIdeal_ramsey {F : Set StoneCechRemainder} (hs : ∀ p ∈ F, IsSelective p.val) :
    TallIdeal.Ramsey (avoidanceIdeal F) := by
  classical
  intro A hA c
  simp only [avoidanceIdeal, mem_ofPred_eq, not_forall, not_not] at hA
  obtain ⟨p, hp, ha⟩ := hA
  choose d hd using fun i ↦ exists_constant_member (U := p.val) (c i)
  obtain ⟨b, hb⟩ := exists_constant_member (U := p.val) d
  obtain ⟨H, hH, hdiag⟩ := (hs p hp).diagonalSelection (fun i ↦ {j | c i j = d i}) hd
  refine ⟨A ∩ ({i | d i = b} ∩ H), inter_subset_left,
    fun h ↦ h p hp (inter_mem ha (inter_mem hb hH)), b, ?_⟩
  intro i hi j hj hij
  exact (show c i j = d i from hdiag i hi.2.2 j hj.2.2 hij).trans hi.2.1

/-- A nonempty nowhere dense family of selective points has a nonanalytic
avoidance ideal, coded by characteristic functions in Cantor space. -/
theorem avoidanceIdeal_not_analytic {F : Set StoneCechRemainder}
    (hne : F.Nonempty) (hd : IsNowhereDense F) (hs : ∀ p ∈ F, IsSelective p.val) :
    ¬ AnalyticSet (TallIdeal.codes (avoidanceIdeal F)) :=
  fun ha ↦ TallIdeal.noTallAnalyticRamsey ⟨_, avoidanceIdeal_law hne, avoidanceIdeal_tall hd,
    ha, avoidanceIdeal_ramsey hs⟩

/-- The ideal of sets missed by a nonempty nowhere dense family of distance
Ramsey points cannot be Borel. -/
theorem avoidanceIdeal_not_borel_of_distanceRamsey {F : Set StoneCechRemainder}
    (hne : F.Nonempty) (hd : IsNowhereDense F) (hr : ∀ p ∈ F, IsDistanceRamsey p.val) :
    ¬ MeasurableSet (TallIdeal.codes (avoidanceIdeal F)) :=
  fun hb ↦ avoidanceIdeal_not_analytic hne hd (fun p hp ↦ (hr p hp).isSelective)
    (TallIdeal.codes_analytic hb)

end TopologyByExample.UltrafilterProperties

end
end _Consolidated_015

-- Source: TopologyByExample.Theorems.SinglePointUnique
section _Consolidated_016

/-!
# Uniqueness of limits after adding a point

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample

namespace SinglePointUnique

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

private theorem reflect {i : X → Y} (hi : Function.Injective i) (hc : Continuous i)
    [h : UniqueSequentialLimitsSpace Y] : UniqueSequentialLimitsSpace X :=
  ⟨fun ha hb ↦ hi (h.eq_of_tendsto ((hc.tendsto _).comp ha) ((hc.tendsto _).comp hb))⟩

/-- The original space embeds in the one-point compactification. -/
theorem opc [UniqueSequentialLimitsSpace (OnePoint X)] : UniqueSequentialLimitsSpace X :=
  reflect OnePoint.coe_injective OnePoint.continuous_coe

private theorem tail {i : X → Y} (hi : IsOpenEmbedding i) {u : ℕ → Y} {x : X}
    (hu : Tendsto u atTop (𝓝 (i x))) :
    ∃ v : ℕ → X, ∃ N : ℕ, (∀ n, i (v n) = u (n+N)) ∧ Tendsto v atTop (𝓝 x) := by
  obtain ⟨N,hN⟩ := eventually_atTop.mp
    (hu.eventually (hi.isOpen_range.mem_nhds (mem_range_self x)))
  choose v hv using fun n ↦ (show ∃ z, i z = u (n + N) from hN _ (Nat.le_add_left N n))
  refine ⟨v,N,hv,hi.isEmbedding.tendsto_nhds_iff.mpr ?_⟩
  simpa [Function.comp_def,hv] using hu.comp (tendsto_add_atTop_nat N)

private theorem discrete_part [T1Space Y] [SequentiallyDiscreteSpace X]
    {i : X → Y} (hi : IsOpenEmbedding i) {p : Y} (h : ∀ y, y = p ∨ y ∈ range i) :
    UniqueSequentialLimitsSpace Y := by
  have aux {u : ℕ → Y} {x : X} {y : Y}
      (hx : Tendsto u atTop (𝓝 (i x))) (hy : Tendsto u atTop (𝓝 y)) : i x = y := by
    obtain ⟨v,N,hv,ht⟩ := tail hi hx
    by_contra he
    have hm := (hy.comp (tendsto_add_atTop_nat N)).eventually
      (isOpen_compl_singleton.mem_nhds (show y ∈ ({i x} : Set Y)ᶜ from Ne.symm he))
    obtain ⟨n,hn,hne⟩ :=
      ((SequentiallyDiscreteSpace.eventually_eq_of_tendsto v x ht).and hm).exists
    exact hne ((hv n).symm.trans (congrArg i hn))
  refine ⟨fun {u a b} ha hb ↦ ?_⟩
  rcases h a with rfl|⟨x,rfl⟩
  · rcases h b with rfl|⟨y,rfl⟩
    · rfl
    exact (aux hb ha).symm
  exact aux ha hb

open CofinitePoint in
/-- The extension has unique limits exactly when the original space is sequentially discrete. -/
theorem cofinitePoint_iff :
    UniqueSequentialLimitsSpace (CofinitePoint X) ↔ SequentiallyDiscreteSpace X := by
  constructor
  · intro h
    have := t1Space_of_uniqueSequentialLimitsSpace (X := CofinitePoint X)
    have := (CofinitePoint.t1Space_iff (X := X)).mp this
    apply CompactHausdorff.not_hasNontrivialConvergentSequence_t1_sequentiallyDiscrete
    rintro ⟨⟨f,x,hf,ht⟩⟩
    have hc := (openEmbedding.injective.comp hf).tendsto_cofinite.mono_right cofinite_le
    rw [Nat.cofinite_eq_atTop] at hc
    cases h.eq_of_tendsto hc ((openEmbedding.continuous.tendsto x).comp ht)
  · intro _
    have := uniqueSequentialLimitsSpace_of_sequentiallyDiscreteSpace (X := X)
    have := t1Space_of_uniqueSequentialLimitsSpace (X := X)
    have := (CofinitePoint.t1Space_iff (X := X)).mpr this
    refine discrete_part openEmbedding (p := point) ?_
    rintro (_|x)
    · exact Or.inl rfl
    exact Or.inr ⟨x,rfl⟩

open RealsCocountablePoint in
/-- The real part is open, sequentially closed and Hausdorff. -/
theorem reals : UniqueSequentialLimitsSpace RealsCocountablePoint := by
  have aux {u : ℕ → RealsCocountablePoint} {x : ℝ} {y : RealsCocountablePoint}
      (hx : Tendsto u atTop (𝓝 (ofReal x))) (hy : Tendsto u atTop (𝓝 y)) :
      ofReal x = y := by
    obtain ⟨v,N,hv,ht⟩ := tail isOpenEmbedding_ofReal hx
    have h : Tendsto (ofReal ∘ v) atTop (𝓝 y) := by
      simpa [Function.comp_def,hv] using hy.comp (tendsto_add_atTop_nat N)
    obtain ⟨z,rfl⟩ := isSeqClosed_range_ofReal (fun n ↦ mem_range_self (v n)) h
    exact congrArg ofReal
      (tendsto_nhds_unique ht (isOpenEmbedding_ofReal.isEmbedding.tendsto_nhds_iff.mpr h))
  refine ⟨fun {u a b} ha hb ↦ ?_⟩
  rcases eq_infty_or_exists a with rfl|⟨x,rfl⟩
  · rcases eq_infty_or_exists b with rfl|⟨y,rfl⟩
    · rfl
    exact (aux hb ha).symm
  exact aux ha hb

open CompactUltrafilterTopology

/-- The compactified ultrafilter topology has unique sequential limits. -/
theorem ultra : UniqueSequentialLimitsSpace CompactUltrafilterTopology := by
  let e := UltrafilterTopology.equivNat (hyperfilter ℕ)
  have := UltrafilterTopology.anticompactSpace_hyperfilter
  have := UltrafilterTopology.t1Space_hyperfilter
  have := AnticompactSpace.sequentiallyDiscreteSpace (X := UltrafilterTopology (hyperfilter ℕ))
  have he : IsOpenEmbedding (nat ∘ e) := by
    apply IsOpenEmbedding.of_continuous_injective_isOpenMap _
      (nat_injective.comp e.injective)
    · intro S hs
      rcases UltrafilterTopology.isOpen_iff.mp hs with h|rfl
      · refine CompactUltrafilterTopology.isOpen_iff.mpr (Or.inr ⟨?_,?_⟩)
        · refine mem_of_superset (UltrafilterTopology.mem_filter.mp h) fun n hn ↦ ?_
          exact ⟨e.symm n,hn,by simp⟩
        · rintro ⟨x,_,hx⟩
          exact (nat_ne_infty _ hx).elim
      simp
    · refine continuous_def.mpr fun U ho ↦ ?_
      rcases CompactUltrafilterTopology.isOpen_iff.mp ho with rfl|⟨hu,_⟩
      · simp
      exact UltrafilterTopology.isOpen_iff.mpr (Or.inl (UltrafilterTopology.mem_filter.mpr hu))
  refine discrete_part he (p := infty) ?_
  rintro ⟨_|n⟩
  · exact Or.inl rfl
  exact Or.inr ⟨e.symm n,by simp [nat]⟩

/-- The positive integers and infinity form a compact set missing a closure point. -/
theorem not_kc : ¬ KCSpace CompactUltrafilterTopology := by
  intro h
  let u (n : ℕ) := nat (n + 1)
  have ht : Tendsto u atTop (𝓝 infty) := by
    refine tendsto_nhds.mpr fun U ho hu ↦ ?_
    have hf := ((CompactUltrafilterTopology.isOpen_iff.mp ho).resolve_left
      (Set.Nonempty.ne_empty ⟨_,hu⟩)).2 hu
    have hg : ∀ᶠ n : ℕ in atTop, nat n ∈ U := by
      rw [← Nat.cofinite_eq_atTop]
      exact hf
    exact (tendsto_add_atTop_nat 1).eventually hg
  have hc := h.isClosed_of_isCompact _ ht.isCompact_insert_range
  have hm : nat 0 ∈ (insert infty (range u))ᶜ := by
    rintro (he|⟨n,he⟩)
    · exact nat_ne_infty _ he
    exact Nat.succ_ne_zero _ (nat_injective he)
  have hf := ((CompactUltrafilterTopology.isOpen_iff.mp hc.isOpen_compl).resolve_left
    (Set.Nonempty.ne_empty ⟨_,hm⟩)).1
  obtain ⟨n,hn,hne⟩ := Filter.nonempty_of_mem (inter_mem hf
    (hyperfilter_le_cofinite (eventually_cofinite_ne 0)))
  cases n with
  | zero => exact hne rfl
  | succ n => exact hn (Or.inr ⟨n,rfl⟩)

end SinglePointUnique

end TopologyByExample

end
end _Consolidated_016

-- Source: TopologyByExample.Theorems.TightMorePowers
section _Consolidated_017

/-!
# Tightness of discrete powers and compact sets in the strong ultrafilter space

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Filter

namespace TopologyByExample

open Cardinal Ordinal

private theorem omega_coords : Nonempty (OmegaOne ↪ unitInterval) := by
  apply (Cardinal.le_def _ _).mp
  change #(ω₁ : Ordinal.{0}).ToType ≤ _
  rw [Cardinal.mk_toType, Ordinal.card_omega, mk_unitInterval]
  exact aleph_one_le_continuum

private theorem excluded_power {I : Type} (e : OmegaOne ↪ I) :
    ¬ CountablyTightSpace (I → ℕ) ∧ ¬ RadialSpace (I → ℕ) := by
  obtain ⟨g,hg⟩ := e.injective.hasLeftInverse
  let f : (OmegaOne → Bool) → I → ℕ := fun u i ↦ (u (g i)).toNat
  let r : (I → ℕ) → OmegaOne → Bool := fun v j ↦ decide (v (e j) ≠ 0)
  have hf : Continuous f := continuous_pi fun i ↦
    (continuous_of_discreteTopology (f := Bool.toNat)).comp (continuous_apply (g i))
  have hr : Continuous r := continuous_pi fun j ↦
    (continuous_of_discreteTopology (f := fun n : ℕ ↦ decide (n ≠ 0))).comp (continuous_apply (e j))
  have hid : Function.LeftInverse r f := by
    intro u
    funext j
    simp only [r,f,hg j]
    cases u j <;> rfl
  constructor
  · intro h
    apply CompactHausdorff.not_countablyTight_cantorCube_omegaOne
    constructor
    intro A x hx
    obtain ⟨C, hs, hc, hm⟩ := h.out (f '' A) (f x)
      (image_closure_subset_closure_image hf ⟨x,hx,rfl⟩)
    refine ⟨r '' C, ?_, hc.image _, image_closure_subset_closure_image hr ⟨f x,hm,hid x⟩⟩
    rintro _ ⟨y,hy,rfl⟩
    obtain ⟨z,hz,rfl⟩ := hs hy
    rwa [hid z]
  · intro h
    apply CompactHausdorff.not_radial_cantorCube_omegaOne
    apply RadialSpace.of_net
    intro A x hx
    obtain ⟨S, hn, hl, hw, hs, ht⟩ := h.out (f '' A) (f x)
      (image_closure_subset_closure_image hf ⟨x,hx,rfl⟩)
    refine ⟨S,hn,hl,hw,r ∘ Subtype.val, ?_, ?_⟩
    · intro i
      obtain ⟨z,hz,he⟩ := hs i.property
      rwa [Function.comp_apply, ← he, hid z]
    · simpa only [hid x] using (hr.tendsto _).comp ht

/-- A continuum power contains the Cantor cube of weight ℵ₁ as a retract. -/
theorem NaturalsContinuumPower.not_tight : ¬ CountablyTightSpace NaturalsContinuumPower :=
  (excluded_power omega_coords.some).1

/-- The larger power also contains that retract. -/
theorem NaturalsSupercontinuumPower.not_tight :
    ¬ CountablyTightSpace NaturalsSupercontinuumPower :=
  (excluded_power (omega_coords.some.trans singletonEmbedding)).1

/-- A retraction onto the Cantor cube of weight ℵ₁ rules out radiality. -/
theorem NaturalsSupercontinuumPower.not_radial : ¬ RadialSpace NaturalsSupercontinuumPower :=
  (excluded_power (omega_coords.some.trans singletonEmbedding)).2

namespace StrongUltrafilter

private theorem thin_one {A : Set ℕ} (ha : A.Infinite) (F : Free) :
    ∃ B ⊆ A, B.Infinite ∧ B ∉ F.val := by
  have := ha.to_subtype
  let e := Infinite.natEmbedding A
  let f : ℕ → ℕ := fun n ↦ e n
  have hf : Function.Injective f := Subtype.val_injective.comp e.injective
  let g : ℕ → ℕ := fun n ↦ f (2*n)
  let k : ℕ → ℕ := fun n ↦ f (2*n+1)
  have hg : (range g).Infinite :=
    infinite_range_of_injective fun _ _ h ↦ by have := hf h; omega
  have hk : (range k).Infinite :=
    infinite_range_of_injective fun _ _ h ↦ by have := hf h; omega
  by_cases h : range g ∈ F.val
  · refine ⟨range k, range_subset_iff.mpr (fun n ↦ (e (2*n+1)).property), hk, ?_⟩
    intro h'
    obtain ⟨x,⟨n,rfl⟩,m,hm⟩ := Filter.nonempty_of_mem (inter_mem h h')
    have he : 2*m+1 = 2*n := hf hm
    omega
  exact ⟨range g, range_subset_iff.mpr (fun n ↦ (e (2*n)).property), hg, h⟩

private theorem thin {A : Set ℕ} (ha : A.Infinite) {s : Set Free} (hs : s.Finite) :
    ∃ B ⊆ A, B.Infinite ∧ ∀ F ∈ s, B ∉ F.val := by
  induction s, hs using Set.Finite.induction_on with
  | empty => exact ⟨A,Subset.rfl,ha,by simp⟩
  | @insert F s _ _ ih =>
    obtain ⟨B,hb,hb',hh⟩ := ih
    obtain ⟨C,hc,hc',hg⟩ := thin_one hb' F
    refine ⟨C,hc.trans hb,hc',?_⟩
    rintro G (rfl|hg')
    · exact hg
    · exact fun h ↦ hh G hg' (mem_of_superset h hc)

/-- A compact set contains only finitely many free ultrafilters. An infinite
natural part could be thinned to a closed discrete subset avoiding them all. -/
theorem anticompact : AnticompactSpace StrongUltrafilter := by
  constructor
  intro K hk
  have hc : IsClosed (range free) :=
    isOpen_compl_iff.1 fun F hF ↦ absurd ⟨F, rfl⟩ hF
  have hs : (K ∩ range free).Finite := by
    apply (hk.inter_right hc).finite
    refine isDiscrete_iff_forall_mem_exists_isOpen.mpr ?_
    rintro _ ⟨hF, F, rfl⟩
    refine ⟨_, isOpen_insert_free_range_nat F, ?_⟩
    ext x
    constructor
    · rintro ⟨h, -, G, rfl⟩
      rcases h with he | ⟨n, hn⟩
      · exact he
      · exact (nat_ne_free n G hn).elim
    · rintro rfl
      exact ⟨Or.inl rfl,hF,mem_range_self _⟩
  have hfin : (free ⁻¹' K).Finite :=
    (hs.preimage free_injective.injOn).subset fun F hF ↦ ⟨hF,mem_range_self F⟩
  have ht : (nat ⁻¹' K).Finite := by
    by_contra hin
    obtain ⟨B,hb,hi,ha⟩ := thin hin hfin
    have hd : (K ∩ clopenSet B).Finite := by
      apply (hk.inter_right (isClopen_clopenSet B).1).finite
      refine isDiscrete_iff_forall_mem_exists_isOpen.mpr ?_
      rw [forall_iff]
      constructor
      · intro n hn
        exact ⟨_, isOpen_singleton_nat n, by simp [hn]⟩
      · intro F hF
        exact (ha F hF.1 hF.2).elim
    exact hi ((hd.preimage nat_injective.injOn).subset fun n hn ↦ ⟨hb hn, hn⟩)
  apply ((ht.image nat).union hs).subset
  rw [Set.subset_def, forall_iff]
  exact ⟨fun n hn ↦ Or.inl ⟨n,hn,rfl⟩,fun F hF ↦ Or.inr ⟨hF,mem_range_self _⟩⟩

end StrongUltrafilter

end TopologyByExample

end
end _Consolidated_017

-- Source: TopologyByExample.Theorems.TwoPointClassification
section _Consolidated_018

/-!
# The three spaces on two points

Only the two singletons are optional open sets. Interchanging the two points
identifies the cases with just one open singleton.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Cardinal Set Topology TopologicalSpace

namespace TopologyByExample.SmallCardinalities

variable {X : Type*} [TopologicalSpace X]

private theorem sierpinski {x y : X} (h : x ≠ y) (ht : ∀ z, z = x ∨ z = y)
    (hx : IsOpen ({x} : Set X)) (hy : ¬ IsOpen ({y} : Set X)) :
    Nonempty (X ≃ₜ Prop) := by
  classical
  let f : X → Prop := fun z ↦ z = x
  let g : Prop → X := fun p ↦ if p then x else y
  have hfg : Function.LeftInverse g f := by
    intro z
    rcases ht z with rfl | rfl <;> simp [f, g, h.symm]
  have hgf : Function.RightInverse g f := by
    intro p
    by_cases hp : p <;> simp [f, g, hp, h.symm]
  refine ⟨⟨⟨f, g, hfg, hgf⟩, continuous_Prop.mpr hx, ?_⟩⟩
  apply continuous_def.mpr
  intro U hu
  by_cases h1 : y ∈ U
  · have h2 : x ∈ U := by
      by_contra h2
      have he : U = {y} := by
        ext z
        rcases ht z with rfl | rfl <;> simp [h1, h2, h]
      exact hy (he ▸ hu)
    have he : g ⁻¹' U = Set.univ := by
      ext p
      by_cases hp : p <;> simp [hp, g, h1, h2]
    rw [he]
    exact isOpen_univ
  by_cases h2 : x ∈ U
  · have he : g ⁻¹' U = {True} := by
      ext p
      by_cases hp : p <;> simp [hp, g, h1, h2]
    rw [he]
    exact isOpen_singleton_true
  · have he : g ⁻¹' U = ∅ := by
      ext p
      by_cases hp : p <;> simp [hp, g, h1, h2]
    rw [he]
    exact isOpen_empty

/-- The two-point spaces are discrete, indiscrete or Sierpiński. -/
theorem classify_pair [Nontrivial X] (h : ¬ 3 ≤ #X) :
    Nonempty (X ≃ₜ Bool) ∨ Nonempty (X ≃ₜ SampleTrivialResolutions.TwoPointIndiscrete) ∨
      Nonempty (X ≃ₜ Prop) := by
  classical
  have he : #X = 2 := by
    refine le_antisymm (le_of_not_gt ?_)
      (two_le_iff_one_lt.mpr (one_lt_iff_nontrivial.mpr inferInstance))
    intro hlt
    apply h
    rw [← Order.succ_le_iff, (by norm_cast : Order.succ (2 : Cardinal) = 3)] at hlt
    exact hlt
  obtain ⟨x, y, hxy, hu⟩ := mk_eq_two_iff.mp he
  have ht (z : X) : z = x ∨ z = y := by
    have : z ∈ ({x, y} : Set X) := hu.symm ▸ mem_univ z
    simpa using this
  let e : Bool ≃ X := Equiv.ofBijective (fun b ↦ if b then x else y) (by
    constructor
    · intro a b
      cases a <;> cases b <;> simp [hxy, hxy.symm]
    · intro z
      rcases ht z with rfl | rfl
      · exact ⟨true, rfl⟩
      · exact ⟨false, rfl⟩)
  by_cases hx : IsOpen ({x} : Set X)
  · by_cases hy : IsOpen ({y} : Set X)
    · have : DiscreteTopology X := discreteTopology_iff_isOpen_singleton.mpr fun z ↦ by
        rcases ht z with rfl | rfl <;> assumption
      exact Or.inl ⟨⟨e.symm, continuous_of_discreteTopology, continuous_of_discreteTopology⟩⟩
    · exact Or.inr (Or.inr (sierpinski hxy ht hx hy))
  by_cases hy : IsOpen ({y} : Set X)
  · exact Or.inr (Or.inr (sierpinski hxy.symm (fun z ↦ (ht z).symm) hy hx))
  let f := e.symm.trans (WithTopology.equiv Bool ⊤).symm
  refine Or.inr (Or.inl ⟨⟨f, continuous_of_indiscreteTopology, ?_⟩⟩)
  apply continuous_def.mpr
  intro U hu'
  have he' : U = ∅ ∨ U = Set.univ := by
    by_cases h1 : x ∈ U <;> by_cases h2 : y ∈ U
    · exact Or.inr (eq_univ_of_forall fun z ↦ (ht z).elim (fun h ↦ h.symm ▸ h1)
        (fun h ↦ h.symm ▸ h2))
    · have he : U = {x} := by
        ext z
        rcases ht z with rfl | rfl <;> simp [h1, h2, hxy.symm]
      exact (hx (he ▸ hu')).elim
    · have he : U = {y} := by
        ext z
        rcases ht z with rfl | rfl <;> simp [h1, h2, hxy]
      exact (hy (he ▸ hu')).elim
    · left
      ext z
      rcases ht z with rfl | rfl <;> simp [h1, h2]
  rcases he' with rfl | rfl <;> simp

end TopologyByExample.SmallCardinalities

end
end _Consolidated_018
