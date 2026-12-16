/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.OrderAndOrdinal.Bundle05
public import TopologyByExample.Spaces.Polish.Bundle02
public import TopologyByExample.Theorems.Compactness.Bundle03
public import TopologyByExample.Theorems.Compactness.Bundle04
import TopologyByExample.Theorems.CompactnessVariants
public import TopologyByExample.Theorems.Connectedness.Bundle05
import TopologyByExample.Theorems.ConnectednessExtremes
public import TopologyByExample.Theorems.CountableChainCondition
public import TopologyByExample.Theorems.Disconnectedness
public import TopologyByExample.Theorems.General.Bundle04
public import TopologyByExample.Theorems.General.Bundle08
public import TopologyByExample.Theorems.General.Bundle13
public import TopologyByExample.Theorems.Metacompactness
import TopologyByExample.Theorems.OrderAndOrdinal.Bundle01
public import TopologyByExample.Theorems.Polish.Bundle02
public import TopologyByExample.Theorems.SetTheoretic.Bundle05

/-!
# `TopologyByExample.Spaces.OrderAndOrdinal.Bundle06`

Consolidated from 4 module(s) to reduce build overhead.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/
-- Source: TopologyByExample.Spaces.AttachedDispersionFan
section _Consolidated_001

/-!
# An open point attached to the Knaster–Kuratowski apex

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/
@[expose] public section
open Set Filter Topology
namespace TopologyByExample

/-- The Knaster–Kuratowski fan with an open point specializing to its apex. -/
abbrev AttachedDispersionFan := PointAttachment KnasterKuratowski.apexPt

namespace AttachedDispersionFan

/-- The old apex remains a dispersion point. -/
theorem hasDispersionPoint : HasDispersionPoint AttachedDispersionFan := by
  let : PreconnectedSpace KnasterKuratowskiFan := KnasterKuratowskiFan.preconnectedSpace
  exact PointAttachment.hasDispersionPoint _
    KnasterKuratowski.isTotallyDisconnected_compl_apexPt

/-- The attached point and old apex prevent T₁ separation. -/
theorem not_t1Space : ¬ T1Space AttachedDispersionFan :=
  PointAttachment.not_t1Space _

/-- The fan's nonconstant real functions extend through the retraction. -/
theorem not_stronglyConnectedSpace : ¬ StronglyConnectedSpace AttachedDispersionFan := by
  intro h
  let : StronglyConnectedSpace KnasterKuratowskiFan :=
    PointAttachment.stronglyConnectedSpace_base KnasterKuratowski.apexPt
  let : Subsingleton KnasterKuratowskiFan :=
    subsingleton_of_stronglyConnectedSpace_of_functionallyHausdorffSpace
  exact KnasterKuratowskiFan.not_locallyConnectedSpace inferInstance

/-- The continuous retraction prevents path connectedness. -/
theorem not_pathPreconnectedSpace : ¬ PathPreconnectedSpace AttachedDispersionFan := by
  intro h
  let : PathPreconnectedSpace KnasterKuratowskiFan :=
    PointAttachment.pathPreconnectedSpace_base KnasterKuratowski.apexPt
  let : TotallyPathDisconnectedSpace KnasterKuratowskiFan :=
    KnasterKuratowskiFan.totallyPathDisconnectedSpace
  let : Subsingleton KnasterKuratowskiFan := TotallyPathDisconnectedSpace.subsingleton
  exact KnasterKuratowskiFan.not_locallyConnectedSpace inferInstance

/-- The attachment cannot be locally connected because its retract is not. -/
theorem not_locallyConnectedSpace : ¬ LocallyConnectedSpace AttachedDispersionFan := by
  intro h
  exact KnasterKuratowskiFan.not_locallyConnectedSpace
    (PointAttachment.locallyConnectedSpace_base KnasterKuratowski.apexPt)

/-- The old fan prevents scatteredness. -/
theorem not_scatteredSpace : ¬ ScatteredSpace AttachedDispersionFan := by
  intro h
  let : ScatteredSpace KnasterKuratowskiFan := ScatteredSpace.of_injective
    (PointAttachment.isClosedEmbedding_base KnasterKuratowski.apexPt).injective
    (PointAttachment.continuous_base KnasterKuratowski.apexPt)
  let : PreconnectedSpace KnasterKuratowskiFan := KnasterKuratowskiFan.preconnectedSpace
  let : Subsingleton KnasterKuratowskiFan := subsingleton_of_preconnected_totallyDisconnected
  exact KnasterKuratowskiFan.not_locallyConnectedSpace inferInstance

/-- The attachment is T₀. -/
theorem t0Space : T0Space AttachedDispersionFan := inferInstance

/-- The attachment has a countable base. -/
theorem secondCountableTopology : SecondCountableTopology AttachedDispersionFan := inferInstance

/-- The attachment is paracompact. -/
theorem paracompactSpace : ParacompactSpace AttachedDispersionFan := inferInstance

/-- The attachment is completely normal. -/
theorem completelyNormalSpace : CompletelyNormalSpace AttachedDispersionFan := inferInstance

/-- The added singleton is an isolated point. -/
theorem hasIsolatedPoint : HasIsolatedPoint AttachedDispersionFan :=
  ⟨PointAttachment.point _, PointAttachment.isOpen_point _⟩

/-- The closed old fan prevents σ-compactness. -/
theorem not_sigmaCompactSpace : ¬ SigmaCompactSpace AttachedDispersionFan := by
  intro h
  exact KnasterKuratowskiFan.not_sigmaCompactSpace
    (PointAttachment.isClosedEmbedding_base KnasterKuratowski.apexPt).sigmaCompactSpace

/-- Weak local compactness would restrict to the fan and make it σ-compact. -/
theorem not_weaklyLocallyCompactSpace : ¬ WeaklyLocallyCompactSpace AttachedDispersionFan := by
  intro h
  let : WeaklyLocallyCompactSpace KnasterKuratowskiFan :=
    (PointAttachment.isClosedEmbedding_base KnasterKuratowski.apexPt).weaklyLocallyCompactSpace
  exact KnasterKuratowskiFan.not_sigmaCompactSpace inferInstance

/-- Limit point compactness would make the old metrizable fan compact. -/
theorem not_limitPointCompact :
    ¬ (∀ s : Set AttachedDispersionFan, s.Infinite → ∃ x, AccPt x (𝓟 s)) := by
  intro h
  let : CountablyCompactSpace KnasterKuratowskiFan := countablyCompactSpace_of_limitPointCompact
    (PointAttachment.limitPointCompact_base KnasterKuratowski.apexPt h)
  let : CompactSpace KnasterKuratowskiFan := LindelofSpace.compactSpace
  exact KnasterKuratowskiFan.not_sigmaCompactSpace inferInstance

/-- The attachment has a base of regular open sets. -/
theorem semiregularSpace : SemiregularSpace AttachedDispersionFan := by
  apply PointAttachment.semiregularSpace
  intro hp
  let : PreconnectedSpace KnasterKuratowskiFan := KnasterKuratowskiFan.preconnectedSpace
  have he : ({KnasterKuratowski.apexPt} : Set KnasterKuratowskiFan) = univ :=
    IsClopen.eq_univ ⟨isClosed_singleton, hp⟩ (singleton_nonempty _)
  let : Subsingleton KnasterKuratowskiFan := ⟨fun x y ↦ by
    have hx : x ∈ ({KnasterKuratowski.apexPt} : Set KnasterKuratowskiFan) :=
      he.symm ▸ mem_univ x
    have hy : y ∈ ({KnasterKuratowski.apexPt} : Set KnasterKuratowskiFan) :=
      he.symm ▸ mem_univ y
    exact (show x = _ from hx).trans (show y = _ from hy).symm⟩
  exact KnasterKuratowskiFan.not_locallyConnectedSpace inferInstance

/-- The image of the original apex is a closed point of the attachment. -/
theorem hasClosedPoint : HasClosedPoint AttachedDispersionFan := by
  refine ⟨PointAttachment.base KnasterKuratowski.apexPt KnasterKuratowski.apexPt, ?_⟩
  simpa only [image_singleton] using
    (PointAttachment.isClosedEmbedding_base KnasterKuratowski.apexPt).isClosedMap
      _ isClosed_singleton

end AttachedDispersionFan
end TopologyByExample

end

end _Consolidated_001

-- Source: TopologyByExample.Spaces.LongLexicographicProduct
section _Consolidated_002

/-!
# The product of a long lexicographic sum and its compact extension

Let `L` be the long lexicographic sum of half-open lexicographic Hilbert cube blocks indexed by
`ω₁`, and `L*` its extension by a final point. The product `L × L*` is connected, locally
connected, completely regular, countably compact and totally path disconnected, but neither
normal nor biconnected.

It is weakly locally compact (`L` has compact closed intervals and `L*` is compact) and
sequentially compact (both factors are countably compact linearly ordered spaces). It is not
first countable, since countable subsets of `L` are bounded, so the final point of `L*` has no
countable neighbourhood base; and it fails the countable chain condition, since the open
intervals between consecutive block minima of `L` are uncountably many disjoint open sets. It has
cardinality `𝔠`.

This file was written by Codex (OpenAI's AI model) and extended by Claude (Anthropic's AI model),
working under the direction of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Topology TopologicalSpace Cardinal

namespace TopologyByExample

namespace LongLexicographicBlock

/-- A block, the lexicographic Hilbert cube without its greatest point, has `𝔠` points. -/
theorem cardinality_continuum : CardinalityContinuum LongLexicographicBlock := by
  change #(Iio (⊤ : LexicographicHilbertCube)) = 𝔠
  have : Infinite LexicographicHilbertCube := by
    rw [Cardinal.infinite_iff, LexicographicHilbertCube.cardinality_continuum]
    exact aleph0_le_continuum
  rw [Iio_top, mk_compl_of_infinite, LexicographicHilbertCube.cardinality_continuum]
  rw [mk_singleton, LexicographicHilbertCube.cardinality_continuum]
  exact one_lt_aleph0.trans_le aleph0_le_continuum

end LongLexicographicBlock

/-- The long sum has `𝔠` points: it is the product of `ω₁`, which has at most `𝔠` points, and
a block, which has `𝔠` points. -/
theorem LongLexicographicRay.cardinality_continuum :
    CardinalityContinuum LongLexicographicRay := by
  have h := ExactCardinalityTransfers.prod_left (Y := OmegaOne)
    LongLexicographicBlock.cardinality_continuum omegaOne_cardinal_le_continuum
  unfold CardinalityContinuum at h ⊢
  exact (mk_congr (Equiv.prodComm OmegaOne LongLexicographicBlock)).trans h

/-- Adding a final point to the long sum leaves `𝔠` points. -/
theorem LongLexicographicClosedRay.cardinality_continuum :
    CardinalityContinuum LongLexicographicClosedRay :=
  ExactCardinalityTransfers.option LongLexicographicRay.cardinality_continuum

/-- The product of the long lexicographic sum and the same sum with its final endpoint. -/
def LongLexicographicProduct := LongLexicographicRay × LongLexicographicClosedRay

namespace LongLexicographicProduct

noncomputable instance : TopologicalSpace LongLexicographicProduct :=
  inferInstanceAs (TopologicalSpace (LongLexicographicRay × LongLexicographicClosedRay))

instance : Nonempty LongLexicographicProduct := ⟨(⊥, ⊥)⟩

instance : Nontrivial LongLexicographicRay :=
  ⟨⟨_, _, (LongLexicographicRay.strictMono_ofOmegaOne (Order.lt_succ ⊥)).ne⟩⟩

instance : Nontrivial LongLexicographicClosedRay :=
  inferInstanceAs (Nontrivial (WithTop LongLexicographicRay))

instance : Nontrivial LongLexicographicProduct :=
  inferInstanceAs (Nontrivial (LongLexicographicRay × LongLexicographicClosedRay))

instance : T2Space LongLexicographicProduct :=
  inferInstanceAs (T2Space (LongLexicographicRay × LongLexicographicClosedRay))

instance : CompletelyRegularSpace LongLexicographicProduct :=
  inferInstanceAs (CompletelyRegularSpace (LongLexicographicRay × LongLexicographicClosedRay))

instance : ConnectedSpace LongLexicographicProduct :=
  inferInstanceAs (ConnectedSpace (LongLexicographicRay × LongLexicographicClosedRay))

instance : LocallyConnectedSpace LongLexicographicProduct :=
  inferInstanceAs (LocallyConnectedSpace (LongLexicographicRay × LongLexicographicClosedRay))

instance : TotallyPathDisconnectedSpace LongLexicographicProduct :=
  inferInstanceAs (TotallyPathDisconnectedSpace (LongLexicographicRay × LongLexicographicClosedRay))

/-- The closure of a countable set is contained in a compact product of initial intervals. -/
theorem omegaBounded : ∀ s : Set LongLexicographicProduct, s.Countable → IsCompact (closure s) := by
  intro s hs
  have hK := (LongLexicographicRay.omegaBounded _ (hs.image Prod.fst)).prod
    (isCompact_univ (X := LongLexicographicClosedRay))
  exact hK.of_isClosed_subset isClosed_closure (closure_minimal
    (fun p hp => ⟨subset_closure ⟨p, hp, rfl⟩, mem_univ _⟩)
    (isClosed_closure.prod isClosed_univ))

/-- The product is countably compact because it is ω-bounded. -/
instance : CountablyCompactSpace LongLexicographicProduct :=
  countablyCompactSpace_of_omegaBounded omegaBounded

instance : CountablyMetacompactSpace LongLexicographicProduct := inferInstance

/-- The ordinal plank embeds as a closed subset. -/
theorem isClosedEmbedding_ordinalProduct : IsClosedEmbedding
    (Prod.map LongLexicographicRay.ofOmegaOne LongLexicographicClosedRay.ofOrdinal :
      OmegaOne × WithTop OmegaOne → LongLexicographicProduct) :=
  LongLexicographicRay.isClosedEmbedding_ofOmegaOne.prodMap
    LongLexicographicClosedRay.isClosedEmbedding_ofOrdinal

/-- The closed ordinal plank prevents normality. -/
theorem not_normalSpace : ¬ NormalSpace LongLexicographicProduct := by
  intro h
  let : NormalSpace (LongLexicographicRay × LongLexicographicClosedRay) := h
  exact OmegaOne.not_normalSpace_prod_withTop isClosedEmbedding_ordinalProduct.normalSpace

/-- Neither factor is a singleton, so the product is not biconnected. -/
theorem not_biconnectedSpace : ¬ BiconnectedSpace LongLexicographicProduct := by
  intro h
  have : BiconnectedSpace (LongLexicographicRay × LongLexicographicClosedRay) := h
  rcases subsingleton_or_subsingleton_of_biconnected_prod
    (X := LongLexicographicRay) (Y := LongLexicographicClosedRay) with h | h
  · exact not_subsingleton LongLexicographicRay h
  · exact not_subsingleton LongLexicographicClosedRay h

/-- The product is weakly locally compact: `L` has compact closed intervals and `L*` is compact. -/
instance instWeaklyLocallyCompactSpace : WeaklyLocallyCompactSpace LongLexicographicProduct :=
  inferInstanceAs (WeaklyLocallyCompactSpace (LongLexicographicRay × LongLexicographicClosedRay))

/-- The product is sequentially compact, as a product of two sequentially compact spaces. -/
instance instSeqCompactSpace : SeqCompactSpace LongLexicographicProduct :=
  inferInstanceAs (SeqCompactSpace (LongLexicographicRay × LongLexicographicClosedRay))

/-- The product is not first countable: it contains `{0} × L*` as a subspace, and `L*` is not
first countable at its final point. -/
theorem not_firstCountableTopology : ¬FirstCountableTopology LongLexicographicProduct := by
  intro h
  have : FirstCountableTopology (LongLexicographicRay × LongLexicographicClosedRay) := h
  exact LongLexicographicClosedRay.not_firstCountableTopology
    (isInducing_prodMkRight (⊥ : LongLexicographicRay)).firstCountableTopology

/-- The product fails the countable chain condition, since it maps continuously onto `L`. -/
theorem not_countableChainCondition :
    ¬∀ S : Set (Set LongLexicographicProduct), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) →
      S.PairwiseDisjoint id → S.Countable :=
  not_countableChainCondition_of_surjective
    (continuous_fst : Continuous (Prod.fst :
      LongLexicographicRay × LongLexicographicClosedRay → LongLexicographicRay))
    Prod.fst_surjective LongLexicographicRay.not_countableChainCondition

/-- The product has `𝔠 · 𝔠 = 𝔠` points. -/
theorem cardinality_continuum : CardinalityContinuum LongLexicographicProduct :=
  ExactCardinalityTransfers.prod LongLexicographicRay.cardinality_continuum
    LongLexicographicClosedRay.cardinality_continuum

end LongLexicographicProduct
end TopologyByExample

end

end _Consolidated_002

-- Source: TopologyByExample.Spaces.MixedRay
section _Consolidated_003

/-!
# A real line with an initial-interval topology on its positive half

The open sets are the usual open subsets of the real line whose nonnegative portion is an
initial segment. The negative arm retains its usual topology.

This file was written by Codex (OpenAI's AI model) working under the direction of David R.
MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace

namespace TopologyByExample

/-- The line with a usual negative arm and a positive arm open downwards. -/
def MixedRay := ℝ

namespace MixedRay

/-- Coordinate identification, continuous from the ordinary real line. -/
def ofReal : ℝ ≃ MixedRay := Equiv.refl _

instance : Nontrivial MixedRay := ofReal.symm.nontrivial
instance : Inhabited MixedRay := ⟨ofReal 0⟩

instance : TopologicalSpace MixedRay where
  IsOpen U := IsOpen (ofReal ⁻¹' U) ∧
    ∀ ⦃x y : ℝ⦄, 0 ≤ x → x ≤ y → ofReal y ∈ U → ofReal x ∈ U
  isOpen_univ := ⟨isOpen_univ, fun _ _ _ _ _ ↦ trivial⟩
  isOpen_inter S T hS hT := ⟨hS.1.inter hT.1, fun _ _ hx hxy hy ↦
    ⟨hS.2 hx hxy hy.1, hT.2 hx hxy hy.2⟩⟩
  isOpen_sUnion S hS := ⟨by rw [preimage_sUnion]; exact isOpen_biUnion fun s hs ↦ (hS s hs).1,
    fun x y hx hxy hy ↦ by
      obtain ⟨s, hs, hys⟩ := mem_sUnion.1 hy
      exact mem_sUnion.2 ⟨s, hs, (hS s hs).2 hx hxy hys⟩⟩

/-- The identity from the usual real line is continuous. -/
theorem continuous_ofReal : Continuous ofReal := continuous_def.2 fun _ hU ↦ hU.1

private theorem open_initial (a : ℝ) : IsOpen (ofReal.symm ⁻¹' Iio a) :=
  ⟨by simpa using (isOpen_Iio : IsOpen (Iio a)), fun _ _ _ hxy hy ↦ hxy.trans_lt hy⟩

instance : T0Space MixedRay := by
  refine ⟨fun x y h ↦ ?_⟩
  apply ofReal.symm.injective
  apply le_antisymm <;> by_contra! hn
  · have he := (inseparable_iff_forall_isOpen.1 h _ (open_initial (ofReal.symm x))).2 hn
    exact lt_irrefl _ he
  · have he := (inseparable_iff_forall_isOpen.1 h _ (open_initial (ofReal.symm y))).1 hn
    exact lt_irrefl _ he

private theorem specializes_of_nonneg {x y : ℝ} (hx : 0 ≤ x) (hxy : x ≤ y) :
    ofReal x ⤳ ofReal y :=
  specializes_iff_forall_open.2 fun _ hU hy ↦ hU.2 hx hxy hy

/-- Nonnegative coordinates are comparable in the specialization order. -/
theorem not_t1Space : ¬ T1Space MixedRay := by
  intro _
  have h := ofReal.injective (specializes_of_nonneg (x := 0) (y := 1) le_rfl zero_le_one).eq
  norm_num at h

instance : HasClosedPoint MixedRay := by
  refine ⟨ofReal (-1), isOpen_compl_iff.mp ⟨?_, ?_⟩⟩
  · change IsOpen (({-1} : Set ℝ)ᶜ)
    exact isClosed_singleton.isOpen_compl
  · intro x y hx _ _ he
    have he' : x = -1 := ofReal.injective he
    linarith

/-- Every real interval keeps its straight arcs in the coarser topology. -/
private theorem arc_image {s : Set ℝ} (hs : Convex ℝ s) : InjectivelyPathConnectedSpace
    (ofReal '' s) :=
  injectivelyPathConnectedSpace_image_of_continuousOn continuous_ofReal.continuousOn
      ofReal.injective.injOn
    (injectivelyPathConnectedSpace_of_convex hs)

instance : InjectivelyPathConnectedSpace MixedRay := by
  have : InjectivelyPathConnectedSpace ℝ := injectivelyPathConnectedSpace_of_real_vector_space
  exact injectivelyPathConnectedSpace_of_continuous_bijective continuous_ofReal
    ofReal.injective ofReal.surjective

instance : LocallyInjectivelyPathConnectedSpace MixedRay := by
  constructor
  intro p U hU hp
  let s := ofReal ⁻¹' U
  let x := ofReal.symm p
  let V := connectedComponentIn s x
  have hx : x ∈ s := by simpa [x, s] using hp
  have ho : IsOpen V := hU.1.connectedComponentIn
  have hVU : V ⊆ s := connectedComponentIn_subset _ _
  refine ⟨ofReal '' V, ⟨by simpa using ho, ?_⟩, ?_, ?_, arc_image ?_⟩
  · intro a b ha hab hb
    have hb' : b ∈ V := ofReal.injective.mem_set_image.mp hb
    apply mem_image_of_mem
    change a ∈ connectedComponentIn s x
    rw [connectedComponentIn_eq hb']
    apply isPreconnected_Icc.subset_connectedComponentIn (s := Icc 0 b) ⟨ha.trans hab, le_rfl⟩
      (fun z hz ↦ hU.2 hz.1 hz.2 (hVU hb'))
    exact ⟨ha, hab⟩
  · exact ⟨x, mem_connectedComponentIn hx, ofReal.apply_symm_apply p⟩
  · rintro _ ⟨z, hz, rfl⟩
    exact hVU hz
  · exact isPreconnected_connectedComponentIn.convex

/-- The increasing cover by bounded initial intervals admits no point-finite refinement. -/
theorem not_countablyMetacompactSpace : ¬ CountablyMetacompactSpace MixedRay := by
  classical
  intro hc
  let U (n : ℕ) : Set MixedRay := ofReal.symm ⁻¹' Iio (n : ℝ)
  have hcov : ⋃₀ (range U) = univ := eq_univ_of_forall fun x ↦ by
    obtain ⟨n, hn⟩ := exists_nat_gt (ofReal.symm x)
    exact mem_sUnion.2 ⟨U n, mem_range_self n, hn⟩
  obtain ⟨V, hVo, hVcov, hVpf, hVref⟩ := hc.pointFinite_refinement (range U)
    (countable_range _) (by rintro _ ⟨n, rfl⟩; exact open_initial _) hcov
  have hb (v : V) : ∃ n, (v : Set MixedRay) ⊆ U n := by
    obtain ⟨_, ⟨n, rfl⟩, hn⟩ := hVref v v.property
    exact ⟨n, hn⟩
  choose n hn using hb
  let F : Set V := {v | ofReal 0 ∈ (v : Set MixedRay)}
  have hF : F.Finite := hVpf _
  let m := hF.toFinset.sup n
  obtain ⟨v, hv, hmv⟩ := mem_sUnion.1 (hVcov ▸ mem_univ (ofReal (m : ℝ)) :
    ofReal (m : ℝ) ∈ ⋃₀ V)
  have hv0 : ofReal 0 ∈ v := (hVo v hv).2 le_rfl (Nat.cast_nonneg _) hmv
  have hle : n ⟨v, hv⟩ ≤ m := Finset.le_sup (hF.mem_toFinset.2 hv0)
  have hlt : (m : ℝ) < (n ⟨v, hv⟩ : ℝ) := hn ⟨v, hv⟩ hmv
  exact (not_lt_of_ge hle) (by exact_mod_cast hlt)

private theorem euclidean_separated {A B : Set MixedRay} (h : Disjoint (closure A) B) :
    Disjoint (closure (ofReal ⁻¹' A)) (ofReal ⁻¹' B) :=
  (h.preimage ofReal).mono_left (continuous_ofReal.closure_preimage_subset A)

private theorem lift_separation {A B : Set MixedRay} {u v : Set ℝ} (hu : IsOpen u)
    (hv : IsOpen v) (hAu : ofReal ⁻¹' A ⊆ u) (hBv : ofReal ⁻¹' B ⊆ v) (hd : Disjoint u v)
    (hsu : ∀ ⦃x y : ℝ⦄, 0 ≤ x → x ≤ y → y ∈ u → x ∈ u)
    (hsv : ∀ ⦃x y : ℝ⦄, 0 ≤ x → x ≤ y → y ∈ v → x ∈ v) : SeparatedNhds A B :=
  ⟨ofReal.symm ⁻¹' u, ofReal.symm ⁻¹' v, ⟨by simpa using hu, hsu⟩,
    ⟨by simpa using hv, hsv⟩, fun x hx ↦ hAu (show ofReal (ofReal.symm x) ∈ A by simpa),
    fun x hx ↦ hBv (show ofReal (ofReal.symm x) ∈ B by simpa), hd.preimage ofReal.symm⟩

private theorem separate_with_nonnegative {A B : Set MixedRay}
    (hAB : Disjoint (closure A) B) (hBA : Disjoint (closure B) A)
    {a : ℝ} (ha : 0 ≤ a) (haA : ofReal a ∈ A) : SeparatedNhds A B := by
  have hneg {b : ℝ} (hb : ofReal b ∈ B) : b < 0 := by
    by_contra! hb0
    rcases le_total a b with hab | hba
    · exact disjoint_left.1 hAB
        ((specializes_of_nonneg ha hab).mem_closed isClosed_closure (subset_closure haA)) hb
    · exact disjoint_left.1 hBA
        ((specializes_of_nonneg hb0 hba).mem_closed isClosed_closure (subset_closure hb)) haA
  have hcz : (0 : ℝ) ∉ closure (ofReal ⁻¹' B) := fun hz ↦
    disjoint_left.1 hBA ((specializes_of_nonneg le_rfl ha).mem_closed isClosed_closure
      (continuous_ofReal.closure_preimage_subset B hz)) haA
  have hcl : closure (ofReal ⁻¹' B) ⊆ Iic (0 : ℝ) :=
    closure_minimal (fun x hx ↦ (hneg hx).le) isClosed_Iic
  have hsep : Disjoint (Ici 0) (closure (ofReal ⁻¹' B)) := disjoint_left.2 fun x hx hxB ↦
    hcz ((le_antisymm (hcl hxB) hx) ▸ hxB)
  have hs₁ : Disjoint (closure ((ofReal ⁻¹' A) ∪ Ici 0)) (ofReal ⁻¹' B) := by
    rw [closure_union, isClosed_Ici.closure_eq, disjoint_union_left]
    exact ⟨euclidean_separated hAB, hsep.mono_right subset_closure⟩
  have hs₂ : Disjoint ((ofReal ⁻¹' A) ∪ Ici 0) (closure (ofReal ⁻¹' B)) :=
    disjoint_union_left.2 ⟨(euclidean_separated hBA).symm, hsep⟩
  obtain ⟨u, v, hu, hv, hAu, hBv, hd⟩ :=
    separatedNhds_iff_disjoint.2 (completely_normal hs₁ hs₂)
  apply lift_separation hu hv (subset_union_left.trans hAu) hBv hd
  · exact fun _ _ hx _ _ ↦ hAu (Or.inr hx)
  · exact fun _ _ hx hxy hyv ↦ (disjoint_left.1 hd (hAu (Or.inr (hx.trans hxy))) hyv).elim

/-- Separated sets can meet the nonnegative arm on at most one side. -/
instance : CompletelyNormalSpace MixedRay := by
  refine ⟨fun A B hAB hBA ↦ separatedNhds_iff_disjoint.1 ?_⟩
  by_cases ha : ∃ a : ℝ, 0 ≤ a ∧ ofReal a ∈ A
  · obtain ⟨a, ha, haA⟩ := ha
    exact separate_with_nonnegative hAB hBA.symm ha haA
  by_cases hb : ∃ b : ℝ, 0 ≤ b ∧ ofReal b ∈ B
  · obtain ⟨b, hb, hbB⟩ := hb
    exact (separate_with_nonnegative hBA.symm hAB hb hbB).symm
  obtain ⟨u, v, hu, hv, hAu, hBv, hd⟩ := separatedNhds_iff_disjoint.2
    (completely_normal (euclidean_separated hAB) (euclidean_separated hBA.symm).symm)
  apply lift_separation (hu.inter (isOpen_Iio (a := (0 : ℝ)))) (hv.inter isOpen_Iio)
    (fun x hx ↦ ⟨hAu hx, lt_of_not_ge (fun hx0 ↦ ha ⟨x, hx0, hx⟩)⟩)
    (fun x hx ↦ ⟨hBv hx, lt_of_not_ge (fun hx0 ↦ hb ⟨x, hx0, hx⟩)⟩)
    (hd.mono inter_subset_left inter_subset_left)
  · exact fun _ _ hx hxy hy ↦ (not_lt_of_ge (hx.trans hxy) hy.2).elim
  · exact fun _ _ hx hxy hy ↦ (not_lt_of_ge (hx.trans hxy) hy.2).elim

end MixedRay

end TopologyByExample

end

end _Consolidated_003

-- Source: TopologyByExample.Spaces.OmegaOnePlusOneDoubledEndpoint
section _Consolidated_004

/-!
# `[0, ω₁]` with its endpoint doubled

The space `[0, ω₁]` with its greatest point `ω₁` replaced by two points: the space
`TopologyByExample.WithOrigins (OnePoint OmegaOne) ∞ Bool`, whose two origins are `ω₁`
(`origin false`) and the new point `ω₁′` (`origin true`). Every neighbourhood of either of them
contains a tail `(β, ω₁)` of the countable ordinals.

It is compact, scattered and sequentially compact, and T₁; the two top points have the same
punctured neighbourhoods, so it is not semiregular. It does not satisfy the countable chain
condition, it is not sequential, and it is not extremally disconnected.

## Main statements

* `TopologyByExample.OmegaOnePlusOneDoubledEndpoint.t1Space`, `.compactSpace`, `.scatteredSpace`,
  `.seqCompactSpace`, `.not_countableChainCondition`, `.not_sequentialSpace`,
  `.not_semiregularSpace`, `.not_extremallyDisconnected`: its values and facts.
* `TopologyByExample.scatteredSpace_of_continuous_of_finite_preimage`: a T₁ space with a continuous
  map to a scattered space whose fibres are finite is scattered.
* `TopologyByExample.WithOrigins.seqCompactSpace`: with finitely many origins, `WithOrigins X p I`
  is sequentially compact when `X` is.

## Tags

first uncountable ordinal, doubled point

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace OnePoint Order

namespace TopologyByExample

/-- A T₁ space with a continuous map to a scattered space whose fibres are finite is scattered. -/
theorem scatteredSpace_of_continuous_of_finite_preimage {X Y : Type*} [TopologicalSpace X]
    [TopologicalSpace Y] [T1Space X] [ScatteredSpace Y] {f : X → Y} (hf : Continuous f)
    (hfin : ∀ y, (f ⁻¹' {y}).Finite) : ScatteredSpace X := by
  rw [scatteredSpace_iff_exists_isolated]
  intro s hs
  obtain ⟨_, ⟨x, hxs, rfl⟩, V, hV, hVs⟩ :=
    scatteredSpace_iff_exists_isolated.1 inferInstance (f '' s) (hs.image f)
  let F : Set X := (f ⁻¹' {f x} ∩ s) \ {x}
  have hF : IsClosed F := ((hfin (f x)).subset (sdiff_subset.trans inter_subset_left)).isClosed
  refine ⟨x, hxs, f ⁻¹' V ∩ Fᶜ, inter_mem (hf.continuousAt.preimage_mem_nhds hV)
    (hF.isOpen_compl.mem_nhds fun h ↦ h.2 rfl), ?_⟩
  rintro z ⟨⟨hzV, hzF⟩, hzs⟩
  have hfz : f z = f x := hVs ⟨hzV, z, hzs, rfl⟩
  by_contra hzx
  exact hzF ⟨⟨hfz, hzs⟩, hzx⟩

namespace WithOrigins

variable {X : Type*} [TopologicalSpace X] {p : X} {I : Type*}

/-- With finitely many origins, `WithOrigins X p I` is sequentially compact when `X` is: some sheet
contains infinitely many terms of a sequence, and their images in `X` have a convergent
subsequence. -/
theorem seqCompactSpace [SeqCompactSpace X] [Finite I] :
    SeqCompactSpace (WithOrigins X p I) := by
  refine ⟨fun u _ ↦ ?_⟩
  choose y i hyi using fun n ↦ exists_mk (u n)
  obtain ⟨j, hj⟩ := Finite.exists_infinite_fiber i
  obtain ⟨φ, hφ, hφj⟩ := extraction_of_frequently_atTop
    (Nat.frequently_atTop_iff_infinite.2 (Set.infinite_coe_iff.1 hj))
  obtain ⟨a, ψ, hψ, ha⟩ := SeqCompactSpace.tendsto_subseq (fun n ↦ y (φ n))
  refine ⟨chart j a, mem_univ _, φ ∘ ψ, hφ.comp hψ, ?_⟩
  have : u ∘ (φ ∘ ψ) = chart j ∘ ((fun n ↦ y (φ n)) ∘ ψ) := by
    funext n
    simp only [Function.comp_apply, chart_apply, ← hyi]
    rw [show i (φ (ψ n)) = j from hφj (ψ n)]
  rw [this]
  exact ((continuous_chart j).tendsto a).comp ha

end WithOrigins

/-- `[0, ω₁]` with its endpoint doubled: the points `ω₁` and `ω₁′` both have the tails `(β, ω₁)`
of the countable ordinals as punctured neighbourhoods. -/
abbrev OmegaOnePlusOneDoubledEndpoint : Type :=
  WithOrigins (OnePoint OmegaOne) ∞ Bool

namespace OmegaOnePlusOneDoubledEndpoint

open WithOrigins

/-- The sheet `false` restricted to the countable ordinals, an open embedding of `ω₁`. -/
def embed : OmegaOne → OmegaOnePlusOneDoubledEndpoint :=
  fun x ↦ mk (x : OnePoint OmegaOne) false

theorem isOpenEmbedding_embed : IsOpenEmbedding embed :=
  (isOpenEmbedding_chart false).comp OnePoint.isOpenEmbedding_coe

/-- `[0, ω₁]` with its endpoint doubled is T₁. -/
theorem t1Space : T1Space OmegaOnePlusOneDoubledEndpoint :=
  inferInstance

/-- `[0, ω₁]` with its endpoint doubled is compact. -/
theorem compactSpace : CompactSpace OmegaOnePlusOneDoubledEndpoint :=
  WithOrigins.compactSpace

/-- `[0, ω₁]` with its endpoint doubled is scattered: the projection to `[0, ω₁]` is continuous with
fibres of at most two points. -/
theorem scatteredSpace : ScatteredSpace OmegaOnePlusOneDoubledEndpoint := by
  have := OmegaOne.scatteredSpace
  refine scatteredSpace_of_continuous_of_finite_preimage continuous_proj fun y ↦ ?_
  refine (finite_range fun i : Bool ↦ (mk y i : OmegaOnePlusOneDoubledEndpoint)).subset ?_
  intro q hq
  obtain ⟨x, i, rfl⟩ := exists_mk q
  simp only [mem_preimage, proj_mk, mem_singleton_iff] at hq
  exact ⟨i, by rw [hq]⟩

/-- `[0, ω₁]` with its endpoint doubled is sequentially compact. -/
theorem seqCompactSpace : SeqCompactSpace OmegaOnePlusOneDoubledEndpoint :=
  have := seqCompactSpace_onePoint_of_firstCountableTopology (X := OmegaOne)
  WithOrigins.seqCompactSpace

/-- `[0, ω₁]` with its endpoint doubled does not satisfy the countable chain condition: it contains
`ω₁` as an open subspace. -/
theorem not_countableChainCondition :
    ¬∀ S : Set (Set OmegaOnePlusOneDoubledEndpoint), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) →
      S.PairwiseDisjoint id → S.Countable :=
  fun h ↦ OmegaOne.not_countableChainCondition (ccc_of_isOpenEmbedding isOpenEmbedding_embed h)

/-- `[0, ω₁]` with its endpoint doubled is not sequential: the countable ordinals form a
sequentially closed set that is not closed. -/
theorem not_sequentialSpace : ¬SequentialSpace OmegaOnePlusOneDoubledEndpoint := by
  intro _
  have hS : IsSeqClosed (proj ⁻¹' range ((↑) : OmegaOne → OnePoint OmegaOne) :
      Set OmegaOnePlusOneDoubledEndpoint) :=
    OmegaOnePlusOne.isSeqClosed_range_coe.preimage continuous_proj.seqContinuous
  have hc : IsClosed (range ((↑) : OmegaOne → OnePoint OmegaOne)) := by
    have := hS.isClosed.preimage (continuous_chart (p := (∞ : OnePoint OmegaOne)) false)
    simpa [preimage_preimage] using this
  have h : (∞ : OnePoint OmegaOne) ∈ range ((↑) : OmegaOne → OnePoint OmegaOne) := by
    rw [← hc.closure_eq, OnePoint.denseRange_coe.closure_range]
    trivial
  obtain ⟨x, hx⟩ := h
  exact OnePoint.coe_ne_infty x hx

/-- The closure of every neighbourhood of either top point is a neighbourhood of the other. -/
theorem closure_mem_nhds_top (i j : Bool) :
    ∀ U ∈ 𝓝 (origin i : OmegaOnePlusOneDoubledEndpoint), closure U ∈ 𝓝 (origin j) :=
  closure_mem_nhds_origin i j

/-- `[0, ω₁]` with its endpoint doubled is not semiregular. -/
theorem not_semiregularSpace : ¬SemiregularSpace OmegaOnePlusOneDoubledEndpoint :=
  not_semiregularSpace_of_closure_mem_nhds_of_ne (closure_mem_nhds_top false true)
    (origin_injective.ne (by decide))

/-- The successors of the countable ordinals of a given parity are unbounded. -/
theorem exists_succ_ge (b : OmegaOne) (r : Ordinal) (hr : r = 0 ∨ r = 1) :
    ∃ a, OmegaOne.toOrd a % 2 = r ∧ b ≤ succ a := by
  rcases Ordinal.mod_two_eq_zero_or_one (OmegaOne.toOrd b) with h | h <;>
    rcases hr with rfl | rfl
  · exact ⟨b, h, le_succ b⟩
  · refine ⟨succ b, ?_, (le_succ b).trans (le_succ _)⟩
    rw [OmegaOne.toOrd_succ, Ordinal.add_one_mod_two, h, zero_add]
    exact Ordinal.mod_eq_of_lt (by norm_num)
  · refine ⟨succ b, ?_, (le_succ b).trans (le_succ _)⟩
    rw [OmegaOne.toOrd_succ, Ordinal.add_one_mod_two, h, one_add_one_eq_two]
    exact Ordinal.mod_self 2
  · exact ⟨b, h, le_succ b⟩

/-- A successor ordinal is an isolated point of `ω₁`. -/
theorem isOpen_singleton_succ (a : OmegaOne) : IsOpen ({succ a} : Set OmegaOne) := by
  have : ({succ a} : Set OmegaOne) = Ioi a ∩ Iic (succ a) := by
    ext x
    simp only [mem_singleton_iff, mem_inter_iff, mem_Ioi, mem_Iic, ← Order.succ_le_iff]
    exact ⟨fun hx ↦ ⟨hx.ge, hx.le⟩, fun hx ↦ le_antisymm hx.2 hx.1⟩
  rw [this]
  exact isOpen_Ioi.inter (OmegaOne.isOpen_Iic _)

/-- The successors of the countable ordinals of parity `r`. -/
def succOfParity (r : Ordinal) : Set OmegaOne :=
  {x | ∃ a, OmegaOne.toOrd a % 2 = r ∧ x = succ a}

theorem isOpen_succOfParity (r : Ordinal) : IsOpen (succOfParity r) := by
  have : succOfParity r = ⋃ a ∈ {a : OmegaOne | OmegaOne.toOrd a % 2 = r}, {succ a} := by
    ext x
    simp [succOfParity, eq_comm]
  rw [this]
  exact isOpen_biUnion fun a _ ↦ isOpen_singleton_succ a

/-- Every neighbourhood of the top point `ω₁` contains the image of a tail of `ω₁`. -/
theorem exists_forall_ge_mem {U : Set OmegaOnePlusOneDoubledEndpoint}
    (hU : U ∈ 𝓝 (origin false)) : ∃ b, ∀ x ≥ b, embed x ∈ U := by
  rw [origin, nhds_mk] at hU
  have h : ((↑) : OmegaOne → OnePoint OmegaOne) ⁻¹' (chart false ⁻¹' U) ∈
      coclosedCompact OmegaOne := by
    rw [← OnePoint.comap_coe_nhds_infty]
    exact preimage_mem_comap hU
  obtain ⟨b, hb⟩ := mem_atTop_sets.1 (atTop_le_cocompact (cocompact_le_coclosedCompact h))
  exact ⟨b, fun x hx ↦ hb x hx⟩

/-- `[0, ω₁]` with its endpoint doubled is not extremally disconnected: the successors of even
ordinals and of odd ordinals are disjoint open sets, but the closure of the first contains a
neighbourhood of `ω₁`, which meets the second. -/
theorem not_extremallyDisconnected : ¬ExtremallyDisconnected OmegaOnePlusOneDoubledEndpoint := by
  intro hED
  set A := embed '' succOfParity 0
  set B := embed '' succOfParity 1
  have hA : IsOpen A := isOpenEmbedding_embed.isOpenMap _ (isOpen_succOfParity 0)
  have hB : IsOpen B := isOpenEmbedding_embed.isOpenMap _ (isOpen_succOfParity 1)
  have hAB : Disjoint A B := by
    rw [disjoint_iff_forall_ne]
    rintro _ ⟨x, ⟨a, ha, rfl⟩, rfl⟩ _ ⟨y, ⟨c, hc, rfl⟩, rfl⟩ h
    have hac : a = c := succ_injective (isOpenEmbedding_embed.injective h)
    rw [hac, hc] at ha
    exact zero_ne_one ha.symm
  have hcl : origin false ∈ closure A := by
    refine mem_closure_iff_nhds.2 fun U hU ↦ ?_
    obtain ⟨b, hb⟩ := exists_forall_ge_mem hU
    obtain ⟨a, ha, hba⟩ := exists_succ_ge b 0 (Or.inl rfl)
    exact ⟨_, hb _ hba, succ a, ⟨a, ha, rfl⟩, rfl⟩
  obtain ⟨b, hb⟩ := exists_forall_ge_mem
    ((ExtremallyDisconnected.open_closure A hA).mem_nhds hcl)
  obtain ⟨a, ha, hba⟩ := exists_succ_ge b 1 (Or.inr rfl)
  have hmem : embed (succ a) ∈ closure A ∩ B := ⟨hb _ hba, succ a, ⟨a, ha, rfl⟩, rfl⟩
  exact (hAB.closure_left hB).le_bot hmem

end OmegaOnePlusOneDoubledEndpoint

end TopologyByExample

end

end _Consolidated_004
