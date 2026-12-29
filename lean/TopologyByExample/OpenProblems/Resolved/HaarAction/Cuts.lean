/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.HaarAction.Sections
import Mathlib.Tactic

/-!
# Closing the subgraph and supergraph along the action

Compare a vertical coordinate t to the value of f after translating
the argument by the inverse group element. Close both weak inequalities
in the completion times the line times X. The two sections overlap
over the given group only along the graph of a function.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter TopologicalSpace Topology MeasureTheory
open scoped Pointwise

namespace TopologyByExample.OpenProblems.Resolved.HaarAction

open Opit2Ch38To55

variable {G H X : Type} [Group G] [TopologicalSpace G] [IsTopologicalGroup G]
  [Group H] [TopologicalSpace H] [IsTopologicalGroup H] [TopologicalSpace X]
  (j : G →* H) (act : G → X → X) (f : X → ℝ)

/-- Embed the group coordinate into the completion. -/
def enlarge : (G × Line) × X → (H × Line) × X :=
  Prod.map (Prod.map j id) id

/-- Close one of the two weak inequalities. -/
def cut (R : ℝ → ℝ → Prop) : Set ((H × Line) × X) :=
  closure (enlarge j '' {p | R p.1.2.toAdd (f (act p.1.1⁻¹ p.2))})

variable {j act f}

omit [IsTopologicalGroup G] [IsTopologicalGroup H] in
theorem cut_trace (hj : IsEmbedding j) {R : ℝ → ℝ → Prop}
    (hc : IsClosed {p : (G × Line) × X | R p.1.2.toAdd (f (act p.1.1⁻¹ p.2))})
    {g : G} {t : Line} {x : X} (h : ((j g, t), x) ∈ cut j act f R) :
    R t.toAdd (f (act g⁻¹ x)) := by
  have he : IsEmbedding (enlarge j (X := X)) :=
    (hj.prodMap IsEmbedding.id).prodMap IsEmbedding.id
  have hh := he.isInducing.closure_eq_preimage_closure_image
    (s := {p : (G × Line) × X | R p.1.2.toAdd (f (act p.1.1⁻¹ p.2))})
  rw [hc.closure_eq] at hh
  exact (show ((g, t), x) ∈ _ from hh.symm ▸
    (show ((g, t), x) ∈ enlarge j ⁻¹' cut j act f R from h))

omit [IsTopologicalGroup G] [IsTopologicalGroup H] [TopologicalSpace G] in
theorem covers (hj : Thick j) (act : G → X → X) (f : X → ℝ) (x : X) :
    slice (cut j act f (· ≤ ·)) x ∪ slice (cut j act f (· ≥ ·)) x = univ := by
  refine eq_univ_of_forall fun p ↦ ?_
  have hd : DenseRange (j : G → H) := by
    intro a
    refine mem_closure_iff_nhds.mpr fun V hv ↦ ?_
    obtain ⟨g, hg⟩ := hj a (fun _ ↦ V) (fun _ ↦ hv)
    exact ⟨j g, hg 0, g, rfl⟩
  have hc : IsClosed (cut j act f (· ≤ ·) ∪ cut j act f (· ≥ ·)) :=
    isClosed_closure.union isClosed_closure
  have hd' : DenseRange (enlarge j (X := X)) :=
    (hd.prodMap denseRange_id).prodMap denseRange_id
  refine closure_minimal ?_ hc (hd' (p, x))
  rintro _ ⟨⟨⟨g, t⟩, z⟩, rfl⟩
  rcases le_total t.toAdd (f (act g⁻¹ z)) with h | h
  · exact Or.inl (subset_closure (mem_image_of_mem _ h))
  · exact Or.inr (subset_closure (mem_image_of_mem _ h))

omit [IsTopologicalGroup G] in
theorem cut_moves (j : G →* H) (ha : IsGAction act) (f : X → ℝ)
    (R : ℝ → ℝ → Prop) (g : G) (x : X) :
    slice (cut j act f R) (act g x) = (j g, (1 : Line)) • slice (cut j act f R) x := by
  have h (k : G) : MapsTo
      (fun p : (H × Line) × X ↦ ((j k, (1 : Line)) * p.1, act k p.2))
      (cut j act f R) (cut j act f R) := by
    apply MapsTo.closure _ ((continuous_const.mul continuous_fst).prodMk
      (ha.1.comp (continuous_const.prodMk continuous_snd)))
    rintro _ ⟨⟨⟨l, t⟩, z⟩, ht, rfl⟩
    refine ⟨((k * l, t), act k z), ?_, ?_⟩
    · change R t.toAdd (f (act (k * l)⁻¹ (act k z)))
      rw [← ha.2.2, mul_inv_rev, mul_assoc, inv_mul_cancel, mul_one]
      exact ht
    · simp [enlarge]
  refine Subset.antisymm (fun p hp ↦ mem_smul_set_iff_inv_smul_mem.mpr ?_)
    (smul_set_subset_iff.mpr fun p hp ↦ h g (x := (p, x)) hp)
  have ht := h g⁻¹ (x := (p, act g x)) hp
  change (((j g⁻¹, (1 : Line)) * p), act g⁻¹ (act g x)) ∈ _ at ht
  rw [← ha.2.2, inv_mul_cancel, ha.2.1, map_inv] at ht
  rw [show (j g, (1 : Line))⁻¹ = ((j g)⁻¹, (1 : Line)) from Prod.ext rfl inv_one]
  exact ht

end TopologyByExample.OpenProblems.Resolved.HaarAction
