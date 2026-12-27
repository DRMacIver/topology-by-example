/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CDHBernsteinBaire
public import TopologyByExample.Spaces.CDHBernsteinSubsets
public import TopologyByExample.Theorems.RadialMore
public import Mathlib.Analysis.Normed.Module.Connected

/-!
# Sigma connectedness of higher dimensional Bernstein sets

A countable closed partition induces a closed partition on a
cocountable subspace of the ambient space. That subspace is path
connected in dimension greater than one.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.BernsteinGroup

open CDHBernstein Cardinal

variable {V : Type} [NormedAddCommGroup V] [NormedSpace ℝ V] [CompleteSpace V]
  [SeparableSpace V] {X : Set V}

/-- In dimension greater than one every countable closed partition
of a Bernstein set is trivial. -/
theorem sigma (h : Bernstein X) (hr : 1 < Module.rank ℝ V) :
    RadialMore.SigmaConnected X := by
  refine ⟨fun f hf x y ↦ ?_⟩
  choose C hc he using fun n ↦ IsInducing.subtypeVal.isClosed_iff.mp (hf n)
  have hv (z : X) (n : ℕ) : z.val ∈ C n ↔ f z = n :=
    Set.ext_iff.mp (he n) z
  let U : Set V := ⋂ n, (C n)ᶜ
  have hu : U.Countable := by
    have hg : IsGδ U := IsGδ.iInter_of_isOpen fun n ↦ (hc n).isOpen_compl
    have : PolishSpace U := hg.polishSpace
    refine countable_coe_iff.mp (h.compl.countable_model continuous_subtypeVal
      Subtype.val_injective ?_)
    intro p hp
    exact mem_iInter.mp p.property _ ((hv ⟨p.val, hp⟩ _).mpr rfl)
  let I := {ij : ℕ × ℕ // ij.1 ≠ ij.2}
  let D := ⋃ ij : I, C ij.val.1 ∩ C ij.val.2
  have hd : D.Countable := by
    apply countable_iUnion
    intro ij
    refine h.compl.closed_countable ((hc _).inter (hc _)) ?_
    rintro z ⟨hi, hj⟩ hz
    exact ij.property (((hv ⟨z, hz⟩ _).mp hi).symm.trans ((hv ⟨z, hz⟩ _).mp hj))
  let Y := (U ∪ D)ᶜ
  have hs : X ⊆ Y := by
    rintro z hz (hu' | hd')
    · exact mem_iInter.mp hu' _ ((hv ⟨z, hz⟩ _).mpr rfl)
    · obtain ⟨ij, hi, hj⟩ := mem_iUnion.mp hd'
      exact ij.property (((hv ⟨z, hz⟩ _).mp hi).symm.trans ((hv ⟨z, hz⟩ _).mp hj))
  have cover (z : Y) : ∃ n, z.val ∈ C n := by
    by_contra! hn
    exact z.property (Or.inl (mem_iInter.mpr hn))
  choose g hg using cover
  have eqv (z : Y) (n : ℕ) : g z = n ↔ z.val ∈ C n := by
    refine ⟨fun heq ↦ heq ▸ hg z, fun hn ↦ ?_⟩
    by_contra ne
    exact z.property (Or.inr (mem_iUnion.mpr ⟨⟨(g z, n), ne⟩, hg z, hn⟩))
  have closed (n : ℕ) : IsClosed {z | g z = n} := by
    rw [show {z | g z = n} = Subtype.val ⁻¹' C n from Set.ext fun z ↦ eqv z n]
    exact (hc n).preimage continuous_subtypeVal
  have : PathConnectedSpace Y := isPathConnected_iff_pathConnectedSpace.mp
    ((hu.union hd).isPathConnected_compl_of_one_lt_rank hr)
  have key (z : X) : f z = g (inclusion hs z) := (hv z _).mp (hg _)
  exact (key x).trans ((RadialMore.path.out g closed _ _).trans (key y).symm)

/-- The same holds after fewer than continuum many ambient deletions. -/
theorem sigma_delete [Nontrivial V] (h : Bernstein X) (hr : 1 < Module.rank ℝ V)
    {D : Set V} (hd : #D < 𝔠) : RadialMore.SigmaConnected (X \ D : Set V) := by
  have : PerfectSpace V := perfectSpace_of_module ℝ V
  exact sigma (h.delete hd) hr

end TopologyByExample.BernsteinGroup
