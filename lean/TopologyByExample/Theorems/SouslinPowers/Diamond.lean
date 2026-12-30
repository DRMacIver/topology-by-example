/-
Copyright (c) 2026 Deklan Webster, David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster, David R. MacIver
-/
module

public import TopologyByExample.Theorems.SouslinPowers.Requirements
import TopologyByExample.Theorems.SouslinPowers.Limit
import TopologyByExample.Theorems.SouslinPowers.Reflection
import Mathlib.Tactic.FinCases

/-!
# The finite-tuple version of Jensen's free tree

The two-row reflection theorem follows by applying finite
reflection to a pair of rows that differ below the level.
There are then no nontrivial identifications to respect.

The original argument for pairs was written by Claude Opus 5.6 (Anthropic's AI model)
working under the direction of Deklan Webster.

Codex (OpenAI's AI model), working under the direction of David R. MacIver,
adapted that argument here to arbitrary finite tuples.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.ProjectivePowers

open Order

open OpenProblems.Resolved.FreeTree

local notation "Ω" => OrdinalCombinatorics.OmegaOne

variable {f : Ω → Row} {n : ℕ}

private theorem common {u v : Node} {x : Ω → ℤ} (hu : On f u x) (hv : On f v x) :
    ∃ w, Le f u w ∧ Le f v w := by
  rcases le_total u.1 v.1 with h | h
  · exact ⟨v,hu.le hv h,Le.refl _⟩
  exact ⟨u,Le.refl _,hv.le hu h⟩

/-- In the two-row case, disagreement implies distinct row numbers
at the reflecting level, giving ordinary pair reflection. -/
theorem Reflects.pairs (h : Reflects f) (R : Set (Node × Node)) (a₀ : Ω) :
    ∃ a > a₀, ∀ x y, InTree f a x → InTree f a y → ¬ Agree a x y →
    ∀ p ∈ R, On f p.1 x → On f p.2 y →
      ∃ q ∈ R, (q.1.1 < a ∧ q.2.1 < a) ∧ On f q.1 x ∧ On f q.2 y := by
  let S := {p : Fin 2 → Node | (p 0,p 1) ∈ R}
  obtain ⟨a,ha,hr⟩ := h 2 S a₀
  refine ⟨a,ha,?_⟩
  rintro x y ⟨i,hi⟩ ⟨j,hj⟩ hxy p hp hx hy
  have hij : i ≠ j := by
    rintro rfl
    exact hxy (hi.trans hj.symm)
  let X : Fin 2 → Ω → ℤ := ![x,y]
  let π : Fin 2 → ℕ := ![i,j]
  let P : Fin 2 → Node := ![p.1,p.2]
  have hπ : Injective π := by
    intro b c
    fin_cases b <;> fin_cases c <;> simp [π,hij,hij.symm]
  have hl (k) : On f (a,π k) (X k) := by
    fin_cases k
    · exact hi
    exact hj
  have hm (k) : On f (P k) (X k) := by
    fin_cases k
    · exact hx
    exact hy
  have hw (u) (hu : Below f a X u) :
      ∃ q, Coherent π q ∧ (∀ k, Le f (u k) (q k)) ∧ Meets f S q := by
    choose q hq hq' using fun k ↦ common (hu k).2 (hm k)
    exact ⟨q,fun _ _ he ↦ congrArg q (hπ he),hq,P,hp,hq'⟩
  obtain ⟨q,hq,hq'⟩ := hr X π hl hw
  exact ⟨(q 0,q 1),hq,⟨(hq' 0).1,(hq' 1).1⟩,(hq' 0).2,(hq' 1).2⟩

/-- Diamond gives a single integer tree reflecting all finite tuples. -/
theorem exists_tree (h : OrdinalCombinatorics.Diamond) :
    ∃ f : Ω → Row, Free f ∧ Reflects f := by
  obtain ⟨g⟩ := h
  obtain ⟨e,he⟩ := coding
  obtain ⟨f,hf⟩ := system (guesses g e)
  have hr := reflection g he hf
  refine ⟨f,⟨fun a n b hb ↦ (hf a).initial n b hb,
    fun a b hb m ↦ (hf a).extend b hb m,?_,hr.pairs⟩,hr⟩
  intro b m k
  obtain ⟨a,ha,hmin⟩ := (wellFounded_lt (α := Ω)).has_min (Ioi b) (exists_gt b)
  have hc : b ⋖ a := ⟨ha,fun c h₁ h₂ ↦ hmin c h₁ h₂⟩
  obtain ⟨n,hn⟩ := (hf a).split b hc m k
  exact ⟨a,n,ha,hn⟩

end TopologyByExample.ProjectivePowers
