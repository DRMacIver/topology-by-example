/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.NoNewReals.Complete
public import TopologyByExample.Forcing.NoNewReals.Filter

/-!
# A common set of names for a successor step

Fix a generic filter on a countable submodel at the preceding stage. In one
realisation choose names whose values meet the dense sets in that submodel.
Require a lower bound for their values in every suitable realisation. No name
for the choice of a bound is needed, and the choices in different realisations
may be unrelated. The comparison of conditions must be a bounded test, so
that the order between names in the submodel transfers.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.NoNewReals

open TransitiveModel CSIter PPointLimit TreePoset

variable {M : CTM.{u}} {κ : ZFSet.{u}} {S : CSIterSpec M κ}
  {o c : ZFSet.{u}}

/-- In one suitable extension choose names meeting dense sets. The same names
must have a common lower bound in every suitable extension. -/
@[expose] def CommonNames (P : ForcingPoset M.carrier)
    (Q : ∀ G (hG : IsGeneric P G), ForcingPoset (M.extend P hG).carrier)
    (L : ZFSet.{u} → ZFSet.{u} → Prop) : Prop :=
  ∀ {C θ θ' K N g G₀ σ}, NoNew P → IsName P.P C → (∀ G hG, val G C = (Q G hG).P) →
    Base P C θ K → Base P C θ' N → K ∈ N →
    powersetIn M.carrier (ZFSet.prod K (finSubsetsIn M.carrier
      (ZFSet.prod K (binPairs M.carrier)))) ∈ N → MeetsDense P K g →
    ∀ h₀ : Suits P K N g G₀, σ ∈ names P K → val G₀ σ ∈ (Q G₀ h₀.generic).P →
      ∃ W ∈ M.carrier, W ⊆ names P K ∧ σ ∈ W ∧
        (∀ x ∈ W, val G₀ x ∈ (Q G₀ h₀.generic).P) ∧
        (∀ D ∈ genericSubmodel P K G₀, D ⊆ (Q G₀ h₀.generic).P →
          (Q G₀ h₀.generic).IsDense D → ∃ x ∈ W, val G₀ x ∈ D) ∧
        ∀ G (hG : Suits P K N g G), ∃ ρ ∈ (Q G hG.generic).P, ∀ x ∈ W, L ρ (val G x)

/-- A stage whose order has an absolute comparison and common names. -/
structure UniformStage (S : CSIterSpec M κ) (o c : ZFSet.{u})
    (L : ZFSet.{u} → ZFSet.{u} → Prop) : Prop where
  top : TopName S o
  proper : CSIterAllProper M S
  test : ∀ i j, PureDelta0 fun ρ : ℕ → ZFSet.{u} ↦ L (ρ i) (ρ j)
  trans : ∀ {p q r}, L p q → L q r → L p r
  le : ∀ (hc : c ∈ κ) G (hG : IsGeneric (before S hc) G) p q,
    let Q := (csIterStageQ M S hc).eval hG
    Q.Le p q ↔ p ∈ Q.P ∧ q ∈ Q.P ∧ L p q
  common : ∀ hc : c ∈ κ, CommonNames (before S hc) (fun _ hG ↦
    (csIterStageQ M S hc).eval hG) L

/-- For the ordinary tree order use the common names obtained by branch reservation. -/
theorem TreeStage.uniform (hS : TreeStage S o c) : UniformStage S o c CondLe where
  top := hS.top
  proper := hS.proper
  test := pureDelta0_condLe
  trans := fun h h' ↦ h.trans h'
  le := by
    intro hc G hG p q
    simp only [hS.eval hc G hG]
    exact le_iff
  common := by
    intro hc C θ θ' K N g G₀ σ hn hcN hv hk hN hi ht hm h₀ hσ hx
    simp only [hS.eval hc] at hv hx ⊢
    have h : Setting (before S hc) C := ⟨hcN, hv, fun _ hG ↦
      aleph1_stage hS.proper (ZFSet.mem_insert_of_mem _ hc) hG, hn⟩
    exact exists_common h hk hN hi ht hm h₀ hσ hx

end TopologyByExample.Forcing.NoNewReals
