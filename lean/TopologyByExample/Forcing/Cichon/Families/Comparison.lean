/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cichon.Families.Regions

/-!
# Comparing point and code presentations

A surjective interpretation of points detects inclusion of sections.
Small sets of points lift to small sets of representatives, and small
sets of representatives project to small sets of points.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.Reflection.Presentation

open ZFSet

variable {N : Set ZFSet.{u}} [TransitiveModel N]
variable {r : (ℕ → ℕ) → (ℕ → ℕ) → Prop} {X p K D F : ZFSet.{u}}
variable {R : ZFSet.{u} → ZFSet.{u} → Prop} {J : ZFSet.{u} → Prop}
variable (h : Presentation N r X p R J)

include h

theorem point {f : ZFSet.{u}} (hf : f ∈ omegaFunsIn N) : apply p f ∈ X :=
  apply_mem_codomain h.onto.1 hf

theorem lift_point {y : ZFSet.{u}} (hy : y ∈ X) :
    ∃ f ∈ omegaFunsIn N, apply p f = y := by
  obtain ⟨f, hf, he⟩ := h.onto.2 y hy
  exact ⟨f, hf, apply_eq_of_mem (isFunction_of_isFunc h.onto.1) he⟩

theorem membership {c f : ZFSet.{u}} {a x : ℕ → ℕ}
    (hc : c ∈ omegaFunsIn N) (hf : f ∈ omegaFunsIn N) (ha : ReadsReal c a)
    (hx : ReadsReal f x) : apply p f ∈ region X R c ↔ r a x :=
  mem_sep.trans ((and_iff_right (h.point hf)).trans (h.reads _ hc _ hf _ _ ha hx))

theorem inclusion {c d : ZFSet.{u}} {a b : ℕ → ℕ}
    (hc : c ∈ omegaFunsIn N) (hd : d ∈ omegaFunsIn N) (ha : ReadsReal c a)
    (hb : ReadsReal d b) : region X R c ⊆ region X R d ↔ InclusionIn N r a b := by
  constructor
  · intro hs x hx
    obtain ⟨f, hf, he⟩ := inside_iff.mp hx
    exact fun hm => (h.membership hd hf hb he).mp (hs ((h.membership hc hf ha he).mpr hm))
  · intro hs y hy
    obtain ⟨f, hf, rfl⟩ := h.lift_point (mem_sep.mp hy).1
    obtain ⟨x, hx, he⟩ := readsReal_inside hf
    exact (h.membership hd hf hb he).mpr (hs x hx ((h.membership hc hf ha he).mp hy))

theorem point_image (hK : K ∈ N) (hd : Small N K D) (hs : D ⊆ omegaFunsIn N) :
    ∃ F, Small N K F ∧ F ⊆ X ∧ Matched D F (fun f y => pair f y ∈ p) :=
  hd.matching hK h.space
    (Delta0Pred.pair_mem_const TransitiveModel.trans TransitiveModel.nonempty h.map_mem 0 1
      |>.toDefinable)
    fun _ hf => ⟨_, h.point (hs hf), pair_apply_mem (isFunction_of_isFunc h.onto.1)
      ((dom_eq_of_isFunc h.onto.1).symm ▸ hs hf)⟩

theorem point_lifts (hK : K ∈ N) (hf : Small N K F) (hs : F ⊆ X) :
    ∃ D, Small N K D ∧ D ⊆ omegaFunsIn N ∧ Matched F D (fun y f => pair f y ∈ p) :=
  hf.matching hK omegaFunsIn_mem
    (Delta0Pred.pair_mem_const TransitiveModel.trans TransitiveModel.nonempty h.map_mem 1 0
      |>.toDefinable)
    fun y hy => h.onto.2 y (hs hy)

end TopologyByExample.Forcing.Reflection.Presentation
