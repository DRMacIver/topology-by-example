/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import Mathlib.SetTheory.Cardinal.Aleph
public import Mathlib.Topology.UnitInterval
import Mathlib.SetTheory.Cardinal.Arithmetic

/-!
# Recursive choice of faces of a Tychonoff cube

A face of the cube `I^τ` is the set of all points whose coordinates in a set `A` are prescribed. We
show that a sequence of conditions on faces can be satisfied by a decreasing sequence of faces if
each condition can be satisfied by a face of a given face with the same bound for the number of
the prescribed coordinates.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

open Set Cardinal unitInterval

namespace TopologyByExample.OpenProblems.Resolved.CubeFaces

/-- Recursion along a well-founded relation for conditions that only depend on earlier values. -/
public theorem exists_rec {α β : Type*} [Preorder α] [WellFoundedLT α] [Nonempty β]
    (R : α → (α → β) → β → Prop)
    (hR : ∀ a f g y, (∀ b < a, f b = g b) → R a f y → R a g y)
    (h : ∀ a f, ∃ y, R a f y) : ∃ f : α → β, ∀ a, R a f (f a) := by
  classical
  choose s hs using h
  let ext (a : α) (ih : ∀ b < a, β) (b : α) : β :=
    if h : b < a then ih b h else Classical.arbitrary β
  let f : α → β := wellFounded_lt.fix fun a ih ↦ s a (ext a ih)
  have hf (a : α) : f a = s a (ext a fun b _ ↦ f b) := wellFounded_lt.fix_eq _ a
  refine ⟨f, fun a ↦ ?_⟩
  rw [hf]
  refine hR a _ _ _ (fun b hb ↦ ?_) (hs a _)
  simp [ext, hb]

/-- A disjoint sequence of finite sets of any length up to the cardinality of the space, where each
set has a property that can be satisfied outside every smaller set. -/
public theorem exists_disjoint {τ ι : Type} [LinearOrder ι] [WellFoundedLT ι] (hτ : ℵ₀ < #τ)
    (hι : ∀ ξ : ι, #(Iio ξ) < #τ) (P : Finset τ → Prop)
    (h : ∀ S : Set τ, #S < #τ → ∃ F, P F ∧ Disjoint (F : Set τ) S) :
    ∃ F : ι → Finset τ, (∀ ξ, P (F ξ)) ∧ ∀ ξ η, ξ ≠ η → Disjoint (F ξ) (F η) := by
  obtain ⟨F, hF⟩ := exists_rec (fun ξ (f : ι → Finset τ) F ↦
    P F ∧ ∀ η < ξ, Disjoint (F : Set τ) (f η)) (fun ξ f g F hfg hF ↦
      ⟨hF.1, fun η hη ↦ hfg η hη ▸ hF.2 η hη⟩) fun ξ f ↦ by
    have hU : #(⋃ η : Iio ξ, (f η : Set τ)) < #τ := by
      refine ((mk_iUnion_le fun η : Iio ξ ↦ (f η : Set τ)).trans (mul_le_mul' (le_max_left _ ℵ₀)
        (ciSup_le' fun η ↦ ?_))).trans_lt ((mul_eq_self (le_max_right _ _)).trans_lt
          (max_lt (hι ξ) hτ))
      exact (f η).countable_toSet.le_aleph0.trans (le_max_right _ _)
    obtain ⟨F, hF, hd⟩ := h _ hU
    exact ⟨F, hF, fun η hη ↦ hd.mono_right (subset_iUnion (fun η : Iio ξ ↦ (f η : Set τ)) ⟨η, hη⟩)⟩
  refine ⟨F, fun ξ ↦ (hF ξ).1, fun ξ η hne ↦ ?_⟩
  rcases lt_or_gt_of_ne hne with h1 | h1
  · exact (Finset.disjoint_coe.1 ((hF η).2 ξ h1)).symm
  · exact Finset.disjoint_coe.1 ((hF ξ).2 η h1)

variable {τ ι : Type} [LinearOrder ι]

/-- The state of the recursion: a set of coordinates and a point that prescribes them. -/
abbrev State (τ : Type) : Type := Set τ × (τ → I)

/-- The state `y` prescribes the coordinates that the state `z` prescribes. -/
def Extends (y z : State τ) : Prop := z.1 ⊆ y.1 ∧ EqOn y.2 z.2 z.1

theorem Extends.trans {x y z : State τ} (h : Extends x y) (h' : Extends y z) : Extends x z :=
  ⟨h'.1.trans h.1, (h.2.mono h'.1).trans h'.2⟩

/-- The conditions on the earlier stages of the recursion. -/
def Coherent (κ : Cardinal.{0}) (y₀ : State τ) (ξ : ι) (f : ι → State τ) : Prop :=
  ∀ η < ξ, Extends (f η) y₀ ∧ (∀ ζ < η, Extends (f η) (f ζ)) ∧ #(f η).1 ≤ max κ #(Iio η)

theorem exists_stage {κ : Cardinal.{0}} (hκ : ℵ₀ ≤ κ) {ξ : ι} {P : Set τ → (τ → I) → Prop}
    (h : ∀ (A₀ : Set τ) (p₀ : τ → I), #A₀ ≤ max κ #(Iio ξ) →
      ∃ (A : Set τ) (p : τ → I), A₀ ⊆ A ∧ #A ≤ max κ #(Iio ξ) ∧ EqOn p p₀ A₀ ∧ P A p)
    {y₀ : State τ} (hy₀ : #y₀.1 ≤ κ) (f : ι → State τ) :
    ∃ y : State τ, Coherent κ y₀ ξ f → Extends y y₀ ∧ (∀ ζ < ξ, Extends y (f ζ)) ∧
      #y.1 ≤ max κ #(Iio ξ) ∧ P y.1 y.2 := by
  classical
  by_cases hc : Coherent κ y₀ ξ f
  swap
  · exact ⟨y₀, fun h ↦ absurd h hc⟩
  have hm : ℵ₀ ≤ max κ #(Iio ξ) := hκ.trans (le_max_left _ _)
  let U : Set τ := y₀.1 ∪ ⋃ ζ : Iio ξ, (f ζ).1
  have hU : #U ≤ max κ #(Iio ξ) := by
    refine (mk_union_le _ _).trans ((add_le_add (hy₀.trans (le_max_left _ _)) ?_).trans
      (add_eq_self hm).le)
    refine (mk_iUnion_le fun ζ : Iio ξ ↦ (f ζ).1).trans ((mul_le_mul' (le_max_right κ _)
      (ciSup_le' fun ζ ↦ ?_)).trans (mul_eq_self hm).le)
    exact (hc ζ ζ.property).2.2.trans (max_le_max_left _ (mk_le_mk_of_subset
      (Iio_subset_Iio (le_of_lt ζ.property))))
  let p (a : τ) : I := if h : ∃ ζ : Iio ξ, a ∈ (f ζ).1 then (f h.choose).2 a else y₀.2 a
  have hp (ζ : ι) (hζ : ζ < ξ) : EqOn p (f ζ).2 (f ζ).1 := by
    intro a ha
    have h : ∃ ζ : Iio ξ, a ∈ (f ζ).1 := ⟨⟨ζ, hζ⟩, ha⟩
    have h1 : p a = (f h.choose).2 a := dite_eq_left h
    rw [h1]
    rcases lt_trichotomy (h.choose : ι) ζ with h2 | h2 | h2
    · exact (((hc ζ hζ).2.1 _ h2).2 h.choose_spec).symm
    · rw [h2]
    · exact ((hc _ h.choose.property).2.1 ζ h2).2 ha
  have hp₀ : EqOn p y₀.2 y₀.1 := by
    intro a ha
    by_cases h : ∃ ζ : Iio ξ, a ∈ (f ζ).1
    · have h1 : p a = (f h.choose).2 a := dite_eq_left h
      rw [h1]
      exact (hc _ h.choose.property).1.2 ha
    · exact dite_eq_right h
  obtain ⟨A, q, hUA, hA, hq, hqP⟩ := h U p hU
  refine ⟨(A, q), fun _ ↦ ⟨?_, fun ζ hζ ↦ ?_, hA, hqP⟩⟩
  · have h1 : y₀.1 ⊆ U := subset_union_left
    exact ⟨h1.trans hUA, (hq.mono h1).trans hp₀⟩
  · have h1 : (f ζ).1 ⊆ U :=
      (subset_iUnion (fun ζ : Iio ξ ↦ (f ζ).1) ⟨ζ, hζ⟩).trans subset_union_right
    exact ⟨h1.trans hUA, (hq.mono h1).trans (hp ζ hζ)⟩

/-- A sequence of conditions on faces is satisfied by the faces that are given by a point and a
sequence of sets of coordinates if each condition can be satisfied inside a given face. -/
public theorem exists_point [WellFoundedLT ι] {κ : Cardinal.{0}} (hκ : ℵ₀ ≤ κ)
    (P : ι → Set τ → (τ → I) → Prop) (hP : ∀ ξ A p q, EqOn q p A → P ξ A p → P ξ A q)
    (h : ∀ (ξ : ι) (A₀ : Set τ) (p₀ : τ → I), #A₀ ≤ max κ #(Iio ξ) →
      ∃ (A : Set τ) (p : τ → I), A₀ ⊆ A ∧ #A ≤ max κ #(Iio ξ) ∧ EqOn p p₀ A₀ ∧ P ξ A p)
    {A₀ : Set τ} (hA₀ : #A₀ ≤ κ) (p₀ : τ → I) :
    ∃ (x : τ → I) (A : ι → Set τ), EqOn x p₀ A₀ ∧ (∀ ξ, #(A ξ) ≤ max κ #(Iio ξ)) ∧
      ∀ ξ, P ξ (A ξ) x := by
  classical
  let y₀ : State τ := (A₀, p₀)
  obtain ⟨f, hf⟩ := exists_rec (fun ξ (f : ι → State τ) y ↦ Coherent κ y₀ ξ f →
      Extends y y₀ ∧ (∀ ζ < ξ, Extends y (f ζ)) ∧ #y.1 ≤ max κ #(Iio ξ) ∧ P ξ y.1 y.2)
    (fun ξ f g y hfg h hg ↦ by
      have h1 : Coherent κ y₀ ξ f := fun η hη ↦ by
        rw [hfg η hη]
        refine ⟨(hg η hη).1, fun ζ hζ ↦ ?_, (hg η hη).2.2⟩
        rw [hfg ζ (hζ.trans hη)]
        exact (hg η hη).2.1 ζ hζ
      refine ⟨(h h1).1, fun ζ hζ ↦ ?_, (h h1).2.2⟩
      rw [← hfg ζ hζ]
      exact (h h1).2.1 ζ hζ) (fun ξ f ↦ exists_stage hκ (h ξ) hA₀ f)
  have hc (ξ : ι) : Coherent κ y₀ ξ f := by
    induction ξ using WellFoundedLT.induction with
    | ind ξ ih =>
      exact fun η hη ↦ ⟨(hf η (ih η hη)).1, (hf η (ih η hη)).2.1, (hf η (ih η hη)).2.2.1⟩
  let x (a : τ) : I := if h : ∃ ξ, a ∈ (f ξ).1 then (f h.choose).2 a else p₀ a
  have hx (ξ : ι) : EqOn x (f ξ).2 (f ξ).1 := by
    intro a ha
    have h : ∃ ξ, a ∈ (f ξ).1 := ⟨ξ, ha⟩
    have h1 : x a = (f h.choose).2 a := dite_eq_left h
    rw [h1]
    rcases lt_trichotomy h.choose ξ with h2 | h2 | h2
    · exact (((hf ξ (hc ξ)).2.1 _ h2).2 h.choose_spec).symm
    · rw [h2]
    · exact ((hf _ (hc _)).2.1 ξ h2).2 ha
  refine ⟨x, fun ξ ↦ (f ξ).1, fun a ha ↦ ?_, fun ξ ↦ (hf ξ (hc ξ)).2.2.1, fun ξ ↦
    hP ξ _ _ _ (hx ξ) (hf ξ (hc ξ)).2.2.2⟩
  by_cases h : ∃ ξ, a ∈ (f ξ).1
  · have h1 : x a = (f h.choose).2 a := dite_eq_left h
    rw [h1]
    exact (hf _ (hc _)).1.2 ha
  · exact dite_eq_right h

end TopologyByExample.OpenProblems.Resolved.CubeFaces
