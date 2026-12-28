/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CantorSpace.Basic
public import TopologyByExample.Forcing.CantorSpace.Category
public import TopologyByExample.Forcing.CantorSpace.CountableForcing
public import TopologyByExample.Forcing.CohenSymmetry.Rename
import TopologyByExample.Forcing.Cohen.Gaps

/-!
# A family meeting dense sets of pairs of binary strings

An array with ω₁ rows has the desired property if, for each dense relation
on pairs of finite strings, deleting countably many rows ensures every
remaining pair of distinct rows meets the relation. A partial array suffices,
since one can fill in the unspecified bits without losing any witnesses.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CohenPairs

open CohenSymmetry PureDelta0

/-- A row of a partial array extends a string. -/
def Writes (w E i s : ZFSet.{u}) : Prop :=
  ∀ n ∈ w, ∀ b ∈ w, ZFSet.pair n b ∈ s → Bit E i n b

/-- The recorded bits of each row are single-valued. -/
def Valid (w I E : ZFSet.{u}) : Prop :=
  ∀ i ∈ I, ∀ n ∈ w, ∀ b ∈ w, ∀ c ∈ w, Bit E i n b → Bit E i n c → b = c

/-- Every pair of strings has an extension belonging to the given relation. -/
def DenseRelation (S R : ZFSet.{u}) : Prop :=
  ∀ s ∈ S, ∀ t ∈ S, ∃ u ∈ S, ∃ v ∈ S, s ⊆ u ∧ t ⊆ v ∧ ZFSet.pair u v ∈ R

/-- Two rows have initial segments belonging to a relation. -/
def Hit (w S R E i j : ZFSet.{u}) : Prop :=
  ∃ s ∈ S, ∃ t ∈ S, ZFSet.pair s t ∈ R ∧ Writes w E i s ∧ Writes w E j t

/-- Every pair of distinct rows outside the exceptional set meets the relation. -/
def AllPairs (w I S R E C : ZFSet.{u}) : Prop :=
  ∀ i ∈ I, ∀ j ∈ I, i ∉ C → j ∉ C → i ≠ j → Hit w S R E i j

/-- Existence of a family of ω₁ binary sequences meeting dense relations
after removing countably many exceptions for each relation. -/
def HypothesisIn (M : Set ZFSet.{u}) [TransitiveModel M] : Prop :=
  ∃ E ∈ M, Valid ZFSet.omega (aleph1In M) E ∧
    ∀ R ∈ M, DenseRelation rndBinSeqs R →
      ∃ C ∈ M, HasInjectionIn M C ZFSet.omega ∧
        AllPairs ZFSet.omega (aleph1In M) rndBinSeqs R E C

/-- Row extension is a bounded test. -/
theorem writes_def (w E i s : ℕ) :
    PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦ Writes (ρ w) (ρ E) (ρ i) (ρ s)) :=
  ball w (ball (w + 1) ((pair_mem 1 0 (s + 2)).imp
    (rnd_pureDelta0_pairPairMem (i + 2) 1 0 (E + 2))))

end TopologyByExample.Forcing.CohenPairs
