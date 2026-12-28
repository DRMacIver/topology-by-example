/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Banach.Selection.Cover.Open
public import TopologyByExample.Theorems.Banach.Selection.Fine
public import TopologyByExample.Theorems.Banach.Selection.Cover.Test

/-!
# A selection characterization of paracompact C-spaces

For a paracompact Hausdorff domain, property C is equivalent to
continuous selection for all relatively closed nonempty convex
values in Gδ subsets of Banach spaces. One convex Gδ in a c₀ space
already suffices to test the domain. Continuous partial selections
extend from closed subsets.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology Metric TopologicalSpace

namespace TopologyByExample.Banach

universe u

variable {X : Type u} [TopologicalSpace X] {E : Type*} [NormedAddCommGroup E]
  [NormedSpace ℝ E] {Y : Set E}

section

variable [ParacompactSpace X] [T2Space X] [CompleteSpace E] {H : X → Set E}

/-- If every fiber contains a convex subset dense in that fiber and
contained in the target, any selection can be perturbed away from
a prescribed closed set missing the target. -/
theorem HasHaverPropertyC.canAvoidClosed (hc : HasHaverPropertyC X)
    (hu : LowerHemicontinuous H) (hcl : ∀ x, IsClosed (H x))
    (hd : ∀ x, ∃ D : Set E, D.Nonempty ∧ Convex ℝ D ∧ D ⊆ Y ∧ closure D = H x) :
    CanAvoidClosed H Y := by
  have hcv (x) : Convex ℝ (H x) := by
    obtain ⟨_, _, h, _, he⟩ := hd x
    exact he ▸ h.closure
  intro A ha hdis f hf hm d hd' hp
  let U (x : X) := ball (f x) (d x) ∩ Aᶜ
  have ho : HasOpenCGraph U := by
    have hb : HasOpenCGraph (fun x ↦ ball (f x) (d x)) :=
      isOpen_lt (continuous_snd.dist (hf.comp continuous_fst)) (hd'.comp continuous_fst)
    exact hb.inter (HasOpenCGraph.const ha.isOpen_compl)
  obtain ⟨g, hg, hmem⟩ := hc.exists_selection_of_convex_dense hu hcv hcl ho fun x ↦ by
    obtain ⟨D, _, hD, hs, he⟩ := hd x
    have hs' : D ⊆ H x := subset_closure.trans he.le
    have h : f x ∈ closure D := he.ge (hm x)
    obtain ⟨v, hv, hv'⟩ := Metric.mem_closure_iff.mp h _ (hp x)
    refine ⟨D ∩ ball (f x) (d x), ⟨v, hv, (dist_comm _ _).trans_lt hv'⟩,
      hD.inter (convex_ball _ _), fun y hy ↦ ?_, fun y hy ↦ ?_⟩
    · exact ⟨hs' hy.1, hy.2, disjoint_left.mp hdis (hs hy.1)⟩
    · exact isOpen_ball.closure_inter ⟨he.ge hy.1, hy.2.1⟩
  exact ⟨g, hg, fun x ↦ (hmem x).1, fun x ↦ (mem_ball.mp (hmem x).2.1).le,
    fun x ↦ (hmem x).2.2⟩

/-- Continuous selections into a Gδ meeting each closed fiber in a
set containing a dense convex subset. The approximation can be as
fine as any prescribed positive continuous tolerance. -/
theorem HasHaverPropertyC.exists_near_selection_into_gdelta (hc : HasHaverPropertyC X)
    (hu : LowerHemicontinuous H) (hcl : ∀ x, IsClosed (H x)) (hg : IsGδ Y)
    (hd : ∀ x, ∃ D : Set E, D.Nonempty ∧ Convex ℝ D ∧ D ⊆ Y ∧ closure D = H x)
    {f : X → E} (hf : Continuous f) (hm : ∀ x, f x ∈ H x)
    {d : X → ℝ} (hd' : Continuous d) (hp : ∀ x, 0 < d x) :
    ∃ g : X → E, Continuous g ∧ (∀ x, g x ∈ H x ∩ Y) ∧ ∀ x, dist (f x) (g x) ≤ d x :=
  (hc.canAvoidClosed hu hcl hd).exists_selection hcl hg hf hm hd' hp

/-- On a paracompact Hausdorff C-space, lower hemicontinuous fields
of relatively closed nonempty convex values in a Gδ subset of a
Banach space have selections. The target itself need not be convex. -/
theorem HasHaverPropertyC.hasRelativeConvexSelections (hc : HasHaverPropertyC X)
    (hg : IsGδ Y) : HasRelativeConvexSelections X Y := by
  intro Φ hl hv
  let D (x : X) : Set E := Subtype.val '' Φ x
  let F (x : X) := closure (D x)
  have hu : LowerHemicontinuous F := by
    apply lowerHemicontinuous_closure
    rw [lowerHemicontinuous_iff_isOpen_inter_nonempty] at hl ⊢
    intro V ho
    simp only [D, image_inter_nonempty_iff]
    exact hl _ (ho.preimage continuous_subtypeVal)
  have hn (x) : (D x).Nonempty := (hv x).1.image _
  have hcv (x) : Convex ℝ (D x) := (hv x).2.2
  have hs (x) : D x ⊆ Y := image_subset_iff.mpr fun y _ ↦ y.property
  obtain ⟨f, hf, hm⟩ := hu.exists_continuous_selection (fun x ↦ (hn x).mono subset_closure)
    (fun x ↦ (hcv x).closure) (fun _ ↦ isClosed_closure)
  obtain ⟨g, hg', hv', _⟩ := hc.exists_near_selection_into_gdelta hu (fun _ ↦ isClosed_closure)
    hg (fun x ↦ ⟨D x, hn x, hcv x, hs x, rfl⟩) hf hm continuous_const (fun _ ↦ zero_lt_one)
  exact ⟨fun x ↦ ⟨g x, (hv' x).2⟩, hg'.subtype_mk _,
    fun x ↦ (hv x).2.1.closure_eq.le (closure_subtype.mpr (hv' x).1)⟩

/-- A single convex Gδ in the c₀ space indexed by rows and a basis
of the domain tests property C. -/
theorem hasHaverPropertyC_iff_basis_test {ι : Type*} [TopologicalSpace ι] [DiscreteTopology ι]
    {B : ι → Set X} (hB : IsTopologicalBasis (range B)) :
    HasHaverPropertyC X ↔ HasRelativeConvexSelections X (CoverSelection.Target ι) :=
  ⟨fun h ↦ h.hasRelativeConvexSelections CoverSelection.isGδ_target,
    CoverSelection.hasHaverPropertyC_of_basis hB⟩

/-- Characterization of property C by relative convex selections. -/
theorem hasHaverPropertyC_iff_convex_gdelta_selections :
    HasHaverPropertyC X ↔
      ∀ (E : Type u) [NormedAddCommGroup E] [NormedSpace ℝ E] [CompleteSpace E],
        ∀ Y : Set E, Convex ℝ Y → IsGδ Y → HasRelativeConvexSelections X Y :=
  ⟨fun h _ _ _ _ _ _ hg ↦ h.hasRelativeConvexSelections hg,
    hasHaverPropertyC_of_convex_gdelta_selections⟩

end

/-- A selection property for relative convex values automatically
extends continuous partial selections on closed subsets. -/
theorem HasRelativeConvexSelections.exists_extension (h : HasRelativeConvexSelections X Y)
    {Φ : X → Set Y} (hu : LowerHemicontinuous Φ)
    (hv : ∀ x, (Φ x).Nonempty ∧ IsClosed (Φ x) ∧ Convex ℝ (Subtype.val '' Φ x : Set E))
    {s : Set X} (hs : IsClosed s) {f : s → Y} (hf : Continuous f) (hm : ∀ a, f a ∈ Φ a.val) :
    ∃ g : X → Y, Continuous g ∧ (∀ x, g x ∈ Φ x) ∧ ∀ a : s, g a = f a := by
  classical
  obtain ⟨g, hg, hmem⟩ := h _ (lowerHemicontinuous_prescribe hu hs hf hm) fun x ↦ by
    split
    · rw [image_singleton]
      exact ⟨singleton_nonempty _, isClosed_singleton, convex_singleton _⟩
    · exact hv x
  refine ⟨g, hg, fun x ↦ ?_, fun a ↦ ?_⟩
  · specialize hmem x
    split at hmem
    · rename_i hx
      rw [mem_singleton_iff.mp hmem]
      exact hm ⟨x, hx⟩
    · exact hmem
  · specialize hmem a.val
    rw [dite_eq_left a.property] at hmem
    exact hmem

end TopologyByExample.Banach
