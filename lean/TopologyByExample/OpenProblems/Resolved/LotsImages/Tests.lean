/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.TkachukCpOpenProblems
import TopologyByExample.OpenProblems.Resolved.CpProjectiveProjection
import TopologyByExample.OpenProblems.Resolved.TkachukCpOpenProblems

/-!
# Reading separated outcomes on pointwise function spaces

Given two disjoint closed sets in a compact image of a pointwise function space,
one sequence of points of the domain suffices to distinguish the two outcomes.
Each positive outcome has a finite test on these points excluding the negative one.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

open Set Cardinal Topology Filter TopologicalSpace

namespace TopologyByExample.OpenProblems.Resolved.LotsImages

noncomputable section

/-- Finite tests on sequences of real values. -/
public abbrev Test := Σ F : Finset ℕ, F → countableBasis ℝ

/-- A sequence passes a test if its specified terms lie in the prescribed open sets. -/
@[expose] public def accepts (t : Test) (z : ℕ → ℝ) : Prop :=
  ∀ j : t.1, z j.val ∈ (t.2 j).val

private theorem test_of_open {O : Set (ℕ → ℝ)} (ho : IsOpen O)
    {z : ℕ → ℝ} (hz : z ∈ O) : ∃ t : Test, accepts t z ∧ ∀ w, accepts t w → w ∈ O := by
  obtain ⟨F, A, ha, hs⟩ := isOpen_pi_iff.mp ho z hz
  choose B hb hz' hs' using fun i : F ↦
    (isBasis_countableBasis ℝ).exists_subset_of_mem_open (ha i i.property).2 (ha i i.property).1
  exact ⟨⟨F, fun i ↦ ⟨B i, hb i⟩⟩, hz', fun _ hw ↦
    hs (fun i hi ↦ hs' ⟨i, hi⟩ (hw ⟨i, hi⟩))⟩

variable {K L : Type} [TopologicalSpace K] [T35Space K] [Nonempty K]
    [TopologicalSpace L] [CompactSpace L] [T2Space L]

/-- All positive outcomes can be detected by finite tests drawn from
a single sequence of coordinates. -/
public theorem separate {f : CpSpace K → L} (hf : Continuous f)
    {A B : Set L} (ha : IsClosed A) (hb : IsClosed B) (hd : Disjoint A B) :
    ∃ s : ℕ → K, ∃ T : Set Test,
      (∀ g, f g ∈ A → ∃ t ∈ T, accepts t (g.val ∘ s)) ∧
      ∀ g, f g ∈ B → ∀ t ∈ T, ¬ accepts t (g.val ∘ s) := by
  classical
  obtain ⟨U, V, hu, hv, hau, hbv, huv⟩ := normal_separation ha hb hd
  have he := CpProjective.dense_cp (X := K)
  obtain ⟨W, hw, heq⟩ := he.isInducing.isOpen_iff.mp (hu.preimage hf)
  obtain ⟨D, hc, hD⟩ := Solutions.TbeOp0838.support_open hw
  let x : K := Classical.arbitrary K
  obtain ⟨s, hs⟩ := (hc.insert x).exists_eq_range (insert_nonempty x D)
  have hp (i : D) : ∃ n, s n = i.val :=
    show i.val ∈ range s by rw [← hs]; exact mem_insert_of_mem _ i.property
  choose p hp' using hp
  let T := {t : Test | ∀ g, f g ∈ B → ¬ accepts t (g.val ∘ s)}
  refine ⟨s, T, fun g hg ↦ ?_, fun g hg _ ht ↦ ht g hg⟩
  let patch (z : ℕ → ℝ) (k : K) := if h : k ∈ D then z (p ⟨k, h⟩) else g.val k
  have hpatch : Continuous patch := by
    refine continuous_pi fun k ↦ ?_
    by_cases h : k ∈ D
    · simp only [patch, dite_eq_left h]
      exact continuous_apply _
    · simp only [patch, dite_eq_right h]
      exact continuous_const
  have hagree (d : CpSpace K) : EqOn d.val (patch (d.val ∘ s)) D := by
    intro i hi
    simp only [patch, dite_eq_left hi, Function.comp_apply, hp']
  have hW : (g.val ∘ s) ∈ patch ⁻¹' W := by
    have hid : patch (g.val ∘ s) = g.val := by
      funext k
      by_cases h : k ∈ D
      · exact (hagree g h).symm
      · simp [patch, h]
    rw [mem_preimage, hid]
    change g ∈ Subtype.val ⁻¹' W
    rw [heq]
    exact hau hg
  obtain ⟨t, ht, ht'⟩ := test_of_open (hw.preimage hpatch) hW
  refine ⟨t, ?_, ht⟩
  intro d hd' htest
  have hcl : d.val ∈ closure W := hD _ (ht' _ htest) _ (hagree d)
  have hcl' : d ∈ closure (Subtype.val ⁻¹' W) := by
    rw [he.isInducing.closure_eq_preimage_closure_image]
    exact closure_minimal (he.dense.subset_closure_image_preimage_of_isOpen hw)
      isClosed_closure hcl
  rw [heq] at hcl'
  obtain ⟨u, h₁, h₂⟩ := mem_closure_iff.mp hcl' _ (hv.preimage hf) (hbv hd')
  exact disjoint_left.mp huv h₂ h₁

end

end TopologyByExample.OpenProblems.Resolved.LotsImages
