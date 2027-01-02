/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Forcing.Capture.Mixed.Transfer.Generic
public import TopologyByExample.OpenProblems.Resolved.CondensedTopology.SplitIteration
import all TopologyByExample.OpenProblems.Resolved.CondensedTopology.SplitIteration
import TopologyByExample.Forcing.Definability.Choice
import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# Quotients of finite support iterations with ground colours

Let `δ` be a stage of a finite support iteration in which each iterand has a colouring of its
labels in the ground model. The conditions of the final stage whose restrictions to `δ` belong to
the generic filter form a poset in the model of the stage `δ`. Two of these conditions are
compatible there if their labels have the same colours at the common coordinates.

This file was written by Claude (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.ProductModel

open TransitiveModel FSFrame OpenSplit CaptureCuts CaptureMixed

variable {M : CTM.{u}} {I : FSFrame M.carrier} {book C α β : ZFSet.{u}}
  {hb : book ∈ M.carrier} {hbf : ZFSet.IsFunc I.L I.names book}

/-- An earlier stage is a complete suborder of a later one. -/
theorem cut (hα : α ∈ insert I.L I.L) (hβ : β ∈ insert I.L I.L) (hs : β ⊆ α) :
    Cut (I.poset book hb hbf β hβ) (I.poset book hb hbf α hα) where
  sub := I.conds_mono (I.stage_mem hβ) (I.stage_mem hα) hs
  top := rfl
  le _ _ hp hq := I.iter_le_iff_of_mem hα hβ hs hp hq
  reflect p q hp hq := by
    rintro ⟨r, hr, h1, h2⟩
    have hβm := I.stage_mem hβ
    have h1 := I.iter_le_restrict hα hβ hs h1
    have h2 := I.iter_le_restrict hα hβ hs h2
    rw [I.restrict_eq_self hβm hp] at h1
    rw [I.restrict_eq_self hβm hq] at h2
    exact ⟨_, I.restrict_mem_conds (I.stage_mem hα) hβm hs hr, h1, h2⟩
  reduce q hq := by
    refine ⟨_, I.restrict_mem_conds (I.stage_mem hα) (I.stage_mem hβ) hs hq, fun r hr hrq ↦ ?_⟩
    obtain ⟨h1, -, h2, h3⟩ := I.iter_compat_of_le_restrict hα hβ hs hq hr hrq
    exact ⟨_, h1, h2, h3⟩

/-- The generic filter of a stage consists of the conditions of the filter in this stage. -/
theorem part_eq_res {G : Set ZFSet.{u}} (hβ : β ∈ insert I.L I.L) :
    part (I.poset book hb hbf β hβ) G = I.res G β := Set.ext fun _ ↦ and_comm

/-- A condition of the quotient is one whose restriction belongs to the generic filter. -/
theorem mem_quotient_iff (hα : α ∈ insert I.L I.L) (hβ : β ∈ insert I.L I.L) (hs : β ⊆ α)
    {K : Set ZFSet.{u}} (hK : IsGeneric (I.poset book hb hbf β hβ) K) {p : ZFSet.{u}} :
    p ∈ (quotient (cut (hb := hb) (hbf := hbf) hα hβ hs) hK).P ↔
      p ∈ I.conds α ∧ restrict p β ∈ K := by
  have hα' := I.stage_mem hα
  have hβ' := I.stage_mem hβ
  refine ((cut hα hβ hs).inclusion.mem_quotient hK).trans (and_congr_right fun hp ↦ ?_)
  have he {r : ZFSet.{u}} (hr : r ∈ K) :
      apply (cut (hb := hb) (hbf := hbf) hα hβ hs).inclusion.fn r = r := apply_idFunc (hK.subset hr)
  have hr := I.restrict_mem_conds hα' hβ' hs hp
  constructor
  · refine fun h ↦ hK.mem_of_compat hr fun r hrK ↦ ?_
    obtain ⟨s, hs', h1, h2⟩ := h r hrK
    rw [he hrK] at h1
    have h1 := I.iter_le_restrict hα hβ hs h1
    rw [I.restrict_eq_self hβ' (hK.subset hrK)] at h1
    exact ⟨_, I.restrict_mem_conds hα' hβ' hs hs', h1, I.iter_le_restrict hα hβ hs h2⟩
  · intro h r hrK
    obtain ⟨s, hsK, h1, h2⟩ := hK.directed hrK h
    obtain ⟨h3, -, h4, h5⟩ := I.iter_compat_of_le_restrict hα hβ hs hp (hK.subset hsK) h2
    rw [he hrK]
    exact ⟨_, h3, ForcingPoset.Le.trans (poset := I.poset book hb hbf α hα) h4
      ((I.iter_le_iff_of_mem hα hβ hs (hK.subset hsK) (hK.subset hrK)).2 h1), h5⟩

/-- The colours of the labels of the conditions. -/
theorem exists_labels (H : GroundColours I hb hbf C) (hα : α ∈ insert I.L I.L) :
    ∃ F ∈ M.carrier, ∀ p ∈ I.conds α, dom (apply F p) = dom p ∧
      ∀ β ∈ dom p, apply (apply F p) β = apply C (ZFSet.pair β (apply p β)) := by
  have := M.model
  have ha := I.stage_mem hα
  have hc := H.mem
  have hw : ZFSet.omega.{u} ∈ M.carrier := omega_mem
  have hprod := prod_mem ha hw
  have ht (p) (hp : p ∈ I.conds α) : ∃ f ∈ powersetIn M.carrier (ZFSet.prod α ZFSet.omega),
      dom f = dom p ∧ ∀ β ∈ dom p, apply f β = apply C (ZFSet.pair β (apply p β)) := by
    have hpm := TransitiveModel.trans (I.conds_mem ha) hp
    have hps := ((I.mem_conds_iff ha I.L_mem (I.stage_subset hα)).1 hp).2
    obtain ⟨f, hf, hff, hfe⟩ := exists_selector_of_definable (dom_mem hpm) hw
      (P := fun β n ↦ n = apply C (ZFSet.pair β (apply p β))) (by zfdef)
      fun β hβ ↦ ⟨_, H.nat β (I.stage_subset hα (hps hβ)) _ (value hα hp hβ), rfl⟩
    refine ⟨f, (mem_powersetIn hprod).2 ⟨hf, fun z hz ↦ ?_⟩, dom_eq_of_isFunc hff, hfe⟩
    obtain ⟨β, hβ, n, hn, rfl⟩ := ZFSet.mem_prod.1 (hff.1 hz)
    exact ZFSet.pair_mem_prod.2 ⟨hps hβ, hn⟩
  obtain ⟨F, hF, -, he⟩ := exists_selector_of_definable (I.conds_mem ha) (powersetIn_mem hprod)
    (P := fun p f ↦ dom f = dom p ∧ ∀ β ∈ dom p, apply f β = apply C (ZFSet.pair β (apply p β)))
    (by zfdef) ht
  exact ⟨F, hF, he⟩

private theorem compat_quotient (H : GroundColours I hb hbf C) (hα : α ∈ insert I.L I.L)
    (hβ : β ∈ insert I.L I.L) (hs : β ⊆ α) {K : Set ZFSet.{u}}
    (hK : IsGeneric (I.poset book hb hbf β hβ) K) {p q : ZFSet.{u}} (hp : p ∈ I.conds α)
    (hq : q ∈ I.conds α) (hpK : restrict p β ∈ K) (hqK : restrict q β ∈ K) (hm : matchAt C p q) :
    ∃ r ∈ I.conds α, restrict r β ∈ K ∧ (I.poset book hb hbf α hα).Le r p ∧
      (I.poset book hb hbf α hα).Le r q := by
  have hα' := I.stage_mem hα
  have hβ' := I.stage_mem hβ
  have hfun {p : ZFSet.{u}} (hp : p ∈ I.conds α) : IsFunction p := ((I.mem_conds hα').1 hp).2.2.1
  obtain ⟨u, hu, hup, huq⟩ := hK.directed hpK hqK
  have hcα := I.conds_mem hα'
  have hle := (I.poset book hb hbf α hα).le_mem
  have hpm := TransitiveModel.trans hcα hp
  have hqm := TransitiveModel.trans hcα hq
  obtain ⟨s, hsK, ⟨r, hr, rfl, h1, h2⟩, -⟩ := hK.meets_definable_denseBelow hu
    (Q := fun s ↦ ∃ r ∈ I.conds α, s = restrict r β ∧ (I.poset book hb hbf α hα).Le r p ∧
      (I.poset book hb hbf α hα).Le r q) (by unfold ForcingPoset.Le; zfdef) fun s hsP hsu ↦ by
    obtain ⟨hp1, hp2, -, hp4⟩ := I.iter_compat_of_le_restrict hα hβ hs hp hsP (hsu.trans hup)
    obtain ⟨hq1, hq2, -, hq4⟩ := I.iter_compat_of_le_restrict hα hβ hs hq hsP (hsu.trans huq)
    have low {p i : ZFSet.{u}} (h1 : s ∪ (p \ restrict p β) ∈ I.conds α)
        (h2 : restrict (s ∪ (p \ restrict p β)) β = s) (hi : i ∈ dom (s ∪ (p \ restrict p β)))
        (hiβ : i ∈ β) : apply (s ∪ (p \ restrict p β)) i = apply s i := by
      rw [← apply_restrict (hfun h1) hi hiβ, h2]
    have high {p i : ZFSet.{u}} (hp : p ∈ I.conds α) (h1 : s ∪ (p \ restrict p β) ∈ I.conds α)
        (hi : i ∈ dom (s ∪ (p \ restrict p β))) (hiβ : i ∉ β) :
        i ∈ dom p ∧ apply (s ∪ (p \ restrict p β)) i = apply p i := by
      obtain ⟨x, hx⟩ := mem_dom.1 hi
      have hxp : ZFSet.pair i x ∈ p := by
        rcases ZFSet.mem_union.1 hx with h | h
        · exact (hiβ (ZFSet.pair_mem_prod.1 (((I.mem_conds hβ').1 hsP).2.1 h)).1).elim
        · exact (ZFSet.mem_sdiff.1 h).1
      exact ⟨mem_dom.2 ⟨x, hxp⟩, (apply_eq_of_mem (hfun h1) hx).trans
        (apply_eq_of_mem (hfun hp) hxp).symm⟩
    obtain ⟨r, hr, hr1, hr2⟩ := H.compat hα hp1 hq1 fun i hi hi' ↦ by
      by_cases hiβ : i ∈ β
      · rw [low hp1 hp2 hi hiβ, low hq1 hq2 hi' hiβ]
      · obtain ⟨h1, h2⟩ := high hp hp1 hi hiβ
        obtain ⟨h3, h4⟩ := high hq hq1 hi' hiβ
        rw [h2, h4]
        exact hm i h1 h3
    refine ⟨_, I.restrict_mem_conds hα' hβ' hs hr, ?_, r, hr, rfl, hr1.trans hp4, hr2.trans hq4⟩
    have h := I.iter_le_restrict hα hβ hs hr1
    rwa [hp2] at h
  exact ⟨r, hr, hsK, h1, h2⟩

/-- **The colours still work for the quotient.** -/
theorem finiteLabels_quotient (H : GroundColours I hb hbf C) (hα : α ∈ insert I.L I.L)
    (hβ : β ∈ insert I.L I.L) (hs : β ⊆ α) {K : Set ZFSet.{u}}
    (hK : IsGeneric (I.poset book hb hbf β hβ) K) :
    ∃ F, FiniteLabels (quotient (cut (hb := hb) (hbf := hbf) hα hβ hs) hK) F := by
  obtain ⟨F, hF, h⟩ := exists_labels H hα
  have hMN : M.carrier ⊆ (M.extend _ hK).carrier := subset_genericExtension _ hK.one_mem
  have hc {p : ZFSet.{u}} (hp : p ∈ (quotient (cut (hb := hb) (hbf := hbf) hα hβ hs) hK).P) :=
    (mem_quotient_iff hα hβ hs hK).1 hp
  refine ⟨F, hMN hF, fun p hp ↦ ?_, fun p hp i hi ↦ ?_, fun p hp q hq hm ↦ ?_⟩
  · rw [(h p (hc hp).1).1]
    obtain ⟨n, f, hf, hff⟩ := ((I.mem_conds (I.stage_mem hα)).1 (hc hp).1).2.2.2
    exact ⟨n, f, hMN hf, hff⟩
  · rw [(h p (hc hp).1).1] at hi
    rw [(h p (hc hp).1).2 i hi]
    have hps := ((I.mem_conds_iff (I.stage_mem hα) I.L_mem (I.stage_subset hα)).1 (hc hp).1).2
    exact H.nat i (I.stage_subset hα (hps hi)) _ (value hα (hc hp).1 hi)
  · obtain ⟨hp, hpK⟩ := hc hp
    obtain ⟨hq, hqK⟩ := hc hq
    obtain ⟨r, hr, hrK, h1, h2⟩ := compat_quotient H hα hβ hs hK hp hq hpK hqK fun i hi hi' ↦ by
      rw [← (h p hp).2 i hi, ← (h q hq).2 i hi']
      exact hm i (by rwa [(h p hp).1]) (by rwa [(h q hq).1])
    have hrQ := (mem_quotient_iff (hb := hb) (hbf := hbf) hα hβ hs hK).2 ⟨hr, hrK⟩
    exact ⟨r, hrQ, (quotient_le _ hK).2 ⟨hrQ, (mem_quotient_iff hα hβ hs hK).2 ⟨hp, hpK⟩, h1⟩,
      (quotient_le _ hK).2 ⟨hrQ, (mem_quotient_iff hα hβ hs hK).2 ⟨hq, hqK⟩, h2⟩⟩

end TopologyByExample.Forcing.ProductModel
