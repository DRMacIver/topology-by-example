/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.TowerPathsDomain

/-!
# Separation by a partition of the natural labels

For the Nyikos–Soukup–Veličković tower space it suffices to separate pairs
of ordinal sets by a subset of the natural numbers, allowing finitely many
exceptions in each chosen interval.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the
direction of Deklan Webster.
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Resolved.MaximalTraces

open Set Topology TopologicalSpace GammaNSpace

/-- At each point of E there is a left-hand interval missing F. -/
def Avoids (E F : Set OmegaOne) : Prop :=
  ∀ α ∈ E, ∃ g : WithBot OmegaOne, g < α ∧ ∀ β ∈ F, g < β → α < β

/-- Each point of E has an interval whose natural trace lies almost wholly in U. -/
def Covers (A : OmegaOne → Set ℕ) (E : Set OmegaOne) (U : Set ℕ) : Prop :=
  ∀ α ∈ E, ∃ g : WithBot OmegaOne, g < α ∧ ((A α \ lowA A g) \ U).Finite

/-- The combinatorial separation requirement for the tower. -/
def Separates (A : OmegaOne → Set ℕ) : Prop :=
  ∀ E F : Set OmegaOne, Avoids E F → Avoids F E →
    ∃ U : Set ℕ, Covers A E U ∧ Covers A F Uᶜ

variable {A : OmegaOne → Set ℕ} (h : OrdinalCombinatorics.IsIncreasingOmega1Tower A)
include h

private theorem avoids_of_disjoint {s t : Set (GammaN A)} (hd : Disjoint s (closure t)) :
    Avoids (idx ⁻¹' s) (idx ⁻¹' t) := by
  intro α hα
  obtain ⟨⟨g, N⟩, hg, hs⟩ := (hasBasis_nhds_idx h α).mem_iff.mp
    (isClosed_closure.isOpen_compl.mem_nhds (hd.subset_compl_right hα))
  exact ⟨g, hg, fun β hβ hb ↦ lt_of_not_ge fun hba ↦
    hs (idx_mem_basic.mpr ⟨hb, hba⟩) (subset_closure hβ)⟩

private theorem trace_open {s t : Set (GammaN A)} {U : Set ℕ}
    (hd : Disjoint s (closure t)) (hu : Covers A (idx ⁻¹' s) U) :
    ∃ W, IsOpen W ∧ s ⊆ W ∧ Disjoint W t ∧ ∀ n, nat n ∈ W → nat n ∈ s ∨ n ∈ U := by
  let V : Set (GammaN A) := (closure (nat '' Uᶜ))ᶜ
  refine ⟨(V ∪ nat '' (nat ⁻¹' s)) \ closure t,
    (isClosed_closure.isOpen_compl.union (isOpen_image_nat h _)).sdiff isClosed_closure,
    fun x hx ↦ ⟨?_, hd.subset_compl_right hx⟩, disjoint_left.mpr fun _ hw ht ↦
      hw.2 (subset_closure ht), ?_⟩
  · cases x with
    | nat n => exact Or.inr (mem_image_of_mem _ hx)
    | idx α =>
      obtain ⟨g, hg, hf⟩ := hu α hx
      left
      intro hcl
      obtain ⟨_, ⟨n, hn, rfl⟩, he⟩ := (mem_closure_iff_nhds_basis
        (hasBasis_nhds_idx h α)).mp hcl (g, hf.toFinset) hg
      obtain ⟨ha, hb, hc⟩ := nat_mem_basic.mp he
      exact hc (hf.mem_toFinset.mpr ⟨⟨ha, hb⟩, hn⟩)
  rintro n ⟨hn, -⟩
  rcases hn with hv | ⟨m, hm, he⟩
  · exact Or.inr (by_contra fun hc ↦ hv (subset_closure (mem_image_of_mem _ hc)))
  exact Or.inl (he ▸ (show nat m ∈ s from hm))

/-- Lifting just the ordinal pairs suffices for complete normality. -/
theorem completelyNormal_of_separates (hs : Separates A) : CompletelyNormalSpace (GammaN A) := by
  refine ⟨fun s t hst hts ↦ separatedNhds_iff_disjoint.mp ?_⟩
  obtain ⟨U, hu, hv⟩ := hs _ _ (avoids_of_disjoint h hts) (avoids_of_disjoint h hst.symm)
  obtain ⟨W, ho, hw, hd, hf⟩ := trace_open h hts hu
  obtain ⟨Z, hp, hz, he, hg⟩ := trace_open h hst.symm hv
  refine ⟨W, Z, ho, hp, hw, hz, disjoint_left.mpr fun x hx hy ↦ ?_⟩
  obtain ⟨_, ⟨hn, hm⟩, n, rfl⟩ := (dense_range_nat h).inter_open_nonempty _ (ho.inter hp)
    ⟨x, hx, hy⟩
  exact ((hg n hm).resolve_left (disjoint_left.mp hd hn))
    ((hf n hn).resolve_left (disjoint_left.mp he hm))

end TopologyByExample.OpenProblems.Resolved.MaximalTraces
