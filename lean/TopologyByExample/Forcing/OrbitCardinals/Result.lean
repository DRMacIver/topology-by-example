/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.OrbitCardinals.Cofinal
public import TopologyByExample.Forcing.OrbitCardinals.Projection
public import TopologyByExample.Forcing.OrbitList.Schedule
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Large cardinal characteristics in the orbit iteration

Projection to the empty set of flips suffices at every stage tagged for
Hechler or Laver–Prikry forcing. The other stages may be arbitrary ccc orders.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.OrbitCardinals

open TransitiveModel

/-- The order is an orbit product whose distinguished factor has the given kind. -/
@[expose] def HasFactor (V : Set ZFSet.{u}) [TransitiveModel V] (R j e : ZFSet.{u}) : Prop :=
  ∃ A, R = OrbitProduct.order (aleph1In V) (finSubsetsIn V (aleph1In V)) e A ∧
    (∀ d ∈ finSubsetsIn V (aleph1In V), Hechler.IsPre (aleph1In V) (apply A d)) ∧
    ∃ x, OrbitChoice.Kind V j x (apply A ∅)

variable {M : CTM.{u}} {B : Book M} {F U k c e : ZFSet.{u}} {G : Set ZFSet.{u}}

local notation "κ" => aleph2In M.carrier

/-- The first two tags raise all three cardinal characteristics. -/
theorem cardinals (h : OrbitList.Lists M F U k c) (he : OrbitProduct.Codes M.carrier e)
    (hgood : ∀ α ∈ κ, B.Good α)
    (hf : ∀ α, ∀ hα : α ∈ κ, α ≠ ∅ → (apply k α = ∅ ∨ apply k α = zfNat 1) →
      ∀ H, ∀ hh : IsGeneric (B.poset (B.index_lt hα)) H,
        HasFactor (M.extend _ hh).carrier (B.rel hα H) (apply k α) e)
    (hg : IsGeneric (B.poset B.index_top) G) :
    ¬ BoundingNumberEqAleph1In (M.extend _ hg).carrier ∧
    ¬ MeagreCoveringEqAleph1In (M.extend _ hg).carrier ∧
    ¬ SplittingNumberEqAleph1In (M.extend _ hg).carrier := by
  have hc {j : ZFSet.{u}} (hj : j = ∅ ∨ j = zfNat 1)
      (hl : ∀ β ∈ κ, ∃ α ∈ κ, β ∈ α ∧ apply k α = j) : CofinalKind hg j := by
    intro β hb
    obtain ⟨α, ha, hba, ht⟩ := hl β hb
    have hi := B.index_lt ha
    have hk := Book.res_generic B.index_top hi (B.index_subset hi) hg
    have hn : α ≠ ∅ := fun h ↦ ZFSet.notMem_empty _ (h ▸ hba)
    obtain ⟨A, hr, hp, x, hx⟩ := hf α ha hn (ht.symm ▸ hj) _ hk
    exact ⟨α, ha, hba, hk, x, _, ht ▸ hx, first_generic he hg ha (hgood α ha) hk hr hp⟩
  obtain ⟨hb, hm⟩ := (hc (.inl rfl) fun _ ↦ h.hechler).hechler
  exact ⟨hb, hm, (hc (.inr rfl) fun _ ↦ h.prikry).prikry⟩

assert_standard_axioms cardinals

end TopologyByExample.Forcing.OrbitCardinals
