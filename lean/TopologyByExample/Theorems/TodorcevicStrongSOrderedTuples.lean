/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.TodorcevicStrongSUniformThinning
public import Mathlib.Data.Fintype.Lattice

/-!
# Choosing a uniform least scale coordinate

A cofinal family of nonempty finite tuples has a cofinal subfamily with one
fixed least ordinal coordinate. Eventual scale comparison can then be made
pointwise beyond one common finite stage. This supplies the genuine ordering
hypothesis used by the simultaneous escape theorem.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter

namespace TopologyByExample.TodorcevicStrongS

/-- A cofinal family can have its least tuple coordinate at one fixed index. -/
theorem CofinalOn.fixed_minimum {J ι : Type*} [Finite ι] [Nonempty ι]
    {v : J → ι → OmegaOne} {S : Set J} (hS : CofinalOn v S) :
    ∃ i₀ : ι, CofinalOn v {x ∈ S | ∀ i, v x i₀ ≤ v x i} := by
  classical
  choose least hleast using fun x : J ↦ Finite.exists_min (v x)
  obtain ⟨i₀, hi⟩ := hS.exists_cofinal_fiber least (to_countable _)
  refine ⟨i₀, hi.mono ?_⟩
  intro x hx
  exact ⟨hx.1, hx.2 ▸ hleast x⟩

/-- The least scale coordinate is uniformly pointwise least on a cofinal subfamily. -/
theorem CofinalOn.uniform_minimum {J ι : Type*} [Finite ι] [Nonempty ι]
    {v : J → ι → OmegaOne} {S : Set J} (hS : CofinalOn v S)
    (f : OmegaOne → ℕ → ℕ)
    (hinc : ∀ a b, a < b → ∀ᶠ n in atTop, f a n < f b n) :
    ∃ (i₀ : ι) (m : ℕ),
      CofinalOn v {x ∈ S | ∀ i n, m ≤ n → f (v x i₀) n ≤ f (v x i) n} := by
  obtain ⟨i₀, hi⟩ := hS.fixed_minimum
  obtain ⟨m, hm⟩ := hi.exists_cofinal_piece
    (fun m ↦ {x ∈ S | ∀ i n, m ≤ n → f (v x i₀) n ≤ f (v x i) n}) (by
      rintro x ⟨hx, hmin⟩
      have he (i : ι) : ∀ᶠ n in atTop, f (v x i₀) n ≤ f (v x i) n := by
        rcases (hmin i).eq_or_lt with h | h
        · exact Eventually.of_forall (fun _ ↦ h ▸ le_rfl)
        · exact (hinc _ _ h).mono fun _ h ↦ h.le
      obtain ⟨m, hm⟩ := eventually_atTop.1 (eventually_all.2 he)
      exact mem_iUnion.2 ⟨m, hx, fun i n hn ↦ hm n hn i⟩)
  exact ⟨i₀, m, hm⟩

end TopologyByExample.TodorcevicStrongS
