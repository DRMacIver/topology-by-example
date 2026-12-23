/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CaptureFinal.NoTreeCutHelper
import TopologyByExample.Forcing.CaptureHorizontal.Guided

/-!
# Quotient extension equality and cut `Fits`/`binPairs` bounds

Proves:
1. `rank_rec_mem`: rank-respecting local recursion stays inside any transitive model `V`.
2. `quotient_extension_eq`: `N[H] = N[G][H]` when `H` is generic for `quotient c hG`.
3. `cut_fits_and_binPairs`: transfers `Fits (L.hor hi) θ`, `Fits (L.order hH) θ`, and
   `binPairs` space membership from the top cut `κ` down to any proper cut `i ∈ κ`.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureFinal

open TransitiveModel CaptureHull CaptureSymmetry CaptureMixed CaptureStages
open CaptureThreads CaptureCuts CaptureMarks CaptureEvents TreePoset ZFFormula

variable {M : CTM.{u}}

/-- Helper: `α.IsOrdinal ∧ S = vStageIn V α` is definable in any transitive model `V`. -/
private theorem definable2_vStageIn_local {V : Set ZFSet.{u}} [TransitiveModel V] :
    Definable2 V fun α S ↦ α.IsOrdinal ∧ S = vStageIn V α := by
  have hr := definable2_rank (M := V)
  have hO := definable1_isOrdinal (V := V)
  have hd : Definable2 V fun α S ↦ α.IsOrdinal ∧
      ∀ x ∈ V, x ∈ S ↔ ∃ r ∈ α, r = x.rank.toZFSet := by zfdef [hO, hr]
  have hto_inj {o₁ o₂ : Ordinal.{u}} (h : o₁.toZFSet = o₂.toZFSet) : o₁ = o₂ := by
    have := congrArg ZFSet.rank h
    simpa [Ordinal.rank_toZFSet] using this
  refine hd.of_iff fun ρ hρ ↦ and_congr_right fun hOrd ↦ ⟨fun h ↦ ext_in (hρ 1)
    (vStageIn_mem (hρ 0)) fun x hx ↦ by
      rw [h x hx, mem_vStageIn_iff (hρ 0) hOrd]
      refine ⟨fun ⟨r, hr, he⟩ ↦ ⟨hx, ?_⟩, fun ⟨_, hlt⟩ ↦ ⟨x.rank.toZFSet, ?_, rfl⟩⟩
      · rw [← hOrd.toZFSet_rank_eq, Ordinal.mem_toZFSet_iff] at hr
        obtain ⟨o, ho, rfl⟩ := hr
        exact hto_inj he ▸ ho
      · rw [← hOrd.toZFSet_rank_eq, Ordinal.mem_toZFSet_iff]; exact ⟨x.rank, hlt, rfl⟩,
    fun he x hx ↦ by
      rw [he, mem_vStageIn_iff (hρ 0) hOrd]
      refine ⟨fun ⟨_, hlt⟩ ↦ ⟨x.rank.toZFSet, ?_, rfl⟩, fun ⟨r, hr, hre⟩ ↦ ⟨hx, ?_⟩⟩
      · rw [← hOrd.toZFSet_rank_eq, Ordinal.mem_toZFSet_iff]; exact ⟨x.rank, hlt, rfl⟩
      · rw [← hOrd.toZFSet_rank_eq, Ordinal.mem_toZFSet_iff] at hr
        obtain ⟨o, ho, rfl⟩ := hr
        exact hto_inj hre ▸ ho⟩

/-- If a rank-respecting recursion `g` is locally computable from its graph `f`
via a definable operation `F` inside `V`, then `g σ ∈ V` for every `σ ∈ V`. -/
private theorem rank_rec_mem {V : Set ZFSet.{u}} [TransitiveModel V]
    (g : ZFSet.{u} → ZFSet.{u}) (F : ZFSet.{u} → ZFSet.{u} → ZFSet.{u})
    (hFM : ∀ a ∈ V, ∀ f ∈ V, F a f ∈ V)
    (hFD : Definable3 V fun a f y ↦ y = F a f)
    (hFeq : ∀ a f, (∀ b ∈ dom a, ZFSet.pair b (g b) ∈ f) →
      (∀ b y, ZFSet.pair b y ∈ f → y = g b) → F a f = g a)
    {σ : ZFSet.{u}} (hσV : σ ∈ V) : g σ ∈ V := by
  let sOrd (β : ZFSet.{u}) : ZFSet.{u} := insert β β
  have hrank_succ (β : ZFSet.{u}) :
      (sOrd β).rank = Order.succ β.rank := by
    change (insert β β).rank = Order.succ β.rank
    rw [ZFSet.rank_insert, max_eq_left (Order.le_succ _)]
  let α := sOrd σ.rank.toZFSet
  have hαV : α ∈ V := insert_mem (rank_toZFSet_mem hσV) (rank_toZFSet_mem hσV)
  have hαO : α.IsOrdinal := ZFSet.isOrdinal_succ (ZFSet.isOrdinal_toZFSet _)
  have hσα : σ ∈ vStageIn V α :=
    (mem_vStageIn_iff hαV hαO).mpr ⟨hσV, by
      rw [hrank_succ, Ordinal.rank_toZFSet]
      exact Order.lt_succ σ.rank⟩
  let step (β prev : ZFSet.{u}) : ZFSet.{u} :=
    ZFSet.sep (fun p ↦ ∃ a ∈ vStageIn V (sOrd β), p = ZFSet.pair a (F a (ZFSet.sUnion (ran prev))))
      (ZFSet.prod (vStageIn V (sOrd β))
        (ZFSet.range (fun a : {x // x ∈ vStageIn V (sOrd β)} ↦ F a.val (ZFSet.sUnion (ran prev)))))
  have hstep_mem : ∀ β ∈ V, ∀ prev ∈ V, step β prev ∈ V := fun β hβ prev hp ↦ by
    have hfV : ZFSet.sUnion (ran prev) ∈ V := sUnion_mem (ran_mem hp)
    have hVV : vStageIn V (sOrd β) ∈ V := vStageIn_mem (insert_mem hβ hβ)
    have hdefR : Definable2 V fun a y ↦ y = F a (ZFSet.sUnion (ran prev)) := by
      have h : Definable2 V fun a y ↦ ∃ f ∈ V, f = ZFSet.sUnion (ran prev) ∧ y = F a f := by
        zfdef [hFD]
      exact h.of_iff fun _ _ ↦ ⟨fun ⟨_, _, he, h'⟩ ↦ he ▸ h', fun h' ↦ ⟨_, hfV, rfl, h'⟩⟩
    obtain ⟨img, himgV, himg⟩ := replacement_of_definable hdefR hVV fun a ha ↦
      ⟨F a (ZFSet.sUnion (ran prev)),
        ⟨hFM a (TransitiveModel.trans (M := V) hVV ha) _ hfV, rfl⟩, fun _ h ↦ h.2⟩
    let S := ZFSet.sep (fun p ↦ ∃ a ∈ vStageIn V (sOrd β),
        ∃ y ∈ img, y = F a (ZFSet.sUnion (ran prev)) ∧ p = ZFSet.pair a y)
        (ZFSet.prod (vStageIn V (sOrd β)) img)
    have hSV : S ∈ V := sep_mem_of_definable (by zfdef [hdefR]) (prod_mem hVV himgV)
    have heq : step β prev = S := ZFSet.ext fun p ↦ by
      simp only [step, S, ZFSet.mem_sep]; constructor
      · rintro ⟨_, a, ha, rfl⟩
        have hy := (himg _).mpr ⟨hFM a (TransitiveModel.trans (M := V) hVV ha) _ hfV, a, ha, rfl⟩
        exact ⟨ZFSet.pair_mem_prod.mpr ⟨ha, hy⟩, a, ha, _, hy, rfl, rfl⟩
      · rintro ⟨_, a, ha, _, _, rfl, rfl⟩
        exact ⟨ZFSet.pair_mem_prod.mpr ⟨ha, ZFSet.mem_range.mpr ⟨⟨a, ha⟩, rfl⟩⟩, a, ha, rfl⟩
    rw [heq]; exact hSV
  have hstepD : Definable3 V fun β prev y ↦ β.IsOrdinal ∧ y = step β prev := by
    have hvD := definable2_vStageIn_local (V := V)
    have hO := definable1_isOrdinal (V := V)
    have hr := definable2_ran (V := V)
    have hd : Definable3 V fun β prev y ↦ β.IsOrdinal ∧
        ∃ b ∈ V, (∀ t ∈ V, t ∈ b ↔ t ∈ β ∨ t = β) ∧
        ∃ S ∈ V, (b.IsOrdinal ∧ S = vStageIn V b) ∧
        ∃ r ∈ V, r = ran prev ∧
        ∃ f ∈ V, (∀ u ∈ V, u ∈ f ↔ ∃ w ∈ r, u ∈ w) ∧
          ∀ p ∈ V, p ∈ y ↔ ∃ a ∈ S, ∃ z ∈ V, z = F a f ∧ p = ZFSet.pair a z := by
      zfdef [hO, hvD, hr, hFD]
    refine hd.of_iff fun ρ hρ ↦ and_congr_right fun hOrd ↦ ?_
    have hsiV : sOrd (ρ 0) ∈ V := insert_mem (hρ 0) (hρ 0)
    have hsiO : (sOrd (ρ 0)).IsOrdinal := ZFSet.isOrdinal_succ hOrd
    have hfV : ZFSet.sUnion (ran (ρ 1)) ∈ V := sUnion_mem (ran_mem (hρ 1))
    constructor
    · rintro ⟨b, hbV, hbiff, S, _, ⟨_, hSeq⟩, r, _, rfl, f, hfV', hfiff, hiff⟩
      have hbe : b = sOrd (ρ 0) := ext_in hbV hsiV fun t ht ↦ by
        rw [hbiff t ht]; simp [sOrd, ZFSet.mem_insert_iff, or_comm]
      have hfe : f = ZFSet.sUnion (ran (ρ 1)) := ext_in hfV' hfV fun u hu ↦ by
        rw [hfiff u hu, ZFSet.mem_sUnion]
      rw [hbe] at hSeq; rw [hfe] at hiff; rw [hSeq] at hiff
      refine ext_in (hρ 2) (hstep_mem (ρ 0) (hρ 0) (ρ 1) (hρ 1)) fun p hp ↦ ?_
      rw [hiff p hp]; simp only [step, ZFSet.mem_sep]; constructor
      · rintro ⟨a, ha, _, _, rfl, rfl⟩
        exact ⟨ZFSet.pair_mem_prod.mpr ⟨ha, ZFSet.mem_range.mpr ⟨⟨a, ha⟩, rfl⟩⟩, a, ha, rfl⟩
      · rintro ⟨_, a, ha, rfl⟩
        exact ⟨a, ha, _, hFM a (TransitiveModel.trans (M := V) (vStageIn_mem hsiV) ha) _ hfV,
          rfl, rfl⟩
    · intro he; rw [he]
      refine ⟨sOrd (ρ 0), hsiV, fun t _ ↦ by simp [sOrd, ZFSet.mem_insert_iff, or_comm],
        vStageIn V (sOrd (ρ 0)), vStageIn_mem hsiV, ⟨hsiO, rfl⟩,
        ran (ρ 1), ran_mem (hρ 1), rfl,
        ZFSet.sUnion (ran (ρ 1)), hfV, fun u _ ↦ ZFSet.mem_sUnion, fun p _ ↦ ?_⟩
      simp only [step, ZFSet.mem_sep]; constructor
      · rintro ⟨_, a, ha, rfl⟩
        exact ⟨a, ha, _, hFM a (TransitiveModel.trans (M := V) (vStageIn_mem hsiV) ha) _ hfV,
          rfl, rfl⟩
      · rintro ⟨a, ha, _, _, rfl, rfl⟩
        exact ⟨ZFSet.pair_mem_prod.mpr ⟨ha, ZFSet.mem_range.mpr ⟨⟨a, ha⟩, rfl⟩⟩, a, ha, rfl⟩
  classical
  let step' (β prev : ZFSet.{u}) : ZFSet.{u} := if β.IsOrdinal then step β prev else ∅
  have hstep'M : ∀ β ∈ V, ∀ prev ∈ V, step' β prev ∈ V := fun β hβ prev hp ↦ by
    by_cases hO : β.IsOrdinal
    · simp only [step', hO, ↓reduceIte]; exact hstep_mem β hβ prev hp
    · simp only [step', hO, ↓reduceIte]; exact empty_mem V
  have hstep'D : Definable3 V fun β prev y ↦ y = step' β prev := by
    have hO := definable1_isOrdinal (V := V)
    have hd : Definable3 V fun β prev y ↦
        (β.IsOrdinal ∧ y = step β prev) ∨ (¬ β.IsOrdinal ∧ y = ∅) := by
      have hOn : Definable3 V fun β _ _ ↦ ¬ β.IsOrdinal := by
        obtain ⟨φ, ps, hps, hiff⟩ := hO
        let f : ℕ → ℕ := fun | 0 => 0 | k + 1 => if k % 2 = 0 then k + 1 else 0
        exact ⟨.not (φ.reindex f), ps, hps, fun ρ hρ ↦ by
          rw [realize_not, realize_reindex]
          have he : interleave ρ ps ∘ f = interleave (fun _ ↦ ρ 0) ps := by
            funext n; cases n with
            | zero => simp [f, interleave]
            | succ k =>
              by_cases h : k % 2 = 0
              · rw [Function.comp_apply]; dsimp only [f]; rw [ite_eq_left h]
                rw [interleave, interleave, ite_eq_right (by omega), ite_eq_right (by omega)]
              · rw [Function.comp_apply]; dsimp only [f]; rw [ite_eq_right h]
                rw [interleave, interleave, ite_eq_left (by omega), ite_eq_left (by omega)]
          exact not_congr (he ▸ hiff (fun _ ↦ ρ 0) (fun _ ↦ hρ 0))⟩
      have he : Definable3 V fun _ _ y ↦ y = ∅ := by zfdef
      exact hstepD.or (hOn.and he)
    exact hd.of_iff fun ρ _ ↦ by
      by_cases hO' : (ρ 0).IsOrdinal
      · simp [step', hO']
      · simp [step', hO']
  have hwf_spec : ∀ β, β.IsOrdinal → β ∈ α →
      ∀ p, p ∈ wfRec step' β ↔ ∃ a ∈ vStageIn V (sOrd β), p = ZFSet.pair a (g a) :=
    ord_ind fun ξ hξO ih hξα ↦ by
      have hξV : ξ ∈ V := TransitiveModel.trans (M := V) hαV hξα
      have hprev_iff : ∀ p, p ∈ ZFSet.sUnion (ran (wfRecGraph step' ξ)) ↔
          ∃ η ∈ ξ, ∃ a ∈ vStageIn V (sOrd η), p = ZFSet.pair a (g a) := fun p ↦ by
        simp only [ZFSet.mem_sUnion, mem_ran, mem_wfRecGraph]; constructor
        · rintro ⟨_, ⟨η, _, hηξ, he⟩, hp⟩
          obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
          exact ⟨η, hηξ, (ih η hηξ (hαO.isTransitive _ hξα hηξ) p).mp hp⟩
        · rintro ⟨η, hηξ, ha⟩
          exact ⟨wfRec step' η, ⟨η, η, hηξ, rfl⟩,
            (ih η hηξ (hαO.isTransitive _ hξα hηξ) p).mpr ha⟩
      have hF_apply {a : ZFSet.{u}} (ha : a ∈ vStageIn V (sOrd ξ)) :
          F a (ZFSet.sUnion (ran (wfRecGraph step' ξ))) = g a :=
        hFeq a _ (fun b hb ↦ by
          obtain ⟨q, hq⟩ := mem_dom.mp hb
          have hlt : b.rank < a.rank := rank_lt_of_pair_mem_left hq
          have ha_rk := ((mem_vStageIn_iff (insert_mem hξV hξV) (ZFSet.isOrdinal_succ hξO)).mp ha).2
          have hle : a.rank ≤ ξ.rank := Order.lt_succ_iff.mp (hrank_succ ξ ▸ ha_rk)
          have hη : b.rank.toZFSet ∈ ξ := by
            rw [← hξO.toZFSet_rank_eq, Ordinal.mem_toZFSet_iff]
            exact ⟨b.rank, lt_of_lt_of_le hlt hle, rfl⟩
          have hηV : b.rank.toZFSet ∈ V := TransitiveModel.trans (M := V) hξV hη
          have haV : a ∈ V := TransitiveModel.trans (M := V) (vStageIn_mem (insert_mem hξV hξV)) ha
          have hbV : b ∈ V := TransitiveModel.trans (M := V)
            (TransitiveModel.trans (M := V) (TransitiveModel.trans (M := V) haV hq)
              (ZFSet.mem_pair.mpr (.inl rfl))) (ZFSet.mem_singleton.mpr rfl)
          exact (hprev_iff _).mpr ⟨b.rank.toZFSet, hη, b,
            (mem_vStageIn_iff (insert_mem hηV hηV) (ZFSet.isOrdinal_succ (hξO.mem hη))).mpr
              ⟨hbV, by
                rw [hrank_succ, Ordinal.rank_toZFSet]
                exact Order.lt_succ b.rank⟩, rfl⟩)
          (fun _ _ hby ↦ by
            obtain ⟨_, -, _, -, he⟩ := (hprev_iff _).mp hby
            obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he; rfl)
      intro p; rw [wfRec_eq]
      have hst : step' ξ (wfRecGraph step' ξ) = step ξ (wfRecGraph step' ξ) := by
        simp only [step', hξO, ↓reduceIte]
      rw [hst]
      change p ∈ ZFSet.sep _ _ ↔ _
      rw [ZFSet.mem_sep]
      constructor
      · rintro ⟨_, a, ha, rfl⟩; exact ⟨a, ha, by rw [hF_apply ha]⟩
      · rintro ⟨a, ha, rfl⟩
        exact ⟨ZFSet.pair_mem_prod.mpr ⟨ha, ZFSet.mem_range.mpr ⟨⟨a, ha⟩, hF_apply ha⟩⟩,
          a, ha, by rw [hF_apply ha]⟩
  have hmem : ZFSet.pair σ (g σ) ∈ wfRec step' σ.rank.toZFSet :=
    (hwf_spec σ.rank.toZFSet (ZFSet.isOrdinal_toZFSet _) (ZFSet.mem_insert _ _) _).mpr
      ⟨σ, hσα, rfl⟩
  have hwfV : wfRec step' σ.rank.toZFSet ∈ V := wfRec_mem hstep'M hstep'D (rank_toZFSet_mem hσV)
  exact TransitiveModel.trans (M := V) (TransitiveModel.trans (M := V)
    (TransitiveModel.trans (M := V) hwfV hmem)
    (ZFSet.mem_pair.mpr (.inr rfl))) (ZFSet.mem_pair.mpr (.inr rfl))

/-- Restriction of a `Q`-name to conditions in `res`, preserving `val H τ` whenever `H ⊆ res`. -/
private def restrictName (res τ : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.range fun p : {z // z ∈ τ ∧ ∃ σ q, z = ZFSet.pair σ q ∧ q ∈ res} ↦
    let σ := (Classical.choose p.property.2)
    let q := (Classical.choose (Classical.choose_spec p.property.2))
    ZFSet.pair (restrictName res σ) q
termination_by τ.rank
decreasing_by
  have hp := Classical.choose_spec (Classical.choose_spec p.property.2)
  exact rank_lt_of_pair_mem_left (hp.1 ▸ p.property.1)

private theorem mem_restrictName {res τ z : ZFSet.{u}} :
    z ∈ restrictName res τ ↔ ∃ σ q, ZFSet.pair σ q ∈ τ ∧ q ∈ res ∧
      z = ZFSet.pair (restrictName res σ) q := by
  conv_lhs => unfold restrictName
  rw [ZFSet.mem_range]; constructor
  · rintro ⟨⟨w, hw, hex⟩, rfl⟩
    have hsp := Classical.choose_spec (Classical.choose_spec hex)
    exact ⟨_, _, hsp.1 ▸ hw, hsp.2, rfl⟩
  · rintro ⟨σ, q, hsq, hqr, rfl⟩
    let hex : ∃ σ' q', ZFSet.pair σ q = ZFSet.pair σ' q' ∧ q' ∈ res := ⟨σ, q, rfl, hqr⟩
    have hsp := Classical.choose_spec (Classical.choose_spec hex)
    obtain ⟨h1, h2⟩ := ZFSet.pair_inj.mp hsp.1
    exact ⟨⟨ZFSet.pair σ q, hsq, hex⟩, by
      dsimp only
      exact congrArg₂ ZFSet.pair (congrArg (restrictName res) h1.symm) h2.symm⟩

/-- Any `IsName Q.P τ` inside `M[G]` evaluates into `M[H]` when `H` is generic for
`quotient c hG` and `hHQ : IsGeneric Q H` with `part P H = G`. -/
theorem quotient_extension_eq {N : CTM.{u}} {P Q : ForcingPoset N.carrier}
    (c : Cut P Q) {G H : Set ZFSet.{u}} (hG : IsGeneric P G)
    (hH : IsGeneric (quotient c hG) H) (hHQ : IsGeneric Q H) (hpart : part P H = G) :
    (N.extend Q hHQ).carrier = ((N.extend P hG).extend (quotient c hG) hH).carrier := by
  let : TransitiveModel N.carrier := N.model
  let W := (N.extend P hG).carrier
  let : TransitiveModel W := (N.extend P hG).model
  let U := (N.extend Q hHQ).carrier
  let : TransitiveModel U := (N.extend Q hHQ).model
  have hsub_NW : N.carrier ⊆ W := subset_genericExtension P hG.one_mem
  have hsub_WU : W ⊆ U := by have := c.extension H; rwa [hpart] at this
  have hres_W : residual P Q G ∈ W := residual_mem Q hG
  have hH_U : genericSet Q H ∈ U := genericSet_mem_genericExtension Q hHQ.toIsFilter
  have hval_in_U : ∀ σ ∈ U, val H σ ∈ U := fun σ hσU ↦
    rank_rec_mem (V := U) (val H)
      (fun a f ↦ ZFSet.sep (fun z ↦ ∃ b ∈ dom a, ∃ q ∈ genericSet Q H,
        ZFSet.pair b q ∈ a ∧ ZFSet.pair b z ∈ f) (ran f))
      (fun a ha f hf ↦ by
        have hd : dom a ∈ U := dom_mem ha; have _ := ha; have _ := hf
        exact sep_mem_of_definable (by zfdef) (ran_mem hf))
      (by
        have hdom_d := definable2_dom (V := U)
        have hran_d := definable2_ran (V := U)
        have hd : Definable3 U fun a f y ↦ ∃ d ∈ U, d = dom a ∧ ∃ r ∈ U, r = ran f ∧
            ∀ z ∈ U, z ∈ y ↔ z ∈ r ∧ ∃ b ∈ d, ∃ q ∈ genericSet Q H,
              ZFSet.pair b q ∈ a ∧ ZFSet.pair b z ∈ f := by zfdef [hdom_d, hran_d]
        exact hd.of_iff fun ρ hρ ↦
          ⟨fun ⟨_, _, rfl, _, _, rfl, h⟩ ↦ ext_in (hρ 2)
              (by
                have ha := hρ 0; have hf := hρ 1; have hd := dom_mem ha
                exact sep_mem_of_definable (by zfdef) (ran_mem hf)) fun z hz ↦ by
                rw [h z hz, ZFSet.mem_sep],
           fun he ↦ ⟨dom (ρ 0), dom_mem (hρ 0), rfl, ran (ρ 1), ran_mem (hρ 1), rfl,
              fun z _ ↦ by rw [he, ZFSet.mem_sep]⟩⟩)
      (fun a f h1 h2 ↦ ZFSet.ext fun z ↦ by
        simp only [ZFSet.mem_sep, mem_ran, mem_val]; constructor
        · rintro ⟨-, b, -, q, hq, hbq, hbz⟩
          exact ⟨b, q, hbq, (mem_genericSet hHQ.subset).mp hq, (h2 b z hbz).symm⟩
        · rintro ⟨b, q, hbq, hqH, rfl⟩
          have hb : b ∈ dom a := mem_dom.mpr ⟨q, hbq⟩
          exact ⟨⟨b, h1 b hb⟩, b, hb, q, (mem_genericSet hHQ.subset).mpr hqH, hbq, h1 b hb⟩)
      hσU
  have hres_mem : ∀ τ ∈ W, restrictName (residual P Q G) τ ∈ W := fun τ hτW ↦
    rank_rec_mem (V := W) (restrictName (residual P Q G))
      (fun a f ↦ ZFSet.sep (fun p ↦ ∃ b ∈ dom a, ∃ q ∈ residual P Q G,
        ZFSet.pair b q ∈ a ∧ ∃ b' ∈ ran f, ZFSet.pair b b' ∈ f ∧ p = ZFSet.pair b' q)
        (ZFSet.prod (ran f) (residual P Q G)))
      (fun a ha f hf ↦ by
        have hd : dom a ∈ W := dom_mem ha; have hr : ran f ∈ W := ran_mem hf
        have _ := ha; have _ := hf
        exact sep_mem_of_definable (by zfdef) (prod_mem hr hres_W))
      (by
        have hdom_d := definable2_dom (V := W)
        have hran_d := definable2_ran (V := W)
        have hd : Definable3 W fun a f y ↦ ∃ d ∈ W, d = dom a ∧ ∃ r ∈ W, r = ran f ∧
            ∀ p ∈ W, p ∈ y ↔ (∃ b' ∈ r, ∃ q ∈ residual P Q G, p = ZFSet.pair b' q) ∧
              ∃ b ∈ d, ∃ q ∈ residual P Q G, ZFSet.pair b q ∈ a ∧
                ∃ b' ∈ r, ZFSet.pair b b' ∈ f ∧ p = ZFSet.pair b' q := by zfdef [hdom_d, hran_d]
        exact hd.of_iff fun ρ hρ ↦
          ⟨fun ⟨_, _, rfl, _, _, rfl, h⟩ ↦ ext_in (hρ 2)
              (by
                have ha := hρ 0; have hf := hρ 1; have hd := dom_mem ha; have hr := ran_mem hf
                exact sep_mem_of_definable (by zfdef) (prod_mem hr hres_W)) fun p hp ↦ by
                rw [h p hp, ZFSet.mem_sep, ZFSet.mem_prod],
           fun he ↦ ⟨dom (ρ 0), dom_mem (hρ 0), rfl, ran (ρ 1), ran_mem (hρ 1), rfl,
              fun p _ ↦ by rw [he, ZFSet.mem_sep, ZFSet.mem_prod]⟩⟩)
      (fun a f h1 h2 ↦ ZFSet.ext fun p ↦ by
        rw [mem_restrictName, ZFSet.mem_sep]; constructor
        · rintro ⟨_, b, hb, q, hq, hbq, b', -, hbb', rfl⟩
          have hbe := h2 b b' hbb'; rw [hbe]
          exact ⟨b, q, hbq, hq, rfl⟩
        · rintro ⟨b, q, hbq, hq, rfl⟩
          have hb : b ∈ dom a := mem_dom.mpr ⟨q, hbq⟩
          exact ⟨ZFSet.pair_mem_prod.mpr ⟨mem_ran.mpr ⟨b, h1 b hb⟩, hq⟩,
            b, hb, q, hq, hbq, _, mem_ran.mpr ⟨b, h1 b hb⟩, h1 b hb, rfl⟩)
      hτW
  have hres_spec : ∀ σ, IsName (residual P Q G) (restrictName (residual P Q G) σ) ∧
      val H (restrictName (residual P Q G) σ) = val H σ := by
    have haux : ∀ α : ZFSet.{u}, α.IsOrdinal → ∀ a : ZFSet.{u}, a.rank < α.rank →
        IsName (residual P Q G) (restrictName (residual P Q G) a) ∧
        val H (restrictName (residual P Q G) a) = val H a :=
      ord_ind fun α hαO ih a ha_rk ↦ by
        have ih_pair {b q : ZFSet.{u}} (hbq : ZFSet.pair b q ∈ a) :
            IsName (residual P Q G) (restrictName (residual P Q G) b) ∧
            val H (restrictName (residual P Q G) b) = val H b := by
          have hβ : a.rank.toZFSet ∈ α := by
            rw [← hαO.toZFSet_rank_eq, Ordinal.mem_toZFSet_iff]; exact ⟨a.rank, ha_rk, rfl⟩
          exact ih a.rank.toZFSet hβ b (by
            rw [Ordinal.rank_toZFSet]; exact rank_lt_of_pair_mem_left hbq)
        refine ⟨isName_iff.mpr fun z hz ↦ by
            obtain ⟨b, q, hbq, hq, rfl⟩ := mem_restrictName.mp hz
            exact ⟨_, q, rfl, hq, (ih_pair hbq).1⟩, ZFSet.ext fun y ↦ ?_⟩
        simp only [mem_val, mem_restrictName]; constructor
        · rintro ⟨b', q, ⟨b, _, hbq, _, he⟩, hqH, rfl⟩
          obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
          exact ⟨b, q, hbq, hqH, (ih_pair hbq).2.symm⟩
        · rintro ⟨b, q, hbq, hqH, rfl⟩
          exact ⟨restrictName (residual P Q G) b, q,
            ⟨b, q, hbq, hH.subset hqH, rfl⟩, hqH, (ih_pair hbq).2⟩
    intro σ
    exact haux (insert σ.rank.toZFSet σ.rank.toZFSet)
      (ZFSet.isOrdinal_succ (ZFSet.isOrdinal_toZFSet _)) σ (by
        rw [ZFSet.rank_insert, max_eq_left (Order.le_succ _), Ordinal.rank_toZFSet]
        exact Order.lt_succ σ.rank)
  ext z; constructor
  · rintro ⟨τ, hτN, _, rfl⟩
    exact ⟨restrictName (residual P Q G) τ, hres_mem τ (hsub_NW hτN),
      (hres_spec τ).1, (hres_spec τ).2⟩
  · rintro ⟨τ, hτW, _, rfl⟩
    exact hval_in_U τ (hsub_WU hτW)

/-- Transfer `Fits (L.hor hi) θ`, `Fits (L.order hH) θ`, and `binPairs` space membership from
`κ` down to any proper cut `i ∈ κ`. -/
theorem cut_fits_and_binPairs {hP : PowerBase M} (sd : SourceData hP)
    {G : Set ZFSet.{u}}
    (hg : IsGeneric (symPrep M.carrier (aleph2In M.carrier) aleph2In_mem) G)
    {θ : ZFSet.{u}} (hθM : Size M.carrier θ)
    (hθN : Size (M.extend _ hg).carrier θ)
    (hhor_κ_fits : Fits ((sd.toSource.layout hg).hor (sd.toSource.last hg)) θ)
    (hWκ_ok : ∀ H_κ (hH_κ : IsGeneric ((sd.toSource.layout hg).hor (sd.toSource.last hg)) H_κ),
      let L := sd.toSource.layout hg
      let W_κ := L.world hH_κ
      Size W_κ.carrier θ ∧ Fits (L.order hH_κ) θ ∧
      ∀ J_κ (hJ_κ : IsGeneric (L.order hH_κ) J_κ),
        let U_κ := W_κ.extend (L.order hH_κ) hJ_κ
        letI : TransitiveModel U_κ.carrier := U_κ.model
        Size U_κ.carrier θ ∧
        powersetIn U_κ.carrier (binPairs U_κ.carrier) ∈ space U_κ.carrier θ ∧
        powersetIn U_κ.carrier (ZFSet.prod (binPairs U_κ.carrier) ZFSet.omega) ∈
          space U_κ.carrier θ)
    {i : ZFSet.{u}} (hi : i ∈ aleph2In M.carrier) :
    let L := sd.toSource.layout hg
    let hiδ := sd.toSource.index hg hi
    Fits (L.hor hiδ) θ ∧
    ∀ H (hH : IsGeneric (L.hor hiδ) H),
      Fits (L.order hH) θ ∧
      ∀ J (hJ : IsGeneric (L.order hH) J),
        let U := (L.world hH).extend (L.order hH) hJ
        letI : TransitiveModel U.carrier := U.model
        powersetIn U.carrier (binPairs U.carrier) ∈ space U.carrier θ ∧
        powersetIn U.carrier (ZFSet.prod (binPairs U.carrier) ZFSet.omega) ∈ space U.carrier θ := by
  let N := M.extend _ hg
  let L := sd.toSource.layout hg
  let κ := aleph2In M.carrier
  let hκδ := sd.toSource.last hg
  let hiδ := sd.toSource.index hg hi
  have hsub_MN : M.carrier ⊆ N.carrier := subset_genericExtension _ hg.one_mem
  have hisub : i ⊆ κ := isOrdinal_aleph2In.subset_of_mem hi
  have hhor_cut : Cut (L.hor hiδ) (L.hor hκδ) := L.cut hiδ hκδ hisub
  have hhor_fits : Fits (L.hor hiδ) θ := fits_of_cut hhor_cut hhor_κ_fits
  refine ⟨hhor_fits, fun H hH ↦ ?_⟩
  let W := L.world hH
  have hsub_NW : N.carrier ⊆ W.carrier := subset_genericExtension _ hH.one_mem
  have hsub_MW : M.carrier ⊆ W.carrier := hsub_MN.trans hsub_NW
  have hhor_ccc : HasCCC N.carrier (L.hor hiδ) := (sd.chainAt hg).hor_ccc hiδ
  have h1W : aleph1In W.carrier = aleph1In M.carrier :=
    (ccc_preserves_aleph1 _ hhor_ccc hH).trans (sd.toSource.first hg)
  have hθW : Size W.carrier θ :=
    ⟨hsub_MW hθM.mem,
      isRegularCardinalIn_of_mem_heredCardLtIn N (L.hor hiδ) hθN.mem hθN.regular hθN.omega
        hhor_fits.points hH, h1W ▸ hθM.large⟩
  obtain ⟨H_κ, hH_κ, hH_eq⟩ := exists_generic_extending_cut N hhor_cut hH
  have hsub_WWκ : (L.world hH).carrier ⊆ (L.world hH_κ).carrier := by
    have := hhor_cut.extension H_κ; rwa [hH_eq] at this
  have hκ_lim : Limit κ :=
    ⟨(ZFSet.isOrdinal_empty.subset_iff_eq_or_mem isLimitOrdinal_aleph2In.1).mp
        (ZFSet.empty_subset _) |>.resolve_left (Ne.symm isLimitOrdinal_aleph2In.2.1),
      fun h ↦ ZFSet.mem_irrefl _ (ZFSet.mem_sUnion.mpr
        ⟨_, isLimitOrdinal_aleph2In.2.2 _ h, ZFSet.mem_insert _ _⟩)⟩
  let s := L.earlier hH_κ fun _ _ ↦ L.valid _
  have heκ : L.order hH_κ = s.result hκ_lim.1 (L.cut_mem hH_κ) :=
    record_inj ((L.live hH_κ).code.symm.trans (L.at_limit hH_κ hκ_lim fun _ _ ↦ L.valid _).code)
  have hs_old : s.order hi = L.old hH_κ hiδ hisub :=
    record_inj (((s.code hi).symm.trans (L.previous_value (L.empty hH_κ) hi)).trans
      (L.old_live hH_κ hiδ hisub).code)
  have hord_cut : Cut (L.old hH_κ hiδ hisub) (L.order hH_κ) := by
    rw [← hs_old, heκ]; exact s.toResult hκ_lim.1 (L.cut_mem hH_κ) hi
  obtain ⟨hθWκ, hord_κ_fits, -⟩ := hWκ_ok H_κ hH_κ
  have hord_old_fits : Fits (L.old hH_κ hiδ hisub) θ := fits_of_cut hord_cut hord_κ_fits
  have hord_eq : L.old hH_κ hiδ hisub =
      later (W := (L.world hH_κ).carrier) (L.order hH) (hH_eq ▸ hsub_WWκ) := by
    have hcast : ∀ {S₁ S₂ : Set ZFSet.{u}} (he : S₁ = S₂)
        (g₁ : IsGeneric (L.hor hiδ) S₁) (g₂ : IsGeneric (L.hor hiδ) S₂),
        record (L.order g₁) = record (L.order g₂) := by intro _ _ he _ _; subst he; rfl
    exact (L.old_eq hH_κ hiδ hisub).trans (record_inj (hcast hH_eq _ _))
  have hord_fits : Fits (L.order hH) θ := by
    have hP : (L.order hH).P ∈ space W.carrier θ :=
      mem_space_of_larger_space hsub_WWκ hθW hθWκ (L.order hH).P_mem
        (by have := hord_old_fits.points; rwa [hord_eq] at this)
    have hle : (L.order hH).le ∈ space W.carrier θ :=
      mem_space_of_larger_space hsub_WWκ hθW hθWκ (L.order hH).le_mem
        (by have := hord_old_fits.order; rwa [hord_eq] at this)
    have hpow : powersetIn W.carrier (L.order hH).P ∈ space W.carrier θ :=
      mem_space_of_larger_space hsub_WWκ hθW hθWκ (powersetIn_mem (L.order hH).P_mem)
        (hθWκ.subset (hsub_WWκ (powersetIn_mem (L.order hH).P_mem)) hord_old_fits.power
          fun S hS ↦ by
            obtain ⟨hSW, hSP⟩ := (mem_powersetIn (L.order hH).P_mem).mp hS
            exact (mem_powersetIn (L.old hH_κ hiδ hisub).P_mem).mpr
              ⟨hsub_WWκ hSW, by rw [hord_eq]; exact hSP⟩)
    exact ⟨hθW, hP, hle, hpow⟩
  refine ⟨hord_fits, fun J hJ ↦ ?_⟩
  let U := W.extend (L.order hH) hJ
  let : TransitiveModel U.carrier := U.model
  have hsub_WU : W.carrier ⊆ U.carrier := subset_genericExtension _ hJ.one_mem
  have hsub_MU : M.carrier ⊆ U.carrier := hsub_MW.trans hsub_WU
  obtain ⟨X₁, hX₁⟩ := sd.guided hg
  have hord_cc : HasAleph2CC W.carrier (L.order hH) :=
    layout_order_aleph2CC sd hg hX₁ hiδ (by rw [sd.toSource.second hg]; exact hisub) hH
  have hord_noNew : NoNewReals.NoNew (L.order hH) :=
    noNew_of_quiet ((hX₁.preserved hiδ).quiet hH)
  have h1U : aleph1In U.carrier = aleph1In M.carrier :=
    (omegaCovers_of_noNew_aleph2CC _ _ hord_noNew hord_cc hJ).aleph1.trans h1W
  have hθU : Size U.carrier θ :=
    ⟨hsub_MU hθM.mem,
      isRegularCardinalIn_of_mem_heredCardLtIn W (L.order hH) hθW.mem hθW.regular hθW.omega
        hord_fits.points hJ, h1U ▸ hθM.large⟩
  have hJ_old_ex : ∃ (H_κ' : Set ZFSet.{u}) (hH_κ' : IsGeneric (L.hor hκδ) H_κ')
      (J_κ : Set ZFSet.{u}) (hJ_κ : IsGeneric (L.order hH_κ') J_κ),
      U.carrier ⊆ ((L.world hH_κ').extend (L.order hH_κ') hJ_κ).carrier := by
    let Q := quotient hhor_cut hH
    obtain ⟨H_t, hH_t, -⟩ := exists_generic U (later (W := U.carrier) Q hsub_WU) Q.one_mem_P
    obtain ⟨hH_t_W, hcomm⟩ := prod_generic_comm W (L.order hH) Q hJ
      (later (W := U.carrier) Q hsub_WU) rfl rfl rfl hH_t
    obtain ⟨hH_κ', hpart_eq⟩ := generic_of_quotient_generic hhor_cut hH hH_t_W
    have hW_eq : (L.world hH_κ').carrier = (W.extend Q hH_t_W).carrier :=
      quotient_extension_eq hhor_cut hH hH_t_W hH_κ' hpart_eq
    have hord_old_eq : (L.old hH_κ' hiδ hisub) =
        later (W := (L.world hH_κ').carrier) (L.order hH) (by
          have := hhor_cut.extension H_t; rwa [hpart_eq] at this) := by
      have hcast : ∀ {S₁ S₂ : Set ZFSet.{u}} (he : S₁ = S₂)
          (g₁ : IsGeneric (L.hor hiδ) S₁) (g₂ : IsGeneric (L.hor hiδ) S₂),
          record (L.order g₁) = record (L.order g₂) := by intro _ _ he _ _; subst he; rfl
      exact (L.old_eq hH_κ' hiδ hisub).trans (record_inj (hcast hpart_eq _ _))
    let P_old : ForcingPoset (W.extend Q hH_t_W).carrier :=
      later (W := (W.extend Q hH_t_W).carrier) (L.order hH)
        (subset_genericExtension Q hH_t_W.one_mem)
    obtain ⟨hJ_old, hU_comm⟩ := hcomm P_old rfl rfl rfl
    have hJ_old' : IsGeneric (L.old hH_κ' hiδ hisub) J := by
      refine ⟨⟨by rw [hord_old_eq]; exact hJ_old.subset,
        by rw [hord_old_eq]; exact hJ_old.one_mem,
        fun p q hp hq hl ↦ hJ_old.upward hp (by rw [hord_old_eq] at hq; exact hq)
          (by rw [hord_old_eq] at hl; exact hl),
        fun p q hp hq ↦ let ⟨r, hr, h1, h2⟩ := hJ_old.directed hp hq
          ⟨r, hr, by rw [hord_old_eq]; exact h1, by rw [hord_old_eq]; exact h2⟩⟩,
        fun D hD hDd ↦ hJ_old.meets_dense D (hW_eq ▸ hD) fun p hp ↦ by
          obtain ⟨r, hr, hl⟩ := hDd p (by rw [hord_old_eq]; exact hp)
          exact ⟨r, hr, by rw [hord_old_eq] at hl; exact hl⟩⟩
    let s' := L.earlier hH_κ' fun _ _ ↦ L.valid _
    have heκ' : L.order hH_κ' = s'.result hκ_lim.1 (L.cut_mem hH_κ') :=
      record_inj ((L.live hH_κ').code.symm.trans
        (L.at_limit hH_κ' hκ_lim fun _ _ ↦ L.valid _).code)
    have hs_old' : s'.order hi = L.old hH_κ' hiδ hisub :=
      record_inj (((s'.code hi).symm.trans (L.previous_value (L.empty hH_κ') hi)).trans
        (L.old_live hH_κ' hiδ hisub).code)
    have hord_cut' : Cut (L.old hH_κ' hiδ hisub) (L.order hH_κ') := by
      rw [← hs_old', heκ']; exact s'.toResult hκ_lim.1 (L.cut_mem hH_κ') hi
    obtain ⟨J_κ, hJ_κ, hJ_eq⟩ := exists_generic_extending_cut (L.world hH_κ') hord_cut' hJ_old'
    refine ⟨H_t, hH_κ', J_κ, hJ_κ, fun x hx ↦ ?_⟩
    have hx1 : x ∈ ((W.extend Q hH_t_W).extend P_old hJ_old).carrier :=
      hU_comm ▸ subset_genericExtension _ hH_t.one_mem hx
    have hx2 : x ∈ genericExtension (L.world hH_κ').carrier (L.old hH_κ' hiδ hisub).P
        (part (L.old hH_κ' hiδ hisub) J_κ) := by
      rw [hJ_eq]
      obtain ⟨τ, hτ, hτN, rfl⟩ := hx1
      exact ⟨τ, hW_eq ▸ hτ, by rw [hord_old_eq]; exact hτN, rfl⟩
    exact hord_cut'.extension J_κ hx2
  obtain ⟨H_κ', hH_κ', J_κ, hJ_κ, hsub_UUκ⟩ := hJ_old_ex
  obtain ⟨hθUκ, hPT_κ, hPf_κ⟩ := (hWκ_ok H_κ' hH_κ').2.2 J_κ hJ_κ
  let : TransitiveModel ((L.world hH_κ').extend (L.order hH_κ') hJ_κ).carrier :=
    ((L.world hH_κ').extend (L.order hH_κ') hJ_κ).model
  have h1_eq : aleph1In U.carrier =
      aleph1In ((L.world hH_κ').extend (L.order hH_κ') hJ_κ).carrier := by
    have h1Wκ := (ccc_preserves_aleph1 _ ((sd.chainAt hg).hor_ccc hκδ) hH_κ').trans
      (sd.toSource.first hg)
    have hord_κ_cc := layout_order_aleph2CC sd hg hX₁ hκδ
      (by rw [sd.toSource.second hg]) hH_κ'
    have hord_κ_nn := noNew_of_quiet ((hX₁.preserved hκδ).quiet hH_κ')
    exact h1U.trans ((omegaCovers_of_noNew_aleph2CC _ _ hord_κ_nn hord_κ_cc hJ_κ).aleph1.trans
      h1Wκ).symm
  have hbp_sub : binPairs U.carrier ⊆
      binPairs ((L.world hH_κ').extend (L.order hH_κ') hJ_κ).carrier := fun x hx ↦ by
    obtain ⟨hxm, hxs⟩ := (mem_powersetIn (prod_mem aleph1In_mem
      (TransitiveModel.trans omega_mem (zfNat_mem_omega 2)))).mp hx
    exact (mem_powersetIn (prod_mem aleph1In_mem
      (TransitiveModel.trans omega_mem (zfNat_mem_omega 2)))).mpr ⟨hsub_UUκ hxm, h1_eq ▸ hxs⟩
  have hPT_U : powersetIn U.carrier (binPairs U.carrier) ∈ space U.carrier θ :=
    mem_space_of_larger_space hsub_UUκ hθU hθUκ (powersetIn_mem binPairs_mem)
      (hθUκ.subset (hsub_UUκ (powersetIn_mem binPairs_mem)) hPT_κ fun S hS ↦ by
        obtain ⟨hSm, hSs⟩ := (mem_powersetIn binPairs_mem).mp hS
        exact (mem_powersetIn binPairs_mem).mpr ⟨hsub_UUκ hSm, fun _ hx ↦ hbp_sub (hSs hx)⟩)
  have hPf_U : powersetIn U.carrier (ZFSet.prod (binPairs U.carrier) ZFSet.omega) ∈
      space U.carrier θ :=
    mem_space_of_larger_space hsub_UUκ hθU hθUκ (powersetIn_mem (prod_mem binPairs_mem omega_mem))
      (hθUκ.subset (hsub_UUκ (powersetIn_mem (prod_mem binPairs_mem omega_mem))) hPf_κ fun S hS ↦ by
        obtain ⟨hSm, hSs⟩ := (mem_powersetIn (prod_mem binPairs_mem omega_mem)).mp hS
        exact (mem_powersetIn (prod_mem binPairs_mem omega_mem)).mpr ⟨hsub_UUκ hSm, fun p hp ↦ by
          obtain ⟨a, ha, b, hb, rfl⟩ := ZFSet.mem_prod.mp (hSs hp)
          exact ZFSet.pair_mem_prod.mpr ⟨hbp_sub ha, hb⟩⟩)
  exact ⟨hPT_U, hPf_U⟩

end TopologyByExample.Forcing.CaptureFinal
