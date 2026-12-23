/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.GenericLuzinSelection
public import TopologyByExample.Spaces.SpecialLuzinSpace
public import TopologyByExample.Theorems.GroupableHurewicz
import TopologyByExample.Operators.CocountableExtensionGames
import TopologyByExample.Theorems.Consolidated.GeneralLayer034
import all TopologyByExample.Spaces.SpecialLuzinMenger
import all TopologyByExample.Theorems.CoverGames

/-!
# Condensed Luzin sets

Remove from a Luzin set all points with a neighbourhood meeting it in a countable set. In a second
countable space only countably many points are removed, and what remains is a Luzin set all of whose
nonempty open subsets are uncountable, hence a Baire space. It is closed in the original set, so it
inherits the selection properties. For the special Luzin set, sums of pairs still dominate every
integer sequence, so the condensed set is not ω-Menger.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Cardinal

namespace TopologyByExample

/-- The points of a set all of whose neighbourhoods contain uncountably many points of the set. -/
def condensedPart {Y : Type*} [TopologicalSpace Y] (L : Set Y) : Set Y :=
  {x ∈ L | ∀ U ∈ 𝓝 x, ¬(L ∩ U).Countable}

section
variable {Y : Type*} [TopologicalSpace Y] {L : Set Y}

/-- The condensed part is a subset of the set. -/
theorem condensedPart_subset : condensedPart L ⊆ L := fun _ h ↦ h.1

/-- Only countably many points are removed. -/
theorem countable_diff_condensedPart [SecondCountableTopology Y] (L : Set Y) :
    (L \ condensedPart L).Countable := by
  have hb := isBasis_countableBasis Y
  refine ((countable_countableBasis Y).mono (sep_subset _ fun U ↦ (L ∩ U).Countable)).biUnion
    (fun U hU ↦ hU.2) |>.mono fun x hx ↦ ?_
  have : ∃ U ∈ 𝓝 x, (L ∩ U).Countable := by
    by_contra! h
    exact hx.2 ⟨hx.1, h⟩
  obtain ⟨U, hU, hc⟩ := this
  obtain ⟨V, hV, hxV, hVU⟩ := hb.mem_nhds_iff.mp hU
  exact mem_iUnion₂.mpr ⟨V, ⟨hV, hc.mono (inter_subset_inter_right L hVU)⟩, hx.1, hxV⟩

/-- The condensed part is closed in the set. -/
theorem isClosedEmbedding_condensedPart :
    IsClosedEmbedding (inclusion (condensedPart_subset (L := L))) := by
  refine ⟨.inclusion _, ?_⟩
  rw [range_inclusion, ← isOpen_compl_iff, isOpen_iff_mem_nhds]
  intro x hx
  have : ∃ U ∈ 𝓝 x.val, (L ∩ U).Countable := by
    by_contra! h
    exact hx ⟨x.property, h⟩
  obtain ⟨U, hU, hc⟩ := this
  obtain ⟨V, hVU, hV, hxV⟩ := mem_nhds_iff.mp hU
  filter_upwards [(hV.preimage continuous_subtypeVal).mem_nhds hxV] with y hy hy'
  exact hy'.2 V (hV.mem_nhds hy) (hc.mono (inter_subset_inter_right L hVU))

namespace IsLuzinSet

variable [SecondCountableTopology Y] (hL : IsLuzinSet L)
include hL

/-- The condensed part of a Luzin set is a Luzin set. -/
theorem condensedPart : IsLuzinSet (condensedPart L) :=
  hL.mono condensedPart_subset fun h ↦
    hL.not_countable (((show (TopologyByExample.condensedPart L).Countable from h).union
      (countable_diff_condensedPart L)).mono fun x hx ↦ by
        by_cases hc : x ∈ TopologyByExample.condensedPart L
        · exact Or.inl hc
        · exact Or.inr ⟨hx, hc⟩)

/-- The condensed part of a Luzin set is a Baire space. -/
theorem baireSpace_condensedPart : BaireSpace (TopologyByExample.condensedPart L) := by
  by_contra h
  obtain ⟨M, hM, ⟨x, hx⟩, H, hH, hHi, hMH⟩ :=
    OpenProblems.Solutions.TbeOp1835.exists_meagre_open h
  have hm : IsMeagre M := (isMeagre_iUnion fun n ↦
    ((hH n).isNowhereDense_iff.mpr (hHi n)).isMeagre).mono hMH
  have hc := (hL.condensedPart.countable_of_isMeagre hm).image Subtype.val
  obtain ⟨U, hU, rfl⟩ := isOpen_induced_iff.mp hM
  refine x.property.2 U (hU.mem_nhds hx) ((hc.union (countable_diff_condensedPart L)).mono ?_)
  intro y hy
  by_cases hyc : y ∈ TopologyByExample.condensedPart L
  · exact Or.inl ⟨⟨y, hyc⟩, hy.2, rfl⟩
  · exact Or.inr ⟨hy.1, hyc⟩

end IsLuzinSet
end

/-- The condensed part of the generic Luzin set. -/
abbrev CondensedGenericLuzin : Type := condensedPart genericLuzinSet

/-- The condensed part of the special Luzin set. -/
abbrev CondensedSpecialLuzin : Type := condensedPart specialLuzinSet

open CoverGames SelectionPrinciples

/-- The generic Luzin set does not have groupable ω-subcovers. -/
theorem GenericLuzinSpace.not_omegaChooseGroupable (hCH : continuum.{0} = aleph 1) :
    ¬OmegaChooseGroupable GenericLuzinSpace :=
  not_omegaChooseGroupable_of_isLuzinSet (isLuzinSet hCH) (generic_luzin hCH).finite

namespace CondensedGenericLuzin

variable (hCH : continuum.{0} = aleph 1)
include hCH

/-- The condensed set is a Luzin set. -/
theorem isLuzinSet : IsLuzinSet (condensedPart genericLuzinSet) :=
  (GenericLuzinSpace.isLuzinSet hCH).condensedPart

/-- The condensed set has at least two points. -/
theorem nontrivial : Nontrivial CondensedGenericLuzin := by
  by_contra h
  have := not_nontrivial_iff_subsingleton.mp h
  exact (isLuzinSet hCH).not_countable_type inferInstance

/-- The condensed set is nonempty. -/
theorem nonempty : Nonempty CondensedGenericLuzin :=
  have := nontrivial hCH
  inferInstance

/-- The condensed set is a Baire space. -/
theorem baireSpace : BaireSpace CondensedGenericLuzin :=
  (GenericLuzinSpace.isLuzinSet hCH).baireSpace_condensedPart

/-- The condensed set is ω-Rothberger. -/
theorem omegaRothberger : Wins .omega .one .sequence CondensedGenericLuzin :=
  (generic_luzin hCH).of_isClosedEmbedding isClosedEmbedding_condensedPart

/-- The condensed set does not have groupable ω-subcovers. -/
theorem not_omegaChooseGroupable : ¬OmegaChooseGroupable CondensedGenericLuzin :=
  not_omegaChooseGroupable_of_isLuzinSet (isLuzinSet hCH) (omegaRothberger hCH).finite

/-- The condensed set is zero-dimensional. -/
theorem zeroDimensionalSpace : ZeroDimensionalSpace CondensedGenericLuzin :=
  LuzinRealSubsets.zeroDimensionalSpace (isLuzinSet hCH)

/-- The condensed set has cardinality continuum. -/
theorem cardinalityContinuum : CardinalityContinuum CondensedGenericLuzin :=
  (isLuzinSet hCH).cardinalityContinuum_of_ch hCH

end CondensedGenericLuzin

namespace CondensedSpecialLuzin

/-- The integer sequences above a given one form a nowhere dense set. -/
private theorem isNowhereDense_above (b : ℕ → ℤ) : IsNowhereDense {z : ℕ → ℤ | ∀ n, b n ≤ z n} := by
  have hcl : IsClosed {z : ℕ → ℤ | ∀ n, b n ≤ z n} := by
    simp only [ofPred_forall]
    exact isClosed_iInter fun n ↦ isClosed_le continuous_const (continuous_apply n)
  refine hcl.isNowhereDense_iff.mpr (interior_eq_empty_iff_dense_compl.mpr fun z ↦ ?_)
  refine mem_closure_of_tendsto (f := fun n ↦ Function.update z n (b n - 1)) (b := atTop)
    (tendsto_pi_nhds.mpr fun i ↦ ?_) (Eventually.of_forall fun n h ↦ ?_)
  · refine tendsto_const_nhds.congr' ?_
    filter_upwards [eventually_gt_atTop i] with n hn
    exact (Function.update_of_ne hn.ne _ _).symm
  · have := h n
    simp at this

private theorem not_countable_above (b : ℕ → ℤ) : ¬{z : ℕ → ℤ | ∀ n, b n ≤ z n}.Countable := by
  intro h
  let f (t : ℕ → Bool) (n : ℕ) : ℤ := b n + if t n then 1 else 0
  have hf : Function.Injective f := fun s t hst ↦ by
    funext n
    have := congrFun hst n
    cases hs : s n <;> cases ht : t n <;> simp_all [f]
  have hs (t : ℕ → Bool) : ∀ n, b n ≤ f t n := fun n ↦ by
    simp only [f]
    split <;> omega
  have := h.preimage hf
  rw [show f ⁻¹' {z | ∀ n, b n ≤ z n} = Set.univ from eq_univ_of_forall hs] at this
  exact LuzinRealSubsets.not_countable_cantor this

variable (hCH : continuum.{0} = aleph 1)
include hCH

/-- The condensed set is a Luzin set. -/
theorem isLuzinSet : IsLuzinSet (condensedPart specialLuzinSet) :=
  (SpecialLuzinSpace.isLuzinSet hCH).condensedPart

/-- The condensed set has at least two points. -/
theorem nontrivial : Nontrivial CondensedSpecialLuzin := by
  by_contra h
  have := not_nontrivial_iff_subsingleton.mp h
  exact (isLuzinSet hCH).not_countable_type inferInstance

/-- The condensed set is nonempty. -/
theorem nonempty : Nonempty CondensedSpecialLuzin :=
  have := nontrivial hCH
  inferInstance

/-- The condensed set is a Baire space. -/
theorem baireSpace : BaireSpace CondensedSpecialLuzin :=
  (SpecialLuzinSpace.isLuzinSet hCH).baireSpace_condensedPart

/-- The condensed set is Rothberger. -/
theorem rothberger : Wins .point .one .sequence CondensedSpecialLuzin :=
  (special_rothberger hCH).of_isClosedEmbedding isClosedEmbedding_condensedPart

/-- The condensed set has cardinality continuum. -/
theorem cardinalityContinuum : CardinalityContinuum CondensedSpecialLuzin :=
  (isLuzinSet hCH).cardinalityContinuum_of_ch hCH

/-- Some sum of two points of the condensed set lies above any given integer sequence. -/
theorem exists_sum_above (b : ℕ → ℤ) :
    ∃ x ∈ condensedPart specialLuzinSet, ∃ y ∈ condensedPart specialLuzinSet,
      ∀ n, b n ≤ x n + y n := by
  have hL := SpecialLuzinSpace.isLuzinSet hCH
  let D := specialLuzinSet \ condensedPart specialLuzinSet
  have hD : D.Countable := countable_diff_condensedPart _
  -- the sequences above `b` having a summand among the removed points
  have hbad : (⋃ c ∈ D, (fun y ↦ c + y) ''
      (specialLuzinSet ∩ {z | ∀ n, b n - c n ≤ z n})).Countable :=
    hD.biUnion fun c _ ↦ (hL.countable_inter _ (isNowhereDense_above _).isMeagre).image _
  obtain ⟨z, hz, hz'⟩ := not_subset.mp fun h ↦ not_countable_above b (hbad.mono h)
  obtain ⟨x, hx, y, hy, he⟩ := SpecialLuzinSpace.full_sumset hCH z
  have hxy (n : ℕ) : x n + y n = z n := congrFun he n
  have hb (n : ℕ) : b n ≤ z n := hz n
  refine ⟨x, ?_, y, ?_, fun n ↦ (hxy n).symm ▸ hb n⟩
  · by_contra hc
    exact hz' (mem_iUnion₂.mpr ⟨x, ⟨hx, hc⟩, y, ⟨hy, fun n ↦ by
      have := hxy n; have := hb n; omega⟩, he⟩)
  · by_contra hc
    exact hz' (mem_iUnion₂.mpr ⟨y, ⟨hy, hc⟩, x, ⟨hx, fun n ↦ by
      have := hxy n; have := hb n; omega⟩, (add_comm y x).trans he⟩)

/-- No finite selections from the coordinate ω-covers can capture every pair. -/
theorem not_omegaMenger : ¬Wins .omega .fin .sequence CondensedSpecialLuzin := by
  refine ForbiddenTriples.no_bound _ (fun x ↦ x.val)
    (fun n ↦ (continuous_apply n).comp continuous_subtypeVal) (fun _ hs ↦ hs) fun b ↦ ?_
  obtain ⟨x, hx, y, hy, h⟩ := exists_sum_above hCH fun n ↦ b n + b n
  refine ⟨{⟨x, hx⟩, ⟨y, hy⟩}, (finite_singleton _).insert _, fun n ↦ ?_⟩
  rcases le_or_gt (b n) (x n) with hle | hlt
  · exact ⟨_, Or.inl rfl, hle⟩
  · refine ⟨_, Or.inr rfl, ?_⟩
    have := h n
    change b n ≤ y n
    omega

omit hCH in
/-- The condensed set is zero-dimensional. -/
theorem zeroDimensionalSpace : ZeroDimensionalSpace CondensedSpecialLuzin :=
  zeroDimensionalSpace_of_isInducing Topology.IsInducing.subtypeVal

end CondensedSpecialLuzin
end TopologyByExample
