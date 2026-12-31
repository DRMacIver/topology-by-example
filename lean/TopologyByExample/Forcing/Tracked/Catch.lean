/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Tracked.Accessible
public import TopologyByExample.Forcing.Tracked.Subbox

/-!
# Bounding the supports needed for decisions

Give each support an ordinal rank. Arbitrarily late boxes avoiding
all decisions of lower rank would admit one simultaneous refinement used
unboundedly often. At a sufficiently closed height accessibility gives a
decision within this refinement, contradicting avoidance above its rank.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.Tracked

open TransitiveModel FarRelationRows CompactPoints CompactPoints.Cells SubOstaszewski

variable {V : Set ZFSet.{u}} [TransitiveModel V] {T : Space.{u}} {R k I : ZFSet.{u}}
  {D q p s b a δ ξ η α β U W x : ZFSet.{u}}

variable {f : ZFSet.{u}}

/-- There is a decision in the box whose support has rank below the given bound. -/
def SmallDecision (T : Space.{u}) (S : PointSetting V R k I) (D f q α U W : ZFSet.{u}) : Prop :=
  ∃ y ∈ T.X, y ∈ U ∧ ∃ s ∈ S.poset.P, S.poset.Le s q ∧ ZFSet.pair s y ∈ D ∧
    Adds k s q W ∧ apply f (sup s) ∈ α

/-- A single rank bound suffices for each box at a sufficiently late pair. -/
def Catches (T : Space.{u}) (S : PointSetting V R k I) (p D f q α : ZFSet.{u}) : Prop :=
  ∀ x ∈ T.X, ∀ ξ ∈ aleph1In V, T.At p α x → At I ξ α →
    ∀ U ∈ T.B, ∀ W ∈ realsIn V, x ∈ U → Inside V R k ξ W → SmallDecision T S D f q α U W

theorem def_catches (hT : T.Good V) (S : PointSetting V R k I)
    (hp : p ∈ T.R) (hD : D ∈ V) (hf : f ∈ V) :
    Definable2 V (Catches T S p D f) := by
  have hP := S.poset.P_mem
  have hL := definable_le S.poset
  have hB := hT.b_mem
  have hX := hT.x_mem
  have hτ := hT.tails_mem
  have hpV := trans hT.r_mem hp
  have hI := S.seq_mem
  have hk := S.filt_mem
  have hw := aleph1In_mem (M := V)
  have hr := realsIn_mem (V := V)
  unfold Catches SmallDecision Adds At Space.At In
  zfdef [hL, S.definable_inside, definable_sup] <;> exact fun _ ↦ sup_mem

/-- Choose the bound for a given condition. -/
theorem exists_catch (S : Prepared V R k I) (hT : T.Good V) (hC : T.Close V) (hp : p ∈ T.R)
    (hJ : Joint V T R k I) (hD : IsFamily S.setting.poset T.X D)
    (hf : f ∈ V) (hff : ZFSet.IsFunc (supps V) (aleph1In V) f)
    (hq : q ∈ S.setting.poset.P) (hl : T.Reaches S.setting.poset p D q) :
    ∃ α ∈ aleph1In V, Catches T S.setting p D f q α := by
  by_contra! hn
  have hP := S.setting.poset.P_mem
  have hL := definable_le S.setting.poset
  have hX := hT.x_mem
  have hτ := hT.tails_mem
  have hpV := trans hT.r_mem hp
  have hqV := trans hP hq
  have hI := S.setting.seq_mem
  have hk := S.setting.filt_mem
  have hw := aleph1In_mem (M := V)
  have hd := hD.mem
  let F α U W := ¬ SmallDecision T S.setting D f q α U W
  have hF : Boxes V T R k I p F := by
    refine ⟨?_, fun α hα ↦ ?_⟩
    · unfold F SmallDecision Adds In
      zfdef [hL, definable_sup] <;> exact fun _ ↦ sup_mem
    · have hno := hn α hα
      unfold Catches at hno
      push Not at hno
      obtain ⟨x, hx, ξ, hξ, hxa, hξa, U, hU, W, hW, hxU, hi, hh⟩ := hno
      exact ⟨x, hx, ξ, hξ, hxa, hξa, U, hU, W, hW, hh, hxU, hi⟩
  obtain ⟨β, hβ, hfreq⟩ := hF.eventually_frequent hT S hC hJ hp
  obtain ⟨C, -, hc, hcl⟩ := exists_club_closed (M := V) (R := fun a b ↦
    ∀ x ∈ T.X, ∀ ξ ∈ aleph1In V, T.At p b x → At I ξ b →
      Accessible T S.setting D q a x ξ)
    (by unfold Space.At At; zfdef [def_accessible hT S.setting hd hqV])
    fun _ ha ↦ eventually_accessible S hT hC hp hD hq hl hJ ha
  obtain ⟨δ, hδC, hβδ⟩ := hc.2.1 β hβ
  have hδ := hc.1 hδC
  obtain ⟨h0, hclose⟩ := hcl δ hδC
  obtain ⟨x, hx, hxa⟩ := hT.at_nonempty p hp δ hδ
  obtain ⟨ξ, hξ, hξa⟩ := S.setting.exists_at hδ
  have hh := hfreq x hx ξ hξ (hT.at_mono hβδ hxa) (S.setting.at_anti hβδ hξa)
  obtain ⟨b, hb, hxb, O, hO, hgood, a, ha, hbound⟩ := hh.refine hT S hF.definable hx
    hξ hδ h0 (fun _ he ↦ S.setting.at_anti he hξa)
  obtain ⟨η, hη, hi, he⟩ := S.setting.exists_point hδ h0 hO hgood
  obtain ⟨c, hc, -, d, hd, hacc⟩ := hclose a ha
  have hda := (isOrdinal_aleph1In.mem hδ).isTransitive.mem_trans hd hc
  obtain ⟨y, hy, hyb, s, hs, hsq, hsy, hnew⟩ :=
    hacc x hx η hη (hT.at_mono hda hxa) (he d hda) b hb hxb O hO hi
  obtain ⟨α, -, hα, U, -, W, -, hno, hbu, below⟩ :=
    hbound _ (apply_mem_codomain hff (mem_conds hs).1)
  refine hno ⟨y, hy, hbu hyb, s, hs, hsq, hsy, fun ζ hζ hn ↦ ?_, hα⟩
  obtain ⟨h1, -, h2⟩ := hnew ζ hζ hn
  exact below ζ (((TreePoset.mem_ctbl hw).mp (mem_conds hs).1).2.1 hζ) h1 h2

end TopologyByExample.Forcing.Tracked
