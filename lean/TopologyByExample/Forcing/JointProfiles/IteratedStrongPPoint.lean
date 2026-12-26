/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.ConvergenceModels.StageReflect
public import TopologyByExample.Forcing.JointProfiles.StrongPPointInternal
public import TopologyByExample.Forcing.JointProfiles.TowerMathias
import TopologyByExample.Forcing.HechlerIteration.Ground
import TopologyByExample.Forcing.JointProfiles.Iterations
import TopologyByExample.Forcing.JointProfiles.StrongPPointKept
import TopologyByExample.Forcing.MillerModels.StageGrouping
import TopologyByExample.Forcing.MixedIteration.Basic

/-!
# Iterations without strong P-points

Consider a countable support iteration of length `ω₂` over a model of CH such that towers of length
`ω₁` in the intermediate models get no infinite pseudointersection later. Then the last model has
no strong P-point. The trace of a P-point on a suitable intermediate model is a P-point there, and
it contains a tower which generates it modulo finite sets. A strong P-point would contain a
pseudointersection of this tower.

In particular the Mathias model has no strong P-point.

The reflection argument follows the one for the Miller iteration written by Codex (OpenAI's AI
model) under the direction of David R. MacIver.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel ProperIteration StageReflect

section Ground

variable {N : Set ZFSet.{u}} [TransitiveModel N] {u A : ZFSet.{u}}

/-- Under CH every infinite set is split by some set of the model. -/
private theorem exists_split (hCH : CHIn N) (hA : A ∈ N) (hi : IsInfiniteSubOmega A) :
    ∃ B ∈ powersetIn N ZFSet.omega, ¬ AlmostSubset A B ∧ ¬ AlmostSubset A (ZFSet.omega \ B) := by
  obtain ⟨S, hS, hsp⟩ := Hechler.exists_eventuallySplits hCH
  obtain ⟨ξ, hξ, h⟩ := hsp A hA fun n hn ↦ by
    obtain ⟨k, hk, hnk⟩ := hi.2 n hn
    exact ⟨k, hi.1 hk, hnk, hk⟩
  obtain ⟨h1, h2⟩ := h _ (isLimitOrdinal_aleph1In.2.2 ξ hξ) (ZFSet.mem_insert _ _)
  have hηN : insert ξ ξ ∈ N := trans aleph1In_mem (isLimitOrdinal_aleph1In.2.2 ξ hξ)
  let B := ZFSet.sep (fun j ↦ ZFSet.pair (insert ξ ξ) j ∈ S) ZFSet.omega
  refine ⟨B, (mem_powersetIn omega_mem).mpr ⟨sep_mem_of_definable (by zfdef) omega_mem,
    ZFSet.sep_subset⟩, fun ⟨n, hn, h⟩ ↦ ?_, fun ⟨n, hn, h⟩ ↦ ?_⟩
  · obtain ⟨j, -, hnj, hj, hjA⟩ := h2 n hn
    exact hj (ZFSet.mem_sep.mp (h j hjA hnj)).2
  · obtain ⟨j, hjω, hnj, hj, hjA⟩ := h1 n hn
    exact (ZFSet.mem_sdiff.mp (h j hjA hnj)).2 (ZFSet.mem_sep.mpr ⟨hjω, hj⟩)

/-- Under CH a P-point contains a free tower. The hypotheses are the properties of a P-point which
are used. -/
private theorem exists_tower (hCH : CHIn N) (hu : u ∈ N) (hω : ZFSet.omega ∈ u)
    (hinf : ∀ A ∈ u, IsInfiniteSubOmega A)
    (hdich : ∀ A ∈ powersetIn N ZFSet.omega, A ∈ u ∨ ZFSet.omega \ A ∈ u)
    (hpseudo : ∀ C ∈ N, C ⊆ u → IsCountableIn N C → ∃ Y ∈ u, ∀ A ∈ C, AlmostSubset Y A) :
    ∃ f ∈ N, ZFSet.IsFunc (aleph1In N) u f ∧ IsTowerOn (aleph1In N) f ∧ FreeIn N f := by
  have hP := powersetIn_mem (M := N) omega_mem
  have hs : u ⊆ powersetIn N ZFSet.omega :=
    fun A hA ↦ (mem_powersetIn omega_mem).mpr ⟨trans hu hA, (hinf A hA).1⟩
  obtain ⟨e, he, hef, hes⟩ := hasSurjectionIn_of_hasInjectionIn hu aleph1In_mem hω
    (hasInjectionIn_trans hu hP aleph1In_mem (hasInjectionIn_of_subset hu hs) hCH)
  have hei := isFunction_of_isFunc hef
  have hep {ξ : ZFSet.{u}} (hξ : ξ ∈ aleph1In N) :=
    pair_apply_mem hei ((dom_eq_of_isFunc hef).symm ▸ hξ)
  let Step (α r y : ZFSet.{u}) : Prop :=
    (∀ a ∈ u, ZFSet.pair α a ∈ e → AlmostSubset y a) ∧
      ∀ a ∈ u, (∃ ξ ∈ α, ZFSet.pair ξ a ∈ r) → AlmostSubset y a
  have hStep : Definable3 N Step := by
    have hal := definable2_almostSubset (M := N)
    exact (DefinablePred.ball_const trans hu
      ((Delta0Pred.pair_mem_const trans nonempty he 1 0).toDefinable.imp
        (hal.reindex (fun | 0 => 3 | _ => 0)))).and
      (DefinablePred.ball_const trans hu
        ((PureDelta0.bex 1 (PureDelta0.pair_mem 0 1 3)).toDefinablePred.imp
          (hal.reindex (fun | 0 => 3 | _ => 0))))
  obtain ⟨f, hf, hfs⟩ := exists_ord_seq_of_step aleph1In_mem isOrdinal_aleph1In hu hω hStep
    fun α hα r hr hrf _ ↦ by
      have hαN := trans aleph1In_mem hα
      have hαω := isCountableIn_of_mem_aleph1In hα
      have heu := apply_mem_codomain hef hα
      obtain ⟨Y, hY, h⟩ := hpseudo (insert (apply e α) (ran r))
        (insert_mem (trans hu heu) (ran_mem hr)) (fun a ha ↦ by
          rcases ZFSet.mem_insert_iff.mp ha with rfl | ha
          · exact heu
          · obtain ⟨ξ, hξ⟩ := mem_ran.mp ha
            exact (ZFSet.pair_mem_prod.mp (hrf.1 hξ)).2)
        (isCountableIn_insert (trans hu heu) (ran_mem hr) (hasInjectionIn_trans (ran_mem hr) hαN
          omega_mem (hasInjectionIn_ran_of_func hαN hr hrf) hαω))
      refine ⟨Y, hY, fun a _ ha ↦ ?_, fun a _ ⟨ξ, _, hξ⟩ ↦
        h a (ZFSet.mem_insert_of_mem _ (mem_ran.mpr ⟨ξ, hξ⟩))⟩
      exact apply_eq_of_mem hei ha ▸ h _ (ZFSet.mem_insert _ _)
  obtain ⟨hfN, hff⟩ := (mem_funsIn aleph1In_mem hu).mp hf
  have hfi := isFunction_of_isFunc hff
  have hfp {ξ x : ZFSet.{u}} (h : ZFSet.pair ξ x ∈ f) : ξ ∈ aleph1In N ∧ x ∈ u :=
    ZFSet.pair_mem_prod.mp (hff.1 h)
  refine ⟨f, hfN, hff, ⟨fun ξ x h ↦ ⟨(hfp h).1, hinf x (hfp h).2⟩, fun ξ hξ ↦
    ⟨_, pair_apply_mem hfi ((dom_eq_of_isFunc hff).symm ▸ hξ)⟩, fun ξ η x y hx hy h ↦ ?_⟩,
    fun A hA hi ↦ ?_⟩
  · rcases h with h | rfl
    · have h' := (hfs η (hfp hy).1).2 x (hfp hx).2
        ⟨ξ, h, mem_restrict.mpr ⟨hx, ξ, h, x, rfl⟩⟩
      rwa [apply_eq_of_mem hfi hy] at h'
    · exact hfi.2 _ _ _ hx hy ▸ .of_subset fun _ h ↦ h
  · by_contra! hno
    -- A pseudointersection of the tower would decide all sets of the model.
    have hall (a) (ha : a ∈ u) : AlmostSubset A a := by
      obtain ⟨ξ, hξ, hξa⟩ := hes a ha
      exact (hno ξ _ (pair_apply_mem hfi ((dom_eq_of_isFunc hff).symm ▸ hξ))).trans
        ((hfs ξ hξ).1 a ha hξa) hi.1
    obtain ⟨B, hB, h1, h2⟩ := exists_split hCH hA hi
    exact (hdich B hB).elim (fun h ↦ h1 (hall _ h)) fun h ↦ h2 (hall _ h)

end Ground

variable {M : CTM.{u}} {S : CSIterSpec M (aleph2In M.carrier)} {G : Set ZFSet.{u}}

/-- The row of the relation `f` at `n`. -/
private def row (f n : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun i ↦ ZFSet.pair n i ∈ f) ZFSet.omega

private theorem row_mem {V : Set ZFSet.{u}} [TransitiveModel V] {f n : ZFSet.{u}} (hf : f ∈ V)
    (hn : n ∈ ZFSet.omega) : row f n ∈ V := by
  have hnV : n ∈ V := trans omega_mem hn
  exact sep_mem_of_definable (by zfdef) omega_mem

/-- **Iterations without strong P-points.** Suppose that free towers in the intermediate models of
an iteration of length `ω₂` over a model of CH stay free. Then the last model has no strong
P-point. -/
theorem noStrongPPointIn_of_freeIn (hG : IsGeneric (full S) G) (hAll : AllPic S)
    (hCH : CHIn M.carrier)
    (hfree : ∀ α (hα : α ∈ aleph2In M.carrier), ∀ T ∈ (stage hG hα).carrier,
      IsTowerOn (aleph1In (stage hG hα).carrier) T → FreeIn (stage hG hα).carrier T →
        FreeIn (finalModel hG).carrier T) :
    NoStrongPPointIn (finalModel hG).carrier := by
  intro U hU
  let W := (finalModel hG).carrier
  have : TransitiveModel W := (finalModel hG).model
  have hωW : ZFSet.omega.{u} ∈ W := omega_mem
  have hP := hU.1
  have hUω {A : ZFSet.{u}} (hA : A ∈ U) : A ∈ powersetIn W ZFSet.omega :=
    (mem_powersetIn hωW).mpr ⟨trans hP.mem hA, (hP.infinite hA).1⟩
  obtain ⟨σ, hσ, hn, hv⟩ : ∃ σ ∈ M.carrier, IsName (full S).P σ ∧ val G σ = U := hP.mem
  let C : ZFSet.{u} := {σ}
  have hC : C ∈ M.carrier := singleton_mem hσ
  have hσC : σ ∈ C := ZFSet.mem_singleton.mpr rfl
  have hsound {β Y : ZFSet.{u}} (hβ : β ∈ aleph2In M.carrier) (hY : Y ∈ powersetIn W ZFSet.omega)
      (h : FamilyTrace S G C σ Y β) : Y ∈ U ∧ Y ∈ (stage hG hβ).carrier := by
    have h' := familyTrace_sound hG hβ hC hσC hn h ((mem_powersetIn hωW).mp hY).2
    rwa [hv] at h'
  -- Reflect the existence of pseudointersections of sequences to an intermediate model.
  let T (f β : ZFSet.{u}) : Prop := (∀ n ∈ ZFSet.omega, ∃ A ∈ U, ∀ i ∈ ZFSet.omega,
      (i ∈ A ↔ ZFSet.pair n i ∈ f)) → ∃ Y ∈ powersetIn W ZFSet.omega,
    FamilyTrace S G C σ Y β ∧ ∀ n ∈ ZFSet.omega, ∃ m ∈ ZFSet.omega, ∀ i ∈ Y, m ∈ i →
      ZFSet.pair n i ∈ f
  have hUW := hP.mem
  have hT : Definable2 W T := by
    have h1 : DefinablePred W (fun ρ ↦ ∀ n ∈ ZFSet.omega, ∃ A ∈ U, ∀ i ∈ ZFSet.omega,
        (i ∈ A ↔ ZFSet.pair n i ∈ ρ 0)) :=
      DefinablePred.ball_const trans hωW (DefinablePred.bex_const trans hUW
        (DefinablePred.ball_const trans hωW ((PureDelta0.mem 0 1).toDefinablePred.iff
          (PureDelta0.pair_mem 2 0 3).toDefinablePred)))
    have h2 := (familyTrace_def hG hC).reindex (fun | 0 => 3 | 1 => 0 | _ => 2)
    have h2' : DefinablePred W (fun ρ ↦ FamilyTrace S G C σ (ρ 0) (ρ 2)) :=
      ((familyTrace_def hG hC).reindex (fun | 0 => 0 | 1 => 1 | _ => 3)).spec
        (ground_subset hG hσ)
    exact h1.imp (DefinablePred.bex_const trans (powersetIn_mem hωW) (h2'.and
      (DefinablePred.ball_const trans hωW (DefinablePred.bex_const trans hωW
        (PureDelta0.ball 2 ((PureDelta0.mem 1 0).imp
          (PureDelta0.pair_mem 2 0 4))).toDefinablePred))))
  obtain ⟨β, hβ, -, href⟩ := reflect hG hAll hCH (prod_mem omega_mem omega_mem)
    hasInjectionIn_omega_prod_omega hT (fun f hf ↦ by
      by_cases h : ∀ n ∈ ZFSet.omega, ∃ A ∈ U, ∀ i ∈ ZFSet.omega,
          (i ∈ A ↔ ZFSet.pair n i ∈ f)
      swap
      · exact ⟨_, aleph1In_mem_aleph2In, fun h' ↦ (h h').elim⟩
      have hfW := ((mem_powersetIn (prod_mem hωW hωW)).mp hf).1
      have hrow (n) (hn : n ∈ ZFSet.omega) : row f n ∈ U := by
        obtain ⟨A, hA, hAf⟩ := h n hn
        convert hA using 1
        ext i
        refine ZFSet.mem_sep.trans ⟨fun ⟨hi, h⟩ ↦ (hAf i hi).mpr h, fun hi ↦ ?_⟩
        exact ⟨(hP.infinite hA).1 hi, (hAf i ((hP.infinite hA).1 hi)).mp hi⟩
      let D := ZFSet.sep (fun A ↦ ∃ n ∈ ZFSet.omega, ∀ i ∈ ZFSet.omega,
        (i ∈ A ↔ ZFSet.pair n i ∈ f)) U
      have hD : D ∈ W := sep_mem_of_definable (by zfdef) hUW
      have hDrow {A : ZFSet.{u}} (hA : A ∈ D) : ∃ n ∈ ZFSet.omega, A = row f n := by
        obtain ⟨hAU, n, hn, hAf⟩ := ZFSet.mem_sep.mp hA
        refine ⟨n, hn, ZFSet.ext fun i ↦ ⟨fun hi ↦ ?_, fun hi ↦ ?_⟩⟩
        · have hiω := (hP.infinite hAU).1 hi
          exact ZFSet.mem_sep.mpr ⟨hiω, (hAf i hiω).mp hi⟩
        · obtain ⟨hiω, hi⟩ := ZFSet.mem_sep.mp hi
          exact (hAf i hiω).mpr hi
      have hrowD (n) (hn : n ∈ ZFSet.omega) : row f n ∈ D := ZFSet.mem_sep.mpr
        ⟨hrow n hn, n, hn, fun i hi ↦ ZFSet.mem_sep.trans (and_iff_right hi)⟩
      have hDc : IsCountableIn W D := by
        obtain ⟨g, hg, hgf, hgs⟩ := Singular.select_rel hD hωW
          (R := fun A n ↦ ∀ i ∈ ZFSet.omega, (i ∈ A ↔ ZFSet.pair n i ∈ f)) (by zfdef)
          fun A hA ↦ (ZFSet.mem_sep.mp hA).2
        refine ⟨g, hg, hgf, fun A hA B hB n hn hAn hBn ↦ ?_⟩
        have h1 := hgs _ _ hAn
        have h2 := hgs _ _ hBn
        ext i
        have hA' := (hP.infinite (ZFSet.sep_subset hA)).1
        have hB' := (hP.infinite (ZFSet.sep_subset hB)).1
        exact ⟨fun hi ↦ (h2 i (hA' hi)).mpr ((h1 i (hA' hi)).mp hi),
          fun hi ↦ (h1 i (hB' hi)).mpr ((h2 i (hB' hi)).mp hi)⟩
      obtain ⟨Y, hY, hYD⟩ := hP.pseudo hD ZFSet.sep_subset hDc
      obtain ⟨β, hβ, h⟩ := familyTrace_eventually hG hAll hCH hC hσC hn (hv.symm ▸ hY) (hUω hY)
      refine ⟨β, hβ, fun _ ↦ ⟨Y, hUω hY, h, fun n hn ↦ ?_⟩⟩
      obtain ⟨m, hm, hYm⟩ := hYD _ (hrowD n hn)
      exact ⟨m, hm, fun i hi hmi ↦ (ZFSet.mem_sep.mp (hYm i hi hmi)).2⟩)
    fun f _ β γ hs h hf ↦ by
      obtain ⟨Y, hY, hYt, h⟩ := h hf
      exact ⟨Y, hY, hYt.mono hs, h⟩
  let N := (stage hG hβ).carrier
  have : TransitiveModel N := (stage hG hβ).model
  have hNW : N ⊆ W := stage_subset hG hβ
  have hωN : ZFSet.omega.{u} ∈ N := omega_mem
  have hNCH : CHIn N := ProperIteration.csIter_ch S hCH hAll hβ (stageGeneric hG hβ)
  -- The trace of the P-point.
  let u := ZFSet.sep (fun a ↦ ∃ Y ∈ powersetIn N ZFSet.omega, FamilyTrace S G C σ Y β ∧
    AlmostSubset Y a) (powersetIn N ZFSet.omega)
  have hu : u ∈ N := by
    have h : Definable1 N (fun a ↦ ∃ Y ∈ powersetIn N ZFSet.omega,
        FamilyTrace S G C σ Y β ∧ AlmostSubset Y a) :=
      DefinablePred.bex_const trans (powersetIn_mem hωN)
        (((familyTrace_early_def hG hβ hC hσC).reindex (fun _ ↦ 0)).and
          (definable2_almostSubset.reindex (fun | 0 => 0 | _ => 1)))
    exact sep_mem_of_definable h (powersetIn_mem hωN)
  have hNP {a : ZFSet.{u}} (ha : a ∈ powersetIn N ZFSet.omega) :
      a ∈ powersetIn W ZFSet.omega :=
    have h := (mem_powersetIn hωN).mp ha
    (mem_powersetIn hωW).mpr ⟨hNW h.1, h.2⟩
  have huU {a : ZFSet.{u}} (ha : a ∈ u) : a ∈ U := by
    obtain ⟨haP, Y, hY, hYt, hYa⟩ := ZFSet.mem_sep.mp ha
    have ha' := (mem_powersetIn hωW).mp (hNP haP)
    exact hP.mono_almost (hsound hβ (hNP hY) hYt).1 ha'.1 ha'.2 hYa
  -- Sequences of the intermediate model have pseudointersections in the trace.
  have hseq (f) (hf : f ∈ powersetIn N (ZFSet.prod ZFSet.omega ZFSet.omega))
      (h : ∀ n ∈ ZFSet.omega, row f n ∈ U) :
      ∃ Y ∈ u, ∀ n ∈ ZFSet.omega, AlmostSubset Y (row f n) := by
    obtain ⟨Y, hY, hYt, hYf⟩ := href f hf fun n hn ↦
      ⟨_, h n hn, fun i hi ↦ ZFSet.mem_sep.trans (and_iff_right hi)⟩
    have hYω := ((mem_powersetIn hωW).mp hY).2
    have hYN := (mem_powersetIn hωN).mpr ⟨(hsound hβ hY hYt).2, hYω⟩
    refine ⟨Y, ZFSet.mem_sep.mpr ⟨hYN, Y, hYN, hYt, .of_subset fun _ h ↦ h⟩, fun n hn ↦ ?_⟩
    obtain ⟨m, hm, h⟩ := hYf n hn
    exact ⟨m, hm, fun i hi hmi ↦ ZFSet.mem_sep.mpr ⟨hYω hi, h i hi hmi⟩⟩
  have hUu {a : ZFSet.{u}} (ha : a ∈ U) (haN : a ∈ powersetIn N ZFSet.omega) : a ∈ u := by
    have haω := ((mem_powersetIn hωN).mp haN)
    have hr (n) (hn : n ∈ ZFSet.omega) : row (ZFSet.prod ZFSet.omega a) n = a := by
      ext i
      refine ZFSet.mem_sep.trans ⟨fun h ↦ (ZFSet.pair_mem_prod.mp h.2).2, fun hi ↦
        ⟨haω.2 hi, ZFSet.pair_mem_prod.mpr ⟨hn, hi⟩⟩⟩
    obtain ⟨Y, hY, h⟩ := hseq (ZFSet.prod ZFSet.omega a) ((mem_powersetIn
      (prod_mem hωN hωN)).mpr ⟨prod_mem hωN haω.1, fun z hz ↦ by
        obtain ⟨n, hn, i, hi, rfl⟩ := ZFSet.mem_prod.mp hz
        exact ZFSet.pair_mem_prod.mpr ⟨hn, haω.2 hi⟩⟩) fun n hn ↦ (hr n hn).symm ▸ ha
    obtain ⟨-, Z, hZ, hZt, hZY⟩ := ZFSet.mem_sep.mp hY
    have h0 := h _ ZFSet.omega_zero
    rw [hr _ ZFSet.omega_zero] at h0
    exact ZFSet.mem_sep.mpr ⟨haN, Z, hZ, hZt, hZY.trans h0 ((mem_powersetIn hωN).mp hZ).2⟩
  have hdich {a : ZFSet.{u}} (ha : a ∈ powersetIn N ZFSet.omega) :
      a ∈ u ∨ ZFSet.omega \ a ∈ u := by
    have ha' := (mem_powersetIn hωN).mp ha
    exact (hP.dichotomy (hNW ha'.1) ha'.2).imp (fun h ↦ hUu h ha) fun h ↦
      hUu h ((mem_powersetIn hωN).mpr ⟨sdiff_mem hωN ha'.1, fun _ h ↦ (ZFSet.mem_sdiff.mp h).1⟩)
  have hωu : ZFSet.omega ∈ u := by
    refine (hdich ((mem_powersetIn hωN).mpr ⟨hωN, fun _ h ↦ h⟩)).resolve_right fun h ↦ ?_
    obtain ⟨n, hn, -⟩ := (hP.infinite (huU h)).2 _ ZFSet.omega_zero
    exact (ZFSet.mem_sdiff.mp hn).2 (ZFSet.mem_sdiff.mp hn).1
  obtain ⟨f, hf, hff, htow, hfr⟩ := exists_tower hNCH hu hωu (fun A hA ↦ hP.infinite (huU hA))
    (fun A hA ↦ hdich hA) fun D hD hDu hDc ↦ by
      by_cases hne : ∃ a, a ∈ D
      swap
      · exact ⟨_, hωu, fun a ha ↦ (hne ⟨a, ha⟩).elim⟩
      obtain ⟨a, ha⟩ := hne
      obtain ⟨g, hg, hgf, hgs⟩ := hasSurjectionIn_of_hasInjectionIn hD hωN ha hDc
      have hgi := isFunction_of_isFunc hgf
      let f := ZFSet.pairSep (fun n i ↦ ∃ a ∈ D, ZFSet.pair n a ∈ g ∧ i ∈ a) ZFSet.omega
        ZFSet.omega
      have hrow (n) (hn : n ∈ ZFSet.omega) : row f n = apply g n := by
        have hp := pair_apply_mem hgi ((dom_eq_of_isFunc hgf).symm ▸ hn)
        have hgD := apply_mem_codomain hgf hn
        ext i
        refine ZFSet.mem_sep.trans ⟨fun ⟨_, h⟩ ↦ ?_, fun hi ↦ ?_⟩
        · obtain ⟨-, -, a, -, hna, hi⟩ := Filling.pair_mem_pairSep.mp h
          rwa [apply_eq_of_mem hgi hna]
        · have hiω := (hP.infinite (huU (hDu hgD))).1 hi
          exact ⟨hiω, Filling.pair_mem_pairSep.mpr ⟨hn, hiω, _, hgD, hp, hi⟩⟩
      obtain ⟨Y, hY, h⟩ := hseq f ((mem_powersetIn (prod_mem hωN hωN)).mpr
        ⟨pairSep_mem (by zfdef) hωN hωN, fun z hz ↦ by
          obtain ⟨n, hn, i, hi, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
          exact ZFSet.pair_mem_prod.mpr ⟨hn, hi⟩⟩) fun n hn ↦
            hrow n hn ▸ huU (hDu (apply_mem_codomain hgf hn))
      refine ⟨Y, hY, fun a ha ↦ ?_⟩
      obtain ⟨n, hn, hna⟩ := hgs a ha
      exact apply_eq_of_mem hgi hna ▸ hrow n hn ▸ h n hn
  -- A strong P-point contains a pseudointersection of the tower.
  have h1 {β : ZFSet.{u}} (hβ : β ∈ insert (aleph2In M.carrier) (aleph2In M.carrier)) {K}
      (hK : IsGeneric (csIterPoset M S hβ) K) :=
    proper_preserves_aleph1 M _ (hAll.isProper_stage hβ) hK
  have h1W : aleph1In W = aleph1In N :=
    (h1 (ZFSet.mem_insert _ _) hG).trans
      (h1 (ZFSet.mem_insert_of_mem _ hβ) (stageGeneric hG hβ)).symm
  have hfW := hNW hf
  obtain ⟨Y, hY, hYf⟩ := hU.2 (ran f) (ran_mem hfW) (fun a ha ↦ by
    obtain ⟨ξ, hξ⟩ := mem_ran.mp ha
    exact huU (ZFSet.pair_mem_prod.mp (hff.1 hξ)).2) (by
      rw [h1W]
      exact hasInjectionIn_ran_of_func (hNW aleph1In_mem) hfW hff)
  obtain ⟨ξ, x, hx, hYx⟩ := hfree β hβ f hf htow hfr Y (trans hUW hY) (hP.infinite hY)
  exact hYx (hYf x (mem_ran.mpr ⟨ξ, hx⟩))

/-- **The Mathias model has no strong P-point.** -/
theorem Mathias.noStrongPPointIn (hG : IsGeneric (mathiasIterPoset M) G) (hCH : CHIn M.carrier) :
    NoStrongPPointIn (M.extend _ hG).carrier :=
  noStrongPPointIn_of_freeIn (S := mathiasIterSpec M) hG ProperIteration.allPic_mathias hCH
    fun _ hα _ hT h hf ↦ freeIn_mathiasIter hG hα hT h hf

end TopologyByExample.Forcing
