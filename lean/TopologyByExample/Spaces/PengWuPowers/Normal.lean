/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.PengWuPowers.Support
public import TopologyByExample.Spaces.PengWuPowers.Split
public import TopologyByExample.Spaces.PengWuPowers.ScaledDensity
public import TopologyByExample.Spaces.PengWuPowers.Closed

/-!
# A closed discrete obstruction in dense subspaces of products

Two disjoint open sets in a separable product can already be separated on countably
many coordinates. A split of a closed discrete family meeting the corresponding countable
bases defeats this possibility in the selected power.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology Filter TopologicalSpace
open TopologyByExample.OpenProblems.Solutions.MooreLSpace

namespace TopologyByExample.PengWuPowers

variable {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y]

/-- A normal dense subspace has no closed discrete sequence of length ω₁ when
disjoint open neighbourhoods separate on some countable initial segment. -/
theorem not_normal_of_discrete [SecondCountableTopology Y] [SeparableSpace (Ω → Y)]
    {f : X → Ω → Y} (he : IsEmbedding f) (hd : DenseRange f) {d : Ω → X}
    (hi : Function.Injective d) (hc : ∀ S, IsClosed (d '' S)) : ¬NormalSpace X := by
  have : ∀ γ : Ω, Countable (Iic γ) := fun γ ↦ (OmegaOne.countable_Iic γ).to_subtype
  choose B hB using fun γ : Ω ↦
    countable_iff_exists_subset_range.mp (countable_countableBasis (Iic γ → Y))
  let A (γ : Ω) (m : ℕ) := {ξ | cut γ (f (d ξ)) ∈ B γ m}
  obtain ⟨P, hp, hs⟩ := split_tests A
  intro h
  have disj : Disjoint (d '' P) (d '' Pᶜ) := by
    refine disjoint_left.mpr ?_
    rintro _ ⟨ξ, hξ, rfl⟩ ⟨η, hη, he⟩
    exact hη (hi he ▸ hξ)
  obtain ⟨U, V, ho, hv, hU, hV, hUV⟩ := normal_separation (hc P) (hc Pᶜ) disj
  obtain ⟨W, hw, rfl⟩ := he.toIsInducing.isOpen_iff.mp ho
  obtain ⟨Z, hz, rfl⟩ := he.toIsInducing.isOpen_iff.mp hv
  have hdis : Disjoint W Z := by
    rw [disjoint_iff_inter_eq_empty]
    by_contra hn
    obtain ⟨_, ⟨hx, hy⟩, x, rfl⟩ :=
      (show Dense (range f) from hd).inter_open_nonempty _ (hw.inter hz)
        (ne_empty_iff_nonempty.mp hn)
    exact disjoint_left.mp hUV (show x ∈ f ⁻¹' W from hx) hy
  obtain ⟨γ, hγ⟩ := disjoint_cuts hw hz hdis
  have hit (ξ : Ω) (hξ : ξ ∈ P) : ∃ m, ξ ∈ A γ m ∧ B γ m ⊆ cut γ '' W := by
    have hx : cut γ (f (d ξ)) ∈ cut γ '' W :=
      mem_image_of_mem _ (hU (mem_image_of_mem _ hξ))
    obtain ⟨T, ht, hm, hsub⟩ := (isBasis_countableBasis _).exists_subset_of_mem_open
      hx (open_cut γ _ hw)
    obtain ⟨m, rfl⟩ := hB γ ht
    exact ⟨m, hm, hsub⟩
  choose! u hu ht using hit
  obtain ⟨m, hm⟩ := exists_not_bddAbove_fiber hp u
  have ham : ¬BddAbove (A γ m) := by
    refine fun h ↦ hm (h.mono ?_)
    rintro ξ ⟨hξ, heq⟩
    rw [← show u ξ = m from heq]
    exact hu _ hξ
  obtain ⟨ξ, hξ⟩ := nonempty_of_not_bddAbove hm
  obtain ⟨η, hη, hη'⟩ := hs _ _ ham
  have hsub : B γ m ⊆ cut γ '' W := by
    rw [← show u ξ = m from hξ.2]
    exact ht _ hξ.1
  exact disjoint_left.mp hγ (hsub hη) (mem_image_of_mem _ (hV (mem_image_of_mem _ hη')))

open Cardinal in
theorem Blocks.not_normal {n : ℕ} (B : Blocks n) :
    ¬NormalSpace (Fin (n + 1) → B.group) := by
  have h : #Ω ≤ #(ℕ → Bool) := by
    rw [mk_omegaOne, mk_arrow, lift_id, lift_id, mk_bool, mk_eq_aleph0, two_power_aleph0]
    exact aleph_one_le_continuum
  obtain ⟨e⟩ := h
  have : SeparableSpace (Ω → Fin (n + 1) → ℝ) :=
    OpenProblems.Solutions.CompactAbelian.separableSpace_pi_of_injective e e.injective
  exact not_normal_of_discrete Blocks.rows_embedding B.dense_rows B.point_injective
    B.closed_points

end TopologyByExample.PengWuPowers
