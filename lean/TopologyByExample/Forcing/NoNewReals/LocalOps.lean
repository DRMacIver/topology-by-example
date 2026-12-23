/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.NoNewReals.Reflect
public import TopologyByExample.Forcing.NoNewReals.Chain
import TopologyByExample.Forcing.PPoint.LimitMaster

/-!
# Operations on local conditions

Being local for a submodel is preserved by restricting the condition and by extending an initial
segment, and is obtained by replacing an initial segment of a condition of the submodel.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

universe u

namespace TopologyByExample.Forcing.NoNewReals

open TransitiveModel CSIter PPointLimit

variable {M : CTM.{u}} {κ : ZFSet.{u}} {S : CSIterSpec M κ}
  {θ N a b b' c d o p q r s t v w x y : ZFSet.{u}}

/-- Replacing an initial segment of a condition of the submodel gives a local condition. -/
theorem loc_splice (hN : Model M.carrier θ N) (hb : b ∈ insert κ κ) (hba : b ⊆ a)
    (hp : p ∈ (full S).P) (hpN : p ∈ N) (hpa : dom p ⊆ a) (ht : (full S).Le t (restrict p b))
    (htb : dom t ⊆ b) : Loc S a (splice t b p) N b := by
  obtain ⟨hs, hr, hsp, -⟩ := splice_spec hb hp htb ht
  refine ⟨hs, fun x hx ↦ ?_, fun x hx ↦ ?_, fun u hu hub ↦ ?_⟩
  · rcases mem_dom_splice.mp hx with h | h
    exacts [hba (htb h), hpa h.1]
  · rcases mem_dom_splice.mp hx with h | h
    exacts [ZFSet.mem_union.mpr (.inl (htb h)),
      ZFSet.mem_union.mpr (.inr (dom_subset_model hN hp hpN h.1))]
  · rw [hr] at hu
    exact ⟨u, .refl hu.mem_left, hub, p, hpN, hp, hpa, hu.trans ht, fun w hw _ ↦ hw.trans hsp,
      fun w hw hwu _ ↦ le_splice hb ht htb hw (hwu.trans hu)⟩

/-- Restricting a restriction to an earlier stage. -/
theorem restrict_two (hbb : b ⊆ b') : restrict (restrict p b') b = restrict p b :=
  restrict_restrict_of_subset hbb

/-- Restrictions of local conditions are local. -/
theorem loc_restrict (ho : TopName S o) (hN : Model M.carrier θ N)
    (hb' : b' ∈ insert κ κ) (hbb : b ⊆ b') (hbN : b' ∈ N) (h : Loc S a q N b) :
    Loc S b' (restrict q b') N b := by
  obtain ⟨hq, hqa, hqd, hl⟩ := h
  have hqs := spec_of hq
  refine ⟨restrict_mem_P hb' hq, dom_restrict_subset, fun x hx ↦ hqd (dom_restrict_subset' hx),
    fun t ht htb ↦ ?_⟩
  rw [restrict_two hbb] at ht
  obtain ⟨t', ht', ht'b, p, hpN, hp, hpa, ht'p, hn₁, hn₂⟩ := hl t ht htb
  refine ⟨t', ht', ht'b, _, hN.restrict_mem hpN hbN, restrict_mem_P hb' hp, dom_restrict_subset,
    by rwa [restrict_two hbb], fun w hw hwt ↦ ?_, fun w hw hwt hd ↦ ?_⟩
  · have hw' := restrict_le_of_dom hb' hw dom_restrict_subset
    obtain ⟨-, hr, hvq, -⟩ := splice_spec hb' hq dom_restrict_subset hw'
    have := restrict_le hb' (hn₁ _ hvq (by rwa [← restrict_two hbb, hr, restrict_two hbb]))
    rw [hr] at this
    exact (le_restrict hb' hw.mem_left).trans this
  · have hw' := restrict_le_of_dom hb' hw dom_restrict_subset
    obtain ⟨hv, hr, hvp, -⟩ := splice_spec hb' hp dom_restrict_subset hw'
    have hpad := pad_le ho (dom_mem hqs.1) hqs.2.2.1 hqs.2.2.2 hb' hv
    have hr' : restrict (pad o (dom q) b' (splice (restrict w b') b' p)) b' = restrict w b' := by
      rw [restrict_pad, hr]
    have := restrict_le hb' (hn₂ _ (hpad.trans hvp)
      (by rwa [← restrict_two hbb, hr', restrict_two hbb]) fun x hx ↦ by
        by_cases hxb : x ∈ b'
        · refine mem_dom_pad.mpr (.inl (mem_dom_splice.mpr (.inl ?_)))
          rw [dom_restrict]
          refine ZFSet.mem_inter.mpr ⟨hd ?_, hxb⟩
          rw [dom_restrict]
          exact ZFSet.mem_inter.mpr ⟨hx, hxb⟩
        · exact mem_dom_pad.mpr (.inr ⟨hx, hxb⟩))
    rw [hr'] at this
    exact (le_restrict hb' hw.mem_left).trans this

/-- Extending an initial segment of a local condition. -/
theorem loc_extend (hb : b ∈ insert κ κ) (hb' : b' ∈ insert κ κ) (hbb : b ⊆ b') (hba : b' ⊆ a)
    (h : Loc S a q N b) (hs : (full S).Le s (restrict q b')) (hsb : dom s ⊆ b') :
    Loc S a (splice s b' q) N b' := by
  obtain ⟨hq, hqa, hqd, hl⟩ := h
  obtain ⟨hu, hr, huq, -⟩ := splice_spec hb' hq hsb hs
  refine ⟨hu, fun x hx ↦ ?_, fun x hx ↦ ?_, fun t ht htb ↦ ?_⟩
  · rcases mem_dom_splice.mp hx with h | h
    exacts [hba (hsb h), hqa h.1]
  · rcases mem_dom_splice.mp hx with h | h
    · exact ZFSet.mem_union.mpr (.inl (hsb h))
    · exact ZFSet.mem_union.mpr ((ZFSet.mem_union.mp (hqd h.1)).imp_left (@hbb x))
  rw [hr] at ht
  have htq := ht.trans hs
  have htb' := restrict_le hb htq
  rw [restrict_two hbb] at htb'
  obtain ⟨t₁, ht₁, ht₁b, p, hpN, hp, hpa, ht₁p, hn₁, hn₂⟩ := hl _ htb' dom_restrict_subset
  obtain ⟨-, hr', ht't, -⟩ := splice_spec hb ht.mem_left ht₁b ht₁
  have ht'b : dom (splice t₁ b t) ⊆ b' := fun x hx ↦ by
    rcases mem_dom_splice.mp hx with h | h
    exacts [hbb (ht₁b h), htb h.1]
  obtain ⟨-, hr'', hvq, -⟩ := splice_spec hb' hq ht'b (ht't.trans htq)
  have hvp := restrict_le hb' (hn₁ _ hvq (by
    rw [← restrict_two hbb, hr'', hr']
    exact .refl ht₁.mem_left))
  rw [hr''] at hvp
  have hwb {w} (hw : w ∈ (full S).P) (hwt : (full S).Le (restrict w b') (splice t₁ b t)) :
      (full S).Le (restrict w b) t₁ := by
    have := restrict_le hb hwt
    rwa [restrict_two hbb, hr'] at this
  refine ⟨_, ht't, ht'b, p, hpN, hp, hpa, hvp, fun w hw hwt ↦ hn₁ w (hw.trans huq)
    (hwb hw.mem_left hwt), fun w hw hwt hd ↦ le_splice hb' hs hsb (hn₂ w hw
      (hwb hw.mem_left hwt) fun x hx ↦ hd (mem_dom_splice.mpr ?_)) (hwt.trans (ht't.trans ht))⟩
  by_cases hxb : x ∈ b'
  · refine .inl (dom_subset_of_le hs ?_)
    rw [dom_restrict]
    exact ZFSet.mem_inter.mpr ⟨hx, hxb⟩
  · exact .inr ⟨hx, hxb⟩

end TopologyByExample.Forcing.NoNewReals
