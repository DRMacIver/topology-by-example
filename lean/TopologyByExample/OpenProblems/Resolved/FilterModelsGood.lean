/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.FilterModelsRows
public import TopologyByExample.Forcing.FilterMiller.Submodel
import TopologyByExample.Forcing.FiniteNorm.Decide

/-!
# Pairs with a promise

A pair `(Z, S)` with a promise is good if `Z` is wide for the promise. Goodness is definable over
the model, by means of test sequences. We also give the tools for proving definability of
statements about pairs with promises, and for choosing sequences of such pairs in the model.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

universe u

namespace TopologyByExample.OpenProblems.Resolved.AlmostDisjointness

open Forcing Forcing.FilterMiller Forcing.TransitiveModel

variable {V : Set ZFSet.{u}} [TransitiveModel V] {p q : Pre} {𝒜 ℬ : ZFSet.{u}}

/-! ### Evaluation of definable predicates -/

omit [TransitiveModel V] in
/-- A definable predicate can be evaluated at definable terms. -/
theorem comp_terms (k : ℕ) : ∀ {P : (ℕ → ZFSet.{u}) → Prop} {t : ℕ → (ℕ → ZFSet.{u}) → ZFSet.{u}},
    DefinablePred V P → (∀ i < k, DefTerm V (t i)) →
      DefinablePred V fun ρ ↦ P fun i ↦ if i < k then t i ρ else ρ (i - k) := by
  induction k with
  | zero => exact fun h _ ↦ h.of_iff fun ρ _ ↦ by simp
  | succ k ih =>
    intro P t h ht
    have h1 := ih (t := fun i ρ ↦ t i fun n ↦ ρ (n + 1)) h fun i hi ↦ (ht i (by omega)).shift
    have h2 : DefinablePred V fun ρ ↦ ∃ x ∈ V, x = t k ρ ∧
        P fun i ↦ if i < k then t i ρ else if i = k then x else ρ (i - (k + 1)) := by
      refine .ex' ((ht k (by omega)).graph.and (h1.of_iff fun ρ _ ↦ ?_))
      refine iff_of_eq (congrArg P (funext fun i ↦ ?_))
      split_ifs with h h'
      · rfl
      · simp [h']
      · congr 1
        omega
    refine h2.of_iff fun ρ hρ ↦ ?_
    have he : (fun i ↦ if i < k + 1 then t i ρ else ρ (i - (k + 1))) =
        fun i ↦ if i < k then t i ρ else if i = k then t k ρ else ρ (i - (k + 1)) := by
      funext i
      split_ifs with h h' h''
      all_goals first | rfl | omega | rw [h'']
    rw [he]
    exact ⟨fun ⟨x, _, hx, h⟩ ↦ hx ▸ h, fun h ↦ ⟨_, (ht k (by omega)).mem ρ hρ, rfl, h⟩⟩

omit [TransitiveModel V] in
/-- A definable predicate of five variables can be evaluated at definable terms. -/
theorem app_five {P : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop}
    (h : DefinablePred V fun ρ ↦ P (ρ 0) (ρ 1) (ρ 2) (ρ 3) (ρ 4))
    {a b c d e : (ℕ → ZFSet.{u}) → ZFSet.{u}} (ha : DefTerm V a) (hb : DefTerm V b)
    (hc : DefTerm V c) (hd : DefTerm V d) (he : DefTerm V e) :
    DefinablePred V fun ρ ↦ P (a ρ) (b ρ) (c ρ) (d ρ) (e ρ) :=
  (comp_terms 5 (t := fun | 0 => a | 1 => b | 2 => c | 3 => d | _ => e) h
    fun i hi ↦ match i, hi with
    | 0, _ => ha
    | 1, _ => hb
    | 2, _ => hc
    | 3, _ => hd
    | 4, _ => he).of_iff fun _ _ ↦ Iff.rfl

/-- A definable relation between pairs and sets can be evaluated at definable terms. -/
theorem app_pre {P : Pre → ZFSet.{u} → Prop} (h : DefinablePred V fun ρ ↦ P (dp (ρ 0)) (ρ 1))
    {p : (ℕ → ZFSet.{u}) → Pre} {a : (ℕ → ZFSet.{u}) → ZFSet.{u}} (hp : PTerm V p)
    (ha : DefTerm V a) : DefinablePred V fun ρ ↦ P (p ρ) (a ρ) :=
  (Definable2.app (P := fun x y ↦ P (dp x) y) h (.cd hp) ha).of_iff fun _ _ ↦ by
    simp only [dp_cd]

/-- A definable relation between numbers, pairs and sets can be evaluated at definable terms. -/
theorem app_nat_pre {P : ℕ → Pre → ZFSet.{u} → Prop}
    (h : DefinablePred V fun ρ ↦ P (de ℕ (ρ 0)) (dp (ρ 1)) (ρ 2)) {n : (ℕ → ZFSet.{u}) → ℕ}
    {p : (ℕ → ZFSet.{u}) → Pre} {a : (ℕ → ZFSet.{u}) → ZFSet.{u}} (hn : Term V n)
    (hp : PTerm V p) (ha : DefTerm V a) : DefinablePred V fun ρ ↦ P (n ρ) (p ρ) (a ρ) :=
  (Definable3.app (P := fun k x y ↦ P (de ℕ k) (dp x) y) h (.en hn) (.cd hp) ha).of_iff
    fun _ _ ↦ by simp only [dp_cd, de_en]

/-- Derive definability over a transitive model from the shape of a predicate about pairs of sets of
finite sets and about sets. The optional list gives further definability results. -/
syntax "adef" ("[" term,* "]")? : tactic

macro_rules
| `(tactic| adef) => `(tactic| adef [Term.natPair])
| `(tactic| adef [$hs,*]) => `(tactic| pdef [$hs,*, DefTerm.const (by assumption),
    DefTerm.const omega_mem, DefTerm.const (empty_mem _), DefTerm.pair, DefinablePred.mem',
    DefinablePred.subset', DefinablePred.ex', DefinablePred.all', DefinablePred.bex',
    DefinablePred.ball'])

/-! ### Good pairs -/

/-- The row with number `j` of a set of pairs of numbers. -/
def row (T : Set (ℕ × ℕ)) (j : ℕ) : Set ℕ := {i | (i, j) ∈ T}

/-- The rows of `T` form a test sequence for `𝒜` with respect to `Z`. -/
def IsTest (T : Set (ℕ × ℕ)) (Z : Set (Finset ℕ)) (𝒜 : ZFSet.{u}) : Prop :=
  (∀ j, Pos Z (row T j)) ∧ ∀ a ∈ 𝒜, ∃ k, ∀ j, k ≤ j → ¬ Pos Z (row T j ∩ rd ℕ a)

/-- A pair in the model which is wide for a promise of the model. -/
structure Good (V : Set ZFSet.{u}) (p : Pre) (𝒜 : ZFSet.{u}) : Prop where
  /-- The pair belongs to the model. -/
  real : RealP V p
  /-- The set is a promise. -/
  rows : Rows V 𝒜
  /-- The big family is wide for the promise. -/
  wide : Wide (fam 𝒜) p.Z
  /-- The members of the big family are nonempty. -/
  nonempty : ∀ z ∈ p.Z, z.Nonempty

/-- The positive sets of a big family are a notion of positivity. -/
theorem positivity {Z : Set (Finset ℕ)} (h : ∀ z ∈ Z, z.Nonempty) : Positivity (Pos Z) :=
  ⟨fun _ _ h h' ↦ h.mono h', fun _ _ h' ↦ h'.union h, fun _ h ↦ h.infinite⟩

/-- Positivity is definable. -/
theorem definable_pos {Z : (ℕ → ZFSet.{u}) → Set (Finset ℕ)} {X : (ℕ → ZFSet.{u}) → Set ℕ}
    (hZ : STerm V Z) (hX : STerm V X) : DefinablePred V fun ρ ↦ Pos (Z ρ) (X ρ) := by
  unfold Pos
  refine STerm.big ?_
  unfold inside
  rdef [hZ, hX]

/-- Test sequences show wideness. -/
theorem IsTest.wide {T : Set (ℕ × ℕ)} {Z : Set (Finset ℕ)} (h : IsTest T Z 𝒜)
    (hne : ∀ z ∈ Z, z.Nonempty) : Wide (fam 𝒜) Z := by
  refine wide_of_tests hne h.1 fun A hA ↦ ?_
  obtain ⟨k, hk⟩ := h.2 _ (mem_fam.mp hA)
  exact ⟨k, fun j hj ↦ by simpa using hk j hj⟩

/-- Good pairs have test sequences in the model. -/
theorem Good.exists_isTest (h : Good V p 𝒜) : ∃ T, Real V T ∧ IsTest T p.Z 𝒜 := by
  have hZ := h.real.Z
  obtain ⟨T, hT, hTP, hTA⟩ := h.rows.exists_tests (positivity h.nonempty)
    (definable_pos (.const hZ) (.ofDef (.var 0))) h.wide
  refine ⟨{x | x.1 ∈ T x.2}, STerm.real ?_, hTP, fun a ha ↦ hTA _ (h.rows.rd_mem ha)⟩
  have hT' : DefinablePred V fun ρ ↦ ∃ i j, i = (de (ℕ × ℕ) (ρ 0)).1 ∧ j = (de (ℕ × ℕ) (ρ 0)).2 ∧
      i ∈ T j := by
    have h1 : DefinablePred V fun ρ ↦ de ℕ (ρ 1) ∈ T (de ℕ (ρ 0)) :=
      (hT.reindex (fun | 0 => 1 | _ => 0)).of_iff fun _ _ ↦ Iff.rfl
    rdef [h1]
  exact hT'.of_iff fun ρ _ ↦ ⟨by rintro ⟨_, _, rfl, rfl, h⟩; exact h,
    fun h ↦ ⟨_, _, rfl, rfl, h⟩⟩

/-- Goodness is equivalent to the existence of a test sequence. -/
theorem good_iff : Good V p 𝒜 ↔ RealP V p ∧ Rows V 𝒜 ∧ (∀ z ∈ p.Z, z.Nonempty) ∧
    ∃ T, Real V T ∧ IsTest T p.Z 𝒜 :=
  ⟨fun h ↦ ⟨h.real, h.rows, h.nonempty, h.exists_isTest⟩,
    fun ⟨h, h', hne, _, _, hT⟩ ↦ ⟨h, h', hT.wide hne, hne⟩⟩

/-- Goodness is definable. -/
theorem definable_good : DefinablePred V fun ρ ↦ Good V (dp (ρ 0)) (ρ 1) := by
  have h1 := definable_rows (V := V)
  have h : DefinablePred V fun ρ ↦ Rows V (ρ 1) ∧ (∀ z ∈ (dp (ρ 0)).Z, z.Nonempty) ∧
      ∃ T, Real V T ∧ IsTest T (dp (ρ 0)).Z (ρ 1) := by
    unfold IsTest row
    adef [h1.app, definable_pos]
  exact h.of_iff fun ρ hρ ↦ by
    rw [good_iff]
    exact ⟨fun h ↦ ⟨.dp (hρ 0), h⟩, fun h ↦ h.2⟩

end TopologyByExample.OpenProblems.Resolved.AlmostDisjointness
