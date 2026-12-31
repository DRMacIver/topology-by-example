/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.StationContacts.Levels
import Mathlib.Tactic.Linarith
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Separating the stations of regular contacts

Translate both ends of each contact by the same amount. In the smaller
patches uniqueness for the old affine formulas rules out extra solutions.
Compactness excludes solutions in the transition regions.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology Metric Filter

namespace TopologyByExample.FixedPointIndex.StationContacts

variable {X : Type*} [TopologicalSpace X] [T2Space X]
  {F G : V → X} {D U : Set V} {ε : ℝ}

/-- Separate the stations of a finite set of regular contacts. -/
theorem separate (hf : Continuous F) (hg : Continuous G) (hi : Injective F)
    (hj : Injective G) (hd : IsCompact D) (hp : ∀ p ∈ D, p.2.1 = 0) (hu : IsOpen U)
    (ht : contacts D F G ⊆ U ×ˢ U) (hc : (contacts D F G).Finite)
    (hr : ∀ p ∈ contacts D F G, Regular F G p.1) (he : 0 < ε) :
    ∃ P Q : V ≃ₜ V, Small P U ε ∧ Small Q U ε ∧
      InjOn (fun p : V × V ↦ p.1.1) (contacts D (F ∘ P) (G ∘ Q)) ∧
      ∀ p ∈ contacts D (F ∘ P) (G ∘ Q), Regular (F ∘ P) (G ∘ Q) p.1 := by
  let T := contacts D F G
  let x (i : T) := i.val.1
  let y (i : T) := i.val.2
  have eq (i : T) : F (x i) = G (y i) := i.property.2
  have hx : Injective x := fun i j h ↦ Subtype.ext (Prod.ext h
    (hj ((eq i).symm.trans ((congrArg F h).trans (eq j)))))
  have hy : Injective y := fun i j h ↦ Subtype.ext (Prod.ext
    (hi ((eq i).trans ((congrArg G h).trans (eq j).symm))) h)
  let : Finite T := hc.to_subtype
  obtain ⟨O, r, ho, ho', hr', hP⟩ := patches hu (fun i : T ↦ (ht i.property).1) hx
  obtain ⟨W, s, hw, hw', hs, hQ⟩ := patches hu (fun i : T ↦ (ht i.property).2) hy
  choose b hb hb' using fun i : T ↦ Metric.eventually_nhds_iff.mp
    ((hr _ i.property).unique hj i.property.2 (zero_offset hp i.property.1))
  let Z := ⋃ i : T, (O i ∩ ball (x i) (b i / 2)) ×ˢ W i
  have hz : IsOpen Z :=
    isOpen_iUnion fun i ↦ ((ho i).inter isOpen_ball).prod (hw i)
  have hsub : T ⊆ Z := fun p h ↦ mem_iUnion.mpr ⟨⟨p, h⟩,
    ⟨ho' _, mem_ball_self (half_pos (hb _))⟩, hw' _⟩
  obtain ⟨d, hd', hd₀⟩ := control (compact_vertical hd) hf hg hz
    (fun p h h' ↦ hsub ⟨h, h'⟩)
  let a := min ε d
  have ha : 0 < a := lt_min he hd'
  obtain ⟨t, ht', hm⟩ := levels (ι := T) (fun i ↦ (x i).1)
    (fun i ↦ min (min a (b i / 2)) (min (r i) (s i)))
    (fun i ↦ lt_min (lt_min ha (half_pos (hb _))) (lt_min (hr' i) (hs i)))
  let v (i : T) : V := ((x i).1 - t i, 0, 0)
  have hv (i) : (‖v i‖ < a ∧ ‖v i‖ < b i / 2) ∧ ‖v i‖ < r i ∧ ‖v i‖ < s i := by
    simpa only [v, lt_min_iff] using hm i
  obtain ⟨P, hp', hp₀⟩ := hP ha v (fun i ↦ lt_min (hv i).1.1 (hv i).2.1)
  obtain ⟨Q, hq', hq₀⟩ := hQ ha v (fun i ↦ lt_min (hv i).1.1 (hv i).2.2)
  have core (p) (h : p ∈ contacts D (F ∘ P) (G ∘ Q)) :
      Regular (F ∘ P) (G ∘ Q) p.1 ∧
      ∃ i : T, (P p.1, Q p.2) = i.val ∧ p.1.1 = t i := by
    have heq : F (P p.1) = G (Q p.2) := h.2
    have h₀ := hd₀ p h.1 _ _ (lt_min_iff.mp (hp'.small _)).2
      (lt_min_iff.mp (hq'.small _)).2 heq
    obtain ⟨i, ⟨h₁, h₂⟩, h₃⟩ := mem_iUnion.mp h₀
    have hn : dist (P p.1) (x i) < b i := by
      refine (dist_triangle _ p.1 _).trans_lt ?_
      rw [hp₀ i _ h₁, dist_eq_norm, add_sub_cancel_left]
      linarith only [(hv i).1.2, mem_ball.mp h₂]
    have h₂' : offset (P p.1) (Q p.2) = 0 := by
      rw [hp₀ i _ h₁, hq₀ i _ h₃]
      simpa only [offset, v, Prod.fst_add, Prod.snd_add, add_sub_add_right_eq_sub, add_zero]
        using zero_offset hp h.1
    have e : (P p.1, Q p.2) = i.val := hb' i hn _ heq h₂'
    have hpp : P p.1 = x i := congrArg Prod.fst e
    refine ⟨Regular.translate hj ((ho i).eventually_mem h₁ |>.mono (hp₀ i))
      ((hw i).eventually_mem h₃ |>.mono (hq₀ i)) heq ?_, i, e, ?_⟩
    · rw [hpp]
      exact hr _ i.property
    rw [hp₀ i _ h₁] at hpp
    have hxx : p.1.1 + ((x i).1 - t i) = (x i).1 := congrArg Prod.fst hpp
    linarith
  refine ⟨P, Q, ⟨hp'.inside, fun z ↦ (lt_min_iff.mp (hp'.small z)).1⟩,
    ⟨hq'.inside, fun z ↦ (lt_min_iff.mp (hq'.small z)).1⟩, ?_, fun p h ↦ (core p h).1⟩
  intro p h q h' e
  obtain ⟨i, hi', hi''⟩ := (core _ h).2
  obtain ⟨j, hj', hj''⟩ := (core _ h').2
  have hij := ht' (hi''.symm.trans (e.trans hj''))
  rw [hij, ← hj'] at hi'
  exact Prod.ext (P.injective (congrArg Prod.fst hi')) (Q.injective (congrArg Prod.snd hi'))

assert_standard_axioms separate

end TopologyByExample.FixedPointIndex.StationContacts
