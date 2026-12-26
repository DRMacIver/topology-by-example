/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.TkachukCpOpenProblems

/-!
# A uniform radius along a compact family in the pointwise topology

Around each function in the family, shrink a cover element and take a basic
cylinder inside it. Halving the radii leaves room to perturb every function
in a smaller cylinder. Compactness then gives one radius for the whole family.

This file was written by Codex (OpenAI's GPT-6 model) working under the direction
of Evgenii Pavlov.
-/

open Set Topology

namespace TopologyByExample.OpenProblems.Resolved.CpOrdinalTubes

private theorem margin {X : Type} {f : X → ℝ} {F : Finset X} {v : X → Set ℝ}
    (h : ∀ x ∈ F, IsOpen (v x) ∧ f x ∈ v x) :
    ∃ r : ℝ, 0 < r ∧ ∀ x ∈ F, Metric.ball (f x) (r + r) ⊆ v x := by
  classical
  induction F using Finset.induction_on with
  | empty => exact ⟨1, one_pos, by simp⟩
  | @insert x F _ ih =>
    obtain ⟨r, hr, hv⟩ := ih fun y hy ↦ h y (Finset.mem_insert_of_mem hy)
    obtain ⟨ho, hx⟩ := h x (Finset.mem_insert_self _ _)
    obtain ⟨s, hs, hu⟩ := Metric.isOpen_iff.mp ho _ hx
    refine ⟨min r (s / 2), lt_min hr (half_pos hs), fun y hy ↦ ?_⟩
    rcases Finset.mem_insert.mp hy with rfl | hy
    · apply Subset.trans _ hu
      apply Metric.ball_subset_ball
      exact (add_le_add (min_le_right _ _) (min_le_right _ _)).trans (add_halves s).le
    exact (Metric.ball_subset_ball (add_le_add (min_le_left _ _) (min_le_left _ _))).trans
      (hv y hy)

/-- On a compact family, all sufficiently small uniform perturbations of
each function lie in an open set with closure inside one cover element. -/
public theorem tubes {X : Type} [TopologicalSpace X] (𝒰 : Set (Set (CpSpace X)))
    (ho : ∀ U ∈ 𝒰, IsOpen U) (hu : ⋃₀ 𝒰 = Set.univ)
    {A : Set (CpSpace X)} (ha : IsCompact A) :
    ∃ ε : ℝ, 0 < ε ∧ ∀ g ∈ A, ∃ O : Set (CpSpace X), IsOpen O ∧
      (∃ U ∈ 𝒰, closure O ⊆ U) ∧
      ∀ h : CpSpace X, (∀ x, |g.val x - h.val x| < ε) → h ∈ O := by
  have hi : IsEmbedding (Subtype.val : CpSpace X → X → ℝ) := ⟨⟨rfl⟩, Subtype.val_injective⟩
  have : T35Space (CpSpace X) := hi.t35Space
  let P (g : CpSpace X) (r : ℝ) := ∃ O : Set (CpSpace X), IsOpen O ∧
    (∃ U ∈ 𝒰, closure O ⊆ U) ∧
    ∀ h : CpSpace X, (∀ x, |g.val x - h.val x| < r) → h ∈ O
  have mono {g : CpSpace X} {r s : ℝ} (hrs : r ≤ s) (hs : P g s) : P g r := by
    obtain ⟨O, hO, hU, h⟩ := hs
    exact ⟨O, hO, hU, fun k hk ↦ h k fun x ↦ (hk x).trans_le hrs⟩
  refine ha.induction_on (p := fun B ↦ ∃ r : ℝ, 0 < r ∧ ∀ g ∈ B, P g r)
    ⟨1, one_pos, by simp⟩ ?_ ?_ ?_
  · rintro B C h ⟨r, hr, hC⟩
    exact ⟨r, hr, fun g hg ↦ hC g (h hg)⟩
  · rintro B C ⟨r, hr, hB⟩ ⟨s, hs, hC⟩
    exact ⟨min r s, lt_min hr hs, fun g hg ↦ hg.elim
      (fun h ↦ mono (min_le_left _ _) (hB g h)) (fun h ↦ mono (min_le_right _ _) (hC g h))⟩
  intro f _
  obtain ⟨U, hU, hf⟩ := mem_sUnion.mp (show f ∈ ⋃₀ 𝒰 by rw [hu]; exact mem_univ _)
  obtain ⟨C, hc, hcl, hcu⟩ := exists_mem_nhds_isClosed_subset ((ho U hU).mem_nhds hf)
  obtain ⟨O, hoc, hO, hfo⟩ := mem_nhds_iff.mp hc
  obtain ⟨V, hv, he⟩ := isOpen_induced_iff.mp hO
  obtain ⟨F, v, h, hs⟩ := isOpen_pi_iff.mp hv f.val ((Set.ext_iff.mp he f).mpr hfo)
  obtain ⟨r, hr, hm⟩ := margin h
  let W := ⋂ x ∈ (F : Set X), {g : CpSpace X | dist (g.val x) (f.val x) < r}
  have hw : IsOpen W := F.finite_toSet.isOpen_biInter fun x _ ↦
    isOpen_lt (((continuous_apply x).comp hi.continuous).dist continuous_const) continuous_const
  have hfw : f ∈ W := mem_iInter₂.mpr fun _ _ ↦ by simp [hr]
  refine ⟨W, mem_nhdsWithin_of_mem_nhds (hw.mem_nhds hfw), r, hr, fun g hg ↦
    ⟨O, hO, ⟨U, hU, (closure_minimal hoc hcl).trans hcu⟩, fun k hk ↦ ?_⟩⟩
  apply (Set.ext_iff.mp he k).mp
  refine hs fun x hx ↦ hm x hx (Metric.mem_ball.mpr ?_)
  have hkg : dist (k.val x) (g.val x) < r := by rw [dist_comm, Real.dist_eq]; exact hk x
  exact (dist_triangle _ (g.val x) _).trans_lt (add_lt_add hkg (mem_iInter₂.mp hg x hx))

end TopologyByExample.OpenProblems.Resolved.CpOrdinalTubes
