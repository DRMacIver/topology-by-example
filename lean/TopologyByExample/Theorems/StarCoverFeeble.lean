/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.StarCoverImages
public import TopologyByExample.Theorems.FeebleCompactness
import Mathlib.Tactic.TypeStar

/-!
# Star-compactness and feeble compactness

In a T₁ space a cover can force every member through a given point to lie
in a prescribed open set, for a locally finite sequence of such sets.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.StarCover

variable {X Y ι : Type*} [TopologicalSpace X] [TopologicalSpace Y] {b : ClosureCoverSize}

/-- A pointwise refinement for a sequence of open sets. -/
private theorem exists_refined_nhd [T1Space X] (U : ℕ → Set X) (ho : ∀ n, IsOpen (U n))
    (u : ℕ → X) (hu : ∀ n, u n ∈ U n) (x : X) (V : Set X) (hv : V ∈ 𝓝 x)
    (hf : ∀ᶠ n in atTop, ¬ (V ∩ U n).Nonempty) :
    ∃ W : Set X, IsOpen W ∧ x ∈ W ∧ (∀ᶠ n in atTop, ¬ (W ∩ U n).Nonempty) ∧
      ∀ n, u n ∈ W → W ⊆ U n := by
  classical
  obtain ⟨N, hn⟩ := eventually_atTop.1 hf
  let A (n : ℕ) := if x = u n then U n else ({u n} : Set X)ᶜ
  have ha (n : ℕ) : IsOpen (A n) := by
    unfold A
    split
    · exact ho n
    exact isClosed_singleton.isOpen_compl
  have hxa (n : ℕ) : x ∈ A n := by
    unfold A
    split
    · exact ‹x = u n›.symm ▸ hu n
    exact ‹x ≠ u n›
  let W := interior V ∩ ⋂ n ∈ Finset.range N, A n
  have hs : W ⊆ V := fun _ h ↦ interior_subset h.1
  refine ⟨W, isOpen_interior.inter (isOpen_biInter_finset fun n _ ↦ ha n),
    ⟨mem_interior_iff_mem_nhds.mpr hv, mem_iInter₂.mpr fun n _ ↦ hxa n⟩,
    hf.mono (fun _ h ⟨z, hw, hz⟩ ↦ h ⟨z, hs hw, hz⟩), ?_⟩
  intro n hm
  have hlt : n < N := lt_of_not_ge fun h ↦ hn n h ⟨u n, hs hm, hu n⟩
  have hw : W ⊆ A n := fun _ h ↦ mem_iInter₂.mp h.2 n (Finset.mem_range.mpr hlt)
  unfold A at hw
  split at hw
  · exact hw
  exact (hw hm (mem_singleton _)).elim

/-- In a T₁ space star-compactness implies feeble compactness. -/
theorem StarCompact.feeblyCompact [T1Space X] (h : StarCompact X) : FeeblyCompactSpace X := by
  intro U ho hn
  by_contra hno
  choose u hu using hn
  let G : Set (Set X) := {W | IsOpen W ∧ (∀ᶠ n in atTop, ¬ (W ∩ U n).Nonempty) ∧
    ∀ n, u n ∈ W → W ⊆ U n}
  have hG : ⋃₀ G = univ := by
    refine eq_univ_of_forall fun x ↦ ?_
    have hx : ¬ ∀ V ∈ 𝓝 x, ∃ᶠ n in atTop, (V ∩ U n).Nonempty :=
      fun he ↦ hno ⟨x, he⟩
    obtain ⟨V, hv⟩ := not_forall.mp hx
    obtain ⟨hv, hv'⟩ := not_imp.mp hv
    obtain ⟨W, hw, hm, hf, he⟩ := exists_refined_nhd U ho u hu x V hv (not_frequently.mp hv')
    exact mem_sUnion.mpr ⟨W, ⟨hw, hf, he⟩, hm⟩
  obtain ⟨S, hs, hfin, he⟩ := h G (fun _ hw ↦ hw.1) hG
  have hall : ∀ᶠ n in atTop, ∀ W ∈ S, ¬ (W ∩ U n).Nonempty :=
    (eventually_all_finite (show S.Finite from hfin)).mpr fun _ hw ↦ (hs hw).2.1
  obtain ⟨n, hmiss⟩ := hall.exists
  obtain ⟨V, hv, hm, W, hw, z, hz, hz'⟩ :=
    mem_family_star.mp (he.symm ▸ mem_univ (u n) : u n ∈ star (⋃₀ S) G)
  exact hmiss W hw ⟨z, hz', hv.2.2 n hm hz⟩

/-- Real-valued images allow the T₁ hypothesis to be dropped for pseudocompactness. -/
theorem StarCompact.pseudocompact (h : StarCompact X) : PseudocompactSpace X := by
  refine ⟨fun f ↦ ?_⟩
  have hi : StarCompact (range f) := FamilyStar.image h
    f.continuous.rangeFactorization rangeFactorization_surjective
  have hp := hi.feeblyCompact.pseudocompact
  have hb := hp.bddAbove_and_bddBelow_range (⟨Subtype.val, continuous_subtypeVal⟩ :
    C(range f, ℝ))
  have hs : range f ⊆ range (Subtype.val : range f → ℝ) := fun y hy ↦ ⟨⟨y, hy⟩, rfl⟩
  exact ⟨hb.1.mono hs, hb.2.mono hs⟩

end TopologyByExample.StarCover
