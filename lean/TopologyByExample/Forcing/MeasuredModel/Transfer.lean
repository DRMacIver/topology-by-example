/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.RandomGuess.Rates
public import TopologyByExample.Forcing.RandomGuess.TablesInModel
import TopologyByExample.Forcing.RandomGuess.Names
import TopologyByExample.Forcing.NoNewReals.NameChain
import TopologyByExample.Forcing.ProperModels.TraceReflect

/-!
# Translation between systems of tests

Let `T` and `T'` be two systems of tests without sequences to be caught, and let `L` be a set which
translates the tests of `T` into tests of `T'`, at each place, such that rates are translated into
rates and bad tests correspond to bad tests. If a submodel contains `L` and is good for `T'`, it is
good for `T`. If there are translations in both directions, the one-step property of a proper poset
for `T` gives the one-step property for `T'`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.MeasuredModel

open TransitiveModel PPointLimit PartitionTight RandomGuess
open ProperIteration (prod_mem_submodel)

/-- There are no sequences of tests to be caught, and no prescribed traces. -/
@[expose] def Plain (T : TestSystem.{u}) : Prop := T.U = ∅ ∧ T.X = ∅

/-- The set `L` of triples `((m, a), b)` translates the tests `a` of the first system at the place
`m` into tests `b` of the second system. -/
structure Translates (T : TestSystem.{u}) (R : ZFSet.{u}) (T' : TestSystem.{u})
    (R' L : ZFSet.{u}) : Prop where
  total : ∀ m : ℕ, ∀ a ∈ T.A, ∃ b ∈ T'.A, ZFSet.pair (ZFSet.pair (zfNat m) a) b ∈ L
  unique : ∀ {x b c}, ZFSet.pair x b ∈ L → ZFSet.pair x c ∈ L → b = c
  rate : ∀ ρ ∈ R, ∃ ρ' ∈ R', ∀ (m : ℕ) (a b : ZFSet.{u}), ZFSet.pair (zfNat m) a ∈ ρ →
    ZFSet.pair (ZFSet.pair (zfNat m) a) b ∈ L → ZFSet.pair (zfNat m) b ∈ ρ'
  bad : ∀ ρ ∈ R, ∀ (m : ℕ) (a b : ZFSet.{u}), ZFSet.pair (zfNat m) a ∈ ρ →
    ZFSet.pair (ZFSet.pair (zfNat m) a) b ∈ L → (a ∈ T.bad ↔ b ∈ T'.bad)

variable {T T' : TestSystem.{u}} {R R' L L' θ N g : ZFSet.{u}}

private theorem mem_grid (i m : ℕ) : ZFSet.pair (zfNat.{u} i) (zfNat m) ∈ grid :=
  ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_omega i, zfNat_mem_omega m⟩

section Function

variable {V : Set ZFSet.{u}} [TransitiveModel V]

/-- The translation of a double sequence. -/
private theorem exists_translation (hm : Model V θ N) (hL : Translates T R T' R' L) (hLN : L ∈ N)
    (hA : T.A ∈ N) (hA' : T'.A ∈ N) (hω : ZFSet.omega ∈ N) (hgN : g ∈ N)
    (hg : ZFSet.IsFunc grid T.A g) : ∃ g' ∈ N, ZFSet.IsFunc grid T'.A g' ∧
      ∀ i m : ℕ, ZFSet.pair (ZFSet.pair (zfNat m) (apply g (ZFSet.pair (zfNat i) (zfNat m))))
        (apply g' (ZFSet.pair (zfNat i) (zfNat m))) ∈ L := by
  have hne : ∃ a, a ∈ N := ⟨_, hω⟩
  have hgr : grid ∈ N := prod_mem_submodel hm hω hω
  have hgn := isFunction_of_isFunc hg
  let g' := ZFSet.sep (fun z ↦ ∃ i ∈ ZFSet.omega, ∃ m ∈ ZFSet.omega, ∃ x ∈ grid, ∃ b ∈ T'.A,
    ∃ a ∈ T.A, x = ZFSet.pair i m ∧ z = ZFSet.pair x b ∧ ZFSet.pair x a ∈ g ∧
      ∃ y ∈ ZFSet.prod ZFSet.omega T.A, y = ZFSet.pair m a ∧ ZFSet.pair y b ∈ L)
    (ZFSet.prod grid T'.A)
  have hωA := prod_mem_submodel hm hω hA
  have hg'N : g' ∈ N := sep_mem_model hm (prod_mem_submodel hm hgr hA') (by bdef hne)
  have hp (i m : ℕ) : ZFSet.pair (ZFSet.pair (zfNat i) (zfNat m))
      (apply g (ZFSet.pair (zfNat i) (zfNat m))) ∈ g :=
    pair_apply_mem hgn ((dom_eq_of_isFunc hg).symm ▸ mem_grid i m)
  have hg'i {i m : ℕ} {b : ZFSet.{u}} : ZFSet.pair (ZFSet.pair (zfNat i) (zfNat m)) b ∈ g' ↔
      b ∈ T'.A ∧ ZFSet.pair (ZFSet.pair (zfNat m) (apply g (ZFSet.pair (zfNat i) (zfNat m)))) b
        ∈ L := by
    constructor
    · intro h
      obtain ⟨-, i', -, m', -, x, -, b', hb, a, -, rfl, h1, h2, y, -, rfl, h3⟩ :=
        ZFSet.mem_sep.mp h
      obtain ⟨h4, rfl⟩ := ZFSet.pair_inj.mp h1
      rw [← h4] at h2
      obtain ⟨-, rfl⟩ := ZFSet.pair_inj.mp h4
      rw [apply_eq_of_mem hgn h2]
      exact ⟨hb, h3⟩
    · rintro ⟨hb, h⟩
      have ha := apply_mem_codomain hg (mem_grid i m)
      exact ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨mem_grid i m, hb⟩, _, zfNat_mem_omega i, _,
        zfNat_mem_omega m, _, mem_grid i m, _, hb, _, ha, rfl, rfl, hp i m, _,
        ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_omega m, ha⟩, rfl, h⟩
  have hf : ZFSet.IsFunc grid T'.A g' := by
    refine ⟨ZFSet.sep_subset, fun x hx ↦ ?_⟩
    obtain ⟨i, hi, m, hm, rfl⟩ := ZFSet.mem_prod.mp hx
    obtain ⟨i, rfl⟩ := mem_omega_iff.mp hi
    obtain ⟨m, rfl⟩ := mem_omega_iff.mp hm
    obtain ⟨b, hb, h⟩ := hL.total m _ (apply_mem_codomain hg (mem_grid i m))
    exact ⟨b, hg'i.mpr ⟨hb, h⟩, fun c hc ↦ hL.unique (hg'i.mp hc).2 h⟩
  exact ⟨g', hg'N, hf, fun i m ↦ (hg'i.mp (pair_apply_mem (isFunction_of_isFunc hf)
    ((dom_eq_of_isFunc hf).symm ▸ mem_grid i m))).2⟩

/-- **Good submodels and translations.** -/
theorem goodR_of_translates (hm : Model V θ N) (hL : Translates T R T' R' L) (hLN : L ∈ N)
    (hA : T.A ∈ N) (hA' : T'.A ∈ N) (hω : ZFSet.omega ∈ N) (hT : Plain T)
    (h : GoodR T' R' N) : GoodR T R N := by
  refine ⟨fun ρ hρ g hg hgf hgρ ↦ ?_, fun t _ ht ↦ ?_, fun x hx ↦ ?_⟩
  · obtain ⟨g', hg', hgf', hgg⟩ := exists_translation hm hL hLN hA hA' hω hg hgf
    obtain ⟨ρ', hρ', hr⟩ := hL.rate ρ hρ
    obtain ⟨k, hk⟩ := h.avoid ρ' hρ' g' hg' hgf' fun i m ↦ hr _ _ _ (hgρ i m) (hgg i m)
    exact ⟨k, fun i hi m hm hb ↦ hk i hi m hm ((hL.bad ρ hρ _ _ _ (hgρ i m) (hgg i m)).mp hb)⟩
  · exact (ZFSet.notMem_empty _ (hT.1 ▸ ht.small 0)).elim
  · exact (ZFSet.notMem_empty _ (hT.2 ▸ hx)).elim

end Function

/-- **The one-step property and translations.** -/
theorem _root_.TopologyByExample.Forcing.RandomGuess.OneStepR.translate {M : CTM.{u}}
    {Q : ForcingPoset M.carrier} {z z' : ZFSet.{u}} (h : OneStepR M T' R' Q z)
    (hQ : IsProperIn M.carrier Q) (hL : Translates T R T' R' L) (hL' : Translates T' R' T R L')
    (hT : Plain T) (hT' : Plain T') (hz : ∀ θ N, Model M.carrier θ N → z' ∈ N →
      z ∈ N ∧ L ∈ N ∧ L' ∈ N ∧ T'.Mem N ∧ R' ∈ N ∧ Q.one ∈ N) : OneStepR M T R Q z' := by
  intro θ N W D r g c n hθ hreg h1 hpow hN hPc hPo hz' hTN hRN hg hDN hWN hD hWR hrN hgN hi hf
  have hm : Model M.carrier θ N := ⟨hθ, hreg, h1, hN⟩
  have hPN : Has N Q := ⟨hPc, hPo⟩
  obtain ⟨hzN, hLN, hLN', hTN', hRN', ho⟩ := hz θ N hm hz'
  have hω := omega_in hm hPN
  have hne : ∃ a, a ∈ N := ⟨_, hω⟩
  have hgr : grid ∈ N := prod_mem_submodel hm hω hω
  have hA := hTN.A
  have hA' := hTN'.A
  have hωA := prod_mem_submodel hm hω hA
  have hgA := prod_mem_submodel hm hgr hA
  have hgA' := prod_mem_submodel hm hgr hA'
  -- the translated table
  let E := ZFSet.sep (fun w ↦ ∃ p ∈ Q.P, ∃ i ∈ ZFSet.omega, ∃ m ∈ ZFSet.omega, ∃ x ∈ grid,
    ∃ b ∈ T'.A, ∃ a ∈ T.A, ∃ y ∈ ZFSet.prod grid T'.A, ∃ y' ∈ ZFSet.prod grid T.A,
    ∃ v ∈ ZFSet.prod ZFSet.omega T.A, x = ZFSet.pair i m ∧ y = ZFSet.pair x b ∧
      y' = ZFSet.pair x a ∧ v = ZFSet.pair m a ∧ w = ZFSet.pair p y ∧ ZFSet.pair p y' ∈ D ∧
      ZFSet.pair v b ∈ L) (ZFSet.prod Q.P (ZFSet.prod grid T'.A))
  have hEN : E ∈ N := sep_mem_model hm (prod_mem_submodel hm hPc hgA') (by bdef hne)
  let Y := ZFSet.sep (fun w ↦ ∃ i ∈ ZFSet.omega, ∃ m ∈ ZFSet.omega, ∃ x ∈ grid,
    ∃ b ∈ T'.A, ∃ a ∈ T.A, ∃ v ∈ ZFSet.prod ZFSet.omega T.A, x = ZFSet.pair i m ∧
      v = ZFSet.pair m a ∧ w = ZFSet.pair x b ∧ ZFSet.pair x a ∈ W ∧ ZFSet.pair v b ∈ L)
    (ZFSet.prod grid T'.A)
  have hYN : Y ∈ N := sep_mem_model hm hgA' (by bdef hne)
  have hE {p : ZFSet.{u}} {i m : ℕ} {b : ZFSet.{u}} :
      ZFSet.pair p (ZFSet.pair (ZFSet.pair (zfNat i) (zfNat m)) b) ∈ E ↔ b ∈ T'.A ∧ ∃ a,
        ZFSet.pair p (ZFSet.pair (ZFSet.pair (zfNat i) (zfNat m)) a) ∈ D ∧
          ZFSet.pair (ZFSet.pair (zfNat m) a) b ∈ L := by
    constructor
    · intro h
      obtain ⟨-, p', -, i', -, m', -, x, -, b', hb, a, -, y, -, y', -, v, -, rfl, rfl, rfl, rfl,
        h1, h2, h3⟩ := ZFSet.mem_sep.mp h
      obtain ⟨rfl, h4⟩ := ZFSet.pair_inj.mp h1
      obtain ⟨h5, rfl⟩ := ZFSet.pair_inj.mp h4
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h5
      exact ⟨hb, a, h2, h3⟩
    · rintro ⟨hb, a, h1, h2⟩
      obtain ⟨hp, -, ha⟩ := hD.mem h1
      have hx := mem_grid.{u} i m
      exact ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hp, ZFSet.pair_mem_prod.mpr ⟨hx, hb⟩⟩, p,
        hp, _, zfNat_mem_omega i, _, zfNat_mem_omega m, _, hx, b, hb, a, ha, _,
        ZFSet.pair_mem_prod.mpr ⟨hx, hb⟩, _, ZFSet.pair_mem_prod.mpr ⟨hx, ha⟩, _,
        ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_omega m, ha⟩, rfl, rfl, rfl, rfl, rfl, h1, h2⟩
  have hY {i m : ℕ} {a b : ZFSet.{u}} (ha : a ∈ T.A) (hb : b ∈ T'.A)
      (h1 : ZFSet.pair (ZFSet.pair (zfNat i) (zfNat m)) a ∈ W)
      (h2 : ZFSet.pair (ZFSet.pair (zfNat m) a) b ∈ L) :
      ZFSet.pair (ZFSet.pair (zfNat i) (zfNat m)) b ∈ Y :=
    ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨mem_grid i m, hb⟩, _, zfNat_mem_omega i, _,
      zfNat_mem_omega m, _, mem_grid i m, b, hb, a, ha, _,
      ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_omega m, ha⟩, rfl, rfl, rfl, h1, h2⟩
  have hEx {p x b : ZFSet.{u}} (h : ZFSet.pair p (ZFSet.pair x b) ∈ E) :
      ∃ i m : ℕ, x = ZFSet.pair (zfNat i) (zfNat m) := by
    have h1 := (ZFSet.pair_mem_prod.mp (ZFSet.mem_sep.mp h).1).2
    obtain ⟨i, hi, m, hm, rfl⟩ := ZFSet.mem_prod.mp (ZFSet.pair_mem_prod.mp h1).1
    obtain ⟨i, rfl⟩ := mem_omega_iff.mp hi
    obtain ⟨m, rfl⟩ := mem_omega_iff.mp hm
    exact ⟨i, m, rfl⟩
  have hET : Table Q grid T'.A Y E := by
    refine ⟨ZFSet.sep_subset, fun {q p x} hqp hx ↦ ?_, fun {p x b c} hb hc ↦ ?_,
      fun {p x b} hb ↦ ?_, fun p hp x hx ↦ ?_⟩
    · obtain ⟨y, hy, b, hb, rfl⟩ := ZFSet.mem_prod.mp
        (ZFSet.pair_mem_prod.mp (ZFSet.mem_sep.mp hx).1).2
      obtain ⟨i, m, rfl⟩ := hEx hx
      obtain ⟨hb, a, h1, h2⟩ := hE.mp hx
      exact hE.mpr ⟨hb, a, hD.down hqp h1, h2⟩
    · obtain ⟨i, m, rfl⟩ := hEx hb
      obtain ⟨-, a, h1, h2⟩ := hE.mp hb
      obtain ⟨-, a', h3, h4⟩ := hE.mp hc
      obtain rfl := hD.unique h1 h3
      exact hL.unique h2 h4
    · obtain ⟨i, m, rfl⟩ := hEx hb
      obtain ⟨hb, a, h1, h2⟩ := hE.mp hb
      exact hY (hD.mem h1).2.2 hb (hD.small h1) h2
    · obtain ⟨i, hi, m, hm, rfl⟩ := ZFSet.mem_prod.mp hx
      obtain ⟨i, rfl⟩ := mem_omega_iff.mp hi
      obtain ⟨m, rfl⟩ := mem_omega_iff.mp hm
      obtain ⟨q, a, hqp, h1⟩ := hD.dense p hp _ hx
      obtain ⟨b, hb, h2⟩ := hL.total m a (hD.mem h1).2.2
      exact ⟨q, b, hqp, hE.mpr ⟨hb, a, h1, h2⟩⟩
  have hYR : Rated R' Y := by
    intro e he
    obtain ⟨ρ, hρ, h1⟩ := hWR e he
    obtain ⟨ρ', hρ', h2⟩ := hL.rate ρ hρ
    refine ⟨ρ', hρ', fun m b hb ↦ ?_⟩
    obtain ⟨-, i, -, m', hm', x, -, b', -, a, -, v, -, rfl, rfl, h3, h4, h5⟩ := ZFSet.mem_sep.mp hb
    obtain ⟨h6, rfl⟩ := ZFSet.pair_inj.mp h3
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h6
    obtain ⟨m, rfl⟩ := mem_omega_iff.mp hm'
    exact h2 m a b (h1 _ _ h4) h5
  obtain ⟨g', hgN', hgf', hgg⟩ := exists_translation hm hL hLN hA hA' hω hgN hi.value
  have hi' : InterpretsR T' R' Q E c r g' := by
    refine ⟨hi.func, hi.below, hgf', fun e ↦ ?_, fun i e he m hm' ↦ hE.mpr
      ⟨apply_mem_codomain hgf' (mem_grid e m), _, hi.decides i e he m hm', hgg e m⟩⟩
    obtain ⟨ρ, hρ, h1⟩ := hi.rate e
    obtain ⟨ρ', hρ', h2⟩ := hL.rate ρ hρ
    exact ⟨ρ', hρ', fun m ↦ h2 _ _ _ (h1 m) (hgg e m)⟩
  obtain ⟨q, hq, hqN, hqG⟩ := h hθ hreg h1 hpow hN hPc hPo hzN hTN' hRN'
    (goodR_of_translates hm hL' hLN' hA' hA hω hT' hg) hEN hYN hET hYR hrN hgN' hi'
    fun e he m hmn hb ↦ hf e he m hmn (by
      obtain ⟨ρ, hρ, h1⟩ := hi.rate e
      exact (hL.bad ρ hρ _ _ _ (h1 m) (hgg e m)).mpr hb)
  refine ⟨q, hq, hqN, fun G hG hqGm ↦ ?_⟩
  obtain ⟨h2, h3⟩ := hqG G hG hqGm
  have hmG := NoNewReals.model_extend hG (proper_preserves_aleph1 M _ hQ hG) hm hPc hPo hpow hqN
    hqGm
  have hsub {x : ZFSet.{u}} (hx : x ∈ N) : x ∈ genericSubmodel Q N G :=
    (mem_genericSubmodel_iff Q hG.one_mem).mpr
      ⟨_, hm.check_mem ho hx, isName_check Q.one_mem_P _, val_check hG.one_mem x⟩
  refine ⟨goodR_of_translates hmG hL (hsub hLN) (hsub hA) (hsub hA') (hsub hω) hT h2,
    fun e he m hmn p hp a ha hb ↦ ?_⟩
  obtain ⟨b, hbA, hab⟩ := hL.total m a (hD.mem ha).2.2
  obtain ⟨ρ, hρ, h4⟩ := hWR _ (zfNat_mem_omega e)
  exact h3 e he m hmn p hp b (hE.mpr ⟨hbA, a, ha, hab⟩)
    ((hL.bad ρ hρ _ _ _ (h4 _ _ (hD.small ha)) hab).mp hb)

end TopologyByExample.Forcing.MeasuredModel
