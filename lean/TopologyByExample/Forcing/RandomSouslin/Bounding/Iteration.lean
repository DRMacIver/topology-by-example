/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CanjarIteration.Bounding
public import TopologyByExample.Forcing.HechlerIteration.Cond
public import TopologyByExample.Forcing.Iteration.FiniteSupport.BoundedPreorder

/-!
# Iterations of orders which keep an unbounded family

A preorder on `ω₁` with bounded antichains keeps a family `B` of length `ω₁` if some member of `B`
is hit infinitely often by each name for a function, whatever the condition. An increasing unbounded
family of the ground model remains unbounded in every finite support iteration of such preorders.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.CanjarIteration

open TransitiveModel

/-- The relation `R` is a preorder on `O` with largest element `∅` and bounded antichains, which
keeps the family `B`. Here `W` is the set of natural numbers. -/
structure KeepingOrder (N : Set ZFSet.{u}) (O W B R : ZFSet.{u}) : Prop
    extends BoundedPreorder N O R where
  /-- The family of functions stays unbounded. -/
  keep : ∀ D ∈ N, (∀ ξ ∈ O, ∀ n ∈ W, ∃ η ∈ O, ZFSet.pair η ξ ∈ R ∧ ∃ v ∈ W,
      ZFSet.pair η (ZFSet.pair n v) ∈ D) →
    ∃ ρ ∈ O, ∀ ξ ∈ O, ∀ m ∈ W, ∃ n ∈ W, m ⊆ n ∧ ∃ η ∈ O, ∃ v ∈ W,
      ZFSet.pair η (ZFSet.pair n v) ∈ D ∧ ZFSet.pair ρ (ZFSet.pair n v) ∈ B ∧
        ∃ ζ ∈ O, ZFSet.pair ζ η ∈ R ∧ ZFSet.pair ζ ξ ∈ R

/-- The property passes to smaller models. -/
theorem KeepingOrder.anti {N N' : Set ZFSet.{u}} {O W B R : ZFSet.{u}} (hN : N ⊆ N')
    (h : KeepingOrder N' O W B R) : KeepingOrder N O W B R :=
  ⟨h.toBoundedPreorder.anti hN, fun D hD ↦ h.keep D (hN hD)⟩

variable (M : CTM.{u}) {book : ZFSet.{u}} (hb : book ∈ M.carrier)
  (hbf : ZFSet.IsFunc (aleph2In M.carrier) (fsNicePreorders M.carrier) book)

/-- An increasing unbounded family of the ground model remains unbounded at every stage of an
iteration whose active iterands keep the family as long as it is unbounded. -/
theorem unbounded_of_keepingOrder {B : ZFSet.{u}} (hB : B ∈ M.carrier)
    (hinc : Increasing (aleph1In M.carrier) B)
    (h0 : Unbounded M.carrier (aleph1In M.carrier) B)
    (hbook : ∀ (β : ZFSet.{u}) (hβ : β ∈ aleph2In M.carrier),
      FSStageGood M.carrier β (fsIterLe M.carrier book β) (apply book β) → ∀ (K : Set ZFSet.{u})
      (hK : IsGeneric (FSBook.before M hb hbf hβ) K),
      Unbounded (M.extend _ hK).carrier (aleph1In M.carrier) B →
        KeepingOrder (M.extend _ hK).carrier (aleph1In M.carrier) ZFSet.omega B
          (fsEvalRel M.carrier (apply book β) (genericSet (FSBook.before M hb hbf hβ) K)))
    (α : ZFSet.{u}) (hα : α ∈ insert (aleph2In M.carrier) (aleph2In M.carrier))
    (G : Set ZFSet.{u}) (hG : IsGeneric (fsIterPoset M.carrier book hb hbf α hα) G) :
    Unbounded (M.extend _ hG).carrier (aleph1In M.carrier) B := by
  exact (fsFrame M.carrier).unbounded (hb := hb) (hbf := hbf) (fsIter_hasCCC M hb hbf) hB
    aleph1In_mem isOrdinal_aleph1In (fun _ ↦ succ_mem_aleph1) hinc h0
    (fun β hβ hg K hK h ↦ (hbook β hβ hg K hK h).keep) hα hG <| by
      rw [← ccc_aleph1In_eq M _ (fsIter_hasCCC M hb hbf α hα) hG]
      exact fun K hK hc hs ↦ exists_bound_of_isCountableIn_aleph1 hK hs hc

end TopologyByExample.Forcing.CanjarIteration
