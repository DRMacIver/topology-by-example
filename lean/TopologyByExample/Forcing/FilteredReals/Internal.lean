/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Bridge.Basic
public import TopologyByExample.Forcing.Layer009
public import TopologyByExample.Theorems.FilteredReals.Filtration
import TopologyByExample.Forcing.InternalForms.Alephs
import TopologyByExample.Forcing.InternalForms.Codes

/-!
# Filtrations of the sets of natural numbers in transitive models

We state inside a transitive model that the subsets of `ω` are the union of an increasing sequence
of length `ω₂` of families of size at most `ℵ₁`, such that for each level and each set `x` countably
many subsets of `x` in earlier families contain all others. The sequence is given by a set of pairs
of an ordinal and a subset of `ω`. A single closed sentence expresses the statement in every
transitive model, and its interpretation in the universe is the statement for sets of natural
numbers.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel

/-- The rows of `A` over `o` are increasing families of members of `p` which cover `p`. -/
@[expose] def IsCoveringFiltration (o p A : ZFSet.{u}) : Prop :=
  (∀ β ∈ o, ∀ α ∈ β, ∀ x ∈ p, ZFSet.pair α x ∈ A → ZFSet.pair β x ∈ A) ∧
    ∀ x ∈ p, ∃ α ∈ o, ZFSet.pair α x ∈ A

/-- The members of `C` are subsets of `x` in rows of `A` before `α`, and each subset of `x` in a row
of `A` before `α` is contained in a member of `C`. -/
@[expose] def IsTraceBase (p A α x C : ZFSet.{u}) : Prop :=
  (∀ c ∈ C, c ∈ p ∧ c ⊆ x ∧ ∃ β ∈ α, ZFSet.pair β c ∈ A) ∧
    ∀ β ∈ α, ∀ a ∈ p, ZFSet.pair β a ∈ A → a ⊆ x → ∃ c ∈ C, a ⊆ c

/-- In the model `M` the subsets of `ω` have a filtration of length `ω₂` with countable traces. The
families are the rows of the relation `A`. -/
@[expose] def TracedFiltrationIn (M : Set ZFSet.{u}) [TransitiveModel M] : Prop :=
  ∃ A ∈ M, IsCoveringFiltration (aleph2In M) (powersetIn M ZFSet.omega) A ∧
    (∀ α ∈ aleph2In M, ∃ R ∈ M, HasInjectionIn M R (aleph1In M) ∧
      ∀ x ∈ powersetIn M ZFSet.omega, ZFSet.pair α x ∈ A ↔ x ∈ R) ∧
    ∀ α ∈ aleph2In M, ∀ x ∈ powersetIn M ZFSet.omega, ∃ C ∈ M, HasInjectionIn M C ZFSet.omega ∧
      IsTraceBase (powersetIn M ZFSet.omega) A α x C

namespace TracedFiltrationIn

section Syntax

open PureDelta0

private theorem covering_def (o p A : ℕ) :
    PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦ IsCoveringFiltration (ρ o) (ρ p) (ρ A)) :=
  (ball o (ball 0 (ball (p + 2) ((pair_mem 1 0 (A + 3)).imp (pair_mem 2 0 (A + 3)))))).and
    (ball p (bex (o + 1) (pair_mem 0 1 (A + 2))))

private theorem trace_def (p A α x C : ℕ) :
    PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦ IsTraceBase (ρ p) (ρ A) (ρ α) (ρ x) (ρ C)) :=
  (ball C ((mem 0 (p + 1)).and ((subset 0 (x + 1)).and (bex (α + 1) (pair_mem 0 1 (A + 2)))))).and
    (ball α (ball (p + 1) ((pair_mem 1 0 (A + 2)).imp ((subset 0 (x + 2)).imp
      (bex (C + 2) (subset 1 0))))))

private def Statement (T : Set ZFSet.{u}) (b a p w : ZFSet.{u}) : Prop :=
  ∃ A ∈ T, IsCoveringFiltration b p A ∧
    (∀ α ∈ b, ∃ R ∈ T, HasInjectionIn T R a ∧ ∀ x ∈ p, ZFSet.pair α x ∈ A ↔ x ∈ R) ∧
    ∀ α ∈ b, ∀ x ∈ p, ∃ C ∈ T, HasInjectionIn T C w ∧ IsTraceBase p A α x C

private theorem statement_def : PureFormula (fun T : Set ZFSet.{u} ↦ fun ρ ↦
    Statement T (ρ 0) (ρ 1) (ρ 2) (ρ 3)) :=
  .ex ((covering_def 1 3 0).toPureFormula.and ((PureFormula.ball 1 (.ex
    ((PureFormula.hasInjectionIn 0 4).and
      (ball 5 ((pair_mem 2 0 3).iff (mem 0 1))).toPureFormula))).and
    (PureFormula.ball 1 (PureFormula.ball 4 (.ex ((PureFormula.hasInjectionIn 0 7).and
      (trace_def 6 3 2 1 0).toPureFormula))))))

/-- A closed sentence says in every transitive model that the subsets of `ω` have a filtration of
length `ω₂` with countable traces. -/
theorem exists_sentence : ∃ φ : ZFFormula, φ.IsSentence ∧
    ∀ (M : Set ZFSet.{0}) [TransitiveModel M], Satisfies M φ ↔ TracedFiltrationIn M := by
  obtain ⟨φ, h, hφ⟩ := PureFormula.exists_sentence_aleph2 statement_def
  exact ⟨φ, h, fun M _ ↦ hφ M⟩

end Syntax

section Universe

open Set UniverseCode Cardinal

private noncomputable abbrev W :
    UniverseCode (Ordinal.omega (2 : Ordinal.{0})).ToType (aleph2In (univ : Set ZFSet.{0})) :=
  UniverseCode.ord aleph2In_univ

private theorem covering_iff {A : ZFSet.{0}} :
    IsCoveringFiltration (aleph2In (univ : Set ZFSet.{0})) (powersetIn univ ZFSet.omega) A ↔
      (∀ β, ∀ α < β, W.rel nat.pow A α ⊆ W.rel nat.pow A β) ∧ ∀ x, ∃ α, x ∈ W.rel nat.pow A α :=
  and_congr (W.all_iff.trans (forall_congr' fun _ ↦ all_mem_ord.trans (forall₂_congr fun _ _ ↦
    nat.pow.all_iff))) (nat.pow.all_iff.trans (forall_congr' fun _ ↦ W.ex_iff))

private theorem small_iff {A : ZFSet.{0}} {α : (Ordinal.omega (2 : Ordinal.{0})).ToType} :
    (∃ R ∈ (univ : Set ZFSet.{0}), HasInjectionIn univ R (aleph1In univ) ∧
      ∀ x ∈ powersetIn univ ZFSet.omega, ZFSet.pair (W.enc α) x ∈ A ↔ x ∈ R) ↔
      #(W.rel nat.pow A α) ≤ ℵ₁ := by
  have h (R : ZFSet.{0}) : (∀ x ∈ powersetIn univ ZFSet.omega,
      ZFSet.pair (W.enc α) x ∈ A ↔ x ∈ R) ↔ W.rel nat.pow A α = nat.pow.preim R :=
    nat.pow.all_iff.trans
      (Set.ext_iff (a := W.rel nat.pow A α) (b := nat.pow.preim R)).symm
  simp only [h]
  constructor
  · rintro ⟨R, -, h1, h2⟩
    rw [h2, ← nat.pow.card_subsetCode, ← card_aleph1In_univ, ← hasInjectionIn_univ_iff]
    exact hasInjectionIn_trans (mem_univ _) (mem_univ _) (mem_univ _) (hasInjectionIn_of_subset
      (mem_univ _) fun x hx ↦ by
        obtain ⟨a, ha, rfl⟩ := nat.pow.mem_subsetCode.mp hx
        exact ha) h1
  · intro h1
    refine ⟨nat.pow.subsetCode (W.rel nat.pow A α), mem_univ _, ?_,
      (nat.pow.preim_subsetCode _).symm⟩
    rwa [hasInjectionIn_univ_iff, nat.pow.card_subsetCode, card_aleph1In_univ]

private theorem subset_enc {a b : Set ℕ} : nat.pow.enc a ⊆ nat.pow.enc b ↔ a ⊆ b :=
  nat.subsetCode_subset_iff

private theorem trace_iff {A : ZFSet.{0}} {α : (Ordinal.omega (2 : Ordinal.{0})).ToType}
    {x : Set ℕ} : (∃ C ∈ (univ : Set ZFSet.{0}), HasInjectionIn univ C ZFSet.omega ∧
      IsTraceBase (powersetIn univ ZFSet.omega) A (W.enc α) (nat.pow.enc x) C) ↔
      ∃ C : Set (Set ℕ), C.Countable ∧ (∀ c ∈ C, c ⊆ x ∧ ∃ β < α, c ∈ W.rel nat.pow A β) ∧
        ∀ β < α, ∀ a ∈ W.rel nat.pow A β, a ⊆ x → ∃ c ∈ C, a ⊆ c := by
  have h (C : Set (Set ℕ)) : HasInjectionIn univ (nat.pow.subsetCode C) ZFSet.omega ∧
      IsTraceBase (powersetIn univ ZFSet.omega) A (W.enc α) (nat.pow.enc x)
        (nat.pow.subsetCode C) ↔ C.Countable ∧
          (∀ c ∈ C, c ⊆ x ∧ ∃ β < α, c ∈ W.rel nat.pow A β) ∧
        ∀ β < α, ∀ a ∈ W.rel nat.pow A β, a ⊆ x → ∃ c ∈ C, a ⊆ c := by
    refine and_congr nat.pow.countable_iff (and_congr ?_ ?_)
    · refine nat.pow.all_subset_iff.trans (forall₂_congr fun c _ ↦ ?_)
      rw [and_iff_right (nat.pow.mem c)]
      exact and_congr subset_enc ex_mem_ord
    · refine all_mem_ord.trans (forall₂_congr fun β _ ↦ nat.pow.all_iff.trans
        (forall_congr' fun a ↦ imp_congr Iff.rfl (imp_congr subset_enc ?_)))
      exact nat.pow.ex_subset_iff.trans (exists_congr fun c ↦ and_congr_right fun _ ↦ subset_enc)
  constructor
  · rintro ⟨C, -, hC⟩
    obtain ⟨C, rfl⟩ := (nat.pow.pow.mem_iff C).mp
      (mem_powersetIn_univ.mpr fun c hc ↦ (hC.2.1 c hc).1)
    exact ⟨C, (h C).mp hC⟩
  · exact fun ⟨C, hC⟩ ↦ ⟨_, mem_univ _, (h C).mpr hC⟩

/-- In the universe of all sets the internal statement says that the sets of natural numbers have a
filtration of length `ω₂` with countable traces. -/
theorem univ_iff :
    TracedFiltrationIn (Set.univ : Set ZFSet.{0}) ↔ SetTheory.TracedFiltration := by
  refine W.ex_rel_iff nat.pow fun A ↦ ?_
  refine (and_congr covering_iff (and_congr (W.all_iff.trans (forall_congr' fun _ ↦ small_iff))
    (W.all_iff.trans (forall_congr' fun _ ↦ nat.pow.all_iff.trans
      (forall_congr' fun _ ↦ trace_iff))))).trans ?_
  tauto

/-- If in a countable transitive model of ZFC the subsets of `ω` have a filtration of length `ω₂`
with countable traces, then this statement is certified consistent with ZFC. -/
theorem nonempty_consistentWithZFC (h : ∃ M : CTM.{0}, TracedFiltrationIn M.carrier) :
    Nonempty (ConsistentWithZFC SetTheory.TracedFiltration) := by
  obtain ⟨φ, h1, h2⟩ := exists_sentence
  obtain ⟨M, hM⟩ := h
  exact ⟨⟨φ, h1, (h2 _).trans univ_iff, M, (h2 _).mpr hM⟩⟩

end Universe

end TracedFiltrationIn

end TopologyByExample.Forcing
