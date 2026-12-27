/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Approachability.Display

/-!
# Quantifiers and countable unions of definitions

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Approachability

open Set

namespace Expr

variable {T A : Type} [LinearOrder T] {M : Frame T} {v : List (A → T)}
  {P Q : A → Prop}

theorem read_name {x : A → T} (hx : x ∈ v) (c : Label) :
    Reads M v (fun a ↦ x a = M.label c) :=
  (read_query (M := M) (u := [x]) (.name c) (by simp [hx])).congr fun _ ↦ by
    simp [Query.eval]

theorem Reads.neg (h : Reads M v P) : Reads M v (fun a ↦ ¬ P a) := by
  obtain ⟨q, hq⟩ := h
  exact ⟨.neg q, fun a ↦ by rw [Query.eval, hq]⟩

theorem Reads.and (hp : Reads M v P) (hq : Reads M v Q) :
    Reads M v (fun a ↦ P a ∧ Q a) := by
  obtain ⟨p, h⟩ := hp
  obtain ⟨q, h'⟩ := hq
  exact ⟨.conj p q, fun a ↦ by rw [Query.eval, h, h']⟩

theorem Reads.or (hp : Reads M v P) (hq : Reads M v Q) :
    Reads M v (fun a ↦ P a ∨ Q a) :=
  (hp.neg.and hq.neg).neg.congr fun _ ↦ by tauto

theorem Reads.imp (hp : Reads M v P) (hq : Reads M v Q) :
    Reads M v (fun a ↦ P a → Q a) :=
  (hp.and hq.neg).neg.congr fun _ ↦ by tauto

theorem Reads.iff (hp : Reads M v P) (hq : Reads M v Q) :
    Reads M v (fun a ↦ P a ↔ Q a) :=
  ((hp.imp hq).and (hq.imp hp)).congr fun _ ↦ iff_iff_implies_and_implies.symm

theorem read_const (p : Prop) : Reads M v (fun _ ↦ p) := by
  have h : Reads M v (fun _ ↦ False) :=
    ⟨.subst [] .equal, fun a ↦ by simp [Query.eval, select]⟩
  by_cases hp : p
  · exact h.neg.congr fun _ ↦ by simp [hp]
  exact h.congr fun _ ↦ by simp [hp]

theorem read_some {I : Type} [Countable I] {R : I → A → Prop}
    (h : ∀ i, Reads M v (R i)) : Reads M v (fun a ↦ ∃ i, R i a) := by
  cases isEmpty_or_nonempty I with
  | inl he => exact (read_const False).congr fun _ ↦ by simp
  | inr hn =>
    obtain ⟨f, hf⟩ := exists_surjective_nat I
    choose q hq using h
    refine ⟨.any (q ∘ f), fun a ↦ ?_⟩
    simp only [Query.eval, Function.comp_apply, hq]
    refine ⟨fun ⟨i, hi⟩ ↦ ⟨f i, hi⟩, ?_⟩
    rintro ⟨i, hi⟩
    obtain ⟨n, rfl⟩ := hf i
    exact ⟨n, hi⟩

theorem read_every {I : Type} [Countable I] {R : I → A → Prop}
    (h : ∀ i, Reads M v (R i)) : Reads M v (fun a ↦ ∀ i, R i a) :=
  (read_some (fun i ↦ (h i).neg)).neg.congr fun _ ↦ by simp

/-- The context after introducing one individual from the carrier. -/
def push (s : Set T) (v : List (A → T)) : List (A × s → T) :=
  (fun p ↦ p.2.val) :: v.map (· ∘ Prod.fst)

omit [LinearOrder T] in
@[simp] theorem values_push (s : Set T) (a : A) (x : s) :
    values (push s v) (a, x) = x.val :: values v a := by simp [push]

theorem Reads.weaken (h : Reads M v P) (s : Set T) :
    Reads M (push s v) (P ∘ Prod.fst) :=
  (h.comp Prod.fst).mono (by simp [push])

theorem read_ex {R : A → M.carrier → Prop}
    (h : Reads M (push M.carrier v) (fun p ↦ R p.1 p.2)) :
    Reads M v (fun a ↦ ∃ x, R a x) := by
  obtain ⟨q, hq⟩ := h
  refine ⟨.ex q, fun a ↦ ?_⟩
  rw [Query.eval]
  simp only [Prod.forall, values_push] at hq
  constructor
  · rintro ⟨x, hx, h⟩
    exact ⟨⟨x, hx⟩, (hq a ⟨x, hx⟩).mp h⟩
  · rintro ⟨x, hx⟩
    exact ⟨x, x.property, (hq a x).mpr hx⟩

theorem read_all {R : A → M.carrier → Prop}
    (h : Reads M (push M.carrier v) (fun p ↦ R p.1 p.2)) :
    Reads M v (fun a ↦ ∀ x, R a x) :=
  (read_ex (R := fun a x ↦ ¬ R a x) h.neg).neg.congr fun _ ↦ by simp

end Expr

end TopologyByExample.Approachability
