/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.TreeIncidence.Split
public import TopologyByExample.Forcing.CoherentTree.Truth
import all TopologyByExample.Forcing.Bridge.MillerPrinciplesSyntax
import TopologyByExample.Forcing.Proper.Basic

/-!
# Finite incidence in the language of set theory

To escape the columns of a relation one refines a descending sequence of
uncountable sets along a partial labelling by ordinals. The refinement may
ignore boundedly many labels. The formulation permits successive refinements
for finitely many different readings of a name.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

namespace TopologyByExample.Forcing.Incidence

open TransitiveModel PureDelta0


/-- Sets of the universe used for the certificate. -/
abbrev Z := ZFSet.{0}

/-- A decreasing sequence of uncountable sets. -/
def Tower (K : Set Z) (w U : Z) : Prop :=
  IsFunction U ∧
    (∀ n ∈ w, ∃ A ∈ K, ZFSet.pair n A ∈ U ∧ ¬ HasInjectionIn K A w) ∧
    ∀ n ∈ w, ∀ m ∈ n, ∀ A ∈ K, ∀ B ∈ K, ZFSet.pair n A ∈ U → ZFSet.pair m B ∈ U → A ⊆ B

/-- Pointwise refinement of a sequence of sets. -/
def Refines (K : Set Z) (w U V : Z) : Prop :=
  ∀ n ∈ w, ∀ A ∈ K, ∀ B ∈ K, ZFSet.pair n A ∈ V → ZFSet.pair n B ∈ U → A ⊆ B

/-- The labels of each column are eventually avoided, with a common bounded
set of exceptions. -/
def Avoids (K : Set Z) (w κ T F V : Z) : Prop :=
  ∃ δ ∈ κ, ∀ b ∈ κ, ∀ X ∈ K, ZFSet.pair b X ∈ T →
    ∃ n ∈ w, ∀ A ∈ K, ZFSet.pair n A ∈ V →
      ∀ p ∈ A, ∀ a ∈ X, ZFSet.pair p a ∈ F → a ∈ δ

/-- A countable-column system admitting refinements for every partial labelling. -/
def Admissible (K : Set Z) (w κ T : Z) : Prop :=
  IsFunction T ∧ (∀ b ∈ κ, ∃ X ∈ K, ZFSet.pair b X ∈ T ∧ X ⊆ κ ∧ HasInjectionIn K X w) ∧
    ∀ F ∈ K, IsFunction F → ∀ U ∈ K, Tower K w U →
      ∃ V ∈ K, Tower K w V ∧ Refines K w U V ∧ Avoids K w κ T F V

/-- A colouring has finite intersection with every column in each colour. -/
def Colours (K : Set Z) (w κ T h : Z) : Prop :=
  ZFSet.IsFunc κ w h ∧ ∀ b ∈ κ, ∀ X ∈ K, ZFSet.pair b X ∈ T → ∀ n ∈ w,
    ∃ D ∈ K, (∃ m ∈ w, HasInjectionIn K D m) ∧ ∀ a ∈ X, ZFSet.pair a n ∈ h → a ∈ D

/-- The combinatorial assertion with the natural numbers and the first
uncountable ordinal given as parameters. -/
def At (K : Set Z) (w κ : Z) : Prop :=
  ∀ T ∈ K, Admissible K w κ T → ∃ h ∈ K, Colours K w κ T h

/-- Finite incidence for all admissible column systems in a transitive model. -/
def In (K : Set Z) [TransitiveModel K] : Prop := At K ZFSet.omega (aleph1In K)

private theorem tower_def (w u : ℕ) :
    PureFormula (fun K (ρ : ℕ → Z) ↦ Tower K (ρ w) (ρ u)) := by
  have hn := PureFormula.ball.{0} w (PureFormula.ex ((pair_mem 1 0 (u+2)).toPureFormula.and
    (PureFormula.hasInjectionIn 0 (w+2)).not))
  have hd := PureFormula.ball.{0} w (PureFormula.ball 0 (PureFormula.all (PureFormula.all
    (((pair_mem 3 1 (u+4)).imp ((pair_mem 2 0 (u+4)).imp (subset 1 0))).toPureFormula))))
  exact (pureDelta0_isFunction u).toPureFormula.and (hn.and hd)

private theorem refines_def (w u v : ℕ) :
    PureFormula (fun K (ρ : ℕ → Z) ↦ Refines K (ρ w) (ρ u) (ρ v)) :=
  PureFormula.ball w (PureFormula.all (PureFormula.all
    (((pair_mem 2 1 (v+3)).imp ((pair_mem 2 0 (u+3)).imp (subset 1 0))).toPureFormula)))

private theorem avoids_def (w k t f v : ℕ) :
    PureFormula (fun K (ρ : ℕ → Z) ↦ Avoids K (ρ w) (ρ k) (ρ t) (ρ f) (ρ v)) := by
  have hx := (pair_mem.{0} 1 0 (v+5)).imp (ball 0 (ball 3
    ((pair_mem 1 0 (f+7)).imp (mem 0 6))))
  exact PureFormula.bex k (PureFormula.ball (k+1) (PureFormula.all
    ((pair_mem 1 0 (t+3)).toPureFormula.imp
      (PureFormula.bex (w+3) (PureFormula.all hx.toPureFormula)))))

/-- Admissibility is first order, so a node can force it on all branches
through that node. -/
theorem admissible_def (w k t : ℕ) :
    PureFormula (fun K (ρ : ℕ → Z) ↦ Admissible K (ρ w) (ρ k) (ρ t)) := by
  have hx := PureFormula.ball.{0} k (PureFormula.ex ((pair_mem 1 0 (t+2)).toPureFormula.and
    ((subset 0 (k+2)).toPureFormula.and (PureFormula.hasInjectionIn 0 (w+2)))))
  have hv := PureFormula.ex.{0} ((tower_def (w+3) 0).and ((refines_def (w+3) 1 0).and
    (avoids_def (w+3) (k+3) (t+3) 2 0)))
  exact (pureDelta0_isFunction t).toPureFormula.and (hx.and (PureFormula.all
    ((pureDelta0_isFunction 0).toPureFormula.imp
      (PureFormula.all ((tower_def (w+2) 0).imp hv)))))

private theorem colours_def (w k t h : ℕ) :
    PureFormula (fun K (ρ : ℕ → Z) ↦ Colours K (ρ w) (ρ k) (ρ t) (ρ h)) := by
  have hd := PureFormula.ex.{0} ((PureFormula.bex (w+4) (PureFormula.hasInjectionIn 1 0)).and
    (ball 2 ((pair_mem 0 2 (h+5)).imp (mem 0 1))).toPureFormula)
  exact (isFunc k w h).toPureFormula.and (PureFormula.ball k (PureFormula.all
    ((pair_mem 1 0 (t+2)).toPureFormula.imp (PureFormula.ball (w+2) hd))))

private theorem at_def (w k : ℕ) :
    PureFormula (fun K (ρ : ℕ → Z) ↦ At K (ρ w) (ρ k)) :=
  PureFormula.all ((admissible_def (w+1) (k+1) 0).imp
    (PureFormula.ex (colours_def (w+2) (k+2) 1 0)))

/-- A closed formula expressing the finite-incidence principle in any
transitive model. -/
theorem exists_sentence : ∃ σ : ZFFormula, σ.IsSentence ∧
    ∀ K : Set Z, ∀ [TransitiveModel K], Satisfies K σ ↔ In K :=
  MillerSyntax.closed (E := fun K w κ _ _ _ _ ↦ At K w κ) (at_def 5 4)
    In (fun _ ↦ Iff.rfl)

end TopologyByExample.Forcing.Incidence
