/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CaptureWideModels.IndExtFanStep
public import TopologyByExample.Forcing.CaptureTheta.BoolEval

/-!
# Completion of the Case 1 Laver-fan (`L`) successor step on `IndExtState`

Completes `IndExtState.step_fan` on top of the committed `IndExtFanStep.lean`:

1. `IsPointwiseEvalRk`, `read_countable_set_name`, `evalLaverNice_mem_fanPoset_zero`,
   and `evalLaverNice_mem_fanPoset`.
2. `coupleFanFilter_directed`.
3. `fan_winning_tree_hit` and `coupleFanFilter_isElemGeneric`.
4. `G₀'_elem_eq_couple_fan`, `indGenAt_fan_step`, `elemExtAt_fan_step`,
   `hasIndExt_fan_step`, and `IndExtState.step_fan`.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureWideModels

open TransitiveModel CaptureVertices CaptureTraces CaptureStart CapturePatterns
open CaptureWide CaptureIteration CaptureIteration.Plan CaptureTheta CaptureFan
open CaptureBorelStep CaptureRank TagPartition Tools

variable {s : WideSource.{u}} {c : Construction s.ground.carrier}
  {P_tag : TagPartition s.middle} {δ θ : ZFSet.{u}}

/-! ### 1. Pointwise evaluation rank, uniform code graph, and `evalLaverNice_mem_fanPoset` -/

/-- Local definability helper for `ne = normElem one r`. -/
private theorem def_normElem_eq_ff {W : Set ZFSet.{u}} [TransitiveModel W]
    {one : ZFSet.{u}} (h1m : one ∈ W) :
    Definable2 W fun ne r ↦ ne = normElem one r := by
  have _ : (∅ : ZFSet.{u}) ∈ W := empty_mem W
  have h : Definable2 W fun ne r ↦
      (r = one ∧ ∀ x ∈ W, x ∉ ne) ∨ (r ≠ one ∧ ∀ x ∈ W, x ∈ ne ↔ x = r) := by zfdef
  refine h.of_iff fun ρ hρ ↦ by
    unfold normElem
    by_cases he : ρ 1 = one
    · simp only [he, ↓reduceIte, true_and, ne_eq, not_true_eq_false, false_and, or_false]
      exact ⟨fun hall ↦ ZFSet.ext fun x ↦
          ⟨fun hx ↦ (hall x (TransitiveModel.trans (M := W) (hρ 0) hx) hx).elim,
           fun hx ↦ (ZFSet.notMem_empty x hx).elim⟩,
        fun h0 x _ hx ↦ ZFSet.notMem_empty x (h0 ▸ hx)⟩
    · simp only [he, ↓reduceIte, false_and, ne_eq, not_false_eq_true, true_and, false_or]
      exact ⟨fun hall ↦ ZFSet.ext fun x ↦ by
          by_cases hx : x ∈ W
          · exact (hall x hx).trans ZFSet.mem_singleton.symm
          · exact ⟨fun h' ↦ (hx (TransitiveModel.trans (M := W) (hρ 0) h')).elim,
              fun h' ↦ (hx ((ZFSet.mem_singleton.mp h') ▸ hρ 1)).elim⟩,
        fun h0 x _ ↦ by rw [h0, ZFSet.mem_singleton]⟩

/-- Local membership helper for `normElem one r ∈ W`. -/
private theorem normElem_mem_ff {W : Set ZFSet.{u}} [TransitiveModel W]
    {one r : ZFSet.{u}} (hr : r ∈ W) : normElem one r ∈ W := by
  unfold normElem; split_ifs
  · exact empty_mem W
  · exact singleton_mem hr

/-- A Kuratowski pair tagged with `zfNat 2` is distinct from `zfNat 0` and `zfNat 1`. -/
private theorem pair_two_ne_zfNat {x : ZFSet.{u}} :
    ZFSet.pair (zfNat 2) x ≠ zfNat 0 ∧ ZFSet.pair (zfNat 2) x ≠ zfNat 1 := by
  constructor
  · intro he
    have hm : ({zfNat.{u} 2} : ZFSet.{u}) ∈ zfNat.{u} 0 :=
      he ▸ (ZFSet.mem_pair.mpr (.inl rfl) : ({zfNat.{u} 2} : ZFSet.{u}) ∈ _)
    exact ZFSet.notMem_empty _ hm
  · intro he
    have hm : ({zfNat.{u} 2} : ZFSet.{u}) ∈ zfNat.{u} 1 :=
      he ▸ (ZFSet.mem_pair.mpr (.inl rfl) : ({zfNat.{u} 2} : ZFSet.{u}) ∈ _)
    have hs : ({zfNat.{u} 2} : ZFSet.{u}) = ∅ := by simpa [zfNat] using hm
    exact ZFSet.notMem_empty (zfNat.{u} 2) (hs ▸ ZFSet.mem_singleton.mpr rfl)

/-- Purely bounded `Δ₀` witness asserting that a deterministic Borel code `C`
of arity `k` evaluates at tuple `y` to boolean value `b ∈ {0, 1}` along a
well-founded rank function `rk : D → α`. -/
def IsPointwiseEvalRk (H : Set ZFSet.{u}) (C k y b : ZFSet.{u}) : Prop :=
  ∃ D ∈ H, ∃ α ∈ H, ∃ f ∈ H, ∃ rk ∈ H,
    α.IsOrdinal ∧ ZFSet.IsFunc D (zfNat 2) f ∧ ZFSet.IsFunc D α rk ∧
    ∅ ∈ D ∧ ZFSet.pair ∅ b ∈ f ∧
    ∀ t ∈ D,
      (∃ i ∈ k, ∃ j ∈ ZFSet.omega.{u}, ∃ v ∈ ZFSet.omega.{u},
        ZFSet.pair t (ZFSet.pair (zfNat 2) (ZFSet.pair i (ZFSet.pair j v))) ∈ C ∧
        ((apply (apply y i) j = v ∧ ZFSet.pair t (zfNat 1) ∈ f) ∨
         (apply (apply y i) j ≠ v ∧ ZFSet.pair t (zfNat 0) ∈ f))) ∨
      (ZFSet.pair t (zfNat 0) ∈ C ∧
        ∃ t' ∈ D, t' = snocSeq t (zfNat 0) ∧
          (∃ γ ∈ α, ∃ γ' ∈ γ, ZFSet.pair t γ ∈ rk ∧ ZFSet.pair t' γ' ∈ rk) ∧
          ((ZFSet.pair t (zfNat 1) ∈ f ∧ ZFSet.pair t' (zfNat 0) ∈ f) ∨
           (ZFSet.pair t (zfNat 0) ∈ f ∧ ZFSet.pair t' (zfNat 1) ∈ f))) ∨
      (ZFSet.pair t (zfNat 1) ∈ C ∧
        (∀ m ∈ ZFSet.omega.{u}, ∃ t' ∈ D, t' = snocSeq t m ∧
          ∃ γ ∈ α, ∃ γ' ∈ γ, ZFSet.pair t γ ∈ rk ∧ ZFSet.pair t' γ' ∈ rk) ∧
        ((ZFSet.pair t (zfNat 1) ∈ f ∧
            ∃ m ∈ ZFSet.omega.{u}, ZFSet.pair (snocSeq t m) (zfNat 1) ∈ f) ∨
         (ZFSet.pair t (zfNat 0) ∈ f ∧
            ∀ m ∈ ZFSet.omega.{u}, ZFSet.pair (snocSeq t m) (zfNat 0) ∈ f)))

/-- Equivalence of `IsPointwiseEvalRk` and `evalCodeOn` whenever `HasEval` holds. -/
theorem evalCodeOn_iff_pointwiseEvalRk {W : Set ZFSet.{u}} [TransitiveModel W] {n : ℕ}
    {C A y : ZFSet.{u}}
    (hEv : HasEval W (cantorRealsIn W) (zfNat n) C A)
    (hy : y ∈ tuples W (cantorRealsIn W) (zfNat n)) :
    evalCodeOn W n C y ↔ IsPointwiseEvalRk W C (zfNat n) y (zfNat 1) := by
  have hEv0 := hEv
  obtain ⟨_, hdet, E, hEm, α, hαm, r, hrm, hce, hd0, hEA⟩ := hEv
  rw [evalCodeOn_iff_of_hasEval hEv0]
  have hne01 : zfNat.{u} 0 ≠ zfNat.{u} 1 := fun h ↦ by have := zfNat_injective h; omega
  have h02 : zfNat.{u} 0 ∈ zfNat.{u} 2 := zfNat_mem_iff.mpr (by decide)
  have h12 : zfNat.{u} 1 ∈ zfNat.{u} 2 := zfNat_mem_iff.mpr (by decide)
  have hr_func : ZFSet.IsFunc (dom E) α r :=
    ⟨fun z hz ↦ by
        obtain ⟨a, b, rfl⟩ := hce.rFun.1 z hz
        have ha : a ∈ dom E := hce.dom_eq ▸ mem_dom.mpr ⟨b, hz⟩
        exact ZFSet.pair_mem_prod.mpr ⟨ha, apply_eq_of_mem hce.rFun hz ▸ hce.rank_mem a ha⟩,
     fun a ha ↦ by
        obtain ⟨b, hb⟩ := mem_dom.mp (hce.dom_eq.symm ▸ ha)
        exact ⟨b, hb, fun b' hb' ↦ hce.rFun.2 a b' b hb' hb⟩⟩
  have hdec_pair : ∀ {t t'}, t ∈ dom E → t' ∈ dom E → apply r t' ∈ apply r t →
      ∃ γ ∈ α, ∃ γ' ∈ γ, ZFSet.pair t γ ∈ r ∧ ZFSet.pair t' γ' ∈ r := fun {t t'} ht ht' hlt ↦
    ⟨apply r t, hce.rank_mem t ht, apply r t', hlt,
      pair_apply_mem hce.rFun (hce.dom_eq.symm ▸ ht),
      pair_apply_mem hce.rFun (hce.dom_eq.symm ▸ ht')⟩
  constructor
  · intro hyA
    let D := dom E
    have hDm : D ∈ W := dom_mem hEm
    have h2m : zfNat.{u} 2 ∈ W := TransitiveModel.trans (M := W) omega_mem (zfNat_mem_omega 2)
    have hdef_f : Definable1 W fun p ↦ ∃ t ∈ D,
        (y ∈ apply E t ∧ p = ZFSet.pair t (zfNat 1)) ∨
        (y ∉ apply E t ∧ p = ZFSet.pair t (zfNat 0)) := by
      have _ : zfNat.{u} 0 ∈ W := empty_mem W
      have _ : zfNat.{u} 1 ∈ W := TransitiveModel.trans (M := W) omega_mem (zfNat_mem_omega 1)
      have _ : y ∈ W := TransitiveModel.trans (tuples_mem _ cantorRealsIn_mem _
        (TransitiveModel.trans (M := W) omega_mem (zfNat_mem_omega n))) hy
      have h : Definable1 W fun p ↦ ∃ t ∈ D, ∃ B ∈ W, B = apply E t ∧
          ((y ∈ B ∧ p = ZFSet.pair t (zfNat 1)) ∨
           (y ∉ B ∧ p = ZFSet.pair t (zfNat 0))) := by zfdef [def_app]
      refine h.of_iff fun _ _ ↦ exists_congr fun t ↦ and_congr_right fun ht ↦
        ⟨fun ⟨_, _, hB, hr⟩ ↦ hB ▸ hr,
         fun hr ↦ ⟨_, apply_mem hEm (TransitiveModel.trans (M := W) hDm ht), rfl, hr⟩⟩
    let f := ZFSet.sep (fun p ↦ ∃ t ∈ D,
        (y ∈ apply E t ∧ p = ZFSet.pair t (zfNat 1)) ∨
        (y ∉ apply E t ∧ p = ZFSet.pair t (zfNat 0))) (ZFSet.prod D (zfNat 2))
    have hfm : f ∈ W := sep_mem_of_definable hdef_f (prod_mem hDm h2m)
    have hff : ZFSet.IsFunc D (zfNat 2) f := ⟨ZFSet.sep_subset, fun t ht ↦ by
      by_cases hyt : y ∈ apply E t
      · refine ⟨zfNat 1, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨ht, h12⟩,
            t, ht, .inl ⟨hyt, rfl⟩⟩, fun b hb ↦ ?_⟩
        obtain ⟨_, _, h1 | h0⟩ := (ZFSet.mem_sep.mp hb).2
        · exact (ZFSet.pair_inj.mp h1.2).2
        · exact (h0.1 ((ZFSet.pair_inj.mp h0.2).1 ▸ hyt)).elim
      · refine ⟨zfNat 0, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨ht, h02⟩,
            t, ht, .inr ⟨hyt, rfl⟩⟩, fun b hb ↦ ?_⟩
        obtain ⟨_, _, h1 | h0⟩ := (ZFSet.mem_sep.mp hb).2
        · exact (hyt ((ZFSet.pair_inj.mp h1.2).1 ▸ h1.1)).elim
        · exact (ZFSet.pair_inj.mp h0.2).2⟩
    have hf1_iff : ∀ t ∈ D, ZFSet.pair t (zfNat 1) ∈ f ↔ y ∈ apply E t := fun t ht ↦ by
      rw [ZFSet.mem_sep]; constructor
      · rintro ⟨_, _, _, ⟨hy', he⟩ | ⟨_, he⟩⟩
        · exact (ZFSet.pair_inj.mp he).1 ▸ hy'
        · exact (hne01 (ZFSet.pair_inj.mp he).2.symm).elim
      · intro hy'; exact ⟨ZFSet.pair_mem_prod.mpr ⟨ht, h12⟩, t, ht, .inl ⟨hy', rfl⟩⟩
    have hf0_iff : ∀ t ∈ D, ZFSet.pair t (zfNat 0) ∈ f ↔ y ∉ apply E t := fun t ht ↦ by
      rw [ZFSet.mem_sep]; constructor
      · rintro ⟨_, _, _, ⟨_, he⟩ | ⟨hy', he⟩⟩
        · exact (hne01 (ZFSet.pair_inj.mp he).2).elim
        · exact (ZFSet.pair_inj.mp he).1 ▸ hy'
      · intro hy'; exact ⟨ZFSet.pair_mem_prod.mpr ⟨ht, h02⟩, t, ht, .inr ⟨hy', rfl⟩⟩
    refine ⟨D, hDm, α, hαm, f, hfm, r, hrm, hce.ord, hff, hr_func, hd0,
      (hf1_iff ∅ hd0).mpr (hEA ▸ hyA), fun t ht ↦ ?_⟩
    rcases hce.node t ht with
      ⟨i, hi, j, hj, v, hv, hCt, hEt⟩ | ⟨hCt, ht', hdec, hEt⟩ | ⟨hCt, hall, hEt⟩
    · refine .inl ⟨i, hi, j, hj, v, hv, hCt, ?_⟩
      by_cases hval : apply (apply y i) j = v
      · exact .inl ⟨hval, (hf1_iff t ht).mpr (by rw [hEt]; exact ZFSet.mem_sep.mpr ⟨hy, hval⟩)⟩
      · exact .inr ⟨hval, (hf0_iff t ht).mpr fun h ↦ by
          rw [hEt] at h; exact hval (ZFSet.mem_sep.mp h).2⟩
    · refine .inr (.inl ⟨hCt, snocSeq t (zfNat 0), ht', rfl, hdec_pair ht ht' hdec, ?_⟩)
      by_cases hval : y ∈ apply E (snocSeq t (zfNat 0))
      · exact .inr ⟨(hf0_iff t ht).mpr fun h ↦ (ZFSet.mem_sdiff.mp (hEt ▸ h)).2 hval,
          (hf1_iff _ ht').mpr hval⟩
      · exact .inl ⟨(hf1_iff t ht).mpr (hEt ▸ ZFSet.mem_sdiff.mpr ⟨hy, hval⟩),
          (hf0_iff _ ht').mpr hval⟩
    · refine .inr (.inr ⟨hCt, fun m hm ↦
        ⟨snocSeq t m, (hall m hm).1, rfl, hdec_pair ht (hall m hm).1 (hall m hm).2⟩, ?_⟩)
      by_cases hex : ∃ m ∈ ZFSet.omega.{u}, y ∈ apply E (snocSeq t m)
      · obtain ⟨m, hm, hym⟩ := hex
        exact .inl ⟨(hf1_iff t ht).mpr (hEt ▸ ZFSet.mem_sep.mpr ⟨hy, m, hm, hym⟩),
          m, hm, (hf1_iff _ (hall m hm).1).mpr hym⟩
      · push Not at hex
        exact .inr ⟨(hf0_iff t ht).mpr fun h ↦
            let ⟨m, hm, hym⟩ := (ZFSet.mem_sep.mp (hEt ▸ h)).2; hex m hm hym,
          fun m hm ↦ (hf0_iff _ (hall m hm).1).mpr (hex m hm)⟩
  · rintro ⟨D, _, αf, _, f, _, rk, _, _, hff, _, hd0D, hfb0, hnode⟩
    have haux : ∀ γ, γ ∈ α → ∀ t ∈ dom E, apply r t = γ →
        ∀ hD : t ∈ D, (ZFSet.pair t (zfNat 1) ∈ f → y ∈ apply E t) ∧
          (ZFSet.pair t (zfNat 0) ∈ f → y ∉ apply E t) := by
      intro γ
      induction γ using ZFSet.inductionOn with
      | h γ ih =>
        intro hγα t htE htγ htD
        rcases hce.node t htE with
          ⟨i, _, j, _, v, _, hCt, hEt⟩ | ⟨hCt, ht'E, hlt, hEt⟩ | ⟨hCt, hall, hEt⟩
        · rcases hnode t htD with
            ⟨i', _, j', _, v', _, hCt', hval⟩ | ⟨hCt', _⟩ | ⟨hCt', _⟩
          · obtain ⟨_, he2⟩ := ZFSet.pair_inj.mp (hdet t _ _ hCt hCt')
            obtain ⟨rfl, he3⟩ := ZFSet.pair_inj.mp he2
            obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he3
            rw [hEt, cylSet, ZFSet.mem_sep]
            rcases hval with ⟨hv, hf1⟩ | ⟨hv, hf0⟩
            · exact ⟨fun _ ↦ ⟨hy, hv⟩, fun hf0 ↦
                (hne01 ((isFunction_of_isFunc hff).2 t _ _ hf0 hf1)).elim⟩
            · exact ⟨fun hf1 ↦ (hne01 ((isFunction_of_isFunc hff).2 t _ _ hf0 hf1)).elim,
                fun _ h ↦ hv h.2⟩
          · exact (pair_two_ne_zfNat.1 (hdet t _ _ hCt hCt')).elim
          · exact (pair_two_ne_zfNat.2 (hdet t _ _ hCt hCt')).elim
        · rcases hnode t htD with
            ⟨_, _, _, _, _, _, hCt', _⟩ | ⟨hCt', t', ht'D, rfl, _, hval⟩ | ⟨hCt', _⟩
          · exact (pair_two_ne_zfNat.1 (hdet t _ _ hCt' hCt)).elim
          · rw [htγ] at hlt
            obtain ⟨ih1, ih0⟩ := ih _ hlt (hce.ord.isTransitive γ hγα hlt)
              _ ht'E rfl ht'D
            rw [hEt, CaptureTraces.mem_neg]
            rcases hval with ⟨hf1, hf0'⟩ | ⟨hf0, hf1'⟩
            · exact ⟨fun _ ↦ ⟨hy, ih0 hf0'⟩, fun hf0 ↦
                (hne01 ((isFunction_of_isFunc hff).2 t _ _ hf0 hf1)).elim⟩
            · exact ⟨fun hf1 ↦ (hne01 ((isFunction_of_isFunc hff).2 t _ _ hf0 hf1)).elim,
                fun _ h ↦ h.2 (ih1 hf1')⟩
          · have he01 : zfNat.{u} 0 = zfNat.{u} 1 := hdet t _ _ hCt hCt'
            exact (hne01 he01).elim
        · rcases hnode t htD with
            ⟨_, _, _, _, _, _, hCt', _⟩ | ⟨hCt', _⟩ | ⟨hCt', hallD, hval⟩
          · exact (pair_two_ne_zfNat.2 (hdet t _ _ hCt' hCt)).elim
          · exact (hne01 (hdet t _ _ hCt' hCt)).elim
          · rw [hEt, ZFSet.mem_sep]
            have hih : ∀ m ∈ ZFSet.omega.{u},
                (ZFSet.pair (snocSeq t m) (zfNat 1) ∈ f → y ∈ apply E (snocSeq t m)) ∧
                (ZFSet.pair (snocSeq t m) (zfNat 0) ∈ f → y ∉ apply E (snocSeq t m)) :=
              fun m hm ↦ by
                obtain ⟨ht'E, hlt⟩ := hall m hm
                obtain ⟨t', ht'D, rfl, _⟩ := hallD m hm
                rw [htγ] at hlt
                exact ih _ hlt (hce.ord.isTransitive γ hγα hlt) _ ht'E rfl ht'D
            rcases hval with ⟨hf1, m, hm, hfm1⟩ | ⟨hf0, hall0⟩
            · exact ⟨fun _ ↦ ⟨hy, m, hm, (hih m hm).1 hfm1⟩, fun hf0 ↦
                (hne01 ((isFunction_of_isFunc hff).2 t _ _ hf0 hf1)).elim⟩
            · exact ⟨fun hf1 ↦ (hne01 ((isFunction_of_isFunc hff).2 t _ _ hf0 hf1)).elim,
                fun _ ⟨_, m, hm, hym⟩ ↦ (hih m hm).2 (hall0 m hm) hym⟩
    exact hEA ▸ (haux (apply r ∅) (hce.rank_mem ∅ hd0) ∅ hd0 rfl hd0D).1 hfb0

/-- Countable `HasEval` yields a countable `IsPointwiseEvalRk` witness lying in
`heredCardLtIn W θ` whenever `θ` is regular with `aleph1In W ∈ θ` and
`y ∈ heredCardLtIn W θ`. -/
theorem pointwiseEvalRk_in_HTheta {W : Set ZFSet.{u}} [TransitiveModel W]
    {θ : ZFSet.{u}} (hθW : θ ∈ W) (hθReg : IsRegularCardinalIn W θ)
    (h1θ : aleph1In W ∈ θ) {n : ℕ} {C A y : ZFSet.{u}}
    (hEv : HasEval W (cantorRealsIn W) (zfNat n) C A)
    (hy : y ∈ tuples W (cantorRealsIn W) (zfNat n))
    (hpt : evalCodeOn W n C y) :
    IsPointwiseEvalRk { z | z ∈ heredCardLtIn W θ } C (zfNat n) y (zfNat 1) := by
  have hωθ := omega_mem_of_aleph1_mem hθReg h1θ
  have hH := heredCardLtIn_isTransitive hθW hθReg.1
  obtain ⟨E, hEm, α₀, hα₀, rk, hrkm, hce, hd0, hEA⟩ := hasEval_countable_rank hEv
  have hα₀m : α₀ ∈ W := TransitiveModel.trans (M := W) aleph1In_mem hα₀
  have hEv' : HasEval W (cantorRealsIn W) (zfNat n) C A :=
    ⟨hEv.1, hEv.2.1, E, hEm, α₀, hα₀m, rk, hrkm, hce, hd0, hEA⟩
  have hne01 : zfNat.{u} 0 ≠ zfNat.{u} 1 := fun h ↦ by have := zfNat_injective h; omega
  have h02 : zfNat.{u} 0 ∈ zfNat.{u} 2 := zfNat_mem_iff.mpr (by decide)
  have h12 : zfNat.{u} 1 ∈ zfNat.{u} 2 := zfNat_mem_iff.mpr (by decide)
  let D := dom E
  have hDm : D ∈ W := dom_mem hEm
  have hr_func : ZFSet.IsFunc D α₀ rk :=
    ⟨fun z hz ↦ by
        obtain ⟨a, b, rfl⟩ := hce.rFun.1 z hz
        have ha : a ∈ D := show a ∈ dom E by rw [← hce.dom_eq]; exact mem_dom.mpr ⟨b, hz⟩
        have hba : apply rk a = b := apply_eq_of_mem hce.rFun hz
        exact ZFSet.pair_mem_prod.mpr ⟨ha, hba ▸ hce.rank_mem a ha⟩,
     fun a ha ↦ by
        have had : a ∈ dom rk := by rw [hce.dom_eq]; exact ha
        obtain ⟨b, hb⟩ := mem_dom.mp had
        exact ⟨b, hb, fun b' hb' ↦ hce.rFun.2 a b' b hb' hb⟩⟩
  have hdec_pair : ∀ {t t'}, t ∈ D → t' ∈ D → apply rk t' ∈ apply rk t →
      ∃ γ ∈ α₀, ∃ γ' ∈ γ, ZFSet.pair t γ ∈ rk ∧ ZFSet.pair t' γ' ∈ rk := fun {t t'} ht ht' hlt ↦
    ⟨apply rk t, hce.rank_mem t ht, apply rk t', hlt,
      pair_apply_mem hce.rFun (hce.dom_eq.symm ▸ ht),
      pair_apply_mem hce.rFun (hce.dom_eq.symm ▸ ht')⟩
  have hDsub : D ⊆ finSeqs ZFSet.omega.{u} := fun t ht ↦ by
    rcases hce.node t ht with
      ⟨_, _, _, _, _, _, hCt, _⟩ | ⟨hCt, _⟩ | ⟨hCt, _⟩ <;>
      exact (ZFSet.pair_mem_prod.mp (hEv.1 hCt)).1
  have hfsH := finSeqs_mem_heredCardLtIn hθW hθReg hωθ (omega_mem_heredCardLtIn hθW hθReg.1 hωθ)
  have hDH : D ∈ heredCardLtIn W θ := subset_mem_heredCardLtIn_of_mem hθW hθReg.1 hDm hfsH hDsub
  have hα₀H : α₀ ∈ heredCardLtIn W θ :=
    ordinal_mem_heredCardLtIn hθW hθReg.1 (hθReg.1.1.isTransitive.mem_trans hα₀ h1θ)
  have h2H : zfNat.{u} 2 ∈ heredCardLtIn W θ :=
    hH _ (omega_mem_heredCardLtIn hθW hθReg.1 hωθ) (zfNat_mem_omega 2)
  have hrkH : rk ∈ heredCardLtIn W θ :=
    subset_mem_heredCardLtIn_of_mem hθW hθReg.1 hrkm
      (prod_mem_heredCardLtIn hθW hθReg hωθ hDH hα₀H) hr_func.1
  have h2m : zfNat.{u} 2 ∈ W := TransitiveModel.trans (M := W) omega_mem (zfNat_mem_omega 2)
  let f := ZFSet.sep (fun p ↦ ∃ t ∈ D,
      (y ∈ apply E t ∧ p = ZFSet.pair t (zfNat 1)) ∨
      (y ∉ apply E t ∧ p = ZFSet.pair t (zfNat 0))) (ZFSet.prod D (zfNat 2))
  have hfm : f ∈ W := by
    have _ : zfNat.{u} 0 ∈ W := empty_mem W
    have _ : zfNat.{u} 1 ∈ W := TransitiveModel.trans (M := W) omega_mem (zfNat_mem_omega 1)
    have _ : y ∈ W := TransitiveModel.trans (tuples_mem _ cantorRealsIn_mem _
      (TransitiveModel.trans (M := W) omega_mem (zfNat_mem_omega n))) hy
    have h : Definable1 W fun p ↦ ∃ t ∈ D, ∃ B ∈ W, B = apply E t ∧
        ((y ∈ B ∧ p = ZFSet.pair t (zfNat 1)) ∨
         (y ∉ B ∧ p = ZFSet.pair t (zfNat 0))) := by zfdef [def_app]
    refine sep_mem_of_definable (h.of_iff fun _ _ ↦ exists_congr fun t ↦
      and_congr_right fun ht ↦
        ⟨fun ⟨_, _, hB, hr⟩ ↦ hB ▸ hr,
         fun hr ↦ ⟨_, apply_mem hEm (TransitiveModel.trans (M := W) hDm ht), rfl, hr⟩⟩)
      (prod_mem hDm h2m)
  have hfH : f ∈ heredCardLtIn W θ :=
    subset_mem_heredCardLtIn_of_mem hθW hθReg.1 hfm
      (prod_mem_heredCardLtIn hθW hθReg hωθ hDH h2H) ZFSet.sep_subset
  have hff : ZFSet.IsFunc D (zfNat 2) f := ⟨ZFSet.sep_subset, fun t ht ↦ by
    by_cases hyt : y ∈ apply E t
    · refine ⟨zfNat 1, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨ht, h12⟩,
          t, ht, .inl ⟨hyt, rfl⟩⟩, fun b hb ↦ ?_⟩
      obtain ⟨_, _, h1 | h0⟩ := (ZFSet.mem_sep.mp hb).2
      · exact (ZFSet.pair_inj.mp h1.2).2
      · exact (h0.1 ((ZFSet.pair_inj.mp h0.2).1 ▸ hyt)).elim
    · refine ⟨zfNat 0, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨ht, h02⟩,
          t, ht, .inr ⟨hyt, rfl⟩⟩, fun b hb ↦ ?_⟩
      obtain ⟨_, _, h1 | h0⟩ := (ZFSet.mem_sep.mp hb).2
      · exact (hyt ((ZFSet.pair_inj.mp h1.2).1 ▸ h1.1)).elim
      · exact (ZFSet.pair_inj.mp h0.2).2⟩
  have hf1_iff : ∀ t ∈ D, ZFSet.pair t (zfNat 1) ∈ f ↔ y ∈ apply E t := fun t ht ↦ by
    rw [ZFSet.mem_sep]; constructor
    · rintro ⟨_, _, _, ⟨hy', he⟩ | ⟨_, he⟩⟩
      · exact (ZFSet.pair_inj.mp he).1 ▸ hy'
      · exact (hne01 (ZFSet.pair_inj.mp he).2.symm).elim
    · intro hy'; exact ⟨ZFSet.pair_mem_prod.mpr ⟨ht, h12⟩, t, ht, .inl ⟨hy', rfl⟩⟩
  have hf0_iff : ∀ t ∈ D, ZFSet.pair t (zfNat 0) ∈ f ↔ y ∉ apply E t := fun t ht ↦ by
    rw [ZFSet.mem_sep]; constructor
    · rintro ⟨_, _, _, ⟨_, he⟩ | ⟨hy', he⟩⟩
      · exact (hne01 (ZFSet.pair_inj.mp he).2).elim
      · exact (ZFSet.pair_inj.mp he).1 ▸ hy'
    · intro hy'; exact ⟨ZFSet.pair_mem_prod.mpr ⟨ht, h02⟩, t, ht, .inr ⟨hy', rfl⟩⟩
  have hyA : y ∈ A := (evalCodeOn_iff_of_hasEval hEv').mp hpt
  exact ⟨D, hDH, α₀, hα₀H, f, hfH, rk, hrkH, hce.ord, hff, hr_func, hd0,
    (hf1_iff ∅ hd0).mpr (hEA ▸ hyA), fun t ht ↦ by
      rcases hce.node t ht with
        ⟨i, hi, j, hj, v, hv, hCt, hEt⟩ | ⟨hCt, ht', hdec, hEt⟩ | ⟨hCt, hall, hEt⟩
      · refine .inl ⟨i, hi, j, hj, v, hv, hCt, ?_⟩
        by_cases hval : apply (apply y i) j = v
        · exact .inl ⟨hval, (hf1_iff t ht).mpr (by rw [hEt]; exact ZFSet.mem_sep.mpr ⟨hy, hval⟩)⟩
        · exact .inr ⟨hval, (hf0_iff t ht).mpr fun h ↦ by
            rw [hEt] at h; exact hval (ZFSet.mem_sep.mp h).2⟩
      · refine .inr (.inl ⟨hCt, snocSeq t (zfNat 0), ht', rfl, hdec_pair ht ht' hdec, ?_⟩)
        by_cases hval : y ∈ apply E (snocSeq t (zfNat 0))
        · exact .inr ⟨(hf0_iff t ht).mpr fun h ↦ (ZFSet.mem_sdiff.mp (hEt ▸ h)).2 hval,
            (hf1_iff _ ht').mpr hval⟩
        · exact .inl ⟨(hf1_iff t ht).mpr (hEt ▸ ZFSet.mem_sdiff.mpr ⟨hy, hval⟩),
            (hf0_iff _ ht').mpr hval⟩
      · refine .inr (.inr ⟨hCt, fun m hm ↦
          ⟨snocSeq t m, (hall m hm).1, rfl, hdec_pair ht (hall m hm).1 (hall m hm).2⟩, ?_⟩)
        by_cases hex : ∃ m ∈ ZFSet.omega.{u}, y ∈ apply E (snocSeq t m)
        · obtain ⟨m, hm, hym⟩ := hex
          exact .inl ⟨(hf1_iff t ht).mpr (hEt ▸ ZFSet.mem_sep.mpr ⟨hy, m, hm, hym⟩),
            m, hm, (hf1_iff _ (hall m hm).1).mpr hym⟩
        · push Not at hex
          exact .inr ⟨(hf0_iff t ht).mpr fun h ↦
              let ⟨m, hm, hym⟩ := (ZFSet.mem_sep.mp (hEt ▸ h)).2; hex m hm hym,
            fun m hm ↦ (hf0_iff _ (hall m hm).1).mpr (hex m hm)⟩⟩

/-- Every `τ ∈ laverNiceB M P le` over a ccc poset is countable in `M`. -/
theorem isCountableIn_laverNiceB {M : CTM.{u}}
    {P : ForcingPoset M.carrier} (hccc : HasCCC M.carrier P) {τ : ZFSet.{u}}
    (hτ : τ ∈ laverNiceB M.carrier (normPoset P).P (normPoset P).le) :
    IsCountableIn M.carrier τ := by
  have h1m : P.one ∈ M.carrier := TransitiveModel.trans P.P_mem P.one_mem_P
  let NP : ZFSet.{u} := (normPoset P).P
  have hNPm : NP ∈ M.carrier := (normPoset P).P_mem
  obtain ⟨hτm, hτsub, hτanti⟩ := (mem_laverNiceB hNPm).mp hτ
  have hcm : finSeqsCkImg M.carrier ∈ M.carrier := finSeqsCkImg_mem M.carrier
  have hdef_ne := def_normElem_eq_ff (W := M.carrier) h1m
  have hcc : IsCountableIn M.carrier (finSeqsCkImg M.carrier) := by
    have hf : Definable2 M.carrier fun t c ↦ c = check ∅ t :=
      (definable2_check (M := M.carrier) (empty_mem M.carrier)).of_iff fun _ _ ↦ Iff.rfl
    have hsurj : HasSurjectionIn M.carrier (finSeqs ZFSet.omega.{u}) (finSeqsCkImg M.carrier) := by
      let g := ZFSet.sep (fun p ↦ ∃ t ∈ finSeqs ZFSet.omega.{u}, p = ZFSet.pair t (check ∅ t))
        (ZFSet.prod (finSeqs ZFSet.omega.{u}) (finSeqsCkImg M.carrier))
      have hgm : g ∈ M.carrier := by
        have h : Definable1 M.carrier fun p ↦ ∃ t ∈ finSeqs ZFSet.omega.{u},
            ∃ c ∈ finSeqsCkImg M.carrier, c = check ∅ t ∧ p = ZFSet.pair t c := by
          have _ := finSeqs_mem_of_mem (M := M.carrier) omega_mem
          zfdef [hf]
        refine sep_mem_of_definable (h.of_iff fun _ _ ↦ exists_congr fun t ↦
          and_congr_right fun ht ↦
            ⟨fun ⟨_, _, hc, hp⟩ ↦ hc ▸ hp,
             fun hp ↦ ⟨check ∅ t, mem_finSeqsCkImg.mpr ⟨t, ht, rfl⟩, rfl, hp⟩⟩)
          (prod_mem (finSeqs_mem_of_mem omega_mem) hcm)
      refine ⟨g, hgm, ⟨ZFSet.sep_subset, fun t ht ↦ ?_⟩, fun c hc ↦ ?_⟩
      · refine ⟨check ∅ t, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr
          ⟨ht, mem_finSeqsCkImg.mpr ⟨t, ht, rfl⟩⟩, t, ht, rfl⟩, fun c hc ↦ ?_⟩
        obtain ⟨t', _, he⟩ := (ZFSet.mem_sep.mp hc).2
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he; rfl
      · obtain ⟨t, ht, rfl⟩ := mem_finSeqsCkImg.mp hc
        exact ⟨t, ht, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨ht, hc⟩, t, ht, rfl⟩⟩
    exact isCountableIn_of_hasSurjectionIn hcm (finSeqs_mem_of_mem omega_mem)
      hsurj isCountableIn_finSeqs_omega
  have hrow_cnt : ∀ ck ∈ finSeqsCkImg M.carrier,
      IsCountableIn M.carrier (ZFSet.sep (fun p ↦ ZFSet.pair ck p ∈ τ) NP) :=
    fun ck hck ↦ by
      have hckm : ck ∈ M.carrier := TransitiveModel.trans hcm hck
      let T := ZFSet.sep (fun p ↦ ZFSet.pair ck p ∈ τ) NP
      have hTm : T ∈ M.carrier := sep_mem_of_definable (by zfdef) hNPm
      have hanti : (normPoset P).IsAntichain T := ⟨ZFSet.sep_subset, fun p₁ hp₁ p₂ hp₂ hne hc ↦
        hτanti ck hck p₁ (ZFSet.mem_sep.mp hp₁).1 p₂ (ZFSet.mem_sep.mp hp₂).1
          (ZFSet.mem_sep.mp hp₁).2 (ZFSet.mem_sep.mp hp₂).2 hne hc⟩
      let A := ZFSet.sep (fun r ↦ ZFSet.pair ck (normElem P.one r) ∈ τ) P.P
      have hAm : A ∈ M.carrier := by
        have h : Definable1 M.carrier fun r ↦ ∃ ne ∈ M.carrier,
            ne = normElem P.one r ∧ ZFSet.pair ck ne ∈ τ := by zfdef [hdef_ne]
        refine sep_mem_of_definable (h.of_iff fun ρ hρ ↦
          ⟨fun ⟨_, _, he, hm⟩ ↦ he ▸ hm,
           fun hm ↦ ⟨_, normElem_mem_ff (hρ 0), rfl, hm⟩⟩) P.P_mem
      have hPA : P.IsAntichain A :=
        ⟨ZFSet.sep_subset, fun r₁ hr₁ r₂ hr₂ hne ⟨w, hw, hw1, hw2⟩ ↦ by
          have hr₁P := (ZFSet.mem_sep.mp hr₁).1
          have hr₂P := (ZFSet.mem_sep.mp hr₂).1
          have hne_n : normElem P.one r₁ ≠ normElem P.one r₂ := fun he ↦ hne (normElem_inj he)
          exact hanti.2 _ (ZFSet.mem_sep.mpr ⟨mem_normDom.mpr ⟨r₁, hr₁P, rfl⟩,
              (ZFSet.mem_sep.mp hr₁).2⟩)
            _ (ZFSet.mem_sep.mpr ⟨mem_normDom.mpr ⟨r₂, hr₂P, rfl⟩,
              (ZFSet.mem_sep.mp hr₂).2⟩) hne_n
            ⟨normElem P.one w, mem_normDom.mpr ⟨w, hw, rfl⟩,
              (normPoset_le hw hr₁P).mpr hw1,
              (normPoset_le hw hr₂P).mpr hw2⟩⟩
      have hAcnt := hccc _ hAm hPA
      let g := ZFSet.sep (fun z ↦ ∃ r ∈ A, z = ZFSet.pair r (normElem P.one r)) (ZFSet.prod A T)
      have hgm : g ∈ M.carrier := by
        have h : Definable1 M.carrier fun z ↦ ∃ r ∈ A, ∃ ne ∈ T,
            ne = normElem P.one r ∧ z = ZFSet.pair r ne := by zfdef [hdef_ne]
        refine sep_mem_of_definable (h.of_iff fun _ _ ↦ exists_congr fun r ↦
          and_congr_right fun hr ↦
            ⟨fun ⟨_, _, he, hz⟩ ↦ he ▸ hz,
             fun hz ↦ ⟨normElem P.one r, ZFSet.mem_sep.mpr
               ⟨mem_normDom.mpr ⟨r, (ZFSet.mem_sep.mp hr).1, rfl⟩, (ZFSet.mem_sep.mp hr).2⟩,
               rfl, hz⟩⟩)
          (prod_mem hAm hTm)
      refine isCountableIn_of_hasSurjectionIn hTm hAm
        ⟨g, hgm, ⟨ZFSet.sep_subset, fun r hr ↦ ?_⟩, fun p hp ↦ ?_⟩ hAcnt
      · refine ⟨normElem P.one r, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr
            ⟨hr, ZFSet.mem_sep.mpr ⟨mem_normDom.mpr ⟨r, (ZFSet.mem_sep.mp hr).1, rfl⟩,
              (ZFSet.mem_sep.mp hr).2⟩⟩,
            r, hr, rfl⟩, fun p hp ↦ ?_⟩
        obtain ⟨r', _, he⟩ := (ZFSet.mem_sep.mp hp).2
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he; rfl
      · obtain ⟨r, hrP, rfl⟩ := mem_normDom.mp (ZFSet.mem_sep.mp hp).1
        have hrA : r ∈ A := ZFSet.mem_sep.mpr ⟨hrP, (ZFSet.mem_sep.mp hp).2⟩
        exact ⟨r, hrA, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hrA, hp⟩, r, hrA, rfl⟩⟩
  let slice := fun ck ↦ ZFSet.sep (fun z ↦ ∃ p ∈ NP, ZFSet.pair ck p ∈ τ ∧ z = ZFSet.pair ck p) τ
  let Fam := ZFSet.sep (fun S ↦ ∃ ck ∈ finSeqsCkImg M.carrier, S = slice ck)
    (powersetIn M.carrier τ)
  have hdef_sl : Definable2 M.carrier fun ck S ↦ S = slice ck := by
    have h : Definable2 M.carrier fun ck S ↦ ∀ z ∈ M.carrier,
        z ∈ S ↔ z ∈ τ ∧ ∃ p ∈ NP, ZFSet.pair ck p ∈ τ ∧ z = ZFSet.pair ck p := by zfdef
    refine h.of_iff fun ρ hρ ↦ ⟨fun hall ↦ ZFSet.ext fun z ↦ by
        by_cases hz : z ∈ M.carrier
        · exact (hall z hz).trans (by rw [ZFSet.mem_sep])
        · exact ⟨fun h' ↦ (hz (TransitiveModel.trans (M := M.carrier) (hρ 1) h')).elim,
            fun h' ↦ (hz (TransitiveModel.trans (M := M.carrier) hτm
              (ZFSet.mem_sep.mp h').1)).elim⟩,
      fun he z _ ↦ by rw [he]; exact ZFSet.mem_sep⟩
  have hFam_m : Fam ∈ M.carrier := sep_mem_of_definable (by zfdef [hdef_sl]) (powersetIn_mem hτm)
  have hτeq : τ = ZFSet.sUnion Fam := ZFSet.ext fun z ↦ by
    rw [ZFSet.mem_sUnion]; constructor
    · intro hz
      obtain ⟨ck, hck, p, hp, rfl⟩ := ZFSet.mem_prod.mp (hτsub hz)
      have _ : ck ∈ M.carrier := TransitiveModel.trans hcm hck
      have hSm : slice ck ∈ M.carrier := sep_mem_of_definable (by zfdef) hτm
      exact ⟨slice ck, ZFSet.mem_sep.mpr ⟨(mem_powersetIn hτm).mpr
          ⟨hSm, ZFSet.sep_subset⟩, ck, hck, rfl⟩,
        ZFSet.mem_sep.mpr ⟨hz, p, hp, hz, rfl⟩⟩
    · rintro ⟨S, hS, hz⟩
      exact ((mem_powersetIn hτm).mp (ZFSet.mem_sep.mp hS).1).2 hz
  rw [hτeq]
  refine isCountableIn_sUnion_of_isCountableIn hFam_m ?_ ?_
  · let g := ZFSet.sep (fun w ↦ ∃ ck ∈ finSeqsCkImg M.carrier, ∃ S ∈ Fam,
        w = ZFSet.pair ck S ∧ S = slice ck) (ZFSet.prod (finSeqsCkImg M.carrier) Fam)
    have hgm : g ∈ M.carrier := sep_mem_of_definable (by zfdef [hdef_sl]) (prod_mem hcm hFam_m)
    refine isCountableIn_of_hasSurjectionIn hFam_m hcm
      ⟨g, hgm, ⟨ZFSet.sep_subset, fun ck hck ↦ ?_⟩, fun S hS ↦ ?_⟩ hcc
    · have _ : ck ∈ M.carrier := TransitiveModel.trans hcm hck
      have hSm : slice ck ∈ M.carrier := sep_mem_of_definable (by zfdef) hτm
      have hSF : slice ck ∈ Fam := ZFSet.mem_sep.mpr
        ⟨(mem_powersetIn hτm).mpr ⟨hSm, ZFSet.sep_subset⟩, ck, hck, rfl⟩
      exact ⟨slice ck, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hck, hSF⟩,
          ck, hck, _, hSF, rfl, rfl⟩,
        fun S' hS' ↦ by
          obtain ⟨_, _, _, _, he, hSe⟩ := (ZFSet.mem_sep.mp hS').2
          obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he; exact hSe⟩
    · obtain ⟨ck, hck, hSe⟩ := (ZFSet.mem_sep.mp hS).2
      exact ⟨ck, hck, ZFSet.mem_sep.mpr
        ⟨ZFSet.pair_mem_prod.mpr ⟨hck, hS⟩, ck, hck, S, hS, rfl, hSe⟩⟩
  · intro S hS
    obtain ⟨ck, hck, rfl⟩ := (ZFSet.mem_sep.mp hS).2
    have _ : ck ∈ M.carrier := TransitiveModel.trans hcm hck
    let T := ZFSet.sep (fun p ↦ ZFSet.pair ck p ∈ τ) NP
    have hTm : T ∈ M.carrier := sep_mem_of_definable (by zfdef) hNPm
    have hSm : slice ck ∈ M.carrier := sep_mem_of_definable (by zfdef) hτm
    let g := ZFSet.sep (fun w ↦ ∃ p ∈ T, w = ZFSet.pair p (ZFSet.pair ck p))
      (ZFSet.prod T (slice ck))
    have hgm : g ∈ M.carrier := sep_mem_of_definable (by zfdef) (prod_mem hTm hSm)
    refine isCountableIn_of_hasSurjectionIn hSm hTm
      ⟨g, hgm, ⟨ZFSet.sep_subset, fun p hp ↦ ?_⟩, fun z hz ↦ ?_⟩ (hrow_cnt ck hck)
    · have hpT := ZFSet.mem_sep.mp hp
      refine ⟨ZFSet.pair ck p, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr
          ⟨hp, ZFSet.mem_sep.mpr ⟨hpT.2, p, hpT.1, hpT.2, rfl⟩⟩, p, hp, rfl⟩, fun z hz ↦ ?_⟩
      obtain ⟨p', _, he⟩ := (ZFSet.mem_sep.mp hz).2
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he; rfl
    · obtain ⟨_, p, hp, hcp, rfl⟩ := ZFSet.mem_sep.mp hz
      have hpT : p ∈ T := ZFSet.mem_sep.mpr ⟨hp, hcp⟩
      exact ⟨p, hpT, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hpT, hz⟩, p, hpT, rfl⟩⟩

/-! ### 1b. Uniform code graph in `N[G₀ ∩ N]` and `evalLaverNice_mem_fanPoset` -/

/-- Local `HThetaFormula` helper for `ZFSet.pair (a ρ) (b ρ) ∈ c ρ`. -/
private theorem htheta_pair_mem_ff {M : Set ZFSet.{u}} [TransitiveModel M]
    (hθM : θ ∈ M) (hθReg : IsRegularCardinalIn M θ) (hωθ : ZFSet.omega.{u} ∈ θ)
    {a b c : (ℕ → ZFSet.{u}) → ZFSet.{u}}
    (ha : HThetaTerm M θ a) (hb : HThetaTerm M θ b) (hc : HThetaTerm M θ c) :
    HThetaFormula M θ fun ρ ↦ ZFSet.pair (a ρ) (b ρ) ∈ c ρ :=
  HThetaFormula.mem (HThetaTerm.pair hθM hθReg hωθ ha hb) hc

/-- Local `HThetaFormula` helper for bounded universal quantifier over a term. -/
private theorem htheta_ball_ff {M : Set ZFSet.{u}} [TransitiveModel M]
    (hθM : θ ∈ M) (hθReg : IsRegularCardinalIn M θ)
    {a : (ℕ → ZFSet.{u}) → ZFSet.{u}} {P : (ℕ → ZFSet.{u}) → Prop}
    (ha : HThetaTerm M θ a) (hP : HThetaFormula M θ P) :
    HThetaFormula M θ fun ρ ↦ ∀ z ∈ a ρ, P (envCons z ρ) :=
  (HThetaFormula.all ((HThetaFormula.mem (HThetaTerm.var 0) ha.shift).imp hP)).of_iff
    fun ρ hρ ↦ forall_congr' fun _ ↦
      ⟨fun h hz ↦ h (heredCardLtIn_isTransitive hθM hθReg.1 _ (ha.mem ρ hρ) hz) hz,
       fun h _ hz ↦ h hz⟩

/-- Local `HThetaFormula` helper for bounded existential quantifier over a term. -/
private theorem htheta_bex_ff {M : Set ZFSet.{u}} [TransitiveModel M]
    (hθM : θ ∈ M) (hθReg : IsRegularCardinalIn M θ)
    {a : (ℕ → ZFSet.{u}) → ZFSet.{u}} {P : (ℕ → ZFSet.{u}) → Prop}
    (ha : HThetaTerm M θ a) (hP : HThetaFormula M θ P) :
    HThetaFormula M θ fun ρ ↦ ∃ z ∈ a ρ, P (envCons z ρ) :=
  (HThetaFormula.ex ((HThetaFormula.mem (HThetaTerm.var 0) ha.shift).and hP)).of_iff
    fun ρ hρ ↦ exists_congr fun _ ↦
      ⟨fun ⟨_, hz, hp⟩ ↦ ⟨hz, hp⟩,
       fun ⟨hz, hp⟩ ↦ ⟨heredCardLtIn_isTransitive hθM hθReg.1 _ (ha.mem ρ hρ) hz, hz, hp⟩⟩

/-- Local `HThetaTerm` helper for `snocSeq t k`. -/
private theorem hthetaTerm_snoc_ff {M : Set ZFSet.{u}} [TransitiveModel M]
    (hθM : θ ∈ M) (hθReg : IsRegularCardinalIn M θ) (hωθ : ZFSet.omega.{u} ∈ θ)
    {tt tk : (ℕ → ZFSet.{u}) → ZFSet.{u}}
    (ht : HThetaTerm M θ tt) (hk : HThetaTerm M θ tk) :
    HThetaTerm M θ (fun ρ ↦ snocSeq (tt ρ) (tk ρ)) :=
  (HThetaTerm.insert hθM hθReg hωθ
    (HThetaTerm.pair hθM hθReg hωθ (HThetaTerm.dom hθM hθReg.1 ht) hk) ht).of_eq
    fun _ _ ↦ rfl

/-- Local `HThetaFormula` for `ZFSet.IsOrdinal (t ρ)`. -/
private theorem htheta_isOrdinal_ff {M : Set ZFSet.{u}} [TransitiveModel M]
    (hθM : θ ∈ M) (hθReg : IsRegularCardinalIn M θ)
    {t : (ℕ → ZFSet.{u}) → ZFSet.{u}} (ht : HThetaTerm M θ t) :
    HThetaFormula M θ fun ρ ↦ (t ρ).IsOrdinal :=
  HThetaFormula.app₁ (htheta_of_pureDelta0 hθM hθReg.1 (Forcing.PureDelta0.isOrdinal 0)) ht

/-- Local `HThetaFormula` for `apply (apply y i) j = v` (purely bounded). -/
private theorem htheta_double_apply_eq_ff {M : Set ZFSet.{u}} [TransitiveModel M]
    (hθM : θ ∈ M) (hθReg : IsRegularCardinalIn M θ) (_hωθ : ZFSet.omega.{u} ∈ θ)
    {ty ti tj tv : (ℕ → ZFSet.{u}) → ZFSet.{u}}
    (hy : HThetaTerm M θ ty) (hi : HThetaTerm M θ ti)
    (hj : HThetaTerm M θ tj) (hv : HThetaTerm M θ tv) :
    HThetaFormula M θ fun ρ ↦ apply (apply (ty ρ) (ti ρ)) (tj ρ) = tv ρ :=
  (HThetaFormula.eq
    (HThetaTerm.apply hθM hθReg.1 (HThetaTerm.apply hθM hθReg.1 hy hi) hj) hv).of_iff
    fun _ _ ↦ Iff.rfl

/-- `HThetaFormula` for `IsPointwiseEvalRk (heredCardLtIn M θ) C k y b`. -/
theorem htheta_pointwiseEvalRk {M : Set ZFSet.{u}} [TransitiveModel M]
    (hθM : θ ∈ M) (hθReg : IsRegularCardinalIn M θ) (hωθ : ZFSet.omega.{u} ∈ θ)
    {tC tk ty tb : (ℕ → ZFSet.{u}) → ZFSet.{u}}
    (hC : HThetaTerm M θ tC) (hk : HThetaTerm M θ tk)
    (hy : HThetaTerm M θ ty) (hb : HThetaTerm M θ tb) :
    HThetaFormula M θ fun ρ ↦
      IsPointwiseEvalRk { z | z ∈ heredCardLtIn M θ } (tC ρ) (tk ρ) (ty ρ) (tb ρ) := by
  have h0t := HThetaTerm.zfNat hθM hθReg hωθ 0
  have h1t := HThetaTerm.zfNat hθM hθReg hωθ 1
  have h2t := HThetaTerm.zfNat hθM hθReg hωθ 2
  have hωt := HThetaTerm.omega hθM hθReg.1 hωθ
  have he := HThetaTerm.empty hθM hθReg.1 hωθ
  -- Under `∃ D ∃ α ∃ f ∃ rk`: `0=rk, 1=f, 2=α, 3=D, 4+i = ρ i`.
  have hC4 := hC.shiftN 4
  have hk4 := hk.shiftN 4
  have hy4 := hy.shiftN 4
  have hb4 := hb.shiftN 4
  have hOrd := htheta_isOrdinal_ff hθM hθReg (HThetaTerm.var 2)
  have hf_fn := HThetaFormula.app₃
    (htheta_of_pureDelta0 hθM hθReg.1 (Forcing.PureDelta0.isFunc 0 1 2))
    (HThetaTerm.var 3) h2t (HThetaTerm.var 1)
  have hrk_fn := HThetaFormula.app₃
    (htheta_of_pureDelta0 hθM hθReg.1 (Forcing.PureDelta0.isFunc 0 1 2))
    (HThetaTerm.var 3) (HThetaTerm.var 2) (HThetaTerm.var 0)
  have h0D := HThetaFormula.mem he (HThetaTerm.var 3)
  have hf0b := htheta_pair_mem_ff hθM hθReg hωθ he hb4 (HThetaTerm.var 1)
  -- Helper: `∃ γ ∈ α, ∃ γ' ∈ γ, pair t γ ∈ rk ∧ pair t' γ' ∈ rk` (t = var 1, t' = var 0, +s).
  have hdec : ∀ {tt tt' tα trk : (ℕ → ZFSet.{u}) → ZFSet.{u}},
      HThetaTerm M θ tt → HThetaTerm M θ tt' → HThetaTerm M θ tα → HThetaTerm M θ trk →
      HThetaFormula M θ fun ρ ↦ ∃ γ ∈ tα ρ, ∃ γ' ∈ γ,
        ZFSet.pair (tt ρ) γ ∈ trk ρ ∧ ZFSet.pair (tt' ρ) γ' ∈ trk ρ :=
    fun tt tt' tα trk ↦ htheta_bex_ff hθM hθReg tα
      (htheta_bex_ff hθM hθReg (HThetaTerm.var 0)
        ((htheta_pair_mem_ff hθM hθReg hωθ (tt.shiftN 2) (HThetaTerm.var 1)
            (trk.shiftN 2)).and
          (htheta_pair_mem_ff hθM hθReg hωθ (tt'.shiftN 2) (HThetaTerm.var 0)
            (trk.shiftN 2))))
  -- Inside `∀ t ∈ D`: `0=t, 1=rk, 2=f, 3=α, 4=D, 5+i = ρ i`.
  have hleaf := htheta_bex_ff hθM hθReg hk4.shift
    (htheta_bex_ff hθM hθReg hωt
      (htheta_bex_ff hθM hθReg hωt
        -- `0=v, 1=j, 2=i, 3=t, 4=rk, 5=f, 6=α, 7=D, 8+i = ρ i`
        ((htheta_pair_mem_ff hθM hθReg hωθ (HThetaTerm.var 3)
            (HThetaTerm.pair hθM hθReg hωθ h2t
              (HThetaTerm.pair hθM hθReg hωθ (HThetaTerm.var 2)
                (HThetaTerm.pair hθM hθReg hωθ (HThetaTerm.var 1) (HThetaTerm.var 0))))
            (hC4.shiftN 4)).and
          (((htheta_double_apply_eq_ff hθM hθReg hωθ (hy4.shiftN 4) (HThetaTerm.var 2)
                (HThetaTerm.var 1) (HThetaTerm.var 0)).and
              (htheta_pair_mem_ff hθM hθReg hωθ (HThetaTerm.var 3) h1t (HThetaTerm.var 5))).or
           ((htheta_double_apply_eq_ff hθM hθReg hωθ (hy4.shiftN 4) (HThetaTerm.var 2)
                (HThetaTerm.var 1) (HThetaTerm.var 0)).not.and
              (htheta_pair_mem_ff hθM hθReg hωθ (HThetaTerm.var 3) h0t (HThetaTerm.var 5)))))))
  have hcompl := (htheta_pair_mem_ff hθM hθReg hωθ (HThetaTerm.var 0) h0t hC4.shift).and
    (htheta_bex_ff hθM hθReg (HThetaTerm.var 4)
      -- `0=t', 1=t, 2=rk, 3=f, 4=α, 5=D`
      ((HThetaFormula.eq (HThetaTerm.var 0)
          (hthetaTerm_snoc_ff hθM hθReg hωθ (HThetaTerm.var 1) h0t)).and
        ((hdec (HThetaTerm.var 1) (HThetaTerm.var 0) (HThetaTerm.var 4) (HThetaTerm.var 2)).and
          (((htheta_pair_mem_ff hθM hθReg hωθ (HThetaTerm.var 1) h1t (HThetaTerm.var 3)).and
              (htheta_pair_mem_ff hθM hθReg hωθ (HThetaTerm.var 0) h0t (HThetaTerm.var 3))).or
           ((htheta_pair_mem_ff hθM hθReg hωθ (HThetaTerm.var 1) h0t (HThetaTerm.var 3)).and
              (htheta_pair_mem_ff hθM hθReg hωθ (HThetaTerm.var 0) h1t (HThetaTerm.var 3)))))))
  have hunion := (htheta_pair_mem_ff hθM hθReg hωθ (HThetaTerm.var 0) h1t hC4.shift).and
    ((htheta_ball_ff hθM hθReg hωt
        (htheta_bex_ff hθM hθReg (HThetaTerm.var 5)
          -- `0=t', 1=m, 2=t, 3=rk, 4=f, 5=α, 6=D`
          ((HThetaFormula.eq (HThetaTerm.var 0)
              (hthetaTerm_snoc_ff hθM hθReg hωθ (HThetaTerm.var 2) (HThetaTerm.var 1))).and
            (hdec (HThetaTerm.var 2) (HThetaTerm.var 0) (HThetaTerm.var 5)
              (HThetaTerm.var 3))))).and
      (((htheta_pair_mem_ff hθM hθReg hωθ (HThetaTerm.var 0) h1t (HThetaTerm.var 2)).and
          (htheta_bex_ff hθM hθReg hωt
            (htheta_pair_mem_ff hθM hθReg hωθ
              (hthetaTerm_snoc_ff hθM hθReg hωθ (HThetaTerm.var 1) (HThetaTerm.var 0))
              h1t (HThetaTerm.var 3)))).or
       ((htheta_pair_mem_ff hθM hθReg hωθ (HThetaTerm.var 0) h0t (HThetaTerm.var 2)).and
          (htheta_ball_ff hθM hθReg hωt
            (htheta_pair_mem_ff hθM hθReg hωθ
              (hthetaTerm_snoc_ff hθM hθReg hωθ (HThetaTerm.var 1) (HThetaTerm.var 0))
              h0t (HThetaTerm.var 3))))))
  have hall := htheta_ball_ff hθM hθReg (HThetaTerm.var 3) (hleaf.or (hcompl.or hunion))
  exact (HThetaFormula.ex (HThetaFormula.ex (HThetaFormula.ex (HThetaFormula.ex
    (hOrd.and (hf_fn.and (hrk_fn.and (h0D.and (hf0b.and hall))))))))).of_iff
    fun _ _ ↦ by
      simp only [IsPointwiseEvalRk, Set.mem_ofPred_eq, envCons_zero, envCons_succ]

/-- Local helper: if `f ∈ N` is a function with `a ∈ N` in `dom f`, then `apply f a ∈ N`. -/
private theorem elemSubmodel_apply_ff {M : CTM.{u}} {θ N f a : ZFSet.{u}}
    (hθM : θ ∈ M.carrier) (hθReg : IsRegularCardinalIn M.carrier θ)
    (hEl : IsElemSubmodel (heredCardLtIn M.carrier θ) N)
    (hfN : f ∈ N) (haN : a ∈ N) : apply f a ∈ N :=
  elemSubmodel_apply_mem_h hθM hθReg hEl hfN haN

/-- Local helper: `ZFSet.prod A B ∈ N` when `A, B ∈ N`. -/
private theorem elemSubmodel_prod_ff {M : CTM.{u}} {θ N A B : ZFSet.{u}}
    (hθM : θ ∈ M.carrier) (hθReg : IsRegularCardinalIn M.carrier θ) (hωθ : ZFSet.omega.{u} ∈ θ)
    (hEl : IsElemSubmodel (heredCardLtIn M.carrier θ) N)
    (hAN : A ∈ N) (hBN : B ∈ N) : ZFSet.prod A B ∈ N := by
  have hH := heredCardLtIn_isTransitive hθM hθReg.1
  have hpH := prod_mem_heredCardLtIn hθM hθReg hωθ (hEl.1 hAN) (hEl.1 hBN)
  have hfm : HThetaFormula M.carrier θ fun ρ ↦
      ∀ z ∈ heredCardLtIn M.carrier θ, z ∈ ρ 0 ↔ ∃ a ∈ ρ 1, ∃ b ∈ ρ 2, z = ZFSet.pair a b := by
    exact (HThetaFormula.all (HThetaFormula.iff
      (HThetaFormula.mem (HThetaTerm.var 0) (HThetaTerm.var 1))
      (htheta_bex_ff hθM hθReg (HThetaTerm.var 2)
        (htheta_bex_ff hθM hθReg (HThetaTerm.var 4)
          (HThetaFormula.eq (HThetaTerm.var 2)
            (HThetaTerm.pair hθM hθReg hωθ (HThetaTerm.var 1) (HThetaTerm.var 0)))))))
  obtain ⟨P, hPN, hPR⟩ := elem_witness_of_HTheta hθM hθReg hωθ hEl hfm
    (l := [A, B])
    (by simp only [List.mem_cons, List.not_mem_nil, or_false]
        rintro _ (rfl | rfl) <;> assumption)
    ⟨A, hAN⟩ ⟨ZFSet.prod A B, hpH, fun z _ ↦ ZFSet.mem_prod⟩
  have heq : P = ZFSet.prod A B := ZFSet.ext fun z ↦ by
    by_cases hz : z ∈ heredCardLtIn M.carrier θ
    · exact (hPR z hz).trans ZFSet.mem_prod.symm
    · exact ⟨fun h ↦ (hz (hH _ (hEl.1 hPN) h)).elim, fun h ↦ (hz (hH _ hpH h)).elim⟩
  exact heq ▸ hPN

/-- Local helper: `ZFSet.sep (fun ck ↦ ∃ d ∈ A, ck = check one d) H ∈ N`. -/
private theorem elemSubmodel_checkImg_ff {M : CTM.{u}} {θ N one A : ZFSet.{u}}
    (hθM : θ ∈ M.carrier) (hθReg : IsRegularCardinalIn M.carrier θ) (hωθ : ZFSet.omega.{u} ∈ θ)
    (hEl : IsElemSubmodel (heredCardLtIn M.carrier θ) N)
    (h1N : one ∈ N) (hAN : A ∈ N) :
    ZFSet.sep (fun ck ↦ ∃ d ∈ A, ck = check one d) (heredCardLtIn M.carrier θ) ∈ N := by
  have h1m : one ∈ M.carrier := ((mem_heredCardLtIn hθM hθReg.1).mp (hEl.1 h1N)).1
  have hAm : A ∈ M.carrier := ((mem_heredCardLtIn hθM hθReg.1).mp (hEl.1 hAN)).1
  have hH := heredCardLtIn_isTransitive hθM hθReg.1
  let I := ZFSet.sep (fun ck ↦ ∃ d ∈ A, ck = check one d) (heredCardLtIn M.carrier θ)
  have hIm : I ∈ M.carrier := by
    have heq : I = ZFSet.sep (fun ck ↦ ∃ d ∈ A, ck = check one d)
        (heredCardLtIn M.carrier θ) := rfl
    have hdef : Definable1 M.carrier fun ck ↦ ∃ d ∈ A, ck = check one d := by
      have h := definable2_check (M := M.carrier) h1m
      zfdef [h]
    exact sep_mem_of_definable hdef (heredCardLtIn_mem hθM)
  have hIH : I ∈ heredCardLtIn M.carrier θ := by
    obtain ⟨_, κ, hκθ, hinj⟩ := (mem_heredCardLtIn hθM hθReg.1).mp (hEl.1 hAN)
    have hκm : κ ∈ M.carrier := TransitiveModel.trans hθM hκθ
    have hsub : I ⊆ heredCardLtIn M.carrier θ := ZFSet.sep_subset
    have hdef : Definable2 M.carrier fun d ck ↦ ck = check one d :=
      (definable2_check (M := M.carrier) h1m).of_iff fun _ _ ↦ Iff.rfl
    have hsurj : HasSurjectionIn M.carrier A I := by
      let g := ZFSet.sep (fun p ↦ ∃ d ∈ A, p = ZFSet.pair d (check one d)) (ZFSet.prod A I)
      have hgm : g ∈ M.carrier := by
        have h : Definable1 M.carrier fun p ↦ ∃ d ∈ A, ∃ ck ∈ I,
            ck = check one d ∧ p = ZFSet.pair d ck := by zfdef [hdef]
        refine sep_mem_of_definable (h.of_iff fun _ _ ↦ exists_congr fun d ↦
          and_congr_right fun hd ↦
            ⟨fun ⟨_, _, hc, hp⟩ ↦ hc ▸ hp,
             fun hp ↦ ⟨check one d, ZFSet.mem_sep.mpr
               ⟨check_mem_heredCardLtIn hθM hθReg hωθ (hEl.1 h1N) (hH _ (hEl.1 hAN) hd),
                d, hd, rfl⟩, rfl, hp⟩⟩)
          (prod_mem hAm hIm)
      refine ⟨g, hgm, ⟨ZFSet.sep_subset, fun d hd ↦ ?_⟩, fun ck hck ↦ ?_⟩
      · refine ⟨check one d, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr
          ⟨hd, ZFSet.mem_sep.mpr
            ⟨check_mem_heredCardLtIn hθM hθReg hωθ (hEl.1 h1N) (hH _ (hEl.1 hAN) hd),
             d, hd, rfl⟩⟩, d, hd, rfl⟩, fun ck hck ↦ ?_⟩
        obtain ⟨d', _, he⟩ := (ZFSet.mem_sep.mp hck).2
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he; rfl
      · obtain ⟨d, hd, rfl⟩ := (ZFSet.mem_sep.mp hck).2
        exact ⟨d, hd, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hd, hck⟩, d, hd, rfl⟩⟩
    have hlt : HasInjectionIn M.carrier I κ :=
      hasInjectionIn_trans hIm hAm hκm (hasInjectionIn_of_hasSurjectionIn hIm hAm hsurj)
        (hasInjectionIn_trans hAm (tc_mem hAm) hκm
          (hasInjectionIn_of_subset hAm (subset_tc A)) hinj)
    exact mem_heredCardLtIn_of_subset hθM hθReg hωθ hIm hsub ⟨κ, hκθ, hlt⟩
  have hfm : HThetaFormula M.carrier θ fun ρ ↦
      ∀ ck ∈ heredCardLtIn M.carrier θ, ck ∈ ρ 0 ↔ ∃ d ∈ ρ 2, ck = check (ρ 1) d :=
    HThetaFormula.all (HThetaFormula.iff
      (HThetaFormula.mem (HThetaTerm.var 0) (HThetaTerm.var 1))
      (htheta_bex_ff hθM hθReg (HThetaTerm.var 3)
        (HThetaFormula.eq (HThetaTerm.var 1)
          (HThetaTerm.check hθM hθReg hωθ (HThetaTerm.var 3) (HThetaTerm.var 0)))))
  obtain ⟨I', hI'N, hI'R⟩ := elem_witness_of_HTheta hθM hθReg hωθ hEl hfm
    (l := [one, A])
    (by simp only [List.mem_cons, List.not_mem_nil, or_false]; rintro _ (rfl | rfl) <;> assumption)
    ⟨A, hAN⟩ ⟨I, hIH, fun ck hck ↦ by
      simp only [I, envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ,
        ZFSet.mem_sep, hck, true_and]⟩
  have heq : I' = I := ZFSet.ext fun ck ↦ by
    by_cases hck : ck ∈ heredCardLtIn M.carrier θ
    · exact (hI'R ck hck).trans (by
        simp only [I, envCons_succ, envOfList, List.getD_cons_zero,
          List.getD_cons_succ, ZFSet.mem_sep, hck, true_and])
    · exact ⟨fun h ↦ (hck (hH _ (hEl.1 hI'N) h)).elim,
        fun h ↦ (hck (hH _ hIH h)).elim⟩
  change I ∈ N; rw [← heq]; exact hI'N

/-- Local `N`-reflection of `ZFSet.sep P A ∈ N` from a realized `ZFFormula`. -/
private theorem sep_mem_N_of_realize_ff {M : CTM.{u}} {θ N A : ZFSet.{u}}
    (hθM : θ ∈ M.carrier) (hθReg : IsRegularCardinalIn M.carrier θ)
    (hEl : IsElemSubmodel (heredCardLtIn M.carrier θ) N) (h0N : (∅ : ZFSet.{u}) ∈ N)
    (hAN : A ∈ N) {l : List ZFSet.{u}} (hl : ∀ x ∈ l, x ∈ N)
    {P : ZFSet.{u} → Prop} {φ : ZFFormula}
    (hiff : ∀ r ∈ A, P r ↔ Realize { z | z ∈ heredCardLtIn M.carrier θ } φ
      (envCons r (envOfList l))) :
    ZFSet.sep P A ∈ N := by
  have hH := heredCardLtIn_isTransitive hθM hθReg.1
  have hHM : heredCardLtIn M.carrier θ ∈ M.carrier := heredCardLtIn_mem hθM
  have hrel : ∀ ψ : ZFFormula, DefinablePred M.carrier fun ρ ↦
      Realize { z | z ∈ heredCardLtIn M.carrier θ } ψ ρ := fun ψ ↦ by
    induction ψ with
    | mem i j => exact DefinablePred.mem ⟨∅, empty_mem M.carrier⟩ i j
    | eq i j => exact DefinablePred.eq ⟨∅, empty_mem M.carrier⟩ i j
    | not _ ih => exact ih.not
    | and _ _ ih₁ ih₂ => exact ih₁.and ih₂
    | ex _ ih => exact DefinablePred.bex_const TransitiveModel.trans hHM ih
  have hAm : A ∈ M.carrier := ((mem_heredCardLtIn hθM hθReg.1).mp (hEl.1 hAN)).1
  have hPm : ZFSet.sep P A ∈ M.carrier := by
    obtain ⟨ψ, τ, hτ, hψ⟩ := hrel φ
    let σ := envOfList l
    have hσ : ∀ i, σ i ∈ M.carrier := fun i ↦
      ((mem_heredCardLtIn hθM hθReg.1).mp (hEl.1 (envOfList_mem_N h0N hl i))).1
    let τ' : ℕ → ZFSet.{u} := fun i ↦ if i % 2 = 0 then σ (i / 2) else τ (i / 2)
    have hdef : Definable1 M.carrier fun r ↦
        Realize { z | z ∈ heredCardLtIn M.carrier θ } φ (envCons r σ) := by
      let reidx : ℕ → ℕ := fun i ↦
        if i = 0 then 0 else if i % 2 = 0 then 2 * i - 3 else 2 * i + 1
      refine ⟨ψ.reindex reidx, τ',
        fun i ↦ by dsimp [τ']; split_ifs <;> [exact hσ _; exact hτ _], fun ρ hρ ↦ ?_⟩
      rw [realize_reindex]
      have heq : (interleave ρ τ' ∘ reidx) = interleave (envCons (ρ 0) σ) τ :=
        funext fun i ↦ by
          dsimp only [Function.comp_apply]
          by_cases h0 : i = 0
          · subst h0
            rw [show reidx 0 = 0 from rfl, show (0 : ℕ) = 2 * 0 from rfl,
              interleave_even, interleave_even]; rfl
          · by_cases he : i % 2 = 0
            · obtain ⟨k, hk⟩ : ∃ k, i = 2 * k + 2 := ⟨i / 2 - 1, by omega⟩
              subst hk
              rw [show reidx (2 * k + 2) = 2 * (2 * k) + 1 by simp [reidx]; omega,
                interleave_odd, show 2 * k + 2 = 2 * (k + 1) by omega, interleave_even]
              simp [τ', envCons_succ]
            · obtain ⟨k, hk⟩ : ∃ k, i = 2 * k + 1 := ⟨i / 2, by omega⟩
              subst hk
              rw [show reidx (2 * k + 1) = 2 * (2 * k + 1) + 1 by simp [reidx],
                interleave_odd, interleave_odd]
              simp [τ', show (2 * k + 1) / 2 = k by omega]
      rw [heq]
      exact hψ (envCons (ρ 0) σ) fun i ↦ by cases i with | zero => exact hρ 0 | succ j => exact hσ j
    have heq : ZFSet.sep P A = ZFSet.sep (fun r ↦
        Realize { z | z ∈ heredCardLtIn M.carrier θ } φ (envCons r σ)) A :=
      ZFSet.ext fun r ↦ by simp only [ZFSet.mem_sep, and_congr_right_iff]; exact hiff r
    rw [heq]; exact sep_mem_of_definable hdef hAm
  have hPH := subset_mem_heredCardLtIn_of_mem hθM hθReg.1 hPm (hEl.1 hAN) ZFSet.sep_subset
  exact elemSubmodel_sep_mem hEl hH (envOfList_mem_N h0N hl) hAN hPH ZFSet.sep_subset
    fun r hr ↦ by
      rw [ZFSet.mem_sep]
      exact ⟨fun ⟨_, hp⟩ ↦ (hiff r hr).mp hp, fun h ↦ ⟨hr, (hiff r hr).mpr h⟩⟩

/-- Soundness of `leafPos`/`leafNeg` for `On (zfNat n) y a` over any transitive model `W`. -/
private theorem leaf_sound_on_ff {W : Set ZFSet.{u}} [TransitiveModel W]
    {n : ℕ} {i j k y a : ZFSet.{u}}
    (hi : i ∈ zfNat.{u} n) (hj : j ∈ ZFSet.omega.{u})
    (hy : y ∈ tuples W (cantorRealsIn W) (zfNat n))
    (hon : CaptureVertices.On (zfNat n) y a) :
    (a ∈ leafPos s c n i j k → apply (apply y i) j = k) ∧
    (a ∈ leafNeg s c n i j k → apply (apply y i) j ≠ k) := by
  have hyi : apply y i ∈ cantorRealsIn W :=
    apply_mem_codomain ((mem_tuples (cantorRealsIn_mem (M := W)) (zfNat_mem_omega n)).mp hy) hi
  obtain ⟨_, hyd⟩ := mem_cantorRealsIn.mp hyi
  obtain ⟨m, rfl⟩ := mem_omega_iff.mp hj
  let t := restrict (apply y i) (zfNat (m + 1))
  have ht_sub : t ⊆ apply y i := fun _ hz ↦ (mem_restrict.mp hz).1
  have ht_mem : t ∈ rndBinSeqs.{u} :=
    mem_finSeqs.mpr ⟨zfNat (m + 1), zfNat_mem_omega (m + 1),
      ⟨fun z hz ↦ by
        obtain ⟨hzx, l, hl, w, rfl⟩ := mem_restrict.mp hz
        exact ZFSet.pair_mem_prod.mpr ⟨hl, (ZFSet.pair_mem_prod.mp (hyd.1 hzx)).2⟩,
       fun l hl ↦ by
        have hlω : l ∈ ZFSet.omega.{u} :=
          let ⟨r', _, he⟩ := mem_zfNat_nat_iff.mp hl; he ▸ zfNat_mem_omega r'
        obtain ⟨w, hw, hwu⟩ := hyd.2 l hlω
        exact ⟨w, mem_restrict.mpr ⟨hw, l, hl, w, rfl⟩,
          fun w' hw' ↦ hwu w' (mem_restrict.mp hw').1⟩⟩⟩
  have ht_a := hon i hi t ht_mem ht_sub
  obtain ⟨w, hw, _⟩ := hyd.2 (zfNat m) (zfNat_mem_omega m)
  have hwt : ZFSet.pair (zfNat m) w ∈ t :=
    mem_restrict.mpr ⟨hw, zfNat m, mem_zfNat_nat_iff.mpr ⟨m, Nat.lt_succ_self m, rfl⟩, w, rfl⟩
  have hval_eq : apply t (zfNat m) = apply (apply y i) (zfNat m) :=
    (apply_eq_of_mem (isFunction_restrict (isFunction_of_isFunc hyd)) hwt).trans
      (apply_eq_of_mem (isFunction_of_isFunc hyd) hw).symm
  exact ⟨fun hp ↦ hval_eq ▸ (ZFSet.mem_sep.mp hp).2.2 t ht_a (mem_dom.mpr ⟨w, hwt⟩),
    fun hn ↦ hval_eq ▸ (ZFSet.mem_sep.mp hn).2.2 t ht_a (mem_dom.mpr ⟨w, hwt⟩)⟩

set_option linter.longDeclaration false in
/-- Soundness of `CodeDecRel` in any full `M`-generic extension `W₁ = M[G₁]`
with `emb.preimage G₁ = G₀` and `p₀ ∈ G₀`. -/
private theorem codeDec_sound_W1_ff
    {S : RemapStageData s c P_tag δ} {n : ℕ}
    {C_name C_nice p₀ Hpos Hneg A q : ZFSet.{u}}
    (hCN : C_name ∈ s.middle.carrier) (hCName : IsName (S.iters 0).poset.P C_name)
    (hCnm : C_nice ∈ s.middle.carrier)
    (hHpos_m : Hpos ∈ s.middle.carrier) (hHneg_m : Hneg ∈ s.middle.carrier)
    {G₀ : Set ZFSet.{u}} (hG₀ : IsGeneric (S.iters 0).poset G₀) (hp₀G : p₀ ∈ G₀)
    (hC_eq : val G₀ C_name = evalNicePair G₀ (codeBase (zfNat (0 + n))) C_nice)
    (hC_rsub : C_nice ⊆ ZFSet.prod (codeBase (zfNat (0 + n))) (S.iters 0).poset.P)
    (hDec : CodeDecRel s c δ (S.emb 0 n) (0 + n) C_nice p₀ Hpos Hneg)
    (hEv : HasEval (s.middle.extend (S.iters 0).poset hG₀).carrier
      (cantorRealsIn (s.middle.extend (S.iters 0).poset hG₀).carrier)
      (zfNat (0 + n)) (val G₀ C_name) A)
    (hroot : ∀ r ∈ (S.iters (0 + n)).poset.P,
      (S.iters (0 + n)).poset.Le r (apply (S.emb 0 n).fn p₀) →
      ((S.iters (0 + n)).poset.Le r q → ZFSet.pair ∅ r ∉ Hneg) ∧
      (¬ (S.iters (0 + n)).poset.Compat r q → ZFSet.pair ∅ r ∉ Hpos))
    (hqP : q ∈ (S.iters (0 + n)).poset.P)
    {G₁ : Set ZFSet.{u}} (hG₁ : IsGeneric (S.iters (0 + n)).poset G₁)
    (hproj : (S.emb 0 n).preimage G₁ = G₀) :
    let W₁ := (s.middle.extend (S.iters (0 + n)).poset hG₁).carrier
    let y := val (CaptureTheta.roFilter (S.iters (0 + n)).poset G₁) (iterZName S (0 + n))
    q ∈ G₁ ↔ evalCodeOn W₁ (0 + n) (val G₀ C_name) y := by
  intro W₁ y
  let M := s.middle.carrier
  let P₀ := (S.iters 0).poset
  let Pₙ := (S.iters (0 + n)).poset
  let emb := S.emb 0 n
  let W₀ := (s.middle.extend P₀ hG₀).carrier
  have hW₀W₁ : W₀ ⊆ W₁ := fun x hx ↦ by
    obtain ⟨σ, hσm, hσn, rfl⟩ := hx
    exact ⟨emb.mapName σ, emb.mapName_mem hσm, emb.isName_mapName hσn,
      (emb.val_mapName hσn).trans (by rw [hproj])⟩
  have hC_m : val G₀ C_name ∈ W₀ := ⟨C_name, hCN, hCName, rfl⟩
  have hBCm : codeBase (zfNat (0 + n)) ∈ M :=
    codeBase_mem (TransitiveModel.trans omega_mem (zfNat_mem_omega (0 + n)))
  have hC_sub : val G₀ C_name ⊆ codeBase (zfNat (0 + n)) := hEv.1
  have hlift_tag : ∀ {u}, u ∈ val G₀ C_name →
      ∃ p ∈ G₀, P₀.Le p p₀ ∧ ForcesInNice P₀ C_nice p u := fun hu ↦ by
    obtain ⟨p₁, hp₁G, hF₁⟩ :=
      (mem_evalNicePair_iff_forcesInNice hG₀ hBCm hCnm hC_rsub (hC_sub hu)).mp (hC_eq ▸ hu)
    obtain ⟨p, hpG, hpp₁, hpp₀⟩ := hG₀.directed hp₁G hp₀G
    exact ⟨p, hpG, hpp₀, hF₁.mono (hG₀.subset hpG) hpp₁⟩
  have hproj_mem : ∀ {p}, p ∈ G₀ → apply emb.fn p ∈ G₁ := fun hp ↦
    (hproj.symm ▸ hp : _ ∈ emb.preimage G₁).2
  have hp₀_G1 : apply emb.fn p₀ ∈ G₁ := hproj_mem hp₀G
  have hy_tup : y ∈ tuples W₁ (cantorRealsIn W₁) (zfNat (0 + n)) := by
    have ⟨hH₁, hW₁⟩ := Tools.ro_generic_of hG₁
    have hz := iterZName_mem_tuples S (0 + n) hH₁
    have hcast : ∀ {U₁ U₂ : Set ZFSet.{u}} [TransitiveModel U₁] [TransitiveModel U₂]
        {z : ZFSet.{u}}, U₁ = U₂ →
        z ∈ tuples U₁ (cantorRealsIn U₁) (zfNat (0 + n)) →
        z ∈ tuples U₂ (cantorRealsIn U₂) (zfNat (0 + n)) := by rintro _ _ _ _ _ rfl; exact id
    exact hcast hW₁ hz
  have hy_on : ∀ a ∈ (extraZeroLift s c (0 + n)).P,
      a ∈ (baseEmbedIter S (0 + n)).preimage G₁ → CaptureVertices.On (zfNat (0 + n)) y a := by
    intro a _ haG i hi
    have hGb := generic_down_ground ((baseEmbedIter S (0 + n)).preimage_isGeneric hG₁)
    have hv : y = val ((baseEmbedIter S (0 + n)).preimage G₁) (sacksTupleName c (0 + n)) :=
      val_iterZName S (0 + n) hG₁
    rw [hv, apply_val_sacksTupleName c hGb hi]
    exact inTreeBody_of_generic c hGb hi haG
  have hbase_mem : ∀ {a u}, a ∈ (extraZeroLift s c (0 + n)).P → u ∈ s.base.pool δ →
      ZFSet.pair a u ∈ G₁ → a ∈ (baseEmbedIter S (0 + n)).preimage G₁ := fun {a u} ha hu hwG ↦
    ⟨ha, by
      rw [apply_baseEmbedIter S (0 + n) ha]
      exact hG₁.upward hwG (ZFSet.pair_mem_prod.mpr ⟨ha, mem_pool.mpr (s.base.empty_valid δ)⟩)
        ((S.iters (0 + n)).le_iff.mpr ⟨ha, hu, ha, mem_pool.mpr (s.base.empty_valid δ),
          (extraZeroLift s c (0 + n)).le_refl a ha,
          (S.iters (0 + n)).extends_of_subset ha (mem_pool.mp hu) (s.base.empty_valid δ)
            fun _ h ↦ (ZFSet.notMem_empty _ h).elim⟩)⟩
  obtain ⟨A₁, _, hEv₁⟩ := hasEval_cantor_lift hW₀W₁ hC_m hEv
  have hEv₁_keep := hEv₁
  obtain ⟨_, _, E, hEm₁, α', hα'₁, rk', hrk'₁, hce, hdom0, _⟩ := hEv₁
  have hmain : ∀ β, ∀ nd ∈ dom E, apply rk' nd = β →
      (∃ r ∈ G₁, ZFSet.pair nd r ∈ Hpos ∨ ZFSet.pair nd r ∈ Hneg) →
      (y ∈ apply E nd ↔ ∃ r ∈ G₁, ZFSet.pair nd r ∈ Hpos) ∧
      (y ∉ apply E nd ↔ ∃ r ∈ G₁, ZFSet.pair nd r ∈ Hneg) := by
    intro β; induction β using ZFSet.inductionOn with
    | h β ih =>
      intro nd hnd hβ ⟨r_h, hr_hG, hr_h⟩
      have hsf : nd ∈ finSeqs ZFSet.omega.{u} := by
        rcases hce.node nd hnd with ⟨_, _, _, _, _, _, hc, _⟩ | ⟨hc, _, _, _⟩ | ⟨hc, _, _⟩ <;>
          exact (ZFSet.pair_mem_prod.mp (hC_sub hc)).1
      rcases hce.node nd hnd with ⟨i, hi, j, hj, k, hk, hc, hEs⟩ |
        ⟨hc, hch, hrk, hEs⟩ | ⟨hc, hch, hEs⟩
      · obtain ⟨p, hpG, _, hFp⟩ := hlift_tag hc
        have hcyl : y ∈ apply E nd ↔ apply (apply y i) j = k := by
          rw [hEs, cylSet, ZFSet.mem_sep]; exact ⟨And.right, fun h ↦ ⟨hy_tup, h⟩⟩
        have hpos_i : ∀ r ∈ G₁, ZFSet.pair nd r ∈ Hpos → y ∈ apply E nd := fun r hrG hrH ↦ by
          obtain ⟨w, hwG, hwr, hwp⟩ := hG₁.directed hrG (hproj_mem hpG)
          obtain ⟨a, ha, u, hu, rfl⟩ := ZFSet.mem_prod.mp (hG₁.subset hwG)
          have hwp' := hDec.pos_down nd r _ hrH (hG₁.subset hwG) hwr
          have ha_l := (hDec.leaf nd hsf i hi j hj k hk p (hG₀.subset hpG) hFp
            a ha u hu (hG₁.subset hwG) hwp (Or.inl hwp')).1 hwp'
          exact hcyl.mpr ((leaf_sound_on_ff hi hj hy_tup
            (hy_on a ha (hbase_mem ha hu hwG))).1 ha_l)
        have hneg_i : ∀ r ∈ G₁, ZFSet.pair nd r ∈ Hneg → y ∉ apply E nd := fun r hrG hrH hm ↦ by
          obtain ⟨w, hwG, hwr, hwp⟩ := hG₁.directed hrG (hproj_mem hpG)
          obtain ⟨a, ha, u, hu, rfl⟩ := ZFSet.mem_prod.mp (hG₁.subset hwG)
          have hwn' := hDec.neg_down nd r _ hrH (hG₁.subset hwG) hwr
          have ha_l := (hDec.leaf nd hsf i hi j hj k hk p (hG₀.subset hpG) hFp
            a ha u hu (hG₁.subset hwG) hwp (Or.inr hwn')).2 hwn'
          exact (leaf_sound_on_ff hi hj hy_tup
            (hy_on a ha (hbase_mem ha hu hwG))).2 ha_l (hcyl.mp hm)
        exact ⟨⟨fun hm ↦ hr_h.elim (fun h ↦ ⟨r_h, hr_hG, h⟩)
            (fun h ↦ (hneg_i r_h hr_hG h hm).elim), fun ⟨r, hrG, hrH⟩ ↦ hpos_i r hrG hrH⟩,
          ⟨fun hnm ↦ hr_h.elim (fun h ↦ (hnm (hpos_i r_h hr_hG h)).elim)
            (fun h ↦ ⟨r_h, hr_hG, h⟩), fun ⟨r, hrG, hrH⟩ ↦ hneg_i r hrG hrH⟩⟩
      · obtain ⟨p, hpG, _, hFp⟩ := hlift_tag hc
        obtain ⟨w₀, hw₀G, hw₀h, hw₀p⟩ := hG₁.directed hr_hG (hproj_mem hpG)
        have hch_dec : ∃ r ∈ G₁, ZFSet.pair (snocSeq nd (zfNat 0)) r ∈ Hpos ∨
            ZFSet.pair (snocSeq nd (zfNat 0)) r ∈ Hneg :=
          hr_h.elim
            (fun h ↦ ⟨w₀, hw₀G, Or.inr
              ((hDec.compl nd hsf p (hG₀.subset hpG) hFp w₀ (hG₁.subset hw₀G) hw₀p).1
                (hDec.pos_down nd r_h w₀ h (hG₁.subset hw₀G) hw₀h))⟩)
            (fun h ↦ ⟨w₀, hw₀G, Or.inl
              ((hDec.compl nd hsf p (hG₀.subset hpG) hFp w₀ (hG₁.subset hw₀G) hw₀p).2.1
                (hDec.neg_down nd r_h w₀ h (hG₁.subset hw₀G) hw₀h))⟩)
        obtain ⟨ihp, ihn⟩ := ih _ (hβ ▸ hrk) _ hch rfl hch_dec
        have hcmp : y ∈ apply E nd ↔ y ∉ apply E (snocSeq nd (zfNat 0)) := by
          rw [hEs, mem_neg]; exact ⟨And.right, fun h ↦ ⟨hy_tup, h⟩⟩
        refine ⟨⟨fun hm ↦ ?_, fun ⟨r, hrG, hrH⟩ ↦ ?_⟩,
          ⟨fun hnm ↦ ?_, fun ⟨r, hrG, hrH⟩ ↦ ?_⟩⟩
        · obtain ⟨r, hrG, hrN⟩ := ihn.mp (hcmp.mp hm)
          obtain ⟨w, hwG, hwr, hww₀⟩ := hG₁.directed hrG hw₀G
          exact ⟨w, hwG, ((hDec.compl nd hsf p (hG₀.subset hpG) hFp w (hG₁.subset hwG)
              (hww₀.trans hw₀p)).2.2
            (hr_h.imp
              (fun h ↦ hDec.pos_down nd r_h w h (hG₁.subset hwG) (hww₀.trans hw₀h))
              (fun h ↦ hDec.neg_down nd r_h w h (hG₁.subset hwG) (hww₀.trans hw₀h)))).1
            (hDec.neg_down _ r w hrN (hG₁.subset hwG) hwr)⟩
        · obtain ⟨w, hwG, hwr, hwp⟩ := hG₁.directed hrG (hproj_mem hpG)
          exact hcmp.mpr (ihn.mpr ⟨w, hwG,
            (hDec.compl nd hsf p (hG₀.subset hpG) hFp w (hG₁.subset hwG) hwp).1
              (hDec.pos_down nd r w hrH (hG₁.subset hwG) hwr)⟩)
        · obtain ⟨r, hrG, hrP⟩ := ihp.mp (not_not.mp (hcmp.not.mp hnm))
          obtain ⟨w, hwG, hwr, hww₀⟩ := hG₁.directed hrG hw₀G
          exact ⟨w, hwG, ((hDec.compl nd hsf p (hG₀.subset hpG) hFp w (hG₁.subset hwG)
              (hww₀.trans hw₀p)).2.2
            (hr_h.imp
              (fun h ↦ hDec.pos_down nd r_h w h (hG₁.subset hwG) (hww₀.trans hw₀h))
              (fun h ↦ hDec.neg_down nd r_h w h (hG₁.subset hwG) (hww₀.trans hw₀h)))).2
            (hDec.pos_down _ r w hrP (hG₁.subset hwG) hwr)⟩
        · obtain ⟨w, hwG, hwr, hwp⟩ := hG₁.directed hrG (hproj_mem hpG)
          exact fun hm ↦ hcmp.mp hm (ihp.mpr ⟨w, hwG,
            (hDec.compl nd hsf p (hG₀.subset hpG) hFp w (hG₁.subset hwG) hwp).2.1
              (hDec.neg_down nd r w hrH (hG₁.subset hwG) hwr)⟩)
      · obtain ⟨p, hpG, hpp₀, hFp⟩ := hlift_tag hc
        have hu_iff : y ∈ apply E nd ↔ ∃ k ∈ ZFSet.omega.{u}, y ∈ apply E (snocSeq nd k) := by
          rw [hEs, ZFSet.mem_sep]; exact ⟨And.right, fun h ↦ ⟨hy_tup, h⟩⟩
        have hndm : nd ∈ M := TransitiveModel.trans (finSeqs_mem_of_mem omega_mem) hsf
        have hpos_i : ∀ r ∈ G₁, ZFSet.pair nd r ∈ Hpos → y ∈ apply E nd := fun r hrG hrH ↦ by
          obtain ⟨w₀, hw₀G, hw₀r, hw₀p⟩ := hG₁.directed hrG (hproj_mem hpG)
          have hpos_w := hDec.pos_down nd r w₀ hrH (hG₁.subset hw₀G) hw₀r
          let Dw := ZFSet.sep (fun q' ↦ ¬ Pₙ.Compat q' w₀ ∨
            ∃ k ∈ ZFSet.omega.{u}, ZFSet.pair (snocSeq nd k) q' ∈ Hpos) Pₙ.P
          have hDw_den : Pₙ.IsDense Dw := fun q' hq' ↦ by
            by_cases hc' : Pₙ.Compat q' w₀
            · obtain ⟨w₁, hw₁, hw₁q', hw₁w₀⟩ := hc'
              obtain ⟨r₁, hr₁, hr₁w₁, k, hk, hr₁H⟩ :=
                (hDec.union nd hsf p (hG₀.subset hpG) hFp w₀ (hG₁.subset hw₀G) hw₀p).1 hpos_w
                  w₁ hw₁ hw₁w₀
              exact ⟨r₁, ZFSet.mem_sep.mpr ⟨hr₁, Or.inr ⟨k, hk, hr₁H⟩⟩, hr₁w₁.trans hw₁q'⟩
            · exact ⟨q', ZFSet.mem_sep.mpr ⟨hq', Or.inl hc'⟩, Pₙ.le_refl q' hq'⟩
          have hDw_m : Dw ∈ M := sep_mem_of_definable (by
            have _ := Pₙ.P_mem; have _ := Pₙ.le_mem
            have _ : Hpos ∈ M := hHpos_m
            have _ : w₀ ∈ M := TransitiveModel.trans Pₙ.P_mem (hG₁.subset hw₀G)
            have _ : ZFSet.omega.{u} ∈ M := omega_mem
            have hdom_d : Definable1 M fun x ↦ x = dom nd := by
              have hd : Definable1 M fun x ↦ ∀ i ∈ M, i ∈ x ↔ ∃ y' ∈ M, ZFSet.pair i y' ∈ nd := by
                zfdef
              exact hd.of_iff fun ρ hρ ↦ by
                dsimp only; rw [internal_ext (hρ 0) (dom_mem hndm)]
                exact forall₂_congr fun i _ ↦ iff_congr Iff.rfl (by
                  rw [mem_dom]; exact exists_congr fun y' ↦
                    ⟨fun ⟨_, h⟩ ↦ h, fun h ↦
                      ⟨TransitiveModel.trans (ran_mem hndm) (mem_ran.mpr ⟨i, h⟩), h⟩⟩)
            have hsn_d : Definable2 M fun a' b ↦ a' = snocSeq nd b := by
              have hd : Definable2 M fun a' b ↦
                  ∃ d ∈ M, d = dom nd ∧ ∀ z ∈ M, z ∈ a' ↔ z = ZFSet.pair d b ∨ z ∈ nd := by
                zfdef [hdom_d]
              exact hd.of_iff fun ρ hρ ↦ by
                constructor
                · rintro ⟨d, _, rfl, hall⟩; exact ZFSet.ext fun z ↦ by
                    by_cases hz : z ∈ M
                    · exact (hall z hz).trans ZFSet.mem_insert_iff.symm
                    · exact ⟨fun h ↦ (hz (TransitiveModel.trans (hρ 0) h)).elim,
                        fun h ↦ (hz (TransitiveModel.trans (snocSeq_mem hndm (hρ 1)) h)).elim⟩
                · intro he
                  exact ⟨dom nd, dom_mem hndm, rfl, fun z _ ↦ by
                    rw [he]; exact ZFSet.mem_insert_iff⟩
            have hd : Definable1 M fun q' ↦
                ¬ (∃ z ∈ Pₙ.P, ZFSet.pair z q' ∈ Pₙ.le ∧ ZFSet.pair z w₀ ∈ Pₙ.le) ∨
                ∃ k ∈ ZFSet.omega.{u}, ∃ sk ∈ M, sk = snocSeq nd k ∧
                  ZFSet.pair sk q' ∈ Hpos := by zfdef [hsn_d]
            exact hd.of_iff fun ρ _ ↦ or_congr Iff.rfl
              (exists_congr fun k ↦ and_congr_right fun hk ↦
                ⟨fun ⟨_, _, he, hm⟩ ↦ he ▸ hm,
                 fun hm ↦ ⟨_, snocSeq_mem hndm (TransitiveModel.trans (M := M) omega_mem hk),
                   rfl, hm⟩⟩)) Pₙ.P_mem
          obtain ⟨q', hq'G, hq'D⟩ := hG₁.meets_dense Dw hDw_m hDw_den
          rcases (ZFSet.mem_sep.mp hq'D).2 with hnc | ⟨k, hk, hr₁H⟩
          · obtain ⟨z, hzG, hzq', hzw₀⟩ := hG₁.directed hq'G hw₀G
            exact (hnc ⟨z, hG₁.subset hzG, hzq', hzw₀⟩).elim
          · obtain ⟨hck, hrk⟩ := hch k hk
            obtain ⟨ihp, _⟩ := ih _ (hβ ▸ hrk) _ hck rfl ⟨q', hq'G, Or.inl hr₁H⟩
            exact hu_iff.mpr ⟨k, hk, ihp.mpr ⟨q', hq'G, hr₁H⟩⟩
        have hDk_hit : ∀ {w₀ k}, w₀ ∈ G₁ → Pₙ.Le w₀ (apply emb.fn p) →
            (ZFSet.pair nd w₀ ∈ Hpos ∨ ZFSet.pair nd w₀ ∈ Hneg) → k ∈ ZFSet.omega.{u} →
            ∃ w ∈ G₁, Pₙ.Le w w₀ ∧
              (ZFSet.pair (snocSeq nd k) w ∈ Hpos ∨ ZFSet.pair (snocSeq nd k) w ∈ Hneg) :=
          fun {w₀ k} hw₀G hw₀p hor₀ hk ↦ by
            have hDk_den : Pₙ.IsDense (ZFSet.sep (fun q' ↦ ¬ Pₙ.Compat q' w₀ ∨
                ZFSet.pair (snocSeq nd k) q' ∈ Hpos ∨
                ZFSet.pair (snocSeq nd k) q' ∈ Hneg) Pₙ.P) := fun q' hq' ↦ by
              by_cases hc' : Pₙ.Compat q' w₀
              · obtain ⟨w₁, hw₁, hw₁q', hw₁w₀⟩ := hc'
                obtain ⟨r₁, hr₁, hr₁w₁, hor⟩ :=
                  hDec.dense_union_child nd hsf w₀ (hG₁.subset hw₀G) hor₀ k hk
                    p (hG₀.subset hpG) hpp₀ hw₀p hFp w₁ hw₁ hw₁w₀
                exact ⟨r₁, ZFSet.mem_sep.mpr ⟨hr₁, Or.inr hor⟩, hr₁w₁.trans hw₁q'⟩
              · exact ⟨q', ZFSet.mem_sep.mpr ⟨hq', Or.inl hc'⟩, Pₙ.le_refl q' hq'⟩
            have hDk_m : ZFSet.sep (fun q' ↦ ¬ Pₙ.Compat q' w₀ ∨
                ZFSet.pair (snocSeq nd k) q' ∈ Hpos ∨
                ZFSet.pair (snocSeq nd k) q' ∈ Hneg) Pₙ.P ∈ M :=
              sep_mem_of_definable (by
                have _ := Pₙ.P_mem; have _ := Pₙ.le_mem
                have _ : Hpos ∈ M := hHpos_m; have _ : Hneg ∈ M := hHneg_m
                have _ : w₀ ∈ M := TransitiveModel.trans Pₙ.P_mem (hG₁.subset hw₀G)
                have _ : snocSeq nd k ∈ M :=
                  snocSeq_mem hndm (TransitiveModel.trans (M := M) omega_mem hk)
                unfold ForcingPoset.Compat ForcingPoset.Le; zfdef) Pₙ.P_mem
            obtain ⟨q', hq'G, hq'D⟩ := hG₁.meets_dense _ hDk_m hDk_den
            obtain ⟨w, hwG, hww₀, hwq'⟩ := hG₁.directed hw₀G hq'G
            refine ⟨w, hwG, hww₀, ?_⟩
            rcases (ZFSet.mem_sep.mp hq'D).2 with hnc | h | h
            · exact (hnc ⟨w, hG₁.subset hwG, hwq', hww₀⟩).elim
            · exact Or.inl (hDec.pos_down _ q' w h (hG₁.subset hwG) hwq')
            · exact Or.inr (hDec.neg_down _ q' w h (hG₁.subset hwG) hwq')
        have hneg_i : ∀ r ∈ G₁, ZFSet.pair nd r ∈ Hneg → y ∉ apply E nd := fun r hrG hrH hm ↦ by
          obtain ⟨k, hk, hyk⟩ := hu_iff.mp hm
          obtain ⟨w₀, hw₀G, hw₀r, hw₀p⟩ := hG₁.directed hrG (hproj_mem hpG)
          have hneg_w := hDec.neg_down nd r w₀ hrH (hG₁.subset hw₀G) hw₀r
          obtain ⟨w, hwG, hww₀, hdec_k⟩ := hDk_hit hw₀G hw₀p (Or.inr hneg_w) hk
          have hck_neg : ZFSet.pair (snocSeq nd k) w ∈ Hneg :=
            hdec_k.resolve_left ((hDec.union nd hsf p (hG₀.subset hpG) hFp w₀
              (hG₁.subset hw₀G) hw₀p).2.2 hneg_w k hk w (hG₁.subset hwG) hww₀)
          obtain ⟨hck, hrk⟩ := hch k hk
          obtain ⟨_, ihn⟩ := ih _ (hβ ▸ hrk) _ hck rfl ⟨w, hwG, Or.inr hck_neg⟩
          exact ihn.mpr ⟨w, hwG, hck_neg⟩ hyk
        refine ⟨⟨fun hm ↦ ?_, fun ⟨r, hrG, hrH⟩ ↦ hpos_i r hrG hrH⟩,
          ⟨fun hnm ↦ hr_h.elim (fun h ↦ (hnm (hpos_i r_h hr_hG h)).elim)
            (fun h ↦ ⟨r_h, hr_hG, h⟩), fun ⟨r, hrG, hrH⟩ ↦ hneg_i r hrG hrH⟩⟩
        obtain ⟨k, hk, hyk⟩ := hu_iff.mp hm
        obtain ⟨w₀, hw₀G, hw₀h, hw₀p⟩ := hG₁.directed hr_hG (hproj_mem hpG)
        have hor₀ := hr_h.imp
          (fun h ↦ hDec.pos_down nd r_h w₀ h (hG₁.subset hw₀G) hw₀h)
          (fun h ↦ hDec.neg_down nd r_h w₀ h (hG₁.subset hw₀G) hw₀h)
        obtain ⟨w, hwG, hww₀, hdec_k⟩ := hDk_hit hw₀G hw₀p hor₀ hk
        obtain ⟨hck, hrk⟩ := hch k hk
        obtain ⟨ihp, _⟩ := ih _ (hβ ▸ hrk) _ hck rfl ⟨w, hwG, hdec_k⟩
        obtain ⟨r₁, hr₁G, hr₁H⟩ := ihp.mp hyk
        obtain ⟨z, hzG, hzw, hzr₁⟩ := hG₁.directed hwG hr₁G
        have hor_z := hor₀.imp
          (fun h ↦ hDec.pos_down nd w₀ z h (hG₁.subset hzG) (hzw.trans hww₀))
          (fun h ↦ hDec.neg_down nd w₀ z h (hG₁.subset hzG) (hzw.trans hww₀))
        exact ⟨z, hzG, (hDec.union nd hsf p (hG₀.subset hpG) hFp z (hG₁.subset hzG)
          ((hzw.trans hww₀).trans hw₀p)).2.1 hor_z
          ⟨k, hk, hDec.pos_down _ r₁ z hr₁H (hG₁.subset hzG) hzr₁⟩⟩
  have hDr_den : Pₙ.IsDense (ZFSet.sep (fun r ↦ ¬ Pₙ.Compat r (apply emb.fn p₀) ∨
      ZFSet.pair ∅ r ∈ Hpos ∨ ZFSet.pair ∅ r ∈ Hneg) Pₙ.P) := fun r hr ↦ by
    by_cases hc' : Pₙ.Compat r (apply emb.fn p₀)
    · obtain ⟨w, hw, hwr, hwp⟩ := hc'
      obtain ⟨w', hw', hw'w, hor⟩ := hDec.dense_root w hw hwp
      exact ⟨w', ZFSet.mem_sep.mpr ⟨hw', Or.inr hor⟩, hw'w.trans hwr⟩
    · exact ⟨r, ZFSet.mem_sep.mpr ⟨hr, Or.inl hc'⟩, Pₙ.le_refl r hr⟩
  have hDr_m : ZFSet.sep (fun r ↦ ¬ Pₙ.Compat r (apply emb.fn p₀) ∨
      ZFSet.pair ∅ r ∈ Hpos ∨ ZFSet.pair ∅ r ∈ Hneg) Pₙ.P ∈ M :=
    sep_mem_of_definable (by
      have _ := Pₙ.P_mem; have _ := Pₙ.le_mem
      have _ : apply emb.fn p₀ ∈ M := TransitiveModel.trans Pₙ.P_mem (hG₁.subset hp₀_G1)
      have _ : (∅ : ZFSet.{u}) ∈ M := empty_mem M
      have _ := hHpos_m; have _ := hHneg_m
      unfold ForcingPoset.Compat ForcingPoset.Le; zfdef) Pₙ.P_mem
  obtain ⟨r₀, hr₀G, hr₀D⟩ := hG₁.meets_dense _ hDr_m hDr_den
  have hdec0 : ZFSet.pair ∅ r₀ ∈ Hpos ∨ ZFSet.pair ∅ r₀ ∈ Hneg := by
    rcases (ZFSet.mem_sep.mp hr₀D).2 with hnc | hor
    · obtain ⟨z, hzG, hzr₀, hzp₀⟩ := hG₁.directed hr₀G hp₀_G1
      exact (hnc ⟨z, hG₁.subset hzG, hzr₀, hzp₀⟩).elim
    · exact hor
  obtain ⟨hpos0, hneg0⟩ := hmain (apply rk' ∅) ∅ hdom0 rfl ⟨r₀, hr₀G, hdec0⟩
  have hev_iff : evalCodeOn W₁ (0 + n) (val G₀ C_name) y ↔ y ∈ apply E ∅ := by
    have hE0 : HasEval W₁ (cantorRealsIn W₁) (zfNat (0 + n)) (val G₀ C_name) (apply E ∅) :=
      ⟨hC_sub, hEv₁_keep.2.1, E, hEm₁, α', hα'₁, rk', hrk'₁, hce, hdom0, rfl⟩
    refine ⟨fun ⟨B, _, hB, hyB⟩ ↦
      (hasEval_mem_iff (fun _ h ↦ h) (cantorRealsIn_mem (M := W₁))
        (zfNat_mem_omega (0 + n)) hE0 hB y hy_tup).mpr hyB,
      fun hm ↦ ⟨apply E ∅, apply_mem hEm₁ (empty_mem W₁), hE0, hm⟩⟩
  rw [hev_iff]
  constructor
  · intro hqG
    obtain ⟨w, hwG, hwq, hwp⟩ := hG₁.directed hqG hp₀_G1
    by_contra hny
    obtain ⟨r, hrG, hrH⟩ := hneg0.mp hny
    obtain ⟨z, hzG, hzw, hzr⟩ := hG₁.directed hwG hrG
    exact (hroot z (hG₁.subset hzG) (hzw.trans hwp)).1 (hzw.trans hwq)
      (hDec.neg_down ∅ r z hrH (hG₁.subset hzG) hzr)
  · intro hyE
    obtain ⟨r, hrG, hrH⟩ := hpos0.mp hyE
    by_contra hnq
    let Dq := ZFSet.sep (fun w ↦ Pₙ.Le w q ∨ ¬ Pₙ.Compat w q) Pₙ.P
    have hDq_m : Dq ∈ M := sep_mem_of_definable (by
      have _ := Pₙ.P_mem; have _ := Pₙ.le_mem
      have _ : q ∈ M := TransitiveModel.trans Pₙ.P_mem hqP
      unfold ForcingPoset.Compat ForcingPoset.Le; zfdef) Pₙ.P_mem
    obtain ⟨w, hwG, hwD⟩ := hG₁.meets_dense Dq hDq_m fun w hw ↦ by
      by_cases hc' : Pₙ.Compat w q
      · obtain ⟨z, hz, hzw, hzq⟩ := hc'
        exact ⟨z, ZFSet.mem_sep.mpr ⟨hz, Or.inl hzq⟩, hzw⟩
      · exact ⟨w, ZFSet.mem_sep.mpr ⟨hw, Or.inr hc'⟩, Pₙ.le_refl w hw⟩
    rcases (ZFSet.mem_sep.mp hwD).2 with hwq | hnc
    · exact hnq (hG₁.upward hwG hqP hwq)
    · obtain ⟨z, hzG, hzw, hzr⟩ := hG₁.directed hwG hrG
      obtain ⟨z', hz'G, hz'z, hz'p⟩ := hG₁.directed hzG hp₀_G1
      have hnc' : ¬ Pₙ.Compat z' q := fun ⟨u, hu, huz', huq⟩ ↦
        hnc ⟨u, hu, huz'.trans (hz'z.trans hzw), huq⟩
      exact (hroot z' (hG₁.subset hz'G) hz'p).2 hnc'
        (hDec.pos_down ∅ r z' hrH (hG₁.subset hz'G) (hz'z.trans hzr))

set_option linter.longDeclaration false in
/-- From `exists_goodCodeDec_map_in_N`, construct a single `P₀`-name `G_name ∈ N`
evaluating in `N[G₀ ∩ N] = genericSubmodel P₀ N G₀` to a relation `G_eval`
such that for every `q ∈ B`, its slice `C_q := { u ∈ codeBase | (q, u) ∈ G_eval }`
reads `q` both in `W₀` at `x` and in every full generic `W₁ = M[G₁]` extending `G₀`. -/
theorem read_countable_set_name
    {S : RemapStageData s c P_tag δ}
    {params : ZFSet.{u}} {gm : GoodCutModel s θ} (mp : ModelParams S params gm)
    (R : TowerRO S)
    (h1_0N : (S.iters 0).poset.one ∈ gm.middleSubmodel)
    (h0N : (∅ : ZFSet.{u}) ∈ gm.middleSubmodel)
    {n : ℕ} (hn : 0 < n) (hEmb0N : (S.emb 0 n).fn ∈ gm.middleSubmodel)
    (hemb_appN : ∀ p ∈ (S.iters 0).poset.P, p ∈ gm.middleSubmodel →
      apply (S.emb 0 n).fn p ∈ gm.middleSubmodel)
    {B : ZFSet.{u}} (hBN : B ∈ gm.middleSubmodel)
    (hBsub : B ⊆ (S.iters (0 + n)).poset.P) (hBcnt : IsCountableIn s.middle.carrier B)
    {G₀ : Set ZFSet.{u}} (hG₀ : IsGeneric (S.iters 0).poset G₀) :
    ∃ G_name ∈ gm.middleSubmodel, IsName (S.iters 0).poset.P G_name ∧
      let W₀ := (s.middle.extend (S.iters 0).poset hG₀).carrier
      ∀ q ∈ B,
        let Cq := ZFSet.sep (fun u ↦ ZFSet.pair q u ∈ val G₀ G_name) (codeBase (zfNat (0 + n)))
        Cq ∈ W₀ ∧
        (∃ A ∈ W₀, HasEval W₀ (cantorRealsIn W₀) (zfNat (0 + n)) Cq A) ∧
        (∀ x ∈ tuples s.middle.carrier c.X (zfNat (0 + n)),
          ∀ G_x : Set ZFSet.{u},
            IsElemGeneric (S.iters (0 + n)).poset gm.middleSubmodel G_x →
            MatchesBase S (0 + n) gm.middleSubmodel x G_x →
            (∀ p ∈ (S.iters 0).poset.P, p ∈ gm.middleSubmodel →
              (p ∈ G₀ ↔ ∃ r ∈ G_x,
                (S.iters (0 + n)).poset.Le r (apply (S.emb 0 n).fn p))) →
            (q ∈ G_x ↔ evalCodeOn W₀ (0 + n) Cq x)) ∧
        (∀ G₁, ∀ hG₁ : IsGeneric (S.iters (0 + n)).poset G₁,
          (S.emb 0 n).preimage G₁ = G₀ →
          (q ∈ G₁ ↔ evalCodeOn (s.middle.extend (S.iters (0 + n)).poset hG₁).carrier
            (0 + n) Cq
            (val (CaptureTheta.roFilter (S.iters (0 + n)).poset G₁)
              (iterZName S (0 + n))))) := by
  let M := s.middle.carrier
  let P₀ := (S.iters 0).poset
  let Pₙ := (S.iters (0 + n)).poset
  let emb := S.emb 0 n
  let N := gm.middleSubmodel
  have hθM := s.ground_sub gm.theta_mem
  have hθReg := mp.theta_reg_M
  have h1θ := mp.aleph1_lt_theta
  have hωθ := omega_mem_of_aleph1_mem hθReg h1θ
  have hEl := mp.elem.2.2
  have hH := heredCardLtIn_isTransitive hθM hθReg.1
  have hP₀N := mp.iterP_mem 0
  have hL₀N := mp.iterLe_mem 0
  have hPₙN := mp.iterP_mem (0 + n)
  have hLₙN := mp.iterLe_mem (0 + n)
  have hωN : ZFSet.omega.{u} ∈ N := elemSubmodel_omega_mem hθM hθReg hωθ hEl ⟨∅, h0N⟩
  have hcbN : codeBase (zfNat (0 + n)) ∈ N := codeBase_mem_N hθM hθReg hωθ hEl hωN (0 + n)
  have hBsubN : B ⊆ N := elemSubmodel_countable_subset hθM hθReg hωθ hEl hBN hBcnt
  obtain ⟨Φ, hΦN, hΦfn, hΦdom, hΦspec⟩ :=
    exists_goodCodeDec_map_in_N mp R h1_0N h0N hn hEmb0N hBN hBsub hBcnt
  let cb := codeBase (zfNat (0 + n))
  let domN := ZFSet.prod B cb
  let P_pred : ZFSet.{u} → Prop := fun z ↦
    ∃ q ∈ B, ∃ u ∈ cb, ∃ r ∈ P₀.P, z = ZFSet.pair (check P₀.one (ZFSet.pair q u)) r ∧
      ∃ A ∈ heredCardLtIn M θ, ∃ g ∈ heredCardLtIn M θ,
        ZFSet.pair q (ZFSet.pair A g) ∈ Φ ∧
        ∃ p₀ ∈ A, P₀.Le r p₀ ∧
          ∃ C ∈ heredCardLtIn M θ, ∃ rk ∈ heredCardLtIn M θ,
          ∃ Hp ∈ heredCardLtIn M θ, ∃ Hn ∈ heredCardLtIn M θ,
            ZFSet.pair p₀ (ZFSet.pair (ZFSet.pair C rk) (ZFSet.pair Hp Hn)) ∈ g ∧
            ∃ r' ∈ P₀.P, P₀.Le r r' ∧ ZFSet.pair u r' ∈ C
  let U_sup := ZFSet.prod (ZFSet.sep (fun ck ↦ ∃ d ∈ domN, ck = check P₀.one d)
    (heredCardLtIn M θ)) P₀.P
  let G_name := ZFSet.sep P_pred U_sup
  have hG_sup_sub : ∀ q ∈ B, ∀ u ∈ cb, ∀ r ∈ P₀.P,
      ZFSet.pair (check P₀.one (ZFSet.pair q u)) r ∈ U_sup := fun q hq u hu r hr ↦
    ZFSet.pair_mem_prod.mpr ⟨ZFSet.mem_sep.mpr
      ⟨check_mem_heredCardLtIn hθM hθReg hωθ (hEl.1 h1_0N)
          (pair_mem_heredCardLtIn hθM hθReg hωθ (hH _ (hEl.1 hBN) hq) (hH _ (hEl.1 hcbN) hu)),
       ZFSet.pair q u, ZFSet.pair_mem_prod.mpr ⟨hq, hu⟩, rfl⟩, hr⟩
  have hGname_N : G_name ∈ N := by
    have hdomN : domN ∈ N := elemSubmodel_prod_ff hθM hθReg hωθ hEl hBN hcbN
    have hckN := elemSubmodel_checkImg_ff hθM hθReg hωθ hEl h1_0N hdomN
    have hUsupN := elemSubmodel_prod_ff hθM hθReg hωθ hEl hckN hP₀N
    -- `l = [B, cb, P₀.P, P₀.le, P₀.one, Φ]`, so `0=z, 1=B, 2=cb, 3=P₀.P, 4=P₀.le, 5=P₀.one, 6=Φ`.
    have hfm : HThetaFormula M θ fun ρ ↦
        ∃ q ∈ ρ 1, ∃ u ∈ ρ 2, ∃ r ∈ ρ 3,
          ρ 0 = ZFSet.pair (check (ρ 5) (ZFSet.pair q u)) r ∧
          ∃ A ∈ heredCardLtIn M θ, ∃ g ∈ heredCardLtIn M θ,
            ZFSet.pair q (ZFSet.pair A g) ∈ ρ 6 ∧
            ∃ p₀ ∈ A, ZFSet.pair r p₀ ∈ ρ 4 ∧
              ∃ C ∈ heredCardLtIn M θ, ∃ rk ∈ heredCardLtIn M θ,
              ∃ Hp ∈ heredCardLtIn M θ, ∃ Hn ∈ heredCardLtIn M θ,
                ZFSet.pair p₀ (ZFSet.pair (ZFSet.pair C rk) (ZFSet.pair Hp Hn)) ∈ g ∧
                ∃ r' ∈ ρ 3, ZFSet.pair r r' ∈ ρ 4 ∧ ZFSet.pair u r' ∈ C :=
      htheta_bex_ff hθM hθReg (HThetaTerm.var 1)
        (htheta_bex_ff hθM hθReg (HThetaTerm.var 3)
          (htheta_bex_ff hθM hθReg (HThetaTerm.var 5)
            -- `0=r, 1=u, 2=q, 3=z, 4=B, 5=cb, 6=P₀.P, 7=P₀.le, 8=P₀.one, 9=Φ`
            ((HThetaFormula.eq (HThetaTerm.var 3)
                (HThetaTerm.pair hθM hθReg hωθ
                  (HThetaTerm.check hθM hθReg hωθ (HThetaTerm.var 8)
                    (HThetaTerm.pair hθM hθReg hωθ (HThetaTerm.var 2) (HThetaTerm.var 1)))
                  (HThetaTerm.var 0))).and
              (HThetaFormula.ex (HThetaFormula.ex
                -- `0=g, 1=A, 2=r, 3=u, 4=q, 5=z, 6=B, 7=cb, 8=P₀.P, 9=P₀.le, 10=P₀.one, 11=Φ`
                ((htheta_pair_mem_ff hθM hθReg hωθ (HThetaTerm.var 4)
                    (HThetaTerm.pair hθM hθReg hωθ (HThetaTerm.var 1) (HThetaTerm.var 0))
                    (HThetaTerm.var 11)).and
                  (htheta_bex_ff hθM hθReg (HThetaTerm.var 1)
                    -- `0=p₀, 1=g, 2=A, 3=r, 4=u, 5=q, ..., 9=P₀.P, 10=P₀.le`
                    ((htheta_pair_mem_ff hθM hθReg hωθ (HThetaTerm.var 3) (HThetaTerm.var 0)
                        (HThetaTerm.var 10)).and
                      (HThetaFormula.ex (HThetaFormula.ex (HThetaFormula.ex (HThetaFormula.ex
                        -- `0=Hn, 1=Hp, 2=rk, 3=C, 4=p₀, 5=g, 6=A, 7=r, 8=u, ..., 13=P₀.P, 14=P₀.le`
                        ((htheta_pair_mem_ff hθM hθReg hωθ (HThetaTerm.var 4)
                            (HThetaTerm.pair hθM hθReg hωθ
                              (HThetaTerm.pair hθM hθReg hωθ (HThetaTerm.var 3) (HThetaTerm.var 2))
                              (HThetaTerm.pair hθM hθReg hωθ (HThetaTerm.var 1) (HThetaTerm.var 0)))
                            (HThetaTerm.var 5)).and
                          (htheta_bex_ff hθM hθReg (HThetaTerm.var 13)
                            ((htheta_pair_mem_ff hθM hθReg hωθ (HThetaTerm.var 8) (HThetaTerm.var 0)
                                (HThetaTerm.var 15)).and
                              (htheta_pair_mem_ff hθM hθReg hωθ (HThetaTerm.var 9)
                                (HThetaTerm.var 0) (HThetaTerm.var 4)))))))))))))))))
    obtain ⟨φ, hφ⟩ := hfm
    let l : List ZFSet.{u} := [B, cb, P₀.P, P₀.le, P₀.one, Φ]
    have hl : ∀ x ∈ l, x ∈ N := by
      intro x hx; simp only [l, List.mem_cons, List.not_mem_nil, or_false] at hx
      rcases hx with rfl | rfl | rfl | rfl | rfl | rfl <;> assumption
    exact sep_mem_N_of_realize_ff hθM hθReg hEl h0N hUsupN hl (φ := φ) fun z hz ↦
      (by simp only [P_pred, ForcingPoset.Le, l, envCons_zero, envCons_succ, envOfList,
        List.getD_cons_zero, List.getD_cons_succ] : _ ↔ _).trans
        (hφ _ fun i ↦ by cases i with
          | zero => exact hH _ (hEl.1 hUsupN) hz
          | succ j => exact hEl.1 (envOfList_mem_N h0N hl j)).symm
  have hGname_is : IsName P₀.P G_name := by
    rw [IsName]; intro z hz
    obtain ⟨_, q, _, u, _, r, hr, rfl, _⟩ := ZFSet.mem_sep.mp hz
    exact ⟨⟨check P₀.one (ZFSet.pair q u), mem_dom.mpr ⟨r, hz⟩⟩, r, hr, rfl,
      isName_check P₀.one_mem_P _⟩
  have hGname_M : G_name ∈ M := ((mem_heredCardLtIn hθM hθReg.1).mp (hEl.1 hGname_N)).1
  refine ⟨G_name, hGname_N, hGname_is, fun q hqB ↦ ?_⟩
  obtain ⟨A_q, g_q, hqΦ, hAq_mac, hgf, hgd, hgw⟩ := hΦspec q hqB
  have hqN : q ∈ N := hBsubN hqB
  have hqP : q ∈ Pₙ.P := hBsub hqB
  have hpr_eq : ZFSet.pair A_q g_q = apply Φ q := (apply_eq_of_mem hΦfn hqΦ).symm
  have hpr_N : ZFSet.pair A_q g_q ∈ N := hpr_eq ▸ elemSubmodel_apply_ff hθM hθReg hEl hΦN hqN
  have ⟨hAq_N, hgq_N⟩ := elemSubmodel_pair_proj_mem hθM hθReg hEl hpr_N
  have hAq_cnt : IsCountableIn M A_q :=
    S.cccs 0 A_q ((mem_heredCardLtIn hθM hθReg.1).mp (hEl.1 hAq_N)).1 hAq_mac.1
  have hAq_subN : A_q ⊆ N := elemSubmodel_countable_subset hθM hθReg hωθ hEl hAq_N hAq_cnt
  have hden : P₀.IsDense (ZFSet.sep (fun p ↦ ∃ a ∈ A_q, P₀.Le p a) P₀.P) := fun p hp ↦ by
    obtain ⟨a, ha, z, hz, hzp, hza⟩ := hAq_mac.2 p hp
    exact ⟨z, ZFSet.mem_sep.mpr ⟨hz, a, ha, hza⟩, hzp⟩
  have hD_m : ZFSet.sep (fun p ↦ ∃ a ∈ A_q, P₀.Le p a) P₀.P ∈ M :=
    sep_mem_of_definable (by
      have _ := ((mem_heredCardLtIn hθM hθReg.1).mp (hEl.1 hAq_N)).1
      have _ := P₀.le_mem
      unfold ForcingPoset.Le; zfdef) P₀.P_mem
  obtain ⟨z, hzG, hzD⟩ := hG₀.meets_dense _ hD_m hden
  obtain ⟨p₀, hp₀A, hzp₀⟩ := (ZFSet.mem_sep.mp hzD).2
  have hp₀G : p₀ ∈ G₀ := hG₀.upward hzG (hAq_mac.1.1 hp₀A) hzp₀
  have hp₀N : p₀ ∈ N := hAq_subN hp₀A
  obtain ⟨C_nice, rk_nice, Hpos, Hneg, hp₀g, hGood⟩ := hgw p₀ hp₀A
  have hw_N : ZFSet.pair (ZFSet.pair C_nice rk_nice) (ZFSet.pair Hpos Hneg) ∈ N :=
    (apply_eq_of_mem hgf hp₀g) ▸ elemSubmodel_apply_ff hθM hθReg hEl hgq_N hp₀N
  have ⟨hw1N, hw2N⟩ := elemSubmodel_pair_proj_mem hθM hθReg hEl hw_N
  have ⟨hCN, hrkN⟩ := elemSubmodel_pair_proj_mem hθM hθReg hEl hw1N
  have ⟨hHpN, hHnN⟩ := elemSubmodel_pair_proj_mem hθM hθReg hEl hw2N
  have hCq_eq : ZFSet.sep (fun u ↦ ZFSet.pair q u ∈ val G₀ G_name) cb =
      evalNicePair G₀ cb C_nice := by
    refine ZFSet.ext fun u ↦ ?_
    simp only [ZFSet.mem_sep, evalNicePair]
    refine and_congr_right fun hu ↦ ?_
    constructor
    · intro hmem
      obtain ⟨σ, r, hpair, hrG, he⟩ := mem_val.mp hmem
      obtain ⟨_, q', _, u', _, r'', hr'', hez, A', _, g', _, hqΦ', p₀', hp₀'A, hrp₀',
        C', _, rk', _, Hp', _, Hn', _, hp₀'g', r', hr'P, hrr', hur'⟩ := ZFSet.mem_sep.mp hpair
      obtain ⟨hσe, rfl⟩ := ZFSet.pair_inj.mp hez
      subst hσe
      rw [val_check hG₀.one_mem] at he
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
      obtain ⟨hpr1, hpr2⟩ := ZFSet.pair_inj.mp (hΦfn.2 q' _ _ hqΦ' hqΦ)
      subst hpr1; subst hpr2
      have hp₀eq : p₀' = p₀ := by
        by_contra hne
        have hp₀'G := hG₀.upward hrG (hAq_mac.1.1 hp₀'A) hrp₀'
        exact hAq_mac.1.2 p₀' hp₀'A p₀ hp₀A hne (hG₀.compat hp₀'G hp₀G)
      subst hp₀eq
      have hgw_e := ZFSet.pair_inj.mp (hgf.2 p₀' _ _ hp₀'g' hp₀g)
      have hCe := (ZFSet.pair_inj.mp hgw_e.1).1
      subst hCe
      exact ⟨r', hG₀.upward hrG hr'P hrr', hur'⟩
    · rintro ⟨r', hr'G, hur'⟩
      obtain ⟨r, hrG, hrp₀, hrr'⟩ := hG₀.directed hp₀G hr'G
      have hrP := hG₀.subset hrG
      have hr'P := hG₀.subset hr'G
      refine mem_val.mpr ⟨check P₀.one (ZFSet.pair q u), r,
        ZFSet.mem_sep.mpr ⟨hG_sup_sub q hqB u hu r hrP, q, hqB, u, hu, r, hrP, rfl,
          A_q, hEl.1 hAq_N, g_q, hEl.1 hgq_N, hqΦ, p₀, hp₀A, hrp₀,
          C_nice, hEl.1 hCN, rk_nice, hEl.1 hrkN, Hpos, hEl.1 hHpN, Hneg, hEl.1 hHnN, hp₀g,
          r', hr'P, hrr', hur'⟩,
        hrG, val_check hG₀.one_mem _⟩
  rw [hCq_eq]
  have hCnm : C_nice ∈ M := ((mem_heredCardLtIn hθM hθReg.1).mp (hEl.1 hCN)).1
  have hrknm : rk_nice ∈ M := ((mem_heredCardLtIn hθM hθReg.1).mp (hEl.1 hrkN)).1
  have hHpm : Hpos ∈ M := ((mem_heredCardLtIn hθM hθReg.1).mp (hEl.1 hHpN)).1
  have hHnm : Hneg ∈ M := ((mem_heredCardLtIn hθM hθReg.1).mp (hEl.1 hHnN)).1
  let C_name := nameOfNice P₀.one cb P₀.P C_nice
  have hCname_N : C_name ∈ N := nameOfNice_mem_N hθM hθReg hωθ hEl h1_0N hcbN hP₀N hCN
  have hCname_M : C_name ∈ M := ((mem_heredCardLtIn hθM hθReg.1).mp (hEl.1 hCname_N)).1
  have hCname_is : IsName P₀.P C_name := isName_nameOfNice P₀.one_mem_P
  have hC_val : val G₀ C_name = evalNicePair G₀ cb C_nice := val_nameOfNice hG₀ hGood.1.2.1
  obtain ⟨A, hAm, hEv⟩ := hasEval_of_isCodeRankNice hG₀ hp₀G hCnm hrknm hGood.1
  refine ⟨hC_val ▸ ⟨C_name, hCname_M, hCname_is, rfl⟩, ⟨A, hAm, hEv⟩, ?_,
    fun G₁ hG₁ hproj ↦ hC_val ▸ codeDec_sound_W1_ff hCname_M hCname_is hCnm hHpm hHnm hG₀ hp₀G
      hC_val hGood.1.2.1 hGood.2.1 (hC_val.symm ▸ hEv) hGood.2.2 hqP hG₁ hproj⟩
  intro x hx G_x hGx hBase hExt
  obtain ⟨E, _, α₀, _, rk, _, hce, hdom0, hEA⟩ := hasEval_countable_rank hEv
  have hfin_iff : ∀ {p u}, u ∈ cb → p ∈ P₀.P →
      (ForcesInNice P₀ (niceOfCodeName P₀ (0 + n) C_name) p u ↔ ForcesInNice P₀ C_nice p u) :=
    fun {p u} hu hp ↦ by
      have h1m : P₀.one ∈ M := TransitiveModel.trans P₀.P_mem P₀.one_mem_P
      have hum : u ∈ M := TransitiveModel.trans
        (codeBase_mem (TransitiveModel.trans omega_mem (zfNat_mem_omega (0 + n)))) hu
      exact (forcesInNice_niceOfCodeName_iff P₀ hCname_M hCname_is hu hp).trans
        ((forcesMem_iff_forall_generic s.middle P₀ hp (check_mem h1m hum) hCname_M
          (isName_check P₀.one_mem_P u) hCname_is).trans
          ((forall_congr' fun G₀' ↦ imp_congr_right fun hG₀' ↦ imp_congr_right fun _ ↦ by
            rw [val_check hG₀'.one_mem u]).trans
            (forcesInNice_niceOfCodeName_nameOfNice_iff P₀ hCnm hGood.1.2.1 hu hp)))
  have hDec : CodeDecRel s c δ emb (0 + n) (niceOfCodeName P₀ (0 + n) C_name) p₀ Hpos Hneg :=
    ⟨hGood.2.1.pos_sub, hGood.2.1.neg_sub, hGood.2.1.disj, hGood.2.1.pos_down, hGood.2.1.neg_down,
      fun t ht i hi j hj k hk p hp hF ↦ hGood.2.1.leaf t ht i hi j hj k hk p hp
        ((hfin_iff (ZFSet.pair_mem_prod.mpr ⟨ht, ZFSet.mem_union.mpr (Or.inr (ZFSet.mem_sep.mpr
          ⟨ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_omega 2,
            ZFSet.pair_mem_prod.mpr ⟨hi, ZFSet.pair_mem_prod.mpr ⟨hj, hk⟩⟩⟩,
           i, hi, j, hj, k, hk, rfl⟩))⟩) hp).mp hF),
      fun t ht p hp hF ↦ hGood.2.1.compl t ht p hp
        ((hfin_iff (ZFSet.pair_mem_prod.mpr ⟨ht, ZFSet.mem_union.mpr
          (Or.inl (ZFSet.mem_pair.mpr (Or.inl rfl)))⟩) hp).mp hF),
      fun t ht p hp hF ↦ hGood.2.1.union t ht p hp
        ((hfin_iff (ZFSet.pair_mem_prod.mpr ⟨ht, ZFSet.mem_union.mpr
          (Or.inl (ZFSet.mem_pair.mpr (Or.inr rfl)))⟩) hp).mp hF),
      hGood.2.1.dense_root,
      fun t ht r hr hor k hk p hp hpp₀ hrp hF ↦ hGood.2.1.dense_union_child t ht r hr hor k hk p hp
        hpp₀ hrp ((hfin_iff (ZFSet.pair_mem_prod.mpr ⟨ht, ZFSet.mem_union.mpr
          (Or.inl (ZFSet.mem_pair.mpr (Or.inr rfl)))⟩) hp).mp hF)⟩
  have hnice_N : niceOfCodeName P₀ (0 + n) C_name ∈ N :=
    niceOfCodeName_mem_N hθM hθReg hωθ hEl hP₀N hL₀N h1_0N hcbN hCname_N
  have hC_sub : val G₀ C_name ⊆ cb := hC_val ▸ ZFSet.sep_subset
  have hmem_cb_N : ∀ u ∈ val G₀ C_name, u ∈ N := fun u hu ↦
    elemSubmodel_countable_subset hθM hθReg hωθ hEl hcbN
      (codeBase_countable (zfNat_mem_omega (0 + n))) (hC_sub hu)
  have ht_sub_N : ∀ {t : ZFSet.{u}}, t ∈ finSeqs ZFSet.omega.{u} → t ∈ N := fun {t} ht ↦ by
    have hωS := elemSubmodel_omega_subset hθM hθReg hωθ hEl ⟨∅, h0N⟩
    have haux : ∀ m : ℕ, ∀ t, ZFSet.IsFunc (zfNat m) ZFSet.omega.{u} t → t ∈ N := fun m ↦ by
      induction m with
      | zero =>
        intro t ht
        have he : t = ∅ := ZFSet.ext fun z ↦
          ⟨fun hz ↦ by
            obtain ⟨i, hi, _, _, rfl⟩ := ZFSet.mem_prod.mp (ht.1 hz)
            exact (ZFSet.notMem_empty i hi).elim,
           fun hz ↦ (ZFSet.notMem_empty z hz).elim⟩
        exact he ▸ h0N
      | succ m ih =>
        intro t ht
        have hm : zfNat.{u} m ∈ zfNat.{u} (m + 1) := ZFSet.mem_insert (zfNat m) (zfNat m)
        obtain ⟨y, hy, huniq⟩ := ht.2 _ hm
        have hyN : y ∈ N := hωS (ZFSet.pair_mem_prod.mp (ht.1 hy)).2
        have hpairN := elemSubmodel_pair_mem hθM hθReg hωθ hEl (hωS (zfNat_mem_omega m)) hyN
        have hsub : restrict t (zfNat m) ∈ N := ih _ ⟨fun z hz ↦ by
            obtain ⟨hz1, i, hi, w, rfl⟩ := mem_restrict.mp hz
            exact ZFSet.pair_mem_prod.mpr ⟨hi, (ZFSet.pair_mem_prod.mp (ht.1 hz1)).2⟩,
          fun i hi ↦ by
            obtain ⟨w, hw, hu⟩ := ht.2 i (ZFSet.mem_insert_of_mem _ hi)
            exact ⟨w, pair_mem_restrict.mpr ⟨hw, hi⟩,
              fun w' hw' ↦ hu w' (mem_restrict.mp hw').1⟩⟩
        have heq : t = insert (ZFSet.pair (zfNat m) y) (restrict t (zfNat m)) :=
          ZFSet.ext fun z ↦ by
            constructor
            · intro hz
              obtain ⟨i, hi, w, _, rfl⟩ := ZFSet.mem_prod.mp (ht.1 hz)
              rcases ZFSet.mem_insert_iff.mp hi with rfl | hlt
              · rw [huniq w hz]; exact ZFSet.mem_insert _ _
              · exact ZFSet.mem_insert_of_mem _ (pair_mem_restrict.mpr ⟨hz, hlt⟩)
            · intro hz
              rcases ZFSet.mem_insert_iff.mp hz with rfl | hr
              · exact hy
              · exact (mem_restrict.mp hr).1
        rw [heq]; exact elemSubmodel_insert_mem hθM hθReg hωθ hEl hpairN hsub
    obtain ⟨m, hm, htf⟩ := mem_finSeqs.mp ht
    obtain ⟨k, rfl⟩ := mem_omega_iff.mp hm
    exact haux k t htf
  have hcm_ht : ∀ {a b c d : (ℕ → ZFSet.{u}) → ZFSet.{u}},
      HThetaTerm M θ a → HThetaTerm M θ b → HThetaTerm M θ c → HThetaTerm M θ d →
      HThetaFormula M θ fun ρ ↦ ∃ z ∈ c ρ, ZFSet.pair z (a ρ) ∈ d ρ ∧ ZFSet.pair z (b ρ) ∈ d ρ :=
    fun ha hb hc hd ↦ htheta_bex_ff hθM hθReg hc
      ((htheta_pair_mem_ff hθM hθReg hωθ (HThetaTerm.var 0) ha.shift hd.shift).and
        (htheta_pair_mem_ff hθM hθReg hωθ (HThetaTerm.var 0) hb.shift hd.shift))
  have hforces_ht : ∀ {tP tL tR tp tu : (ℕ → ZFSet.{u}) → ZFSet.{u}},
      HThetaTerm M θ tP → HThetaTerm M θ tL → HThetaTerm M θ tR →
      HThetaTerm M θ tp → HThetaTerm M θ tu →
      HThetaFormula M θ fun ρ ↦
        tp ρ ∈ tP ρ ∧ ∀ q ∈ tP ρ, ZFSet.pair q (tp ρ) ∈ tL ρ →
          ∃ r ∈ tP ρ, ZFSet.pair r q ∈ tL ρ ∧
            ∃ w ∈ tP ρ, ZFSet.pair r w ∈ tL ρ ∧ ZFSet.pair (tu ρ) w ∈ tR ρ :=
    fun hP hL hR hp hu ↦ (HThetaFormula.mem hp hP).and
      (htheta_ball_ff hθM hθReg hP
        ((htheta_pair_mem_ff hθM hθReg hωθ (HThetaTerm.var 0) hp.shift hL.shift).imp
          (htheta_bex_ff hθM hθReg hP.shift
            ((htheta_pair_mem_ff hθM hθReg hωθ (HThetaTerm.var 0) (HThetaTerm.var 1)
                hL.shift.shift).and
              (htheta_bex_ff hθM hθReg hP.shift.shift
                ((htheta_pair_mem_ff hθM hθReg hωθ (HThetaTerm.var 1) (HThetaTerm.var 0)
                    hL.shift.shift.shift).and
                  (htheta_pair_mem_ff hθM hθReg hωθ hu.shift.shift.shift (HThetaTerm.var 0)
                    hR.shift.shift.shift)))))))
  have hsep_D₀ : ∀ u ∈ N, ZFSet.sep (fun q' ↦ P₀.Le q' p₀ ∧
      (ForcesInNice P₀ (niceOfCodeName P₀ (0 + n) C_name) q' u ∨
       ∀ q'' ∈ P₀.P, P₀.Le q'' q' →
         ¬ ForcesInNice P₀ (niceOfCodeName P₀ (0 + n) C_name) q'' u) ∨
      ¬ P₀.Compat q' p₀) P₀.P ∈ N := fun u huN ↦ by
    obtain ⟨φ, hφ⟩ :=
      ((htheta_pair_mem_ff hθM hθReg hωθ (HThetaTerm.var 0) (HThetaTerm.var 3)
          (HThetaTerm.var 2)).and
        ((hforces_ht (HThetaTerm.var 1) (HThetaTerm.var 2) (HThetaTerm.var 4)
            (HThetaTerm.var 0) (HThetaTerm.var 5)).or
          (htheta_ball_ff hθM hθReg (HThetaTerm.var 1)
            ((htheta_pair_mem_ff hθM hθReg hωθ (HThetaTerm.var 0) (HThetaTerm.var 1)
                (HThetaTerm.var 3)).imp
              (hforces_ht (HThetaTerm.var 2) (HThetaTerm.var 3) (HThetaTerm.var 5)
                (HThetaTerm.var 0) (HThetaTerm.var 6)).not)))).or
        (hcm_ht (HThetaTerm.var 0) (HThetaTerm.var 3) (HThetaTerm.var 1) (HThetaTerm.var 2)).not
    let l : List ZFSet.{u} := [P₀.P, P₀.le, p₀, niceOfCodeName P₀ (0 + n) C_name, u]
    have hl : ∀ x ∈ l, x ∈ N := by
      intro x hx; simp only [l, List.mem_cons, List.not_mem_nil, or_false] at hx
      rcases hx with rfl | rfl | rfl | rfl | rfl <;> assumption
    exact sep_mem_N_of_realize_ff hθM hθReg hEl h0N hP₀N hl (φ := φ) fun r hr ↦
      (by simp [ForcesInNice, ForcingPoset.Compat, ForcingPoset.Le, l,
        envCons_zero, envCons_succ] : _ ↔ _).trans
        (hφ _ fun i ↦ by cases i with
          | zero => exact hH _ (hEl.1 hP₀N) hr
          | succ j => exact hEl.1 (envOfList_mem_N h0N hl j)).symm
  have hsep_hit : ∀ t ∈ finSeqs ZFSet.omega.{u}, ∀ ep ∈ N,
      ZFSet.sep (fun r ↦ ¬ Pₙ.Compat r ep ∨ ZFSet.pair t r ∈ Hpos ∨ ZFSet.pair t r ∈ Hneg) Pₙ.P ∈
        N := fun t ht ep hepN ↦ by
    obtain ⟨φ, hφ⟩ :=
      (hcm_ht (HThetaTerm.var 0) (HThetaTerm.var 3) (HThetaTerm.var 1) (HThetaTerm.var 2)).not.or
        ((htheta_pair_mem_ff hθM hθReg hωθ (HThetaTerm.var 4) (HThetaTerm.var 0)
            (HThetaTerm.var 5)).or
          (htheta_pair_mem_ff hθM hθReg hωθ (HThetaTerm.var 4) (HThetaTerm.var 0)
            (HThetaTerm.var 6)))
    have htN : t ∈ N := ht_sub_N ht
    let l : List ZFSet.{u} := [Pₙ.P, Pₙ.le, ep, t, Hpos, Hneg]
    have hl : ∀ x ∈ l, x ∈ N := by
      intro x hx; simp only [l, List.mem_cons, List.not_mem_nil, or_false] at hx
      rcases hx with rfl | rfl | rfl | rfl | rfl | rfl <;> assumption
    exact sep_mem_N_of_realize_ff hθM hθReg hEl h0N hPₙN hl (φ := φ) fun r hr ↦
      (by simp [ForcingPoset.Compat, ForcingPoset.Le, l, envCons_zero, envCons_succ] : _ ↔ _).trans
        (hφ _ fun i ↦ by cases i with
          | zero => exact hH _ (hEl.1 hPₙN) hr
          | succ j => exact hEl.1 (envOfList_mem_N h0N hl j)).symm
  have hsep_wit : ∀ t ∈ finSeqs ZFSet.omega.{u}, ∀ w₀ ∈ N,
      ZFSet.sep (fun q' ↦ ¬ Pₙ.Compat q' w₀ ∨
        ∃ k ∈ ZFSet.omega.{u}, ZFSet.pair (snocSeq t k) q' ∈ Hpos) Pₙ.P ∈ N :=
    fun t ht w₀ hw₀N ↦ by
      obtain ⟨φ, hφ⟩ :=
        (hcm_ht (HThetaTerm.var 0) (HThetaTerm.var 3) (HThetaTerm.var 1) (HThetaTerm.var 2)).not.or
          (htheta_bex_ff hθM hθReg (HThetaTerm.var 4)
            (htheta_pair_mem_ff hθM hθReg hωθ
              (hthetaTerm_snoc_ff hθM hθReg hωθ (HThetaTerm.var 6) (HThetaTerm.var 0))
              (HThetaTerm.var 1) (HThetaTerm.var 7)))
      have htN : t ∈ N := ht_sub_N ht
      let l : List ZFSet.{u} := [Pₙ.P, Pₙ.le, w₀, ZFSet.omega.{u}, t, Hpos]
      have hl : ∀ x ∈ l, x ∈ N := by
        intro x hx; simp only [l, List.mem_cons, List.not_mem_nil, or_false] at hx
        rcases hx with rfl | rfl | rfl | rfl | rfl | rfl <;> assumption
      exact sep_mem_N_of_realize_ff hθM hθReg hEl h0N hPₙN hl (φ := φ) fun r hr ↦
        (by simp [ForcingPoset.Compat, ForcingPoset.Le, l,
          envCons_zero, envCons_succ] : _ ↔ _).trans
          (hφ _ fun i ↦ by cases i with
            | zero => exact hH _ (hEl.1 hPₙN) hr
            | succ j => exact hEl.1 (envOfList_mem_N h0N hl j)).symm
  have hsep_q : ZFSet.sep (fun p ↦ ¬ P₀.Compat p p₀ ∨
      (P₀.Le p p₀ ∧ ∀ r ∈ Pₙ.P, Pₙ.Le r (apply emb.fn p) →
        (Pₙ.Le r q → ZFSet.pair ∅ r ∉ Hneg) ∧
        (¬ Pₙ.Compat r q → ZFSet.pair ∅ r ∉ Hpos))) P₀.P ∈ N := by
    obtain ⟨φ, hφ⟩ :=
      (hcm_ht (HThetaTerm.var 0) (HThetaTerm.var 3) (HThetaTerm.var 1) (HThetaTerm.var 2)).not.or
        ((htheta_pair_mem_ff hθM hθReg hωθ (HThetaTerm.var 0) (HThetaTerm.var 3)
            (HThetaTerm.var 2)).and
          (htheta_ball_ff hθM hθReg (HThetaTerm.var 4)
            ((htheta_pair_mem_ff hθM hθReg hωθ (HThetaTerm.var 0)
              (HThetaTerm.apply hθM hθReg.1 (HThetaTerm.var 7) (HThetaTerm.var 1))
              (HThetaTerm.var 6)).imp
              (((htheta_pair_mem_ff hθM hθReg hωθ (HThetaTerm.var 0) (HThetaTerm.var 8)
                  (HThetaTerm.var 6)).imp
                (htheta_pair_mem_ff hθM hθReg hωθ (HThetaTerm.var 9) (HThetaTerm.var 0)
                  (HThetaTerm.var 10)).not).and
               ((hcm_ht (HThetaTerm.var 0) (HThetaTerm.var 8) (HThetaTerm.var 5)
                  (HThetaTerm.var 6)).not.imp
                (htheta_pair_mem_ff hθM hθReg hωθ (HThetaTerm.var 9) (HThetaTerm.var 0)
                  (HThetaTerm.var 11)).not)))))
    let l : List ZFSet.{u} := [P₀.P, P₀.le, p₀, Pₙ.P, Pₙ.le, emb.fn, q, ∅, Hneg, Hpos]
    have hl : ∀ x ∈ l, x ∈ N := by
      intro x hx; simp only [l, List.mem_cons, List.not_mem_nil, or_false] at hx
      rcases hx with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl <;> assumption
    exact sep_mem_N_of_realize_ff hθM hθReg hEl h0N hP₀N hl (φ := φ) fun p hp ↦
      (by simp [ForcingPoset.Compat, ForcingPoset.Le, l, envCons_zero, envCons_succ] : _ ↔ _).trans
        (hφ _ fun i ↦ by cases i with
          | zero => exact hH _ (hEl.1 hP₀N) hp
          | succ j => exact hEl.1 (envOfList_mem_N h0N hl j)).symm
  have hsep_decq : ZFSet.sep (fun r ↦ Pₙ.Le r q ∨ ¬ Pₙ.Compat r q) Pₙ.P ∈ N := by
    obtain ⟨φ, hφ⟩ :=
      (htheta_pair_mem_ff hθM hθReg hωθ (HThetaTerm.var 0) (HThetaTerm.var 3)
          (HThetaTerm.var 2)).or
        (hcm_ht (HThetaTerm.var 0) (HThetaTerm.var 3) (HThetaTerm.var 1) (HThetaTerm.var 2)).not
    let l : List ZFSet.{u} := [Pₙ.P, Pₙ.le, q]
    have hl : ∀ x ∈ l, x ∈ N := by
      intro x hx; simp only [l, List.mem_cons, List.not_mem_nil, or_false] at hx
      rcases hx with rfl | rfl | rfl <;> assumption
    exact sep_mem_N_of_realize_ff hθM hθReg hEl h0N hPₙN hl (φ := φ) fun r hr ↦
      (by simp [ForcingPoset.Compat, ForcingPoset.Le, l, envCons_zero, envCons_succ] : _ ↔ _).trans
        (hφ _ fun i ↦ by cases i with
          | zero => exact hH _ (hEl.1 hPₙN) hr
          | succ j => exact hEl.1 (envOfList_mem_N h0N hl j)).symm
  exact (readMatches_any_code mp h1_0N h0N hG₀ hx hGx hBase hExt hCname_N hCname_is
    hp₀G hqP hqN hDec (hC_val ▸ hce) hdom0 hEA hC_sub hmem_cb_N hsep_D₀ hsep_hit hsep_wit
    hsep_q hsep_decq hemb_appN
    (fun r hr hrp hrq ↦ (hGood.2.2 r hr hrp).1 hrq)
    (fun r hr hrp hnc ↦ (hGood.2.2 r hr hrp).2 hnc)).trans
    (evalCodeOn_iff_of_hasEval (hC_val ▸ hEv)).symm

end TopologyByExample.Forcing.CaptureWideModels
