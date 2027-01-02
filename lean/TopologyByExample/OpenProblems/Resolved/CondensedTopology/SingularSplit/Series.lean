/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.CondensedTopology.SingularSplit.RoundBook
public import TopologyByExample.OpenProblems.Resolved.CondensedTopology.SingularSplit.UpperValue
import TopologyByExample.Crosswalk.AssertDecl

/-!
# The coded vertical iteration from a rule for colors

Each stage after zero presents the actual forcing product over all labels.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.OpenProblems.CondensedTopology.SplitModel.Rounds

open Forcing Forcing.TransitiveModel Atoms

open Forcing.TreePoset (Uniform)
open Book

variable {M : CTM.{u}} {I L : ZFSet.{u}} {hi : I ∈ M.carrier} {hl : L ∈ M.carrier}
  {θ : Rule.{u}} {ξ : ℕ → ZFSet.{u}}

/-- A concrete sequence of ccc iterands, with one common carrier. -/
structure Series {M : CTM.{u}} {I L : ZFSet.{u}} (hi : I ∈ M.carrier) (hl : L ∈ M.carrier)
    (θ : Rule.{u}) (ξ : ℕ → ZFSet.{u}) where
  /-- The ground sequence naming all orders. -/
  book : ZFSet.{u}
  mem : book ∈ M.carrier
  func : ZFSet.IsFunc (frame hi hl).L (frame hi hl).names book
  chain : HasCCC M.carrier ((frame hi hl).poset book mem func (frame hi hl).L
    (ZFSet.mem_insert _ _))
  ccc : ∀ β, ∀ hβ : β ∈ (frame hi hl).L,
    HasCCC M.carrier ((frame hi hl).before mem func hβ)
  good : ∀ β ∈ (frame hi hl).L, (frame hi hl).Good β ((frame hi hl).le book β) (apply book β)
  chosen : ∀ β, ∀ hβ : β ∈ (frame hi hl).L,
    Chosen (frame hi hl) (Formula θ) (parameters hi hl ξ) mem func hβ

/-- Realization of the iteration with the stated rule for colors. -/
theorem exists_series (hθ : Uniform θ) (hξ : ∀ i, ξ i ∈ M.carrier)
    (h : Provides hi hl θ ξ) : Nonempty (Series hi hl θ ξ) := by
  have hs := step hi hl h
  obtain ⟨b, hb, hf, hc, hv⟩ := exists_book (frame hi hl) (uniform_formula hθ)
    (parameters_mem hi hl hξ) hs
  exact ⟨⟨b, hb, hf, hc, fun _ h ↦ (hv _ h).1,
    fun _ h ↦ Book.good _ hs (hv _ h).1 (hv _ h).2, fun _ h ↦ (hv _ h).2⟩⟩

namespace Series

variable (J : Series hi hl θ ξ) {β : ZFSet.{u}} {G : Set ZFSet.{u}}

/-- The iteration as used by the upper and lower bound theorems. -/
def vertical : Vertical M :=
  ⟨frame hi hl, J.book, J.mem, J.func, isRegularUncountableIn_aleph1In, J.chain⟩

/-- The prefix ending just before β. -/
abbrev cut (hβ : β ∈ aleph1In M.carrier) := (frame hi hl).before J.mem J.func hβ

/-- Evaluation of the order at a prefix generic. -/
def order (hβ : β ∈ aleph1In M.carrier) (G : Set ZFSet.{u}) :=
  (frame hi hl).eval (apply J.book β) (genericSet (J.cut hβ) G)

theorem zero (hβ : β ∈ aleph1In M.carrier) (h0 : β = ∅) (hg : IsGeneric (J.cut hβ) G) :
    J.order hβ G = Zero.rel hi (frame hi hl).W := by
  rcases J.chosen _ hβ G hg with h | h
  exacts [h.2, (h.1 h0).elim]

/-- All the data at a nonzero stage, including the decoding map. -/
theorem product (hβ : β ∈ aleph1In M.carrier) (hn : β ≠ ∅) (hg : IsGeneric (J.cut hβ) G) :
    let V := (M.extend _ hg).carrier
    let g := genericSet (J.cut hβ) G
    ∃ C ∈ V, θ V (envCons C (envCons g (envCons β ξ))) ∧
    ∃ T, ∃ ht : T ∈ V, ∃ hT : Table V L C T,
    ∃ B : Presentation V (frame hi hl).W (J.order hβ G),
      B.Q = (Factor.array (V := V) (subset_genericExtension _ hg.one_mem hl) ht hT.func).product ∧
      ∀ w ∈ (frame hi hl).W, Decode.Value V (aleph1In M.carrier) L g T w (apply B.π w) := by
  rcases J.chosen _ hβ G hg with h | ⟨_, C, hc, hθ, T, ht, hT, hr⟩
  · exact (hn h.1).elim
  have hlabels := fun a (ha : a ∈ L) ↦
    (mem_label (I := I) (isOrdinal_aleph1In (M := M.carrier))).2 ha
  have hm : M.carrier ⊆ (M.extend _ hg).carrier := subset_genericExtension _ hg.one_mem
  obtain ⟨B, he, hv⟩ := Decode.presentation (alphabet_mem aleph1In_mem hi hl) (conds_codes hi hl hβ)
    (J.ccc _ hβ) hg hlabels (hm hl) ht hT.func (hT.small (hm hl) hc) hr
  exact ⟨C, hc, hθ, T, ht, hT, B, he, hv⟩

end Series

assert_standard_axioms exists_series
assert_standard_axioms Series.product

end TopologyByExample.OpenProblems.CondensedTopology.SplitModel.Rounds
