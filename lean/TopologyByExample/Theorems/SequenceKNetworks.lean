/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.LocalCountability
import all TopologyByExample.Theorems.PatchingKNetworks
import TopologyByExample.Theorems.LeafBundle027
import Mathlib.Topology.Compactness.LocallyFinite

/-!
# Testing k-networks by sequences

If each compact set meets at most countably many members of a family,
the k-network condition can be tested on tails of convergent sequences.
This condition passes to rectangles in products without separation
assumptions on the factors.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample

universe u v

variable {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y]

/-- Each open neighbourhood of a limit contains a finite union of
k-network members covering a tail of the sequence. -/
theorem IsKNetwork.covers_tail {N : Set (Set X)} (hn : IsKNetwork N)
    {y : ℕ → X} {x : X} (ht : Tendsto y atTop (𝓝 x))
    {U : Set X} (hu : IsOpen U) (hx : x ∈ U) :
    ∃ F ⊆ N, F.Finite ∧ (∀ᶠ i in atTop, y i ∈ ⋃₀ F) ∧ ⋃₀ F ⊆ U := by
  obtain ⟨m, hm⟩ := eventually_atTop.mp (ht (hu.mem_nhds hx))
  obtain ⟨F, hf, hfin, hcov, hsub⟩ := hn _
    (ht.comp (tendsto_add_atTop_nat m)).isCompact_insert_range U hu
    (insert_subset hx (range_subset_iff.mpr fun n ↦ hm _ (Nat.le_add_left m n)))
  refine ⟨F, hf, hfin, ?_, hsub⟩
  filter_upwards [eventually_ge_atTop m] with n hn
  exact hcov (mem_insert_of_mem _ ⟨n - m, congrArg y (Nat.sub_add_cancel hn)⟩)

/-- When a compact set meets only countably many members, finite covers
of sequence tails suffice for the k-network property. -/
theorem isKNetwork_of_sequence_tails {N : Set (Set X)}
    (hc : ∀ K : Set X, IsCompact K → {s ∈ N | (s ∩ K).Nonempty}.Countable)
    (ht : ∀ (y : ℕ → X) (x : X) (U : Set X), Tendsto y atTop (𝓝 x) → IsOpen U → x ∈ U →
      ∃ F ⊆ N, F.Finite ∧ (∀ᶠ i in atTop, y i ∈ ⋃₀ F) ∧ ⋃₀ F ⊆ U) :
    IsKNetwork N := by
  intro K hk U ho hu
  let A := {s ∈ N | (s ∩ K).Nonempty}
  have ha : A.Countable := hc K hk
  have : CountableNetwork K := by
    refine ⟨_, ha.image (Set.preimage (Subtype.val : K → X)), ?_⟩
    intro x V hv hx
    obtain ⟨W, hw, rfl⟩ := isOpen_induced_iff.mp hv
    obtain ⟨F, hf, _, hlim, hs⟩ := ht (fun _ ↦ x.val) x.val W tendsto_const_nhds hw hx
    obtain ⟨_, h⟩ := hlim.exists
    obtain ⟨b, hb, hxb⟩ := mem_sUnion.mp h
    have hbA : b ∈ A := ⟨hf hb, x.val, hxb, x.property⟩
    exact ⟨_, mem_image_of_mem _ hbA, hxb, preimage_mono ((subset_sUnion_of_mem hb).trans hs)⟩
  have : CompactSpace K := isCompact_iff_compactSpace.mp hk
  have : HereditarilyLindelofSpace K := CountableNetwork.hereditarilyLindelof
  have hseq : IsSeqCompact K := isSeqCompact_iff_seqCompactSpace.mpr SequenceLimits.compactHL
  suffices ∃ F ⊆ A, F.Finite ∧ K ⊆ ⋃₀ F ∧ ⋃₀ F ⊆ U by
    obtain ⟨F, hf, hr⟩ := this
    exact ⟨F, fun _ h ↦ (hf h).1, hr⟩
  apply finite_cover_of_tails hseq ha
  intro y x hy hx hlim
  obtain ⟨F, hf, hfin, ht', hs⟩ := ht y x U hlim ho (hu hx)
  refine ⟨F ∩ A, inter_subset_right, hfin.inter_of_left _, ?_,
    (sUnion_mono inter_subset_left).trans hs⟩
  filter_upwards [ht'] with n hn
  obtain ⟨b, hb, hyb⟩ := mem_sUnion.mp hn
  exact mem_sUnion.mpr ⟨b, ⟨hb, hf hb, y n, hyb, hy n⟩, hyb⟩

/-- Compact sets meet only countably many members of a σ-locally finite family. -/
theorem countable_hits_of_layers {N : ℕ → Set (Set X)}
    (hl : ∀ n, LocallyFinite (fun b : N n ↦ b.val)) (K : Set X) (hk : IsCompact K) :
    {s ∈ ⋃ n, N n | (s ∩ K).Nonempty}.Countable := by
  refine (countable_iUnion fun n ↦
    ((hl n).finite_nonempty_inter_compact hk).countable.image Subtype.val).mono ?_
  rintro s ⟨hs, h⟩
  obtain ⟨n, hn⟩ := mem_iUnion.mp hs
  exact mem_iUnion.mpr ⟨n, ⟨s, hn⟩, h, rfl⟩

/-- Rectangles from two k-networks suffice whenever the resulting family
meets each compact set in only countably many members. -/
theorem IsKNetwork.of_rectangles_of_countable_hits {B : Set (Set X)} {C : Set (Set Y)}
    {D : Set (Set (X × Y))} (hb : IsKNetwork B) (hc : IsKNetwork C)
    (hd : ∀ b ∈ B, ∀ c ∈ C, b ×ˢ c ∈ D)
    (hm : ∀ K : Set (X × Y), IsCompact K → {s ∈ D | (s ∩ K).Nonempty}.Countable) :
    IsKNetwork D := by
  apply isKNetwork_of_sequence_tails hm
  rintro z ⟨x, y⟩ U ht ho hu
  obtain ⟨V, W, hv, hw, hx, hy, hs⟩ := isOpen_prod_iff.mp ho x y hu
  obtain ⟨F, hf, hfin, htF, hV⟩ := hb.covers_tail
    (continuous_fst.continuousAt.tendsto.comp ht) hv hx
  obtain ⟨G, hg, hgin, htG, hW⟩ := hc.covers_tail
    (continuous_snd.continuousAt.tendsto.comp ht) hw hy
  refine ⟨image2 Set.prod F G, ?_, hfin.image2 _ hgin, ?_, ?_⟩
  · rintro _ ⟨b, hf', c, hg', rfl⟩
    exact hd b (hf hf') c (hg hg')
  · filter_upwards [htF, htG] with n hn hn'
    obtain ⟨b, hb', hzb⟩ := mem_sUnion.mp hn
    obtain ⟨c, hc', hzc⟩ := mem_sUnion.mp hn'
    exact mem_sUnion.mpr ⟨_, mem_image2_of_mem hb' hc', hzb, hzc⟩
  apply sUnion_subset
  rintro _ ⟨b, hb', c, hc', rfl⟩
  exact (prod_mono ((subset_sUnion_of_mem hb').trans hV)
    ((subset_sUnion_of_mem hc').trans hW)).trans hs

/-- Products of spaces with countable k-networks have countable k-networks. -/
theorem CountableKNetwork.product [CountableKNetwork X] [CountableKNetwork Y] :
    CountableKNetwork (X × Y) := by
  obtain ⟨B, hb, hB⟩ := out (X := X)
  obtain ⟨C, hc, hC⟩ := out (X := Y)
  have hd := hb.image2 hc Set.prod
  exact ⟨_, hd, hB.of_rectangles_of_countable_hits hC
    (fun _ h _ h' ↦ mem_image2_of_mem h h') (fun _ _ ↦ hd.mono fun _ h ↦ h.1)⟩

/-- Products preserve the existence of countable k-networks on neighbourhoods. -/
theorem LocallyCountableKNetwork.product [h : LocallyCountableKNetwork X]
    [k : LocallyCountableKNetwork Y] : LocallyCountableKNetwork (X × Y) :=
  HasNeighbourhoods.prod h k fun S T _ _ ↦
    (CountableKNetwork.invariant (Homeomorph.Set.prod S T)).mpr CountableKNetwork.product

/-- Products preserve σ-locally finite k-networks. -/
theorem SigmaLocallyFiniteKNetwork.product [SigmaLocallyFiniteKNetwork X]
    [SigmaLocallyFiniteKNetwork Y] : SigmaLocallyFiniteKNetwork (X × Y) := by
  obtain ⟨B, hB, hb⟩ := out (X := X)
  obtain ⟨C, hC, hc⟩ := out (X := Y)
  let R (i j : ℕ) (p : B i × C j) := (p.1 : Set X) ×ˢ (p.2 : Set Y)
  let D (n : ℕ) := range (R n.unpair.1 n.unpair.2)
  have hd (n : ℕ) : LocallyFinite (fun b : D n ↦ b.val) := by
    apply LocallyFinite.on_range
    rintro ⟨x, y⟩
    obtain ⟨V, hv, hfv⟩ := hb n.unpair.1 x
    obtain ⟨W, hw, hfw⟩ := hc n.unpair.2 y
    refine ⟨V ×ˢ W, prod_mem_nhds hv hw, (hfv.prod hfw).subset ?_⟩
    rintro p ⟨z, hz, hzu⟩
    exact ⟨⟨z.1, hz.1, hzu.1⟩, ⟨z.2, hz.2, hzu.2⟩⟩
  refine ⟨D, hB.of_rectangles_of_countable_hits hC ?_ (countable_hits_of_layers hd), hd⟩
  intro b hbi c hcj
  obtain ⟨i, hi⟩ := mem_iUnion.mp hbi
  obtain ⟨j, hj⟩ := mem_iUnion.mp hcj
  refine mem_iUnion.mpr ⟨Nat.pair i j, ?_⟩
  unfold D
  rw [Nat.unpair_pair]
  exact ⟨(⟨b, hi⟩, ⟨c, hj⟩), rfl⟩

end TopologyByExample
