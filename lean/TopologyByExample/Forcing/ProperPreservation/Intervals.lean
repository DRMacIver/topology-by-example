/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.ProperPreservation.ClosedFamily
public import TopologyByExample.Forcing.ProperPreservation.Splitting
import TopologyByExample.Forcing.HechlerIteration.Step
import TopologyByExample.Forcing.MixedIteration.Basic

/-!
# Reals which are constant on intervals

Consider triples `(l, k, c)` of natural numbers with `c < 2`. A binary sequence `x` determines the
set of the triples for which `x` has the constant value `c` on the interval `[l, k)`. With each
triple this set contains all triples with a smaller interval and the same value. Under CH there are
`ℵ₁` such sets which meet every set in the model that contains triples with arbitrarily large `l`.
If this remains true in an extension, then the extension satisfies `𝔰 = ℵ₁` and `𝔟 = ℵ₁`.

It remains true in countable support iterations of proper posets that preserve the sets which are
closed under shrinking intervals.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.ProperPreservation

open TransitiveModel RowHitting PartitionForcing Hechler ProperIteration

/-- A code of triples by natural numbers. -/
abbrev IsTripleCode (p : ZFSet.{u}) : Prop :=
  IsInjection (ZFSet.prod (ZFSet.prod ZFSet.omega ZFSet.omega) (zfNat.{u} 2)) ZFSet.omega p

/-- The number `i` is the code of the interval `[l, k)` with the value `c`. -/
@[expose] def Codes (p l k c i : ZFSet.{u}) : Prop :=
  ZFSet.pair (ZFSet.pair (ZFSet.pair l k) c) i ∈ p

/-- The row with number `m` consists of the codes of intervals beyond `m`. -/
@[expose] def intervalRows (p : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.pairSep (fun m i ↦ ∃ l ∈ ZFSet.omega.{u}, ∃ k ∈ ZFSet.omega.{u}, ∃ c ∈ zfNat.{u} 2,
    m ∈ l ∧ Codes p l k c i) ZFSet.omega ZFSet.omega

/-- The code of an interval is related to the codes of all smaller intervals with the same value. -/
@[expose] def shrinking (p : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.pairSep (fun i j ↦ ∃ l ∈ ZFSet.omega.{u}, ∃ k ∈ ZFSet.omega.{u}, ∃ l' ∈ ZFSet.omega.{u},
    ∃ k' ∈ ZFSet.omega.{u}, ∃ c ∈ zfNat.{u} 2, l ⊆ l' ∧ k' ⊆ k ∧ Codes p l k c i ∧
      Codes p l' k' c j) ZFSet.omega ZFSet.omega

theorem mem_intervalRows {p m i : ZFSet.{u}} : ZFSet.pair m i ∈ intervalRows p ↔
    m ∈ ZFSet.omega ∧ i ∈ ZFSet.omega ∧ ∃ l ∈ ZFSet.omega.{u}, ∃ k ∈ ZFSet.omega.{u},
      ∃ c ∈ zfNat.{u} 2, m ∈ l ∧ Codes p l k c i :=
  Filling.pair_mem_pairSep

theorem mem_shrinking {p i j : ZFSet.{u}} : ZFSet.pair i j ∈ shrinking p ↔
    i ∈ ZFSet.omega ∧ j ∈ ZFSet.omega ∧ ∃ l ∈ ZFSet.omega.{u}, ∃ k ∈ ZFSet.omega.{u},
      ∃ l' ∈ ZFSet.omega.{u}, ∃ k' ∈ ZFSet.omega.{u}, ∃ c ∈ zfNat.{u} 2, l ⊆ l' ∧ k' ⊆ k ∧
        Codes p l k c i ∧ Codes p l' k' c j :=
  Filling.pair_mem_pairSep

section Model

variable {V : Set ZFSet.{u}} [TransitiveModel V] {p : ZFSet.{u}}

theorem intervalRows_mem (hp : p ∈ V) : intervalRows p ∈ V := by
  have h2 : zfNat.{u} 2 ∈ V := trans omega_mem (zfNat_mem_omega 2)
  have hω : ZFSet.omega.{u} ∈ V := omega_mem
  exact pairSep_mem (by unfold Codes; zfdef) hω hω

theorem shrinking_mem (hp : p ∈ V) : shrinking p ∈ V := by
  have h2 : zfNat.{u} 2 ∈ V := trans omega_mem (zfNat_mem_omega 2)
  have hω : ZFSet.omega.{u} ∈ V := omega_mem
  exact pairSep_mem (by unfold Codes; zfdef) hω hω

/-- There is a code of the triples in every model. -/
theorem exists_tripleCode : ∃ p ∈ V, IsTripleCode p := by
  have hω : ZFSet.omega.{u} ∈ V := omega_mem
  have h2 : zfNat.{u} 2 ∈ V := trans hω (zfNat_mem_omega 2)
  exact isCountableIn_prod (prod_mem hω hω) h2
    (isCountableIn_prod hω hω isCountableIn_omega isCountableIn_omega)
    (hasInjectionIn_of_subset h2 (isOrdinal_omega.isTransitive _ (zfNat_mem_omega 2)))

end Model

section Code

variable {p : ZFSet.{u}} (hp : IsTripleCode p)
include hp

theorem IsTripleCode.exists_code {l k c : ZFSet.{u}} (hl : l ∈ ZFSet.omega.{u})
    (hk : k ∈ ZFSet.omega.{u}) (hc : c ∈ zfNat.{u} 2) : ∃ i ∈ ZFSet.omega.{u}, Codes p l k c i := by
  obtain ⟨i, hi, -⟩ := hp.1.2 _ (ZFSet.pair_mem_prod.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hl, hk⟩, hc⟩)
  exact ⟨i, (ZFSet.pair_mem_prod.mp (hp.1.1 hi)).2, hi⟩

theorem IsTripleCode.inj {l k c l' k' c' i : ZFSet.{u}} (h : Codes p l k c i)
    (h' : Codes p l' k' c' i) : l = l' ∧ k = k' ∧ c = c' := by
  obtain ⟨h1, h2⟩ := ZFSet.pair_inj.mp (hp.2 _ (ZFSet.pair_mem_prod.mp (hp.1.1 h)).1 _
    (ZFSet.pair_mem_prod.mp (hp.1.1 h')).1 i (ZFSet.pair_mem_prod.mp (hp.1.1 h)).2 h h')
  obtain ⟨h3, h4⟩ := ZFSet.pair_inj.mp h1
  exact ⟨h3, h4, h2⟩

theorem nonemptyRows_intervalRows : NonemptyRows (intervalRows p) := by
  refine ⟨fun z hz ↦ ?_, fun m hm ↦ ?_⟩
  · obtain ⟨m, hm, i, hi, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
    exact ZFSet.pair_mem_prod.mpr ⟨hm, hi⟩
  · obtain ⟨i, hi, h⟩ := hp.exists_code (ZFSet.omega_succ hm) hm empty_mem_zfNat_two
    exact ⟨i, hi, mem_intervalRows.mpr ⟨hm, hi, _, ZFSet.omega_succ hm, m, hm, _,
      empty_mem_zfNat_two, ZFSet.mem_insert _ _, h⟩⟩

end Code

/-- The sequence `t` is constant on the interval with code `i`. -/
private def Constant (p t i : ZFSet.{u}) : Prop :=
  ∀ l ∈ ZFSet.omega.{u}, ∀ k ∈ ZFSet.omega.{u}, ∀ c ∈ zfNat.{u} 2, Codes p l k c i →
    ∀ j ∈ k, j ∉ l → ZFSet.pair j c ∈ t

private theorem constant_dense {p s : ZFSet.{u}} (hp : IsTripleCode p) (hs : s ∈ rndBinSeqs.{u}) :
    ∃ m ∈ ZFSet.omega.{u}, ∀ i ∈ ZFSet.omega.{u}, ZFSet.pair m i ∈ intervalRows p →
      ∃ t ∈ rndBinSeqs.{u}, s ⊆ t ∧ Constant p t i := by
  have hd := finSeqs_dom_mem_omega (rndBinSeqs_subset_finSeqs hs)
  refine ⟨dom s, hd, fun i hi h ↦ ?_⟩
  obtain ⟨-, -, l, hl, k, hk, c, hc, hsl, h⟩ := mem_intervalRows.mp h
  obtain ⟨t, ht, hst, -, h2⟩ := exists_constant_extension hs hk hc
  refine ⟨t, ht, hst, fun l' _ k' _ c' _ h' j hj hjl ↦ ?_⟩
  obtain ⟨rfl, rfl, rfl⟩ := hp.inj h h'
  exact h2 j hj fun hjs ↦ hjl ((isOrdinal_omega.mem hl).isTransitive _ hsl hjs)

section Catch

variable {V W : Set ZFSet.{u}} [TransitiveModel V] [TransitiveModel W] {p X : ZFSet.{u}}

private theorem closed_of_mem (hp : IsTripleCode p) {B : ZFSet.{u}}
    (hB : B ∈ decided V (Constant p) X) : ClosedUnder (shrinking p) B := by
  obtain ⟨-, x, -, hxB⟩ := mem_decided.mp hB
  intro i hi j hj hij hiB
  obtain ⟨-, -, l, hl, k, hk, l', -, k', -, c, hc, hll, hkk, h, h'⟩ := mem_shrinking.mp hij
  obtain ⟨t, ht, htx, hti⟩ := (hxB i hi).mp hiB
  refine (hxB j hj).mpr ⟨t, ht, htx, fun l₁ _ k₁ _ c₁ _ h₁ n hn hnl ↦ ?_⟩
  obtain ⟨rfl, rfl, rfl⟩ := hp.inj h' h₁
  exact hti l hl k hk c hc h n (hkk hn) fun h ↦ hnl (hll h)

/-- For an infinite set `A` and a function `f` there is a member of `X` with both constant values on
arbitrarily late intervals `[l, k)` such that `l ∈ A` and `f(l) < k`. -/
private theorem exists_constant (hpW : p ∈ W) (hp : IsTripleCode p)
    (h : CatchesRows W ZFSet.omega (intervalRows p) (decided V (Constant p) X))
    {A f : ZFSet.{u}} (hA : A ∈ W) (hAi : IsInfiniteSubOmega A) (hf : f ∈ omegaFunsIn W) :
    ∃ x ∈ X, ∀ m ∈ ZFSet.omega.{u}, ∀ c ∈ zfNat.{u} 2, ∃ l ∈ A, m ∈ l ∧ ∃ k ∈ ZFSet.omega.{u},
      l ∈ k ∧ apply f l ∈ k ∧ ∀ j ∈ k, j ∉ l → ZFSet.pair j c ∈ x := by
  have hω : ZFSet.omega.{u} ∈ W := omega_mem
  have hN2 : zfNat.{u} 2 ∈ W := trans hω (zfNat_mem_omega 2)
  obtain ⟨hf, hff⟩ := mem_omegaFunsIn.mp hf
  let D := ZFSet.pairSep (fun n i ↦ ∀ m ∈ ZFSet.omega.{u}, ∀ c ∈ zfNat.{u} 2, Codes p m m c n →
    ∃ l ∈ A, m ∈ l ∧ ∃ k ∈ ZFSet.omega.{u}, l ∈ k ∧ (∃ y ∈ k, ZFSet.pair l y ∈ f) ∧
      Codes p l k c i) ZFSet.omega ZFSet.omega
  have hD : D ∈ W := pairSep_mem (by unfold Codes; zfdef) hω hω
  obtain ⟨B, hB, hBD⟩ := h D hD fun n hn m₀ hm₀ ↦ by
    by_cases hc : ∃ m c, Codes p m m c n
    · obtain ⟨m, c, hc⟩ := hc
      obtain ⟨hm, hc2⟩ := ZFSet.pair_mem_prod.mp (ZFSet.pair_mem_prod.mp (hp.1.1 hc)).1
      have hm := (ZFSet.pair_mem_prod.mp hm).1
      obtain ⟨l, hlA, hl⟩ := hAi.2 _ (omega_union hm₀ hm)
      have hlω := hAi.1 hlA
      have hy := apply_mem_codomain hff hlω
      have hU := omega_union hlω hy
      obtain ⟨i, hi, hci⟩ := hp.exists_code hlω (ZFSet.omega_succ hU) hc2
      have hin {a b : ZFSet.{u}} (ha : a ∈ ZFSet.omega.{u}) (hb : b ∈ ZFSet.omega.{u})
          (h : a ⊆ b) : a ∈ insert b b := mem_of_subset_of_mem ha (ZFSet.omega_succ hb) h
            (ZFSet.mem_insert _ _)
      refine ⟨i, hi, mem_intervalRows.mpr ⟨hm₀, hi, l, hlω, _, ZFSet.omega_succ hU, c, hc2,
        mem_of_subset_of_mem hm₀ hlω (fun _ h ↦ ZFSet.mem_union.mpr (.inl h)) hl, hci⟩,
        Filling.pair_mem_pairSep.mpr ⟨hn, hi, fun m' _ c' _ h' ↦ ?_⟩⟩
      obtain ⟨rfl, -, rfl⟩ := hp.inj hc h'
      exact ⟨l, hlA, mem_of_subset_of_mem hm hlω (fun _ h ↦ ZFSet.mem_union.mpr (.inr h)) hl, _,
        ZFSet.omega_succ hU, hin hlω hU fun _ h ↦ ZFSet.mem_union.mpr (.inl h),
        ⟨_, hin hy hU fun _ h ↦ ZFSet.mem_union.mpr (.inr h), pair_apply_mem
          (isFunction_of_isFunc hff) ((dom_eq_of_isFunc hff).symm ▸ hlω)⟩, hci⟩
    · obtain ⟨i, hi, h⟩ := (nonemptyRows_intervalRows hp).2 m₀ hm₀
      exact ⟨i, hi, h, Filling.pair_mem_pairSep.mpr ⟨hn, hi,
        fun m _ c _ h' ↦ (hc ⟨m, c, h'⟩).elim⟩⟩
  obtain ⟨-, x, hx, hxB⟩ := mem_decided.mp hB
  refine ⟨x, hx, fun m hm c hc ↦ ?_⟩
  obtain ⟨n, hn, hcn⟩ := hp.exists_code hm hm hc
  obtain ⟨i, hi, hiD, hiB⟩ := hBD n hn
  obtain ⟨l, hl, hml, k, hk, hlk, ⟨y, hy, hly⟩, hci⟩ :=
    (Filling.pair_mem_pairSep.mp hiD).2.2 m hm c hc hcn
  obtain ⟨t, -, htx, ht⟩ := (hxB i hi).mp hiB
  exact ⟨l, hl, hml, k, hk, hlk, (apply_eq_of_mem (isFunction_of_isFunc hff) hly).symm ▸ hy,
    fun j hj hjl ↦ htx (ht l (hAi.1 hl) k hk c hc hci j hj hjl)⟩

variable (hVW : V ⊆ W) (h1 : aleph1In W = aleph1In V) (hpV : p ∈ V) (hp : IsTripleCode p)
  (hX : X ∈ V) (hXc : HasInjectionIn V X (aleph1In V)) (hXs : X ⊆ cantorRealsIn V)
include hVW h1 hpV hp hX hXc hXs

private theorem splitting_of_constant
    (h : CatchesRows W ZFSet.omega (intervalRows p) (decided V (Constant p) X)) :
    SplittingNumberEqAleph1In W := by
  have hω : ZFSet.omega.{u} ∈ V := omega_mem
  have hN1 : zfNat.{u} 1 ∈ V := trans hω (zfNat_mem_omega 1)
  have hPω : powersetIn V ZFSet.omega ∈ V := powersetIn_mem hω
  let R (a x : ZFSet.{u}) := ∀ j ∈ ZFSet.omega.{u}, j ∈ a ↔ ZFSet.pair j (zfNat 1) ∈ x
  have hR : Definable2 V R := by unfold R; zfdef
  let 𝒮 := ZFSet.sep (fun a ↦ (∀ N ∈ ZFSet.omega.{u}, ∃ n ∈ a, N ∈ n) ∧ ∃ x ∈ X, R a x)
    (powersetIn V ZFSet.omega)
  have h𝒮 : 𝒮 ∈ V := sep_mem_of_definable (by zfdef [hR]) hPω
  have hsub {a : ZFSet.{u}} (ha : a ∈ 𝒮) : a ⊆ ZFSet.omega :=
    ((mem_powersetIn hω).mp (ZFSet.mem_sep.mp ha).1).2
  refine ⟨𝒮, hVW h𝒮, fun a ha ↦ ⟨hsub ha, (ZFSet.mem_sep.mp ha).2.1⟩, ?_, fun A hA hAi ↦ ?_⟩
  · obtain ⟨f, hf, hfi⟩ := hasInjectionIn_trans h𝒮 hX aleph1In_mem
      (hasInjectionIn_of_determined h𝒮 hX hR (fun a ha ↦ (ZFSet.mem_sep.mp ha).2.2)
        fun a ha a' ha' x _ h h' ↦ ZFSet.ext fun j ↦ ⟨fun hj ↦
          (h' j (hsub ha hj)).mpr ((h j (hsub ha hj)).mp hj), fun hj ↦
          (h j (hsub ha' hj)).mpr ((h' j (hsub ha' hj)).mp hj)⟩) hXc
    exact ⟨f, hVW hf, h1 ▸ hfi⟩
  have hAW := ((mem_powersetIn (M := W) omega_mem).mp hA).1
  obtain ⟨x, hx, key⟩ := exists_constant (hVW hpV) hp h hAW hAi (f := ZFSet.prod ZFSet.omega {∅})
    (mem_omegaFunsIn.mpr ⟨prod_mem omega_mem (singleton_mem (empty_mem _)), fun z hz ↦ by
      obtain ⟨a, ha, b, hb, rfl⟩ := ZFSet.mem_prod.mp hz
      exact ZFSet.pair_mem_prod.mpr ⟨ha, ZFSet.mem_singleton.mp hb ▸ ZFSet.omega_zero⟩,
      fun a ha ↦ ⟨∅, ZFSet.pair_mem_prod.mpr ⟨ha, ZFSet.mem_singleton.mpr rfl⟩,
        fun b hb ↦ ZFSet.mem_singleton.mp (ZFSet.pair_mem_prod.mp hb).2⟩⟩)
  have hxf := isFunction_of_isFunc (mem_cantorRealsIn.mp (hXs hx)).2
  let a := ZFSet.sep (fun j ↦ ZFSet.pair j (zfNat 1) ∈ x) ZFSet.omega
  have hxV := trans hX hx
  have ha : a ∈ V := sep_mem_of_definable (by zfdef) hω
  have hma {j : ZFSet.{u}} (hj : j ∈ ZFSet.omega.{u}) : j ∈ a ↔ ZFSet.pair j (zfNat 1) ∈ x :=
    ZFSet.mem_sep.trans (and_iff_right hj)
  have h1' : IsInfiniteSubOmega (A ∩ a) := ⟨fun j hj ↦ hAi.1 (ZFSet.mem_inter.mp hj).1,
    fun N hN ↦ by
      obtain ⟨j, hj, hNj, k, -, hjk, -, hjx⟩ := key N hN _ one_mem_zfNat_two
      exact ⟨j, ZFSet.mem_inter.mpr ⟨hj, (hma (hAi.1 hj)).mpr
        (hjx j hjk (ZFSet.mem_irrefl _))⟩, hNj⟩⟩
  refine ⟨a, ZFSet.mem_sep.mpr ⟨(mem_powersetIn hω).mpr ⟨ha, ZFSet.sep_subset⟩, fun N hN ↦ ?_,
    x, hx, fun j hj ↦ hma hj⟩, h1', fun j hj ↦ hAi.1 (ZFSet.mem_sdiff.mp hj).1, fun N hN ↦ ?_⟩
  · obtain ⟨j, hj, hNj⟩ := h1'.2 N hN
    exact ⟨j, (ZFSet.mem_inter.mp hj).2, hNj⟩
  · obtain ⟨j, hj, hNj, k, -, hjk, -, hjx⟩ := key N hN _ empty_mem_zfNat_two
    exact ⟨j, ZFSet.mem_sdiff.mpr ⟨hj, fun hja ↦ empty_ne_zfNat_one
      (hxf.2 _ _ _ (hjx j hjk (ZFSet.mem_irrefl _)) ((hma (hAi.1 hj)).mp hja))⟩, hNj⟩

private theorem bounding_of_constant
    (h : CatchesRows W ZFSet.omega (intervalRows p) (decided V (Constant p) X)) :
    BoundingNumberEqAleph1In W := by
  have hω : ZFSet.omega.{u} ∈ V := omega_mem
  have h0 : (∅ : ZFSet.{u}) ∈ V := empty_mem V
  have hO : omegaFunsIn V ∈ V := omegaFunsIn_mem
  -- The value of `g` at `n` is the first zero of `x` which is not below `n`.
  let R (g x : ZFSet.{u}) := ∀ n ∈ ZFSet.omega.{u}, ∀ y ∈ ZFSet.omega.{u}, ZFSet.pair n y ∈ g ↔
    (n ⊆ y ∧ ZFSet.pair y ∅ ∈ x) ∧ ∀ j ∈ y, ¬ (n ⊆ j ∧ ZFSet.pair j ∅ ∈ x)
  have hR : Definable2 V R := by unfold R; zfdef
  let 𝒢 := ZFSet.sep (fun g ↦ ∃ x ∈ X, R g x) (omegaFunsIn V)
  have h𝒢 : 𝒢 ∈ V := sep_mem_of_definable (by zfdef [hR]) hO
  have hfun {g : ZFSet.{u}} (hg : g ∈ 𝒢) := mem_omegaFunsIn.mp (ZFSet.mem_sep.mp hg).1
  refine ⟨𝒢, hVW h𝒢, ?_, fun g hg ↦ mem_omegaFunsIn.mpr ⟨hVW (hfun hg).1, (hfun hg).2⟩,
    fun f hf ↦ ?_⟩
  · obtain ⟨f, hf, hfi⟩ := hasInjectionIn_trans h𝒢 hX aleph1In_mem
      (hasInjectionIn_of_determined h𝒢 hX hR (fun g hg ↦ (ZFSet.mem_sep.mp hg).2)
        fun g hg g' hg' x _ h h' ↦ by
          have key {g g' : ZFSet.{u}} (hg : g ∈ 𝒢) (h : R g x) (h' : R g' x) : g ⊆ g' :=
            fun z hz ↦ by
              obtain ⟨n, hn, y, hy, rfl⟩ := ZFSet.mem_prod.mp ((hfun hg).2.1 hz)
              exact (h' n hn y hy).mpr ((h n hn y hy).mp hz)
          exact (key hg h h').antisymm (key hg' h' h)) hXc
    exact ⟨f, hVW hf, h1 ▸ hfi⟩
  obtain ⟨x, hx, key⟩ := exists_constant (hVW hpV) hp h (omega_mem (M := W))
    ⟨fun _ h ↦ h, fun N hN ↦ ⟨_, ZFSet.omega_succ hN, ZFSet.mem_insert _ _⟩⟩ hf
  have hxf := isFunction_of_isFunc (mem_cantorRealsIn.mp (hXs hx)).2
  have hxV := trans hX hx
  let g := ZFSet.pairSep (fun n y ↦ (n ⊆ y ∧ ZFSet.pair y ∅ ∈ x) ∧
    ∀ j ∈ y, ¬ (n ⊆ j ∧ ZFSet.pair j ∅ ∈ x)) ZFSet.omega ZFSet.omega
  have hg : g ∈ V := pairSep_mem (by zfdef) hω hω
  have hmg {n y : ZFSet.{u}} (hn : n ∈ ZFSet.omega.{u}) (hy : y ∈ ZFSet.omega.{u}) :
      ZFSet.pair n y ∈ g ↔ (n ⊆ y ∧ ZFSet.pair y ∅ ∈ x) ∧
        ∀ j ∈ y, ¬ (n ⊆ j ∧ ZFSet.pair j ∅ ∈ x) :=
    Filling.pair_mem_pairSep.trans ⟨fun h ↦ h.2.2, fun h ↦ ⟨hn, hy, h⟩⟩
  have hgs : g ⊆ ZFSet.prod ZFSet.omega ZFSet.omega := fun z hz ↦ by
    obtain ⟨n, hn, y, hy, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
    exact ZFSet.pair_mem_prod.mpr ⟨hn, hy⟩
  have hgf : ZFSet.IsFunc ZFSet.omega ZFSet.omega g := by
    refine ⟨hgs, fun n hn ↦ ?_⟩
    obtain ⟨l, hl, hnl, k, -, hlk, -, hlx⟩ := key n hn _ empty_mem_zfNat_two
    obtain ⟨y, hy, hny, hmin⟩ := exists_least (P := fun y ↦ n ⊆ y ∧ ZFSet.pair y ∅ ∈ x) hl
      ⟨(isOrdinal_omega.mem hl).isTransitive _ hnl, hlx l hlk (ZFSet.mem_irrefl _)⟩
    refine ⟨y, (hmg hn hy).mpr ⟨hny, hmin⟩, fun z hz ↦ ?_⟩
    have hzω := (ZFSet.pair_mem_prod.mp (hgs hz)).2
    obtain ⟨hnz, hmin'⟩ := (hmg hn hzω).mp hz
    rcases (isOrdinal_omega.mem hzω).mem_trichotomous (isOrdinal_omega.mem hy) with h | h | h
    exacts [(hmin z h hnz).elim, h, (hmin' y h hny).elim]
  refine ⟨g, ZFSet.mem_sep.mpr ⟨mem_omegaFunsIn.mpr ⟨hg, hgf⟩, x, hx, fun n hn y hy ↦ hmg hn hy⟩,
    fun ⟨N, hN, hle⟩ ↦ ?_⟩
  obtain ⟨l, hl, hNl, k, hk, -, hfk, hlx⟩ := key N hN _ one_mem_zfNat_two
  have hy := apply_mem_codomain hgf hl
  have hgl := (hmg hl hy).mp
    (pair_apply_mem (isFunction_of_isFunc hgf) ((dom_eq_of_isFunc hgf).symm ▸ hl))
  exact empty_ne_zfNat_one (hxf.2 _ _ _ hgl.1.2 (hlx _ (mem_of_subset_of_mem hy hk
    (hle l hl ((isOrdinal_omega.mem hl).isTransitive _ hNl)) hfk)
      fun h ↦ ZFSet.mem_irrefl _ (hgl.1.1 h)))

end Catch

section Iteration

variable {M : CTM.{u}}

/-- **Small bounding and splitting numbers in countable support iterations.** Let every iterand be
proper and preserve the sets of triples which are closed under shrinking intervals. Then `𝔟 = ℵ₁`
and `𝔰 = ℵ₁` in the extension of a model of CH. -/
theorem csIter_bounding_splitting {κ α p : ZFSet.{u}} {S : CSIterSpec M κ}
    (hCH : CHIn M.carrier) (hproper : CSIterAllProper M S) (hlim : ∀ γ ∈ κ, insert γ γ ∈ κ)
    (hpM : p ∈ M.carrier) (hp : IsTripleCode p)
    (hrow : ∀ γ (hγ : γ ∈ κ) K (hK : IsGeneric (LaverHitting.Successor.stage S hγ) K),
      RowPreservingOn (M.extend _ hK).carrier ((csIterStageQ M S hγ).eval hK) (intervalRows p)
        (shrinking p))
    (hα : α ∈ insert κ κ) {G : Set ZFSet.{u}} (hG : IsGeneric (csIterPoset M S hα) G) :
    BoundingNumberEqAleph1In (M.extend _ hG).carrier ∧
      SplittingNumberEqAleph1In (M.extend _ hG).carrier := by
  have hω : ZFSet.omega.{u} ∈ M.carrier := omega_mem
  have h2 : zfNat.{u} 2 ∈ M.carrier := trans hω (zfNat_mem_omega 2)
  obtain ⟨X, hX, hXc, hXs, hXn⟩ := exists_notMeagre hCH
  have hΦ : Definable2 M.carrier (Constant p) := by unfold Constant Codes; zfdef
  have h := catchesRows_iterate_on hproper hlim (intervalRows_mem hpM) (shrinking_mem hpM)
    (nonemptyRows_intervalRows hp) hrow hα hG (decided_mem hΦ hX) (fun _ hB ↦ closed_of_mem hp hB)
    (catches_decided hΦ hX hXn fun _ hs ↦ constant_dense hp hs)
  have hVW : M.carrier ⊆ (M.extend _ hG).carrier := subset_genericExtension _ hG.one_mem
  have h1 := proper_preserves_aleph1 M _ (csIter_isProper_of_shelahIH S hα
    (csIter_shelah_extension S hproper hα)) hG
  exact ⟨bounding_of_constant hVW h1 hpM hp hX hXc hXs h,
    splitting_of_constant hVW h1 hpM hp hX hXc hXs h⟩

/-- Alternate an iterand which preserves the sets of triples closed under shrinking intervals with
the tree poset. Then `𝔟 = 𝔰 = ℵ₁` in the last model. -/
theorem bounding_splitting_alternate_treePoset {A : CSIterSpec M (aleph2In M.carrier)}
    (hκ : aleph2In M.carrier ∈ M.carrier) (ho : ZFSet.IsOrdinal (aleph2In M.carrier))
    (hCH : CHIn M.carrier) (hA : Supplies A fun N Q ↦ IsPicIn N.carrier Q)
    {p : ZFSet.{u}} (hpM : p ∈ M.carrier) (hp : IsTripleCode p)
    (hAr : Supplies A fun N Q ↦ RowPreservingOn N.carrier Q (intervalRows p) (shrinking p))
    {G : Set ZFSet.{u}} (hG : IsGeneric (csIterPoset M (alternate A (TreePoset.iterSpec M hκ ho))
      (ZFSet.mem_insert _ _)) G) :
    BoundingNumberEqAleph1In (M.extend _ hG).carrier ∧
      SplittingNumberEqAleph1In (M.extend _ hG).carrier := by
  refine csIter_bounding_splitting hCH
    (allPic_alternate hA (supplies_treePoset_isPicIn hκ ho)).proper
    isLimitOrdinal_aleph2In.2.2 hpM hp (fun γ hγ K hK ↦ ?_) (ZFSet.mem_insert _ _) hG
  by_cases he : γ ∈ evens (aleph2In M.carrier)
  · exact mix_of_mem (evens_mem hκ) hAr hγ he hK
  · exact mix_of_notMem (evens_mem hκ) ((supplies_treePoset_rowPreserving hκ ho).mono
      fun _ _ h ↦ RowPreservingFor.on (h (intervalRows p))) hγ he hK

end Iteration

end TopologyByExample.Forcing.ProperPreservation
