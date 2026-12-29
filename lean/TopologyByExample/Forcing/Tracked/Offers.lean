/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Tracked.Terminal
public import TopologyByExample.Forcing.Tracked.Table
public import TopologyByExample.Forcing.CompactPoints.Proper

/-!
# Decisions near the initial levels of the point order

Raise the height of a condition before asking for a decision in a
specified fibre of the terminal space. The countable family lemma for
the point order then lets us require all new points to lie in any prescribed
neighbourhood at a sufficiently late point.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.Tracked

open TransitiveModel FarRelationRows CompactPoints CompactPoints.Cells SubOstaszewski

variable {V : Set ZFSet.{u}} [TransitiveModel V] {T : Space.{u}} {R k I : ZFSet.{u}}
  {D q p s b a δ ξ η α β U W x : ZFSet.{u}}

/-- There is a decision of value `x` adding only points of both specified
levels and of the specified neighbourhood in the point order. -/
def Offers (S : PointSetting V R k I) (D q a α W x : ZFSet.{u}) : Prop :=
  ∃ s ∈ S.poset.P, S.poset.Le s q ∧ ZFSet.pair s x ∈ D ∧
    ∀ η ∈ sup s, η ∉ sup q → At I η a ∧ At I η α ∧ In k η W

theorem def_offers (S : PointSetting V R k I) (hd : D ∈ V) (hq : q ∈ V) (ha : a ∈ V) :
    Definable3 V (Offers S D q a) := by
  have hP := S.poset.P_mem
  have hL := definable_le S.poset
  have hq' := sup_mem hq
  have hI := S.seq_mem
  have hk := S.filt_mem
  unfold Offers At In
  zfdef [hL, definable_sup]
  exact fun _ ↦ sup_mem

namespace Offers

variable (S : Prepared V R k I) (hT : T.Good V) (hp : p ∈ T.R)
  (hD : IsFamily S.setting.poset T.X D) (hq : q ∈ S.setting.poset.P)
  (hl : T.Reaches S.setting.poset p D q)

include S hT hp hD hq hl

private theorem available (ha : a ∈ aleph1In V) (hα : α ∈ aleph1In V)
    (hb : b ∈ aleph1In V) :
    ∃ β ∈ aleph1In V, ∀ ξ ∈ aleph1In V, At I ξ β → ∀ W ∈ realsIn V, Inside V R k ξ W →
      ∃ x ∈ T.X, T.At p b x ∧ Offers S.setting D q a α W x := by
  have hP := S.setting.poset.P_mem
  have hL := definable_le S.setting.poset
  have hX := hT.x_mem
  have hτ := hT.tails_mem
  have hpV := trans hT.r_mem hp
  have hqV := trans hP hq
  have hbV := trans aleph1In_mem hb
  have hDm := hD.mem
  let E := ZFSet.sep (fun r ↦ S.setting.poset.Incompat r q ∨
    ∃ x ∈ T.X, T.At p b x ∧ ZFSet.pair r x ∈ D) S.setting.poset.P
  have hE : E ∈ V := sep_mem_of_definable
    (by unfold ForcingPoset.Incompat ForcingPoset.Compat Space.At; zfdef [hL]) hP
  have hd r (hr : r ∈ conds V R k I) : ∃ s ∈ E, CondLe k I s r := by
    by_cases hc : S.setting.poset.Compat r q
    · obtain ⟨u, hu, hur, huq⟩ := hc
      obtain ⟨s, hs, hsu, x, hx, hax, hsx⟩ := hl u hu huq b hb
      exact ⟨s, ZFSet.mem_sep.mpr ⟨hs, .inr ⟨x, hx, hax, hsx⟩⟩,
        (S.setting.le_iff.mp (hsu.trans hur)).2.2⟩
    exact ⟨r, ZFSet.mem_sep.mpr ⟨hr, .inl hc⟩, CondLe.refl⟩
  obtain ⟨γ, hγ, hag, hαg⟩ := exists_mem_aleph1In_above ha hα
  obtain ⟨β, hβ, hgb, hqb⟩ := exists_mem_aleph1In_above hγ (mem_conds hq).2.1
  have ht := (isOrdinal_aleph1In.mem hβ).isTransitive
  obtain ⟨hv, hvq⟩ := S.setting.raise hq hβ (ht _ hqb)
  obtain ⟨A, -, hsA, -, ζ, hζ, hh⟩ :=
    S.setting.exists_countable_catch S.ch hv hE ZFSet.sep_subset hd
  refine ⟨ζ, hζ, fun ξ hξ hξζ W hW hi ↦ ?_⟩
  obtain ⟨s, hs, hsv, hnew⟩ := hh ξ hξ hξζ W hW hi
  obtain ⟨hs, hx⟩ := ZFSet.mem_sep.mp (hsA hs)
  have hsq := S.setting.le_iff.mpr ⟨hs, hq, S.setting.condLe_trans hq hsv hvq⟩
  obtain ⟨x, hx, hax, hsx⟩ := hx.resolve_left fun hn ↦ hn ⟨s, hs, .refl hs, hsq⟩
  refine ⟨x, hx, hax, s, hs, hsq, hsx, fun η hη hn ↦ ?_⟩
  have hnew' := hsv.2.2.1
  rw [sup_mk, ht_mk] at hnew'
  rw [sup_mk] at hnew
  have he := S.setting.at_anti hgb (hnew' η hη hn)
  exact ⟨S.setting.at_anti hag he, S.setting.at_anti hαg he, hnew η hη hn⟩

/-- At a sufficiently large countable height we have all decisions for the
tests of the kernel lemma. -/
theorem at_height (ha : a ∈ aleph1In V) (hb : b ∈ aleph1In V) :
    ∃ δ ∈ aleph1In V, ∅ ∈ δ ∧ b ∈ δ ∧ Decisions V T R k I δ
      (fun α W x ↦ T.At p b x ∧ Offers S.setting D q a α W x) := by
  have hw := aleph1In_mem (M := V)
  have hr := realsIn_mem (V := V)
  have hX := hT.x_mem
  have hτ := hT.tails_mem
  have hpV := trans hT.r_mem hp
  have hbV := trans hw hb
  have hI := S.setting.seq_mem
  have hdef := def_offers S.setting hD.mem (trans S.setting.poset.P_mem hq) (trans hw ha)
  obtain ⟨C, -, hc, hcl⟩ := exists_club_closed (M := V) (R := fun α β ↦
    ∀ ξ ∈ aleph1In V, At I ξ β → ∀ W ∈ realsIn V, Inside V R k ξ W →
      ∃ x ∈ T.X, T.At p b x ∧ Offers S.setting D q a α W x)
    (by unfold At Space.At; zfdef [S.setting.definable_inside, hdef])
    fun _ hα ↦ available S hT hp hD hq hl ha hα hb
  obtain ⟨δ, hδC, hbδ⟩ := hc.2.1 b hb
  have hδ := hc.1 hδC
  obtain ⟨h0, hclose⟩ := hcl δ hδC
  refine ⟨δ, hδ, h0, hbδ, by unfold Space.At; zfdef [hdef], ?_, ?_⟩
  · intro α hα ξ hξ he W hW hi
    obtain ⟨γ, hγ, -, β, hβ, h⟩ := hclose α hα
    exact h ξ hξ (he β ((isOrdinal_aleph1In.mem hδ).isTransitive.mem_trans hβ hγ)) W hW hi
  · rintro α hα β _ hab U _ W _ hbelow x _ ⟨hx, s, hs, hsq, hsx, hnew⟩
    refine ⟨hx, s, hs, hsq, hsx, fun η hη hn ↦ ?_⟩
    obtain ⟨h1, h2, h3⟩ := hnew η hη hn
    have hη1 := ((TreePoset.mem_ctbl hw).mp (mem_conds hs).1).2.1 hη
    exact ⟨h1, S.setting.at_le hab (isOrdinal_aleph1In.isTransitive.mem_trans hα hδ) h2,
      hbelow η hη1 h2 h3⟩

end Offers

end TopologyByExample.Forcing.Tracked
