/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.CondensedTopology.SingularSplit.RoundFormula
public import TopologyByExample.OpenProblems.Resolved.CondensedTopology.SingularSplit.Zero
public import TopologyByExample.OpenProblems.Resolved.CondensedTopology.SingularSplit.Vertical
import TopologyByExample.Forcing.FormulaMeta.Combinators
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Bookkeeping with a uniform rule for colors

The first stage is a full Cohen array. At every later stage, any
internally defined coloring gives an actual product on all labels.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.OpenProblems.CondensedTopology.SplitModel.Rounds

open Forcing Forcing.TransitiveModel Atoms

open Forcing.TreePoset (Uniform)
open Book

/-- Input formula for choosing a color assignment. -/
abbrev Rule := ∀ (V : Set ZFSet.{u}) [TransitiveModel V], (ℕ → ZFSet.{u}) → Prop

/-- The order printed at stage zero or at a later stage. -/
def Formula (θ : Rule.{u}) (V : Set ZFSet.{u}) [TransitiveModel V] (ρ : ℕ → ZFSet.{u}) : Prop :=
  ρ 3 = ∅ ∧ ρ 0 = ρ 7 ∨ ρ 3 ≠ ∅ ∧ ∃ C ∈ V,
    θ V (envCons C (envCons (ρ 2) (envCons (ρ 3) (fun n ↦ ρ (n + 8))))) ∧
    Product V C (ρ 4) (ρ 5) (ρ 2) (ρ 6) (ρ 0)

theorem uniform_formula {θ : Rule.{u}} (hθ : Uniform θ) : Uniform (Formula θ) := by
  have h0 : Uniform.{u} fun _ _ ρ ↦ ρ 3 = ∅ := .bounded (.isEmpty 3)
  have h1 : Uniform.{u} fun _ _ ρ ↦ ρ 0 = ρ 7 := .bounded (.eq 0 7)
  have h2 := hθ.reindex (fun | 0 => 0 | 1 => 3 | 2 => 4 | n + 3 => n + 9)
  have h3 := uniform_product.{u}.reindex
    (fun | 0 => 0 | 1 => 5 | 2 => 6 | 3 => 3 | 4 => 7 | _ => 1)
  refine ((h0.and h1).or (h0.not.and (h2.and h3).ex)).of_iff fun V _ ρ _ ↦ ?_
  refine or_congr Iff.rfl (and_congr Iff.rfl (exists_congr fun C ↦ and_congr_right fun _ ↦
    and_congr ?_ Iff.rfl))
  exact Iff.of_eq (congrArg (θ V) (funext fun i ↦ by match i with
    | 0 => rfl
    | 1 => rfl
    | 2 => rfl
    | _ + 3 => rfl))

variable {M : CTM.{u}} {I L : ZFSet.{u}} (hi : I ∈ M.carrier) (hl : L ∈ M.carrier)
  {θ : Rule.{u}} {ξ : ℕ → ZFSet.{u}}

/-- Ground parameters including the initial Cohen relation. -/
def parameters (ξ : ℕ → ZFSet.{u}) :=
  envCons (aleph1In M.carrier) (envCons L (envCons (frame hi hl).W
    (envCons (Zero.rel hi (frame hi hl).W) ξ)))

theorem parameters_mem (hξ : ∀ i, ξ i ∈ M.carrier) :
    ∀ i, parameters hi hl ξ i ∈ M.carrier
  | 0 => aleph1In_mem
  | 1 => hl
  | 2 => (frame hi hl).W_mem
  | 3 => Zero.rel_mem hi (frame hi hl).W_mem
  | n + 4 => hξ n

/-- The rule supplies a coloring in every ccc extension by a stage. -/
def Provides (θ : Rule.{u}) (ξ : ℕ → ZFSet.{u}) : Prop :=
  ∀ β ∈ aleph1In M.carrier, β ≠ ∅ → ∀ P : ForcingPoset M.carrier,
    P.P = (frame hi hl).conds β → HasCCC M.carrier P → ∀ G, ∀ hg : IsGeneric P G,
    ∃ C ∈ (M.extend P hg).carrier,
      θ (M.extend P hg).carrier (envCons C (envCons (genericSet P G) (envCons β ξ)))

theorem conds_codes {β : ZFSet.{u}} (hβ : β ∈ aleph1In M.carrier) :
    (frame hi hl).conds β ⊆ (frame hi hl).W := by
  let A := alphabet (aleph1In M.carrier) I L
  have ha : A ∈ M.carrier := alphabet_mem aleph1In_mem hi hl
  intro p hp
  obtain ⟨hm, hs, hf, hc⟩ := ((frame hi hl).mem_conds (trans aleph1In_mem hβ)).1 hp
  refine Decode.of_finite ha (fun z hz ↦ ?_)
    (isFiniteIn_of_isFunction_dom_finite hm hf hc).finite
  obtain ⟨γ, hγ, w, hw, rfl⟩ := ZFSet.mem_prod.1 (hs hz)
  exact SplitCopy.pair_mem_codes ha
    (Syntax.ordinal_mem ha (isOrdinal_aleph1In.isTransitive _ hβ hγ)) hw


theorem step (h : Provides hi hl θ ξ) : Step (frame hi hl) (Formula θ) (parameters hi hl ξ) := by
  intro b hb hf α hα hc G hg
  let J := frame hi hl
  let P := J.before hb hf hα
  let V := (M.extend P hg).carrier
  have hm : M.carrier ⊆ V := subset_genericExtension P hg.one_mem
  change (∃ R ∈ V, R ⊆ ZFSet.prod J.W J.W ∧ (α = ∅ ∧ R = Zero.rel hi J.W ∨
    α ≠ ∅ ∧ ∃ C ∈ V, θ V (envCons C (envCons (genericSet P G) (envCons α ξ))) ∧
      Product V C (aleph1In M.carrier) L (genericSet P G) J.W R)) ∧
    ∀ R ∈ V, R ⊆ ZFSet.prod J.W J.W → (α = ∅ ∧ R = Zero.rel hi J.W ∨
      α ≠ ∅ ∧ ∃ C ∈ V, θ V (envCons C (envCons (genericSet P G) (envCons α ξ))) ∧
        Product V C (aleph1In M.carrier) L (genericSet P G) J.W R) →
      Nonempty (Presentation V J.W R)
  constructor
  · by_cases hn : α = ∅
    · exact ⟨_, hm (Zero.rel_mem hi J.W_mem), Zero.rel_sub hi _, .inl ⟨hn, rfl⟩⟩
    obtain ⟨C, hC, hθ⟩ := h α hα hn P rfl hc G hg
    obtain ⟨R, hr, hs, hv⟩ := exists_product hC (hm aleph1In_mem) isOrdinal_aleph1In
      (hm hl) (genericSet_mem_genericExtension _ hg.toIsFilter) (hm J.W_mem)
    exact ⟨R, hr, hs, .inr ⟨hn, C, hC, hθ, hv⟩⟩
  rintro R _ _ (⟨_, rfl⟩ | ⟨_, C, hC, _, T, ht, hT, hr⟩)
  · exact Zero.presentation hi hl hm
  have hlabels := fun a (ha : a ∈ L) ↦
    (mem_label (I := I) (isOrdinal_aleph1In (M := M.carrier))).2 ha
  obtain ⟨B, _⟩ := Decode.presentation (alphabet_mem aleph1In_mem hi hl) (conds_codes hi hl hα)
    hc hg hlabels (hm hl) ht hT.func (hT.small (hm hl) hC) hr
  exact ⟨B⟩

assert_standard_axioms step

end TopologyByExample.OpenProblems.CondensedTopology.SplitModel.Rounds
