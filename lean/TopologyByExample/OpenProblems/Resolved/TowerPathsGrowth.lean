/-
Copyright (c) 2026 David R. MacIver, Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver, Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.RadialTraces.Tests
public import TopologyByExample.Forcing.TowerQSet.Poset
import all TopologyByExample.Forcing.HechlerQSet.Separate
import all TopologyByExample.Forcing.HechlerIteration.Poset
import all TopologyByExample.Forcing.HechlerIteration.Preserve
import all TopologyByExample.Forcing.HechlerQSet.Poset
import all TopologyByExample.OpenProblems.Resolved.RadialTraces.Tests

/-!
# Growth forcing after the continuum has reached ℵ₂

Adapt the copy construction in TowerQSet.Poset and the test argument in
RadialTraces.Tests to an order on ω₂, retaining growth sets only below ω₁.
This permits a single application of the forcing of Dow (1997).

Adapted from code written by Claude (Anthropic's AI model) under the direction of
David R. MacIver. This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the
direction of Deklan Webster.
-/

public section

universe u

namespace TopologyByExample.Forcing.Dow

open TransitiveModel Hechler Avoid


open Tower

namespace Crossing

variable {N : Set ZFSet.{u}} [TransitiveModel N] {B F A e : ZFSet.{u}}
  {P : ForcingPoset N} {H : Set ZFSet.{u}}

private theorem copy_two (hCH : ContinuumEqAleph2In N) (hFM : F ∈ N)
    (hFs : F ⊆ powersetIn N (ZFSet.prod FS ZFSet.omega)) (hz : ∅ ∈ F) :
    ∃ R ∈ N, R ⊆ ZFSet.prod (aleph2In N) (aleph2In N) ∧
    ∃ e ∈ N, IsCopy F R (aleph2In N) e := by
  have hW : ZFSet.omega.{u} ∈ N := omega_mem
  have h1 : aleph2In N ∈ N := aleph2In_mem
  have hFS : FS.{u} ∈ N := FS_mem
  have hFi : HasInjectionIn N F (aleph2In N) := by
    have hp := prod_mem hFS hW
    refine hasInjectionIn_trans hFM (powersetIn_mem hp) h1 (hasInjectionIn_of_subset hFM
      hFs)
      (hasInjectionIn_trans (powersetIn_mem hp) (powersetIn_mem hW) h1
        (hasInjectionIn_powersetIn_of_hasInjectionIn hp hW ?_) hCH.2)
    exact hasInjectionIn_trans hp (prod_mem hW hW) hW
      (hasInjectionIn_prod_map hFS hW hW hW isCountableIn_finSeqs_omega (hasInjectionIn_refl hW))
      (hasInjectionIn_card_prod_self hW (isCardinalIn_alephNatIn 0) fun _ h ↦ h)
  let C := ZFSet.prod FS.{u} F
  have hC : C ∈ N := prod_mem hFS hFM
  have hz0 : ZFSet.pair ∅ ∅ ∈ C := ZFSet.pair_mem_prod.mpr ⟨empty_mem_finSeqs_omega, hz⟩
  have hCi : HasInjectionIn N C (aleph2In N) :=
    hasInjectionIn_trans hC (prod_mem h1 h1) h1 (hasInjectionIn_prod_map hFS hFM h1 h1
      (hasInjectionIn_trans hFS hW h1 isCountableIn_finSeqs_omega
        (hasInjectionIn_of_subset hW omega_subset_aleph2In)) hFi)
      (hasInjectionIn_card_prod_self h1 isCardinalIn_aleph2In omega_subset_aleph2In)
  obtain ⟨e, he, hef, hes, he0⟩ := exists_pointed h1 hC (omega_subset_aleph2In ZFSet.omega_zero)
    hz0 (hasSurjectionIn_of_hasInjectionIn hC h1 hz0 hCi)
  let R := ZFSet.sep (fun p ↦ ∃ ξ ∈ aleph2In N, ∃ η ∈ aleph2In N, p = ZFSet.pair ξ η ∧
    ∃ s ∈ FS.{u}, ∃ t ∈ FS.{u}, ∃ φ ∈ F, ∃ ψ ∈ F, ZFSet.pair ξ (ZFSet.pair s φ) ∈ e ∧
      ZFSet.pair η (ZFSet.pair t ψ) ∈ e ∧ ALe s φ t ψ) (ZFSet.prod (aleph2In N) (aleph2In N))
  have hR : R ∈ N := by
    have hraw := PureDelta0.bex.{u} 1 (PureDelta0.bex 2 ((PureDelta0.isPair 1 0 2).and
      (PureDelta0.bex 4 (PureDelta0.bex 5 (PureDelta0.bex 7 (PureDelta0.bex 8
        ((code 5 3 1 10).and ((code 4 2 0 10).and (delta0_ale 11 8 2 3 1 0)))))))))
    refine sep_mem_of_definable ((hraw.toDefinable1 (M := N) [aleph2In N, FS, F, e, ZFSet.omega]
      fun z hz ↦ ?_).of_iff fun p hp ↦ ?_) (prod_mem h1 h1)
    · simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl | rfl | rfl | rfl <;> assumption
    · simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ]
      refine exists_congr fun ξ ↦ and_congr_right fun _ ↦ exists_congr fun η ↦
        and_congr_right fun _ ↦ and_congr_right fun _ ↦ exists_congr fun s ↦
        and_congr_right fun _ ↦ exists_congr fun t ↦ and_congr_right fun _ ↦
        exists_congr fun φ ↦ and_congr_right fun _ ↦ exists_congr fun ψ ↦
        and_congr_right fun _ ↦ and_congr_right fun _ ↦ and_congr_right fun _ ↦ ale_iff
  refine ⟨R, hR, ZFSet.sep_subset, e, he, ⟨fun ξ hξ ↦ ?_, fun s hs φ hφ ↦ ?_, ⟨∅,
    omega_subset_aleph2In ZFSet.omega_zero, rfl, he0⟩, ⟨∅, hz, rfl⟩, ?_⟩⟩
  · obtain ⟨c, hc, -⟩ := hef.2 ξ hξ
    obtain ⟨s, hs, φ, hφ, rfl⟩ := ZFSet.mem_prod.mp (ZFSet.pair_mem_prod.mp (hef.1 hc)).2
    exact ⟨s, hs, φ, hφ, hc⟩
  · obtain ⟨ξ, hξ, h⟩ := hes _ (ZFSet.pair_mem_prod.mpr ⟨hs, hφ⟩)
    exact ⟨ξ, hξ, h⟩
  · intro ξ hξ η hη s hs t ht φ hφ ψ hψ h h'
    constructor
    · intro hp
      obtain ⟨-, ξ', -, η', -, hp, s', -, t', -, φ', -, ψ', -, h1, h2, hle⟩ := ZFSet.mem_sep.mp hp
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp ((isFunction_of_isFunc hef).2 _ _ _ h h1)
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp ((isFunction_of_isFunc hef).2 _ _ _ h' h2)
      exact hle
    · exact fun hle ↦ ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hξ, hη⟩, ξ, hξ, η, hη, rfl,
        s, hs, t, ht, φ, hφ, ψ, hψ, h, h', hle⟩

/-- Dow's order on a family indexed by ω₂, allowing empty rows. -/
theorem growth (hC : ContinuumEqAleph2In N) (hB : B ∈ N) :
    ∃ P : ForcingPoset N, P.P = aleph2In N ∧ IsSigmaCentredIn N P ∧
      ∃ e ∈ N, IsCopy (blocks N P.P B) P.le P.P e := by
  have hm := blocks_mem aleph2In_mem hB
  obtain ⟨R, hr, hs, e, he, hc⟩ := copy_two hC hm ZFSet.sep_subset empty_blocks
  let Q : ForcingPoset N :=
    { P := aleph2In N
      le := R
      one := ∅
      P_mem := aleph2In_mem
      le_mem := hr
      one_mem := empty_mem N
      one_mem_P := omega_subset_aleph2In ZFSet.omega_zero
      le_subset := hs
      le_refl := fun _ h ↦ hc.refl h
      le_trans := fun _ _ _ h h' ↦ hc.trans (ZFSet.pair_mem_prod.mp (hs h)).1
        (ZFSet.pair_mem_prod.mp (hs h)).2 (ZFSet.pair_mem_prod.mp (hs h')).2 h h'
      le_one := fun _ h ↦ hc.le_zero h }
  exact ⟨Q, rfl, isSigmaCentredIn_of_copy hc hm empty_blocks
    (fun _ h _ h' ↦ union_blocks h h') rfl rfl he, e, he, hc⟩

/-- The hitting tests need only the nonempty growth rows to be indexed below ω₁. -/
theorem hit {Γ : ZFSet.{u}} (hH : IsGeneric P H) (hb : ∀ i j, ZFSet.pair i j ∈ B → i ∈ aleph1In N)
    (hc : IsCopy (blocks N P.P B) P.le P.P e) (he : e ∈ N) (hB : B ∈ N) (hA : A ∈ N)
    (hΓ : Γ ∈ N) (hs : Γ ⊆ ZFSet.prod ZFSet.omega P.P)
    (ho : Often fun j ↦ ∃ q ∈ H, ZFSet.pair j q ∈ Γ)
    (h : Narrow N A (aleph1In N) ∨ Traces (aleph1In N) B A ∧
      ∀ j q, ZFSet.pair j q ∈ Γ → Occurs (blocks N P.P B) e q j) :
    ∃ ξ ∈ aleph1In N, ∀ η ∈ aleph1In N, ξ ∈ η →
      Hits A η fun j ↦ ∃ q ∈ H, ZFSet.pair j q ∈ Γ := by
  have code : Hechler.IsCode P Γ := ⟨hΓ, fun _ _ h ↦ ZFSet.pair_mem_prod.mp (hs h)⟩
  obtain ⟨p, hp, hp'⟩ := code.exists_forces_often hH ho
  let Neg := ZFSet.pairSep (fun j r ↦ ∀ q ∈ P.P, ZFSet.pair j q ∈ Γ →
    ¬ ∃ s ∈ P.P, ZFSet.pair s r ∈ P.le ∧ ZFSet.pair s q ∈ P.le) ZFSet.omega P.P
  have hn : Neg ∈ N := pairSep_mem (((PureDelta0.ball 2 ((PureDelta0.pair_mem 1 0 4).imp
    (PureDelta0.bex 3 ((PureDelta0.pair_mem 0 3 6).and
      (PureDelta0.pair_mem 0 1 6))).not)).toDefinable2 (M := N) [P.P, Γ, P.le]
        (by simp [P.P_mem, hΓ, P.le_mem])).of_iff fun _ _ ↦ Iff.rfl) omega_mem P.P_mem
  have hneg (j) (hj : j ∈ ZFSet.omega.{u}) (r) (hr : r ∈ P.P)
      (h : ∀ q, ZFSet.pair j q ∈ Γ → ¬ P.Compat r q) : ZFSet.pair j r ∈ Neg :=
    pair_mem_pairSep.mpr ⟨hj, hr, fun q _ ↦ h q⟩
  let Pos := ZFSet.pairSep (fun j r ↦ ∃ q, ZFSet.pair j q ∈ Γ ∧ P.Le r q) ZFSet.omega P.P
  have negMono (j r s) (hn : ZFSet.pair j r ∈ Neg) (hl : P.Le s r) :
      ZFSet.pair j s ∈ Neg := by
    obtain ⟨hj, -, hn⟩ := pair_mem_pairSep.mp hn
    exact hneg j hj s hl.mem_left fun q hq ⟨t, ht, hts, htq⟩ ↦
      hn q (code.sub _ _ hq).2 hq ⟨t, ht, P.le_trans hts hl, htq⟩
  have posMono (j r s) (hp : ZFSet.pair j r ∈ Pos) (hl : P.Le s r) :
      ZFSet.pair j s ∈ Pos := by
    obtain ⟨hj, -, q, hq, hrq⟩ := pair_mem_pairSep.mp hp
    exact pair_mem_pairSep.mpr ⟨hj, hl.mem_left, q, hq, P.le_trans hl hrq⟩
  have hnp (j r) (hn : ZFSet.pair j r ∈ Neg) (hp : ZFSet.pair j r ∈ Pos) : False := by
    obtain ⟨-, hr, q, hq, hrq⟩ := pair_mem_pairSep.mp hp
    exact (pair_mem_pairSep.mp hn).2.2 q (code.sub _ _ hq).2 hq
      ⟨r, hr, P.le_refl _ hr, hrq⟩
  obtain ⟨V, hv, W, hw, hl, ht⟩ := Dow.exists_test_sets hc hB P.P_mem he hn negMono
    posMono hnp P.le_subset (ξ₀ := p) fun r hr m hm ↦ by
      obtain ⟨j, hj, hmj, q, hq, s, hs, hsr, hsq⟩ :=
        hp' m hm r (show P.Le r p from hr).mem_left hr
      exact ⟨s, hsr, j, hj, hmj, pair_mem_pairSep.mpr ⟨hj, hs, q, hq, hsq⟩⟩
  obtain ⟨ξ, hξ, hx⟩ := late (B := B) hA hv hw (h.imp_right fun h ↦
    ⟨h.1, by
      intro t ht
      obtain ⟨hv, hw⟩ := hl (limited_neg hc h.2 hneg) t ht
      refine ⟨hv, fun ho ↦ ?_⟩
      obtain ⟨i, -, hi⟩ := hw ho
      obtain ⟨c, hc, hct⟩ := exists_bound_ran ht
      obtain ⟨j, hj, hcj, hW⟩ := ho c hc
      exact ⟨i, hb i j ((hi j hj hW).resolve_left fun h ↦ ZFSet.mem_asymm hcj (hct j h)), hi⟩⟩)
  refine ⟨ξ, hξ, fun η hη hξη m hm ↦ ?_⟩
  by_contra hno
  have hrow : row A η ∈ N := sep_mem_of_definable (((PureDelta0.pair_mem 1 0 2).toDefinable1
    (M := N) [η, A] (by simp [trans aleph1In_mem hη, hA])).of_iff fun _ _ ↦ Iff.rfl) omega_mem
  obtain ⟨r, hr, hrp, hav⟩ := code.exists_avoid hH hrow hm hp fun j hj hmj hjr q hq hΓ ↦
    hno ⟨j, hj, hmj, (ZFSet.mem_sep.mp hjr).2, q, hq, hΓ⟩
  obtain ⟨j, hj, hmj, hjn⟩ := ht _ (hx η hη hξη).1 (hx η hη hξη).2 r hrp m hm
  have hjw := (ZFSet.mem_sep.mp hj).1
  exact hjn (hneg j hjw r (hH.subset hr) (hav j hjw hmj hj))

end Crossing

end TopologyByExample.Forcing.Dow
