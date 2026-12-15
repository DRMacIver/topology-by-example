/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Baire.Lemmas
public import Mathlib.Topology.Instances.Irrational
public import Mathlib.Topology.Instances.Rat
public import Mathlib.Topology.Metrizable.Basic
public import Mathlib.Topology.Connected.LocallyConnected
public import TopologyByExample.Theorems.Category
public import TopologyByExample.Theorems.Collectionwise
public import TopologyByExample.Theorems.CountablyMetacompactDecreasing
public import TopologyByExample.Theorems.LocalProperties

/-!
# The rational K-topology on the real line

The *rational K-topology* is the topology on `ℝ` whose open sets are the sets `U \ B` with `U`
open in the usual topology and `B` a set of rationals. It is the analogue of the K-topology with
the rational numbers in place of the points `1 / n`. It is finer than the usual topology, so it is
Hausdorff; it is second countable, locally metrizable (the set of irrationals together with any one
rational is an open metrizable subspace) and a Baire space, but it is not regular, not locally
connected and not countably metacompact.

## Main definitions

* `TopologyByExample.RationalKTopology`: a type synonym for `ℝ` carrying this topology.

## Main statements

* `TopologyByExample.RationalKTopology.isOpen_iff`: the open sets.
* `.t2Space`, `.secondCountableTopology`, `.locallyMetrizableSpace`, `.baireSpace`: the positive
  values.
* `.not_regularSpace`, `.not_locallyConnectedSpace`, `.not_countablyMetacompactSpace`,
  `.not_collectionwiseHausdorffSpace`: the negative values.

## Tags

K-topology, rational numbers, locally metrizable

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample

/-- The set of rational numbers, as a set of reals. -/
def ratSet : Set ℝ :=
  range ((↑) : ℚ → ℝ)

theorem countable_ratSet : ratSet.Countable :=
  countable_range _

theorem irrational_iff_notMem_ratSet {x : ℝ} : Irrational x ↔ x ∉ ratSet :=
  Iff.rfl

/-- The *rational K-topology*: the real line whose open sets are the usual open sets minus sets of
rational numbers. -/
def RationalKTopology : Type :=
  ℝ

namespace RationalKTopology

/-- The identity equivalence to the real line. -/
def toReal : RationalKTopology ≃ ℝ :=
  Equiv.refl ℝ

instance : Nonempty RationalKTopology := ⟨toReal.symm 0⟩

/-- The open sets are the sets `U \ B` with `U` open in `ℝ` and `B` a set of rationals. -/
instance : TopologicalSpace RationalKTopology where
  IsOpen s := ∃ U : Set ℝ, IsOpen U ∧ ∃ B ⊆ ratSet, toReal ⁻¹' (U \ B) = s
  isOpen_univ := ⟨univ, isOpen_univ, ∅, empty_subset _, by simp⟩
  isOpen_inter := by
    rintro _ _ ⟨U, hU, B, hB, rfl⟩ ⟨V, hV, C, hC, rfl⟩
    refine ⟨U ∩ V, hU.inter hV, B ∪ C, union_subset hB hC, ?_⟩
    ext x
    simp only [mem_preimage, Set.mem_sdiff, mem_inter_iff, mem_union]
    tauto
  isOpen_sUnion := by
    intro S hS
    choose! U hU B hB hs using hS
    refine ⟨⋃ s ∈ S, U s, isOpen_biUnion hU, (⋃ s ∈ S, U s) \ toReal.symm ⁻¹' (⋃₀ S), ?_, ?_⟩
    · rintro y ⟨hyU, hy⟩
      obtain ⟨s, hsS, hys⟩ := mem_iUnion₂.1 hyU
      have hyB : y ∈ B s := by
        by_contra hyB
        refine hy ⟨s, hsS, ?_⟩
        rw [← hs s hsS]
        exact ⟨by simpa using hys, by simpa using hyB⟩
      exact hB s hsS hyB
    · ext x
      constructor
      · intro hx
        by_contra hn
        exact hx.2 ⟨hx.1, by simpa using hn⟩
      · rintro ⟨s, hsS, hxs⟩
        have hx := hxs
        rw [← hs s hsS] at hx
        exact ⟨mem_iUnion₂.2 ⟨s, hsS, hx.1⟩, fun h ↦ h.2 ⟨s, hsS, by simpa using hxs⟩⟩

theorem isOpen_iff {s : Set RationalKTopology} :
    IsOpen s ↔ ∃ U : Set ℝ, IsOpen U ∧ ∃ B ⊆ ratSet, toReal ⁻¹' (U \ B) = s :=
  Iff.rfl

theorem continuous_toReal : Continuous toReal :=
  continuous_def.2 fun U hU ↦ ⟨U, hU, ∅, empty_subset _, by simp⟩

theorem isOpen_preimage_toReal {U : Set ℝ} (hU : IsOpen U) : IsOpen (toReal ⁻¹' U) :=
  hU.preimage continuous_toReal

/-- Any set of rationals is closed. -/
theorem isClosed_of_subset_ratSet {B : Set ℝ} (hB : B ⊆ ratSet) : IsClosed (toReal ⁻¹' B) := by
  rw [← isOpen_compl_iff]
  exact ⟨univ, isOpen_univ, B, hB, by ext; simp⟩

/-- The set of rationals is closed. -/
theorem isClosed_ratSet : IsClosed (toReal ⁻¹' ratSet) :=
  isClosed_of_subset_ratSet subset_rfl

/-- The rational K-topology is Hausdorff, being finer than the usual topology. -/
theorem t2Space : T2Space RationalKTopology :=
  .of_injective_continuous toReal.injective continuous_toReal

/-- A usual open set contains an irrational point whenever it is nonempty. -/
theorem exists_irrational_mem {U : Set ℝ} (hU : IsOpen U) (hne : U.Nonempty) :
    ∃ z, Irrational z ∧ z ∈ U := by
  obtain ⟨z, hz, hzU⟩ := dense_irrational.exists_mem_open hU hne
  exact ⟨z, hz, hzU⟩

/-- The rational K-topology is second countable: the sets `(a, b) \ ℚ`, with `a < b` rational,
and `(a, b) \ (ℚ \ {q})`, together with the sets `(a, b)`, form a countable base. -/
theorem secondCountableTopology : SecondCountableTopology RationalKTopology := by
  let g : ℚ × ℚ × Option ℚ → Set RationalKTopology := fun p ↦
    toReal ⁻¹' (Ioo (p.1 : ℝ) p.2.1 \ match p.2.2 with
      | none => ratSet
      | some q => ratSet \ {(q : ℝ)})
  have hB : IsTopologicalBasis (range g) := by
    refine isTopologicalBasis_of_isOpen_of_nhds ?_ ?_
    · rintro _ ⟨⟨a, b, o⟩, rfl⟩
      refine ⟨Ioo (a : ℝ) b, isOpen_Ioo, _, ?_, rfl⟩
      cases o <;> simp
    · intro x u hx hu
      obtain ⟨U, hU, B, hB, rfl⟩ := hu
      obtain ⟨ε, hε, hεU⟩ := Metric.isOpen_iff.1 hU _ hx.1
      obtain ⟨a, ha1, ha2⟩ := exists_rat_btwn (show (toReal x) - ε < toReal x by linarith)
      obtain ⟨b, hb1, hb2⟩ := exists_rat_btwn (show toReal x < toReal x + ε by linarith)
      have hI : Ioo (a : ℝ) b ⊆ U := fun y hy ↦ hεU (by
        rw [Metric.mem_ball, Real.dist_eq, abs_lt]
        constructor <;> linarith [hy.1, hy.2])
      by_cases hxq : toReal x ∈ ratSet
      · obtain ⟨q, hq⟩ := hxq
        refine ⟨g (a, b, some q), mem_range_self _, ?_, ?_⟩
        · simp only [g, mem_preimage, Set.mem_sdiff, mem_Ioo, mem_singleton_iff]
          refine ⟨⟨ha2, hb1⟩, fun h ↦ h.2 ?_⟩
          simpa using hq.symm
        · intro y hy
          simp only [g, mem_preimage, Set.mem_sdiff, mem_Ioo, mem_singleton_iff] at hy
          refine ⟨hI hy.1, fun hyB ↦ ?_⟩
          have hyq := hB hyB
          by_cases hyx : toReal y = q
          · exact hx.2 (by rw [← hq, ← hyx]; exact hyB)
          · exact hy.2 ⟨hyq, hyx⟩
      · refine ⟨g (a, b, none), mem_range_self _, ?_, ?_⟩
        · simp only [g, mem_preimage, Set.mem_sdiff, mem_Ioo]
          exact ⟨⟨ha2, hb1⟩, hxq⟩
        · intro y hy
          simp only [g, mem_preimage, Set.mem_sdiff, mem_Ioo] at hy
          exact ⟨hI hy.1, fun hyB ↦ hy.2 (hB hyB)⟩
  exact hB.secondCountableTopology (countable_range _)

/-- The rational K-topology is not regular: the closed set of rationals and an irrational point
cannot be separated. -/
theorem not_regularSpace : ¬RegularSpace RationalKTopology := by
  intro h
  have hd := h.regular (isClosed_ratSet) (a := toReal.symm (√2))
    (fun hmem ↦ irrational_sqrt_two hmem)
  obtain ⟨W, hW, V, hV, hWV⟩ := Filter.disjoint_iff.1 hd
  obtain ⟨O₁, hO₁, hsub, hO₁W⟩ := mem_nhdsSet_iff_exists.1 hW
  obtain ⟨O₂, hO₂V, hO₂, hxO₂⟩ := mem_nhds_iff.1 hV
  obtain ⟨U₁, hU₁, B₁, hB₁, rfl⟩ := hO₁
  obtain ⟨U₂, hU₂, B₂, hB₂, rfl⟩ := hO₂
  have hU₂x : √2 ∈ U₂ := by simpa using hxO₂.1
  obtain ⟨q, hq⟩ := Rat.denseRange_cast.exists_mem_open hU₂ ⟨√2, hU₂x⟩
  have hqU₁ : (q : ℝ) ∈ U₁ := by
    have : toReal.symm (q : ℝ) ∈ toReal ⁻¹' (U₁ \ B₁) :=
      hsub (show toReal (toReal.symm (q : ℝ)) ∈ ratSet from ⟨q, by simp⟩)
    simpa using this.1
  obtain ⟨z, hz, hzU⟩ := exists_irrational_mem (hU₁.inter hU₂) ⟨q, hqU₁, hq⟩
  have h1 : toReal.symm z ∈ W := hO₁W ⟨hzU.1, fun hB ↦ hz (hB₁ hB)⟩
  have h2 : toReal.symm z ∈ V := hO₂V ⟨hzU.2, fun hB ↦ hz (hB₂ hB)⟩
  exact Set.disjoint_left.1 hWV h1 h2

/-- The rational K-topology is not collectionwise Hausdorff: the set of rationals is closed and
discrete, but the usual open sets about two distinct rationals cannot be made disjoint. -/
theorem not_collectionwiseHausdorffSpace : ¬CollectionwiseHausdorffSpace RationalKTopology := by
  intro h
  have hDd : IsDiscrete (toReal ⁻¹' ratSet) := by
    refine isDiscrete_iff_forall_mem_exists_isOpen.2 fun q hq ↦ ?_
    refine ⟨toReal ⁻¹' (univ \ (ratSet \ {toReal q})), ⟨univ, isOpen_univ, _, sdiff_subset, rfl⟩,
      ?_⟩
    ext y
    simp only [mem_inter_iff, mem_preimage, Set.mem_sdiff, mem_univ, mem_singleton_iff, true_and,
      not_and, not_not]
    constructor
    · rintro ⟨h1, h2⟩
      exact h1 h2
    · rintro rfl
      exact ⟨fun _ ↦ rfl, hq⟩
  obtain ⟨U, hU, hmem, hdisj⟩ := h.expand _ isClosed_ratSet hDd
  let a : toReal ⁻¹' ratSet := ⟨toReal.symm 0, ⟨0, by simp⟩⟩
  obtain ⟨V, hV, B, hB, hUa⟩ := hU a
  have hV0 : (0 : ℝ) ∈ V := by
    have := hmem a
    rw [← hUa] at this
    simpa [a] using this.1
  have hne : (V ∩ {(0 : ℝ)}ᶜ).Nonempty := Filter.nonempty_of_mem
    (inter_mem (mem_nhdsWithin_of_mem_nhds (hV.mem_nhds hV0)) (self_mem_nhdsWithin))
  obtain ⟨r, hr⟩ := Rat.denseRange_cast.exists_mem_open
    (hV.sdiff (isClosed_singleton : IsClosed ({(0 : ℝ)} : Set ℝ)))
    (show (V \ {0}).Nonempty from hne)
  let b : toReal ⁻¹' ratSet := ⟨toReal.symm (r : ℝ), ⟨r, by simp⟩⟩
  obtain ⟨W, hW, C, hC, hUb⟩ := hU b
  have hbW : (r : ℝ) ∈ W := by
    have := hmem b
    rw [← hUb] at this
    simpa [b] using this.1
  have hab : a ≠ b := fun he ↦ hr.2 (by
    have := congrArg (fun p : toReal ⁻¹' ratSet ↦ toReal p.val) he
    simpa [a, b] using this.symm)
  obtain ⟨z, hz, hzU⟩ := exists_irrational_mem (hV.inter hW) ⟨r, hr.1, hbW⟩
  have h1 : toReal.symm z ∈ U a := by
    rw [← hUa]
    exact ⟨hzU.1, fun hB' ↦ hz (hB hB')⟩
  have h2 : toReal.symm z ∈ U b := by
    rw [← hUb]
    exact ⟨hzU.2, fun hB' ↦ hz (hC hB')⟩
  exact Set.disjoint_left.1 (hdisj hab) h1 h2

/-- The rational K-topology is not locally connected: a connected neighbourhood of a rational
would be a usual interval missing the other rationals, so it would be a single point, which is not
open. -/
theorem not_locallyConnectedSpace : ¬LocallyConnectedSpace RationalKTopology := by
  intro h
  let N : Set RationalKTopology := toReal ⁻¹' (univ \ (ratSet \ {0}))
  have hNo : IsOpen N := ⟨univ, isOpen_univ, _, sdiff_subset, rfl⟩
  have hN0 : toReal.symm 0 ∈ N := by simp [N]
  obtain ⟨C, ⟨hCN, hC0, hCc⟩, hCsub⟩ := ((LocallyConnectedSpace.open_connected_basis _).mem_iff).1
    (hNo.mem_nhds hN0)
  obtain ⟨V, hV, B, hB, hCV⟩ := hCN
  have hCV0 : (0 : ℝ) ∈ V := by
    rw [← hCV] at hC0
    simpa using hC0.1
  have hsub : ∀ y, toReal.symm y ∈ C → y = 0 := by
    intro y hy
    by_contra hy0
    have hconn : IsPreconnected (toReal '' C) :=
      (hCc.isPreconnected).image _ continuous_toReal.continuousOn
    have h0 : (0 : ℝ) ∈ toReal '' C := ⟨toReal.symm 0, hC0, by simp⟩
    have hy' : y ∈ toReal '' C := ⟨toReal.symm y, hy, by simp⟩
    obtain ⟨lo, hi, hlt, hlo, hhi, h0mem⟩ : ∃ lo hi : ℝ, lo < hi ∧ lo ∈ toReal '' C ∧
        hi ∈ toReal '' C ∧ (lo = 0 ∨ hi = 0) := by
      rcases lt_or_gt_of_ne hy0 with h | h
      · exact ⟨y, 0, h, hy', h0, Or.inr rfl⟩
      · exact ⟨0, y, h, h0, hy', Or.inl rfl⟩
    obtain ⟨r, hr1, hr2⟩ := exists_rat_btwn hlt
    have hr : (r : ℝ) ≠ 0 := by
      rcases h0mem with h | h
      · rw [h] at hr1
        exact hr1.ne'
      · rw [h] at hr2
        exact hr2.ne
    obtain ⟨c, hc, hcr⟩ := hconn.Icc_subset hlo hhi ⟨hr1.le, hr2.le⟩
    have hcN := hCsub hc
    have : toReal c ∈ univ \ (ratSet \ {0}) := hcN
    rw [hcr] at this
    exact this.2 ⟨⟨r, rfl⟩, hr⟩
  obtain ⟨z, hz, hzV⟩ : ∃ z, Irrational z ∧ z ∈ V \ {0} := by
    have hne : (V ∩ {(0 : ℝ)}ᶜ).Nonempty := Filter.nonempty_of_mem
      (inter_mem (mem_nhdsWithin_of_mem_nhds (hV.mem_nhds hCV0)) (self_mem_nhdsWithin))
    exact exists_irrational_mem (hV.sdiff (isClosed_singleton : IsClosed ({(0 : ℝ)} : Set ℝ)))
      (show (V \ {0}).Nonempty from hne)
  have : toReal.symm z ∈ C := by
    rw [← hCV]
    exact ⟨hzV.1, fun hzB ↦ hz (hB hzB)⟩
  exact hzV.2 (hsub z this)

/-- The open set formed by the irrationals together with the single point `x`. -/
def sheet (x : RationalKTopology) : Set RationalKTopology :=
  toReal ⁻¹' (univ \ (ratSet \ {toReal x}))

theorem isOpen_sheet (x : RationalKTopology) : IsOpen (sheet x) :=
  ⟨univ, isOpen_univ, _, sdiff_subset, rfl⟩

theorem mem_sheet_self (x : RationalKTopology) : x ∈ sheet x := by
  simp [sheet]

/-- The irrationals together with one point carry the usual topology. -/
theorem isInducing_sheet (x : RationalKTopology) :
    Topology.IsInducing (fun p : sheet x ↦ toReal p.val) := by
  refine ⟨le_antisymm ((continuous_iff_le_induced).1 (continuous_toReal.comp
    continuous_subtypeVal)) ?_⟩
  intro s hs
  obtain ⟨t, ht, rfl⟩ := isOpen_induced_iff.1 hs
  obtain ⟨U, hU, B, hB, rfl⟩ := ht
  rw [isOpen_induced_iff]
  have hcl : IsClosed (B ∩ {toReal x}) :=
    Set.Subsingleton.isClosed (subsingleton_singleton.anti inter_subset_right)
  refine ⟨U \ (B ∩ {toReal x}), hU.sdiff hcl, ?_⟩
  ext p
  have hp : toReal p.val ∈ ratSet → toReal p.val = toReal x := fun h ↦ by
    simpa [sheet, h] using p.property
  simp only [mem_preimage, Set.mem_sdiff, mem_inter_iff, mem_singleton_iff, not_and]
  exact and_congr_right fun _ ↦ ⟨fun h hzB ↦ h hzB (hp (hB hzB)), fun h hzB _ ↦ h hzB⟩

/-- The rational K-topology is locally metrizable: the irrationals together with any one point form
an open set carrying the usual topology. -/
theorem locallyMetrizableSpace : LocallyMetrizableSpace RationalKTopology := by
  refine ⟨fun x ↦ ⟨sheet x, (isOpen_sheet x).mem_nhds (mem_sheet_self x), ?_⟩⟩
  have hemb : Topology.IsEmbedding (fun p : sheet x ↦ toReal p.val) :=
    ⟨isInducing_sheet x, fun p q h ↦ Subtype.ext (toReal.injective h)⟩
  exact hemb.metrizableSpace

/-- The irrational numbers embed in the rational K-topology with the usual topology. -/
def irrToRK (z : {x : ℝ | Irrational x}) : RationalKTopology :=
  toReal.symm z.val

theorem isInducing_irrToRK : Topology.IsInducing irrToRK := by
  refine ⟨le_antisymm ?_ ?_⟩
  · rw [← continuous_iff_le_induced]
    refine continuous_def.2 fun s hs ↦ ?_
    obtain ⟨U, hU, B, hB, rfl⟩ := hs
    have : irrToRK ⁻¹' (toReal ⁻¹' (U \ B)) = Subtype.val ⁻¹' U := by
      ext z
      simp only [irrToRK, mem_preimage, Equiv.apply_symm_apply, Set.mem_sdiff,
        and_iff_left_iff_imp]
      exact fun _ hzB ↦ z.property (hB hzB)
    rw [this]
    exact hU.preimage continuous_subtypeVal
  · intro s hs
    obtain ⟨U, hU, rfl⟩ := isOpen_induced_iff.1 hs
    rw [isOpen_induced_iff]
    exact ⟨toReal ⁻¹' U, isOpen_preimage_toReal hU, rfl⟩

theorem denseRange_irrToRK : DenseRange irrToRK := by
  refine dense_iff_inter_open.2 fun O hO hne ↦ ?_
  obtain ⟨U, hU, B, hB, rfl⟩ := hO
  obtain ⟨y, hy⟩ := hne
  obtain ⟨z, hz, hzU⟩ := exists_irrational_mem (U := U) hU ⟨toReal y, hy.1⟩
  exact ⟨irrToRK ⟨z, hz⟩, ⟨hzU, fun hB' ↦ hz (hB hB')⟩, ⟨z, hz⟩, rfl⟩

/-- The rational K-topology is a Baire space: the irrationals form a dense subspace that is a
Baire space. -/
theorem baireSpace : BaireSpace RationalKTopology := by
  have : BaireSpace {x : ℝ | Irrational x} :=
    IsGδ.baireSpace_of_dense IsGδ.setOfPred_irrational dense_irrational
  exact baireSpace_of_isInducing_of_denseRange isInducing_irrToRK denseRange_irrToRK

/-- The rational tails, as subsets of the rational K-topology. -/
def ratTail (n : ℕ) : Set RationalKTopology :=
  toReal ⁻¹' (((↑) : ℚ → ℝ) '' {q | n ≤ Encodable.encode q})

theorem isClosed_ratTail (n : ℕ) : IsClosed (ratTail n) :=
  isClosed_of_subset_ratSet (by rintro _ ⟨q, _, rfl⟩; exact ⟨q, rfl⟩)

theorem antitone_ratTail : Antitone ratTail := by
  intro m n hmn
  exact preimage_mono (image_mono fun q hq ↦ hmn.trans hq)

theorem iInter_ratTail : ⋂ n, ratTail n = ∅ := by
  apply eq_empty_iff_forall_notMem.mpr
  intro x hx
  obtain ⟨q, _, hqx⟩ := mem_iInter.mp hx 0
  obtain ⟨r, hr, hrx⟩ := mem_iInter.mp hx (Encodable.encode q + 1)
  have he : r = q := Rat.cast_injective (hrx.trans hqx.symm)
  subst r
  change Encodable.encode q + 1 ≤ Encodable.encode q at hr
  omega

theorem dense_ratTail (n : ℕ) : Dense (((↑) : ℚ → ℝ) '' {q | n ≤ Encodable.encode q}) := by
  have hfinite : ({q : ℚ | Encodable.encode q < n} : Set ℚ).Finite :=
    (finite_Iio n).preimage Encodable.encode_injective.injOn
  apply (Rat.denseRange_cast.sdiff_finite (hfinite.image ((↑) : ℚ → ℝ))).mono
  rintro y ⟨⟨q, rfl⟩, hq⟩
  refine ⟨q, ?_, rfl⟩
  change n ≤ Encodable.encode q
  by_contra hn
  exact hq ⟨q, lt_of_not_ge hn, rfl⟩

/-- The rational K-topology is not countably metacompact. -/
theorem not_countablyMetacompactSpace : ¬CountablyMetacompactSpace RationalKTopology := by
  have : BaireSpace {x : ℝ | Irrational x} :=
    IsGδ.baireSpace_of_dense IsGδ.setOfPred_irrational dense_irrational
  have : Nonempty {x : ℝ | Irrational x} := ⟨⟨√2, irrational_sqrt_two⟩⟩
  refine not_countablyMetacompactSpace_of_dense_traces irrToRK isInducing_irrToRK.continuous
    ratTail isClosed_ratTail antitone_ratTail iInter_ratTail ?_
  intro n U hU hFU
  obtain ⟨V, hV, B, hB, rfl⟩ := hU
  have hVd : Dense V := by
    refine (dense_ratTail n).mono ?_
    rintro _ ⟨q, hq, rfl⟩
    exact (hFU (show toReal.symm (q : ℝ) ∈ ratTail n from ⟨q, hq, by simp⟩)).1
  refine dense_iff_inter_open.2 fun O hO hne ↦ ?_
  obtain ⟨O', hO', rfl⟩ := isOpen_induced_iff.1 hO
  obtain ⟨z, hzO⟩ := hne
  obtain ⟨w, hw, hwO⟩ := exists_irrational_mem (hO'.inter hV) (hVd.inter_open_nonempty O' hO'
    ⟨z.val, hzO⟩)
  exact ⟨⟨w, hw⟩, hwO.1, hwO.2, fun hB' ↦ hw (hB hB')⟩

end RationalKTopology

end TopologyByExample
