/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ParovicenkoConditions
public import TopologyByExample.Theorems.StoneCechRemainderInterface

/-!
# Parovičenko's conditions for the Stone–Čech remainder

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section
open Set Filter Topology TopologicalSpace Cardinal
namespace TopologyByExample.StoneCechRemainder
open ClopenPatterns

/-- The canonical remainder has no isolated points. -/
instance : PerfectSpace StoneCechRemainder where
  univ_preperfect := by
    apply preperfect_iff_nhds.mpr
    intro u _ V hV
    obtain ⟨_, ⟨A, rfl⟩, hu, hAV⟩ := isTopologicalBasis_basic.mem_nhds_iff.mp hV
    obtain ⟨v, hv, hne⟩ := exists_ne_mem_basic u hu
    exact ⟨v, ⟨hAV hv, mem_univ _⟩, hne⟩

/-- Disjoint countable unions of clopens in the canonical remainder admit a clopen separator. -/
theorem countableSeparation : CountableSeparation StoneCechRemainder := by
  intro U V hd
  choose A hA using fun n ↦ exists_basic_eq_of_isClopen (U n).isClopen
  choose B hB using fun n ↦ exists_basic_eq_of_isClopen (V n).isClopen
  have hc (n m) : (A n ∩ B m).Finite := by
    by_contra hn
    obtain ⟨p, hp⟩ := basic_nonempty_of_infinite hn
    have hpA : p ∈ (U n : Set StoneCechRemainder) :=
      hA n ▸ mem_of_superset hp inter_subset_left
    have hpB : p ∈ (V m : Set StoneCechRemainder) :=
      hB m ▸ mem_of_superset hp inter_subset_right
    exact disjoint_left.mp hd (mem_iUnion.mpr ⟨n, hpA⟩) (mem_iUnion.mpr ⟨m, hpB⟩)
  obtain ⟨C, hAC, hBC⟩ := exists_almost_separator A B hc
  refine ⟨⟨basicSet C, isClopen_basicSet C⟩, ?_, ?_⟩
  · apply iUnion_subset
    intro n
    rw [← hA n]
    exact (basic_subset_iff _ _).mpr (hAC n)
  · apply iUnion_subset
    intro n p hp
    have hpB : B n ∈ p.val := by
      change p ∈ basicSet (B n)
      rwa [hB n]
    have hpC : Cᶜ ∈ p.val := mem_of_almostSubset
      ((not_mem_range_pure_iff_le_cofinite p.val).mp p.property) hpB (hBC n)
    exact Ultrafilter.compl_mem_iff_notMem.mp hpC

/-- Nonempty G-deltas in the remainder contain nonempty basic open sets. -/
theorem nonemptyGdeltaInterior : NonemptyGdeltaInterior StoneCechRemainder := by
  intro s hs hn
  obtain ⟨U, hU, rfl⟩ := isGδ_iff_eq_iInter_nat.mp hs
  obtain ⟨p, hp⟩ := hn
  have hpU n : p ∈ U n := mem_iInter.mp hp n
  have ha n : ∃ A : Set ℕ, p ∈ basicSet A ∧ basicSet A ⊆ U n := by
    obtain ⟨_, ⟨A, rfl⟩, hpA, hAU⟩ :=
      isTopologicalBasis_basic.mem_nhds_iff.mp ((hU n).mem_nhds (hpU n))
    exact ⟨A, hpA, hAU⟩
  choose A hpA hAU using ha
  obtain ⟨B, hB, hBA⟩ := exists_infinite_common_support
    ((not_mem_range_pure_iff_le_cofinite p.val).mp p.property) hpA
  have hBs : basicSet B ⊆ ⋂ n, U n := by
    intro q hq
    apply mem_iInter.mpr
    intro n
    exact hAU n (hBA q.val
      ((not_mem_range_pure_iff_le_cofinite q.val).mp q.property) hq n)
  exact (basic_nonempty_of_infinite hB).mono
    ((isClopen_basicSet B).isOpen.subset_interior_iff.mpr hBs)

/-- Nonempty G-deltas in the remainder have infinite interior. -/
theorem infiniteGdeltaInterior : InfiniteGdeltaInterior StoneCechRemainder :=
  nonemptyGdeltaInterior.infinite

/-- The canonical remainder satisfies the open-F-sigma formulation of the F-space condition. -/
theorem disjointOpenFsigmaClosures : DisjointOpenFsigmaClosures StoneCechRemainder :=
  countableSeparation.disjointOpenFsigmaClosures

/-- The remainder has a base of size at most continuum. -/
theorem weightAtMost_continuum : WeightAtMost StoneCechRemainder continuum := by
  refine ⟨range basicSet, isTopologicalBasis_basic, ?_⟩
  calc
    #(range basicSet) ≤ #(Set ℕ) := mk_range_le
    _ = continuum := by rw [mk_set, mk_nat, two_power_aleph0]

/-- Every base for the remainder has at least continuum many members. -/
theorem continuum_le_cardinal_basis {B : Set (Set StoneCechRemainder)}
    (hB : IsTopologicalBasis B) : continuum ≤ #B := by
  classical
  let U (f : ℕ → Bool) := basicSet (range (StoneCechNaturals.branchCode f))
  have hp (f : ℕ → Bool) : branchPoint f ∈ U f := StoneCechNaturals.range_branchCode_mem f
  choose V hVB hpV hVU using fun f : ℕ → Bool ↦ hB.mem_nhds_iff.mp
    ((isClopen_basicSet _).isOpen.mem_nhds (hp f))
  let v : (ℕ → Bool) → B := fun f ↦ ⟨V f, hVB f⟩
  have hi : Function.Injective v := by
    intro f g he
    by_contra hfg
    have hv : V f = V g := congrArg Subtype.val he
    have hp' : branchPoint f ∈ U g := hVU g (hv ▸ hpV f)
    exact disjoint_left.mp (pairwise_disjoint_branch_basic hfg) (hp f) hp'
  calc
    continuum = #(ℕ → Bool) := by simp [two_power_aleph0]
    _ ≤ #B := mk_le_of_injective hi

/-- The canonical remainder has weight exactly continuum. -/
theorem hasWeight_continuum : HasWeight StoneCechRemainder continuum :=
  ⟨weightAtMost_continuum, fun _ ↦ continuum_le_cardinal_basis⟩

end TopologyByExample.StoneCechRemainder
