/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.VariableLadders.Tickets
public import TopologyByExample.Forcing.VariableLadders.Zero

/-!
# Answers furnished by a projected test

A positive answer supplies an extension in the model and controls
the new strip in the successor case. A negative answer rules out
every compatible request at the height after the history has been
covered.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.VariableLadders

open TransitiveModel LadderPoset

open PPointLimit

variable {M : CTM.{u}} {D : Edges.{u}}
variable {B a b r w T s x i j m t u z K θ q p n : ZFSet.{u}}

theorem ordinal_lower {x y z : ZFSet.{u}} (hx : ZFSet.IsOrdinal x) (hy : ZFSet.IsOrdinal y)
    (hz : ZFSet.IsOrdinal z) (h : x ⊆ y) (h' : y ∈ z) : x ∈ z := by
  rcases hx.mem_trichotomous hy with hxy | rfl | hyx
  · exact hz.subset_of_mem h' hxy
  · exact h'
  exact (ZFSet.mem_irrefl _ (h hyx)).elim

namespace Run

variable (h : Run M D B)

/-- A fixed response at level b, with the part before a lying in q. -/
def Won (K a b q r w T i s u : ZFSet.{u}) : Prop :=
  let e := Model.height M.carrier K
  u ∈ K ∧ u ∈ h.order.P ∧ u ⊆ entries M.carrier b ∧ r ⊆ u ∧ part M.carrier u a ⊆ q ∧
    h.Grants K b u T i s ∧
    (b = insert a a → ∃ m ∈ D.tip e (insert i i), Extra M.carrier B a r w s (D.tip e i) m u)

/-- A task has been settled if all later conditions extending both q and u
on this level retain an answer. -/
def Settled (K b q u T n : ZFSet.{u}) : Prop :=
  let e := Model.height M.carrier K
  ∃ i ∈ ZFSet.omega, n ∈ i ∧ ∃ s ∈ beginnings M.carrier e,
    ImageOf (fun j ↦ ZFSet.pair (D.tip e j) (D.cut e j)) i s ∧
      ∀ p ∈ h.order.P, p ⊆ entries M.carrier b → q ⊆ p → u ⊆ p →
        h.Refuses K b p T s ∨ h.Grants K b p T i s

variable {h}

theorem Won.settled (hh : h.Won K a b q r w T i s u) (hs : s ∈ beginnings M.carrier
    (Model.height M.carrier K)) (hi : i ∈ ZFSet.omega) (hn : n ∈ i)
    (he : s = D.past (Model.height M.carrier K) i) (hk : Model.height M.carrier K ∈ D.E) :
    h.Settled K b q u T n := by
  subst s
  exact ⟨i, hi, hn, _, hs, h.valid.past_image hk hi,
    fun _ _ _ _ hp ↦ .inr (hh.2.2.2.2.2.1.mono hp)⟩

theorem Settled.more (hh : h.Settled K b q u T n) (hr : u ⊆ r) : h.Settled K b q r T n := by
  obtain ⟨i, hi, hn, s, hs, he, ht⟩ := hh
  exact ⟨i, hi, hn, s, hs, he, fun _ hp hb hq hsub ↦
    ht _ hp hb hq fun _ hx ↦ hsub (hr hx)⟩

theorem Settled.answer (hh : h.Settled K b q u T n) (hp : p ∈ h.order.P)
    (hb : p ⊆ entries M.carrier b) (hq : q ⊆ p) (hu : u ⊆ p) :
    ∃ i ∈ ZFSet.omega, n ∈ i ∧ ∃ s ∈ beginnings M.carrier (Model.height M.carrier K),
      ImageOf (fun j ↦ ZFSet.pair (D.tip (Model.height M.carrier K) j)
        (D.cut (Model.height M.carrier K) j)) i s ∧
        (h.Refuses K b p T s ∨ h.Grants K b p T i s) := by
  obtain ⟨i, hi, hn, s, hs, he, ht⟩ := hh
  exact ⟨i, hi, hn, s, hs, he, ht _ hp hb hq hu⟩

theorem Grants.win (hg : h.Grants K a q (h.projected a b r w T) i s)
    (hK : Model M.carrier θ K) (hs : h.slips a b r w T ∈ K)
    (he : Model.height M.carrier K ∈ D.E) (hi : i ∈ ZFSet.omega) (hsK : s ∈ K) :
    ∃ u, h.Won K a b q r w T i s u := by
  obtain ⟨m, hm, z, -, hzK, ht, -, hz⟩ := hg
  have hx := h.valid.tip_lt he hi
  have hy := h.valid.tip_lt he (next_nat hi)
  have hω := isOrdinal_aleph1In.mem hK.height_mem
  have hc := hK.countable_subset (hK.omega_mem hsK) isCountableIn_omega (h.valid.cut_nat he hi)
  have hk := hK.pair (hK.pair hsK (hK.pair (hK.pair (ZFSet.mem_inter.mp hx).1 hc)
    (ZFSet.mem_inter.mp (hω.subset_of_mem hy hm)).1)) hzK
  obtain ⟨t, htK, u, huK, rfl, hT, hu, hb, hr, ht', ⟨l, hl, hlm, hw⟩, hmore⟩ :=
    receipt_witness hK hs hk ht
  have hl' := ordinal_lower (isOrdinal_aleph1In.mem hl) ((hω.mem hy).mem hm) (hω.mem hy) hlm hm
  exact ⟨u, huK, hu, hb, hr, hz,
    ⟨l, hl', t, hT, htK, hw, fun _ hx ↦ hb (ht' hx), ht'⟩, fun h ↦ ⟨m, hm, hmore h⟩⟩

end Run

end TopologyByExample.Forcing.VariableLadders
