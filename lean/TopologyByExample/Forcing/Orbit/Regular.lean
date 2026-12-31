/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Orbit.Transport

/-!
# Equivariance at every initial segment

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

universe u

namespace TopologyByExample.Forcing.Orbit

open TransitiveModel

variable {M : CTM.{u}} {B : Book M} {α β g h ξ : ZFSet.{u}} {G : Set ZFSet.{u}}

local notation "W" => aleph1In M.carrier
local notation "Γ" => finSubsetsIn M.carrier W
local notation "κ" => aleph2In M.carrier

namespace Plan

/-- The first three kinds of stages give the cardinal characteristics
and the moving Q-set, even with different free set stages. -/
structure Core (p : Plan M) (B : Book M) : Prop where
  first : First B p.R
  good : ∀ α ∈ κ, B.Good α
  action : ∀ {α}, ∀ hα : B.Index α, Action (B.poset hα) W p.A
  small : ∀ α, ∀ hα : α ∈ κ, apply p.k α ∈ zfNat 3 → p.At B hα

/-- The regular iteration also schedules all free set products. -/
structure Regular (p : Plan M) (B : Book M) : Prop extends p.Core B where
  rule : ∀ α, ∀ hα : α ∈ κ, apply p.k α ∈ zfNat 4 → p.At B hα

/-- The three ordinary kinds of stages suffice for the core conclusions. -/
theorem core_of_earlier (p : Plan M) (B : Book M) {n : ZFSet.{u}} (hs : zfNat 3 ⊆ n)
    (hy : ∀ α ∈ κ, (α = ∅ ∨ apply p.k α ∈ n) → α ∉ dom p.Y)
    (h : ∀ α, ∀ hα : α ∈ κ, (α = ∅ ∨ apply p.k α ∈ n) → p.At B hα)
    (h' : ∀ α, ∀ hα : α ∈ κ, α ≠ ∅ → apply p.k α ∉ n → (∀ β ∈ α, B.Good β) →
      B.Good α ∧ (Action (B.poset (B.index_lt hα)) W p.A →
        Equivariant B p.π p.e p.C p.Y p.A hα)) :
    p.Core B := by
  have h₀ : ∅ ∈ κ := isOrdinal_aleph2In.isTransitive _ aleph1In_mem_aleph2In
    (omega_subset_aleph1In ZFSet.omega_zero)
  have s := (h ∅ h₀ (.inl rfl)).first
  have both (α) (hα : α ∈ κ) : B.Good α ∧ Equivariant B p.π p.e p.C p.Y p.A hα := by
    induction α using ZFSet.inductionOn with
    | h α ih =>
      have ii (β) (hb : β ∈ α) := ih β hb (isOrdinal_aleph2In.isTransitive _ hα hb)
      have a := p.table.action p.layout (B.index_lt hα) (fun β hb _ ↦ (ii β hb).2)
      by_cases hc : α = ∅ ∨ apply p.k α ∈ n
      · exact ⟨(h _ hα hc).good, (h _ hα hc).equivariant s a (hy _ hα hc)⟩
      obtain ⟨hb, he⟩ := h' α hα (fun e ↦ hc (.inl e)) (fun b ↦ hc (.inr b))
        fun β hβ ↦ (ii β hβ).1
      exact ⟨hb, he a⟩
  exact ⟨s, fun α hα ↦ (both α hα).1, fun hα ↦ p.table.action p.layout hα
    (fun β _ hb ↦ (both β hb).2), fun α hα hk ↦ h α hα (.inr (hs hk))⟩

theorem regular_of_earlier (p : Plan M) (B : Book M)
    (hy : ∀ α ∈ κ, (α = ∅ ∨ apply p.k α ∈ zfNat 4) → α ∉ dom p.Y)
    (h : ∀ α, ∀ hα : α ∈ κ, (α = ∅ ∨ apply p.k α ∈ zfNat 4) → p.At B hα)
    (h' : ∀ α, ∀ hα : α ∈ κ, α ≠ ∅ → apply p.k α ∉ zfNat 4 → (∀ β ∈ α, B.Good β) →
      B.Good α ∧ (Action (B.poset (B.index_lt hα)) W p.A →
        Equivariant B p.π p.e p.C p.Y p.A hα)) :
    p.Regular B :=
  ⟨p.core_of_earlier B (n := zfNat 4) (fun _ hk ↦ ZFSet.mem_insert_of_mem _ hk) hy h h',
    fun α hα hk ↦ h α hα (.inr hk)⟩

theorem regular_of (p : Plan M) (B : Book M)
    (hy : ∀ α ∈ κ, (α = ∅ ∨ apply p.k α ∈ zfNat 4) → α ∉ dom p.Y)
    (h : ∀ α, ∀ hα : α ∈ κ, (α = ∅ ∨ apply p.k α ∈ zfNat 4) → p.At B hα)
    (h' : ∀ α, ∀ hα : α ∈ κ, α ≠ ∅ → apply p.k α ∉ zfNat 4 →
      B.Good α ∧ (Action (B.poset (B.index_lt hα)) W p.A →
        Equivariant B p.π p.e p.C p.Y p.A hα)) :
    p.Regular B :=
  p.regular_of_earlier B hy h (fun α hα hn hk _ ↦ h' α hα hn hk)

theorem Follows.regular {p : Plan M} (s : p.Follows B) (hy : p.Y = ∅) :
    p.Regular B := by
  refine p.regular_of B (fun α _ _ ↦ plain hy α) (fun α hα _ ↦ s α hα) fun α hα _ _ ↦ ?_
  have h₀ : ∅ ∈ κ := isOrdinal_aleph2In.isTransitive _ aleph1In_mem_aleph2In
    (omega_subset_aleph1In ZFSet.omega_zero)
  exact ⟨(s α hα).good, fun a ↦ (s α hα).equivariant (s ∅ h₀).first a (plain hy α)⟩

theorem exists_regular (p : Plan M) (hy : p.Y = ∅) : ∃ B : Book M, p.Regular B := by
  obtain ⟨B, hb⟩ := p.exists_book
  exact ⟨B, hb.regular hy⟩

end Plan

end TopologyByExample.Forcing.Orbit
