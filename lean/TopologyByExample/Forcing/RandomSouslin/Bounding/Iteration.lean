/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CanjarIteration.Bounding
public import TopologyByExample.Forcing.HechlerIteration.Cond

/-!
# Iterations of orders which keep an unbounded family

A ccc preorder on `ω₁` keeps a family `B` of length `ω₁` if some member of `B` is hit infinitely
often by each name for a function, whatever the condition. An increasing unbounded family of the
ground model remains unbounded in every finite support iteration of such preorders.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.CanjarIteration

open TransitiveModel

/-- The relation `R` is a preorder on `O` with largest element `∅`, without antichains cofinal in
`O`, which keeps the family `B`. Here `W` is the set of natural numbers. -/
structure KeepingOrder (N : Set ZFSet.{u}) (O W B R : ZFSet.{u}) : Prop where
  /-- The relation is reflexive. -/
  refl : ∀ ξ ∈ O, ZFSet.pair ξ ξ ∈ R
  /-- The first condition is the largest. -/
  top : ∀ ξ ∈ O, ∀ z ∈ O, z = ∅ → ZFSet.pair ξ z ∈ R
  /-- The relation is transitive. -/
  trans : ∀ ξ ∈ O, ∀ η ∈ O, ∀ ζ ∈ O, ZFSet.pair ξ η ∈ R → ZFSet.pair η ζ ∈ R →
    ZFSet.pair ξ ζ ∈ R
  /-- A cofinal set has two compatible members. -/
  chain : ∀ A ∈ N, (∀ γ ∈ O, ∃ ξ ∈ O, ξ ∈ A ∧ γ ∈ ξ) → ∃ ξ ∈ O, ∃ η ∈ O, ξ ∈ A ∧ η ∈ A ∧ ξ ∈ η ∧
    ∃ ζ ∈ O, ZFSet.pair ζ ξ ∈ R ∧ ZFSet.pair ζ η ∈ R
  /-- The family of functions stays unbounded. -/
  keep : ∀ D ∈ N, (∀ ξ ∈ O, ∀ n ∈ W, ∃ η ∈ O, ZFSet.pair η ξ ∈ R ∧ ∃ v ∈ W,
      ZFSet.pair η (ZFSet.pair n v) ∈ D) →
    ∃ ρ ∈ O, ∀ ξ ∈ O, ∀ m ∈ W, ∃ n ∈ W, m ⊆ n ∧ ∃ η ∈ O, ∃ v ∈ W,
      ZFSet.pair η (ZFSet.pair n v) ∈ D ∧ ZFSet.pair ρ (ZFSet.pair n v) ∈ B ∧
        ∃ ζ ∈ O, ZFSet.pair ζ η ∈ R ∧ ZFSet.pair ζ ξ ∈ R

/-- The property passes to smaller models. -/
theorem KeepingOrder.anti {N N' : Set ZFSet.{u}} {O W B R : ZFSet.{u}} (hN : N ⊆ N')
    (h : KeepingOrder N' O W B R) : KeepingOrder N O W B R :=
  ⟨h.refl, h.top, h.trans, fun A hA ↦ h.chain A (hN hA), fun D hD ↦ h.keep D (hN hD)⟩

variable (M : CTM.{u}) {book : ZFSet.{u}} (hb : book ∈ M.carrier)
  (hbf : ZFSet.IsFunc (aleph2In M.carrier) (fsNicePreorders M.carrier) book)

/-- A name which gives keeping orders is an admissible iterand. -/
theorem stageGood_of_keepingOrder {α F B : ZFSet.{u}} (hα : α ∈ aleph2In M.carrier)
    (hF : F ∈ fsNicePreorders M.carrier)
    (h : ∀ (K : Set ZFSet.{u}) (hK : IsGeneric (FSBook.before M hb hbf hα) K),
      KeepingOrder (M.extend _ hK).carrier (aleph1In M.carrier) ZFSet.omega B
        (fsEvalRel M.carrier F (genericSet (FSBook.before M hb hbf hα) K))) :
    FSStageGood M.carrier α (fsIterLe M.carrier book α) F := by
  have hα' := ZFSet.mem_insert_of_mem (aleph2In M.carrier) hα
  have hccc := fsIter_hasCCC M hb hbf α hα'
  have h0 : (∅ : ZFSet.{u}) ∈ aleph1In M.carrier := omega_subset_aleph1In ZFSet.omega_zero
  have hpre : FSIsPreorder M.carrier α (fsIterLe M.carrier book α) F := by
    refine (fsIter_isPreorder_iff M hb hbf hα' hF).mpr fun K hK ↦ ?_
    have hc := h K hK
    refine ⟨fun ξ hξ ↦ hc.refl ξ hξ, fun ξ hξ ↦ hc.top ξ hξ ∅ h0 rfl, fun ξ η ζ h1 h2 ↦ ?_⟩
    obtain ⟨hξ, hη, -⟩ := mem_fsEvalRel.mp h1
    exact hc.trans ξ hξ η hη ζ (mem_fsEvalRel.mp h2).2.1 h1 h2
  refine ⟨hpre, (fsIter_isCCC_iff M hb hbf hα' hF hpre hccc).mpr fun K hK A hA hAa ↦ ?_⟩
  have h1 : aleph1In (M.extend _ hK).carrier = aleph1In M.carrier := ccc_aleph1In_eq M _ hccc hK
  have hAO : A ⊆ aleph1In (M.extend _ hK).carrier := h1.symm ▸ hAa.1
  by_contra hc
  obtain ⟨ξ, hξ, η, hη, hξA, hηA, hlt, ζ, hζ, h2, h3⟩ := (h K hK).chain A hA fun γ hγ ↦ by
    by_contra hno
    push Not at hno
    have hδ : insert γ γ ∈ aleph1In (M.extend _ hK).carrier :=
      isLimitOrdinal_aleph1In.2.2 γ (h1.symm ▸ hγ)
    refine hc (isCountableIn_of_subset hA (TransitiveModel.trans aleph1In_mem hδ) (fun ξ hξ ↦ ?_)
      (isCountableIn_of_mem_aleph1In hδ))
    have hξO := hAa.1 hξ
    rcases (isOrdinal_aleph1In.mem hξO).mem_trichotomous (isOrdinal_aleph1In.mem hγ) with h | h | h
    · exact ZFSet.mem_insert_of_mem _ h
    · exact h ▸ ZFSet.mem_insert _ _
    · exact (hno ξ hξO hξ h).elim
  exact hAa.2 ξ hξA η hηA (fun he ↦ ZFSet.mem_irrefl ξ (by rwa [← he] at hlt))
    ⟨ζ, hζ, h2, h3⟩

/-- An increasing unbounded family of the ground model remains unbounded at every stage of an
iteration whose iterands keep the family as long as it is unbounded. -/
theorem unbounded_of_keepingOrder {B : ZFSet.{u}} (hB : B ∈ M.carrier)
    (hinc : Increasing (aleph1In M.carrier) B)
    (h0 : Unbounded M.carrier (aleph1In M.carrier) B)
    (hbook : ∀ (β : ZFSet.{u}) (hβ : β ∈ aleph2In M.carrier) (K : Set ZFSet.{u})
      (hK : IsGeneric (FSBook.before M hb hbf hβ) K),
      Unbounded (M.extend _ hK).carrier (aleph1In M.carrier) B →
        KeepingOrder (M.extend _ hK).carrier (aleph1In M.carrier) ZFSet.omega B
          (fsEvalRel M.carrier (apply book β) (genericSet (FSBook.before M hb hbf hβ) K)))
    (α : ZFSet.{u}) (hα : α ∈ insert (aleph2In M.carrier) (aleph2In M.carrier))
    (G : Set ZFSet.{u}) (hG : IsGeneric (fsIterPoset M.carrier book hb hbf α hα) G) :
    Unbounded (M.extend _ hG).carrier (aleph1In M.carrier) B := by
  exact (fsFrame M.carrier).unbounded (hb := hb) (hbf := hbf) (fsIter_hasCCC M hb hbf) hB
    aleph1In_mem isOrdinal_aleph1In (fun _ ↦ succ_mem_aleph1) hinc h0
    (fun β hβ _ K hK h ↦ (hbook β hβ K hK h).keep) hα hG <| by
      rw [← ccc_aleph1In_eq M _ (fsIter_hasCCC M hb hbf α hα) hG]
      exact fun K hK hc hs ↦ exists_bound_of_isCountableIn_aleph1 hK hs hc

end TopologyByExample.Forcing.CanjarIteration
