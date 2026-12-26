/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.Resolved.BabelAxis
public import Mathlib.Order.Fin.Basic

/-!
# A single predicate encoding finitely many predicates

Give each marker axis two consecutive thresholds. Above the higher
threshold the test is true, while at the lower threshold it reads
the corresponding predicate on the residual factor. Use disjoint
threshold pairs to distinguish the axes. An order automorphism
preserving this test must preserve every encoded predicate.

This file was written by Codex (OpenAI's GPT-6 model) working under the direction
of Evgenii Pavlov.
-/

@[expose] public section

open Function

namespace TopologyByExample.OpenProblems.Resolved.BabelMarker

variable {ι Z : Type} {m : ℕ}

/-- The product with one chain of levels from 0 to m for every index. -/
abbrev Box (ι : Type) (m : ℕ) (Z : Type) := (ι → Fin (m + 1)) × Z

/-- A single threshold test recording the predicates in U. -/
def marked (l : ι ↪ ℕ) (U : ι → Set Z) (x : Box ι m Z) : Prop :=
  ∃ i : ι, 2 * l i + 2 ≤ (x.1 i).val ∨
    (2 * l i + 1 ≤ (x.1 i).val ∧ x.2 ∈ U i)

variable [DecidableEq ι] {l : ι ↪ ℕ} {U : ι → Set Z}

private theorem lower {x : Box ι m Z} (hx : x.1 = ⊥) {i : ι} {t : Fin (m + 1)}
    (h : marked l U (put x i t)) : 2 * l i + 1 ≤ t.val := by
  obtain ⟨j, hj⟩ := h
  by_cases e : j = i
  · subst j
    rw [put_same] at hj
    omega
  rw [put_other e, hx] at hj
  change 2 * l j + 2 ≤ 0 ∨ (2 * l j + 1 ≤ 0 ∧ x.2 ∈ U j) at hj
  omega

private theorem higher {x : Box ι m Z} {i : ι} {t : Fin (m + 1)}
    (h : 2 * l i + 2 ≤ t.val) : marked l U (put x i t) :=
  ⟨i, .inl (by rwa [put_same])⟩

private theorem read {x : Box ι m Z} (hx : x.1 = ⊥) (i : ι) {t : Fin (m + 1)}
    (ht : t.val = 2 * l i + 1) : marked l U (put x i t) ↔ x.2 ∈ U i := by
  constructor
  · rintro ⟨j, hj⟩
    by_cases e : j = i
    · subst j
      rw [put_same] at hj
      exact (hj.resolve_left (by omega)).2
    rw [put_other e, hx] at hj
    change 2 * l j + 2 ≤ 0 ∨ (2 * l j + 1 ≤ 0 ∧ x.2 ∈ U j) at hj
    omega
  exact fun hu ↦ ⟨i, .inr ⟨by rw [put_same, ht], hu⟩⟩

variable [PartialOrder Z]
variable (e : Box ι m Z ≃o Box ι m Z) (hm : ∀ i, 2 * l i + 2 ≤ m)
  (he : ∀ x, marked l U (e x) ↔ marked l U x)

include hm he in
private theorem zero_axes (x : Box ι m Z) (hx : x.1 = ⊥) (hy : (e x).1 = ⊥) (i : ι) :
    ∀ t, e (put x i t) = put (e x) i t := by
  have hb : put x i ⊥ = x := by simpa only [hx, Pi.bot_apply] using put_self x i
  have ho : marked l U (e (put x i ⊤)) := (he _).mpr (higher (hm i))
  obtain ⟨j, hj⟩ := ho
  have hv : (e (put x i ⊥)).1 j ≠ (e (put x i ⊤)).1 j := by
    rw [hb, hy]
    intro hh
    rw [← hh] at hj
    change 2 * l j + 2 ≤ 0 ∨ (2 * l j + 1 ≤ 0 ∧ _) at hj
    omega
  have ha := active e x i j hv
  have high (k : ι) : ∃ t : Fin (m + 1), t.val = 2 * l k + 2 :=
    ⟨⟨_, Nat.lt_succ_of_le (hm k)⟩, rfl⟩
  obtain ⟨t, ht⟩ := high i
  obtain ⟨u, hu⟩ := high j
  have h1 : marked l U (put (e x) j t) := by
    rw [← ha, he]
    exact higher ht.ge
  have h2 : marked l U (put x i u) := by
    rw [← he, ha]
    exact higher hu.ge
  have hji : j = i := l.injective (by
    have := lower hx h2
    have := lower hy h1
    omega)
  exact hji ▸ ha

include hm he in
private theorem all_axes (x : Box ι m Z) (i : ι) :
    ∀ t, e (put x i t) = put (e x) i t := by
  let z : Box ι m Z := (⊥, x.2)
  let y := e.symm (⊥, (e z).2)
  have hyz : y ≤ z := (e.symm_apply_le).mpr ⟨bot_le, le_rfl⟩
  have hy : y.1 = ⊥ := le_bot_iff.mp hyz.1
  have he' : (e y).1 = ⊥ := by rw [show y = e.symm _ from rfl, e.apply_symm_apply]
  have h := zero_axes e hm he y hy he' i
  have hx : y ≤ x := hyz.trans ⟨bot_le, le_rfl⟩
  have hlo := e.monotone (put_mono hx i (le_refl ⊥))
  have hhi := e.monotone (put_mono hx i (le_refl ⊤))
  apply active e x i i
  intro ha
  have bad : e (put y i ⊤) ≤ e (put x i ⊥) := by
    rw [h] at hlo hhi ⊢
    refine ⟨fun j ↦ ?_, hlo.2⟩
    by_cases hj : j = i
    · subst j
      exact (hhi.1 i).trans_eq ha.symm
    rw [put_other hj]
    simpa only [put_other hj] using hlo.1 j
  have hb := (e.le_iff_le.mp bad).1 i
  rw [put_same, put_same] at hb
  change m ≤ 0 at hb
  have := hm i
  omega

include hm he in
omit [DecidableEq ι] in
theorem decoded [Finite ι] (x : Box ι m Z) (i : ι) : (e x).2 ∈ U i ↔ x.2 ∈ U i := by
  classical
  let y : Box ι m Z := (⊥, x.2)
  have hf (v : Box ι m Z) (j : ι) : (e v).1 j = v.1 j := by
    have hh := all_axes e hm he v j (v.1 j)
    rw [put_self] at hh
    exact (congrArg (fun p ↦ p.1 j) hh).trans (put_same _ _ _)
  have hy : (e y).1 = ⊥ := funext (hf y)
  have hr : (e x).2 = (e y).2 :=
    const_of_put (fun v ↦ (e v).2)
      (fun v j t ↦ by rw [all_axes e hm he v j t]; rfl) x.1 ⊥ x.2
  let t : Fin (m + 1) := ⟨2 * l i + 1, by have := hm i; omega⟩
  rw [hr]
  exact (read hy i (t := t) rfl).symm.trans
    ((by rw [← all_axes e hm he y i t, he] :
      marked l U (put (e y) i t) ↔ marked l U (put y i t)).trans (read rfl i rfl))

end TopologyByExample.OpenProblems.Resolved.BabelMarker
