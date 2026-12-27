/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.FanExtension
public import Mathlib.Data.Set.Finite.Range

/-!
# The reflection theorem for Cohen extensions

If `κ` carries a normal fine ultrafilter on the small subsets of `λ`, then after adding `λ` Cohen
reals a system of `n`-tuples indexed by `λ` can be separated by a set with finite sections
as soon as all its subsystems of size at most `κ` can.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.OpenProblems.Resolved.FanReflection

open Forcing Forcing.TransitiveModel Forcing.CohenSymmetry
open TopologyByExample.Forcing (isOrdinal_omega)

/-- The finite subsets of a set in the model. -/
def finSets (M : Set ZFSet.{u}) [TransitiveModel M] (lam : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (IsFiniteIn M) (powersetIn M lam)

section FinSets

variable {M : Set ZFSet.{u}} [TransitiveModel M] {lam v : ZFSet.{u}}

theorem finSets_mem (hl : lam ∈ M) : finSets M lam ∈ M :=
  sep_mem_of_definable definable1_isFiniteIn (powersetIn_mem hl)

theorem mem_finSets (hl : lam ∈ M) : v ∈ finSets M lam ↔ v ∈ M ∧ v ⊆ lam ∧ IsFiniteIn M v := by
  rw [finSets, ZFSet.mem_sep, mem_powersetIn hl, and_assoc]

end FinSets

/-- The condition `q` decides, by a recorded condition, that `d` belongs to a set. -/
def Hits (P H q d : ZFSet.{u}) : Prop := ∃ a ∈ P, ZFSet.pair d a ∈ H ∧ a ⊆ q

theorem hits_def {M : Set ZFSet.{u}} [TransitiveModel M] {P H : ZFSet.{u}} (hP : P ∈ M)
    (hH : H ∈ M) : Definable2 M (Hits P H) :=
  DefinablePred.bex_const trans hP
    ((Delta0Pred.pair_mem_const trans nonempty hH 2 0).toDefinable.and
      (Delta0Pred.subset trans nonempty 0 1).toDefinable)

private theorem hits_triple_def {M : Set ZFSet.{u}} [TransitiveModel M] {P H : ZFSet.{u}}
    (hP : P ∈ M) (hH : H ∈ M) : DefinablePred M (fun ρ ↦
      Hits P H (ρ 0) (ZFSet.pair (ZFSet.pair (ρ 1) (ρ 2)) (ρ 3))) := by
  refine (DefinablePred.ex ((assign_def 0 2 3 4).and
    ((hits_def hP hH).reindex (fun | 0 => 1 | _ => 0)))).of_iff fun ρ hρ ↦ ?_
  constructor
  · rintro ⟨d, _, hd, h⟩
    change d = ZFSet.pair (ZFSet.pair (ρ 1) (ρ 2)) (ρ 3) at hd
    subst hd
    exact h
  · exact fun h ↦ ⟨_, pair_mem (pair_mem (hρ 1) (hρ 2)) (hρ 3), rfl, h⟩

private theorem hits_quadruple_def {M : Set ZFSet.{u}} [TransitiveModel M] {P H : ZFSet.{u}}
    (hP : P ∈ M) (hH : H ∈ M) : DefinablePred M (fun ρ ↦
      Hits P H (ρ 0) (ZFSet.pair (ZFSet.pair (ρ 1) (ρ 2)) (ZFSet.pair (ρ 3) (ρ 4)))) := by
  refine (DefinablePred.ex (DefinablePred.ex
    ((Delta0Pred.isPair trans nonempty 5 6 1).toDefinable.and ((assign_def 0 3 4 1).and
      ((hits_def hP hH).reindex (fun | 0 => 2 | _ => 0)))))).of_iff fun ρ hρ ↦ ?_
  constructor
  · rintro ⟨e, _, d, _, he, hd, h⟩
    change e = ZFSet.pair (ρ 3) (ρ 4) at he
    change d = ZFSet.pair (ZFSet.pair (ρ 1) (ρ 2)) e at hd
    subst he
    subst hd
    exact h
  · intro h
    have he := pair_mem (hρ 3) (hρ 4)
    exact ⟨_, he, _, pair_mem (pair_mem (hρ 1) (hρ 2)) he, rfl, rfl, h⟩

/-- The reflection of separation in the extension by `λ` Cohen reals. -/
theorem reflectIn_extension (M : CTM.{u}) {κ lam U : ZFSet.{u}} (h : Setting M.carrier κ lam U)
    (hκ : κ.IsOrdinal) {G : Set ZFSet.{u}}
    (hG : IsGeneric (cohenPoset M.carrier lam h.lambda) G) :
    ReflectIn (M.extend (cohenPoset M.carrier lam h.lambda) hG).carrier κ lam := by
  intro n hnω T hT hTf hsmall
  let P := cohenPoset M.carrier lam h.lambda
  let E := (M.extend P hG).carrier
  let I := pKappaLambdaIn M.carrier κ lam
  let W := finSets M.carrier lam
  have hl : lam ∈ M.carrier := h.lambda
  have hw : ZFSet.omega.{u} ∈ M.carrier := omega_mem
  have hsub : M.carrier ⊆ E := subset_genericExtension P hG.one_mem
  have ht := trans (M := M.carrier)
  have hn := nonempty (M := M.carrier)
  have htE := trans (M := E)
  have hnE := nonempty (M := E)
  have hnM : n ∈ M.carrier := ht hw hnω
  have hI : I ∈ M.carrier := h.small_mem
  have hW : W ∈ M.carrier := finSets_mem hl
  have hPM : P.P ∈ M.carrier := P.P_mem
  have hle {p q : ZFSet.{u}} : P.Le p q ↔ p ∈ P.P ∧ q ∈ P.P ∧ q ⊆ p := cohenPoset_le_iff hl
  have hup {a q : ZFSet.{u}} (hq : q ∈ G) (ha : a ∈ P.P) (hs : a ⊆ q) : a ∈ G :=
    hG.upward hq ha (hle.mpr ⟨hG.subset hq, ha, hs⟩)
  -- finite sections for all the ground model small sets at once
  obtain ⟨Φ, hΦ, hΦf, hΦs⟩ := exists_sections (hsub hI) (hsub hl) hT (hsub hnM) (hsub hW)
    (fun F hF hf ↦ by
      obtain ⟨v, hv, hvf, hvF⟩ :=
        exists_isFiniteIn_of_finite (M := M.carrier) (K := {x | x ∈ F ∧ x ∈ lam})
        ((IsFiniteIn.finite hf).subset fun x hx ↦ hx.1) fun x hx ↦ ht hl hx.2
      exact ⟨v, (mem_finSets hl).mpr ⟨hv, fun x hx ↦ ((hvF x).mp hx).2, hvf⟩,
        fun x hx hxF ↦ (hvF x).mpr ⟨hxF, hx⟩⟩)
    (fun S hS ↦ by
      obtain ⟨hSM, hSl, γ, hγ, f, hf, hfi⟩ := (mem_pKappaLambdaIn hl).mp hS
      have hγM := ht h.kappa hγ
      exact hsmall S (hsub hSM) hSl (hasInjectionIn_trans (hsub hSM) (hsub hγM) (hsub h.kappa)
        ⟨f, hsub hf, hfi⟩ (hasInjectionIn_of_subset (hsub hγM) (hκ.isTransitive _ hγ))))
  -- names for the sections and for the system
  obtain ⟨H, hH, hHP, hHs⟩ := exists_hits hG (prod_mem (prod_mem hI hl) hW) hΦ
  obtain ⟨K, hK, hKP, hKs⟩ := exists_hits hG (prod_mem (prod_mem hl hw) (prod_mem hl hl)) hT
  let D (q S y v : ZFSet.{u}) : Prop := Hits P.P H q (ZFSet.pair (ZFSet.pair S y) v)
  let C (q i k x y : ZFSet.{u}) : Prop :=
    Hits P.P K q (ZFSet.pair (ZFSet.pair i k) (ZFSet.pair x y))
  have dD : DefinablePred M.carrier (fun ρ ↦ D (ρ 0) (ρ 1) (ρ 2) (ρ 3)) :=
    hits_triple_def hPM hH
  have dC : DefinablePred M.carrier (fun ρ ↦ C (ρ 0) (ρ 1) (ρ 2) (ρ 3) (ρ 4)) :=
    hits_quadruple_def hPM hK
  -- a condition below which the sections are decided and do their job
  let Bad₁ (q : ZFSet.{u}) : Prop := ∃ S ∈ I, ∃ y ∈ lam, ∀ q' ∈ P.P, q ⊆ q' →
    ∀ v ∈ W, ¬D q' S y v
  let Bad₂ (q : ZFSet.{u}) : Prop := ∃ S ∈ I, ∃ i ∈ S, ∀ k ∈ n, ∃ x ∈ lam, ∃ y ∈ lam, ∃ v ∈ W,
    C q i k x y ∧ D q S y v ∧ x ∉ v
  have d₁ : Definable1 M.carrier Bad₁ := DefinablePred.bex_const ht hI
    (DefinablePred.bex_const ht hl (DefinablePred.ball_const ht hPM
      ((Delta0Pred.subset ht hn 3 0).toDefinable.imp (DefinablePred.ball_const ht hW
        (dD.reindex (fun | 0 => 1 | 1 => 3 | 2 => 2 | _ => 0)).not))))
  have d₂ : Definable1 M.carrier Bad₂ := DefinablePred.bex_const ht hI
    (DefinablePred.bex ht 0 (DefinablePred.ball_const ht hnM (DefinablePred.bex_const ht hl
      (DefinablePred.bex_const ht hl (DefinablePred.bex_const ht hW
        ((dC.reindex (fun | 0 => 6 | 1 => 4 | 2 => 3 | 3 => 2 | _ => 1)).and
          ((dD.reindex (fun | 0 => 6 | 1 => 5 | 2 => 1 | _ => 0)).and
            (DefinablePred.mem hn 2 0).not)))))))
  have hD_true {q S y v : ZFSet.{u}} (hq : q ∈ G) (hS : S ∈ I) (hy : y ∈ lam) (hv : v ∈ W)
      (hd : D q S y v) : v = apply Φ (ZFSet.pair S y) := by
    obtain ⟨a, ha, haH, haq⟩ := hd
    exact (apply_eq_of_mem (isFunction_of_isFunc hΦf) ((hHs _ (ZFSet.pair_mem_prod.mpr
      ⟨ZFSet.pair_mem_prod.mpr ⟨hS, hy⟩, hv⟩)).mpr ⟨a, hup hq ha haq, haH⟩)).symm
  obtain ⟨p₀, hp₀, havoid⟩ := exists_avoiding hG (Q := fun q ↦ Bad₁ q ∨ Bad₂ q) (d₁.or d₂) (by
    rintro q hq (⟨S, hS, y, hy, hb⟩ | ⟨S, hS, i, hi, hb⟩)
    · have hSy := ZFSet.pair_mem_prod.mpr ⟨hS, hy⟩
      have hv := apply_mem_codomain hΦf hSy
      obtain ⟨a, haG, haH⟩ := (hHs _ (ZFSet.pair_mem_prod.mpr ⟨hSy, hv⟩)).mp (graph hΦf hSy)
      obtain ⟨r, hr, hrq, hra⟩ := hG.directed hq haG
      exact hb r (hG.subset hr) (hle.mp hrq).2.2 _ hv ⟨a, hG.subset haG, haH, (hle.mp hra).2.2⟩
    · obtain ⟨k, hk, x, hx, y, hy, hxy, hxv⟩ := hΦs S hS i hi
      obtain ⟨x', hx', y', hy', v, hv, ⟨a, ha, haK, haq⟩, hd, hxn⟩ := hb k hk
      have hil := ((mem_pKappaLambdaIn hl).mp hS).2.1 hi
      have hkω := isOrdinal_omega.isTransitive _ hnω hk
      have hT' := (hKs _ (ZFSet.pair_mem_prod.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hil, hkω⟩,
        ZFSet.pair_mem_prod.mpr ⟨hx', hy'⟩⟩)).mpr ⟨a, hup hq ha haq, haK⟩
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp ((isFunction_of_isFunc hTf).2 _ _ _ hxy hT')
      exact hxn (hD_true hq hS hy' hv hd ▸ hxv))
  have hp₀P : p₀ ∈ P.P := hG.subset hp₀
  have hno {q : ZFSet.{u}} (hq : q ∈ P.P) (hs : p₀ ⊆ q) : ¬Bad₁ q ∧ ¬Bad₂ q :=
    not_or.mp (havoid q hq (hle.mpr ⟨hq, hp₀P, hs⟩))
  have hDec : Deciding M.carrier hl D I p₀ := by
    refine ⟨dD, ?_, fun S hS y hy q hq hs ↦ ?_⟩
    · rintro q q' S y v ⟨a, ha, haH, haq⟩ hqq
      exact ⟨a, ha, haH, fun _ hz ↦ hqq (haq hz)⟩
    · by_contra hc
      push Not at hc
      refine (hno hq hs).1 ⟨S, hS, y, hy, fun q' hq' hqq v hv hd ↦ ?_⟩
      obtain ⟨hvM, hvl, hvf⟩ := (mem_finSets hl).mp hv
      exact hc q' hq' hqq v hvM hvf hvl hd
  -- stable conditions in the generic filter
  obtain ⟨N, rfl⟩ := mem_omega_iff.mp hnω
  have hst := stable_def h dD N
  let Q₀ (d : ZFSet.{u}) : Prop := ∃ y ∈ lam, ∃ r ∈ P.P, ∃ v ∈ W,
    d = ZFSet.pair (ZFSet.pair y r) v ∧ Stable M.carrier κ U hl D N y r v
  have hQ₀ : Definable1 M.carrier Q₀ := DefinablePred.bex_const ht hl
    (DefinablePred.bex_const ht hPM (DefinablePred.bex_const ht hW ((assign_def 3 2 1 0).and
      (hst.reindex (fun | 0 => 2 | 1 => 1 | _ => 0)))))
  let St := ZFSet.sep Q₀ (ZFSet.prod (ZFSet.prod lam P.P) W)
  have hSt : St ∈ M.carrier := sep_mem_of_definable hQ₀ (prod_mem (prod_mem hl hPM) hW)
  have hSt' {y r v : ZFSet.{u}} : ZFSet.pair (ZFSet.pair y r) v ∈ St ↔
      (y ∈ lam ∧ r ∈ P.P ∧ v ∈ W) ∧ Stable M.carrier κ U hl D N y r v := by
    rw [ZFSet.mem_sep, ZFSet.pair_mem_prod, ZFSet.pair_mem_prod, and_assoc (a := y ∈ lam)]
    refine and_congr_right fun hm ↦ ⟨?_, fun hs ↦ ⟨y, hm.1, r, hm.2.1, v, hm.2.2, rfl, hs⟩⟩
    rintro ⟨y', _, r', _, v', _, he, hs⟩
    obtain ⟨he', rfl⟩ := ZFSet.pair_inj.mp he
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he'
    exact hs
  have hg : genericSet P G ∈ E := genericSet_mem_genericExtension P hG.toIsFilter
  let R (y c : ZFSet.{u}) : Prop := ∃ r ∈ genericSet P G, ∃ v ∈ W, c = ZFSet.pair r v ∧
    ∃ d ∈ St, d = ZFSet.pair (ZFSet.pair y r) v
  have hR : Definable2 E R := DefinablePred.bex_const htE hg (DefinablePred.bex_const htE
    (hsub hW) ((Delta0Pred.isPair htE hnE 1 0 3).toDefinable.and
      (DefinablePred.bex_const htE (hsub hSt) (assign_def 0 3 2 1))))
  obtain ⟨Ψ, hΨ, hΨf, hΨs⟩ := exists_selector_of_definable (hsub hl)
    (hsub (prod_mem hPM hW)) hR (by
    intro y hy
    have hyM := ht hl hy
    obtain ⟨r, hr, ⟨v, hv, hs⟩, _⟩ := hG.meets_definable_denseBelow hp₀
      (Q := fun r ↦ ∃ v ∈ W, Stable M.carrier κ U hl D N y r v)
      (DefinablePred.bex_const ht hW
        ((hst.reindex (fun | 0 => 0 | 1 => 2 | _ => 1)).spec hyM)) (by
      intro q hq hqp
      obtain ⟨r, hr, hqr, v, hv, hvf, hvl, hs⟩ := exists_stable h hDec N hy hq (hle.mp hqp).2.2
      exact ⟨r, hr, hle.mpr ⟨hr, hq, hqr⟩, v, (mem_finSets hl).mpr ⟨hv, hvl, hvf⟩, hs⟩)
    exact ⟨_, ZFSet.pair_mem_prod.mpr ⟨hG.subset hr, hv⟩, r, (mem_genericSet hG.subset).mpr hr,
      v, hv, rfl, _, hSt'.mpr ⟨⟨hy, hG.subset hr, hv⟩, hs⟩, rfl⟩)
  -- the separating set
  let Q (x y : ZFSet.{u}) : Prop := ∃ r ∈ P.P, ∃ v ∈ W, ∃ c ∈ E, c = ZFSet.pair r v ∧
    ZFSet.pair y c ∈ Ψ ∧ x ∈ v
  have hQ : Definable2 E Q := DefinablePred.bex_const htE (hsub hPM) (DefinablePred.bex_const htE
    (hsub hW) (DefinablePred.ex ((Delta0Pred.isPair htE hnE 2 1 0).toDefinable.and
      ((Delta0Pred.pair_mem_const htE hnE hΨ 4 0).toDefinable.and (DefinablePred.mem hnE 3 1)))))
  have hval : ∀ y ∈ lam, ∃ r v, r ∈ G ∧ v ∈ W ∧ Stable M.carrier κ U hl D N y r v ∧
      ∀ x ∈ lam, (ZFSet.pair x y ∈ ZFSet.pairSep Q lam lam ↔ x ∈ v) := by
    intro y hy
    obtain ⟨r, hr, v, hv, hc, d, hd, rfl⟩ := hΨs y hy
    have hrG := (mem_genericSet hG.subset).mp hr
    refine ⟨r, v, hrG, hv, (hSt'.mp hd).2, fun x hx ↦ ⟨fun hz ↦ ?_, fun hxv ↦ ?_⟩⟩
    · obtain ⟨x', _, y', _, hp, r', _, v', _, c, _, rfl, hcΨ, hxv⟩ := ZFSet.mem_pairSep.mp hz
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
      have := apply_eq_of_mem (isFunction_of_isFunc hΨf) hcΨ
      exact (ZFSet.pair_inj.mp (hc.symm.trans this)).2 ▸ hxv
    · have hcE := apply_mem hΨ (htE (hsub hl) hy)
      exact ZFSet.mem_pairSep.mpr ⟨x, hx, y, hy, rfl, r, hG.subset hrG, v, hv, _, hcE, hc,
        graph hΨf hy, hxv⟩
  refine ⟨_, pairSep_mem hQ (hsub hl) (hsub hl), fun y hy ↦ ?_, fun i hi ↦ ?_⟩
  · obtain ⟨_, v, _, hv, _, hz⟩ := hval y hy
    have hvE := hsub (ht hW hv)
    exact ⟨v, hvE, isFiniteIn_of_finite hvE (IsFiniteIn.finite ((mem_finSets hl).mp hv).2.2),
      fun x hx ↦ (hz x hx).mp⟩
  -- the points assigned to `i` and conditions deciding them
  have hpt : ∀ j : Fin N, ∃ x ∈ lam, ∃ y ∈ lam, ∃ a ∈ G,
      ZFSet.pair (ZFSet.pair i (zfNat j)) (ZFSet.pair x y) ∈ T ∧
        ZFSet.pair (ZFSet.pair (ZFSet.pair i (zfNat j)) (ZFSet.pair x y)) a ∈ K := by
    intro j
    have hij : ZFSet.pair i (zfNat j) ∈ ZFSet.prod lam ZFSet.omega :=
      ZFSet.pair_mem_prod.mpr ⟨hi, zfNat_mem_omega j⟩
    have hv := apply_mem_codomain hTf hij
    have hgr := graph hTf hij
    obtain ⟨x, hx, y, hy, he⟩ := ZFSet.mem_prod.mp hv
    rw [he] at hgr
    obtain ⟨a, ha, haK⟩ := (hKs _ (ZFSet.pair_mem_prod.mpr ⟨hij, ZFSet.pair_mem_prod.mpr
      ⟨hx, hy⟩⟩)).mp hgr
    exact ⟨x, hx, y, hy, a, ha, hgr, haK⟩
  choose x hx y hy a ha hxT haK using hpt
  choose r v hr hv hs hz using fun j ↦ hval (y j) (hy j)
  obtain ⟨g, hgG, hgs⟩ := exists_lower hG (s := insert p₀ (Set.range a ∪ Set.range r))
    (((Set.finite_range a).union (Set.finite_range r)).insert p₀) (by
      rintro q (rfl | ⟨j, rfl⟩ | ⟨j, rfl⟩)
      · exact hp₀
      · exact ha j
      · exact hr j)
  have hgs' {q : ZFSet.{u}} (hq : q ∈ insert p₀ (Set.range a ∪ Set.range r)) : q ⊆ g :=
    (hle.mp (hgs q hq)).2.2
  obtain ⟨X, _, hXf, hX⟩ := exists_isFiniteIn_of_finite (M := M.carrier)
    ((Set.finite_range x).insert i) (by
    rintro q (rfl | ⟨j, rfl⟩)
    · exact ht hl hi
    · exact ht hl (hx j))
  obtain ⟨S, hS, hXS, q, hq, hgq, hdec⟩ := stable_common h (X := X) hs (hG.subset hgG)
    (fun j ↦ hgs' (.inr (.inr ⟨j, rfl⟩))) (fun q hq ↦ by
      rcases (hX q).mp hq with rfl | ⟨j, rfl⟩
      · exact hi
      · exact hx j) (IsFiniteIn.finite hXf)
  have hpq : p₀ ⊆ q := fun _ hz ↦ hgq (hgs' (Set.mem_insert _ _) hz)
  have hnb := (hno hq hpq).2
  have hiS : i ∈ S := hXS ((hX i).mpr (Set.mem_insert _ _))
  have : ∃ j : Fin N, x j ∈ v j := by
    by_contra hc
    push Not at hc
    refine hnb ⟨S, hS, i, hiS, fun k hk ↦ ?_⟩
    obtain ⟨j, rfl⟩ := mem_omega_iff.mp (isOrdinal_omega.isTransitive _ hnω hk)
    have hj : j < N := zfNat_mem_iff.mp hk
    obtain ⟨v', hv', hvf, hvl, hvS, hd⟩ := hdec ⟨j, hj⟩
    refine ⟨x ⟨j, hj⟩, hx _, y ⟨j, hj⟩, hy _, v', (mem_finSets hl).mpr ⟨hv', hvl, hvf⟩,
      ⟨a ⟨j, hj⟩, hG.subset (ha _), haK ⟨j, hj⟩, fun _ hz ↦
        hgq (hgs' (.inr (.inl ⟨⟨j, hj⟩, rfl⟩)) hz)⟩, hd, fun hxv ↦ hc ⟨j, hj⟩ ?_⟩
    exact hvS _ (hXS ((hX _).mpr (.inr ⟨_, rfl⟩))) hxv
  obtain ⟨j, hj⟩ := this
  exact ⟨zfNat j, zfNat_mem_iff.mpr j.isLt, x j, hx j, y j, hy j, hxT j,
    (hz j (x j) (hx j)).mpr hj⟩

end TopologyByExample.OpenProblems.Resolved.FanReflection
