/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module


public import TopologyByExample.OpenProblems.Resolved.MaskAction.State
import Mathlib.Tactic

/-!
# Extending countable trees of masks

Fix compatible masks on a countable set of nodes closed under parents.
There are enough spare children to complete the state. We do this for a
convergent sequence including its limit, to preserve continuous variation.

This file was written by Codex (OpenAI's AI model) working under the
direction of David R. MacIver.
-/

open Set Filter Topology Function

namespace TopologyByExample.OpenProblems.Resolved.MaskAction

open TopologicalSpace

@[expose] public section

variable {G : Type} [Group G] [TopologicalSpace G]

/-- Shrink a neighborhood to a clopen one. -/
theorem refine_clopen {X : Type} [TopologicalSpace X] [ZeroDimensionalSpace X]
    {x : X} {U : Set X} (h : U ∈ 𝓝 x) : ∃ A, IsClopen A ∧ x ∈ A ∧ A ⊆ U :=
  (zeroDimensionalSpace_iff_isTopologicalBasis_isClopen.mp inferInstance).mem_nhds_iff.mp h

open Classical in
/-- A discrete bit recording membership in a set. -/
noncomputable def mark {X : Type} (A : Set X) (x : X) : Bool := decide (x ∈ A)

theorem mark_continuous {X : Type} [TopologicalSpace X] {A : Set X}
    (ha : IsClopen A) : Continuous (mark A) := by
  apply continuous_iff_continuousAt.mpr
  intro x
  apply tendsto_nhds_of_eventually_eq
  by_cases hx : x ∈ A
  · filter_upwards [ha.isOpen.mem_nhds hx] with y hy
    simp [mark, hx, hy]
  · filter_upwards [ha.isClosed.isOpen_compl.mem_nhds hx] with y hy
    simp [mark, hx, show y ∉ A from hy]

private def Fits (j : Tag G) (p : G × Z → Bool) : Prop :=
  IsClopen j.patch ∧ ∀ a ∈ j.patch, ∀ u ∈ j.around.val, p (u * a.1, a.2) = j.color

open Classical in
private noncomputable def fill (C : Set (Node G)) (p : Z → State G) :
    Node G → G × Z → Bool
  | [] => if [] ∈ C then fun a => p a.2 [] a.1 else fun _ => false
  | j :: i => if j :: i ∈ C then fun a => p a.2 (j :: i) a.1 else
      if Fits j (fill C p i) then mark j.patch else fun _ => false

private theorem fill_of_mem {C : Set (Node G)} (p : Z → State G) (i : Node G)
    (hi : i ∈ C) : fill C p i = fun a => p a.2 i a.1 := by
  cases i <;> rw [fill, ite_eq_left hi]

private theorem continuous_fill {C : Set (Node G)} {p : Z → State G}
    (hc : ∀ i ∈ C, Continuous (fun a : G × Z => p a.2 i a.1))
    (i : Node G) : Continuous (fill C p i) := by
  by_cases hi : i ∈ C
  · rw [fill_of_mem p i hi]
    exact hc i hi
  cases i with
  | nil => rw [fill, ite_eq_right hi]; exact continuous_const
  | cons j i =>
    rw [fill, ite_eq_right hi]
    split
    · exact mark_continuous (show Fits j _ from ‹_›).1
    · exact continuous_const

private theorem allowed_fill {C : Set (Node G)} {p : Z → State G}
    (ht : Tree C) (hp : ∀ z, ValidOn C (p z)) (z : Z) (i : Node G) (j : Tag G) :
    Allowed j (fun t => fill C p (j :: i) (t, z)) (fun t => fill C p i (t, z)) := by
  by_cases h : j :: i ∈ C
  · rw [fill_of_mem p _ h, fill_of_mem p _ (ht i j h)]
    exact (hp z).2 i j h
  rw [fill, ite_eq_right h]
  intro t hh
  by_cases hj : Fits j (fill C p i)
  · rw [ite_eq_left hj] at hh
    exact hj.2 (t, z) (by simpa [mark] using hh)
  · simp [hj] at hh

variable [IsTopologicalGroup G] [ZeroDimensionalSpace G]

private theorem witness {C : Set (Node G)} (hc : C.Countable)
    {p : Z → State G} (hp : ∀ i ∈ C, Continuous (fun a : G × Z => p a.2 i a.1))
    (i : Node G) (a : G × Z) : ∃ j, fill C p (j :: i) a = true := by
  let f := fill C p i
  have hf : Continuous f := continuous_fill hp i
  have h : Continuous (fun q : G × (G × Z) => f (q.1 * q.2.1, q.2.2)) :=
    hf.comp ((continuous_fst.mul (continuous_fst.comp continuous_snd)).prodMk
      (continuous_snd.comp continuous_snd))
  have hv : {q : G × (G × Z) | f (q.1 * q.2.1, q.2.2) = f a} ∈ 𝓝 (1, a) :=
    (h.continuousAt (x := (1, a))).preimage_mem_nhds
      ((isOpen_discrete ({f a} : Set Bool)).mem_nhds (by simp))
  obtain ⟨U, hu, V, hv, hsub⟩ := mem_nhds_prod_iff.mp hv
  obtain ⟨A, ha, hx, hs⟩ := refine_clopen hv
  let j (r : ℝ) : Tag G := ⟨f a, ⟨U, hu⟩, A, r⟩
  obtain ⟨r, hr⟩ : ∃ r : ℝ, j r :: i ∉ C := by
    by_contra! bad
    have hcount : (univ : Set ℝ).Countable := by
      let label : Node G → ℝ := fun l => (l.head?.map Tag.copy).getD 0
      apply (hc.image label).mono
      exact fun r _ => ⟨_, bad r, rfl⟩
    exact not_countable_univ hcount
  have hfit : Fits (j r) (fill C p i) :=
    ⟨ha, fun b hb u hu => hsub (show (u, b) ∈ U ×ˢ V from ⟨hu, hs hb⟩)⟩
  refine ⟨j r, ?_⟩
  rw [fill, ite_eq_right hr, ite_eq_left hfit]
  simpa [mark] using hx

/-- Lift a family of partial states continuously, preserving the given masks. -/
theorem lift_family {C : Set (Node G)} (hc : C.Countable) (ht : Tree C)
    {p : Z → State G} (hp : ∀ z, ValidOn C (p z))
    (h : ∀ i ∈ C, Continuous (fun a : G × Z => p a.2 i a.1)) :
    ∃ x : Z → Board G, Continuous x ∧ ∀ z, EqOn (x z).val (p z) C := by
  let q : Z → State G := fun z i t => fill C p i (t, z)
  have hv (z) : Certified (q z) :=
    ⟨⟨fun i _ => (continuous_fill h i).comp (continuous_id.prodMk continuous_const),
      fun i j _ => allowed_fill ht hp z i j⟩, fun i t => witness hc h i (t, z)⟩
  refine ⟨fun z => ⟨q z, hv z⟩, Continuous.subtype_mk ?_ _, ?_⟩
  · exact continuous_pi fun i => continuous_pi fun t =>
      (continuous_fill h i).comp (continuous_const.prodMk continuous_id)
  · intro z i hi
    exact funext fun t => congrFun (fill_of_mem p i hi) (t, z)

/-- Any compatible partial state on a countable tree extends. -/
theorem lift_state {C : Set (Node G)} (hc : C.Countable) (ht : Tree C)
    {p : State G} (hp : ValidOn C p) : ∃ x : Board G, EqOn x.val p C := by
  obtain ⟨x, -, hx⟩ := lift_family hc ht (p := fun _ => p) (fun _ => hp)
    (fun i hi => (hp.1 i hi).comp continuous_fst)
  exact ⟨_, hx OnePoint.infty⟩

/-- Any valid state can be matched on a countable set by a certified state. -/
theorem agree {p : State G} (hp : Valid p) {C : Set (Node G)} (hc : C.Countable) :
    ∃ x : Board G, EqOn x.val p C := by
  obtain ⟨x, hx⟩ := lift_state (countable_ancestors hc) (tree_ancestors C) (p := p)
    ⟨fun i _ => hp.1 i (mem_univ _), fun i j _ => hp.2 i j (mem_univ _)⟩
  exact ⟨x, hx.mono (sub_ancestors _)⟩

end

end TopologyByExample.OpenProblems.Resolved.MaskAction
