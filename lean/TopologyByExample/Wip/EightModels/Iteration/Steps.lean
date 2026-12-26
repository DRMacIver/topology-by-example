/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Wip.EightModels.Iteration.Events

/-!
# Pure truth at successors and at limits of uncountable cofinality

At a successor cut, pure truth follows from pure decision for the last iterand. At a limit such
that countable sets of earlier stages are bounded, a countable predense set of pairs deciding the
event lives below an earlier cut.

The construction follows the notes on eight models with a small category cover in pull request 1717
of this repository, written by Codex (OpenAI's AI model) under the direction of David R. MacIver.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.EightModels

open TransitiveModel

namespace GuideData

variable {M : Set ZFSet.{u}} [TransitiveModel M] {D : GuideData M}
  {i j k p q r s t w U U' A : ZFSet.{u}}

/-- There is a countable set of pairs below elements of an event `U` such that every pair below an
element of `U` is compatible with one of them. -/
theorem exists_countable_below (hg : D.Good D.κ) (hk : D.Cut k) (hc : D.TailCCC k) (hU : U ∈ M) :
    ∃ A ∈ M, IsCountableIn M A ∧
      (∀ a ∈ A, ∃ p t, a = ZFSet.pair p t ∧ p ∈ D.conds k ∧ D.Tail k t ∧ D.Below k U p t) ∧
      ∀ c ∈ D.conds k, ∀ w, D.Tail k w → D.Below k U c w → ∃ p t, ZFSet.pair p t ∈ A ∧
        ∃ r ∈ D.conds k, ∃ w', D.Tail k w' ∧ D.Le r c ∧ D.Le r p ∧ w ⊆ w' ∧ t ⊆ w' := by
  have hkM := hk.mem
  have hC := D.conds_mem hk.mem
  let S := ZFSet.pairSep (fun p t ↦ (∀ j ∈ dom t, j ∉ k) ∧ D.Below k U p t) (D.conds k) D.T
  have hS : S ∈ M := pairSep_mem (by unfold Below; gdef D) hC D.patterns.mem
  have hSe : ∀ a ∈ S, ∃ p t, a = ZFSet.pair p t ∧ p ∈ D.conds k ∧ D.Tail k t ∧
      D.Below k U p t := by
    intro a ha
    obtain ⟨p, hp, t, ht, rfl, h, h'⟩ := ZFSet.mem_pairSep.mp ha
    exact ⟨p, t, rfl, hp, ⟨ht, h⟩, h'⟩
  obtain ⟨A, hA, hAS⟩ := exists_selects hg hk.mem hc hS fun a ha ↦
    let ⟨p, t, h, hp, ht, _⟩ := hSe a ha
    ⟨p, t, h, hp, ht⟩
  refine ⟨A, hA, hAS.countable, fun a ha ↦ hSe a (hAS.subset ha), fun c hc w hw hb ↦ ?_⟩
  exact hAS.meets c w (pair_mem_pairSep_iff.mpr ⟨hc, hw.1, hw.2, hb⟩)

/-- The condition which extends `c` by the single entry `e` at the stage `j`. -/
theorem glue_single (hb : D.b ⊆ j) (hj : j ∈ D.κ) (hc : p ∈ D.conds j) {g x : ZFSet.{u}}
    (he : D.Ent j (ZFSet.pair g x)) (ht : t ∈ D.T) (hg : ZFSet.pair j g ∈ t) :
    ∃ c ∈ D.conds (insert j j), restrict c j = p ∧ ZFSet.pair j (ZFSet.pair g x) ∈ c ∧
      Along j c t := by
  have hjM := D.stage_mem hj
  have hem := of_pair_mem (TransitiveModel.trans D.E_mem he)
  have hsM : ({ZFSet.pair j (ZFSet.pair g x)} : ZFSet.{u}) ∈ M :=
    singleton_mem (pair_mem hem.1 hem.2)
  have hm {a e : ZFSet.{u}} (h : ZFSet.pair a e ∈ ({ZFSet.pair j (ZFSet.pair g x)} : ZFSet.{u})) :
      a = j ∧ e = ZFSet.pair g x := ZFSet.pair_inj.mp (ZFSet.mem_singleton.mp h)
  have hk : D.Cut (insert j j) := ⟨insert_mem hjM hjM, ZFSet.isOrdinal_succ (D.κ_ord.mem hj),
    fun a ha ↦ (ZFSet.mem_insert_iff.mp ha).elim (· ▸ hj) (D.κ_ord.isTransitive _ hj ·)⟩
  obtain ⟨h₁, h₂, h₃⟩ := glue_mem (i := j) (k := insert j j) (t := t)
    (q := {ZFSet.pair j (ZFSet.pair g x)}) hb (fun _ h ↦ ZFSet.mem_insert_of_mem _ h) hjM hk hc hsM
    (fun a e h _ ↦ by
      obtain ⟨rfl, rfl⟩ := hm h
      exact ⟨ZFSet.mem_insert _ _, he⟩)
    ⟨fun z hz ↦ ⟨_, _, ZFSet.mem_singleton.mp hz⟩, fun a b c hb hc ↦
      (hm hb).2.trans (hm hc).2.symm⟩ (by
      have hd : dom ({ZFSet.pair j (ZFSet.pair g x)} : ZFSet.{u}) = {j} := by
        ext a
        rw [mem_dom, ZFSet.mem_singleton]
        exact ⟨fun ⟨b, h⟩ ↦ (hm h).1, fun h ↦ ⟨ZFSet.pair g x, ZFSet.mem_singleton.mpr (by rw [h])⟩⟩
      rw [hd]
      exact isCountableIn_singleton hjM) ht fun a e h _ ↦ by
        obtain ⟨rfl, rfl⟩ := hm h
        exact ⟨g, x, rfl, hg⟩
  exact ⟨_, h₁, h₂, pair_mem_graft.mpr (.inr ⟨ZFSet.mem_singleton.mpr rfl, ZFSet.mem_irrefl j⟩), h₃⟩

/-- Comparison of conditions with last stage `j`. -/
theorem le_of_last (hj : ZFSet.IsOrdinal j) {e e' : ZFSet.{u}} (hp : p ∈ D.conds (insert j j))
    (hle : D.Le (restrict q j) (restrict p j)) (he : ZFSet.pair j e ∈ p)
    (he' : ZFSet.pair j e' ∈ q) (h : D.Rel j (restrict q j) e' e) : D.Le q p := by
  have hp' := D.mem_conds.mp hp
  intro a b hab
  rcases ZFSet.mem_insert_iff.mp (hp'.2 (dom_of_mem hab)) with rfl | ha
  · rw [hp'.1.isFunction.2 _ _ _ hab he]
    exact ⟨e', he', h⟩
  · obtain ⟨b', hb', hr⟩ := hle a b (pair_mem_restrict.mpr ⟨hab, ha⟩)
    rw [restrict_restrict' (hj.isTransitive _ ha)] at hr
    exact ⟨b', (pair_mem_restrict.mp hb').1, hr⟩

/-- **Pure truth at a successor.** -/
theorem IsIteration.pureTruth_succ (hD : D.IsIteration) (hb : D.b ⊆ j) (hj : j ∈ D.κ)
    (hjc : D.TailCCC j) (hsc : D.TailCCC (insert j j)) : D.PureTruth j (insert j j) := by
  intro U hU s hs t ht
  have hg := hD.good D.cut_top
  have hjb : j ∉ D.b := fun h ↦ ZFSet.mem_irrefl j (hb h)
  have hjM := D.stage_mem hj
  have hjo := D.κ_ord.mem hj
  have hk : D.Cut (insert j j) := ⟨insert_mem hjM hjM, ZFSet.isOrdinal_succ hjo,
    fun a ha ↦ (ZFSet.mem_insert_iff.mp ha).elim (· ▸ hj) (D.κ_ord.isTransitive _ hj ·)⟩
  have hjcut := D.cut_top.of_mem hj
  have hkM := hk.mem
  have hjk : j ⊆ insert j j := fun _ h ↦ ZFSet.mem_insert_of_mem _ h
  obtain ⟨Q, hQ, -⟩ := (hg.mono hjcut.subset).exists_stage hjcut
  have hI := hD.step j hj hjb Q hQ (hjc.hasCCC hQ)
  obtain ⟨A, hA, hAc, hAe, hAm⟩ := exists_countable_below hg hk hsc hU
  obtain ⟨C, hC, hCκ, hCc, hCd⟩ := countable_stages (D := D) (i := insert j j) hA hAc fun a ha ↦
    let ⟨p, t, h, _, ht, _⟩ := hAe a ha
    ⟨p, t, h, ht⟩
  have hsj : ({j} : ZFSet.{u}) ∈ M := singleton_mem hjM
  obtain ⟨h, hh, hth, hCh⟩ := D.patterns.cover t ht.1 (C ∪ {j}) (union_mem hC hsj)
    (fun a ha ↦ (ZFSet.mem_union.mp ha).elim (hCκ ·) fun ha ↦
      ZFSet.mem_singleton.mp ha ▸ ZFSet.mem_sdiff.mpr ⟨hj, hjb⟩)
    (isCountableIn_union hC hsj hCc (isCountableIn_singleton hjM))
  obtain ⟨g, hgj⟩ := mem_dom.mp (hCh (ZFSet.mem_union.mpr (.inr (ZFSet.mem_singleton.mpr rfl))))
  have hhM := D.patterns_mem hh
  let W := above h (insert j j)
  have hWM : W ∈ M := above_mem hhM hkM
  have hWT : D.Tail (insert j j) W := Tail.above hh hkM
  have hCj := D.conds_mem hjM
  have hrE := ran_mem D.E_mem
  let V := ZFSet.pairSep (fun r e ↦ ∃ c ∈ D.conds (insert j j), restrict c j = r ∧
    ZFSet.pair j e ∈ c ∧ D.Below (insert j j) U c W) (D.conds j) (ran D.E)
  have hV : V ∈ M := pairSep_mem (by unfold Below; gdef D) hCj hrE
  have hVi {r e : ZFSet.{u}} : ZFSet.pair r e ∈ V ↔ ∃ c ∈ D.conds (insert j j), restrict c j = r ∧
      ZFSet.pair j e ∈ c ∧ D.Below (insert j j) U c W := by
    refine pair_mem_pairSep_iff.trans ⟨fun h ↦ h.2.2, fun ⟨c, hc, h₁, h₂, h₃⟩ ↦ ⟨?_, ?_, c, hc, h₁,
      h₂, h₃⟩⟩
    · exact h₁ ▸ restrict_mem_conds (cond_of_mem hc) hjM
    · exact mem_ran.mpr ⟨j, (cond_of_mem hc).subset h₂⟩
  obtain ⟨x, hx, hpure⟩ := hI.pure g (hD.letter h hh j g hgj) V hV
  obtain ⟨s', hs's, hdec⟩ := hpure s (hQ.P_eq ▸ hs)
  obtain ⟨hs', -, hle⟩ := (hQ.le_iff _ _).mp hs's
  obtain ⟨c, hc, hcr, hcj, hca⟩ := glue_single hb hj hs' hx hh hgj
  have hcc := cond_of_mem hc
  have hthj : t ⊆ above h j := by
    rw [← ht.above_eq]
    exact above_mono hth
  have hlast {d : ZFSet.{u}} (hd : d ∈ D.conds (insert j j)) (hdc : D.Le d c) :
      restrict d j ∈ D.conds j ∧ Q.Le (restrict d j) s' ∧ ∃ e, ZFSet.pair j e ∈ d ∧ D.Ent j e ∧
        D.Rel j (restrict d j) e (ZFSet.pair g x) := by
    have h₁ := restrict_mem_conds (cond_of_mem hd) hjM
    obtain ⟨e, he, hr⟩ := hdc j _ hcj
    exact ⟨h₁, (hQ.le_iff _ _).mpr ⟨h₁, hs', hcr ▸ hdc.restrict hjo⟩, e, he,
      (cond_of_mem hd).subset he, hr⟩
  have hfin {X : ZFSet.{u}} (hr : D.Rejects (insert j j) X c W) : D.Wit j (insert j j) X s'
      (above h j) := ⟨c, hc, hcr, hca.above, by rwa [above_above (D.patterns.isFunction h hh) hjk]⟩
  refine ⟨s', hs', hle, above h j, Tail.above hh hjM, hthj, ?_⟩
  rcases hdec with hdec | hdec
  · refine .inr (hfin fun d hd hdc w hwT hwk hWw hbel ↦ ?_)
    rw [below_perp_iff hg hd ⟨hwT, hwk⟩] at hbel
    obtain ⟨h₁, h₂, e, he, hee, hr⟩ := hlast hd hdc
    obtain ⟨q, e', r, e₁, h₃, he', h₄, h₅, h₆, h₇⟩ := hdec _ e h₂ hee hr
    obtain ⟨hq, -, h₃'⟩ := (hQ.le_iff _ _).mp h₃
    obtain ⟨g', x', rfl⟩ := hI.entry e' he'
    obtain ⟨d', hd', hdr, hdj, -⟩ := glue_single hb hj hq he' (hD.guide j hj hjb g' x' he')
      (ZFSet.mem_singleton.mpr rfl)
    obtain ⟨u, hu, rfl, huj, hub⟩ := hVi.mp h₅
    obtain ⟨-, -, h₆'⟩ := (hQ.le_iff _ _).mp h₆
    have hdd : D.Le d' d := le_of_last hjo hd (hdr ▸ h₃') he hdj (hdr ▸ h₄)
    have hdu : D.Le d' u := le_of_last hjo hu (hdr ▸ h₆') huj hdj (hdr ▸ h₇)
    exact hbel d' hd' hdd w hwT hwk (fun _ h ↦ h)
      (hub.mono hg (cond_of_mem hd') (cond_of_mem hu) hdu hWw)
  · refine .inl (hfin fun d hd hdc w hwT hwk hWw hbel ↦ ?_)
    obtain ⟨p, u, hpu, r, hr, w', hw', hrd, hrp, hww', huw'⟩ := hAm d hd w ⟨hwT, hwk⟩ hbel
    obtain ⟨p', u', he, hp', hu', hpb⟩ := hAe _ hpu
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    have huh : u ⊆ h := subset_of_compatible hu' hw'.1 ((hCd _ _ hpu).trans fun a ha ↦
      hCh (ZFSet.mem_union.mpr (.inl ha))) (hWw.trans hww') huw'
    have huW : u ⊆ W := by
      rw [← hu'.above_eq]
      exact above_mono huh
    have hrc := hg.le_trans (cond_of_mem hr) (cond_of_mem hd) hcc hrd hdc
    obtain ⟨h₁, h₂, e, he, hee, hrel⟩ := hlast hr hrc
    exact hdec _ e _ e h₂ hee hrel (hVi.mpr ⟨r, hr, rfl, he,
      hpb.mono hg (cond_of_mem hr) (cond_of_mem hp') hrp huW⟩)
      ((hQ.le_iff _ _).mpr ⟨h₁, h₁, hg.le_refl (cond_of_mem h₁)⟩)
      (hI.refl _ (hQ.P_eq ▸ h₁) e hee)

/-- **Pure truth at uncountable cofinality.** If countable sets of stages below `k` are bounded in
`k`, then pure truth at earlier cuts gives pure truth at `k`. -/
theorem pureTruth_of_bounded (hg : D.Good D.κ) (hk : D.Cut k) (hc : D.TailCCC k)
    (hb : D.b ⊆ i)
    (hbd : ∀ C ∈ M, C ⊆ k → IsCountableIn M C → ∃ j ∈ k, i ⊆ j ∧ C ⊆ j ∧ D.PureTruth i j) :
    D.PureTruth i k := by
  intro U hU s hs t ht
  obtain ⟨A, hA, hAc, hAe, hAm⟩ := exists_countable_below hg hk hc hU
  have hAe' {p t : ZFSet.{u}} (h : ZFSet.pair p t ∈ A) : p ∈ D.conds k ∧ D.Tail k t ∧
      D.Below k U p t := by
    obtain ⟨p', t', he, h'⟩ := hAe _ h
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    exact h'
  have hdA := dom_mem hA
  have hdc {p : ZFSet.{u}} (hp : p ∈ dom A) : p ∈ D.conds k := by
    obtain ⟨t, h⟩ := mem_dom.mp hp
    exact (hAe' h).1
  have hdAc : IsCountableIn M (dom A) := by
    refine countable_of_rel hA hdA hAc (R := fun a p ↦ ∃ t ∈ M, a = ZFSet.pair p t) (by gdef D)
      (fun p hp ↦ ?_) ?_
    · obtain ⟨t, h⟩ := mem_dom.mp hp
      exact ⟨_, h, t, D.patterns_mem (hAe' h).2.1.1, rfl⟩
    · rintro a - p - p' - ⟨t, -, rfl⟩ ⟨t', -, he⟩
      exact (ZFSet.pair_inj.mp he).1
  obtain ⟨j, hj, hij, hCj, hPT⟩ := hbd _ (dom_mem (sUnion_mem hdA)) (fun a ha ↦ by
      obtain ⟨e, he⟩ := mem_dom.mp ha
      obtain ⟨p, hp, hpe⟩ := ZFSet.mem_sUnion.mp he
      exact (D.mem_conds.mp (hdc hp)).2 (dom_of_mem hpe))
    (countable_dom_sUnion hdA hdAc fun p hp ↦ (cond_of_mem (hdc hp)).countable)
  have hjc := hk.of_mem hj
  have hjk : j ⊆ k := hk.ord.isTransitive _ hj
  have hAj {p t : ZFSet.{u}} (h : ZFSet.pair p t ∈ A) : p ∈ D.conds j := by
    refine D.mem_conds.mpr ⟨cond_of_mem (hAe' h).1, fun a ha ↦ hCj ?_⟩
    obtain ⟨e, he⟩ := mem_dom.mp ha
    exact mem_dom.mpr ⟨e, ZFSet.mem_sUnion.mpr ⟨p, dom_of_mem h, he⟩⟩
  obtain ⟨s', hs', hle, t', ht', htt, hw⟩ := hPT A hA s hs t ht
  have hf' := D.patterns.isFunction t' ht'.1
  have hun {w : ZFSet.{u}} (hw : D.Tail k w) (htw : above t' k ⊆ w) :
      D.Tail j (above t' j ∪ w) := by
    have h₁ := Tail.above ht'.1 hjc.mem
    refine ⟨D.patterns.union _ h₁.1 _ hw.1 (isFunction_union (D.patterns.isFunction _ h₁.1)
      (D.patterns.isFunction _ hw.1) fun a b c h h' ↦ ?_), fun a ha ↦ ?_⟩
    · exact (D.patterns.isFunction _ hw.1).2 _ _ _ (htw (pair_mem_above.mpr
        ⟨(pair_mem_above.mp h).1, hw.2 a (dom_of_mem h')⟩)) h'
    · rw [dom_union, ZFSet.mem_union] at ha
      exact ha.elim (h₁.2 a) fun h h' ↦ hw.2 a h (hjk h')
  refine ⟨s', hs', hle, t', ht', htt, hw.imp ?_ ?_⟩ <;> rintro ⟨q, hq, hqs, ha, hr⟩ <;>
    refine ⟨q, conds_mono hjk hq, hqs, ha, fun c hc hcq w hwT hwk htw hbel ↦ ?_⟩ <;>
    have hqc := cond_of_mem hq <;> have hcc := cond_of_mem hc <;>
    have hcj := restrict_mem_conds hcc hjc.mem <;>
    have hcjq := (le_restrict_iff hjc.ord (D.mem_conds.mp hq).2).mpr hcq
  · obtain ⟨p, u, hpu, r, hr', w', hw', hrc, hrp, hww', huw'⟩ := hAm c hc w ⟨hwT, hwk⟩ hbel
    have hW := hun hw' (htw.trans hww')
    have hrr := cond_of_mem hr'
    refine hr _ (restrict_mem_conds hrr hjc.mem) (hg.le_trans (hrr.restrict hjc.mem)
      (hcc.restrict hjc.mem) hqc (hrc.restrict hjc.ord) hcjq) _ hW.1 hW.2
      (fun _ h ↦ ZFSet.mem_union.mpr (.inl h)) ⟨p, hAj hpu, u, (hAe' hpu).2.1.1, hpu,
        (le_restrict_iff hjc.ord (D.mem_conds.mp (hAj hpu)).2).mpr hrp,
        fun _ h ↦ ZFSet.mem_union.mpr (.inr (huw' h))⟩
  · rw [below_perp_iff hg hc ⟨hwT, hwk⟩] at hbel
    have hW := hun ⟨hwT, hwk⟩ htw
    have h₁ := hr _ hcj hcjq _ hW.1 hW.2 fun _ h ↦ ZFSet.mem_union.mpr (.inl h)
    rw [below_perp_iff hg hcj hW] at h₁
    unfold Rejects at h₁
    push Not at h₁
    obtain ⟨p', hp', h₂, w', hw', hwj, h₃, p, hp, u, hu, hpu, h₄, h₅⟩ := h₁
    obtain ⟨h₆, h₇, -, h₈⟩ := (hg.mono hk.subset).attach hk (hb.trans hij) hjk hjc.mem hjc.ord hc
      hp' h₂
    have hwk' := Tail.above hw' hk.mem
    refine hbel _ h₆ h₈ _ hwk'.1 hwk'.2 ?_ ((hAe' hpu).2.2.mono hg (cond_of_mem h₆)
      (cond_of_mem hp) ((le_restrict_iff hjc.ord (D.mem_conds.mp hp).2).mp (h₇.symm ▸ h₄)) ?_)
    · rw [← Tail.above_eq ⟨hwT, hwk⟩]
      exact above_mono fun _ h ↦ h₃ (ZFSet.mem_union.mpr (.inr h))
    · rw [← (hAe' hpu).2.1.above_eq]
      exact above_mono h₅

end GuideData

end TopologyByExample.Forcing.EightModels

end
