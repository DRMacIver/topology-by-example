/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Logic.Deduction
public import TopologyByExample.Forcing.Logic.SetFormulas

/-!
# Axioms and schemas in the language of membership

The two formulations of Infinity and the two formulations of Choice
are kept separate. In particular, the ordinal test in the existing ZFC
sentences presupposes Foundation for its usual interpretation.
Collection and functional Replacement are also separate schemas.

This file was written by Gemini (Google's AI model) and extended by Codex
(OpenAI's AI model) under the direction of David R. MacIver.
-/

@[expose] public section

namespace TopologyByExample.Forcing

open ZFFormula

/-- Axiom of Extensionality: `∀ x ∀ y, (∀ z, z ∈ x ↔ z ∈ y) → x = y`. -/
def zfcExtensionality : ZFFormula :=
  all (all ((all ((ZFFormula.mem 0 2).iff (.mem 0 1))).imp (.eq 1 0)))

/-- Axiom of Foundation (Regularity): `∀ x, (∃ y, y ∈ x) → ∃ y ∈ x, ¬ ∃ z ∈ x, z ∈ y`. -/
def zfcFoundation : ZFFormula :=
  all ((ZFFormula.ex (.mem 0 1)).imp (bex 0 (.not (bex 1 (.mem 0 1)))))

/-- Axiom of Pairing: `∀ x ∀ y ∃ u, u = {x, y}`. -/
def zfcPairing : ZFFormula :=
  all (all (.ex (isUPair 2 1 0)))

/-- Axiom of Union: `∀ x ∃ u, u = ⋃₀ x`. -/
def zfcUnion : ZFFormula :=
  all (.ex (.and (ball 1 (ball 0 (.mem 0 2))) (ball 0 (bex 2 (.mem 1 0)))))

/-- Axiom of Infinity: `∃ ω, isOmega ω`. -/
def zfcInfinity : ZFFormula :=
  .ex (isOmega 0)

/-- Axiom of Powerset: `∀ x ∃ p ∀ y, y ∈ p ↔ y ⊆ x`. -/
def zfcPowerset : ZFFormula :=
  all (.ex (all ((ZFFormula.mem 0 1).iff (subset 0 2))))

/-- Axiom Schema of Separation for a formula `φ` with `φ.freeBound ≤ n + 1`:
`∀ p₁ … p_n ∀ a ∃ b ∀ x, x ∈ b ↔ x ∈ a ∧ φ(x, p₁, …, p_n)`. -/
def zfcSeparation (φ : ZFFormula) (n : Nat) : ZFFormula :=
  allN n (all (.ex (all ((ZFFormula.mem 0 1).iff
    (.and (.mem 0 2) (φ.reindex (fun | 0 => 0 | k + 1 => k + 3)))))))

/-- Axiom Schema of Collection for a formula `φ` with `φ.freeBound ≤ n + 2`:
`∀ p₁ … p_n ∀ a, (∀ x ∈ a, ∃ y, φ(x, y, p⃗)) → ∃ b, ∀ x ∈ a, ∃ y ∈ b, φ(x, y, p⃗)`. -/
def zfcCollection (φ : ZFFormula) (n : Nat) : ZFFormula :=
  allN n (all ((ball 0 (.ex (φ.reindex (fun | 0 => 1 | 1 => 0 | k + 2 => k + 3)))).imp
    (.ex (ball 1 (bex 1 (φ.reindex (fun | 0 => 1 | 1 => 0 | k + 2 => k + 4)))))))

/-- The original TBE ordinal-surjection sentence. This form of Choice
uses Foundation. For an axiom stable under removing Foundation, use
`choiceFunctions`. See `LegacyCountermodel`. -/
def zfcChoice : ZFFormula :=
  all (.ex (.and (isOrdinal 0)
    (.ex (.and (isFunc 1 2 0) (ball 2 (bex 2 (bex 2 (isPair 1 2 0))))))))

theorem isSentence_zfcSeparation {φ : ZFFormula} {n : Nat} (hφ : φ.freeBound ≤ n + 1) :
    (zfcSeparation φ n).IsSentence := by
  unfold IsSentence zfcSeparation
  rw [freeBound_allN]
  have hr : (φ.reindex (fun | 0 => 0 | k + 1 => k + 3)).freeBound ≤ n + 3 :=
    freeBound_reindex_le hφ fun i hi => by
      cases i with
      | zero => dsimp only; omega
      | succ k => dsimp only; omega
  simp only [ZFFormula.all, ZFFormula.iff, ZFFormula.imp, freeBound]
  omega

theorem isSentence_zfcCollection {φ : ZFFormula} {n : Nat} (hφ : φ.freeBound ≤ n + 2) :
    (zfcCollection φ n).IsSentence := by
  unfold IsSentence zfcCollection
  rw [freeBound_allN]
  have hr1 : (φ.reindex (fun | 0 => 1 | 1 => 0 | k + 2 => k + 3)).freeBound ≤ n + 3 :=
    freeBound_reindex_le hφ fun i hi => by
      rcases i with _ | _ | k <;> dsimp only <;> omega
  have hr2 : (φ.reindex (fun | 0 => 1 | 1 => 0 | k + 2 => k + 4)).freeBound ≤ n + 4 :=
    freeBound_reindex_le hφ fun i hi => by
      rcases i with _ | _ | k <;> dsimp only <;> omega
  simp only [ZFFormula.all, ZFFormula.imp, ZFFormula.ball, ZFFormula.bex, freeBound]
  omega

/-- There exists an inductive set. This uses no test for ordinalhood. -/
def inductiveInfinity : ZFFormula :=
  .ex (.and (bex 0 (isEmpty 0)) (ball 0 (bex 1 (isSucc 1 0))))

/-- Every set of nonempty sets has a choice function, with unspecified codomain. -/
def choiceFunctions : ZFFormula :=
  all ((ball 0 (ZFFormula.ex (.mem 0 1))).imp
    (.ex (.ex (.and (isFunc 2 0 1) (ball 2 (bex 0 (bex 3 (isPair 2 1 0))))))))

/-- Functional Replacement. If each member of the domain has a unique
associated value, the set of all these values exists. -/
def functionalReplacement (φ : ZFFormula) (n : Nat) : ZFFormula :=
  allN n (all ((ball 0 (.ex (.and
    (φ.reindex (fun | 0 => 1 | 1 => 0 | k + 2 => k + 3))
    (all ((φ.reindex (fun | 0 => 2 | 1 => 0 | k + 2 => k + 4)).imp (.eq 0 1)))))).imp
    (.ex (all ((ZFFormula.mem 0 1).iff
      (bex 2 (φ.reindex (fun | 0 => 0 | 1 => 1 | k + 2 => k + 4))))))))

theorem isSentence_functionalReplacement {φ : ZFFormula} {n : Nat}
    (hφ : φ.freeBound ≤ n + 2) : (functionalReplacement φ n).IsSentence := by
  unfold IsSentence functionalReplacement
  rw [freeBound_allN]
  have hs : (φ.reindex (fun | 0 => 1 | 1 => 0 | k + 2 => k + 3)).freeBound ≤ n + 3 :=
    freeBound_reindex_le hφ fun i hi => by rcases i with _ | _ | k <;> dsimp only <;> omega
  have hu : (φ.reindex (fun | 0 => 2 | 1 => 0 | k + 2 => k + 4)).freeBound ≤ n + 4 :=
    freeBound_reindex_le hφ fun i hi => by rcases i with _ | _ | k <;> dsimp only <;> omega
  have hi : (φ.reindex (fun | 0 => 0 | 1 => 1 | k + 2 => k + 4)).freeBound ≤ n + 4 :=
    freeBound_reindex_le hφ fun i hi => by rcases i with _ | _ | k <;> dsimp only <;> omega
  simp only [ZFFormula.all, ZFFormula.iff, ZFFormula.imp, ZFFormula.ball, ZFFormula.bex, freeBound]
  omega

/-- An inductive set, without an ordinalhood assumption. -/
def ZFFormula.isInductiveSet (i : Nat) : ZFFormula :=
  .and (bex i (isEmpty 0)) (ball i (bex (i + 1) (isSucc 1 0)))

/-- The least inductive set also defines ω when Foundation is absent. -/
def ZFFormula.isNaturalNumbers (i : Nat) : ZFFormula :=
  .and (isInductiveSet i) (all ((isInductiveSet 0).imp (subset (i + 1) 0)))

/-- Ordered-pair membership, with the relation variable given first. -/
def ZFFormula.edge (r x y : Nat) : ZFFormula :=
  bex r (isPair (x + 1) (y + 1) 0)

/-- The relation provides a witness in the target for every element of the domain. -/
def ZFFormula.totalOn (i x r : Nat) : ZFFormula :=
  ball i (bex (x + 1) (edge (r + 2) 1 0))

/-- All total relations on the given pair of sets admit selectors. -/
def ZFFormula.choiceOn (i x : Nat) : ZFFormula :=
  all ((totalOn (i + 1) (x + 1) 0).imp
    (.ex (.and (isFunc (i + 2) (x + 2) 0)
      (ball (i + 2) (bex (x + 3) (.and (edge 2 1 0) (edge 3 1 0)))))))

/-- Countable choice, in its ω-indexed form. -/
def countableChoice : ZFFormula :=
  .ex (.and (isNaturalNumbers 0) (all (choiceOn 1 0)))

/-- An injection from one set to another, coded by a graph. -/
def ZFFormula.embedsIn (i j : Nat) : ZFFormula :=
  .ex (.and (isFunc (i+1) (j+1) 0)
    (ball (i+1) (ball (i+2) (ball (j+3)
      ((edge 3 2 0).imp ((edge 3 1 0).imp (.eq 2 1)))))))

/-- The second set is the union of the first. -/
def ZFFormula.unionOf (i j : Nat) : ZFFormula :=
  all ((ZFFormula.mem 0 (j+1)).iff (bex (i+1) (.mem 1 0)))

/-- A countable union of countable sets is countable. Countability
always includes finite sets. The union is supplied as a parameter. -/
def countableUnions : ZFFormula :=
  .ex (.and (isNaturalNumbers 0)
    (all ((embedsIn 0 1).imp ((ball 0 (embedsIn 0 2)).imp
      (all ((unionOf 1 0).imp (embedsIn 0 2)))))))

/-- Countable choice restricted to sets of subsets of ω. -/
def countableRealChoice : ZFFormula :=
  .ex (.and (isNaturalNumbers 0) (all ((ball 0 (subset 0 2)).imp (choiceOn 1 0))))

/-- An ω-sequence in X starting at a and following R. -/
def ZFFormula.walk (w x r a f : Nat) : ZFFormula :=
  .and (isFunc w x f)
    (.and (bex w (.and (isEmpty 0) (edge (f + 1) 0 (a + 1))))
      (ball w (bex (w + 1) (.and (isSucc 1 0)
        (bex (x + 2) (bex (x + 3) (.and (edge (f + 4) 3 1)
          (.and (edge (f + 4) 2 0) (edge (r + 4) 1 0)))))))))

/-- Dependent choice with a specified starting point. -/
def dependentChoice : ZFFormula :=
  .ex (.and (isNaturalNumbers 0)
    (all (all ((totalOn 1 1 0).imp (ball 1 (.ex (walk 4 3 2 1 0)))))))

/-- Named axioms. Schema names stand for all their instances, with parameters. -/
inductive SetAxiom
  | extensionality
  | foundation
  | pairing
  | union
  | powerset
  | infinity
  | omegaInfinity
  | separation
  | replacement
  | collection
  | choice
  /-- Original TBE surjection axiom. It uses a weak test for ordinals. -/
  | legacyOrdinalChoice
  | countableChoice
  | countableUnions
  | realChoice
  | dependentChoice
  deriving DecidableEq, Repr

/-- The sentences contributed by each axiom. -/
def SetAxiom.sentences : SetAxiom → ZFFormula → Prop
  | .extensionality, ψ => ψ = zfcExtensionality
  | .foundation, ψ => ψ = zfcFoundation
  | .pairing, ψ => ψ = zfcPairing
  | .union, ψ => ψ = zfcUnion
  | .powerset, ψ => ψ = zfcPowerset
  | .infinity, ψ => ψ = inductiveInfinity
  | .omegaInfinity, ψ => ψ = zfcInfinity
  | .separation, ψ => ∃ (φ : ZFFormula) (n : Nat), φ.freeBound ≤ n + 1 ∧ ψ = zfcSeparation φ n
  | .replacement, ψ =>
    ∃ (φ : ZFFormula) (n : Nat), φ.freeBound ≤ n + 2 ∧ ψ = functionalReplacement φ n
  | .collection, ψ => ∃ (φ : ZFFormula) (n : Nat), φ.freeBound ≤ n + 2 ∧ ψ = zfcCollection φ n
  | .choice, ψ => ψ = choiceFunctions
  | .legacyOrdinalChoice, ψ => ψ = zfcChoice
  | .countableUnions, ψ => ψ = Forcing.countableUnions
  | .countableChoice, ψ => ψ = Forcing.countableChoice
  | .realChoice, ψ => ψ = countableRealChoice
  | .dependentChoice, ψ => ψ = Forcing.dependentChoice

theorem SetAxiom.closed {a : SetAxiom} {ψ : ZFFormula} (h : a.sentences ψ) :
    ψ.IsSentence := by
  cases a <;> simp only [sentences] at h
  all_goals first
    | subst ψ; rfl
    | obtain ⟨φ, n, hφ, rfl⟩ := h
      first
        | exact isSentence_zfcSeparation hφ
        | exact isSentence_functionalReplacement hφ
        | exact isSentence_zfcCollection hφ

end TopologyByExample.Forcing
