/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.OrbitTower.Regular
import TopologyByExample.Forcing.FilledTowers.Schedule
import TopologyByExample.Forcing.MixedIteration.Order
import TopologyByExample.Forcing.FormulaMeta.Combinators

/-!
# Omitting the free set products

The other product stages suffice to determine the Q-set and the
cardinal characteristics. We may therefore put a trivial preorder
at the stages used to eliminate Souslin trees.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

universe u

namespace TopologyByExample.Forcing.OrbitTower

open TransitiveModel Orbit

variable {M : CTM.{u}} {p : Plan M} {D : MixedTower.Code.{u}} {B : Book M}
  {α : ZFSet.{u}}

local notation "W" => aleph1In M.carrier
local notation "κ" => aleph2In M.carrier

/-- Use the full relation instead of a free set product at stages of tag three. -/
structure Padded (p : Plan M) (D : MixedTower.Code.{u}) (B : Book M) : Prop where
  core : p.Core B
  tower : MixedTower.IsTower D B
  rest : ∀ α, ∀ hα : α ∈ κ, α ∉ D.T → α ≠ ∅ → apply p.k α ∉ zfNat 3 →
    ∀ K, IsGeneric (B.poset (B.index_lt hα)) K → B.rel hα K = ZFSet.prod W W

private theorem full_order (p : Plan M) (hα : α ∈ κ)
    (h : ∀ K, IsGeneric (B.poset (B.index_lt hα)) K → B.rel hα K = ZFSet.prod W W) :
    B.Good α ∧ (Action (B.poset (B.index_lt hα)) W p.A →
      Equivariant B p.π p.e p.C p.Y p.A hα) := by
  constructor
  · refine (B.good_iff hα).mpr fun K hk ↦ ?_
    rw [h _ hk, ← B.aleph1_stage _ hk]
    exact Book.isCccOrder_full
  intro a K hk g hg i hi j hj _
  rw [h _ (a.generic hg hk)]
  exact ZFSet.pair_mem_prod.mpr
    ⟨apply_mem_codomain (p.layout.func hg α) hi, apply_mem_codomain (p.layout.func hg α) hj⟩

theorem Setup.exists_padded (s : Setup p D) : ∃ B : Book M, Padded p D B := by
  let E := ZFSet.sep (fun α ↦ α = ∅ ∨ apply p.k α ∈ zfNat 3) κ
  have hk := p.lists.tag_mem
  have h₃ := zfNat_mem (M := M.carrier) 3
  have he : E ∈ M.carrier := sep_mem_of_definable (by zfdef) aleph2In_mem
  obtain ⟨L, hL, h⟩ := p.followable_rule
  have hr := Book.followable_order (empty_mem M.carrier)
    (fun _ _ _ _ _ _ _ _ ↦ True) FormulaMeta.u_true
  obtain ⟨B, ht, hb⟩ := MixedTower.exists_default_book s.ok (hL.on_stages hr he)
  have last (α) (hα : α ∈ κ) (hd : α ∉ D.T) (hn : α ≠ ∅) (hk : apply p.k α ∉ zfNat 3)
      (K) (hK : IsGeneric (B.poset (B.index_lt hα)) K) : B.rel hα K = ZFSet.prod W W := by
    have hx : α ∉ E := fun hh ↦ hk ((ZFSet.mem_sep.mp hh).2.resolve_left hn)
    refine ZFSet.ext fun y ↦ ⟨fun hy ↦ B.rel_subset hα K hy, fun hy ↦ ?_⟩
    obtain ⟨a, ha, b, hb', rfl⟩ := ZFSet.mem_prod.mp hy
    exact ((hb _ hα hd).choose_spec.2.2 hx K hK _ ha _ hb').mpr trivial
  have hsmall (α) (hα : α ∈ κ) (hx : α = ∅ ∨ apply p.k α ∈ zfNat 3) : α ∉ D.T :=
    s.ordinary hα (hx.imp_right fun h ↦ ZFSet.mem_insert_of_mem _ h)
  refine ⟨B, p.core_of_earlier B (n := zfNat 3) (fun _ hx ↦ hx) ?_ ?_ ?_, ht, last⟩
  · rw [s.stages]
    exact hsmall
  · intro α hα hx
    exact h B _ α hα ((hb _ hα (hsmall _ hα hx)).choose_spec.2.1 (ZFSet.mem_sep.mpr ⟨hα, hx⟩))
  intro α hα hn hk _
  by_cases hd : α ∈ D.T
  · exact s.tower ht hα hd
  exact full_order p hα (last _ hα hd hn hk)

end TopologyByExample.Forcing.OrbitTower
