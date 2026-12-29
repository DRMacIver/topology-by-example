/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster, David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.SlowBranches.Seed
public import TopologyByExample.OpenProblems.Resolved.IntervalBranches.Rows

/-!
# Simultaneous assignment of rows for two relations

Besides the relation on rational observations used for reflection, a node
carries a relation on the natural numbers. Its second component records the
integer part of the reciprocal of each clipped gap. Both relations depend
only on readings at strictly lower levels.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, adapting work directed by Deklan Webster.
-/

open Set Filter Topology Function TopologicalSpace

@[expose] public noncomputable section

namespace TopologyByExample.IntervalSplitting.Slow

open BinarySplitting (Code Rows)

/-- The integer interval containing the argument of the interpolation. -/
def slot (D : Colouring) (t : Node) (n : ℕ) : ℕ := ⌊(clipped (gap D t) n)⁻¹⌋₊

/-- The relation that tests individual terms of the sequence. -/
def positions (D : Colouring) (t : Node) : Set (Code × ℕ) :=
  range fun n ↦ ({n}, slot D t n)

/-- Both sets of restrictions on the row at a node. -/
def relations (D : Colouring) (e : Label) (t : Node) : Bool → Set (Code × ℕ)
  | false => D.relation e t
  | true => positions D t

theorem small (D : Colouring) (e : Label) (t : Node) : ∀ b, (relations D e t b).Countable
  | false => D.countable_relation e t
  | true => countable_range _

theorem relations_eq (D D' : Colouring) (e : Label) (t : Node) (hn : D.num = D'.num)
    (hl : ∀ u : Node, u.1 < t.1 → D.lab u = D'.lab u) :
    relations D e t = relations D' e t := by
  funext b
  cases b with
  | false => exact D.relation_eq e t hn hl
  | true =>
    simp only [relations, positions, slot, gap_eq D t hn hl]

/-- Each node receives rows outside the countable exceptional sets for both
relations and all their finite refinements. -/
theorem assign_pair (S : Rows) (e : Label) (pool : (Node × ℕ × OmegaOne) ↪ Code) :
    ∃ (D : Colouring) (r : Node → ℕ → OmegaOne),
      (∀ t n, D.lab t n = labOf (fun m ↦ S.row (pool (t, m, r t m))) n) ∧
      ∀ t b m (σ : Fin m → Bool), pool (t, m, r t m) ∉
        S.bad (derived (relations D e t b) (fun k ↦ S.row (pool (t, k, r t k))) m σ) := by
  classical
  have hc (i : OmegaOne) : Countable (Iio i) := (OmegaOne.countable_Iio _).to_subtype
  choose num hnum using fun i : OmegaOne ↦ Countable.exists_injective_nat (Iio i)
  have fresh (R : Bool → Set (Code × ℕ)) (t : Node) (m : ℕ) (ρ : ℕ → ℕ → Bool) :
      ∃ j : OmegaOne, (∀ b, (R b).Countable) → ∀ b (σ : Fin m → Bool),
        pool (t, m, j) ∉ S.bad (derived (R b) ρ m σ) := by
    by_cases hR : ∀ b, (R b).Countable
    · have hbad : (⋃ (b : Bool) (σ : Fin m → Bool), S.bad (derived (R b) ρ m σ)).Countable :=
        countable_iUnion fun b ↦ countable_iUnion fun σ ↦
          S.small _ (countable_derived (hR b) ρ m σ)
      have hi : Injective (fun j ↦ pool (t, m, j)) := fun _ _ h ↦
        (Prod.mk.inj (Prod.mk.inj (pool.injective h)).2).2
      obtain ⟨j, hj⟩ : ∃ j, j ∉ (fun j ↦ pool (t, m, j)) ⁻¹'
          (⋃ (b : Bool) (σ : Fin m → Bool), S.bad (derived (R b) ρ m σ)) := by
        by_contra! h
        exact not_countable (α := OmegaOne)
          (countable_univ_iff.mp ((hbad.preimage hi).mono fun j _ ↦ h j))
      exact ⟨j, fun _ b σ hσ ↦ hj (mem_iUnion.mpr ⟨b, mem_iUnion.mpr ⟨σ, hσ⟩⟩)⟩
    · exact ⟨⊥, fun h ↦ (hR h).elim⟩
  let prefixRows (t : Node) (m : ℕ) (pr : ∀ k : ℕ, k < m → OmegaOne) (k : ℕ) : ℕ → Bool :=
    if hk : k < m then S.row (pool (t, k, pr k hk)) else fun _ ↦ false
  let idx (R : Bool → Set (Code × ℕ)) (t : Node) : ℕ → OmegaOne :=
    wellFounded_lt.fix (C := fun _ ↦ OmegaOne)
      (fun m pr ↦ (fresh R t m (prefixRows t m pr)).choose)
  have hidx (R : Bool → Set (Code × ℕ)) (hR : ∀ b, (R b).Countable) (t : Node)
      (b : Bool) (m : ℕ) (σ : Fin m → Bool) :
      pool (t, m, idx R t m) ∉
        S.bad (derived (R b) (fun k ↦ S.row (pool (t, k, idx R t k))) m σ) := by
    have he : idx R t m = (fresh R t m (prefixRows t m fun k _ ↦ idx R t k)).choose :=
      wellFounded_lt.fix_eq _ m
    have hd : derived (R b) (fun k ↦ S.row (pool (t, k, idx R t k))) m σ =
        derived (R b) (prefixRows t m fun k _ ↦ idx R t k) m σ :=
      derived_congr σ fun k hk ↦ by simp [prefixRows, hk]
    rw [hd, he]
    exact (fresh R t m _).choose_spec hR b σ
  let mkD (f : Node → ℕ → OmegaOne) : Colouring :=
    ⟨fun i ↦ ⟨num i, hnum i⟩, fun t n ↦ labOf (fun m ↦ S.row (pool (t, m, f t m))) n⟩
  let prior (i : OmegaOne) (prev : ∀ j : OmegaOne, j < i → Node → ℕ → OmegaOne)
      (t : Node) : ℕ → OmegaOne := if h : t.1 < i then prev t.1 h t else fun _ ↦ ⊥
  let step (i : OmegaOne) (prev : ∀ j : OmegaOne, j < i → Node → ℕ → OmegaOne)
      (t : Node) : ℕ → OmegaOne := idx (relations (mkD (prior i prev)) e t) t
  let stages : OmegaOne → Node → ℕ → OmegaOne := wellFounded_lt.fix step
  have hst (i : OmegaOne) : stages i = step i (fun j _ ↦ stages j) :=
    wellFounded_lt.fix_eq step i
  let f (t : Node) : ℕ → OmegaOne := stages t.1 t
  refine ⟨mkD f, f, fun _ _ ↦ rfl, fun t b m σ ↦ ?_⟩
  let g := prior t.1 (fun j _ ↦ stages j)
  have hrel : relations (mkD f) e t = relations (mkD g) e t := by
    refine relations_eq (mkD f) (mkD g) e t rfl fun u hu ↦ ?_
    have hg : g u = f u := dite_eq_left hu
    change (fun n ↦ labOf (fun m ↦ S.row (pool (u, m, f u m))) n) =
      fun n ↦ labOf (fun m ↦ S.row (pool (u, m, g u m))) n
    rw [hg]
  have hf : f t = idx (relations (mkD f) e t) t := by
    change stages t.1 t = _
    rw [hst t.1, hrel]
  rw [hf]
  exact hidx _ (small (mkD f) e t) t b m σ

end TopologyByExample.IntervalSplitting.Slow
