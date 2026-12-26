/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CofinalitySpectrum.Orders

/-!
# Restriction follows from definability and concatenation

Take the largest attainable prefix length below the requested length. If it falls short,
append the next prescribed letter to contradict maximality.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

namespace TopologyByExample.CofinalitySpectrum

universe u

open Set Cardinal

universe v

namespace Language

variable {A : Type v} {X : A → Type u} {M : Language X} {a : A}

variable [∀ i, LinearOrder (X i)]

private theorem prefix_definable (w : M.W a) (b : X a) :
    M.Definable a {c | c ≤ b ∧ ∃ z : M.W a, M.len z = c ∧
      ∀ i < c, M.read z i = M.read w i} := by
  have h : M.Form [.point a, .word a, .point a] (fun e ↦
      (e.1 : X a) < e.2.2.1 → M.read e.2.1 e.1 = M.read w e.1) :=
    .imp (.lt (.var (s := .point a)) (.weak (.weak .var)))
      (.eq (.eval (.weak .var) .var) (.eval (.param (s := .word a) w) .var))
  have he : M.Form [.word a, .point a] (fun e ↦ M.len e.1 = e.2.1 ∧
      ∀ i < e.2.1, M.read e.1 i = M.read w i) :=
    .and (.eq (.length .var) (.weak .var)) (.all (.point a) h)
  exact .and (.le .var (.param (s := .point a) b)) (.ex (.word a) he)

variable [∀ i, BoundedOrder (X i)]

/-- Every restriction to a shorter length is represented in the word sort. -/
theorem ESTT.restrict (h : M.ESTT) (w : M.W a) (b : X a) (hb : b ≤ M.len w) :
    ∃ z : M.W a, M.len z = b ∧ ∀ i < b, M.read z i = M.read w i := by
  obtain ⟨u, hu⟩ := h.empty a
  obtain ⟨c, ⟨hc, z, hz, he⟩, hmax⟩ := (h.finite a _ (prefix_definable (M := M) w b)
    ⟨⊥, bot_le, u, hu, fun i hi ↦ (not_lt_bot hi).elim⟩).2
  rcases hc.eq_or_lt with rfl | hlt
  · exact ⟨z, hz, he⟩
  have hzd : M.len z < M.d a := hz.trans_lt (hlt.trans_le (hb.trans (h.bound w)))
  obtain ⟨v, hlt', hv, hvz, hv'⟩ := h.append z hzd (M.read w c)
  apply (hlt'.not_ge _).elim
  rw [hz]
  refine hmax ⟨hv _ (hz.trans_lt hlt), v, rfl, ?_⟩
  intro i hi
  rcases lt_trichotomy i (M.len z) with h | rfl | h
  · exact (hvz _ h).trans (he _ (h.trans_eq hz))
  · exact hv'.trans (congrArg (M.read w) hz.symm)
  exact (hi.not_ge (hv i h)).elim

end Language

end TopologyByExample.CofinalitySpectrum
