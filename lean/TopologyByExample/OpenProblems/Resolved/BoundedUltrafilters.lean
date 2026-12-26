/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard04
import TopologyByExample.OpenProblems.Resolved.FreeHomogeneousTransfers
import TopologyByExample.OpenProblems.Resolved.Coarsening
import TopologyByExample.Spaces.OmegaOne
import TopologyByExample.Theorems.TinyBundle012
import Mathlib.Topology.Compactification.StoneCech

/-!
# A homogeneous sequentially discrete space that is not well-filtered

Let `Z` be the set of all ultrafilters on the set of countable ordinals that contain a bounded set.
The closed sets of the space `A` are `Z` and the sets of ultrafilters that are closed in the
topology of the Stone–Čech compactification and have a common bounded member. Two ultrafilters from
a sequence without constant subsequence are separated by disjoint sets of ordinals, so no sequence
converges unless it is eventually constant. The sets of all members of `Z` that do not contain a
given initial segment are compact in `A`, they are not empty, and their intersection is empty. The
free homogeneous extension of `A` has the same properties.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

noncomputable section

open Set Filter Topology

namespace TopologyByExample.OpenProblems.Resolved.FreeHomogeneous

open FrontierMined Coarsening

/-- The ultrafilters with a bounded member. -/
private abbrev Z : Type := {u : Ultrafilter OmegaOne // ∃ α, Iio α ∈ u}

private theorem isClopen_mem (S : Set OmegaOne) : IsClopen {z : Z | S ∈ z.val} :=
  ⟨(ultrafilter_isClosed_basic S).preimage continuous_subtypeVal,
    (ultrafilter_isOpen_basic S).preimage continuous_subtypeVal⟩

private def point (α : OmegaOne) : Z :=
  ⟨pure α, Order.succ α, Order.lt_succ α⟩

private theorem mem_point {α : OmegaOne} {S : Set OmegaOne} : S ∈ (point α).val ↔ α ∈ S := Iff.rfl

private def ideal : ClosedIdeal Z where
  Mem F := IsClosed F ∧ ∃ α, ∀ z ∈ F, Iio α ∈ z.val
  isClosed h := h.1
  empty := ⟨isClosed_empty, ⊥, fun _ h ↦ absurd h (notMem_empty _)⟩
  union := by
    rintro F G ⟨hF, α, hα⟩ ⟨hG, β, hβ⟩
    refine ⟨hF.union hG, max α β, fun z hz ↦ ?_⟩
    rcases hz with hz | hz
    · exact mem_of_superset (hα z hz) (Iio_subset_Iio (le_max_left _ _))
    · exact mem_of_superset (hβ z hz) (Iio_subset_Iio (le_max_right _ _))
  mono := fun ⟨_, α, hα⟩ hG hGF ↦ ⟨hG, α, fun z hz ↦ hα z (hGF hz)⟩
  singleton z := ⟨isClosed_singleton, z.property.imp fun α hα _ h ↦ h ▸ hα⟩
  not_univ := fun ⟨_, α, hα⟩ ↦ lt_irrefl α (mem_point.mp (hα (point α) trivial))

/-- A bounded set of ordinals that is not a member of `z` gives a neighbourhood of `z`. -/
private theorem eventually_notMem {z : ℕ → Coarse ideal} {x : Coarse ideal}
    (hz : Tendsto z atTop (𝓝 x)) {E : Set OmegaOne} (hE : E ∉ x.val.val) :
    ∀ᶠ n in atTop, E ∉ (z n).val.val := by
  choose α hα using fun n ↦ (z n).val.property
  obtain ⟨β, hβ⟩ := OmegaOne.bddAbove_of_countable (countable_range α)
  have hβ' (n : ℕ) : Iio β ∈ (z n).val.val :=
    mem_of_superset (hα n) (Iio_subset_Iio (hβ (mem_range_self n)))
  have h1 : IsClosed {y : Coarse ideal | E ∩ Iio β ∈ y.val.val} :=
    isClosed_of_mem ⟨(isClopen_mem _).1, β, fun _ hy ↦ mem_of_superset hy inter_subset_right⟩
  have h2 : {y : Coarse ideal | E ∩ Iio β ∈ y.val.val}ᶜ ∈ 𝓝 x :=
    h1.isOpen_compl.mem_nhds fun h ↦ hE (mem_of_superset h inter_subset_left)
  exact (hz.eventually h2).mono fun n hn h ↦ hn (inter_mem h (hβ' n))

private instance : SequentiallyDiscreteSpace (Coarse ideal) := by
  refine ⟨fun z x hz ↦ ?_⟩
  by_contra hne
  obtain ⟨f, hf, hfr⟩ := exists_seq_of_forall_finset_exists
    (fun p : ℕ × Set OmegaOne ↦ p.2 ∈ (z p.1).val.val ∧ p.2 ∉ x.val.val)
    (fun p q ↦ p.1 < q.1 ∧ Disjoint p.2 q.2) fun s hs ↦ by
      have h1 : ∀ᶠ n in atTop, ∀ p ∈ s, p.1 < n ∧ p.2 ∉ (z n).val.val :=
        (Filter.eventually_all_finset s).mpr fun p hp ↦
          (eventually_gt_atTop p.1).and (eventually_notMem hz (hs p hp).2)
      obtain ⟨n, hn, h2⟩ := (Filter.not_eventually.mp hne).and_eventually h1 |>.exists
      obtain ⟨E, hE, hEx⟩ : ∃ E, E ∈ (z n).val.val ∧ E ∉ x.val.val := by
        by_contra! h
        refine hn (congrArg Coarse.mk (Subtype.ext (Ultrafilter.eq_of_le ?_).symm))
        exact fun E hE ↦ h E hE
      refine ⟨(n, E ∩ ⋂ p ∈ s, p.2ᶜ), ⟨inter_mem hE ((biInter_finset_mem s).mpr fun p hp ↦
        Ultrafilter.compl_mem_iff_notMem.mpr (h2 p hp).2),
        fun h ↦ hEx (mem_of_superset h inter_subset_left)⟩, fun p hp ↦ ⟨(h2 p hp).1, ?_⟩⟩
      exact disjoint_left.mpr fun a ha h ↦ mem_iInter₂.mp h.2 p hp ha
  have hmono : StrictMono fun n ↦ (f n).1 := fun m n h ↦ (hfr m n h).1
  have key (φ : ℕ → ℕ) (hφ : StrictMono φ) : (⋃ k, (f (φ k)).2) ∈ x.val.val := by
    by_contra h
    obtain ⟨n, hn⟩ := ((hmono.comp hφ).tendsto_atTop.eventually (eventually_notMem hz h)).exists
    exact hn (mem_of_superset (hf (φ n)).1 (subset_iUnion (fun k ↦ (f (φ k)).2) n))
  have h1 := inter_mem (key (fun k ↦ 2 * k) fun a b h ↦ by change 2 * a < 2 * b; omega)
    (key (fun k ↦ 2 * k + 1) fun a b h ↦ by change 2 * a + 1 < 2 * b + 1; omega)
  obtain ⟨a, ha, hb⟩ := Ultrafilter.nonempty_of_mem h1
  obtain ⟨k, hk⟩ := mem_iUnion.mp ha
  obtain ⟨m, hm⟩ := mem_iUnion.mp hb
  rcases lt_or_gt_of_ne (show 2 * k ≠ 2 * m + 1 by omega) with h | h
  · exact disjoint_left.mp (hfr _ _ h).2 hk hm
  · exact disjoint_left.mp (hfr _ _ h).2 hm hk

/-- The members of `Z` that do not contain a given initial segment. -/
private def tail (α : OmegaOne) : Set (Coarse ideal) := {z | Iio α ∉ z.val.val}

private theorem tail_nonempty (α : OmegaOne) : (tail α).Nonempty :=
  ⟨⟨point α⟩, fun h ↦ lt_irrefl α (mem_point.mp h)⟩

private theorem isCompact_tail (α : OmegaOne) : IsCompact (tail α) := by
  refine isCompact_iff_ultrafilter_le_nhds.mpr fun F hF ↦ ?_
  have hF' : tail α ∈ F := le_principal_iff.mp hF
  by_cases h : ∃ β, {z : Coarse ideal | Iio β ∈ z.val.val} ∈ F
  · obtain ⟨β, hβ⟩ := h
    let v : Coarse ideal → Ultrafilter OmegaOne := fun z ↦ z.val.val
    obtain ⟨w, -, hw⟩ := isCompact_univ.ultrafilter_le_nhds (F.map v)
      (le_principal_iff.mpr univ_mem)
    have hw' : Tendsto v F (𝓝 w) := hw
    have h1 : Iio β ∈ w :=
      (ultrafilter_isClosed_basic (Iio β)).mem_of_tendsto hw' hβ
    have h2 : (Iio α)ᶜ ∈ w := by
      refine (ultrafilter_isClosed_basic (Iio α)ᶜ).mem_of_tendsto hw' ?_
      exact mem_of_superset hF' fun z hz ↦ Ultrafilter.compl_mem_iff_notMem.mpr hz
    let y : Z := ⟨w, β, h1⟩
    refine ⟨⟨y⟩, Ultrafilter.compl_mem_iff_notMem.mp h2, ?_⟩
    have h3 : Tendsto (fun z : Coarse ideal ↦ z.val) F (𝓝 y) := tendsto_subtype_rng.mpr hw'
    exact (continuous_mk.tendsto y).comp h3
  · push Not at h
    obtain ⟨x, hx⟩ := tail_nonempty α
    refine ⟨x, hx, fun U hU ↦ ?_⟩
    obtain ⟨V, hVU, hV, hxV⟩ := mem_nhds_iff.mp hU
    obtain ⟨-, β, hβ⟩ := (Coarsening.isOpen_iff.mp hV).resolve_left (nonempty_of_mem hxV).ne_empty
    refine mem_of_superset ?_ hVU
    by_contra hVF
    refine h β (mem_of_superset (Ultrafilter.compl_mem_iff_notMem.mpr hVF) fun z hz ↦ ?_)
    exact hβ z.val hz

/-- There is a homogeneous space in which all convergent sequences are eventually constant and that
is not well-filtered. -/
public theorem op8746 : Curated100Frontier8746 := by
  refine ⟨Point (Coarse ideal), inferInstance, inferInstance, sequentiallyDiscreteSpace,
    fun h ↦ ?_⟩
  let j := pt (rootBlock (⟨point ⊥⟩ : Coarse ideal))
  have hj : IsClosedEmbedding j := isClosedEmbedding_pt _
  have h1 : ∃ K ∈ range (fun α ↦ j '' tail α), K ⊆ ∅ := by
    refine h.exists_subset_of_sInter_subset _ (range_nonempty _) ?_ ?_ ∅ isOpen_empty ?_
    · rintro _ ⟨α, rfl⟩ _ ⟨β, rfl⟩
      refine ⟨_, ⟨max α β, rfl⟩, image_mono fun z hz h ↦ hz ?_, image_mono fun z hz h ↦ hz ?_⟩
      · exact mem_of_superset h (Iio_subset_Iio (le_max_left _ _))
      · exact mem_of_superset h (Iio_subset_Iio (le_max_right _ _))
    · rintro _ ⟨α, rfl⟩
      exact ⟨(isCompact_tail α).image hj.continuous,
        SpaceProperties.CofinitePowerCoherent.isSaturated_of_t1 _⟩
    · intro y hy
      obtain ⟨z, -, rfl⟩ := mem_sInter.mp hy _ ⟨⊥, rfl⟩
      obtain ⟨α, hα⟩ := z.val.property
      obtain ⟨z', hz', hzz⟩ := mem_sInter.mp hy _ ⟨α, rfl⟩
      exact hz' (hj.injective hzz ▸ hα)
  obtain ⟨_, ⟨α, rfl⟩, hα⟩ := h1
  obtain ⟨x, hx⟩ := tail_nonempty α
  exact hα (mem_image_of_mem j hx)

end TopologyByExample.OpenProblems.Resolved.FreeHomogeneous
