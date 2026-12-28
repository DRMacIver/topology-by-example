/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.BetaNatAndUltrafilters
import TopologyByExample.OpenProblems.Resolved.Helpers.GeneralLayer005
import TopologyByExample.Theorems.LeafBundle033
import Mathlib.Analysis.PSeries
import Mathlib.MeasureTheory.Measure.Regular
import Mathlib.MeasureTheory.Measure.Sum
import Mathlib.MeasureTheory.Measure.Dirac.Basic

/-!
# A nowhere dense P-set copy of ℕ* under CH

Ultrafilters avoiding the summable ideal form a nowhere dense P-set.
The divergence of the harmonic series lets us find infinitely many
disjoint positive pseudointersections of any centered sequence of
positive sets. This gives the relative Gδ interior condition, so under
CH Parovičenko's theorem identifies the P-set with the whole remainder.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

open Set Topology TopologicalSpace Filter MeasureTheory
open scoped Cardinal ENNReal

namespace TopologyByExample.OpenProblems.Resolved.SummableRemainder

open StoneCechRemainder ClopenPatterns Solutions.TbeOp2653

private noncomputable def m : Measure ℕ :=
  Measure.sum (fun n : ℕ ↦ ENNReal.ofReal (n : ℝ)⁻¹ • Measure.dirac n)

private theorem atom (n : ℕ) : m {n} = ENNReal.ofReal (n : ℝ)⁻¹ := by
  rw [m, Measure.sum_apply_of_countable]
  rw [tsum_eq_single n]
  · simp
  intro j hj
  simp [hj]

private theorem total : m univ = ∞ := by
  rw [m, Measure.sum_apply_of_countable]
  by_contra h
  apply Real.not_summable_natCast_inv
  simpa using ENNReal.summable_toReal h

private instance : IsLocallyFiniteMeasure m :=
  ⟨fun n ↦ ⟨{n}, (isOpen_discrete _).mem_nhds rfl, by rw [atom]; exact ENNReal.ofReal_lt_top⟩⟩

private theorem thin {A : Set ℕ} (ha : A.Infinite) :
    ∃ B ⊆ A, B.Infinite ∧ m B < ∞ := by
  obtain ⟨r, hr, hs⟩ := ENNReal.exists_pos_sum_of_countable' ENNReal.top_ne_zero ℕ
  have ht : Tendsto (fun n : ℕ ↦ m {n}) atTop (𝓝 0) := by
    simp_rw [atom]
    simpa [Function.comp_def] using (ENNReal.continuous_ofReal.tendsto 0).comp
      (tendsto_inv_atTop_nhds_zero_nat (𝕜 := ℝ))
  have h (i : ℕ) : ∃ n ∈ A, i < n ∧ m {n} < r i := by
    obtain ⟨k, hk⟩ := eventually_atTop.1 (ht.eventually (gt_mem_nhds (hr i)))
    obtain ⟨n, hn, hn'⟩ := ha.exists_gt (max k i)
    exact ⟨n, hn, (le_max_right _ _).trans_lt hn',
      hk n ((le_max_left _ _).trans hn'.le)⟩
  choose f hf hg hb using h
  refine ⟨range f, range_subset_iff.mpr hf,
    infinite_of_forall_exists_gt fun i ↦ ⟨_, mem_range_self i, hg i⟩, ?_⟩
  rw [← iUnion_singleton_eq_range]
  exact ((measure_iUnion_le _).trans (tsum_le_tsum fun i ↦ (hb i).le)).trans_lt hs

private theorem upper (A : ℕ → Set ℕ) (ha : ∀ n, m (A n) < ∞) :
    ∃ B : Set ℕ, m B < ∞ ∧ ∀ n, (A n \ B).Finite := by
  obtain ⟨r, hr, hs⟩ := ENNReal.exists_pos_sum_of_countable' ENNReal.top_ne_zero ℕ
  choose K _ hk h using fun n ↦ (Set.to_countable (A n)).measurableSet.exists_isCompact_sdiff_lt
    (ha n).ne (hr n).ne'
  refine ⟨⋃ n, A n \ K n, ((measure_iUnion_le _).trans
    (tsum_le_tsum fun n ↦ (h n).le)).trans_lt hs, ?_⟩
  intro n
  apply (hk n).finite_of_discrete.subset
  intro x hx
  by_contra h
  exact hx.2 (mem_iUnion.mpr ⟨n, hx.1, h⟩)

private def F : Set StoneCechRemainder :=
  {p | ∀ A ∈ p.val, m A = ∞}

private theorem meets {A : Set ℕ} (ha : m A = ∞) : (F ∩ basicSet A).Nonempty := by
  let L : Filter ℕ := {
    sets := {B | m (A \ B) < ∞}
    univ_sets := by simp
    sets_of_superset := fun h h' ↦ (measure_mono (sdiff_subset_sdiff_right h')).trans_lt h
    inter_sets := by
      intro B C hb hc
      change m (A \ (B ∩ C)) < ∞
      rw [sdiff_inter]
      exact (measure_union_le _ _).trans_lt (ENNReal.add_lt_top.mpr ⟨hb, hc⟩) }
  have : NeBot L := by
    rw [neBot_iff, ne_eq, ← empty_mem_iff_bot]
    change ¬ m (A \ ∅) < ∞
    simp [ha]
  let u := Ultrafilter.of L
  have hu : (u : Filter ℕ) ≤ L := Ultrafilter.of_le _
  have hm (B : Set ℕ) (hb : B ∈ u) : m B = ∞ := by
    by_contra h
    have hmem : Bᶜ ∈ L := by
      change m (A \ Bᶜ) < ∞
      exact (measure_mono (show A \ Bᶜ ⊆ B from fun _ hx ↦ not_not.mp hx.2)).trans_lt
        (lt_top_iff_ne_top.mpr h)
    exact Ultrafilter.compl_mem_iff_notMem.mp (hu hmem) hb
  have hfree : u ∉ range pure := by
    rintro ⟨n, h⟩
    have e := hm {n} (by rw [← h]; simp)
    rw [atom] at e
    exact ENNReal.ofReal_ne_top e
  refine ⟨⟨u, hfree⟩, hm, hu ?_⟩
  change m (A \ A) < ∞
  simp

private theorem closed : IsClosed F := by
  rw [← isOpen_compl_iff]
  apply isOpen_iff_forall_mem_open.mpr
  intro p hp
  obtain ⟨A, ha, h⟩ := not_forall₂.mp hp
  exact ⟨basicSet A, fun q hq h' ↦ h (h' A hq), (isClopen_basicSet _).isOpen, ha⟩

private theorem nowhere : IsNowhereDense F := by
  rw [closed.isNowhereDense_iff]
  apply eq_empty_iff_forall_notMem.mpr
  intro p hp
  obtain ⟨_, ⟨A, rfl⟩, ha, hs⟩ := isTopologicalBasis_basic.exists_subset_of_mem_open hp
    isOpen_interior
  obtain ⟨B, hb, hi, hf⟩ := thin ((basicSet_nonempty_iff A).mp ⟨p, ha⟩)
  obtain ⟨q, hq⟩ := basic_nonempty_of_infinite hi
  have hqa : q ∈ basicSet A := mem_of_superset hq hb
  exact hf.ne (interior_subset (hs hqa) B hq)

private theorem pneighborhood (U : ℕ → Set StoneCechRemainder)
    (hu : ∀ n, IsOpen (U n) ∧ F ⊆ U n) :
    ∃ W : Set StoneCechRemainder, IsOpen W ∧ F ⊆ W ∧ ∀ n, W ⊆ U n := by
  have h (n : ℕ) : ∃ A : Set ℕ, m A < ∞ ∧ (basicSet A)ᶜ ⊆ U n := by
    obtain ⟨C, hfc, hcu⟩ := exists_clopen_between closed.isCompact (hu n).1 (hu n).2
    obtain ⟨A, ha⟩ := exists_basic_eq_of_isClopen C.isClopen.compl
    refine ⟨A, lt_top_iff_ne_top.mpr ?_, by simpa [ha]⟩
    intro hh
    obtain ⟨p, hp, hp'⟩ := meets hh
    rw [ha] at hp'
    exact hp' (hfc hp)
  choose A hm hs using h
  obtain ⟨B, hb, hab⟩ := upper A hm
  refine ⟨(basicSet B)ᶜ, (isClopen_basicSet _).compl.isOpen, ?_, ?_⟩
  · exact fun p hp h ↦ hb.ne (hp B h)
  exact fun n ↦ (compl_subset_compl.mpr ((basic_subset_iff _ _).mpr (hab n))).trans (hs n)

private theorem blocks (A : ℕ → Set ℕ) (ha : ∀ n, m (⋂ j ≤ n, A j) = ∞) :
    ∃ B : ℕ → Set ℕ, Pairwise (fun i j ↦ Disjoint (B i) (B j)) ∧
      ∀ i, m (B i) = ∞ ∧ ∀ j, (B i \ A j).Finite := by
  classical
  let T := {s : Set ℕ // s.Finite}
  have step (n : ℕ) (p : ∀ j < n, T) :
      ∃ s : T, n < m s.val ∧ s.val ⊆ ⋂ j ≤ n, A j ∧
        ∀ j (h : j < n), Disjoint s.val (p j h).val := by
    let C := ⋃ j : Iio n, (p j j.property).val
    let D := ⋂ j ≤ n, A j
    have hc : C.Finite := finite_iUnion (fun j ↦ (p j j.property).property)
    have htop : m (D \ C) = ∞ := by
      have he := measure_sdiff_add_inter (μ := m) D hc.measurableSet
      have hle : m (D ∩ C) < ∞ :=
        (measure_mono inter_subset_right).trans_lt hc.isCompact.measure_lt_top
      by_contra h
      exact (ENNReal.add_ne_top.mpr ⟨h, hle.ne⟩) (he.trans (ha n))
    have hi : ↑n < m (D \ C) := htop ▸ ENNReal.natCast_lt_top n
    obtain ⟨K, hk, hk', hh⟩ :=
      (Set.to_countable (D \ C)).measurableSet.exists_lt_isCompact hi
    exact ⟨⟨K, hk'.finite_of_discrete⟩, hh, hk.trans sdiff_subset,
      fun j hj ↦ disjoint_left.mpr fun _ h h' ↦ (hk h).2 (mem_iUnion.mpr ⟨⟨j, hj⟩, h'⟩)⟩
  choose g hg using step
  let f : ℕ → T := WellFoundedLT.fix g
  have hf (n : ℕ) : n < m (f n).val ∧ (f n).val ⊆ ⋂ j ≤ n, A j ∧
      ∀ j < n, Disjoint (f n).val (f j).val := by
    have he : f n = g n (fun j _ ↦ f j) := by
      conv_lhs => unfold f; rw [WellFoundedLT.fix_eq]
    rw [he]
    exact hg n _
  let B (i : ℕ) := ⋃ k, (f (Nat.pair i k)).val
  refine ⟨B, ?_, fun i ↦ ⟨?_, ?_⟩⟩
  · intro i j hij
    refine disjoint_iUnion_left.mpr fun k ↦ disjoint_iUnion_right.mpr fun l ↦ ?_
    have h : Nat.pair i k ≠ Nat.pair j l := fun h ↦ hij (Nat.pair_eq_pair.mp h).1
    rcases lt_or_gt_of_ne h with h | h
    · exact ((hf _).2.2 _ h).symm
    exact (hf _).2.2 _ h
  · by_contra h
    obtain ⟨n, hn⟩ := ENNReal.exists_nat_gt h
    have hle : (f (Nat.pair i n)).val ⊆ B i :=
      subset_iUnion (fun k ↦ (f (Nat.pair i k)).val) n
    exact hn.not_ge ((Nat.cast_le.mpr (Nat.right_le_pair i n)).trans
      ((hf _).1.le.trans (measure_mono hle)))
  intro j
  refine ((finite_Iio j).biUnion (fun k _ ↦ (f (Nat.pair i k)).property)).subset ?_
  rintro x ⟨hx, hn⟩
  obtain ⟨k, hk⟩ := mem_iUnion.mp hx
  have h : k < j := by
    by_contra! h
    exact hn (mem_iInter₂.mp ((hf _).2.1 hk) j (h.trans (Nat.right_le_pair i k)))
  exact mem_iUnion₂.mpr ⟨k, h, hk⟩

private theorem gdelta : InfiniteGdeltaInterior F := by
  intro S hs hn
  obtain ⟨p, hp⟩ := hn
  obtain ⟨U, hu, rfl⟩ := hs.eq_iInter_nat
  have h (n : ℕ) : ∃ A : Set ℕ, p.val ∈ basicSet A ∧
      (Subtype.val : F → StoneCechRemainder) ⁻¹' basicSet A ⊆ U n := by
    obtain ⟨W, hw, he⟩ := isOpen_induced_iff.mp (hu n)
    have hpw : p.val ∈ W := show p ∈ Subtype.val ⁻¹' W from he.symm ▸ mem_iInter.mp hp n
    obtain ⟨_, ⟨A, rfl⟩, ha, hs⟩ := isTopologicalBasis_basic.exists_subset_of_mem_open hpw hw
    exact ⟨A, ha, he ▸ preimage_mono hs⟩
  choose A ha hs using h
  have hi (n : ℕ) : m (⋂ j ≤ n, A j) = ∞ := by
    apply p.property
    exact (biInter_mem (finite_Iic n)).mpr (fun j _ ↦ ha j)
  obtain ⟨B, hd, hb⟩ := blocks A hi
  choose q hq hq' using fun i ↦ meets (hb i).1
  let f (i : ℕ) : F := ⟨q i, hq i⟩
  have hinj : Function.Injective f := by
    intro i j h
    by_contra hn
    have he : q i = q j := congrArg Subtype.val h
    have hf : (B i ∩ B j).Finite := by rw [(hd hn).inter_eq]; exact finite_empty
    apply disjoint_left.mp (disjoint_basic_of_finite_inter hf) (hq' i)
    rw [he]
    exact hq' j
  apply (infinite_range_of_injective hinj).mono
  rintro _ ⟨i, rfl⟩
  refine mem_interior_iff_mem_nhds.mpr ?_
  apply Filter.mem_of_superset
    (((isClopen_basicSet (B i)).isOpen.preimage continuous_subtypeVal).mem_nhds
      (show f i ∈ Subtype.val ⁻¹' basicSet (B i) from hq' i))
  exact fun _ h ↦ mem_iInter.mpr fun n ↦ hs n ((basic_subset_iff _ _).mpr ((hb i).2 n) h)

private theorem copy (hch : (𝔠 : Cardinal.{0}) = ℵ₁) :
    Nonempty (F ≃ₜ StoneCechRemainder) := by
  obtain ⟨p, hp, _⟩ := meets total
  have : Nonempty F := ⟨⟨p, hp⟩⟩
  have : CompactSpace F := isCompact_iff_compactSpace.mp closed.isCompact
  exact nonempty_homeomorph_of_ch hch (countableSeparation.closed closed) gdelta
    countableSeparation infiniteGdeltaInterior
    (weightAtMost_continuum.of_isInducing IsInducing.subtypeVal) weightAtMost_continuum

/-- TBE-OP-1736. The P-set property supplies a common neighborhood, hence continuum-OK. -/
public theorem of_ch (hch : (𝔠 : Cardinal.{0}) = ℵ₁) :
    BetaNatAndUltrafilters.NowhereDenseCopyBetaNatRemainderCOk := by
  obtain ⟨e⟩ := copy hch
  let r := remainderHomeomorph
  let g := r.trans e.symm
  let f := r.symm ∘ Subtype.val ∘ g
  have he : range f = r ⁻¹' F := by
    ext x
    constructor
    · rintro ⟨y, rfl⟩
      simp [f]
    intro hx
    let y : F := ⟨r x, hx⟩
    exact ⟨g.symm y, by simp [f, y]⟩
  refine ⟨f, r.symm.isEmbedding.comp (IsEmbedding.subtypeVal.comp g.isEmbedding), ?_, ?_⟩
  · rw [he, (closed.preimage r.continuous).isNowhereDense_iff, ← r.preimage_interior,
      closed.isNowhereDense_iff.mp nowhere, preimage_empty]
  intro U hu
  have hop (n : ℕ) : IsOpen (r.symm ⁻¹' U n) ∧ F ⊆ r.symm ⁻¹' U n := by
    refine ⟨(hu n).1.preimage r.symm.continuous, fun x hx ↦ (hu n).2 ?_⟩
    rw [he]
    simpa using hx
  obtain ⟨W, hw, hfw, hsub⟩ := pneighborhood _ hop
  refine ⟨Set ℕ, fun _ ↦ r ⁻¹' W, Cardinal.mk_set_nat,
    fun _ ↦ ⟨hw.preimage r.continuous, he ▸ preimage_mono hfw⟩, ?_⟩
  intro n s hs x hx
  obtain ⟨a, ha⟩ := Finset.card_pos.mp (by rw [hs]; exact Nat.succ_pos _)
  have hh : r x ∈ r.symm ⁻¹' U n := hsub n (mem_iInter₂.mp hx a ha)
  simpa using hh

end TopologyByExample.OpenProblems.Resolved.SummableRemainder
