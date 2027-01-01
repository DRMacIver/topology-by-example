/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Wip.LiphamComplexity.Diagonal
public import TopologyByExample.Wip.LiphamComplexity.Cuts

/-!
# The positions of marks in a closed region

Map the remaining region into the binary cube on all its clopens. The part of
a marked fibre at a single position is finite. If a family of cuts cannot be
refined by a countable list of infinite sets of positions, a continuous spatial
choice would omit only finitely many marks.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

open Set Topology TopologicalSpace MeasureTheory

namespace TopologyByExample.LiphamComplexity

open Refinement

variable {X : Type*} [TopologicalSpace X] {d : ℕ → X}

namespace Anchors

/-- The closed part where the choice of cut can still vary. -/
abbrev rest (a : Anchors d) := (a.left ∪ a.right)ᶜ

/-- The compact cube distinguishing the quasicomponents of the remaining region. -/
abbrev Cube (a : Anchors d) := Clopens a.rest → Bool

open scoped Classical in
/-- A point records which clopens contain it. -/
noncomputable def position (a : Anchors d) (x : a.rest) (H : Clopens a.rest) : Bool :=
  decide (x ∈ H)

theorem continuous_position (a : Anchors d) : Continuous a.position := by
  classical
  refine continuous_pi fun H ↦ (continuous_bool_rng true).mpr ?_
  convert H.isClopen using 1
  ext
  simp [position]

/-- The singleton position of a mark, empty if the mark is in one of the anchors. -/
noncomputable def mark (a : Anchors d) (i : ℕ) : Set a.Cube :=
  a.position '' {x : a.rest | x.val = d i}

theorem finite_mark (a : Anchors d) (i : ℕ) : (a.mark i).Finite := by
  apply Set.Finite.image
  exact Set.Subsingleton.finite fun _ hx _ hy ↦ Subtype.ext
    ((show _ = d i from hx).trans (Eq.symm hy))

/-- A bound on indices in the same quasicomponent as the given mark. -/
noncomputable def stop (a : Anchors d) (i : ℕ) := (a.split (i + 1)).choose

theorem lt_stop (a : Anchors d) {y : a.Cube} {i j : ℕ}
    (hi : y ∈ a.mark i) (hj : y ∈ a.mark j) : j < a.stop i := by
  classical
  by_contra! hn
  obtain ⟨H, hc, h₁, h₂⟩ := (a.split (i + 1)).choose_spec.2 (j + 1)
  obtain ⟨x, hx, rfl⟩ := hi
  obtain ⟨w, hw, he⟩ := hj
  let G : Clopens a.rest := ⟨H, hc⟩
  have h : w ∉ G := h₂ j hn (Nat.lt_succ_self _) hw
  have h' : x ∈ G := h₁ i (Nat.lt_succ_self _) hx
  have he' := congrFun he G
  simp [position, h, h'] at he'

theorem finite_fibre (a : Anchors d) (y : a.Cube) : {i | y ∈ a.mark i}.Finite := by
  rcases eq_empty_or_nonempty {i | y ∈ a.mark i} with h | ⟨i, hi⟩
  · rw [h]
    exact finite_empty
  · exact (finite_Iio (a.stop i)).subset fun _ hj ↦ a.lt_stop hi hj

/-- Positions occupied by some mark of colour b. -/
def active (a : Anchors d) (b : Bool) (c : Colouring) : Set a.Cube :=
  {y | ∃ i, y ∈ a.mark i ∧ c i = b}

private noncomputable def graphs (a : Anchors d) (b : Bool) {p : Param → Colouring}
    (hp : Continuous p) : Graphs (a.active b ∘ p) where
  rel i := {z | p z i = b} ×ˢ a.mark i
  closed i := (isClosed_eq ((continuous_apply i).comp hp) continuous_const).prod
    (a.finite_mark i).isClosed
  unique _ _ _ _ h h' := by
    obtain ⟨x, hx, rfl⟩ := h.2
    obtain ⟨y, hy, rfl⟩ := h'.2
    exact congrArg _ (Subtype.ext ((show _ = d _ from hx).trans (Eq.symm hy)))
  exact_iff z y := by simp [active, and_comm]

/-- Every analytic parametrisation of cuts gives a countable refinement of
its active positions by infinite sets. -/
theorem small (a : Anchors d) (b : Bool)
    (hx : ∀ F : Set X, F.Finite → F ⊆ range d → IsPreconnected Fᶜ)
    {p : Param → Colouring} (hp : Continuous p)
    {U V : Set (Param × X)} (hu : IsOpen U) (hv : IsOpen V)
    (ha : ∀ z, a.Allows b (p z) {x | (z, x) ∈ U} {x | (z, x) ∈ V}) :
    Small (a.active b ∘ p) univ := by
  by_contra h
  obtain ⟨f, hf, he⟩ := (a.graphs b hp).finite_coincidences h
  let F := (⋃ y ∈ {y | y ∈ a.active b (p (f y))}, {i | y ∈ a.mark i})
  have hF : F.Finite := he.biUnion fun y _ ↦ a.finite_fibre y
  obtain ⟨x, hx', hom⟩ := omitted a.left_open a.right_open a.left_ne a.right_ne
    hu hv (fun z ↦ ⟨(ha z).1, (ha z).2.1, (ha z).2.2.1⟩)
    (f ∘ a.position) (hf.comp a.continuous_position)
    (show d '' F ∩ a.rest ⊆ a.rest from inter_subset_right)
    (hx _ ((hF.image d).inter_of_left _) (inter_subset_left.trans (image_subset_range _ _)))
  obtain ⟨i, hi, hi'⟩ := (ha (f (a.position x))).2.2.2 _ hom
  have hmark : a.position x ∈ a.mark i := ⟨x, hi, rfl⟩
  have hmem : i ∈ F := mem_iUnion₂.mpr ⟨a.position x, ⟨i, hmark, hi'⟩, hmark⟩
  exact hx' ⟨⟨i, hmem, hi.symm⟩, x.property⟩

private noncomputable def first (a : Anchors d) (y : a.Cube) := sInf {i | y ∈ a.mark i}

/-- The resulting countably many infinite index sets have a uniform bound
on where to look for an index of the specified colour, depending only on
the anchor and the original index. -/
theorem index_sets (a : Anchors d) (b : Bool)
    (hx : ∀ F : Set X, F.Finite → F ⊆ range d → IsPreconnected Fᶜ)
    {p : Param → Colouring} (hp : Continuous p)
    {U V : Set (Param × X)} (hu : IsOpen U) (hv : IsOpen V)
    (ha : ∀ z, a.Allows b (p z) {x | (z, x) ∈ U} {x | (z, x) ∈ V}) :
    ∃ D : Set (Set ℕ), D.Countable ∧ ∀ z, ∃ A ∈ D, A.Infinite ∧
      ∀ i ∈ A, ∃ j ∈ Ico i (a.stop i), p z j = b := by
  obtain ⟨B, hb, hi, h⟩ := a.small b hx hp hu hv ha
  refine ⟨(image a.first) '' B, hb.image _, fun z ↦ ?_⟩
  obtain ⟨C, hc, hs⟩ := h z (mem_univ z)
  have hm (y) (hy : y ∈ C) : y ∈ a.mark (a.first y) := by
    obtain ⟨i, hy', -⟩ := hs hy
    exact Nat.sInf_mem (s := {i | y ∈ a.mark i}) ⟨i, hy'⟩
  refine ⟨a.first '' C, mem_image_of_mem _ hc, ?_, ?_⟩
  · intro hf
    exact hi C hc ((hf.biUnion fun i _ ↦ a.finite_mark i).subset fun y hy ↦
      mem_iUnion₂.mpr ⟨a.first y, mem_image_of_mem _ hy, hm y hy⟩)
  · rintro _ ⟨y, hy, rfl⟩
    obtain ⟨i, hi', he⟩ := hs hy
    exact ⟨i, ⟨Nat.sInf_le hi', a.lt_stop (hm y hy) hi'⟩, he⟩

end Anchors
end TopologyByExample.LiphamComplexity
