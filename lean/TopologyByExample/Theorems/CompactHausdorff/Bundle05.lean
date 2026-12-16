/-
Copyright (c) 2026 David R. MacIver, Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver, Deklan Webster
-/
module

public import Mathlib.Analysis.Real.Cardinality
import Mathlib.Order.CompleteLattice.PiLex
public import Mathlib.Topology.Compactification.OnePoint.Basic
public import Mathlib.Topology.Sequences
public import TopologyByExample.Operators.ConsolidatedPart01
public import TopologyByExample.Spaces.CompactHausdorff.Bundle01
import TopologyByExample.Spaces.CantorSet
public import TopologyByExample.Spaces.CompactHausdorff.Bundle04
public import TopologyByExample.Spaces.CompactHausdorff.Bundle06
public import TopologyByExample.Spaces.OrderAndOrdinal.Bundle08
public import TopologyByExample.Spaces.OrderAndOrdinal.Bundle05
public import TopologyByExample.Spaces.CofiniteAndFilter.Bundle04
public import TopologyByExample.Spaces.SetTheoretic.Bundle02
public import TopologyByExample.Spaces.OrderAndOrdinal.Bundle03
public import TopologyByExample.Spaces.OmegaOne
public import TopologyByExample.Spaces.RealAndMetric.Bundle06
public import TopologyByExample.Spaces.General.Bundle21
import TopologyByExample.Spaces.OrderAndOrdinal.Bundle07
public import TopologyByExample.Theorems.CompactHausdorff.Bundle03
public import TopologyByExample.Theorems.CompactHausdorff.Bundle04
public import TopologyByExample.Theorems.CompactHausdorffClasses
public import TopologyByExample.Theorems.CompactHausdorffCore
public import TopologyByExample.Theorems.CompactHausdorffDyadicTheorems
public import TopologyByExample.Theorems.Compactness
public import TopologyByExample.Theorems.Connectedness.Bundle04
public import TopologyByExample.Theorems.General.Bundle12
public import TopologyByExample.Theorems.General.Bundle13
public import TopologyByExample.Theorems.General.Bundle14
public import TopologyByExample.Theorems.General.Bundle16
public import TopologyByExample.Theorems.General.Bundle18
public import TopologyByExample.Theorems.General.Bundle20
public import TopologyByExample.Theorems.General.Bundle21
public import TopologyByExample.Theorems.OrderAndOrdinal.Bundle05
public import TopologyByExample.Theorems.OrderAndOrdinal.Bundle06
public import TopologyByExample.Theorems.Separation.Bundle03
public import TopologyByExample.Theorems.Separation.Bundle04
public import TopologyByExample.Theorems.SetTheoretic.Bundle03
public import TopologyByExample.Theorems.SetTheoretic.Bundle11

/-!
# `TopologyByExample.Theorems.CompactHausdorff.Bundle05`

Consolidated from 9 module(s) to reduce build overhead.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/
-- Source: TopologyByExample.Theorems.BetaPairs
section _Consolidated_001

/-!
# Obstructions from the Stone–Čech compactification of the naturals

Each restriction is tested on the embedded compactum, so no separation
assumption is needed on the ambient space.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Topology TopologicalSpace Cardinal

namespace TopologyByExample

/-- A one-point compactification retains the infinite cardinal of the discrete part. -/
theorem FortTwoToC.cardinality : #FortTwoToC.Space = 2 ^ 𝔠 := by
  let e : FortTwoToC.Space ≃ Option (Set ℝ) :=
    Equiv.optionCongr (WithTopology.equiv (Set ℝ) ⊥)
  rw [mk_congr e, mk_option, mk_set, mk_real,
    add_one_eq (aleph0_lt_continuum.trans (Cardinal.cantor 𝔠)).le]

namespace ContainsBetaNat

universe u
variable {X : Type u} [TopologicalSpace X] [h : ContainsBetaNat X]

/-- A space containing βℕ has cardinal at least two to the continuum. -/
theorem size : ¬ #X < 2 ^ 𝔠 := by
  obtain ⟨f, hf⟩ := h.out
  have hle : lift.{u} #(Ultrafilter ℕ) ≤ lift.{0} #X :=
    lift_mk_le'.mpr ⟨⟨f, hf.injective⟩⟩
  rw [UltrafilterCardinalities.stoneCech, lift_power, lift_ofNat, lift_continuum,
    lift_uzero] at hle
  exact hle.not_gt

/-- The discrete subspace of size continuum rules out countable spread. -/
theorem not_spread : ¬ CountableSpread X := by
  intro _
  obtain ⟨f, hf⟩ := h.out
  have := countableSpread_of_embedding hf
  obtain ⟨s, hd, hs⟩ := StoneCechNaturals.exists_discreteTopology_continuum_le_mk
  have hc := CountableSpread.out s (isDiscrete_iff_discreteTopology.mpr hd)
  exact aleph0_lt_continuum.not_ge (hs.trans (mk_le_aleph0_iff.mpr hc.to_subtype))

private theorem bad_points : ¬∀ x : Ultrafilter ℕ, IsGδ ({x} : Set (Ultrafilter ℕ)) := by
  intro hp
  have := firstCountable_of_countablyCompact_of_gdeltaPoints hp
  have : ContainsBetaNat (Ultrafilter ℕ) := ⟨id, IsEmbedding.id⟩
  exact containsBetaNat_not_radialSpace (X := Ultrafilter ℕ)
    CompactHausdorff.frechetUrysohn_radial

/-- Singletons cannot all be Gδ. -/
theorem not_points : ¬∀ x : X, IsGδ ({x} : Set X) := by
  obtain ⟨f, hf⟩ := h.out
  exact fun hp ↦ bad_points (gdeltaPoints_of_injective hf.continuous hf.injective hp)

/-- Local countability would make the compactum countable. -/
theorem not_locallyCountable : ¬ LocallyCountableSpace X := by
  intro _
  obtain ⟨f, hf⟩ := h.out
  have hc := SatN.LocallyCountableSpace.countable_of_isCompact (isCompact_range hf.continuous)
  have : Countable (Ultrafilter ℕ) := by
    have ht : Countable (range f) := hc.to_subtype
    exact (Equiv.ofInjective f hf.injective).injective.countable
  exact aleph0_lt_continuum.not_ge ((Cardinal.cantor 𝔠).le.trans (by
    rw [← UltrafilterCardinalities.stoneCech]
    exact mk_le_aleph0_iff.mpr this))

/-- Closed sets cannot all be Gδ. -/
theorem not_gdelta : ¬GDeltaSpace X := by
  intro _
  obtain ⟨f, hf⟩ := h.out
  have := GDeltaSpace.of_isInducing hf.isInducing
  exact bad_points GDeltaSpace.points

/-- A σ-locally finite network on the compact subspace would make closed sets Gδ. -/
theorem not_network : ¬SigmaLocallyFiniteNetwork X := by
  intro _
  obtain ⟨f, hf⟩ := h.out
  have := SigmaLocallyFiniteNetwork.of_isInducing hf.isInducing
  have : GDeltaSpace (Ultrafilter ℕ) := GDeltaSpace.of_network
  exact bad_points GDeltaSpace.points

/-- The Hausdorff subspace would have at most one non-isolated point. -/
theorem not_door : ¬DoorSpace X := by
  intro _
  obtain ⟨f, hf⟩ := h.out
  have := DoorSpace.of_embedding hf
  have hn : ¬DiscreteTopology (Ultrafilter ℕ) :=
    fun _ ↦ bad_points fun _ ↦ (isOpen_discrete _).isGδ
  have := DoorSpace.almostDiscrete hn
  exact StoneCechNaturals.not_scatteredSpace SampleTrivialResolutions.scattered_of_almostDiscrete

/-- Novák's subspace of βℕ is countably compact and noncompact. -/
theorem not_stronglyKC : ¬StronglyKCSpace X := by
  intro _
  obtain ⟨f, hf⟩ := h.out
  have := stronglyKC_of_embedding hf
  let g : NovakSpace.Carrier → Ultrafilter ℕ := Subtype.val
  have hg : IsEmbedding g := IsEmbedding.subtypeVal
  have hc := StronglyKCSpace.out _ (CountablyCompactSpace.isCountablyCompact_univ.image
    hg.continuous)
  exact NovakSpace.not_compactSpace ⟨hg.isCompact_iff.mpr hc.isCompact⟩

end ContainsBetaNat

end TopologyByExample

end

end _Consolidated_001

-- Source: TopologyByExample.Theorems.CollapseParovicenko
section _Consolidated_002

/-!
# Collapsing a nowhere dense P-set preserves the CH remainder

The open complement supplies infinite G-delta interiors, including in sets
meeting the collapsed point. Pullback of clopens bounds the quotient weight.
Together with countable clopen separation these are the exact hypotheses
needed for the existing CH reconstruction theorem.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section
open Set Filter Topology TopologicalSpace Cardinal OnePoint
namespace TopologyByExample

namespace ClopenPatterns

/-- All clopens form a base, so their cardinality bounds the weight. -/
theorem WeightAtMost.of_cardinal_clopens {X : Type} [TopologicalSpace X]
    [ZeroDimensionalSpace X] {κ : Cardinal} (hc : #(Clopens X) ≤ κ) : WeightAtMost X κ := by
  have he : (range fun C : Clopens X ↦ (C : Set X)) = {S : Set X | IsClopen S} := by
    ext S
    exact ⟨fun ⟨C, he⟩ ↦ he ▸ C.isClopen, fun h ↦ ⟨⟨S, h⟩, rfl⟩⟩
  refine ⟨range (fun C : Clopens X ↦ (C : Set X)), ?_, mk_range_le.trans hc⟩
  rw [he]
  exact isTopologicalBasis_isClopen

/-- A continuous surjection onto a zero-dimensional space bounds its weight by source clopens. -/
theorem WeightAtMost.of_continuous_surjective {X Y : Type}
    [TopologicalSpace X] [TopologicalSpace Y] [CompactSpace X] [ZeroDimensionalSpace Y]
    {κ : Cardinal} (hκ : ℵ₀ ≤ κ) (hw : WeightAtMost X κ)
    {f : X → Y} (hf : Continuous f) (hs : Function.Surjective f) : WeightAtMost Y κ := by
  let g : Clopens Y → Clopens X := fun U ↦ ⟨f ⁻¹' (U : Set Y), U.isClopen.preimage hf⟩
  have hg : Function.Injective g := by
    intro U V he
    apply Clopens.ext
    exact hs.preimage_injective (congrArg (fun C : Clopens X ↦ (C : Set X)) he)
  exact WeightAtMost.of_cardinal_clopens
    ((mk_le_of_injective hg).trans (cardinal_clopens_le hκ hw))

end ClopenPatterns
namespace ClosedSetCollapse
open ClopenPatterns

variable {X : Type*} [TopologicalSpace X] [T2Space X]

/-- A nowhere dense exceptional set does not destroy infinite G-delta interiors. -/
theorem infiniteGdeltaInterior {F : Set X} (hF : IsClosed F) (hn : F.Nonempty)
    (hi : interior F = ∅) (hG : InfiniteGdeltaInterior X) :
    InfiniteGdeltaInterior (Space F) := by
  intro S hS hSn
  have hpre : (collapse F ⁻¹' S).Nonempty := by
    obtain ⟨y, hy⟩ := hSn
    obtain ⟨x, rfl⟩ := surjective hn y
    exact ⟨x, hy⟩
  have hinf := hG _ (hS.preimage (continuous hF)) hpre
  have hout : ∃ x ∈ interior (collapse F ⁻¹' S), x ∉ F := by
    by_contra! h
    have he : interior (collapse F ⁻¹' S) ⊆ interior F := by
      simpa only [interior_interior] using interior_mono h
    rw [hi] at he
    exact hinf.nonempty.ne_empty (subset_empty_iff.mp he)
  obtain ⟨x, hx, hxF⟩ := hout
  have hcomp : InfiniteGdeltaInterior ↥(Fᶜ) :=
    InfiniteGdeltaInterior.of_isOpenEmbedding hF.isOpen_compl.isOpenEmbedding_subtypeVal hG
  apply InfiniteGdeltaInterior.interior_of_openEmbedding OnePoint.isOpenEmbedding_coe hcomp hS
  refine ⟨⟨x, hxF⟩, ?_⟩
  have hxs := interior_subset hx
  simpa only [mem_preimage, collapse, dite_eq_right hxF] using hxs

/-- Under CH the quotient of the remainder by a nonempty nowhere dense closed P-set
is again homeomorphic to the remainder, and the collapsed point is a P-point. -/
theorem exists_homeomorph_remainder (hCH : continuum.{0} = aleph 1)
    {F : Set StoneCechRemainder} (hF : IsClosed F) (hn : F.Nonempty)
    (hp : SpecialPoints.IsPSet F) (hi : interior F = ∅) :
    Nonempty (Space F ≃ₜ StoneCechRemainder) ∧ SpecialPoints.IsPPoint (∞ : Space F) := by
  let := locallyCompact_compl hF
  refine ⟨?_, isPPoint_infty hF hn hp⟩
  apply nonempty_homeomorph_of_ch hCH
    (countableSeparation hF hn hp StoneCechRemainder.countableSeparation)
    (infiniteGdeltaInterior hF hn hi StoneCechRemainder.infiniteGdeltaInterior)
    StoneCechRemainder.countableSeparation StoneCechRemainder.infiniteGdeltaInterior
    _ StoneCechRemainder.weightAtMost_continuum
  exact WeightAtMost.of_continuous_surjective aleph0_le_continuum
    StoneCechRemainder.weightAtMost_continuum (continuous hF) (surjective hn)

end ClosedSetCollapse
end TopologyByExample

end

end _Consolidated_002

-- Source: TopologyByExample.Theorems.CompactHausdorffBatch3Harvest
section _Consolidated_003

/-!
# Compact Hausdorff study Batch 3 harvest

This file settles four targets for the Compact Hausdorff study:

1. **Todorčević's strong S-space and its one-point compactification under `𝔟 = ℵ₁`:**
   hereditary separability, cardinality `≤ 𝔠`, and weight `≤ 𝔠` for `TodorcevicStrongSSpace`,
   together with `FrechetUrysohnSpace`, `¬FirstCountableTopology`, `HereditarilySeparableSpace`,
   cardinality `≤ 𝔠`, and weight `≤ 𝔠` for `OnePoint TodorcevicStrongSSpace`.
2. **The Franklin–Rajagopalan space and its one-point compactification (in ZFC):**
   cardinality `≤ 𝔠`, weight `≤ 𝔠`, and `¬HereditarilySeparableSpace` for `FranklinRajagopalan`,
   together with `¬CountablyTightSpace` and `¬RadialSpace` (plus cardinality, weight, and
   non-hereditary separability) for `OnePoint FranklinRajagopalan`.
3. **Todorčević's ZFC Corson non-Eberlein compactum (`TodorcevicCorsonCompact.Space`):**
   `HereditarilyParacompactSpace` and `CompletelyNormalSpace`, completing its entire profile.
4. **The one-point compactification of the rational sequence topology:**
   `FrechetUrysohnSpace` (hence `SequentialSpace`, `CountablyTightSpace`, `RadialSpace`) and
   `¬HereditarilySeparableSpace` (plus cardinality and weight `≤ 𝔠`) for
   `OnePoint RationalSequence`, completing its profile.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Cardinal Function OnePoint
open scoped TopologyByExample

namespace TopologyByExample

/-! ### Helper lemmas -/

/-- Cardinality of `OnePoint X` is at most `𝔠` whenever `#X ≤ 𝔠`. -/
private theorem cardinal_onePoint_le_continuum {X : Type} (hX : #X ≤ 𝔠) :
    #(OnePoint X) ≤ 𝔠 := by
  have heq : #(OnePoint X) = #X + 1 := by
    change #(Option X) = #X + 1
    exact Cardinal.mk_option
  rw [heq]
  exact (add_le_add hX (one_le_aleph0.trans Cardinal.aleph0_lt_continuum.le)).trans
    (Cardinal.add_eq_self Cardinal.aleph0_lt_continuum.le).le

/-- Hereditary separability passes to the one-point compactification. -/
private theorem hereditarilySeparableSpace_onePoint {X : Type*} [TopologicalSpace X]
    [hX : HereditarilySeparableSpace X] : HereditarilySeparableSpace (OnePoint X) := ⟨fun S ↦ by
  let T : Set X := ((↑) : X → OnePoint X) ⁻¹' S
  have : SeparableSpace T := hX.out T
  obtain ⟨D, hDc, hDd⟩ := exists_countable_dense T
  let E₀ : Set S := {s : S | ∃ d ∈ D, s.val = (d.val : OnePoint X)}
  have hE₀c : E₀.Countable := by
    refine (hDc.image fun d : T ↦ (⟨(d.val : OnePoint X), d.property⟩ : S)).mono ?_
    rintro s ⟨d, hd, hs⟩
    exact ⟨d, hd, Subtype.ext hs.symm⟩
  let E : Set S := E₀ ∪ {s : S | s.val = ∞}
  have hinf_sub : ({s : S | s.val = ∞} : Set S).Subsingleton := fun a ha b hb ↦
    Subtype.ext (ha.trans hb.symm)
  refine ⟨⟨E, hE₀c.union hinf_sub.countable, dense_iff_inter_open.2 fun U hUo ⟨s, hsU⟩ ↦ ?_⟩⟩
  cases hs : s.val with
  | infty => exact ⟨s, hsU, Or.inr hs⟩
  | coe x =>
    rw [isOpen_induced_iff] at hUo
    obtain ⟨V, hVo, rfl⟩ := hUo
    have hxV : x ∈ ((↑) : X → OnePoint X) ⁻¹' V := by
      change (x : OnePoint X) ∈ V
      rw [← hs]
      exact hsU
    have hxT : x ∈ T := by
      change (x : OnePoint X) ∈ S
      rw [← hs]
      exact s.property
    let W : Set T := Subtype.val ⁻¹' (((↑) : X → OnePoint X) ⁻¹' V)
    have hWo : IsOpen W :=
      (hVo.preimage OnePoint.continuous_coe).preimage continuous_subtypeVal
    obtain ⟨d, hdW, hdD⟩ := hDd.inter_open_nonempty W hWo ⟨⟨x, hxT⟩, hxV⟩
    exact ⟨⟨(d.val : OnePoint X), d.property⟩, hdW, Or.inl ⟨d, hdD, rfl⟩⟩⟩

/-- In a `OnePoint X` space, if `X` is first countable, then any set with `(y : OnePoint X)` in its
closure contains a sequence converging to `(y : OnePoint X)`. -/
private theorem exists_seq_tendsto_coe_of_firstCountable {X : Type*} [TopologicalSpace X]
    [FirstCountableTopology X] {A : Set (OnePoint X)} {y : X}
    (hy : (y : OnePoint X) ∈ closure A) :
    ∃ u : ℕ → OnePoint X, (∀ n, u n ∈ A) ∧ Tendsto u atTop (𝓝 (y : OnePoint X)) := by
  have : (𝓝 (y : OnePoint X)).IsCountablyGenerated := by
    rw [OnePoint.nhds_coe_eq]
    infer_instance
  obtain ⟨B, hB⟩ := (𝓝 (y : OnePoint X)).exists_antitone_basis
  have hex : ∀ n : ℕ, ∃ a ∈ A, a ∈ B n := fun n ↦
    let ⟨a, haB, haA⟩ := mem_closure_iff_nhds.1 hy (B n) (hB.mem n); ⟨a, haA, haB⟩
  choose u huA huB using hex
  exact ⟨u, huA, hB.toHasBasis.tendsto_right_iff.2 fun n _ ↦
    eventually_atTop.2 ⟨n, fun m hm ↦ hB.antitone hm (huB m)⟩⟩

/-! ### Target 1: `TodorcevicStrongSSpace` and `OnePoint TodorcevicStrongSSpace` -/

/-- Under `𝔟 = ℵ₁`, Todorčević's strong S-space is hereditarily separable. -/
theorem todorcevicStrongS_hereditarilySeparable
    (hb : CardinalCharacteristics.boundingNumber = aleph 1) :
    HereditarilySeparableSpace TodorcevicStrongSSpace :=
  ⟨TodorcevicStrongSSpace.separableSpace_subtype hb⟩

/-- Todorčević's strong S-space has cardinality at most `𝔠`. -/
theorem todorcevicStrongS_cardinalityAtMostContinuum :
    #TodorcevicStrongSSpace ≤ 𝔠 := by
  rw [TodorcevicStrongSSpace.cardinality]
  exact TodorcevicStrongS.boundingNumber_bounds.1.trans TodorcevicStrongS.boundingNumber_bounds.2

/-- Under `𝔟 = ℵ₁`, Todorčević's strong S-space has weight at most `𝔠`. -/
theorem todorcevicStrongS_weightAtMostContinuum
    (hb : CardinalCharacteristics.boundingNumber = aleph 1) :
    WeightAtMostContinuum TodorcevicStrongSSpace := by
  let _ : SeparableSpace TodorcevicStrongSSpace := TodorcevicStrongSSpace.separableSpace hb
  let _ : T2Space TodorcevicStrongSSpace := TodorcevicStrongSSpace.t2Space hb
  let _ : LocallyCompactSpace TodorcevicStrongSSpace :=
    TodorcevicStrongSSpace.locallyCompactSpace hb
  let _ : RegularSpace TodorcevicStrongSSpace := inferInstance
  exact CompactHausdorff.separable_regular_weightAtMostContinuum

/-- The one-point compactification of Todorčević's strong S-space. -/
abbrev OnePointTodorcevicStrongS : Type := OnePoint TodorcevicStrongSSpace

/-- Under `𝔟 = ℵ₁`, `OnePoint TodorcevicStrongSSpace` is hereditarily separable. -/
theorem onePoint_todorcevicStrongS_hereditarilySeparable
    (hb : CardinalCharacteristics.boundingNumber = aleph 1) :
    HereditarilySeparableSpace (OnePoint TodorcevicStrongSSpace) := by
  let _ : HereditarilySeparableSpace TodorcevicStrongSSpace :=
    todorcevicStrongS_hereditarilySeparable hb
  exact hereditarilySeparableSpace_onePoint

/-- `OnePoint TodorcevicStrongSSpace` has cardinality at most `𝔠`. -/
theorem onePoint_todorcevicStrongS_cardinalityAtMostContinuum :
    #(OnePoint TodorcevicStrongSSpace) ≤ 𝔠 :=
  cardinal_onePoint_le_continuum todorcevicStrongS_cardinalityAtMostContinuum

/-- Under `𝔟 = ℵ₁`, `OnePoint TodorcevicStrongSSpace` has weight at most `𝔠`. -/
theorem onePoint_todorcevicStrongS_weightAtMostContinuum
    (hb : CardinalCharacteristics.boundingNumber = aleph 1) :
    WeightAtMostContinuum (OnePoint TodorcevicStrongSSpace) := by
  let _ : T2Space TodorcevicStrongSSpace := TodorcevicStrongSSpace.t2Space hb
  let _ : LocallyCompactSpace TodorcevicStrongSSpace :=
    TodorcevicStrongSSpace.locallyCompactSpace hb
  exact CompactHausdorff.compact_t2_cardinalityAtMostContinuum_weight
    onePoint_todorcevicStrongS_cardinalityAtMostContinuum

/-- Helper for `onePoint_todorcevicStrongS_frechetUrysohn`: if `B ⊆ X` is coordinatewise bounded
by `g : ℕ → ℕ`, then `closure B` is bounded in `OmegaOne` and hence countable. -/
private theorem todorcevicStrongS_closure_countable_of_coord_bounded
    (hb : CardinalCharacteristics.boundingNumber = aleph 1)
    {B : Set TodorcevicStrongSSpace} {g : ℕ → ℕ}
    (hg : ∀ k : ℕ, ∀ a ∈ B, TodorcevicStrongS.chosenScale a k ≤ g k) :
    (closure B).Countable := by
  let f := TodorcevicStrongS.chosenScale
  have hspec := TodorcevicStrongS.chosenScale_spec hb
  have hcl_bd : ∀ x ∈ closure B, ∀ k : ℕ, f x k ≤ g k := by
    intro x hx k
    have hcont : Continuous (fun y : TodorcevicStrongSSpace ↦ f y k) :=
      (continuous_apply k).comp (TodorcevicStrongS.Space.continuous_code f f)
    have hclosed : IsClosed {y : TodorcevicStrongSSpace | f y k ≤ g k} :=
      (isClosed_discrete {m : ℕ | m ≤ g k}).preimage hcont
    exact closure_minimal (fun a ha ↦ hg k a ha) hclosed hx
  have hexβ : ∃ β : OmegaOne, ¬ (f β ≤ᶠ[atTop] g) := by
    by_contra hall
    push Not at hall
    exact hspec.2.2 ⟨g, fun h hh ↦ let ⟨β, hβ⟩ := hh; hβ ▸ hall β⟩
  obtain ⟨β, hβ⟩ := hexβ
  have hfreq : ∃ᶠ n in atTop, g n < f β n :=
    (Filter.not_eventually.1 hβ).mono fun n hn ↦ lt_of_not_ge hn
  let clB : Set TodorcevicStrongSSpace := closure B
  have hsub : ∀ α : OmegaOne, α ∈ clB → α ∈ Iic β := by
    intro α hα
    by_contra hgt
    have hβα : β < α := lt_of_not_ge hgt
    have hinc : ∀ᶠ n in atTop, f β n < f α n := hspec.2.1 β α hβα
    obtain ⟨n, hgn, hβαn⟩ := (hfreq.and_eventually hinc).exists
    exact not_lt_of_ge (hcl_bd α hα n) (lt_trans hgn hβαn)
  exact (OmegaOne.countable_Iic β).mono hsub

/-- Under `𝔟 = ℵ₁`, `OnePoint TodorcevicStrongSSpace` is Fréchet–Urysohn. -/
theorem onePoint_todorcevicStrongS_frechetUrysohn
    (hb : CardinalCharacteristics.boundingNumber = aleph 1) :
    FrechetUrysohnSpace (OnePoint TodorcevicStrongSSpace) := by
  classical
  let X := TodorcevicStrongSSpace
  let f := TodorcevicStrongS.chosenScale
  let _ : T2Space X := TodorcevicStrongSSpace.t2Space hb
  let _ : LocallyCompactSpace X := TodorcevicStrongSSpace.locallyCompactSpace hb
  let _ : FirstCountableTopology X := TodorcevicStrongSSpace.firstCountableTopology
  refine ⟨fun A x hx ↦ ?_⟩
  cases x with
  | coe y => exact exists_seq_tendsto_coe_of_firstCountable hx
  | infty =>
    by_cases hinfA : (∞ : OnePoint X) ∈ A
    · exact ⟨fun _ ↦ ∞, fun _ ↦ hinfA, tendsto_const_nhds⟩
    let B : Set X := ((↑) : X → OnePoint X) ⁻¹' A
    have hB_not_compact : ∀ K : Set X, IsClosed K → IsCompact K → ∃ a ∈ B, a ∉ K := by
      intro K hKc hKk
      have hnhd : ((↑) '' Kᶜ ∪ {∞} : Set (OnePoint X)) ∈ 𝓝 ∞ :=
        OnePoint.hasBasis_nhds_infty.mem_of_mem ⟨hKc, hKk⟩
      obtain ⟨z, hz1, hz2⟩ := mem_closure_iff_nhds.1 hx _ hnhd
      rcases hz1 with ⟨a, haK, rfl⟩ | rfl
      · exact ⟨a, hz2, haK⟩
      · exact False.elim (hinfA hz2)
    by_cases hunb : ∃ k : ℕ, ∀ m : ℕ, ∃ a ∈ B, m ≤ f a k
    · obtain ⟨k, hk⟩ := hunb
      choose a haB ham using hk
      refine ⟨fun n ↦ (a n : OnePoint X), haB,
        OnePoint.hasBasis_nhds_infty.tendsto_right_iff.2 fun K hK ↦ ?_⟩
      have hcont : Continuous (fun y : X ↦ f y k) :=
        (continuous_apply k).comp (TodorcevicStrongS.Space.continuous_code f f)
      have hfin : ((fun y : X ↦ f y k) '' K).Finite :=
        (hK.2.image hcont).finite_of_discrete
      obtain ⟨M, hM⟩ := hfin.bddAbove
      filter_upwards [eventually_ge_atTop (M + 1)] with n hn
      refine Or.inl ⟨a n, fun haK ↦ ?_, rfl⟩
      have hle : f (a n) k ≤ M := hM ⟨a n, haK, rfl⟩
      have hge : n ≤ f (a n) k := ham n
      omega
    · push Not at hunb
      choose g hg using hunb
      have hcl_cnt : (closure B).Countable :=
        todorcevicStrongS_closure_countable_of_coord_bounded hb
          (fun k a ha ↦ (hg k a ha).le)
      have hBne : B.Nonempty := by
        obtain ⟨a, haB, _⟩ := hB_not_compact ∅ isClosed_empty isCompact_empty
        exact ⟨a, haB⟩
      have hcl_ne : (closure B).Nonempty := hBne.mono subset_closure
      have : Countable (closure B) := hcl_cnt.to_subtype
      have : Nonempty (closure B) := hcl_ne.to_subtype
      obtain ⟨e, he⟩ := exists_surjective_nat (closure B)
      have hbasis := (TodorcevicStrongS.compact_clopen_basis hb).2
      let U : ℕ → Set X := fun k ↦ TodorcevicStrongS.Space.basic f f (e k).val 0
      have hUo : ∀ k, IsOpen (U k) := fun k ↦ (hbasis (e k).val 0).2.2.isOpen
      have hUk : ∀ k, IsCompact (U k) := fun k ↦ (hbasis (e k).val 0).2.1
      have hUmem : ∀ k, (e k).val ∈ U k := fun k ↦
        TodorcevicStrongS.self_mem_basicSet f f (e k).val 0
      let K : ℕ → Set X := fun n ↦ ⋃ k ≤ n, U k
      have hKk : ∀ n, IsCompact (K n) := fun n ↦
        (finite_le_nat n).isCompact_biUnion fun k _ ↦ hUk k
      have hpick : ∀ n : ℕ, ∃ a ∈ B, a ∉ K n := fun n ↦
        hB_not_compact (K n) (hKk n).isClosed (hKk n)
      choose a haB haK using hpick
      refine ⟨fun n ↦ (a n : OnePoint X), haB,
        OnePoint.hasBasis_nhds_infty.tendsto_right_iff.2 fun L hL ↦ ?_⟩
      have hLcl : IsCompact (L ∩ closure B) := hL.2.inter_right isClosed_closure
      have hcov : L ∩ closure B ⊆ ⋃ k : ℕ, U k := fun y hy ↦ by
        obtain ⟨k, hk⟩ := he ⟨y, hy.2⟩
        have hval : (e k).val = y := congrArg Subtype.val hk
        exact mem_iUnion.2 ⟨k, hval ▸ hUmem k⟩
      obtain ⟨F, hF⟩ := hLcl.elim_finite_subcover U hUo hcov
      let N : ℕ := F.sup id
      filter_upwards [eventually_ge_atTop N] with n hn
      refine Or.inl ⟨a n, fun haL ↦ haK n ?_, rfl⟩
      obtain ⟨k, hkF, hak⟩ := mem_iUnion₂.1 (hF ⟨haL, subset_closure (haB n)⟩)
      have hkN : k ≤ N := Finset.le_sup (f := id) hkF
      exact mem_iUnion₂.2 ⟨k, hkN.trans hn, hak⟩

/-- Under `𝔟 = ℵ₁`, `OnePoint TodorcevicStrongSSpace` is not first countable. -/
theorem onePoint_todorcevicStrongS_not_firstCountable
    (hb : CardinalCharacteristics.boundingNumber = aleph 1) :
    ¬FirstCountableTopology (OnePoint TodorcevicStrongSSpace) := by
  intro hfc
  let _ : T2Space TodorcevicStrongSSpace := TodorcevicStrongSSpace.t2Space hb
  have : SigmaCompactSpace TodorcevicStrongSSpace :=
    sigmaCompactSpace_of_isCountablyGenerated_nhds_infty
  exact TodorcevicStrongSSpace.not_lindelofSpace inferInstance

/-! ### Target 2: `FranklinRajagopalan` and `OnePoint FranklinRajagopalan` (ZFC) -/

/-- The Franklin–Rajagopalan space has cardinality at most `𝔠`. -/
theorem franklinRajagopalan_cardinalityAtMostContinuum :
    #FranklinRajagopalan ≤ 𝔠 := by
  change #(ℕ ⊕ FranklinRajagopalan.Index) ≤ 𝔠
  rw [Cardinal.mk_sum, Cardinal.lift_id, Cardinal.lift_id, Cardinal.mk_denumerable,
    mk_toType_towerLength]
  exact (add_le_add Cardinal.aleph0_lt_continuum.le towerNumber_le_continuum).trans
    (Cardinal.add_eq_self Cardinal.aleph0_lt_continuum.le).le

/-- The Franklin–Rajagopalan space has weight at most `𝔠`. -/
theorem franklinRajagopalan_weightAtMostContinuum :
    WeightAtMostContinuum FranklinRajagopalan :=
  CompactHausdorff.separable_regular_weightAtMostContinuum

/-- The Franklin–Rajagopalan space is not hereditarily separable: its closed subspace of indices
has no countable dense subset. -/
theorem franklinRajagopalan_not_hereditarilySeparable :
    ¬HereditarilySeparableSpace FranklinRajagopalan := by
  intro hhs
  let S : Set FranklinRajagopalan := range FranklinRajagopalan.index
  have : SeparableSpace S := hhs.out S
  obtain ⟨D, hDc, hDd⟩ := exists_countable_dense S
  let I : Set FranklinRajagopalan.Index := FranklinRajagopalan.index ⁻¹' (Subtype.val '' D)
  have hIc : I.Countable := (hDc.image _).preimage FranklinRajagopalan.index_injective
  obtain ⟨α, hα⟩ := exists_forall_lt_of_countable_towerLength hIc
  let β : FranklinRajagopalan.Index := Order.succ α
  have hαβ : α < β := Order.lt_succ α
  let U : Set S := Subtype.val ⁻¹' FranklinRajagopalan.basic α β ∅
  have hUo : IsOpen U := (FranklinRajagopalan.isOpen_basic α β ∅).preimage continuous_subtypeVal
  have hβU : (⟨FranklinRajagopalan.index β, ⟨β, rfl⟩⟩ : S) ∈ U :=
    FranklinRajagopalan.index_mem_basic_self (WithBot.coe_lt_coe.2 hαβ) ∅
  obtain ⟨d, hdU, hdD⟩ := hDd.inter_open_nonempty U hUo ⟨⟨_, ⟨β, rfl⟩⟩, hβU⟩
  obtain ⟨j, hj⟩ := d.property
  have hjI : j ∈ I := ⟨d, hdD, hj.symm⟩
  have hlt : j < α := hα j hjI
  have hmem : FranklinRajagopalan.index j ∈ FranklinRajagopalan.basic α β ∅ := hj ▸ hdU
  have hgt : α < j := WithBot.coe_lt_coe.1 (FranklinRajagopalan.index_mem_basic.1 hmem).1
  exact lt_asymm hlt hgt

/-- The one-point compactification of the Franklin–Rajagopalan space. -/
abbrev CompactFranklinRajagopalan : Type := OnePoint FranklinRajagopalan

/-- `OnePoint FranklinRajagopalan` has cardinality at most `𝔠`. -/
theorem onePoint_franklinRajagopalan_cardinalityAtMostContinuum :
    #(OnePoint FranklinRajagopalan) ≤ 𝔠 :=
  cardinal_onePoint_le_continuum franklinRajagopalan_cardinalityAtMostContinuum

/-- `OnePoint FranklinRajagopalan` has weight at most `𝔠`. -/
theorem onePoint_franklinRajagopalan_weightAtMostContinuum :
    WeightAtMostContinuum (OnePoint FranklinRajagopalan) :=
  CompactHausdorff.compact_t2_cardinalityAtMostContinuum_weight
    onePoint_franklinRajagopalan_cardinalityAtMostContinuum

/-- `OnePoint FranklinRajagopalan` is not hereditarily separable. -/
theorem onePoint_franklinRajagopalan_not_hereditarilySeparable :
    ¬HereditarilySeparableSpace (OnePoint FranklinRajagopalan) := by
  intro hhs
  apply franklinRajagopalan_not_hereditarilySeparable
  refine ⟨fun S ↦ ?_⟩
  let T : Set (OnePoint FranklinRajagopalan) := ((↑) : FranklinRajagopalan → _) '' S
  have : SeparableSpace T := hhs.out T
  obtain ⟨D, hDc, hDd⟩ := exists_countable_dense T
  let ι : S → T := fun s ↦ ⟨(s.val : OnePoint FranklinRajagopalan), ⟨s.val, s.property, rfl⟩⟩
  have hι_inj : Injective ι := fun a b h ↦
    Subtype.ext (OnePoint.coe_injective (congrArg Subtype.val h))
  refine ⟨⟨ι ⁻¹' D, hDc.preimage hι_inj, dense_iff_inter_open.2 fun U hUo ⟨s, hsU⟩ ↦ ?_⟩⟩
  rw [isOpen_induced_iff] at hUo
  obtain ⟨V, hVo, rfl⟩ := hUo
  let W : Set T := Subtype.val ⁻¹' (((↑) : FranklinRajagopalan → _) '' V)
  have hWo : IsOpen W :=
    (OnePoint.isOpenEmbedding_coe.isOpenMap V hVo).preimage continuous_subtypeVal
  have hsW : ι s ∈ W := ⟨s.val, hsU, rfl⟩
  obtain ⟨d, hdW, hdD⟩ := hDd.inter_open_nonempty W hWo ⟨ι s, hsW⟩
  obtain ⟨x, hxS, hxEq⟩ := d.property
  have hxV : x ∈ V := by
    obtain ⟨y, hyV, hyEq⟩ := hdW
    exact (OnePoint.coe_injective (hxEq.trans hyEq.symm)) ▸ hyV
  refine ⟨⟨x, hxS⟩, hxV, ?_⟩
  have hιd : ι ⟨x, hxS⟩ = d := Subtype.ext hxEq
  simpa only [mem_preimage, hιd] using hdD

/-- `OnePoint FranklinRajagopalan` does not have countable tightness: `∞` lies in the closure of
the indices, yet every countable set of indices has compact closure in `FranklinRajagopalan`. -/
theorem onePoint_franklinRajagopalan_not_countableTightness :
    ¬CountablyTightSpace (OnePoint FranklinRajagopalan) := by
  intro hct
  let coeIdx : FranklinRajagopalan.Index → OnePoint FranklinRajagopalan :=
    fun i ↦ (FranklinRajagopalan.index i : OnePoint FranklinRajagopalan)
  have hcoeIdx_inj : Injective coeIdx :=
    OnePoint.coe_injective.comp FranklinRajagopalan.index_injective
  let A : Set (OnePoint FranklinRajagopalan) := range coeIdx
  have hinfA : (∞ : OnePoint FranklinRajagopalan) ∈ closure A := by
    rw [mem_closure_iff_nhds_basis OnePoint.hasBasis_nhds_infty]
    intro K hK
    obtain ⟨α, hα⟩ := FranklinRajagopalan.exists_forall_le_of_isCompact hK.2
    let β := Order.succ α
    refine ⟨coeIdx β, ⟨β, rfl⟩, Or.inl ⟨FranklinRajagopalan.index β, fun hmem ↦ ?_, rfl⟩⟩
    exact (Order.lt_succ α).not_ge (hα β hmem)
  obtain ⟨C, hCA, hCc, hinfC⟩ := hct.out A ∞ hinfA
  let S : Set FranklinRajagopalan.Index := coeIdx ⁻¹' C
  have hSc : S.Countable := hCc.preimage hcoeIdx_inj
  let K : Set FranklinRajagopalan := closure (FranklinRajagopalan.index '' S)
  have hKk : IsCompact K := FranklinRajagopalan.isCompact_closure_image_index hSc
  have hnhd : ((↑) '' Kᶜ ∪ {∞} : Set (OnePoint FranklinRajagopalan)) ∈ 𝓝 ∞ :=
    OnePoint.hasBasis_nhds_infty.mem_of_mem ⟨isClosed_closure, hKk⟩
  obtain ⟨z, hz1, hzC⟩ := mem_closure_iff_nhds.1 hinfC _ hnhd
  obtain ⟨i, rfl⟩ := hCA hzC
  rcases hz1 with ⟨x, hxK, hx⟩ | hinf
  · have hxi : x = FranklinRajagopalan.index i := OnePoint.coe_injective hx
    exact hxK (hxi ▸ subset_closure ⟨i, hzC, rfl⟩)
  · exact OnePoint.coe_ne_infty _ hinf

/-- Every countable nonempty linear order with no greatest element admits a cofinal strictly
increasing sequence `ℕ → I`. -/
private theorem exists_strictMono_cofinal_of_countable_noMax {I : Type*} [Nonempty I]
    [LinearOrder I] [Countable I] (hnoMax : ∀ i : I, ∃ j : I, i < j) :
    ∃ φ : ℕ → I, StrictMono φ ∧ ∀ i : I, ∃ n : ℕ, i ≤ φ n := by
  classical
  obtain ⟨e, he⟩ := exists_surjective_nat I
  let φ : ℕ → I := Nat.rec (e 0) fun n prev ↦
    Classical.choose (hnoMax (max prev (e (n + 1))))
  have hstep : ∀ n : ℕ, max (φ n) (e (n + 1)) < φ (n + 1) := fun n ↦
    Classical.choose_spec (hnoMax (max (φ n) (e (n + 1))))
  refine ⟨φ, strictMono_nat_of_lt_succ fun n ↦ (le_max_left _ _).trans_lt (hstep n), fun i ↦ ?_⟩
  obtain ⟨n, rfl⟩ := he i
  cases n with
  | zero => exact ⟨0, le_rfl⟩
  | succ k => exact ⟨k + 1, ((le_max_right _ _).trans_lt (hstep k)).le⟩

/-- `OnePoint FranklinRajagopalan` is not radial: `∞` lies in the closure of the countable set `ℕ`,
so a radial witness would yield a sequence in `FranklinRajagopalan` converging to `∞`, contradicting
sequential compactness of `FranklinRajagopalan`. -/
theorem onePoint_franklinRajagopalan_not_radial :
    ¬RadialSpace (OnePoint FranklinRajagopalan) := by
  intro hrad
  let A : Set (OnePoint FranklinRajagopalan) :=
    ((↑) : FranklinRajagopalan → _) '' range FranklinRajagopalan.nat
  have hinfA : (∞ : OnePoint FranklinRajagopalan) ∈ closure A := by
    rw [mem_closure_iff_nhds_basis OnePoint.hasBasis_nhds_infty]
    intro K hK
    have hKne : Kᶜ.Nonempty := by
      by_contra hempty
      rw [not_nonempty_iff_eq_empty, compl_empty_iff] at hempty
      exact FranklinRajagopalan.not_compactSpace (isCompact_univ_iff.1 (hempty ▸ hK.2))
    obtain ⟨x, hxKc, n, rfl⟩ :=
      FranklinRajagopalan.dense_range_nat.inter_open_nonempty Kᶜ hK.1.isOpen_compl hKne
    exact ⟨(FranklinRajagopalan.nat n : OnePoint FranklinRajagopalan),
      ⟨_, ⟨n, rfl⟩, rfl⟩, Or.inl ⟨FranklinRajagopalan.nat n, hxKc, rfl⟩⟩
  obtain ⟨S, hSne, hSlin, _, hSA, htend⟩ := hrad.out A ∞ hinfA
  have hAc : A.Countable := (countable_range _).image _
  have : Countable S := (hAc.mono hSA).to_subtype
  have hnoMax : ∀ s : S, ∃ t : S, s < t := by
    intro s
    by_contra h
    push Not at h
    have hs_top : ∀ t : S, t ≤ s := h
    have hinf_eq : s.val = ∞ := by
      by_contra hne
      obtain ⟨U, V, hUo, hVo, hsU, hinfV, hUV⟩ := t2_separation hne
      obtain ⟨s₀, hs₀⟩ := mem_atTop_sets.1 ((tendsto_nhds.1 htend) V hVo hinfV)
      exact (disjoint_left.1 hUV) hsU (hs₀ s (hs_top s₀))
    obtain ⟨x, _, hx⟩ := hSA s.property
    exact OnePoint.coe_ne_infty x (hx.trans hinf_eq)
  obtain ⟨φ, hφ_mono, hφ_cof⟩ := exists_strictMono_cofinal_of_countable_noMax hnoMax
  have hφ_tend : Tendsto (fun n ↦ (φ n).val) atTop (𝓝 ∞) := by
    rw [tendsto_nhds]
    intro U hUo hinfU
    obtain ⟨s₀, hs₀⟩ := mem_atTop_sets.1 ((tendsto_nhds.1 htend) U hUo hinfU)
    obtain ⟨N, hN⟩ := hφ_cof s₀
    exact eventually_atTop.2 ⟨N, fun n hn ↦ hs₀ (φ n) (hN.trans (hφ_mono.monotone hn))⟩
  have hpre : ∀ n : ℕ, ∃ x : FranklinRajagopalan, (x : OnePoint FranklinRajagopalan) = (φ n).val :=
    fun n ↦ let ⟨x, _, hx⟩ := hSA (φ n).property; ⟨x, hx⟩
  choose u hu using hpre
  obtain ⟨y, -, ψ, hψ, hy⟩ :=
    (SeqCompactSpace.isSeqCompact_univ (X := FranklinRajagopalan)) (fun n ↦ mem_univ (u n))
  have h1 : Tendsto (fun k ↦ (u (ψ k) : OnePoint FranklinRajagopalan)) atTop (𝓝 (y : OnePoint _)) :=
    (OnePoint.continuous_coe.tendsto y).comp hy
  have h2 : Tendsto (fun k ↦ (u (ψ k) : OnePoint FranklinRajagopalan)) atTop (𝓝 ∞) := by
    have hcomp := hφ_tend.comp hψ.tendsto_atTop
    exact hcomp.congr fun k ↦ (hu (ψ k)).symm
  exact OnePoint.coe_ne_infty y (tendsto_nhds_unique h1 h2)

/-! ### Target 3: `TodorcevicCorsonCompact.Space` is hereditarily paracompact and T₅ -/

namespace TodorcevicCorsonCompactHereditary

open TodorcevicCorsonCompact

/-- Every space whose open subspaces are paracompact is hereditarily paracompact (Dieudonné). -/
private theorem hereditarilyParacompact_of_open_paracompact {X : Type*} [TopologicalSpace X]
    (hopen : ∀ W : Set X, IsOpen W → ParacompactSpace W) :
    HereditarilyParacompactSpace X := ⟨fun S ↦ by
  classical
  refine paracompactSpace_iff_sets.2 fun U hUo hU ↦ ?_
  have hexV : ∀ u : U, ∃ V : Set X, IsOpen V ∧ Subtype.val ⁻¹' V = u.val := fun u ↦
    isOpen_induced_iff.1 (hUo u.val u.property)
  choose V hVo hVpre using hexV
  let W : Set X := ⋃ u : U, V u
  have hWo : IsOpen W := isOpen_iUnion hVo
  have hSW : S ⊆ W := fun x hxS ↦ by
    have hxU : (⟨x, hxS⟩ : S) ∈ ⋃₀ U := hU.symm ▸ mem_univ _
    obtain ⟨u, huU, hxu⟩ := mem_sUnion.1 hxU
    refine mem_iUnion.2 ⟨⟨u, huU⟩, ?_⟩
    have hmem : (⟨x, hxS⟩ : S) ∈ Subtype.val ⁻¹' V ⟨u, huU⟩ := by rwa [hVpre ⟨u, huU⟩]
    exact hmem
  have : ParacompactSpace W := hopen W hWo
  let UW : Set (Set W) := range fun u : U ↦ Subtype.val ⁻¹' V u
  have hUWo : ∀ w ∈ UW, IsOpen w := by
    rintro _ ⟨u, rfl⟩
    exact (hVo u).preimage continuous_subtypeVal
  have hUWcov : ⋃₀ UW = Set.univ := by
    refine eq_univ_of_forall fun w ↦ ?_
    obtain ⟨u, hu⟩ := mem_iUnion.1 w.property
    exact mem_sUnion.2 ⟨Subtype.val ⁻¹' V u, ⟨u, rfl⟩, hu⟩
  obtain ⟨R, hRo, hRcov, hRlf, hRref⟩ := paracompactSpace_iff_sets.1 inferInstance UW hUWo hUWcov
  let incl : S → W := fun s ↦ ⟨s.val, hSW s.property⟩
  have hincl : Continuous incl := continuous_subtypeVal.subtype_mk _
  refine ⟨(fun r : Set W ↦ incl ⁻¹' r) '' R, ?_, ?_, ?_, ?_⟩
  · rintro _ ⟨r, hrR, rfl⟩
    exact (hRo r hrR).preimage hincl
  · refine eq_univ_of_forall fun s ↦ ?_
    have hsW : incl s ∈ ⋃₀ R := hRcov.symm ▸ mem_univ _
    obtain ⟨r, hrR, hsr⟩ := mem_sUnion.1 hsW
    exact mem_sUnion.2 ⟨incl ⁻¹' r, ⟨r, hrR, rfl⟩, hsr⟩
  · rw [locallyFinite_subtype_iff]
    intro s
    obtain ⟨N, hNnhds, hNfin⟩ := (locallyFinite_subtype_iff.1 hRlf) (incl s)
    refine ⟨incl ⁻¹' N, hincl.continuousAt hNnhds, ?_⟩
    refine (hNfin.image (fun r : Set W ↦ incl ⁻¹' r)).subset ?_
    rintro _ ⟨⟨r, hrR, rfl⟩, ⟨t, htr, htN⟩⟩
    exact ⟨r, ⟨hrR, ⟨incl t, htr, htN⟩⟩, rfl⟩
  · rintro _ ⟨r, hrR, rfl⟩
    obtain ⟨_, ⟨u, rfl⟩, hru⟩ := hRref r hrR
    refine ⟨u.val, u.property, fun s hs ↦ ?_⟩
    have hmem : (incl s).val ∈ V u := hru hs
    have : s ∈ Subtype.val ⁻¹' V u := hmem
    rwa [hVpre u] at this⟩

/-- Immediate extension of `m` below `s` whenever `m < s` in `T`. -/
private theorem exists_immExtend_le {m s : T} (hms : m < s) :
    ∃ r : T, m < r ∧ r ≤ s ∧ ∀ u : T, u ≤ r → u ≤ m ∨ u = r := by
  classical
  have hne : (s.val \ m.val).Nonempty := by
    by_contra hempty
    rw [not_nonempty_iff_eq_empty, sdiff_eq_empty] at hempty
    exact hms.ne (Subtype.ext (Subset.antisymm hms.le.1 hempty))
  have hneFst : (Prod.fst '' (s.val \ m.val)).Nonempty := hne.image Prod.fst
  have hwf : (Prod.fst '' (s.val \ m.val)).IsWF :=
    s.property.2.1.mono (image_mono sdiff_subset)
  let x₀ : ℝ := hwf.min hneFst
  obtain ⟨p₀, hp₀, hp₀x⟩ := hwf.min_mem hneFst
  have hx₀ : ∀ p ∈ m.val, p.1 < x₀ := fun p hp ↦ by
    change p.1 < hwf.min hneFst
    rw [← hp₀x]
    exact hms.le.2 p hp p₀ hp₀
  let r : T := extend m p₀.1 p₀.2 (fun p hp ↦ by rw [hp₀x]; exact hx₀ p hp)
  refine ⟨r, lt_of_le_of_ne (le_extend _ _ _ _) (ne_extend _ _ _ _), ?_, fun u hu ↦
    le_extend_iff.1 hu⟩
  refine ⟨insert_subset hp₀.1 hms.le.1, fun p hp q hq ↦ ?_⟩
  rcases mem_insert_iff.1 hp with rfl | hpm
  · have hqm : q ∈ s.val \ m.val := ⟨hq.1, fun h ↦ hq.2 (mem_insert_of_mem _ h)⟩
    have hle : x₀ ≤ q.1 := hwf.min_le hneFst ⟨q, hqm, rfl⟩
    have hne' : p₀.1 ≠ q.1 := fun heq ↦ by
      have hpq : p₀ = q := s.property.1 hp₀.1 hq.1 heq
      exact hq.2 (hpq ▸ mem_insert p₀ m.val)
    exact lt_of_le_of_ne (hp₀x.symm ▸ hle) hne'
  · exact hms.le.2 p hpm q ⟨hq.1, fun h ↦ hq.2 (mem_insert_of_mem _ h)⟩

/-- Any nonempty set of predecessors of `t` in `T` has a minimum element. -/
private theorem exists_min_le {t : T} {P : Set T} (hPt : ∀ u ∈ P, u ≤ t) (hPne : P.Nonempty) :
    ∃ m ∈ P, ∀ u ∈ P, m ≤ u := by
  classical
  by_cases hstrict : (P \ {t}).Nonempty
  · have hne : ∀ u : {u // u ∈ P \ {t}}, (Prod.fst '' (t.val \ u.val.val)).Nonempty := by
      intro u
      have hne' : (t.val \ u.val.val).Nonempty := by
        by_contra hempty
        rw [not_nonempty_iff_eq_empty, sdiff_eq_empty] at hempty
        exact u.property.2 (Subtype.ext (Subset.antisymm (hPt u.val u.property.1).1 hempty))
      exact hne'.image Prod.fst
    let φ : {u // u ∈ P \ {t}} → ℝ := fun u ↦
      (t.property.2.1.mono (image_mono sdiff_subset)).min (hne u)
    have hφ_mem : ∀ u, φ u ∈ Prod.fst '' (t.val \ u.val.val) := fun u ↦
      (t.property.2.1.mono (image_mono sdiff_subset)).min_mem (hne u)
    have hφ_le : ∀ u x, x ∈ Prod.fst '' (t.val \ u.val.val) → φ u ≤ x := fun u x hx ↦
      (t.property.2.1.mono (image_mono sdiff_subset)).min_le (hne u) hx
    have hφ_sub : range φ ⊆ Prod.fst '' t.val := by
      rintro _ ⟨u, rfl⟩
      exact image_mono sdiff_subset (hφ_mem u)
    have hwf : (range φ).IsWF := t.property.2.1.mono hφ_sub
    have hrne : (range φ).Nonempty := let ⟨u, hu⟩ := hstrict; ⟨φ ⟨u, hu⟩, ⟨⟨u, hu⟩, rfl⟩⟩
    obtain ⟨m, hmEq⟩ := hwf.min_mem hrne
    refine ⟨m.val, m.property.1, fun u huP ↦ ?_⟩
    rcases tree_comparable (hPt m.val m.property.1) (hPt u huP) with hmu | hum
    · exact hmu
    · by_cases hEq : u = m.val
      · exact hEq ▸ le_rfl
      · exfalso
        have hu_ne_t : u ≠ t := fun ht ↦ m.property.2 (le_antisymm (hPt m.val m.property.1)
          (ht ▸ hum))
        have hu_mem : u ∈ P \ {t} := ⟨huP, hu_ne_t⟩
        have hdiff : (m.val.val \ u.val).Nonempty := by
          by_contra hempty
          rw [not_nonempty_iff_eq_empty, sdiff_eq_empty] at hempty
          exact hEq (Subtype.ext (Subset.antisymm hum.1 hempty))
        obtain ⟨q, hqm, hqu⟩ := hdiff
        have hq1 : φ ⟨u, hu_mem⟩ ≤ q.1 :=
          hφ_le ⟨u, hu_mem⟩ q.1 ⟨q, ⟨(hPt m.val m.property.1).1 hqm, hqu⟩, rfl⟩
        obtain ⟨r, hr, hrEq⟩ := hφ_mem m
        have hq2 : q.1 < φ m := hrEq ▸ (hPt m.val m.property.1).2 q hqm r hr
        have hmin : φ m ≤ φ ⟨u, hu_mem⟩ := hmEq ▸ hwf.min_le hrne ⟨⟨u, hu_mem⟩, rfl⟩
        exact lt_irrefl (φ m) (lt_of_le_of_lt (hmin.trans hq1) hq2)
  · rw [not_nonempty_iff_eq_empty, sdiff_eq_empty] at hstrict
    obtain ⟨x, hxP⟩ := hPne
    have hxt : x = t := hstrict hxP
    exact ⟨t, hxt ▸ hxP, fun u huP ↦ (hstrict huP : u = t) ▸ le_rfl⟩

/-- The upper cone `{D : Space | D.val t = true}` of a node `t : T`. -/
private def cone (t : T) : Set Space := {D : Space | D.val t = true}

private theorem isClopen_cone (t : T) : IsClopen (cone t) := by
  have heval : Continuous (fun D : Space ↦ D.val t) :=
    (continuous_apply t).comp continuous_subtypeVal
  exact ⟨(isClosed_discrete ({true} : Set Bool)).preimage heval,
    (isOpen_discrete ({true} : Set Bool)).preimage heval⟩

/-- Basic clopen slice `C(t, w) = {D : Space | D.val t = true ∧ D.val w = false}`. -/
private def slice (t w : T) : Set Space := {D : Space | D.val t = true ∧ D.val w = false}

private theorem isClopen_slice (t w : T) : IsClopen (slice t w) := by
  have heq : slice t w = cone t ∩ (cone w)ᶜ := by
    ext D
    simp [slice, cone]
  rw [heq]
  exact (isClopen_cone t).inter (isClopen_cone w).compl

/-- Basic clopen wedge `W(k, F) = {D : Space | D.val k = true ∧ ∀ s ∈ F, D.val s = false}`. -/
private def wedge (k : T) (F : Finset T) : Set Space :=
  {D : Space | D.val k = true ∧ ∀ s ∈ F, D.val s = false}

private theorem isClopen_wedge (k : T) (F : Finset T) : IsClopen (wedge k F) := by
  have heq : wedge k F = cone k ∩ ⋂ s ∈ F, (cone s)ᶜ := by
    ext D
    simp [wedge, cone]
  rw [heq]
  exact (isClopen_cone k).inter
    (F.finite_toSet.isClopen_biInter fun s _ ↦ (isClopen_cone s).compl)

/-- Cylinder neighbourhood helper. -/
private theorem exists_finset_cyl_subset {U : Set Space} (hUo : IsOpen U) {x : Space}
    (hxU : x ∈ U) :
    ∃ S : Finset T, {D : Space | ∀ t ∈ S, D.val t = x.val t} ⊆ U := by
  rw [isOpen_induced_iff] at hUo
  obtain ⟨W, hWo, rfl⟩ := hUo
  obtain ⟨S, u, hu, hSu⟩ := isOpen_pi_iff.1 hWo x.val hxU
  refine ⟨S, fun y hy ↦ hSu fun t ht ↦ ?_⟩
  change y.val t ∈ u t
  rw [hy t ht]
  exact (hu t ht).2

/-- Every open neighbourhood of `principal k` contains `wedge k F` for a finite set `F` of
immediate extensions of `k`. -/
private theorem exists_wedge_subset_of_principal {U : Set Space} (hUo : IsOpen U) {k : T}
    (hkU : principal k ∈ U) :
    ∃ F : Finset T,
      (∀ s ∈ F, k < s ∧ ∀ u : T, u ≤ s → u ≤ k ∨ u = s) ∧
      wedge k F ⊆ U := by
  classical
  obtain ⟨S, hSU⟩ := exists_finset_cyl_subset hUo hkU
  let S_gt : Finset T := S.filter fun t ↦ k < t
  have himm : ∀ t : T, k < t → ∃ r : T, k < r ∧ r ≤ t ∧ ∀ u : T, u ≤ r → u ≤ k ∨ u = r :=
    fun _ hkt ↦ exists_immExtend_le hkt
  let imm : T → T := fun t ↦ if h : k < t then Classical.choose (himm t h) else t
  let F : Finset T := S_gt.image imm
  refine ⟨F, ?_, ?_⟩
  · intro s hsF
    obtain ⟨t, ht, rfl⟩ := Finset.mem_image.1 hsF
    have hkt : k < t := (Finset.mem_filter.1 ht).2
    have hspec := Classical.choose_spec (himm t hkt)
    simpa only [imm, dite_eq_left hkt] using ⟨hspec.1, hspec.2.2⟩
  · intro D hD
    refine hSU fun t htS ↦ ?_
    cases hpk : (principal k).val t
    · have hnotle : ¬(t ≤ k) := fun hle ↦
        Bool.false_ne_true (hpk.symm.trans ((principal_apply k t).2 hle))
      by_cases hkt : k < t
      · have htF : imm t ∈ F := Finset.mem_image.2 ⟨t, Finset.mem_filter.2 ⟨htS, hkt⟩, rfl⟩
        have hspec := Classical.choose_spec (himm t hkt)
        have hle : imm t ≤ t := by simpa only [imm, dite_eq_left hkt] using hspec.2.1
        have hfalse : D.val (imm t) = false := hD.2 (imm t) htF
        exact Bool.eq_false_iff.2 fun hDt ↦
          Bool.false_ne_true (hfalse.symm.trans (D.property.2 (imm t) t hDt hle))
      · exact Bool.eq_false_iff.2 fun hDt ↦ by
          rcases D.property.1 k t hD.1 hDt with hle | hle
          · exact hkt (lt_of_le_of_ne hle fun heq ↦ hnotle (heq ▸ le_rfl))
          · exact hnotle hle
    · exact D.property.2 t k hD.1 ((principal_apply k t).1 hpk)

/-- Every finite nonempty subset of a chain `x : Space` has a greatest element. -/
private theorem finset_max_in_chain {x : Space} :
    ∀ F : Finset T, (∀ t ∈ F, x.val t = true) → F.Nonempty →
      ∃ t₀ ∈ F, ∀ t ∈ F, t ≤ t₀ := by
  classical
  intro F
  induction F using Finset.induction with
  | empty => intro _ hne; exact False.elim (Finset.not_nonempty_empty hne)
  | insert a G ha ih =>
    intro hmem _
    by_cases hG : G.Nonempty
    · obtain ⟨t₁, ht₁G, ht₁max⟩ := ih (fun t ht ↦ hmem t (Finset.mem_insert_of_mem ht)) hG
      rcases x.property.1 a t₁ (hmem a (Finset.mem_insert_self _ _))
          (hmem t₁ (Finset.mem_insert_of_mem ht₁G)) with hle | hle
      · refine ⟨t₁, Finset.mem_insert_of_mem ht₁G, fun t ht ↦ ?_⟩
        rcases Finset.mem_insert.1 ht with rfl | htG
        · exact hle
        · exact ht₁max t htG
      · refine ⟨a, Finset.mem_insert_self _ _, fun t ht ↦ ?_⟩
        rcases Finset.mem_insert.1 ht with rfl | htG
        · exact le_rfl
        · exact (ht₁max t htG).trans hle
    · rw [Finset.not_nonempty_iff_eq_empty] at hG
      subst hG
      exact ⟨a, Finset.mem_insert_self _ _, fun t ht ↦ (Finset.mem_singleton.1 ht) ▸ le_rfl⟩

/-- Every nonempty limit chain `x : Space` inside an open set `U` either has some `cone t ⊆ U`
with `x.val t = true`, or equals `strictPrincipal w` with `slice t w ⊆ U` for some `t < w`. -/
private theorem limit_chain_canonical_nhd {U : Set Space} (hUo : IsOpen U) {x : Space}
    (hxU : x ∈ U) (hxne : ∃ t : T, x.val t = true)
    (hxnoMax : ∀ t : T, x.val t = true → ∃ t' : T, x.val t' = true ∧ t < t') :
    (∃ t : T, x.val t = true ∧ cone t ⊆ U) ∨
      ∃ w t : T, x = strictPrincipal w ∧ t < w ∧ slice t w ⊆ U := by
  classical
  obtain ⟨S, hSU⟩ := exists_finset_cyl_subset hUo hxU
  let S_pos : Finset T := S.filter fun t ↦ x.val t = true
  let S_neg : Finset T := S.filter fun t ↦ x.val t = false
  let S_notDom : Finset T := S_neg.filter fun s ↦ ∃ u : T, x.val u = true ∧ ¬(u ≤ s)
  let pickU : T → T := fun s ↦
    if h : ∃ u : T, x.val u = true ∧ ¬(u ≤ s) then Classical.choose h else Classical.choose hxne
  have hpickU_mem : ∀ s, x.val (pickU s) = true := fun s ↦ by
    dsimp only [pickU]
    split_ifs with h
    · exact (Classical.choose_spec h).1
    · exact Classical.choose_spec hxne
  let F_in : Finset T := insert (Classical.choose hxne) (S_pos ∪ S_notDom.image pickU)
  have hF_mem : ∀ t ∈ F_in, x.val t = true := by
    intro t ht
    rcases Finset.mem_insert.1 ht with rfl | ht'
    · exact Classical.choose_spec hxne
    · rcases Finset.mem_union.1 ht' with ht1 | ht2
      · exact (Finset.mem_filter.1 ht1).2
      · obtain ⟨s, _, rfl⟩ := Finset.mem_image.1 ht2
        exact hpickU_mem s
  obtain ⟨t₀, ht₀F, ht₀max⟩ := finset_max_in_chain F_in hF_mem ⟨_, Finset.mem_insert_self _ _⟩
  have ht₀x : x.val t₀ = true := hF_mem t₀ ht₀F
  by_cases hdom : ∃ s ∈ S_neg, ∀ u : T, x.val u = true → u ≤ s
  · obtain ⟨s₀, hs₀neg, hs₀dom⟩ := hdom
    let Wval : Set (ℝ × ℝ) := ⋃ u ∈ {u : T | x.val u = true}, u.val
    have hWsub : Wval ⊆ s₀.val := iUnion₂_subset fun u hu ↦ (hs₀dom u hu).1
    let w : T := ⟨Wval, s₀.property.1.mono hWsub, s₀.property.2.1.mono (image_mono hWsub),
      s₀.property.2.2.mono (image_mono hWsub)⟩
    have hu_lt_w : ∀ u : T, x.val u = true → u ≤ w ∧ u ≠ w := by
      intro u hu
      refine ⟨⟨subset_biUnion_of_mem hu, fun p hp q hq ↦ ?_⟩, ?_⟩
      · obtain ⟨v, hv, hqv⟩ := mem_iUnion₂.1 hq.1
        rcases x.property.1 u v hu hv with huv | hvu
        · exact huv.2 p hp q ⟨hqv, hq.2⟩
        · exact False.elim (hq.2 (hvu.1 hqv))
      · intro heq
        obtain ⟨v, hv, huv⟩ := hxnoMax u hu
        have hvsub : v.val ⊆ u.val := heq ▸ subset_biUnion_of_mem hv
        exact huv.ne (Subtype.ext (Subset.antisymm huv.le.1 hvsub))
    have hx_eq : x = strictPrincipal w := by
      apply Subtype.ext
      funext u
      cases hxu : x.val u <;> cases hsw : (strictPrincipal w).val u
      · rfl
      · exfalso
        obtain ⟨huw, hune⟩ := (strictPrincipal_apply w u).1 hsw
        have hdiff : (w.val \ u.val).Nonempty := by
          by_contra hempty
          rw [not_nonempty_iff_eq_empty, sdiff_eq_empty] at hempty
          exact hune (Subtype.ext (Subset.antisymm huw.1 hempty))
        obtain ⟨q, hqw, hqu⟩ := hdiff
        obtain ⟨v, hv, hqv⟩ := mem_iUnion₂.1 hqw
        rcases tree_comparable huw (hu_lt_w v hv).1 with huv | hvu
        · exact Bool.false_ne_true (hxu.symm.trans (x.property.2 u v hv huv))
        · exact hqu (hvu.1 hqv)
      · exact False.elim (Bool.false_ne_true
          (hsw.symm.trans ((strictPrincipal_apply w u).2 (hu_lt_w u hxu))))
      · rfl
    have hw_le_dom : ∀ s : T, (∀ u : T, x.val u = true → u ≤ s) → w ≤ s := by
      intro s hs
      refine ⟨iUnion₂_subset fun u hu ↦ (hs u hu).1, fun p hp q hq ↦ ?_⟩
      obtain ⟨u, hu, hpu⟩ := mem_iUnion₂.1 hp
      exact (hs u hu).2 p hpu q ⟨hq.1, fun hqu ↦ hq.2 (mem_iUnion₂.2 ⟨u, hu, hqu⟩)⟩
    refine Or.inr ⟨w, t₀, hx_eq, lt_of_le_of_ne (hu_lt_w t₀ ht₀x).1 (hu_lt_w t₀ ht₀x).2, ?_⟩
    intro D hD
    refine hSU fun s hsS ↦ ?_
    cases hxs : x.val s
    · by_cases hsd : ∀ u : T, x.val u = true → u ≤ s
      · exact Bool.eq_false_iff.2 fun hDs ↦
          Bool.false_ne_true (hD.2.symm.trans (D.property.2 w s hDs (hw_le_dom s hsd)))
      · push Not at hsd
        have hsnd : s ∈ S_notDom := Finset.mem_filter.2 ⟨Finset.mem_filter.2 ⟨hsS, hxs⟩, hsd⟩
        have hple : pickU s ≤ t₀ := ht₀max _ (Finset.mem_insert_of_mem (Finset.mem_union_right _
          (Finset.mem_image.2 ⟨s, hsnd, rfl⟩)))
        have hnotle : ¬(pickU s ≤ s) := by
          dsimp only [pickU]
          rw [dite_eq_left hsd]
          exact (Classical.choose_spec hsd).2
        exact Bool.eq_false_iff.2 fun hDs ↦ by
          have hDp : D.val (pickU s) = true := D.property.2 (pickU s) t₀ hD.1 hple
          rcases D.property.1 (pickU s) s hDp hDs with hle | hle
          · exact hnotle hle
          · exact Bool.false_ne_true (hxs.symm.trans (x.property.2 s (pickU s) (hpickU_mem s) hle))
    · have hsle : s ≤ t₀ := ht₀max s (Finset.mem_insert_of_mem (Finset.mem_union_left _
        (Finset.mem_filter.2 ⟨hsS, hxs⟩)))
      exact D.property.2 s t₀ hD.1 hsle
  · push Not at hdom
    refine Or.inl ⟨t₀, ht₀x, fun D hD ↦ hSU fun s hsS ↦ ?_⟩
    cases hxs : x.val s
    · have hsd : ∃ u : T, x.val u = true ∧ ¬(u ≤ s) :=
        hdom s (Finset.mem_filter.2 ⟨hsS, hxs⟩)
      have hsnd : s ∈ S_notDom := Finset.mem_filter.2 ⟨Finset.mem_filter.2 ⟨hsS, hxs⟩, hsd⟩
      have hple : pickU s ≤ t₀ := ht₀max _ (Finset.mem_insert_of_mem (Finset.mem_union_right _
        (Finset.mem_image.2 ⟨s, hsnd, rfl⟩)))
      have hnotle : ¬(pickU s ≤ s) := by
        dsimp only [pickU]
        rw [dite_eq_left hsd]
        exact (Classical.choose_spec hsd).2
      exact Bool.eq_false_iff.2 fun hDs ↦ by
        have hDp : D.val (pickU s) = true := D.property.2 (pickU s) t₀ hD hple
        rcases D.property.1 (pickU s) s hDp hDs with hle | hle
        · exact hnotle hle
        · exact Bool.false_ne_true (hxs.symm.trans (x.property.2 s (pickU s) (hpickU_mem s) hle))
    · have hsle : s ≤ t₀ := ht₀max s (Finset.mem_insert_of_mem (Finset.mem_union_left _
        (Finset.mem_filter.2 ⟨hsS, hxs⟩)))
      exact D.property.2 s t₀ hD hsle

/-- No-branching inside `R = {t | ¬(cone t ⊆ W)}` along a slice `slice t w ⊆ W`. -/
private theorem slice_no_branching {W : Set Space} {t w u : T} (hsub : slice t w ⊆ W)
    (huR : ¬(cone u ⊆ W)) (htu : t ≤ u) : u ≤ w ∨ w ≤ u := by
  by_contra hinc
  push Not at hinc
  rw [not_subset] at huR
  obtain ⟨E, hEu, hEW⟩ := huR
  have hEt : E.val t = true := E.property.2 t u hEu htu
  have hEw : E.val w = false := Bool.eq_false_iff.2 fun hEwt ↦ by
    rcases E.property.1 u w hEu hEwt with h | h
    · exact hinc.1 h
    · exact hinc.2 h
  exact hEW (hsub ⟨hEt, hEw⟩)

/-- If two slices `slice t₁ w₁` and `slice t₂ w₂` inside `W` intersect (with `w₁, w₂ ∈ R`),
then `w₁` and `w₂` are comparable, and if `w₁ < w₂` then `t₂ < w₁`. -/
private theorem slice_inter_props {W : Set Space} {t₁ w₁ t₂ w₂ : T}
    (h1 : slice t₁ w₁ ⊆ W) (h2 : slice t₂ w₂ ⊆ W)
    (ht1 : t₁ < w₁) (ht2 : t₂ < w₂) (hw1 : ¬(cone w₁ ⊆ W)) (hw2 : ¬(cone w₂ ⊆ W))
    (hinter : (slice t₁ w₁ ∩ slice t₂ w₂).Nonempty) :
    (w₁ ≤ w₂ ∨ w₂ ≤ w₁) ∧ (w₁ < w₂ → t₂ < w₁) ∧ (w₂ < w₁ → t₁ < w₂) := by
  obtain ⟨D, hD1, hD2⟩ := hinter
  have hcomp : w₁ ≤ w₂ ∨ w₂ ≤ w₁ := by
    rcases D.property.1 t₁ t₂ hD1.1 hD2.1 with hle | hle
    · exact (slice_no_branching h1 hw2 (hle.trans ht2.le)).symm
    · exact slice_no_branching h2 hw1 (hle.trans ht1.le)
  refine ⟨hcomp, fun hlt ↦ ?_, fun hlt ↦ ?_⟩
  · rcases tree_comparable ht2.le hlt.le with h | h
    · exact lt_of_le_of_ne h fun heq ↦
        Bool.false_ne_true (hD1.2.symm.trans (heq ▸ hD2.1))
    · exact False.elim (Bool.false_ne_true (hD1.2.symm.trans (D.property.2 w₁ t₂ hD2.1 h)))
  · rcases tree_comparable ht1.le hlt.le with h | h
    · exact lt_of_le_of_ne h fun heq ↦
        Bool.false_ne_true (hD2.2.symm.trans (heq ▸ hD1.1))
    · exact False.elim (Bool.false_ne_true (hD2.2.symm.trans (D.property.2 w₂ t₁ hD1.1 h)))

/-- Any two nodes in the same connected component of the slice-intersection graph on `L₁` are
comparable in `T`, proved by strong induction on path length. -/
private theorem slice_path_comparable {W : Set Space} {L₁ : Set T} {tOf : L₁ → T}
    (hsub : ∀ w : L₁, slice (tOf w) w.val ⊆ W)
    (hlt : ∀ w : L₁, tOf w < w.val)
    (hR : ∀ w : L₁, ¬(cone w.val ⊆ W)) :
    ∀ (n : ℕ) (f : Fin (n + 1) → L₁),
      (∀ i : Fin n, (slice (tOf (f i.castSucc)) (f i.castSucc).val ∩
        slice (tOf (f i.succ)) (f i.succ).val).Nonempty) →
      (f 0).val ≤ (f (Fin.last n)).val ∨ (f (Fin.last n)).val ≤ (f 0).val := by
  intro n
  induction n using Nat.strong_induction_on with
  | ind n ih =>
    intro f hf
    match n with
    | 0 => exact Or.inl le_rfl
    | 1 =>
      exact (slice_inter_props (hsub (f 0)) (hsub (f 1)) (hlt (f 0)) (hlt (f 1))
        (hR (f 0)) (hR (f 1)) (hf 0)).1
    | m + 2 =>
      by_contra hinc
      push Not at hinc
      have hsubpath : ∀ (a b : ℕ) (hab : a ≤ b) (hb : b ≤ m + 2) (hlen : b - a < m + 2),
          (f ⟨a, by omega⟩).val ≤ (f ⟨b, by omega⟩).val ∨
            (f ⟨b, by omega⟩).val ≤ (f ⟨a, by omega⟩).val := by
        intro a b hab hb hlen
        let g : Fin ((b - a) + 1) → L₁ := fun j ↦ f ⟨a + j.val, by omega⟩
        have hg := ih (b - a) hlen g fun j ↦ by
          have hj1 : g j.castSucc = f (⟨a + j.val, by omega⟩ : Fin (m + 2)).castSucc :=
            congrArg f (Fin.ext (by dsimp))
          have hj2 : g j.succ = f (⟨a + j.val, by omega⟩ : Fin (m + 2)).succ :=
            congrArg f (Fin.ext (by dsimp; omega))
          rw [hj1, hj2]
          exact hf ⟨a + j.val, by omega⟩
        have h0 : g 0 = f ⟨a, by omega⟩ := congrArg f (Fin.ext (Nat.add_zero a))
        have hlast : g (Fin.last (b - a)) = f ⟨b, by omega⟩ :=
          congrArg f (Fin.ext (by dsimp; omega))
        rwa [h0, hlast] at hg
      have hmid_lt : ∀ (i : ℕ) (hi1 : 0 < i) (hi2 : i < m + 2),
          (f ⟨i, by omega⟩).val < (f 0).val ∧
            (f ⟨i, by omega⟩).val < (f (Fin.last (m + 2))).val := by
        intro i hi1 hi2
        have hc0 := hsubpath 0 i (by omega) (by omega) (by omega)
        have hcn := hsubpath i (m + 2) (by omega) le_rfl (by omega)
        have hlt0 : (f ⟨i, by omega⟩).val < (f 0).val := by
          rcases hc0 with h0i | hi0
          · exfalso
            rcases hcn with hin | hni
            · exact hinc.1 (h0i.trans hin)
            · rcases tree_comparable h0i hni with h | h
              · exact hinc.1 h
              · exact hinc.2 h
          · exact lt_of_le_of_ne hi0 fun heq ↦ by
              rcases hcn with hin | hni
              · exact hinc.1 (heq ▸ hin)
              · exact hinc.2 (heq ▸ hni)
        have hltn : (f ⟨i, by omega⟩).val < (f (Fin.last (m + 2))).val := by
          rcases hcn with hin | hni
          · exact lt_of_le_of_ne hin fun heq ↦ hinc.2 (heq ▸ hlt0.le)
          · exact False.elim (hinc.2 (hni.trans hlt0.le))
        exact ⟨hlt0, hltn⟩
      have h1 := hmid_lt 1 (by omega) (by omega)
      have hm1 := hmid_lt (m + 1) (by omega) (by omega)
      have ht0_lt_1 : tOf (f 0) < (f ⟨1, by omega⟩).val :=
        (slice_inter_props (hsub (f 0)) (hsub (f ⟨1, by omega⟩))
          (hlt (f 0)) (hlt (f ⟨1, by omega⟩)) (hR (f 0)) (hR (f ⟨1, by omega⟩)) (hf 0)).2.2 h1.1
      have htn_lt_m1 : tOf (f (Fin.last (m + 2))) < (f ⟨m + 1, by omega⟩).val := by
        have hlast := hf ⟨m + 1, by omega⟩
        exact (slice_inter_props (hsub (f ⟨m + 1, by omega⟩)) (hsub (f (Fin.last (m + 2))))
          (hlt (f ⟨m + 1, by omega⟩)) (hlt (f (Fin.last (m + 2))))
          (hR (f ⟨m + 1, by omega⟩)) (hR (f (Fin.last (m + 2)))) hlast).2.1 hm1.2
      rcases tree_comparable h1.1.le hm1.1.le with h1m | hm1'
      · have hle : tOf (f 0) ≤ (f (Fin.last (m + 2))).val :=
          ht0_lt_1.le.trans (h1m.trans hm1.2.le)
        rcases slice_no_branching (hsub (f 0)) (hR (f (Fin.last (m + 2)))) hle with h | h
        · exact hinc.2 h
        · exact hinc.1 h
      · have hle : tOf (f (Fin.last (m + 2))) ≤ (f 0).val :=
          htn_lt_m1.le.trans (hm1'.trans h1.1.le)
        rcases slice_no_branching (hsub (f (Fin.last (m + 2)))) (hR (f 0)) hle with h | h
        · exact hinc.1 h
        · exact hinc.2 h

/-- Disjointification of a family of slices `slice (tL w) w.val` inside `W` (with `w ∈ R`):
connected components of the intersection graph are chains (hence countable), yielding a pairwise
disjoint clopen refinement covering `⋃ w, slice (tL w) w.val`. -/
private theorem disjointify_slices {W : Set Space} {L₁ : Set T} {tL : L₁ → T}
    (hL_W : ∀ w : L₁, slice (tL w) w.val ⊆ W)
    (htL_lt : ∀ w : L₁, tL w < w.val)
    (hR : ∀ w : L₁, ¬(cone w.val ⊆ W)) :
    ∃ (ι : Type) (piece : ι → Set Space) (owner : ι → L₁),
      (∀ i, IsClopen (piece i)) ∧
      (∀ i, piece i ⊆ slice (tL (owner i)) (owner i).val) ∧
      (Pairwise fun i j ↦ Disjoint (piece i) (piece j)) ∧
      (⋃ w : L₁, slice (tL w) w.val) ⊆ ⋃ i : ι, piece i := by
  classical
  let Edge : L₁ → L₁ → Prop := fun w₁ w₂ ↦
    (slice (tL w₁) w₁.val ∩ slice (tL w₂) w₂.val).Nonempty
  let Conn : L₁ → L₁ → Prop := fun w₁ w₂ ↦
    ∃ (n : ℕ) (f : Fin (n + 1) → L₁),
      f 0 = w₁ ∧ f (Fin.last n) = w₂ ∧ ∀ i : Fin n, Edge (f i.castSucc) (f i.succ)
  have hConn_refl : ∀ w : L₁, Conn w w := fun w ↦
    ⟨0, fun _ ↦ w, rfl, rfl, fun i ↦ i.elim0⟩
  have hConn_symm : ∀ {w₁ w₂ : L₁}, Conn w₁ w₂ → Conn w₂ w₁ := by
    rintro w₁ w₂ ⟨n, f, h0, hn, hf⟩
    refine ⟨n, fun i ↦ f i.rev, ?_, ?_, fun i ↦ ?_⟩
    · simpa [Fin.rev_zero] using hn
    · simpa [Fin.rev_last] using h0
    · have hi := hf ⟨n - 1 - i.val, by omega⟩
      have h1 : (⟨n - 1 - i.val, by omega⟩ : Fin n).castSucc = i.succ.rev := by
        apply Fin.ext; dsimp [Fin.rev]; omega
      have h2 : (⟨n - 1 - i.val, by omega⟩ : Fin n).succ = i.castSucc.rev := by
        apply Fin.ext; dsimp [Fin.rev]; omega
      rw [h1, h2] at hi
      obtain ⟨D, hD1, hD2⟩ := hi
      exact ⟨D, hD2, hD1⟩
  have hConn_trans : ∀ {w₁ w₂ w₃ : L₁}, Conn w₁ w₂ → Conn w₂ w₃ → Conn w₁ w₃ := by
    rintro w₁ w₂ w₃ ⟨n, f, hf0, hfn, hfe⟩ ⟨m, g, hg0, hgm, hge⟩
    let h : Fin ((n + m) + 1) → L₁ := fun i ↦
      if hi : i.val ≤ n then f ⟨i.val, by omega⟩ else g ⟨i.val - n, by omega⟩
    refine ⟨n + m, h, ?_, ?_, fun i ↦ ?_⟩
    · simp [h, hf0]
    · dsimp [h]
      split_ifs with hi
      · have hm0 : m = 0 := by omega
        subst hm0
        have hlast : (⟨n + 0, by omega⟩ : Fin (n + 1)) = Fin.last n := Fin.ext (Nat.add_zero n)
        rw [hlast, hfn, ← hg0]
        exact hgm
      · convert hgm using 2; apply Fin.ext; dsimp; omega
    · dsimp only [h]
      by_cases h1 : i.val < n
      · have hle1 : i.val ≤ n := h1.le
        have hle2 : i.val + 1 ≤ n := h1
        simp only [Fin.val_castSucc, Fin.val_succ, hle1, hle2, ↓reduceDIte]
        exact hfe ⟨i.val, h1⟩
      · by_cases h2 : i.val = n
        · have hle1 : i.val ≤ n := h2.le
          have hle2 : ¬(i.val + 1 ≤ n) := by omega
          simp only [Fin.val_castSucc, Fin.val_succ, hle1, hle2, ↓reduceDIte]
          have hfn' : f ⟨i.val, by omega⟩ = g 0 := by
            have : (⟨i.val, by omega⟩ : Fin (n + 1)) = Fin.last n := Fin.ext h2
            rw [this, hfn, hg0]
          have hmpos : 0 < m := by omega
          have hg1 : (⟨i.val + 1 - n, by omega⟩ : Fin (m + 1)) = (⟨0, hmpos⟩ : Fin m).succ := by
            apply Fin.ext; dsimp; omega
          rw [hfn', hg1]
          exact hge ⟨0, hmpos⟩
        · have hle1 : ¬(i.val ≤ n) := by omega
          have hle2 : ¬(i.val + 1 ≤ n) := by omega
          simp only [Fin.val_castSucc, Fin.val_succ, hle1, hle2, ↓reduceDIte]
          have h1' : (⟨i.val - n, by omega⟩ : Fin (m + 1)) =
              (⟨i.val - n, by omega⟩ : Fin m).castSucc := rfl
          have h2' : (⟨i.val + 1 - n, by omega⟩ : Fin (m + 1)) =
              (⟨i.val - n, by omega⟩ : Fin m).succ := Fin.ext (by dsimp; omega)
          rw [h1', h2']
          exact hge ⟨i.val - n, by omega⟩
  let compSet : L₁ → Set L₁ := fun w₀ ↦ {w : L₁ | Conn w₀ w}
  have hcomp_cnt : ∀ w₀ : L₁, (compSet w₀).Countable := by
    intro w₀
    have hchain : ∀ s ∈ (Subtype.val '' compSet w₀ : Set T),
        ∀ t ∈ (Subtype.val '' compSet w₀ : Set T), s ≤ t ∨ t ≤ s := by
      rintro _ ⟨w₁, hw₁, rfl⟩ _ ⟨w₂, hw₂, rfl⟩
      obtain ⟨n, f, hf0, hfn, hfe⟩ := hConn_trans (hConn_symm hw₁) hw₂
      have := slice_path_comparable hL_W htL_lt hR n f hfe
      rwa [hf0, hfn] at this
    exact (chain_countable hchain).preimage Subtype.val_injective |>.mono
      (subset_preimage_image Subtype.val _)
  have hcomp_disj : ∀ w₁ w₂ : L₁, compSet w₁ ≠ compSet w₂ →
      Disjoint (⋃ w ∈ compSet w₁, slice (tL w) w.val) (⋃ w ∈ compSet w₂, slice (tL w) w.val) := by
    intro w₁ w₂ hne
    rw [disjoint_left]
    intro D hD1 hD2
    obtain ⟨a, ha, hDa⟩ := mem_iUnion₂.1 hD1
    obtain ⟨b, hb, hDb⟩ := mem_iUnion₂.1 hD2
    have hab : Conn a b := ⟨1, ![a, b], rfl, rfl, fun i ↦ by fin_cases i; exact ⟨D, hDa, hDb⟩⟩
    have h12 : Conn w₁ w₂ := hConn_trans ha (hConn_trans hab (hConn_symm hb))
    apply hne
    ext z
    exact ⟨fun hz ↦ hConn_trans (hConn_symm h12) hz, fun hz ↦ hConn_trans h12 hz⟩
  let CompRange := range compSet
  have hcomp_enum : ∀ Ω : CompRange, ∃ e : ℕ → L₁,
      (∀ n, e n ∈ Ω.val) ∧ ∀ w ∈ Ω.val, ∃ n, e n = w := by
    intro Ω
    obtain ⟨w₀, hw₀⟩ := Ω.property
    have hne : Ω.val.Nonempty := ⟨w₀, hw₀ ▸ hConn_refl w₀⟩
    have hc : Ω.val.Countable := hw₀ ▸ hcomp_cnt w₀
    have : Countable Ω.val := hc.to_subtype
    have : Nonempty Ω.val := hne.to_subtype
    obtain ⟨e, he⟩ := exists_surjective_nat Ω.val
    exact ⟨fun n ↦ (e n).val, fun n ↦ (e n).property, fun w hw ↦
      let ⟨n, hn⟩ := he ⟨w, hw⟩; ⟨n, congrArg Subtype.val hn⟩⟩
  choose eComp heComp_mem heComp_surj using hcomp_enum
  let piece : CompRange × ℕ → Set Space := fun p ↦
    slice (tL (eComp p.1 p.2)) (eComp p.1 p.2).val \
      ⋃ j < p.2, slice (tL (eComp p.1 j)) (eComp p.1 j).val
  refine ⟨CompRange × ℕ, piece, fun p ↦ eComp p.1 p.2, ?_, fun _ ↦ sdiff_subset, ?_, ?_⟩
  · intro p
    exact (isClopen_slice _ _).diff
      ((finite_lt_nat p.2).isClopen_biUnion fun j _ ↦ isClopen_slice _ _)
  · intro p₁ p₂ hne
    by_cases hΩ : p₁.1 = p₂.1
    · rcases p₁ with ⟨Ω₁, n₁⟩; rcases p₂ with ⟨Ω₂, n₂⟩
      dsimp only at hΩ; subst hΩ
      have hn : n₁ ≠ n₂ := fun h ↦ hne (Prod.ext rfl h)
      rw [disjoint_left]
      intro D h1 h2
      rcases lt_or_gt_of_ne hn with hlt | hgt
      · exact h2.2 (mem_iUnion₂.2 ⟨n₁, hlt, h1.1⟩)
      · exact h1.2 (mem_iUnion₂.2 ⟨n₂, hgt, h2.1⟩)
    · obtain ⟨w₁, hw₁⟩ := p₁.1.property
      obtain ⟨w₂, hw₂⟩ := p₂.1.property
      have hne' : compSet w₁ ≠ compSet w₂ := fun h ↦
        hΩ (Subtype.ext (hw₁.symm.trans (h.trans hw₂)))
      refine (hcomp_disj w₁ w₂ hne').mono ?_ ?_
      · exact sdiff_subset.trans
          (subset_biUnion_of_mem (u := fun w ↦ slice (tL w) w.val)
            (hw₁.symm ▸ heComp_mem p₁.1 p₁.2))
      · exact sdiff_subset.trans
          (subset_biUnion_of_mem (u := fun w ↦ slice (tL w) w.val)
            (hw₂.symm ▸ heComp_mem p₂.1 p₂.2))
  · intro D hD
    obtain ⟨w, hw⟩ := mem_iUnion.1 hD
    let Ω : CompRange := ⟨compSet w, ⟨w, rfl⟩⟩
    have hex : ∃ n : ℕ, D ∈ slice (tL (eComp Ω n)) (eComp Ω n).val := by
      obtain ⟨n, hn⟩ := heComp_surj Ω w (hConn_refl w)
      exact ⟨n, hn ▸ hw⟩
    let n₀ := Nat.find hex
    exact mem_iUnion.2 ⟨(Ω, n₀), Nat.find_spec hex, fun hmem ↦ by
      obtain ⟨j, hj, hDj⟩ := mem_iUnion₂.1 hmem
      exact Nat.find_min hex hj hDj⟩

/-- A canonical wedge `wedge k F` (containing all `R`-immediate extensions of `k ∈ R`) is either
contained in or disjoint from any slice `slice t w ⊆ W` (`t < w`, `w ∈ R`). -/
private theorem wedge_vs_slice_dichotomy {W : Set Space} {k w t : T} {F : Finset T}
    (hkR : ¬(cone k ⊆ W)) (hwR : ¬(cone w ⊆ W)) (htw : t < w) (hsliceW : slice t w ⊆ W)
    (hF_R : ∀ s : T, k < s → (∀ v : T, v ≤ s → v ≤ k ∨ v = s) → ¬(cone s ⊆ W) → s ∈ F) :
    wedge k F ⊆ slice t w ∨ Disjoint (wedge k F) (slice t w) := by
  have hR_down : ∀ {a b : T}, a ≤ b → ¬(cone b ⊆ W) → ¬(cone a ⊆ W) := fun hab hb ha ↦
    hb (fun D hDb ↦ ha (D.property.2 _ _ hDb hab))
  by_cases hinter : (wedge k F ∩ slice t w).Nonempty
  · left
    obtain ⟨D, hDk, hDw⟩ := hinter
    have hkw_comp : k ≤ w ∨ w ≤ k := by
      rcases D.property.1 k t hDk.1 hDw.1 with hle | hle
      · exact Or.inl (hle.trans htw.le)
      · exact slice_no_branching hsliceW hkR hle
    have hkw_lt : k < w := by
      rcases hkw_comp with hle | hle
      · exact lt_of_le_of_ne hle fun heq ↦
          Bool.false_ne_true (hDw.2.symm.trans (heq ▸ hDk.1))
      · exact False.elim (Bool.false_ne_true (hDw.2.symm.trans (D.property.2 w k hDk.1 hle)))
    obtain ⟨s, hks, hsw, himm⟩ := exists_immExtend_le hkw_lt
    have hsF : s ∈ F := hF_R s hks himm (hR_down hsw hwR)
    have htk : t ≤ k := by
      rcases D.property.1 t k hDw.1 hDk.1 with hle | hle
      · exact hle
      · rcases tree_comparable htw.le hsw with hts | hst
        · rcases himm t hts with htk' | heq
          · exact htk'
          · exact False.elim (Bool.false_ne_true ((hDk.2 s hsF).symm.trans (heq ▸ hDw.1)))
        · exact False.elim (Bool.false_ne_true ((hDk.2 s hsF).symm.trans
            (D.property.2 s t hDw.1 hst)))
    intro E hEk
    refine ⟨E.property.2 t k hEk.1 htk, Bool.eq_false_iff.2 fun hEw ↦ ?_⟩
    exact Bool.false_ne_true ((hEk.2 s hsF).symm.trans (E.property.2 s w hEw hsw))
  · right
    exact Set.disjoint_iff_inter_eq_empty.2 (Set.not_nonempty_iff_eq_empty.1 hinter)

/-- Canonical wedges at distinct nodes `k₁, k₂ ∈ R` (each forbidding all `R`-immediate extensions)
are pairwise disjoint. -/
private theorem wedge_pairwiseDisjoint {W : Set Space} {K₁ : Set T} {FK : K₁ → Finset T}
    (hKR : ∀ k : K₁, ¬(cone k.val ⊆ W))
    (hF_R : ∀ (k : K₁) (s : T), k.val < s → (∀ v : T, v ≤ s → v ≤ k.val ∨ v = s) →
      ¬(cone s ⊆ W) → s ∈ FK k) :
    Pairwise fun k₁ k₂ : K₁ ↦ Disjoint (wedge k₁.val (FK k₁)) (wedge k₂.val (FK k₂)) := by
  have hR_down : ∀ {a b : T}, a ≤ b → ¬(cone b ⊆ W) → ¬(cone a ⊆ W) := fun hab hb ha ↦
    hb (fun D hDb ↦ ha (D.property.2 _ _ hDb hab))
  intro k₁ k₂ hne
  rw [disjoint_left]
  intro D h1 h2
  rcases D.property.1 k₁.val k₂.val h1.1 h2.1 with hle | hle
  · have hlt : k₁.val < k₂.val := lt_of_le_of_ne hle fun h ↦ hne (Subtype.ext h)
    obtain ⟨s, hks, hsk2, himm⟩ := exists_immExtend_le hlt
    have hsF : s ∈ FK k₁ := hF_R k₁ s hks himm (hR_down hsk2 (hKR k₂))
    exact Bool.false_ne_true ((h1.2 s hsF).symm.trans (D.property.2 s k₂.val h2.1 hsk2))
  · have hlt : k₂.val < k₁.val := lt_of_le_of_ne hle fun h ↦ hne (Subtype.ext h.symm)
    obtain ⟨s, hks, hsk1, himm⟩ := exists_immExtend_le hlt
    have hsF : s ∈ FK k₂ := hF_R k₂ s hks himm (hR_down hsk1 (hKR k₁))
    exact Bool.false_ne_true ((h2.2 s hsF).symm.trans (D.property.2 s k₁.val h1.1 hsk1))

/-- Every `cone m` with `m ∈ M` (`cone m ⊆ W`) is either contained in `W_Z` or disjoint from it. -/
private theorem cone_vs_WZ_dichotomy {W : Set Space} {K₁ L₁ : Set T}
    {FK : K₁ → Finset T} {K₁' : Set K₁} {tL : L₁ → T}
    (hKR : ∀ k : K₁, ¬(cone k.val ⊆ W))
    (hFK_imm : ∀ (k : K₁), ∀ s ∈ FK k, k.val < s ∧ ∀ v : T, v ≤ s → v ≤ k.val ∨ v = s)
    (hLR : ∀ w : L₁, ¬(cone w.val ⊆ W))
    (htL_lt : ∀ w : L₁, tL w < w.val)
    {emptyChain : Space} [Decidable (emptyChain ∈ W)]
    (hempty : ∀ t : T, emptyChain.val t = false)
    {m : T} (hmM : cone m ⊆ W) :
    let W_Z : Set Space :=
      (if emptyChain ∈ W then {emptyChain} else ∅) ∪
        (⋃ k ∈ K₁', wedge k.val (FK k)) ∪ (⋃ w : L₁, slice (tL w) w.val)
    cone m ⊆ W_Z ∨ Disjoint (cone m) W_Z := by
  intro W_Z
  have hR_down : ∀ {a b : T}, a ≤ b → ¬(cone b ⊆ W) → ¬(cone a ⊆ W) := fun hab hb ha ↦
    hb (fun D hDb ↦ ha (D.property.2 _ _ hDb hab))
  by_cases hinter : (cone m ∩ W_Z).Nonempty
  · left
    obtain ⟨D, hDm, hDWZ⟩ := hinter
    rcases hDWZ with (hD0 | hDK) | hDL
    · exfalso
      have hEq : D = emptyChain := by
        split_ifs at hD0
        · exact hD0
        · exact False.elim hD0
      rw [hEq] at hDm
      exact Bool.false_ne_true ((hempty m).symm.trans hDm)
    · obtain ⟨k, hk', hDk⟩ := mem_iUnion₂.1 hDK
      have hkm : k.val < m := by
        rcases D.property.1 k.val m hDk.1 hDm with hle | hle
        · exact lt_of_le_of_ne hle fun heq ↦ hKR k (heq ▸ hmM)
        · exact False.elim (hKR k (fun E hEk ↦ hmM (E.property.2 m k.val hEk hle)))
      obtain ⟨s, hks, hsm, himm⟩ := exists_immExtend_le hkm
      have hsnot : s ∉ FK k := fun hsF ↦
        Bool.false_ne_true ((hDk.2 s hsF).symm.trans (D.property.2 s m hDm hsm))
      refine fun E hEm ↦ Or.inl (Or.inr (mem_iUnion₂.2 ⟨k, hk', ?_, ?_⟩))
      · exact E.property.2 k.val m hEm hkm.le
      · intro r hrF
        have hr_imm := hFK_imm k r hrF
        exact Bool.eq_false_iff.2 fun hEr ↦ by
          have hEs : E.val s = true := E.property.2 s m hEm hsm
          rcases E.property.1 r s hEr hEs with hrs | hsr
          · rcases himm r hrs with hrk | rfl
            · exact hr_imm.1.not_ge hrk
            · exact hsnot hrF
          · rcases hr_imm.2 s hsr with hsk | rfl
            · exact hks.not_ge hsk
            · exact hsnot hrF
    · obtain ⟨w, hDw⟩ := mem_iUnion.1 hDL
      have htm : tL w < m := by
        rcases D.property.1 (tL w) m hDw.1 hDm with hle | hle
        · exact lt_of_le_of_ne hle fun heq ↦ hR_down (htL_lt w).le (hLR w) (heq ▸ hmM)
        · exact False.elim (hR_down (htL_lt w).le (hLR w)
            (fun E hEt ↦ hmM (E.property.2 m (tL w) hEt hle)))
      have hmw_inc : ¬(m ≤ w.val) ∧ ¬(w.val ≤ m) :=
        ⟨fun hmw ↦ hR_down hmw (hLR w) hmM,
         fun hwm ↦ Bool.false_ne_true (hDw.2.symm.trans (D.property.2 w.val m hDm hwm))⟩
      refine fun E hEm ↦ Or.inr (mem_iUnion.2 ⟨w, E.property.2 (tL w) m hEm htm.le, ?_⟩)
      exact Bool.eq_false_iff.2 fun hEw ↦ by
        rcases E.property.1 m w.val hEm hEw with h | h
        · exact hmw_inc.1 h
        · exact hmw_inc.2 h
  · right
    exact Set.disjoint_iff_inter_eq_empty.2 (Set.not_nonempty_iff_eq_empty.1 hinter)

/-- Local finiteness of a four-block disjoint open refinement of `W`: one singleton block, two
pairwise-disjoint open blocks, and one block of finitely covered pairwise-disjoint open sets. -/
private theorem locallyFinite_four_blocks {W : Set Space} {ιK ιL ιM ιU : Type*}
    {p0 : Space} {P0 : Prop} [Decidable P0] (h0o : IsOpen ({p0} : Set Space))
    {VK : ιK → Set Space} {VL : ιL → Set Space} {VM : ιM → Set Space}
    {U : ιU → Set Space} {FM : ιM → Finset ιU}
    (hKo : ∀ k, IsOpen (VK k)) (hLo : ∀ i, IsOpen (VL i)) (hMo : ∀ m, IsOpen (VM m))
    (hKdisj : Pairwise fun a b ↦ Disjoint (VK a) (VK b))
    (hLdisj : Pairwise fun a b ↦ Disjoint (VL a) (VL b))
    (hMdisj : Pairwise fun a b ↦ Disjoint (VM a) (VM b))
    (h0K : ∀ k, Disjoint ({p0} : Set Space) (VK k))
    (h0L : ∀ i, Disjoint ({p0} : Set Space) (VL i))
    (h0M : ∀ m, Disjoint ({p0} : Set Space) (VM m))
    (hKL : ∀ k i, Disjoint (VK k) (VL i))
    (hMK : ∀ m k, Disjoint (VM m) (VK k))
    (hML : ∀ m i, Disjoint (VM m) (VL i))
    (hcov : ∀ x ∈ W, x ∈ (⋃₀ ((if P0 then { {p0} } else ∅) ∪ range VK ∪ range VL ∪
      ⋃ m : ιM, (fun u : ιU ↦ VM m ∩ U u) '' (FM m : Set ιU)))) :
    let 𝒱 : Set (Set Space) :=
      (if P0 then { {p0} } else ∅) ∪ range VK ∪ range VL ∪
        ⋃ m : ιM, (fun u : ιU ↦ VM m ∩ U u) '' (FM m : Set ιU)
    ∀ x ∈ W, ∃ N : Set Space, IsOpen N ∧ x ∈ N ∧ {v ∈ 𝒱 | (v ∩ N).Nonempty}.Finite := by
  intro 𝒱 x hxW
  obtain ⟨v₀, hv₀, hxv₀⟩ := mem_sUnion.1 (hcov x hxW)
  rcases hv₀ with ((hv0 | hvK) | hvL) | hvM
  · split_ifs at hv0 with h0
    · rw [mem_singleton_iff.1 hv0] at hxv₀
      refine ⟨{p0}, h0o, hxv₀, (finite_singleton {p0}).subset ?_⟩
      rintro v ⟨hv, ⟨D, hDv, hD0⟩⟩
      rcases hv with ((h1 | h2) | h3) | h4
      · simpa [h0] using h1
      · obtain ⟨k, rfl⟩ := h2; exact False.elim ((disjoint_left.1 (h0K k)) hD0 hDv)
      · obtain ⟨i, rfl⟩ := h3; exact False.elim ((disjoint_left.1 (h0L i)) hD0 hDv)
      · obtain ⟨m, hm⟩ := mem_iUnion.1 h4; obtain ⟨u, _, rfl⟩ := hm
        exact False.elim ((disjoint_left.1 (h0M m)) hD0 hDv.1)
    · exact False.elim hv0
  · obtain ⟨k, rfl⟩ := hvK
    refine ⟨VK k, hKo k, hxv₀, (finite_singleton (VK k)).subset ?_⟩
    rintro v ⟨hv, ⟨D, hDv, hDk⟩⟩
    rcases hv with ((h1 | h2) | h3) | h4
    · split_ifs at h1
      · rw [mem_singleton_iff.1 h1] at hDv
        exact False.elim ((disjoint_left.1 (h0K k)) hDv hDk)
      · exact False.elim h1
    · obtain ⟨k', rfl⟩ := h2
      by_cases hEq : k' = k
      · rw [hEq]; rfl
      · exact False.elim ((disjoint_left.1 (hKdisj hEq)) hDv hDk)
    · obtain ⟨i, rfl⟩ := h3; exact False.elim ((disjoint_left.1 (hKL k i)) hDk hDv)
    · obtain ⟨m, hm⟩ := mem_iUnion.1 h4; obtain ⟨u, _, rfl⟩ := hm
      exact False.elim ((disjoint_left.1 (hMK m k)) hDv.1 hDk)
  · obtain ⟨i, rfl⟩ := hvL
    refine ⟨VL i, hLo i, hxv₀, (finite_singleton (VL i)).subset ?_⟩
    rintro v ⟨hv, ⟨D, hDv, hDi⟩⟩
    rcases hv with ((h1 | h2) | h3) | h4
    · split_ifs at h1
      · rw [mem_singleton_iff.1 h1] at hDv
        exact False.elim ((disjoint_left.1 (h0L i)) hDv hDi)
      · exact False.elim h1
    · obtain ⟨k, rfl⟩ := h2; exact False.elim ((disjoint_left.1 (hKL k i)) hDv hDi)
    · obtain ⟨j, rfl⟩ := h3
      by_cases hEq : j = i
      · rw [hEq]; rfl
      · exact False.elim ((disjoint_left.1 (hLdisj hEq)) hDv hDi)
    · obtain ⟨m, hm⟩ := mem_iUnion.1 h4; obtain ⟨u, _, rfl⟩ := hm
      exact False.elim ((disjoint_left.1 (hML m i)) hDv.1 hDi)
  · obtain ⟨m, hm⟩ := mem_iUnion.1 hvM
    obtain ⟨u₀, _, rfl⟩ := hm
    refine ⟨VM m, hMo m, hxv₀.1, ((FM m).finite_toSet.image fun u ↦ VM m ∩ U u).subset ?_⟩
    rintro v ⟨hv, ⟨D, hDv, hDm⟩⟩
    rcases hv with ((h1 | h2) | h3) | h4
    · split_ifs at h1
      · rw [mem_singleton_iff.1 h1] at hDv
        exact False.elim ((disjoint_left.1 (h0M m)) hDv hDm)
      · exact False.elim h1
    · obtain ⟨k, rfl⟩ := h2; exact False.elim ((disjoint_left.1 (hMK m k)) hDm hDv)
    · obtain ⟨i, rfl⟩ := h3; exact False.elim ((disjoint_left.1 (hML m i)) hDm hDv)
    · obtain ⟨m', hm'⟩ := mem_iUnion.1 h4; obtain ⟨u, huF, rfl⟩ := hm'
      have hEq : m' = m := by
        by_contra hne
        exact (disjoint_left.1 (hMdisj hne)) hDv.1 hDm
      subst hEq
      exact ⟨u, huF, rfl⟩

/-- The empty chain in `TodorcevicCorsonCompact.Space`. -/
private def emptyChain : Space :=
  ⟨fun _ ↦ false, fun _ _ h ↦ False.elim (Bool.false_ne_true h),
    fun _ _ h ↦ False.elim (Bool.false_ne_true h)⟩

/-- `{emptyChain}` is clopen in `TodorcevicCorsonCompact.Space`. -/
private theorem isClopen_singleton_emptyChain : IsClopen ({emptyChain} : Set Space) := by
  have heq : ({emptyChain} : Set Space) = (cone emptyNode)ᶜ := by
    ext D
    simp only [mem_singleton_iff, mem_compl_iff, cone, mem_ofPred_eq]
    constructor
    · rintro rfl; simp [emptyChain]
    · intro h; apply Subtype.ext; funext t
      exact Bool.eq_false_iff.2 fun hDt ↦ h (D.property.2 emptyNode t hDt (emptyNode_le t))
  rw [heq]
  exact (isClopen_cone emptyNode).compl

/-- Any immediate extension `s` of `k` with `¬(cone s ⊆ W)` must belong to `F` whenever
`wedge k F ⊆ W` and `F` consists of immediate extensions of `k`. -/
private theorem mem_finset_of_immExtend_not_cone {W : Set Space} {k s : T} {F : Finset T}
    (hFimm : ∀ r ∈ F, k < r ∧ ∀ v : T, v ≤ r → v ≤ k ∨ v = r)
    (hFW : wedge k F ⊆ W) (hks : k < s) (himm : ∀ v : T, v ≤ s → v ≤ k ∨ v = s)
    (hsR : ¬(cone s ⊆ W)) : s ∈ F := by
  by_contra hsnot
  apply hsR
  intro D hDs
  apply hFW
  refine ⟨D.property.2 k s hDs hks.le, fun r hrF ↦ Bool.eq_false_iff.2 fun hDr ↦ ?_⟩
  have hr_imm := hFimm r hrF
  rcases D.property.1 r s hDr hDs with hrs | hsr
  · rcases himm r hrs with hrk | rfl
    · exact hr_imm.1.not_ge hrk
    · exact hsnot hrF
  · rcases hr_imm.2 s hsr with hsk | rfl
    · exact hks.not_ge hsk
    · exact hsnot hrF

/-- Every open cover `𝒰` of an open subset `W ⊆ TodorcevicCorsonCompact.Space` admits a locally
finite (in `W`) open refinement covering `W`. -/
private theorem open_subspace_paracompact (W : Set Space) (hWo : IsOpen W) :
    ParacompactSpace W := by
  classical
  refine paracompactSpace_iff_sets.2 fun 𝒰W h𝒰Wo h𝒰Wcov ↦ ?_
  have hlift : ∀ u : 𝒰W, ∃ V : Set Space, IsOpen V ∧ V ⊆ W ∧ Subtype.val ⁻¹' V = u.val := by
    intro u
    obtain ⟨V₀, hV₀o, hpre⟩ := isOpen_induced_iff.1 (h𝒰Wo u.val u.property)
    refine ⟨V₀ ∩ W, hV₀o.inter hWo, inter_subset_right, ?_⟩
    ext w
    change (w.val ∈ V₀ ∧ w.val ∈ W) ↔ w ∈ u.val
    rw [← hpre]; simp [w.property]
  choose U hUo hUW hUpre using hlift
  have hUcov : ∀ x ∈ W, ∃ u : 𝒰W, x ∈ U u := fun x hxW ↦ by
    obtain ⟨u, hu, hxu⟩ := mem_sUnion.1 (h𝒰Wcov.symm ▸ mem_univ (⟨x, hxW⟩ : W))
    refine ⟨⟨u, hu⟩, ?_⟩
    have hmem : (⟨x, hxW⟩ : W) ∈ (⟨u, hu⟩ : 𝒰W).val := hxu
    rw [← hUpre ⟨u, hu⟩] at hmem
    exact hmem
  let M : Set T := {t : T | cone t ⊆ W}
  let R : Set T := Mᶜ
  let M_min : Set T := {m ∈ M | ∀ t : T, t < m → t ∉ M}
  have hM_min_ex : ∀ t ∈ M, ∃ m ∈ M_min, m ≤ t := by
    intro t htM
    obtain ⟨m, ⟨hmt, hmM⟩, hmMin⟩ := exists_min_le (P := {u : T | u ≤ t ∧ u ∈ M})
      (fun _ h ↦ h.1) ⟨t, le_rfl, htM⟩
    exact ⟨m, ⟨hmM, fun u hum huM ↦ hum.not_ge (hmMin u ⟨hum.le.trans hmt, huM⟩)⟩, hmt⟩
  have hM_min_disj : Pairwise fun m₁ m₂ : M_min ↦ Disjoint (cone m₁.val) (cone m₂.val) := by
    intro m₁ m₂ hne; rw [disjoint_left]; intro D hD1 hD2
    rcases D.property.1 m₁.val m₂.val hD1 hD2 with hle | hle
    · exact m₂.property.2 m₁.val (lt_of_le_of_ne hle fun h ↦ hne (Subtype.ext h)) m₁.property.1
    · exact m₁.property.2 m₂.val
        (lt_of_le_of_ne hle fun h ↦ hne (Subtype.ext h.symm)) m₂.property.1
  let K₁ : Set T := {k ∈ R | principal k ∈ W}
  have hK₁_wedge : ∀ k : K₁, ∃ (u : 𝒰W) (F : Finset T),
      (∀ s ∈ F, k.val < s ∧ ∀ v : T, v ≤ s → v ≤ k.val ∨ v = s) ∧ wedge k.val F ⊆ U u := by
    intro k
    obtain ⟨u, hku⟩ := hUcov (principal k.val) k.property.2
    obtain ⟨F, hFimm, hFsub⟩ := exists_wedge_subset_of_principal (hUo u) hku
    exact ⟨u, F, hFimm, hFsub⟩
  choose uK FK hFK_imm hFK_sub using hK₁_wedge
  have hFK_contains_R : ∀ (k : K₁) (s : T),
      k.val < s → (∀ v : T, v ≤ s → v ≤ k.val ∨ v = s) → ¬(cone s ⊆ W) → s ∈ FK k :=
    fun k _ hks himm hsR ↦
      mem_finset_of_immExtend_not_cone (hFK_imm k) ((hFK_sub k).trans (hUW (uK k))) hks himm hsR
  let L₁ : Set T := {w ∈ R | ∃ (t : T) (u : 𝒰W), t < w ∧ slice t w ⊆ U u}
  choose tL uL htL_lt hL_sub using fun w : L₁ ↦ w.property.2
  have hL_W : ∀ w : L₁, slice (tL w) w.val ⊆ W := fun w ↦ (hL_sub w).trans (hUW (uL w))
  obtain ⟨ιL, pieceL, ownerL, hpieceL_clopen, hpieceL_slice, hpieceL_disj, hpieceL_cov⟩ :=
    disjointify_slices hL_W htL_lt (fun w ↦ w.property.1)
  have hEmpty_clopen : IsClopen ({emptyChain} : Set Space) := isClopen_singleton_emptyChain
  let W_L : Set Space := ⋃ w : L₁, slice (tL w) w.val
  let K₁' : Set K₁ := {k : K₁ | Disjoint (wedge k.val (FK k)) W_L}
  let W_Z : Set Space :=
    (if emptyChain ∈ W then {emptyChain} else ∅) ∪ (⋃ k ∈ K₁', wedge k.val (FK k)) ∪ W_L
  have hM_vs_WZ : ∀ m : M_min, cone m.val ⊆ W_Z ∨ Disjoint (cone m.val) W_Z := fun m ↦
    cone_vs_WZ_dichotomy (K₁' := K₁') (fun k : K₁ ↦ k.property.1) hFK_imm
      (fun w : L₁ ↦ w.property.1) htL_lt (fun _ ↦ rfl) m.property.1
  let M_min' : Set M_min := {m : M_min | Disjoint (cone m.val) W_Z}
  have hM_fin : ∀ m : M_min', ∃ F : Finset 𝒰W, cone m.val.val ⊆ ⋃ u ∈ F, U u := fun m ↦
    ((isClopen_cone m.val.val).isClosed.isCompact).elim_finite_subcover U hUo fun D hD ↦
      let ⟨u, hu⟩ := hUcov D (m.val.property.1 hD); mem_iUnion.2 ⟨u, hu⟩
  choose FM hFM_cov using hM_fin
  let VK : K₁' → Set Space := fun k ↦ wedge k.val.val (FK k.val)
  let VM : M_min' → Set Space := fun m ↦ cone m.val.val
  let 𝒱 : Set (Set Space) :=
    (if emptyChain ∈ W then { {emptyChain} } else ∅) ∪ range VK ∪ range pieceL ∪
      ⋃ m : M_min', (fun u : 𝒰W ↦ VM m ∩ U u) '' (FM m : Set 𝒰W)
  have h𝒱cov : ∀ x ∈ W, x ∈ ⋃₀ 𝒱 := by
    intro x hxW
    refine mem_sUnion.2 ?_
    by_cases hxM : ∃ t : T, x.val t = true ∧ t ∈ M
    · obtain ⟨t, hxt, htM⟩ := hxM
      obtain ⟨m, hmMin, hmt⟩ := hM_min_ex t htM
      have hxm : x ∈ cone m := x.property.2 m t hxt hmt
      rcases hM_vs_WZ ⟨m, hmMin⟩ with hsub | hdisj
      · rcases hsub hxm with (hx0 | hxK) | hxL
        · exfalso; split_ifs at hx0
          · have hEq : x = emptyChain := mem_singleton_iff.1 hx0
            rw [hEq] at hxm; exact Bool.false_ne_true hxm
          · exact hx0
        · obtain ⟨k, hk', hxk⟩ := mem_iUnion₂.1 hxK
          exact ⟨VK ⟨k, hk'⟩, Or.inl (Or.inl (Or.inr ⟨⟨k, hk'⟩, rfl⟩)), hxk⟩
        · obtain ⟨i, hi⟩ := mem_iUnion.1 (hpieceL_cov hxL)
          exact ⟨pieceL i, Or.inl (Or.inr ⟨i, rfl⟩), hi⟩
      · obtain ⟨u, huF, hxu⟩ := mem_iUnion₂.1 (hFM_cov ⟨⟨m, hmMin⟩, hdisj⟩ hxm)
        exact ⟨VM ⟨⟨m, hmMin⟩, hdisj⟩ ∩ U u,
          Or.inr (mem_iUnion.2 ⟨⟨⟨m, hmMin⟩, hdisj⟩, ⟨u, huF, rfl⟩⟩), ⟨hxm, hxu⟩⟩
    · push Not at hxM
      by_cases hxne : ∃ t : T, x.val t = true
      · by_cases hxMax : ∃ k : T, x.val k = true ∧ ∀ t : T, x.val t = true → t ≤ k
        · obtain ⟨k, hxk, hkMax⟩ := hxMax
          have hxeq : x = principal k := by
            apply Subtype.ext; funext t
            cases hxt : x.val t <;> cases hpk : (principal k).val t
            · rfl
            · exact False.elim (Bool.false_ne_true
                (hxt.symm.trans (x.property.2 t k hxk ((principal_apply k t).1 hpk))))
            · exact False.elim (Bool.false_ne_true
                (hpk.symm.trans ((principal_apply k t).2 (hkMax t hxt))))
            · rfl
          let k₁ : K₁ := ⟨k, hxM k hxk, hxeq ▸ hxW⟩
          have hxin : x ∈ wedge k (FK k₁) := by
            rw [hxeq]
            exact ⟨(principal_apply k k).2 le_rfl, fun s hsF ↦ Bool.eq_false_iff.2 fun hle ↦
              (hFK_imm k₁ s hsF).1.not_ge ((principal_apply k s).1 hle)⟩
          by_cases hdisj : Disjoint (wedge k (FK k₁)) W_L
          · exact ⟨VK ⟨k₁, hdisj⟩, Or.inl (Or.inl (Or.inr ⟨⟨k₁, hdisj⟩, rfl⟩)), hxin⟩
          · rw [Set.not_disjoint_iff] at hdisj
            obtain ⟨D, hDk, hDL⟩ := hdisj
            obtain ⟨w, hDw⟩ := mem_iUnion.1 hDL
            rcases wedge_vs_slice_dichotomy k₁.property.1 w.property.1 (htL_lt w) (hL_W w)
                (hFK_contains_R k₁) with hsub | hdisj'
            · obtain ⟨i, hi⟩ := mem_iUnion.1 (hpieceL_cov (mem_iUnion.2 ⟨w, hsub hxin⟩))
              exact ⟨pieceL i, Or.inl (Or.inr ⟨i, rfl⟩), hi⟩
            · exact False.elim ((disjoint_left.1 hdisj') hDk hDw)
        · have hxnoMax : ∀ t : T, x.val t = true → ∃ t' : T, x.val t' = true ∧ t < t' := by
            intro t hxt
            have hnot : ¬(∀ u : T, x.val u = true → u ≤ t) := fun h ↦ hxMax ⟨t, hxt, h⟩
            push Not at hnot
            obtain ⟨t', ht', hnotle⟩ := hnot
            rcases x.property.1 t t' hxt ht' with hle | hle
            · exact ⟨t', ht', lt_of_le_of_ne hle fun heq ↦ hnotle (heq ▸ le_rfl)⟩
            · exact False.elim (hnotle hle)
          obtain ⟨u, hxu⟩ := hUcov x hxW
          rcases limit_chain_canonical_nhd (hUo u) hxu hxne hxnoMax with
            ⟨t, hxt, htU⟩ | ⟨w, t, rfl, htw, hswU⟩
          · exact False.elim (hxM t hxt (htU.trans (hUW u)))
          · have hwR : w ∈ R := fun hcw ↦ hxM t ((strictPrincipal_apply w t).2 ⟨htw.le, htw.ne⟩)
              fun D hDt ↦ by
                cases hDw : D.val w
                · exact (hswU.trans (hUW u)) ⟨hDt, hDw⟩
                · exact hcw hDw
            let w₁ : L₁ := ⟨w, hwR, t, u, htw, hswU⟩
            have hxin : strictPrincipal w ∈ W_L := mem_iUnion.2 ⟨w₁,
              (strictPrincipal_apply w (tL w₁)).2 ⟨(htL_lt w₁).le, (htL_lt w₁).ne⟩,
              Bool.eq_false_iff.2 fun h ↦ ((strictPrincipal_apply w w).1 h).2 rfl⟩
            obtain ⟨i, hi⟩ := mem_iUnion.1 (hpieceL_cov hxin)
            exact ⟨pieceL i, Or.inl (Or.inr ⟨i, rfl⟩), hi⟩
      · push Not at hxne
        have hxeq : x = emptyChain := by
          apply Subtype.ext; funext t; exact Bool.eq_false_iff.2 (hxne t)
        have h0W : emptyChain ∈ W := hxeq ▸ hxW
        exact ⟨{emptyChain}, Or.inl (Or.inl (Or.inl (by simp [h0W]))), hxeq⟩
  have h𝒱lf := locallyFinite_four_blocks hEmpty_clopen.isOpen (fun k ↦ (isClopen_wedge _ _).isOpen)
    (fun i ↦ (hpieceL_clopen i).isOpen) (fun m ↦ (isClopen_cone _).isOpen)
    (fun a b hab ↦ wedge_pairwiseDisjoint (fun k : K₁ ↦ k.property.1) hFK_contains_R
      (fun h ↦ hab (Subtype.ext h)))
    hpieceL_disj (fun a b hab ↦ hM_min_disj (fun h ↦ hab (Subtype.ext h)))
    (fun k ↦ disjoint_singleton_left.2 fun h ↦ Bool.false_ne_true h.1)
    (fun i ↦ disjoint_singleton_left.2 fun h ↦ Bool.false_ne_true (hpieceL_slice i h).1)
    (fun m ↦ disjoint_singleton_left.2 fun h ↦ Bool.false_ne_true h)
    (fun k i ↦ k.property.mono_right ((hpieceL_slice i).trans
      (subset_iUnion (fun w : L₁ ↦ slice (tL w) w.val) (ownerL i))))
    (fun m k ↦ m.property.mono_right
      (fun D hD ↦ Or.inl (Or.inr (mem_iUnion₂.2 ⟨k.val, k.property, hD⟩))))
    (fun m i ↦ m.property.mono_right ((hpieceL_slice i).trans
      ((subset_iUnion (fun w : L₁ ↦ slice (tL w) w.val) (ownerL i)).trans subset_union_right)))
    h𝒱cov
  refine ⟨(fun v : Set Space ↦ (Subtype.val : W → Space) ⁻¹' v) '' 𝒱, ?_, ?_, ?_, ?_⟩
  · rintro _ ⟨v, hv, rfl⟩
    rcases hv with ((hv0 | ⟨k, rfl⟩) | ⟨i, rfl⟩) | hvM
    · split_ifs at hv0
      · rw [mem_singleton_iff.1 hv0]; exact hEmpty_clopen.isOpen.preimage continuous_subtypeVal
      · exact False.elim hv0
    · exact (isClopen_wedge _ _).isOpen.preimage continuous_subtypeVal
    · exact (hpieceL_clopen i).isOpen.preimage continuous_subtypeVal
    · obtain ⟨m, hm⟩ := mem_iUnion.1 hvM
      obtain ⟨u, _, rfl⟩ := hm
      exact ((isClopen_cone _).isOpen.inter (hUo u)).preimage continuous_subtypeVal
  · refine eq_univ_of_forall fun w ↦ ?_
    obtain ⟨v, hv, hxv⟩ := mem_sUnion.1 (h𝒱cov w.val w.property)
    exact mem_sUnion.2 ⟨Subtype.val ⁻¹' v, ⟨v, hv, rfl⟩, hxv⟩
  · rw [locallyFinite_subtype_iff]
    intro w
    obtain ⟨N, hNo, hwN, hNfin⟩ := h𝒱lf w.val w.property
    refine ⟨Subtype.val ⁻¹' N, (hNo.preimage continuous_subtypeVal).mem_nhds hwN, ?_⟩
    refine (hNfin.image (fun v : Set Space ↦ (Subtype.val : W → Space) ⁻¹' v)).subset ?_
    rintro _ ⟨⟨v, hv, rfl⟩, ⟨z, hzv, hzN⟩⟩
    exact ⟨v, ⟨hv, ⟨z.val, hzv, hzN⟩⟩, rfl⟩
  · rintro _ ⟨v, hv, rfl⟩
    have hex : ∃ u : 𝒰W, v ⊆ U u := by
      rcases hv with ((hv0 | ⟨k, rfl⟩) | ⟨i, rfl⟩) | hvM
      · split_ifs at hv0 with h0
        · rw [mem_singleton_iff.1 hv0]
          obtain ⟨u, hu⟩ := hUcov emptyChain h0; exact ⟨u, singleton_subset_iff.2 hu⟩
        · exact False.elim hv0
      · exact ⟨uK k.val, hFK_sub k.val⟩
      · exact ⟨uL (ownerL i), (hpieceL_slice i).trans (hL_sub (ownerL i))⟩
      · obtain ⟨m, hm⟩ := mem_iUnion.1 hvM; obtain ⟨u, _, rfl⟩ := hm; exact ⟨u, inter_subset_right⟩
    obtain ⟨u, hvu⟩ := hex
    refine ⟨u.val, u.property, fun w hw ↦ ?_⟩
    have : w ∈ Subtype.val ⁻¹' U u := hvu hw
    rwa [hUpre u] at this

end TodorcevicCorsonCompactHereditary

/-- Todorčević's ZFC Corson non-Eberlein compactum is hereditarily paracompact. -/
theorem todorcevicCorsonCompact_hereditarilyParacompact :
    HereditarilyParacompactSpace TodorcevicCorsonCompact.Space :=
  TodorcevicCorsonCompactHereditary.hereditarilyParacompact_of_open_paracompact
    TodorcevicCorsonCompactHereditary.open_subspace_paracompact

/-- Todorčević's ZFC Corson non-Eberlein compactum is completely normal. -/
theorem todorcevicCorsonCompact_completelyNormal :
    CompletelyNormalSpace TodorcevicCorsonCompact.Space :=
  have : HereditarilyParacompactSpace TodorcevicCorsonCompact.Space :=
    todorcevicCorsonCompact_hereditarilyParacompact
  CompactHausdorff.hereditarilyParacompact_t2_completelyNormal

/-! ### Target 4: `OnePoint RationalSequence` (`RationalSequenceCompactification`) -/

/-- Helper: a sequence `u : ℕ → RationalSequence` tending to `cocompact` converges to `∞` in
`OnePoint RationalSequence`. -/
private theorem rationalSequence_tendsto_infty_of_finite {u : ℕ → RationalSequence}
    (hu : ∀ y : RationalSequence, {k : ℕ | u k ∈ RationalSequence.basicNhd y 0}.Finite) :
    Tendsto (fun k ↦ (u k : OnePoint RationalSequence)) atTop (𝓝 ∞) := by
  have hc := RationalSequence.tendsto_cocompact_of_finite hu
  refine OnePoint.hasBasis_nhds_infty.tendsto_right_iff.2 fun K hK ↦ ?_
  have hev : ∀ᶠ k in atTop, u k ∈ Kᶜ :=
    (hasBasis_cocompact.tendsto_right_iff.1 hc) K hK.2
  exact hev.mono fun k hk ↦ Or.inl ⟨u k, hk, rfl⟩

/-- Helper for `rationalSequenceCompactification_frechetUrysohn`: a bounded subset `Q` of
`RationalSequence` not covered by finitely many basic neighbourhoods contains a sequence leaving
every basic neighbourhood. -/
private theorem rationalSequence_exists_seq_of_bounded_not_fin_covered {Q : Set RationalSequence}
    (hQ : ∀ F : Finset RationalSequence, ¬(Q ⊆ ⋃ y ∈ F, RationalSequence.basicNhd y 0))
    {R : ℝ} (hbd : ∀ q ∈ Q, |RationalSequence.toReal q| ≤ R) :
    ∃ u : ℕ → RationalSequence, (∀ k, u k ∈ Q) ∧
      ∀ y : RationalSequence, {k : ℕ | u k ∈ RationalSequence.basicNhd y 0}.Finite := by
  classical
  let K : Set ℝ := closure (RationalSequence.toReal '' Q)
  have hKsub : K ⊆ Set.Icc (-R) R :=
    closure_minimal (by
      rintro _ ⟨q, hq, rfl⟩
      exact abs_le.1 (hbd q hq)) isClosed_Icc
  have hKk : IsCompact K := isCompact_Icc.of_isClosed_subset isClosed_closure hKsub
  have hexL : ∃ L ∈ K,
      L ∈ closure (RationalSequence.toReal ''
        (Q \ RationalSequence.basicNhd (RationalSequence.toReal.symm L) 0)) := by
    by_contra hno
    push Not at hno
    let W : ℝ → Set ℝ := fun L ↦
      (closure (RationalSequence.toReal ''
        (Q \ RationalSequence.basicNhd (RationalSequence.toReal.symm L) 0)))ᶜ
    have hWo : ∀ L : ℝ, IsOpen (W L) := fun L ↦ isClosed_closure.isOpen_compl
    obtain ⟨F, hF⟩ := hKk.elim_finite_subcover W hWo fun L hLK ↦ mem_iUnion.2 ⟨L, hno L hLK⟩
    refine hQ (F.image RationalSequence.toReal.symm) fun q hqQ ↦ ?_
    obtain ⟨L, hLF, hqWL⟩ := mem_iUnion₂.1 (hF (subset_closure ⟨q, hqQ, rfl⟩))
    refine mem_iUnion₂.2 ⟨RationalSequence.toReal.symm L, Finset.mem_image.2 ⟨L, hLF, rfl⟩, ?_⟩
    by_contra hnot
    exact hqWL (subset_closure ⟨q, ⟨hqQ, hnot⟩, rfl⟩)
  obtain ⟨L, -, hLcl⟩ := hexL
  let S : Set RationalSequence := Q \ RationalSequence.basicNhd (RationalSequence.toReal.symm L) 0
  have hLnot : L ∉ RationalSequence.toReal '' S := by
    rintro ⟨q, hqS, hqL⟩
    have hqeq : q = RationalSequence.toReal.symm L := by
      rw [← hqL]; exact (RationalSequence.toReal.symm_apply_apply q).symm
    exact hqS.2 (hqeq ▸ RationalSequence.mem_basicNhd_self _ 0)
  have hpick : ∀ r : ℝ, 0 < r →
      ∃ q ∈ S, 0 < |RationalSequence.toReal q - L| ∧ |RationalSequence.toReal q - L| < r := by
    intro r hr
    obtain ⟨z, hzB, q, hqS, rfl⟩ :=
      mem_closure_iff.1 hLcl (Metric.ball L r) Metric.isOpen_ball (Metric.mem_ball_self hr)
    have hne : RationalSequence.toReal q ≠ L := fun h ↦ hLnot ⟨q, hqS, h⟩
    exact ⟨q, hqS, abs_pos.2 (sub_ne_zero.2 hne), by simpa [Real.dist_eq] using hzB⟩
  let St := {q : RationalSequence // q ∈ S ∧ 0 < |RationalSequence.toReal q - L|}
  let st0 : St :=
    let h0 := hpick 1 zero_lt_one
    ⟨Classical.choose h0, (Classical.choose_spec h0).1, (Classical.choose_spec h0).2.1⟩
  let nextSt : ℕ → St → St := fun n st ↦
    let r : ℝ := min (1 / ((n : ℝ) + 2)) |RationalSequence.toReal st.val - L|
    have hr : 0 < r := lt_min (by positivity) st.property.2
    let h := hpick r hr
    ⟨Classical.choose h, (Classical.choose_spec h).1, (Classical.choose_spec h).2.1⟩
  let seqSt : ℕ → St := Nat.rec st0 nextSt
  let v : ℕ → RationalSequence := fun n ↦ (seqSt n).val
  have hvS : ∀ n, v n ∈ S := fun n ↦ (seqSt n).property.1
  have hv_lt : ∀ n, |RationalSequence.toReal (v (n + 1)) - L| <
      min (1 / ((n : ℝ) + 2)) |RationalSequence.toReal (v n) - L| := fun n ↦
    (Classical.choose_spec (hpick _ (lt_min (by positivity) (seqSt n).property.2))).2.2
  have hv_anti : StrictAnti fun n ↦ |RationalSequence.toReal (v n) - L| :=
    strictAnti_nat_of_succ_lt fun n ↦ (hv_lt n).trans_le (min_le_right _ _)
  have hv_inj : Injective v := fun a b hab ↦
    hv_anti.injective (congrArg (fun q ↦ |RationalSequence.toReal q - L|) hab)
  have hv_tend : Tendsto (fun n ↦ RationalSequence.toReal (v n)) atTop (𝓝 L) := by
    rw [Metric.tendsto_atTop]
    intro ε hε
    obtain ⟨N, hN⟩ := exists_nat_one_div_lt hε
    refine ⟨N + 1, fun n hn ↦ ?_⟩
    cases n with
    | zero => omega
    | succ m =>
      rw [Real.dist_eq]
      have h1 : |RationalSequence.toReal (v (m + 1)) - L| < 1 / ((m : ℝ) + 2) :=
        (hv_lt m).trans_le (min_le_left _ _)
      have h2 : (1 : ℝ) / ((m : ℝ) + 2) ≤ 1 / ((N : ℝ) + 1) := by
        apply one_div_le_one_div_of_le (by positivity)
        have hNm : N ≤ m := by omega
        have hNmR : (N : ℝ) ≤ (m : ℝ) := Nat.cast_le.2 hNm
        linarith
      exact lt_trans (lt_of_lt_of_le h1 h2) hN
  refine ⟨v, fun k ↦ (hvS k).1, fun y ↦ ?_⟩
  by_cases hyL : y = RationalSequence.toReal.symm L
  · rw [hyL]
    have hempty :
        {k : ℕ | v k ∈ RationalSequence.basicNhd (RationalSequence.toReal.symm L) 0} = ∅ := by
      ext k
      simp only [mem_ofPred_eq, mem_empty_iff_false, iff_false]
      exact (hvS k).2
    rw [hempty]
    exact finite_empty
  · have hne : RationalSequence.toReal y ≠ L := fun h ↦
      hyL (by rw [← h]; exact (RationalSequence.toReal.symm_apply_apply y).symm)
    let δ : ℝ := |RationalSequence.toReal y - L| / 2
    have hδ : 0 < δ := half_pos (abs_pos.2 (sub_ne_zero.2 hne))
    have hfar_fin : {k : ℕ | δ ≤ |RationalSequence.toReal (v k) - L|}.Finite := by
      obtain ⟨N, hN⟩ := Metric.tendsto_atTop.1 hv_tend δ hδ
      refine (finite_lt_nat N).subset fun k hk ↦ ?_
      by_contra hge
      have hlt : |RationalSequence.toReal (v k) - L| < δ := by
        simpa [Real.dist_eq] using hN k (le_of_not_gt hge)
      exact not_lt_of_ge hk hlt
    have hnear_fin :
        {z ∈ RationalSequence.basicNhd y 0 | |RationalSequence.toReal z - L| < δ}.Finite := by
      have hty := RationalSequence.tendsto_approx (RationalSequence.toReal y)
      obtain ⟨N, hN⟩ := Metric.tendsto_atTop.1 hty δ hδ
      refine ((finite_lt_nat N).image (RationalSequence.seq y)).subset ?_
      rintro z ⟨hzEq | ⟨j, -, rfl⟩, hzlt⟩
      · exfalso
        rw [hzEq] at hzlt
        have : |RationalSequence.toReal y - L| = 2 * δ := by dsimp [δ]; ring
        linarith
      · refine ⟨j, ?_, rfl⟩
        by_contra hge
        have h1 : |RationalSequence.toReal (RationalSequence.seq y j) -
            RationalSequence.toReal y| < δ := by
          simpa [Real.dist_eq, RationalSequence.toReal_seq] using hN j (le_of_not_gt hge)
        have htri : |RationalSequence.toReal y - L| ≤
            |RationalSequence.toReal y - RationalSequence.toReal (RationalSequence.seq y j)| +
              |RationalSequence.toReal (RationalSequence.seq y j) - L| := abs_sub_le _ _ _
        rw [abs_sub_comm (RationalSequence.toReal y)
          (RationalSequence.toReal (RationalSequence.seq y j))] at htri
        have : |RationalSequence.toReal y - L| = 2 * δ := by dsimp [δ]; ring
        linarith
    refine (hfar_fin.union (hnear_fin.preimage hv_inj.injOn)).subset fun k hk ↦ ?_
    by_cases hlt : |RationalSequence.toReal (v k) - L| < δ
    · exact Or.inr ⟨hk, hlt⟩
    · exact Or.inl (le_of_not_gt hlt)

/-- The one-point compactification of the rational sequence topology is Fréchet–Urysohn. -/
theorem rationalSequenceCompactification_frechetUrysohn :
    FrechetUrysohnSpace (OnePoint RationalSequence) := by
  classical
  refine ⟨fun A x hx ↦ ?_⟩
  cases x with
  | coe y => exact exists_seq_tendsto_coe_of_firstCountable hx
  | infty =>
    by_cases hinfA : (∞ : OnePoint RationalSequence) ∈ A
    · exact ⟨fun _ ↦ ∞, fun _ ↦ hinfA, tendsto_const_nhds⟩
    let B : Set RationalSequence := ((↑) : RationalSequence → OnePoint RationalSequence) ⁻¹' A
    have hB_not_fin : ∀ F : Finset RationalSequence,
        ¬(B ⊆ ⋃ y ∈ F, RationalSequence.basicNhd y 0) := by
      intro F hsub
      let K : Set RationalSequence := ⋃ y ∈ F, RationalSequence.basicNhd y 0
      have hKk : IsCompact K :=
        F.isCompact_biUnion fun y _ ↦ RationalSequence.isCompact_basicNhd y 0
      have hnhd : ((↑) '' Kᶜ ∪ {∞} : Set (OnePoint RationalSequence)) ∈ 𝓝 ∞ :=
        OnePoint.hasBasis_nhds_infty.mem_of_mem ⟨hKk.isClosed, hKk⟩
      obtain ⟨z, hz1, hz2⟩ := mem_closure_iff_nhds.1 hx _ hnhd
      rcases hz1 with ⟨a, haK, rfl⟩ | rfl
      · exact haK (hsub hz2)
      · exact hinfA hz2
    by_cases hirr : (B ∩ RationalSequence.irrationals).Infinite
    · let e := hirr.natEmbedding
      let u : ℕ → RationalSequence := fun k ↦ (e k).val
      have huB : ∀ k, u k ∈ B := fun k ↦ (e k).property.1
      have huIrr : ∀ k, u k ∈ RationalSequence.irrationals := fun k ↦ (e k).property.2
      have huInj : Injective u := Subtype.val_injective.comp e.injective
      refine ⟨fun k ↦ (u k : OnePoint RationalSequence), huB,
        rationalSequence_tendsto_infty_of_finite fun y ↦ ?_⟩
      refine ((finite_singleton y).preimage huInj.injOn).subset fun k hk ↦ ?_
      exact RationalSequence.basicNhd_inter_irrationals_subset y 0 ⟨hk, huIrr k⟩
    · rw [Set.not_infinite] at hirr
      let Q : Set RationalSequence := B \ RationalSequence.irrationals
      have hQ_not_fin : ∀ F : Finset RationalSequence,
          ¬(Q ⊆ ⋃ y ∈ F, RationalSequence.basicNhd y 0) := by
        intro F hsub
        refine hB_not_fin (F ∪ hirr.toFinset) fun b hbB ↦ ?_
        by_cases hbi : b ∈ RationalSequence.irrationals
        · exact mem_iUnion₂.2 ⟨b, Finset.mem_union_right _ (hirr.mem_toFinset.2 ⟨hbB, hbi⟩),
            RationalSequence.mem_basicNhd_self b 0⟩
        · obtain ⟨y, hyF, hby⟩ := mem_iUnion₂.1 (hsub ⟨hbB, hbi⟩)
          exact mem_iUnion₂.2 ⟨y, Finset.mem_union_left _ hyF, hby⟩
      by_cases hbd : ∃ R : ℝ, ∀ q ∈ Q, |RationalSequence.toReal q| ≤ R
      · obtain ⟨R, hR⟩ := hbd
        obtain ⟨u, huQ, hufin⟩ :=
          rationalSequence_exists_seq_of_bounded_not_fin_covered hQ_not_fin hR
        exact ⟨fun k ↦ (u k : OnePoint RationalSequence), fun k ↦ (huQ k).1,
          rationalSequence_tendsto_infty_of_finite hufin⟩
      · push Not at hbd
        choose u huQ huGt using fun n : ℕ ↦ hbd (n : ℝ)
        refine ⟨fun k ↦ (u k : OnePoint RationalSequence), fun k ↦ (huQ k).1,
          rationalSequence_tendsto_infty_of_finite fun y ↦ ?_⟩
        have hcomp : IsCompact ((fun z ↦ |RationalSequence.toReal z|) ''
            RationalSequence.basicNhd y 0) :=
          (RationalSequence.isCompact_basicNhd y 0).image
            (continuous_abs.comp RationalSequence.continuous_toReal)
        obtain ⟨M, hM⟩ := hcomp.bddAbove
        obtain ⟨N, hN⟩ := exists_nat_gt M
        refine (finite_lt_nat N).subset fun k hk ↦ ?_
        by_contra hge
        have hle : |RationalSequence.toReal (u k)| ≤ M := hM ⟨u k, hk, rfl⟩
        have hgt : (k : ℝ) < |RationalSequence.toReal (u k)| := huGt k
        have hNk : (N : ℝ) ≤ (k : ℝ) := Nat.cast_le.2 (le_of_not_gt hge)
        linarith

/-- The one-point compactification of the rational sequence topology is sequential. -/
theorem rationalSequenceCompactification_sequential :
    SequentialSpace (OnePoint RationalSequence) :=
  have : FrechetUrysohnSpace (OnePoint RationalSequence) :=
    rationalSequenceCompactification_frechetUrysohn
  inferInstance

/-- The one-point compactification of the rational sequence topology has countable tightness. -/
theorem rationalSequenceCompactification_countablyTight :
    CountablyTightSpace (OnePoint RationalSequence) :=
  have : SequentialSpace (OnePoint RationalSequence) :=
    rationalSequenceCompactification_sequential
  CompactHausdorff.sequential_countablyTight

/-- The one-point compactification of the rational sequence topology is radial. -/
theorem rationalSequenceCompactification_radial :
    RadialSpace (OnePoint RationalSequence) :=
  have : FrechetUrysohnSpace (OnePoint RationalSequence) :=
    rationalSequenceCompactification_frechetUrysohn
  CompactHausdorff.frechetUrysohn_radial

/-- The one-point compactification of the rational sequence topology is not hereditarily
separable: the irrationals form an uncountable discrete subspace. -/
theorem rationalSequenceCompactification_not_hereditarilySeparable :
    ¬HereditarilySeparableSpace (OnePoint RationalSequence) := by
  intro hhs
  let S : Set (OnePoint RationalSequence) :=
    ((↑) : RationalSequence → OnePoint RationalSequence) '' RationalSequence.irrationals
  have : SeparableSpace S := hhs.out S
  have hdisc : IsDiscrete S := by
    refine isDiscrete_iff_forall_mem_exists_isOpen.2 ?_
    rintro _ ⟨x, hxI, rfl⟩
    refine ⟨((↑) : RationalSequence → _) '' RationalSequence.basicNhd x 0,
      OnePoint.isOpenEmbedding_coe.isOpenMap _ (RationalSequence.isOpen_basicNhd x 0),
      subset_antisymm ?_ (singleton_subset_iff.2 ⟨⟨x, RationalSequence.mem_basicNhd_self x 0, rfl⟩,
        ⟨x, hxI, rfl⟩⟩)⟩
    rintro _ ⟨⟨y, hyB, rfl⟩, ⟨z, hzI, hzy⟩⟩
    have hyz : y = z := OnePoint.coe_injective hzy.symm
    have hyx : y = x := mem_singleton_iff.1
      (RationalSequence.basicNhd_inter_irrationals_subset x 0 ⟨hyB, hyz ▸ hzI⟩)
    rw [hyx]
    rfl
  have : DiscreteTopology S := hdisc.to_subtype
  have hSc : Countable S := separableSpace_iff_countable.1 inferInstance
  have hSset : S.Countable := Set.countable_coe_iff.1 hSc
  exact RationalSequence.not_countable_irrationals
    ((hSset.preimage OnePoint.coe_injective).mono (subset_preimage_image _ _))

/-- `OnePoint RationalSequence` has cardinality at most `𝔠`. -/
theorem rationalSequenceCompactification_cardinalityAtMostContinuum :
    #(OnePoint RationalSequence) ≤ 𝔠 := by
  refine cardinal_onePoint_le_continuum ?_
  rw [(Cardinal.mk_congr RationalSequence.toReal).trans Cardinal.mk_real]

/-- `OnePoint RationalSequence` has weight at most `𝔠`. -/
theorem rationalSequenceCompactification_weightAtMostContinuum :
    WeightAtMostContinuum (OnePoint RationalSequence) :=
  CompactHausdorff.compact_t2_cardinalityAtMostContinuum_weight
    rationalSequenceCompactification_cardinalityAtMostContinuum

end TopologyByExample

end

end _Consolidated_003

-- Source: TopologyByExample.Theorems.CompactHausdorffExistingHarvest
section _Consolidated_004

/-!
# Harvesting Compact Hausdorff study properties on existing spaces

This file establishes missing Compact Hausdorff study properties on existing spaces in the
repository:

* `tychonoffPlank_not_radial`: the Tychonoff plank `(ω₁ + 1) × (ω + 1)` is not radial.
* `helly_not_hereditarilySeparable`: Helly space is not hereditarily separable.
* `cantorSet_linearlyOrderable`: the Cantor set `ℕ → Bool` is linearly orderable (via the
  lexicographic order).
* `alexandroffSquare_eberleinCompact`: the Alexandroff square is Eberlein compact.
* `longCircle_not_countablyTight`, `longCircle_radial`: the long circle is radial but not
  countably tight.
* `doubleArrow_not_corsonCompact`, `lexicographicSquare_not_corsonCompact`,
  `lexicographicHilbertCube_not_corsonCompact`, `coneLexicographicSquare_not_corsonCompact`:
  failure of Corson compactness via closed embeddings of the double arrow.
* `compactSuslinInterval_linearlyOrderable`, `compactSuslinInterval_cardinalityAtMostContinuum`,
  `compactSuslinInterval_weightAtMostContinuum`, `compactSuslinInterval_not_corsonCompact`:
  orderability, cardinality/weight bounds, and failure of Corson compactness (via a general
  retraction theorem `corsonCompact_connected_linearlyOrderable_separable`) for the compact
  Suslin interval.

This file was written by Gemini (Google's AI model) working under the direction of David R.
MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology Cardinal TopologicalSpace Function OnePoint

namespace TopologyByExample.CompactHausdorff

universe u

/-! ### General transfer helpers -/

/-- A closed continuous surjection preserves radiality. -/
theorem radialSpace_of_isClosedMap_surjective {Y X : Type u} [TopologicalSpace Y]
    [TopologicalSpace X] [RadialSpace Y] {q : Y → X} (hq_cont : Continuous q)
    (hq_closed : IsClosedMap q) (hq_surj : Surjective q) : RadialSpace X := ⟨fun A x hx ↦ by
  have hsub : A ⊆ q '' closure (q ⁻¹' A) := fun a ha ↦ by
    obtain ⟨y, rfl⟩ := hq_surj a
    exact ⟨y, subset_closure ha, rfl⟩
  have hcl : closure A ⊆ q '' closure (q ⁻¹' A) :=
    closure_minimal hsub (hq_closed _ isClosed_closure)
  obtain ⟨y, hy_cl, rfl⟩ := hcl hx
  obtain ⟨S, _, _, _, hSA, hStend⟩ := RadialSpace.out (q ⁻¹' A) y hy_cl
  exact exists_wellOrdered_subset_of_net (I := S) (f := fun s ↦ q s.val)
    (fun s ↦ hSA s.property) ((hq_cont.tendsto y).comp hStend)⟩

/-- Any compact space that embeds into a Corson compact space is itself Corson compact. -/
theorem corsonCompactSpace_of_isEmbedding {Y X : Type u} [TopologicalSpace Y] [TopologicalSpace X]
    [CompactSpace Y] [h : CorsonCompactSpace X] {f : Y → X} (hf : IsEmbedding f) :
    CorsonCompactSpace Y := by
  rcases h.out with ⟨_, _, Γ, e, he, hsupp⟩
  exact ⟨⟨inferInstance, hf.t2Space, Γ, e ∘ f, he.comp hf, fun y ↦ hsupp (f y)⟩⟩

/-! ### 1. Tychonoff plank is not radial -/

private theorem tychonoffPlank_onePoint_not_radial :
    ¬RadialSpace (OnePoint OmegaOne × OnePoint ℕ) := by
  intro ⟨hRad⟩
  let A : Set (OnePoint OmegaOne × OnePoint ℕ) := {p | p.1 ≠ ∞ ∧ p.2 ≠ ∞}
  have hcl : ((∞ : OnePoint OmegaOne), (∞ : OnePoint ℕ)) ∈ closure A := by
    rw [mem_closure_iff]
    intro U hUo hU
    obtain ⟨V, W, hVo, hWo, hVinf, hWinf, hVW⟩ := isOpen_prod_iff.1 hUo ∞ ∞ hU
    obtain ⟨b, hb⟩ := TychonoffPlank.exists_forall_lt_mem_of_mem_nhds_infty (hVo.mem_nhds hVinf)
    obtain ⟨j, hj⟩ := exists_gt b
    obtain ⟨n, hn⟩ := (TychonoffPlank.tendsto_coe_nat_infty.eventually (hWo.mem_nhds hWinf)).exists
    exact ⟨(j, n), hVW ⟨hb j hj, hn⟩, ⟨OnePoint.coe_ne_infty j, OnePoint.coe_ne_infty n⟩⟩
  obtain ⟨S, hSne, hSlo, hSwf, hSA, hStend⟩ := hRad A (∞, ∞) hcl
  let _ : LinearOrder S := hSlo
  have : WellFoundedLT S := hSwf
  have : Nonempty S := hSne
  have ha_ex : ∀ n : ℕ, ∃ a : S, ∀ t : S, a ≤ t → t.val.2 ∉ ((↑) : ℕ → OnePoint ℕ) '' Iic n := by
    intro n
    have hK : IsClosed (((↑) : ℕ → OnePoint ℕ) '' Iic n) :=
      ((Set.finite_Iic n).image _).isClosed
    have hUo : IsOpen ((Set.univ : Set (OnePoint OmegaOne)) ×ˢ
        (((↑) : ℕ → OnePoint ℕ) '' Iic n)ᶜ) :=
      isOpen_univ.prod hK.isOpen_compl
    have hinf : ((∞ : OnePoint OmegaOne), (∞ : OnePoint ℕ)) ∈
        (Set.univ : Set (OnePoint OmegaOne)) ×ˢ (((↑) : ℕ → OnePoint ℕ) '' Iic n)ᶜ := by
      refine ⟨trivial, ?_⟩
      rintro ⟨m, _, hm⟩
      exact OnePoint.coe_ne_infty m hm
    obtain ⟨a, ha⟩ := mem_atTop_sets.1 ((tendsto_nhds.1 hStend) _ hUo hinf)
    exact ⟨a, fun t ht ↦ (ha t ht).2⟩
  choose a ha using ha_ex
  have ha_cof : ∀ t : S, ∃ n : ℕ, t ≤ a n := by
    intro t
    cases ht2 : t.val.2 with
    | infty => exact False.elim ((hSA t.property).2 ht2)
    | coe m =>
      refine ⟨m, ?_⟩
      by_contra hlt
      have hle : a m ≤ t := le_of_not_ge hlt
      exact ha m t hle ⟨m, mem_Iic.2 le_rfl, ht2.symm⟩
  have hx_ex : ∀ n : ℕ, ∃ x : OmegaOne, (a n).val.1 = (x : OnePoint OmegaOne) := by
    intro n
    cases h1 : (a n).val.1 with
    | infty => exact False.elim ((hSA (a n).property).1 h1)
    | coe x => exact ⟨x, rfl⟩
  choose x hx using hx_ex
  obtain ⟨b, hb⟩ := OmegaOne.bddAbove_of_countable (countable_range x)
  let e := onePointHomeomorphWithTop OmegaOne
  let V : Set (OnePoint OmegaOne) := e ⁻¹' Ioi (b : WithTop OmegaOne)
  have hVo : IsOpen V := isOpen_Ioi.preimage e.continuous
  have hVinf : (∞ : OnePoint OmegaOne) ∈ V := by
    change (b : WithTop OmegaOne) < e ∞
    rw [onePointHomeomorphWithTop_infty]
    exact WithTop.coe_lt_top b
  obtain ⟨u, hu⟩ := mem_atTop_sets.1 ((tendsto_nhds.1 hStend) (V ×ˢ Set.univ)
    (hVo.prod isOpen_univ) ⟨hVinf, trivial⟩)
  obtain ⟨n, hn⟩ := ha_cof u
  have hanV : (a n).val.1 ∈ V := (hu (a n) hn).1
  rw [hx n] at hanV
  change (b : WithTop OmegaOne) < e (x n) at hanV
  rw [onePointHomeomorphWithTop_coe] at hanV
  exact not_lt_of_ge (hb ⟨n, rfl⟩) (WithTop.coe_lt_coe.1 hanV)

/-- The Tychonoff plank `(ω₁ + 1) × (ω + 1)` is not radial: no well-ordered subset of `ω₁ × ω`
can converge to the corner `(ω₁, ω)`. -/
theorem tychonoffPlank_not_radial :
    ¬RadialSpace (OnePoint OmegaOne × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0})) := fun h ↦
  tychonoffPlank_onePoint_not_radial
    ((Homeomorph.radialSpace_iff TychonoffPlank.onePointHomeomorph).2 h)

/-! ### 2. Helly space is not hereditarily separable -/

/-- Helly space is not hereditarily separable: its subspace of single-jump functions is discrete
and of cardinality continuum, hence not separable. -/
theorem helly_not_hereditarilySeparable : ¬HereditarilySeparableSpace Helly.Space := by
  intro ⟨hHS⟩
  have : SeparableSpace (range Helly.jump) := hHS (range Helly.jump)
  obtain ⟨D, hDc, hDd⟩ := exists_countable_dense (range Helly.jump)
  have hD_eq : D = Set.univ := by
    ext x
    simp only [mem_univ, iff_true]
    obtain ⟨y, hy1, hy2⟩ := hDd.inter_open_nonempty {x} (isOpen_discrete {x}) ⟨x, rfl⟩
    exact (mem_singleton_iff.1 hy1) ▸ hy2
  have hcnt : Countable (range Helly.jump) := countable_univ_iff.1 (hD_eq ▸ hDc)
  exact Cardinal.aleph0_lt_continuum.not_ge (Helly.discrete_jumps.2 ▸ Cardinal.mk_le_aleph0)

/-! ### 3. The Cantor set is linearly orderable -/

private theorem bool_lt_iff {a b : Bool} : a < b ↔ a = false ∧ b = true := by
  cases a <;> cases b <;> decide

private theorem cantor_lex_lt_iff (x y : ℕ → Bool) :
    toLex x < toLex y ↔ ∃ n : ℕ, (∀ i < n, x i = y i) ∧ x n = false ∧ y n = true := by
  constructor
  · rintro ⟨n, hn, hlt⟩
    exact ⟨n, hn, bool_lt_iff.1 hlt⟩
  · rintro ⟨n, hn, hf, ht⟩
    exact ⟨n, hn, bool_lt_iff.2 ⟨hf, ht⟩⟩

private theorem cantor_isOpen_Ioi_lex (a : Lex (ℕ → Bool)) :
    IsOpen {x : ℕ → Bool | a < toLex x} := by
  have hEq : {x : ℕ → Bool | a < toLex x} =
      ⋃ n : ℕ, {x : ℕ → Bool | (∀ i < n, x i = ofLex a i) ∧ ofLex a n = false ∧ x n = true} := by
    ext x
    simp only [mem_ofPred_eq, mem_iUnion]
    have hlt := cantor_lex_lt_iff (ofLex a) x
    rw [toLex_ofLex] at hlt
    rw [hlt]
    constructor
    · rintro ⟨n, hn, ha, hx⟩
      exact ⟨n, fun i hi ↦ (hn i hi).symm, ha, hx⟩
    · rintro ⟨n, hn, ha, hx⟩
      exact ⟨n, fun i hi ↦ (hn i hi).symm, ha, hx⟩
  rw [hEq]
  refine isOpen_iUnion fun n ↦ ?_
  by_cases ha : ofLex a n = false
  · have hEq' : {x : ℕ → Bool | (∀ i < n, x i = ofLex a i) ∧ ofLex a n = false ∧ x n = true} =
        (⋂ i ∈ Finset.range n, (fun x : ℕ → Bool ↦ x i) ⁻¹' {ofLex a i}) ∩
          (fun x : ℕ → Bool ↦ x n) ⁻¹' {true} := by
      ext x
      simp [ha]
    rw [hEq']
    exact (isOpen_biInter_finset fun i _ ↦
      (isOpen_discrete _).preimage (continuous_apply i)).inter
      ((isOpen_discrete _).preimage (continuous_apply n))
  · have hEq' :
        {x : ℕ → Bool | (∀ i < n, x i = ofLex a i) ∧ ofLex a n = false ∧ x n = true} = ∅ := by
      ext x
      simp [ha]
    rw [hEq']
    exact isOpen_empty

private theorem cantor_isOpen_Iio_lex (a : Lex (ℕ → Bool)) :
    IsOpen {x : ℕ → Bool | toLex x < a} := by
  have hEq : {x : ℕ → Bool | toLex x < a} =
      ⋃ n : ℕ, {x : ℕ → Bool | (∀ i < n, x i = ofLex a i) ∧ x n = false ∧ ofLex a n = true} := by
    ext x
    simp only [mem_ofPred_eq, mem_iUnion]
    have hlt := cantor_lex_lt_iff x (ofLex a)
    rw [toLex_ofLex] at hlt
    exact hlt
  rw [hEq]
  refine isOpen_iUnion fun n ↦ ?_
  by_cases ha : ofLex a n = true
  · have hEq' : {x : ℕ → Bool | (∀ i < n, x i = ofLex a i) ∧ x n = false ∧ ofLex a n = true} =
        (⋂ i ∈ Finset.range n, (fun x : ℕ → Bool ↦ x i) ⁻¹' {ofLex a i}) ∩
          (fun x : ℕ → Bool ↦ x n) ⁻¹' {false} := by
      ext x
      simp [ha]
    rw [hEq']
    exact (isOpen_biInter_finset fun i _ ↦
      (isOpen_discrete _).preimage (continuous_apply i)).inter
      ((isOpen_discrete _).preimage (continuous_apply n))
  · have hEq' :
        {x : ℕ → Bool | (∀ i < n, x i = ofLex a i) ∧ x n = false ∧ ofLex a n = true} = ∅ := by
      ext x
      simp [ha]
    rw [hEq']
    exact isOpen_empty

private theorem cantor_cylinder_eq_Icc (x : ℕ → Bool) (N : ℕ) :
    {y : Lex (ℕ → Bool) | ∀ i < N, ofLex y i = x i} =
      Ici (toLex (fun i ↦ if i < N then x i else false)) ∩
        Iic (toLex (fun i ↦ if i < N then x i else true)) := by
  let lo : ℕ → Bool := fun i ↦ if i < N then x i else false
  let hi : ℕ → Bool := fun i ↦ if i < N then x i else true
  ext y
  obtain ⟨y, rfl⟩ := toLex.surjective y
  simp only [mem_ofPred_eq, ofLex_toLex, mem_inter_iff, mem_Ici, mem_Iic]
  constructor
  · intro hy
    constructor
    · by_contra hlt
      obtain ⟨n, _, hyn, hlon⟩ := (cantor_lex_lt_iff y lo).1 (lt_of_not_ge hlt)
      by_cases hnN : n < N
      · have h1 : lo n = x n := by simp [lo, hnN]
        rw [h1, ← hy n hnN, hyn] at hlon
        exact Bool.false_ne_true hlon
      · have h1 : lo n = false := by simp [lo, hnN]
        rw [h1] at hlon
        exact Bool.false_ne_true hlon
    · by_contra hlt
      obtain ⟨n, _, hhin, hyn⟩ := (cantor_lex_lt_iff hi y).1 (lt_of_not_ge hlt)
      by_cases hnN : n < N
      · have h1 : hi n = x n := by simp [hi, hnN]
        rw [h1, ← hy n hnN, hyn] at hhin
        exact Bool.false_ne_true hhin.symm
      · have h1 : hi n = true := by simp [hi, hnN]
        rw [h1] at hhin
        exact Bool.false_ne_true hhin.symm
  · rintro ⟨hlo, hhi⟩ i hiN
    induction i using Nat.strong_induction_on with
    | ind i ih =>
      by_contra hne
      cases hyi : y i with
      | false =>
        have hxi : x i = true := by
          cases hxi' : x i with
          | false => exact False.elim (hne (hyi.trans hxi'.symm))
          | true => rfl
        have hlt : toLex y < toLex lo := (cantor_lex_lt_iff y lo).2
          ⟨i, fun j hj ↦ by simp [lo, hj.trans hiN, ih j hj (hj.trans hiN)],
            hyi, by simp [lo, hiN, hxi]⟩
        exact not_lt_of_ge hlo hlt
      | true =>
        have hxi : x i = false := by
          cases hxi' : x i with
          | false => rfl
          | true => exact False.elim (hne (hyi.trans hxi'.symm))
        have hlt : toLex hi < toLex y := (cantor_lex_lt_iff hi y).2
          ⟨i, fun j hj ↦ by simp [hi, hj.trans hiN, ih j hj (hj.trans hiN)],
            by simp [hi, hiN, hxi], hyi⟩
        exact not_lt_of_ge hhi hlt

private theorem cantor_Ici_lo_isOpen_order (x : ℕ → Bool) (N : ℕ) :
    let _ : TopologicalSpace (Lex (ℕ → Bool)) := Preorder.topology (Lex (ℕ → Bool))
    IsOpen (Ici (toLex (fun i ↦ if i < N then x i else false))) := by
  classical
  let _ : TopologicalSpace (Lex (ℕ → Bool)) := Preorder.topology (Lex (ℕ → Bool))
  have : OrderTopology (Lex (ℕ → Bool)) := ⟨rfl⟩
  let lo : ℕ → Bool := fun i ↦ if i < N then x i else false
  let F : Finset ℕ := (Finset.range N).filter fun i ↦ x i = true
  by_cases hF : F.Nonempty
  · let k : ℕ := F.max' hF
    have hkF : k ∈ F := Finset.max'_mem F hF
    have hkN : k < N := Finset.mem_range.1 (Finset.mem_filter.1 hkF).1
    have hxk : x k = true := (Finset.mem_filter.1 hkF).2
    have hkmax : ∀ i, k < i → lo i = false := by
      intro i hki
      by_cases hiN : i < N
      · simp only [lo, hiN, ite_true]
        cases hxi : x i with
        | false => rfl
        | true =>
          have hiF : i ∈ F := Finset.mem_filter.2 ⟨Finset.mem_range.2 hiN, hxi⟩
          exact False.elim (not_lt_of_ge (Finset.le_max' F i hiF) hki)
      · simp [lo, hiN]
    let pred : ℕ → Bool := fun i ↦ if i < k then x i else if i = k then false else true
    have hEq : Ici (toLex lo) = Ioi (toLex pred) := by
      ext y
      obtain ⟨y, rfl⟩ := toLex.surjective y
      simp only [mem_Ici, mem_Ioi]
      constructor
      · intro hle
        have hlt : toLex pred < toLex lo := (cantor_lex_lt_iff pred lo).2
          ⟨k, fun i hi ↦ by simp [pred, lo, hi, hi.trans hkN],
            by simp [pred], by simp [lo, hkN, hxk]⟩
        exact lt_of_lt_of_le hlt hle
      · intro hlt
        obtain ⟨m, hm, hpm, hym⟩ := (cantor_lex_lt_iff pred y).1 hlt
        by_contra hnot
        obtain ⟨n, _, hyn, hlon⟩ := (cantor_lex_lt_iff y lo).1 (lt_of_not_ge hnot)
        have hmk : m ≤ k := by
          by_contra hgt
          have hpm' : pred m = true := by
            have h1 : ¬m < k := by omega
            have h2 : m ≠ k := by omega
            simp [pred, h1, h2]
          rw [hpm'] at hpm
          exact Bool.false_ne_true hpm.symm
        rcases lt_or_eq_of_le hmk with hmlt | rfl
        · have hpre_lo : ∀ i < m, lo i = y i := fun i hi ↦ by
            have h1 : pred i = y i := hm i hi
            have h2 : pred i = lo i := by simp [pred, lo, hi.trans hmlt, (hi.trans hmlt).trans hkN]
            rw [← h2, h1]
          have hlom : lo m = false := by
            have h1 : pred m = lo m := by simp [pred, lo, hmlt, hmlt.trans hkN]
            rw [← h1, hpm]
          have hlt2 : toLex lo < toLex y := (cantor_lex_lt_iff lo y).2 ⟨m, hpre_lo, hlom, hym⟩
          exact lt_asymm hlt2 (lt_of_not_ge hnot)
        · have hpre_lo : ∀ i ≤ k, lo i = y i := by
            intro i hi
            rcases lt_or_eq_of_le hi with hilt | rfl
            · have h1 : pred i = y i := hm i hilt
              have h2 : pred i = lo i := by simp [pred, lo, hilt, hilt.trans hkN]
              rw [← h2, h1]
            · simp [lo, hkN, hxk, hym]
          have hkn : k < n := by
            by_contra hle
            have := hpre_lo n (le_of_not_gt hle)
            rw [hyn, hlon] at this
            exact Bool.false_ne_true this.symm
          rw [hkmax n hkn] at hlon
          exact Bool.false_ne_true hlon
    rw [hEq]
    exact isOpen_Ioi
  · have hEq : Ici (toLex lo) = Set.univ := by
      ext y
      obtain ⟨y, rfl⟩ := toLex.surjective y
      simp only [mem_Ici, mem_univ, iff_true]
      by_contra hlt
      obtain ⟨n, _, _, hlon⟩ := (cantor_lex_lt_iff y lo).1 (lt_of_not_ge hlt)
      by_cases hnN : n < N
      · have hxn : x n = true := by simpa [lo, hnN] using hlon
        exact hF ⟨n, Finset.mem_filter.2 ⟨Finset.mem_range.2 hnN, hxn⟩⟩
      · have h1 : lo n = false := by simp [lo, hnN]
        rw [h1] at hlon
        exact Bool.false_ne_true hlon
    rw [hEq]
    exact isOpen_univ

private theorem cantor_Iic_hi_isOpen_order (x : ℕ → Bool) (N : ℕ) :
    let _ : TopologicalSpace (Lex (ℕ → Bool)) := Preorder.topology (Lex (ℕ → Bool))
    IsOpen (Iic (toLex (fun i ↦ if i < N then x i else true))) := by
  classical
  let _ : TopologicalSpace (Lex (ℕ → Bool)) := Preorder.topology (Lex (ℕ → Bool))
  have : OrderTopology (Lex (ℕ → Bool)) := ⟨rfl⟩
  let hi : ℕ → Bool := fun i ↦ if i < N then x i else true
  let F : Finset ℕ := (Finset.range N).filter fun i ↦ x i = false
  by_cases hF : F.Nonempty
  · let k : ℕ := F.max' hF
    have hkF : k ∈ F := Finset.max'_mem F hF
    have hkN : k < N := Finset.mem_range.1 (Finset.mem_filter.1 hkF).1
    have hxk : x k = false := (Finset.mem_filter.1 hkF).2
    have hkmax : ∀ i, k < i → hi i = true := by
      intro i hki
      by_cases hiN : i < N
      · simp only [hi, hiN, ite_true]
        cases hxi : x i with
        | true => rfl
        | false =>
          have hiF : i ∈ F := Finset.mem_filter.2 ⟨Finset.mem_range.2 hiN, hxi⟩
          exact False.elim (not_lt_of_ge (Finset.le_max' F i hiF) hki)
      · simp [hi, hiN]
    let succ : ℕ → Bool := fun i ↦ if i < k then x i else if i = k then true else false
    have hEq : Iic (toLex hi) = Iio (toLex succ) := by
      ext y
      obtain ⟨y, rfl⟩ := toLex.surjective y
      simp only [mem_Iic, mem_Iio]
      constructor
      · intro hle
        have hlt : toLex hi < toLex succ := (cantor_lex_lt_iff hi succ).2
          ⟨k, fun i hi' ↦ by simp [succ, hi, hi', hi'.trans hkN],
            by simp [hi, hkN, hxk], by simp [succ]⟩
        exact lt_of_le_of_lt hle hlt
      · intro hlt
        obtain ⟨m, hm, hym, hsm⟩ := (cantor_lex_lt_iff y succ).1 hlt
        by_contra hnot
        obtain ⟨n, _, hhin, hyn⟩ := (cantor_lex_lt_iff hi y).1 (lt_of_not_ge hnot)
        have hmk : m ≤ k := by
          by_contra hgt
          have hsm' : succ m = false := by
            have h1 : ¬m < k := by omega
            have h2 : m ≠ k := by omega
            simp [succ, h1, h2]
          rw [hsm'] at hsm
          exact Bool.false_ne_true hsm
        rcases lt_or_eq_of_le hmk with hmlt | rfl
        · have hpre_hi : ∀ i < m, y i = hi i := fun i hi' ↦ by
            have h1 : y i = succ i := hm i hi'
            have h2 : succ i = hi i := by
              simp [succ, hi, hi'.trans hmlt, (hi'.trans hmlt).trans hkN]
            rw [h1, h2]
          have hhim : hi m = true := by
            have h1 : succ m = hi m := by simp [succ, hi, hmlt, hmlt.trans hkN]
            rw [← h1, hsm]
          have hlt2 : toLex y < toLex hi := (cantor_lex_lt_iff y hi).2 ⟨m, hpre_hi, hym, hhim⟩
          exact lt_asymm hlt2 (lt_of_not_ge hnot)
        · have hpre_hi : ∀ i ≤ k, y i = hi i := by
            intro i hi'
            rcases lt_or_eq_of_le hi' with hilt | rfl
            · have h1 : y i = succ i := hm i hilt
              have h2 : succ i = hi i := by simp [succ, hi, hilt, hilt.trans hkN]
              rw [h1, h2]
            · simp [hi, hkN, hxk, hym]
          have hkn : k < n := by
            by_contra hle
            have := hpre_hi n (le_of_not_gt hle)
            rw [hyn, hhin] at this
            exact Bool.false_ne_true this.symm
          rw [hkmax n hkn] at hhin
          exact Bool.false_ne_true hhin.symm
    rw [hEq]
    exact isOpen_Iio
  · have hEq : Iic (toLex hi) = Set.univ := by
      ext y
      obtain ⟨y, rfl⟩ := toLex.surjective y
      simp only [mem_Iic, mem_univ, iff_true]
      by_contra hlt
      obtain ⟨n, _, hhin, _⟩ := (cantor_lex_lt_iff hi y).1 (lt_of_not_ge hlt)
      by_cases hnN : n < N
      · have hxn : x n = false := by simpa [hi, hnN] using hhin
        exact hF ⟨n, Finset.mem_filter.2 ⟨Finset.mem_range.2 hnN, hxn⟩⟩
      · have h1 : hi n = true := by simp [hi, hnN]
        rw [h1] at hhin
        exact Bool.false_ne_true hhin.symm
    rw [hEq]
    exact isOpen_univ

/-- The Cantor set `ℕ → Bool` is linearly orderable: its product topology coincides with the order
topology of the lexicographic linear order. -/
theorem cantorSet_linearlyOrderable :
    ∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder := by
  let _ : TopologicalSpace (Lex (ℕ → Bool)) := Preorder.topology (Lex (ℕ → Bool))
  have : OrderTopology (Lex (ℕ → Bool)) := ⟨rfl⟩
  let e : (ℕ → Bool) ≃ₜ Lex (ℕ → Bool) :=
    { toEquiv := toLex
      continuous_toFun := by
        rw [continuous_generateFrom_iff]
        rintro _ ⟨a, rfl | rfl⟩
        · exact cantor_isOpen_Ioi_lex a
        · exact cantor_isOpen_Iio_lex a
      continuous_invFun := by
        rw [continuous_def]
        intro U hUo
        rw [isOpen_iff_forall_mem_open]
        intro x hxU
        obtain ⟨x, rfl⟩ := toLex.surjective x
        obtain ⟨F, u, hux, hFU⟩ := isOpen_pi_iff.1 hUo x hxU
        let N : ℕ := F.sup (fun i ↦ i + 1)
        refine ⟨{y : Lex (ℕ → Bool) | ∀ i < N, ofLex y i = x i}, ?_, ?_, fun _ _ ↦ rfl⟩
        · intro y hy
          refine hFU fun i hiF ↦ ?_
          have hiN : i < N := Nat.lt_of_succ_le (Finset.le_sup (f := fun j ↦ j + 1) hiF)
          change ofLex y i ∈ u i
          rw [hy i hiN]
          exact (hux i hiF).2
        · rw [cantor_cylinder_eq_Icc x N]
          exact (cantor_Ici_lo_isOpen_order x N).inter (cantor_Iic_hi_isOpen_order x N) }
  exact (Homeomorph.linearlyOrderable_iff e).2 ⟨inferInstance, inferInstance⟩

/-! ### 4. Alexandroff square is Eberlein compact -/

/-- The Alexandroff square is Eberlein compact: the map `p ↦ (snd p, t ↦ 1_{fst p = t}(snd p - t))`
embeds it into `c₀(Option [0, 1])` with at most two nonzero coordinates at every point. -/
theorem alexandroffSquare_eberleinCompact : EberleinCompactSpace AlexandroffSquare := by
  classical
  let e : AlexandroffSquare → (Option unitInterval → ℝ) := fun p γ ↦
    match γ with
    | Option.none => (AlexandroffSquare.snd p : ℝ)
    | Option.some t =>
        if AlexandroffSquare.fst p = t then (AlexandroffSquare.snd p : ℝ) - (t : ℝ) else 0
  have he_cont : Continuous e := by
    refine continuous_pi fun γ ↦ ?_
    cases γ with
    | none => exact continuous_subtypeVal.comp AlexandroffSquare.continuous_snd
    | some t =>
      rw [continuous_iff_continuousAt]
      intro p
      by_cases hft : AlexandroffSquare.fst p = t
      · by_cases hst : AlexandroffSquare.snd p = t
        · rw [ContinuousAt, Metric.tendsto_nhds]
          intro ε hε
          let U : Set AlexandroffSquare :=
            AlexandroffSquare.snd ⁻¹' {y : unitInterval | |(y : ℝ) - (t : ℝ)| < ε}
          have hUo : IsOpen U := AlexandroffSquare.isOpen_snd_preimage <|
            isOpen_lt (continuous_abs.comp (continuous_subtypeVal.sub continuous_const))
              continuous_const
          have hpU : p ∈ U := by
            change |(AlexandroffSquare.snd p : ℝ) - (t : ℝ)| < ε
            rw [hst, sub_self, abs_zero]
            exact hε
          filter_upwards [hUo.mem_nhds hpU] with q hq
          have hp0 : e p (Option.some t) = 0 := by simp [e, hft, hst]
          rw [Real.dist_eq, hp0, sub_zero]
          dsimp only [e]
          split_ifs
          · exact hq
          · rw [abs_zero]; exact hε
        · have hUo : IsOpen {q : AlexandroffSquare |
              AlexandroffSquare.fst q = t ∧ AlexandroffSquare.snd q ≠ t} :=
            AlexandroffSquare.isOpen_vertical t
          have hev : (fun q ↦ e q (Option.some t)) =ᶠ[𝓝 p]
              fun q ↦ (AlexandroffSquare.snd q : ℝ) - (t : ℝ) := by
            filter_upwards [hUo.mem_nhds ⟨hft, hst⟩] with q hq
            simp only [e, hq.1, ite_true]
          have hbase : Continuous fun q : AlexandroffSquare ↦
              (AlexandroffSquare.snd q : ℝ) - (t : ℝ) :=
            (continuous_subtypeVal.comp AlexandroffSquare.continuous_snd).sub continuous_const
          exact hbase.continuousAt.congr hev.symm
      · have hev : (fun q ↦ e q (Option.some t)) =ᶠ[𝓝 p] fun _ ↦ (0 : ℝ) := by
          filter_upwards [(AlexandroffSquare.isOpen_fst_ne t).mem_nhds hft] with q hq
          simp only [e, hq, ite_false]
        exact continuousAt_const.congr hev.symm
  have he_inj : Injective e := by
    intro p q hpq
    have hsnd : AlexandroffSquare.snd p = AlexandroffSquare.snd q :=
      Subtype.ext (congrFun hpq Option.none)
    have hfst : AlexandroffSquare.fst p = AlexandroffSquare.fst q := by
      by_contra hne
      have hp_diag : AlexandroffSquare.snd p = AlexandroffSquare.fst p := by
        have hval := congrFun hpq (Option.some (AlexandroffSquare.fst p))
        simp only [e, ite_true, Ne.symm hne, ite_false] at hval
        exact Subtype.ext (sub_eq_zero.1 hval)
      have hq_diag : AlexandroffSquare.snd q = AlexandroffSquare.fst q := by
        have hval := congrFun hpq (Option.some (AlexandroffSquare.fst q))
        simp only [e, ite_true, hne, ite_false] at hval
        exact Subtype.ext (sub_eq_zero.1 hval.symm)
      exact hne (hp_diag.symm.trans (hsnd.trans hq_diag))
    exact AlexandroffSquare.ext_iff'.2 ⟨hfst, hsnd⟩
  have hc0 : ∀ (p : AlexandroffSquare) (ε : ℝ), 0 < ε →
      {γ : Option unitInterval | ε ≤ |e p γ|}.Finite := by
    intro p ε hε
    refine ((finite_singleton (Option.some (AlexandroffSquare.fst p))).insert Option.none).subset
      ?_
    rintro (_ | t) hγ
    · exact mem_insert _ _
    · by_contra hnot
      have hne : AlexandroffSquare.fst p ≠ t := fun h ↦
        hnot (mem_insert_of_mem _ (mem_singleton_iff.2 (congrArg Option.some h.symm)))
      have : ε ≤ |(0 : ℝ)| := by simpa only [mem_ofPred_eq, e, hne, ite_false] using hγ
      rw [abs_zero] at this
      exact not_lt_of_ge this hε
  exact ⟨⟨inferInstance, inferInstance, Option unitInterval, e,
    (he_cont.isClosedEmbedding he_inj).isEmbedding, hc0⟩⟩

/-! ### 5. Long circle: radial, not countably tight -/

/-- The long circle is not countably tight: `∞` lies in the closure of `[p, →)` in `OpenLongRay`,
but every countable subset of `[p, →)` is bounded above and therefore lies outside a basic
neighbourhood of `∞`. -/
theorem longCircle_not_countablyTight : ¬CountablyTightSpace (OnePoint OpenLongRay) := by
  intro ⟨hCT⟩
  let p : OpenLongRay := default
  let A : Set (OnePoint OpenLongRay) := ((↑) : OpenLongRay → OnePoint OpenLongRay) '' Ici p
  have hmem : (∞ : OnePoint OpenLongRay) ∈ closure A := LongCircle.infty_mem_closure_Ici p
  obtain ⟨C, hCA, hCc, hinfC⟩ := hCT A ∞ hmem
  let S : Set OpenLongRay := ((↑) : OpenLongRay → OnePoint OpenLongRay) ⁻¹' C
  have hSc : S.Countable := hCc.preimage OnePoint.coe_injective
  obtain ⟨b, hb⟩ := OpenLongRay.bddAbove_of_countable hSc
  have hnbhd : LongCircle.nbhd p b ∈ 𝓝 (∞ : OnePoint OpenLongRay) :=
    LongCircle.hasBasis_nhds_infty.mem_of_mem (i := (p, b)) trivial
  obtain ⟨z, hznb, hzC⟩ := mem_closure_iff_nhds.1 hinfC _ hnbhd
  obtain ⟨x, hxp, rfl⟩ := hCA hzC
  have hxb : x ≤ b := hb hzC
  rcases hznb with ⟨y, hy, hyx⟩ | hinf
  · exact hy (OnePoint.coe_injective hyx ▸ ⟨hxp, hxb⟩)
  · exact OnePoint.coe_ne_infty x hinf

/-- The long circle is radial: it is a closed continuous image of the closed long ray, which is
linearly orderable and hence radial. -/
theorem longCircle_radial : RadialSpace (OnePoint OpenLongRay) := by
  have : RadialSpace (OnePoint LongRay) := linearlyOrderable_radial ClosedLongRay.linearlyOrderable
  have hsurj : Surjective LongCircle.ofClosedLongRay := fun z ↦
    let ⟨x, hx⟩ := LongCircle.surjective_ofLongRay z
    ⟨x, hx⟩
  exact radialSpace_of_isClosedMap_surjective LongCircle.continuous_ofClosedLongRay
    LongCircle.continuous_ofClosedLongRay.isClosedMap hsurj

/-! ### 6. Failure of Corson compactness via the double arrow -/

/-- Alexandroff's double arrow is not Corson compact (it is separable and non-metrizable). -/
theorem doubleArrow_not_corsonCompact : ¬CorsonCompactSpace DoubleArrow := fun _ ↦
  DoubleArrow.not_metrizableSpace corsonCompact_separable_metrizable

/-- Embedding of `DoubleArrow` into `LexicographicSquare` sending `(x, 0) ↦ (x, 0)` and
`(x, 1) ↦ (x, 1)`. -/
private def doubleArrowToLexSquare (p : DoubleArrow) : LexicographicSquare :=
  toLex (DoubleArrow.proj p, if (ofLex (p : unitInterval ×ₗ Bool)).2 then 1 else 0)

private theorem doubleArrowToLexSquare_injective : Injective doubleArrowToLexSquare := by
  intro p q hpq
  have h1 : DoubleArrow.proj p = DoubleArrow.proj q := congrArg (fun z ↦ (ofLex z).1) hpq
  have h2 : (if (ofLex (p : unitInterval ×ₗ Bool)).2 then (1 : unitInterval) else 0) =
      (if (ofLex (q : unitInterval ×ₗ Bool)).2 then 1 else 0) :=
    congrArg (fun z ↦ (ofLex z).2) hpq
  apply Subtype.ext
  apply ofLex.injective
  refine Prod.ext h1 ?_
  cases hp : (ofLex (p : unitInterval ×ₗ Bool)).2 <;>
    cases hq : (ofLex (q : unitInterval ×ₗ Bool)).2
  · rfl
  · simp [hp, hq] at h2
  · simp [hp, hq] at h2
  · rfl

private theorem doubleArrowToLexSquare_continuous : Continuous doubleArrowToLexSquare := by
  rw [LexicographicSquare.instOrderTopology.topology_eq_generate_intervals,
    continuous_generateFrom_iff]
  rintro _ ⟨q, rfl | rfl⟩
  · obtain ⟨⟨y, t⟩, rfl⟩ := toLex.surjective q
    by_cases ht1 : t = 1
    · subst ht1
      by_cases hy1 : y = 1
      · subst hy1
        have hEq : doubleArrowToLexSquare ⁻¹' Ioi (toLex (1, 1)) = ∅ := by
          ext p
          simp only [mem_preimage, mem_Ioi, doubleArrowToLexSquare, Prod.Lex.toLex_lt_toLex,
            mem_empty_iff_false, iff_false, not_or, not_and]
          refine ⟨not_lt_of_ge unitInterval.le_one', fun _ ↦ ?_⟩
          split_ifs <;> simp
        rw [hEq]; exact isOpen_empty
      · have hy1' : y < 1 := lt_of_le_of_ne unitInterval.le_one' hy1
        have hEq : doubleArrowToLexSquare ⁻¹' Ioi (toLex (y, 1)) =
            Ioi (DoubleArrow.upper y hy1') := by
          ext p
          induction p using DoubleArrow.induction with
          | lower x hx =>
            simp [doubleArrowToLexSquare, Prod.Lex.toLex_lt_toLex]
          | upper x hx =>
            simp [doubleArrowToLexSquare, Prod.Lex.toLex_lt_toLex]
        rw [hEq]; exact isOpen_Ioi
    · have ht1' : t < 1 := lt_of_le_of_ne unitInterval.le_one' ht1
      by_cases hy0 : y = 0
      · subst hy0
        have hEq : doubleArrowToLexSquare ⁻¹' Ioi (toLex (0, t)) = Set.univ := by
          ext p
          induction p using DoubleArrow.induction with
          | lower x hx =>
            simp [doubleArrowToLexSquare, Prod.Lex.toLex_lt_toLex, hx]
          | upper x hx =>
            simp only [mem_preimage, mem_Ioi, doubleArrowToLexSquare, DoubleArrow.proj_upper,
              DoubleArrow.snd_upper, ite_true, Prod.Lex.toLex_lt_toLex, mem_univ, iff_true]
            rcases (unitInterval.nonneg' (t := x)).lt_or_eq with hx0 | rfl
            · exact Or.inl hx0
            · exact Or.inr ⟨rfl, ht1'⟩
        rw [hEq]; exact isOpen_univ
      · have hy0' : 0 < y := lt_of_le_of_ne unitInterval.nonneg' (Ne.symm hy0)
        have hEq : doubleArrowToLexSquare ⁻¹' Ioi (toLex (y, t)) =
            Ioi (DoubleArrow.lower y hy0') := by
          ext p
          induction p using DoubleArrow.induction with
          | lower x hx =>
            simp [doubleArrowToLexSquare, Prod.Lex.toLex_lt_toLex,
              not_lt_of_ge unitInterval.nonneg']
          | upper x hx =>
            simp [doubleArrowToLexSquare, Prod.Lex.toLex_lt_toLex, ht1', le_iff_lt_or_eq]
        rw [hEq]; exact isOpen_Ioi
  · obtain ⟨⟨y, t⟩, rfl⟩ := toLex.surjective q
    by_cases ht0 : t = 0
    · subst ht0
      by_cases hy0 : y = 0
      · subst hy0
        have hEq : doubleArrowToLexSquare ⁻¹' Iio (toLex (0, 0)) = ∅ := by
          ext p
          simp only [mem_preimage, mem_Iio, doubleArrowToLexSquare, Prod.Lex.toLex_lt_toLex,
            mem_empty_iff_false, iff_false, not_or, not_and]
          refine ⟨not_lt_of_ge unitInterval.nonneg', fun _ ↦ ?_⟩
          split_ifs <;> simp
        rw [hEq]; exact isOpen_empty
      · have hy0' : 0 < y := lt_of_le_of_ne unitInterval.nonneg' (Ne.symm hy0)
        have hEq : doubleArrowToLexSquare ⁻¹' Iio (toLex (y, 0)) =
            Iio (DoubleArrow.lower y hy0') := by
          ext p
          induction p using DoubleArrow.induction with
          | lower x hx =>
            simp [doubleArrowToLexSquare, Prod.Lex.toLex_lt_toLex]
          | upper x hx =>
            simp [doubleArrowToLexSquare, Prod.Lex.toLex_lt_toLex]
        rw [hEq]; exact isOpen_Iio
    · have ht0' : 0 < t := lt_of_le_of_ne unitInterval.nonneg' (Ne.symm ht0)
      by_cases hy1 : y = 1
      · subst hy1
        have hEq : doubleArrowToLexSquare ⁻¹' Iio (toLex (1, t)) = Set.univ := by
          ext p
          induction p using DoubleArrow.induction with
          | lower x hx =>
            simp only [mem_preimage, mem_Iio, doubleArrowToLexSquare, DoubleArrow.proj_lower,
              DoubleArrow.snd_lower, Bool.false_eq_true, ite_false, Prod.Lex.toLex_lt_toLex,
              mem_univ, iff_true]
            rcases (unitInterval.le_one' (t := x)).lt_or_eq with hx1 | rfl
            · exact Or.inl hx1
            · exact Or.inr ⟨rfl, ht0'⟩
          | upper x hx =>
            simp [doubleArrowToLexSquare, Prod.Lex.toLex_lt_toLex, hx]
        rw [hEq]; exact isOpen_univ
      · have hy1' : y < 1 := lt_of_le_of_ne unitInterval.le_one' hy1
        have hEq : doubleArrowToLexSquare ⁻¹' Iio (toLex (y, t)) =
            Iio (DoubleArrow.upper y hy1') := by
          ext p
          induction p using DoubleArrow.induction with
          | lower x hx =>
            simp [doubleArrowToLexSquare, Prod.Lex.toLex_lt_toLex, ht0', le_iff_lt_or_eq]
          | upper x hx =>
            simp [doubleArrowToLexSquare, Prod.Lex.toLex_lt_toLex,
              not_lt_of_ge unitInterval.le_one']
        rw [hEq]; exact isOpen_Iio

/-- The lexicographically ordered unit square is not Corson compact: it contains a closed copy of
Alexandroff's double arrow. -/
theorem lexicographicSquare_not_corsonCompact : ¬CorsonCompactSpace LexicographicSquare := fun _ ↦
  doubleArrow_not_corsonCompact <| corsonCompactSpace_of_isEmbedding
    (doubleArrowToLexSquare_continuous.isClosedEmbedding
      doubleArrowToLexSquare_injective).isEmbedding

/-- The cone over the lexicographic square is not Corson compact: it contains a closed copy of
the lexicographic square at height `0`. -/
theorem coneLexicographicSquare_not_corsonCompact :
    ¬CorsonCompactSpace ConeLexicographicSquare := fun _ ↦ by
  let t0 : Iio (1 : unitInterval) := ⟨0, zero_lt_one⟩
  let f : LexicographicSquare → ConeLexicographicSquare := fun x ↦ OnePoint.some (x, t0)
  have hf_cont : Continuous f :=
    OnePoint.continuous_coe.comp (continuous_id.prodMk continuous_const)
  have hf_inj : Injective f := fun _ _ h ↦ (Prod.mk.inj (OnePoint.coe_injective h)).1
  exact lexicographicSquare_not_corsonCompact <|
    corsonCompactSpace_of_isEmbedding (hf_cont.isClosedEmbedding hf_inj).isEmbedding

/-- Embedding of `DoubleArrow` into `LexicographicHilbertCube` sending `(x, 0) ↦ (x, 0, 0, …)`
and `(x, 1) ↦ (x, 1, 1, …)`. -/
private def doubleArrowToLexHilbert (p : DoubleArrow) : LexicographicHilbertCube :=
  toLex fun n : ℕ ↦
    if n = 0 then DoubleArrow.proj p
    else if (ofLex (p : unitInterval ×ₗ Bool)).2 then 1 else 0

private theorem doubleArrowToLexHilbert_injective : Injective doubleArrowToLexHilbert := by
  intro p q hpq
  have h0 : DoubleArrow.proj p = DoubleArrow.proj q := by
    have := congrFun (congrArg ofLex hpq) 0
    simpa [doubleArrowToLexHilbert] using this
  have h1 : (if (ofLex (p : unitInterval ×ₗ Bool)).2 then (1 : unitInterval) else 0) =
      (if (ofLex (q : unitInterval ×ₗ Bool)).2 then 1 else 0) := by
    have := congrFun (congrArg ofLex hpq) 1
    simpa [doubleArrowToLexHilbert] using this
  apply Subtype.ext
  apply ofLex.injective
  refine Prod.ext h0 ?_
  cases hp : (ofLex (p : unitInterval ×ₗ Bool)).2 <;>
    cases hq : (ofLex (q : unitInterval ×ₗ Bool)).2
  · rfl
  · simp [hp, hq] at h1
  · simp [hp, hq] at h1
  · rfl

private theorem doubleArrowToLexHilbert_gt_iff (q : LexicographicHilbertCube) (p : DoubleArrow) :
    q < doubleArrowToLexHilbert p ↔
      ofLex q 0 < DoubleArrow.proj p ∨
        (ofLex q 0 = DoubleArrow.proj p ∧ (ofLex (p : unitInterval ×ₗ Bool)).2 = true ∧
          ∃ k : ℕ, 1 ≤ k ∧ ofLex q k < 1) := by
  classical
  have hlt_iff : ∀ a b : unitInterval,
      @LT.lt unitInterval instDistribLatticeOfLinearOrder.toSemilatticeInf.toLT a b ↔ a < b :=
    fun a b ↦ by
      rw [@lt_iff_le_and_ne unitInterval instDistribLatticeOfLinearOrder.toPartialOrder]
  constructor
  · rintro ⟨n, hn, hlt⟩
    cases n with
    | zero =>
      left
      exact (hlt_iff _ _).1 hlt
    | succ m =>
      have h0 : ofLex q 0 = DoubleArrow.proj p := hn 0 (Nat.zero_lt_succ m)
      have hval : ofLex q (m + 1) <
          (if (ofLex (p : unitInterval ×ₗ Bool)).2 then (1 : unitInterval) else 0) :=
        (hlt_iff _ _).1 hlt
      cases hp : (ofLex (p : unitInterval ×ₗ Bool)).2 with
      | false =>
        simp only [hp, Bool.false_eq_true, ite_false] at hval
        exact False.elim (not_lt_of_ge unitInterval.nonneg' hval)
      | true =>
        simp only [hp, ite_true] at hval
        exact Or.inr ⟨h0, rfl, m + 1, Nat.succ_le_succ (Nat.zero_le m), hval⟩
  · rintro (h0 | ⟨h0, hp, hex⟩)
    · exact ⟨0, fun _ hi ↦ False.elim (Nat.not_lt_zero _ hi), (hlt_iff _ _).2 h0⟩
    · let k := Nat.find hex
      have hk := Nat.find_spec hex
      refine ⟨k, fun j hj ↦ ?_, ?_⟩
      · cases j with
        | zero => exact h0
        | succ m =>
          have hnot : ¬(1 ≤ m + 1 ∧ ofLex q (m + 1) < 1) := Nat.find_min hex hj
          have h1 : ofLex q (m + 1) = 1 :=
            le_antisymm unitInterval.le_one' (not_lt.1 fun h ↦ hnot ⟨by omega, h⟩)
          change ofLex q (m + 1) = _
          simp [doubleArrowToLexHilbert, hp, h1]
      · have hk0 : k ≠ 0 := by omega
        refine (hlt_iff _ _).2 ?_
        change ofLex q k < _
        simpa [doubleArrowToLexHilbert, hk0, hp] using hk.2

private theorem doubleArrowToLexHilbert_lt_iff (q : LexicographicHilbertCube) (p : DoubleArrow) :
    doubleArrowToLexHilbert p < q ↔
      DoubleArrow.proj p < ofLex q 0 ∨
        (DoubleArrow.proj p = ofLex q 0 ∧ (ofLex (p : unitInterval ×ₗ Bool)).2 = false ∧
          ∃ k : ℕ, 1 ≤ k ∧ 0 < ofLex q k) := by
  classical
  have hlt_iff : ∀ a b : unitInterval,
      @LT.lt unitInterval instDistribLatticeOfLinearOrder.toSemilatticeInf.toLT a b ↔ a < b :=
    fun a b ↦ by
      rw [@lt_iff_le_and_ne unitInterval instDistribLatticeOfLinearOrder.toPartialOrder]
  constructor
  · rintro ⟨n, hn, hlt⟩
    cases n with
    | zero =>
      left
      exact (hlt_iff _ _).1 hlt
    | succ m =>
      have h0 : DoubleArrow.proj p = ofLex q 0 := hn 0 (Nat.zero_lt_succ m)
      have hval : (if (ofLex (p : unitInterval ×ₗ Bool)).2 then (1 : unitInterval) else 0) <
          ofLex q (m + 1) :=
        (hlt_iff _ _).1 hlt
      cases hp : (ofLex (p : unitInterval ×ₗ Bool)).2 with
      | true =>
        simp only [hp, ite_true] at hval
        exact False.elim (not_lt_of_ge unitInterval.le_one' hval)
      | false =>
        simp only [hp, Bool.false_eq_true, ite_false] at hval
        exact Or.inr ⟨h0, rfl, m + 1, Nat.succ_le_succ (Nat.zero_le m), hval⟩
  · rintro (h0 | ⟨h0, hp, hex⟩)
    · exact ⟨0, fun _ hi ↦ False.elim (Nat.not_lt_zero _ hi), (hlt_iff _ _).2 h0⟩
    · let k := Nat.find hex
      have hk := Nat.find_spec hex
      refine ⟨k, fun j hj ↦ ?_, ?_⟩
      · cases j with
        | zero => exact h0
        | succ m =>
          have hnot : ¬(1 ≤ m + 1 ∧ 0 < ofLex q (m + 1)) := Nat.find_min hex hj
          have h1 : ofLex q (m + 1) = 0 :=
            le_antisymm (not_lt.1 fun h ↦ hnot ⟨by omega, h⟩) unitInterval.nonneg'
          change _ = ofLex q (m + 1)
          simp [doubleArrowToLexHilbert, hp, h1]
      · have hk0 : k ≠ 0 := by omega
        refine (hlt_iff _ _).2 ?_
        change _ < ofLex q k
        simpa [doubleArrowToLexHilbert, hk0, hp] using hk.2

private theorem doubleArrowToLexHilbert_continuous : Continuous doubleArrowToLexHilbert := by
  rw [(inferInstance : OrderTopology LexicographicHilbertCube).topology_eq_generate_intervals,
    continuous_generateFrom_iff]
  rintro _ ⟨q, rfl | rfl⟩
  · let y : unitInterval := ofLex q 0
    by_cases hex : ∃ k : ℕ, 1 ≤ k ∧ ofLex q k < 1
    · by_cases hy0 : y = 0
      · have hEq : doubleArrowToLexHilbert ⁻¹' Ioi q = Set.univ := by
          ext p
          simp only [mem_preimage, mem_Ioi, doubleArrowToLexHilbert_gt_iff, mem_univ, iff_true]
          induction p using DoubleArrow.induction with
          | lower x hx => exact Or.inl (by simpa [y, hy0] using hx)
          | upper x hx =>
            rcases (unitInterval.nonneg' (t := x)).lt_or_eq with hx0 | rfl
            · exact Or.inl (by simpa [y, hy0] using hx0)
            · exact Or.inr ⟨by simpa [y] using hy0, rfl, hex⟩
        rw [hEq]; exact isOpen_univ
      · have hy0' : 0 < y := lt_of_le_of_ne unitInterval.nonneg' (Ne.symm hy0)
        have hEq : doubleArrowToLexHilbert ⁻¹' Ioi q = Ioi (DoubleArrow.lower y hy0') := by
          ext p
          simp only [mem_preimage, mem_Ioi, doubleArrowToLexHilbert_gt_iff]
          induction p using DoubleArrow.induction with
          | lower x hx => simp [y]
          | upper x hx =>
            simp only [DoubleArrow.proj_upper, DoubleArrow.snd_upper, DoubleArrow.lower_lt_upper,
              y]
            rw [eq_true hex, and_true, and_true, le_iff_lt_or_eq]
        rw [hEq]; exact isOpen_Ioi
    · by_cases hy1 : y = 1
      · have hEq : doubleArrowToLexHilbert ⁻¹' Ioi q = ∅ := by
          ext p
          simp only [mem_preimage, mem_Ioi, doubleArrowToLexHilbert_gt_iff, mem_empty_iff_false,
            iff_false, not_or, not_and]
          exact ⟨not_lt_of_ge (by simpa [y, hy1] using unitInterval.le_one'), fun _ _ ↦ hex⟩
        rw [hEq]; exact isOpen_empty
      · have hy1' : y < 1 := lt_of_le_of_ne unitInterval.le_one' hy1
        have hEq : doubleArrowToLexHilbert ⁻¹' Ioi q = Ioi (DoubleArrow.upper y hy1') := by
          ext p
          simp only [mem_preimage, mem_Ioi, doubleArrowToLexHilbert_gt_iff]
          induction p using DoubleArrow.induction with
          | lower x hx => simp [y, hex]
          | upper x hx => simp [y, hex]
        rw [hEq]; exact isOpen_Ioi
  · let y : unitInterval := ofLex q 0
    by_cases hex : ∃ k : ℕ, 1 ≤ k ∧ 0 < ofLex q k
    · by_cases hy1 : y = 1
      · have hEq : doubleArrowToLexHilbert ⁻¹' Iio q = Set.univ := by
          ext p
          simp only [mem_preimage, mem_Iio, doubleArrowToLexHilbert_lt_iff, mem_univ, iff_true]
          induction p using DoubleArrow.induction with
          | lower x hx =>
            rcases (unitInterval.le_one' (t := x)).lt_or_eq with hx1 | rfl
            · exact Or.inl (by simpa [y, hy1] using hx1)
            · exact Or.inr ⟨by simpa [y] using hy1.symm, rfl, hex⟩
          | upper x hx => exact Or.inl (by simpa [y, hy1] using hx)
        rw [hEq]; exact isOpen_univ
      · have hy1' : y < 1 := lt_of_le_of_ne unitInterval.le_one' hy1
        have hEq : doubleArrowToLexHilbert ⁻¹' Iio q = Iio (DoubleArrow.upper y hy1') := by
          ext p
          simp only [mem_preimage, mem_Iio, doubleArrowToLexHilbert_lt_iff]
          induction p using DoubleArrow.induction with
          | lower x hx =>
            simp only [DoubleArrow.proj_lower, DoubleArrow.snd_lower, DoubleArrow.lower_lt_upper,
              y]
            rw [eq_true hex, and_true, and_true, le_iff_lt_or_eq]
          | upper x hx => simp [y]
        rw [hEq]; exact isOpen_Iio
    · by_cases hy0 : y = 0
      · have hEq : doubleArrowToLexHilbert ⁻¹' Iio q = ∅ := by
          ext p
          simp only [mem_preimage, mem_Iio, doubleArrowToLexHilbert_lt_iff, mem_empty_iff_false,
            iff_false, not_or, not_and]
          exact ⟨not_lt_of_ge (by simp [y, hy0]), fun _ _ ↦ hex⟩
        rw [hEq]; exact isOpen_empty
      · have hy0' : 0 < y := lt_of_le_of_ne unitInterval.nonneg' (Ne.symm hy0)
        have hEq : doubleArrowToLexHilbert ⁻¹' Iio q = Iio (DoubleArrow.lower y hy0') := by
          ext p
          simp only [mem_preimage, mem_Iio, doubleArrowToLexHilbert_lt_iff]
          induction p using DoubleArrow.induction with
          | lower x hx => simp [y, hex]
          | upper x hx => simp [y, hex]
        rw [hEq]; exact isOpen_Iio

/-- The lexicographically ordered Hilbert cube is not Corson compact: it contains a closed copy of
Alexandroff's double arrow. -/
theorem lexicographicHilbertCube_not_corsonCompact :
    ¬CorsonCompactSpace LexicographicHilbertCube := fun _ ↦
  doubleArrow_not_corsonCompact <| corsonCompactSpace_of_isEmbedding
    (doubleArrowToLexHilbert_continuous.isClosedEmbedding
      doubleArrowToLexHilbert_injective).isEmbedding

/-! ### 7. Compact Suslin interval -/

/-- One step of the Corson-compact closure construction: enlarging a countable set `D₀` to a
countable set `D₁` whose image is dense in the projection onto the countable support of `D₀`. -/
private theorem exists_countable_corson_step {X Γ : Type u}
    (e : X → (Γ → ℝ)) (hsupp : ∀ x : X, {γ : Γ | e x γ ≠ 0}.Countable)
    (D₀ : Set X) (hD₀ : D₀.Countable) :
    ∃ D₁ : Set X, D₀ ⊆ D₁ ∧ D₁.Countable ∧
      ∀ (x : X) (F : Finset Γ), (F : Set Γ) ⊆ (⋃ d ∈ D₀, {γ : Γ | e d γ ≠ 0}) →
        ∀ (u : Γ → Set ℝ), (∀ γ ∈ F, IsOpen (u γ) ∧ e x γ ∈ u γ) →
          ∃ d ∈ D₁, ∀ γ ∈ F, e d γ ∈ u γ := by
  classical
  let Γ₀ : Set Γ := ⋃ d ∈ D₀, {γ : Γ | e d γ ≠ 0}
  have hΓ₀c : Γ₀.Countable := hD₀.biUnion fun d _ ↦ hsupp d
  have : Countable Γ₀ := hΓ₀c.to_subtype
  let π : X → (Γ₀ → ℝ) := fun x γ ↦ e x γ.val
  have : SecondCountableTopology (Γ₀ → ℝ) := inferInstance
  have : SeparableSpace (range π) := inferInstance
  obtain ⟨E, hEc, hEd⟩ := exists_countable_dense (range π)
  choose s hs using fun y : range π ↦ y.property
  refine ⟨D₀ ∪ (fun y : range π ↦ s y) '' E, subset_union_left, hD₀.union (hEc.image _), ?_⟩
  intro x F hF u hu
  let U : Set (Γ₀ → ℝ) :=
    ⋂ γ ∈ F.attach, (fun f : Γ₀ → ℝ ↦ f ⟨γ.val, hF γ.property⟩) ⁻¹' u γ.val
  have hUo : IsOpen U := isOpen_biInter_finset fun γ _ ↦
    (hu γ.val γ.property).1.preimage (continuous_apply _)
  have hxU : π x ∈ U := mem_iInter₂.2 fun γ _ ↦ (hu γ.val γ.property).2
  have hsub_open : IsOpen ((Subtype.val : range π → (Γ₀ → ℝ)) ⁻¹' U) :=
    hUo.preimage continuous_subtypeVal
  obtain ⟨y, hyU, hyE⟩ :=
    hEd.inter_open_nonempty ((Subtype.val : range π → (Γ₀ → ℝ)) ⁻¹' U) hsub_open
      ⟨⟨π x, ⟨x, rfl⟩⟩, hxU⟩
  refine ⟨s y, Or.inr ⟨y, hyE, rfl⟩, fun γ hγF ↦ ?_⟩
  have hmem : y.val ⟨γ, hF hγF⟩ ∈ u γ :=
    mem_iInter₂.1 hyU ⟨γ, hγF⟩ (Finset.mem_attach F ⟨γ, hγF⟩)
  have hsy : π (s y) ⟨γ, hF hγF⟩ = y.val ⟨γ, hF hγF⟩ := congrFun (hs y) ⟨γ, hF hγF⟩
  simpa only [π, hsy] using hmem

/-- Every connected compact Corson compact linearly ordered space with endpoints is separable:
closing `{⊥, ⊤}` under countable supports and countable dense projections yields a continuous
retraction onto a separable closed subspace `M`, which must be all of `X` by connectedness. -/
theorem corsonCompact_connected_linearlyOrderable_separable {X : Type u} [TopologicalSpace X]
    [LinearOrder X] [OrderTopology X] [BoundedOrder X] [ConnectedSpace X]
    [hC : CorsonCompactSpace X] : SeparableSpace X := by
  classical
  rcases hC.out with ⟨hComp, hT2, Γ, e, he, hsupp⟩
  let Step := {S : Set X // S.Countable}
  let init : Step := ⟨{(⊥ : X), ⊤}, (countable_singleton ⊤).insert ⊥⟩
  let next : Step → Step := fun st ↦
    let h1 := exists_countable_corson_step e hsupp st.val st.property
    ⟨Classical.choose h1, (Classical.choose_spec h1).2.1⟩
  let Dseq : ℕ → Step := Nat.rec init fun _ st ↦ next st
  have hDsub : ∀ n : ℕ, (Dseq n).val ⊆ (Dseq (n + 1)).val := fun n ↦
    (Classical.choose_spec (exists_countable_corson_step e hsupp (Dseq n).val (Dseq n).property)).1
  have hDmono : ∀ {m n : ℕ}, m ≤ n → (Dseq m).val ⊆ (Dseq n).val := by
    intro m n hmn
    induction hmn with
    | refl => exact Subset.rfl
    | step _ ih => exact ih.trans (hDsub _)
  let D : Set X := ⋃ n : ℕ, (Dseq n).val
  have hDc : D.Countable := countable_iUnion fun n ↦ (Dseq n).property
  let Γn : ℕ → Set Γ := fun n ↦ ⋃ d ∈ (Dseq n).val, {γ : Γ | e d γ ≠ 0}
  let Γinf : Set Γ := ⋃ n : ℕ, Γn n
  have hΓmono : ∀ {m n : ℕ}, m ≤ n → Γn m ⊆ Γn n := fun hmn ↦
    biUnion_subset_biUnion_left (hDmono hmn)
  let M : Set X := closure D
  have hMc : IsClosed M := isClosed_closure
  have hzero : ∀ x ∈ M, ∀ γ : Γ, γ ∉ Γinf → e x γ = 0 := by
    intro x hxM γ hγ
    have hcl : IsClosed {y : X | e y γ = 0} :=
      isClosed_eq ((continuous_apply γ).comp he.continuous) continuous_const
    have hD_zero : D ⊆ {y : X | e y γ = 0} := fun d hd ↦ by
      rcases mem_iUnion.1 hd with ⟨n, hdn⟩
      by_contra hne
      exact hγ (mem_iUnion.2 ⟨n, mem_iUnion₂.2 ⟨d, hdn, hne⟩⟩)
    exact closure_minimal hD_zero hcl hxM
  let π : X → (Γinf → ℝ) := fun x γ ↦ e x γ.val
  have hπ_cont : Continuous π := continuous_pi fun γ ↦ (continuous_apply γ.val).comp he.continuous
  let πM : M → (Γinf → ℝ) := fun y ↦ π y.val
  have hπM_cont : Continuous πM := hπ_cont.comp continuous_subtypeVal
  have hπM_inj : Injective πM := by
    intro y₁ y₂ hEq
    apply Subtype.ext
    apply he.injective
    funext γ
    by_cases hγ : γ ∈ Γinf
    · exact congrFun hEq ⟨γ, hγ⟩
    · rw [hzero y₁.val y₁.property γ hγ, hzero y₂.val y₂.property γ hγ]
  have : CompactSpace M := isCompact_iff_compactSpace.1 hMc.isCompact
  have hπM_emb : IsClosedEmbedding πM := hπM_cont.isClosedEmbedding hπM_inj
  have hπ_surj : ∀ x : X, ∃ y : M, πM y = π x := by
    intro x
    have hcl_im : IsClosed (range πM) := hπM_emb.isClosed_range
    have hmem_cl : π x ∈ closure (π '' D) := by
      rw [mem_closure_iff]
      intro W hWo hxW
      obtain ⟨F, u, hux, hFW⟩ := isOpen_pi_iff.1 hWo (π x) hxW
      have hidx : ∀ γ : Γinf, ∃ n : ℕ, γ.val ∈ Γn n := fun γ ↦ mem_iUnion.1 γ.property
      choose idx hidx using hidx
      let N : ℕ := F.sup idx
      let F' : Finset Γ := F.image Subtype.val
      have hF'sub : (F' : Set Γ) ⊆ Γn N := by
        intro γ hγ
        rcases Finset.mem_image.1 (Finset.mem_coe.1 hγ) with ⟨g, hgF, rfl⟩
        exact hΓmono (Finset.le_sup (f := idx) hgF) (hidx g)
      let u' : Γ → Set ℝ := fun γ ↦
        if h : ∃ g ∈ F, g.val = γ then u (Classical.choose h) else Set.univ
      have hu' : ∀ γ ∈ F', IsOpen (u' γ) ∧ e x γ ∈ u' γ := by
        intro γ hγ
        rcases Finset.mem_image.1 hγ with ⟨g, hgF, rfl⟩
        have hex : ∃ g' ∈ F, g'.val = g.val := ⟨g, hgF, rfl⟩
        have hch_eq : Classical.choose hex = g := Subtype.ext (Classical.choose_spec hex).2
        have hu'eq : u' g.val = u g := by
          dsimp only [u']
          rw [dite_eq_left_of_eq_true (eq_true hex), hch_eq]
        rw [hu'eq]
        exact hux g hgF
      have hstep := (Classical.choose_spec
        (exists_countable_corson_step e hsupp (Dseq N).val (Dseq N).property)).2.2
      obtain ⟨d, hdN1, hdF'⟩ := hstep x F' hF'sub u' hu'
      refine ⟨π d, hFW fun g hgF ↦ ?_, ⟨d, mem_iUnion.2 ⟨N + 1, hdN1⟩, rfl⟩⟩
      have hgF' : g.val ∈ F' := Finset.mem_image.2 ⟨g, hgF, rfl⟩
      have h1 := hdF' g.val hgF'
      have hex : ∃ g' ∈ F, g'.val = g.val := ⟨g, hgF, rfl⟩
      have hch_eq : Classical.choose hex = g := Subtype.ext (Classical.choose_spec hex).2
      have hu'eq : u' g.val = u g := by
        dsimp only [u']
        rw [dite_eq_left_of_eq_true (eq_true hex), hch_eq]
      rwa [hu'eq] at h1
    have hsub_ran : π '' D ⊆ range πM := by
      rintro _ ⟨d, hd, rfl⟩
      exact ⟨⟨d, subset_closure hd⟩, rfl⟩
    exact closure_minimal hsub_ran hcl_im hmem_cl
  choose r hr using hπ_surj
  have hr_cont : Continuous r := by
    rw [hπM_emb.isInducing.continuous_iff]
    have hcomp : πM ∘ r = π := funext hr
    rw [hcomp]
    exact hπ_cont
  have hr_surj : Surjective r := fun y ↦ ⟨y.val, hπM_inj (hr y.val)⟩
  have hM_conn : IsPreconnected (Set.univ : Set M) := by
    rw [← hr_surj.range_eq, ← image_univ]
    exact isPreconnected_univ.image r hr_cont.continuousOn
  have hbotM : (⊥ : X) ∈ M := subset_closure (mem_iUnion.2 ⟨0, mem_insert ⊥ _⟩)
  have htopM : (⊤ : X) ∈ M := subset_closure (mem_iUnion.2 ⟨0, mem_insert_of_mem _ rfl⟩)
  have hM_univ : M = Set.univ := by
    ext x
    simp only [mem_univ, iff_true]
    by_contra hxM
    have hbot_lt : (⊥ : X) < x := lt_of_le_of_ne bot_le (fun h ↦ hxM (h ▸ hbotM))
    have htop_gt : x < (⊤ : X) := lt_of_le_of_ne le_top (fun h ↦ hxM (h.symm ▸ htopM))
    let U : Set M := {y : M | y.val < x}
    let V : Set M := {y : M | x < y.val}
    have hUo : IsOpen U := isOpen_Iio.preimage continuous_subtypeVal
    have hVo : IsOpen V := isOpen_Ioi.preimage continuous_subtypeVal
    have hcov : (Set.univ : Set M) ⊆ U ∪ V := fun y _ ↦
      lt_or_gt_of_ne fun h ↦ hxM (h ▸ y.property)
    obtain ⟨y, _, hyU, hyV⟩ :=
      hM_conn U V hUo hVo hcov ⟨⟨⊥, hbotM⟩, trivial, hbot_lt⟩ ⟨⟨⊤, htopM⟩, trivial, htop_gt⟩
    exact lt_asymm hyU hyV
  exact ⟨⟨D, hDc, dense_iff_closure_eq.2 hM_univ⟩⟩

/-- Every connected Corson compact linearly orderable space is separable (hence metrizable). -/
theorem corsonCompact_preconnected_linearlyOrderable_separable {X : Type u} [TopologicalSpace X]
    [hC : CorsonCompactSpace X] [PreconnectedSpace X]
    (hlo : ∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder) :
    SeparableSpace X := by
  by_cases hne : Nonempty X
  · rcases hlo with ⟨o, ho⟩
    let : LinearOrder X := o
    let : OrderTopology X := ho
    have : ConnectedSpace X := ⟨hne⟩
    have : CompactSpace X := hC.out.1
    obtain ⟨b, _, hb⟩ := isCompact_univ.exists_isLeast (Set.univ_nonempty (α := X))
    obtain ⟨t, _, ht⟩ := isCompact_univ.exists_isGreatest (Set.univ_nonempty (α := X))
    let : BoundedOrder X :=
      { bot := b
        bot_le := fun x ↦ hb (mem_univ x)
        top := t
        le_top := fun x ↦ ht (mem_univ x) }
    exact corsonCompact_connected_linearlyOrderable_separable
  · rw [not_nonempty_iff] at hne
    infer_instance

/-- The compact Suslin interval is linearly orderable (it carries the order topology of its
inherited linear order). -/
theorem compactSuslinInterval_linearlyOrderable (h : SuslinLine.ExistsBinarySouslinTree) :
    ∃ o : LinearOrder (SuslinProductCone.Interval h),
      @OrderTopology (SuslinProductCone.Interval h) _ o.toPreorder :=
  ⟨inferInstance, inferInstance⟩

/-- The compact Suslin interval has cardinality at most `𝔠` (as a subset of the constructed Suslin
line of cardinality `𝔠`). -/
theorem compactSuslinInterval_cardinalityAtMostContinuum (h : SuslinLine.ExistsBinarySouslinTree) :
    #(SuslinProductCone.Interval h) ≤ 𝔠 :=
  (Cardinal.mk_subtype_le _).trans (SuslinLine.cardinality_continuum h).le

/-- The compact Suslin interval has weight at most `𝔠` (being compact Hausdorff of cardinality at
most `𝔠`). -/
theorem compactSuslinInterval_weightAtMostContinuum (h : SuslinLine.ExistsBinarySouslinTree) :
    WeightAtMostContinuum (SuslinProductCone.Interval h) :=
  compact_t2_cardinalityAtMostContinuum_weight (compactSuslinInterval_cardinalityAtMostContinuum h)

/-- The compact Suslin interval is not Corson compact: every connected compact Corson compact
linearly ordered space is separable, whereas the compact Suslin interval is non-separable. -/
theorem compactSuslinInterval_not_corsonCompact (h : SuslinLine.ExistsBinarySouslinTree) :
    ¬CorsonCompactSpace (SuslinProductCone.Interval h) := fun _ ↦
  SuslinProductCone.interval_not_separable h corsonCompact_connected_linearlyOrderable_separable

end TopologyByExample.CompactHausdorff

end

end _Consolidated_004

-- Source: TopologyByExample.Theorems.CorsonPerfectlyNormal
section _Consolidated_005

/-!
# Perfectly normal Corson compact spaces and nonseparable perfectly normal compacta

A perfectly normal Corson compact space is metrizable exactly when it is separable. This file
shows that non-metrizable examples exist exactly when nonseparable perfectly normal compacta
exist.

* `exists_corsonCompact_perfectlyNormal_of_not_separable`: a nonseparable perfectly normal
  compact Hausdorff space `K` yields a perfectly normal Corson compact space that is not second
  countable.
* `not_separableSpace_of_corsonCompact`: a Corson compact space that is not second countable is
  not separable.

## The construction

Choose points `x ξ`, for `ξ < ω₁`, with `x ξ` outside the closure `C ξ` of the earlier points.
This is possible because `K` is not separable. By first countability, every point of
`K₀ = closure (range x)` lies in some `C γ`. Urysohn functions `g ξ` vanish on `C ξ` and equal
`1` at `x ξ`. The image of `K₀` under `y ↦ (g ξ y)_ξ` is then a Corson compact space. It is
perfectly normal, being a continuous image of a compact perfectly normal space. It is not
separable: a countable set of the image comes from some `C γ`, and its closure misses the image
of `x γ`.

The statement is Proposition 7.5 of Reznichenko's preprint *Hereditarily Lindelöf and
hereditarily separable subspaces of function spaces* (arXiv:2611.04911). That proof uses
Shapirovskiĭ's theorem on irreducible maps onto Corson compacta; the argument above avoids it.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.CorsonPerfectlyNormal

variable {K : Type*} [TopologicalSpace K]

/-- In a nonseparable space, the closure of a countable set is not everything. -/
theorem exists_notMem_closure (hK : ¬ SeparableSpace K) {s : Set K} (hs : s.Countable) :
    ∃ y, y ∉ closure s := by
  by_contra! H
  exact hK ⟨s, hs, H⟩

/-- A Corson compact space that is not second countable is not separable: a separable Corson
compact space is metrizable, and a compact metrizable space is second countable. -/
theorem not_separableSpace_of_corsonCompact {X : Type*} [TopologicalSpace X]
    [hX : CorsonCompactSpace X] (h : ¬ SecondCountableTopology X) : ¬ SeparableSpace X := by
  intro _
  have : CompactSpace X := hX.out.1
  have : MetrizableSpace X := CompactHausdorff.corsonCompact_separable_metrizable
  let := metrizableSpaceMetric X
  exact h inferInstance

namespace Construction

variable (hK : ¬ SeparableSpace K)

open scoped Classical in
/-- A point outside the closure of a set, when there is one. -/
def avoid (s : Set K) : K :=
  if h : ∃ y, y ∉ closure s then h.choose
  else (exists_notMem_closure hK (s := ∅) countable_empty).choose

theorem avoid_notMem {s : Set K} (hs : s.Countable) : avoid hK s ∉ closure s := by
  unfold avoid
  split_ifs with h
  · exact h.choose_spec
  · exact absurd (exists_notMem_closure hK hs) h

/-- The `ω₁`-sequence: each point lies outside the closure of the earlier points. -/
def seq : OmegaOne → K :=
  WellFoundedLT.fix fun ξ y ↦ avoid hK (range fun η : Iio ξ ↦ y η η.property)

theorem seq_eq (ξ : OmegaOne) : seq hK ξ = avoid hK (seq hK '' Iio ξ) := by
  rw [seq, WellFoundedLT.fix_eq]
  congr 1
  ext y
  simp

/-- The closure of the points before `ξ`. -/
def stage (ξ : OmegaOne) : Set K := closure (seq hK '' Iio ξ)

theorem seq_notMem_stage (ξ : OmegaOne) : seq hK ξ ∉ stage hK ξ := by
  rw [stage, seq_eq hK ξ]
  exact avoid_notMem hK ((OmegaOne.countable_Iio ξ).image _)

theorem stage_mono {ξ ζ : OmegaOne} (h : ξ ≤ ζ) : stage hK ξ ⊆ stage hK ζ :=
  closure_mono (image_mono (Iio_subset_Iio h))

theorem isClosed_stage (ξ : OmegaOne) : IsClosed (stage hK ξ) := isClosed_closure

/-- The closure of the whole sequence. -/
def kernel : Set K := closure (range (seq hK))

theorem stage_subset_kernel (ξ : OmegaOne) : stage hK ξ ⊆ kernel hK :=
  closure_mono (image_subset_range _ _)

theorem isCompact_kernel [CompactSpace K] : IsCompact (kernel hK) := isClosed_closure.isCompact

variable [T2Space K] [PerfectlyNormalSpace K]

/-- Urysohn functions separating each point of the sequence from its stage. -/
theorem exists_urysohn (ξ : OmegaOne) :
    ∃ g : C(K, ℝ), EqOn g 0 (stage hK ξ) ∧ g (seq hK ξ) = 1 := by
  obtain ⟨g, h0, h1, -⟩ := exists_continuous_zero_one_of_isClosed (isClosed_stage hK ξ)
    isClosed_singleton (disjoint_singleton_right.mpr (seq_notMem_stage hK ξ))
  exact ⟨g, h0, h1 rfl⟩

/-- The map into `ℝ^ω₁` given by the Urysohn functions. -/
def embed (y : K) : OmegaOne → ℝ := fun ξ ↦ (exists_urysohn hK ξ).choose y

theorem continuous_embed : Continuous (embed hK) :=
  continuous_pi fun ξ ↦ (exists_urysohn hK ξ).choose.continuous

theorem embed_eq_zero {ξ : OmegaOne} {y : K} (hy : y ∈ stage hK ξ) : embed hK y ξ = 0 :=
  (exists_urysohn hK ξ).choose_spec.1 hy

theorem embed_seq (ξ : OmegaOne) : embed hK (seq hK ξ) ξ = 1 :=
  (exists_urysohn hK ξ).choose_spec.2

variable [CompactSpace K]

omit [T2Space K] in
/-- Every point of the closure of the sequence lies in some stage. -/
theorem exists_mem_stage {y : K} (hy : y ∈ kernel hK) : ∃ γ, y ∈ stage hK γ := by
  have := firstCountableTopology_of_countablyCompactSpace_of_perfectlyNormalSpace (X := K)
  obtain ⟨u, hu, ht⟩ := mem_closure_iff_seq_limit.mp hy
  choose ξ hξ using hu
  obtain ⟨β, hβ⟩ := OmegaOne.bddAbove_of_countable (countable_range ξ)
  obtain ⟨γ, hγ⟩ := exists_gt β
  refine ⟨γ, mem_closure_of_tendsto ht (Eventually.of_forall fun n ↦ ?_)⟩
  exact ⟨ξ n, lt_of_le_of_lt (hβ (mem_range_self n)) hγ, hξ n⟩

/-- The Corson compact image. -/
def image : Set (OmegaOne → ℝ) := embed hK '' kernel hK

theorem exists_stage_of_mem_image {z : OmegaOne → ℝ} (hz : z ∈ image hK) :
    ∃ γ, ∃ y ∈ stage hK γ, embed hK y = z := by
  obtain ⟨y, hy, rfl⟩ := hz
  obtain ⟨γ, hγ⟩ := exists_mem_stage hK hy
  exact ⟨γ, y, hγ, rfl⟩

theorem corsonCompactSpace_image : CorsonCompactSpace (image hK) := by
  have : CompactSpace (image hK) :=
    isCompact_iff_compactSpace.mp ((isCompact_kernel hK).image (continuous_embed hK))
  refine ⟨this, inferInstance, OmegaOne, Subtype.val, IsEmbedding.subtypeVal, fun z ↦ ?_⟩
  obtain ⟨γ, y, hy, hz⟩ := exists_stage_of_mem_image hK z.property
  refine (OmegaOne.countable_Iio γ).mono fun ξ hξ ↦ ?_
  by_contra hlt
  exact hξ (hz ▸ embed_eq_zero hK (stage_mono hK (not_lt.mp hlt) hy))

theorem perfectlyNormalSpace_image : PerfectlyNormalSpace (image hK) := by
  have : CompactSpace (kernel hK) := isCompact_iff_compactSpace.mp (isCompact_kernel hK)
  refine SuslinCantorCone.perfectlyNormalSpace_image
    (f := fun y : kernel hK ↦ (⟨embed hK y, mem_image_of_mem _ y.property⟩ : image hK))
    (Continuous.subtype_mk (f := fun y : kernel hK ↦ embed hK y)
      ((continuous_embed hK).comp continuous_subtypeVal) _) ?_
  rintro ⟨z, y, hy, rfl⟩
  exact ⟨⟨y, hy⟩, rfl⟩

theorem not_separableSpace_image : ¬ SeparableSpace (image hK) := by
  intro _
  obtain ⟨E, hEc, hEd⟩ := exists_countable_dense (image hK)
  choose γ y hy hyz using fun z : image hK ↦ exists_stage_of_mem_image hK z.property
  obtain ⟨β, hβ⟩ := OmegaOne.bddAbove_of_countable (hEc.image γ)
  let A : Set (OmegaOne → ℝ) := embed hK '' stage hK β
  have hA : IsClosed A :=
    (((isClosed_stage hK β).isCompact).image (continuous_embed hK)).isClosed
  have hE : E ⊆ Subtype.val ⁻¹' A := fun z hz ↦
    ⟨y z, stage_mono hK (hβ (mem_image_of_mem γ hz)) (hy z), hyz z⟩
  have hp : embed hK (seq hK β) ∈ image hK :=
    mem_image_of_mem _ (subset_closure (mem_range_self β))
  obtain ⟨w, hw, hwe⟩ :=
    closure_minimal hE (hA.preimage continuous_subtypeVal) (hEd ⟨_, hp⟩)
  have h1 : embed hK w β = embed hK (seq hK β) β := congrFun hwe β
  rw [embed_eq_zero hK hw, embed_seq] at h1
  exact zero_ne_one h1

end Construction

/-- A nonseparable perfectly normal compact Hausdorff space yields a perfectly normal Corson
compact space that is not second countable. -/
theorem exists_corsonCompact_perfectlyNormal_of_not_separable [CompactSpace K] [T2Space K]
    [PerfectlyNormalSpace K] (hK : ¬ SeparableSpace K) :
    ∃ (X : Type) (_ : TopologicalSpace X),
      CorsonCompactSpace X ∧ PerfectlyNormalSpace X ∧ ¬ SecondCountableTopology X :=
  ⟨Construction.image hK, inferInstance, Construction.corsonCompactSpace_image hK,
    Construction.perfectlyNormalSpace_image hK,
    fun _ ↦ Construction.not_separableSpace_image hK inferInstance⟩

end TopologyByExample.CorsonPerfectlyNormal

end

end _Consolidated_005

-- Source: TopologyByExample.Theorems.DyadicCardinalCriteria
section _Consolidated_006

/-!
# Cardinal criteria for nonmetrizable dyadic compacta

The Gerlits–Efimov theorem places the Cantor cube of weight `ℵ₁` in every nonmetrizable
dyadic compactum. Consequently:

* under CH every nonmetrizable dyadic compactum contains a copy of `βℕ`;
* if the splitting number is `ℵ₁`, no nonmetrizable dyadic compactum is sequentially compact;
* every dyadic compactum that is not first countable has at least `2 ^ ℵ₁` points.

The first two results were written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it. The cardinality bound was written by
Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

public section

open Cardinal TopologicalSpace Topology

namespace TopologyByExample

namespace CantorCubeOmegaOne

/-- The Cantor cube of weight `ℵ₁` has `2 ^ ℵ₁` points. -/
theorem mk_space : #CantorCubeOmegaOne.Space = (2 : Cardinal.{0}) ^ aleph 1 := by
  change #(OmegaOne → Bool) = _
  rw [mk_arrow, lift_id, lift_id, mk_bool, OrdinalCardinalities.omegaOne]

end CantorCubeOmegaOne

namespace CompactHausdorff

/-- Under CH every nonmetrizable dyadic compactum contains a copy of `βℕ`. -/
theorem containsBetaNat_of_dyadic_of_ch {X : Type*} [TopologicalSpace X] [DyadicSpace X]
    (hCH : Cardinal.continuum.{0} = Cardinal.aleph 1) (hm : ¬MetrizableSpace X) :
    ContainsBetaNat X := by
  obtain ⟨f, hf⟩ := dyadic_not_metrizable_contains_cantorCube_omegaOne hm
  obtain ⟨⟨g, hg⟩⟩ := CantorCubeOmegaOne.containsBetaNat_of_ch hCH
  exact ⟨⟨f ∘ g, hf.comp hg⟩⟩

/-- If the splitting number is `ℵ₁`, then no nonmetrizable dyadic compactum is sequentially
compact. -/
theorem not_seqCompactSpace_of_dyadic_of_splittingNumber_eq {X : Type*} [TopologicalSpace X]
    [DyadicSpace X] (he : CardinalCharacteristics.splittingNumber = Cardinal.aleph 1)
    (hm : ¬MetrizableSpace X) : ¬SeqCompactSpace X := by
  intro hs
  have : T2Space X := (‹DyadicSpace X›.out).2.1
  obtain ⟨f, hf⟩ := dyadic_not_metrizable_contains_cantorCube_omegaOne hm
  have hcl := hf.continuous.isClosedEmbedding hf.injective
  exact CantorCubeOmegaOne.not_seqCompactSpace_of_splittingNumber_eq_aleph_one he
    hcl.seqCompactSpace

/-- A dyadic compactum that is not first countable has at least `2 ^ ℵ₁` points. -/
theorem two_pow_aleph_one_le_mk_of_dyadic {X : Type} [TopologicalSpace X] [DyadicSpace X]
    (hn : ¬FirstCountableTopology X) : (2 : Cardinal) ^ aleph 1 ≤ #X := by
  have hm : ¬MetrizableSpace X := fun _ ↦ hn inferInstance
  obtain ⟨e, he⟩ := dyadic_not_metrizable_contains_cantorCube_omegaOne hm
  exact CantorCubeOmegaOne.mk_space.ge.trans (mk_le_of_injective he.injective)

end CompactHausdorff

end TopologyByExample

end

end _Consolidated_006

-- Source: TopologyByExample.Theorems.StoneCechZeroSetConstruction
section _Consolidated_007

/-!
# Identifying the zero-set-filter compactification

The natural map to the existing Stone–Čech compactification is a homeomorphism.
Disjoint zero-sets are separated by a bounded continuous function, so distinct
maximal zero-set filters have distinct images.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section
open Set Filter Topology TopologicalSpace unitInterval
namespace TopologyByExample.ZeroSets

variable {X : Type*} [TopologicalSpace X]

/-- Disjoint zero-sets admit a continuous unit-interval separator. -/
theorem exists_separator {Z W : ZeroSet X} (hd : Disjoint (Z : Set X) (W : Set X)) :
    ∃ h : X → I, Continuous h ∧ EqOn h 0 (Z : Set X) ∧ EqOn h 1 (W : Set X) := by
  obtain ⟨f, hf, heZ⟩ := Z.property
  obtain ⟨g, hg, heW⟩ := W.property
  have hpos (x : X) : 0 < f x ^ 2 + g x ^ 2 := by
    have hne : f x ≠ 0 ∨ g x ≠ 0 := by
      by_contra hn
      push Not at hn
      exact disjoint_left.mp hd (by simpa only [← heZ, mem_preimage, mem_singleton_iff] using hn.1)
        (by simpa only [← heW, mem_preimage, mem_singleton_iff] using hn.2)
    rcases hne with h | h
    · exact add_pos_of_pos_of_nonneg (sq_pos_of_ne_zero h) (sq_nonneg _)
    · exact add_pos_of_nonneg_of_pos (sq_nonneg _) (sq_pos_of_ne_zero h)
  let h : X → I := fun x ↦ ⟨f x ^ 2 / (f x ^ 2 + g x ^ 2),
    ⟨div_nonneg (sq_nonneg _) (hpos x).le,
      (div_le_one (hpos x)).mpr (le_add_of_nonneg_right (sq_nonneg _))⟩⟩
  refine ⟨h, ((hf.pow 2).div ((hf.pow 2).add (hg.pow 2))
    (fun x ↦ (hpos x).ne')).subtype_mk _, ?_, ?_⟩
  · intro x hx
    apply Subtype.ext
    have hfx : f x = 0 := by simpa only [← heZ, mem_preimage, mem_singleton_iff] using hx
    simp [h, hfx]
  · intro x hx
    apply Subtype.ext
    have hgx : g x = 0 := by simpa only [← heW, mem_preimage, mem_singleton_iff] using hx
    have hfx : f x ^ 2 ≠ 0 := by simpa only [hgx, ne_eq, zero_pow (by decide : 2 ≠ 0),
      add_zero] using (hpos x).ne'
    simp [h, hgx, hfx]

namespace ZUltrafilter

/-- The comparison with the canonical Stone–Čech compactification. -/
def toStoneCech (F : ZUltrafilter X) : StoneCech X := value stoneCechUnit F

/-- The comparison is continuous. -/
theorem continuous_toStoneCech : Continuous (toStoneCech : ZUltrafilter X → StoneCech X) :=
  continuous_value continuous_stoneCechUnit

/-- Point filters are sent to the canonical copy of the original space. -/
@[simp] theorem toStoneCech_pure (x : X) : toStoneCech (pure x) = stoneCechUnit x :=
  value_pure continuous_stoneCechUnit x

/-- Distinct maximal zero-set filters have distinct images in the compactification. -/
theorem toStoneCech_injective :
    Function.Injective (toStoneCech : ZUltrafilter X → StoneCech X) := by
  intro F G hFG
  apply Subtype.ext
  apply SetLike.ext
  intro Z
  suffices ∀ (F G : ZUltrafilter X), toStoneCech F = toStoneCech G →
      Z ∈ F.val → Z ∈ G.val by
    exact ⟨this F G hFG, this G F hFG.symm⟩
  intro F G hFG hZ
  by_contra hG
  obtain ⟨W, hW, hd⟩ := G.exists_disjoint_of_notMem hG
  obtain ⟨h, hh, hhZ, hhW⟩ := exists_separator hd
  let hbar : StoneCech X → I := stoneCechExtend hh
  have hc : Continuous hbar := continuous_stoneCechExtend hh
  have hzero : hbar (toStoneCech F) = 0 := by
    apply (isClosed_singleton.preimage hc).mem_of_tendsto (tendsto_value stoneCechUnit F)
    apply Filter.mem_of_superset ((F.mem_representingUltrafilter Z).mpr hZ)
    intro x hx
    change stoneCechExtend hh (stoneCechUnit x) = 0
    rw [stoneCechExtend_stoneCechUnit hh]
    exact hhZ hx
  have hone : hbar (toStoneCech G) = 1 := by
    apply (isClosed_singleton.preimage hc).mem_of_tendsto (tendsto_value stoneCechUnit G)
    apply Filter.mem_of_superset ((G.mem_representingUltrafilter W).mpr hW)
    intro x hx
    change stoneCechExtend hh (stoneCechUnit x) = 1
    rw [stoneCechExtend_stoneCechUnit hh]
    exact hhW hx
  exact zero_ne_one (hzero.symm.trans ((congrArg hbar hFG).trans hone))

/-- Every canonical compactification point comes from a maximal zero-set filter. -/
theorem toStoneCech_surjective :
    Function.Surjective (toStoneCech : ZUltrafilter X → StoneCech X) := by
  have hc : IsClosed (range (toStoneCech : ZUltrafilter X → StoneCech X)) :=
    (isCompact_range continuous_toStoneCech).isClosed
  have hs : range (stoneCechUnit : X → StoneCech X) ⊆ range toStoneCech := by
    rintro _ ⟨x, rfl⟩
    exact ⟨pure x, toStoneCech_pure x⟩
  intro p
  exact closure_minimal hs hc (denseRange_stoneCechUnit p)

/-- The zero-set-filter presentation is homeomorphic to the canonical compactification. -/
def stoneCechHomeomorph (X : Type*) [TopologicalSpace X] : ZUltrafilter X ≃ₜ StoneCech X :=
  Continuous.homeoOfEquivCompactToT2
    (f := Equiv.ofBijective toStoneCech ⟨toStoneCech_injective, toStoneCech_surjective⟩)
    continuous_toStoneCech

/-- The identification preserves the specified inclusion of the original space. -/
@[simp] theorem stoneCechHomeomorph_pure (x : X) :
    stoneCechHomeomorph X (pure x) = stoneCechUnit x := toStoneCech_pure x

/-- The zero-set-filter topology is Hausdorff. -/
instance : T2Space (ZUltrafilter X) := (stoneCechHomeomorph X).symm.t2Space

/-- The zero-set-filter and evaluation-cube presentations agree, preserving inclusion. -/
def evaluationHomeomorph (X : Type*) [TopologicalSpace X] :
    ZUltrafilter X ≃ₜ StoneCechConstruction.EvaluationClosure X :=
  (stoneCechHomeomorph X).trans (StoneCechConstruction.evaluationClosureHomeomorph X)

/-- The comparison with the evaluation cube preserves the original point. -/
@[simp] theorem evaluationHomeomorph_pure (x : X) :
    evaluationHomeomorph X (pure x) = StoneCechConstruction.unit X x := by
  simp [evaluationHomeomorph]

/-- For a Tychonoff space, the point-filter map is a dense embedding. -/
theorem isDenseEmbedding_pure [T35Space X] : IsDenseEmbedding (pure : X → ZUltrafilter X) := by
  have he : (pure : X → ZUltrafilter X) = (stoneCechHomeomorph X).symm ∘ stoneCechUnit := by
    funext x
    apply (stoneCechHomeomorph X).injective
    simp
  rw [he]
  exact {
    toIsInducing := (stoneCechHomeomorph X).symm.isInducing.comp isInducing_stoneCechUnit
    injective := (stoneCechHomeomorph X).symm.injective.comp injective_stoneCechUnit_of_t35Space
    dense := (stoneCechHomeomorph X).symm.surjective.denseRange.comp
      denseRange_stoneCechUnit (stoneCechHomeomorph X).symm.continuous }

/-- Every continuous map into a compact Hausdorff space has a unique continuous extension. -/
theorem existsUnique_extension {Y : Type*} [TopologicalSpace Y] [CompactSpace Y] [T2Space Y]
    {f : X → Y} (hf : Continuous f) :
    ∃! g : ZUltrafilter X → Y, Continuous g ∧ g ∘ pure = f := by
  refine ⟨value f, ⟨continuous_value hf, funext (value_pure hf)⟩, ?_⟩
  intro g hg
  apply denseRange_pure.equalizer hg.1 (continuous_value hf)
  funext x
  exact (congrFun hg.2 x).trans (value_pure hf x).symm

end ZUltrafilter
end TopologyByExample.ZeroSets

end

end _Consolidated_007

-- Source: TopologyByExample.Theorems.StoneCechZeroSetPresentation
section _Consolidated_008

/-!
# The zero-set presentation and the corrected extension formula

Closed sets are intersections of zero-sets. The extension value is the unique
point common to the image zero-set filter. Its closed inverse images are
intersections of membership sets for zero-set neighborhoods, not single
membership sets for the original closed set.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section
open Set Filter Topology TopologicalSpace unitInterval
namespace TopologyByExample.ZeroSets

variable {X : Type*} [TopologicalSpace X]

/-- A closed set and an exterior point have a separating zero-set neighborhood. -/
theorem exists_zeroSet_neighborhood [CompletelyRegularSpace X] {A : Set X}
    (hA : IsClosed A) {p : X} (hp : p ∉ A) :
    ∃ Z : ZeroSet X, A ⊆ interior (Z : Set X) ∧ p ∉ (Z : Set X) := by
  obtain ⟨g, hg, hgp, hgA⟩ := CompletelyRegularSpace.completely_regular p A hA hp
  let Z : ZeroSet X := ⟨{x | (1 / 2 : ℝ) ≤ g x},
    isZeroSet_ge (continuous_subtypeVal.comp hg) (1 / 2)⟩
  refine ⟨Z, ?_, ?_⟩
  · intro x hx
    apply mem_interior_iff_mem_nhds.mpr
    have ho : IsOpen {x | (1 / 2 : ℝ) < g x} :=
      isOpen_lt continuous_const (continuous_subtypeVal.comp hg)
    refine mem_of_superset (ho.mem_nhds ?_) (fun x h ↦ by
      change (1 / 2 : ℝ) ≤ g x
      exact le_of_lt h)
    change (1 / 2 : ℝ) < g x
    rw [hgA hx]
    norm_num
  · change ¬ (1 / 2 : ℝ) ≤ g p
    rw [hgp]
    norm_num

/-- In a completely regular space, zero-sets form a closed basis. -/
theorem IsClosed.eq_iInter_zeroSets [CompletelyRegularSpace X] {A : Set X} (hA : IsClosed A) :
    A = ⋂ (Z : ZeroSet X) (_ : A ⊆ (Z : Set X)), (Z : Set X) := by
  ext x
  constructor
  · intro hx
    exact mem_iInter.mpr fun Z ↦ mem_iInter.mpr fun hZ ↦ hZ hx
  · intro hx
    by_contra hn
    obtain ⟨Z, hAZ, hxZ⟩ := exists_zeroSet_neighborhood hA hn
    exact hxZ (mem_iInter.mp (mem_iInter.mp hx Z) (hAZ.trans interior_subset))

namespace ZUltrafilter

variable {Y : Type*} [TopologicalSpace Y] [CompactSpace Y] [T2Space Y]

/-- The image zero-set filter has exactly the extension value as its common point. -/
theorem iInter_pullback_members {f : X → Y} (hf : Continuous f) (F : ZUltrafilter X) :
    (⋂ (Z : ZeroSet Y) (_ : pullback hf Z ∈ F.val), (Z : Set Y)) = {value f F} := by
  ext y
  constructor
  · intro hy
    by_contra hne
    have hny : value f F ∉ ({y} : Set Y) := by
      simpa only [mem_singleton_iff, eq_comm] using hne
    obtain ⟨g, hg, hg0, hg1⟩ := CompletelyRegularSpace.completely_regular
      (value f F) {y} isClosed_singleton hny
    let V : ZeroSet Y := ⟨{z | (g z : ℝ) ≤ 1 / 2},
      isZeroSet_le (continuous_subtypeVal.comp hg) (1 / 2)⟩
    have hvi : value f F ∈ interior (V : Set Y) := by
      apply mem_interior_iff_mem_nhds.mpr
      have ho : IsOpen {z | (g z : ℝ) < 1 / 2} :=
        isOpen_lt (continuous_subtypeVal.comp hg) continuous_const
      refine mem_of_superset (ho.mem_nhds ?_) (fun z h ↦ by
        change (g z : ℝ) ≤ 1 / 2
        exact le_of_lt h)
      change (g (value f F) : ℝ) < 1 / 2
      rw [hg0]
      norm_num
    have hyV := mem_iInter.mp (mem_iInter.mp hy V) (mem_of_value_mem_interior hf F V hvi)
    change (g y : ℝ) ≤ 1 / 2 at hyV
    rw [hg1 (mem_singleton _)] at hyV
    norm_num at hyV
  · rintro rfl
    exact mem_iInter.mpr fun Z ↦ mem_iInter.mpr fun hZ ↦ value_mem_of_mem hf F Z hZ

/-- Correct inverse-image formula: closed sets use all zero-set neighborhoods. -/
theorem preimage_closed_eq_iInter {f : X → Y} (hf : Continuous f) {A : Set Y}
    (hA : IsClosed A) :
    value f ⁻¹' A =
      ⋂ (Z : ZeroSet Y) (_ : A ⊆ interior (Z : Set Y)), basic (pullback hf Z) := by
  ext F
  constructor
  · intro hF
    exact mem_iInter.mpr fun Z ↦ mem_iInter.mpr fun hZ ↦
      mem_of_value_mem_interior hf F Z (hZ hF)
  · intro hF
    by_contra hn
    obtain ⟨Z, hAZ, hFZ⟩ := exists_zeroSet_neighborhood hA hn
    exact hFZ (value_mem_of_mem hf F Z (mem_iInter.mp (mem_iInter.mp hF Z) hAZ))

/-- The zero-set compactification, with its precise evaluation-cube identification. -/
theorem zeroSet_compactification [T35Space X] :
    CompactSpace (ZUltrafilter X) ∧ T2Space (ZUltrafilter X) ∧
      IsDenseEmbedding (pure : X → ZUltrafilter X) ∧
      ∃ e : ZUltrafilter X ≃ₜ StoneCechConstruction.EvaluationClosure X,
        ∀ x, e (pure x) = StoneCechConstruction.unit X x :=
  ⟨inferInstance, inferInstance, isDenseEmbedding_pure,
    evaluationHomeomorph X, evaluationHomeomorph_pure⟩

/-- The extension characterized by its image zero-sets and closed inverse images. -/
theorem existsUnique_extension_described {f : X → Y} (hf : Continuous f) :
    ∃! g : ZUltrafilter X → Y, Continuous g ∧ g ∘ pure = f ∧
      (∀ F, (⋂ (Z : ZeroSet Y) (_ : pullback hf Z ∈ F.val), (Z : Set Y)) = {g F}) ∧
      ∀ A : Set Y, IsClosed A →
        g ⁻¹' A = ⋂ (Z : ZeroSet Y) (_ : A ⊆ interior (Z : Set Y)),
          basic (pullback hf Z) := by
  refine ⟨value f, ⟨continuous_value hf, funext (value_pure hf),
    iInter_pullback_members hf, fun _ hA ↦ preimage_closed_eq_iInter hf hA⟩, ?_⟩
  intro g hg
  apply denseRange_pure.equalizer hg.1 (continuous_value hf)
  funext x
  exact (congrFun hg.2.1 x).trans (value_pure hf x).symm

end ZUltrafilter
end TopologyByExample.ZeroSets

end

end _Consolidated_008

-- Source: TopologyByExample.Theorems.TorontoBeta
section _Consolidated_009

/-!
# Closure traces over small subsets of Toronto spaces

Under GCH there are few closure traces over every small subset. Choosing
successive pairs of points with the same trace on all their predecessors
gives a full subspace where no closed copy of the Stone–Čech compactification
of the natural numbers can occur.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Topology Cardinal Function TopologicalSpace

universe u

namespace TopologyByExample.TorontoBeta

variable {X : Type u} [TopologicalSpace X]

/-- Label a point by all subsets of a test set whose closure contains it. -/
def label (D : Set X) (x : X) : Set (Set D) :=
  {A | x ∈ closure (Subtype.val '' A)}

private theorem read_label (D : Set X) {f : X → X} (hf : IsEmbedding f) (p : D → X)
    (hp : ∀ d, f (p d) = d.val) (x : X) :
    label D (f x) = {A | x ∈ closure (p '' A)} := by
  ext A
  change f x ∈ closure (Subtype.val '' A) ↔ x ∈ closure (p '' A)
  rw [hf.closure_eq_preimage_closure_image (p '' A), image_image]
  simp only [hp,mem_preimage]

variable [TorontoSpace X] [Infinite X]

private theorem count (D : Set X) (hd : #D < #X) (hc : #(D → X) ≤ #X) :
    #(range (label D)) < #X := by
  classical
  apply mk_range_le.lt_of_ne
  intro he
  let R := range (label D) \ (label D '' D)
  have hR : #R = #X := by
    have hi : (range (label D)).Infinite :=
      aleph0_le_mk_set.mp (by rw [he]; exact aleph0_le_mk _)
    exact (mk_sdiff_eq_left hi (mk_image_le.trans_lt (hd.trans_eq he.symm))).trans he
  obtain ⟨e⟩ : Nonempty ((X × X) ≃ R) := Cardinal.eq.mp (by
    rw [mk_prod,lift_id,mul_eq_self (aleph0_le_mk X),hR])
  obtain ⟨a,b,hab⟩ := exists_pair_ne X
  let A (s : Set X) := {x | x ∈ D ∨ ∃ z : X, label D x = (e (a,z)).val ∨
    (z ∈ s ∧ label D x = (e (b,z)).val)}
  have hcard (s) : #(A s) = #X := by
    have hex (z : X) : ∃ x : X, label D x = (e (a,z)).val :=
      (e (a,z)).property.1
    choose p hp using hex
    let f (z : X) : A s := ⟨p z, Or.inr ⟨z,Or.inl (hp z)⟩⟩
    apply le_antisymm (mk_set_le _)
    apply mk_le_of_injective (f := f)
    intro z w h
    have hh : p z = p w := congrArg Subtype.val h
    exact congrArg Prod.snd (e.injective (Subtype.ext
      ((hp z).symm.trans ((congrArg (label D) hh).trans (hp w)))))
  have hex (s : Set X) :
      ∃ (f : X → X) (p : D → X), IsEmbedding f ∧ range f = A s ∧
        ∀ d, f (p d) = d.val := by
    obtain ⟨u⟩ := TorontoSpace.out _ (Cardinal.eq.mp (hcard s).symm)
    refine ⟨Subtype.val ∘ u, fun d ↦ u.symm ⟨d,Or.inl d.property⟩,
      IsEmbedding.subtypeVal.comp u.isEmbedding, ?_, ?_⟩
    · rw [range_comp,u.surjective.range_eq,image_univ,Subtype.range_coe]
    intro d
    simp
  choose f p hf hr hp using hex
  have mark (s : Set X) (z : X) :
      z ∈ s ↔ ∃ x, label D (f s x) = (e (b,z)).val := by
    constructor
    · intro hz
      obtain ⟨y,hy⟩ := (e (b,z)).property.1
      have h : y ∈ range (f s) := by
        rw [hr]
        exact Or.inr ⟨z,Or.inr ⟨hz,hy⟩⟩
      obtain ⟨x,rfl⟩ := h
      exact ⟨x,hy⟩
    rintro ⟨x,he⟩
    have h : f s x ∈ A s := (hr s) ▸ mem_range_self x
    rcases h with h | ⟨w, hw | ⟨hw, he'⟩⟩
    · exact ((e (b,z)).property.2 ⟨_,h,he⟩).elim
    · exact (hab (congrArg Prod.fst (e.injective (Subtype.ext (hw.symm.trans he))))).elim
    exact (show w = z from congrArg Prod.snd
      (e.injective (Subtype.ext (he'.symm.trans he)))) ▸ hw
  have hi : Injective p := by
    intro s t he
    ext z
    rw [mark s,mark t]
    simp_rw [read_label D (hf s) _ (hp s),read_label D (hf t) _ (hp t),he]
  have h := (mk_le_of_injective hi).trans hc
  rw [mk_set] at h
  exact (Cardinal.cantor _).not_ge h

/-- Under GCH there are fewer labels over a small set than points. -/
theorem few (h : Cardinals.GCH.{u}) {D : Set X} (hd : #D < #X) :
    #(range (label D)) < #X := by
  by_cases hb : 2 ^ ((2 : Cardinal.{u}) ^ #D) < #X
  · exact (mk_set_le _).trans_lt (by rw [mk_set,mk_set]; exact hb)
  have hi : ℵ₀ ≤ #D := by
    by_contra! hl
    have : Finite D := mk_lt_aleph0_iff.mp hl
    have hm : #(Set (Set D)) < #X :=
      (mk_lt_aleph0_iff.mpr inferInstance).trans_le (aleph0_le_mk _)
    rw [mk_set,mk_set] at hm
    exact hb hm
  have ht : 2 ^ #D ≤ #X := by rw [h _ hi]; exact Order.succ_le_of_lt hd
  apply count D hd
  rw [mk_arrow,lift_id,lift_id]
  rcases ht.eq_or_lt with he|he
  · rw [← he,← Cardinal.power_mul,Cardinal.mul_eq_self hi]
  have he' : 2 ^ ((2 : Cardinal.{u}) ^ #D) = #X := by
    apply le_antisymm _ (le_of_not_gt hb)
    rw [h _ (hi.trans (Cardinal.cantor _).le)]
    exact Order.succ_le_of_lt he
  have hh := mul_eq_left (hi.trans (Cardinal.cantor #D).le) (Cardinal.cantor #D).le
    (aleph0_pos.trans_le hi).ne'
  rw [← he',← Cardinal.power_mul,hh]

/-- A space of stages for choosing successive pairs. -/
abbrev Stage (X : Type u) := (#X).ord.ToType

/-- The points occurring before a given pair. -/
def past (f : Stage X → X × X) (a : Stage X) : Set X :=
  {x | ∃ (b : Stage X) (_ : b < a), x = (f b).1 ∨ x = (f b).2}

/-- One can choose a full sequence of disjoint pairs, each pair having
identical labels over its predecessors. -/
theorem pairs (h : Cardinals.GCH.{u}) : ∃ f : Stage X → X × X, ∀ a,
    (f a).1 ≠ (f a).2 ∧ (f a).1 ∉ past f a ∧ (f a).2 ∉ past f a ∧
    label (past f a) (f a).1 = label (past f a) (f a).2 := by
  classical
  have fresh (a : Stage X) (g : ∀ b, b < a → X × X) :
      ∃ p : X × X, let D := {x | ∃ (b : Stage X) (hb : b < a),
        x = (g b hb).1 ∨ x = (g b hb).2}
        p.1 ≠ p.2 ∧ p.1 ∉ D ∧ p.2 ∉ D ∧ label D p.1 = label D p.2 := by
    let D := {x | ∃ (b : Stage X) (hb : b < a), x = (g b hb).1 ∨ x = (g b hb).2}
    have ha : #(Iio a) < #X := by
      have he := mk_Iio_lt a (by simp [Stage])
      simpa [Stage] using he
    let u (b : Iio a) := g b b.property
    have hd : #D < #X := by
      have hs : D ⊆ range (Prod.fst ∘ u) ∪ range (Prod.snd ∘ u) := by
        rintro x ⟨b,hb,h|h⟩
        · exact Or.inl ⟨⟨b,hb⟩,h.symm⟩
        exact Or.inr ⟨⟨b,hb⟩,h.symm⟩
      exact (mk_le_mk_of_subset hs).trans_lt ((mk_union_le _ _).trans_lt
        (add_lt_of_lt (aleph0_le_mk _) (mk_range_le.trans_lt ha) (mk_range_le.trans_lt ha)))
    let t (x : (Dᶜ : Set X)) := rangeFactorization (label D) x
    have ht : ¬ Injective t := by
      intro he
      have hc := (mk_le_of_injective he).trans_lt (few h hd)
      rw [mk_compl_of_infinite D hd] at hc
      exact lt_irrefl _ hc
    obtain ⟨x,y,he,hne⟩ := not_injective_iff.mp ht
    exact ⟨(x.val,y.val),fun h ↦ hne (Subtype.ext h),x.property,y.property,
      congrArg Subtype.val he⟩
  let f : Stage X → X × X := wellFounded_lt.fix fun a g ↦ (fresh a g).choose
  refine ⟨f,fun a ↦ ?_⟩
  have he : f a = (fresh a (fun b _ ↦ f b)).choose := WellFounded.fix_eq _ _ _
  rw [he]
  exact (fresh a (fun b _ ↦ f b)).choose_spec

omit [TopologicalSpace X] [TorontoSpace X] [Infinite X] in
private theorem first {T : Set (Stage X)} (hT : T.Infinite) :
    ∃ S : Set (Stage X), S ⊆ T ∧ S.Countable ∧ S.Infinite ∧
      ∀ a ∈ T, a ∉ S → ∀ b ∈ S, b < a := by
  let S := {a ∈ T | (T ∩ Iio a).Finite}
  have hlt (a : Stage X) (ha : a ∈ S) (b : Stage X) (hb : b ∈ S) (h : a < b) :
      (T ∩ Iio a).ncard < (T ∩ Iio b).ncard := by
    apply ncard_lt_ncard _ hb.2
    exact ⟨inter_subset_inter_right _ (Iio_subset_Iio h.le),fun he ↦
      lt_irrefl a (he ⟨ha.1,h⟩).2⟩
  have hs : S.Countable := by
    let m (a : S) := (T ∩ Iio a.val).ncard
    have hi : Injective m := by
      intro a b h
      apply Subtype.ext
      exact le_antisymm (le_of_not_gt fun hh ↦
        (hlt _ b.property _ a.property hh).ne h.symm) (le_of_not_gt fun hh ↦
        (hlt _ a.property _ b.property hh).ne h)
    exact countable_coe_iff.mp hi.countable
  refine ⟨S,fun _ h ↦ h.1,hs,?_,?_⟩
  · intro h
    have hne : (T \ S).Nonempty := not_subset.mp (fun hh ↦ hT (h.subset hh))
    obtain ⟨a,ha,hmin⟩ := wellFounded_lt.has_min _ hne
    apply ha.2
    refine ⟨ha.1,h.subset fun b hb ↦ ?_⟩
    exact by_contra fun hn ↦ hmin b ⟨hb.1,hn⟩ hb.2
  intro a ha hn b hb
  exact lt_of_not_ge fun he ↦ hn ⟨ha,hb.2.subset (inter_subset_inter_right _
    (Iio_subset_Iio he))⟩

omit [TopologicalSpace X] [TorontoSpace X] [Infinite X] in
private theorem initial {Y : Type*} [Infinite Y] (r : Y → Stage X)
    (hr : ∀ a, (r ⁻¹' {a}).Finite) :
    ∃ S : Set Y, S.Countable ∧ S.Infinite ∧
      ∀ x ∉ S, ∀ y ∈ S, r y < r x := by
  have hi : (range r).Infinite := by
    intro hf
    exact (Set.infinite_univ (α := Y)) ((hf.biUnion fun a _ ↦ hr a).subset fun y _ ↦
      mem_iUnion₂.mpr ⟨r y,mem_range_self _,rfl⟩)
  obtain ⟨T,hT,hc,ht,hh⟩ := first hi
  refine ⟨r ⁻¹' T,?_,?_,fun x hx y hy ↦ hh _ (mem_range_self x) hx _ hy⟩
  · exact (hc.biUnion fun a _ ↦ (hr a).countable).mono fun y hy ↦
      mem_iUnion₂.mpr ⟨r y,hy,rfl⟩
  intro he
  exact ht (image_preimage_eq_of_subset hT ▸ he.image r)

omit [TorontoSpace X] [Infinite X] in
private theorem same {D : Set X} {x y : X} (h : label D x = label D y)
    {S : Set X} (hs : S ⊆ D) (hx : x ∈ closure S) : y ∈ closure S := by
  have he : Subtype.val '' ((Subtype.val : D → X) ⁻¹' S) = S :=
    image_preimage_eq_of_subset (by rw [Subtype.range_coe]; exact hs)
  have ht : (Subtype.val : D → X) ⁻¹' S ∈ label D x := by
    change x ∈ closure _
    rwa [he]
  rw [h] at ht
  change y ∈ closure _ at ht
  rwa [he] at ht

omit [TorontoSpace X] [Infinite X] in
private theorem double_hit {D : Set X} {x y : X} (h : label D x = label D y)
    {Y : Type*} [TopologicalSpace Y] [T2Space Y] {g : Y → X} (hg : IsEmbedding g)
    {A : Set Y} (ha : g '' A ⊆ D) {z : Y} (hz : z ∈ closure A) (he : g z = x)
    (hy : y ∈ range g) : x = y := by
  obtain ⟨w,rfl⟩ := hy
  subst x
  by_contra hn
  obtain ⟨U,V,hu,hv,hz',hw,hd⟩ := t2_separation (fun h ↦ hn (congrArg g h))
  have hc : z ∈ closure (U ∩ A) := by
    apply mem_closure_iff.mpr
    intro W ho he
    obtain ⟨t,⟨ht,ht'⟩,hA⟩ := mem_closure_iff.mp hz _ (ho.inter hu) ⟨he,hz'⟩
    exact ⟨t,ht,ht',hA⟩
  rw [hg.closure_eq_preimage_closure_image] at hc
  have hw' : w ∈ closure (U ∩ A) := by
    rw [hg.closure_eq_preimage_closure_image]
    exact same h ((image_mono inter_subset_right).trans ha) hc
  obtain ⟨_,ht,ht',_⟩ := mem_closure_iff.mp hw' _ hv hw
  exact disjoint_left.mp hd ht' ht

/-- Under GCH a Toronto space has no closed copy of the Stone–Čech
compactification of the natural numbers. -/
theorem no_closed (h : Cardinals.GCH.{u}) {f : Ultrafilter ℕ → X}
    (hf : IsClosedEmbedding f) : False := by
  classical
  obtain ⟨p,hp⟩ := pairs (X := X) h
  let A := {x : X | ∃ a, x = (p a).1 ∨ x = (p a).2}
  have hA : #A = #X := by
    let i (a : Stage X) : A := ⟨(p a).1, a, Or.inl rfl⟩
    have hi : Injective i := by
      intro a b he
      have hh : (p a).1 = (p b).1 := congrArg Subtype.val he
      rcases lt_trichotomy a b with h | h | h
      · exact ((hp b).2.1 ⟨a,h,Or.inl hh.symm⟩).elim
      · exact h
      exact ((hp a).2.1 ⟨b,h,Or.inl hh⟩).elim
    exact le_antisymm (mk_set_le _) (by simpa [Stage] using mk_le_of_injective hi)
  obtain ⟨e⟩ := TorontoSpace.out A (Cardinal.eq.mp hA.symm)
  let g := Subtype.val ∘ e ∘ f
  have hg : IsEmbedding g :=
    IsEmbedding.subtypeVal.comp (e.isEmbedding.comp hf.isEmbedding)
  have closed : ∀ y ∈ A, y ∈ closure (range g) → y ∈ range g := by
    intro y hy hh
    have hc := e.isClosedEmbedding.comp hf
    have hn : (⟨y,hy⟩ : A) ∈ closure (range (e ∘ f)) := by
      rw [IsEmbedding.subtypeVal.closure_eq_preimage_closure_image, ← range_comp]
      exact hh
    rw [hc.isClosed_range.closure_eq] at hn
    obtain ⟨z,hz⟩ := hn
    exact ⟨z,congrArg Subtype.val hz⟩
  choose r hr using fun z ↦ (e (f z)).property
  have hm (a : Stage X) : (r ⁻¹' {a}).Finite := by
    have hh : r ⁻¹' {a} ⊆ g ⁻¹' {(p a).1,(p a).2} := by
      intro z hz
      obtain rfl : r z = a := hz
      exact hr z
    exact ((Set.toFinite _).preimage hg.injective.injOn).subset hh
  have : Infinite (Ultrafilter ℕ) := Infinite.of_injective pure Ultrafilter.pure_injective
  obtain ⟨S,hS,hs,he⟩ := initial r hm
  have hc : IsClosed S := by
    apply closure_eq_iff_isClosed.mp
    apply Subset.antisymm _ subset_closure
    intro z hz
    by_contra hn
    let a := r z
    have hsub : g '' S ⊆ past p a := by
      rintro _ ⟨w,hw,rfl⟩
      exact ⟨r w,he z hn w hw,hr w⟩
    obtain ⟨y,hy,hy',hh⟩ :
        ∃ y ∈ A, g z ≠ y ∧ label (past p a) (g z) = label (past p a) y := by
      have he : g z = (p a).1 ∨ g z = (p a).2 := hr z
      rcases he with h|h
      · exact ⟨(p a).2,⟨a,Or.inr rfl⟩, h ▸ (hp a).1, by rw [h]; exact (hp a).2.2.2⟩
      exact ⟨(p a).1,⟨a,Or.inl rfl⟩, h ▸ (hp a).1.symm, by rw [h]; exact (hp a).2.2.2.symm⟩
    have hit : y ∈ range g := by
      apply closed _ hy
      apply closure_mono (image_subset_range g S)
      apply same hh hsub
      exact (hg.closure_eq_preimage_closure_image S ▸ hz :
        z ∈ g ⁻¹' closure (g '' S))
    exact hy' (double_hit hh hg hsub hz rfl hit)
  have hm := NovakDisjointSupports.cardinal_infinite_closed hc hs
  exact (aleph0_le_continuum.trans_lt (Cardinal.cantor _)).not_ge
    (hm ▸ mk_le_aleph0_iff.mpr hS.to_subtype)

/-- An infinite Toronto space with an isolated point is scattered. -/
theorem scattered [HasIsolatedPoint X] : ScatteredSpace X := by
  let B := {x : X | ∃ A, Preperfect A ∧ x ∈ A}
  have hb : #B < #X := by
    apply (mk_set_le _).lt_of_ne
    intro he
    obtain ⟨e⟩ := TorontoSpace.out B (Cardinal.eq.mp he.symm)
    obtain ⟨x,hx⟩ := HasIsolatedPoint.exists_isOpen_singleton (X := X)
    let f : X → X := Subtype.val ∘ e
    have hf : IsEmbedding f := IsEmbedding.subtypeVal.comp e.isEmbedding
    obtain ⟨U,hu,he⟩ := hf.isInducing.isOpen_iff.mp hx
    obtain ⟨A,hA,ha⟩ := (e x).property
    have ha' := hA _ ha
    rw [accPt_iff_nhds] at ha'
    have hm : f x ∈ U := show x ∈ f ⁻¹' U by rw [he]; exact rfl
    obtain ⟨y,⟨hy,hya⟩,hne⟩ := ha' U (hu.mem_nhds hm)
    obtain ⟨z,hz⟩ := e.surjective ⟨y,A,hA,hya⟩
    have hzy : f z = y := congrArg Subtype.val hz
    have hz' : z = x := show z ∈ ({x} : Set X) by
      rw [← he]
      exact show f z ∈ U by rwa [hzy]
    exact hne (hzy.symm.trans (congrArg f hz'))
  obtain ⟨e⟩ := TorontoSpace.out Bᶜ (Cardinal.eq.mp (mk_compl_of_infinite B hb).symm)
  let f : X → X := Subtype.val ∘ e
  have hf : IsEmbedding f := IsEmbedding.subtypeVal.comp e.isEmbedding
  constructor
  intro A hA
  have hp : Preperfect (f '' A) := by
    rintro _ ⟨x,hx,rfl⟩
    have hh := hA x hx
    rw [accPt_iff_nhds] at hh ⊢
    intro U hu
    obtain ⟨z,⟨hz,hza⟩,hne⟩ := hh (f ⁻¹' U) (hf.continuous.continuousAt.preimage_mem_nhds hu)
    exact ⟨f z,⟨hz,mem_image_of_mem f hza⟩,fun h ↦ hne (hf.injective h)⟩
  exact Set.eq_empty_of_forall_notMem fun x hx ↦
    (e x).property ⟨_,hp,mem_image_of_mem f hx⟩

omit [Infinite X] in
/-- In a Toronto space without isolated points all proper closed
subsets have strictly smaller cardinality. -/
theorem small_closed (hi : ¬ HasIsolatedPoint X) {A : Set X}
    (hc : IsClosed A) (hn : A ≠ Set.univ) : #A < #X := by
  apply (mk_set_le _).lt_of_ne
  intro he
  obtain ⟨x,hx⟩ := not_forall.mp (fun h ↦ hn (Set.eq_univ_of_forall h))
  have ha : #(insert x A : Set X) = #X :=
    le_antisymm (mk_set_le _) (he ▸ mk_le_mk_of_subset (subset_insert x A))
  obtain ⟨e⟩ := TorontoSpace.out _ (Cardinal.eq.mp ha.symm)
  let f : X → X := Subtype.val ∘ e
  have hf : IsEmbedding f := IsEmbedding.subtypeVal.comp e.isEmbedding
  obtain ⟨z,hz⟩ := e.surjective ⟨x,mem_insert _ _⟩
  have he' : f z = x := congrArg Subtype.val hz
  have hs : f ⁻¹' Aᶜ = {z} := by
    ext y
    constructor
    · intro h
      exact hf.injective (((e y).property.resolve_right h).trans he'.symm)
    intro h
    change y = z at h
    rw [h]
    exact show f z ∉ A by rwa [he']
  exact hi ⟨z, by rw [← hs]; exact hc.isOpen_compl.preimage hf.continuous⟩

/-- Any copy of the Stone–Čech compactification of the naturals in
a Toronto space yields a closed copy. -/
theorem closed_copy [ContainsBetaNat X] :
    ∃ g : Ultrafilter ℕ → X, IsClosedEmbedding g := by
  have hi : ¬ HasIsolatedPoint X := fun _ ↦
    SizeTwoGapResolutions.not_scatteredSpace_of_containsBetaNat (X := X) scattered
  obtain ⟨f,hf⟩ := ContainsBetaNat.out (X := X)
  let K := (range (pure : ℕ → Ultrafilter ℕ))ᶜ
  have hk : K.Infinite := infinite_coe_iff.mp (inferInstance : Infinite StoneCechRemainder)
  have hc : IsClosed K := StoneCechRemainder.isOpen_range_pure.isClosed_compl
  obtain ⟨g,hg⟩ := StoneCechNaturals.exists_closedEmbedding_of_infinite_isClosed hk hc
  have hn : closure (f '' K) ≠ Set.univ := by
    intro he
    have h : (pure 0 : Ultrafilter ℕ) ∈ closure K := by
      rw [hf.closure_eq_preimage_closure_image,he]
      trivial
    rw [hc.closure_eq] at h
    exact h (mem_range_self 0)
  let Y := f '' K ∪ (closure (f '' K))ᶜ
  have hy : #Y = #X := le_antisymm (mk_set_le _) (le_trans
    (mk_compl_of_infinite _ (small_closed hi isClosed_closure hn)).ge
    (mk_le_mk_of_subset subset_union_right))
  obtain ⟨e⟩ := TorontoSpace.out _ (Cardinal.eq.mp hy.symm)
  let u : K → Y := fun x ↦ ⟨f x, Or.inl (mem_image_of_mem _ x.property)⟩
  have hu : IsClosedEmbedding u := by
    have hh : (Subtype.val : Y → X) ∘ u = f ∘ (Subtype.val : K → Ultrafilter ℕ) := rfl
    refine ⟨IsEmbedding.subtypeVal.of_comp_iff.mp ?_,?_⟩
    · rw [hh]
      exact hf.comp IsEmbedding.subtypeVal
    have he : range u = Subtype.val ⁻¹' closure (f '' K) := by
      ext x
      constructor
      · rintro ⟨y,rfl⟩
        exact subset_closure (mem_image_of_mem _ y.property)
      intro hx
      obtain ⟨y,hy,he⟩ := x.property.resolve_right (not_not.mpr hx)
      exact ⟨⟨y,hy⟩,Subtype.ext he⟩
    rw [he]
    exact isClosed_closure.preimage continuous_subtypeVal
  exact ⟨_,e.symm.isClosedEmbedding.comp (hu.comp hg)⟩

omit [Infinite X] in
/-- Under GCH no Toronto space contains a copy of the Stone–Čech
compactification of the naturals. -/
theorem no_beta (h : Cardinals.GCH.{u}) : ¬ ContainsBetaNat X := by
  intro hc
  obtain ⟨f,hf⟩ := hc.out
  have : Infinite X := Infinite.of_injective (f ∘ (pure : ℕ → Ultrafilter ℕ))
    (hf.injective.comp Ultrafilter.pure_injective)
  obtain ⟨_,he⟩ := closed_copy (X := X)
  exact no_closed h he

end TopologyByExample.TorontoBeta

end

end _Consolidated_009
