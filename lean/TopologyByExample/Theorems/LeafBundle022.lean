/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Order.CountableDenseLinearOrder
public import Mathlib.Topology.Baire.Lemmas
public import Mathlib.Topology.Inseparable
import Mathlib.Topology.ShrinkingLemma
public import Mathlib.Topology.Spectral.Basic
public import TopologyByExample.Spaces.CompactHausdorffBatch7ScatteredRadial
public import TopologyByExample.Theorems.AlphaProperties
import all TopologyByExample.Theorems.AlphaProperties
public import TopologyByExample.Theorems.Collectionwise
import all TopologyByExample.Theorems.Collectionwise
public import TopologyByExample.Theorems.CompactHausdorffClasses
public import TopologyByExample.Theorems.CompactTests
public import TopologyByExample.Theorems.CompleteProperties
public import TopologyByExample.Theorems.ConnectednessExtremes
public import TopologyByExample.Theorems.CountableSpread
public import TopologyByExample.Theorems.CountablyCompactSeqCompact
public import TopologyByExample.Theorems.CozeroComplements
import all TopologyByExample.Theorems.CozeroComplements
public import TopologyByExample.Theorems.Disconnectedness
public import TopologyByExample.Theorems.DispersionExamples
public import TopologyByExample.Theorems.DomainTheoryProperties
public import TopologyByExample.Theorems.EuclideanCharts
import all TopologyByExample.Theorems.EuclideanCharts
public import TopologyByExample.Theorems.GDeltaProperties
public import TopologyByExample.Theorems.GenericPoints
public import TopologyByExample.Theorems.GoSpaceAndStronglyParacompact
public import TopologyByExample.Theorems.GoSpaceMonotonicallyNormal
public import TopologyByExample.Theorems.HomotopyMoreLong
public import TopologyByExample.Theorems.LocalHomotopy
import all TopologyByExample.Theorems.LocalHomotopy
public import TopologyByExample.Theorems.LocalOrder
public import TopologyByExample.Theorems.LocalProperties
public import TopologyByExample.Theorems.NagataSmirnov
public import TopologyByExample.Theorems.Networks
public import TopologyByExample.Theorems.NormalRealProduct
public import TopologyByExample.Theorems.NotT1BiconnectedNoDispersion
public import TopologyByExample.Theorems.OrderExtra
public import TopologyByExample.Theorems.PSpaces
public import TopologyByExample.Theorems.PolishSpacesCore
import all TopologyByExample.Theorems.PolishSpacesOrderDim
public import TopologyByExample.Theorems.PolishSpacesProperties
public import TopologyByExample.Theorems.PseudoProperties
public import TopologyByExample.Theorems.RadialMore
public import TopologyByExample.Theorems.SigmaDiscreteBase
public import TopologyByExample.Theorems.SmallCardinalities
public import TopologyByExample.Theorems.SmallClasses
public import TopologyByExample.Theorems.SparseTwin006
public import TopologyByExample.Theorems.SparseTwin028
public import TopologyByExample.Theorems.SparseTwin059
public import TopologyByExample.Theorems.SparseTwin083
import TopologyByExample.Theorems.StoneCechClosedCopies
public import TopologyByExample.Theorems.Submetrizable
import TopologyByExample.Theorems.UltrafilterCardinalities
import TopologyByExample.Theorems.WeakPPoints

/-!
# `TopologyByExample.Theorems.LeafBundle022`

Sparse DAG bundle of 11 module(s) preserving tree sparsity for parallel builds.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TopologyByExample.Theorems.PiChains
section _Consolidated_001

/-!
# Chains of open sets and Noetherian spaces

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver,
who reviews it and is responsible for it.
-/

public section

open Set Cardinal Topology Filter TopologicalSpace

namespace TopologyByExample

universe u

variable {X : Type u} [TopologicalSpace X]

namespace HereditarilyConnectedSpace

variable [HereditarilyConnectedSpace X]

private structure Neighbourhood (x : X) where
  val : Set X
  property : IsOpen val ∧ x ∈ val

/-- Keep the first neighbourhood in an auxiliary well-order below each given neighbourhood. -/
theorem wellBased : RadialMore.WellBased X where
  out x := by
    let B := Neighbourhood x
    obtain ⟨o, hw⟩ := exists_wellFoundedLT B
    let := o
    let := hw
    let R := {U : B | ∀ V : B, V < U → U.val ⊆ V.val}
    have aux (U : B) : ∃ V : R, V.val.val ⊆ U.val := by
      obtain ⟨V, hv, hm⟩ := wellFounded_lt.has_min {V : B | V.val ⊆ U.val} ⟨U, fun _ h ↦ h⟩
      refine ⟨⟨V, fun W hw ↦ ?_⟩, hv⟩
      exact (isChain_isOpen.total V.property.1 W.property.1).resolve_right
        fun h ↦ hm W (h.trans hv) hw
    have : Nonempty R := (aux ⟨Set.univ, isOpen_univ, mem_univ _⟩).nonempty
    apply RadialMore.based (B := fun V : R ↦ V.val.val)
    refine ⟨hasBasis_iff.mpr fun W ↦ ⟨fun hw ↦ ?_, ?_⟩, ?_⟩
    · obtain ⟨U, hu, ho, hx⟩ := mem_nhds_iff.mp hw
      obtain ⟨V, hv⟩ := aux ⟨U, ho, hx⟩
      exact ⟨V, trivial, hv.trans hu⟩
    · rintro ⟨V, _, hv⟩
      exact mem_of_superset (V.val.property.1.mem_nhds V.val.property.2) hv
    · intro V W h
      rcases h.eq_or_lt with rfl | h
      · exact subset_rfl
      exact W.property V.val h

private theorem bound (κ : Cardinal.{u}) (hk : ℵ₀ ≤ κ) (hX : κ ≤ #X)
    (h : ∀ x : X, ∃ U ∈ 𝓝 x, #U < κ) : #X ≤ κ := by
  obtain ⟨A, ha⟩ := le_mk_iff_exists_set.mp hX
  choose U hu hc using h
  let V (x : X) := interior (U x)
  have hx (x : X) : x ∈ V x := mem_interior_iff_mem_nhds.mpr (hu x)
  have hv (x : X) : #(V x) < κ := (mk_le_mk_of_subset interior_subset).trans_lt (hc x)
  have he : (⋃ y : A, V y) = Set.univ := by
    refine eq_univ_of_forall fun x ↦ ?_
    have hne : ¬ A ⊆ V x := fun hs ↦ (hv x).not_ge (ha.ge.trans (mk_le_mk_of_subset hs))
    obtain ⟨y, hy, hyn⟩ := not_subset.mp hne
    have hs : V x ⊆ V y := (isChain_isOpen.total isOpen_interior isOpen_interior).resolve_right
      fun h ↦ hyn (h (hx y))
    exact mem_iUnion.mpr ⟨⟨y, hy⟩, hs (hx x)⟩
  have hle := (mk_iUnion_le (fun y : A ↦ V y)).trans
    (mul_le_mul' ha.le (ciSup_le' fun y ↦ (hv y).le))
  simpa only [he, mk_univ, mul_eq_self hk] using hle

/-- A chain of finite neighbourhoods covers at most countably many points. -/
theorem countable_of_locallyFinite [LocallyFiniteSpace X] : Countable X := by
  cases finite_or_infinite X with
  | inl h => infer_instance
  | inr h =>
    refine mk_le_aleph0_iff.mp (bound ℵ₀ le_rfl (aleph0_le_mk X) fun x ↦ ?_)
    obtain ⟨U, hu, hf⟩ := LocallyFiniteSpace.out x
    exact ⟨U, hu, mk_lt_aleph0_iff.mpr hf⟩

/-- An uncountable union of a chain of countable sets has size ℵ₁. -/
theorem alephOne_of_locallyCountable [LocallyCountableSpace X] (h : ¬ Countable X) :
    #X = ℵ₁ := by
  have hc : ℵ₁ ≤ #X := aleph_one_le_iff.mpr (not_le.mp (mt mk_le_aleph0_iff.mp h))
  refine le_antisymm (bound ℵ₁ (aleph_one_le_iff.mp le_rfl).le hc fun x ↦ ?_) hc
  obtain ⟨U, hu, hs⟩ := LocallyCountableSpace.out x
  exact ⟨U, hu, hs.le_aleph0.trans_lt (aleph_one_le_iff.mp le_rfl)⟩

omit [HereditarilyConnectedSpace X] in
private theorem smaller {W : Set X} (ho : IsOpen W) (hn : ¬IsCompact W) {x : X} (hx : x ∈ W) :
    ∃ V : Set X, IsOpen V ∧ x ∈ V ∧ V ⊂ W := by
  by_contra he
  apply hn
  refine isCompact_of_finite_subcover fun U hu hc ↦ ?_
  obtain ⟨i, hi⟩ := mem_iUnion.mp (hc hx)
  refine ⟨{i}, ?_⟩
  have hs : W ⊆ U i := fun y hy ↦ by
    by_contra h
    exact he ⟨W ∩ U i, ho.inter (hu i), ⟨hx, hi⟩, inter_subset_left, fun hh ↦ h (hh hy).2⟩
  simpa using hs

private theorem many_points [SoberSpace X] (V : ℚ → Set X) (hv : StrictMono V)
    (ho : ∀ q, IsOpen (V q)) : 𝔠 ≤ #X := by
  let W (r : ℝ) := ⋃ q : ℚ, ⋃ (_ : (q : ℝ) < r), V q
  have hle (r : ℝ) (q : ℚ) (h : r < q) : W r ⊆ V q := by
    refine iUnion₂_subset fun p hp ↦ (hv ?_).le
    exact_mod_cast (show (p : ℝ) < q from hp.trans h)
  have hw : StrictMono W := by
    intro r s hrs
    obtain ⟨p, hr, hp⟩ := exists_rat_btwn hrs
    obtain ⟨q, hq, hs⟩ := exists_rat_btwn hp
    have hpq : p < q := by exact_mod_cast hq
    exact lt_of_le_of_lt (hle r p hr) ((hv hpq).trans_le
      (show V q ⊆ W s from fun _ h ↦ mem_iUnion₂.mpr ⟨q, hs, h⟩))
  have hir (r : ℝ) : IsIrreducible (W r)ᶜ := by
    constructor
    · obtain ⟨x, -, hx⟩ := not_subset.mp (hw (lt_add_one r)).not_ge
      exact ⟨x, hx⟩
    · rintro A B ha hb ⟨a, har, ha'⟩ ⟨b, hbr, hb'⟩
      rcases isChain_isOpen.total ha hb with h | h
      · exact ⟨a, har, ha', h ha'⟩
      · exact ⟨b, hbr, h hb', hb'⟩
  have hc (r : ℝ) : IsClosed (W r)ᶜ :=
    (isOpen_iUnion fun q ↦ isOpen_iUnion fun _ ↦ ho q).isClosed_compl
  have hinj : Function.Injective (fun r ↦ (hir r).genericPoint) := by
    intro r s h
    apply hw.injective
    apply compl_injective
    rw [← (hir r).closure_genericPoint (hc r), ← (hir s).closure_genericPoint (hc s)]
    rw [show (hir r).genericPoint = (hir s).genericPoint from h]
  have h : Nonempty (ℝ ↪ X) := ⟨⟨_, hinj⟩⟩
  rwa [← lift_mk_le', mk_real, lift_continuum, lift_uzero] at h

/-- A missing compact open neighbourhood would give a dense interval of open sets,
and sobriety would realise its real cuts by distinct points. -/
theorem spectral_of_small [CompactSpace X] [SoberSpace X] (hc : #X < 𝔠) : SpectralSpace X := by
  classical
  have : QuasiSeparatedSpace X := by
    constructor
    intro A B ha hca hb hcb
    rcases isChain_isOpen.total ha hb with h | h
    · rwa [inter_eq_left.mpr h]
    · rwa [inter_eq_right.mpr h]
  have : PrespectralSpace X := by
    refine ⟨isTopologicalBasis_of_isOpen_of_nhds (fun _ h ↦ h.1) fun x U hx hu ↦ ?_⟩
    by_contra hn
    let P := {V : Set X | IsOpen V ∧ x ∈ V ∧ V ⊆ U}
    have hnc (V : P) : ¬ IsCompact V.val := fun hk ↦
      hn ⟨V.val, ⟨V.property.1, hk⟩, V.property.2⟩
    have hchain : IsChain (· < ·) P := by
      intro A hA B hB hne
      exact (isChain_isOpen.total hA.1 hB.1).imp (fun h ↦ lt_of_le_of_ne h hne)
        fun h ↦ lt_of_le_of_ne h hne.symm
    let := hchain.linearOrder
    have : Nontrivial P := by
      let top : P := ⟨U, hu, hx, subset_rfl⟩
      obtain ⟨V, ho, hv, hs⟩ := smaller hu (hnc top) hx
      exact ⟨top, ⟨V, ho, hv, hs.1⟩, fun e ↦ hs.2 (congrArg Subtype.val e).subset⟩
    have : DenselyOrdered P := by
      constructor
      intro A B hab
      obtain ⟨y, hy, hya⟩ := not_subset.mp (show ¬ B.val ⊆ A.val from hab.not_ge)
      obtain ⟨V, ho, hv, hs⟩ := smaller B.property.1 (hnc B) hy
      have ha : A.val ⊆ V := (isChain_isOpen.total A.property.1 ho).resolve_right fun h ↦ hya (h hv)
      exact ⟨⟨V, ho, ha A.property.2.1, hs.1.trans B.property.2.2⟩,
        ⟨ha, fun h ↦ hya (h hv)⟩, hs⟩
    obtain ⟨f⟩ := Order.embedding_from_countable_to_dense (α := ℚ) (β := P)
    exact hc.not_ge (many_points (fun q ↦ (f q).val) (fun _ _ h ↦ f.strictMono h)
      (fun q ↦ (f q).property.1))
  exact {}

end HereditarilyConnectedSpace

/-- Minimise the closure of a point specializing to its image. -/
theorem fixedPoint_of_noetherian_generic [NoetherianSpace X] [HasGenericPoint X] [T0Space X] :
    FixedPointProperty X where
  out f hf := by
    have : WellFoundedLT (Closeds X) :=
      ((noetherianSpace_tfae X).out 1 2).mp ‹NoetherianSpace X›
    obtain ⟨p, hp⟩ := HasGenericPoint.out (X := X)
    let C (x : X) : Closeds X := ⟨closure {x}, isClosed_closure⟩
    obtain ⟨_, ⟨x, hx, rfl⟩, hm⟩ := wellFounded_lt.has_min
      (C '' {x | x ⤳ f x}) ⟨C p, p, hp _, rfl⟩
    change x ⤳ f x at hx
    have hs : C (f x) ≤ C x :=
      closure_minimal (singleton_subset_iff.mpr (specializes_iff_mem_closure.mp hx))
        isClosed_closure
    have ht := hm (C (f x)) ⟨f x, hx.map hf, rfl⟩
    have hy : f x ⤳ x := specializes_iff_mem_closure.mpr
      (show x ∈ (C (f x) : Set X) from (hs.eq_or_lt.resolve_right ht).ge
        (show x ∈ (C x : Set X) from subset_closure rfl))
    exact ⟨x, (hy.antisymm hx).eq⟩

/-- Every open set in a Noetherian space is a finite union of k-network members. -/
theorem secondCountable_of_noetherian_network [NoetherianSpace X] [CountableKNetwork X] :
    SecondCountableTopology X := by
  obtain ⟨N, hc, hn⟩ := CountableKNetwork.out (X := X)
  have hb : IsTopologicalBasis {U : Set X | IsOpen U} :=
    isTopologicalBasis_of_isOpen_of_nhds (fun _ h ↦ h) fun _ U hx ho ↦ ⟨U, ho, hx, subset_rfl⟩
  refine hb.secondCountableTopology (((countable_ofPred_finite_subset hc).image sUnion).mono ?_)
  intro U hu
  obtain ⟨F, hf, hfin, he, he'⟩ := hn U (NoetherianSpace.isCompact U) U hu subset_rfl
  exact ⟨F, ⟨hfin, hf⟩, Subset.antisymm he' he⟩

/-- Each point has an indiscrete open neighbourhood. -/
theorem partition_of_local_countable_pseudo [LocallyCountableSpace X]
    [LocallyPseudoMetrizableSpace X] [LocallyConnectedSpace X] : PartitionTopologySpace X where
  closed U ho := by
    refine isClosed_of_closure_subset fun x hx ↦ ?_
    obtain ⟨A, ha, hc⟩ := LocallyCountableSpace.out x
    obtain ⟨B, hb, hB⟩ := LocallyPseudoMetrizableSpace.out x
    obtain ⟨V, hv, hvo, hxv, hvc⟩ :=
      locallyConnectedSpace_iff_subsets_isOpen_isConnected.mp inferInstance x _ (inter_mem ha hb)
    have := (hc.mono (hv.trans inter_subset_left)).to_subtype
    have : PseudoMetrizableSpace V :=
      (IsEmbedding.inclusion (hv.trans inter_subset_right)).isInducing.pseudoMetrizableSpace
    have := isPreconnected_iff_preconnectedSpace.mp hvc.isPreconnected
    have := stronglyConnectedSpace_of_preconnectedSpace_of_countable (X := V)
    have := indiscreteTopology_of_stronglyConnectedSpace_of_completelyRegularSpace (X := V)
    obtain ⟨y, hy, hyu⟩ := mem_closure_iff.mp hx V hvo hxv
    exact (Inseparable.all (⟨x, hxv⟩ : V) ⟨y, hy⟩).mem_open_iff
      (ho.preimage continuous_subtypeVal) |>.mpr hyu

end TopologyByExample

end
end _Consolidated_001

-- Source: TopologyByExample.Theorems.PiCompact4
section _Consolidated_002

/-!
# Compactness, spread and copies of the Stone–Čech compactification

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Topology Cardinal TopologicalSpace Filter Order SeparationQuotient

namespace TopologyByExample

universe u

variable {X : Type u} [TopologicalSpace X]

namespace ZeroSetFSpace

variable [CompactSpace X] [T2Space X] [ZeroSetFSpace X]

private theorem beta (h : ¬Finite X) : ∃ f : Ultrafilter ℕ → X, IsEmbedding f := by
  have : FSpace X := zeroSetF_fSpace
  exact (CompactHausdorff.fSpace_compact_t2_infinite_containsBetaNat h).out

/-- A copy of the ultrafilter space gives the lower bound. -/
theorem large (h : ¬Finite X) : ¬(#X < 2 ^ 𝔠) := by
  obtain ⟨f, hf⟩ := beta h
  have hle : lift.{u} #(Ultrafilter ℕ) ≤ lift.{0} #X :=
    lift_mk_le'.mpr ⟨⟨f, hf.injective⟩⟩
  rw [UltrafilterCardinalities.stoneCech, lift_power, lift_ofNat, lift_continuum,
    lift_uzero] at hle
  exact not_lt.mpr hle

/-- Novák's noncompact countably compact subspace obstructs hereditary realcompactness. -/
theorem not_hereditarilyRealcompact (h : ¬Finite X) : ¬HereditarilyRealcompactSpace X := by
  intro hh
  obtain ⟨f, hf⟩ := beta h
  exact NovakSpace.not_hereditaryRealcompact_ultrafilters (hereditaryRealcompact_of_embedding hf)

end ZeroSetFSpace

private theorem tight_compact [CompactSpace X] [RegularSpace X] [CountableSpread X] :
    CountablyTightSpace (SeparationQuotient X) := by
  have : CompactSpace (SeparationQuotient X) :=
    Function.Surjective.compactSpace continuous_mk surjective_mk
  by_contra hn
  obtain ⟨x, hx⟩ := CompactHausdorff.compact_t2_not_countablyTight_exists_free_sequence hn
  choose y hy using fun i ↦ surjective_mk (x i)
  let U (i : OmegaOne) := (closure (x '' Iio i))ᶜ ∩ (closure (x '' Ici (succ i)))ᶜ
  apply not_countable (α := OmegaOne)
  refine CountableSpread.countable_index y (fun i ↦ SeparationQuotient.mk ⁻¹' U i)
    (fun _ ↦ (isClosed_closure.isOpen_compl.inter
      isClosed_closure.isOpen_compl).preimage continuous_mk) fun i j ↦ ?_
  rw [mem_preimage, hy]
  constructor
  · intro h
    exact le_antisymm (le_of_not_gt fun h' ↦ h.1 (subset_closure (mem_image_of_mem x h')))
      (le_of_not_gt fun h' ↦ h.2 (subset_closure (mem_image_of_mem x (succ_le_iff.mpr h'))))
  rintro rfl
  exact ⟨fun h ↦ disjoint_left.mp (hx i) h (subset_closure (mem_image_of_mem x (self_mem_Ici))),
    fun h ↦ disjoint_left.mp (hx (succ i)) (subset_closure (mem_image_of_mem x (lt_succ i))) h⟩

/-- A compact neighbourhood suffices to reduce tightness to the compact Hausdorff case. -/
theorem CountableSpread.tight [WeaklyLocallyCompactSpace X] [RegularSpace X]
    [CountableSpread X] : CountablyTightSpace X := by
  constructor
  intro A x hx
  obtain ⟨K, hk, hn⟩ := WeaklyLocallyCompactSpace.exists_compact_mem_nhds x
  have : CompactSpace K := isCompact_iff_compactSpace.mp hk
  have : CountableSpread K := countableSpread_of_embedding IsEmbedding.subtypeVal
  have := tight_compact (X := K)
  let p : K := ⟨x, mem_of_mem_nhds hn⟩
  let S := (Subtype.val : K → X) ⁻¹' A
  have hp : p ∈ closure S := by
    rw [IsInducing.subtypeVal.closure_eq_preimage_closure_image]
    apply mem_closure_iff_nhds.mpr
    intro W hw
    obtain ⟨y, ⟨hy, hy'⟩, ha⟩ := mem_closure_iff_nhds.mp hx _ (inter_mem hw hn)
    exact ⟨y, hy, ⟨⟨y, hy'⟩, ha, rfl⟩⟩
  rw [isInducing_mk.closure_eq_preimage_closure_image] at hp
  obtain ⟨T, ht, hc, hp'⟩ := CountablyTightSpace.out _ _ hp
  choose g hg he using fun t : T ↦ ht t.property
  have hm : p ∈ closure (range g) := by
    rw [isInducing_mk.closure_eq_preimage_closure_image]
    exact closure_mono (s := T) (t := SeparationQuotient.mk '' range g)
      (fun y hy ↦ ⟨g ⟨y, hy⟩, mem_range_self _, he _⟩) hp'
  have := hc.to_subtype
  refine ⟨Subtype.val '' range g, image_subset_iff.mpr ?_, (countable_range g).image _, ?_⟩
  · rintro _ ⟨t, rfl⟩
    exact hg t
  exact image_closure_subset_closure_image continuous_subtypeVal (mem_image_of_mem _ hm)

end TopologyByExample

end
end _Consolidated_002

-- Source: TopologyByExample.Theorems.PiCompactF
section _Consolidated_003

/-!
# Nonhomogeneity of infinite compact Hausdorff F-spaces

Prescribing the row projection in a linked matrix construction supplies a
weak P-point outside the images of a fixed ultrafilter on the naturals.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Topology Cardinal TopologicalSpace Filter

namespace TopologyByExample.ZeroSetFSpace

open LinkedFilters LinkedMatrix SpecialPoints

private theorem project (v : Ultrafilter ℕ) :
    ∃ p : StoneCechRemainder, IsWeakPPoint p ∧ ∃ g : ℕ → ℕ, p.val.map g = v := by
  let F := (v : Filter ℕ).bind fun r ↦ Filter.map (Prod.mk r) (cofinite : Filter Node)
  have hi : Independent rowEntry F univ := by
    intro p _
    apply frequently_mem_iff_neBot.mp
    apply frequently_iff_forall_eventually_exists_and.mpr
    intro W hw
    change ∀ᶠ r in (v : Filter ℕ), (Prod.mk r ⁻¹' {z | W z})ᶜ.Finite at hw
    obtain ⟨r, hr⟩ := hw.exists
    obtain ⟨z, hz, h⟩ := ((row_pattern_infinite r p.columns p.rows p.degree
      p.admissible).sdiff hr).nonempty
    exact ⟨(r, z), hz, not_not.mp h⟩
  obtain ⟨u, hu, hok⟩ := exists_ok_ultrafilter rowEntry
    (fun x y _ _ h ↦ rowEntry_mono x y h) row_finite_excess_intersection F hi cardinal_index
  let e : Ground ≃ ℕ := Classical.choice (Cardinal.eq.mp
    ((mk_eq_aleph0 Ground).trans mk_nat.symm))
  have hf : (u.map e : Filter ℕ) ≤ cofinite := by
    intro S hs
    change e ⁻¹' S ∈ u
    apply hu
    change ∀ᶠ r in (v : Filter ℕ), ((e ∘ Prod.mk r) ⁻¹' S)ᶜ.Finite
    refine Eventually.of_forall fun r ↦ ?_
    exact (mem_cofinite.mp hs).preimage (e.injective.comp
      (fun _ _ h ↦ (Prod.mk.inj h).2 : Function.Injective (Prod.mk r : Node → Ground))).injOn
  let p : StoneCechRemainder := ⟨u.map e, by
    rintro ⟨n, hn⟩
    have h := hf (finite_singleton n).compl_mem_cofinite
    rw [← hn] at h
    simp at h⟩
  have : Uncountable Index := aleph0_lt_mk_iff.mp
    (by rw [cardinal_index]; exact aleph0_lt_continuum)
  have hp : IsOKPoint Index p := (hok.map_equiv e).isOKPoint
  refine ⟨p, hp.isWeakPPoint, Prod.fst ∘ e.symm, ?_⟩
  apply Ultrafilter.coe_le_coe.mp
  intro S hs
  change e ⁻¹' ((Prod.fst ∘ e.symm) ⁻¹' S) ∈ u
  apply hu
  change ∀ᶠ r in (v : Filter ℕ), ∀ᶠ z in (cofinite : Filter Node), (e.symm (e (r,z))).1 ∈ S
  exact (show ∀ᶠ r in (v : Filter ℕ), r ∈ S from hs).mono fun r hr ↦
    Eventually.of_forall fun z ↦ by simpa using hr

private theorem different (q : StoneCechRemainder) :
    ∃ p : StoneCechRemainder, IsWeakPPoint p ∧ ∀ f : ℕ → ℕ, q.val.map f ≠ p.val := by
  by_contra! h
  have hs : Function.Surjective (fun f : ℕ → ℕ ↦ q.val.map f) := by
    intro v
    obtain ⟨p, hp, g, rfl⟩ := project v
    obtain ⟨f, hf⟩ := h p hp
    exact ⟨g ∘ f, (Ultrafilter.map_map q.val f g).symm.trans (congrArg (Ultrafilter.map g) hf)⟩
  have hle := mk_le_of_surjective hs
  rw [UltrafilterCardinalities.stoneCech, mk_arrow, lift_id, mk_nat] at hle
  exact (cantor 𝔠).not_ge (hle.trans aleph0_power_aleph0.le)

variable {X : Type*} [TopologicalSpace X]

private def points (e : Ultrafilter ℕ → X) := range (fun i : ℕ ↦ e (pure i))

private theorem outside {q : StoneCechRemainder} (hq : IsWeakPPoint q)
    {f : Ultrafilter ℕ → X} (hf : IsEmbedding f) {A : Set X} (ha : A.Countable)
    (hz : f q.val ∉ A) (hp : f q.val ∉ closure (A ∩ points f)) :
    f q.val ∉ closure (A ∩ range f) := by
  let g (u : StoneCechRemainder) := f u.val
  have hg : IsEmbedding g := hf.comp IsEmbedding.subtypeVal
  have hh := hq (g ⁻¹' A) (ha.preimage hg.injective) hz
  rw [hg.closure_eq_preimage_closure_image] at hh
  have hs : A ∩ range f ⊆ (A ∩ points f) ∪ g '' (g ⁻¹' A) := by
    rintro _ ⟨hx, t, rfl⟩
    by_cases ht : t ∈ range (pure : ℕ → Ultrafilter ℕ)
    · obtain ⟨i, rfl⟩ := ht
      exact .inl ⟨hx, i, rfl⟩
    exact .inr ⟨⟨t, ht⟩, hx, rfl⟩
  intro hc
  have := closure_mono hs hc
  rw [closure_union] at this
  exact hh (this.resolve_left hp)

private theorem common [T2Space X] {p q : StoneCechRemainder}
    (h : ∀ f : ℕ → ℕ, q.val.map f ≠ p.val)
    {f g : Ultrafilter ℕ → X} (hf : IsEmbedding f) (hg : IsEmbedding g)
    (he : f p.val = g q.val) : g q.val ∉ closure (points f ∩ points g) := by
  classical
  let S := {n : ℕ | g (pure n) ∈ points f}
  choose! k hk using fun n (hn : n ∈ S) ↦ show ∃ m : ℕ, f (pure m) = g (pure n) from hn
  have ht : EqOn (f ∘ Ultrafilter.map k) g ((pure : ℕ → Ultrafilter ℕ) '' S) := by
    rintro _ ⟨n, hn, rfl⟩
    rw [Function.comp_apply, Ultrafilter.map_pure]
    exact hk n hn
  have hs : points f ∩ points g ⊆ g '' ((pure : ℕ → Ultrafilter ℕ) '' S) := by
    rintro _ ⟨hx, n, rfl⟩
    exact ⟨pure n, ⟨n, hx, rfl⟩, rfl⟩
  intro hz
  apply h k
  apply hf.injective
  rw [he]
  apply ht.closure (hf.continuous.comp (StoneCechNaturals.continuous_map_nat k)) hg.continuous
  rw [hg.closure_eq_preimage_closure_image]
  exact closure_mono hs hz

private theorem bump [CompletelyRegularSpace X] {A B : Set X} (ha : A.Countable)
    (hb : IsClosed B) :
    ∃ k : C(X, ℝ), (∀ x ∈ A \ B, k x ≠ 0) ∧ ∀ x ∈ B, k x = 0 := by
  have := (ha.mono (sdiff_subset (s := A) (t := B))).to_subtype
  have aux (x : ↥(A \ B)) : ∃ U : Set X, IsCozero U ∧ x.val ∈ U ∧ Disjoint U B := by
    obtain ⟨f, hf, h0, h1⟩ := CompletelyRegularSpace.completely_regular x.val B hb x.property.2
    let k : C(X, ℝ) := ⟨fun y ↦ (f y : ℝ) - 1, (continuous_subtypeVal.comp hf).sub continuous_const⟩
    refine ⟨_, cozero_ne k, by simp [k, h0], disjoint_left.mpr fun y hy hy' ↦ hy ?_⟩
    have he : f y = 1 := h1 hy'
    simp [k, he]
  choose U hu hx hd using aux
  obtain ⟨k, hk⟩ := cozero_repr (isCozero_sUnion (countable_range U)
    (by rintro _ ⟨x, rfl⟩; exact hu x))
  refine ⟨k, fun x h ↦ ?_, fun x h ↦ ?_⟩
  · exact (Set.ext_iff.mp hk x).mpr ⟨_, mem_range_self _, hx ⟨x, h⟩⟩
  by_contra hn
  obtain ⟨_, ⟨y, rfl⟩, hy⟩ := (Set.ext_iff.mp hk x).mp hn
  exact disjoint_left.mp (hd y) hy h

private theorem avoid {p q : StoneCechRemainder}
    (hq : IsWeakPPoint q) {f g : Ultrafilter ℕ → X} (hf : IsEmbedding f) (hg : IsEmbedding g)
    (he : f p.val = g q.val) (h : g q.val ∉ closure (points f ∩ points g)) :
    f p.val ∈ closure (points f \ range g) := by
  have hz : g q.val ∉ points f := by
    rintro ⟨i, hi⟩
    exact p.property ⟨i, hf.injective (hi.trans he.symm)⟩
  have hout := outside hq hg (countable_range _) hz h
  rw [← he] at hout
  have hd : f p.val ∈ closure (points f) := by
    have hs := image_closure_subset_closure_image hf.continuous
      (mem_image_of_mem f (denseRange_pure p.val))
    rwa [← range_comp] at hs
  have hs : points f ⊆ (points f \ range g) ∪ (points f ∩ range g) := by grind
  have := closure_mono hs hd
  rw [closure_union] at this
  exact this.resolve_right hout

private theorem incompatible [CompactSpace X] [T2Space X] [FSpace X]
    {p q : StoneCechRemainder} (hp : IsWeakPPoint p) (hq : IsWeakPPoint q)
    (h : ∀ f : ℕ → ℕ, q.val.map f ≠ p.val)
    {f g : Ultrafilter ℕ → X} (hf : IsEmbedding f) (hg : IsEmbedding g)
    (he : f p.val = g q.val) : False := by
  have hc := common h hf hg he
  have hx := avoid hq hf hg he hc
  rw [← he, inter_comm] at hc
  have hy := avoid hp hg hf he.symm hc
  rw [← he] at hy
  obtain ⟨a, ha, ha'⟩ := bump (A := points f) (countable_range _)
    (isCompact_range hg.continuous).isClosed
  obtain ⟨b, hb, hb'⟩ := bump (A := points g) (countable_range _)
    (isCompact_range hf.continuous).isClosed
  let c : C(X, ℝ) := ⟨fun x ↦ max (|a x| - |b x|) 0,
    (a.continuous.abs.sub b.continuous.abs).max continuous_const⟩
  let d : C(X, ℝ) := ⟨fun x ↦ max (|b x| - |a x|) 0,
    (b.continuous.abs.sub a.continuous.abs).max continuous_const⟩
  have hd : Disjoint {x | c x ≠ 0} {x | d x ≠ 0} := by
    refine disjoint_left.mpr fun x hc hd ↦ ?_
    rcases le_total |a x| |b x| with h | h
    · exact hc (max_eq_right (sub_nonpos.mpr h))
    exact hd (max_eq_right (sub_nonpos.mpr h))
  refine disjoint_left.mp (FSpace.out c d hd) (closure_mono ?_ hx) (closure_mono ?_ hy)
  · rintro _ ⟨⟨n, rfl⟩, hn⟩
    have h := ha _ ⟨⟨n, rfl⟩, hn⟩
    have he := hb' _ (mem_range_self (pure n))
    change c (f (pure n)) ≠ 0
    simp [c, he, h]
  · rintro _ ⟨⟨n, rfl⟩, hn⟩
    have h := hb _ ⟨⟨n, rfl⟩, hn⟩
    have he := ha' _ (mem_range_self (pure n))
    change d (g (pure n)) ≠ 0
    simp [d, he, h]

/-- Two weak P-points of different types obstruct homogeneity. -/
theorem not_homogeneous [CompactSpace X] [T2Space X] [ZeroSetFSpace X] (h : ¬Finite X) :
    ¬HomogeneousSpace X := by
  intro hh
  have : FSpace X := zeroSetF_fSpace
  obtain ⟨f, hf⟩ := (CompactHausdorff.fSpace_compact_t2_infinite_containsBetaNat h).out
  obtain ⟨p, hp, hn⟩ := different weakNonPPoint
  obtain ⟨e, he⟩ := hh.out (f weakNonPPoint.val) (f p.val)
  exact incompatible hp weakNonPPoint_isWeakPPoint hn hf (e.isEmbedding.comp hf) he.symm

end TopologyByExample.ZeroSetFSpace

end
end _Consolidated_003

-- Source: TopologyByExample.Theorems.PiNetworkMetric
section _Consolidated_004

/-!
# Pseudometrization by a σ-locally finite k-network

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Topology TopologicalSpace Filter

namespace TopologyByExample.NetworkMetric

variable {X : Type*} [TopologicalSpace X]

private def hits (A : Set (Set X)) (S : Set X) := {a ∈ A | (a ∩ S).Nonempty}

private def levels (B : ℕ → Set (Set X)) (n : ℕ) :=
  ⋃ i ≤ n, closure '' B i

private theorem local_hits {B : ℕ → Set (Set X)}
    (hf : ∀ n, LocallyFinite (fun b : B n ↦ (b : Set X))) (n : ℕ) (x : X) :
    ∃ S ∈ 𝓝 x, (hits (levels B n) S).Finite := by
  choose U hu hfu using fun i ↦ (hf i).closure x
  refine ⟨⋂ i ∈ Iic n, U i, (biInter_mem (finite_Iic n)).mpr fun i _ ↦ hu i, ?_⟩
  refine ((finite_Iic n).biUnion fun i _ ↦
    (hfu i).image (fun b : B i ↦ closure (b : Set X))).subset ?_
  rintro a ⟨ha, y, hy, hys⟩
  obtain ⟨i, hi, b, hb, rfl⟩ := mem_iUnion₂.mp ha
  exact mem_iUnion₂.mpr ⟨i, hi, ⟨b, hb⟩, ⟨y, hy, mem_iInter₂.mp hys i hi⟩, rfl⟩

private theorem near [RegularSpace X] [FirstCountableTopology X]
    {B : ℕ → Set (Set X)} (h : IsKNetwork (⋃ n, B n)) (x : X) {U : Set X} (hu : U ∈ 𝓝 x) :
    ∃ n, ⋃₀ {a ∈ levels B n | x ∈ a ∧ a ⊆ U} ∈ 𝓝 x := by
  obtain ⟨K, hk, hc, hku⟩ := exists_mem_nhds_isClosed_subset hu
  obtain ⟨V, hv⟩ := (𝓝 x).exists_antitone_basis
  by_contra! hn
  have pick (n : ℕ) : ∃ y ∈ V n ∩ interior K,
      y ∉ ⋃₀ {a ∈ levels B n | x ∈ a ∧ a ⊆ U} := by
    by_contra! he
    exact hn n (mem_of_superset (inter_mem (hv.mem n) (interior_mem_nhds.mpr hk))
      (fun y hy ↦ he y hy))
  choose y hy he using pick
  have ht := hv.tendsto (φ := y) fun n ↦ (hy n).1
  obtain ⟨F, hb, hf, hcov, hsub⟩ := h _ ht.isCompact_insert_range _ isOpen_interior
    (insert_subset (mem_interior_iff_mem_nhds.mpr hk) (range_subset_iff.mpr fun n ↦ (hy n).2))
  have avoid : ∀ᶠ n in atTop, ∀ a ∈ F, y n ∉ a := by
    refine (eventually_all_finite hf).mpr fun a ha ↦ ?_
    by_cases hx : x ∈ closure a
    · obtain ⟨i, hi⟩ := mem_iUnion.mp (hb ha)
      filter_upwards [eventually_ge_atTop i] with n hn' hyn
      exact he n (mem_sUnion.mpr ⟨closure a,
        ⟨mem_iUnion₂.mpr ⟨i, hn', a, hi, rfl⟩, hx,
          (closure_minimal ((subset_sUnion_of_mem ha).trans
            (hsub.trans interior_subset)) hc).trans hku⟩, subset_closure hyn⟩)
    · filter_upwards [ht.eventually (isClosed_closure.isOpen_compl.eventually_mem hx)]
        with n hn' hyn
      exact hn' (subset_closure hyn)
  obtain ⟨n, hn'⟩ := avoid.exists
  obtain ⟨a, ha, hya⟩ := mem_sUnion.mp (hcov (Or.inr (mem_range_self n)))
  exact hn' a ha hya

private def patch (A D F : Set (Set X)) :=
  interior (⋃₀ F) ∩ interior (⋃₀ {d ∈ D | (hits A d).Finite ∧ F ⊆ hits A d})

private theorem patches {A D : Set (Set X)} (hd : ∀ x : X, ∃ S ∈ 𝓝 x, (hits D S).Finite) :
    LocallyFinite (patch A D) := by
  intro x
  obtain ⟨S, hs, hf⟩ := hd x
  have hfin : {d ∈ hits D S | (hits A d).Finite}.Finite := hf.subset fun _ h ↦ h.1
  refine ⟨S, hs, (hfin.biUnion fun d h ↦ h.2.powerset).subset ?_⟩
  rintro F ⟨y, ⟨_, hy⟩, hys⟩
  obtain ⟨d, ⟨hD, hdf, hdF⟩, hyd⟩ := mem_sUnion.mp (interior_subset hy)
  exact mem_iUnion₂.mpr ⟨d, ⟨⟨hD, y, hyd, hys⟩, hdf⟩, hdF⟩

/-- First countability upgrades a σ-locally finite k-network in a regular space to a base. -/
theorem pseudo [RegularSpace X] [FirstCountableTopology X] [SigmaLocallyFiniteKNetwork X] :
    PseudoMetrizableSpace X := by
  obtain ⟨B, h, hf⟩ := SigmaLocallyFiniteKNetwork.out (X := X)
  let W (p : ℕ) := patch (levels B p.unpair.1) (levels B p.unpair.2)
  suffices SigmaLocallyFiniteBase X from pseudoMetrizableSpace_of_sigmaLocallyFiniteBase
  refine ⟨⟨fun p ↦ range (W p), isTopologicalBasis_of_isOpen_of_nhds ?_ ?_,
    fun p ↦ (patches (A := levels B p.unpair.1) (local_hits hf p.unpair.2)).on_range⟩⟩
  · intro u hu
    obtain ⟨p, F, rfl⟩ := mem_iUnion.mp hu
    exact isOpen_interior.inter isOpen_interior
  · intro x U hx hu
    obtain ⟨n, hn⟩ := near h x (hu.mem_nhds hx)
    let F := {a ∈ levels B n | x ∈ a ∧ a ⊆ U}
    obtain ⟨S, hs, hsf⟩ := local_hits hf n x
    obtain ⟨m, hm⟩ := near h x hs
    refine ⟨patch (levels B n) (levels B m) F,
      mem_iUnion.mpr ⟨Nat.pair n m, ?_⟩, ⟨mem_interior_iff_mem_nhds.mpr hn,
        mem_interior_iff_mem_nhds.mpr (mem_of_superset hm (sUnion_mono ?_))⟩,
      inter_subset_left.trans (interior_subset.trans (sUnion_subset fun a ha ↦ ha.2.2))⟩
    · simp only [W, Nat.unpair_pair]
      exact mem_range_self F
    · rintro d ⟨hd, hxd, hds⟩
      exact ⟨hd, hsf.subset (fun a ha ↦ ⟨ha.1, ha.2.mono (inter_subset_inter_right _ hds)⟩),
        fun a ha ↦ ⟨ha.1, x, ha.2.1, hxd⟩⟩

end TopologyByExample.NetworkMetric

end
end _Consolidated_004

-- Source: TopologyByExample.Theorems.PiOrdered
section _Consolidated_005

/-!
# Generalized ordered spaces

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Topology TopologicalSpace Set Filter

namespace TopologyByExample.GeneralizedOrderedSpace

universe u

variable {X : Type u} [t : TopologicalSpace X]

/-- The order and convex neighbourhoods restrict along the embedding. -/
theorem of_real_embedding [h : EmbeddableInRealLine X] : GeneralizedOrderedSpace X := by
  obtain ⟨f, hf⟩ := h.out
  have : GeneralizedOrderedSpace ℝ :=
    generalizedOrdered_of_orderable ⟨inferInstance, inferInstance⟩
  exact generalizedOrdered_of_embedding hf

private abbrev ConvexBasis (X : Type*) [TopologicalSpace X] [LinearOrder X] :=
  ∀ x : X, ∀ U ∈ 𝓝 x, ∃ V ∈ 𝓝 x, OrdConnected V ∧ V ⊆ U

private theorem dual [LinearOrder X] (h : ConvexBasis X) : ConvexBasis Xᵒᵈ := by
  intro x U hu
  obtain ⟨V, hv, ho, hs⟩ := h x U hu
  exact ⟨V, hv, ho.dual, hs⟩

private theorem finer [LinearOrder X] [T1Space X] (h : ConvexBasis X) :
    t ≤ Preorder.topology X := by
  have ho : @OrderTopology X (Preorder.topology X) _ :=
    @OrderTopology.mk X (Preorder.topology X) _ rfl
  exact (@continuous_id_iff_le X t (Preorder.topology X)).mp
    ((@OrderTopology.continuous_iff X X (Preorder.topology X) _ ho t id).mpr
    fun a ↦ ⟨SatV1.isOpen_Ioi_of_convex_nhds h a, SatV1.isOpen_Iio_of_convex_nhds h a⟩)

/-- The identity onto the order topology is a continuous bijection from a compact space. -/
theorem orderable_of_compact [h : GeneralizedOrderedSpace X] [CompactSpace X] :
    ∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder := by
  obtain ⟨o, ho⟩ := h.out
  have haus : @T2Space X (Preorder.topology X) := by
    let := Preorder.topology X
    have : OrderTopology X := ⟨rfl⟩
    infer_instance
  have hc := @Continuous.isClosedMap X X t (Preorder.topology X) _ haus id
    (continuous_id_iff_le.mpr (finer ho))
  refine ⟨o, ⟨le_antisymm (finer ho) fun U hu ↦ ?_⟩⟩
  have hh := hc Uᶜ hu.isClosed_compl
  rw [image_id] at hh
  exact (@isClosed_compl_iff X (Preorder.topology X) U).mp hh

private theorem lower [LinearOrder X] [T1Space X] [PreconnectedSpace X]
    (h : ConvexBasis X) {V : Set X} {x : X} (hv : V ∈ 𝓝 x) (ho : OrdConnected V) :
    ∃ U ∈ @nhds X (Preorder.topology X) x, ∀ y ∈ U, y ≤ x → y ∈ V := by
  by_cases hn : ∃ a ∈ V, a < x
  · obtain ⟨a, ha, hax⟩ := hn
    refine ⟨Ioi a, ?_, fun y hy hyx ↦ ho.out ha (mem_of_mem_nhds hv) ⟨hy.le, hyx⟩⟩
    let := Preorder.topology X
    have : OrderTopology X := ⟨rfl⟩
    exact isOpen_Ioi.mem_nhds hax
  have op : IsOpen (Ici x) := by
    refine isOpen_iff_mem_nhds.mpr fun y hy ↦ ?_
    rcases (show x ≤ y from hy).eq_or_lt with rfl | hl
    · exact mem_of_superset hv fun z hz ↦ le_of_not_gt fun e ↦ hn ⟨z, hz, e⟩
    exact mem_of_superset ((SatV1.isOpen_Ioi_of_convex_nhds h _).mem_nhds hl) Ioi_subset_Ici_self
  have cl : IsClosed (Ici x) := by
    rw [← isOpen_compl_iff, compl_Ici]
    exact SatV1.isOpen_Iio_of_convex_nhds h _
  have he := IsClopen.eq_univ ⟨cl, op⟩ ⟨x, le_rfl⟩
  exact ⟨univ, univ_mem, fun y _ hy ↦
    (hy.antisymm (show y ∈ Ici x from he.symm ▸ mem_univ y)).symm ▸ mem_of_mem_nhds hv⟩

/-- Connectedness rules out a one-sided neighbourhood except at an endpoint. -/
theorem orderable_of_connected [h : GeneralizedOrderedSpace X] [PreconnectedSpace X] :
    ∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder := by
  obtain ⟨o, ho⟩ := h.out
  refine ⟨o, ⟨le_antisymm (finer ho) fun U hu ↦ ?_⟩⟩
  refine (@isOpen_iff_mem_nhds X (Preorder.topology X) U).mpr fun x hx ↦ ?_
  obtain ⟨V, hv, hc, hs⟩ := ho x U (hu.mem_nhds hx)
  obtain ⟨A, ha, hl⟩ := lower ho hv hc
  have : T1Space Xᵒᵈ := inferInstanceAs (T1Space X)
  have : PreconnectedSpace Xᵒᵈ := inferInstanceAs (PreconnectedSpace X)
  obtain ⟨B, hb, hr⟩ := lower (dual ho) (x := OrderDual.toDual x) hv hc.dual
  have he : Preorder.topology Xᵒᵈ = Preorder.topology X := by
    let := Preorder.topology X
    have : OrderTopology X := ⟨rfl⟩
    exact (OrderTopology.topology_eq_generate_intervals (α := Xᵒᵈ)).symm
  rw [he] at hb
  exact mem_of_superset (inter_mem ha hb) fun y hy ↦ hs
    ((le_total y x).elim (hl y hy.1) (hr y hy.2))

private theorem radial_left [LinearOrder X] (h : ConvexBasis X) {A : Set X} {x : X}
    (hx : x ∈ closure (A ∩ Iio x)) :
    ∃ (I : Type u) (_ : Nonempty I) (_ : LinearOrder I) (_ : WellFoundedLT I) (f : I → X),
      (∀ i, f i ∈ A) ∧ Tendsto f atTop (𝓝 x) := by
  obtain ⟨S, hs, hw, hc⟩ := PerfectOrder.exists_isWF_cofinal (A ∩ Iio x)
  obtain ⟨a, -, ha⟩ := mem_closure_iff.mp hx univ isOpen_univ (mem_univ _)
  obtain ⟨b, hb, -⟩ := hc a ha
  have : Nonempty S := ⟨⟨b, hb⟩⟩
  refine ⟨S, inferInstance, inferInstance, hw, Subtype.val, fun i ↦ (hs i.property).1, ?_⟩
  intro U hu
  obtain ⟨V, hv, ho, hvu⟩ := h x U hu
  obtain ⟨y, hy, hya⟩ := mem_closure_iff_nhds.mp hx V hv
  obtain ⟨z, hz, hyz⟩ := hc y hya
  exact mem_atTop_sets.mpr ⟨⟨z, hz⟩, fun w hw ↦ hvu (ho.out hy (mem_of_mem_nhds hv)
    ⟨hyz.trans hw, (hs w.property).2.le⟩)⟩

/-- Approach a closure point by a well-ordered cofinal subset on one side. -/
theorem radial [h : GeneralizedOrderedSpace X] : RadialSpace X := by
  obtain ⟨o, ho⟩ := h.out
  apply RadialSpace.of_net.{u,u}
  intro A x hx
  by_cases ha : x ∈ A
  · exact ⟨PUnit, inferInstance, inferInstance, inferInstance, fun _ ↦ x, fun _ ↦ ha,
      tendsto_const_nhds⟩
  have hsub : A ⊆ (A ∩ Iio x) ∪ (A ∩ Ioi x) := by
    intro y hy
    rcases lt_trichotomy y x with hl | rfl | hr
    · exact Or.inl ⟨hy, hl⟩
    · exact (ha hy).elim
    · exact Or.inr ⟨hy, hr⟩
  have hh := closure_mono hsub hx
  rw [closure_union] at hh
  exact hh.elim (radial_left ho) (radial_left (dual ho) (x := OrderDual.toDual x) (A := A))

/-- Radiality suffices to extract a convergent subsequence. -/
theorem sequentiallyCompact [GeneralizedOrderedSpace X] [CountablyCompactSpace X] :
    SeqCompactSpace X := by
  have := radial (X := X)
  exact seqCompactSpace_of_countablyCompactSpace_of_radialSpace

private theorem countable_left [LinearOrder X] [T1Space X] (h : ConvexBasis X)
    (x : X) (S : Set X) (hs : S ⊆ Iio x)
    (hc : x ∈ closure S → ∃ D ⊆ S, D.Countable ∧ x ∈ closure D) :
    (𝓝[S] x).IsCountablyGenerated := by
  by_cases hx : x ∈ closure S
  · obtain ⟨D, hd, hcount, he⟩ := hc hx
    have := hcount.to_subtype
    have hb : (𝓝[S] x).HasBasis (fun _ : D ↦ True) (fun y ↦ Ioi y.val ∩ S) := by
      refine hasBasis_iff.mpr fun U ↦ ⟨fun hu ↦ ?_, ?_⟩
      · obtain ⟨W, hw, hsub⟩ := mem_nhdsWithin_iff_exists_mem_nhds_inter.mp hu
        obtain ⟨V, hv, ho, hvw⟩ := h x W hw
        obtain ⟨y, hy, hyd⟩ := mem_closure_iff_nhds.mp he V hv
        refine ⟨⟨y, hyd⟩, trivial, fun z hz ↦ hsub ⟨hvw ?_, hz.2⟩⟩
        exact ho.out hy (mem_of_mem_nhds hv) ⟨hz.1.le, (hs hz.2).le⟩
      · rintro ⟨y, -, hy⟩
        exact mem_nhdsWithin_iff_exists_mem_nhds_inter.mpr
          ⟨_, (SatV1.isOpen_Ioi_of_convex_nhds h _).mem_nhds (hs (hd y.property)), hy⟩
    exact hb.isCountablyGenerated
  · rw [mem_closure_iff_nhdsWithin_neBot, not_neBot] at hx
    rw [hx]
    exact isCountablyGenerated_bot

private theorem combine [LinearOrder X] (x : X) (S : Set X)
    (hl : (𝓝[S ∩ Iio x] x).IsCountablyGenerated)
    (hr : (𝓝[S ∩ Ioi x] x).IsCountablyGenerated) : (𝓝[S] x).IsCountablyGenerated := by
  have he : S = ((S ∩ Iio x) ∪ (S ∩ Ioi x)) ∪ (S ∩ {x}) := by
    ext y
    simp only [mem_union, mem_inter_iff, mem_Iio, mem_Ioi, mem_singleton_iff]
    grind [lt_trichotomy y x]
  have hc : (𝓝[S ∩ {x}] x).IsCountablyGenerated := by
    by_cases h : x ∈ S
    · rw [inter_eq_self_of_subset_right (singleton_subset_iff.mpr h), nhdsWithin_singleton]
      infer_instance
    · rw [disjoint_iff_inter_eq_empty.mp (disjoint_singleton_right.mpr h), nhdsWithin_empty]
      exact isCountablyGenerated_bot
  rw [he, nhdsWithin_union, nhdsWithin_union]
  infer_instance

/-- Countable tightness yields countable bases for both one-sided filters. -/
theorem first_of_tight [h : GeneralizedOrderedSpace X] [CountablyTightSpace X] :
    FirstCountableTopology X where
  nhds_generated_countable x := by
    obtain ⟨o, ho⟩ := h.out
    have : T1Space Xᵒᵈ := inferInstanceAs (T1Space X)
    rw [← nhdsWithin_univ x]
    exact combine x univ (countable_left ho x _ inter_subset_right (CountablyTightSpace.out _ x))
      (countable_left (dual ho) (OrderDual.toDual x) _ inter_subset_right
        (CountablyTightSpace.out (univ ∩ Ioi x) x))

/-- On any countable trace, the filters on either side have countable local bases. -/
theorem alphaOne [h : GeneralizedOrderedSpace X] : Alpha.Space .one X := by
  obtain ⟨o, ho⟩ := h.out
  have : T1Space Xᵒᵈ := inferInstanceAs (T1Space X)
  apply Alpha.of_countably_generated
  intro x S hs
  exact combine x S (countable_left ho x _ inter_subset_right
      (fun hx ↦ ⟨_, subset_rfl, hs.mono inter_subset_left, hx⟩))
    (countable_left (dual ho) (OrderDual.toDual x) _ inter_subset_right
      (fun hx ↦ ⟨_, subset_rfl, hs.mono inter_subset_left, hx⟩))

/-- Disjoint intervals with room to separate two points can be found arbitrarily far
up the lower ray of any left limit point. -/
private theorem intervals [LinearOrder X] [T1Space X] (h : ConvexBasis X)
    {x : X} (hx : x ∈ closure (Iio x)) :
    ∃ M : Set (Set X), M.PairwiseDisjoint id ∧
      (∀ U ∈ M, IsOpen U ∧ U.Nontrivial ∧ U ⊆ Iio x) ∧
      ∀ a < x, ∃ U ∈ M, U ⊆ Ioi a := by
  let F := {U : Set X | ∃ a b : X, b < x ∧ U = Ioo a b ∧ U.Nontrivial}
  obtain ⟨M, hM, hd, hmax⟩ := exists_maximal_disjoint_subfamily F
  have step (a : X) (ha : a < x) : ∃ b, a < b ∧ b < x :=
    mem_closure_iff.mp hx (Ioi a) (SatV1.isOpen_Ioi_of_convex_nhds h _) ha
  have meet (a : X) (ha : a < x) : ∃ U ∈ M, ∃ y ∈ U, a < y := by
    obtain ⟨b, hab, hb⟩ := step a ha
    obtain ⟨c, hbc, hc⟩ := step b hb
    obtain ⟨d, hcd, hd'⟩ := step c hc
    have hf : Ioo a d ∈ F := ⟨a, d, hd', rfl, b, ⟨hab, hbc.trans hcd⟩,
      c, ⟨hab.trans hbc, hcd⟩, hbc.ne⟩
    by_contra! hn
    have hdisj (V : Set X) (hv : V ∈ M) : Disjoint (Ioo a d) V :=
      disjoint_left.mpr fun y hy hyv ↦ (hn V hv y hyv).not_gt hy.1
    exact (hn _ (hmax _ hf hdisj) b ⟨hab, hbc.trans hcd⟩).not_gt hab
  refine ⟨M, hd, ?_, ?_⟩
  · intro U hu
    obtain ⟨a, b, hb, rfl, hn⟩ := hM hu
    exact ⟨(SatV1.isOpen_Ioi_of_convex_nhds h a).inter
      (SatV1.isOpen_Iio_of_convex_nhds h b), hn, fun _ hy ↦ hy.2.trans hb⟩
  · intro a ha
    obtain ⟨U, hu, y, hy, hay⟩ := meet a ha
    obtain ⟨l, b, hb, rfl, -⟩ := hM hu
    obtain ⟨V, hv, z, hz, hbz⟩ := meet b hb
    have hne : Ioo l b ≠ V := fun he ↦ hbz.not_ge (show z ∈ Ioo l b from he.symm ▸ hz).2.le
    obtain ⟨r, s, _, rfl, _⟩ := hM hv
    refine ⟨_, hv, fun w hw ↦ lt_of_not_ge fun hwa ↦ ?_⟩
    exact disjoint_left.mp (hd hu hv hne) hy
      ⟨hw.1.trans_le (hwa.trans hay.le), hy.2.trans (hbz.trans hz.2)⟩

private theorem closure_left [LinearOrder X] (h : ConvexBasis X) {x : X} {S : Set X}
    (hx : x ∈ closure (Iio x)) (hc : ∀ a < x, ∃ y ∈ S, a < y ∧ y < x) :
    x ∈ closure S := by
  refine mem_closure_iff_nhds.mpr fun U hu ↦ ?_
  obtain ⟨V, hv, ho, hs⟩ := h x U hu
  obtain ⟨a, ha, hax⟩ := mem_closure_iff_nhds.mp hx V hv
  obtain ⟨y, hy, hay, hyx⟩ := hc a hax
  exact ⟨y, hs (ho.out ha (mem_of_mem_nhds hv) ⟨hay.le, hyx.le⟩), hy⟩

private theorem left_ccc [LinearOrder X] [T1Space X] (h : ConvexBasis X)
    (ccc : ∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) →
      S.PairwiseDisjoint id → S.Countable) (x : X) :
    (𝓝[univ ∩ Iio x] x).IsCountablyGenerated := by
  rw [univ_inter]
  refine countable_left h x _ subset_rfl fun hx ↦ ?_
  obtain ⟨M, hd, hm, hc⟩ := intervals h hx
  have := (ccc M (fun U hu ↦ ⟨(hm _ hu).1, (hm _ hu).2.1.nonempty⟩) hd).to_subtype
  choose f hf using fun U : M ↦ (hm _ U.property).2.1.nonempty
  have hs (U : M) : f U < x := (hm _ U.property).2.2 (hf U)
  refine ⟨range f, range_subset_iff.mpr hs, countable_range f, closure_left h hx ?_⟩
  intro a ha
  obtain ⟨U, hu, hsub⟩ := hc a ha
  exact ⟨_, mem_range_self ⟨U, hu⟩, hsub (hf ⟨U, hu⟩), hs _⟩

/-- The countable chain condition provides countably many cofinal intervals on each side. -/
theorem first_of_ccc [h : GeneralizedOrderedSpace X]
    (ccc : ∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) →
      S.PairwiseDisjoint id → S.Countable) : FirstCountableTopology X where
  nhds_generated_countable x := by
    obtain ⟨o, ho⟩ := h.out
    have : T1Space Xᵒᵈ := inferInstanceAs (T1Space X)
    rw [← nhdsWithin_univ x]
    exact combine x univ (left_ccc ho ccc x) (left_ccc (dual ho) ccc x)

private theorem no_left [LinearOrder X] [T2Space X] [ExtremallyDisconnected X]
    (h : ConvexBasis X) (x : X) : x ∉ closure (Iio x) := by
  intro hx
  obtain ⟨M, hd, hm, hc⟩ := intervals h hx
  have split (U : M) : ∃ A B : Set X, IsOpen A ∧ IsOpen B ∧ A.Nonempty ∧ B.Nonempty ∧
      A ⊆ U.val ∧ B ⊆ U.val ∧ Disjoint A B := by
    obtain ⟨ho, ⟨a, ha, b, hb, he⟩, -⟩ := hm _ U.property
    obtain ⟨A, B, hu, hv, hxA, hxB, hd'⟩ := t2_separation he
    exact ⟨_, _, ho.inter hu, ho.inter hv, ⟨a, ha, hxA⟩, ⟨b, hb, hxB⟩, inter_subset_left,
      inter_subset_left, hd'.mono inter_subset_right inter_subset_right⟩
  choose A B ha hb hna hnb hsa hsb hd' using split
  have key (V : M → Set X) (hn : ∀ U, (V U).Nonempty) (hs : ∀ U, V U ⊆ U.val) :
      x ∈ closure (⋃ U, V U) := by
    apply closure_left h hx
    intro a hax
    obtain ⟨U, hu, hsub⟩ := hc a hax
    obtain ⟨y, hy⟩ := hn ⟨U, hu⟩
    have hyU := hs ⟨U, hu⟩ hy
    exact ⟨y, mem_iUnion.mpr ⟨_, hy⟩, hsub hyU, (hm _ hu).2.2 hyU⟩
  have disj : Disjoint (⋃ U, A U) (⋃ U, B U) := by
    refine disjoint_iUnion_left.mpr fun U ↦ disjoint_iUnion_right.mpr fun V ↦ ?_
    by_cases he : U = V
    · exact he ▸ hd' U
    exact (hd U.property V.property (fun e ↦ he (Subtype.ext e))).mono (hsa U) (hsb V)
  exact disjoint_left.mp ((disj.closure_left (isOpen_iUnion hb)).closure_right
    (ExtremallyDisconnected.open_closure _ (isOpen_iUnion ha))) (key A hna hsa) (key B hnb hsb)

/-- Disjoint cofinal open sets cannot accumulate at the same point. -/
theorem discrete_of_extremallyDisconnected [h : GeneralizedOrderedSpace X]
    [ExtremallyDisconnected X] : DiscreteTopology X := by
  obtain ⟨o, ho⟩ := h.out
  have := t2_of_go (X := X)
  have : T2Space Xᵒᵈ := inferInstanceAs (T2Space X)
  have : ExtremallyDisconnected Xᵒᵈ := inferInstanceAs (ExtremallyDisconnected X)
  refine discreteTopology_iff_isOpen_singleton.mpr fun x ↦ ?_
  have he : ({x} : Set X) = (closure (Iio x))ᶜ ∩ (closure (Ioi x))ᶜ := by
    ext y
    constructor
    · rintro rfl
      exact ⟨no_left ho _, no_left (dual ho) _⟩
    · intro hy
      exact le_antisymm (le_of_not_gt fun h ↦ hy.2 (subset_closure h))
        (le_of_not_gt fun h ↦ hy.1 (subset_closure h))
  rw [he]
  exact isClosed_closure.isOpen_compl.inter isClosed_closure.isOpen_compl

end TopologyByExample.GeneralizedOrderedSpace

end
end _Consolidated_005

-- Source: TopologyByExample.Theorems.PiMoreOrdered
section _Consolidated_006

/-!
# Coverings, embeddings and separation in generalized ordered spaces

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Topology TopologicalSpace Set Filter

namespace TopologyByExample.GeneralizedOrderedSpace

universe u

variable {X : Type u} [t : TopologicalSpace X]

open scoped Interval

private abbrev CCC (X : Type*) [TopologicalSpace X] :=
  ∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable

private theorem cofinal [LinearOrder X] [T1Space X] (h : ConvexBasis X) (ccc : CCC X)
    (A : Set X) : ∃ S ⊆ A, S.Countable ∧ ∀ x ∈ A, ∃ s ∈ S, x ≤ s := by
  by_cases hm : ∃ x ∈ A, ∀ y ∈ A, y ≤ x
  · obtain ⟨x, hx, ht⟩ := hm
    exact ⟨{x}, singleton_subset_iff.mpr hx, countable_singleton _,
      fun y hy ↦ ⟨x, rfl, ht y hy⟩⟩
  push Not at hm
  let F := {U : Set X | ∃ a b : X, b ∈ A ∧ U = Ioo a b ∧ U.Nonempty}
  obtain ⟨M, hM, hd, hmax⟩ := exists_maximal_disjoint_subfamily F
  have hc := ccc M (by
    intro U hu
    obtain ⟨a, b, -, rfl, hn⟩ := hM hu
    exact ⟨(SatV1.isOpen_Ioi_of_convex_nhds h a).inter
      (SatV1.isOpen_Iio_of_convex_nhds h b), hn⟩) hd
  have := hc.to_subtype
  choose l r hr he hn using fun U : M ↦ hM U.property
  refine ⟨range r, range_subset_iff.mpr hr, countable_range _, fun x hx ↦ ?_⟩
  obtain ⟨a, ha, hxa⟩ := hm x hx
  obtain ⟨b, hb, hab⟩ := hm a ha
  obtain ⟨c, hc, hbc⟩ := hm b hb
  by_contra! hno
  have hdisj (U : Set X) (hu : U ∈ M) : Disjoint (Ioo a c) U := by
    apply disjoint_left.mpr
    intro y hy hyu
    let V : M := ⟨U, hu⟩
    have hy' : y ∈ Ioo (l V) (r V) := he V ▸ (show y ∈ V.val from hyu)
    exact (hno _ (mem_range_self V)).not_ge (hxa.trans (hy.1.trans hy'.2)).le
  have hu := hmax (Ioo a c) ⟨a, c, hc, rfl, b, hab, hbc⟩ hdisj
  exact disjoint_left.mp (hdisj _ hu) (show b ∈ Ioo a c from ⟨hab, hbc⟩) ⟨hab, hbc⟩

private theorem coinitial [LinearOrder X] [T1Space X] (h : ConvexBasis X) (ccc : CCC X)
    (A : Set X) : ∃ S ⊆ A, S.Countable ∧ ∀ x ∈ A, ∃ s ∈ S, s ≤ x := by
  have : T1Space Xᵒᵈ := inferInstanceAs (T1Space X)
  exact cofinal (dual h) ccc A

/-- On either side of each point of a countable dense set take a countable approximation
to the subspace in the order. -/
theorem hereditarilySeparable [h : GeneralizedOrderedSpace X] [SeparableSpace X] :
    HereditarilySeparableSpace X := by
  obtain ⟨o, ho⟩ := h.out
  have hc := countableChainCondition_of_separableSpace (X := X)
  obtain ⟨D, hd, hD⟩ := exists_countable_dense X
  have := hd.to_subtype
  constructor
  intro A
  choose L hl hlc hle using fun d : D ↦ cofinal ho hc (A ∩ Iic d.val)
  choose R hr hrc hre using fun d : D ↦ coinitial ho hc (A ∩ Ici d.val)
  let S := ⋃ d : D, L d ∪ R d
  have hs : S.Countable := countable_iUnion fun d ↦ (hlc d).union (hrc d)
  refine ⟨Subtype.val ⁻¹' S, hs.preimage Subtype.val_injective, fun x ↦ ?_⟩
  rw [IsEmbedding.subtypeVal.closure_eq_preimage_closure_image, mem_preimage]
  refine mem_closure_iff_nhds.mpr fun U hu ↦ ?_
  obtain ⟨V, hv, hv', hsub⟩ := ho x.val U hu
  obtain ⟨d, hdv, hdd⟩ := mem_closure_iff_nhds.mp (hD x.val) V hv
  let p : D := ⟨d, hdd⟩
  rcases le_total x.val d with hxd | hdx
  · obtain ⟨s, hs, hxs⟩ := hle p x.val ⟨x.property, hxd⟩
    exact ⟨s, hsub (hv'.out (mem_of_mem_nhds hv) hdv ⟨hxs, (hl p hs).2⟩),
      ⟨s, (hl p hs).1⟩, mem_iUnion.mpr ⟨p, Or.inl hs⟩, rfl⟩
  · obtain ⟨s, hs, hsx⟩ := hre p x.val ⟨x.property, hdx⟩
    exact ⟨s, hsub (hv'.out hdv (mem_of_mem_nhds hv) ⟨(hr p hs).2, hsx⟩),
      ⟨s, (hr p hs).1⟩, mem_iUnion.mpr ⟨p, Or.inr hs⟩, rfl⟩

private theorem pairs [LinearOrder X] [T1Space X] (h : ConvexBasis X) (ccc : CCC X)
    {ι : Type*} (U : ι → Set X) (p : X) :
    ∃ J : Set ι, J.Countable ∧ ∀ x : X, (∃ i j, [[p, x]] ⊆ U i ∪ U j) →
      ∃ i ∈ J, x ∈ U i := by
  let A := {x : X | ∃ i j, [[p, x]] ⊆ U i ∪ U j}
  obtain ⟨L, hl, hlc, hle⟩ := cofinal h ccc A
  obtain ⟨R, hr, hrc, hre⟩ := coinitial h ccc A
  have := (hlc.union hrc).to_subtype
  choose i j hij using fun s : ↥(L ∪ R) ↦ union_subset hl hr s.property
  refine ⟨range i ∪ range j, (countable_range i).union (countable_range j), fun x hx ↦ ?_⟩
  have he : ∃ s : ↥(L ∪ R), x ∈ [[p, s.val]] := by
    rcases le_total p x with hpx | hxp
    · obtain ⟨s, hs, hxs⟩ := hle x hx
      exact ⟨⟨s, Or.inl hs⟩, mem_uIcc.mpr (Or.inl ⟨hpx, hxs⟩)⟩
    · obtain ⟨s, hs, hsx⟩ := hre x hx
      exact ⟨⟨s, Or.inr hs⟩, mem_uIcc.mpr (Or.inr ⟨hsx, hxp⟩)⟩
  obtain ⟨s, hs⟩ := he
  exact (hij s hs).elim (fun hx ↦ ⟨i s, Or.inl (mem_range_self _), hx⟩)
    fun hx ↦ ⟨j s, Or.inr (mem_range_self _), hx⟩

/-- A maximal disjoint family of interiors of convex refinements is countable.
Pairs of cover members reach every point from one of those interiors. -/
theorem hereditarilyLindelof [h : GeneralizedOrderedSpace X]
    (ccc : ∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) →
      S.PairwiseDisjoint id → S.Countable) : HereditarilyLindelofSpace X := by
  obtain ⟨o, ho⟩ := h.out
  refine ⟨fun A _ ↦ isLindelof_of_countable_subcover fun {ι} U hu hU ↦ ?_⟩
  let F := {W : Set X | W.Nonempty ∧ ∃ V : Set X, W = interior V ∧ OrdConnected V ∧
    ∃ i, V ⊆ U i}
  obtain ⟨M, hM, hd, hmax⟩ := exists_maximal_disjoint_subfamily F
  have hc := ccc M (by
    intro W hw
    obtain ⟨hne, V, rfl, -⟩ := hM hw
    exact ⟨isOpen_interior, hne⟩) hd
  have := hc.to_subtype
  choose p hp using fun W : M ↦ (hM W.property).1
  choose J hj hj' using fun W : M ↦ pairs ho ccc U (p W)
  refine ⟨⋃ W, J W, countable_iUnion hj, fun x hx ↦ ?_⟩
  obtain ⟨i, hi⟩ := mem_iUnion.mp (hU hx)
  obtain ⟨V, hv, hov, hs⟩ := ho x _ ((hu i).mem_nhds hi)
  have hf : interior V ∈ F :=
    ⟨⟨x, mem_interior_iff_mem_nhds.mpr hv⟩, V, rfl, hov, i, hs⟩
  have he : ∃ W ∈ M, ¬ Disjoint (interior V) W := by
    by_contra! hn
    exact (not_disjoint_iff_nonempty_inter.mpr
      ⟨x, mem_interior_iff_mem_nhds.mpr hv, mem_interior_iff_mem_nhds.mpr hv⟩)
      (hn _ (hmax _ hf hn))
  obtain ⟨W, hw, hdw⟩ := he
  obtain ⟨y, hy, hyw⟩ := not_disjoint_iff_nonempty_inter.mp hdw
  let w : M := ⟨W, hw⟩
  obtain ⟨-, B, heq, hb, j, hbj⟩ := hM hw
  have hwb : W ⊆ B := heq ▸ interior_subset
  have hxy : [[p w, x]] ⊆ U j ∪ U i :=
    (uIcc_subset_uIcc_union_uIcc (b := y)).trans
      (union_subset_union ((hb.uIcc_subset (hwb (hp w)) (hwb hyw)).trans hbj)
        ((hov.uIcc_subset (interior_subset hy) (mem_of_mem_nhds hv)).trans hs))
  obtain ⟨k, hk, hxk⟩ := hj' w x ⟨j, i, hxy⟩
  exact mem_iUnion₂.mpr ⟨k, mem_iUnion.mpr ⟨w, hk⟩, hxk⟩

private theorem oneSide [LinearOrder X] [T1Space X] (h : ConvexBasis X) {x : X}
    {V : Set X} (hv : V ∈ 𝓝 x) (ho : OrdConnected V) :
    ∃ f : X → ℝ, Continuous f ∧ Monotone f ∧ (∀ y, f y ∈ Icc 0 1) ∧
      f x = 1 ∧ ∀ y ≤ x, y ∉ V → f y = 0 := by
  by_cases ha : ∃ a ∈ V, a < x
  · obtain ⟨a, hav, hax⟩ := ha
    have ht : @OrderTopology X (Preorder.topology X) _ :=
      @OrderTopology.mk X (Preorder.topology X) _ rfl
    obtain ⟨g, hg, hm, hb, hga, hgx⟩ :=
      @PolishSpaces.exists_continuous_monotone_zero_one X (Preorder.topology X) _ ht a x hax
    have hi : @Continuous X X t (Preorder.topology X) id :=
      continuous_id_iff_le.mpr (finer h)
    refine ⟨g, @Continuous.comp _ _ _ t (Preorder.topology X) _ _ _ hg hi,
      hm, hb, hgx, fun y hy hn ↦ ?_⟩
    have hya : y ≤ a := le_of_not_ge fun hay ↦ hn (ho.out hav (mem_of_mem_nhds hv) ⟨hay, hy⟩)
    exact le_antisymm ((hm hya).trans hga.le) (hb y).1
  push Not at ha
  have hc : IsClopen (Ici x) := by
    refine ⟨isOpen_compl_iff.mp ?_, isOpen_iff_mem_nhds.mpr fun y hy ↦ ?_⟩
    · rw [compl_Ici]
      exact SatV1.isOpen_Iio_of_convex_nhds h x
    rcases (show x ≤ y from hy).eq_or_lt with rfl | hxy
    · exact mem_of_superset hv ha
    exact mem_of_superset ((SatV1.isOpen_Ioi_of_convex_nhds h x).mem_nhds hxy) Ioi_subset_Ici_self
  refine ⟨(Ici x).indicator (fun _ ↦ (1 : ℝ)), hc.continuous_indicator continuous_const,
    fun a b hab ↦ ?_, fun y ↦ ?_, indicator_of_mem le_rfl _, fun y hy hn ↦ ?_⟩
  · simp only [indicator, mem_Ici]
    split_ifs with hxa hxb
    · exact le_rfl
    · exact (hxb (hxa.trans hab)).elim
    · exact zero_le_one
    · exact le_rfl
  · simp only [indicator, mem_Icc]
    split <;> simp
  exact indicator_of_notMem (show y ∉ Ici x from fun hxy ↦
    hn ((le_antisymm hy hxy).symm ▸ mem_of_mem_nhds hv)) _

private theorem bump [LinearOrder X] [T1Space X] (h : ConvexBasis X) {x : X}
    {U : Set X} (hu : U ∈ 𝓝 x) :
    ∃ f : X → ℝ, Continuous f ∧ Monotone f ∧ (∀ y, |f y| ≤ 1) ∧
      |f x| < 1 ∧ ∀ y, |f y| < 1 → y ∈ U := by
  obtain ⟨V, hv, ho, hs⟩ := h x U hu
  have : T1Space Xᵒᵈ := inferInstanceAs (T1Space X)
  obtain ⟨f, hf, hm, hb, hx, hl⟩ := oneSide h hv ho
  obtain ⟨g, hg, hn, hc, hy, hr⟩ := oneSide (dual h) hv ho.dual
  refine ⟨fun y ↦ f y - g y, hf.sub hg, fun a b hab ↦ sub_le_sub (hm hab) (hn hab),
    fun y ↦ abs_le.mpr ?_, by simp [hx, hy], fun y hfy ↦ ?_⟩
  · exact ⟨by linarith [(hb y).1, (hc y).2], by linarith [(hb y).2, (hc y).1]⟩
  apply hs
  by_contra hny
  rcases le_total y x with hle | hle
  · have he : g y = 1 := le_antisymm (hc y).2 (hy.ge.trans (hn hle))
    simp [hl y hle hny, he] at hfy
  · have he : f y = 1 := le_antisymm (hb y).2 (hx.ge.trans (hm hle))
    simp [hr y hle hny, he] at hfy

private theorem countableBumps [LinearOrder X] [T1Space X] [SecondCountableTopology X]
    [Nonempty X] (h : ConvexBasis X) :
    ∃ f : ℕ → X → ℝ, (∀ n, Continuous (f n) ∧ Monotone (f n) ∧ ∀ y, |f n y| ≤ 1) ∧
      ∀ x : X, ∀ U ∈ 𝓝 x, ∃ n, |f n x| < 1 ∧ ∀ y, |f n y| < 1 → y ∈ U := by
  obtain ⟨B, hb, -, hB⟩ := exists_countable_basis X
  have := hb.to_subtype
  choose g hg hm hc hx hs using fun (V : B) (x : V.val) ↦
    bump h ((hB.isOpen V.property).mem_nhds x.property)
  let W (V : B) (x : V.val) := {y | |g V x y| < 1}
  choose D hd hd' using fun V : B ↦ (HereditarilyLindelofSpace.isLindelof V.val
    ).elim_countable_subcover (W V)
      (fun x ↦ isOpen_lt (hg V x).abs continuous_const)
      (fun y hy ↦ mem_iUnion.mpr ⟨⟨y, hy⟩, hx V ⟨y, hy⟩⟩)
  have (V : B) : Countable (D V) := (hd V).to_subtype
  let I := Σ V : B, ↥(D V)
  have aux (x : X) (U : Set X) (hu : U ∈ 𝓝 x) : ∃ i : I, x ∈ W i.1 i.2 ∧ i.1.val ⊆ U := by
    obtain ⟨V, hv, hxv, hsub⟩ := hB.mem_nhds_iff.mp hu
    obtain ⟨y, hy, hyx⟩ := mem_iUnion₂.mp (hd' ⟨V, hv⟩ hxv)
    exact ⟨⟨⟨V, hv⟩, ⟨y, hy⟩⟩, hyx, hsub⟩
  have : Nonempty I := (aux (Classical.arbitrary X) univ univ_mem).nonempty
  obtain ⟨e, he⟩ := exists_surjective_nat I
  refine ⟨fun n ↦ g (e n).1 (e n).2, fun n ↦ ⟨hg _ _, hm _ _, hc _ _⟩, fun x U hu ↦ ?_⟩
  obtain ⟨i, hi, hi'⟩ := aux x U hu
  obtain ⟨n, hn⟩ := he i
  refine ⟨n, ?_⟩
  dsimp only
  rw [hn]
  exact ⟨hi, fun y hy ↦ hi' (hs _ _ y hy)⟩

/-- A positive weighted sum of countably many monotone functions retains their topology. -/
theorem embedsReal [h : GeneralizedOrderedSpace X] [SecondCountableTopology X] :
    EmbeddableInRealLine X := by
  cases isEmpty_or_nonempty X with
  | inl he => exact PolishSpaces.embeddableInRealLine_of_isEmpty
  | inr hne =>
    obtain ⟨o, ho⟩ := h.out
    obtain ⟨f, hf, hm⟩ := countableBumps ho
    let w (n : ℕ) := (1 / 2 : ℝ) ^ n
    let g (n : ℕ) (x : X) := w n * f n x
    let F (x : X) := ∑' n, g n x
    have hw (n : ℕ) : 0 < w n := by unfold w; positivity
    have hb (n : ℕ) (x : X) : ‖g n x‖ ≤ w n := by
      rw [Real.norm_eq_abs, show g n x = _ from rfl, abs_mul, abs_of_pos (hw n)]
      exact mul_le_of_le_one_right (hw n).le ((hf n).2.2 x)
    have hs (x : X) : Summable (fun n ↦ g n x) :=
      Summable.of_norm_bounded summable_geometric_two (fun n ↦ hb n x)
    have hF : Continuous F :=
      continuous_tsum (fun n ↦ continuous_const.mul (hf n).1) summable_geometric_two hb
    have diff (n : ℕ) {x y : X} (hxy : x ≤ y) :
        w n * (f n y - f n x) ≤ F y - F x := by
      rw [mul_sub, show F y - F x = _ from ((hs y).tsum_sub (hs x)).symm]
      exact ((hs y).sub (hs x)).le_tsum n fun k _ ↦
        sub_nonneg.mpr (mul_le_mul_of_nonneg_left ((hf k).2.1 hxy) (hw k).le)
    refine ⟨F, IsInducing.isEmbedding (isInducing_iff_nhds.mpr fun x ↦
      le_antisymm (hF.tendsto x).le_comap fun U hu ↦ ?_)⟩
    obtain ⟨n, hn, hnu⟩ := hm x U hu
    let ε := w n * (1 - |f n x|)
    have he : 0 < ε := mul_pos (hw n) (sub_pos.mpr hn)
    refine mem_comap.mpr ⟨Ioo (F x - ε) (F x + ε),
      Ioo_mem_nhds (sub_lt_self _ he) (lt_add_of_pos_right _ he), fun y hy ↦ hnu y ?_⟩
    change F x - ε < F y ∧ F y < F x + ε at hy
    have ha : w n * |f n y - f n x| < ε := by
      rcases le_total x y with hxy | hxy
      · rw [abs_of_nonneg (sub_nonneg.mpr ((hf n).2.1 hxy))]
        exact (diff n hxy).trans_lt (sub_lt_iff_lt_add'.mpr hy.2)
      · rw [abs_sub_comm, abs_of_nonneg (sub_nonneg.mpr ((hf n).2.1 hxy))]
        exact (diff n hxy).trans_lt (sub_lt_comm.mp hy.1)
    have hh := (mul_lt_mul_iff_right₀ (hw n)).mp ha
    exact (sub_lt_sub_iff_right _).mp ((abs_sub_abs_le_abs_sub (f n y) (f n x)).trans_lt hh)

private theorem cut [LinearOrder X] [T1Space X] [TotallyDisconnectedSpace X] (h : ConvexBasis X)
    {a b : X} (hab : a < b) : ∃ W : Set X, IsClopen W ∧ Ici b ⊆ W ∧ W ⊆ Ioi a := by
  have hn : ¬ IsPreconnected (Icc a b) := fun hc ↦
    hab.ne (hc.subsingleton (left_mem_Icc.mpr hab.le) (right_mem_Icc.mpr hab.le))
  unfold IsPreconnected at hn
  push Not at hn
  obtain ⟨U, V, hu, hv, hs, hnu, hnv, hd⟩ := hn
  have aux : ∃ P Q : Set X, IsOpen P ∧ IsOpen Q ∧ Icc a b ⊆ P ∪ Q ∧
      a ∈ P ∧ (Icc a b ∩ Q).Nonempty ∧ ∀ x ∈ Icc a b, x ∈ P → x ∉ Q := by
    rcases hs (left_mem_Icc.mpr hab.le) with ha | ha
    · exact ⟨U, V, hu, hv, hs, ha, hnv, fun x hx hxu hxv ↦
        not_nonempty_iff_eq_empty.mpr hd ⟨x, hx, hxu, hxv⟩⟩
    · exact ⟨V, U, hv, hu, union_comm U V ▸ hs, ha, hnu,
        fun x hx hxv hxu ↦ not_nonempty_iff_eq_empty.mpr hd ⟨x, hx, hxu, hxv⟩⟩
  obtain ⟨P, Q, hp, hq, hsub, ha, ⟨z, hz, hzq⟩, hd⟩ := aux
  have haz : a < z := hz.1.lt_of_ne fun e ↦ hd z hz (e ▸ ha) hzq
  let W := (Ioi a ∩ Q) ∪ Ioi z
  have hzW : Ici z ⊆ W := by
    intro x hx
    rcases (show z ≤ x from hx).eq_or_lt with rfl | hzx
    · exact Or.inl ⟨haz, hzq⟩
    exact Or.inr hzx
  refine ⟨W, ⟨isOpen_compl_iff.mp (isOpen_iff_mem_nhds.mpr ?_),
    ((SatV1.isOpen_Ioi_of_convex_nhds h a).inter hq).union
      (SatV1.isOpen_Ioi_of_convex_nhds h z)⟩,
    (Ici_subset_Ici.mpr hz.2).trans hzW, union_subset inter_subset_left (Ioi_subset_Ioi haz.le)⟩
  intro x hx
  have hxz : x < z := lt_of_not_ge fun hxz ↦ hx (hzW hxz)
  rcases lt_or_ge x a with hxa | hax
  · exact mem_of_superset ((SatV1.isOpen_Iio_of_convex_nhds h a).mem_nhds hxa)
      fun y hy hyw ↦ hyw.elim (fun h ↦ hy.not_ge h.1.le) fun h ↦ hy.not_ge (haz.trans h).le
  have hxp : x ∈ P := by
    rcases hax.eq_or_lt with rfl | hax
    · exact ha
    exact (hsub ⟨hax.le, hxz.le.trans hz.2⟩).resolve_right fun hxq ↦ hx (Or.inl ⟨hax, hxq⟩)
  refine mem_of_superset ((hp.inter (SatV1.isOpen_Iio_of_convex_nhds h z)).mem_nhds
    ⟨hxp, hxz⟩) fun y hy hyw ↦ ?_
  exact hyw.elim (fun hy' ↦ hd y ⟨hy'.1.le, hy.2.le.trans hz.2⟩ hy.1 hy'.2)
    fun h ↦ hy.2.not_ge h.le

private theorem upperCut [LinearOrder X] [T1Space X] [TotallyDisconnectedSpace X]
    (h : ConvexBasis X) {A C : Set X} (ha : IsClosed (A ∩ C)) (hc : IsOpen C) :
    ∃ W : Set X, IsClopen W ∧ A ∩ C ⊆ W ∧ ∀ x ∈ W, ∃ y ∈ C, y ≤ x := by
  by_cases hlow : ∃ s ∈ C, ∀ y ∈ A ∩ C, s < y
  · obtain ⟨s, hsc, hs⟩ := hlow
    have hsa : s ∉ A ∩ C := fun hsa ↦ (hs s hsa).false
    obtain ⟨V, hv, hov, hsub⟩ := h s _ ((hc.inter ha.isOpen_compl).mem_nhds ⟨hsc, hsa⟩)
    by_cases ht : ∃ t ∈ V, s < t
    · obtain ⟨t, htv, hst⟩ := ht
      obtain ⟨W, hw, htw, hws⟩ := cut h hst
      refine ⟨W, hw, fun y hy ↦ htw (le_of_not_ge fun hyt ↦ ?_),
        fun x hx ↦ ⟨s, hsc, (hws hx).le⟩⟩
      exact (hsub (hov.out (mem_of_mem_nhds hv) htv ⟨(hs _ hy).le, hyt⟩)).2 hy
    push Not at ht
    refine ⟨Ioi s, ⟨isOpen_compl_iff.mp ?_, SatV1.isOpen_Ioi_of_convex_nhds h s⟩,
      fun y hy ↦ hs y hy, fun x hx ↦ ⟨s, hsc, hx.le⟩⟩
    rw [compl_Ioi]
    refine isOpen_iff_mem_nhds.mpr fun x hx ↦ ?_
    rcases (show x ≤ s from hx).eq_or_lt with rfl | hxs
    · exact mem_of_superset hv ht
    exact mem_of_superset ((SatV1.isOpen_Iio_of_convex_nhds h s).mem_nhds hxs) Iio_subset_Iic_self
  push Not at hlow
  let W := {x : X | ∃ y ∈ C, y ≤ x}
  refine ⟨W, ⟨isOpen_compl_iff.mp (isOpen_iff_mem_nhds.mpr ?_),
    isOpen_iff_mem_nhds.mpr ?_⟩, fun x hx ↦ ⟨x, hx.2, le_rfl⟩, fun _ hx ↦ hx⟩
  · intro x hx
    have hxa : x ∉ A ∩ C := fun ha ↦ hx ⟨x, ha.2, le_rfl⟩
    obtain ⟨V, hv, hov, hsub⟩ := h x _ (ha.isOpen_compl.mem_nhds hxa)
    refine mem_of_superset hv fun y hy ⟨z, hz, hzy⟩ ↦ ?_
    obtain ⟨w, hw, hwz⟩ := hlow z hz
    have hxw : x ≤ w := le_of_not_ge fun hwx ↦ hx ⟨w, hw.2, hwx⟩
    exact hsub (hov.out (mem_of_mem_nhds hv) hy ⟨hxw, hwz.trans hzy⟩) hw
  · rintro x ⟨y, hy, hyx⟩
    rcases hyx.eq_or_lt with rfl | hyx
    · exact mem_of_superset (hc.mem_nhds hy) fun z hz ↦ ⟨z, hz, le_rfl⟩
    exact mem_of_superset ((SatV1.isOpen_Ioi_of_convex_nhds h y).mem_nhds hyx)
      fun _ hz ↦ ⟨y, hy, hz.le⟩

omit t in
private theorem oneComponent [LinearOrder X] {A V : Set X}
    (hv : OrdConnected V) (hs : V ⊆ Aᶜ) (x : X) (hx : x ∈ V)
    {C D : Set X} (hc : OrdConnected C) (hd : OrdConnected D)
    (hcv : (V ∩ C).Nonempty) (hdv : (V ∩ D).Nonempty)
    (hca : ∃ a ∈ A ∩ C, x ≤ a) (hda : ∃ a ∈ A ∩ D, x ≤ a) : (C ∩ D).Nonempty := by
  obtain ⟨y, hy, hyc⟩ := hcv
  obtain ⟨z, hz, hzd⟩ := hdv
  obtain ⟨a, ha, hxa⟩ := hca
  obtain ⟨b, hb, hxb⟩ := hda
  rcases le_total y z with hyz | hzy
  · have hza : z ≤ a := le_of_not_ge fun haz ↦ hs (hv.out hx hz ⟨hxa, haz⟩) ha.1
    exact ⟨z, hc.out hyc ha.2 ⟨hyz, hza⟩, hzd⟩
  have hyb : y ≤ b := le_of_not_ge fun hby ↦ hs (hv.out hx hy ⟨hxb, hby⟩) hb.1
  exact ⟨y, hyc, hd.out hzd hb.2 ⟨hzy, hyb⟩⟩

omit t in
private theorem meets [LinearOrder X] {U C D : Set X} {a b : X}
    (ha : C = ordConnectedComponent U a) (hb : D = ordConnectedComponent U b)
    (hne : (C ∩ D).Nonempty) : C = D := by
  subst C D
  obtain ⟨y, hy, hy'⟩ := hne
  exact (ordConnectedComponent_eq hy).trans (ordConnectedComponent_eq hy').symm

/-- Clip both ends of each convex component meeting the first closed set.
Only two such components can meet a convex neighbourhood avoiding that set. -/
theorem ultranormal [h : GeneralizedOrderedSpace X] [TotallyDisconnectedSpace X] :
    UltranormalSpace X := by
  obtain ⟨o, ho⟩ := h.out
  constructor
  intro A B ha hb hd
  let M := ordConnectedComponent Bᶜ '' A
  have aux (C : M) : IsOpen C.val ∧ OrdConnected C.val ∧ IsClosed (A ∩ C.val) ∧
      C.val ⊆ Bᶜ ∧ (A ∩ C.val).Nonempty := by
    obtain ⟨C, a, hac, rfl⟩ := C
    have hmem (x : X) (hx : x ∉ B) : ordConnectedComponent Bᶜ x ∈ 𝓝 x := by
      obtain ⟨V, hv, hv', hsub⟩ := ho x _ (hb.isOpen_compl.mem_nhds hx)
      exact mem_of_superset hv (subset_ordConnectedComponent (mem_of_mem_nhds hv) hsub)
    refine ⟨isOpen_iff_mem_nhds.mpr fun x hx ↦ ?_, inferInstance,
      isClosed_of_closure_subset fun x hx ↦ ?_, ordConnectedComponent_subset,
      a, hac, self_mem_ordConnectedComponent.mpr (disjoint_left.mp hd hac)⟩
    · change ordConnectedComponent Bᶜ a ∈ 𝓝 x
      rw [ordConnectedComponent_eq hx]
      exact hmem x (ordConnectedComponent_subset hx)
    have hxa := ha.closure_subset_iff.mpr inter_subset_left hx
    obtain ⟨y, hy, -, hy'⟩ :=
      mem_closure_iff_nhds.mp hx _ (hmem x (disjoint_left.mp hd hxa))
    exact ⟨hxa, mem_ordConnectedComponent_trans hy' (mem_ordConnectedComponent_comm.mp hy)⟩
  have clip (C : M) : ∃ W : Set X, IsClopen W ∧ A ∩ C.val ⊆ W ∧ W ⊆ C.val := by
    obtain ⟨hc, hv, hc', -⟩ := aux C
    have : T1Space Xᵒᵈ := inferInstanceAs (T1Space X)
    have : TotallyDisconnectedSpace Xᵒᵈ := inferInstanceAs (TotallyDisconnectedSpace X)
    obtain ⟨W, hw, hs, hl⟩ := upperCut ho hc' hc
    obtain ⟨Z, hz, ht, hr⟩ := upperCut (dual ho) hc' hc
    refine ⟨W ∩ Z, hw.inter hz, subset_inter hs ht, fun x hx ↦ ?_⟩
    obtain ⟨y, hy, hyx⟩ := hl x hx.1
    obtain ⟨z, hz, hxz⟩ := hr x hx.2
    exact hv.out hy hz ⟨hyx, hxz⟩
  choose W hw hs ht using clip
  have hsub : A ⊆ ⋃ C, W C := fun a hac ↦ mem_iUnion.mpr
    ⟨⟨_, a, hac, rfl⟩, hs _ ⟨hac, self_mem_ordConnectedComponent.mpr (disjoint_left.mp hd hac)⟩⟩
  refine ⟨⋃ C, W C, ⟨isOpen_compl_iff.mp (isOpen_iff_mem_nhds.mpr ?_),
    isOpen_iUnion fun C ↦ (hw C).2⟩, hsub, fun b hb hbw ↦ ?_⟩
  · intro x hx
    obtain ⟨V, hv, hv', hvs⟩ := ho x _ (ha.isOpen_compl.mem_nhds (mt (@hsub x) hx))
    let L := {C : M | (V ∩ C.val).Nonempty ∧ ∃ a ∈ A ∩ C.val, a ≤ x}
    let R := {C : M | (V ∩ C.val).Nonempty ∧ ∃ a ∈ A ∩ C.val, x ≤ a}
    have he (C D : M) (hn : (C.val ∩ D.val).Nonempty) : C = D := by
      obtain ⟨a, -, hca⟩ := C.property
      obtain ⟨b, -, hdb⟩ := D.property
      exact Subtype.ext (meets hca.symm hdb.symm hn)
    have hl : L.Subsingleton := fun C hc D hd ↦ he C D
      (oneComponent (X := Xᵒᵈ) hv'.dual hvs x (mem_of_mem_nhds hv)
        (aux C).2.1.dual (aux D).2.1.dual hc.1 hd.1 hc.2 hd.2)
    have hr : R.Subsingleton := fun C hc D hd ↦ he C D
      (oneComponent hv' hvs x (mem_of_mem_nhds hv) (aux C).2.1 (aux D).2.1 hc.1 hd.1 hc.2 hd.2)
    have hf := (hl.finite.union hr.finite).isClosed_biUnion (fun C _ ↦ (hw C).1)
    have hx' : x ∉ ⋃ C ∈ L ∪ R, W C := fun hm ↦ hx (iUnion₂_subset_iUnion _ _ hm)
    refine mem_of_superset (inter_mem hv (hf.isOpen_compl.mem_nhds hx')) fun y hy hyw ↦ ?_
    obtain ⟨C, hc⟩ := mem_iUnion.mp hyw
    obtain ⟨a, hac⟩ := (aux C).2.2.2.2
    have hvc : (V ∩ C.val).Nonempty := ⟨y, hy.1, ht C hc⟩
    refine hy.2 (mem_iUnion₂.mpr ⟨C, ?_, hc⟩)
    exact (le_total a x).imp (fun h ↦ ⟨hvc, a, hac, h⟩) (fun h ↦ ⟨hvc, a, hac, h⟩)
  obtain ⟨C, hc⟩ := mem_iUnion.mp hbw
  exact (aux C).2.2.2.1 (ht C hc) hb

end TopologyByExample.GeneralizedOrderedSpace

end
end _Consolidated_006

-- Source: TopologyByExample.Theorems.PiLocalOrder
section _Consolidated_007

/-!
# Local properties of ordered spaces

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Topology TopologicalSpace Set Filter

namespace TopologyByExample.LocallyOrderableSpace

universe u

variable {X : Type u} [TopologicalSpace X]

private theorem compact_of_connected [LocallyConnectedSpace X]
    (h : ∀ x : X, ∃ U ∈ 𝓝 x, GeneralizedOrderedSpace U) : LocallyCompactSpace X := by
  refine ⟨fun x s hs ↦ ?_⟩
  obtain ⟨U, hu, ho⟩ := h x
  obtain ⟨V, ⟨hv, hx, hc⟩, hsub⟩ :=
    (LocallyConnectedSpace.open_connected_basis x).mem_iff.mp (inter_mem hu hs)
  have : GeneralizedOrderedSpace V :=
    generalizedOrdered_of_embedding (IsEmbedding.inclusion (hsub.trans inter_subset_left : V ⊆ U))
  have := Subtype.preconnectedSpace hc.isPreconnected
  obtain ⟨o, htop⟩ := GeneralizedOrderedSpace.orderable_of_connected (X := V)
  have hl := locallyCompactSpace_of_preconnectedSpace_orderTopology (X := V)
  obtain ⟨K, hk, -, hcomp⟩ := hl.local_compact_nhds ⟨x, hx⟩ univ univ_mem
  exact ⟨Subtype.val '' K, hv.isOpenEmbedding_subtypeVal.image_mem_nhds.mpr hk,
    image_subset_iff.mpr fun w _ ↦ (hsub w.property).2, hcomp.image continuous_subtypeVal⟩

/-- Local connectedness gives compact neighbourhoods in a generalized ordered space. -/
theorem weak [GeneralizedOrderedSpace X] [LocallyConnectedSpace X] :
    WeaklyLocallyCompactSpace X := by
  have : LocallyCompactSpace X := compact_of_connected fun _ ↦
    ⟨univ, univ_mem, generalizedOrdered_of_embedding IsEmbedding.subtypeVal⟩
  infer_instance

/-- A locally connected locally orderable space is locally compact. -/
theorem localCompact [LocallyOrderableSpace X] [LocallyConnectedSpace X] :
    LocallyCompactSpace X := by
  apply compact_of_connected
  intro x
  obtain ⟨U, hu, ho⟩ := out x
  exact ⟨U, hu, generalizedOrdered_of_orderable ho⟩

/-- Shrink half-line charts to convex intervals. -/
theorem halfLine (h : LocalModels.Charts X (Ici (0 : ℝ))) : LocallyOrderableSpace X := by
  constructor
  intro x
  obtain ⟨e, he⟩ := h.out x
  let p : e.source := ⟨x, he⟩
  let g := e.toHomeomorphSourceTarget
  obtain ⟨V, ⟨⟨hv, hvc⟩, hxV⟩, hsub⟩ :=
    (nhds_basis_isOpen_ordConnected (g p).val).mem_iff.mp (e.open_target.mem_nhds (g p).property)
  have : LocallyOrderableSpace V := of_orderable ⟨inferInstance, inferInstance⟩
  have emb := e.open_source.isOpenEmbedding_subtypeVal.comp (g.symm.isOpenEmbedding.comp
    (IsOpenEmbedding.inclusion hsub (hv.preimage continuous_subtypeVal)))
  have hh := LocallyOrderableSpace.image (X := V) emb (⟨(g p).val, hxV⟩ : V)
  have eq : (g.symm (g p)).val = x := congrArg Subtype.val (g.symm_apply_apply p)
  rw [← eq]
  exact hh

/-- The countable part of an orderable neighbourhood is first countable. -/
theorem alphaOne [LocallyOrderableSpace X] : Alpha.Space .one X := by
  apply Alpha.of_countably_generated
  intro x s hc
  obtain ⟨U, hu, ho⟩ := out x
  have : GeneralizedOrderedSpace U := generalizedOrdered_of_orderable ho
  let V := U ∩ insert x s
  have hx : x ∈ V := ⟨mem_of_mem_nhds hu, Or.inl rfl⟩
  have : GeneralizedOrderedSpace V :=
    generalizedOrdered_of_embedding (IsEmbedding.inclusion (show V ⊆ U from inter_subset_left))
  have hcount : V.Countable := (hc.insert x).mono inter_subset_right
  have := hcount.to_subtype
  have : CountablyTightSpace V := ⟨fun A _ ha ↦ ⟨A, subset_rfl, Set.to_countable A, ha⟩⟩
  have := GeneralizedOrderedSpace.first_of_tight (X := V)
  have hv : (𝓝[V] x).IsCountablyGenerated := by
    rw [nhdsWithin_eq_map_subtypeVal hx]
    infer_instance
  have he : V ∩ s = U ∩ s := by rw [inter_assoc, inter_eq_self_of_subset_right (subset_insert x s)]
  rw [← nhdsWithin_inter_of_mem (mem_nhdsWithin_of_mem_nhds hu), ← he, nhdsWithin_inter']
  infer_instance

/-- Radiality can be checked in an orderable neighbourhood. -/
theorem radial [LocallyOrderableSpace X] : RadialSpace X := by
  apply RadialSpace.of_net.{u,u}
  intro A x hx
  obtain ⟨U, hu, ho⟩ := out x
  have : GeneralizedOrderedSpace U := generalizedOrdered_of_orderable ho
  let p : U := ⟨x, mem_of_mem_nhds hu⟩
  have hp : p ∈ closure ((Subtype.val : U → X) ⁻¹' A) := by
    rw [mem_closure_iff_nhdsWithin_neBot, ← map_neBot_iff (Subtype.val : U → X)]
    rw [mem_closure_iff_nhdsWithin_neBot,
      ← nhdsWithin_inter_of_mem (mem_nhdsWithin_of_mem_nhds hu), nhdsWithin_inter',
      nhdsWithin_eq_map_subtypeVal (mem_of_mem_nhds hu), ← map_inf_principal_preimage] at hx
    exact hx
  obtain ⟨S, hne, o, hw, hs, ht⟩ := (GeneralizedOrderedSpace.radial (X := U)).out _ p hp
  exact ⟨S, hne, o, hw, fun i ↦ i.val.val, fun i ↦ hs i.property,
    (continuous_subtypeVal.tendsto p).comp ht⟩

private theorem loop {U : Set X} [GeneralizedOrderedSpace U] {x : X} (p : Path x x)
    (hp : ∀ t, p t ∈ U) : p.Homotopic (Path.refl x) := by
  have : GeneralizedOrderedSpace (range p) :=
    generalizedOrdered_of_embedding (IsEmbedding.inclusion (show range p ⊆ U from
      range_subset_iff.mpr hp))
  have := Subtype.preconnectedSpace (isPreconnected_range p.continuous)
  have : SeparableSpace (range p) := by
    apply isSeparable_univ_iff.mp
    rw [← (rangeFactorization_surjective (f := ⇑p)).range_eq]
    exact isSeparable_range p.continuous.rangeFactorization
  have hc := PolishSpaces.connected_nonempty_linearlyOrderable_separable_contractible
    (X := range p) GeneralizedOrderedSpace.orderable_of_connected
  exact HomotopyMore.inside p hc (fun _ ↦ mem_range_self _)

/-- In a path connected orderable space all loops contract. -/
theorem unique (h : ∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder)
    [PathPreconnectedSpace X] : IsEmpty X ∨ SimplyConnectedSpace X := by
  rcases isEmpty_or_nonempty X with he | hne
  · exact Or.inl he
  have : PathConnectedSpace X := PathPreconnectedSpace.pathConnectedSpace
  have : GeneralizedOrderedSpace X := generalizedOrdered_of_orderable h
  have : GeneralizedOrderedSpace (univ : Set X) :=
    generalizedOrdered_of_embedding IsEmbedding.subtypeVal
  exact Or.inr (simply_connected_iff_loops_nullhomotopic.mpr
    ⟨inferInstance, fun _ p ↦ loop (U := univ) p fun _ ↦ mem_univ _⟩)

/-- Loops inside an orderable neighbourhood contract. -/
theorem semi [LocallyOrderableSpace X] : LocalHomotopy.SemiSimple X := by
  intro x
  obtain ⟨U, hu, ho⟩ := out x
  have : GeneralizedOrderedSpace U := generalizedOrdered_of_orderable ho
  exact ⟨U, hu, fun p hp ↦ loop p hp⟩

/-- Every loop in a generalized ordered space contracts. -/
theorem semiGO [GeneralizedOrderedSpace X] : LocalHomotopy.SemiSimple X := by
  intro x
  have : GeneralizedOrderedSpace (univ : Set X) :=
    generalizedOrdered_of_embedding IsEmbedding.subtypeVal
  exact ⟨univ, univ_mem, fun p hp ↦ loop p hp⟩

end TopologyByExample.LocallyOrderableSpace

end
end _Consolidated_007

-- Source: TopologyByExample.Theorems.LocallyPseudometrizableBaire
section _Consolidated_008

/-!
# Locally pseudometrizable spaces: Baire category, and developable spaces

A weakly locally compact space in which every point has an open neighbourhood that is regular as
a subspace is a Baire space. Locally pseudometrizable spaces satisfy the local regularity
hypothesis, and so do the first countable spaces of the classes treated here: first countable
hemicompact spaces, and `k_{ω,1}`-spaces, are weakly locally compact once one passes to the
Kolmogorov quotient.

A developable collectionwise normal space has a σ-discrete, hence σ-locally finite, base.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Topology Filter TopologicalSpace TopologyByExample.CompactTests

namespace TopologyByExample.SatK

universe u

variable {X : Type u} [TopologicalSpace X]

/-- The local regularity condition on an open set `U`: closed-in-`U` neighbourhoods are cofinal
around each of its points. -/
def LocallyRegularOn (U : Set X) : Prop :=
  ∀ y ∈ U, ∀ O ∈ 𝓝 y, ∃ V ∈ 𝓝 y, closure V ∩ U ⊆ O

/-- An open regular subspace satisfies the local regularity condition. -/
theorem locallyRegularOn_of_regularSpace {U : Set X} (hU : IsOpen U) [RegularSpace U] :
    LocallyRegularOn U := by
  intro y hy O hO
  have hO' : (Subtype.val ⁻¹' O : Set U) ∈ 𝓝 (⟨y, hy⟩ : U) :=
    (continuous_subtypeVal.tendsto _) hO
  obtain ⟨C, ⟨hC, hCc⟩, hCO⟩ := (closed_nhds_basis (⟨y, hy⟩ : U)).mem_iff.mp hO'
  refine ⟨Subtype.val '' C, hU.isOpenMap_subtypeVal.image_mem_nhds hC, ?_⟩
  rintro z ⟨hzc, hzU⟩
  have hz : (⟨z, hzU⟩ : U) ∈ closure C :=
    closure_subtype.mpr (by simpa [Set.image_image] using hzc)
  exact hCO (hCc.closure_eq ▸ hz)

/-- Each point of a locally pseudometrizable space has an open neighbourhood satisfying the local
regularity condition. -/
theorem exists_locallyRegularOn [LocallyPseudoMetrizableSpace X] (x : X) :
    ∃ U : Set X, IsOpen U ∧ x ∈ U ∧ LocallyRegularOn U := by
  obtain ⟨s, hs, hm⟩ := LocallyPseudoMetrizableSpace.out (X := X) x
  have hr : RegularSpace s := inferInstance
  have : RegularSpace (interior s) :=
    (Topology.IsEmbedding.inclusion (interior_subset : interior s ⊆ s)).isInducing.regularSpace
  exact ⟨interior s, isOpen_interior, mem_interior_iff_mem_nhds.mpr hs,
    locallyRegularOn_of_regularSpace isOpen_interior⟩

/-- The inductive step of the Baire argument: given finitely many locally regular open sets,
every nonempty open set contains a smaller nonempty open set whose closure meets their union
inside the original set and a given dense open set. -/
theorem exists_step {t : Finset X} {U : X → Set X} (hU : ∀ x ∈ t, IsOpen (U x))
    (hR : ∀ x ∈ t, LocallyRegularOn (U x)) {V G : Set X} (hV : IsOpen V) (hVn : V.Nonempty)
    (hG : IsOpen G) (hGd : Dense G) :
    ∃ V' : Set X, IsOpen V' ∧ V'.Nonempty ∧ V' ⊆ V ∧
      closure V' ∩ (⋃ x ∈ t, U x) ⊆ V ∩ G := by
  classical
  induction t using Finset.induction_on with
  | empty => exact ⟨V, hV, hVn, subset_rfl, by simp⟩
  | insert a t ha ih =>
    obtain ⟨V', hV'o, hV'n, hV'V, hV'c⟩ :=
      ih (fun x hx ↦ hU x (Finset.mem_insert_of_mem hx))
        (fun x hx ↦ hR x (Finset.mem_insert_of_mem hx))
    rw [Finset.set_biUnion_insert]
    have hUa : IsOpen (U a) := hU a (Finset.mem_insert_self _ _)
    by_cases hmeet : (V' ∩ U a).Nonempty
    · obtain ⟨y, ⟨hyV', hyUa⟩, hyG⟩ :=
        hGd.inter_open_nonempty (V' ∩ U a) (hV'o.inter hUa) hmeet
      have hA : IsOpen (V' ∩ G) := hV'o.inter hG
      obtain ⟨W, hW, hWA⟩ := hR a (Finset.mem_insert_self _ _) y hyUa (V' ∩ G)
        (hA.mem_nhds ⟨hyV', hyG⟩)
      refine ⟨interior W ∩ (V' ∩ G), isOpen_interior.inter hA,
        ⟨y, mem_interior_iff_mem_nhds.mpr hW, hyV', hyG⟩,
        inter_subset_right.trans (inter_subset_left.trans hV'V), ?_⟩
      rintro z ⟨hzc, hzU | hzU⟩
      · have h1 : z ∈ V' ∩ G :=
          hWA ⟨closure_mono (inter_subset_left.trans interior_subset) hzc, hzU⟩
        exact ⟨hV'V h1.1, h1.2⟩
      · exact hV'c ⟨closure_mono (inter_subset_right.trans inter_subset_left) hzc, hzU⟩
    · refine ⟨V', hV'o, hV'n, hV'V, ?_⟩
      rintro z ⟨hzc, hzU | hzU⟩
      · exfalso
        obtain ⟨w, hw, hwU⟩ := mem_closure_iff_nhds.mp hzc (U a) (hUa.mem_nhds hzU)
        exact hmeet ⟨w, hwU, hw⟩
      · exact hV'c ⟨hzc, hzU⟩

/-- A weakly locally compact space in which every point has an open locally regular neighbourhood
is a Baire space. -/
theorem baireSpace_of_locallyRegularOn [WeaklyLocallyCompactSpace X]
    (h : ∀ x : X, ∃ U : Set X, IsOpen U ∧ x ∈ U ∧ LocallyRegularOn U) : BaireSpace X := by
  classical
  refine ⟨fun f hfo hfd ↦ ?_⟩
  rw [dense_iff_inter_open]
  intro W hWo hWn
  obtain ⟨x, hxW⟩ := hWn
  obtain ⟨K, hKc, hKx⟩ := exists_compact_mem_nhds x
  choose! U hUo hUx hUr using h
  obtain ⟨t, -, ht⟩ := hKc.elim_nhds_subcover U fun y _ ↦ (hUo y).mem_nhds (hUx y)
  have hstep (V G : Set X) (hV : IsOpen V) (hVn : V.Nonempty) (hG : IsOpen G) (hGd : Dense G) :
      ∃ V' : Set X, IsOpen V' ∧ V'.Nonempty ∧ V' ⊆ V ∧ closure V' ∩ K ⊆ V ∩ G := by
    obtain ⟨V', h1, h2, h3, h4⟩ := exists_step (t := t) (U := U) (fun y _ ↦ hUo y)
      (fun y _ ↦ hUr y) hV hVn hG hGd
    exact ⟨V', h1, h2, h3, fun z hz ↦ h4 ⟨hz.1, ht hz.2⟩⟩
  let S : Type u := {V : Set X // IsOpen V ∧ V.Nonempty}
  choose next hno hnn hns hnc using fun (n : ℕ) (V : S) ↦
    hstep V.val (f n) V.property.1 V.property.2 (hfo n) (hfd n)
  let V0 : S := ⟨interior K ∩ W, isOpen_interior.inter hWo,
    ⟨x, mem_interior_iff_mem_nhds.mpr hKx, hxW⟩⟩
  let seq : ℕ → S := fun n ↦ Nat.rec V0 (fun m V ↦ ⟨next m V, hno m V, hnn m V⟩) n
  have hseq (n : ℕ) : (seq (n + 1)).val = next n (seq n) := rfl
  have hsub (n : ℕ) : (seq (n + 1)).val ⊆ (seq n).val := by
    rw [hseq]; exact hns n (seq n)
  have hK (n : ℕ) : (seq n).val ⊆ K := by
    induction n with
    | zero => exact fun z hz ↦ interior_subset hz.1
    | succ n ih => exact (hsub n).trans ih
  have hanti : Antitone fun n ↦ (seq n).val := antitone_nat_of_succ_le hsub
  have hCs (n : ℕ) : closure (seq (n + 1)).val ∩ K ⊆ (seq n).val ∩ f n := by
    have := hnc n (seq n)
    rw [← hseq] at this
    exact this
  obtain ⟨y, hyK, hy⟩ := hKc.inter_iInter_nonempty (fun n ↦ closure (seq n).val)
    (fun n ↦ isClosed_closure) fun u ↦ by
      obtain ⟨N, hN⟩ := Finset.exists_nat_subset_range u
      obtain ⟨z, hz⟩ := (seq N).property.2
      refine ⟨z, hK N hz, mem_iInter₂.mpr fun i hi ↦ subset_closure ?_⟩
      have hi' : i < N := by simpa using hN hi
      exact hanti hi'.le hz
  rw [mem_iInter] at hy
  exact ⟨y, (hCs 0 ⟨hy 1, hyK⟩).1.2, mem_iInter.mpr fun n ↦ (hCs n ⟨hy (n + 1), hyK⟩).2⟩

/-- A locally pseudometrizable weakly locally compact space is a Baire space. -/
theorem baireSpace_of_locallyPseudoMetrizable [LocallyPseudoMetrizableSpace X]
    [WeaklyLocallyCompactSpace X] : BaireSpace X :=
  baireSpace_of_locallyRegularOn exists_locallyRegularOn

/-- Preimages of compact sets under the quotient to the Kolmogorov quotient are compact. -/
theorem isCompact_preimage_separationQuotient_mk {L : Set (SeparationQuotient X)}
    (hL : IsCompact L) : IsCompact (SeparationQuotient.mk ⁻¹' L : Set X) := by
  refine isCompact_of_finite_subcover fun {ι} U hU hcov ↦ ?_
  have hopen := (SeparationQuotient.isOpenQuotientMap_mk (X := X)).isOpenMap
  obtain ⟨t, ht⟩ := hL.elim_finite_subcover (fun i ↦ SeparationQuotient.mk '' U i)
    (fun i ↦ hopen _ (hU i)) fun z hz ↦ by
      obtain ⟨a, rfl⟩ := SeparationQuotient.surjective_mk z
      obtain ⟨i, hi⟩ := mem_iUnion.mp (hcov hz)
      exact mem_iUnion.mpr ⟨i, mem_image_of_mem _ hi⟩
  refine ⟨t, fun a ha ↦ ?_⟩
  obtain ⟨i, hi, hai⟩ := mem_iUnion₂.mp (ht (show SeparationQuotient.mk a ∈ L from ha))
  exact mem_iUnion₂.mpr ⟨i, hi, by
    rw [← SeparationQuotient.preimage_image_mk_open (hU i)]; exact hai⟩

/-- An `R₀` space which is a `k_{ω,1}`-space is hemicompact. -/
theorem hemicompact_of_kOmega [R0Space X] (h : KOmega false X) : Hemicompact X := by
  have h' : KOmega false (SeparationQuotient X) :=
    omega_quotient SeparationQuotient.isQuotientMap_mk h
  have : T1Space (SeparationQuotient X) := SeparationQuotient.t1Space_iff.mpr inferInstance
  obtain ⟨hQ⟩ := omega_hemi h'
  obtain ⟨L, hL, hc⟩ := hQ
  refine ⟨fun m ↦ SeparationQuotient.mk ⁻¹' L m, fun m ↦
    isCompact_preimage_separationQuotient_mk (hL m), fun A hA ↦ ?_⟩
  obtain ⟨m, hm⟩ := hc _ (hA.image SeparationQuotient.continuous_mk)
  exact ⟨m, fun a ha ↦ hm (mem_image_of_mem _ ha)⟩

/-- A `k_{ω,1}`-space which is locally pseudometrizable is a Baire space. -/
theorem baireSpace_of_kOmega (h : KOmega false X) [LocallyPseudoMetrizableSpace X] :
    BaireSpace X := by
  have : R0Space X := LocallyPseudoMetrizableSpace.r0
  have : FirstCountableTopology X := LocallyPseudoMetrizableSpace.firstCountable
  have := hemicompact_of_kOmega h
  have : WeaklyLocallyCompactSpace X := first_hemi
  exact baireSpace_of_locallyPseudoMetrizable

/-- A developable collectionwise normal space has a σ-locally finite base. -/
theorem sigmaLocallyFiniteBase_of_developable [CollectionwiseNormalSpace X]
    [h : Develop.Developable X] : SigmaLocallyFiniteBase X := by
  obtain ⟨V, ho, hf⟩ := h.out
  have : SigmaDiscreteBase X := sigmaDiscreteBase_of_development {
    cover := fun n ↦ range (V n)
    isOpen := fun n _ ⟨x, he⟩ ↦ he ▸ (ho n x).1
    sUnion_eq := fun n ↦ eq_univ_of_forall fun x ↦ mem_sUnion.mpr
      ⟨_, mem_range_self x, (ho n x).2⟩
    refines := by
      intro x U hu hx
      obtain ⟨n, hn⟩ := hf x U (hu.mem_nhds hx)
      exact ⟨n, forall_mem_range.mpr hn⟩ }
  infer_instance

end TopologyByExample.SatK

end
end _Consolidated_008

-- Source: TopologyByExample.Theorems.PiOrder4
section _Consolidated_009

/-!
# Separation in locally orderable spaces

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Topology TopologicalSpace Set Filter

namespace TopologyByExample.LocallyOrderableSpace


universe u

variable {X : Type u} [TopologicalSpace X]

private theorem closedChart [LocallyOrderableSpace X] [RegularSpace X] (x : X)
    {U : Set X} (hu : U ∈ 𝓝 x) :
    ∃ F ∈ 𝓝 x, IsClosed F ∧ F ⊆ U ∧ CompletelyNormalSpace F ∧ GeneralizedOrderedSpace F := by
  obtain ⟨V, hv, o, ht⟩ := out x
  obtain ⟨F, hf, hc, hs⟩ := exists_mem_nhds_isClosed_subset (inter_mem hu hv)
  have he := IsEmbedding.inclusion (hs.trans inter_subset_right : F ⊆ V)
  have : GeneralizedOrderedSpace V := generalizedOrdered_of_orderable ⟨o, ht⟩
  exact ⟨F, hf, hc, hs.trans inter_subset_left, he.isInducing.completelyNormalSpace,
    generalizedOrdered_of_embedding he⟩

/-- Paste a separating function on a closed chart to the constant one outside it. -/
theorem tychonoff [LocallyOrderableSpace X] [RegularSpace X] :
    CompletelyRegularSpace X ∧ T2Space X := by
  classical
  have := locally_hausdorff (X := X)
  have := LocallyHausdorffSpace.t1 (X := X)
  refine ⟨⟨fun x K hk hx ↦ ?_⟩, inferInstance⟩
  obtain ⟨F, hf, hc, hs, hn, ht⟩ := closedChart x (hk.isOpen_compl.mem_nhds hx)
  let p : F := ⟨x, mem_of_mem_nhds hf⟩
  obtain ⟨g, hg, hgp, hg1⟩ := CompletelyRegularSpace.completely_regular p
    (Subtype.val ⁻¹' (interior F)ᶜ) (isOpen_interior.isClosed_compl.preimage continuous_subtypeVal)
    (fun h ↦ h (mem_interior_iff_mem_nhds.mpr hf))
  let f (y : X) := if hy : y ∈ F then g ⟨y, hy⟩ else 1
  have he : EqOn f 1 (interior F)ᶜ := by
    intro y hy
    dsimp [f]
    split
    · exact hg1 hy
    rfl
  refine ⟨f, ?_, (dite_eq_left p.property).trans hgp, fun y hy ↦
    he (fun h ↦ hs (interior_subset h) hy)⟩
  have hu : F ∪ (interior F)ᶜ = univ := eq_univ_of_forall fun y ↦
    or_iff_not_imp_right.mpr fun h ↦ interior_subset (of_not_not h)
  rw [← continuousOn_univ, ← hu,
    continuousOn_union_iff_of_isClosed hc isOpen_interior.isClosed_compl]
  refine ⟨continuousOn_iff_continuous_domRestrict.mpr ?_,
    (continuousOn_congr he).mpr continuousOn_const⟩
  exact hg.congr fun y ↦ by simp [domRestrict, f]

/-- A clopen subset of a closed neighbourhood lying in its interior is clopen globally. -/
theorem zeroDimensional [LocallyOrderableSpace X] [TotallyDisconnectedSpace X] [RegularSpace X] :
    ZeroDimensionalSpace X := by
  apply zeroDimensionalSpace_iff_isTopologicalBasis_isClopen.mpr
  refine isTopologicalBasis_of_isOpen_of_nhds (fun _ h ↦ h.2) fun x U hx hu ↦ ?_
  obtain ⟨F, hf, hc, hs, -, ht⟩ := closedChart x (hu.mem_nhds hx)
  let p : F := ⟨x, mem_of_mem_nhds hf⟩
  obtain ⟨W, hw, hp, hi⟩ := (GeneralizedOrderedSpace.ultranormal (X := F)).out
    {p} (Subtype.val ⁻¹' (interior F)ᶜ) isClosed_singleton
    (isOpen_interior.isClosed_compl.preimage continuous_subtypeVal)
    (disjoint_singleton_left.mpr fun h ↦ h (mem_interior_iff_mem_nhds.mpr hf))
  refine ⟨Subtype.val '' W, ⟨hc.isClosedMap_subtypeVal _ hw.1, ?_⟩, ⟨p, hp rfl, rfl⟩,
    image_subset_iff.mpr fun y _ ↦ hs y.property⟩
  obtain ⟨V, hv, he⟩ := isOpen_induced_iff.mp hw.2
  have eq : Subtype.val '' W = V ∩ interior F := by
    ext y
    constructor
    · rintro ⟨z, hz, rfl⟩
      exact ⟨show z ∈ Subtype.val ⁻¹' V from he.symm ▸ hz, by_contra fun h ↦ hi h hz⟩
    · rintro ⟨hy, hy'⟩
      exact ⟨⟨y, interior_subset hy'⟩, he ▸ (show (⟨y, interior_subset hy'⟩ : F) ∈
        Subtype.val ⁻¹' V from hy), rfl⟩
  rw [eq]
  exact hv.inter isOpen_interior

/-- A locally finite closed cover by hereditarily normal spaces restricts to each subspace. -/
theorem completelyNormal [LocallyOrderableSpace X] [T2Space X] [ParacompactSpace X] :
    CompletelyNormalSpace X ∧ T2Space X := by
  choose F hf hc _ hn _ using fun x : X ↦ closedChart x (U := univ) univ_mem
  obtain ⟨V, -, hv, hl, hs⟩ := precise_refinement (fun x ↦ interior (F x))
    (fun _ ↦ isOpen_interior) (eq_univ_of_forall fun x ↦
      mem_iUnion.mpr ⟨x, mem_interior_iff_mem_nhds.mpr (hf x)⟩)
  refine ⟨completelyNormalSpace_iff_forall_normalSpace.mpr fun S ↦ ?_, inferInstance⟩
  let G (x : X) := (Subtype.val : S → X) ⁻¹' closure (V x)
  have (x : X) : NormalSpace (G x) := by
    let f (z : G x) : F x := ⟨z.val.val,
      closure_minimal ((hs x).trans interior_subset) (hc x) z.property⟩
    have he' : IsEmbedding ((Subtype.val : F x → X) ∘ f) :=
      by
        change IsEmbedding ((Subtype.val : S → X) ∘ (Subtype.val : G x → S))
        exact IsEmbedding.subtypeVal.comp IsEmbedding.subtypeVal
    have he : IsEmbedding f := IsEmbedding.of_comp
      ((continuous_subtypeVal.comp continuous_subtypeVal).subtype_mk _) continuous_subtypeVal he'
    have := he.isInducing.completelyNormalSpace
    infer_instance
  apply normalSpace_of_locallyFinite_closed_cover G
    (fun _ ↦ isClosed_closure.preimage continuous_subtypeVal)
    (hl.closure.preimage_continuous continuous_subtypeVal)
  refine eq_univ_of_forall fun y ↦ ?_
  obtain ⟨x, hx⟩ := mem_iUnion.mp (hv.symm ▸ mem_univ y.val : y.val ∈ ⋃ x, V x)
  exact mem_iUnion.mpr ⟨x, subset_closure hx⟩

private theorem splitClosed {I : Set X} (hi : IsClosed I) (hn : ¬ IsPreconnected I)
    {x : X} (hx : x ∈ I) :
    ∃ A B : Set X, IsClosed A ∧ IsClosed B ∧ I = A ∪ B ∧ Disjoint A B ∧ x ∈ A ∧ B.Nonempty := by
  rw [isPreconnected_iff_subset_of_fully_disjoint_closed hi] at hn
  push Not at hn
  obtain ⟨U, V, hu, hv, hs, hd, hn, hn'⟩ := hn
  obtain ⟨a, ha, hau⟩ := not_subset.mp hn
  obtain ⟨b, hb, hbv⟩ := not_subset.mp hn'
  have he : I = I ∩ U ∪ I ∩ V := by rw [← inter_union_distrib_left, inter_eq_left.mpr hs]
  have hd' : Disjoint (I ∩ U) (I ∩ V) := hd.mono inter_subset_right inter_subset_right
  rcases hs hx with h | h
  · exact ⟨_, _, hi.inter hu, hi.inter hv, he, hd', ⟨hx, h⟩, a, ha, (hs ha).resolve_left hau⟩
  · exact ⟨_, _, hi.inter hv, hi.inter hu, he.trans (union_comm _ _), hd'.symm,
      ⟨hx, h⟩, b, hb, (hs hb).resolve_right hbv⟩

private theorem endpoint [PreconnectedSpace X] {a b : X} {I : Set X}
    (hi : ∀ y ∈ I, y ≠ a → y ≠ b → I ∈ 𝓝 y)
    {A B : Set X} (ha : IsClosed A) (hb : IsClosed B) (he : I = A ∪ B)
    (hd : Disjoint A B) (hne : A.Nonempty) (hne' : B.Nonempty) : a ∈ A ∨ b ∈ A := by
  by_contra! hn
  have ho : IsOpen A := by
    refine isOpen_iff_mem_nhds.mpr fun x hx ↦ ?_
    have hx' : x ∈ I := he.symm ▸ Or.inl hx
    refine mem_of_superset (inter_mem (hi x hx' (ne_of_mem_of_not_mem hx hn.1)
      (ne_of_mem_of_not_mem hx hn.2)) (hb.isOpen_compl.mem_nhds (disjoint_left.mp hd hx))) ?_
    rintro y ⟨hy, hy'⟩
    rw [he] at hy
    exact hy.resolve_right hy'
  obtain ⟨y, hy⟩ := hne'
  exact disjoint_left.mp hd ((IsClopen.eq_univ ⟨ha, ho⟩ hne).symm ▸ mem_univ y) hy

private theorem twoEnds [PreconnectedSpace X] {a b x : X} {I : Set X}
    (hi : ∀ y ∈ I, y ≠ a → y ≠ b → I ∈ 𝓝 y) (hc : IsClosed I) (hx : I ∈ 𝓝 x) :
    ∃ V ∈ 𝓝 x, IsPreconnected V ∧ V ⊆ I := by
  by_cases h : IsPreconnected I
  · exact ⟨I, hx, h, subset_rfl⟩
  obtain ⟨A, B, ha, hb, he, hd, hxa, hnb⟩ := splitClosed hc h (mem_of_mem_nhds hx)
  have hn := endpoint hi hb ha (he.trans (union_comm _ _)) hd.symm hnb ⟨x, hxa⟩
  refine ⟨A, ?_, ?_, he.symm ▸ subset_union_left⟩
  · rw [he] at hx
    exact mem_of_superset (inter_mem hx (hb.isOpen_compl.mem_nhds (disjoint_left.mp hd hxa)))
      fun _ hy ↦ hy.1.resolve_right hy.2
  by_contra hn'
  obtain ⟨C, D, hC, hD, he', hd', hxc, hnd⟩ := splitClosed ha hn' hxa
  rw [he'] at he hd
  have hc' := endpoint hi hC (hD.union hb) (he.trans (union_assoc _ _ _))
    (disjoint_union_right.mpr ⟨hd', hd.mono_left subset_union_left⟩)
    ⟨x, hxc⟩ (hnd.mono subset_union_left)
  have hd'' := endpoint hi hD (hC.union hb)
    (he.trans ((congrArg (· ∪ B) (union_comm C D)).trans (union_assoc _ _ _)))
    (disjoint_union_right.mpr ⟨hd'.symm, hd.mono_left subset_union_right⟩)
    hnd ⟨x, Or.inl hxc⟩
  have hdis := disjoint_left.mp hd
  have hdis' := disjoint_left.mp hd'
  grind

private theorem ambientNhds {U : Set X} {p : U} {S : Set U}
    (hu : U ∈ 𝓝 p.val) (hs : S ∈ 𝓝 p) : Subtype.val '' S ∈ 𝓝 p.val := by
  rw [← nhdsWithin_eq_nhds.mpr hu, ← map_nhds_subtypeVal p]
  exact image_mem_map hs

/-- A closed interval neighbourhood has at most two boundary points and so splits into
at most two connected pieces. -/
theorem connectedLocal [LocallyOrderableSpace X] [RegularSpace X] [PreconnectedSpace X] :
    LocallyConnectedSpace X := by
  apply locallyConnectedSpace_iff_connected_subsets.mpr
  intro x U hu
  obtain ⟨V, hv, o, ht⟩ := out x
  obtain ⟨F, hf, hc, hs⟩ := exists_mem_nhds_isClosed_subset (inter_mem hu hv)
  let p : V := ⟨x, mem_of_mem_nhds hv⟩
  obtain ⟨a, b, -, hi, hsub⟩ := exists_Icc_mem_subset_of_mem_nhds
    ((continuous_subtypeVal.tendsto p) (interior_mem_nhds.mpr hf))
  let I := Subtype.val '' Icc a b
  have hIF : I ⊆ interior F := image_subset_iff.mpr hsub
  have hcl : IsClosed I := by
    obtain ⟨K, hk, he⟩ := isClosed_induced_iff.mp (isClosed_Icc (a := a) (b := b))
    have he' : I = K ∩ F := by
      have h : I = K ∩ V := by
        unfold I
        rw [← he, image_preimage_eq_inter_range, Subtype.range_val]
      exact Subset.antisymm (subset_inter (h.subset.trans inter_subset_left)
        (hIF.trans interior_subset)) ((inter_subset_inter_right _
          (hs.trans inter_subset_right)).trans
          h.symm.subset)
    exact he'.symm ▸ hk.inter hc
  have hbd (y : X) (hy : y ∈ I) (hya : y ≠ a.val) (hyb : y ≠ b.val) : I ∈ 𝓝 y := by
    have hv' : V ∈ 𝓝 y :=
      mem_of_superset (mem_interior_iff_mem_nhds.mp (hIF hy)) (hs.trans inter_subset_right)
    obtain ⟨z, hz, rfl⟩ := hy
    exact ambientNhds (p := z) hv' (Icc_mem_nhds (hz.1.lt_of_ne (fun e ↦ hya
      (congrArg Subtype.val e.symm))) (hz.2.lt_of_ne (fun e ↦ hyb (congrArg Subtype.val e))))
  obtain ⟨W, hw, hw', hw''⟩ := twoEnds hbd hcl (ambientNhds (p := p) hv hi)
  exact ⟨W, hw, hw', hw''.trans (hIF.trans (interior_subset.trans (hs.trans inter_subset_left)))⟩

private theorem intervalChart (x : X) {K : Set X} (hk : K ∈ 𝓝 x)
    [PreconnectedSpace K] [CompactSpace K] [SeparableSpace K] [GeneralizedOrderedSpace K]
    (hne : ¬ HasIsolatedPoint X) : LocalModels.At x (Ici (0 : ℝ)) := by
  have hxi := mem_interior_iff_mem_nhds.mpr hk
  have : Nontrivial K := by
    by_contra! hs
    have he : interior K = {x} := Subset.antisymm (fun y hy ↦
      congrArg Subtype.val (Subsingleton.elim (⟨y, interior_subset hy⟩ : K)
        ⟨x, mem_of_mem_nhds hk⟩)) (singleton_subset_iff.mpr hxi)
    exact hne ⟨x, he ▸ isOpen_interior⟩
  have : EmbeddableInRealLine K :=
    PolishSpaces.connected_linearlyOrderable_separable_embeddableInRealLine
      GeneralizedOrderedSpace.orderable_of_connected
  obtain ⟨e⟩ :=
    PolishSpaces.nonempty_homeomorph_unitInterval_of_connected_compact_nontrivial (X := K)
  have h := (LocalModels.charts_iff e).mpr LocalModels.interval
  let p : interior K := ⟨x, hxi⟩
  have hi := IsOpenEmbedding.inclusion (interior_subset : interior K ⊆ K)
    (isOpen_interior.preimage continuous_subtypeVal)
  exact (LocalModels.At.pull (x := p) hi (h.out _)).push isOpen_interior.isOpenEmbedding_subtypeVal

/-- A path joining endpoints of a small interval sweeps out a compact interval chart. -/
theorem pathHalfLine [LocallyOrderableSpace X] [LocallyPathConnectedSpace X]
    (hne : ¬ HasIsolatedPoint X) : LocalModels.Charts X (Ici (0 : ℝ)) := by
  constructor
  intro x
  obtain ⟨V, hv, o, ht⟩ := out x
  obtain ⟨U, ⟨hu, hp⟩, hs⟩ := (path_connected_basis x).mem_iff.mp hv
  let q : V := ⟨x, mem_of_mem_nhds hv⟩
  obtain ⟨a, b, hx, hi, hu'⟩ := exists_Icc_mem_subset_of_mem_nhds
    ((continuous_subtypeVal.tendsto q) hu)
  have hab := hx.1.trans hx.2
  obtain ⟨p, hpu⟩ := hp.joinedIn a.val (hu' (left_mem_Icc.mpr hab))
    b.val (hu' (right_mem_Icc.mpr hab))
  let f (t : unitInterval) : V := ⟨p t, hs (hpu t)⟩
  have hf : Continuous f := p.continuous.subtype_mk _
  have hsub : Icc a b ⊆ range f :=
    (isPreconnected_range hf).ordConnected.out ⟨0, Subtype.ext p.source⟩ ⟨1, Subtype.ext p.target⟩
  have hk : range p ∈ 𝓝 x := by
    refine mem_of_superset (ambientNhds (p := q) hv hi) ?_
    rintro _ ⟨y, hy, rfl⟩
    obtain ⟨t, rfl⟩ := hsub hy
    exact mem_range_self t
  have : GeneralizedOrderedSpace V := generalizedOrdered_of_orderable ⟨o, ht⟩
  have : GeneralizedOrderedSpace (range p) := generalizedOrdered_of_embedding
    (IsEmbedding.inclusion (show range p ⊆ V from range_subset_iff.mpr fun t ↦ hs (hpu t)))
  have := Subtype.preconnectedSpace (isPreconnected_range p.continuous)
  have := isCompact_iff_compactSpace.mp (isCompact_range p.continuous)
  have : SeparableSpace (range p) := by
    apply isSeparable_univ_iff.mp
    rw [← (rangeFactorization_surjective (f := ⇑p)).range_eq]
    exact isSeparable_range p.continuous.rangeFactorization
  exact intervalChart x hk hne

private theorem devDiagonal [LinearOrder X] [OrderTopology X] (hd : IsGδ (diagonal X)) :
    Develop.Developable X := by
  obtain ⟨D, ho, he⟩ := hd.eq_iInter_nat
  have aux (n : ℕ) (x : X) : ∃ V : Set X, IsOpen V ∧ x ∈ V ∧ OrdConnected V ∧
      V ×ˢ V ⊆ D n := by
    have hx : (x, x) ∈ D n := mem_iInter.mp (he ▸ (show (x, x) ∈ diagonal X from rfl)) n
    obtain ⟨U, W, hu, hw, hxu, hxw, hs⟩ := isOpen_prod_iff.mp (ho n) x x hx
    obtain ⟨V, ⟨⟨hv, hvc⟩, hxv⟩, hsub⟩ :=
      (nhds_basis_isOpen_ordConnected x).mem_iff.mp ((hu.inter hw).mem_nhds ⟨hxu, hxw⟩)
    exact ⟨V, hv, hxv, hvc, fun p hp ↦ hs ⟨(hsub hp.1).1, (hsub hp.2).2⟩⟩
  choose V hv hx hc hs using aux
  have miss (x b : X) (hne : x ≠ b) : ∃ n, ∀ y, x ∈ V n y → b ∉ V n y := by
    have h : (x, b) ∉ ⋂ n, D n := he ▸ (show (x, b) ∉ diagonal X from hne)
    rw [mem_iInter] at h
    obtain ⟨n, hn⟩ := not_forall.mp h
    exact ⟨n, fun y hy hb ↦ hn (hs n y ⟨hy, hb⟩)⟩
  obtain ⟨e, he'⟩ := exists_surjective_nat (ℕ × ℕ)
  refine ⟨fun n y ↦ V (e n).1 y ∩ V (e n).2 y, fun n y ↦
    ⟨(hv _ _).inter (hv _ _), hx _ _, hx _ _⟩, fun x U hu ↦ ?_⟩
  have left : ∃ n, ∀ y, x ∈ V n y → ∀ z ∈ V n y, z ≤ x → z ∈ U := by
    by_cases h : ∃ a, a < x
    · obtain ⟨a, ha, has⟩ := exists_Ioc_subset_of_mem_nhds hu h
      obtain ⟨n, hn⟩ := miss x a ha.ne'
      exact ⟨n, fun y hy z hz hzx ↦ has ⟨lt_of_not_ge fun hza ↦
        hn y hy ((hc n y).out hz hy ⟨hza, ha.le⟩), hzx⟩⟩
    exact ⟨0, fun _ _ z _ hz ↦ (hz.eq_or_lt.resolve_right fun h' ↦ h ⟨z, h'⟩).symm ▸
      mem_of_mem_nhds hu⟩
  have right : ∃ n, ∀ y, x ∈ V n y → ∀ z ∈ V n y, x ≤ z → z ∈ U := by
    by_cases h : ∃ b, x < b
    · obtain ⟨b, hb, hbs⟩ := (nhdsGE_basis_of_exists_gt h).mem_iff.mp (nhdsWithin_le_nhds hu)
      obtain ⟨n, hn⟩ := miss x b hb.ne
      exact ⟨n, fun y hy z hz hxz ↦ hbs ⟨hxz, lt_of_not_ge fun hbz ↦
        hn y hy ((hc n y).out hy hz ⟨hb.le, hbz⟩)⟩⟩
    exact ⟨0, fun _ _ z _ hz ↦ (hz.eq_or_lt.resolve_right fun h' ↦ h ⟨z, h'⟩) ▸
      mem_of_mem_nhds hu⟩
  obtain ⟨l, hl⟩ := left
  obtain ⟨r, hr⟩ := right
  obtain ⟨n, hn⟩ := he' (l, r)
  refine ⟨n, fun y ↦ ?_⟩
  dsimp only
  rw [hn]
  exact fun hy z hz ↦ (le_total z x).elim (hl y hy.1 z hz.1) (hr y hy.2 z hz.2)

/-- A diagonal given by countably many open sets supplies a development for the order topology. -/
theorem metricDiagonal (h : ∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder)
    (hd : IsGδ (diagonal X)) : MetrizableSpace X := by
  have := generalizedOrdered_of_orderable h
  have := SatV2.monotonicallyNormal_of_generalizedOrdered (X := X)
  have := collectionwise_of_monotoneNormal (X := X)
  obtain ⟨o, ht⟩ := h
  have := devDiagonal hd
  have := SatK.sigmaLocallyFiniteBase_of_developable (X := X)
  exact metrizableSpace_of_sigmaLocallyFiniteBase

/-- Restrict a countable diagonal description to each orderable neighbourhood. -/
theorem localMetricDiagonal [LocallyOrderableSpace X] (hd : IsGδ (diagonal X)) :
    LocallyMetrizableSpace X := by
  constructor
  intro x
  obtain ⟨U, hu, ho⟩ := out x
  exact ⟨U, hu, metricDiagonal ho
    (gdeltaDiagonal_of_injective continuous_subtypeVal Subtype.val_injective hd)⟩

private theorem rootOfCover [NormalSpace X] {ι : Type*} {R : X → X → Prop}
    (U : ι → Set X) (hu : ∀ i, IsOpen (U i)) (hl : LocallyFinite U)
    (hc : ⋃ i, U i = univ) (hr : ∀ i, ∀ x ∈ U i, ∀ y ∈ U i, R x y) :
    ∃ S, DiagonalNeighbourhood S ∧ ∀ x y z, S x y → S y z → R x z := by
  classical
  obtain ⟨V, hv, -, hs⟩ := exists_iUnion_eq_closure_subset hu hl.point_finite hc
  let P (x y : X) := ∀ i, y ∈ closure (V i) → x ∈ U i
  refine ⟨fun x y ↦ P x y ∧ P y x, fun x ↦ ?_, fun x y z hxy hyz ↦ ?_⟩
  · obtain ⟨W, hw, hf⟩ := hl x
    let J := {i | (U i ∩ W).Nonempty}
    let B (i : ι) := if x ∈ U i then U i else (closure (V i))ᶜ
    have hb (i : ι) : B i ∈ 𝓝 x := by
      unfold B
      split
      · exact (hu _).mem_nhds ‹_›
      · exact isClosed_closure.isOpen_compl.mem_nhds (mt (@hs i x) ‹_›)
    obtain ⟨A, ha, ho, hx⟩ := mem_nhds_iff.mp
      (inter_mem hw ((biInter_mem (s := B) hf).mpr fun i _ ↦ hb i))
    have aux (y : X) (hy : y ∈ A) (z : X) (hz : z ∈ A) : P y z := by
      intro i hi
      have hj : i ∈ J := ⟨z, hs i hi, (ha hz).1⟩
      have hy' : y ∈ B i := mem_iInter₂.mp (ha hy).2 i hj
      have hz' : z ∈ B i := mem_iInter₂.mp (ha hz).2 i hj
      by_cases h : x ∈ U i
      · simpa [B, h] using hy'
      · exact False.elim ((show z ∉ closure (V i) by simpa [B, h] using hz') hi)
    exact ⟨A, ho, hx, fun y hy z hz ↦ ⟨aux y hy z hz, aux z hz y hy⟩⟩
  obtain ⟨i, hi⟩ := mem_iUnion.mp (hv.symm ▸ mem_univ y : y ∈ ⋃ i, V i)
  exact hr i x (hxy.1 i (subset_closure hi)) z (hyz.2 i (subset_closure hi))

omit [TopologicalSpace X] in
private theorem anchors (U : X → Set X) (hu : ∀ x, x ∈ U x) :
    ∃ D : Set X, (∀ i, (D ∩ U i).Subsingleton) ∧
      ∀ x : X, ∃ d ∈ D, ∃ i, d ∈ U i ∧ x ∈ U i := by
  let F := {D : Set X | ∀ i, (D ∩ U i).Subsingleton}
  obtain ⟨D, hd, hm⟩ := zorn_subset F (by
    intro C hc hC
    refine ⟨⋃₀ C, fun i x hx y hy ↦ ?_, fun _ h ↦ subset_sUnion_of_mem h⟩
    obtain ⟨A, ha, hxa⟩ := mem_sUnion.mp hx.1
    obtain ⟨B, hb, hyb⟩ := mem_sUnion.mp hy.1
    rcases hC.total ha hb with h | h
    · exact hc hb i ⟨h hxa, hx.2⟩ ⟨hyb, hy.2⟩
    exact hc ha i ⟨hxa, hx.2⟩ ⟨h hyb, hy.2⟩)
  refine ⟨D, hd, fun x ↦ ?_⟩
  by_contra! hn
  have hi : insert x D ∈ F := by
    rintro i a ⟨rfl | ha, ha'⟩ b ⟨rfl | hb, hb'⟩
    · rfl
    · exact (hn b hb i hb' ha').elim
    · exact (hn a ha i ha' hb').elim
    exact hd i ⟨ha, ha'⟩ ⟨hb, hb'⟩
  exact hn x (hm hi (subset_insert x D) (mem_insert _ _)) x (hu x) (hu x)

omit [TopologicalSpace X] in
private theorem nearLeft [LinearOrder X] {U : X → Set X} (hc : ∀ i, OrdConnected (U i))
    {D : Set X} (hd : ∀ i, (D ∩ U i).Subsingleton) (W : Set X) :
    {d : D | (∀ y ∈ W, d.val < y) ∧ ∃ i, d.val ∈ U i ∧ (U i ∩ W).Nonempty}.Subsingleton := by
  have aux (d e : D) (h : ∃ i, d.val ∈ U i ∧ (U i ∩ W).Nonempty)
      (he : ∀ y ∈ W, e.val < y) (hle : d.val ≤ e.val) : d = e := by
    obtain ⟨i, hi, y, hy, hyw⟩ := h
    exact Subtype.ext (hd i ⟨d.property, hi⟩
      ⟨e.property, (hc i).out hi hy ⟨hle, (he _ hyw).le⟩⟩)
  intro d hd e he
  exact (le_total d.val e.val).elim (aux d e hd.2 he.1) fun h ↦ (aux e d he.2 hd.1 h).symm

omit [TopologicalSpace X] in
private theorem sameSide [LinearOrder X] {U : X → Set X} (hc : ∀ i, OrdConnected (U i))
    {d x y : X} (hx : ∃ i, d ∈ U i ∧ x ∈ U i) (hy : ∃ i, d ∈ U i ∧ y ∈ U i)
    (hxd : x < d) (hyd : y < d) : ∃ i, x ∈ U i ∧ y ∈ U i := by
  obtain ⟨i, hid, hi⟩ := hx
  obtain ⟨j, hjd, hj⟩ := hy
  rcases le_total x y with h | h
  · exact ⟨i, hi, (hc i).out hi hid ⟨h, hyd.le⟩⟩
  exact ⟨j, (hc j).out hj hjd ⟨h, hxd.le⟩, hj⟩

/-- Split the stars of a maximal separated family into one-sided pieces and central
neighbourhoods. Each convex cover member meets at most three stars. -/
theorem strongCollectionwise [h : GeneralizedOrderedSpace X] :
    StronglyCollectionwiseNormalSpace X := by
  have := SatV2.monotonicallyNormal_of_generalizedOrdered (X := X)
  have := collectionwise_of_monotoneNormal (X := X)
  obtain ⟨o, ho⟩ := h.out
  constructor
  intro R hr
  have aux (x : X) : ∃ U : Set X, IsOpen U ∧ x ∈ U ∧ OrdConnected U ∧
      ∀ y ∈ U, ∀ z ∈ U, R y z := by
    obtain ⟨W, hw, hx, hrw⟩ := hr x
    refine ⟨ordConnectedComponent W x, isOpen_iff_mem_nhds.mpr ?_,
      self_mem_ordConnectedComponent.mpr hx, inferInstance,
      fun y hy z hz ↦ hrw y (ordConnectedComponent_subset hy) z (ordConnectedComponent_subset hz)⟩
    intro y hy
    obtain ⟨V, hv, hv', hs⟩ := ho y _ (hw.mem_nhds (ordConnectedComponent_subset hy))
    rw [ordConnectedComponent_eq hy]
    exact mem_of_superset hv (subset_ordConnectedComponent (mem_of_mem_nhds hv) hs)
  choose U hu hx hc hR using aux
  obtain ⟨D, hd, hD⟩ := anchors U hx
  let S (d : D) := {x : X | ∃ i, d.val ∈ U i ∧ x ∈ U i}
  have hs (d : D) : IsOpen (S d) := by
    refine isOpen_iff_mem_nhds.mpr ?_
    rintro x ⟨i, hi, hxi⟩
    exact mem_of_superset ((hu i).mem_nhds hxi) fun y hy ↦ ⟨i, hi, hy⟩
  let V : D × Option Bool → Set X
    | (d, none) => U d
    | (d, some false) => S d ∩ Iio d.val
    | (d, some true) => S d ∩ Ioi d.val
  have hdual (i : Xᵒᵈ) : OrdConnected (α := Xᵒᵈ) (U i) := (hc i).dual
  apply rootOfCover V
  · rintro ⟨d, _ | (_ | _)⟩
    · exact hu _
    · exact (hs d).inter (SatV1.isOpen_Iio_of_convex_nhds ho _)
    · exact (hs d).inter (SatV1.isOpen_Ioi_of_convex_nhds ho _)
  · intro x
    have hl := (nearLeft hc hd (U x)).finite
    have hr := (nearLeft (X := Xᵒᵈ) (U := U) hdual hd (U x)).finite
    have hm : {d : D | d.val ∈ U x}.Subsingleton :=
      fun d hd' e he ↦ Subtype.ext (hd x ⟨d.property, hd'⟩ ⟨e.property, he⟩)
    refine ⟨U x, (hu x).mem_nhds (hx x), (((hl.union hr).union hm.finite).prod
      (finite_univ (α := Option Bool))).subset ?_⟩
    rintro ⟨d, t⟩ ⟨y, hy, hyx⟩
    have hsy : y ∈ S d := by
      match t with
      | none => exact ⟨d, hx _, hy⟩
      | some false => exact hy.1
      | some true => exact hy.1
    obtain ⟨i, hi, hiy⟩ := hsy
    refine ⟨?_, trivial⟩
    by_cases hdx : d.val ∈ U x
    · exact Or.inr hdx
    left
    rcases lt_or_ge d.val y with hdy | hyd
    · exact Or.inl ⟨fun z hz ↦ lt_of_not_ge fun hzd ↦
        hdx ((hc x).out hz hyx ⟨hzd, hdy.le⟩), i, hi, y, hiy, hyx⟩
    exact Or.inr ⟨fun z hz ↦ lt_of_not_ge fun hdz ↦
      hdx ((hc x).out hyx hz ⟨hyd, hdz⟩), i, hi, y, hiy, hyx⟩
  · refine eq_univ_of_forall fun x ↦ ?_
    obtain ⟨d, hd', i, hi, hxi⟩ := hD x
    let p : D := ⟨d, hd'⟩
    apply mem_iUnion.mpr
    rcases lt_trichotomy x d with h | h | h
    · exact ⟨(p, some false), ⟨i, hi, hxi⟩, h⟩
    · exact ⟨(p, none), h.symm ▸ hx d⟩
    exact ⟨(p, some true), ⟨i, hi, hxi⟩, h⟩
  · rintro ⟨d, _ | (_ | _)⟩ x hx y hy
    · exact hR _ x hx y hy
    · obtain ⟨i, hi, hj⟩ := sameSide hc hx.1 hy.1 hx.2 hy.2
      exact hR i x hi y hj
    obtain ⟨i, hi, hj⟩ := sameSide (X := Xᵒᵈ) (U := U) hdual hx.1 hy.1 hx.2 hy.2
    exact hR i x hi y hj

end TopologyByExample.LocallyOrderableSpace

end
end _Consolidated_009

-- Source: TopologyByExample.Theorems.PiSmallConnected
section _Consolidated_010

/-!
# Small cardinalities and biconnectedness

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Cardinal

namespace TopologyByExample.SmallCardinalities

variable {X : Type*} [TopologicalSpace X]

omit [TopologicalSpace X] in
private theorem bound {n : ℕ} (h : ¬ (n : Cardinal) ≤ #X) : Finite X ∧ Nat.card X < n := by
  have hf : Finite X := mk_lt_aleph0_iff.mp ((lt_of_not_ge h).trans natCast_lt_aleph0)
  let := Fintype.ofFinite X
  exact ⟨hf, by simpa [Cardinal.mk_fintype, Nat.card_eq_fintype_card] using lt_of_not_ge h⟩

/-- A connected space with at most three points is biconnected. -/
theorem biconnected [PreconnectedSpace X] (h : ¬ 4 ≤ #X) : BiconnectedSpace X := by
  obtain ⟨hf, hc⟩ := bound (n := 4) (X := X) (by simpa using h)
  exact DispersionExamples.biconnected_of_card_le_three (by omega)

/-- Any point of a connected space with at most two points is a dispersion point. -/
theorem dispersion [PreconnectedSpace X] (h : ¬ 3 ≤ #X) (hne : ¬ IsEmpty X) :
    HasDispersionPoint X := by
  have := not_isEmpty_iff.mp hne
  obtain ⟨hf, hc⟩ := bound (n := 3) (X := X) (by simpa using h)
  exact DispersionExamples.dispersion_of_card_le_two (by omega)

/-- Biconnected spaces of cardinality at least four are Kolmogorov. -/
theorem kolmogorov [BiconnectedSpace X] (h : 4 ≤ #X) : T0Space X := by
  apply BiconnectedSpace.t0Space_of_four
  intro a b c
  by_contra! hn
  let f : Fin 3 → X := ![a,b,c]
  have hs : Function.Surjective f := by
    intro d
    by_cases ha : d = a
    · exact ⟨0, ha.symm⟩
    by_cases hb : d = b
    · exact ⟨1, hb.symm⟩
    exact ⟨2, (hn d ha hb).symm⟩
  have hl := lift_mk_le_lift_mk_of_surjective hs
  have he : #X ≤ 3 := by simpa using hl
  exact (by norm_num : ¬ (4 : Cardinal) ≤ 3) (h.trans he)

/-- A biconnected Alexandrov space with four or more points has a dispersion point. -/
theorem alexandrov_dispersion [BiconnectedSpace X] [AlexandrovDiscrete X] (h : 4 ≤ #X) :
    HasDispersionPoint X := by
  by_contra hn
  have ht : ¬ T1Space X := by
    intro ht
    have : DiscreteTopology X := by infer_instance
    exact not_subsingleton (three_of_four h) subsingleton_of_preconnected_totallyDisconnected
  have := finite_of_not_t1_biconnected_not_dispersion ht hn
  have hc := card_eq_three_of_not_t1_biconnected_not_dispersion ht hn
  let := Fintype.ofFinite X
  rw [Cardinal.mk_fintype, ← Nat.card_eq_fintype_card, hc] at h
  norm_num at h

private theorem closed_connected [UltraconnectedSpace X] {s : Set X} (hs : IsClosed s) :
    IsPreconnected s := by
  rintro U V hu hv hc ⟨x, hx, hxu⟩ ⟨y, hy, hyv⟩
  obtain ⟨z, hxz, hyz⟩ := UltraconnectedSpace.exists_specializes x y
  rcases hc (hxz.mem_closed hs hx) with h | h
  · exact ⟨y, hy, hyz.mem_open hu h, hyv⟩
  · exact ⟨x, hx, hxu, hxz.mem_open hv h⟩

/-- A biconnected space which is both hyperconnected and ultraconnected has at most three points. -/
theorem extremes [PreirreducibleSpace X] [UltraconnectedSpace X] (h : 4 ≤ #X) :
    ¬ BiconnectedSpace X := by
  intro hb
  have : T0Space X := kolmogorov h
  let A := {x : X | IsOpen ({x} : Set X)}
  let B := {x : X | IsClosed ({x} : Set X)}
  have ha : A.Subsingleton := by
    intro x hx y hy
    exact (specializes_of_preirreducibleSpace_of_isOpen_singleton hx y).mem_open hy rfl
  have hc : B.Subsingleton := by
    intro x hx y hy
    obtain ⟨z, hxz, hyz⟩ := UltraconnectedSpace.exists_specializes x y
    exact (show z = x from hxz.mem_closed hx rfl).symm.trans (hyz.mem_closed hy rfl)
  have step {x y : X} (hx : x ∉ A ∪ B) (hy : y ∉ A ∪ B)
      {U : Set X} (ho : IsOpen U) (hu : x ∈ U) (hv : y ∉ U) : False := by
    have hp :=
      (PreirreducibleSpace.isPreirreducible_univ.open_subset ho (subset_univ _)).isPreconnected
    rcases hb.partition_subsingleton U Uᶜ hp (closed_connected ho.isClosed_compl)
        disjoint_compl_right (union_compl_self U) with hl | hr
    · exact hx (.inl (show IsOpen ({x} : Set X) from hl.eq_singleton_of_mem hu ▸ ho))
    · exact hy (.inr (show IsClosed ({y} : Set X) from
        hr.eq_singleton_of_mem hv ▸ ho.isClosed_compl))
  have hd : (A ∪ B)ᶜ.Subsingleton := by
    intro x hx y hy
    by_contra he
    obtain ⟨U, ho, hu⟩ := exists_isOpen_xor_mem he
    rcases hu with ⟨h₁, h₂⟩ | ⟨h₁, h₂⟩
    · exact step hx hy ho h₁ h₂
    · exact step hy hx ho h₁ h₂
  have hl : #X ≤ 1 + 1 + 1 := by
    rw [← mk_univ, ← union_compl_self (A ∪ B)]
    exact (mk_union_le _ _).trans (add_le_add ((mk_union_le _ _).trans
      (add_le_add (mk_le_one_iff_set_subsingleton.mpr ha)
        (mk_le_one_iff_set_subsingleton.mpr hc))) (mk_le_one_iff_set_subsingleton.mpr hd))
  exact (by norm_num : ¬ (4 : Cardinal) ≤ 1 + 1 + 1) (h.trans hl)

end TopologyByExample.SmallCardinalities

end
end _Consolidated_010

-- Source: TopologyByExample.Theorems.PiSmallNetworks
section _Consolidated_011

/-!
# Countability and continuous functions

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Topology Filter TopologicalSpace

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X]

/-- A countable family of clopen sets distinguishing a sequence gives an unbounded function. -/
theorem finite_of_pseudo_p [PSpace X] (h : RegularSpace X ∧ T2Space X)
    [PseudocompactSpace X] : Finite X := by
  classical
  obtain ⟨hr, ht⟩ := h
  by_contra hn
  have : Infinite X := not_finite_iff_infinite.mp hn
  let x := Infinite.natEmbedding X
  have step (n : ℕ) : ∃ V : Set X, IsClopen V ∧ x n ∈ V ∧ ∀ m, x m ∈ V → m = n := by
    have hc : IsClosed (range x \ {x n}) :=
      PSpace.isClosed_of_countable ((countable_range x).mono sdiff_subset)
    obtain ⟨V, hv, hx, hs⟩ := PSpace.exists_isClopen_subset
      (hc.isOpen_compl.mem_nhds (show x n ∉ range x \ {x n} by simp))
    exact ⟨V, hv, hx, fun m hm ↦ by_contra fun hne ↦
      hs hm ⟨mem_range_self _, fun he ↦ hne (x.injective he)⟩⟩
  choose V hv hx hs using step
  let A (z : X) : Set ℕ := {n | z ∈ V n}
  let label (s : Set ℕ) : ℝ := if h : s.Nonempty then h.choose else 0
  have hl : Continuous (label ∘ A) := by
    refine continuous_iff_continuousAt.mpr fun z ↦ ?_
    let W (n : ℕ) := if z ∈ V n then V n else (V n)ᶜ
    have ho (n : ℕ) : IsOpen (W n) := by
      unfold W
      split
      · exact (hv n).2
      · exact (hv n).1.isOpen_compl
    have hz : z ∈ ⋂ n, W n := mem_iInter.mpr fun n ↦ by simp [W]; split <;> simp_all
    suffices he : (label ∘ A) =ᶠ[𝓝 z] fun _ ↦ label (A z) from
      tendsto_const_nhds.congr' he.symm
    filter_upwards [(PSpace.isOpen_iInter W ho).mem_nhds hz] with y hy
    apply congrArg label
    ext n
    have hw : y ∈ W n := mem_iInter.mp hy n
    change y ∈ V n ↔ z ∈ V n
    by_cases hn : z ∈ V n <;> simp_all [W]
  obtain ⟨b, hb⟩ := (PseudocompactSpace.bddAbove_and_bddBelow_range ⟨_, hl⟩).1
  obtain ⟨n, hn⟩ := exists_nat_gt b
  have ha : (A (x n)).Nonempty := ⟨n, hx n⟩
  have he : label (A (x n)) = n := by
    simp only [label, dite_eq_left ha]
    rw [show ha.choose = n from (hs _ _ ha.choose_spec).symm]
  exact hn.not_ge (he ▸ (show label (A (x n)) ≤ b from hb (mem_range_self (x n))))

/-- A scattered Lindelöf space with closed neighbourhood bases and Gδ points is countable. -/
theorem countable_of_scattered_gdelta [RegularSpace X] [LindelofSpace X] [ScatteredSpace X]
    (h : ∀ x : X, IsGδ ({x} : Set X)) : Countable X := by
  let S : Set X := {x | ¬ ∃ U ∈ 𝓝 x, U.Countable}
  suffices he : S = ∅ by
    have : LocallyCountableSpace X := ⟨fun x ↦ by_contra fun hn ↦
      (show x ∉ S from he ▸ notMem_empty x) hn⟩
    exact LocallyCountableSpace.countable
  by_contra hn
  obtain ⟨x, hx, U, hu, hs⟩ := ScatteredSpace.exists_isolated (ne_empty_iff_nonempty.mp hn)
  obtain ⟨K, hk, hc, hku⟩ := exists_mem_nhds_isClosed_subset hu
  obtain ⟨W, hw, he⟩ := isGδ_iff_eq_iInter_nat.mp (h x)
  have step (n : ℕ) : (K \ W n).Countable := by
    have hh (z : X) : ∃ V ∈ 𝓝 z, z ∈ K \ W n → V.Countable := by
      by_cases hz : z ∈ K \ W n
      · have hzs : z ∉ S := fun hm ↦ hz.2 (iInter_subset W n
          (he ▸ (show z ∈ ({x} : Set X) from hs ⟨hku hz.1, hm⟩)))
        obtain ⟨V, hv, hvc⟩ := not_not.mp hzs
        exact ⟨V, hv, fun _ ↦ hvc⟩
      · exact ⟨univ, univ_mem, fun hm ↦ (hz hm).elim⟩
    choose V hv hv' using hh
    obtain ⟨t, ht, ht', hcov⟩ := (hc.sdiff (hw n)).isLindelof.elim_nhds_subcover V
      fun z _ ↦ hv z
    exact (ht.biUnion fun z hz ↦ hv' z (ht' z hz)).mono hcov
  apply hx
  refine ⟨K, hk, ((countable_iUnion step).insert x).mono fun z hz ↦ ?_⟩
  by_cases hzx : z = x
  · exact Or.inl hzx
  have hzw : z ∉ ⋂ n, W n := by rwa [← he]
  obtain ⟨n, hn⟩ := not_forall.mp (mt mem_iInter.mpr hzw)
  exact Or.inr (mem_iUnion.mpr ⟨n, hz, hn⟩)

/-- Choose one separating function for each separable pair of network members. -/
theorem submetrizable_of_network [FunctionallyHausdorffSpace X] [CountableNetwork X] :
    SubmetrizableSpace X := by
  obtain ⟨N, hc, hn⟩ := CountableNetwork.out (X := X)
  have := hc.to_subtype
  let I := {p : N × N // ∃ f : C(X, ℝ), ∀ x ∈ p.1.val, ∀ y ∈ p.2.val, f x ≠ f y}
  choose F hF using fun i : I ↦ i.property
  let g (x : X) (i : I) := F i x
  have hg : Continuous g := continuous_pi fun i ↦ (F i).continuous
  have hi : Function.Injective g := by
    intro x y he
    by_contra hne
    obtain ⟨f, hf⟩ := functionallyHausdorffSpace_iff_real.mp inferInstance x y hne
    obtain ⟨U, V, hu, hv, hx, hy, hd⟩ := t2_separation hf
    obtain ⟨A, ha, hxa, hs⟩ := hn x _ (hu.preimage f.continuous) hx
    obtain ⟨B, hb, hyb, ht⟩ := hn y _ (hv.preimage f.continuous) hy
    let i : I := ⟨(⟨A, ha⟩, ⟨B, hb⟩), f, fun a h b k e ↦
      disjoint_left.mp hd (hs h) (e.symm ▸ (show f b ∈ V from ht k))⟩
    exact hF i x hxa y hyb (congrFun he i)
  refine ⟨⟨induced g inferInstance, hg.le_induced, ?_⟩⟩
  let _ : TopologicalSpace X := induced g inferInstance
  exact IsEmbedding.metrizableSpace (f := g) ⟨⟨rfl⟩, hi⟩

end TopologyByExample

end
end _Consolidated_011
