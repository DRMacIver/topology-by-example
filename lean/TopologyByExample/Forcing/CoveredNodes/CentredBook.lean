/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CoveredNodes.Nodes
public import TopologyByExample.Forcing.CoveredNodes.StageBook

/-!
# Listed iterations which keep the nodes of a compact L-space

Let `S` be a set of nodes in the ground model. We construct finite support iterations of length `ω₂`
which use companions of listed relations, such that all stages have the property of centred families
in extensions which keep the nodes. Then the principle of finite covers holds in the final model.
Two facts about the iterands are hypotheses: the property passes to limit stages, and each listed
relation has a companion which continues the iteration.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.PnRows

open TransitiveModel Runs SubOstaszewski
open TopologyByExample.Forcing.CompactLSpaces

variable {M : CTM.{u}} {S : ZFSet.{u}}

/-- A poset in which all conditions are equivalent has the property of centred families. -/
theorem HasCentred.of_trivial (hS : IsGroundNodes M.carrier S) {P : ForcingPoset M.carrier}
    {p : ZFSet.{u}} (hp : p ∈ P.P) (h : ∀ q ∈ P.P, P.Le p q) :
    HasCentred M (NodeClass M S) P := by
  intro f _ hf I hI hIO hIu
  obtain ⟨N, hN, he⟩ := NodeClass.exists_self hS
  refine ⟨N, hN, I, he ▸ hI, fun _ hi ↦ hi, ?_, fun F hF ↦ ⟨p, hp, fun i hi ↦
    h _ (apply_mem_codomain hf (hIO (hF i hi)))⟩⟩
  unfold IsCofinalAleph1In at hIu ⊢
  simpa only [he] using hIu

/-- The initial stage of a finite support iteration is trivial. -/
theorem HasCentred.initial {U : ZFSet.{u}} (hU : IsGroundNodes M.carrier U)
    (B : Book M) (h0 : B.Index ∅) :
    HasCentred M (NodeClass M U) (B.poset h0) := by
  refine HasCentred.of_trivial hU (B.poset h0).one_mem_P fun q hq ↦ ?_
  have he : q = (B.poset h0).one := (ZFSet.eq_empty _).mpr fun z hz ↦ by
    obtain ⟨β, hβ, -⟩ := ZFSet.mem_prod.mp (((mem_fsDomain (empty_mem M.carrier)).mp hq).2.1 hz)
    exact ZFSet.notMem_empty _ hβ
  exact Eq.subst (motive := fun x ↦ (B.poset h0).Le x q) he ((B.poset h0).le_refl q hq)

/-- **Listed iterations which keep the nodes.** Suppose that the property of centred families passes
to limit stages, and that each iteration whose first stages have it can be continued by a companion
of a given listed relation such that the next stage has it. Then there is an iteration as in
`Book.exists_companions` all of whose stages have the property. -/
theorem exists_centred_companions (hS : IsGroundNodes M.carrier S) (hGCH : GCHIn M.carrier)
    {Θ : Set ZFSet.{u} → (ℕ → ZFSet.{u}) → Prop} (hΘ : PureFormula Θ) {c : ZFSet.{u}}
    (hc : c ∈ M.carrier)
    (hlim : ∀ (B : Book M) (α : ZFSet.{u}) (hα : B.Index α), α ≠ ∅ →
      (∀ β ∈ aleph2In M.carrier, α ≠ insert β β) →
        (∀ β, ∀ hβ : β ∈ α, HasCentred M (NodeClass M S) (B.poset (B.index_of_mem hα hβ))) →
          HasCentred M (NodeClass M S) (B.poset hα))
    (hex : ∀ (B : Book M) (α : ZFSet.{u}) (hα : α ∈ aleph2In M.carrier),
      (∀ β, ∀ hβ : β ∈ insert α α,
        HasCentred M (NodeClass M S) (B.poset (B.index_of_mem (B.index_succ hα) hβ))) →
        ∀ F₀ ∈ fsNicePreorders M.carrier, ∃ B' : Book M,
          (∀ β ∈ α, apply B'.f β = apply B.f β) ∧
          (∀ K, ∀ hK : IsGeneric (B'.poset (B'.index_lt hα)) K, Θ (M.extend _ hK).carrier
            (Avoid.env (B'.rel hα K) (B'.listed (B'.index_lt hα) F₀ K) (aleph1In M.carrier) c)) ∧
          HasCentred M (NodeClass M S) (B'.poset (B'.index_succ hα))) :
    ∃ B : Book M,
      (∀ α, ∀ hα : B.Index α, HasCentred M (NodeClass M S) (B.poset hα)) ∧
      (∀ α, ∀ hα : α ∈ aleph2In M.carrier, ∃ F ∈ fsNicePreorders M.carrier, ∀ K,
        ∀ hK : IsGeneric (B.poset (B.index_lt hα)) K, Θ (M.extend _ hK).carrier
          (Avoid.env (B.rel hα K) (B.listed (B.index_lt hα) F K) (aleph1In M.carrier) c)) ∧
      ∀ F ∈ fsNicePreorders M.carrier, ∀ γ ∈ aleph2In M.carrier, ∃ α,
        ∃ hα : α ∈ aleph2In M.carrier, γ ∈ α ∧ ∀ K,
          ∀ hK : IsGeneric (B.poset (B.index_lt hα)) K, Θ (M.extend _ hK).carrier
            (Avoid.env (B.rel hα K) (B.listed (B.index_lt hα) F K) (aleph1In M.carrier) c) := by
  obtain ⟨Ch, hCh, h⟩ := exists_definable_nodes hS
  have h (B : Book M) {α : ZFSet.{u}} (hα : B.Index α) :
      Ch (fsDomain M.carrier α) (fsIterLe M.carrier B.f α) ↔
        HasCentred M (NodeClass M S) (B.poset hα) := h (B.poset hα)
  obtain ⟨B, hB, h'⟩ := Book.exists_companions_of_invariant M hGCH hΘ hc hCh
    (fun B α hα hs hb ↦ (h B hα).mpr <| by
      by_cases h0 : α = ∅
      · subst h0
        exact HasCentred.initial hS B hα
      · exact hlim B α hα h0 hs fun β hβ ↦ (h B _).mp (hb β hβ))
    fun B α hα hb F₀ hF₀ ↦ by
      obtain ⟨B', h1, h2, h3⟩ := hex B α hα (fun β hβ ↦ (h B _).mp (hb β hβ)) F₀ hF₀
      exact ⟨B', h1, h2, (h B' _).mpr h3⟩
  exact ⟨B, fun α hα ↦ (h B hα).mp (hB α hα), h'⟩

/-- If a stage of an iteration has the property of centred families in extensions which keep the
nodes, then the principle of finite covers holds in its extensions. -/
theorem _root_.TopologyByExample.Forcing.Book.coveredNodesIn (B : Book M) {α : ZFSet.{u}}
    (hα : B.Index α) (h : HasCentred M (NodeClass M S) (B.poset hα))
    (hS : IsGroundNodes M.carrier S) {G : Set ZFSet.{u}} (hG : IsGeneric (B.poset hα) G) :
    CoveredNodesIn (M.extend _ hG).carrier :=
  h.coveredNodesIn_of_nodes hS hG
    (ccc_aleph1In_eq M _ (fsIter_hasCCC M B.mem B.func _ hα) hG)

assert_standard_axioms exists_centred_companions
assert_standard_axioms Book.coveredNodesIn

end TopologyByExample.Forcing.PnRows
