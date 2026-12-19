/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CountableClosureInterval
import all TopologyByExample.Spaces.CountableClosureInterval
import all TopologyByExample.Theorems.CoverGames
public import TopologyByExample.Theorems.PiBases
public import TopologyByExample.Theorems.PolishSpacesProperties
public import TopologyByExample.Theorems.CompactHausdorffProperties
public import TopologyByExample.Theorems.Submetrizable
import Mathlib.Topology.Algebra.Module.Cardinality

/-!
# The Baire property of the interval refined by deleting sets with countable closure

Every nonempty refined open set contains a nonempty ordinary open set.
Thus the original countable base gives a countable π-base, and the Baire
property survives the refinement.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample.CountableClosureInterval

open Space

private theorem many {U : Set J} (ho : IsOpen U) (hn : U.Nonempty) : ¬ U.Countable := by
  obtain ⟨V, hv, rfl⟩ := isOpen_induced_iff.mp ho
  obtain ⟨x, hx⟩ := hn
  have h : x.val ∈ closure (Ioo (0 : ℝ) 5) := by
    rw [closure_Ioo (by norm_num : (0 : ℝ) ≠ 5)]
    exact x.property
  obtain ⟨y, hy⟩ := mem_closure_iff.mp h V hv hx
  intro hc
  obtain ⟨z, hz, he⟩ := ((hc.image Subtype.val).dense_compl ℝ).inter_open_nonempty
    _ (hv.inter isOpen_Ioo) ⟨y, hy⟩
  exact he ⟨⟨z, hz.2.1.le, hz.2.2.le⟩, hz.1, rfl⟩

private theorem ordinary {U : Set Space} (ho : IsOpen U) (hn : U.Nonempty) :
    ∃ V : Set J, IsOpen V ∧ V.Nonempty ∧ val ⁻¹' V ⊆ U := by
  obtain ⟨x, hx⟩ := hn
  obtain ⟨W, C, hw, hm, hc, hC, hs⟩ := ho x hx
  exact ⟨_, hw.sdiff hc, Set.not_subset.mp (fun h ↦ many hw ⟨x.val, hm⟩ (hC.mono h)), hs⟩

/-- The ordinary countable base refines every nonempty open set from inside. -/
theorem countable_pi_weight : CountablePiWeight Space := by
  obtain ⟨B, ⟨hb, hr⟩, hn⟩ := (CountablePiWeight.of_second (X := J)).out
  refine ⟨_, ⟨?_, ?_⟩, hn.image (Set.preimage val)⟩
  · rintro _ ⟨V, hv, rfl⟩
    obtain ⟨ho, x, hx⟩ := hb _ hv
    exact ⟨ho.preimage continuous_val, mk x, hx⟩
  intro U ho hu
  obtain ⟨V, hv, ne, hs⟩ := ordinary ho hu
  obtain ⟨W, hw, hW⟩ := hr _ hv ne
  exact ⟨_, mem_image_of_mem _ hw, (preimage_mono hW).trans hs⟩

/-- The refined interval is Baire. -/
theorem baire : BaireSpace Space where
  baire_property f ho hd := by
    have hi (n : ℕ) : Dense (interior (mk ⁻¹' f n)) := by
      refine dense_iff_inter_open.mpr ?_
      rintro U hu ⟨x, hx⟩
      obtain ⟨V, hv, ⟨y, hy⟩, hs⟩ := ordinary
        ((hu.preimage continuous_val).inter (ho n))
        ((hd n).inter_open_nonempty _ (hu.preimage continuous_val) ⟨mk x, hx⟩)
      exact ⟨y, (hs (a := mk y) hy).1,
        interior_maximal (show V ⊆ mk ⁻¹' f n from fun z hz ↦ (hs (a := mk z) hz).2) hv hy⟩
    refine dense_iff_inter_open.mpr fun U hu hn ↦ ?_
    obtain ⟨V, hv, ne, hs⟩ := ordinary hu hn
    obtain ⟨x, hx, hm⟩ := (dense_iInter_of_isOpen (fun _ ↦ isOpen_interior) hi).inter_open_nonempty
      V hv ne
    exact ⟨mk x, hs hx, mem_iInter.mpr fun n ↦
      show x ∈ mk ⁻¹' f n from interior_subset (mem_iInter.mp hm n)⟩

/-- A compact set is finite and therefore has no ordinary open piece. -/
theorem nowhere : NowhereLocallyCompactSpace Space where
  out K hk := by
    by_contra h
    obtain ⟨V, hv, hn, hs⟩ := ordinary isOpen_interior (ne_empty_iff_nonempty.mp h)
    have hsub : V ⊆ val '' K := fun x hx ↦ ⟨mk x, interior_subset (hs hx), rfl⟩
    exact many hv hn (((anticompact.finite_of_isCompact K hk).image val).countable.mono hsub)

/-- The ordinary topology witnesses submetrizability. -/
theorem submetrizable : SubmetrizableSpace Space := by
  refine ⟨_, continuous_iff_le_induced.mp continuous_val, ?_⟩
  let : TopologicalSpace Space := induced val inferInstance
  have hi : Function.Injective val := fun ⟨_⟩ ⟨_⟩ h ↦ congrArg mk h
  exact (IsEmbedding.induced hi).metrizableSpace

/-- To capture closure at an outside point, take an ordinary countable dense
subset of the original set. -/
theorem tight : CountablyTightSpace Space where
  out A p hp := by
    by_cases h : p ∈ A
    · exact ⟨{p}, singleton_subset_iff.mpr h, countable_singleton _, subset_closure rfl⟩
    obtain ⟨D, hd, hs, hc⟩ := exists_countable_dense_subset (val '' A)
    have hi : Function.Injective val := fun ⟨_⟩ ⟨_⟩ h ↦ congrArg mk h
    refine ⟨val ⁻¹' D, fun _ h ↦ hi.mem_set_image.mp (hs h), hd.preimage hi,
      mem_closure_iff.mpr fun W hw hm ↦ ?_⟩
    obtain ⟨U, C, hu, hx, hC, hn, huW⟩ := hw p hm
    have ho := (hu.preimage continuous_val).sdiff
      (closed_subset hC hn (sdiff_subset (s := val ⁻¹' C) (t := {p})))
    obtain ⟨q, ⟨hq, hq'⟩, ha⟩ := mem_closure_iff.mp hp _ ho ⟨hx, fun he ↦ he.2 rfl⟩
    have hmem : q.val ∈ U \ C := ⟨hq, fun he ↦ hq' ⟨he, fun eq ↦
      h ((show q = p from eq) ▸ ha)⟩⟩
    obtain ⟨x, hx, hxD⟩ := mem_closure_iff.mp (hc (mem_image_of_mem val ha)) _
      (hu.sdiff hC) hmem
    exact ⟨mk x, huW hx, hxD⟩

open CoverGames

/-- A relatively compact piece cannot contain an infinite closed discrete subset. -/
theorem not_sigma_relative : ¬ SigmaRelative Space := by
  classical
  rintro ⟨s, he, hs⟩
  have hfin (n : ℕ) : (s n).Finite := by
    by_contra hi
    let u (m : ℕ) := ((Set.Infinite.natEmbedding (s n) hi) m).val
    have hu : Function.Injective u :=
      Subtype.val_injective.comp (Set.Infinite.natEmbedding (s n) hi).injective
    obtain ⟨x, φ, hφ, hx⟩ := SeqCompactSpace.tendsto_subseq (val ∘ u)
    let S := range (u ∘ φ)
    let V (p : Space) := (S \ {p})ᶜ
    have hl : Legal .point (range V) := by
      refine ⟨range_nonempty _, forall_mem_range.mpr fun p ↦ ?_, fun h ↦ (h rfl).elim, ?_⟩
      · refine (closed_subset hx.isCompact_insert_range.isClosed
          ((countable_range _).insert _) (S := S \ {p}) ?_).isOpen_compl
        rintro _ ⟨⟨m, rfl⟩, _⟩
        exact mem_insert_of_mem _ (mem_range_self m)
      rintro _ ⟨p, rfl⟩
      exact ⟨_, mem_range_self p, singleton_subset_iff.mpr (fun h ↦ h.2 rfl)⟩
    obtain ⟨T, ht, hf, hcov⟩ := hs n _ hl
    choose! g hg using fun U hU ↦ ht (a := U) hU
    apply infinite_range_of_injective (hu.comp hφ.injective)
    refine (hf.image g).subset ?_
    rintro _ ⟨m, rfl⟩
    have hm : (u ∘ φ) m ∈ s n := (Set.Infinite.natEmbedding (s n) hi (φ m)).property
    obtain ⟨U, hU, hp⟩ := hcov hm
    rw [← hg _ hU] at hp
    exact ⟨U, hU, (show (u ∘ φ) m = g U from
      Classical.byContradiction fun he ↦ hp ⟨mem_range_self m, he⟩).symm⟩
  have hc := countable_iUnion (fun n ↦ (hfin n).countable)
  rw [he] at hc
  exact many isOpen_univ ⟨⟨0, by norm_num⟩, trivial⟩
    ((hc.image val).mono (show univ ⊆ val '' univ from fun x _ ↦ ⟨mk x, trivial, rfl⟩))

end TopologyByExample.CountableClosureInterval
