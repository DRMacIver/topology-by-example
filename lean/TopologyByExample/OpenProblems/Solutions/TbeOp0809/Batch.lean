/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp0809.Jones

/-!
# Allocating the finite witnesses

Before stage n only finitely many indices have been assigned a label and a stage.
We can therefore take the union of the witness supports over all choices on these
indices. This single batch serves all branches at stage n.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0809

open Set Metric Topology TopologicalSpace Function

noncomputable section


/-- An assignment of labels and stages on part of the index set. -/
structure Plan where
  /-- The part already assigned. -/
  dom : Set O
  /-- Label at each assigned coordinate. -/
  lab : O → ℕ
  /-- Stage of allocation. -/
  lev : O → ℕ
  /-- The assigned indices have distinct labels. -/
  inj : InjOn lab dom

/-- An assignment is respected by a later one. -/
@[expose] def Extends (a b : Plan) : Prop :=
  ∀ i ∈ a.dom, i ∈ b.dom ∧ a.lab i = b.lab i ∧ a.lev i = b.lev i

/-- Successive extensions retain every earlier assignment. -/
theorem Extends.trans {a b c : Plan} (h : Extends a b) (k : Extends b c) : Extends a c := by
  intro i hi
  obtain ⟨hb, hl, hr⟩ := h i hi
  obtain ⟨hc, hl', hr'⟩ := k i hb
  exact ⟨hc, hl.trans hl', hr.trans hr'⟩

/-- Add any finite set of indices at a specified stage using fresh labels. -/
theorem extendPlan (n : ℕ) (a : Plan) (ha : a.dom.Finite)
    (S : Set O) (hs : S.Finite) :
    ∃ b : Plan, b.dom.Finite ∧ Extends a b ∧ S ⊆ b.dom ∧
      ∀ i ∈ b.dom, i ∉ a.dom → b.lev i = n := by
  classical
  obtain ⟨m, hm⟩ := (ha.image a.lab).bddAbove
  obtain ⟨e, he⟩ := Set.countable_iff_exists_injective.mp hs.countable
  let l (i : O) := if i ∈ a.dom then a.lab i else
    if h : i ∈ S then m + 1 + e ⟨i, h⟩ else 0
  have small (i : O) (h : i ∈ a.dom) : l i ≤ m := by
    simpa [l, h] using (show a.lab i ≤ m from hm (mem_image_of_mem _ h))
  have large (i : O) (h : i ∈ a.dom ∪ S) (k : i ∉ a.dom) : m < l i := by
    simp [l, k, h.resolve_left k]
    omega
  have inj : InjOn l (a.dom ∪ S) := by
    intro i hi j hj hij
    by_cases h : i ∈ a.dom <;> by_cases k : j ∈ a.dom
    · exact a.inj h k (by simpa [l, h, k] using hij)
    · exact ((large _ hj k).not_ge (hij ▸ small _ h)).elim
    · exact ((large _ hi h).not_ge (hij.symm ▸ small _ k)).elim
    · simp only [l, ite_eq_right h, ite_eq_right k, dite_eq_left (hi.resolve_left h),
        dite_eq_left (hj.resolve_left k), Nat.add_left_cancel_iff] at hij
      exact congrArg Subtype.val (he hij)
  refine ⟨⟨_, l, fun i ↦ if i ∈ a.dom then a.lev i else n, inj⟩,
    ha.union hs, ?_, subset_union_right, ?_⟩
  · exact fun i hi ↦ ⟨Or.inl hi, (ite_eq_left hi).symm, (ite_eq_left hi).symm⟩
  · exact fun _ _ hi ↦ ite_eq_right hi

/-- One sequence of finite batches accommodates every branch simultaneously. -/
theorem batches (F : Plan → Set O → Set O)
    (fin : ∀ a s, (F a s).Finite) :
    ∃ (a : ℕ → Plan) (b : Plan), b.dom.Countable ∧
      (∀ n, Extends (a n) b) ∧
      (∀ n i, i ∈ (a (n+1)).dom → i ∉ (a n).dom → b.lev i = n) ∧
      (∀ n s, s ⊆ (a n).dom → F (a n) s ⊆ (a (n+1)).dom) := by
  classical
  let D := {a : Plan // a.dom.Finite}
  let support (a : D) := ⋃ s ∈ 𝒫 a.val.dom, F a.val s
  have fs (a : D) : (support a).Finite :=
    a.property.powerset.biUnion fun s _ ↦ fin _ _
  have step (n : ℕ) (a : D) :
      ∃ b : D, Extends a.val b.val ∧ support a ⊆ b.val.dom ∧
        ∀ i ∈ b.val.dom, i ∉ a.val.dom → b.val.lev i = n := by
    obtain ⟨b, hb, he, hs, hl⟩ := extendPlan n _ a.property _ (fs a)
    exact ⟨⟨b, hb⟩, he, hs, hl⟩
  let a : ℕ → D := Nat.rec
    ⟨⟨∅, fun _ ↦ 0, fun _ ↦ 0, injOn_empty _⟩, finite_empty⟩
    (fun n c ↦ (step n c).choose)
  have e (n : ℕ) : Extends (a n).val (a (n+1)).val := (step n (a n)).choose_spec.1
  have mono (n m : ℕ) (h : n ≤ m) : Extends (a n).val (a m).val := by
    induction m, h using Nat.le_induction with
    | base => exact fun _ hi ↦ ⟨hi, rfl, rfl⟩
    | succ m _ ih => exact ih.trans (e m)
  let S := ⋃ n, (a n).val.dom
  have choose_stage (i : O) : ∃ n, i ∈ S → i ∈ (a n).val.dom := by
    by_cases h : i ∈ S
    · obtain ⟨n, hn⟩ := mem_iUnion.mp h
      exact ⟨n, fun _ ↦ hn⟩
    · exact ⟨0, fun k ↦ (h k).elim⟩
  choose k hk using choose_stage
  let l (i : O) := (a (k i)).val.lab i
  let r (i : O) := (a (k i)).val.lev i
  have agrees (n : ℕ) (i : O) (hi : i ∈ (a n).val.dom) :
      i ∈ S ∧ (a n).val.lab i = l i ∧ (a n).val.lev i = r i := by
    have hs : i ∈ S := mem_iUnion.mpr ⟨n, hi⟩
    rcases le_total n (k i) with h | h
    · exact ⟨hs, (mono _ _ h _ hi).2⟩
    · obtain ⟨_, h₁, h₂⟩ := mono _ _ h _ (hk i hs)
      exact ⟨hs, h₁.symm, h₂.symm⟩
  have inj : InjOn l S := by
    intro i hi j hj hij
    let m := max (k i) (k j)
    have h₁ : i ∈ (a m).val.dom := (mono _ m (le_max_left ..) _ (hk i hi)).1
    have h₂ : j ∈ (a m).val.dom := (mono _ m (le_max_right ..) _ (hk j hj)).1
    exact (a m).val.inj h₁ h₂ ((agrees m _ h₁).2.1.trans
      (hij.trans (agrees m _ h₂).2.1.symm))
  refine ⟨fun n ↦ (a n).val, ⟨S, l, r, inj⟩,
    countable_iUnion (fun n ↦ (a n).property.countable), agrees, ?_, ?_⟩
  · intro n i hi hn
    exact (agrees (n+1) i hi).2.2.symm.trans ((step n (a n)).choose_spec.2.2 i hi hn)
  · intro n s hs i hi
    exact (step n (a n)).choose_spec.2.1 (mem_biUnion hs hi)

end

end TopologyByExample.OpenProblems.Solutions.TbeOp0809
