/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.BranchHedgehog.Outer
public import TopologyByExample.Theorems.CoverGames
import all TopologyByExample.Theorems.CoverGames

/-!
# Large subcovers forced by nearby compact sets

Use a compact space of indices. Each index has an escaping
sequence whose tails meet all nearby compact sets, with the
index itself excepted. Every compact subset then has an open
neighbourhood containing just finitely many indexed sets.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.BranchHedgehog

open Cardinal CoverGames

universe u

variable {X P : Type u} [TopologicalSpace X] [TopologicalSpace P] [CompactSpace P]
  {a : P → ℕ → X} {C : P → Set X}
  (he : ∀ i y, ∃ U : Set X, IsOpen U ∧ y ∈ U ∧ ∀ᶠ n in atTop, a i n ∉ U)
  (hc : ∀ i : P, ∀ n : ℕ, ∀ᶠ j in 𝓝 i, j ≠ i → ∃ m ≥ n, a i m ∈ C j)

include he hc

theorem few_compact_sets {K : Set X} (hk : IsCompact K) :
    ∃ U, IsOpen U ∧ K ⊆ U ∧ {j | C j ⊆ U}.Finite := by
  have h (i : P) : ∃ V ∈ 𝓝 i, IsOpen V ∧ ∃ U : Set X, IsOpen U ∧ K ⊆ U ∧
      ∀ j ∈ V, C j ⊆ U → j = i := by
    obtain ⟨U, hu, hs, ht⟩ := escape_compact (he i) hk
    obtain ⟨n, hn⟩ := eventually_atTop.mp ht
    obtain ⟨V, hv, ho, hi⟩ := mem_nhds_iff.mp (hc i n)
    refine ⟨V, ho.mem_nhds hi, ho, U, hu, hs, fun j hj hm ↦ ?_⟩
    by_contra hne
    obtain ⟨m, hmn, hx⟩ := hv hj hne
    exact hn m hmn (hm hx)
  choose V hn hv U hu hs ha using h
  obtain ⟨F, hf⟩ := isCompact_univ.elim_finite_subcover V hv
    (fun i _ ↦ mem_iUnion.mpr ⟨i, mem_of_mem_nhds (hn i)⟩)
  refine ⟨⋂ i ∈ F, U i, isOpen_biInter_finset fun i _ ↦ hu i,
    subset_iInter₂ fun i _ ↦ hs i, F.finite_toSet.subset ?_⟩
  intro j hj
  obtain ⟨i, hi, hm⟩ := mem_iUnion₂.mp (hf (mem_univ j))
  exact (ha i j hm (Subset.trans hj (iInter₂_subset i hi))).symm ▸ hi

theorem large_k_cover (hp : ℵ₀ < #P) (hk : ∀ i, IsCompact (C i)) :
    ∃ A : Set (Set X), Legal .compact A ∧
      ∀ B ⊆ A, Covers .compact B → #P ≤ #B := by
  let A := {U : Set X | IsOpen U ∧ {j | C j ⊆ U}.Finite}
  have hcov : Covers .compact A := by
    intro K h
    obtain ⟨U, hu, hs, hf⟩ := few_compact_sets he hc h
    exact ⟨U, ⟨hu, hf⟩, hs⟩
  refine ⟨A, ⟨?_, fun _ h ↦ h.1, ?_, hcov⟩, ?_⟩
  · obtain ⟨U, hu, -⟩ := hcov ∅ isCompact_empty
    exact ⟨U, hu⟩
  · intro _ h
    have hf : (Set.univ : Set P).Finite := h.2.subset (fun _ _ ↦ subset_univ _)
    exact hp.not_ge (by simpa using le_aleph0_iff_set_countable.mpr hf.countable)
  intro B hba ht
  let L (U : B) := {j | C j ⊆ U.val}
  have hbound : (⨆ U, #(L U)) ≤ ℵ₀ :=
    ciSup_le' fun U ↦ le_aleph0_iff_set_countable.mpr (hba U.property).2.countable
  have hfull : ⋃ U, L U = Set.univ := by
    apply eq_univ_of_forall
    intro i
    obtain ⟨U, hu, hm⟩ := ht _ (hk i)
    exact mem_iUnion.mpr ⟨⟨U, hu⟩, hm⟩
  by_contra! hlt
  have h := (mk_iUnion_le L).trans_lt (mul_lt_of_lt hp.le hlt (hbound.trans_lt hp))
  rw [hfull, mk_univ] at h
  exact h.false

end TopologyByExample.BranchHedgehog
