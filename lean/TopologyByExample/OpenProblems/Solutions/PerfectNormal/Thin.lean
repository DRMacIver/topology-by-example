/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.PerfectNormal.Sentences
import Mathlib.Data.Set.Finite.Lattice
import TopologyByExample.Forcing.Examples.NSVGammaNModel
import TopologyByExample.Forcing.Iteration.FiniteSupport

/-!
# Thin sets in internally perfectly normal countably compact spaces

A countable open cover can detect an infinite set that is locally finite on a closed
subspace. Perfect normality then gives the corresponding countability result on open
subspaces.

This file was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

@[expose] public noncomputable section

namespace TopologyByExample.OpenProblems.Solutions.PerfectNormal

open TopologyByExample.Forcing

variable {M : Set ZFSet.{0}} [TransitiveModel M]

omit [TransitiveModel M] in
private theorem finite_members {F : ZFSet.{0}} (hF : IsFiniteIn M F) :
    Set.Finite {x : ZFSet.{0} | x ∈ F} := by
  obtain ⟨n, f, _, hf, hs⟩ := hF
  apply (Set.finite_range (fun i : Fin n ↦ apply f (zfNat i.val))).subset
  intro x hx
  obtain ⟨j, hj, hjx⟩ := hs.2 x hx
  obtain ⟨m, rfl⟩ := mem_omega_iff.mp
    (isOrdinal_omega.isTransitive _ (zfNat_mem_omega n) hj)
  exact ⟨⟨m, zfNat_mem_iff.mp hj⟩, apply_eq_of_mem (isFunction_of_isFunc hf.1) hjx⟩

private theorem countable_image {D : ZFSet.{0}} (hd : D ∈ M) (hc : IsCountableIn M D)
    {F : ZFSet.{0} → ZFSet.{0}} (hm : ∀ x ∈ D, F x ∈ M)
    (hdef : Definable2 M (fun x y ↦ y = F x)) :
    ∃ R ∈ M, IsCountableIn M R ∧ ∀ y, y ∈ R ↔ ∃ x ∈ D, y = F x := by
  obtain ⟨f, hf, hfun, hdom, happ⟩ := mkFuncIn_mem hd hm hdef
  refine ⟨ran f, ran_mem hf, ?_, ?_⟩
  · apply isCountableIn_of_hasSurjectionIn (ran_mem hf) hd _ hc
    refine ⟨f, hf, hdom ▸ hfun.isFunc_dom_ran, ?_⟩
    intro y hy
    obtain ⟨x, hxy⟩ := mem_ran.mp hy
    exact ⟨x, hdom ▸ mem_dom.mpr ⟨y, hxy⟩, hxy⟩
  · intro y
    rw [mem_ran]
    constructor
    · rintro ⟨x, hxy⟩
      have hx : x ∈ D := hdom ▸ mem_dom.mpr ⟨y, hxy⟩
      exact ⟨x, hx, (apply_eq_of_mem hfun hxy).symm.trans (happ x hx)⟩
    · rintro ⟨x, hx, rfl⟩
      exact ⟨x, happ x hx ▸ pair_apply_mem hfun (hdom.symm ▸ hx)⟩

private theorem omega_injects_of_not_finite {P : ZFSet.{0}} (hp : P ∈ M)
    (hn : ¬ IsFiniteIn M P) : HasInjectionIn M ZFSet.omega P := by
  obtain ⟨θ, hθ, hOrd, hb⟩ := exists_hasBijectionIn_ordinal hp
  have hs : ZFSet.omega ⊆ θ := by
    rcases ZFSet.IsOrdinal.mem_trichotomous hOrd isOrdinal_omega with h | h | h
    · obtain ⟨n, rfl⟩ := mem_omega_iff.mp h
      exact (hn ⟨n, hb⟩).elim
    · exact h.symm ▸ fun _ hx ↦ hx
    · exact hOrd.isTransitive _ h
  exact hasInjectionIn_trans TransitiveModel.omega_mem hθ hp
    (hasInjectionIn_of_subset TransitiveModel.omega_mem hs)
    ⟨hb.choose, hb.choose_spec.1, hb.choose_spec.2.1⟩

private def boundedTrace (E U n : ZFSet.{0}) : Prop :=
  ∀ x ∈ U, ∀ i ∈ ZFSet.omega, ZFSet.pair i x ∈ E → i ∈ n

private def boundedTraceUnion (E A n : ZFSet.{0}) : ZFSet.{0} :=
  ZFSet.sUnion (ZFSet.sep (fun U ↦ boundedTrace E U n) A)

private theorem mem_boundedTraceUnion {E A n x : ZFSet.{0}} :
    x ∈ boundedTraceUnion E A n ↔ ∃ U ∈ A, x ∈ U ∧ boundedTrace E U n := by
  simp only [boundedTraceUnion, ZFSet.mem_sUnion, ZFSet.mem_sep]
  constructor
  · rintro ⟨U, ⟨hu, hn⟩, hx⟩
    exact ⟨U, hu, hx, hn⟩
  · rintro ⟨U, hu, hx, hn⟩
    exact ⟨U, ⟨hu, hn⟩, hx⟩

private theorem definable_boundedTrace {E : ZFSet.{0}} (he : E ∈ M) (u n : ℕ) :
    Delta0Pred M (fun ρ ↦ boundedTrace E (ρ u) (ρ n)) :=
  Delta0Pred.ball TransitiveModel.trans u
    (Delta0Pred.ball_const TransitiveModel.trans TransitiveModel.omega_mem
      ((Delta0Pred.pair_mem_const TransitiveModel.trans TransitiveModel.nonempty he 0 1).imp
        (Delta0Pred.mem TransitiveModel.nonempty 0 (n + 2))))

private theorem definable_boundedTraceUnion {E A X : ZFSet.{0}} (he : E ∈ M) (ha : A ∈ M)
    (hx : X ∈ M) (hax : ∀ U ∈ A, U ⊆ X) :
    Definable2 M (fun n W ↦ W = boundedTraceUnion E A n) := by
  have h₁ := ((Delta0Pred.subset (M := M) TransitiveModel.trans TransitiveModel.nonempty
    2 0).spec hx)
  have h₂ := Delta0Pred.ball_const (M := M) TransitiveModel.trans hx
    ((Delta0Pred.mem TransitiveModel.nonempty 0 2).iff
      (Delta0Pred.bex_const TransitiveModel.trans ha
        ((Delta0Pred.mem TransitiveModel.nonempty 1 0).and (definable_boundedTrace he 0 2))))
  refine (h₁.and h₂).toDefinable.of_iff fun ρ _ ↦ ?_
  change (ρ 1 ⊆ X ∧
    ∀ x ∈ X, x ∈ ρ 1 ↔ ∃ U ∈ A, x ∈ U ∧ boundedTrace E U (ρ 0)) ↔ ρ 1 = boundedTraceUnion E A (ρ 0)
  have hs : boundedTraceUnion E A (ρ 0) ⊆ X := fun _ h ↦
    let ⟨U, hu, hp, _⟩ := mem_boundedTraceUnion.mp h
    hax U hu hp
  constructor
  · rintro ⟨hy, h⟩
    exact ZFSet.ext fun x ↦
      ⟨fun hp ↦ mem_boundedTraceUnion.mpr ((h x (hy hp)).mp hp),
        fun hp ↦ (h x (hs hp)).mpr (mem_boundedTraceUnion.mp hp)⟩
  · intro heq
    rw [heq]
    exact ⟨hs, fun _ _ ↦ mem_boundedTraceUnion⟩

/-- A subset of a closed set is internally finite if an open cover of the closed set
meets the subset in only internally finite sets. -/
theorem finite_thin {X T A P V : ZFSet.{0}}
    (hx : X ∈ M) (ht : T ∈ M) (hb : BaseIn M X T) (ha : A ∈ M) (hao : A ⊆ T)
    (hv : V ∈ T) (hpx : P ⊆ X) (hp : P ∈ M) (hpv : ∀ x ∈ P, x ∉ V)
    (hcov : ∀ x ∈ X, x ∉ V → ∃ U ∈ A, x ∈ U)
    (hthin : ∀ U ∈ A, IsFiniteIn M (P ∩ U)) : IsFiniteIn M P := by
  classical
  by_contra hInf
  obtain ⟨E, he, hE⟩ := omega_injects_of_not_finite hp hInf
  let point (n : ℕ) := apply E (zfNat n)
  have hPair (n : ℕ) : ZFSet.pair (zfNat n) (point n) ∈ E :=
    pair_apply_mem (isFunction_of_isFunc hE.1)
      ((dom_eq_of_isFunc hE.1).symm ▸ zfNat_mem_omega n)
  have hPoint (n : ℕ) : point n ∈ P := (ZFSet.pair_mem_prod.mp (hE.1.1 (hPair n))).2
  have hInjective : Function.Injective point := fun i j hij ↦
    zfNat_injective (hE.2 _ (zfNat_mem_omega i) _ (zfNat_mem_omega j) _ (hPoint i)
      (hPair i) (hij.symm ▸ hPair j))
  have hLocal : ∀ U ∈ A, ∃ n : ℕ, boundedTrace E U (zfNat n) := by
    intro U hu
    have hf : Set.Finite {n : ℕ | point n ∈ U} :=
      (finite_members (hthin U hu)).of_injOn
        (fun n hn ↦ ZFSet.mem_inter.mpr ⟨hPoint n, hn⟩) hInjective.injOn
    obtain ⟨m, hm⟩ := hf.bddAbove
    refine ⟨m + 1, fun x hxu i hi hix ↦ ?_⟩
    obtain ⟨n, rfl⟩ := mem_omega_iff.mp hi
    have hEq : x = point n := (apply_eq_of_mem (isFunction_of_isFunc hE.1) hix).symm
    have hnu : point n ∈ U := hEq ▸ hxu
    exact zfNat_mem_iff.mpr (Nat.lt_succ_of_le (hm hnu))
  have hax : ∀ U ∈ A, U ⊆ X := fun U hu ↦ hb.1.2.1 U (hao hu)
  have hOpen (n : ZFSet.{0}) (hn : n ∈ ZFSet.omega) :
      boundedTraceUnion E A n ∈ T := by
    let D := ZFSet.sep (fun U ↦ boundedTrace E U n) A
    have hDef : Definable1 M (fun U ↦ boundedTrace E U n) :=
      (((definable_boundedTrace he 1 0).spec
        (TransitiveModel.trans TransitiveModel.omega_mem hn)).toDefinable).of_iff
          fun _ _ ↦ Iff.rfl
    have hd : D ∈ M := TransitiveModel.sep_mem_of_definable hDef ha
    obtain ⟨W, hw, heq⟩ := hb.1.2.2.2 D hd (fun _ h ↦ hao (ZFSet.sep_subset h))
    have hEq : W = boundedTraceUnion E A n := ZFSet.ext fun x ↦ by
      constructor
      · intro h
        obtain ⟨U, hu, hxu⟩ := (heq x (hb.1.2.1 W hw h)).mp h
        exact mem_boundedTraceUnion.mpr ⟨U, (ZFSet.mem_sep.mp hu).1, hxu,
          (ZFSet.mem_sep.mp hu).2⟩
      · intro h
        obtain ⟨U, hu, hp, hn⟩ := mem_boundedTraceUnion.mp h
        exact (heq x (hax U hu hp)).mpr ⟨U, ZFSet.mem_sep.mpr ⟨hu, hn⟩, hp⟩
    exact hEq ▸ hw
  obtain ⟨R, hr, hc, hR⟩ := countable_image TransitiveModel.omega_mem isCountableIn_omega
    (fun n hn ↦ TransitiveModel.trans ht (hOpen n hn))
    (definable_boundedTraceUnion he ha hx hax)
  have hvM := TransitiveModel.trans ht hv
  let B := {V} ∪ R
  have hB := TransitiveModel.union_mem (TransitiveModel.singleton_mem hvM) hr
  have hCount : IsCountableIn M B :=
    isCountableIn_union (TransitiveModel.singleton_mem hvM) hr (isCountableIn_singleton hvM) hc
  have hBT : B ⊆ T := by
    intro W hW
    rcases ZFSet.mem_union.mp hW with h | h
    · exact (ZFSet.mem_singleton.mp h).symm ▸ hv
    · obtain ⟨n, hn, rfl⟩ := (hR W).mp h
      exact hOpen n hn
  have hCover : Covers X B := by
    intro x hxp
    by_cases h : x ∈ V
    · exact ⟨V, ZFSet.mem_union.mpr (Or.inl (ZFSet.mem_singleton.mpr rfl)), h⟩
    · obtain ⟨U, hU, hxU⟩ := hcov x hxp h
      obtain ⟨n, hn⟩ := hLocal U hU
      refine ⟨boundedTraceUnion E A (zfNat n), ZFSet.mem_union.mpr (Or.inr
        ((hR _).mpr ⟨zfNat n, zfNat_mem_omega n, rfl⟩)), ?_⟩
      exact mem_boundedTraceUnion.mpr ⟨U, hU, hxU, hn⟩
  obtain ⟨G, hg, hGB, hCG, n, hn, hInj⟩ := hb.2.2.2 B hB ⟨hBT, hCover⟩ hCount
  obtain ⟨k, rfl⟩ := mem_omega_iff.mp hn
  have hFin := finite_members (isFiniteIn_of_hasInjectionIn_zfNat hg hInj)
  have hBound : ∀ W ∈ G, ∃ n : ℕ, boundedTrace E W (zfNat n) := by
    intro W hW
    rcases ZFSet.mem_union.mp (hGB hW) with h | h
    · obtain rfl := ZFSet.mem_singleton.mp h
      refine ⟨0, fun x h xv hi hix ↦ ?_⟩
      exact (hpv x (ZFSet.pair_mem_prod.mp (hE.1.1 hix)).2 h).elim
    · obtain ⟨n, hn, rfl⟩ := (hR W).mp h
      obtain ⟨k, rfl⟩ := mem_omega_iff.mp hn
      refine ⟨k, fun x hw i hi hix ↦ ?_⟩
      obtain ⟨U, _, hxu, h⟩ := mem_boundedTraceUnion.mp hw
      exact h x hxu i hi hix
  obtain ⟨bound, hbnd⟩ := Classical.skolem.mp
    (show ∀ w : { W : ZFSet.{0} // W ∈ G }, ∃ n : ℕ, boundedTrace E w.val (zfNat n)
      from fun w ↦ hBound w.val w.prop)
  have hFinRange : (Set.range bound).Finite := @Set.finite_range _ _ bound hFin.to_subtype
  obtain ⟨m, hm⟩ := hFinRange.bddAbove
  obtain ⟨W, hw, hpW⟩ := hCG (point m) (hpx (hPoint m))
  have hlt := zfNat_mem_iff.mp (hbnd ⟨W, hw⟩ (point m) hpW (zfNat m)
    (zfNat_mem_omega m) (hPair m))
  exact (Nat.not_lt_of_ge (hm (Set.mem_range_self ⟨W, hw⟩))) hlt

/-- An internally open cover meeting a set only in internally finite subsets makes that
set internally countable. -/
theorem no_thin {X T A P : ZFSet.{0}}
    (hx : X ∈ M) (ht : T ∈ M) (hb : BaseIn M X T) (ha : A ∈ M) (hao : A ⊆ T)
    (hp : P ∈ M) (hpx : P ⊆ X) (hcov : ∀ x ∈ P, ∃ U ∈ A, x ∈ U)
    (hthin : ∀ U ∈ A, IsFiniteIn M (P ∩ U)) : IsCountableIn M P := by
  classical
  obtain ⟨W, hw, hW⟩ := hb.1.2.2.2 A ha hao
  obtain ⟨D, hd, hDT, hDC, hD⟩ := hb.2.2.1 W hw
  have hDiffDef : Definable2 M (fun V S ↦ S = P \ V) := by
    have h₁ := ((Delta0Pred.subset (M := M) TransitiveModel.trans TransitiveModel.nonempty
      2 0).spec hp)
    have h₂ := Delta0Pred.ball_const (M := M) TransitiveModel.trans hp
      ((Delta0Pred.mem TransitiveModel.nonempty 0 2).iff
        (Delta0Pred.mem TransitiveModel.nonempty 0 1).not)
    refine (h₁.and h₂).toDefinable.of_iff fun ρ _ ↦ ?_
    change (ρ 1 ⊆ P ∧ ∀ x ∈ P, x ∈ ρ 1 ↔ x ∉ ρ 0) ↔ ρ 1 = P \ ρ 0
    constructor
    · rintro ⟨hsub, h⟩
      exact ZFSet.ext fun x ↦ ⟨fun hx ↦ ZFSet.mem_sdiff.mpr
        ⟨hsub hx, (h x (hsub hx)).mp hx⟩,
        fun hx ↦ (h x (ZFSet.mem_sdiff.mp hx).1).mpr (ZFSet.mem_sdiff.mp hx).2⟩
    · intro heq
      rw [heq]
      exact ⟨fun _ h ↦ (ZFSet.mem_sdiff.mp h).1,
        fun _ h ↦ ⟨fun h' ↦ (ZFSet.mem_sdiff.mp h').2, fun h' ↦ ZFSet.mem_sdiff.mpr ⟨h, h'⟩⟩⟩
  obtain ⟨F, hf, hFC, hF⟩ := countable_image hd hDC
    (fun V hv ↦ TransitiveModel.sdiff_mem hp (TransitiveModel.trans hd hv)) hDiffDef
  have hEach : ∀ S ∈ F, IsCountableIn M S := by
    intro S hs
    obtain ⟨V, hv, rfl⟩ := (hF S).mp hs
    have hvT := hDT hv
    have hS := TransitiveModel.sdiff_mem hp (TransitiveModel.trans hd hv)
    apply isCountableIn_of_isFiniteIn hS
    refine finite_thin hx ht hb ha hao hvT (fun _ h ↦ hpx (ZFSet.mem_sdiff.mp h).1)
      hS (fun _ h ↦ (ZFSet.mem_sdiff.mp h).2) ?_ ?_
    · intro x hxX hxV
      apply (hW x hxX).mp
      by_contra hxW
      exact hxV ((hD x hxX).mp hxW V hv)
    · intro U hu
      have huM := TransitiveModel.trans ht (hao hu)
      exact isFiniteIn_of_subset (TransitiveModel.inter_mem hS huM)
        (TransitiveModel.inter_mem hp huM)
        (fun _ h ↦ ZFSet.mem_inter.mpr
          ⟨(ZFSet.mem_sdiff.mp (ZFSet.mem_inter.mp h).1).1, (ZFSet.mem_inter.mp h).2⟩)
        (hthin U hu)
  apply isCountableIn_of_subset hp (TransitiveModel.sUnion_mem hf) _
    (isCountableIn_sUnion_of_isCountableIn hf hFC hEach)
  intro x hxp
  have hxW := (hW x (hpx hxp)).mpr (hcov x hxp)
  have hxD : ¬ ∀ V ∈ D, x ∈ V := fun h ↦ (hD x (hpx hxp)).mpr h hxW
  push Not at hxD
  obtain ⟨V, hv, hxV⟩ := hxD
  exact ZFSet.mem_sUnion.mpr ⟨P \ V, (hF _).mpr ⟨V, hv, rfl⟩,
    ZFSet.mem_sdiff.mpr ⟨hxp, hxV⟩⟩

end TopologyByExample.OpenProblems.Solutions.PerfectNormal
