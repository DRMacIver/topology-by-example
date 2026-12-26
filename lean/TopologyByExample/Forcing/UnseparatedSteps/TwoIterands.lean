/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.UnseparatedSteps.QSetStages
import TopologyByExample.Forcing.MixedIteration.Basic
import TopologyByExample.Forcing.UnseparatedSteps.CopyTests

/-!
# Two iterands besides the avoiding posets

In the iteration with free sequences and avoiding posets the stages without a subfamily to be coded
can be divided between two iterands `A` and `A'`: we use `A` where the bookkeeping function has the
value `∅`, and `A'` elsewhere. Both occur at arbitrarily late stages.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.FarQSetRows

open TransitiveModel BoundedQSet FarRelationRows AvoidCoding ProperIteration

variable {M : CTM.{u}} {b : ZFSet.{u}}

/-- The stages at which the bookkeeping function has the value `∅`. -/
@[expose] noncomputable def emptyStages (M : CTM.{u}) (b : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun β ↦ ZFSet.pair β ∅ ∈ b) (aleph2In M.carrier)

/-- The set of these stages belongs to the ground model. -/
theorem emptyStages_mem (hb : b ∈ M.carrier) : emptyStages M b ∈ M.carrier := by
  have h0 := empty_mem M.carrier
  exact sep_mem_of_definable (by zfdef) aleph2In_mem

/-- The iterands of `A` where the bookkeeping function has the value `∅`, and those of `A'`
elsewhere. -/
@[expose] noncomputable def twoIterands (hb : b ∈ M.carrier)
    (A A' : CSIterSpec M (aleph2In M.carrier)) : CSIterSpec M (aleph2In M.carrier) :=
  mix A A' (emptyStages_mem hb)

variable (D : FarRelationRows.Book M) {A A' : CSIterSpec M (aleph2In M.carrier)} {B : ZFSet.{u}}
  (hB : B ∈ M.carrier) (hb : b ∈ M.carrier)

/-- **Both iterands occur at arbitrarily late stages.** -/
theorem cofinally_twoIterands
    (hT : Supplies (twoIterands hb A A') fun N Q ↦ IsPicIn N.carrier Q) (hGCH : GCHIn M.carrier)
    (hs : Supplies (twoIterands hb A A') fun N Q ↦ Q.P ⊆ PartitionForcing.Small N.carrier)
    (hbf : IsFreeBook M b) {Φ : ∀ N : CTM.{u}, ForcingPoset N.carrier → Prop}
    (hc : PassesToCopies Φ) (h : Supplies A Φ ∨ Supplies A' Φ) :
    Cofinally (withFreeAvoid D hB hb (twoIterands hb A A')) Φ := by
  have hf := isFunction_of_isFunc hbf.1
  have key {x : ZFSet.{u}} (hx : x ∈ PartitionForcing.Small M.carrier) (hx' : x = ∅ ∨ tag ∈ x)
      (hΦ : ∀ β ∈ aleph2In M.carrier, ZFSet.pair β x ∈ b → ∀ (P : ForcingPoset M.carrier),
        P.one = ∅ → ∀ Q : ForcedPosetData M P,
          Q.qP = (twoIterands hb A A').stageQP β P.P P.le →
          Q.qLe = (twoIterands hb A A').stageQle β P.P P.le →
          Q.qOne = (twoIterands hb A A').stageQone β P.P P.le →
          ∀ K (hK : IsGeneric P K), Φ (M.extend P hK) (Q.eval hK)) :
      Cofinally (withFreeAvoid D hB hb (twoIterands hb A A')) Φ := by
    intro α hα
    obtain ⟨β, hβ, hαβ, hfree, hβb⟩ := hbf.2 x hx α hα
    have ht : β ∉ tasks M b := fun h ↦
      let h := (mem_tasks hf hβ hβb).mp h
      hx'.elim h.1 h.2
    refine ⟨β, hβ, hαβ, fun hβ K hK ↦ ?_⟩
    obtain ⟨Q, ⟨h₁, h₂, h₃⟩, π, C⟩ := exists_free_copy D (supplies_withAvoid_isPicIn hB hb hT) hGCH
      (supplies_withAvoid_small hB hb hs) hβ hfree hK
    simp only [withAvoid, mix, ite_eq_right ht] at h₁ h₂ h₃
    exact hc _ _ _ _ C (hΦ β hβ hβb _ rfl Q h₁ h₂ h₃ K hK)
  have hm {β x : ZFSet.{u}} (hβ : β ∈ aleph2In M.carrier) (hx : ZFSet.pair β x ∈ b) :
      β ∈ emptyStages M b ↔ x = ∅ :=
    ZFSet.mem_sep.trans ((and_iff_right hβ).trans
      ⟨fun h ↦ hf.2 _ _ _ hx h, fun h ↦ h ▸ hx⟩)
  rcases h with h | h
  · refine key PartitionForcing.small_empty (.inl rfl) fun β hβ hx P hP Q h₁ h₂ h₃ K hK ↦ ?_
    have hs := (hm hβ hx).mpr rfl
    simp only [twoIterands, mix, ite_eq_left hs] at h₁ h₂ h₃
    exact h β hβ P hP Q h₁ h₂ h₃ K hK
  · have h0 := PartitionForcing.small_empty (V := M.carrier)
    have ht : tag.{u} ∈ ZFSet.pair ∅ ∅ := ZFSet.mem_pair.mpr (.inl rfl)
    refine key (PartitionForcing.small_pair h0 h0) (.inr ht) fun β hβ hx P hP Q h₁ h₂ h₃ K hK ↦ ?_
    have hs : β ∉ emptyStages M b := fun hs ↦ ZFSet.notMem_empty tag
      (((hm hβ hx).mp hs).subset ht)
    simp only [twoIterands, mix, ite_eq_right hs] at h₁ h₂ h₃
    exact h β hβ P hP Q h₁ h₂ h₃ K hK

end TopologyByExample.Forcing.FarQSetRows
