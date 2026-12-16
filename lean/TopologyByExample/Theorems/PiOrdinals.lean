/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.OrderExtra
public import TopologyByExample.Theorems.OrderSeqCompact
public import TopologyByExample.Theorems.RadialMore
public import TopologyByExample.Theorems.CountablyCompactFullNormality
public import TopologyByExample.Theorems.SeparationMore
public import TopologyByExample.Theorems.CozeroComplements

/-!
# Well orders with the order topology

Initial segments with a last point are compact open sets. In particular a countable
set bounded above has compact closure, and there is a dichotomy between countable
compactness and a countable compact cover.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver,
who reviews it and is responsible for it.
-/

public section

open Set Topology TopologicalSpace Filter

namespace TopologyByExample.OrdinalTopologySpace

variable {X : Type*} [TopologicalSpace X]

section
variable [LinearOrder X] [WellFoundedLT X] [OrderTopology X]

private theorem open_initial (x : X) : IsOpen (Iic x) :=
  (show IsLowerSet (Iic x) from fun _ _ h h' ↦ h.trans h').isOpen

/-- For each open cover of a closed initial segment, one member covers a tail
and the remaining initial segment admits a finite subcover by induction. -/
theorem compact_initial (x : X) : IsCompact (Iic x) := by
  apply wellFounded_lt.induction x
  intro x ih
  classical
  apply isCompact_iff_finite_subcover.mpr
  intro ι U ho hc
  obtain ⟨i, hi⟩ := mem_iUnion.mp (hc (mem_Iic.mpr le_rfl))
  by_cases he : ∃ y, y < x
  · obtain ⟨y, hy, ht⟩ := exists_Ioc_subset_of_mem_nhds ((ho i).mem_nhds hi) he
    obtain ⟨F, hf⟩ := (ih y hy).elim_finite_subcover U ho ((Iic_subset_Iic.mpr hy.le).trans hc)
    refine ⟨insert i F, fun z hz ↦ ?_⟩
    rcases le_or_gt z y with h | h
    · obtain ⟨j, hj, hzj⟩ := mem_iUnion₂.mp (hf h)
      exact mem_iUnion₂.mpr ⟨j, Finset.mem_insert_of_mem hj, hzj⟩
    exact mem_iUnion₂.mpr ⟨i, Finset.mem_insert_self _ _, ht ⟨h, hz⟩⟩
  · refine ⟨{i}, fun y hy ↦ mem_iUnion₂.mpr ⟨i, by simp, ?_⟩⟩
    exact (le_antisymm hy (le_of_not_gt fun h ↦ he ⟨y, h⟩)).symm ▸ hi

private theorem based (x : X) : RadialMore.Based (𝓝 x) := by
  by_cases he : ∃ y, y < x
  · have : Nonempty (Iio x) := ⟨⟨he.choose, he.choose_spec⟩⟩
    apply RadialMore.based (B := fun y : Iio x ↦ Ioc y.val x)
    refine ⟨hasBasis_iff.mpr fun U ↦ ⟨fun hu ↦ ?_, ?_⟩,
      fun _ _ h _ hz ↦ ⟨lt_of_le_of_lt h hz.1, hz.2⟩⟩
    · obtain ⟨y, hy, hs⟩ := exists_Ioc_subset_of_mem_nhds hu he
      exact ⟨⟨y, hy⟩, trivial, hs⟩
    · rintro ⟨y, -, hy⟩
      exact mem_of_superset ((isOpen_Ioi.inter (open_initial x)).mem_nhds
        ⟨y.property, le_rfl⟩) hy
  · have hs : Iic x = {x} := by
      ext y
      exact ⟨fun hy ↦ le_antisymm hy (le_of_not_gt fun h ↦ he ⟨y, h⟩), fun h ↦ le_of_eq h⟩
    have ho := open_initial x
    rw [hs] at ho
    rw [(isOpen_singleton_iff_nhds_eq_pure _).mp ho]
    exact RadialMore.based_countable _

private theorem cc_of_bounded (hb : ∀ s : Set X, s.Countable → BddAbove s) :
    CountablyCompactSpace X := by
  apply isCountablyCompact_univ_iff.mp
  apply isCountablyCompact_iff_seq_clusterPt.mpr
  intro u _
  obtain ⟨x, hx⟩ := hb _ (countable_range u)
  obtain ⟨a, -, ha⟩ := isCountablyCompact_iff_seq_clusterPt.mp
    (compact_initial x).isCountablyCompact u (.of_forall fun n ↦ hx (mem_range_self n))
  exact ⟨a, trivial, ha⟩

end

/-- Initial segments give compact neighbourhoods. -/
theorem weak [h : OrdinalTopologySpace X] : WeaklyLocallyCompactSpace X := by
  obtain ⟨o, hw, ht⟩ := h.out
  exact ⟨fun x ↦ ⟨Iic x, compact_initial x, (open_initial x).mem_nhds le_rfl⟩⟩

/-- Left intervals give a well-ordered decreasing neighbourhood basis. -/
theorem wellBased [h : OrdinalTopologySpace X] : RadialMore.WellBased X := by
  obtain ⟨o, hw, ht⟩ := h.out
  exact ⟨based⟩

/-- Use a finite ordinal or the natural numbers. -/
theorem of_discrete [Countable X] [DiscreteTopology X] : OrdinalTopologySpace X := by
  cases finite_or_infinite X with
  | inl h =>
    let := Fintype.ofFinite X
    exact (Homeomorph.ordinalTopology_iff (Fintype.equivFin X).toHomeomorphOfDiscrete).mpr
      ⟨inferInstance, inferInstance, inferInstance⟩
  | inr h =>
    obtain ⟨e⟩ : Nonempty (X ≃ ℕ) := nonempty_equiv_of_countable
    exact (Homeomorph.ordinalTopology_iff e.toHomeomorphOfDiscrete).mpr
      ⟨inferInstance, inferInstance, inferInstance⟩

/-- The compact initial segments are sequentially compact, hence finite. -/
theorem discrete [h : OrdinalTopologySpace X] [SequentiallyDiscreteSpace X] :
    DiscreteTopology X := by
  obtain ⟨o, hw, ht⟩ := h.out
  apply discreteTopology_iff_isOpen_singleton.mpr
  intro x
  have : CompactSpace (Iic x) := isCompact_iff_compactSpace.mp (compact_initial x)
  have : SeqCompactSpace (Iic x) :=
    seqCompactSpace_of_exists_linearOrder ⟨inferInstance, inferInstance⟩
  have : SequentiallyDiscreteSpace (Iic x) :=
    ⟨fun u y hu ↦ (SequentiallyDiscreteSpace.eventually_eq_of_tendsto _ _
      (continuous_subtypeVal.continuousAt.tendsto.comp hu)).mono fun _ h ↦ Subtype.ext h⟩
  have : Finite (Iic x) := SequentiallyDiscreteSpace.finite
  exact isOpen_singleton_of_finite_mem_nhds x ((open_initial x).mem_nhds le_rfl) (toFinite _)

/-- A countable cofinal family yields a compact cover. Otherwise countable compactness
and full normality imply compactness. -/
theorem sigmaCompact [h : OrdinalTopologySpace X] [FullyT4Space X] : SigmaCompactSpace X := by
  obtain ⟨o, hw, ht⟩ := h.out
  by_cases hb : ∀ s : Set X, s.Countable → BddAbove s
  · have := cc_of_bounded hb
    have := compactSpace_of_countablyCompactSpace_of_fullyT4Space (X := X)
    infer_instance
  push Not at hb
  obtain ⟨s, hs, hu⟩ := hb
  have he : ⋃ x ∈ s, Iic x = univ := eq_univ_of_forall fun y ↦ by
    obtain ⟨x, hx, hy⟩ := not_bddAbove_iff.mp hu y
    exact mem_iUnion₂.mpr ⟨x, hx, hy.le⟩
  exact ⟨he ▸ isSigmaCompact_biUnion hs (fun x _ ↦ (compact_initial x).isSigmaCompact)⟩


section
variable [LinearOrder X] [hw : WellFoundedLT X] [OrderTopology X]

private theorem uncountable_segment (hn : ¬ Countable X) :
    ∃ B : Set X, ¬B.Countable ∧ CountablyCompactSpace B ∧ ¬CompactSpace B ∧
      ∀ x ∈ B, (Iic x).Countable := by
  let B := {x : X | (Iic x).Countable}
  have hB : ¬B.Countable := by
    intro hb
    apply hn
    by_cases he : Bᶜ.Nonempty
    · let m := hw.min Bᶜ he
      have hm : m ∉ B := hw.min_mem Bᶜ he
      exact (hm ((hb.insert m).mono fun x hx ↦ (eq_or_ne x m).imp_right fun h ↦
        by_contra fun h' ↦ hw.not_lt_min Bᶜ h' (lt_of_le_of_ne hx h))).elim
    · exact countable_univ_iff.mp (hb.mono fun x _ ↦ by_contra fun h ↦ he ⟨x, h⟩)
  have hbound (S : Set X) (hs : S.Countable) (hsb : S ⊆ B) : ∃ y ∈ B, ∀ x ∈ S, x < y := by
    have hc := hs.biUnion (fun x hx ↦ (show (Iic x).Countable from hsb hx))
    obtain ⟨y, hy, hny⟩ := Set.not_subset.mp (show ¬B ⊆ ⋃ x ∈ S, Iic x from
      fun h ↦ hB (hc.mono h))
    exact ⟨y, hy, fun x hx ↦ lt_of_not_ge fun h ↦ hny (mem_iUnion₂.mpr ⟨x, hx, h⟩)⟩
  refine ⟨B, hB, ?_, ?_, fun _ hx ↦ hx⟩
  · apply isCountablyCompact_iff_countablyCompactSpace.mp
    apply isCountablyCompact_iff_seq_clusterPt.mpr
    intro u hu
    obtain ⟨y, hy, h⟩ := hbound (range u ∩ B) (countable_range u |>.mono inter_subset_left)
      inter_subset_right
    obtain ⟨a, ha, hac⟩ := isCountablyCompact_iff_seq_clusterPt.mp
      (compact_initial y).isCountablyCompact u (hu.mono fun n hn ↦
        (h _ ⟨mem_range_self n, hn⟩).le)
    exact ⟨a, (show (Iic y).Countable from hy).mono (Iic_subset_Iic.mpr ha), hac⟩
  · intro hc
    obtain ⟨x, hx, hmax⟩ := (isCompact_iff_compactSpace.mpr hc).exists_isGreatest
      (ne_empty_iff_nonempty.mp fun h ↦ hB (h ▸ countable_empty))
    exact hB ((show (Iic x).Countable from hx).mono hmax)

private theorem countable_of_gdelta [GDeltaSpace X] : Countable X := by
  by_contra hn
  obtain ⟨B, hb, hc, -, hi⟩ := uncountable_segment hn
  have : GDeltaSpace B := GDeltaSpace.of_isInducing IsInducing.subtypeVal
  have : CountableSpread B := GDeltaSpace.countableSpread fun s hs ↦ by
    obtain ⟨x, -, hx⟩ := CountablyCompactSpace.isCountablyCompact_univ.exists_accPt_of_infinite
      (subset_univ s) (fun hf ↦ hs hf.countable)
    exact ⟨x, hx⟩
  have hgt (x : B) : (Ioi x).Nonempty := by
    by_contra he
    exact hb ((hi x x.property).mono fun y hy ↦ le_of_not_gt fun h ↦ he ⟨⟨y, hy⟩, h⟩)
  let f (x : B) := wellFounded_lt.min (Ioi x) (hgt x)
  have hlt (x : B) : x < f x := wellFounded_lt.min_mem (Ioi x) (hgt x)
  have hle {x y : B} (h : x < y) : f x ≤ y :=
    le_of_not_gt fun hn ↦ wellFounded_lt.not_lt_min _ h hn
  have hdis : IsDiscrete (range f) := by
    apply isDiscrete_iff_forall_mem_exists_isOpen.mpr
    rintro _ ⟨x, rfl⟩
    let U := (Subtype.val : B → X) ⁻¹' Ioi x.val ∩ Subtype.val ⁻¹' Iic (f x).val
    refine ⟨U, (isOpen_Ioi.preimage continuous_subtypeVal).inter
      ((open_initial _).preimage continuous_subtypeVal), Set.Subset.antisymm ?_
      (singleton_subset_iff.mpr ⟨⟨hlt x, le_rfl⟩, mem_range_self x⟩)⟩
    exact fun y hy ↦ le_antisymm hy.1.2 (hle hy.1.1)
  have hm : StrictMono f := fun x y h ↦ (hle h).trans_lt (hlt y)
  have := (CountableSpread.out _ hdis).to_subtype
  exact hb (countable_coe_iff.mp (Equiv.ofInjective f hm.injective).injective.countable)

end

/-- A Gδ ordinal space cannot contain the uncountable initial segment of countable ordinals. -/
theorem countable_gdelta [h : OrdinalTopologySpace X] [GDeltaSpace X] : Countable X := by
  obtain ⟨o, hw, ht⟩ := h.out
  exact countable_of_gdelta

/-- Hereditary paracompactness rules out the noncompact countably compact initial segment. -/
theorem countable_paracompact [h : OrdinalTopologySpace X] [HereditarilyParacompactSpace X] :
    Countable X := by
  obtain ⟨o, hw, ht⟩ := h.out
  by_contra hn
  obtain ⟨B, -, hc, hnc, -⟩ := uncountable_segment hn
  have := HereditarilyParacompactSpace.out B
  exact hnc compactSpace_of_paracompactSpace_of_countablyCompactSpace

/-- Hereditary realcompactness rules out the noncompact countably compact initial segment. -/
theorem countable_realcompact [h : OrdinalTopologySpace X] [HereditarilyRealcompactSpace X] :
    Countable X := by
  obtain ⟨o, hw, ht⟩ := h.out
  by_contra hn
  obtain ⟨B, -, hc, hnc, -⟩ := uncountable_segment hn
  exact not_hereditaryRealcompact_of_embedding hnc IsEmbedding.subtypeVal ‹_›

end TopologyByExample.OrdinalTopologySpace
