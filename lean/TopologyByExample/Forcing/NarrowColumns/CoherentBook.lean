/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Tall.Book
public import TopologyByExample.Forcing.HechlerSouslin.Admissible
import TopologyByExample.Crosswalk.AssertDecl
import TopologyByExample.Forcing.LongMixedTower.WideParam

/-!
# Bookkeeping for an iteration preserving a fixed Souslin tree

Test the proposed relation in the intermediate extension. Use it if it
is a ccc preorder with top zero and its product with the fixed tree is ccc.
Otherwise take the full relation. The product test is the indexed-family
criterion of `HechlerSouslin.Admissible`.

The formula for linkedness is adapted from Claude (Anthropic's AI model).
This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.Tall

open TransitiveModel CoherentTree FSFrame HechlerSouslin

/-- The relations accepted when preserving the tree `S`. -/
@[expose] def TreeAccept (S W : ZFSet.{u}) (N : Set ZFSet.{u}) (R : ZFSet.{u}) : Prop :=
  Accept N W W R ∧ Linked N S W R

theorem TreeAccept.restrict {M N : Set ZFSet.{u}} {S W R : ZFSet.{u}}
    (h : TreeAccept S W N R) (hs : M ⊆ N) : TreeAccept S W M R :=
  ⟨h.1.restrict hs, fun A hA ↦ h.2 A (hs hA)⟩

private theorem linked_formula : PureFormula.{u} (fun N ρ ↦ Linked N (ρ 2) (ρ 1) (ρ 0)) := by
  have htriple (i x p e : ℕ) : PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦
      ZFSet.pair (ρ x) (ZFSet.pair (ρ p) (ρ e)) ∈ ρ i) :=
    (PureDelta0.bex_ran i ((PureDelta0.isPair (p + 1) (e + 1) 0).and
      (PureDelta0.pair_mem (x + 1) 0 (i + 1)))).of_iff fun ρ ↦
        ⟨fun ⟨q, _, he, h⟩ ↦ by
          simp only [envCons_zero, envCons_succ] at he h
          rwa [he] at h, fun h ↦ ⟨_, mem_ran.mpr ⟨_, h⟩, rfl, h⟩⟩
  have h := (PureDelta0.ball 2 (PureDelta0.bex 3 ((PureDelta0.mem 1 0).and (PureDelta0.bex 4
    (PureDelta0.bex 6 (htriple 4 2 1 0)))))).imp (PureDelta0.bex 2 (PureDelta0.bex 3
      ((PureDelta0.eq 1 0).not.and (PureDelta0.bex 4 (PureDelta0.bex 5 (PureDelta0.bex 7
        (PureDelta0.bex 8 ((htriple 6 5 3 1).and ((htriple 6 4 2 0).and
          ((pureDelta0_meets 8 7 3 2).and (PureDelta0.bex 9 ((PureDelta0.subset 2 0).and
            (PureDelta0.subset 1 0)))))))))))))
  exact h.toPureFormula.all

/-- Relation `R` is the outcome of testing `D` with the fixed tree. -/
@[expose] def TreeUses (S W : ZFSet.{u}) (N : Set ZFSet.{u}) (R D : ZFSet.{u}) : Prop :=
  (TreeAccept S W N D ∧ R = D) ∨
    (¬ TreeAccept S W N D ∧ ∀ x ∈ W, ∀ y ∈ W, ZFSet.pair x y ∈ R)

private theorem tree_formula : PureFormula.{u}
    (fun N ρ ↦ TreeUses (ρ 3) (ρ 2) N (ρ 0) (ρ 1)) := by
  have h := (accept_formula.{u}.reindex (fun | 1 => 1 | _ => 2)).and
    (linked_formula.reindex (fun | 0 => 1 | 1 => 2 | _ => 3))
  exact (h.and (PureDelta0.eq 0 1).toPureFormula).or (h.not.and
    (PureDelta0.ball 2 (PureDelta0.ball 3 (PureDelta0.pair_mem 1 0 2))).toPureFormula)

private theorem TreeUses.self {S W R D : ZFSet.{u}} {N : Set ZFSet.{u}}
    (h : TreeUses S W N R D) : Uses N W W R R := by
  rcases h with ⟨ha, rfl⟩ | ⟨-, hall⟩
  · exact Or.inl ⟨ha.1, rfl⟩
  by_cases h : Accept N W W R
  · exact Or.inl ⟨h, rfl⟩
  exact Or.inr ⟨h, hall⟩

variable {M : CTM.{u}} {I : FSFrame M.carrier} {book raw S : ZFSet.{u}}
  {hb : book ∈ M.carrier} {hbf : ZFSet.IsFunc I.L I.names book}

/-- The iteration checks products against a fixed tree. -/
@[expose] def TreeBook (I : FSFrame M.carrier) (S : ZFSet.{u}) {book : ZFSet.{u}}
    (hb : book ∈ M.carrier) (hbf : ZFSet.IsFunc I.L I.names book) (raw : ZFSet.{u}) : Prop :=
  ∀ α, ∀ hα : α ∈ I.L, HasCCC M.carrier (I.before hb hbf hα) ∧
    ∀ K, ∀ hK : IsGeneric (I.before hb hbf hα) K, TreeUses S I.W (M.extend _ hK).carrier
      (I.eval (apply book α) (genericSet (I.before hb hbf hα) K))
      (I.eval (apply raw α) (genericSet (I.before hb hbf hα) K))

/-- Build the iteration by the recursion for a first-order test with parameter. -/
theorem exists_treeBook (hW : I.W = aleph1In M.carrier)
    (hS : S ∈ M.carrier) (hr : raw ∈ M.carrier) (hrf : ZFSet.IsFunc I.L I.names raw) :
    ∃ (book : ZFSet.{u}) (hb : book ∈ M.carrier) (hbf : ZFSet.IsFunc I.L I.names book),
      TreeBook I S hb hbf raw := by
  refine I.exists_param_book tree_formula hS hr hrf ?_ ?_
  · intro book hb hbf α hα hc h
    refine stage (raw := book) hα hc fun K hK ↦ ?_
    rw [← hW]
    exact TreeUses.self (h K hK)
  · intro book hb hbf α hα _ K hK
    have hs : M.carrier ⊆ (M.extend _ hK).carrier := subset_genericExtension _ hK.one_mem
    let D := I.eval (apply raw α) (genericSet (I.before hb hbf hα) K)
    have hD : D ∈ (M.extend _ hK).carrier := I.eval_mem_ext hs (apply_mem_codomain hrf hα)
      (genericSet_mem_genericExtension _ hK.toIsFilter)
    by_cases h : TreeAccept S I.W (M.extend _ hK).carrier D
    · exact ⟨D, hD, nameValue_subset, Or.inl ⟨h, rfl⟩⟩
    exact ⟨_, prod_mem (hs I.W_mem) (hs I.W_mem), subset_rfl,
      Or.inr ⟨h, fun x hx y hy ↦ ZFSet.pair_mem_prod.mpr ⟨hx, hy⟩⟩⟩

/-- Each selected order passes the ordinary preorder test. -/
theorem TreeBook.toBook (h : TreeBook I S hb hbf raw) (hW : I.W = aleph1In M.carrier) :
    Book I hb hbf book := by
  intro α hα
  refine ⟨(h α hα).1, fun K hK ↦ ?_⟩
  rw [← hW]
  exact ((h α hα).2 K hK).self

end TopologyByExample.Forcing.Tall

assert_standard_axioms TopologyByExample.Forcing.Tall.exists_treeBook
