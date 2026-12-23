/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Iteration.CountableSupport
public import TopologyByExample.Forcing.PartitionForcing.Definability
public import TopologyByExample.Wip.EightModels.Iteration.Conditions

/-!
# A mixed iteration as one poset in the ground model

Let `P` be a chain of posets in `W`, of length `κ`. We describe orders `H_i` in the extensions of
`W` by the prefixes `P_i`, without mentioning these extensions. The conditions of all the `H_i`
form a set of *tails* in `W`, and `(h', q') ≤ (h, q)` in `H_i * P` if `q'` is stronger than `q` and
forces that `h'` is stronger than `h`. A tail is born at a stage `ξ`.

* At a stage outside the set `Z` of cuts, a new tail is a pair of an earlier tail and a name for a
  condition of an iterand, over the poset of earlier tails and conditions in `P_ξ`.
* At a stage in `Z` a new tail is a *thread*. It consists of sets of pairs in the posets for the
  cuts below `ξ`, such that each pair can be extended to a pair at each later cut.

This file contains the definitions. All of them refer to a set `C` which codes the tails and the
order.

The construction follows the notes on eight models with a small category cover in pull request 1717
of this repository, written by Codex (OpenAI's AI model) under the direction of David R. MacIver.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.EightModels.Mixed

open TransitiveModel

/-- A chain of posets of length `κ` whose conditions are functions, with a set `Z` of cuts at
which threads are formed, and iterands for the other cuts from `b` on. -/
structure Frame (M : CTM.{u}) where
  /-- The length. -/
  κ : ZFSet.{u}
  /-- The first cut at which a tail is born. -/
  b : ZFSet.{u}
  /-- The cuts at which threads are formed. -/
  Z : ZFSet.{u}
  /-- The last poset of the chain. -/
  P : ForcingPoset M.carrier
  /-- The iterands. -/
  S : CSIterSpec M κ
  /-- The operation which gives the name of the top element is definable. -/
  one_def : DefinablePred M.carrier fun ρ ↦ ρ 3 = S.stageQone (ρ 0) (ρ 1) (ρ 2)
  b_mem : b ∈ κ
  Z_mem : Z ∈ M.carrier
  limit : ∀ ξ ∈ Z, b ∈ ξ ∧ ∀ η ∈ ξ, insert η η ∈ ξ
  one : P.one = ∅
  fn : ∀ p ∈ P.P, IsFunction p
  dom_subset : ∀ p ∈ P.P, dom p ⊆ κ
  le_restrict : ∀ p ∈ P.P, ∀ i ∈ κ, P.Le p (restrict p i)
  restrict_mono : ∀ p q, P.Le p q → ∀ i ∈ κ, P.Le (restrict p i) (restrict q i)
  glue : ∀ i ∈ κ, b ⊆ i → ∀ p ∈ P.P, ∀ q ∈ P.P, dom q ⊆ i → P.Le q (restrict p i) →
    ∃ s, P.Le s p ∧ P.Le s q

namespace Frame

variable {M : CTM.{u}} (F : Frame M)

/-- The tail with content `y` born at `ξ`. -/
def elt (ξ y : ZFSet.{u}) : ZFSet.{u} := {ZFSet.pair F.κ (ZFSet.pair ξ y)}

/-- The set `h` is a tail born before `i`, or the trivial tail. -/
def InH (C i h : ZFSet.{u}) : Prop := h = ∅ ∨ ∃ ξ ∈ i, ZFSet.pair ξ (ZFSet.pair ∅ h) ∈ C

/-- The condition `q` forces that the tail `h'` is stronger than `h`. -/
def HLe (C q h' h : ZFSet.{u}) : Prop := h = ∅ ∨ ∃ ξ ∈ F.κ,
  ZFSet.pair ξ (ZFSet.pair {∅} (ZFSet.pair (restrict q ξ) (ZFSet.pair h' h))) ∈ C

/-- The conditions of the chain at the cut `i`. -/
def Pre (i q : ZFSet.{u}) : Prop := q ∈ F.P.P ∧ dom q ⊆ i

/-- The set of tails born before `i`. -/
def tails (C i : ZFSet.{u}) : ZFSet.{u} :=
  insert ∅ (ZFSet.sep (fun h ↦ ∃ ξ ∈ i, ZFSet.pair ξ (ZFSet.pair ∅ h) ∈ C) (ran (ran C)))

/-- The set of conditions with a prefix in the chain at `j` and a tail born before `i`. -/
def conds (C i j : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun c ↦ ∃ q ∈ F.P.P, dom q ⊆ j ∧ ∃ h ∈ tails C i, c = q ∪ h)
    (powersetIn M.carrier (F.P.P.sUnion ∪ (tails C i).sUnion))

/-- The order between conditions. -/
def CLe (C c' c : ZFSet.{u}) : Prop := F.P.Le (restrict c' F.κ) (restrict c F.κ) ∧
  F.HLe C (restrict c' F.κ) (above c' F.κ) (above c F.κ)

/-- The order as a set. -/
def leSet (C i j : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun z ↦ ∃ c' ∈ F.conds C i j, ∃ c ∈ F.conds C i j, z = ZFSet.pair c' c ∧ F.CLe C c' c)
    (ZFSet.prod (F.conds C i j) (F.conds C i j))

/-- The poset of earlier tails and prefixes at the cut `ξ` forces `σ ∈ τ` at the condition with the
prefix `q` and the tail `h`. -/
def Frc (C ξ q h σ τ : ZFSet.{u}) : Prop :=
  UniformForcesMem M.carrier (F.conds C ξ ξ) (F.leSet C ξ ξ) (q ∪ h) σ τ

/-! ### New tails at the stages of the iterands -/

/-- The name of the set of conditions of the iterand. -/
def qP (C ξ : ZFSet.{u}) : ZFSet.{u} := F.S.stageQP ξ (F.conds C ξ ξ) (F.leSet C ξ ξ)

/-- The name of the order of the iterand. -/
def qLe (C ξ : ZFSet.{u}) : ZFSet.{u} := F.S.stageQle ξ (F.conds C ξ ξ) (F.leSet C ξ ξ)

/-- The name of the top element of the iterand. -/
def qOne (C ξ : ZFSet.{u}) : ZFSet.{u} := F.S.stageQone ξ (F.conds C ξ ξ) (F.leSet C ξ ξ)

/-- The set of names for conditions of the iterand. -/
def qB (C ξ : ZFSet.{u}) : ZFSet.{u} := F.S.stageB ξ (F.conds C ξ ξ) (F.leSet C ξ ξ)

/-- The tail `h` consists of the earlier tail `h₀` and the name `ρ`. An earlier tail is extended by
the name of the top element. -/
def View (C ξ h h₀ ρ : ZFSet.{u}) : Prop :=
  h = F.elt ξ (ZFSet.pair h₀ ρ) ∨ (∀ y, h ≠ F.elt ξ y) ∧ h₀ = h ∧ ρ = F.qOne C ξ

/-- The order at a stage of an iterand. -/
def StepRel (C ξ q h' h : ZFSet.{u}) : Prop := ∃ h₀' ρ' h₀ ρ, F.View C ξ h' h₀' ρ' ∧
  F.View C ξ h h₀ ρ ∧ F.HLe C q h₀' h₀ ∧ F.Frc C ξ q h₀' (opairName ∅ ρ' ρ) (F.qLe C ξ)

/-- New tails at a stage of an iterand. -/
def StepTail (C ξ y : ZFSet.{u}) : Prop := ∃ h₀ ρ, y = ZFSet.pair h₀ ρ ∧ InH C ξ h₀ ∧
  ρ ∈ F.qB C ξ ∧ F.Frc C ξ ∅ ∅ ρ (F.qP C ξ)

/-! ### Threads -/

/-- The cuts below `ξ` which are not in `Z`. -/
def Cut (ξ θ : ZFSet.{u}) : Prop := θ ∈ ξ ∧ F.b ⊆ θ ∧ θ ∉ F.Z

/-- The set `B` is a thread at the cut `ξ`. From some cut on, its members at different cuts have the
same projections. -/
structure IsThread (C ξ B : ZFSet.{u}) : Prop where
  mem : B ∈ M.carrier
  sub : ∀ z ∈ B, ∃ θ h q, z = ZFSet.pair θ (ZFSet.pair h q) ∧ F.Cut ξ θ ∧ InH C θ h ∧ F.Pre ξ q
  down : ∀ θ h q h' q', ZFSet.pair θ (ZFSet.pair h q) ∈ B → InH C θ h' → F.Pre ξ q' →
    F.P.Le q' q → F.HLe C q' h' h → ZFSet.pair θ (ZFSet.pair h' q') ∈ B
  up : ∀ θ h q θ', ZFSet.pair θ (ZFSet.pair h q) ∈ B → θ ∈ θ' → F.Cut ξ θ' →
    ∃ h' q', ZFSet.pair θ' (ZFSet.pair h' q') ∈ B ∧ F.P.Le q' q ∧ F.HLe C q' h' h
  full : ∃ θ, F.Cut ξ θ ∧ ∀ q, F.Pre ξ q →
    ∃ h' q', ZFSet.pair θ (ZFSet.pair h' q') ∈ B ∧ F.P.Le q' q
  back : ∃ ν, F.Cut ξ ν ∧ ∀ θ θ', F.Cut ξ θ → ν ⊆ θ → θ ∈ θ' → ∀ h q h' q', InH C θ h →
    F.Pre ξ q → ZFSet.pair θ' (ZFSet.pair h' q') ∈ B → F.P.Le q' q → F.HLe C q' h' h →
      ∃ k p, ZFSet.pair θ (ZFSet.pair k p) ∈ B ∧ F.P.Le p q ∧ F.HLe C p k h

/-- The pair of `h₁` and `q₁` lies below the tail `h`, at the cut `θ` below `ξ`. -/
def InV (C ξ h θ h₁ q₁ : ZFSet.{u}) : Prop :=
  (∃ B, h = F.elt ξ B ∧ ZFSet.pair θ (ZFSet.pair h₁ q₁) ∈ B) ∨
    (∀ B, h ≠ F.elt ξ B) ∧ F.HLe C q₁ h₁ h

/-- The order at a stage of threads: below `q`, all pairs at sufficiently late cuts which lie below
`h'` lie below `h`. -/
def ThreadRel (C ξ q h' h : ZFSet.{u}) : Prop := ∃ η ∈ ξ, ∀ θ, F.Cut ξ θ → η ⊆ θ → ∀ h₁ q₁,
  InH C θ h₁ → F.Pre ξ q₁ → F.P.Le q₁ q → F.InV C ξ h' θ h₁ q₁ → F.InV C ξ h θ h₁ q₁

/-! ### The system -/

/-- The new tails at the stage `ξ`. -/
def Born (C ξ h : ZFSet.{u}) : Prop := ∃ y, h = F.elt ξ y ∧
  (ξ ∈ F.Z ∧ F.IsThread C ξ y ∨ ξ ∉ F.Z ∧ F.b ⊆ ξ ∧ F.StepTail C ξ y)

/-- The order at the stage `ξ`. -/
def Rel (C ξ q h' h : ZFSet.{u}) : Prop :=
  ξ ∈ F.Z ∧ F.ThreadRel C ξ q h' h ∨ ξ ∉ F.Z ∧ F.StepRel C ξ q h' h

/-- The set `C` codes the tails of all stages and their order. -/
structure IsSystem (C : ZFSet.{u}) : Prop where
  mem : C ∈ M.carrier
  born : ∀ ξ ∈ F.κ, ∀ h, ZFSet.pair ξ (ZFSet.pair ∅ h) ∈ C ↔ F.Born C ξ h
  rel : ∀ ξ ∈ F.κ, ∀ q h' h,
    ZFSet.pair ξ (ZFSet.pair {∅} (ZFSet.pair q (ZFSet.pair h' h))) ∈ C ↔ F.Pre ξ q ∧
      InH C (insert ξ ξ) h' ∧ InH C (insert ξ ξ) h ∧ ¬(InH C ξ h' ∧ InH C ξ h) ∧ F.Rel C ξ q h' h

end Frame

end TopologyByExample.Forcing.EightModels.Mixed

end
