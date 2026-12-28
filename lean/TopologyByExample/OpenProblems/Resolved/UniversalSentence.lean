/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Forcing.Cardinals.AlephOne
public import TopologyByExample.Forcing.OpenColouring.CliqueMap
public import TopologyByExample.Forcing.CoherentTree.Truth

/-!
# A sentence about the branches of a tree of size ℵ₁

The sentence says that some tree on ω₁ with levels indexed by ω₁ has at least 2^ℵ₁ branches, more
than ℵ₂ of them, and that the set of branches is a union of ω₂ sets of smaller cardinality. The
relativization to a transitive model of ZFC is written out as a statement about the sets of the
model.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

universe u

namespace TopologyByExample.OpenProblems.Resolved.UniversalCompacta

open Forcing Forcing.TransitiveModel Forcing.PureDelta0 Forcing.PsiCohen

/-- The set `b` lists, for each `a` in `A`, the nodes of a branch, one on each level in `w`. A node
determines its level and the branch below it, and distinct elements of `A` give distinct
branches. -/
def Tree (w A b : ZFSet.{u}) : Prop :=
  (∀ a ∈ A, ∀ β ∈ w, ∃ n ∈ w, ZFSet.pair (ZFSet.pair a β) n ∈ b ∧
    ∀ m ∈ w, ZFSet.pair (ZFSet.pair a β) m ∈ b → m = n) ∧
  (∀ a ∈ A, ∀ a' ∈ A, ∀ β ∈ w, ∀ β' ∈ w, ∀ n ∈ w, ZFSet.pair (ZFSet.pair a β) n ∈ b →
    ZFSet.pair (ZFSet.pair a' β') n ∈ b → β = β' ∧
      ∀ γ ∈ β, ∀ m ∈ w, ZFSet.pair (ZFSet.pair a γ) m ∈ b → ZFSet.pair (ZFSet.pair a' γ) m ∈ b) ∧
  ∀ a ∈ A, ∀ a' ∈ A, (∀ β ∈ w, ∀ n ∈ w, ZFSet.pair (ZFSet.pair a β) n ∈ b →
    ZFSet.pair (ZFSet.pair a' β) n ∈ b) → a = a'

/-- The statement about the sets `A`, `b` and `E` expressed by the sentence, with `w` and `v` in
the roles of ω₁ and ω₂. -/
def CoverAt (M : Set ZFSet.{u}) (w v A b E : ZFSet.{u}) : Prop :=
  Tree w A b ∧ (∃ P ∈ M, (∀ x ∈ M, x ∈ P ↔ x ⊆ w) ∧ HasInjectionIn M P A) ∧
    ¬ HasInjectionIn M A v ∧ (∀ a ∈ A, ∃ i ∈ v, ZFSet.pair i a ∈ E) ∧
    ∀ i ∈ v, ∀ S ∈ M, (∀ a ∈ S, ZFSet.pair i a ∈ E) → ¬ HasInjectionIn M A S

/-- The relativization of the tree statement to a transitive model. -/
def CoverIn (M : Set ZFSet.{u}) [TransitiveModel M] : Prop :=
  ∃ A ∈ M, ∃ b ∈ M, ∃ E ∈ M, CoverAt M (aleph1In M) (aleph2In M) A b E

private theorem triple_iff {a β n b : ZFSet.{u}} :
    ZFSet.pair (ZFSet.pair a β) n ∈ b ↔
      ∃ z ∈ b, ∃ y ∈ z, ∃ p ∈ y, p = ZFSet.pair a β ∧ z = ZFSet.pair p n := by
  constructor
  · intro h
    refine ⟨_, h, {ZFSet.pair a β}, ?_, _, ZFSet.mem_singleton.mpr rfl, rfl, rfl⟩
    rw [ZFSet.pair]
    exact ZFSet.mem_pair.mpr (Or.inl rfl)
  · rintro ⟨_, h, _, _, _, _, rfl, rfl⟩
    exact h

private theorem triple_def (a β n b : ℕ) : PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦
    ZFSet.pair (ZFSet.pair (ρ a) (ρ β)) (ρ n) ∈ ρ b) :=
  (bex b (bex 0 (bex 0 ((isPair (a + 3) (β + 3) 0).and (isPair 0 (n + 3) 2))))).of_iff
    fun _ ↦ triple_iff.symm

private theorem tree_def (w A b : ℕ) :
    PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦ Tree (ρ w) (ρ A) (ρ b)) := by
  refine (ball A (ball (w + 1) (bex (w + 2) ((triple_def 2 1 0 (b + 3)).and
    (ball (w + 3) ((triple_def 3 2 0 (b + 4)).imp (eq 0 1))))))).and (.and ?_ ?_)
  · exact ball A (ball (A + 1) (ball (w + 2) (ball (w + 3) (ball (w + 4)
      ((triple_def 4 2 0 (b + 5)).imp ((triple_def 3 1 0 (b + 5)).imp ((eq 2 1).and
        (ball 2 (ball (w + 6) ((triple_def 6 1 0 (b + 7)).imp
          (triple_def 5 1 0 (b + 7))))))))))))
  · exact ball A (ball (A + 1) ((ball (w + 2) (ball (w + 3)
      ((triple_def 3 1 0 (b + 4)).imp (triple_def 2 1 0 (b + 4))))).imp (eq 1 0)))

private theorem cover_def (w v A b E : ℕ) : PureFormula (fun M (ρ : ℕ → ZFSet.{u}) ↦
    CoverAt M (ρ w) (ρ v) (ρ A) (ρ b) (ρ E)) := by
  refine (tree_def w A b).toPureFormula.and (.and ?_ (.and ?_ (.and ?_ ?_)))
  · exact PureFormula.ex ((PureFormula.all
      ((mem 0 1).iff (subset 0 (w + 2))).toPureFormula).and
        (PureFormula.hasInjectionIn 0 (A + 1)))
  · exact (PureFormula.hasInjectionIn A v).not
  · exact (ball A (bex (v + 1) (pair_mem 0 1 (E + 2)))).toPureFormula
  · exact PureFormula.ball v (PureFormula.all
      ((ball 0 (pair_mem 2 0 (E + 3))).toPureFormula.imp
        (PureFormula.hasInjectionIn (A + 2) 0).not))

/-- One closed sentence expresses the tree statement in every transitive model. -/
theorem exists_sentence :
    ∃ φ : ZFFormula, φ.IsSentence ∧ ∀ M : Set ZFSet.{u}, ∀ [TransitiveModel M],
      (Satisfies M φ ↔ CoverIn M) := by
  have hd : PureFormula (fun (M : Set ZFSet.{u}) _ ↦ ∃ o ∈ M, o = ZFSet.omega ∧
      ∃ w ∈ M, SuccessorAt M o w ∧ ∃ v ∈ M, SuccessorAt M w v ∧
        ∃ A ∈ M, ∃ b ∈ M, ∃ E ∈ M, CoverAt M w v A b E) :=
    PureFormula.ex ((isOmega 0).toPureFormula.and (PureFormula.ex ((successor_def 1 0).and
      (PureFormula.ex ((successor_def 1 0).and (PureFormula.ex (PureFormula.ex (PureFormula.ex
        (cover_def 4 3 2 1 0)))))))))
  obtain ⟨φ, hφ⟩ := hd.exists_formula
  refine ⟨_, isSentence_closeAll φ, fun M _ ↦ ?_⟩
  refine (realize_closeAll (nonempty (M := M)) φ.freeBound φ _
    (hφ M trans) (fun _ ↦ ∅) (fun _ ↦ empty_mem M)).trans ?_
  constructor
  · rintro ⟨_, _, rfl, w, hw, h1, v, hv, h2, h⟩
    rw [successor_iff omega_mem] at h1
    subst h1
    rw [successor_iff hw] at h2
    subst h2
    exact h
  · intro h
    exact ⟨_, omega_mem, rfl, _, aleph1In_mem, (successor_iff omega_mem).mpr rfl, _,
      aleph2In_mem, (successor_iff aleph1In_mem).mpr rfl, h⟩

end TopologyByExample.OpenProblems.Resolved.UniversalCompacta
