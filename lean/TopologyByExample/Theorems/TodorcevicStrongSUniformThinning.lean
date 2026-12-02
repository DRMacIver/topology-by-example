/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.TodorcevicStrongSCofinalTuples
public import TopologyByExample.Theorems.TodorcevicStrongSOrdinalCodes

/-!
# Uniform cofinal refinements for the meeting argument

Cofinal families of finite tuples can be restricted so that domination starts
at one common coordinate, the ordinal-code restrictions are fixed, and finite
ambient prefixes are fixed. These are actual cofinal subfamilies obtained from
countable covers, not additional hypotheses on the unbounded scale.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter

namespace TopologyByExample.TodorcevicStrongS

/-- The countable family of restrictions of the injective ordinal codes at one level. -/
abbrev CodeLevel (a : OmegaOne) := range fun b : Ici a ↦ codeRestriction a b.val

instance (a : OmegaOne) : Countable (CodeLevel a) :=
  (countable_codeRestrictions a).to_subtype

/-- Label an ordinal by its restriction at an earlier level, with a harmless default otherwise. -/
def codeLabel (a b : OmegaOne) : CodeLevel a := by
  classical
  exact if h : a ≤ b then ⟨codeRestriction a b, ⟨⟨b, h⟩, rfl⟩⟩
    else ⟨codeRestriction a a, ⟨⟨a, show a ≤ a from le_rfl⟩, rfl⟩⟩

/-- Above the level, the label is exactly the actual code restriction. -/
theorem codeLabel_val {a b : OmegaOne} (h : a ≤ b) :
    (codeLabel a b).val = codeRestriction a b := by
  simp only [codeLabel, dite_eq_left h]

/-- Countable code levels become constant on a cofinal finite-tuple subfamily. -/
theorem CofinalOn.fixed_codes {J ι : Type*} [Finite ι]
    {v : J → ι → OmegaOne} {S : Set J} (hS : CofinalOn v S) (c : OmegaOne)
    (habove : ∀ x ∈ S, ∀ i, c ≤ v x i) :
    ∃ e : ι → Iio c → ℕ,
      CofinalOn v {x ∈ S | ∀ i, codeRestriction c (v x i) = e i} := by
  let label (x : J) (i : ι) := codeLabel c (v x i)
  obtain ⟨e, he⟩ := hS.exists_cofinal_fiber label (to_countable _)
  refine ⟨fun i ↦ (e i).val, he.mono ?_⟩
  intro x hx
  refine ⟨hx.1, fun i ↦ ?_⟩
  have h := congrArg (fun f : ι → CodeLevel c ↦ (f i).val) hx.2
  change (codeLabel c (v x i)).val = (e i).val at h
  rwa [codeLabel_val (habove x hx.1 i)] at h

/-- An eventual lower bound for all coordinates starts uniformly on a cofinal subfamily. -/
theorem CofinalOn.uniform_domination {J ι : Type*} [Finite ι]
    {v : J → ι → OmegaOne} {S : Set J} (hS : CofinalOn v S)
    (f : OmegaOne → ℕ → ℕ)
    (hinc : ∀ a b, a < b → ∀ᶠ n in atTop, f a n < f b n)
    (c : OmegaOne) (habove : ∀ x ∈ S, ∀ i, c < v x i) :
    ∃ m : ℕ, CofinalOn v {x ∈ S | ∀ i n, m ≤ n → f c n < f (v x i) n} := by
  apply hS.exists_cofinal_piece (fun m ↦ {x ∈ S | ∀ i n, m ≤ n → f c n < f (v x i) n})
  intro x hx
  have h : ∀ᶠ n in atTop, ∀ i, f c n < f (v x i) n :=
    eventually_all.2 fun i ↦ hinc c (v x i) (habove x hx i)
  obtain ⟨m, hm⟩ := eventually_atTop.1 h
  exact mem_iUnion.2 ⟨m, hx, fun i n hn ↦ hm n hn i⟩

/-- Finite ambient prefixes become constant on a cofinal finite-tuple subfamily. -/
theorem CofinalOn.fixed_prefixes {J ι : Type*} [Finite ι]
    {v : J → ι → OmegaOne} {S : Set J} (hS : CofinalOn v S)
    (u : OmegaOne → ℕ → ℕ) (n : ℕ) :
    ∃ t : ι → Fin n → ℕ,
      CofinalOn v {x ∈ S | ∀ i, ∀ k : Fin n, u (v x i) k = t i k} := by
  let label (x : J) (i : ι) (k : Fin n) := u (v x i) k
  obtain ⟨t, ht⟩ := hS.exists_cofinal_fiber label (to_countable _)
  refine ⟨t, ht.mono ?_⟩
  intro x hx
  exact ⟨hx.1, fun i k ↦ congrFun (congrFun hx.2 i) k⟩

end TopologyByExample.TodorcevicStrongS
