/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Tracked.Offers

/-!
# Simultaneous accessibility in the point order

Fix a level that all new points of the second coordinate must satisfy.
The relation of pairs at which decisions are accessible is closed. The
kernel lemma makes it cofinal in the paired levels, so the joint hypothesis
makes it contain a whole level.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.Tracked

open TransitiveModel FarRelationRows CompactPoints CompactPoints.Cells SubOstaszewski

variable {V : Set ZFSet.{u}} [TransitiveModel V] {T : Space.{u}} {R k I : ZFSet.{u}}
  {D q p s b a δ ξ η α β U W x : ZFSet.{u}}

/-- A decision is possible subject to a given level restriction and to
arbitrary neighbourhood restrictions at both points. -/
def Accessible (T : Space.{u}) (S : PointSetting V R k I) (D q a x ξ : ZFSet.{u}) : Prop :=
  ∀ U ∈ T.B, x ∈ U → ∀ W ∈ realsIn V, Inside V R k ξ W →
    ∃ y ∈ T.X, y ∈ U ∧ Offers S D q a a W y

theorem def_accessible (hT : T.Good V) (S : PointSetting V R k I)
    (hD : D ∈ V) (hq : q ∈ V) : Definable3 V (Accessible T S D q) := by
  have hX := hT.x_mem
  have hB := hT.b_mem
  have hr := realsIn_mem (V := V)
  have hP := S.poset.P_mem
  have hL := definable_le S.poset
  have hq' := sup_mem hq
  have hI := S.seq_mem
  have hk := S.filt_mem
  unfold Accessible Offers At In
  zfdef [S.definable_inside, hL, definable_sup]
  exact fun _ ↦ sup_mem

variable (S : Prepared V R k I) (hT : T.Good V) (hC : T.Close V) (hp : p ∈ T.R)
  (hD : IsFamily S.setting.poset T.X D) (hq : q ∈ S.setting.poset.P)
  (hl : T.Reaches S.setting.poset p D q)

include S hT hC hp hD hq hl

/-- Each fixed level restriction allows arbitrary neighbourhood restrictions
throughout some sufficiently late paired level. -/
theorem eventually_accessible (hJ : Joint V T R k I) (ha : a ∈ aleph1In V) :
    ∃ b ∈ aleph1In V, ∀ x ∈ T.X, ∀ ξ ∈ aleph1In V, T.At p b x → At I ξ b →
      Accessible T S.setting D q a x ξ := by
  have haV := trans aleph1In_mem ha
  let E := ZFSet.pairSep (Accessible T S.setting D q a) T.X (aleph1In V)
  have hdef := def_accessible hT S.setting hD.mem (trans S.setting.poset.P_mem hq)
  have hE : E ∈ V := pairSep_mem (by zfdef [hdef]) hT.x_mem aleph1In_mem
  have hs : E ⊆ ZFSet.prod T.X (aleph1In V) := by
    intro z hz
    obtain ⟨x, hx, ξ, hξ, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
    exact ZFSet.pair_mem_prod.mpr ⟨hx, hξ⟩
  have hreach (b) (hb : b ∈ aleph1In V) : ∃ x ∈ T.X, ∃ ξ ∈ aleph1In V,
      T.At p b x ∧ At I ξ b ∧ ZFSet.pair x ξ ∈ E := by
    obtain ⟨d, hd, h0, hbd, hv⟩ := Offers.at_height S hT hp hD hq hl ha hb
    obtain ⟨ξ, hξ, he, x, hx, hker⟩ := hv.terminal S hT hC hd h0
    have hhit := (mem_kernel.mp hker).2 _ h0
    have hxb : T.At p b x := by
      by_contra hn
      obtain ⟨U, hU, hxU, hmiss⟩ := hT.at_closed p hp b hb x hx hn
      obtain ⟨y, -, hyU, hyb, -⟩ := hhit _ omega_reals (inside_omega S.setting hξ) U hU hxU
      exact hmiss y hyU hyb
    refine ⟨x, hx, ξ, hξ, hxb, he _ hbd, pair_mem_pairSep.mpr
      ⟨hx, hξ, fun U hU hxU W hW hi ↦ ?_⟩⟩
    obtain ⟨y, hy, hyU, -, s, hs, hsq, hsy, hnew⟩ := hhit W hW hi U hU hxU
    exact ⟨y, hy, hyU, s, hs, hsq, hsy, fun η hη hn ↦
      ⟨(hnew η hη hn).1, (hnew η hη hn).1, (hnew η hη hn).2.2⟩⟩
  obtain ⟨b, hb, hh⟩ := hJ p hp E hE hs hreach
  refine ⟨b, hb, fun x hx ξ hξ hxb hξb U hU hxU W hW hi ↦ ?_⟩
  obtain ⟨O, hO, ho, hsh⟩ := shrink_inside S.setting hW hi
  obtain ⟨y, -, η, -, hyU, hηO, hyη⟩ := hh x hx ξ hξ hxb hξb U hU hxU O hO ho
  exact (pair_mem_pairSep.mp hyη).2.2 U hU hyU W hW (hsh η hηO)

end TopologyByExample.Forcing.Tracked
