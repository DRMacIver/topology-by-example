/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CaptureSymmetry.ProfileFormula
public import TopologyByExample.Forcing.CaptureIteration.Order
public import TopologyByExample.Forcing.CaptureHull.Formula
public import TopologyByExample.Forcing.Internal.HTheta

/-!
# First-order formulas for prediction iterations and `H(θ)`

Provides universe-polymorphic `PureFormula` encodings of:
- `ZFSet.omega`, `cardSuccIn V a`, `powersetIn V A`, `ZFSet.prod A B`, `dom A`,
- `apply f x`, `restrict p i`, `guide p ω`, `IsFunction`, `HasInjectionIn`,
- `CapturePatterns.assignments V D false`, `Coherent`, `patterns V D B false`,
  and `System V D B false`,
- `CaptureIteration.Plan.Valid`, `Plan.pool`, `Plan.Test`, `Plan.Extends`, `Plan.Law`,
  `Plan.Iter`, and `Plan.rel`,
- `IsRegularCardinalIn V θ` and `x ∈ heredCardLtIn V θ`.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureSymmetry

open TransitiveModel PureDelta0 CapturePatterns CaptureIteration CaptureIteration.Plan

/-! ### Basic `PureFormula` building blocks -/

/-- Bounded universal quantifier over ordered pairs in `ρ r` (`envCons y (envCons x ρ)`). -/
theorem pf_ball_pair_mem (r : ℕ) {P : (ℕ → ZFSet.{u}) → Prop} (hP : PureDelta0 P) :
    PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦
      ∀ x y, ZFSet.pair x y ∈ ρ r → P (envCons y (envCons x ρ))) := by
  refine (PureDelta0.bex_pair_mem r hP.not).not.of_iff fun ρ ↦ ?_
  push Not; rfl

/-- Bounded universal quantifier over ordered pairs in `ρ r` for `PureFormula`. -/
theorem pf_all_pair_mem (r : ℕ) {P : Set ZFSet.{u} → (ℕ → ZFSet.{u}) → Prop}
    (hP : PureFormula P) :
    PureFormula (fun T ρ ↦
      ∀ x y, ZFSet.pair x y ∈ ρ r → P T (envCons y (envCons x ρ))) := by
  refine (PureFormula.bex_pair_mem r hP.not).not.of_iff fun _ _ _ _ ↦ ?_
  push Not; rfl

/-- `ρ f` is an injection from `ρ d` into `ρ c`. -/
theorem pf_isInjD0 (d c f : ℕ) :
    PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦ IsInjection (ρ d) (ρ c) (ρ f)) := by
  refine ((isFunc d c f).and (ball d (ball (d + 1) (ball (c + 2)
    ((pair_mem 2 0 (f + 3)).imp ((pair_mem 1 0 (f + 3)).imp (eq 2 1))))))).of_iff fun _ ↦ ?_
  simp only [envCons_zero, envCons_succ, IsInjection]

/-- `HasInjectionIn T (ρ a) (ρ b)`. -/
theorem pf_hasInj (a b : ℕ) :
    PureFormula (fun T : Set ZFSet.{u} ↦ fun ρ ↦ HasInjectionIn T (ρ a) (ρ b)) := by
  refine (PureFormula.ex (pf_isInjD0 (a + 1) (b + 1) 0).toPureFormula).of_iff fun _ _ _ _ ↦ ?_
  simp only [envCons_zero, envCons_succ, HasInjectionIn]

/-- `ρ a = ∅`. -/
theorem pf_isEmpty (a : ℕ) :
    PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦ ρ a = ∅) := by
  refine (bex a (eq 0 0)).not.of_iff fun ρ ↦ ?_
  constructor
  · intro h; ext x; exact ⟨fun hx ↦ (h ⟨x, hx, rfl⟩).elim, fun hx ↦ (ZFSet.notMem_empty _ hx).elim⟩
  · rintro he ⟨x, hx, -⟩; rw [he] at hx; exact ZFSet.notMem_empty _ hx

/-- `ρ b` satisfies the defining property of `cardSuccIn T (ρ a)`. -/
theorem pf_isCardSucc (a b : ℕ) :
    PureFormula (fun T : Set ZFSet.{u} ↦ fun ρ ↦
      ZFSet.IsOrdinal (ρ b) ∧ ¬ HasInjectionIn T (ρ b) (ρ a) ∧
      ∀ x ∈ ρ b, HasInjectionIn T x (ρ a)) := by
  refine ((isOrdinal b).toPureFormula.and
    ((pf_hasInj b a).not.and (PureFormula.ball b (pf_hasInj 0 (a + 1))))).of_iff
      fun _ _ _ _ ↦ ?_
  simp only [envCons_zero, envCons_succ]

/-- For a transitive model `V` and `a ∈ V`, `pf_isCardSucc` characterizes `b = cardSuccIn V a`. -/
theorem cardSucc_spec_iff {V : Set ZFSet.{u}} [TransitiveModel V] {a b : ZFSet.{u}}
    (ha : a ∈ V) :
    (b.IsOrdinal ∧ ¬ HasInjectionIn V b a ∧ ∀ x ∈ b, HasInjectionIn V x a) ↔
      b = cardSuccIn V a := by
  constructor
  · rintro ⟨ho, hnot, hlt⟩
    rcases lt_trichotomy b.rank (cardSuccIn V a).rank with h | h | h
    · have hmem : b ∈ cardSuccIn V a := by
        have := Ordinal.toZFSet_mem_toZFSet_iff.mpr h
        rwa [ho.toZFSet_rank_eq, (isOrdinal_cardSuccIn ha).toZFSet_rank_eq] at this
      exact (hnot (hasInjectionIn_of_mem_cardSuccIn ha hmem)).elim
    · have := congrArg Ordinal.toZFSet h
      rwa [ho.toZFSet_rank_eq, (isOrdinal_cardSuccIn ha).toZFSet_rank_eq] at this
    · have hmem : cardSuccIn V a ∈ b := by
        have := Ordinal.toZFSet_mem_toZFSet_iff.mpr h
        rwa [ho.toZFSet_rank_eq, (isOrdinal_cardSuccIn ha).toZFSet_rank_eq] at this
      exact (not_hasInjectionIn_cardSuccIn ha (hlt _ hmem)).elim
  · rintro rfl
    exact ⟨isOrdinal_cardSuccIn ha, not_hasInjectionIn_cardSuccIn ha,
      fun _ hx ↦ hasInjectionIn_of_mem_cardSuccIn ha hx⟩

/-- `ρ p = ZFSet.prod (ρ a) (ρ b)`. -/
theorem pf_isProd (p a b : ℕ) :
    PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦ ρ p = ZFSet.prod (ρ a) (ρ b)) := by
  refine ((ball p (bex (a + 1) (bex (b + 2) (isPair 1 0 2)))).and
    (ball a (ball (b + 1) (bex (p + 2) (isPair 2 1 0))))).of_iff fun ρ ↦ ?_
  simp only [envCons_zero, envCons_succ]
  constructor
  · rintro ⟨h1, h2⟩
    ext z; rw [ZFSet.mem_prod]
    constructor
    · intro hz; exact h1 z hz
    · rintro ⟨x, hx, y, hy, rfl⟩
      obtain ⟨w, hw, he⟩ := h2 x hx y hy
      exact he ▸ hw
  · intro he; rw [he]
    refine ⟨fun z hz ↦ ZFSet.mem_prod.mp hz,
      fun x hx y hy ↦ ⟨ZFSet.pair x y, ZFSet.pair_mem_prod.mpr ⟨hx, hy⟩, rfl⟩⟩

/-- `ρ s ⊆ ZFSet.prod (ρ a) (ρ b)`. -/
theorem pf_subProd (s a b : ℕ) :
    PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦ ρ s ⊆ ZFSet.prod (ρ a) (ρ b)) :=
  (ball s (bex (a + 1) (bex (b + 2) (isPair 1 0 2)))).of_iff fun ρ ↦ by
    simp only [envCons_zero, envCons_succ]
    exact ⟨fun h z hz ↦ ZFSet.mem_prod.mpr (h z hz),
      fun h z hz ↦ ZFSet.mem_prod.mp (h hz)⟩

/-- `ρ d = dom (ρ a)`. -/
theorem pf_isDom (d a : ℕ) :
    PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦ ρ d = dom (ρ a)) := by
  refine ((ball d (bex_pair_mem (a + 1) (eq 1 2))).and
    (pf_ball_pair_mem a (bex (d + 2) (eq 0 2)))).of_iff fun ρ ↦ ?_
  simp only [envCons_zero, envCons_succ]
  constructor
  · rintro ⟨h1, h2⟩
    ext x; rw [mem_dom]
    constructor
    · intro hx
      obtain ⟨u, v, huv, he⟩ := h1 x hx
      exact ⟨v, he ▸ huv⟩
    · rintro ⟨v, hv⟩
      obtain ⟨x', hx', he⟩ := h2 x v hv
      exact he ▸ hx'
  · intro he; rw [he]
    refine ⟨fun x hx ↦ ?_, fun x v hv ↦ ⟨x, mem_dom.mpr ⟨v, hv⟩, rfl⟩⟩
    obtain ⟨v, hv⟩ := mem_dom.mp hx
    exact ⟨x, v, hv, rfl⟩

/-- `dom (ρ s) ⊆ ρ i`. -/
theorem pf_domSub (s i : ℕ) :
    PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦ dom (ρ s) ⊆ ρ i) :=
  (pf_ball_pair_mem s (mem 1 (i + 2))).of_iff fun ρ ↦ by
    simp only [envCons_zero, envCons_succ]
    exact ⟨fun h x hx ↦ let ⟨v, hv⟩ := mem_dom.mp hx; h x v hv,
      fun h x v hv ↦ h (mem_dom.mpr ⟨v, hv⟩)⟩

/-- `ρ r = restrict (ρ p) (ρ i)`. -/
theorem pf_isRestrict (r p i : ℕ) :
    PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦ ρ r = restrict (ρ p) (ρ i)) := by
  refine ((ball r (bex_pair_mem (p + 1) ((isPair 1 0 2).and (mem 1 (i + 3))))).and
    (pf_ball_pair_mem p ((mem 1 (i + 2)).imp (bex (r + 2) (isPair 2 1 0))))).of_iff fun ρ ↦ ?_
  simp only [envCons_zero, envCons_succ]
  constructor
  · rintro ⟨h1, h2⟩
    ext z; rw [mem_restrict]
    constructor
    · intro hz
      obtain ⟨a, b, h, he, ha⟩ := h1 z hz
      exact ⟨he ▸ h, a, ha, b, he⟩
    · rintro ⟨hz, a, ha, b, rfl⟩
      obtain ⟨w, hw, he⟩ := h2 a b hz ha
      exact he ▸ hw
  · intro he; rw [he]
    refine ⟨fun z hz ↦ ?_, fun a b h ha ↦ ?_⟩
    · obtain ⟨hzp, a, ha, b, rfl⟩ := mem_restrict.mp hz
      exact ⟨a, b, hzp, rfl, ha⟩
    · exact ⟨ZFSet.pair a b, mem_restrict.mpr ⟨h, a, ha, b, rfl⟩, rfl⟩

/-- `ρ a` is a function (set of pairs, single-valued). -/
theorem pf_isFunction (a : ℕ) :
    PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦ IsFunction (ρ a)) := by
  refine ((ball a (bex_pair_mem (a + 1) (isPair 1 0 2))).and
    (pf_ball_pair_mem a (pf_ball_pair_mem (a + 2)
      ((eq 3 1).imp (eq 2 0))))).of_iff fun ρ ↦ ?_
  simp only [envCons_zero, envCons_succ, IsFunction]
  constructor
  · rintro ⟨h1, h2⟩
    refine ⟨fun z hz ↦ ?_, fun x y₁ y₂ hy₁ hy₂ ↦ h2 x y₁ hy₁ x y₂ hy₂ rfl⟩
    obtain ⟨x, y, -, he⟩ := h1 z hz
    exact ⟨x, y, he⟩
  · rintro ⟨h1, h2⟩
    refine ⟨fun z hz ↦ ?_, fun x₁ y₁ hy₁ x₂ y₂ hy₂ he ↦ h2 x₁ y₁ y₂ hy₁ (he ▸ hy₂)⟩
    obtain ⟨x, y, rfl⟩ := h1 z hz
    exact ⟨x, y, hz, rfl⟩

/-- `ρ y = apply (ρ f) (ρ x)` characterized in a transitive class `T`. -/
theorem pf_isApply (y f x : ℕ) :
    PureFormula (fun T : Set ZFSet.{u} ↦ fun ρ ↦
      ∀ z ∈ T, z ∈ ρ y ↔ ∃ b, ZFSet.pair (ρ x) b ∈ ρ f ∧ z ∈ b) := by
  refine (PureFormula.all ((PureDelta0.mem 0 (y + 1)).toPureFormula.iff
    (PureFormula.bex_pair_mem (f + 1)
      ((PureDelta0.eq 1 (x + 3)).and (PureDelta0.mem 2 0)).toPureFormula))).of_iff
      fun _ _ _ _ ↦ ?_
  simp only [envCons_zero, envCons_succ]
  exact forall₂_congr fun _ _ ↦ iff_congr Iff.rfl
    ⟨fun ⟨_, b, h, e, hz⟩ ↦ ⟨b, e ▸ h, hz⟩, fun ⟨b, h, hz⟩ ↦ ⟨_, b, h, rfl, hz⟩⟩

/-- For a transitive model `V` and `y, f, x ∈ V`, `pf_isApply` characterizes `y = apply f x`. -/
theorem isApply_iff {V : Set ZFSet.{u}} [TransitiveModel V] {y f x : ZFSet.{u}}
    (hy : y ∈ V) (hf : f ∈ V) (hx : x ∈ V) :
    (∀ z ∈ V, z ∈ y ↔ ∃ b, ZFSet.pair x b ∈ f ∧ z ∈ b) ↔ y = apply f x := by
  rw [internal_ext hy (apply_mem hf hx)]
  refine forall₂_congr fun z _ ↦ iff_congr Iff.rfl ?_
  rw [apply, ZFSet.mem_sUnion]
  exact ⟨fun ⟨b, hb, hz⟩ ↦ ⟨b, ZFSet.mem_sep.mpr ⟨mem_ran.mpr ⟨_, hb⟩, hb⟩, hz⟩,
    fun ⟨b, hb, hz⟩ ↦ ⟨b, (ZFSet.mem_sep.mp hb).2, hz⟩⟩

/-- `ρ g = guide (ρ p) (ρ w)` (where `ρ w` is the letter set `ω`). -/
theorem pf_isGuide (g p w : ℕ) :
    PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦ ρ g = guide (ρ p) (ρ w)) := by
  let dropPair : ℕ → ℕ := fun | 0 => 0 | 1 => 2 | k + 2 => k + 4
  have hdrop (ξ w₁ n w₂ : ZFSet.{u}) (ρ : ℕ → ZFSet.{u}) :
      envCons ξ (envCons w₁ (envCons n (envCons w₂ ρ))) ∘ dropPair =
        envCons ξ (envCons n ρ) := by
    funext k; rcases k with _ | _ | k <;> rfl
  have hmem_pair (e : ℕ) (P : (ℕ → ZFSet.{u}) → Prop) (hP : PureDelta0 P) :
      PureDelta0 (fun ρ ↦ ∀ n ξ, ρ e = ZFSet.pair n ξ → P (envCons ξ (envCons n ρ))) := by
    refine (bex e (bex 0 (bex (e + 2) (bex 0
      ((isPair 2 0 (e + 4)).and (hP.reindex dropPair).not))))).not.of_iff fun ρ ↦ ?_
    simp only [envCons_zero, envCons_succ, hdrop]
    constructor
    · intro h n ξ he
      exact of_not_not fun hn ↦ h ⟨{n}, he ▸ ZFSet.mem_pair.mpr (.inl rfl),
        n, ZFSet.mem_singleton.mpr rfl,
        {n, ξ}, he ▸ ZFSet.mem_pair.mpr (.inr rfl),
        ξ, ZFSet.mem_pair.mpr (.inr rfl), he, hn⟩
    · rintro h ⟨_, -, n, -, _, -, ξ, -, he, hn⟩
      exact hn (h n ξ he)
  have hbex_pair (e : ℕ) (P : (ℕ → ZFSet.{u}) → Prop) (hP : PureDelta0 P) :
      PureDelta0 (fun ρ ↦ ∃ n ξ, ρ e = ZFSet.pair n ξ ∧ P (envCons ξ (envCons n ρ))) := by
    refine (bex e (bex 0 (bex (e + 2) (bex 0
      ((isPair 2 0 (e + 4)).and (hP.reindex dropPair)))))).of_iff fun ρ ↦ ?_
    simp only [envCons_zero, envCons_succ, hdrop]
    constructor
    · rintro ⟨_, -, n, -, _, -, ξ, -, he, hp⟩; exact ⟨n, ξ, he, hp⟩
    · rintro ⟨n, ξ, he, hp⟩
      exact ⟨{n}, he ▸ ZFSet.mem_pair.mpr (.inl rfl),
        n, ZFSet.mem_singleton.mpr rfl,
        {n, ξ}, he ▸ ZFSet.mem_pair.mpr (.inr rfl),
        ξ, ZFSet.mem_pair.mpr (.inr rfl), he, hp⟩
  refine ((ball g (bex_pair_mem (p + 1) (hbex_pair 0 _
    ((mem 1 (w + 5)).and (isPair 3 1 4))))).and
    (pf_ball_pair_mem p (hmem_pair 0 _ ((mem 1 (w + 4)).imp
      (bex (g + 4) (isPair 4 2 0)))))).of_iff fun ρ ↦ ?_
  simp only [envCons_zero, envCons_succ]
  constructor
  · rintro ⟨h1, h2⟩
    ext z
    constructor
    · intro hz
      obtain ⟨i, e, hie, n, ξ, he, hn, hzn⟩ := h1 z hz
      rw [hzn]
      exact pair_mem_guide.mpr ⟨hn, ξ, he ▸ hie⟩
    · intro hz
      obtain ⟨i, -, n, -, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
      obtain ⟨hn, ξ, h⟩ := pair_mem_guide.mp hz
      obtain ⟨z', hz', he⟩ := h2 i (ZFSet.pair n ξ) h n ξ rfl hn
      exact he ▸ hz'
  · intro he; rw [he]
    refine ⟨fun z hz ↦ ?_, fun i e hie n ξ he hn ↦ ?_⟩
    · obtain ⟨i, -, n, hn, rfl, ξ, h⟩ := ZFSet.mem_pairSep.mp hz
      exact ⟨i, ZFSet.pair n ξ, h, n, ξ, rfl, hn, rfl⟩
    · exact ⟨ZFSet.pair i n, pair_mem_guide.mpr ⟨hn, ξ, he ▸ hie⟩, rfl⟩

/-- `ρ P = powersetIn T (ρ a)` (on elements of `T`). -/
theorem pf_isPow (a P : ℕ) :
    PureFormula (fun T : Set ZFSet.{u} ↦ fun ρ ↦
      ∀ x ∈ T, x ∈ ρ P ↔ x ⊆ ρ a) := by
  have h1 : PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦ ρ 0 ∈ ρ (P + 1)) := PureDelta0.mem 0 (P + 1)
  have h2 : PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦ ρ 0 ⊆ ρ (a + 1)) := PureDelta0.subset 0 (a + 1)
  refine (PureFormula.all (h1.iff h2).toPureFormula).of_iff fun _ _ _ _ ↦ ?_
  simp only [envCons_zero, envCons_succ]

/-! ### Formulas for `assignments`, `Coherent`, `patterns`, `System` -/

/-- `ρ s` is a partial assignment on `ρ D` with alphabet `ρ w`, witnessed in `T`. -/
def IsAssAt (T : Set ZFSet.{u}) (w D s : ZFSet.{u}) : Prop :=
  s ⊆ ZFSet.prod D w ∧ IsFunction s ∧ ∃ d ∈ T, d = dom s ∧ HasInjectionIn T d w

/-- `PureFormula` encoding of `IsAssAt`. -/
theorem pf_isAss (w D s : ℕ) :
    PureFormula (fun T : Set ZFSet.{u} ↦ fun ρ ↦ IsAssAt T (ρ w) (ρ D) (ρ s)) := by
  refine ((pf_subProd s D w).toPureFormula.and ((pf_isFunction s).toPureFormula.and
    (PureFormula.ex ((pf_isDom 0 (s + 1)).toPureFormula.and (pf_hasInj 0 (w + 1)))))).of_iff
      fun _ _ _ _ ↦ ?_
  simp only [envCons_zero, envCons_succ, IsAssAt]

/-- Characterization of `IsAssAt` in a transitive model. -/
theorem isAssAt_iff {V : Set ZFSet.{u}} [TransitiveModel V] {D s : ZFSet.{u}}
    (hD : D ∈ V) (hs : s ∈ V) :
    IsAssAt V ZFSet.omega D s ↔ s ∈ assignments V D false := by
  rw [mem_assignments hD]
  exact ⟨fun ⟨h1, h2, _, _, hd, h3⟩ ↦ ⟨hs, h1, h2, hd ▸ h3⟩,
    fun ⟨_, h1, h2, h3⟩ ↦ ⟨h1, h2, dom s, dom_mem hs, rfl, h3⟩⟩

/-- Finite disagreement (internal coherence) of two assignments `s, t` on `D`. -/
def CohAt (T : Set ZFSet.{u}) (w D s t : ZFSet.{u}) : Prop :=
  ∃ n ∈ w, ∃ g ∈ T, ZFSet.IsFunc n D g ∧
    ∀ i ∈ D, (∀ k ∈ n, ¬ ZFSet.pair k i ∈ g) →
      ∀ j ∈ w, ∀ k ∈ w, ZFSet.pair i j ∈ s → ZFSet.pair i k ∈ t → j = k

/-- `PureFormula` encoding of `CohAt`. -/
theorem pf_coh (w D s t : ℕ) :
    PureFormula (fun T : Set ZFSet.{u} ↦ fun ρ ↦ CohAt T (ρ w) (ρ D) (ρ s) (ρ t)) := by
  have hbody : PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦
      ∀ i ∈ ρ (D + 2), (∀ k ∈ ρ 1, ¬ ZFSet.pair k i ∈ ρ 0) →
        ∀ j ∈ ρ (w + 2), ∀ k ∈ ρ (w + 2),
          ZFSet.pair i j ∈ ρ (s + 2) → ZFSet.pair i k ∈ ρ (t + 2) → j = k) := by
    refine (ball (D + 2) ((ball 2 (pair_mem 0 1 2).not).imp
      (ball (w + 3) (ball (w + 4) ((pair_mem 2 1 (s + 5)).imp
        ((pair_mem 2 0 (t + 5)).imp (eq 1 0))))))).of_iff fun _ ↦ ?_
    simp only [envCons_zero, envCons_succ]
  refine (PureFormula.bex w (PureFormula.ex
    ((isFunc 1 (D + 2) 0).and hbody).toPureFormula)).of_iff fun _ _ _ _ ↦ ?_
  simp only [envCons_zero, envCons_succ, CohAt]

/-- Every finite subset of a transitive model is covered by an internal surjection from `n ∈ ω`. -/
private theorem exists_fin_surj {V : Set ZFSet.{u}} [TransitiveModel V] {E : ZFSet.{u}}
    (hE : E ∈ V) (hfin : Set.Finite {x | x ∈ E}) :
    ∃ n ∈ ZFSet.omega.{u}, ∃ g ∈ V, ZFSet.IsFunc n E g ∧
      ∀ e ∈ E, ∃ k ∈ n, ZFSet.pair k e ∈ g := by
  suffices h : ∀ S : Set ZFSet.{u}, S.Finite → ∀ E : ZFSet.{u}, E ∈ V →
      (∀ x, x ∈ E ↔ x ∈ S) →
      ∃ n ∈ ZFSet.omega.{u}, ∃ g ∈ V, ZFSet.IsFunc n E g ∧
        ∀ e ∈ E, ∃ k ∈ n, ZFSet.pair k e ∈ g from h {x | x ∈ E} hfin E hE fun _ ↦ Iff.rfl
  intro S hS
  refine Set.Finite.induction_on S hS ?_ ?_
  · intro E _ hES
    have he : E = ∅ := by ext x; simp [hES]
    rw [he]
    exact ⟨∅, ZFSet.omega_zero, ∅, empty_mem V,
      ⟨fun _ h ↦ (ZFSet.notMem_empty _ h).elim, fun _ h ↦ (ZFSet.notMem_empty _ h).elim⟩,
      fun _ h ↦ (ZFSet.notMem_empty _ h).elim⟩
  · intro a s has _ ih E hEV hES
    let E' := ZFSet.sep (· ≠ a) E
    have hE'V : E' ∈ V := sep_mem_of_definable (by
      have haV := TransitiveModel.trans hEV ((hES a).mpr (Set.mem_insert a s))
      zfdef) hEV
    have hE's : ∀ x, x ∈ E' ↔ x ∈ s := fun x ↦ by
      rw [ZFSet.mem_sep, hES]
      exact ⟨fun ⟨hx, hne⟩ ↦ hx.resolve_left hne, fun hx ↦ ⟨.inr hx, fun h ↦ has (h ▸ hx)⟩⟩
    obtain ⟨n, hn, g, hgV, hgfunc, hgsurj⟩ := ih E' hE'V hE's
    have haV : a ∈ V := TransitiveModel.trans hEV ((hES a).mpr (Set.mem_insert a s))
    let g' := insert (ZFSet.pair n a) g
    have hg'V : g' ∈ V := insert_mem (pair_mem (trans omega_mem hn) haV) hgV
    refine ⟨insert n n, ZFSet.omega_succ hn, g', hg'V, ?_, ?_⟩
    · refine ⟨fun z hz ↦ ?_, fun k hk ↦ ?_⟩
      · rcases ZFSet.mem_insert_iff.mp hz with rfl | hz
        · exact ZFSet.pair_mem_prod.mpr ⟨ZFSet.mem_insert n n, (hES a).mpr (Set.mem_insert a s)⟩
        · obtain ⟨k, hk, e, he, rfl⟩ := ZFSet.mem_prod.mp (hgfunc.1 hz)
          exact ZFSet.pair_mem_prod.mpr
            ⟨ZFSet.mem_insert_of_mem n hk, (ZFSet.mem_sep.mp he).1⟩
      · rcases ZFSet.mem_insert_iff.mp hk with rfl | hk
        · refine ⟨a, ZFSet.mem_insert _ _, fun b hb ↦ ?_⟩
          rcases ZFSet.mem_insert_iff.mp hb with hb | hb
          · exact (ZFSet.pair_inj.mp hb).2
          · exact (ZFSet.mem_irrefl _
              (ZFSet.pair_mem_prod.mp (hgfunc.1 hb)).1).elim
        · obtain ⟨b, hb, huniq⟩ := hgfunc.2 k hk
          refine ⟨b, ZFSet.mem_insert_of_mem _ hb, fun c hc ↦ ?_⟩
          rcases ZFSet.mem_insert_iff.mp hc with hc | hc
          · exact ((ZFSet.mem_irrefl k) ((ZFSet.pair_inj.mp hc).1 ▸ hk)).elim
          · exact huniq c hc
    · intro e he
      rcases (hES e).mp he with rfl | hes
      · exact ⟨n, ZFSet.mem_insert _ _, ZFSet.mem_insert _ _⟩
      · obtain ⟨k, hk, hke⟩ := hgsurj e ((hE's e).mpr hes)
        exact ⟨k, ZFSet.mem_insert_of_mem _ hk, ZFSet.mem_insert_of_mem _ hke⟩

/-- `CohAt` coincides with `Coherent` on assignments in any transitive model. -/
theorem cohAt_iff {V : Set ZFSet.{u}} [TransitiveModel V] {D s t : ZFSet.{u}}
    (hD : D ∈ V) (hs : s ∈ assignments V D false) (ht : t ∈ assignments V D false) :
    CohAt V ZFSet.omega D s t ↔ Coherent s t := by
  have hco := coherentIn_iff hD hs ht
  rw [← hco]
  constructor
  · rintro ⟨n, hn, g, hgV, hgfunc, hagree⟩
    let E := ran g
    have hEm : E ∈ V := ran_mem hgV
    have hEsub : E ⊆ D := fun i hi ↦ by
      obtain ⟨k, hk⟩ := mem_ran.mp hi
      exact (ZFSet.pair_mem_prod.mp (hgfunc.1 hk)).2
    have hEfin : Set.Finite {x | x ∈ E} := by
      have hfin : Set.Finite {k | k ∈ n} := by
        obtain ⟨m, rfl⟩ := mem_omega_iff.mp hn
        clear hagree hgfunc hgV hEm hEsub E g
        induction m with
        | zero => simp [zfNat]
        | succ m ih =>
          change Set.Finite {k | k ∈ insert (zfNat m) (zfNat m)}
          have heq : {k | k ∈ insert (zfNat m) (zfNat m)} =
              insert (zfNat m) {k | k ∈ zfNat m} := by
            ext k; simp [ZFSet.mem_insert_iff]
          rw [heq]; exact (ih (zfNat_mem_omega m)).insert _
      refine (hfin.image (fun k ↦ apply g k)).subset fun i hi ↦ ?_
      obtain ⟨k, hk⟩ := mem_ran.mp hi
      exact ⟨k, (ZFSet.pair_mem_prod.mp (hgfunc.1 hk)).1,
        apply_eq_of_mem (isFunction_of_isFunc hgfunc) hk⟩
    refine ⟨E, (mem_finSubsetsIn_iff hD).mpr ⟨hEsub, hEfin⟩, ?_⟩
    intro i hi hni j _ k _ hjs hkt
    have hng : ∀ m ∈ n, ¬ ZFSet.pair m i ∈ g := fun m _ hm ↦ hni (mem_ran.mpr ⟨m, hm⟩)
    have hjo := (ZFSet.pair_mem_prod.mp (((mem_assignments hD).mp hs).2.1 hjs)).2
    have hko := (ZFSet.pair_mem_prod.mp (((mem_assignments hD).mp ht).2.1 hkt)).2
    exact hagree i hi hng j hjo k hko hjs hkt
  · rintro ⟨E, hE, hagree⟩
    obtain ⟨hEsub, hEfin⟩ := (mem_finSubsetsIn_iff hD).mp hE
    have hEm : E ∈ V := trans (b3FinSubsetsIn_mem hD) hE
    obtain ⟨n, hn, g, hgV, hgfunc, hgsurj⟩ := exists_fin_surj hEm hEfin
    have hgD : ZFSet.IsFunc n D g :=
      ⟨fun z hz ↦ by
        obtain ⟨k, hk, e, he, rfl⟩ := ZFSet.mem_prod.mp (hgfunc.1 hz)
        exact ZFSet.pair_mem_prod.mpr ⟨hk, hEsub he⟩, hgfunc.2⟩
    refine ⟨n, hn, g, hgV, hgD, fun i hi hng j hj k hk hjs hkt ↦ ?_⟩
    refine hagree i hi (fun hiE ↦ ?_) j (omega_subset_aleph1In hj)
      k (omega_subset_aleph1In hk) hjs hkt
    obtain ⟨m, hm, hmi⟩ := hgsurj i hiE
    exact hng m hm hmi

/-- `ρ s` is a pattern for `(ρ D, ρ B)`. -/
def IsPatAt (T : Set ZFSet.{u}) (w D B s : ZFSet.{u}) : Prop :=
  IsAssAt T w D s ∧ ∀ t ∈ B, CohAt T w D s t

/-- `PureFormula` encoding of `IsPatAt`. -/
theorem pf_isPat (w D B s : ℕ) :
    PureFormula (fun T : Set ZFSet.{u} ↦ fun ρ ↦ IsPatAt T (ρ w) (ρ D) (ρ B) (ρ s)) := by
  refine ((pf_isAss w D s).and (PureFormula.ball B
    (pf_coh (w + 1) (D + 1) (s + 1) 0))).of_iff fun _ _ _ _ ↦ ?_
  simp only [envCons_zero, envCons_succ, IsPatAt]

/-- `IsPatAt` coincides with `s ∈ patterns V D B false` when `B ⊆ assignments V D false`. -/
theorem isPatAt_iff {V : Set ZFSet.{u}} [TransitiveModel V] {D B s : ZFSet.{u}}
    (hD : D ∈ V) (hBsub : B ⊆ assignments V D false) (hs : s ∈ V) :
    IsPatAt V ZFSet.omega D B s ↔ s ∈ patterns V D B false := by
  rw [IsPatAt, isAssAt_iff hD hs, patterns, ZFSet.mem_sep]
  refine and_congr_right fun hsa ↦ forall₂_congr fun t ht ↦ ?_
  rw [cohAt_iff hD hsa (hBsub ht), coherentIn_iff hD hsa (hBsub ht)]

/-- `ρ B` forms a `System T (ρ D) (ρ B) false`. -/
def IsSysAt (T : Set ZFSet.{u}) (w D B : ZFSet.{u}) : Prop :=
  (∀ s ∈ B, IsAssAt T w D s) ∧
  (∀ s ∈ B, ∀ t ∈ B, CohAt T w D s t) ∧
  (∀ X ∈ T, X ⊆ D → HasInjectionIn T X w → ∃ s ∈ B, X ⊆ dom s)

/-- `PureFormula` encoding of `IsSysAt`. -/
theorem pf_isSys (w D B : ℕ) :
    PureFormula (fun T : Set ZFSet.{u} ↦ fun ρ ↦ IsSysAt T (ρ w) (ρ D) (ρ B)) := by
  have hcov : PureFormula (fun T : Set ZFSet.{u} ↦ fun ρ ↦
      ∀ X ∈ T, X ⊆ ρ D → HasInjectionIn T X (ρ w) → ∃ s ∈ ρ B, X ⊆ dom s) := by
    refine (PureFormula.all ((PureDelta0.subset 0 (D + 1)).toPureFormula.imp
      ((pf_hasInj 0 (w + 1)).imp (PureFormula.bex (B + 1)
        ((PureDelta0.ball 1
          (PureDelta0.bex_pair_mem 1 (PureDelta0.eq 1 2))).toPureFormula))))).of_iff
      fun _ _ _ _ ↦ ?_
    simp only [envCons_zero, envCons_succ]
    refine forall₂_congr fun X _ ↦ imp_congr_right fun _ ↦ imp_congr_right fun _ ↦
      exists_congr fun s ↦ and_congr_right fun _ ↦ ?_
    constructor
    · intro h x hx; obtain ⟨u, v, huv, rfl⟩ := h x hx; exact mem_dom.mpr ⟨v, huv⟩
    · intro h x hx; obtain ⟨v, hv⟩ := mem_dom.mp (h hx); exact ⟨x, v, hv, rfl⟩
  refine ((PureFormula.ball B (pf_isAss (w + 1) (D + 1) 0)).and
    ((PureFormula.ball B (PureFormula.ball (B + 1)
      (pf_coh (w + 2) (D + 2) 1 0))).and hcov)).of_iff fun _ _ _ _ ↦ ?_
  simp only [envCons_zero, envCons_succ, IsSysAt]

/-- `IsSysAt` characterizes `System V D B false` in any transitive model. -/
theorem isSysAt_iff {V : Set ZFSet.{u}} [TransitiveModel V] {D B : ZFSet.{u}}
    (hD : D ∈ V) (hB : B ∈ V) :
    IsSysAt V ZFSet.omega D B ↔ System V D B false := by
  constructor
  · rintro ⟨hsub, hcoh, hcov⟩
    have hsub' : B ⊆ assignments V D false := fun s hs ↦
      (isAssAt_iff hD (trans hB hs)).mp (hsub s hs)
    exact ⟨hD, hB, hsub', fun s hs t ht ↦ (cohAt_iff hD (hsub' hs) (hsub' ht)).mp (hcoh s hs t ht),
      hcov⟩
  · intro S
    exact ⟨fun s hs ↦ (isAssAt_iff hD (trans hB hs)).mpr (S.sub hs),
      fun s hs t ht ↦ (cohAt_iff hD (S.sub hs) (S.sub ht)).mpr (S.coh s hs t ht), S.cover⟩

/-! ### Formulas for `Plan.Valid`, `Plan.Law`, `Plan.Iter`, `Plan.rel` -/

/-- `ρ p` is a valid condition over `(ρ D, ρ B)` through cut `ρ i`, with `ρ E = ω × ω₁`. -/
def IsValidAt (T : Set ZFSet.{u}) (w E D B i p : ZFSet.{u}) : Prop :=
  p ⊆ ZFSet.prod D E ∧ IsFunction p ∧ dom p ⊆ i ∧
  ∃ g ∈ T, g = guide p w ∧ IsPatAt T w D B g

/-- `PureFormula` encoding of `IsValidAt`. -/
theorem pf_isValid (w E D B i p : ℕ) :
    PureFormula (fun T : Set ZFSet.{u} ↦ fun ρ ↦
      IsValidAt T (ρ w) (ρ E) (ρ D) (ρ B) (ρ i) (ρ p)) := by
  refine ((pf_subProd p D E).toPureFormula.and ((pf_isFunction p).toPureFormula.and
    ((pf_domSub p i).toPureFormula.and
      (PureFormula.ex ((pf_isGuide 0 (p + 1) (w + 1)).toPureFormula.and
        (pf_isPat (w + 1) (D + 1) (B + 1) 0)))))).of_iff fun _ _ _ _ ↦ ?_
  simp only [envCons_zero, envCons_succ, IsValidAt]

/-- `IsValidAt` characterizes `C.Valid i p` in any transitive model. -/
theorem isValidAt_iff {V : Set ZFSet.{u}} [TransitiveModel V] {C : Plan V false}
    {i p : ZFSet.{u}} (hp : p ∈ V) :
    IsValidAt V ZFSet.omega (entries V false) C.κ C.B i p ↔ C.Valid i p := by
  constructor
  · rintro ⟨h1, h2, h3, g, hgV, rfl, hpat⟩
    exact ⟨hp, h1, h2, h3, (isPatAt_iff C.sys.coords C.sys.sub hgV).mp hpat⟩
  · intro hv
    have hgV : guide p C.indices ∈ V := guideOn_mem C.indices_mem hp
    exact ⟨hv.sub, hv.fn, hv.bound, guide p C.indices, hgV, rfl,
      (isPatAt_iff C.sys.coords C.sys.sub hgV).mpr hv.pattern⟩

/-- `Test f j p e e'` expressed via `apply`. -/
def TestAt (T : Set ZFSet.{u}) (f j p e e' : ZFSet.{u}) : Prop :=
  ∃ r ∈ T, (∀ z ∈ T, z ∈ r ↔ ∃ b, ZFSet.pair j b ∈ f ∧ z ∈ b) ∧
    ZFSet.pair p (ZFSet.pair e e') ∈ r

/-- `PureFormula` encoding of `TestAt`. -/
theorem pf_test (f j p e e' : ℕ) :
    PureFormula (fun T : Set ZFSet.{u} ↦ fun ρ ↦
      TestAt T (ρ f) (ρ j) (ρ p) (ρ e) (ρ e')) := by
  have hp : PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦
      ZFSet.pair (ρ (p + 1)) (ZFSet.pair (ρ (e + 1)) (ρ (e' + 1))) ∈ ρ 0) :=
    (bex_pair_mem 0 ((eq 1 (p + 3)).and (isPair (e + 3) (e' + 3) 0))).of_iff fun ρ ↦ by
      simp only [envCons_zero, envCons_succ]
      exact ⟨fun ⟨a, b, h, ha, hb⟩ ↦ by rwa [ha, hb] at h,
        fun h ↦ ⟨_, _, h, rfl, rfl⟩⟩
  refine (PureFormula.ex ((pf_isApply 0 (f + 1) (j + 1)).and hp.toPureFormula)).of_iff
    fun _ _ _ _ ↦ ?_
  simp only [envCons_zero, envCons_succ, TestAt]

/-- `TestAt` coincides with `Plan.Test` in any transitive model. -/
theorem testAt_iff {V : Set ZFSet.{u}} [TransitiveModel V] {f j p e e' : ZFSet.{u}}
    (hf : f ∈ V) (hj : j ∈ V) :
    TestAt V f j p e e' ↔ Test f j p e e' := by
  constructor
  · rintro ⟨r, hrV, hr, hmem⟩
    rwa [(isApply_iff hrV hf hj).mp hr] at hmem
  · intro h
    exact ⟨apply f j, apply_mem hf hj, (isApply_iff (apply_mem hf hj) hf hj).mpr rfl, h⟩

/-- `Extends f p q` expressed via `TestAt`, `restrict`, and `apply`. -/
def ExtAt (T : Set ZFSet.{u}) (f p q : ZFSet.{u}) : Prop :=
  (∀ j v, ZFSet.pair j v ∈ q → ∃ w, ZFSet.pair j w ∈ p) ∧
  ∀ j v, ZFSet.pair j v ∈ q →
    ∃ r ∈ T, r = restrict p j ∧
    ∃ u ∈ T, (∀ z ∈ T, z ∈ u ↔ ∃ b, ZFSet.pair j b ∈ p ∧ z ∈ b) ∧
    TestAt T f j r u v

/-- `PureFormula` encoding of `ExtAt`. -/
theorem pf_ext (f p q : ℕ) :
    PureFormula (fun T : Set ZFSet.{u} ↦ fun ρ ↦ ExtAt T (ρ f) (ρ p) (ρ q)) := by
  have hdom : PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦
      ∀ j v, ZFSet.pair j v ∈ ρ q → ∃ w, ZFSet.pair j w ∈ ρ p) :=
    (pf_ball_pair_mem q (bex_pair_mem (p + 2) (eq 1 3))).of_iff fun ρ ↦ by
      simp only [envCons_zero, envCons_succ]
      exact forall₂_congr fun j _ ↦ imp_congr_right fun _ ↦
        ⟨fun ⟨a, w, h, ha⟩ ↦ ⟨w, by
            have hja : a = j := ha
            exact hja ▸ h⟩,
          fun ⟨w, h⟩ ↦ ⟨j, w, h, rfl⟩⟩
  have hbody : PureFormula (fun T : Set ZFSet.{u} ↦ fun ρ ↦
      ∃ r ∈ T, r = restrict (ρ (p + 2)) (ρ 1) ∧
      ∃ u ∈ T, (∀ z ∈ T, z ∈ u ↔ ∃ b, ZFSet.pair (ρ 1) b ∈ ρ (p + 2) ∧ z ∈ b) ∧
      TestAt T (ρ (f + 2)) (ρ 1) r u (ρ 0)) :=
    (PureFormula.ex ((pf_isRestrict 0 (p + 3) 2).toPureFormula.and
      (PureFormula.ex ((pf_isApply 0 (p + 4) 3).and
        (pf_test (f + 4) 3 1 0 2))))).of_iff fun _ _ _ _ ↦ by
      simp only [envCons_zero, envCons_succ]
  refine (hdom.toPureFormula.and (pf_all_pair_mem q hbody)).of_iff fun _ _ _ _ ↦ ?_
  simp only [envCons_zero, envCons_succ, ExtAt]

/-- `ExtAt` coincides with `Plan.Extends` on functions in any transitive model. -/
theorem extAt_iff {V : Set ZFSet.{u}} [TransitiveModel V] {f p q : ZFSet.{u}}
    (hf : f ∈ V) (hp : p ∈ V) (hq : q ∈ V) (_hpf : IsFunction p) (hqf : IsFunction q) :
    ExtAt V f p q ↔ Extends f p q := by
  constructor
  · rintro ⟨hd, hbody⟩
    refine ⟨fun j hj ↦ ?_, fun j hj ↦ ?_⟩
    · obtain ⟨v, hv⟩ := mem_dom.mp hj
      obtain ⟨w, hw⟩ := hd j v hv
      exact mem_dom.mpr ⟨w, hw⟩
    · obtain ⟨v, hv⟩ := mem_dom.mp hj
      obtain ⟨r, -, rfl, u, huV, hu, htest⟩ := hbody j v hv
      have hjV : j ∈ V := trans (trans (trans hq hv) (ZFSet.mem_pair.mpr (.inl rfl)))
        (ZFSet.mem_singleton.mpr rfl)
      rw [apply_eq_of_mem hqf hv, ← (isApply_iff huV hp hjV).mp hu]
      exact (testAt_iff hf hjV).mp htest
  · rintro ⟨hd, hbody⟩
    refine ⟨fun j v hv ↦ mem_dom.mp (hd (mem_dom.mpr ⟨v, hv⟩)), fun j v hv ↦ ?_⟩
    have hjV : j ∈ V := trans (trans (trans hq hv) (ZFSet.mem_pair.mpr (.inl rfl)))
      (ZFSet.mem_singleton.mpr rfl)
    have hjd : j ∈ dom q := mem_dom.mpr ⟨v, hv⟩
    refine ⟨restrict p j, restrict_mem hp hjV, rfl, apply p j, apply_mem hp hjV,
      (isApply_iff (apply_mem hp hjV) hp hjV).mpr rfl, ?_⟩
    rw [← apply_eq_of_mem hqf hv]
    exact (testAt_iff hf hjV).mpr (hbody j hjd)

/-- `Plan.Law` expressed using `PureFormula`-friendly predicates. -/
def LawAt (T : Set ZFSet.{u}) (w a₁ E D B f j : ZFSet.{u}) : Prop :=
  (∀ u ∈ T, IsValidAt T w E D B j u → ∀ e ∈ E, TestAt T f j u e e) ∧
  (∀ u ∈ T, IsValidAt T w E D B j u → ∀ e ∈ E, ∀ e' ∈ E, ∀ e'' ∈ E,
    TestAt T f j u e e' → TestAt T f j u e' e'' → TestAt T f j u e e'') ∧
  (∀ u ∈ T, ∀ v ∈ T, IsValidAt T w E D B j u → IsValidAt T w E D B j v → ExtAt T f u v →
    ∀ e ∈ E, ∀ e' ∈ E, TestAt T f j v e e' → TestAt T f j u e e') ∧
  (∀ n ∈ w, ∀ ξ ∈ a₁, ∀ η ∈ a₁, ∃ ζ ∈ a₁,
    ∀ u ∈ T, IsValidAt T w E D B j u →
      (∃ p₁ ∈ E, ∃ p₂ ∈ E, p₁ = ZFSet.pair n ζ ∧ p₂ = ZFSet.pair n ξ ∧ TestAt T f j u p₁ p₂) ∧
      (∃ p₁ ∈ E, ∃ p₂ ∈ E, p₁ = ZFSet.pair n ζ ∧ p₂ = ZFSet.pair n η ∧ TestAt T f j u p₁ p₂))

/-- `PureFormula` encoding of `LawAt`. -/
theorem pf_law (w a₁ E D B f j : ℕ) :
    PureFormula (fun T : Set ZFSet.{u} ↦ fun ρ ↦
      LawAt T (ρ w) (ρ a₁) (ρ E) (ρ D) (ρ B) (ρ f) (ρ j)) := by
  have h1 := PureFormula.all ((pf_isValid (w + 1) (E + 1) (D + 1) (B + 1) (j + 1) 0).imp
    (PureFormula.ball (E + 1) (pf_test (f + 2) (j + 2) 1 0 0)))
  have h2 := PureFormula.all ((pf_isValid (w + 1) (E + 1) (D + 1) (B + 1) (j + 1) 0).imp
    (PureFormula.ball (E + 1) (PureFormula.ball (E + 2) (PureFormula.ball (E + 3)
      ((pf_test (f + 4) (j + 4) 3 2 1).imp
        ((pf_test (f + 4) (j + 4) 3 1 0).imp (pf_test (f + 4) (j + 4) 3 2 0)))))))
  have h3 := PureFormula.all (PureFormula.all
    ((pf_isValid (w + 2) (E + 2) (D + 2) (B + 2) (j + 2) 1).imp
      ((pf_isValid (w + 2) (E + 2) (D + 2) (B + 2) (j + 2) 0).imp
        ((pf_ext (f + 2) 1 0).imp
          (PureFormula.ball (E + 2) (PureFormula.ball (E + 3)
            ((pf_test (f + 4) (j + 4) 2 1 0).imp (pf_test (f + 4) (j + 4) 3 1 0))))))))
  have h4 := PureFormula.ball w (PureFormula.ball (a₁ + 1) (PureFormula.ball (a₁ + 2)
    (PureFormula.bex (a₁ + 3) (PureFormula.all
      ((pf_isValid (w + 5) (E + 5) (D + 5) (B + 5) (j + 5) 0).imp
        ((PureFormula.bex (E + 5) (PureFormula.bex (E + 6)
          ((isPair 6 3 1).toPureFormula.and
            ((isPair 6 5 0).toPureFormula.and (pf_test (f + 7) (j + 7) 2 1 0))))).and
          (PureFormula.bex (E + 5) (PureFormula.bex (E + 6)
            ((isPair 6 3 1).toPureFormula.and
              ((isPair 6 4 0).toPureFormula.and (pf_test (f + 7) (j + 7) 2 1 0)))))))))))
  refine (h1.and (h2.and (h3.and h4))).of_iff fun _ _ _ _ ↦ ?_
  simp only [envCons_zero, envCons_succ, LawAt]

/-- `LawAt` coincides with `Plan.Law` in any transitive model. -/
theorem lawAt_iff {V : Set ZFSet.{u}} [TransitiveModel V] {C : Plan V false}
    {f j : ZFSet.{u}} (hf : f ∈ V) (hj : j ∈ V) :
    LawAt V ZFSet.omega (aleph1In V) (entries V false) C.κ C.B f j ↔ C.Law f j := by
  constructor
  · rintro ⟨h1, h2, h3, h4⟩
    refine ⟨?_, ?_, ?_, ?_⟩
    · intro u e hu he
      exact (testAt_iff hf hj).mp (h1 u hu.mem ((isValidAt_iff hu.mem).mpr hu) e he)
    · intro u e e' e'' hu he he' he'' hab hbc
      exact (testAt_iff hf hj).mp (h2 u hu.mem ((isValidAt_iff hu.mem).mpr hu)
        e he e' he' e'' he'' ((testAt_iff hf hj).mpr hab) ((testAt_iff hf hj).mpr hbc))
    · intro u v e e' hu hv huv he he' hve
      exact (testAt_iff hf hj).mp (h3 u hu.mem v hv.mem ((isValidAt_iff hu.mem).mpr hu)
        ((isValidAt_iff hv.mem).mpr hv)
        ((extAt_iff hf hu.mem hv.mem hu.fn hv.fn).mpr huv)
        e he e' he' ((testAt_iff hf hj).mpr hve))
    · intro n ξ η hn hξ hη
      obtain ⟨ζ, hζ, hu⟩ := h4 n hn ξ hξ η hη
      refine ⟨ζ, hζ, fun u huP ↦ ?_⟩
      have huv := mem_pool.mp huP
      obtain ⟨⟨_, _, _, _, rfl, rfl, ht1⟩, ⟨_, _, _, _, rfl, rfl, ht2⟩⟩ :=
        hu u huv.mem ((isValidAt_iff huv.mem).mpr huv)
      exact ⟨(testAt_iff hf hj).mp ht1, (testAt_iff hf hj).mp ht2⟩
  · intro L
    refine ⟨?_, ?_, ?_, ?_⟩
    · intro u huV hu e he
      exact (testAt_iff hf hj).mpr (L.refl ((isValidAt_iff huV).mp hu) he)
    · intro u huV hu e he e' he' e'' he'' hab hbc
      exact (testAt_iff hf hj).mpr (L.trans ((isValidAt_iff huV).mp hu) he he' he''
        ((testAt_iff hf hj).mp hab) ((testAt_iff hf hj).mp hbc))
    · intro u huV v hvV hu hv huv e he e' he' hve
      have hu' := (isValidAt_iff huV).mp hu
      have hv' := (isValidAt_iff hvV).mp hv
      exact (testAt_iff hf hj).mpr (L.mono hu' hv'
        ((extAt_iff hf huV hvV hu'.fn hv'.fn).mp huv) he he' ((testAt_iff hf hj).mp hve))
    · intro n hn ξ hξ η hη
      obtain ⟨ζ, hζ, hu⟩ := L.meet hn hξ hη
      refine ⟨ζ, hζ, fun u huV huv ↦ ?_⟩
      obtain ⟨ht1, ht2⟩ := hu u (mem_pool.mpr ((isValidAt_iff huV).mp huv))
      exact ⟨⟨ZFSet.pair n ζ, ZFSet.pair_mem_prod.mpr ⟨hn, hζ⟩,
          ZFSet.pair n ξ, ZFSet.pair_mem_prod.mpr ⟨hn, hξ⟩,
          rfl, rfl, (testAt_iff hf hj).mpr ht1⟩,
        ⟨ZFSet.pair n ζ, ZFSet.pair_mem_prod.mpr ⟨hn, hζ⟩,
          ZFSet.pair n η, ZFSet.pair_mem_prod.mpr ⟨hn, hη⟩,
          rfl, rfl, (testAt_iff hf hj).mpr ht2⟩⟩

/-- `IsIterAt` characterizes `Plan.Iter` (given `w = ω`, `a₁ = ω₁`, `E = ω × ω₁`). -/
def IsIterAt (T : Set ZFSet.{u}) (w a₁ E B κ f : ZFSet.{u}) : Prop :=
  κ.IsOrdinal ∧ IsSysAt T w κ B ∧ IsFunction f ∧
  (∀ j ∈ κ, ∃ v, ZFSet.pair j v ∈ f) ∧
  ∀ j ∈ κ, LawAt T w a₁ E κ B f j

/-- `PureFormula` encoding of `IsIterAt`. -/
theorem pf_isIter (w a₁ E B κ f : ℕ) :
    PureFormula (fun T : Set ZFSet.{u} ↦ fun ρ ↦
      IsIterAt T (ρ w) (ρ a₁) (ρ E) (ρ B) (ρ κ) (ρ f)) := by
  have hdom : PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦
      ∀ j ∈ ρ κ, ∃ v, ZFSet.pair j v ∈ ρ f) :=
    (ball κ (bex_pair_mem (f + 1) (eq 1 2))).of_iff fun ρ ↦ by
      simp only [envCons_zero, envCons_succ]
      exact forall₂_congr fun j _ ↦
        ⟨fun ⟨a, v, h, ha⟩ ↦ ⟨v, ha ▸ h⟩, fun ⟨v, h⟩ ↦ ⟨j, v, h, rfl⟩⟩
  refine ((isOrdinal κ).toPureFormula.and ((pf_isSys w κ B).and
    ((pf_isFunction f).toPureFormula.and (hdom.toPureFormula.and
      (PureFormula.ball κ (pf_law (w + 1) (a₁ + 1) (E + 1) (κ + 1) (B + 1) (f + 1) 0)))))).of_iff
      fun _ _ _ _ ↦ ?_
  simp only [envCons_zero, envCons_succ, IsIterAt]

/-- `IsIterAt` coincides with `∃ S : System V κ B false, let C := ⟨κ, B, S, _⟩; C.Iter f κ`. -/
theorem isIterAt_iff {V : Set ZFSet.{u}} [TransitiveModel V] {B κ f : ZFSet.{u}}
    (hB : B ∈ V) (hκ : κ ∈ V) (hf : f ∈ V) :
    IsIterAt V ZFSet.omega (aleph1In V) (entries V false) B κ f ↔
      ∃ (S : System V κ B false) (ho : κ.IsOrdinal),
        (⟨κ, B, S, ho⟩ : Plan V false).Iter f κ := by
  constructor
  · rintro ⟨ho, hsys, hfn, hdom, hlaws⟩
    have S := (isSysAt_iff hκ hB).mp hsys
    let C : Plan V false := ⟨κ, B, S, ho⟩
    refine ⟨S, ho, hκ, ho, fun _ h ↦ h, hf, hfn,
      fun j hj ↦ let ⟨v, hv⟩ := hdom j hj; mem_dom.mpr ⟨v, hv⟩,
      fun j hj ↦ (lawAt_iff (C := C) hf (trans hκ hj)).mp (hlaws j hj)⟩
  · rintro ⟨S, ho, I⟩
    let C : Plan V false := ⟨κ, B, S, ho⟩
    exact ⟨ho, (isSysAt_iff hκ hB).mpr S, I.fn,
      fun j hj ↦ mem_dom.mp (I.domain hj),
      fun j hj ↦ (lawAt_iff (C := C) hf (trans hκ hj)).mpr (I.laws j hj)⟩

/-- `ρ P = C.pool κ` and `ρ L = C.rel f κ` characterized in `T`. -/
def IsPlanPosetAt (T : Set ZFSet.{u}) (w E B κ f P L : ZFSet.{u}) : Prop :=
  (∀ p ∈ T, p ∈ P ↔ IsValidAt T w E κ B κ p) ∧
  (∀ z ∈ T, z ∈ L ↔ ∃ p ∈ P, ∃ q ∈ P, z = ZFSet.pair p q ∧ ExtAt T f p q)

/-- `PureFormula` encoding of `IsPlanPosetAt`. -/
theorem pf_isPlanPoset (w E B κ f P L : ℕ) :
    PureFormula (fun T : Set ZFSet.{u} ↦ fun ρ ↦
      IsPlanPosetAt T (ρ w) (ρ E) (ρ B) (ρ κ) (ρ f) (ρ P) (ρ L)) := by
  have h1 := PureFormula.all ((PureDelta0.mem 0 (P + 1)).toPureFormula.iff
    (pf_isValid (w + 1) (E + 1) (κ + 1) (B + 1) (κ + 1) 0))
  have h2 := PureFormula.all ((PureDelta0.mem 0 (L + 1)).toPureFormula.iff
    (PureFormula.bex (P + 1) (PureFormula.bex (P + 2)
      ((isPair 1 0 2).toPureFormula.and (pf_ext (f + 3) 1 0)))))
  refine (h1.and h2).of_iff fun _ _ _ _ ↦ ?_
  simp only [envCons_zero, envCons_succ, IsPlanPosetAt]

/-- `IsPlanPosetAt` characterizes `P = I.poset.P ∧ L = I.poset.le` in any transitive model. -/
theorem isPlanPosetAt_iff {V : Set ZFSet.{u}} [TransitiveModel V] {C : Plan V false}
    {f P L : ZFSet.{u}} (I : C.Iter f C.κ) (hP : P ∈ V) (hL : L ∈ V) :
    IsPlanPosetAt V ZFSet.omega (entries V false) C.B C.κ f P L ↔
      P = I.poset.P ∧ L = I.poset.le := by
  constructor
  · rintro ⟨h1, h2⟩
    have hPeq : P = I.poset.P := by
      rw [internal_ext hP I.poset.P_mem]
      intro p hp
      rw [h1 p hp, isValidAt_iff (C := C) hp, I.mem_iff]
    refine ⟨hPeq, ?_⟩
    rw [internal_ext hL I.poset.le_mem]
    intro z hz
    rw [h2 z hz, hPeq]
    constructor
    · rintro ⟨p, hp, q, hq, rfl, hext⟩
      have hp' := I.mem_iff.mp hp
      have hq' := I.mem_iff.mp hq
      exact I.le_iff.mpr ⟨hp', hq', (extAt_iff I.book hp'.mem hq'.mem hp'.fn hq'.fn).mp hext⟩
    · intro hle
      obtain ⟨p, hp, q, hq, rfl, hext⟩ := ZFSet.mem_pairSep.mp hle
      have hp' := mem_pool.mp hp
      have hq' := mem_pool.mp hq
      exact ⟨p, hp, q, hq, rfl, (extAt_iff I.book hp'.mem hq'.mem hp'.fn hq'.fn).mpr hext⟩
  · rintro ⟨rfl, rfl⟩
    refine ⟨fun p hp ↦ (I.mem_iff.trans (isValidAt_iff (C := C) hp).symm), fun z hz ↦ ?_⟩
    constructor
    · intro hle
      obtain ⟨p, hp, q, hq, rfl, hext⟩ := ZFSet.mem_pairSep.mp hle
      have hp' := mem_pool.mp hp
      have hq' := mem_pool.mp hq
      exact ⟨p, hp, q, hq, rfl, (extAt_iff I.book hp'.mem hq'.mem hp'.fn hq'.fn).mpr hext⟩
    · rintro ⟨p, hp, q, hq, rfl, hext⟩
      have hp' := I.mem_iff.mp hp
      have hq' := I.mem_iff.mp hq
      exact I.le_iff.mpr ⟨hp', hq', (extAt_iff I.book hp'.mem hq'.mem hp'.fn hq'.fn).mp hext⟩

/-! ### Formulas for `IsRegularCardinalIn` and `heredCardLtIn` -/

/-- `ρ θ` is a regular cardinal in `T` (with `ρ w = ZFSet.omega`). -/
def IsRegAt (T : Set ZFSet.{u}) (w θ : ZFSet.{u}) : Prop :=
  θ.IsOrdinal ∧ (∀ α ∈ θ, ¬ HasInjectionIn T θ α) ∧ w ∈ θ ∧
  ∀ α ∈ θ, ∀ f ∈ T, ZFSet.IsFunc α θ f → ∃ β ∈ θ, ∀ ξ ∈ α, ∀ y ∈ θ, ZFSet.pair ξ y ∈ f → y ∈ β

/-- `PureFormula` encoding of `IsRegAt`. -/
theorem pf_isReg (w θ : ℕ) :
    PureFormula (fun T : Set ZFSet.{u} ↦ fun ρ ↦ IsRegAt T (ρ w) (ρ θ)) := by
  have hbd := PureFormula.ball θ (PureFormula.all
    ((isFunc 1 (θ + 2) 0).toPureFormula.imp
      (PureFormula.bex (θ + 2) (PureDelta0.ball 2
        (PureDelta0.ball (θ + 4) ((pair_mem 1 0 3).imp (mem 0 2)))).toPureFormula)))
  refine ((isOrdinal θ).toPureFormula.and
    ((PureFormula.ball θ (pf_hasInj (θ + 1) 0).not).and
      ((PureDelta0.mem w θ).toPureFormula.and hbd))).of_iff fun _ _ _ _ ↦ ?_
  simp only [envCons_zero, envCons_succ, IsRegAt]

/-- `IsRegAt` coincides with `IsRegularCardinalIn V θ ∧ ω ∈ θ` in any transitive model. -/
theorem isRegAt_iff {V : Set ZFSet.{u}} [TransitiveModel V] {θ : ZFSet.{u}} :
    IsRegAt V ZFSet.omega θ ↔ IsRegularCardinalIn V θ ∧ ZFSet.omega.{u} ∈ θ := by
  constructor
  · rintro ⟨ho, hcard, hωθ, hbd⟩
    refine ⟨⟨⟨ho, hcard⟩, ho.subset_of_mem hωθ, fun α hα f hfV hff ↦ ?_⟩, hωθ⟩
    obtain ⟨β, hβ, hb⟩ := hbd α hα f hfV hff
    refine ⟨β, hβ, fun ξ hξ ↦ ?_⟩
    obtain ⟨y, hy, -⟩ := hff.2 ξ hξ
    rw [apply_eq_of_mem (isFunction_of_isFunc hff) hy]
    exact hb ξ hξ y (ZFSet.pair_mem_prod.mp (hff.1 hy)).2 hy
  · rintro ⟨⟨⟨ho, hcard⟩, -, hbd⟩, hωθ⟩
    refine ⟨ho, hcard, hωθ, fun α hα f hfV hff ↦ ?_⟩
    obtain ⟨β, hβ, hb⟩ := hbd α hα f hfV hff
    refine ⟨β, hβ, fun ξ hξ y _ hy ↦ ?_⟩
    have he := apply_eq_of_mem (isFunction_of_isFunc hff) hy
    exact he ▸ hb ξ hξ

/-- `x ∈ heredCardLtIn T θ` characterized by a transitive superset of size `< θ`. -/
def InHThetaAt (T : Set ZFSet.{u}) (θ x : ZFSet.{u}) : Prop :=
  ∃ t ∈ T, x ⊆ t ∧ (∀ u ∈ t, u ⊆ t) ∧ ∃ κ ∈ θ, HasInjectionIn T t κ

/-- `PureFormula` encoding of `InHThetaAt`. -/
theorem pf_inHTheta (θ x : ℕ) :
    PureFormula (fun T : Set ZFSet.{u} ↦ fun ρ ↦ InHThetaAt T (ρ θ) (ρ x)) := by
  refine (PureFormula.ex ((subset (x + 1) 0).toPureFormula.and
    ((ball 0 (subset 0 1)).toPureFormula.and
      (PureFormula.bex (θ + 1) (pf_hasInj 1 0))))).of_iff fun _ _ _ _ ↦ ?_
  simp only [envCons_zero, envCons_succ, InHThetaAt]

/-- `InHThetaAt` coincides with `x ∈ heredCardLtIn V θ` for any cardinal `θ ∈ V`. -/
theorem inHThetaAt_iff {V : Set ZFSet.{u}} [TransitiveModel V] {θ x : ZFSet.{u}}
    (hθ : θ ∈ V) (hcard : IsCardinalIn V θ) (hx : x ∈ V) :
    InHThetaAt V θ x ↔ x ∈ heredCardLtIn V θ := by
  rw [mem_heredCardLtIn hθ hcard]
  constructor
  · rintro ⟨t, htV, hxt, htr, κ, hκθ, hinj⟩
    have hsub : tc x ⊆ t := tc_subset_of_isTransitive hxt htr
    exact ⟨hx, κ, hκθ,
      hasInjectionIn_trans (tc_mem hx) htV (trans hθ hκθ)
        (hasInjectionIn_of_subset (tc_mem hx) hsub) hinj⟩
  · rintro ⟨-, κ, hκθ, hinj⟩
    exact ⟨tc x, tc_mem hx, subset_tc x, isTransitive_tc x, κ, hκθ, hinj⟩

end TopologyByExample.Forcing.CaptureSymmetry
