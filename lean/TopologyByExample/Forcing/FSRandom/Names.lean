/-
Copyright (c) 2026 David R. MacIver, Vinicius de Oliveira Rodrigues. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver, Vinicius de Oliveira Rodrigues
-/
module

public import TopologyByExample.Forcing.Cardinals.FiniteSubsetOperations
public import TopologyByExample.Forcing.Iteration.FiniteSupport
public import TopologyByExample.Forcing.Random.Poset

/-!
# Names of trees in a finite support iteration

A name assigns a countable set of conditions to each binary string.
We evaluate it with `nameValue` and use `FSInA` for forced membership.
A code represents the full tree if the name fails to evaluate to a pruned tree
of positive measure.

These definitions were written by Gemini (Google's AI model) under the direction of
David R. MacIver. Codex (OpenAI's AI model) applied the common name and tree measure
definitions under the direction of Vinicius de Oliveira Rodrigues.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

variable {M : Set ZFSet.{u}} [TransitiveModel M]

/-- The set of nice `P_α`-names for subsets of `2^{<ω}` in `M`. -/
def fsRndTreeNames (M : Set ZFSet.{u}) [TransitiveModel M] (α : ZFSet.{u}) : ZFSet.{u} :=
  TransitiveModel.funsIn M rndBinSeqs.{u} (cntSubsetsIn M (fsDomain M α))

theorem fsRndTreeNames_mem {α : ZFSet.{u}} (hαM : α ∈ M) : fsRndTreeNames M α ∈ M :=
  TransitiveModel.funsIn_mem rndBinSeqs_mem (cntSubsetsIn_mem (fsDomain_mem hαM))

/-- The set of tree names is a definable term in the stage index. -/
theorem defTerm_fsRndTreeNames {α : (ℕ → ZFSet.{u}) → ZFSet.{u}} (hα : DefTerm M α) :
    DefTerm M fun ρ ↦ fsRndTreeNames M (α ρ) := by
  unfold fsRndTreeNames cntSubsetsIn
  exact .funsIn (.const rndBinSeqs_mem)
    (.sep (.powersetIn (defTerm_fsDomain hα)) definable1_isCountableIn)

/-- Evaluation of a nice tree name `τ ∈ fsRndTreeNames M α` by a filter set `GSet`. -/
def fsRndEvalTree (τ GSet : ZFSet.{u}) : ZFSet.{u} :=
  nameValue rndBinSeqs τ GSet

theorem mem_fsRndEvalTree {τ GSet s : ZFSet.{u}} :
    s ∈ fsRndEvalTree τ GSet ↔ s ∈ rndBinSeqs.{u} ∧ ∃ t ∈ apply τ s, t ∈ GSet :=
  mem_nameValue

theorem fsRndEvalTree_subset (τ GSet : ZFSet.{u}) : fsRndEvalTree τ GSet ⊆ rndBinSeqs.{u} :=
  nameValue_subset

theorem fsRndEvalTree_mem_ext {N : Set ZFSet.{u}} [TransitiveModel N]
    (hSub : M ⊆ N) {α τ GSet : ZFSet.{u}} (hαM : α ∈ M)
    (hτ : τ ∈ fsRndTreeNames M α) (hGM : GSet ∈ N) : fsRndEvalTree τ GSet ∈ N :=
  nameValue_mem (hSub rndBinSeqs_mem) (hSub (TransitiveModel.trans (fsRndTreeNames_mem hαM) hτ))
    hGM

/-- Ground-model container for all finite partial injections `2^{<ω} ⇀ ω × 2^{<ω}`. -/
def fsRndFinInjSet (M : Set ZFSet.{u}) [TransitiveModel M] : ZFSet.{u} :=
  finSubsetsIn M (ZFSet.prod rndBinSeqs.{u} (ZFSet.prod ZFSet.omega.{u} rndBinSeqs.{u}))

theorem fsRndFinInjSet_mem : fsRndFinInjSet M ∈ M :=
  finSubsetsIn_mem (TransitiveModel.prod_mem rndBinSeqs_mem
    (TransitiveModel.prod_mem TransitiveModel.omega_mem rndBinSeqs_mem))

/-- An injection `rndLevel n ↪ (k + 1) × rndLevel n`. -/
def fsRndIsLevelInj (k n f : ZFSet.{u}) : Prop :=
  IsInjection (rndLevel n) (ZFSet.prod (insert k k) (rndLevel n)) f

/-- `u` forces every target tree node `t` in the range of `f` to belong to `fsRndEvalTree τ`. -/
def fsRndInjInTree (Pα leα τ u f : ZFSet.{u}) : Prop :=
  ∀ pr ∈ f, ∃ s ∈ rndBinSeqs.{u}, ∃ a ∈ ZFSet.omega.{u}, ∃ t ∈ rndBinSeqs.{u},
    pr = ZFSet.pair s (ZFSet.pair a t) ∧ FSInA Pα leα τ u t

/-- For each forced node, stronger conditions can put each of its prefixes
and some immediate successor into the tree. -/
def fsRndPrunes (P l τ q : ZFSet.{u}) : Prop :=
  ∀ s ∈ rndBinSeqs, FSInA P l τ q s →
    (∀ m ∈ ZFSet.omega, m ⊆ dom s → ∃ v ∈ P, ZFSet.pair v q ∈ l ∧
      FSInA P l τ v (restrict s m)) ∧
    ∃ v ∈ P, ZFSet.pair v q ∈ l ∧ ∃ b ∈ zfNat 2, FSInA P l τ v (insert (ZFSet.pair (dom s) b) s)

/-- Syntactic forcing of "`fsRndEvalTree τ` is a pruned positive-measure binary tree" by `p`. -/
def fsRndTreeGood (M : Set ZFSet.{u}) [TransitiveModel M]
    (α leα τ p : ZFSet.{u}) : Prop :=
  let Pα := fsDomain M α
  FSInA Pα leα τ p ∅ ∧
  (∀ q ∈ Pα, ZFSet.pair q p ∈ leα → fsRndPrunes Pα leα τ q) ∧
  (∀ q ∈ Pα, ZFSet.pair q p ∈ leα →
    ∃ r ∈ Pα, ZFSet.pair r q ∈ leα ∧ ∃ k ∈ ZFSet.omega.{u}, ∀ n ∈ ZFSet.omega.{u},
      ∀ w ∈ Pα, ZFSet.pair w r ∈ leα →
        ∃ u ∈ Pα, ZFSet.pair u w ∈ leα ∧ ∃ f ∈ fsRndFinInjSet M,
          fsRndIsLevelInj k n f ∧ fsRndInjInTree Pα leα τ u f)

/-- Syntactic forcing of `s ∈ fsRndEffTree e G_α ξ` by `p`. -/
def fsRndEffMem (M : Set ZFSet.{u}) [TransitiveModel M]
    (α leα e p ξ s : ZFSet.{u}) : Prop :=
  let Pα := fsDomain M α
  ∀ q ∈ Pα, ZFSet.pair q p ∈ leα →
    ∃ r ∈ Pα, ZFSet.pair r q ∈ leα ∧
      (ξ = ∅ ∨
       (∀ u ∈ Pα, ZFSet.pair u r ∈ leα → ¬ fsRndTreeGood M α leα (apply e ξ) u) ∨
       (fsRndTreeGood M α leα (apply e ξ) r ∧ FSInA Pα leα (apply e ξ) r s))

/-- Syntactic forcing of `fsRndEffTree e G_α ξ ⊆ fsRndEffTree e G_α η` by `p`. -/
def fsRndEffSub (M : Set ZFSet.{u}) [TransitiveModel M]
    (α leα e p ξ η : ZFSet.{u}) : Prop :=
  ∀ s ∈ rndBinSeqs.{u}, ∀ q ∈ fsDomain M α, ZFSet.pair q p ∈ leα →
    fsRndEffMem M α leα e q ξ s → fsRndEffMem M α leα e q η s

/-- Semantic effective tree assigned to code `ξ ∈ ω₁^M` in `M[G_α]`: `rndBinSeqs` when `ξ = ∅` or
when `fsRndEvalTree (apply e ξ) GSet` fails to be a pruned positive-measure tree. -/
def fsRndEffTree (e GSet ξ : ZFSet.{u}) : ZFSet.{u} :=
  open Classical in
  if ξ ≠ ∅ ∧ rndIsPrunedTree (fsRndEvalTree (apply e ξ) GSet) ∧
      0 < rndMeas (fsRndEvalTree (apply e ξ) GSet) then
    fsRndEvalTree (apply e ξ) GSet
  else rndBinSeqs.{u}

theorem fsRndEffTree_empty (e GSet : ZFSet.{u}) : fsRndEffTree e GSet ∅ = rndBinSeqs.{u} := by
  simp [fsRndEffTree]

theorem fsRndEffTree_isPrunedTree (e GSet ξ : ZFSet.{u}) :
    rndIsPrunedTree (fsRndEffTree e GSet ξ) := by
  unfold fsRndEffTree; split_ifs with h
  · exact h.2.1
  · exact rndBinSeqs_isPrunedTree

theorem fsRndEffTree_posMeas (e GSet ξ : ZFSet.{u}) :
    0 < rndMeas (fsRndEffTree e GSet ξ) := by
  unfold fsRndEffTree; split_ifs with h
  · exact h.2.2
  · rw [rndMeas_rndBinSeqs]; norm_num

theorem fsRndEffTree_mem_ext {N : Set ZFSet.{u}} [TransitiveModel N]
    (hSub : M ⊆ N) {α e GSet ξ : ZFSet.{u}} (hαM : α ∈ M)
    (heFunc : ZFSet.IsFunc (aleph1In M) (fsRndTreeNames M α) e) (hξ : ξ ∈ aleph1In M)
    (hGM : GSet ∈ N) : fsRndEffTree e GSet ξ ∈ N := by
  unfold fsRndEffTree; split_ifs
  · exact fsRndEvalTree_mem_ext hSub hαM (apply_mem_codomain heFunc hξ) hGM
  · exact hSub rndBinSeqs_mem

end TopologyByExample.Forcing
