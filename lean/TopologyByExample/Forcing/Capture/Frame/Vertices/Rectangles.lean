/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Frame.Vertices.Points

/-!
# Late vertices in prescribed rectangles

Every finite tuple of trees has a tuple of distinct vertices in its body
outside any countable set. Choose them in order, above all earlier choices.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureVertices

open TransitiveModel

variable {V : Set ZFSet.{u}} [TransitiveModel V] {m p t A α : ZFSet.{u}} {l : ℕ}

/-- An injective external tuple has distinct internal entries. -/
theorem tuple_distinct {f : Fin l → ZFSet.{u}} (hf : Function.Injective f) :
    Distinct (zfNat l) (zfFinSeq l f) := by
  intro i hi j hj he
  obtain ⟨i, rfl⟩ := index_cases hi
  obtain ⟨j, rfl⟩ := index_cases hj
  rw [tuple_apply, tuple_apply] at he
  exact congrArg (fun i : Fin l ↦ zfNat i.val) (hf he)

/-- Pointwise avoidance passes to the internal tuple. -/
theorem tuple_avoids {f : Fin l → ZFSet.{u}} (hf : ∀ i, f i ∉ A) :
    Avoids (zfNat l) (zfFinSeq l f) A := by
  intro i hi
  obtain ⟨i, rfl⟩ := index_cases hi
  rw [tuple_apply]
  exact hf i

/-- Membership in a rectangle can be verified entry by entry. -/
theorem tuple_on {f g : Fin l → ZFSet.{u}} (h : ∀ i, InTreeBody (f i) (g i)) :
    On (zfNat l) (zfFinSeq l f) (zfFinSeq l g) := by
  intro i hi
  obtain ⟨i, rfl⟩ := index_cases hi
  rw [tuple_apply, tuple_apply]
  exact h i

namespace Construction

variable (c : Construction V)

private theorem fill {f : Fin l → ZFSet.{u}} (hf : ∀ i, f i ∈ c.J)
    (hα : α ∈ aleph1In V) :
    ∃ g : Fin l → ZFSet.{u}, Function.Injective g ∧
      ∀ i, g i ∈ c.X ∧ g i ∉ c.old α ∧ InTreeBody (g i) (f i) := by
  induction l generalizing α with
  | zero => exact ⟨Fin.elim0, fun i ↦ Fin.elim0 i, fun i ↦ Fin.elim0 i⟩
  | succ l ih =>
    obtain ⟨ξ, hξ, hαξ, hb⟩ := c.unbounded (hf 0) hα
    have hβ := isLimitOrdinal_aleph1In.2.2 _ hξ
    obtain ⟨g, hi, hg⟩ := ih (f := fun i ↦ f i.succ) (fun i ↦ hf _) hβ
    have he (i) : point c.sequence ξ ≠ g i := fun h ↦
      (hg i).2.1 (mem_gather.mpr ⟨_, ZFSet.mem_insert _ _, h⟩)
    let z := Fin.cons (α := fun _ ↦ ZFSet.{u}) (point c.sequence ξ) g
    refine ⟨z, ?_, fun i ↦ ?_⟩
    · intro i j
      cases i using Fin.cases <;> cases j using Fin.cases
      · exact fun _ ↦ rfl
      · exact fun h ↦ (he _ h).elim
      · exact fun h ↦ (he _ h.symm).elim
      exact fun h ↦ congrArg Fin.succ (hi h)
    cases i using Fin.cases with
    | zero => exact ⟨c.point_mem hξ, c.point_late hξ hαξ, hb⟩
    | succ i =>
      have hs := sub_stage hβ (ZFSet.mem_insert_of_mem _ hαξ)
      exact ⟨(hg i).1, fun h ↦ (hg i).2.1 (c.old_mono hs h), (hg i).2.2⟩

/-- Every rectangle contains a distinct tuple outside any prescribed initial segment. -/
theorem rectangle (hm : m ∈ ZFSet.omega) (hp : ZFSet.IsFunc m c.J p)
    (hα : α ∈ aleph1In V) :
    ∃ t, ZFSet.IsFunc m c.X t ∧ Distinct m t ∧ Avoids m t (c.old α) ∧ On m t p := by
  obtain ⟨l, rfl⟩ := mem_omega_iff.mp hm
  obtain ⟨f, hf, rfl⟩ := tuple_cases hp
  obtain ⟨g, hi, hg⟩ := c.fill hf hα
  exact ⟨_, tuple_func fun i ↦ (hg i).1, tuple_distinct hi, tuple_avoids fun i ↦ (hg i).2.1,
    tuple_on fun i ↦ (hg i).2.2⟩

/-- Every rectangle contains a distinct tuple outside any prescribed countable set. -/
theorem rectangle_avoiding (hm : m ∈ ZFSet.omega) (hp : ZFSet.IsFunc m c.J p)
    (ha : A ∈ V) (hc : IsCountableIn V A) (hs : A ⊆ c.X) :
    ∃ t, ZFSet.IsFunc m c.X t ∧ Distinct m t ∧ Avoids m t A ∧ On m t p := by
  obtain ⟨α, hα, h⟩ := c.bound ha hc hs
  obtain ⟨t, ht, hd, he, hb⟩ := c.rectangle hm hp hα
  exact ⟨t, ht, hd, he.mono h, hb⟩

end Construction

end TopologyByExample.Forcing.CaptureVertices
