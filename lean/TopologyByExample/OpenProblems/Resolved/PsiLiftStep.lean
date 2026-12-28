/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.Resolved.PsiLiftChoose
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Choose

/-!
# Recording one label while preserving a compact set

Subtract a fixed representative of the old trace. Approximate the residual
on a new compact piece by a member with the desired label. Clamp the total
displacement on the complement to control the error everywhere. In later
rounds the *entire* enlarged compact set is held fixed. This lets us compare
to an output whose own choice of test points might have been different.

This file was written by Codex (OpenAI’s GPT-6 model) working under the direction of
Evgenii Pavlov.
-/

@[expose] public noncomputable section

open Set

namespace TopologyByExample.OpenProblems.Resolved.PsiLift

variable {X A I : Type} [TopologicalSpace X]

local instance : Nonempty (CpSpace X) := ⟨⟨fun _ ↦ 0, continuous_const⟩⟩

/-- The local piece, precision, two copy numbers and the real label. -/
abbrev Stamp (A : Type) := A × ℝ × ℕ × ℕ × ℝ

/-- The next compact set depends only on the previous one and the stamp. -/
def grow (K : A → Set X) (hk : ∀ a, IsCompact (K a)) (H : Piece X) (c : Stamp A) :
    Piece X := ⟨H.val ∪ K c.1, H.property.union (hk _)⟩

/-- Choose a representative of each realizable restriction. -/
def anchor (H : Set X) (f : CpSpace X) : CpSpace X :=
  Function.invFun (fun r : CpSpace X ↦ fun x : H ↦ r.val x.val) (fun x ↦ f.val x.val)

/-- The representative agrees with the original function on the old piece. -/
theorem anchor_eq (H : Set X) (f : CpSpace X) : EqOn (anchor H f).val f.val H := by
  let u (r : CpSpace X) (x : H) := r.val x.val
  have h := Function.invFun_eq (f := u) (mem_range_self f)
  exact fun x hx ↦ congrFun h ⟨x, hx⟩

/-- Equal old traces give equal representatives everywhere. -/
theorem anchor_congr {H : Set X} {f g : CpSpace X} (h : EqOn f.val g.val H) :
    anchor H f = anchor H g :=
  congrArg (Function.invFun (fun r : CpSpace X ↦ fun x : H ↦ r.val x.val))
    (funext fun x ↦ h x.property)

/-- A function fits the label on the new compact piece. -/
def Mark (K : A → Set X) (F : ∀ H : Piece X, ∀ a, Local H.val (K a))
    (E : ∀ H : Piece X, I ↪ Alphabet K F H)
    (L : ∀ H : Piece X, ∀ a, ℝ → ℕ × (F H a).D → (F H a).D)
    (H : Piece X) (i : I) (c : Stamp A) (V : Set X) (f : CpSpace X) : Prop :=
  ∃ v : (F H c.1).D,
    E H i = ⟨c.1, c.2.2.1, L H c.1 c.2.1 (c.2.2.2.1, v)⟩ ∧
    (F H c.1).code v = c.2.2.2.2 ∧ V = (F H c.1).tests v ∧
    ∀ x ∈ H.val ∪ K c.1, f.val x = (anchor H.val f).val x + ((F H c.1).eval v).val x

variable {K : A → Set X} {F : ∀ H : Piece X, ∀ a, Local H.val (K a)}
  {E : ∀ H : Piece X, I ↪ Alphabet K F H}
  {L : ∀ H : Piece X, ∀ a, ℝ → ℕ × (F H a).D → (F H a).D}
  {H : Piece X} {i j : I} {c : Stamp A} {V W : Set X} {f g : CpSpace X}

/-- An update outside the enlarged compact piece does not change the record. -/
theorem Mark.keep (h : Mark K F E L H i c V f) (hfg : EqOn g.val f.val (H.val ∪ K c.1)) :
    Mark K F E L H i c V g := by
  obtain ⟨v, he, hc, hv, hf⟩ := h
  refine ⟨v, he, hc, hv, fun x hx ↦ ?_⟩
  rw [hfg hx, anchor_congr (hfg.mono subset_union_left)]
  exact hf x hx

/-- Agreement at the tests for the first output identifies its label and forces
agreement on the enlarged compact set, ready for the next stage. -/
theorem Mark.read (h : Mark K F E L H i c V f) (k : Mark K F E L H j c W g)
    (hold : EqOn f.val g.val H.val) (hv : EqOn f.val g.val V) :
    i = j ∧ EqOn f.val g.val (H.val ∪ K c.1) := by
  obtain ⟨v, hi, hc, rfl, hf⟩ := h
  obtain ⟨w, hj, hc', _, hg⟩ := k
  have hvw : v = w := by
    refine (F H c.1).detect _ _ (hc.trans hc'.symm) ?_
    intro x hx
    have ht := (F H c.1).tests_sub v hx
    have hh := hv hx
    rw [hf x ht, hg x ht, anchor_congr hold] at hh
    exact add_left_cancel hh
  subst w
  refine ⟨(E H).injective (hi.trans hj.symm), fun x hx ↦ ?_⟩
  rw [hf x hx, hg x hx, anchor_congr hold]

private theorem modify (U : Set X) {δ : ℝ} (hp : 0 < δ)
    (r v : CpSpace X) (hv : ∀ x ∈ U, |r.val x - v.val x| ≤ δ) :
    ∃ f : CpSpace X, EqOn f.val v.val U ∧ ∀ x, |f.val x - r.val x| ≤ 2 * δ := by
  let f (x) := max (r.val x - 2 * δ) (min (r.val x + 2 * δ) (v.val x))
  have hf : Continuous f := (r.property.sub continuous_const).max
    ((r.property.add continuous_const).min v.property)
  refine ⟨⟨f, hf⟩, ?_, ?_⟩
  · intro x hx
    obtain ⟨h₁, h₂⟩ := abs_le.mp (hv x hx)
    exact (congrArg (max (r.val x - 2 * δ)) (min_eq_right (by linarith :
      v.val x ≤ r.val x + 2 * δ))).trans (max_eq_right (by linarith))
  intro x
  apply abs_le.mpr
  have h₁ : r.val x - 2 * δ ≤ f x := le_max_left _ _
  have h₂ : f x ≤ r.val x + 2 * δ := max_le (by linarith) (min_le_left _ _)
  change -(2 * δ) ≤ f x - r.val x ∧ f x - r.val x ≤ 2 * δ
  constructor <;> linarith

/-- Record one more label without changing any previously fixed values. -/
theorem stages (K : A → Set X) (F : ∀ H : Piece X, ∀ a, Local H.val (K a))
    (E : ∀ H : Piece X, I ↪ Alphabet K F H) :
    ∃ L : ∀ H : Piece X, ∀ a, ℝ → ℕ × (F H a).D → (F H a).D,
      ∀ (H : Piece X) (i : I) (δ : ℝ), 0 < δ →
      ∀ r : CpSpace X, ∃ (f : CpSpace X) (V : Set X) (c : Stamp A),
        V.Countable ∧ EqOn f.val r.val H.val ∧
        (∀ x, |f.val x - r.val x| ≤ 2 * δ) ∧ Mark K F E L H i c V f := by
  choose L hL using fun H a ↦ (F H a).labels
  refine ⟨L, fun H i δ hδ r ↦ ?_⟩
  rcases h : E H i with ⟨a, n, d⟩
  let b := anchor H.val r
  let u : CpSpace X := ⟨fun x ↦ r.val x - b.val x, r.property.sub b.property⟩
  have hu (x) (hx : x ∈ H.val) : u.val x = 0 :=
    sub_eq_zero.mpr (anchor_eq _ _ hx).symm
  obtain ⟨⟨m, v⟩, hv, hv'⟩ := hL H a δ hδ u hu d
  let t := (F H a).eval v
  let p : CpSpace X := ⟨fun x ↦ b.val x + t.val x, b.property.add t.property⟩
  have hold : EqOn p.val r.val H.val := by
    intro x hx
    change b.val x + ((F H a).eval v).val x = _
    rw [(F H a).zero v x hx, add_zero]
    exact anchor_eq _ _ hx
  have hp : ∀ x ∈ H.val ∪ K a, |r.val x - p.val x| ≤ δ := by
    rintro x (hx | hx)
    · rw [hold hx, sub_self, abs_zero]
      exact hδ.le
    change |r.val x - (b.val x + t.val x)| ≤ δ
    rw [← sub_sub]
    exact hv' x hx
  obtain ⟨f, he, hf⟩ := modify _ hδ r p hp
  have he' : EqOn f.val r.val H.val := (he.mono subset_union_left).trans hold
  refine ⟨f, (F H a).tests v, (a, δ, n, m, (F H a).code v), (F H a).tests_countable v,
    he', hf, v, ?_, rfl, rfl, ?_⟩
  · exact h.trans (congrArg (fun z ↦ (⟨a, n, z⟩ : Alphabet K F H)) hv.symm)
  intro x hx
  rw [anchor_congr he']
  exact he hx

end TopologyByExample.OpenProblems.Resolved.PsiLift
