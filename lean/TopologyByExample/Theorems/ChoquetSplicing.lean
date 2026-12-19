/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ChoquetPartitions
public import TopologyByExample.Theorems.CompactTests
public import TopologyByExample.Theorems.DomainTheoryCore
public import TopologyByExample.Theorems.Refinements
public import TopologyByExample.Theorems.LeafBundle008
import Mathlib.Tactic.TypeStar

/-!
# Irreducible closed sets and paths in strongly Choquet spaces

Subparacompactness gives a countable closed cover by sets of points covered
just once at the corresponding stage. In a strongly Choquet space this gives
a least point of every irreducible closed set. For coherent targets, a
compactness argument then finds a common specialisation at limits of pairs
having a common generalisation.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology Filter

namespace TopologyByExample.StronglyChoquetSpace

variable {X : Type*} [TopologicalSpace X] [StronglyChoquetSpace X] [hsp : SubparacompactSpace X]

/-- In a strongly Choquet subparacompact space every open cover has a member
containing any given irreducible subset. -/
theorem exists_cover_member_of_irreducible {A : Set X} (ha : IsIrreducible A)
    {U : Set (Set X)} (ho : ∀ u ∈ U, IsOpen u) (hc : ⋃₀ U = univ) :
    ∃ u ∈ U, A ⊆ u := by
  obtain ⟨V, hv, hs⟩ := hsp.refineCover U ho hc
  let F (n : ℕ) := {x : X | {v ∈ V n | x ∈ v}.Subsingleton}
  have hclosed (n : ℕ) : IsClosed (F n) := by
    rw [← isOpen_compl_iff, isOpen_iff_forall_mem_open]
    intro x hx
    obtain ⟨v, ⟨hvV, hxv⟩, w, ⟨hwV, hxw⟩, hne⟩ :=
      Set.not_subsingleton_iff.mp (show ¬{v ∈ V n | x ∈ v}.Subsingleton from hx)
    exact ⟨v ∩ w, fun _ hy hh ↦ hne (hh ⟨hvV, hy.1⟩ ⟨hwV, hy.2⟩),
      ((hv n).isOpen v hvV).inter ((hv n).isOpen w hwV), hxv, hxw⟩
  obtain ⟨W, hw, ⟨x, hxw, hxa⟩, n, hsub⟩ :=
    exists_relative_open_of_closed_cover F hclosed hs ha.nonempty
  obtain ⟨v, hnv, hxv⟩ := Refinements.member (hv n).cover x
  obtain ⟨u, hu, hvu⟩ := (hv n).refines v hnv
  refine ⟨u, hu, fun y hy ↦ hvu ?_⟩
  obtain ⟨w, hnw, hyw⟩ := Refinements.member (hv n).cover y
  obtain ⟨z, hza, ⟨hzw, hzv⟩, hzw'⟩ := ha.isPreirreducible (W ∩ v) w
    (hw.inter ((hv n).isOpen _ hnv)) ((hv n).isOpen _ hnw) ⟨x, hxa, hxw, hxv⟩ ⟨y, hy, hyw⟩
  rwa [hsub (show z ∈ W ∩ A from ⟨hzw, hza⟩) ⟨hnv, hzv⟩ ⟨hnw, hzw'⟩]

/-- Every irreducible closed set has a least point in the specialisation preorder. -/
theorem exists_least_of_irreducible {A : Set X} (ha : IsIrreducible A) (hc : IsClosed A) :
    ∃ p ∈ A, ∀ x ∈ A, x ⤳ p := by
  by_contra! hn
  let U : Set (Set X) := {u | IsOpen u ∧ ¬A ⊆ u}
  have hcov : ⋃₀ U = univ := by
    refine eq_univ_of_forall fun p ↦ mem_sUnion.mpr ?_
    by_cases hp : p ∈ A
    · obtain ⟨x, hx, hxp⟩ := hn p hp
      exact ⟨(closure {x})ᶜ, ⟨isClosed_closure.isOpen_compl,
        fun h ↦ h hx (subset_closure rfl)⟩, mt specializes_iff_mem_closure.mpr hxp⟩
    obtain ⟨x, hx⟩ := ha.nonempty
    exact ⟨Aᶜ, ⟨hc.isOpen_compl, fun h ↦ h hx hx⟩, hp⟩
  obtain ⟨_, hu, hsub⟩ := exists_cover_member_of_irreducible (U := U) ha (fun _ h ↦ h.1) hcov
  exact hu.2 hsub

/-- In an R₀ strongly Choquet subparacompact space a least point of an
irreducible closed set is also a generic point. -/
theorem quasiSober_of_subparacompact [R0Space X] : QuasiSober X where
  sober ha hc := by
    obtain ⟨p, hp, h⟩ := exists_least_of_irreducible ha hc
    refine ⟨p, Subset.antisymm (closure_minimal (singleton_subset_iff.mpr hp) hc) ?_⟩
    exact fun x hx ↦ specializes_iff_mem_closure.mp (h x hx).inseparable.specializes'

variable [CoherentSpace X]

/-- Limits along compact tests of pairs with a common generalisation have
a common specialisation. -/
theorem common_specialisation_of_contact {K : Type*} [TopologicalSpace K] [CompactSpace K]
    [RegularSpace K] {f g : K → X} (hf : Continuous f) (hg : Continuous g)
    {t : K} (ht : t ∈ closure {s | ∃ z, z ⤳ f s ∧ z ⤳ g s}) :
    (closure {f t} ∩ closure {g t}).Nonempty := by
  let C (N : Set K) := saturation (f '' N) ∩ saturation (g '' N)
  let 𝒞 := {c | ∃ N ∈ 𝓝 t, IsClosed N ∧ C N = c}
  have hm (h : K → X) : Monotone fun N ↦ saturation (h '' N) :=
    fun _ _ hsub _ hz U hu ↦ hz U ⟨hu.1, (image_mono hsub).trans hu.2⟩
  have hmono : Monotone C := fun _ _ h ↦ inter_subset_inter (hm f h) (hm g h)
  have hne : 𝒞.Nonempty := ⟨C univ, univ, univ_mem, isClosed_univ, rfl⟩
  have hd : DirectedOn (· ⊇ ·) 𝒞 := by
    rintro _ ⟨N, hn, hc, rfl⟩ _ ⟨M, hm', hc', rfl⟩
    exact ⟨C (N ∩ M), ⟨_, inter_mem hn hm', hc.inter hc', rfl⟩,
      hmono inter_subset_left, hmono inter_subset_right⟩
  have hk : ∀ c ∈ 𝒞, IsCompact c := by
    rintro _ ⟨N, _, hc, rfl⟩
    exact CoherentSpace.isCompact_inter _ _ (IsCompact.saturation (hc.isCompact.image hf))
      (isSaturated_saturation _) (IsCompact.saturation (hc.isCompact.image hg))
      (isSaturated_saturation _)
  have hi : ∀ c ∈ 𝒞, (c ∩ univ).Nonempty := by
    rintro _ ⟨N, hn, _, rfl⟩
    obtain ⟨q, hq, w, hwf, hwg⟩ := mem_closure_iff_nhds.mp ht N hn
    exact ⟨w, ⟨mem_saturation_iff.mpr ⟨_, mem_image_of_mem f hq, specLE_iff_specializes.mpr hwf⟩,
      mem_saturation_iff.mpr ⟨_, mem_image_of_mem g hq, specLE_iff_specializes.mpr hwg⟩⟩, trivial⟩
  obtain ⟨D, _, hclosed, hir, hmeet⟩ :=
    exists_irreducible_closed_inter_nonempty_of_isCompact hne hd hk isClosed_univ hi
  have hmem (h : K → X) (hh : Continuous h) (hsub : ∀ N, C N ⊆ saturation (h '' N)) :
      h t ∈ D := by
    rw [← hclosed.closure_eq, mem_closure_iff]
    intro u hu htu
    obtain ⟨N, hn, hc, hs⟩ := exists_mem_nhds_isClosed_subset ((hu.preimage hh).mem_nhds htu)
    obtain ⟨w, hw, hwD⟩ := hmeet _ ⟨N, hn, hc, rfl⟩
    exact ⟨w, hsub N hw u ⟨hu, image_subset_iff.mpr hs⟩, hwD⟩
  obtain ⟨p, _, hp⟩ := exists_least_of_irreducible hir hclosed
  exact ⟨p, specializes_iff_mem_closure.mp (hp _ (hmem f hf fun _ ↦ inter_subset_left)),
    specializes_iff_mem_closure.mp (hp _ (hmem g hg fun _ ↦ inter_subset_right))⟩

/-- Under compact generation, the section of the relation of having a
common specialisation at any point is closed. -/
theorem isClosed_common_specialisation [CompactlyGeneratedSpace X] (x : X) :
    IsClosed {y | (closure {x} ∩ closure {y}).Nonempty} := by
  obtain ⟨p, hp, h⟩ := exists_least_of_irreducible (isIrreducible_singleton (x := x)).closure
    isClosed_closure
  refine CompactlyGeneratedSpace.isClosed' fun K _ _ _ f hf ↦
    isClosed_of_closure_subset fun t ht ↦ ?_
  have hm : f ⁻¹' {y | (closure {x} ∩ closure {y}).Nonempty} ⊆
      {s | ∃ z, z ⤳ p ∧ z ⤳ f s} := by
    rintro s ⟨z, hzx, hzy⟩
    exact ⟨f s, (specializes_iff_mem_closure.mpr hzy).trans (h z hzx), specializes_rfl⟩
  obtain ⟨z, hzp, hzf⟩ := common_specialisation_of_contact continuous_const hf (closure_mono hm ht)
  exact ⟨z, closure_minimal (singleton_subset_iff.mpr hp) isClosed_closure hzp, hzf⟩

/-- In a strongly Choquet, subparacompact, compactly generated coherent space
local injective path connectedness globalises under connectedness. -/
theorem injectivelyPathConnected_of_subparacompact [CompactlyGeneratedSpace X]
    [PreconnectedSpace X] [LocallyInjectivelyPathConnectedSpace X] :
    InjectivelyPathConnectedSpace X := by
  refine IsSplicingContact.injectivelyPathConnected
    (Contact := fun x y ↦ (closure {x} ∩ closure {y}).Nonempty)
    ⟨fun {x y} h ↦ ⟨x, subset_closure rfl, subset_closure h⟩, fun h ↦ h,
      isClosed_common_specialisation, ?_, ?_⟩
  · intro y
    simpa only [inter_comm] using isClosed_common_specialisation y
  intro f g hf hg t ht
  refine common_specialisation_of_contact (hf.comp continuous_fst) (hg.comp continuous_snd)
    (closure_mono ?_ ht)
  rintro p (h | h)
  · exact ⟨g p.2, specializes_iff_mem_closure.mpr h, specializes_rfl⟩
  · exact ⟨f p.1, specializes_rfl, specializes_iff_mem_closure.mpr h⟩

end TopologyByExample.StronglyChoquetSpace
