/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Tall.Filters
import TopologyByExample.Forcing.LongMixedTower.WideParam

/-!
# Adding a first-order test to finite support bookkeeping

On a frame of width `ω₁`, select each proposed ccc preorder with top zero provided it
passes a further test in the intermediate model. Otherwise use the full relation.
The test can depend on a fixed ground parameter. A downward absolute test reflects to
the stage reading the proposal, as required for the filter argument.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.Tall

open TransitiveModel FSFrame

/-- Use the proposal `D` if it passes both tests and the full relation otherwise. -/
@[expose] def TestUses (N : Set ZFSet.{u}) (W : ZFSet.{u}) (P : ZFSet.{u} → Prop)
    (R D : ZFSet.{u}) : Prop :=
  ((Accept N W W D ∧ P D) ∧ R = D) ∨
    (¬ (Accept N W W D ∧ P D) ∧ ∀ x ∈ W, ∀ y ∈ W, ZFSet.pair x y ∈ R)

variable {S W R D : ZFSet.{u}} {N : Set ZFSet.{u}} {P : ZFSet.{u} → Prop}

private theorem TestUses.self (h : TestUses N W P R D) : Uses N W W R R := by
  rcases h with ⟨ha, rfl⟩ | ⟨-, hall⟩
  · exact Or.inl ⟨ha.1, rfl⟩
  by_cases h : Accept N W W R
  · exact Or.inl ⟨h, rfl⟩
  exact Or.inr ⟨h, hall⟩

/-- The chosen order passes the extra test if the fallback passes it. -/
theorem TestUses.passes (h : TestUses N W P R D) (hs : R ⊆ ZFSet.prod W W)
    (hfull : P (ZFSet.prod W W)) : P R := by
  rcases h with ⟨ha, rfl⟩ | ⟨-, h⟩
  · exact ha.2
  have he : R = ZFSet.prod W W := by
    ext p
    refine ⟨fun hp ↦ hs hp, fun hp ↦ ?_⟩
    obtain ⟨x, hx, y, hy, rfl⟩ := ZFSet.mem_prod.mp hp
    exact h x hx y hy
  exact he ▸ hfull

variable {M : CTM.{u}} {I : FSFrame M.carrier} {book raw : ZFSet.{u}}
  {hb : book ∈ M.carrier} {hbf : ZFSet.IsFunc I.L I.names book}
  {A : Set ZFSet.{u} → ZFSet.{u} → Prop}

/-- An iteration selected from the raw list by the extra test `A`. -/
@[expose] def TestBook (I : FSFrame M.carrier) (A : Set ZFSet.{u} → ZFSet.{u} → Prop)
    {book : ZFSet.{u}} (hb : book ∈ M.carrier) (hbf : ZFSet.IsFunc I.L I.names book)
    (raw : ZFSet.{u}) : Prop :=
  ∀ α, ∀ hα : α ∈ I.L, HasCCC M.carrier (I.before hb hbf hα) ∧
    ∀ K, ∀ hK : IsGeneric (I.before hb hbf hα) K, TestUses (M.extend _ hK).carrier I.W
      (A (M.extend _ hK).carrier)
      (I.eval (apply book α) (genericSet (I.before hb hbf hα) K))
      (I.eval (apply raw α) (genericSet (I.before hb hbf hα) K))

/-- Choose orders by a formula with arguments the proposal, the width and a parameter. -/
theorem exists_testBook (B : ZFSet.{u} → ZFSet.{u} → Set ZFSet.{u} → ZFSet.{u} → Prop)
    (hB : PureFormula (fun N ρ ↦ B (ρ 2) (ρ 1) N (ρ 0))) (hW : I.W = aleph1In M.carrier)
    (hS : S ∈ M.carrier) (hr : raw ∈ M.carrier) (hrf : ZFSet.IsFunc I.L I.names raw) :
    ∃ (book : ZFSet.{u}) (hb : book ∈ M.carrier) (hbf : ZFSet.IsFunc I.L I.names book),
      TestBook I (B S I.W) hb hbf raw := by
  have h := (accept_formula.{u}.reindex (fun | 1 => 1 | _ => 2)).and
    (hB.reindex (· + 1))
  have hΦ : PureFormula (fun N ρ ↦ TestUses N (ρ 2) (B (ρ 3) (ρ 2) N) (ρ 0) (ρ 1)) :=
    (h.and (PureDelta0.eq 0 1).toPureFormula).or (h.not.and
      (PureDelta0.ball 2 (PureDelta0.ball 3 (PureDelta0.pair_mem 1 0 2))).toPureFormula)
  refine I.exists_param_book hΦ hS hr hrf ?_ ?_
  · intro book hb hbf α hα hc h
    refine stage (raw := book) hα hc fun K hK ↦ ?_
    rw [← hW]
    exact (h K hK).self
  · intro book hb hbf α hα _ K hK
    have hs : M.carrier ⊆ (M.extend _ hK).carrier := subset_genericExtension _ hK.one_mem
    let D := I.eval (apply raw α) (genericSet (I.before hb hbf hα) K)
    have hD : D ∈ (M.extend _ hK).carrier := I.eval_mem_ext hs (apply_mem_codomain hrf hα)
      (genericSet_mem_genericExtension _ hK.toIsFilter)
    by_cases h : Accept (M.extend _ hK).carrier I.W I.W D ∧ B S I.W (M.extend _ hK).carrier D
    · exact ⟨D, hD, nameValue_subset, Or.inl ⟨h, rfl⟩⟩
    exact ⟨_, prod_mem (hs I.W_mem) (hs I.W_mem), subset_rfl,
      Or.inr ⟨h, fun x hx y hy ↦ ZFSet.pair_mem_prod.mpr ⟨hx, hy⟩⟩⟩

/-- Every chosen order passes the ordinary preorder test. -/
theorem TestBook.toBook (h : TestBook I A hb hbf raw) (hW : I.W = aleph1In M.carrier) :
    Book I hb hbf book := by
  intro α hα
  refine ⟨(h α hα).1, fun K hK ↦ ?_⟩
  rw [← hW]
  exact ((h α hα).2 K hK).self

theorem TestBook.policy [I.AllPreorders] (h : TestBook I A hb hbf raw)
    (hW : I.W = aleph1In M.carrier) :
    Policy I hb hbf raw (fun N R ↦ Accept N I.W I.W R ∧ A N R) :=
  ⟨(h.toBook hW).ccc, fun α hα ↦ (h α hα).1, fun _ ↦ (h.toBook hW).good,
    fun α hα K hK ha ↦ (((h α hα).2 K hK).resolve_right fun hn ↦ hn.1 ha).2⟩

/-- A downward absolute extra test reflects to every earlier stage. -/
theorem reflects_test (hl : Long I) {G : Set ZFSet.{u}}
    (hG : IsGeneric (I.poset book hb hbf I.L (ZFSet.mem_insert _ _)) G)
    (hA : ∀ {M N : Set ZFSet.{u}} {R}, M ⊆ N → A N R → A M R) :
    Reflects I hb hbf hG (fun N R ↦ Accept N I.W I.W R ∧ A N R) := by
  intro R _ _ h
  obtain ⟨β, hβ⟩ := (ZFSet.eq_empty_or_nonempty I.L).resolve_left hl.lim.2.1
  refine ⟨β, hβ, fun _ hα _ ↦ ?_⟩
  have hs := I.stage_subset_final hb hbf hα hG
  exact ⟨h.1.restrict hs, hA hs h.2⟩

end TopologyByExample.Forcing.Tall
