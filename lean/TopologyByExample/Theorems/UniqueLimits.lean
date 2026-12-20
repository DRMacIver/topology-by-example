/-
Copyright (c) 2026 David R. MacIver, Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver, Deklan Webster
-/
module

public import TopologyByExample.Theorems.DispersionSetWellFiltered
public import TopologyByExample.Theorems.PolishSpacesProperties
public import TopologyByExample.Theorems.Refinements
import Mathlib.Tactic.TypeStar

/-!
# Well-filteredness from uniqueness of sequential limits

A decreasing sequence of nonempty compact sets has nonempty intersection
if sequences have unique limits. Indeed, take a minimal closed transversal.
A sequence choosing one point of the transversal from each compact set
converges to every point of the transversal, which must be a singleton.

Apply this observation inside a minimal closed transversal of an arbitrary
filtered family. Countably many open sets meeting the transversal must
have a common point in it. Several separation conditions force such a
transversal to be a singleton.

This file adapts the arguments of FilteredCompactSequences and SubparacompactFiltered,
written by Codex under the direction of David R. MacIver. This extension was written
by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

public section

open Set Filter Topology

namespace TopologyByExample.UniqueLimits

variable {X : Type*} [TopologicalSpace X]

private theorem transversal {𝒦 : Set (Set X)} (hk : ∀ K ∈ 𝒦, IsCompact K)
    {C : Set X} (hc : IsClosed C) (hm : ∀ K ∈ 𝒦, (K ∩ C).Nonempty) :
    ∃ F : Set X, IsClosed F ∧ F ⊆ C ∧ (∀ K ∈ 𝒦, (K ∩ F).Nonempty) ∧
      ∀ V : Set X, IsOpen V → (V ∩ F).Nonempty → ∃ K ∈ 𝒦, K ∩ F ⊆ V := by
  classical
  let S := {F : Set X | IsClosed F ∧ F ⊆ C ∧ ∀ K ∈ 𝒦, (K ∩ F).Nonempty}
  obtain ⟨F, -, hmin⟩ := zorn_superset_nonempty S (fun c hsub hch hcn ↦ by
    have : Nonempty c := hcn.to_subtype
    obtain ⟨A, ha⟩ := hcn
    refine ⟨⋂₀ c, ⟨isClosed_sInter fun G hg ↦ (hsub hg).1,
      (sInter_subset_of_mem ha).trans (hsub ha).2.1, fun K hK ↦ ?_⟩,
      fun G hg ↦ sInter_subset_of_mem hg⟩
    rw [sInter_eq_iInter]
    refine (hk K hK).inter_iInter_nonempty _ (fun G ↦ (hsub G.property).1) fun s ↦ ?_
    have hrev : IsChain (· ⊇ ·) c := hch.symm
    obtain ⟨G, hg⟩ := hrev.directedOn.directed_val.finset_le s
    obtain ⟨x, hx, hxG⟩ := (hsub G.property).2.2 K hK
    exact ⟨x, hx, mem_iInter₂.mpr fun i hi ↦ hg i hi hxG⟩) C ⟨hc, Subset.rfl, hm⟩
  obtain ⟨hf, hfc, hmeet⟩ := hmin.prop
  refine ⟨F, hf, hfc, hmeet, ?_⟩
  rintro V hv ⟨x, hxv, hxf⟩
  by_contra! hn
  have he : F \ V = F := hmin.eq_of_subset
    ⟨hf.sdiff hv, sdiff_subset.trans hfc, fun K hK ↦ by
      obtain ⟨y, ⟨hyk, hyf⟩, hyv⟩ := not_subset.mp (hn K hK)
      exact ⟨y, hyk, hyf, hyv⟩⟩ sdiff_subset
  exact (show x ∈ F \ V from he.symm ▸ hxf).2 hxv

variable [UniqueSequentialLimitsSpace X]

/-- A decreasing sequence of nonempty compact sets meets in a space with
unique sequential limits. -/
theorem compact_intersection {K : ℕ → Set X} (hd : Antitone K)
    (hk : ∀ n, IsCompact (K n)) (hn : ∀ n, (K n).Nonempty) :
    ∃ x, ∀ n, x ∈ K n := by
  obtain ⟨F, -, -, hm, hmin⟩ := transversal (𝒦 := range K)
    (by rintro _ ⟨n, rfl⟩; exact hk n) isClosed_univ (by
      rintro _ ⟨n, rfl⟩
      simpa using hn n)
  choose u hu using fun n ↦ hm _ (mem_range_self n)
  have ht (x : X) (hx : x ∈ F) : Tendsto u atTop (𝓝 x) := by
    refine tendsto_nhds.mpr fun V hv hxv ↦ ?_
    obtain ⟨_, ⟨n, rfl⟩, hs⟩ := hmin V hv ⟨x, hxv, hx⟩
    exact (eventually_ge_atTop n).mono fun m hnm ↦ hs ⟨hd hnm (hu m).1, (hu m).2⟩
  refine ⟨u 0, fun n ↦ ?_⟩
  rw [UniqueSequentialLimitsSpace.eq_of_tendsto (ht _ (hu 0).2) (ht _ (hu n).2)]
  exact (hu n).1

/-- Criterion using countable intersections of relatively open sets. -/
theorem sufficient
    (hs : ∀ F : Set X, F.Nonempty → (∀ U : ℕ → Set X, (∀ n, IsOpen (U n)) →
      (∀ n, (U n ∩ F).Nonempty) → ∃ x ∈ F, ∀ n, x ∈ U n) → F.Subsingleton) :
    WellFilteredSpace X := by
  classical
  refine ⟨fun 𝒦 hne hd hk U ho hsub ↦ ?_⟩
  by_contra! hn
  obtain ⟨F, hf, hfu, hm, hmin⟩ := transversal (fun K hK ↦ (hk K hK).1)
    ho.isClosed_compl (fun K hK ↦ not_subset.mp (hn K hK))
  obtain ⟨K₀, hK₀⟩ := hne
  obtain ⟨x, -, hx⟩ := hm K₀ hK₀
  have hsingle : F.Subsingleton := by
    refine hs F ⟨x, hx⟩ fun V hv hV ↦ ?_
    choose K hK hkv using fun n ↦ hmin _ (hv n) (hV n)
    choose d hd' using fun (A B : 𝒦) ↦ hd _ A.property _ B.property
    let step (A B : 𝒦) : 𝒦 := ⟨d A B, (hd' A B).1⟩
    let L : ℕ → 𝒦 := Nat.rec ⟨K 0, hK 0⟩ fun n P ↦ step P ⟨K (n+1), hK (n+1)⟩
    have hle (n) : (L n).val ⊆ K n := by
      cases n with
      | zero => exact Subset.rfl
      | succ n => exact (hd' (L n) ⟨_, hK (n+1)⟩).2.2
    have hanti : Antitone (fun n ↦ (L n).val ∩ F) :=
      antitone_nat_of_succ_le fun n ↦ inter_subset_inter
        (hd' (L n) ⟨_, hK (n+1)⟩).2.1 Subset.rfl
    obtain ⟨y, hy⟩ := compact_intersection hanti
      (fun n ↦ (hk _ (L n).property).1.inter_right hf) (fun n ↦ hm _ (L n).property)
    exact ⟨y, (hy 0).2, fun n ↦ hkv n ⟨hle n (hy n).1, (hy n).2⟩⟩
  apply hfu hx
  apply hsub
  refine mem_sInter.mpr fun K hK ↦ ?_
  obtain ⟨y, hy, hyf⟩ := hm K hK
  exact hsingle hyf hx ▸ hy

/-- A space with Gδ points and unique sequential limits is well-filtered. -/
theorem wellFiltered_of_gdelta (hg : ∀ x : X, IsGδ ({x} : Set X)) : WellFilteredSpace X := by
  have := t1Space_of_uniqueSequentialLimitsSpace (X := X)
  refine sufficient fun F _ hh x hx y hy ↦ ?_
  by_contra hxy
  obtain ⟨U, ho, he⟩ := (hg x).eq_iInter_nat
  have hx' : ∀ n, x ∈ U n := mem_iInter.mp (he ▸ mem_singleton x)
  let V : ℕ → Set X
    | 0 => ({x} : Set X)ᶜ
    | n + 1 => U n
  have hv (n : ℕ) : IsOpen (V n) := by
    cases n with
    | zero => exact isClosed_singleton.isOpen_compl
    | succ n => exact ho n
  have hw (n : ℕ) : (V n ∩ F).Nonempty := by
    cases n with
    | zero => exact ⟨y, Ne.symm hxy, hy⟩
    | succ n => exact ⟨x, hx' n, hx⟩
  obtain ⟨z, -, hz⟩ := hh V hv hw
  have hzx : z ∈ ({x} : Set X) := by
    rw [he]
    exact mem_iInter.mpr fun n ↦ hz (n + 1)
  exact hz 0 hzx

/-- A countable-dimensional space with unique sequential limits is well-filtered. -/
theorem wellFiltered_of_countableDimensional [CountableDimensionalSpace X] :
    WellFilteredSpace X := by
  have := t1Space_of_uniqueSequentialLimitsSpace (X := X)
  obtain ⟨Z, hz, hzd⟩ := CountableDimensionalSpace.out (X := X)
  refine sufficient fun F _ hh ↦ ?_
  have hd : ∃ n, F ⊆ closure (F ∩ Z n) := by
    by_contra! hf
    obtain ⟨x, hx, hx'⟩ := hh (fun n ↦ (closure (F ∩ Z n))ᶜ)
      (fun _ ↦ isClosed_closure.isOpen_compl) fun n ↦ by
        obtain ⟨y, hy, hy'⟩ := not_subset.mp (hf n)
        exact ⟨y, hy', hy⟩
    obtain ⟨n, hn⟩ := iUnion_eq_univ_iff.mp hz x
    exact hx' n (subset_closure ⟨hx, hn⟩)
  obtain ⟨n, hn⟩ := hd
  have := hzd n
  have hs : (F ∩ Z n).Subsingleton := by
    rintro x ⟨hx, hx'⟩ y ⟨hy, hy'⟩
    by_contra hne
    obtain ⟨U, V, hu, hv, hxu, hyv, hd⟩ :=
      t2_separation (show (⟨x, hx'⟩ : Z n) ≠ ⟨y, hy'⟩ from fun he ↦ hne (congrArg Subtype.val he))
    obtain ⟨A, ha, rfl⟩ := IsInducing.subtypeVal.isOpen_iff.mp hu
    obtain ⟨B, hb, rfl⟩ := IsInducing.subtypeVal.isOpen_iff.mp hv
    obtain ⟨z, hz, hz'⟩ := hh (fun k ↦ if k = 0 then A else B)
      (fun k ↦ by split <;> assumption) fun k ↦ by
        split
        · exact ⟨x, hxu, hx⟩
        · exact ⟨y, hyv, hy⟩
    obtain ⟨w, ⟨hwa, hwb⟩, -, hw⟩ :=
      mem_closure_iff.mp (hn hz) (A ∩ B) (ha.inter hb) ⟨hz' 0, hz' 1⟩
    exact Set.disjoint_left.mp hd (show (⟨w, hw⟩ : Z n) ∈ Subtype.val ⁻¹' A from hwa) hwb
  rw [hs.finite.isClosed.closure_eq] at hn
  exact fun _ hx _ hy ↦ hs (hn hx) (hn hy)

/-- A subparacompact space with unique sequential limits is well-filtered. -/
theorem wellFiltered_of_subparacompact [hsp : SubparacompactSpace X] : WellFilteredSpace X := by
  have := t1Space_of_uniqueSequentialLimitsSpace (X := X)
  refine sufficient fun F _ hh p hp q hq ↦ ?_
  by_contra hpq
  refine not_subpara_of_common_point hpq (fun A B ha hb ↦ ?_) hsp
  let U (n : ℕ) := if n % 2 = 0 then interior (A (n / 2)) else interior (B (n / 2))
  have ho (n : ℕ) : IsOpen (U n) := by unfold U; split <;> exact isOpen_interior
  have hm (n : ℕ) : (U n ∩ F).Nonempty := by
    unfold U
    split
    · exact ⟨p, mem_interior_iff_mem_nhds.mpr (ha _), hp⟩
    · exact ⟨q, mem_interior_iff_mem_nhds.mpr (hb _), hq⟩
  obtain ⟨x, -, hx⟩ := hh U ho hm
  refine ⟨x, fun n ↦ ⟨interior_subset ?_, interior_subset ?_⟩⟩
  · simpa [U] using hx (2 * n)
  · simpa [U, Nat.add_mod, Nat.mul_add_div] using hx (2 * n + 1)

end TopologyByExample.UniqueLimits
