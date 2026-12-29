/-
Copyright (c) 2026 Deklan Webster, David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster, David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.EscapeCones.Extension
public import TopologyByExample.OpenProblems.Resolved.SequentialOrders
import TopologyByExample.OpenProblems.Resolved.ConeTree
import TopologyByExample.OpenProblems.Resolved.ConeSpace

/-!
# Scattered compacta of prescribed sequential order under stationary escape

Starting with a countable well-founded tree, use the list construction
for successor orders. For a limit take the one-point compactification of
a sum, as in the CH construction. Finally compare the two definitions of
countable sequential order used by the catalogue.

The passage from cone systems to spaces of successor order, and the division into successor and
limit orders, are adapted from Deklan Webster's proof under CH in `SequentialOrders`.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

open Set Order Filter Function

namespace TopologyByExample.OpenProblems.Resolved.EscapeCones

open ConeSystem ConeSystem.Recursion
open LabelledLadders
open scoped Cardinal

open Opit2Ch01To17 SequentialOrders

private theorem successor (esc : StationaryEscape) {β : Ordinal.{0}}
    (hβ : β < Ordinal.omega 1) : Realizes (β + 1) := by
  obtain ⟨T, _, B, ρ, t, hB, ht, htop⟩ := Tree.exists_cones hβ
  have hlt := (Cardinal.isSuccLimit_omega 1).succ_lt hβ
  obtain ⟨R, r, hR, hr, htop', hhit⟩ := extend esc hB htop (ht.trans_lt hlt)
  have he := hr.trans ht
  have horder : HasExactSeqOrder (Sp R) (β + 1) :=
    he ▸ Sp.hasExactSeqOrder hR hhit htop' (he.trans_lt hlt)
  exact ⟨Sp R, inferInstance, Sp.compactSpace hR, Sp.t2Space hR, Sp.scatteredSpace hR,
    sequentialSpace_of_forall horder.1, horder⟩

/-- The same hypothesis suffices for every sequential order through ω₁. -/
public theorem realizes (esc : StationaryEscape) {α : Ordinal.{0}}
    (hα : α ≤ Ordinal.omega 1) : Realizes α := by
  by_cases hlim : ∀ β < α, β + 1 < α
  · by_cases h0 : α = 0
    · exact h0 ▸ realizes_zero
    · exact realizes_limit h0 hlim fun β hβ ↦ successor esc (hβ.trans_le hα)
  · push Not at hlim
    obtain ⟨β, hβ, hle⟩ := hlim
    obtain rfl : α = β + 1 := le_antisymm hle (Order.succ_le_of_lt hβ)
    exact successor esc (hβ.trans_le hα)

/-- Countable well-ordered schedules would bound the sequential order by a
countable ordinal. -/
public theorem uncountable {X : Type} [TopologicalSpace X]
    (h : HasExactSeqOrder X (Ordinal.omega 1)) :
    ¬ CompactaAndHomogeneity.HasCountableSequentialOrder X := by
  rintro ⟨ι, _, _, hc, hι⟩
  let r : ι → ι → Prop := (· < ·)
  have hr : Ordinal.type r < Ordinal.omega 1 := by
    rw [Cardinal.lt_omega_iff_card_lt, Ordinal.card_type, Cardinal.lt_aleph_one_iff]
    exact Cardinal.mk_le_aleph0
  obtain ⟨A, x, hx, hn⟩ := h.2 _ hr
  obtain ⟨G, hg, hsub⟩ := hι A
  obtain ⟨i, hi⟩ := mem_iUnion.mp (hsub hx)
  apply hn
  intro F hf hstep hlim
  suffices ∀ j, G j ⊆ F (Ordinal.typein r j + 1) from
    seqClosure_mono hstep hlim (Order.succ_le_of_lt (Ordinal.typein_lt_type r i)) (this i hi)
  intro j
  induction j using WellFoundedLT.induction with
  | _ j ih =>
    intro y hy
    rcases hg j hy with hy | ⟨s, hs, ht⟩
    · exact seqClosure_mono hstep hlim bot_le (hf hy)
    refine hstep _ ⟨s, fun n ↦ ?_, ht⟩
    obtain ⟨k, hk, hk'⟩ := mem_iUnion₂.mp (hs n)
    exact seqClosure_mono hstep hlim
      (Order.succ_le_of_lt ((Ordinal.typein_lt_typein r).mpr hk)) (ih k hk hk')

end TopologyByExample.OpenProblems.Resolved.EscapeCones
