/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Forces.Basic
public import TopologyByExample.Forcing.Poset.CompleteEmbedding

/-!
# Automorphisms of forcing posets

An automorphism of a forcing poset acts on the names and respects the forcing relation. In a
homogeneous poset the weakest condition decides every statement about elements of the ground model.

This file was written by Gemini (Google's AI model) working under the direction of David R. MacIver.
The generalization to a class of names was written by Codex (OpenAI's AI model)
working under his direction.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

variable {M : Set ZFSet.{u}} [TransitiveZF M]

/-- An order-automorphism of a forcing poset `poset` inside `M`. -/
structure PosetAutomorphism (poset : ForcingPoset M) : Type (u + 1) where
  /-- The underlying bijection `π : P → P`. -/
  fn : ZFSet.{u}
  /-- `π ∈ M`. -/
  fn_mem : fn ∈ M
  /-- `π` is a bijection on `poset.P`. -/
  isBij : IsBijection poset.P poset.P fn
  /-- `π(1) = 1`. -/
  map_one : apply fn poset.one = poset.one
  /-- Order isomorphism: `p ≤ q ↔ π(p) ≤ π(q)`. -/
  le_iff : ∀ p ∈ poset.P, ∀ q ∈ poset.P,
    poset.Le p q ↔ poset.Le (apply fn p) (apply fn q)

namespace PosetAutomorphism

variable {poset : ForcingPoset M}

theorem apply_mem_P (π : PosetAutomorphism poset) {p : ZFSet.{u}} (hp : p ∈ poset.P) :
    apply π.fn p ∈ poset.P :=
  apply_mem_codomain π.isBij.1.1 hp

/-- Every poset automorphism is a complete embedding `poset → poset`. -/
def toCompleteEmbedding (π : PosetAutomorphism poset) : CompleteEmbedding poset poset where
  fn := π.fn
  fn_mem := π.fn_mem
  isFunc := π.isBij.1.1
  map_one := π.map_one
  mono := fun p hp q hq h => (π.le_iff p hp q hq).mp h
  incompat := fun p hp q hq hinc ⟨r, hr, hr1, hr2⟩ => by
    obtain ⟨r₀, hr₀P, hr₀r⟩ := π.isBij.2.2 r hr
    have hr₀eq : apply π.fn r₀ = r := apply_eq_of_mem (isFunction_of_isFunc π.isBij.1.1) hr₀r
    exact hinc ⟨r₀, hr₀P, (π.le_iff r₀ hr₀P p hp).mpr (hr₀eq.symm ▸ hr1),
      (π.le_iff r₀ hr₀P q hq).mpr (hr₀eq.symm ▸ hr2)⟩
  reduction := fun p hp => by
    obtain ⟨q, hqP, hqp⟩ := π.isBij.2.2 p hp
    have hqeq : apply π.fn q = p := apply_eq_of_mem (isFunction_of_isFunc π.isBij.1.1) hqp
    exact ⟨q, hqP, fun q' hq' hq'q =>
      ⟨apply π.fn q', π.apply_mem_P hq', poset.le_refl _ (π.apply_mem_P hq'),
        hqeq ▸ (π.le_iff q' hq' q hqP).mp hq'q⟩⟩

/-- Inverse automorphism `π⁻¹`. -/
def symm (π : PosetAutomorphism poset) : PosetAutomorphism poset where
  fn := invFunc poset.P poset.P π.fn
  fn_mem := invFunc_mem poset.P_mem poset.P_mem π.fn_mem
  isBij := by
    have hfunc : ZFSet.IsFunc poset.P poset.P (invFunc poset.P poset.P π.fn) := by
      refine ⟨ZFSet.sep_subset, fun y hy => ?_⟩
      obtain ⟨x, hx, hxy⟩ := π.isBij.2.2 y hy
      refine ⟨x, pair_mem_invFunc.mpr ⟨hx, hy, hxy⟩, fun x' hx' => ?_⟩
      obtain ⟨hx', _, hx'y⟩ := pair_mem_invFunc.mp hx'
      exact π.isBij.1.2 x' hx' x hx y hy hx'y hxy
    refine ⟨⟨hfunc, fun y₁ _ y₂ _ x _ h₁ h₂ =>
        (isFunction_of_isFunc π.isBij.1.1).2 x y₁ y₂
          (pair_mem_invFunc.mp h₁).2.2 (pair_mem_invFunc.mp h₂).2.2⟩,
      hfunc, fun x hx => ?_⟩
    obtain ⟨y, hxy, _⟩ := π.isBij.1.1.2 x hx
    have hyP := (ZFSet.pair_mem_prod.mp (π.isBij.1.1.1 hxy)).2
    exact ⟨y, hyP, pair_mem_invFunc.mpr ⟨hx, hyP, hxy⟩⟩
  map_one := by
    have h1 : ZFSet.pair poset.one poset.one ∈ π.fn := by
      have hp := pair_apply_mem (isFunction_of_isFunc π.isBij.1.1)
        ((dom_eq_of_isFunc π.isBij.1.1).symm ▸ poset.one_mem_P)
      rwa [π.map_one] at hp
    have hfn : IsFunction (invFunc poset.P poset.P π.fn) := by
      refine ⟨fun p hp => ?_, fun a b₁ b₂ h₁ h₂ => ?_⟩
      · obtain ⟨y, _, x, _, rfl⟩ := ZFSet.mem_prod.mp (ZFSet.sep_subset hp); exact ⟨y, x, rfl⟩
      · obtain ⟨hb₁, ha, h1⟩ := pair_mem_invFunc.mp h₁
        obtain ⟨hb₂, _, h2⟩ := pair_mem_invFunc.mp h₂
        exact π.isBij.1.2 b₁ hb₁ b₂ hb₂ a ha h1 h2
    exact apply_eq_of_mem hfn (pair_mem_invFunc.mpr ⟨poset.one_mem_P, poset.one_mem_P, h1⟩)
  le_iff := fun p hp q hq => by
    obtain ⟨p₀, hp₀, hp₀p⟩ := π.isBij.2.2 p hp
    obtain ⟨q₀, hq₀, hq₀q⟩ := π.isBij.2.2 q hq
    have hfn : IsFunction (invFunc poset.P poset.P π.fn) := by
      refine ⟨fun z hz => ?_, fun a b₁ b₂ h₁ h₂ => ?_⟩
      · obtain ⟨y, _, x, _, rfl⟩ := ZFSet.mem_prod.mp (ZFSet.sep_subset hz); exact ⟨y, x, rfl⟩
      · obtain ⟨hb₁, ha, h1⟩ := pair_mem_invFunc.mp h₁
        obtain ⟨hb₂, _, h2⟩ := pair_mem_invFunc.mp h₂
        exact π.isBij.1.2 b₁ hb₁ b₂ hb₂ a ha h1 h2
    have h1 : apply (invFunc poset.P poset.P π.fn) p = p₀ :=
      apply_eq_of_mem hfn (pair_mem_invFunc.mpr ⟨hp₀, hp, hp₀p⟩)
    have h2 : apply (invFunc poset.P poset.P π.fn) q = q₀ :=
      apply_eq_of_mem hfn (pair_mem_invFunc.mpr ⟨hq₀, hq, hq₀q⟩)
    have h1' : apply π.fn p₀ = p := apply_eq_of_mem (isFunction_of_isFunc π.isBij.1.1) hp₀p
    have h2' : apply π.fn q₀ = q := apply_eq_of_mem (isFunction_of_isFunc π.isBij.1.1) hq₀q
    rw [h1, h2]
    exact (h1' ▸ h2' ▸ π.le_iff p₀ hp₀ q₀ hq₀).symm

theorem apply_symm_apply (π : PosetAutomorphism poset) {p : ZFSet.{u}} (hp : p ∈ poset.P) :
    apply π.symm.fn (apply π.fn p) = p := by
  have hpair : ZFSet.pair p (apply π.fn p) ∈ π.fn :=
    pair_apply_mem (isFunction_of_isFunc π.isBij.1.1) ((dom_eq_of_isFunc π.isBij.1.1).symm ▸ hp)
  exact apply_eq_of_mem (isFunction_of_isFunc π.symm.isBij.1.1)
    (pair_mem_invFunc.mpr ⟨hp, π.apply_mem_P hp, hpair⟩)

theorem apply_apply_symm (π : PosetAutomorphism poset) {p : ZFSet.{u}} (hp : p ∈ poset.P) :
    apply π.fn (apply π.symm.fn p) = p := by
  have hpair : ZFSet.pair p (apply π.symm.fn p) ∈ π.symm.fn :=
    pair_apply_mem (isFunction_of_isFunc π.symm.isBij.1.1)
      ((dom_eq_of_isFunc π.symm.isBij.1.1).symm ▸ hp)
  exact apply_eq_of_mem (isFunction_of_isFunc π.isBij.1.1) (pair_mem_invFunc.mp hpair).2.2

/-- The induced name automorphism `autName π τ := π.toCompleteEmbedding.mapName τ`. -/
def autName (π : PosetAutomorphism poset) (τ : ZFSet.{u}) : ZFSet.{u} :=
  π.toCompleteEmbedding.mapName τ

theorem autName_mem (π : PosetAutomorphism poset) {τ : ZFSet.{u}} (hτM : τ ∈ M) :
    π.autName τ ∈ M :=
  π.toCompleteEmbedding.mapName_mem hτM

theorem isName_autName (π : PosetAutomorphism poset) {τ : ZFSet.{u}} (hτ : IsName poset.P τ) :
    IsName poset.P (π.autName τ) :=
  π.toCompleteEmbedding.isName_mapName hτ

/-- Name automorphisms fix every check name `check poset.one x`. -/
theorem autName_check (π : PosetAutomorphism poset) (x : ZFSet.{u}) :
    π.autName (check poset.one x) = check poset.one x := by
  induction x using ZFSet.inductionOn with
  | h x ih =>
    ext z
    rw [autName, CompleteEmbedding.mem_mapName, mem_check]
    constructor
    · rintro ⟨σ, q, hσq, _, rfl⟩
      obtain ⟨y, hyx, hpair⟩ := mem_check.mp hσq
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpair
      exact ⟨y, hyx, by
        change ZFSet.pair (π.autName (check poset.one y)) (apply π.fn poset.one) = _
        rw [ih y hyx, π.map_one]⟩
    · rintro ⟨y, hyx, rfl⟩
      exact ⟨check poset.one y, poset.one, mem_check.mpr ⟨y, hyx, rfl⟩, poset.one_mem_P, by
        change _ = ZFSet.pair (π.autName (check poset.one y)) (apply π.fn poset.one)
        rw [ih y hyx, π.map_one]⟩

theorem autName_symm_autName (π : PosetAutomorphism poset) {τ : ZFSet.{u}}
    (hτ : IsName poset.P τ) : π.symm.autName (π.autName τ) = τ := by
  induction hr : τ.rank using WellFoundedLT.induction generalizing τ with
  | ind α ih =>
    ext z
    rw [autName, CompleteEmbedding.mem_mapName]
    constructor
    · rintro ⟨σ', p', hσ'p', _, rfl⟩
      obtain ⟨σ, p, hσp, hpP, hpair⟩ := π.toCompleteEmbedding.mem_mapName.mp hσ'p'
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpair
      have hih := ih σ.rank (hr ▸ rank_lt_of_mem_dom (mem_dom.mpr ⟨p, hσp⟩))
        (hτ.of_pair_mem hσp).1 rfl
      change ZFSet.pair (π.symm.autName (π.autName σ)) (apply π.symm.fn (apply π.fn p)) ∈ τ
      rwa [hih, π.apply_symm_apply hpP]
    · intro hz
      obtain ⟨σ, p, rfl, hpP, hσN⟩ := (isName_iff.mp hτ) z hz
      have hih := ih σ.rank (hr ▸ rank_lt_of_mem_dom (mem_dom.mpr ⟨p, hz⟩)) hσN rfl
      refine ⟨π.autName σ, apply π.fn p,
        π.toCompleteEmbedding.mem_mapName.mpr ⟨σ, p, hz, hpP, rfl⟩, π.apply_mem_P hpP, ?_⟩
      change ZFSet.pair σ p =
        ZFSet.pair (π.symm.autName (π.autName σ)) (apply π.symm.fn (apply π.fn p))
      rw [hih, π.apply_symm_apply hpP]

theorem autName_autName_symm (π : PosetAutomorphism poset) {τ : ZFSet.{u}}
    (hτ : IsName poset.P τ) : π.autName (π.symm.autName τ) = τ := by
  induction hr : τ.rank using WellFoundedLT.induction generalizing τ with
  | ind α ih =>
    ext z
    rw [autName, CompleteEmbedding.mem_mapName]
    constructor
    · rintro ⟨σ', p', hσ'p', _, rfl⟩
      obtain ⟨σ, p, hσp, hpP, hpair⟩ := π.symm.toCompleteEmbedding.mem_mapName.mp hσ'p'
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpair
      have hih := ih σ.rank (hr ▸ rank_lt_of_mem_dom (mem_dom.mpr ⟨p, hσp⟩))
        (hτ.of_pair_mem hσp).1 rfl
      change ZFSet.pair (π.autName (π.symm.autName σ)) (apply π.fn (apply π.symm.fn p)) ∈ τ
      rwa [hih, π.apply_apply_symm hpP]
    · intro hz
      obtain ⟨σ, p, rfl, hpP, hσN⟩ := (isName_iff.mp hτ) z hz
      have hih := ih σ.rank (hr ▸ rank_lt_of_mem_dom (mem_dom.mpr ⟨p, hz⟩)) hσN rfl
      refine ⟨π.symm.autName σ, apply π.symm.fn p,
        π.symm.toCompleteEmbedding.mem_mapName.mpr ⟨σ, p, hz, hpP, rfl⟩, π.symm.apply_mem_P hpP, ?_⟩
      change ZFSet.pair σ p =
        ZFSet.pair (π.autName (π.symm.autName σ)) (apply π.fn (apply π.symm.fn p))
      rw [hih, π.apply_apply_symm hpP]

private theorem forcesEq_autName_mp (π : PosetAutomorphism poset) {p σ τ : ZFSet.{u}}
    (hσ : IsName poset.P σ) (hτ : IsName poset.P τ)
    (hF : ForcesEq poset p σ τ) :
    ForcesEq poset (apply π.fn p) (π.autName σ) (π.autName τ) := by
  induction hr : σ.rank using WellFoundedLT.induction generalizing p σ τ with
  | ind α ih =>
    rw [forcesEq_iff] at hF ⊢
    obtain ⟨hpP, h1, h2⟩ := hF
    refine ⟨π.apply_mem_P hpP, fun π' s' hπ's' hs'P q' hq'P hq'p hq's => ?_,
      fun ρ' t' hρ't' ht'P q' hq'P hq'p hq't => ?_⟩
    · obtain ⟨σ₁, s, hσ₁s, hsP, hpair⟩ := π.toCompleteEmbedding.mem_mapName.mp hπ's'
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpair
      let q := apply π.symm.fn q'
      have hqP : q ∈ poset.P := π.symm.apply_mem_P hq'P
      have hqp : poset.Le q p :=
      (π.le_iff q hqP p hpP).mpr (by rw [π.apply_apply_symm hq'P]; exact hq'p)
      have hqs : poset.Le q s :=
        (π.le_iff q hqP s hsP).mpr (by rw [π.apply_apply_symm hq'P]; exact hq's)
      obtain ⟨r, hrP, hrq, ρ₁, t, hρ₁t, htP, hrt, hFr⟩ := h1 σ₁ s hσ₁s hsP q hqP hqp hqs
      refine ⟨apply π.fn r, π.apply_mem_P hrP,
        (by rw [← π.apply_apply_symm hq'P]; exact (π.le_iff r hrP q hqP).mp hrq),
        π.autName ρ₁, apply π.fn t,
        π.toCompleteEmbedding.mem_mapName.mpr ⟨ρ₁, t, hρ₁t, htP, rfl⟩,
        π.apply_mem_P htP, (π.le_iff r hrP t htP).mp hrt,
        ih σ₁.rank (hr ▸ rank_lt_of_mem_dom (mem_dom.mpr ⟨s, hσ₁s⟩))
          (hσ.of_pair_mem hσ₁s).1 (hτ.of_pair_mem hρ₁t).1 hFr rfl⟩
    · obtain ⟨ρ₁, t, hρ₁t, htP, hpair⟩ := π.toCompleteEmbedding.mem_mapName.mp hρ't'
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpair
      let q := apply π.symm.fn q'
      have hqP : q ∈ poset.P := π.symm.apply_mem_P hq'P
      have hqp : poset.Le q p :=
      (π.le_iff q hqP p hpP).mpr (by rw [π.apply_apply_symm hq'P]; exact hq'p)
      have hqt : poset.Le q t :=
        (π.le_iff q hqP t htP).mpr (by rw [π.apply_apply_symm hq'P]; exact hq't)
      obtain ⟨r, hrP, hrq, σ₁, s, hσ₁s, hsP, hrs, hFr⟩ := h2 ρ₁ t hρ₁t htP q hqP hqp hqt
      refine ⟨apply π.fn r, π.apply_mem_P hrP,
        (by rw [← π.apply_apply_symm hq'P]; exact (π.le_iff r hrP q hqP).mp hrq),
        π.autName σ₁, apply π.fn s,
        π.toCompleteEmbedding.mem_mapName.mpr ⟨σ₁, s, hσ₁s, hsP, rfl⟩,
        π.apply_mem_P hsP, (π.le_iff r hrP s hsP).mp hrs,
        ih σ₁.rank (hr ▸ rank_lt_of_mem_dom (mem_dom.mpr ⟨s, hσ₁s⟩))
          (hσ.of_pair_mem hσ₁s).1 (hτ.of_pair_mem hρ₁t).1 hFr rfl⟩

/-- Atomic equality forcing is preserved and reflected by poset automorphisms. -/
theorem forcesEq_autName_iff (π : PosetAutomorphism poset) {p σ τ : ZFSet.{u}}
    (hp : p ∈ poset.P) (hσ : IsName poset.P σ) (hτ : IsName poset.P τ) :
    ForcesEq poset p σ τ ↔ ForcesEq poset (apply π.fn p) (π.autName σ) (π.autName τ) := by
  refine ⟨π.forcesEq_autName_mp hσ hτ, fun h => ?_⟩
  have h' := π.symm.forcesEq_autName_mp (π.isName_autName hσ) (π.isName_autName hτ) h
  rwa [π.apply_symm_apply hp, π.autName_symm_autName hσ, π.autName_symm_autName hτ] at h'

/-- Atomic membership forcing is preserved and reflected by poset automorphisms. -/
theorem forcesMem_autName_iff (π : PosetAutomorphism poset) {p σ τ : ZFSet.{u}}
    (hp : p ∈ poset.P) (hσ : IsName poset.P σ) (hτ : IsName poset.P τ) :
    ForcesMem poset p σ τ ↔ ForcesMem poset (apply π.fn p) (π.autName σ) (π.autName τ) := by
  constructor
  · rintro ⟨hpP, h⟩
    refine ⟨π.apply_mem_P hpP, fun q' hq'P hq'p => ?_⟩
    let q := apply π.symm.fn q'
    have hqP : q ∈ poset.P := π.symm.apply_mem_P hq'P
    have hqp : poset.Le q p :=
      (π.le_iff q hqP p hpP).mpr (by rw [π.apply_apply_symm hq'P]; exact hq'p)
    obtain ⟨r, hrP, hrq, ρ, t, hρt, htP, hrt, hFr⟩ := h q hqP hqp
    exact ⟨apply π.fn r, π.apply_mem_P hrP,
      (by rw [← π.apply_apply_symm hq'P]; exact (π.le_iff r hrP q hqP).mp hrq),
      π.autName ρ, apply π.fn t,
      π.toCompleteEmbedding.mem_mapName.mpr ⟨ρ, t, hρt, htP, rfl⟩,
      π.apply_mem_P htP, (π.le_iff r hrP t htP).mp hrt,
      (π.forcesEq_autName_iff hrP hσ (hτ.of_pair_mem hρt).1).mp hFr⟩
  · rintro ⟨_, h⟩
    refine ⟨hp, fun q hqP hqp => ?_⟩
    obtain ⟨r', hr'P, hr'q, ρ', t', hρ't', ht'P, hr't, hFr'⟩ :=
      h (apply π.fn q) (π.apply_mem_P hqP) ((π.le_iff q hqP p hp).mp hqp)
    obtain ⟨ρ, t, hρt, htP, hpair⟩ := π.toCompleteEmbedding.mem_mapName.mp hρ't'
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpair
    let r := apply π.symm.fn r'
    have hrP : r ∈ poset.P := π.symm.apply_mem_P hr'P
    have hrq : poset.Le r q :=
      (π.le_iff r hrP q hqP).mpr (by rw [π.apply_apply_symm hr'P]; exact hr'q)
    have hrt : poset.Le r t :=
      (π.le_iff r hrP t htP).mpr (by rw [π.apply_apply_symm hr'P]; exact hr't)
    refine ⟨r, hrP, hrq, ρ, t, hρt, htP, hrt, ?_⟩
    rw [π.forcesEq_autName_iff hrP hσ (hτ.of_pair_mem hρt).1, π.apply_apply_symm hr'P]
    exact hFr'

/-- Symmetry for an invariant class of names. Both directions of invariance
are needed to transport witnesses through the automorphism. -/
theorem forcesOver_autName_iff (π : PosetAutomorphism poset) {H : ZFSet.{u} → Prop}
    (hn : ∀ τ ∈ M, H τ → IsName poset.P τ)
    (hf : ∀ τ ∈ M, H τ → H (π.autName τ))
    (hb : ∀ τ ∈ M, H τ → H (π.symm.autName τ))
    (φ : ZFFormula) {p : ZFSet.{u}}
    (hp : p ∈ poset.P) {ρ : ℕ → ZFSet.{u}}
    (hρM : ∀ i, ρ i ∈ M) (hρN : ∀ i, H (ρ i)) :
    ForcesOver poset H φ p ρ ↔ ForcesOver poset H φ (apply π.fn p) (π.autName ∘ ρ) := by
  induction φ generalizing p ρ with
  | mem i j =>
    exact π.forcesMem_autName_iff hp
      (hn _ (hρM i) (hρN i)) (hn _ (hρM j) (hρN j))
  | eq i j =>
    exact π.forcesEq_autName_iff hp
      (hn _ (hρM i) (hρN i)) (hn _ (hρM j) (hρN j))
  | not φ ih =>
    constructor
    · rintro ⟨hpP, h⟩
      refine ⟨π.apply_mem_P hpP, fun q' hq'P hq'p hq'F => ?_⟩
      let q := apply π.symm.fn q'
      have hqP : q ∈ poset.P := π.symm.apply_mem_P hq'P
      have hqp : poset.Le q p :=
      (π.le_iff q hqP p hpP).mpr (by rw [π.apply_apply_symm hq'P]; exact hq'p)
      have hqF : ForcesOver poset H φ q ρ :=
        (ih hqP hρM hρN).mpr (by rw [π.apply_apply_symm hq'P]; exact hq'F)
      exact h q hqP hqp hqF
    · rintro ⟨_, h⟩
      refine ⟨hp, fun q hqP hqp hqF => ?_⟩
      exact h (apply π.fn q) (π.apply_mem_P hqP) ((π.le_iff q hqP p hp).mp hqp)
        ((ih hqP hρM hρN).mp hqF)
  | and φ ψ ih₁ ih₂ =>
    exact and_congr (ih₁ hp hρM hρN) (ih₂ hp hρM hρN)
  | ex φ ih =>
    constructor
    · rintro ⟨hpP, h⟩
      refine ⟨π.apply_mem_P hpP, fun q' hq'P hq'p => ?_⟩
      let q := apply π.symm.fn q'
      have hqP : q ∈ poset.P := π.symm.apply_mem_P hq'P
      have hqp : poset.Le q p :=
      (π.le_iff q hqP p hpP).mpr (by rw [π.apply_apply_symm hq'P]; exact hq'p)
      obtain ⟨r, hrP, hrq, τ, hτM, hτN, hFr⟩ := h q hqP hqp
      have hM' : ∀ i, envCons τ ρ i ∈ M := fun | 0 => hτM | i + 1 => hρM i
      have hN' : ∀ i, H (envCons τ ρ i) := fun | 0 => hτN | i + 1 => hρN i
      have hcomp : π.autName ∘ envCons τ ρ = envCons (π.autName τ) (π.autName ∘ ρ) := by
        funext i; cases i <;> rfl
      refine ⟨apply π.fn r, π.apply_mem_P hrP,
        (by rw [← π.apply_apply_symm hq'P]; exact (π.le_iff r hrP q hqP).mp hrq),
        π.autName τ, π.autName_mem hτM, hf _ hτM hτN, ?_⟩
      rw [← hcomp]
      exact (ih hrP hM' hN').mp hFr
    · rintro ⟨_, h⟩
      refine ⟨hp, fun q hqP hqp => ?_⟩
      obtain ⟨r', hr'P, hr'q, τ', hτ'M, hτ'N, hFr'⟩ :=
        h (apply π.fn q) (π.apply_mem_P hqP) ((π.le_iff q hqP p hp).mp hqp)
      let r := apply π.symm.fn r'
      have hrP : r ∈ poset.P := π.symm.apply_mem_P hr'P
      have hrq : poset.Le r q :=
      (π.le_iff r hrP q hqP).mpr (by rw [π.apply_apply_symm hr'P]; exact hr'q)
      let τ := π.symm.autName τ'
      have hτM : τ ∈ M := π.symm.autName_mem hτ'M
      have hτN : H τ := hb _ hτ'M hτ'N
      have hM' : ∀ i, envCons τ ρ i ∈ M := fun | 0 => hτM | i + 1 => hρM i
      have hN' : ∀ i, H (envCons τ ρ i) := fun | 0 => hτN | i + 1 => hρN i
      have hcomp : π.autName ∘ envCons τ ρ = envCons τ' (π.autName ∘ ρ) := by
        funext i; cases i with
        | zero => exact π.autName_autName_symm (hn _ hτ'M hτ'N)
        | succ i => rfl
      refine ⟨r, hrP, hrq, τ, hτM, hτN, ?_⟩
      rw [ih hrP hM' hN', π.apply_apply_symm hr'P, hcomp]
      exact hFr'

/-- **Symmetry Lemma:** for any poset automorphism `π ∈ M`, any formula `φ`, any condition `p ∈ P`,
and any `P`-name assignment `ρ` in `M`,
`p ⊩* φ(ρ) ↔ π(p) ⊩* φ(π̃ ∘ ρ)`. -/
theorem forces_autName_iff (π : PosetAutomorphism poset) (φ : ZFFormula) {p : ZFSet.{u}}
    (hp : p ∈ poset.P) {ρ : ℕ → ZFSet.{u}}
    (hρM : ∀ i, ρ i ∈ M) (hρN : ∀ i, IsName poset.P (ρ i)) :
    Forces poset φ p ρ ↔ Forces poset φ (apply π.fn p) (π.autName ∘ ρ) :=
  π.forcesOver_autName_iff (fun _ _ h => h) (fun _ _ h => π.isName_autName h)
    (fun _ _ h => π.symm.isName_autName h) φ hp hρM hρN

/-- A forcing poset is **(weakly) homogeneous** if for any two conditions `p, q ∈ P` there is an
automorphism `π ∈ M` with `π(p)` compatible with `q`. -/
def IsHomogeneous (poset : ForcingPoset M) : Prop :=
  ∀ p ∈ poset.P, ∀ q ∈ poset.P, ∃ π : PosetAutomorphism poset, poset.Compat (apply π.fn p) q

/-- **Weak Homogeneity Theorem:** in a homogeneous forcing poset, the top condition `1` decides
every formula whose parameters are all check names `check poset.one (ρ i)`. -/
theorem homogeneity_decides_check {poset : ForcingPoset M} (hhom : IsHomogeneous poset)
    (φ : ZFFormula) {ρ : ℕ → ZFSet.{u}} (hρM : ∀ i, ρ i ∈ M) :
    Forces poset φ poset.one (check poset.one ∘ ρ) ∨
      Forces poset (.not φ) poset.one (check poset.one ∘ ρ) := by
  have hckM : ∀ i, (check poset.one ∘ ρ) i ∈ M := fun i => check_mem poset.one_mem (hρM i)
  have hckN : ∀ i, IsName poset.P ((check poset.one ∘ ρ) i) := fun i =>
    isName_check poset.one_mem_P (ρ i)
  by_cases hex : ∃ p ∈ poset.P, Forces poset φ p (check poset.one ∘ ρ)
  · left
    obtain ⟨p, hpP, hpF⟩ := hex
    refine Forces.of_dense poset.one_mem_P fun q hqP _ => ?_
    obtain ⟨π, r, hrP, hrπp, hrq⟩ := hhom p hpP q hqP
    have hcomp : π.autName ∘ (check poset.one ∘ ρ) = check poset.one ∘ ρ := by
      funext i; exact π.autName_check (ρ i)
    have hπF : Forces poset φ (apply π.fn p) (check poset.one ∘ ρ) :=
      hcomp ▸ (π.forces_autName_iff φ hpP hckM hckN).mp hpF
    exact ⟨r, hrP, hrq, hπF.mono hrπp⟩
  · right
    push Not at hex
    exact ⟨poset.one_mem_P, fun q hqP _ hqF => hex q hqP hqF⟩

end PosetAutomorphism

end TopologyByExample.Forcing
