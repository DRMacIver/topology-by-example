/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.NoNewReals.Base
public import TopologyByExample.Forcing.NoNewReals.Mix
public import TopologyByExample.Forcing.Submodels.CountableModel

/-!
# Conditions which are locally in a submodel

A condition `q` is local for a countable elementary submodel `N` at the stage `b` if, densely
below `q ↾ b`, it is equivalent to a condition in `N`. This replaces names in `N` for conditions.
The main result is `reflect`: if densely below `q ↾ b` the local conditions can be extended into
a set `E ∈ N'`, then `q` has an extension with the same initial segment which is local for `N'`
and below which `E ∩ N'` is predense.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

universe u

namespace TopologyByExample.Forcing.NoNewReals

open TransitiveModel CSIter PPointLimit

variable {M : CTM.{u}} {κ : ZFSet.{u}} {S : CSIterSpec M κ}
  {θ N N' a b c d o p q r s t v w x y ξ C D E : ZFSet.{u}}

/-- For conditions `w` with `w ↾ b ≤ t` it is the same to be below `p` and below `q`, up to the
size of the domain. -/
@[expose] def Near (S : CSIterSpec M κ) (b t p q : ZFSet.{u}) : Prop :=
  (∀ w, (full S).Le w q → (full S).Le (restrict w b) t → (full S).Le w p) ∧
    ∀ w, (full S).Le w p → (full S).Le (restrict w b) t → dom q ⊆ dom w → (full S).Le w q

/-- The condition `q` of the stage `a` is, locally below `q ↾ b`, equivalent to elements of the
submodel `N`. -/
@[expose] def Loc (S : CSIterSpec M κ) (a q N b : ZFSet.{u}) : Prop :=
  q ∈ (full S).P ∧ dom q ⊆ a ∧ dom q ⊆ b ∪ N ∧
    ∀ t, (full S).Le t (restrict q b) → dom t ⊆ b → ∃ t', (full S).Le t' t ∧ dom t' ⊆ b ∧
      ∃ p ∈ N, p ∈ (full S).P ∧ dom p ⊆ a ∧ (full S).Le t' (restrict p b) ∧ Near S b t' p q

/-- The condition `q` of the stage `b` is generic for `N`. This is a bounded formulation of
`IsNGenericIn`. -/
@[expose] def GenAt (S : CSIterSpec M κ) (b N q : ZFSet.{u}) : Prop :=
  q ∈ (full S).P ∧ dom q ⊆ b ∧ ∀ D ∈ N, (∀ x ∈ D, x ∈ (full S).P ∧ dom x ⊆ b) →
    (∀ x ∈ (full S).P, dom x ⊆ b → ∃ d ∈ D, (full S).Le d x) →
      ∀ v ∈ (full S).P, dom v ⊆ b → (full S).Le v q →
        ∃ d ∈ D, d ∈ N ∧ ∃ w ∈ (full S).P, dom w ⊆ b ∧ (full S).Le w v ∧ (full S).Le w d

/-- The bounded formulation of genericity is equivalent to genericity for the stage. -/
theorem genAt_iff (hb : b ∈ insert κ κ) :
    GenAt S b N q ↔ IsNGenericIn M.carrier (csIterPoset M S hb) N q := by
  have hm {x} : x ∈ (csIterPoset M S hb).P ↔ x ∈ (full S).P ∧ dom x ⊆ b := mem_stage hb
  have hl {x y} (hx : dom x ⊆ b) (hy : dom y ⊆ b) := le_stage (S := S) hb hx hy
  constructor
  · rintro ⟨hq, hqb, h⟩
    refine ⟨hm.mpr ⟨hq, hqb⟩, fun D hD hDs hd v hv ↦ ?_⟩
    have hvm := hm.mp hv.mem_left
    obtain ⟨d, hdD, hdN, w, hw, hwb, h₁, h₂⟩ := h D hD (fun x hx ↦ hm.mp (hDs hx))
      (fun x hx hxb ↦ by
        obtain ⟨d, hdD, hdx⟩ := hd x (hm.mpr ⟨hx, hxb⟩)
        exact ⟨d, hdD, (hl (hm.mp hdx.mem_left).2 hxb).mp hdx⟩) v hvm.1 hvm.2
          ((hl hvm.2 hqb).mp hv)
    exact ⟨d, ZFSet.mem_inter.mpr ⟨hdD, hdN⟩, w, hm.mpr ⟨hw, hwb⟩, (hl hwb hvm.2).mpr h₁,
      (hl hwb (hm.mp (hDs hdD)).2).mpr h₂⟩
  · rintro ⟨hq, h⟩
    obtain ⟨hq, hqb⟩ := hm.mp hq
    refine ⟨hq, hqb, fun D hD hDs hd v hv hvb hvq ↦ ?_⟩
    obtain ⟨d, hd, w, hw, h₁, h₂⟩ := h D hD (fun x hx ↦ hm.mpr (hDs x hx)) (fun x hx ↦ by
      obtain ⟨d, hdD, hdx⟩ := hd x (hm.mp hx).1 (hm.mp hx).2
      exact ⟨d, hdD, (hl (hDs d hdD).2 (hm.mp hx).2).mpr hdx⟩) v ((hl hvb hqb).mpr hvq)
    obtain ⟨hdD, hdN⟩ := ZFSet.mem_inter.mp hd
    obtain ⟨hw, hwb⟩ := hm.mp hw
    exact ⟨d, hdD, hdN, w, hw, hwb, (hl hwb hvb).mp h₁, (hl hwb (hDs d hdD).2).mp h₂⟩

/-- Genericity passes to extensions. -/
theorem GenAt.mono (h : GenAt S b N q) (hp : (full S).Le p q) (hd : dom p ⊆ b) :
    GenAt S b N p :=
  ⟨hp.mem_left, hd, fun D hD hDs hDd v hv hvb hvp ↦ h.2.2 D hD hDs hDd v hv hvb (hvp.trans hp)⟩

/-- Genericity is local. -/
theorem genAt_of_dense (hb : b ∈ insert κ κ) (hq : q ∈ (full S).P) (hd : dom q ⊆ b)
    (h : ∀ v, (full S).Le v q → dom v ⊆ b → ∃ w, (full S).Le w v ∧ GenAt S b N (restrict w b)) :
    GenAt S b N q := by
  refine ⟨hq, hd, fun D hD hDs hDd v hv hvb hvq ↦ ?_⟩
  obtain ⟨w, hwv, hg⟩ := h v hvq hvb
  have hwb := restrict_le_of_dom hb hwv hvb
  obtain ⟨d, hdD, hdN, u, hu, hub, h₁, h₂⟩ := hg.2.2 D hD hDs hDd _ hwb.mem_left
    dom_restrict_subset (.refl hwb.mem_left)
  exact ⟨d, hdD, hdN, u, hu, hub, h₁.trans hwb, h₂⟩

/-- Local equivalence persists. -/
theorem Near.mono (h : Near S b t p q) (ht : (full S).Le s t) : Near S b s p q :=
  ⟨fun w hw hs ↦ h.1 w hw (hs.trans ht), fun w hw hs ↦ h.2 w hw (hs.trans ht)⟩

/-- Local conditions stay local for larger submodels. -/
theorem Loc.mono (h : Loc S a q N b) (hN : N ⊆ N') : Loc S a q N' b := by
  obtain ⟨hq, ha, hd, hl⟩ := h
  refine ⟨hq, ha, fun x hx ↦ ?_, fun t ht htb ↦ ?_⟩
  · exact ZFSet.mem_union.mpr ((ZFSet.mem_union.mp (hd hx)).imp_right (@hN x))
  · obtain ⟨t', h₁, h₂, p, hp, h₃⟩ := hl t ht htb
    exact ⟨t', h₁, h₂, p, hN hp, h₃⟩

/-- Local equivalence is bounded. -/
theorem pureDelta0_near (P l b t p q : ℕ) : PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦
    (∀ w ∈ ρ P, ZFSet.pair w (ρ q) ∈ ρ l → ZFSet.pair (restrict w (ρ b)) (ρ t) ∈ ρ l →
      ZFSet.pair w (ρ p) ∈ ρ l) ∧
    ∀ w ∈ ρ P, ZFSet.pair w (ρ p) ∈ ρ l → ZFSet.pair (restrict w (ρ b)) (ρ t) ∈ ρ l →
      dom (ρ q) ⊆ dom w → ZFSet.pair w (ρ q) ∈ ρ l) :=
  (PureDelta0.ball P ((PureDelta0.pair_mem 0 (q + 1) (l + 1)).imp
    ((pureDelta0_restrict_le (l + 1) 0 (b + 1) (t + 1)).imp
      (PureDelta0.pair_mem 0 (p + 1) (l + 1))))).and
    (PureDelta0.ball P ((PureDelta0.pair_mem 0 (p + 1) (l + 1)).imp
      ((pureDelta0_restrict_le (l + 1) 0 (b + 1) (t + 1)).imp
        ((pureDelta0_dom_subset_dom (q + 1) 0).imp (PureDelta0.pair_mem 0 (q + 1) (l + 1))))))

/-- The bounded form of local equivalence. -/
theorem near_iff : Near S b t p q ↔
    (∀ w ∈ (full S).P, ZFSet.pair w q ∈ (full S).le → ZFSet.pair (restrict w b) t ∈ (full S).le →
      ZFSet.pair w p ∈ (full S).le) ∧
    ∀ w ∈ (full S).P, ZFSet.pair w p ∈ (full S).le → ZFSet.pair (restrict w b) t ∈ (full S).le →
      dom q ⊆ dom w → ZFSet.pair w q ∈ (full S).le :=
  ⟨fun h ↦ ⟨fun w _ ↦ h.1 w, fun w _ ↦ h.2 w⟩,
    fun h ↦ ⟨fun w hw ↦ h.1 w (ForcingPoset.Le.mem_left hw) hw,
      fun w hw ↦ h.2 w (ForcingPoset.Le.mem_left hw) hw⟩⟩

/-- The order can be checked locally below an initial segment. -/
theorem le_of_local (hb : b ∈ insert κ κ) (hq : q ∈ (full S).P) (hp : p ∈ (full S).P)
    (hd : dom p ⊆ dom q) (hr : (full S).Le (restrict q b) (restrict p b))
    (h : ∀ t, (full S).Le t (restrict q b) → dom t ⊆ b → ∃ t', (full S).Le t' t ∧ dom t' ⊆ b ∧
      ∀ w, (full S).Le w q → (full S).Le (restrict w b) t' → (full S).Le w p) :
    (full S).Le q p := by
  have hqs := spec_of hq
  have hps := spec_of hp
  refine le_of_entries hq hp hd fun ξ hξ hx _ ↦ ?_
  have hξ' := ZFSet.mem_insert_of_mem κ hξ
  by_cases hxb : ξ ∈ b
  · have h := entry_le hr hξ (by rw [dom_restrict]; exact ZFSet.mem_inter.mpr ⟨hx, hxb⟩)
    rwa [restrict_restrict_of_subset ((csIter_isOrdinal S hb).isTransitive _ hxb),
      apply_restrict hqs.2.1 (hd hx) hxb, apply_restrict hps.2.1 hx hxb] at h
  have hbξ := ordinal_subset S hb hξ hxb
  have hqξ := restrict_mem_P hξ' hq
  refine ForcesMem.of_dense ((mem_stage hξ').mpr ⟨hqξ, dom_restrict_subset⟩) fun x hxP hxq ↦ ?_
  obtain ⟨hxP, hxd⟩ := (mem_stage hξ').mp hxP
  have hxq' := (le_stage hξ' hxd dom_restrict_subset).mp hxq
  have hxb' : (full S).Le (restrict x b) (restrict q b) := by
    have := restrict_le hb hxq'
    rwa [restrict_restrict_of_subset hbξ] at this
  obtain ⟨t', ht', htb, hw⟩ := h _ hxb' dom_restrict_subset
  obtain ⟨hu, hub, hux, -⟩ := splice_spec hb hxP htb ht'
  have hud : dom (splice t' b x) ⊆ ξ := fun y hy ↦ by
    rcases mem_dom_splice.mp hy with h | h
    exacts [hbξ (htb h), hxd h.1]
  obtain ⟨hw', hwr, hwq, -⟩ := splice_spec hξ' hq hud (hux.trans hxq')
  have hle := hw _ hwq (by
    rw [← restrict_restrict_of_subset hbξ, hwr, hub]
    exact .refl (ht'.mem_left))
  have he := entry_le hle hξ hx
  rw [hwr, concat_apply hqs.2.1 (spec_of hw').2.1 (hd hx) (fun h ↦ ZFSet.mem_irrefl _ h)] at he
  exact ⟨_, (mem_stage hξ').mpr ⟨hu, hud⟩, (le_stage hξ' hud hxd).mpr hux, he⟩

end TopologyByExample.Forcing.NoNewReals
