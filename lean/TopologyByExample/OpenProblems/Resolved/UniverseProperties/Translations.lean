/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.UniverseProperties.Definitions
public import TopologyByExample.Spaces.CccComplexSpace
public import TopologyByExample.Theorems.BorelSelectionImages
public import TopologyByExample.Theorems.CofiniteProfiles
import TopologyByExample.OpenProblems.Resolved.CorsonCompacta.Suslin
import TopologyByExample.OpenProblems.Resolved.FrontierMinedCompactHausdorff
import TopologyByExample.Theorems.CompactHausdorffCore
import TopologyByExample.Theorems.ExtensionTransfers
import TopologyByExample.Theorems.Separation
import TopologyByExample.Theorems.SparseTwin007
import all TopologyByExample.Theorems.TopologicalAlternatives
import TopologyByExample.Theorems.UniverseProperties.ClosedPartition
import TopologyByExample.Theorems.UniverseProperties.SouslinTree
import TopologyByExample.Theorems.UniverseProperties.StrongMeasureZero

/-!
# Topological properties of universes: translations

The thirteen statements `BN` to `Pa` of `UniverseProperty` are equivalent to statements about
cardinals, sets of reals, trees or finite sets.

| code | translation |
|---|---|
| `BN` | `𝔠 = ℵ₁` |
| `X` | `𝔠 < 2 ^ ℵ₁` |
| `D` | `𝔰 = ℵ₁` |
| `C` | `ℵ₁ < 𝔱` |
| `Hu` | `ℵ₁ < 𝔟` |
| `Me` | `ℵ₁ < 𝔡` |
| `R` | `ℵ₁ < cov(ℳ)` |
| `M` | `ℵ₁ < non(ℳ)` |
| `E` | there is no uncountable `Q`-set |
| `Z` | the Borel conjecture |
| `Co` | there is no ccc complex on an uncountable set |
| `O` | there is no Souslin tree |
| `Pa` | the unit interval is a union of `ℵ₁` disjoint nonempty closed sets |

By a theorem of Todorčević and Veličković, `Co` is also equivalent to Martin's axiom at `ℵ₁`. That
equivalence is not proved here.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

open Cardinal Set TopologicalSpace Topology

namespace TopologyByExample.UniverseProperty

open CardinalCharacteristics OpenProblems.Solutions

/-- A cardinal above `ℵ₁` is at least `ℵ₂`. -/
theorem aleph_two_le {κ : Cardinal.{0}} (h : ℵ₁ < κ) : (ℵ_ 2 : Cardinal.{0}) ≤ κ := by
  rw [← one_add_one_eq_two, ← succ_aleph]
  exact Order.succ_le_of_lt h

/-- `BN` is equivalent to the continuum hypothesis. -/
theorem BN_iff : BN ↔ (𝔠 : Cardinal.{0}) = ℵ₁ := by
  rw [BN_iff_catalogue, CardinalRowReuse.iff5000, not_not]

/-- A compact Hausdorff space of weight at most `𝔠` embeds in a separable cube. -/
private theorem exists_separable_embedding (K : Type) [TopologicalSpace K] [CompactSpace K]
    [T2Space K] [WeightAtMostContinuum K] :
    ∃ (Y : Type) (_ : TopologicalSpace Y) (f : K → Y), CompactSpace Y ∧ T2Space Y ∧
      SeparableSpace Y ∧ IsClosedEmbedding f := by
  obtain ⟨B, hB, hBc⟩ := WeightAtMostContinuum.out (X := K)
  have hex (p : B × B) : ∃ f : C(K, unitInterval), closure p.1.val ⊆ p.2.val →
      (∀ x ∈ p.1.val, f x = 0) ∧ ∀ x ∉ p.2.val, f x = 1 := by
    by_cases h : closure p.1.val ⊆ p.2.val
    · obtain ⟨f, h0, h1, hf⟩ := exists_continuous_zero_one_of_isClosed
        (isClosed_closure (s := p.1.val)) (hB.isOpen p.2.property).isClosed_compl
        (disjoint_compl_right_iff_subset.mpr h)
      refine ⟨⟨fun x ↦ ⟨f x, hf x⟩, f.continuous.subtype_mk _⟩, fun _ ↦ ⟨fun x hx ↦ ?_,
        fun x hx ↦ ?_⟩⟩
      · exact Subtype.ext (h0 (subset_closure hx))
      · exact Subtype.ext (h1 hx)
    · exact ⟨.const K 0, fun h' ↦ (h h').elim⟩
  choose f hf using hex
  have hcard : #(B × B) ≤ #(ℕ → Bool) := by
    rw [mk_prod, lift_id]
    refine (mul_le_mul' hBc hBc).trans ?_
    simp
  obtain ⟨e⟩ := hcard
  have := CompactAbelian.separableSpace_pi_of_injective (H := unitInterval) e e.injective
  refine ⟨B × B → unitInterval, inferInstance, fun x p ↦ f p x, inferInstance, inferInstance, this,
    (continuous_pi fun p ↦ (f p).continuous).isClosedEmbedding fun x y hxy ↦ ?_⟩
  by_contra hne
  obtain ⟨V, hV, hxV, hVy⟩ := hB.exists_subset_of_mem_open (show x ∈ ({y}ᶜ : Set K) from hne)
    isOpen_compl_singleton
  obtain ⟨W, hW, hWc, hWV⟩ := exists_mem_nhds_isClosed_subset ((hB.isOpen hV).mem_nhds hxV)
  obtain ⟨U, hU, hxU, hUW⟩ := hB.mem_nhds_iff.mp hW
  have h := hf (⟨U, hU⟩, ⟨V, hV⟩) ((closure_minimal hUW hWc).trans hWV)
  have h1 : f (⟨U, hU⟩, ⟨V, hV⟩) x = f (⟨U, hU⟩, ⟨V, hV⟩) y := congrFun hxy _
  rw [h.1 x hxU, h.2 y fun hy ↦ hVy hy rfl] at h1
  exact zero_ne_one h1

/-- The countable chain condition passes to homeomorphic spaces. -/
private theorem Ccc.of_homeomorph {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]
    (h : Ccc X) (e : X ≃ₜ Y) : Ccc Y := by
  intro S hS hd
  refine countable_of_injective_of_countable_image (f := fun s ↦ e ⁻¹' s)
    (e.surjective.preimage_injective.injOn) (h _ ?_ ?_)
  · rintro _ ⟨s, hs, rfl⟩
    exact ⟨(hS s hs).1.preimage e.continuous, (hS s hs).2.preimage e.surjective⟩
  · rintro _ ⟨s, hs, rfl⟩ _ ⟨t, ht, rfl⟩ hst
    exact (hd hs ht fun h ↦ hst (h ▸ rfl)).preimage _

/-- `X` is equivalent to `𝔠 < 2 ^ ℵ₁`. -/
theorem X_iff : X ↔ (𝔠 : Cardinal.{0}) < 2 ^ ℵ₁ := by
  have hle : (𝔠 : Cardinal.{0}) ≤ 2 ^ ℵ₁ := by
    rw [← two_power_aleph0]
    exact power_le_power_left two_ne_zero (aleph0_le_aleph 1)
  rw [hle.lt_iff_ne, ne_comm, ne_eq, ← CardinalRowReuse.iff5007]
  refine ⟨fun h ⟨K, _, _, hK, hE, _, _⟩ ↦ hK ?_, fun h Y _ _ _ _ F hF hE ↦ by_contra fun hn ↦ ?_⟩
  · obtain ⟨Y, _, f, _, _, _, hf⟩ := exists_separable_embedding K
    let e : K ≃ₜ range f := hf.isEmbedding.toHomeomorph
    have : ExtremallyDisconnected (range f) := ⟨fun U hU ↦ by
      rw [← e.isOpen_preimage, e.preimage_closure]
      exact ExtremallyDisconnected.open_closure _ (hU.preimage e.continuous)⟩
    exact (h Y (range f) hf.isClosed_range this).of_homeomorph e.symm
  · have := CompactHausdorff.separable_regular_weightAtMostContinuum (X := Y)
    exact h ⟨F, inferInstance, isCompact_iff_compactSpace.mp hF.isCompact, hn, hE, inferInstance,
      PointExtension.weight IsEmbedding.subtypeVal⟩

/-- `D` is equivalent to `𝔰 = ℵ₁`. -/
theorem D_iff : D ↔ splittingNumber = ℵ₁ := by
  rw [D_iff_library, ← not_iff_not, ← TopologicalAlternatives.restrictions.1,
    TopologicalAlternatives.smallWeightSequences_iff,
    aleph_one_le_splittingNumber.lt_iff_ne]
  exact ne_comm

/-- `C` is equivalent to `ℵ₁ < 𝔱`. -/
theorem C_iff : C ↔ ℵ₁ < towerNumber := smallNormalCompactness_iff

/-- `Hu` is equivalent to `ℵ₁ < 𝔟`. -/
theorem Hu_iff : Hu ↔ ℵ₁ < boundingNumber := by
  refine ⟨fun h ↦ aleph_one_le_boundingNumber.lt_of_ne fun hb ↦ ?_, fun h X _ _ hX ↦
    CohenAndRandomTopology.lindelof_hurewicz_of_mk_lt_boundingNumber
      (by simpa using hX.trans_lt h)⟩
  obtain ⟨S, hS, hc⟩ := exists_unbounded_cardinal_eq
  exact SelectionPrinciples.not_hurewicz_of_unbounded hS (h S (hc.trans hb.symm).le)

/-- `Me` is equivalent to `ℵ₁ < 𝔡`. -/
theorem Me_iff : Me ↔ ℵ₁ < dominatingNumber := by
  refine ⟨fun h ↦ aleph_one_le_dominatingNumber.lt_of_ne fun hd ↦ ?_, fun h X _ _ hX ↦
    CohenAndRandomTopology.lindelof_menger_of_mk_lt_dominatingNumber
      (by simpa using hX.trans_lt h)⟩
  obtain ⟨S, hS, hn⟩ :=
    CohenAndRandomTopology.dominatingNumber_eq_aleph_one_exists_not_menger_baire_aleph_one hd.symm
  exact hn (h S hS.le)

/-- `R` is equivalent to `ℵ₁ < cov(ℳ)`. -/
theorem R_iff : R ↔ ℵ₁ < meagreCoveringNumber := by
  rw [R_iff_library, TopologicalAlternatives.smallLindelofRothberger_iff,
    aleph_one_le_meagreCoveringNumber.lt_iff_ne]
  exact ne_comm

/-- `M` is equivalent to `ℵ₁ < non(ℳ)`. -/
theorem M_iff : M ↔ ℵ₁ < meagreUniformityNumber := by
  rw [M_iff_library, TopologicalAlternatives.smallCrowdedMeagre_iff,
    aleph_one_le_meagreUniformityNumber.lt_iff_ne]
  exact ne_comm

/-- `E` holds if and only if there is no uncountable `Q`-set. -/
theorem E_iff : E ↔ ¬∃ Q : Set (ℕ → Bool), ¬Q.Countable ∧ IsQSubset Q := smallNormalExtent_iff

/-- `Z` is equivalent to the Borel conjecture. -/
theorem Z_iff : Z ↔ SelectionPrinciples.BorelConjecture :=
  SelectionPrinciples.metrizableRothbergerCountable_iff_borelConjecture

/-- `Co` holds if and only if there is no ccc complex on an uncountable set. -/
theorem Co_iff : Co ↔ ¬CorsonCcc.ExistsCccComplex := by
  rw [CorsonCcc.existsCccComplex_iff_not_metrizableSpace]
  exact ⟨fun h ⟨X, _, hc, hs, hm⟩ ↦ hm (h X hc hs),
    fun h X _ hc hs ↦ by_contra fun hm ↦ h ⟨X, _, hc, hs, hm⟩⟩

/-- `O` holds if and only if there is no Souslin tree. -/
theorem O_iff : O ↔ ¬SuslinLine.ExistsBinarySouslinTree := by
  refine ⟨fun h ht ↦ ?_, fun h X _ ⟨o, ho⟩ hc ↦ by_contra fun hs ↦
    h (SuslinLine.existsBinarySouslinTree_of_not_separable hc hs)⟩
  exact SuslinDoubleArrow.Conditional.not_separableSpace (h := ht)
    (h _ SuslinDoubleArrow.Conditional.exists_linearOrder_orderTopology
      SuslinDoubleArrow.Conditional.countableChainCondition)

/-- `Pa` holds if and only if the unit interval is a union of `ℵ₁` disjoint nonempty closed
sets. -/
theorem Pa_iff : Pa ↔ IntervalAlephOnePartition := by
  refine ⟨fun h ↦ ?_, fun h X _ _ hX ↦
    HasCofiniteTopology.not_totallyPathDisconnected h (not_countable_iff.mpr hX)⟩
  have : HasCofiniteTopology (CofiniteTopology OmegaOne) := HasCofiniteTopology.canonical
  have : Uncountable (CofiniteTopology OmegaOne) :=
    have := CofiniteOrdinals.omega_one_uncountable
    CofiniteTopology.of.injective.uncountable
  exact HasCofiniteTopology.intervalAlephOnePartition_of_not_totallyPathDisconnected
    (X := CofiniteTopology OmegaOne) ((mk_congr CofiniteTopology.of).symm.trans
      TodorcevicStrongSSpace.cardinality) (h _ inferInstance)

/-- A Souslin tree gives a ccc complex on an uncountable set. -/
theorem existsCccComplex_of_existsBinarySouslinTree (h : SuslinLine.ExistsBinarySouslinTree) :
    CorsonCcc.ExistsCccComplex := by
  classical
  obtain ⟨L, _, hne, hc⟩ := GruenhageKoszmider.exists_layer h
  have hccc : Ccc L.Pt := countableChainCondition_of_hereditarilyLindelofSpace
  let U (G : Finset OmegaOne) : Set L.Pt := ⋂ a ∈ G, L.cone (some a)
  have hU (G : Finset OmegaOne) : IsClopen (U G) :=
    isClopen_biInter_finset fun a _ ↦ L.clopen (some a)
  refine ⟨OmegaOne, {G | (U G).Nonempty}, CofiniteOrdinals.omega_one_uncountable, ?_, ?_, ?_, ?_⟩
  · exact fun G H hH hGH ↦ hH.mono (biInter_subset_biInter_left hGH)
  · intro a
    simpa [U, Set.Nonempty] using hne a
  · intro 𝒜 h𝒜 hunc
    by_contra! hn
    have hdisj {G H : Finset OmegaOne} (hG : G ∈ 𝒜) (hH : H ∈ 𝒜) (hGH : G ≠ H) :
        Disjoint (U G) (U H) := by
      refine disjoint_left.mpr fun x hx hx' ↦ hn G hG H hH hGH (G ∪ H) ⟨x, ?_⟩
        Finset.subset_union_left Finset.subset_union_right
      simp only [U, mem_iInter] at hx hx' ⊢
      exact fun a ha ↦ (Finset.mem_union.mp ha).elim (hx a) (hx' a)
    refine hunc (countable_of_injective_of_countable_image (f := U) ?_ (hccc _ ?_ ?_))
    · intro G hG H hH hGH
      by_contra hne
      obtain ⟨x, hx⟩ := h𝒜 hG
      exact disjoint_left.mp (hdisj hG hH hne) hx (hGH ▸ hx)
    · rintro _ ⟨G, hG, rfl⟩
      exact ⟨(hU G).isOpen, h𝒜 hG⟩
    · rintro _ ⟨G, hG, rfl⟩ _ ⟨H, hH, rfl⟩ hGH
      exact hdisj hG hH fun h ↦ hGH (h ▸ rfl)
  · intro B hB
    obtain ⟨x, hx⟩ : (⋂ a : B, L.cone (some a.val)).Nonempty := by
      refine CompactSpace.iInter_nonempty (fun a ↦ (L.clopen _).isClosed) fun s ↦ ?_
      refine (hB (s.map ⟨_, Subtype.val_injective⟩) ?_).mono fun y hy ↦ ?_
      · intro a ha
        obtain ⟨b, -, rfl⟩ := Finset.mem_map.mp ha
        exact b.property
      · simp only [U, mem_iInter] at hy ⊢
        exact fun a ha ↦ hy a (Finset.mem_map_of_mem _ ha)
    exact ((hc x).preimage (Option.some_injective _)).mono fun a ha ↦
      mem_iInter.mp hx ⟨a, ha⟩

end TopologyByExample.UniverseProperty
