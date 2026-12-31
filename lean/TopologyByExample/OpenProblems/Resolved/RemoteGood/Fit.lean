/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.RemoteGood.Fresh
import Mathlib.Tactic

/-!
# Meeting dense requirements on arrays of opens

A requirement is dense if every array of nonempty opens has a refinement
satisfying it. Fulfil the requirements in turn, each time choosing a
column hitting the intersection corresponding to each earlier finite list
on sufficiently many rows. Shrinking the chosen column preserves these
intersections.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter TopologicalSpace Topology

namespace TopologyByExample.OpenProblems.Resolved.RemoteGood

open Cardinal hiding univ

variable {J L X : Type} [TopologicalSpace X] [Nonempty X]

/-- A nonempty open set. -/
abbrev Zone (X : Type) [TopologicalSpace X] := {U : Set X // IsOpen U ∧ U.Nonempty}

/-- Rows with a common point in the opens for a finite list of requirements. -/
def fits (W : L → J → Zone X) (s : Finset L) : Set J :=
  {j | ∃ x, ∀ b ∈ s, x ∈ (W b j).val}

theorem intersection (W : L → J → Zone X) (s : Finset L) (j : J) :
    ∃ U : Zone X, j ∈ fits W s → ∀ x ∈ U.val, ∀ b ∈ s, x ∈ (W b j).val := by
  by_cases h : j ∈ fits W s
  · obtain ⟨x, hx⟩ := h
    have ho := isOpen_biInter_finset (s := s) (f := fun b ↦ (W b j).val)
      (fun b _ ↦ (W b j).property.1)
    exact ⟨⟨_, ho, x, mem_iInter₂.mpr hx⟩, fun _ _ hy ↦ mem_iInter₂.mp hy⟩
  exact ⟨⟨univ, isOpen_univ, univ_nonempty⟩, fun h' ↦ (h h').elim⟩

variable [Infinite J] {μ : Cardinal.{0}}

theorem next_open [LinearOrder L] (v : J → L × Set J → Zone X)
    (hm : ℵ₀ ≤ μ) (hb : #(Zone X) ≤ μ) (hj : μ ≤ #J)
    (a : L) (ha : #(Iio a) < #(Set J)) (R : (J → Zone X) → Prop)
    (refines : ∀ V : J → Zone X, ∃ W, R W ∧ ∀ j, (W j).val ⊆ (V j).val)
    (W : L → J → Zone X) :
    ∃ V, R V ∧ ∀ s : Finset L, (∀ b ∈ s, b < a) → Rich μ v s (fits W s) →
      Rich μ v (insert a (s : Set L))
        {j | ∃ x ∈ (V j).val, ∀ b ∈ s, x ∈ (W b j).val} := by
  choose g hg using intersection W
  obtain ⟨c, hc⟩ := fresh (v := v) hm hb hj a ha (fits W) g
  obtain ⟨V, hv, hs⟩ := refines fun j ↦ v j (a, c)
  refine ⟨V, hv, fun s hsa hr ↦ (hc s hsa hr).mono ?_⟩
  rintro j ⟨hjw, he⟩
  obtain ⟨x, hx⟩ := (V j).property.2
  have hx' : x ∈ (v j (a, c)).val := hs j hx
  change v j (a, c) = g s j at he
  rw [he] at hx'
  exact ⟨x, hx, hg s j hjw x hx'⟩

/-- Meet all the requirements, retaining arbitrarily many rows on finite lists. -/
theorem simultaneous (v : J → L × Set J → Zone X)
    (hv : Rich μ v ∅ univ) (hm : ℵ₀ ≤ μ) (hb : #(Zone X) ≤ μ) (hj : μ ≤ #J)
    (hl : #L ≤ #(Set J)) (R : L → (J → Zone X) → Prop)
    (refines : ∀ a (V : J → Zone X), ∃ W, R a W ∧ ∀ j, (W j).val ⊆ (V j).val) :
    ∃ U : L → J → Zone X, (∀ a, R a (U a)) ∧
      ∀ s : Finset L, Rich μ v s (fits U s) := by
  classical
  obtain ⟨lo, wf, ho⟩ := exists_ord_eq_type_lt L
  let prior (a : L) (G : ∀ b < a, J → Zone X) (b : L) (j : J) : Zone X :=
    if h : b < a then G b h j else ⟨univ, isOpen_univ, univ_nonempty⟩
  choose f hf hd using fun a G ↦ next_open v hm hb hj a ((mk_Iio_lt a ho).trans_le hl)
    (R a) (refines a) (prior a G)
  let U : L → J → Zone X := WellFoundedLT.fix f
  have he (a : L) : U a = f a (fun b _ ↦ U b) := by
    conv_lhs => unfold U; rw [WellFoundedLT.fix_eq]
  refine ⟨U, fun a ↦ by rw [he]; exact hf a _, ?_⟩
  intro s
  induction s using Finset.induction_on_max with
  | empty =>
    have hfit : fits U ∅ = univ := by ext; simp [fits]
    simpa only [Finset.coe_empty, hfit] using hv
  | insert a s hs ih =>
    let W := prior a (fun b _ ↦ U b)
    have hw (b) (hb : b ∈ s) (j) : W b j = U b j := by simp [W, prior, hs b hb]
    have hsub : fits U s ⊆ fits W s := by
      rintro j ⟨x, hx⟩
      exact ⟨x, fun b hb ↦ by rw [hw b hb]; exact hx b hb⟩
    rw [Finset.coe_insert]
    apply (hd a (fun b _ ↦ U b) s hs (ih.mono hsub)).mono
    rintro j ⟨x, hx, hx'⟩
    refine ⟨x, fun b hb ↦ ?_⟩
    rcases Finset.mem_insert.mp hb with rfl | h
    · rw [he]
      exact hx
    rw [← hw b h]
    exact hx' b h

end TopologyByExample.OpenProblems.Resolved.RemoteGood
