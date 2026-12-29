/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Operators.NowhereDenseRefinementCardinals
public import TopologyByExample.Operators.NowhereDenseRefinementProperties
public import TopologyByExample.Theorems.DiscreteCovers
public import TopologyByExample.Theorems.LocalCountability
public import TopologyByExample.Theorems.SigmaLocallyFinitePiBase
public import Mathlib.Analysis.Real.Cardinality
public import Mathlib.Order.Filter.Ultrafilter.Basic
public import Mathlib.Topology.Instances.Rat

/-!
# Ultrafilter columns

Take a column over each real number and an apex for each injective sequence
of columns. Neighbourhoods of the apex meet almost every column of the
sequence, in the sense of a fixed free ultrafilter. Inside these columns
they omit only finitely many points. This obstructs a σ-locally finite
π-base while allowing a countable cover by closed discrete sets.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Filter

namespace TopologyByExample.RefinedRationalColumns

/-- The countable crowded space used in each column. -/
abbrev Ground := NowhereDenseRefinement ℚ

private instance : Countable Ground := NowhereDenseRefinement.countable_iff.mpr inferInstance

private instance : Nonempty Ground := ⟨NowhereDenseRefinement.forget.symm 0⟩

private instance : T2Space Ground := NowhereDenseRefinement.t2_iff.mpr inferInstance

private theorem crowded : ¬ HasIsolatedPoint Ground := by
  rw [NowhereDenseRefinement.hasIsolated_iff]
  exact fun ⟨x, hx⟩ ↦ not_isOpen_singleton x hx

/-- Distinct ranks for the points of the column. -/
def rank : Ground ↪ ℕ :=
  letI : Countable Ground := NowhereDenseRefinement.countable_iff.mpr inferInstance
  ⟨(Countable.exists_injective_nat Ground).choose,
    (Countable.exists_injective_nat Ground).choose_spec⟩

private theorem high_rank {V : Set Ground} (ho : IsOpen V) (hn : V.Nonempty) (n : ℕ) :
    ∃ y ∈ V, n ≤ rank y := by
  by_contra! h
  have hf : V.Finite := ((finite_Iio n).preimage rank.injective.injOn).subset fun y hy ↦ h y hy
  obtain ⟨x, hx⟩ := hn
  have he : V \ (V \ {x}) = {x} := by
    ext y
    by_cases hy : y = x <;> simp [hy, hx]
  exact crowded ⟨x, he ▸ ho.sdiff (hf.sdiff.isClosed)⟩

/-- Each injective sequence of column indices has its own apex. -/
abbrev Branch := ℕ ↪ ℝ

/-- Points inside the columns and apexes. -/
inductive Space
  | cell (i : ℝ) (y : Ground)
  | apex (a : Branch)

open Space

instance : Nontrivial Space := by
  let y := Classical.arbitrary Ground
  exact ⟨cell 0 y, cell 1 y, fun h ↦ zero_ne_one (cell.inj h).1⟩

instance : TopologicalSpace Space where
  IsOpen U := (∀ i, IsOpen (cell i ⁻¹' U)) ∧ ∀ a, apex a ∈ U →
    ∀ᶠ n in hyperfilter ℕ, ∀ y, n ≤ rank y → cell (a n) y ∈ U
  isOpen_univ := ⟨fun _ ↦ isOpen_univ, fun _ _ ↦ Eventually.of_forall fun _ _ _ ↦ trivial⟩
  isOpen_inter U V hu hv := by
    refine ⟨fun i ↦ (hu.1 i).inter (hv.1 i), fun a ha ↦ ?_⟩
    filter_upwards [hu.2 a ha.1, hv.2 a ha.2] with n hn hn' y hy
    exact ⟨hn y hy, hn' y hy⟩
  isOpen_sUnion S hs := by
    constructor
    · intro i
      rw [preimage_sUnion]
      exact isOpen_biUnion fun U hu ↦ (hs U hu).1 i
    intro a ha
    obtain ⟨U, hu, h⟩ := mem_sUnion.mp ha
    exact ((hs U hu).2 a h).mono fun _ hn y hy ↦ mem_sUnion.mpr ⟨U, hu, hn y hy⟩

private theorem cell_injective (i : ℝ) : Function.Injective (cell i) :=
  fun _ _ h ↦ (cell.inj h).2

/-- Each column carries its original topology and is open. -/
theorem column_openEmbedding (i : ℝ) : IsOpenEmbedding (cell i) := by
  refine IsOpenEmbedding.of_continuous_injective_isOpenMap
    (continuous_def.mpr fun _ ho ↦ ho.1 i) (cell_injective i) ?_
  intro V hv
  constructor
  · intro j
    by_cases h : j = i
    · subst j
      rwa [preimage_image_eq _ (cell_injective i)]
    have he : cell j ⁻¹' (cell i '' V) = ∅ := by
      ext y
      simp [Ne.symm h]
    rw [he]
    exact isOpen_empty
  rintro a ⟨_, _, h⟩
  cases h

/-- An apex and the high ranks in a specified set of positions of its sequence. -/
def basic (a : Branch) (S : Set ℕ) : Set Space :=
  insert (apex a) (⋃ n ∈ S, cell (a n) '' {y : Ground | n ≤ rank y})

private theorem high_open (n : ℕ) : IsOpen {y : Ground | n ≤ rank y} := by
  have he : {y : Ground | n ≤ rank y} = (rank ⁻¹' Iio n)ᶜ := by
    ext
    simp
  rw [he]
  exact ((finite_Iio n).preimage rank.injective.injOn).isClosed.isOpen_compl

private theorem basic_open (a : Branch) {S : Set ℕ} (hs : S ∈ hyperfilter ℕ) :
    IsOpen (basic a S) := by
  constructor
  · intro i
    have ho := isOpen_biUnion fun n (_ : n ∈ S) ↦
      (column_openEmbedding (a n)).isOpenMap _ (high_open n)
    have he : cell i ⁻¹' basic a S =
        cell i ⁻¹' ⋃ n ∈ S, cell (a n) '' {y : Ground | n ≤ rank y} := by
      ext
      simp [basic]
    rw [he]
    exact ho.1 i
  rintro b (hb | hb)
  · obtain rfl := apex.inj hb
    exact (show ∀ᶠ n in hyperfilter ℕ, n ∈ S from hs).mono fun n hn y hy ↦
      Or.inr (mem_iUnion₂.mpr ⟨n, hn, y, hy, rfl⟩)
  obtain ⟨_, _, _, _, he⟩ := mem_iUnion₂.mp hb
  cases he

/-- The sets indexed by members of the free ultrafilter form a neighbourhood base. -/
theorem apex_basis (a : Branch) :
    (𝓝 (apex a)).HasBasis (fun S ↦ S ∈ hyperfilter ℕ) (basic a) := by
  refine hasBasis_iff.mpr fun U ↦ ⟨fun hu ↦ ?_, ?_⟩
  · obtain ⟨V, hv, ho, ha⟩ := mem_nhds_iff.mp hu
    refine ⟨_, ho.2 a ha, insert_subset (hv ha) ?_⟩
    exact iUnion₂_subset fun n hn ↦ image_subset_iff.mpr fun y hy ↦ hv (hn y hy)
  rintro ⟨S, hs, hsub⟩
  exact mem_of_superset ((basic_open a hs).mem_nhds (mem_insert _ _)) hsub

private def zone (A : Set Branch) (I : Set ℝ) : Set Space :=
  {p | match p with
    | cell i _ => i ∈ I
    | apex a => a ∈ A}

private theorem zone_open {A : Set Branch} {I : Set ℝ}
    (h : ∀ a ∈ A, ∀ᶠ n in hyperfilter ℕ, a n ∈ I) : IsOpen (zone A I) := by
  refine ⟨fun i ↦ ?_, fun a ha ↦ (h a ha).mono fun _ hn _ _ ↦ hn⟩
  by_cases hi : i ∈ I
  · rw [show cell i ⁻¹' zone A I = univ from eq_univ_of_forall fun _ ↦ hi]
    exact isOpen_univ
  rw [show cell i ⁻¹' zone A I = ∅ from eq_empty_of_forall_notMem fun _ ↦ hi]
  exact isOpen_empty

/-- The sequence at any apex uses a given column at most once. -/
theorem column_closedEmbedding (i : ℝ) : IsClosedEmbedding (cell i) := by
  refine ⟨(column_openEmbedding i).isEmbedding, isOpen_compl_iff.mp ?_⟩
  have he : (range (cell i))ᶜ = zone univ {i}ᶜ := by
    ext p
    cases p <;> simp [zone, mem_range, eq_comm]
  rw [he]
  exact zone_open fun a _ ↦ ((finite_singleton i).preimage a.injective.injOn).compl_mem_hyperfilter

private theorem zone_apex_open (a : Branch) : IsOpen (zone {a} (range a)) := by
  apply zone_open
  rintro _ rfl
  exact Eventually.of_forall fun n ↦ mem_range_self n

/-- Each apex needs only the countably many columns in its sequence. -/
theorem locallyCountable : LocallyCountableSpace Space := by
  constructor
  rintro (⟨i, y⟩ | a)
  · exact ⟨_, (column_openEmbedding i).isOpen_range.mem_nhds (mem_range_self y),
      countable_range _⟩
  refine ⟨_, (zone_apex_open a).mem_nhds rfl, ?_⟩
  apply ((countable_iUnion fun n ↦ countable_range (cell (a n))).insert (apex a)).mono
  rintro (⟨i, y⟩ | b) h
  · obtain ⟨n, rfl⟩ := (show i ∈ range a from h)
    exact Or.inr (mem_iUnion.mpr ⟨n, mem_range_self _⟩)
  exact Or.inl (congrArg apex (show b = a from h))

private theorem closed_apices : IsClosed (range apex) := by
  apply isOpen_compl_iff.mp
  have he : (range apex)ᶜ = zone ∅ univ := by
    ext p
    cases p <;> simp [zone, mem_range]
  rw [he]
  exact zone_open fun _ _ ↦ Eventually.of_forall fun _ ↦ trivial

private theorem discrete_apices : IsDiscrete (range apex) := by
  refine isDiscrete_iff_forall_mem_exists_isOpen.mpr ?_
  rintro _ ⟨a, rfl⟩
  refine ⟨_, zone_apex_open a, Subset.antisymm ?_
    (singleton_subset_iff.mpr ⟨rfl, mem_range_self _⟩)⟩
  rintro _ ⟨hx, b, rfl⟩
  exact congrArg apex (show b = a from hx)

private def row (y : Ground) := range fun i ↦ cell i y

private theorem closed_row (y : Ground) : IsClosed (row y) := by
  apply isOpen_compl_iff.mp
  constructor
  · intro i
    have he : cell i ⁻¹' (row y)ᶜ = {y}ᶜ := by
      ext z
      simp [row, mem_range, eq_comm]
    rw [he]
    exact isClosed_singleton.isOpen_compl
  intro a _
  filter_upwards [(eventually_gt_atTop (rank y)).filter_mono Nat.hyperfilter_le_atTop]
    with n hn z hz
  rintro ⟨i, he⟩
  exact hn.not_ge ((cell.inj he).2.symm ▸ hz)

private theorem discrete_row (y : Ground) : IsDiscrete (row y) := by
  refine isDiscrete_iff_forall_mem_exists_isOpen.mpr ?_
  rintro _ ⟨i, rfl⟩
  refine ⟨_, (column_openEmbedding i).isOpen_range, Subset.antisymm ?_
    (singleton_subset_iff.mpr ⟨mem_range_self _, mem_range_self _⟩)⟩
  rintro _ ⟨⟨z, rfl⟩, j, he⟩
  exact congrArg (cell i) (cell.inj he).2.symm

/-- The apexes and the rows at each fixed rank are closed discrete sets. -/
theorem sigmaClosedDiscrete : SigmaClosedDiscreteSpace Space := by
  obtain ⟨e, he⟩ := exists_surjective_nat Ground
  let D : ℕ → Set Space
    | 0 => range apex
    | n + 1 => row (e n)
  refine ⟨D, eq_univ_of_forall ?_, ?_⟩
  · rintro (⟨i, y⟩ | a)
    · obtain ⟨n, rfl⟩ := he y
      exact mem_iUnion.mpr ⟨n + 1, mem_range_self i⟩
    exact mem_iUnion.mpr ⟨0, mem_range_self a⟩
  rintro (_ | n)
  · exact ⟨closed_apices, discrete_apices⟩
  exact ⟨closed_row _, discrete_row _⟩

/-- Singletons are closed in their closed discrete layers. -/
instance : T1Space Space := by
  have := sigmaClosedDiscrete
  exact SigmaClosedDiscreteSpace.t1

private def indices : Space → Set ℝ
  | cell i _ => {i}
  | apex a => range a

private theorem countable_indices (p : Space) : (indices p).Countable := by
  cases p
  · exact countable_singleton _
  exact countable_range _

private theorem hits_column {U : Set Space} (hu : IsOpen U) (p : Space) (hp : p ∈ U) :
    ∃ i ∈ indices p, (cell i ⁻¹' U).Nonempty := by
  cases p with
  | cell i y => exact ⟨i, rfl, y, hp⟩
  | apex a =>
    obtain ⟨n, hn⟩ := (hu.2 a hp).exists
    obtain ⟨y, -, hy⟩ := high_rank isOpen_univ univ_nonempty n
    exact ⟨a n, mem_range_self n, y, hn y hy⟩

/-- An open singleton would have to isolate a point in a column. -/
theorem not_hasIsolatedPoint : ¬ HasIsolatedPoint Space := by
  rintro ⟨x, hx⟩
  obtain ⟨i, -, y, hy⟩ := hits_column hx x rfl
  obtain rfl : cell i y = x := hy
  have ho := hx.1 i
  rw [show cell i ⁻¹' {cell i y} = {y} by ext; simp] at ho
  exact crowded ⟨y, ho⟩

/-- Use the countable π-bases of the relevant columns at a point. -/
theorem countablePiCharacter : CountablePiCharacter Space := by
  have hw : CountablePiWeight Ground :=
    NowhereDenseRefinement.countablePiWeight_iff.mpr CountablePiWeight.of_second
  obtain ⟨B, hb, hc⟩ := hw.out
  constructor
  intro p
  refine ⟨_, ⟨?_, ?_⟩, (countable_indices p).biUnion fun i _ ↦ hc.image (Set.image (cell i))⟩
  · intro W hW
    obtain ⟨i, _, V, hv, rfl⟩ := mem_iUnion₂.mp hW
    exact ⟨(column_openEmbedding i).isOpenMap _ (hb.1 _ hv).1, (hb.1 _ hv).2.image _⟩
  intro U hu hp
  obtain ⟨i, hi, hn⟩ := hits_column hu p hp
  obtain ⟨V, hv, hs⟩ := hb.2 _ (hu.1 i) hn
  exact ⟨_, mem_iUnion₂.mpr ⟨i, hi, mem_image_of_mem _ hv⟩, image_subset_iff.mpr hs⟩

private theorem sequence_in {I : Set ℝ} (hi : I.Infinite) :
    ∃ a : Branch, ∀ n, a n ∈ I := by
  let e := Set.Infinite.natEmbedding I hi
  exact ⟨⟨fun n ↦ (e n).val, Subtype.val_injective.comp e.injective⟩, fun n ↦ (e n).property⟩

/-- Only finitely many columns can contain members of one locally finite open family. -/
private theorem finite_columns_of_locallyFinite {B : Set (Set Space)}
    (ho : ∀ U ∈ B, IsOpen U ∧ U.Nonempty)
    (hl : LocallyFinite (fun b : B ↦ b.val)) :
    {i : ℝ | ∃ b : B, b.val ⊆ range (cell i)}.Finite := by
  by_contra hi
  obtain ⟨a, ha⟩ := sequence_in hi
  choose b hb using ha
  have hinj : Function.Injective b := by
    intro m n h
    obtain ⟨p, hp⟩ := (ho _ (b m).property).2
    obtain ⟨y, hy⟩ := hb m hp
    obtain ⟨z, hz⟩ := hb n (h ▸ hp)
    exact a.injective (cell.inj (hy.trans hz.symm)).1
  obtain ⟨U, hu, hf⟩ := hl.comp_injective hinj (apex a)
  obtain ⟨V, hv, hvo, hva⟩ := mem_nhds_iff.mp hu
  apply hf.notMem_hyperfilter
  change ∀ᶠ n in hyperfilter ℕ, ((b n).val ∩ U).Nonempty
  filter_upwards [hvo.2 a hva] with n hn
  obtain ⟨hbo, p, hp⟩ := ho _ (b n).property
  obtain ⟨y, rfl⟩ := hb n hp
  obtain ⟨z, hz, hr⟩ := high_rank (hbo.1 (a n)) ⟨y, hp⟩ n
  exact ⟨cell (a n) z, hz, hv (hn z hr)⟩

/-- A π-base would need to refine uncountably many columns. -/
theorem not_sigmaLocallyFinitePiBase : ¬ SigmaLocallyFinitePiBase Space := by
  rintro ⟨B, hb, hl⟩
  have hf (n : ℕ) : {i : ℝ | ∃ b : B n, b.val ⊆ range (cell i)}.Finite :=
    finite_columns_of_locallyFinite (fun U hu ↦ hb.1 U (mem_iUnion.mpr ⟨n, hu⟩)) (hl n)
  refine not_countable_univ (α := ℝ) ((countable_iUnion fun n ↦ (hf n).countable).mono ?_)
  intro i _
  obtain ⟨U, hu, hs⟩ := hb.2 _ (column_openEmbedding i).isOpen_range (range_nonempty _)
  obtain ⟨n, hn⟩ := mem_iUnion.mp hu
  exact mem_iUnion.mpr ⟨n, ⟨U, hn⟩, hs⟩

private theorem thin_one {I : Set ℝ} (hi : I.Infinite) (a : Branch) :
    ∃ J ⊆ I, J.Infinite ∧ ∀ᶠ n in hyperfilter ℕ, a n ∉ J := by
  obtain ⟨e, he⟩ := sequence_in hi
  let f (n : ℕ) := e (2 * n)
  let g (n : ℕ) := e (2 * n + 1)
  by_cases h : ∀ᶠ n in hyperfilter ℕ, a n ∈ range f
  · have hg : Function.Injective g := by
      intro n m hnm
      have : 2 * n + 1 = 2 * m + 1 := e.injective hnm
      omega
    refine ⟨_, range_subset_iff.mpr (fun n ↦ he (2 * n + 1)), infinite_range_of_injective hg, ?_⟩
    filter_upwards [h] with n hn
    obtain ⟨i, hi⟩ := hn
    rintro ⟨j, hj⟩
    have : 2 * i = 2 * j + 1 := e.injective (hi.trans hj.symm)
    omega
  have hf : Function.Injective f := by
    intro n m hnm
    have : 2 * n = 2 * m := e.injective hnm
    omega
  refine ⟨_, range_subset_iff.mpr (fun n ↦ he (2 * n)), infinite_range_of_injective hf, ?_⟩
  exact Ultrafilter.compl_mem_iff_notMem.mpr h

private theorem thin_finite {I : Set ℝ} (hi : I.Infinite) {A : Set Branch} (ha : A.Finite) :
    ∃ J ⊆ I, J.Infinite ∧ ∀ a ∈ A, ∀ᶠ n in hyperfilter ℕ, a n ∉ J := by
  induction A, ha using Set.Finite.induction_on with
  | empty => exact ⟨I, Subset.rfl, hi, by simp⟩
  | @insert a A _ _ ih =>
    obtain ⟨J, hji, hj, hj'⟩ := ih
    obtain ⟨D, hdj, hd, hd'⟩ := thin_one hj a
    refine ⟨D, hdj.trans hji, hd, ?_⟩
    rintro b (rfl | hb)
    · exact hd'
    exact (hj' b hb).mono fun _ hn h ↦ hn (hdj h)

private theorem finite_apices {K : Set Space} (hk : IsCompact K) :
    (K ∩ range apex).Finite :=
  (hk.inter_right closed_apices).finite (discrete_apices.mono inter_subset_right)

private theorem finite_columns {K : Set Space} (hk : IsCompact K) :
    {i : ℝ | ∃ y, cell i y ∈ K}.Finite := by
  have ha : (apex ⁻¹' K).Finite := by
    have hi : Function.Injective apex := fun _ _ h ↦ apex.inj h
    exact ((finite_apices hk).preimage hi.injOn).subset fun a h ↦ ⟨h, mem_range_self a⟩
  by_contra hi
  obtain ⟨J, hji, hj, hsmall⟩ := thin_finite hi ha
  let U := zone (apex ⁻¹' K) Jᶜ
  have hu : IsOpen U := zone_open hsmall
  have hcov : K ∩ Uᶜ ⊆ ⋃ i, range (cell i) := by
    rintro (⟨i, y⟩ | a) h
    · exact mem_iUnion.mpr ⟨i, mem_range_self _⟩
    exact (h.2 h.1).elim
  obtain ⟨s, hs⟩ := (hk.inter_right hu.isClosed_compl).elim_finite_subcover _
    (fun i ↦ (column_openEmbedding i).isOpen_range) hcov
  refine hj (s.finite_toSet.subset ?_)
  intro i hi
  obtain ⟨y, hy⟩ := hji hi
  have hm : cell i y ∈ K ∩ Uᶜ := ⟨hy, fun h ↦ h hi⟩
  obtain ⟨j, hj, z, he⟩ := mem_iUnion₂.mp (hs hm)
  exact (cell.inj he).1 ▸ hj

/-- A compact set meets finitely many columns, in a finite subset of each. -/
theorem anticompact : AnticompactSpace Space := by
  have : AnticompactSpace Ground := NowhereDenseRefinement.nodec.anticompact crowded
  constructor
  intro K hk
  have hf (i : ℝ) : (cell i '' (cell i ⁻¹' K)).Finite :=
    (AnticompactSpace.finite_of_isCompact _
      ((column_closedEmbedding i).isCompact_preimage hk)).image _
  refine ((finite_apices hk).union ((finite_columns hk).biUnion fun i _ ↦ hf i)).subset ?_
  rintro (⟨i, y⟩ | a) h
  · exact Or.inr (mem_iUnion₂.mpr ⟨i, ⟨y, h⟩, y, h, rfl⟩)
  exact Or.inl ⟨h, mem_range_self _⟩

end TopologyByExample.RefinedRationalColumns
