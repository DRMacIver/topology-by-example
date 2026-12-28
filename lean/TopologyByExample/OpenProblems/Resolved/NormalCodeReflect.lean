/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import Mathlib.Data.Set.Countable
public import Mathlib.Data.Set.Finite.Lattice
public import Mathlib.SetTheory.Cardinal.Basic

/-!
# Countable reflection for families of finite patterns

A countable set of parameters can be closed under countable obstructions. Every pattern
over the resulting set with even one realization avoiding it can then be realized away
from any countable set. These are the parts of the elementary submodel argument we need.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set

namespace TopologyByExample.OpenProblems.Resolved.CodedSpaces

variable {I P X : Type}

/-- A pattern can be realized with its extra coordinates outside any countable set. -/
def Spread (ok : X → Prop) (extra : X → Set I) : Prop :=
  ∀ C : Set I, C.Countable → ∃ x, ok x ∧ Disjoint (extra x) C

/-- Reflect all countable obstructions whose finite supports lie in the model. -/
theorem reflect (supp : P → Set I) (fin : ∀ p, (supp p).Finite)
    (small : ∀ M : Set I, M.Countable → {p | supp p ⊆ M}.Countable)
    (ok : P → X → Prop) (extra : P → X → Set I) (seed : Set I) (hs : seed.Countable) :
    ∃ M : Set I, M.Countable ∧ seed ⊆ M ∧
      ∀ p, supp p ⊆ M → (∃ x, ok p x ∧ Disjoint (extra p x) M) →
        Spread (ok p) (extra p) := by
  classical
  have block (p : P) : ∃ C : Set I, C.Countable ∧
      ((∃ x, ok p x ∧ Disjoint (extra p x) C) → Spread (ok p) (extra p)) := by
    by_cases h : Spread (ok p) (extra p)
    · exact ⟨∅, countable_empty, fun _ => h⟩
    unfold Spread at h
    push Not at h
    obtain ⟨C, hc, hb⟩ := h
    exact ⟨C, hc, fun ⟨x, hx, hd⟩ => (hb x hx hd).elim⟩
  choose C hc hb using block
  let step (s : Set I) := s ∪ ⋃ p ∈ {p | supp p ⊆ s}, C p
  let f : ℕ → Set I := Nat.rec seed (fun _ s => step s)
  have mono : Monotone f := monotone_nat_of_le_succ fun _ => subset_union_left
  have cnt (n : ℕ) : (f n).Countable := by
    induction n with
    | zero => exact hs
    | succ n ih => exact ih.union ((small _ ih).biUnion fun p _ => hc p)
  refine ⟨⋃ n, f n, countable_iUnion cnt, subset_iUnion f 0, ?_⟩
  rintro p hp ⟨x, hx, hd⟩
  rw [← (fin p).coe_toFinset] at hp
  obtain ⟨n, hn⟩ := mono.directed_le.exists_mem_subset_of_finset_subset_biUnion hp
  rw [(fin p).coe_toFinset] at hn
  refine hb p ⟨x, hx, hd.mono_right ?_⟩
  intro a ha
  exact mem_iUnion.mpr ⟨n + 1, Or.inr (mem_biUnion hn ha)⟩

/-- Countably many spreading patterns admit simultaneous realizations on disjoint petals. -/
theorem scatter [Countable P] (ok : P → X → Prop) (extra : P → X → Set I)
    (small : ∀ p x, (extra p x).Countable) (h : ∀ p, Spread (ok p) (extra p))
    (M : Set I) (hm : M.Countable) :
    ∃ f : P → X, (∀ p, ok p (f p) ∧ Disjoint (extra p (f p)) M) ∧
      Pairwise (fun p q => Disjoint (extra p (f p)) (extra q (f q))) := by
  classical
  let r : P → P → Prop := WellOrderingRel
  have wf : WellFounded r := WellOrderingRel.isWellOrder.wf
  let avoid (p : P) (g : ∀ q, r q p → X) := M ∪ ⋃ q, ⋃ e : r q p, extra q (g q e)
  have step (p : P) (g : ∀ q, r q p → X) :=
    h p (avoid p g) (hm.union (countable_iUnion fun q => countable_iUnion fun e => small q _))
  let f := wf.fix (C := fun _ => X) fun p g => (step p g).choose
  have spec (p : P) : ok p (f p) ∧ Disjoint (extra p (f p)) (avoid p fun q _ => f q) := by
    have eq : f p = (step p fun q _ => f q).choose := wf.fix_eq _ p
    rw [eq]
    exact (step p fun q _ => f q).choose_spec
  have sep (p q : P) (e : r q p) : Disjoint (extra p (f p)) (extra q (f q)) :=
    (spec p).2.mono_right fun _ hx => Or.inr (mem_iUnion.mpr ⟨q, mem_iUnion.mpr ⟨e, hx⟩⟩)
  refine ⟨f, fun p => ⟨(spec p).1, (spec p).2.mono_right subset_union_left⟩, ?_⟩
  intro p q hpq
  rcases trichotomous_of WellOrderingRel p q with e | e | e
  · exact (sep q p e).symm
  · exact (hpq e).elim
  · exact sep p q e

end TopologyByExample.OpenProblems.Resolved.CodedSpaces
