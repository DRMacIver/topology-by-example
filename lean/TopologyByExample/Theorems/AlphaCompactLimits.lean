/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaThreeSelection
public import TopologyByExample.Theorems.Networks

/-!
# Compact sets capturing the limits of an ultrafilter

For an ultrafilter converging to x we look for countably many compact
members whose sets of limits eventually lie in each neighbourhood of x.
Covering their non-limit points by open sets outside the ultrafilter
then reduces convergence to countably many conditions.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.Alpha

variable {X : Type*} [TopologicalSpace X]

/-- A decreasing sequence of compact members of the ultrafilter captures
its limits at x if all the remaining limits eventually lie in any given
neighbourhood of x. -/
@[expose] def CapturesLimits (X : Type*) [TopologicalSpace X] : Prop :=
  ∀ (x : X) (p : Ultrafilter X), (p : Filter X) ≤ 𝓝 x →
    ∃ K : ℕ → Set X, Antitone K ∧ (∀ n, IsCompact (K n) ∧ K n ∈ p) ∧
      ∀ U : Set X, IsOpen U → x ∈ U →
        ∃ n, ∀ y ∈ K n, (p : Filter X) ≤ 𝓝 y → y ∈ U

namespace CapturesLimits

/-- A single compact member with no other limits except points present
in every neighbourhood of x suffices. -/
theorem of_single (h : ∀ (x : X) (p : Ultrafilter X), (p : Filter X) ≤ 𝓝 x →
    ∃ K ∈ p, IsCompact K ∧ ∀ y ∈ K, (p : Filter X) ≤ 𝓝 y → y ⤳ x) :
    CapturesLimits X := by
  intro x p hp
  obtain ⟨K, hm, hk, hl⟩ := h x p hp
  exact ⟨fun _ ↦ K, antitone_const, fun _ ↦ ⟨hk, hm⟩,
    fun _ ho hx ↦ ⟨0, fun y hy hy' ↦ (hl y hy hy').mem_open ho hx⟩⟩

/-- Open sets outside the ultrafilter cover exactly its non-limit points. -/
theorem open_of_nonlimit {p : Ultrafilter X} {y : X} (h : ¬(p : Filter X) ≤ 𝓝 y) :
    ∃ U : Set X, y ∈ U ∧ IsOpen U ∧ U ∉ p := by
  rw [le_nhds_iff] at h
  push Not at h
  exact h

/-- A countable subcover of the non-limit points gives a converging filter
with a countable base. It suffices to cover the points in a closed member
of the ultrafilter, for instance the closure of a countable support. -/
theorem countableBasis (h : CapturesLimits X) {p : Ultrafilter X} {x : X}
    (hp : (p : Filter X) ≤ 𝓝 x) {D : Set X} (hd : IsClosed D) (hdp : D ∈ p)
    (hl : ∀ K : Set X, IsCompact K → ∀ S ⊆ K ∩ D, IsLindelof S) :
    ∃ f : Filter X, f.IsCountablyGenerated ∧ (p : Filter X) ≤ f ∧ f ≤ 𝓝 x := by
  obtain ⟨K, ha, hk, hs⟩ := h x p hp
  let A := {y ∈ K 0 ∩ D | ¬(p : Filter X) ≤ 𝓝 y}
  let 𝒰 := {U : Set X | IsOpen U ∧ U ∉ p}
  have ho : ∀ U ∈ 𝒰, IsOpen U := fun _ hu ↦ hu.1
  have hc : A ⊆ ⋃ U ∈ 𝒰, U := by
    intro y hy
    obtain ⟨U, hU, hu⟩ := open_of_nonlimit hy.2
    exact mem_iUnion₂.mpr ⟨U, hu, hU⟩
  obtain ⟨V, hv, hct, hcov⟩ :=
    (hl _ (hk 0).1 A fun _ h' ↦ h'.1).elim_countable_subcover_image ho hc
  let f := generate (insert D (range K ∪ (fun U : Set X ↦ Uᶜ) '' V))
  have hpf : (p : Filter X) ≤ f := by
    refine le_generate_iff.mpr ?_
    rintro _ (rfl | ⟨n, rfl⟩ | ⟨U, hu, rfl⟩)
    · exact hdp
    · exact (hk n).2
    exact Ultrafilter.compl_mem_iff_notMem.mpr (hv hu).2
  refine ⟨f, ⟨_, ((countable_range K).union (hct.image _)).insert D, rfl⟩, hpf,
    le_nhds_iff.mpr fun W hx hw ↦ ?_⟩
  obtain ⟨n, hn⟩ := hs W hw hx
  have hsub : (K n ∩ D) \ W ⊆ A := fun y hy ↦
    ⟨⟨ha (Nat.zero_le _) hy.1.1, hy.1.2⟩, fun hy' ↦ hy.2 (hn y hy.1.1 hy')⟩
  obtain ⟨F, hF, hf, hcover⟩ := (((hk n).1.inter_right hd).diff hw).elim_finite_subcover_image
    (fun _ h' ↦ ho _ (hv h')) (hsub.trans hcov)
  have hi : (⋂ U ∈ F, Uᶜ) ∈ f := (biInter_mem hf).mpr fun U hu ↦
    mem_generate_of_mem (mem_insert_of_mem _ (.inr ⟨U, hF hu, rfl⟩))
  have hn' : K n ∈ f := mem_generate_of_mem (mem_insert_of_mem _ (.inl (mem_range_self n)))
  have hd' : D ∈ f := mem_generate_of_mem (mem_insert _ _)
  refine mem_of_superset (inter_mem (inter_mem hn' hd') hi) fun y hy ↦ by_contra fun hyw ↦ ?_
  obtain ⟨U, hu, hyu⟩ := mem_iUnion₂.mp (hcover ⟨hy.1, hyw⟩)
  exact mem_iInter₂.mp hy.2 U hu hyu

/-- When compact subspaces are hereditarily Lindelöf, all converging
ultrafilters admit the countable reduction. -/
theorem reduce (h : CapturesLimits X)
    (hl : ∀ K : Set X, IsCompact K → ∀ S ⊆ K, IsLindelof S)
    {p : Ultrafilter X} {x : X} (hp : (p : Filter X) ≤ 𝓝 x) :
    ∃ f : Filter X, f.IsCountablyGenerated ∧ (p : Filter X) ≤ f ∧ f ≤ 𝓝 x :=
  h.countableBasis hp isClosed_univ univ_mem fun K hk S hs ↦
    hl K hk S (hs.trans inter_subset_left)

/-- The countable reduction gives the third α-property. -/
theorem three (h : CapturesLimits X)
    (hl : ∀ K : Set X, IsCompact K → ∀ S ⊆ K, IsLindelof S) : Space .three X :=
  three_of_ultrafilters fun _ _ hp _ _ _ ↦ h.reduce hl hp

/-- A sequence chosen along the countable base witnesses closure. -/
theorem frechet (h : CapturesLimits X)
    (hl : ∀ K : Set X, IsCompact K → ∀ S ⊆ K, IsLindelof S) : FrechetUrysohnSpace X := by
  constructor
  intro A x hx
  obtain ⟨p, hA, hp⟩ := mem_closure_iff_ultrafilter.mp hx
  obtain ⟨f, hf, hpf, hfx⟩ := h.reduce hl hp
  obtain ⟨B, hb⟩ := f.exists_antitone_basis
  choose u hu using fun n ↦ Filter.nonempty_of_mem
    (inter_mem (hpf (hb.mem n)) (show A ∈ (p : Filter X) from hA))
  refine ⟨u, fun n ↦ (hu n).2, ?_⟩
  intro W hw
  obtain ⟨m, hm⟩ := hb.mem_iff.mp (hfx hw)
  exact (eventually_ge_atTop m).mono fun j hj ↦ hm (hb.antitone hj (hu j).1)

/-- A subspace of a hereditarily Lindelöf subspace is Lindelöf in the ambient space. -/
theorem lindelof_of_subset {D S : Set X} [HereditarilyLindelofSpace D] (hs : S ⊆ D) :
    IsLindelof S := by
  rw [← image_preimage_eq_of_subset (f := (Subtype.val : D → X))
    (show S ⊆ range (Subtype.val : D → X) by rwa [Subtype.range_val])]
  exact (HereditarilyLindelofSpace.isLindelof _).image continuous_subtypeVal

/-- A σ-locally finite network is countable on compact subspaces. -/
theorem lindelof_of_network [SigmaLocallyFiniteNetwork X]
    (K : Set X) (hk : IsCompact K) (S : Set X) (hs : S ⊆ K) : IsLindelof S := by
  have : CompactSpace K := isCompact_iff_compactSpace.mp hk
  have : SigmaLocallyFiniteNetwork K := SigmaLocallyFiniteNetwork.of_isInducing
    (f := ((↑) : K → X)) IsInducing.subtypeVal
  have : CountableNetwork K := SigmaLocallyFiniteNetwork.countable_of_lindelof
  have : HereditarilyLindelofSpace K := CountableNetwork.hereditarilyLindelof
  exact lindelof_of_subset hs

end CapturesLimits

end TopologyByExample.Alpha
