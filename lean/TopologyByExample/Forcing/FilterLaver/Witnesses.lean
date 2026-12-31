/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.FilterLaver.Traces
public import TopologyByExample.Forcing.FilterMiller.Calculus

/-!
# Closure under witnesses coded by reals

A definable relation on triples of reals admits a test for closed
stages. For a triple in such a stage, any witness in the last model
can be replaced by a witness present at that stage. The four reals
may be sets of different numbered types.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.StageReflect

open TransitiveModel MillerReflect ProperIteration FilterLaver.Iteration
open TrivialAutomorphisms OCAZFC PartitionForcing FilterMiller

variable {A B C D : Type} [Coded A] [Coded B] [Coded C] [Coded D]
  {N : Set ZFSet.{u}} [TransitiveModel N]

private def row (A : Type) [Coded A] (i : ℕ) (x : ZFSet.{u}) : Set A :=
  {a | (i, Coded.enc a) ∈ rd (ℕ × ℕ) x}

private theorem row_term (i j : ℕ) : STerm N fun ρ ↦ row A i (ρ j) :=
  .setOf (Term.mem (.prodMk (.const _) (.enc (.ofDef (.var 0)))) (.ofDef (.var (j + 1))))

private theorem exists_rows {X : Set A} {Y : Set B} {Z : Set C}
    (hX : Real N X) (hY : Real N Y) (hZ : Real N Z) :
    ∃ x ∈ N, x ⊆ ZFSet.omega ∧ row A 0 x = X ∧ row B 1 x = Y ∧ row C 2 x = Z := by
  let Q : Set (ℕ × ℕ) := {p | p.1 = 0 ∧ Coded.dec p.2 ∈ X ∨
    p.1 = 1 ∧ Coded.dec p.2 ∈ Y ∨ p.1 = 2 ∧ Coded.dec p.2 ∈ Z}
  have hQ : Real N Q := by
    refine STerm.real ?_
    unfold Q
    rdef [Term.dec]
  refine ⟨st Q, hQ, st_subset Q, ?_⟩
  simp [row, Q]

variable {M : CTM.{u}} {S : CSIterSpec M (aleph2In M.carrier)} {G : Set ZFSet.{u}}
  (hG : IsGeneric (full S) G)

/-- At closed stages, any real witness to `R` on a triple of reals in that
stage can be replaced by one from the stage. The test `R` is always
interpreted in the last model. -/
theorem exists_witness_test (hAll : AllPic S) (hCH : CHIn M.carrier)
    {R : Set A → Set B → Set C → Set D → Prop}
    (hR : ∀ {X Y Z W}, STerm (finalModel hG).carrier X → STerm (finalModel hG).carrier Y →
      STerm (finalModel hG).carrier Z → STerm (finalModel hG).carrier W →
        DefinablePred (finalModel hG).carrier fun ρ ↦ R (X ρ) (Y ρ) (Z ρ) (W ρ)) :
    ∃ P, ClosureTest M.carrier P ∧ ∀ α, ∀ hα : α ∈ aleph2In M.carrier,
      CountablyBounded M.carrier α → ClosedFor P α →
        ∀ {X Y Z}, Real (stage hG hα).carrier X → Real (stage hG hα).carrier Y →
          Real (stage hG hα).carrier Z →
          (∃ W, Real (finalModel hG).carrier W ∧ R X Y Z W) →
          ∃ W, Real (stage hG hα).carrier W ∧ R X Y Z W := by
  let T (x y : ZFSet.{u}) :=
    (∃ W, Real (finalModel hG).carrier W ∧ R (row A 0 x) (row B 1 x) (row C 2 x) W) →
      R (row A 0 x) (row B 1 x) (row C 2 x) (rd D y)
  have hd : Definable2 (finalModel hG).carrier T :=
    (ex_real (hR (row_term 0 1) (row_term 1 1) (row_term 2 1) (.ofDef (.var 0)))).imp
      (hR (row_term 0 0) (row_term 1 0) (row_term 2 0) (.ofDef (.var 1)))
  have hw := omega_mem (M := M.carrier)
  have hc := hasInjectionIn_refl hw
  obtain ⟨P, hP, hp⟩ := exists_closureTest hG hAll hCH hw hc hw hc hd fun x _ _ ↦ by
    by_cases h : ∃ W, Real (finalModel hG).carrier W ∧ R (row A 0 x) (row B 1 x) (row C 2 x) W
    · obtain ⟨W, hw, h⟩ := h
      exact ⟨st W, hw, st_subset W, fun _ ↦ by simpa using h⟩
    · exact ⟨∅, empty_mem _, ZFSet.empty_subset _, fun h' ↦ (h h').elim⟩
  refine ⟨P, hP, ?_⟩
  intro α hα hcb hcl X Y Z hX hY hZ h
  obtain ⟨x, hx, hxs, eX, eY, eZ⟩ := exists_rows hX hY hZ
  obtain ⟨y, hy, -, hr⟩ := hp α hα hcb hcl x hx hxs
  unfold T at hr
  rw [eX, eY, eZ] at hr
  exact ⟨_, real_rd hy, hr h⟩

end TopologyByExample.Forcing.StageReflect
