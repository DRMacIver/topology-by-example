/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Tracked.Table
public import TopologyByExample.Forcing.RestrictedMartin.ClosedChain
import TopologyByExample.Forcing.Combinatorics.Club
import TopologyByExample.Forcing.Model.ChoiceRecursion
import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# Closure at the remainder after countably closed forcing

Choose a decreasing sequence of conditions, deciding at every countable
height a point in the corresponding fibre. A countable subset of the
decided points witnesses closure in the ground model. A sufficiently late
condition already decides all those points.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.Tracked

open TransitiveModel SubOstaszewski

variable {V : Set ZFSet.{u}} [TransitiveModel V] {T : Space.{u}} {Q : ForcingPoset V}
  {p q D : ZFSet.{u}}

/-- A late member of the decreasing sequence settles the table. -/
theorem settles_of_closed (h : T.Internal V) (hc : T.Close V) (hQ : IsCountablyClosedIn V Q)
    (hp : p ∈ T.R) (hD : IsFamily Q T.X D) (hq : q ∈ Q.P) (hr : T.Reaches Q p D q) :
    ∃ r, Q.Le r q ∧ T.Settles Q p D r := by
  have hX := h.x_mem
  have ht := h.tails_mem
  have hpV := trans h.r_mem hp
  have hDm := hD.mem
  have hqV := trans Q.P_mem hq
  have hω := aleph1In_mem (M := V)
  have hle := definable_le Q
  let Step (a f r : ZFSet.{u}) :=
    Q.Le r q ∧ (∀ b ∈ a, Q.Le r (apply f b)) ∧
      ∃ x ∈ T.X, T.At p a x ∧ ZFSet.pair r x ∈ D
  have hStep : Definable3 V Step := by unfold Step Space.At; zfdef [hle]
  obtain ⟨f, hf, hfs⟩ := exists_ord_seq_of_step hω isOrdinal_aleph1In Q.P_mem hq hStep
    fun a ha g hg hgf hgs ↦ by
      obtain ⟨s, hs, hsg⟩ := hQ.exists_lower_bound ha hg hgf hq (fun b hb ↦ (hgs b hb).1)
        fun b hb c hcb ↦ by
          have hca := (isOrdinal_aleph1In.mem ha).isTransitive _ hb hcb
          have he := apply_restrict (isFunction_of_isFunc hgf)
            ((dom_eq_of_isFunc hgf).symm ▸ hca) hcb
          exact he ▸ (hgs b hb).2.1 c hcb
      obtain ⟨r, hr', hrs, hw⟩ := hr _ hs.mem_left hs a ha
      exact ⟨r, hr', hrs.trans hs, fun b hb ↦ hrs.trans (hsg b hb), hw⟩
  obtain ⟨hfV, hff⟩ := (mem_funsIn hω Q.P_mem).mp hf
  let R (x a : ZFSet.{u}) := ZFSet.pair (apply f a) x ∈ D
  have hR : Definable2 V R := by unfold R; zfdef
  let E := ZFSet.sep (fun x ↦ ∃ a ∈ aleph1In V, R x a) T.X
  have hE : E ∈ V := sep_mem_of_definable (by zfdef [hR]) hX
  obtain ⟨C, hC, hCE, hCc, hCp⟩ := hc E hE ZFSet.sep_subset p hp fun a ha ↦ by
    obtain ⟨x, hx, hax, hdx⟩ := (hfs a ha).2.2
    exact ⟨x, ZFSet.mem_sep.mpr ⟨hx, a, ha, hdx⟩, hax⟩
  obtain ⟨a, ha, haC⟩ := exists_countable_bound hC hCc hR fun _ hx ↦
    (ZFSet.mem_sep.mp (hCE hx)).2
  refine ⟨_, (hfs a ha).1, C, hC, hCE.trans ZFSet.sep_subset, hCc, fun b hb hpb r hr' hra ↦ ?_⟩
  obtain ⟨x, hx, hxb⟩ := hCp b hb hpb
  obtain ⟨c, hc', hcx⟩ := haC x hx
  have hca := isOrdinal_aleph1In.isTransitive _ ha hc'
  have he := apply_restrict (isFunction_of_isFunc hff) ((dom_eq_of_isFunc hff).symm ▸ hca) hc'
  have hfc : Q.Le (apply f a) (apply f c) := he ▸ (hfs a ha).2.1 c hc'
  exact ⟨r, hr', .refl hr', x, hx, hxb, hD.down hcx (hra.trans hfc)⟩

/-- Countably closed forcing preserves the countable closure witnesses. -/
theorem close_of_closed {M : CTM.{u}} {Q : ForcingPoset M.carrier} {G : Set ZFSet.{u}}
    (h : T.Good M.carrier) (hc : T.Close M.carrier) (hQ : IsCountablyClosedIn M.carrier Q)
    (hG : IsGeneric Q G) : T.Close (M.extend _ hG).carrier :=
  Space.close_extend h.toInternal hG (countablyClosed_aleph1In_eq M _ hQ hG)
    fun _ hp _ hD _ hq ↦ settles_of_closed h.toInternal hc hQ hp hD hq

end TopologyByExample.Forcing.Tracked
