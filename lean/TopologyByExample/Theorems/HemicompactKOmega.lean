/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Separation.CompletelyRegular
public import Mathlib.Topology.Sequences
public import TopologyByExample.Theorems.CompactTests
public import TopologyByExample.Theorems.PointGames
import all TopologyByExample.Theorems.PointGames
public import TopologyByExample.Theorems.ClosedRetracts

/-!
# Hemicompact spaces and compact neighbourhoods; sequential strongly KC spaces

A hemicompact space in which a point has a "countable outer base" at a compact set containing it
(for instance in a Čech-complete space, or when the neighbourhood player wins Gruenhage's
game at the point) has a compact neighbourhood of that point. Hausdorff sequential spaces, and
proximal `T₀` spaces, are strongly KC.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Topology Set Filter TopologicalSpace Function

namespace TopologyByExample.SatA

universe u

variable {X : Type u} [TopologicalSpace X]

/-- In a hemicompact space, a compact set with a decreasing sequence of open neighbourhoods which is
outer-cofinal gives each of its points a compact neighbourhood. -/
theorem exists_compact_nhds_of_outer_base [h : CompactTests.Hemicompact X] {x : X} {C : Set X}
    (hC : IsCompact C) (hxC : x ∈ C) {W : ℕ → Set X} (hWo : ∀ n, IsOpen (W n))
    (hWa : Antitone W) (hWC : ∀ n, C ⊆ W n)
    (hbase : ∀ U : Set X, IsOpen U → C ⊆ U → ∃ n, W n ⊆ U) :
    ∃ K : Set X, IsCompact K ∧ K ∈ 𝓝 x := by
  obtain ⟨K, hk, hc⟩ := h.out
  by_contra! hn
  have hex (n : ℕ) : ∃ y ∈ W n, y ∉ K n := by
    by_contra! h'
    exact hn (K n) (hk n) (mem_of_superset ((hWo n).mem_nhds (hWC n hxC)) h')
  choose y hy hy' using hex
  have hS : IsCompact (C ∪ range y) := by
    classical
    refine isCompact_of_finite_subcover fun {ι} U hU hcov ↦ ?_
    obtain ⟨t, ht⟩ := hC.elim_finite_subcover U hU (subset_union_left.trans hcov)
    obtain ⟨m, hm⟩ := hbase (⋃ i ∈ t, U i) (isOpen_biUnion fun i _ ↦ hU i) ht
    have hF : IsCompact (y '' Iio m) := ((finite_Iio m).image y).isCompact
    obtain ⟨t', ht'⟩ := hF.elim_finite_subcover U hU
      ((image_subset_range _ _).trans (subset_union_right.trans hcov))
    refine ⟨t ∪ t', ?_⟩
    rw [Finset.set_biUnion_union]
    rintro z (hz | ⟨n, rfl⟩)
    · exact Or.inl (ht hz)
    · rcases lt_or_ge n m with hnm | hnm
      · exact Or.inr (ht' (mem_image_of_mem y hnm))
      · exact Or.inl (hm (hWa hnm (hy n)))
  obtain ⟨n, hn⟩ := hc _ hS
  exact hy' n (hn (.inr (mem_range_self n)))

/-- In a compact Hausdorff space, a `Gδ` subspace has an outer base at some compact set about each
of its points. -/
theorem exists_outer_base_of_isGδ {Y : Type*} [TopologicalSpace Y] [CompactSpace Y] [T2Space Y]
    {e : X → Y} (he : IsEmbedding e) (hg : IsGδ (range e)) (x : X) :
    ∃ (C : Set X) (W : ℕ → Set X), IsCompact C ∧ x ∈ C ∧ (∀ n, IsOpen (W n)) ∧ Antitone W ∧
      (∀ n, C ⊆ W n) ∧ ∀ U : Set X, IsOpen U → C ⊆ U → ∃ n, W n ⊆ U := by
  obtain ⟨G, hGo, hGeq⟩ := isGδ_iff_eq_iInter_nat.mp hg
  have hGx (n : ℕ) : e x ∈ G n := by
    have : e x ∈ range e := mem_range_self x
    rw [hGeq] at this
    exact mem_iInter.mp this n
  have step (S : Set Y) (hS : IsOpen S) (hx : e x ∈ S) :
      ∃ V : Set Y, IsOpen V ∧ e x ∈ V ∧ closure V ⊆ S := by
    obtain ⟨t, ht, htc, hts⟩ := exists_mem_nhds_isClosed_subset (hS.mem_nhds hx)
    exact ⟨interior t, isOpen_interior, mem_interior_iff_mem_nhds.mpr ht,
      (closure_minimal interior_subset htc).trans hts⟩
  let P : Set Y → Prop := fun V ↦ IsOpen V ∧ e x ∈ V
  have step' (n : ℕ) (V : {V : Set Y // P V}) :
      ∃ V' : {V : Set Y // P V}, closure V'.val ⊆ V.val ∩ G (n + 1) := by
    obtain ⟨V', h1, h2, h3⟩ :=
      step (V.val ∩ G (n + 1)) (V.property.1.inter (hGo _)) ⟨V.property.2, hGx _⟩
    exact ⟨⟨V', h1, h2⟩, h3⟩
  choose f hf using step'
  obtain ⟨V0, h0, h0x, h0c⟩ := step (G 0) (hGo 0) (hGx 0)
  let V : ℕ → {V : Set Y // P V} := fun n ↦ Nat.rec ⟨V0, h0, h0x⟩ (fun k v ↦ f k v) n
  have hVsucc (n : ℕ) : V (n + 1) = f n (V n) := rfl
  have hVG (n : ℕ) : closure (V n).val ⊆ G n := by
    cases n with
    | zero => exact h0c
    | succ k => rw [hVsucc]; exact (hf k (V k)).trans inter_subset_right
  have hVs (n : ℕ) : closure (V (n + 1)).val ⊆ (V n).val := by
    rw [hVsucc]; exact (hf n (V n)).trans inter_subset_left
  have hVa : Antitone fun n ↦ (V n).val := by
    refine antitone_nat_of_succ_le fun n ↦ ?_
    exact subset_closure.trans (hVs n)
  have hca : Antitone fun n ↦ closure (V n).val := fun a b hab ↦ closure_mono (hVa hab)
  let C : Set Y := ⋂ n, closure (V n).val
  have hCc : IsCompact C := (isClosed_iInter fun _ ↦ isClosed_closure).isCompact
  have hCr : C ⊆ range e := by
    rw [hGeq]; exact fun z hz ↦ mem_iInter.mpr fun n ↦ hVG n (mem_iInter.mp hz n)
  have hCV (n : ℕ) : C ⊆ (V n).val := fun z hz ↦ hVs n (mem_iInter.mp hz (n + 1))
  refine ⟨e ⁻¹' C, fun n ↦ e ⁻¹' (V n).val, ?_, ?_, fun n ↦ (V n).property.1.preimage he.continuous,
    fun a b hab ↦ preimage_mono (hVa hab), fun n z hz ↦ hCV n hz, ?_⟩
  · rw [he.isCompact_iff, image_preimage_eq_of_subset hCr]; exact hCc
  · exact mem_iInter.mpr fun n ↦ subset_closure (V n).property.2
  · intro U hU hCU
    obtain ⟨O, hO, rfl⟩ := he.isInducing.isOpen_iff.mp hU
    have hCO : C ⊆ O := by
      intro z hz
      obtain ⟨w, rfl⟩ := hCr hz
      exact hCU (show w ∈ e ⁻¹' C from hz)
    obtain ⟨n, hn⟩ := isCompact_univ.elim_directed_cover (fun n ↦ (closure (V n).val)ᶜ ∪ O)
      (fun n ↦ isClosed_closure.isOpen_compl.union hO)
      (fun z _ ↦ by
        by_cases hz : z ∈ C
        · exact mem_iUnion.mpr ⟨0, Or.inr (hCO hz)⟩
        · obtain ⟨n, hn⟩ : ∃ n, z ∉ closure (V n).val := by simpa [C, mem_iInter] using hz
          exact mem_iUnion.mpr ⟨n, Or.inl hn⟩)
      (Monotone.directed_le fun a b hab ↦
        union_subset_union_left _ (compl_subset_compl.mpr (hca hab)))
    refine ⟨n, fun z hz ↦ ?_⟩
    rcases hn (mem_univ (e z)) with h | h
    · exact (h (subset_closure hz)).elim
    · exact h

/-- Čech-complete hemicompact spaces are weakly locally compact. -/
theorem cech_hemicompact_weaklyLocallyCompact [h : CechCompleteSpace X]
    [CompactTests.Hemicompact X] : WeaklyLocallyCompactSpace X := by
  have := h.t35
  constructor
  intro x
  have he : IsDenseEmbedding (stoneCechUnit : X → StoneCech X) := isDenseEmbedding_stoneCechUnit
  obtain ⟨C, W, hC, hxC, hWo, hWa, hWC, hb⟩ :=
    exists_outer_base_of_isGδ he.isEmbedding (CechCompleteSpace.isGδ_range he) x
  exact exists_compact_nhds_of_outer_base hC hxC hWo hWa hWC hb

/-- A finite history determines a legal reply as long as each reply set is nonempty. -/
private theorem play {A : Type*} (U : (n : ℕ) → (Fin n → A) → Set A)
    (h : ∀ n t, (U n t).Nonempty) : ∃ s : ℕ → A, ∀ n, s n ∈ U n (past s n) := by
  choose f hf using h
  let F (n : ℕ) (a : ∀ i < n, A) := f n fun i ↦ a i i.isLt
  let s := Nat.lt_wfRel.wf.fix F
  have he (n) : s n = f n (past s n) := WellFounded.fix_eq _ _ _
  exact ⟨s, fun n ↦ by rw [he]; exact hf _ _⟩

/-- A hemicompact `W`-space is weakly locally compact. -/
theorem wSpace_hemicompact_weaklyLocallyCompact [h : WSpace X] [hh : CompactTests.Hemicompact X] :
    WeaklyLocallyCompactSpace X := by
  obtain ⟨K, hk, hc⟩ := hh.out
  constructor
  intro x
  obtain ⟨U, hu, hw⟩ := h.out x
  by_contra! hn
  obtain ⟨y, hy⟩ := play (fun n t ↦ U n t \ K n) fun n t ↦ by
    by_contra! h'
    exact hn (K n) (hk n) (mem_of_superset (hu n t) (sdiff_eq_empty.mp h'))
  have ht : Tendsto y atTop (𝓝 x) := hw y fun n ↦ (hy n).1
  obtain ⟨n, hn'⟩ := hc _ ht.isCompact_insert_range
  exact (hy n).2 (hn' (.inr (mem_range_self n)))

/-- In a Hausdorff sequential space, countably compact sets are closed. -/
theorem t2_sequential_stronglyKC [T2Space X] [SequentialSpace X] : StronglyKCSpace X := by
  constructor
  intro A hA
  apply IsSeqClosed.isClosed
  intro u z hu hz
  have : (map u atTop).NeBot := map_neBot
  obtain ⟨a, ha, hcl⟩ := hA (f := map u atTop) (by
    rw [le_principal_iff]; exact mem_map.mpr (Eventually.of_forall hu))
  have : a = z := by
    have : (𝓝 a ⊓ 𝓝 z).NeBot := hcl.neBot.mono (inf_le_inf_left _ hz)
    exact eq_of_nhds_neBot this
  exact this ▸ ha

/-- Proximal `T₀` spaces are strongly KC. -/
theorem proximal_t0_stronglyKC [ProximalSpace X] [T0Space X] : StronglyKCSpace X := by
  have : CompletelyRegularSpace X := ProximalSpace.completelyRegular
  have : WSpace X := ProximalSpace.wSpace
  have : FrechetUrysohnSpace X := WSpace.frechet
  exact t2_sequential_stronglyKC

end TopologyByExample.SatA
