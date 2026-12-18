/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CompactChainFanCover
public import TopologyByExample.Theorems.DomainTheoryProperties
public import TopologyByExample.Theorems.UniqueSequentialLimits

/-!
# Compact sets and sequences in the fan of chains

Each block embeds as a closed subset. Compact sets avoiding the tip
are bounded in height. These observations control intersections of
compact sets and the limits of sequences.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.CompactChainFan

open Fan

variable {B : Type*} [TopologicalSpace B] {e : Ends B}

instance [SequentialSpace B] : SequentialSpace (Fan e) := by
  constructor
  intro S hs
  refine closed_iff.mpr ⟨fun i n ↦ (hs.preimage (continuous_block e i n).seqContinuous).isClosed,
    fun ht i ↦ ?_⟩
  by_contra! he
  choose m hm x hx using he
  apply ht
  refine hs (x := fun n ↦ block e i (m n) (x n)) hx (tendsto_nhds.mpr fun U ho hu ↦ ?_)
  obtain ⟨N, hn⟩ := ho.2 hu i
  exact eventually_atTop.mpr ⟨N, fun n h ↦ hn _ (h.trans (hm n)) _⟩

variable [T1Space B]

theorem closedEmbedding_block (e : Ends B) (i n : ℕ) : IsClosedEmbedding (block e i n) := by
  refine .of_continuous_injective_isClosedMap (continuous_block e i n) (block_injective _ _ _)
    fun S hs ↦ closed_iff.mpr ⟨fun j m ↦ ?_, fun _ j ↦ ?_⟩
  · by_cases h : j = i ∧ m = n
    · obtain ⟨rfl, rfl⟩ := h
      rwa [preimage_image_eq _ (block_injective _ _ _)]
    refine (((finite_singleton e.R).insert e.L).subset ?_).isClosed
    rintro y ⟨x, _, he⟩
    by_cases hr : y = e.R
    · exact .inr hr
    rw [show block e j m y = pt j m ⟨y, hr⟩ from block_pt j m (e := e) ⟨y, hr⟩] at he
    unfold block at he
    split at he
    · exact .inl (congrArg Subtype.val (pt.inj he).2.2.symm)
    exact (h ⟨(pt.inj he).1.symm, (pt.inj he).2.1.symm⟩).elim
  refine ⟨n+2, ?_⟩
  rintro m hm y ⟨x, _, he⟩
  unfold block at he
  split at he <;> split at he <;> simp only [pt.injEq] at he <;> omega

private theorem bound {K : Set (Fan e)} (hk : IsCompact K) (ht : tip ∉ K) :
    ∃ N, ∀ i n, N ≤ n → ∀ x, block e i n x ∉ K := by
  let U := fun m : ℕ ↦ (insert tip (region e fun _ n ↦ m ≤ n))ᶜ
  have hu : Monotone U := by
    intro i j hij
    apply compl_subset_compl.mpr
    apply insert_subset_insert
    rintro (_ | ⟨k,n,x⟩) hx
    · exact (tip_not_region _ _ hx).elim
    rcases pt_region_cases hx with hn | ⟨_, l, he, hl⟩
    · exact pt_region (P := fun _ m ↦ i ≤ m) (hij.trans hn) x
    exact pt_region (P := fun _ m ↦ i ≤ m) (by omega) x
  have hc : K ⊆ ⋃ m, U m := by
    rintro (_ | ⟨i,n,x⟩) hx
    · exact (ht hx).elim
    refine mem_iUnion.mpr ⟨n+1, ?_⟩
    rintro (he | he)
    · cases he
    rcases pt_region_cases he with h | ⟨_, k, he, h⟩ <;> omega
  obtain ⟨N,hN⟩ := hk.elim_directed_cover U
    (fun _ ↦ (closed_tip_region _ _).isOpen_compl) hc hu.directed_le
  exact ⟨N, fun i n hn x hx ↦ hN hx (.inr (block_region (P := fun _ m ↦ N ≤ m) hn x))⟩

instance [KCSpace B] : KCSpace (Fan e) where
  isClosed_of_isCompact _ hk := by
    refine closed_iff.mpr ⟨fun i n ↦ KCSpace.isClosed_of_isCompact _
      ((closedEmbedding_block e i n).isCompact_preimage hk), fun h i ↦ ?_⟩
    obtain ⟨N, hN⟩ := bound hk h
    exact ⟨N, hN i⟩


private theorem sees_block (f : Ultrafilter (Fan e)) (i n : ℕ) (x : {x : B // x ≠ e.R})
    (h : f.toFilter ≤ 𝓝 (pt i n x)) :
    ∃ j m, range (block e j m) ∈ f := by
  let P := fun j m ↦ j = i ∧ (m = n ∨ m = n-1)
  have hx : pt i n x ∉ insert tip (region e fun j m ↦ ¬ P j m) := by
    rintro (he | he)
    · cases he
    rcases pt_region_cases he with he | ⟨_, k, he, hk⟩
    · exact he ⟨rfl, .inl rfl⟩
    exact hk ⟨rfl, .inr (by omega)⟩
  have hm : range (block e i n) ∪ range (block e i (n-1)) ∈ f := by
    refine mem_of_superset (h ((closed_tip_region e fun j m ↦ ¬ P j m).isOpen_compl.mem_nhds hx))
      ?_
    rintro (_ | ⟨j,m,y⟩) hy
    · exact (hy (mem_insert _ _)).elim
    have hp : P j m := by_contra fun hn ↦ hy (.inr (pt_region hn y))
    rcases hp with ⟨rfl,rfl | rfl⟩
    · exact .inl ⟨y.val, block_pt _ _ _⟩
    exact .inr ⟨y.val, block_pt _ _ _⟩
  rcases Ultrafilter.union_mem_iff.mp hm with hm | hm <;> exact ⟨_, _, hm⟩

instance [CoherentSpace B] : CoherentSpace (Fan e) where
  isCompact_inter K L hk _ hl _ := by
    refine isCompact_iff_ultrafilter_le_nhds.mpr fun f hf ↦ ?_
    obtain ⟨x, hx, hfx⟩ :=
      hk.ultrafilter_le_nhds f (hf.trans (principal_mono.mpr inter_subset_left))
    obtain ⟨y, hy, hfy⟩ :=
      hl.ultrafilter_le_nhds f (hf.trans (principal_mono.mpr inter_subset_right))
    by_cases h : x = y
    · exact ⟨x, ⟨hx, h.symm ▸ hy⟩, hfx⟩
    have hr : ∃ i n, range (block e i n) ∈ f := by
      cases x with
      | pt i n z => exact sees_block f i n z hfx
      | tip =>
        cases y with
        | pt i n z => exact sees_block f i n z hfy
        | tip => exact (h rfl).elim
    obtain ⟨i,n,hi⟩ := hr
    have sat (A : Set B) : IsSaturated A :=
      isSaturated_iff_forall_specLE.mpr fun a ha b hab ↦ by
        have : a = b := by simpa [SpecLE] using hab
        exact this ▸ ha
    have he := closedEmbedding_block e i n
    have hc := CoherentSpace.isCompact_inter _ _ (he.isCompact_preimage hk) (sat _)
      (he.isCompact_preimage hl) (sat _)
    rw [← preimage_inter] at hc
    have him := hc.image he.continuous
    rw [image_preimage_eq_inter_range] at him
    obtain ⟨z,hz,hfz⟩ := him.ultrafilter_le_nhds f
      (le_principal_iff.mpr (inter_mem (le_principal_iff.mp hf) hi))
    exact ⟨z, hz.1, hfz⟩

end TopologyByExample.CompactChainFan
