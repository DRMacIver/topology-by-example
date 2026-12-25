/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Layer015
public import TopologyByExample.Forcing.Layer016
public import TopologyByExample.Forcing.Internal.Selector

/-!
# Regular-open completions, top normalization, and forcing order isomorphisms

Provides a self-contained forcing API (with zero `Capture*` or `Wip*` dependencies)
relating a forcing poset `P : ForcingPoset M.carrier`, its regular-open completion
`roPoset P`, and its top-normalized copy `normPoset P` (with `(normPoset P).one = ∅`):

1. `HasProjection`, `projImage`, and `ForcingOrderIso` (including `symm`,
   `pushFilter`, `preimage_pushFilter`, `pushFilter_preimage`, `extend_preimage_eq`,
   `extend_pushFilter_eq`, and `ofMutual`).
2. `roPoset P`, `roClose`, `roCone`, `ro_ccc`, `roFilter`, `roPreFilter`,
   `roConeEmbed`, `roPreFilter_roFilter_eq`, `ro_generic_of`, and `roPreFilter_generic`.
3. `roProjFn`, `roProjGraph`, `hasProjection_roProj`, `roEmbedFn`,
   `roProjFn_roEmbedFn`, `ro_pull_cone_iff`, `roEmbedFn_comp`, and
   `roProjImage_eq_roFilter_preimage`.
4. `normElem`, `unnormElem`, `normDom`, `normPoset`, `normPoset_ccc`,
   `normFilter`, `unnormFilter`, `normFilter_generic`, `unnormFilter_generic`,
   `normFilter_unnormFilter`, `unnormFilter_normFilter`, `normEmbed`, `unnormEmbed`,
   `normIso`, `extend_normFilter_eq`, `ro_generic_of_norm`, `norm_generic_of_ro`,
   and `roNorm_proj_comm`.
5. `unroName`, `mem_unroName`, `unroName_isName`, `unroName_mem`, and `val_unroName`.
6. `roIso_of_dense_roMap`, `roIdemIso`, and `roIso_hforget_comm`.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.Tools

open TransitiveModel

/-! ### 1. Elementary set-theoretic and definability helpers -/

/-- Membership characterization for `ZFSet.pairSep`. -/
theorem pair_mem_pairSep_iff {R : ZFSet.{u} → ZFSet.{u} → Prop} {A B a b : ZFSet.{u}} :
    ZFSet.pair a b ∈ ZFSet.pairSep R A B ↔ a ∈ A ∧ b ∈ B ∧ R a b := by
  rw [ZFSet.mem_pairSep]
  exact ⟨fun ⟨a', ha', b', hb', he, hr⟩ ↦ by
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he; exact ⟨ha', hb', hr⟩,
    fun ⟨ha, hb, hr⟩ ↦ ⟨a, ha, b, hb, rfl, hr⟩⟩

/-- Every `ZFSet.pairSep R A B` is a subset of `ZFSet.prod A B`. -/
theorem pairSep_subset_prod {R : ZFSet.{u} → ZFSet.{u} → Prop} {A B : ZFSet.{u}} :
    ZFSet.pairSep R A B ⊆ ZFSet.prod A B := fun _ hz ↦ by
  obtain ⟨a, ha, b, hb, rfl, _⟩ := ZFSet.mem_pairSep.mp hz
  exact ZFSet.pair_mem_prod.mpr ⟨ha, hb⟩

/-- Graph membership `⟨a, apply f a⟩ ∈ f` for `a ∈ A` and `f : A → B`. -/
theorem graph_of_isFunc {A B f a : ZFSet.{u}} (hf : ZFSet.IsFunc A B f) (ha : a ∈ A) :
    ZFSet.pair a (apply f a) ∈ f :=
  pair_apply_mem (isFunction_of_isFunc hf) ((dom_eq_of_isFunc hf).symm ▸ ha)

private theorem exists_mem_of_ne_empty {x : ZFSet.{u}} (hne : x ≠ ∅) : ∃ y, y ∈ x := by
  by_contra h
  push Not at h
  exact hne (ZFSet.ext fun y ↦ ⟨fun hy ↦ (h y hy).elim, fun hy ↦ (ZFSet.notMem_empty y hy).elim⟩)

/-- Definability of `P.Compat` inside `M`. -/
theorem def_compat_tools {M : Set ZFSet.{u}} [TransitiveModel M]
    (P : ForcingPoset M) : Definable2 M P.Compat := by
  have hT := TransitiveModel.trans (M := M)
  exact (Delta0Pred.bex_const hT P.P_mem
    ((P.delta0_le 0 1).and (P.delta0_le 0 2))).toDefinable.of_iff fun _ _ ↦ by
    simp only [envCons_zero, envCons_succ, ForcingPoset.Compat]

/-- Reflexivity of `P.Compat` on `P.P`. -/
theorem compat_refl_tools {M : Set ZFSet.{u}} [TransitiveModel M]
    (P : ForcingPoset M) {p : ZFSet.{u}} (hp : p ∈ P.P) : P.Compat p p :=
  ⟨p, hp, P.le_refl p hp, P.le_refl p hp⟩

/-- Definability of `r ↦ P.Le r p` for a parameter `p ∈ M`. -/
theorem def_le_right {M : Set ZFSet.{u}} [TransitiveModel M]
    (P : ForcingPoset M) {p : ZFSet.{u}} (hp : p ∈ M) :
    Definable1 M (fun r ↦ P.Le r p) :=
  ((P.delta0_le 1 0).spec hp).toDefinable.of_iff fun _ _ ↦ by
    simp only [envCons_zero, envCons_succ]

/-- Definability of `r ↦ P.Compat r p` for a parameter `p ∈ M`. -/
theorem def_compat_right {M : Set ZFSet.{u}} [TransitiveModel M]
    (P : ForcingPoset M) {p : ZFSet.{u}} (hp : p ∈ M) :
    Definable1 M (fun r ↦ P.Compat r p) :=
  ((def_compat_tools P).spec hp).of_iff fun _ _ ↦ by
    simp only [envCons_zero, envCons_succ]
    exact ⟨fun ⟨w, hw, h1, h2⟩ ↦ ⟨w, hw, h2, h1⟩,
      fun ⟨w, hw, h1, h2⟩ ↦ ⟨w, hw, h2, h1⟩⟩

/-- Definability of `a ↦ a ∈ dom f` for `f ∈ M`. -/
theorem def_mem_dom_const {M : Set ZFSet.{u}} [TransitiveModel M]
    {f : ZFSet.{u}} (hf : f ∈ M) : Definable1 M (fun a ↦ a ∈ dom f) := by
  have hT := TransitiveModel.trans (M := M)
  have hN := TransitiveModel.nonempty (M := M)
  exact (DefinablePred.ex (Delta0Pred.pair_mem_const hT hN hf 1 0).toDefinable).of_iff
    fun ρ _ ↦ by
      dsimp only; rw [mem_dom]; simp only [envCons_zero, envCons_succ]
      exact ⟨fun ⟨b, _, hb⟩ ↦ ⟨b, hb⟩,
        fun ⟨b, hb⟩ ↦ ⟨b, hT (ran_mem hf) (mem_ran.mpr ⟨ρ 0, hb⟩), hb⟩⟩

/-- Definability of `(y, a) ↦ y = apply f a` when `f ∈ M` is a function. -/
theorem def_apply_fn_eq {M : Set ZFSet.{u}} [TransitiveModel M]
    {f : ZFSet.{u}} (hfM : f ∈ M) (hfn : IsFunction f) :
    Definable2 M (fun y a ↦ y = apply f a) := by
  have hT := TransitiveModel.trans (M := M)
  have hN := TransitiveModel.nonempty (M := M)
  have hd : Definable2 M (fun y a ↦
      ZFSet.pair a y ∈ f ∨ (a ∉ dom f ∧ y = ∅)) :=
    (Delta0Pred.pair_mem_const hT hN hfM 1 0).toDefinable.or
      (((def_mem_dom_const hfM).reindex fun | 0 => 1 | m => m).not.and
        (DefinablePred.eq_const (empty_mem M) 0))
  exact hd.of_iff fun ρ _ ↦ by
    dsimp only
    constructor
    · rintro (hp | ⟨hnd, he⟩)
      · exact (apply_eq_of_mem hfn hp).symm
      · rw [he, apply_eq_empty_of_notMem_dom hnd]
    · intro he
      by_cases hda : ρ 1 ∈ dom f
      · exact .inl (he ▸ pair_apply_mem hfn hda)
      · exact .inr ⟨hda, he.trans (apply_eq_empty_of_notMem_dom hda)⟩

/-- Definability of `(z, a) ↦ z ∈ apply f a` when `f ∈ M` is a function. -/
theorem def_mem_apply_fn {M : Set ZFSet.{u}} [TransitiveModel M]
    {f : ZFSet.{u}} (hfM : f ∈ M) (hfn : IsFunction f) :
    Definable2 M (fun z a ↦ z ∈ apply f a) := by
  have hN := TransitiveModel.nonempty (M := M)
  exact (DefinablePred.ex
    (((def_apply_fn_eq hfM hfn).reindex fun | 0 => 0 | _ => 2).and
      (DefinablePred.mem hN 1 0))).of_iff fun ρ hρ ↦ by
    simp only [envCons_zero, envCons_succ]
    exact ⟨fun ⟨_, _, he, hm⟩ ↦ he ▸ hm,
      fun hm ↦ ⟨apply f (ρ 1), apply_mem hfM (hρ 1), rfl, hm⟩⟩

/-! ### 2. Projections and forcing order isomorphisms -/

/-- A forcing projection from `Q` onto `P` inside `M.carrier`, represented
by its internal function graph `g : Q.P → P.P`. -/
structure HasProjection {M : CTM.{u}} (P Q : ForcingPoset M.carrier) (g : ZFSet.{u}) : Prop where
  /-- The graph belongs to `M.carrier`. -/
  mem : g ∈ M.carrier
  /-- `g` is a total function from `Q.P` to `P.P`. -/
  func : ZFSet.IsFunc Q.P P.P g
  /-- `g` preserves the top condition. -/
  map_one : apply g Q.one = P.one
  /-- `g` is monotone. -/
  mono : ∀ q₁ ∈ Q.P, ∀ q₂ ∈ Q.P, Q.Le q₁ q₂ → P.Le (apply g q₁) (apply g q₂)
  /-- `g` is surjective onto `P.P`. -/
  onto : ∀ p ∈ P.P, ∃ q ∈ Q.P, apply g q = p
  /-- Any strengthening of `apply g q` lifts to a strengthening of `q`. -/
  lift : ∀ q ∈ Q.P, ∀ p ∈ P.P, P.Le p (apply g q) →
    ∃ q' ∈ Q.P, Q.Le q' q ∧ P.Le (apply g q') p

/-- The upward closure of the image of a `Q`-filter under `g : Q.P → P.P`. -/
def projImage {M : CTM.{u}} (P : ForcingPoset M.carrier) (g : ZFSet.{u})
    (H : Set ZFSet.{u}) : Set ZFSet.{u} :=
  { p ∈ P.P | ∃ q ∈ H, P.Le (apply g q) p }

/-- An internal order isomorphism between two forcing posets over `M.carrier`,
giving mutual `CompleteEmbedding`s with exact pointwise inverses. -/
structure ForcingOrderIso {M : CTM.{u}} (P Q : ForcingPoset M.carrier) where
  /-- Forward embedding `P → Q`. -/
  toEmb : CompleteEmbedding P Q
  /-- Backward embedding `Q → P`. -/
  invEmb : CompleteEmbedding Q P
  /-- Left inverse identity on `P.P`. -/
  left_inv : ∀ p ∈ P.P, apply invEmb.fn (apply toEmb.fn p) = p
  /-- Right inverse identity on `Q.P`. -/
  right_inv : ∀ q ∈ Q.P, apply toEmb.fn (apply invEmb.fn q) = q

namespace ForcingOrderIso

variable {M : CTM.{u}} {P Q : ForcingPoset M.carrier}

/-- Symmetry of `ForcingOrderIso`. -/
def symm (e : ForcingOrderIso P Q) : ForcingOrderIso Q P where
  toEmb := e.invEmb
  invEmb := e.toEmb
  left_inv := e.right_inv
  right_inv := e.left_inv

/-- Push a generic filter along `e : ForcingOrderIso P Q`. -/
def pushFilter (e : ForcingOrderIso P Q) (G : Set ZFSet.{u}) : Set ZFSet.{u} :=
  e.invEmb.preimage G

/-- `e.pushFilter G` is generic for `Q` whenever `G` is generic for `P`. -/
theorem pushFilter_generic (e : ForcingOrderIso P Q) {G : Set ZFSet.{u}}
    (hG : IsGeneric P G) : IsGeneric Q (e.pushFilter G) :=
  e.invEmb.preimage_isGeneric hG

/-- Pullback identity `e.toEmb.preimage (e.pushFilter G) = G`. -/
theorem preimage_pushFilter (e : ForcingOrderIso P Q) {G : Set ZFSet.{u}}
    (hG : IsGeneric P G) : e.toEmb.preimage (e.pushFilter G) = G := by
  ext p; constructor
  · rintro ⟨hp, _, hmem⟩
    rwa [e.left_inv p hp] at hmem
  · intro hp
    have hpP := hG.subset hp
    exact ⟨hpP, e.toEmb.apply_mem_P hpP, by rwa [e.left_inv p hpP]⟩

/-- Pushforward identity `e.pushFilter (e.toEmb.preimage H) = H`. -/
theorem pushFilter_preimage (e : ForcingOrderIso P Q) {H : Set ZFSet.{u}}
    (hH : IsGeneric Q H) : e.pushFilter (e.toEmb.preimage H) = H := by
  ext q; constructor
  · rintro ⟨hq, _, hmem⟩
    rwa [e.right_inv q hq] at hmem
  · intro hq
    have hqQ := hH.subset hq
    exact ⟨hqQ, e.invEmb.apply_mem_P hqQ, by rwa [e.right_inv q hqQ]⟩

/-- `e.toEmb.preimage` preserves the generic extension carrier identically. -/
theorem extend_preimage_eq (e : ForcingOrderIso P Q) {H : Set ZFSet.{u}}
    (hH : IsGeneric Q H) :
    (M.extend P (e.toEmb.preimage_isGeneric hH)).carrier = (M.extend Q hH).carrier := by
  refine Set.Subset.antisymm (fun x hx ↦ ?_) (fun x hx ↦ ?_)
  · obtain ⟨τ, hτm, hτn, rfl⟩ := hx
    exact ⟨e.toEmb.mapName τ, e.toEmb.mapName_mem hτm, e.toEmb.isName_mapName hτn,
      e.toEmb.val_mapName hτn⟩
  · obtain ⟨τ, hτm, hτn, rfl⟩ := hx
    refine ⟨e.invEmb.mapName τ, e.invEmb.mapName_mem hτm, e.invEmb.isName_mapName hτn, ?_⟩
    rw [e.invEmb.val_mapName hτn]
    exact congrArg (fun F ↦ val F τ) (e.pushFilter_preimage hH)

/-- `e.pushFilter` preserves the generic extension carrier identically. -/
theorem extend_pushFilter_eq (e : ForcingOrderIso P Q) {G : Set ZFSet.{u}}
    (hG : IsGeneric P G) :
    (M.extend Q (e.pushFilter_generic hG)).carrier = (M.extend P hG).carrier := by
  refine Set.Subset.antisymm (fun x hx ↦ ?_) (fun x hx ↦ ?_)
  · obtain ⟨τ, hτm, hτn, rfl⟩ := hx
    exact ⟨e.invEmb.mapName τ, e.invEmb.mapName_mem hτm, e.invEmb.isName_mapName hτn,
      e.invEmb.val_mapName hτn⟩
  · obtain ⟨τ, hτm, hτn, rfl⟩ := hx
    refine ⟨e.toEmb.mapName τ, e.toEmb.mapName_mem hτm, e.toEmb.isName_mapName hτn, ?_⟩
    rw [e.toEmb.val_mapName hτn]
    exact congrArg (fun F ↦ val F τ) (e.preimage_pushFilter hG)

/-- Build a `ForcingOrderIso` from a pair of mutually inverse order-preserving
`M.carrier`-definable maps preserving `one`. -/
def ofMutual {toFn invFn : ZFSet.{u}}
    (hto_m : toFn ∈ M.carrier) (hinv_m : invFn ∈ M.carrier)
    (hto_f : ZFSet.IsFunc P.P Q.P toFn) (hinv_f : ZFSet.IsFunc Q.P P.P invFn)
    (hto_one : apply toFn P.one = Q.one) (hinv_one : apply invFn Q.one = P.one)
    (hto_mono : ∀ p ∈ P.P, ∀ p' ∈ P.P, P.Le p p' → Q.Le (apply toFn p) (apply toFn p'))
    (hinv_mono : ∀ q ∈ Q.P, ∀ q' ∈ Q.P, Q.Le q q' → P.Le (apply invFn q) (apply invFn q'))
    (hli : ∀ p ∈ P.P, apply invFn (apply toFn p) = p)
    (hri : ∀ q ∈ Q.P, apply toFn (apply invFn q) = q) :
    ForcingOrderIso P Q where
  toEmb :=
    { fn := toFn
      fn_mem := hto_m
      isFunc := hto_f
      map_one := hto_one
      mono := hto_mono
      incompat := fun p₁ hp₁ p₂ hp₂ hinc ⟨q, hq, hq₁, hq₂⟩ ↦
        hinc ⟨apply invFn q, apply_mem_codomain hinv_f hq,
          (hli p₁ hp₁) ▸ hinv_mono q hq _ (apply_mem_codomain hto_f hp₁) hq₁,
          (hli p₂ hp₂) ▸ hinv_mono q hq _ (apply_mem_codomain hto_f hp₂) hq₂⟩
      reduction := fun q hq ↦
        ⟨apply invFn q, apply_mem_codomain hinv_f hq, fun p hp hle ↦
          ⟨apply toFn p, apply_mem_codomain hto_f hp,
            Q.le_refl _ (apply_mem_codomain hto_f hp),
            (hri q hq) ▸ hto_mono p hp _ (apply_mem_codomain hinv_f hq) hle⟩⟩ }
  invEmb :=
    { fn := invFn
      fn_mem := hinv_m
      isFunc := hinv_f
      map_one := hinv_one
      mono := hinv_mono
      incompat := fun q₁ hq₁ q₂ hq₂ hinc ⟨p, hp, hp₁, hp₂⟩ ↦
        hinc ⟨apply toFn p, apply_mem_codomain hto_f hp,
          (hri q₁ hq₁) ▸ hto_mono p hp _ (apply_mem_codomain hinv_f hq₁) hp₁,
          (hri q₂ hq₂) ▸ hto_mono p hp _ (apply_mem_codomain hinv_f hq₂) hp₂⟩
      reduction := fun p hp ↦
        ⟨apply toFn p, apply_mem_codomain hto_f hp, fun q hq hle ↦
          ⟨apply invFn q, apply_mem_codomain hinv_f hq,
            P.le_refl _ (apply_mem_codomain hinv_f hq),
            (hli p hp) ▸ hinv_mono q hq _ (apply_mem_codomain hto_f hp) hle⟩⟩ }
  left_inv := hli
  right_inv := hri

end ForcingOrderIso

/-! ### 3. Regular-open completion `roPoset P` -/

section RegularOpen

variable {M : CTM.{u}} {P Q R : ForcingPoset M.carrier} {G H : Set ZFSet.{u}}
  {p q r A B C : ZFSet.{u}}

/-- A subset `A ⊆ P.P` is regular if every condition densely compatible with `A`
already belongs to `A`. -/
def IsRegular (P : ForcingPoset M.carrier) (A : ZFSet.{u}) : Prop :=
  ∀ p ∈ P.P, (∀ p' ∈ P.P, P.Le p' p → ∃ a ∈ A, P.Compat p' a) → p ∈ A

/-- Regular subsets of `P.P` are downward closed. -/
theorem IsRegular.down {a : ZFSet.{u}} (hA : IsRegular P A) (ha : a ∈ A)
    (hp : p ∈ P.P) (hpa : P.Le p a) : p ∈ A :=
  hA p hp fun p' _ hp'p ↦
    ⟨a, ha, p', hp'p.mem_left, P.le_refl p' hp'p.mem_left, hp'p.trans hpa⟩

/-- The regular closure of `A` inside `P.P`. -/
def roClose (P : ForcingPoset M.carrier) (A : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun p ↦ ∀ p' ∈ P.P, P.Le p' p → ∃ a ∈ A, P.Compat p' a) P.P

/-- Membership in `roClose`. -/
theorem mem_roClose :
    p ∈ roClose P A ↔ p ∈ P.P ∧ ∀ p' ∈ P.P, P.Le p' p → ∃ a ∈ A, P.Compat p' a :=
  ZFSet.mem_sep

/-- `roClose P A` is a subset of `P.P`. -/
theorem roClose_sub : roClose P A ⊆ P.P :=
  ZFSet.sep_subset

/-- `roClose P A` lies in `M.carrier` whenever `A ∈ M.carrier`. -/
theorem roClose_mem (hA : A ∈ M.carrier) : roClose P A ∈ M.carrier := by
  have hT := TransitiveModel.trans (M := M.carrier)
  have hP : Definable1 M.carrier fun p ↦
      ∀ p' ∈ P.P, P.Le p' p → ∃ a ∈ A, P.Compat p' a :=
    (DefinablePred.ball_const hT P.P_mem
      ((P.delta0_le 0 1).toDefinable.imp
        (DefinablePred.bex_const hT hA
          ((def_compat_tools P).reindex fun | 0 => 1 | _ => 0)))).of_iff fun _ _ ↦ by
      simp only [envCons_zero, envCons_succ, Function.comp_apply]
  exact sep_mem_of_definable hP P.P_mem

/-- `roClose P A` is always regular. -/
theorem roClose_regular : IsRegular P (roClose P A) := by
  intro p hp h
  refine mem_roClose.mpr ⟨hp, fun p' hp' hp'p ↦ ?_⟩
  obtain ⟨b, hb, ⟨s, hs, hsp', hsb⟩⟩ := h p' hp' hp'p
  obtain ⟨a, ha, t, ht, hts, hta⟩ := (mem_roClose.mp hb).2 s hs hsb
  exact ⟨a, ha, t, ht, hts.trans hsp', hta⟩

/-- `A ∩ P.P ⊆ roClose P A`. -/
theorem mem_roClose_of_mem (hp : p ∈ P.P) (hA : p ∈ A) : p ∈ roClose P A :=
  mem_roClose.mpr ⟨hp, fun p' hp' hp'p ↦ ⟨p, hA, p', hp', P.le_refl p' hp', hp'p⟩⟩

/-- `roClose` is monotone. -/
theorem roClose_mono (h : A ⊆ B) : roClose P A ⊆ roClose P B := fun _ hp ↦
  let ⟨hpP, hr⟩ := mem_roClose.mp hp
  mem_roClose.mpr ⟨hpP, fun p' hp' hle ↦ let ⟨a, ha, hc⟩ := hr p' hp' hle; ⟨a, h ha, hc⟩⟩

/-- `roClose` fixes regular subsets of `P.P`. -/
theorem roClose_eq_of_regular (hsub : A ⊆ P.P) (hreg : IsRegular P A) : roClose P A = A :=
  ZFSet.ext fun p ↦ ⟨fun hp ↦ let ⟨hpP, hr⟩ := mem_roClose.mp hp; hreg p hpP hr,
    fun hp ↦ mem_roClose_of_mem (hsub hp) hp⟩

/-- Regularity is a definable property inside `M.carrier`. -/
theorem def_isRegular (P : ForcingPoset M.carrier) : Definable1 M.carrier (IsRegular P) := by
  have hT := TransitiveModel.trans (M := M.carrier)
  have hN := TransitiveModel.nonempty (M := M.carrier)
  exact (DefinablePred.ball_const hT P.P_mem
    ((DefinablePred.ball_const hT P.P_mem
      ((P.delta0_le 0 1).toDefinable.imp
        (DefinablePred.bex hT 2
          ((def_compat_tools P).reindex fun | 0 => 1 | _ => 0)))).imp
      (DefinablePred.mem hN 0 1))).of_iff fun _ _ ↦ by
    simp only [envCons_zero, envCons_succ, Function.comp_apply, IsRegular]

/-- The carrier of the regular-open forcing poset `roPoset P`. -/
def roCarrier (P : ForcingPoset M.carrier) : ZFSet.{u} :=
  ZFSet.sep (fun A ↦ A ≠ ∅ ∧ IsRegular P A) (powersetIn M.carrier P.P)

/-- Membership in `roCarrier`. -/
theorem mem_roCarrier :
    A ∈ roCarrier P ↔ A ∈ M.carrier ∧ A ⊆ P.P ∧ A ≠ ∅ ∧ IsRegular P A := by
  rw [roCarrier, ZFSet.mem_sep, mem_powersetIn P.P_mem]
  tauto

/-- `roCarrier P` belongs to `M.carrier`. -/
theorem roCarrier_mem (P : ForcingPoset M.carrier) : roCarrier P ∈ M.carrier := by
  have hne : Definable1 M.carrier (fun A ↦ A ≠ ∅) :=
    (DefinablePred.eq_const (empty_mem M.carrier) 0).not
  have hd : Definable1 M.carrier (fun A ↦ A ≠ ∅ ∧ IsRegular P A) :=
    hne.and (def_isRegular P)
  exact sep_mem_of_definable hd (powersetIn_mem P.P_mem)

/-- `P.P` belongs to `roCarrier P`. -/
theorem top_mem_roCarrier (P : ForcingPoset M.carrier) : P.P ∈ roCarrier P :=
  mem_roCarrier.mpr ⟨P.P_mem, fun _ h ↦ h,
    fun h ↦ ZFSet.notMem_empty P.one (h ▸ P.one_mem_P), fun _ hp _ ↦ hp⟩

/-- The regular-open forcing poset of `P`, ordered by inclusion. -/
def roPoset (P : ForcingPoset M.carrier) : ForcingPoset M.carrier where
  P := roCarrier P
  le := ZFSet.pairSep (fun A B ↦ A ⊆ B) (roCarrier P) (roCarrier P)
  one := P.P
  P_mem := roCarrier_mem P
  le_mem := by
    have hT := TransitiveModel.trans (M := M.carrier)
    have hN := TransitiveModel.nonempty (M := M.carrier)
    have hsub : Definable2 M.carrier (fun A B ↦ A ⊆ B) :=
      (DefinablePred.ball hT 0 (DefinablePred.mem hN 0 2)).of_iff fun _ _ ↦ by
        simp only [envCons_zero, envCons_succ]
        exact Iff.rfl
    exact pairSep_mem hsub (roCarrier_mem P) (roCarrier_mem P)
  one_mem := P.P_mem
  one_mem_P := top_mem_roCarrier P
  le_subset := pairSep_subset_prod
  le_refl := fun _ hA ↦ pair_mem_pairSep_iff.mpr ⟨hA, hA, fun _ h ↦ h⟩
  le_trans := fun _ _ _ h₁ h₂ ↦ by
    obtain ⟨hA, -, h1⟩ := pair_mem_pairSep_iff.mp h₁
    obtain ⟨-, hC, h2⟩ := pair_mem_pairSep_iff.mp h₂
    exact pair_mem_pairSep_iff.mpr ⟨hA, hC, fun _ h ↦ h2 (h1 h)⟩
  le_one := fun _ hA ↦ pair_mem_pairSep_iff.mpr
    ⟨hA, top_mem_roCarrier P, (mem_roCarrier.mp hA).2.1⟩

/-- Ordering in `roPoset P` is inclusion. -/
theorem roPoset_le :
    (roPoset P).Le A B ↔ A ∈ roCarrier P ∧ B ∈ roCarrier P ∧ A ⊆ B :=
  pair_mem_pairSep_iff

/-- `roClose P A` lies in `roCarrier P` whenever `A ∈ M.carrier` meets `P.P`. -/
theorem roClose_mem_ro (hA : A ∈ M.carrier) (hne : ∃ p ∈ P.P, p ∈ A) :
    roClose P A ∈ roCarrier P := by
  obtain ⟨p, hpP, hpA⟩ := hne
  exact mem_roCarrier.mpr ⟨roClose_mem hA, roClose_sub,
    fun h ↦ ZFSet.notMem_empty p (h ▸ mem_roClose_of_mem hpP hpA), roClose_regular⟩

/-- Downward closure of every `A ∈ (roPoset P).P`. -/
theorem ro_down (hA : A ∈ (roPoset P).P) (hq : q ∈ A) (hle : P.Le p q) : p ∈ A :=
  (mem_roCarrier.mp hA).2.2.2.down hq hle.mem_left hle

/-- Nonemptiness of every `A ∈ (roPoset P).P`. -/
theorem ro_nonempty (hA : A ∈ (roPoset P).P) : ∃ p, p ∈ A :=
  exists_mem_of_ne_empty (mem_roCarrier.mp hA).2.2.1

/-- Principal regular-open cone generated by `p ∈ P.P`. -/
def roCone (P : ForcingPoset M.carrier) (p : ZFSet.{u}) : ZFSet.{u} :=
  roClose P {p}

/-- Alias for `roCone P p`. -/
abbrev roElem (P : ForcingPoset M.carrier) (p : ZFSet.{u}) : ZFSet.{u} :=
  roCone P p

/-- `roCone P p` lies in `roCarrier P`. -/
theorem roCone_mem_ro (hp : p ∈ P.P) : roCone P p ∈ roCarrier P :=
  roClose_mem_ro (singleton_mem (TransitiveModel.trans P.P_mem hp))
    ⟨p, hp, ZFSet.mem_singleton.mpr rfl⟩

/-- `p` belongs to `roCone P p`. -/
theorem mem_roCone_self (hp : p ∈ P.P) : p ∈ roCone P p :=
  mem_roClose_of_mem hp (ZFSet.mem_singleton.mpr rfl)

/-- Membership characterization for `roCone P p`. -/
theorem mem_roCone {x : ZFSet.{u}} :
    x ∈ roCone P p ↔ x ∈ P.P ∧ ∀ x' ∈ P.P, P.Le x' x → P.Compat x' p := by
  rw [roCone, mem_roClose]
  exact and_congr_right fun _ ↦ forall₂_congr fun _ _ ↦ imp_congr_right fun _ ↦
    ⟨fun ⟨_, h, hc⟩ ↦ (ZFSet.mem_singleton.mp h) ▸ hc,
      fun hc ↦ ⟨p, ZFSet.mem_singleton.mpr rfl, hc⟩⟩

/-- If `p ∈ A` and `A ∈ roCarrier P`, then `roCone P p ⊆ A`. -/
theorem roCone_sub_of_mem (hA : A ∈ roCarrier P) (hp : p ∈ A) : roCone P p ⊆ A := by
  obtain ⟨_, hsub, -, hreg⟩ := mem_roCarrier.mp hA
  rw [← roClose_eq_of_regular hsub hreg]
  exact roClose_mono fun _ hx ↦ (ZFSet.mem_singleton.mp hx) ▸ hp

/-- `roCone P p ≤ A` iff `p ∈ A` for any `A ∈ roCarrier P`. -/
theorem roCone_le_iff_mem (hp : p ∈ P.P) (hA : A ∈ roCarrier P) :
    (roPoset P).Le (roCone P p) A ↔ p ∈ A := by
  rw [roPoset_le]
  refine ⟨fun h ↦ h.2.2 (mem_roCone_self hp), fun h ↦ ⟨roCone_mem_ro hp, hA, fun x hx ↦ ?_⟩⟩
  obtain ⟨hxP, hden⟩ := mem_roCone.mp hx
  exact (mem_roCarrier.mp hA).2.2.2 x hxP fun x' hx' hle ↦ ⟨p, h, hden x' hx' hle⟩

/-- Compatibility in `roPoset P` is nonempty intersection. -/
theorem roPoset_compat_iff (hA : A ∈ roCarrier P) (hB : B ∈ roCarrier P) :
    (roPoset P).Compat A B ↔ ∃ p ∈ P.P, p ∈ A ∧ p ∈ B := by
  constructor
  · rintro ⟨C, hC, hCA, hCB⟩
    obtain ⟨_, hCsub, hCne, -⟩ := mem_roCarrier.mp hC
    obtain ⟨p, hpC⟩ := exists_mem_of_ne_empty hCne
    exact ⟨p, hCsub hpC, (roPoset_le.mp hCA).2.2 hpC, (roPoset_le.mp hCB).2.2 hpC⟩
  · rintro ⟨p, hpP, hpA, hpB⟩
    exact ⟨roCone P p, roCone_mem_ro hpP,
      roPoset_le.mpr ⟨roCone_mem_ro hpP, hA, roCone_sub_of_mem hA hpA⟩,
      roPoset_le.mpr ⟨roCone_mem_ro hpP, hB, roCone_sub_of_mem hB hpB⟩⟩

/-- `roCone` reflects compatibility. -/
theorem roCone_compat_iff (hp : p ∈ P.P) (hq : q ∈ P.P) :
    (roPoset P).Compat (roCone P p) (roCone P q) ↔ P.Compat p q := by
  rw [roPoset_compat_iff (roCone_mem_ro hp) (roCone_mem_ro hq)]
  constructor
  · rintro ⟨r, hr, hrp, hrq⟩
    obtain ⟨a, ha, r₁, hr₁, hr₁r, hr₁a⟩ := (mem_roClose.mp hrp).2 r hr (P.le_refl r hr)
    obtain rfl := ZFSet.mem_singleton.mp ha
    obtain ⟨b, hb, r₂, hr₂, hr₂r₁, hr₂b⟩ := (mem_roClose.mp hrq).2 r₁ hr₁ hr₁r
    obtain rfl := ZFSet.mem_singleton.mp hb
    exact ⟨r₂, hr₂, hr₂r₁.trans hr₁a, hr₂b⟩
  · rintro ⟨r, hr, hrp, hrq⟩
    exact ⟨r, hr,
      ro_down (roCone_mem_ro hp) (mem_roCone_self hp) hrp,
      ro_down (roCone_mem_ro hq) (mem_roCone_self hq) hrq⟩

/-- `roCone P` is monotone. -/
theorem roCone_mono (h : P.Le p q) : roCone P p ⊆ roCone P q :=
  roCone_sub_of_mem (roCone_mem_ro h.mem_right)
    (ro_down (roCone_mem_ro h.mem_right) (mem_roCone_self h.mem_right) h)

/-- Definability of `(p, A) ↦ A = roCone P p` inside `M.carrier`. -/
theorem def_roCone_eq (P : ForcingPoset M.carrier) :
    Definable2 M.carrier (fun p A ↦ A = roCone P p) := by
  have hT := TransitiveModel.trans (M := M.carrier)
  have hN := TransitiveModel.nonempty (M := M.carrier)
  have hP : Definable2 M.carrier fun p A ↦
      ∀ x ∈ M.carrier, x ∈ A ↔ x ∈ P.P ∧ ∀ x' ∈ P.P, P.Le x' x → P.Compat x' p :=
    (DefinablePred.all
      ((DefinablePred.mem hN 0 2).iff
        ((DefinablePred.mem_const P.P_mem 0).and
          (DefinablePred.ball_const hT P.P_mem
            ((P.delta0_le 0 1).toDefinable.imp
              ((def_compat_tools P).reindex fun | 0 => 0 | _ => 2)))))).of_iff fun _ _ ↦ by
      simp only [envCons_zero, envCons_succ, Function.comp_apply]
  exact hP.of_iff fun ρ hρ ↦ by
    constructor
    · intro hall; refine ZFSet.ext fun x ↦ ?_
      by_cases hxM : x ∈ M.carrier
      · exact (hall x hxM).trans mem_roCone.symm
      · exact ⟨fun h ↦ (hxM (hT (hρ 1) h)).elim,
          fun h ↦ (hxM (hT P.P_mem (roClose_sub h))).elim⟩
    · intro heq x _; rw [show ρ 1 = roCone P (ρ 0) from heq]; exact mem_roCone

/-- Canonical dense `CompleteEmbedding P (roPoset P)` sending `p ↦ roCone P p`. -/
def roConeEmbed (P : ForcingPoset M.carrier) : CompleteEmbedding P (roPoset P) :=
  let fn := ZFSet.pairSep (fun p A ↦ A = roCone P p) P.P (roCarrier P)
  have hfn_m : fn ∈ M.carrier := pairSep_mem (def_roCone_eq P) P.P_mem (roCarrier_mem P)
  have hfn_f : ZFSet.IsFunc P.P (roCarrier P) fn :=
    ⟨pairSep_subset_prod, fun p hp ↦
      ⟨roCone P p, pair_mem_pairSep_iff.mpr ⟨hp, roCone_mem_ro hp, rfl⟩,
        fun _ h ↦ (pair_mem_pairSep_iff.mp h).2.2⟩⟩
  have hfn_app : ∀ {p}, p ∈ P.P → apply fn p = roCone P p := fun {p} hp ↦
    apply_eq_of_mem (isFunction_of_isFunc hfn_f)
      (pair_mem_pairSep_iff.mpr ⟨hp, roCone_mem_ro hp, rfl⟩)
  { fn := fn
    fn_mem := hfn_m
    isFunc := hfn_f
    map_one := by
      change apply fn P.one = P.P
      rw [hfn_app P.one_mem_P]
      exact ZFSet.ext fun x ↦ by
        rw [mem_roCone]
        exact ⟨And.left, fun hx ↦ ⟨hx, fun x' hx' _ ↦
          ⟨x', hx', P.le_refl x' hx', P.le_one x' hx'⟩⟩⟩
    mono := fun p hp q hq hle ↦ by
      rw [hfn_app hp, hfn_app hq]
      exact roPoset_le.mpr ⟨roCone_mem_ro hp, roCone_mem_ro hq, roCone_mono hle⟩
    incompat := fun p hp q hq hinc hc ↦ by
      rw [hfn_app hp, hfn_app hq] at hc
      exact hinc ((roCone_compat_iff hp hq).mp hc)
    reduction := fun A hA ↦ by
      obtain ⟨p, hpA⟩ := ro_nonempty hA
      have hpP := (mem_roCarrier.mp hA).2.1 hpA
      refine ⟨p, hpP, fun q hq hqp ↦ ?_⟩
      rw [hfn_app hq]
      exact ⟨roCone P q, roCone_mem_ro hq, (roPoset P).le_refl _ (roCone_mem_ro hq),
        (roCone_le_iff_mem hq hA).mpr (ro_down hA hpA hqp)⟩ }

/-- Pointwise evaluation of `roConeEmbed P`. -/
theorem apply_roConeEmbed (P : ForcingPoset M.carrier) (hp : p ∈ P.P) :
    apply (roConeEmbed P).fn p = roCone P p :=
  apply_eq_of_mem (isFunction_of_isFunc (roConeEmbed P).isFunc)
    (pair_mem_pairSep_iff.mpr ⟨hp, roCone_mem_ro hp, rfl⟩)

/-- `roPoset P` has the countable chain condition whenever `P` does. -/
theorem ro_ccc (hccc : HasCCC M.carrier P) : HasCCC M.carrier (roPoset P) := by
  intro S hSm hanti
  have hS_ro : ∀ A ∈ S, A ∈ roCarrier P := hanti.1
  have hS_inc : ∀ A ∈ S, ∀ B ∈ S, A ≠ B → ¬ (roPoset P).Compat A B := hanti.2
  have hne : ∀ A ∈ S, ∃ p ∈ P.P, p ∈ A := fun A hA ↦
    let ⟨p, hpA⟩ := ro_nonempty (hS_ro A hA)
    ⟨p, (mem_roCarrier.mp (hS_ro A hA)).2.1 hpA, hpA⟩
  have hdef_f : Definable2 M.carrier fun A p ↦ p ∈ A :=
    (Delta0Pred.mem (TransitiveModel.nonempty (M := M.carrier)) 1 0).toDefinable.of_iff
      fun _ _ ↦ Iff.rfl
  obtain ⟨f, hfm, hff, hfr⟩ := exists_selector_of_definable hSm P.P_mem hdef_f hne
  have hffun : IsFunction f := isFunction_of_isFunc hff
  have hR_anti : P.IsAntichain (ran f) := by
    refine ⟨fun p hp ↦ ?_, fun p₁ hp₁ p₂ hp₂ hne' hc ↦ ?_⟩
    · obtain ⟨A, hA⟩ := mem_ran.mp hp
      exact (ZFSet.pair_mem_prod.mp (hff.1 hA)).2
    · obtain ⟨A₁, hA₁⟩ := mem_ran.mp hp₁
      obtain ⟨A₂, hA₂⟩ := mem_ran.mp hp₂
      have hA₁S := (ZFSet.pair_mem_prod.mp (hff.1 hA₁)).1
      have hA₂S := (ZFSet.pair_mem_prod.mp (hff.1 hA₂)).1
      have hp₁A₁ : p₁ ∈ A₁ := (apply_eq_of_mem hffun hA₁) ▸ hfr A₁ hA₁S
      have hp₂A₂ : p₂ ∈ A₂ := (apply_eq_of_mem hffun hA₂) ▸ hfr A₂ hA₂S
      have hAneq : A₁ ≠ A₂ := fun heq ↦
        hne' (by rw [← apply_eq_of_mem hffun hA₁, ← apply_eq_of_mem hffun hA₂, heq])
      obtain ⟨r, hr, hr₁, hr₂⟩ := hc
      exact hS_inc A₁ hA₁S A₂ hA₂S hAneq
        ((roPoset_compat_iff (hS_ro A₁ hA₁S) (hS_ro A₂ hA₂S)).mpr
          ⟨r, hr, ro_down (hS_ro A₁ hA₁S) hp₁A₁ hr₁, ro_down (hS_ro A₂ hA₂S) hp₂A₂ hr₂⟩)
  have hR_cnt : IsCountableIn M.carrier (ran f) := hccc (ran f) (ran_mem hfm) hR_anti
  have hdef_g : Definable2 M.carrier fun p A ↦ ZFSet.pair A p ∈ f :=
    (Delta0Pred.pair_mem_const (TransitiveModel.trans (M := M.carrier))
      (TransitiveModel.nonempty (M := M.carrier)) hfm 1 0).toDefinable.of_iff
      fun _ _ ↦ Iff.rfl
  obtain ⟨g, hgm, hgf, hgr⟩ := exists_selector_of_definable (ran_mem hfm) hSm hdef_g
    fun p hp ↦ by
      obtain ⟨A, hA⟩ := mem_ran.mp hp
      exact ⟨A, (ZFSet.pair_mem_prod.mp (hff.1 hA)).1, hA⟩
  have hsub : S ⊆ ran g := fun A hA ↦ by
    have hpR : apply f A ∈ ran f := mem_ran.mpr ⟨A, graph_of_isFunc hff hA⟩
    let B := apply g (apply f A)
    have hB_pair : ZFSet.pair B (apply f A) ∈ f := hgr (apply f A) hpR
    have hB_S : B ∈ S := (ZFSet.pair_mem_prod.mp (hff.1 hB_pair)).1
    have heq : B = A := by
      by_contra hneq
      exact hS_inc B hB_S A hA hneq
        ((roPoset_compat_iff (hS_ro B hB_S) (hS_ro A hA)).mpr
          ⟨apply f A, apply_mem_codomain hff hA,
            (apply_eq_of_mem hffun hB_pair) ▸ hfr B hB_S, hfr A hA⟩)
    have hgp := graph_of_isFunc hgf hpR
    rw [show apply g (apply f A) = A from heq] at hgp
    exact mem_ran.mpr ⟨apply f A, hgp⟩
  obtain ⟨e, heM, heInj⟩ := hR_cnt
  have hT := TransitiveModel.trans (M := M.carrier)
  have hN := TransitiveModel.nonempty (M := M.carrier)
  have hdef_inv : Definable2 M.carrier fun A n ↦
      ∃ p ∈ ran f, ZFSet.pair p A ∈ g ∧ ZFSet.pair p n ∈ e :=
    (DefinablePred.bex_const hT (ran_mem hfm)
      ((Delta0Pred.pair_mem_const hT hN hgm 0 1).toDefinable.and
        (Delta0Pred.pair_mem_const hT hN heM 0 2).toDefinable)).of_iff fun _ _ ↦ by
      simp only [envCons_zero, envCons_succ]
  obtain ⟨h, hhM, hhF, hhR⟩ := exists_selector_of_definable hSm omega_mem hdef_inv
    fun A hA ↦ by
      obtain ⟨p, hp⟩ := mem_ran.mp (hsub hA)
      have hpR := (ZFSet.pair_mem_prod.mp (hgf.1 hp)).1
      obtain ⟨n, hn, -⟩ := heInj.1.2 p hpR
      exact ⟨n, (ZFSet.pair_mem_prod.mp (heInj.1.1 hn)).2, p, hpR, hp, hn⟩
  refine ⟨h, hhM, hhF, fun A₁ hA₁ A₂ hA₂ n hn h1 h2 ↦ ?_⟩
  obtain ⟨p₁, hp₁, hg₁, he₁⟩ := (apply_eq_of_mem (isFunction_of_isFunc hhF) h1) ▸ hhR A₁ hA₁
  obtain ⟨p₂, hp₂, hg₂, he₂⟩ := (apply_eq_of_mem (isFunction_of_isFunc hhF) h2) ▸ hhR A₂ hA₂
  have hp_eq : p₁ = p₂ := heInj.2 p₁ hp₁ p₂ hp₂ n hn he₁ he₂
  subst hp_eq
  exact (isFunction_of_isFunc hgf).2 p₁ A₁ A₂ hg₁ hg₂

/-- The image of a `P`-filter inside `roPoset P`. -/
def roFilter (P : ForcingPoset M.carrier) (G : Set ZFSet.{u}) : Set ZFSet.{u} :=
  { A | A ∈ roCarrier P ∧ ∃ p ∈ G, p ∈ A }

/-- The preimage of a `roPoset P`-filter inside `P`. -/
def roPreFilter (P : ForcingPoset M.carrier) (H : Set ZFSet.{u}) : Set ZFSet.{u} :=
  { p | p ∈ P.P ∧ roCone P p ∈ H }

/-- Round-trip `roPreFilter P (roFilter P G) = G` for any `P`-generic filter `G`. -/
theorem roPreFilter_roFilter_eq (hG : IsGeneric P G) :
    roPreFilter P (roFilter P G) = G := by
  ext p; constructor
  · rintro ⟨hpP, -, q, hqG, hqCone⟩
    have hpm : p ∈ M.carrier := TransitiveModel.trans P.P_mem hpP
    have hD : Definable1 M.carrier fun r ↦ P.Le r p ∨ ¬ P.Compat r p :=
      (def_le_right P hpm).or (def_compat_right P hpm).not
    obtain ⟨r, hrG, hdec, -⟩ := hG.meets_definable_denseBelow hqG hD fun w hw _ ↦ by
      by_cases hc : P.Compat w p
      · obtain ⟨v, hv, hvw, hvp⟩ := hc
        exact ⟨v, hv, hvw, .inl hvp⟩
      · exact ⟨w, hw, P.le_refl w hw, .inr hc⟩
    rcases hdec with hle | hnc
    · exact hG.upward hrG hpP hle
    · obtain ⟨s, hsG, hsq, hsr⟩ := hG.directed hqG hrG
      have hsP := hG.subset hsG
      have hsCone := ro_down (roCone_mem_ro hpP) hqCone hsq
      obtain ⟨a, ha, v, hv, hvs, hvp⟩ := (mem_roClose.mp hsCone).2 s hsP (P.le_refl s hsP)
      obtain rfl := ZFSet.mem_singleton.mp ha
      exact (hnc ⟨v, hv, hvs.trans hsr, hvp⟩).elim
  · intro hpG
    have hpP := hG.subset hpG
    exact ⟨hpP, roCone_mem_ro hpP, p, hpG, mem_roCone_self hpP⟩

/-- `roFilter P G` is `roPoset P`-generic whenever `G` is `P`-generic. -/
theorem roFilter_isGeneric (hG : IsGeneric P G) : IsGeneric (roPoset P) (roFilter P G) := by
  have hfilt : IsFilter (roPoset P) (roFilter P G) := by
    refine ⟨fun _ h ↦ h.1, ⟨top_mem_roCarrier P, P.one, hG.one_mem, P.one_mem_P⟩, ?_, ?_⟩
    · intro A B ⟨_, p, hpG, hpA⟩ hB hAB
      exact ⟨hB, p, hpG, (roPoset_le.mp hAB).2.2 hpA⟩
    · intro A B ⟨hA, p, hpG, hpA⟩ ⟨hB, q, hqG, hqB⟩
      obtain ⟨r, hrG, hrp, hrq⟩ := hG.directed hpG hqG
      have hrP := hG.subset hrG
      exact ⟨roCone P r, ⟨roCone_mem_ro hrP, r, hrG, mem_roCone_self hrP⟩,
        roPoset_le.mpr ⟨roCone_mem_ro hrP, hA, roCone_sub_of_mem hA (ro_down hA hpA hrp)⟩,
        roPoset_le.mpr ⟨roCone_mem_ro hrP, hB, roCone_sub_of_mem hB (ro_down hB hqB hrq)⟩⟩
  refine ⟨hfilt, fun D hDm hDd ↦ ?_⟩
  have hT := TransitiveModel.trans (M := M.carrier)
  have hN := TransitiveModel.nonempty (M := M.carrier)
  let D' := ZFSet.sep (fun p ↦ ∃ A ∈ D, A ∈ roCarrier P ∧ p ∈ A) P.P
  have hD'm : D' ∈ M.carrier :=
    sep_mem_of_definable
      ((DefinablePred.bex_const hT hDm
        ((DefinablePred.mem_const (roCarrier_mem P) 0).and
          (DefinablePred.mem hN 1 0))).of_iff fun _ _ ↦ by
        simp only [envCons_zero, envCons_succ]) P.P_mem
  have hD'd : P.IsDense D' := fun p hp ↦ by
    obtain ⟨A, hAD, hAle⟩ := hDd (roCone P p) (roCone_mem_ro hp)
    obtain ⟨hA, -, hAsub⟩ := roPoset_le.mp hAle
    obtain ⟨q, hqA⟩ := ro_nonempty hA
    have hqP := (mem_roCarrier.mp hA).2.1 hqA
    obtain ⟨a, ha, r, hr, hrq, hra⟩ := (mem_roClose.mp (hAsub hqA)).2 q hqP (P.le_refl q hqP)
    obtain rfl := ZFSet.mem_singleton.mp ha
    exact ⟨r, ZFSet.mem_sep.mpr ⟨hr, A, hAD, hA, ro_down hA hqA hrq⟩, hra⟩
  obtain ⟨p, hpG, hpD'⟩ := hG.meets_dense D' hD'm hD'd
  obtain ⟨-, A, hAD, hA, hpA⟩ := ZFSet.mem_sep.mp hpD'
  exact ⟨A, ⟨hA, p, hpG, hpA⟩, hAD⟩

end RegularOpen

/-! ### 4. Regular-open projections and adjoint embeddings -/

section RegularOpenProj

variable {M : CTM.{u}} {P Q R : ForcingPoset M.carrier} {G H : Set ZFSet.{u}}
  {p q r A B C : ZFSet.{u}}

/-- Pullback of a regular set along a complete embedding `i : Q → P`. -/
def roProjFn (i : CompleteEmbedding Q P) (B : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun q ↦ ∀ q' ∈ Q.P, Q.Le q' q → ∃ b ∈ B, P.Compat (apply i.fn q') b) Q.P

/-- Membership in `roProjFn`. -/
theorem mem_roProjFn (i : CompleteEmbedding Q P) :
    q ∈ roProjFn i B ↔
      q ∈ Q.P ∧ ∀ q' ∈ Q.P, Q.Le q' q → ∃ b ∈ B, P.Compat (apply i.fn q') b :=
  ZFSet.mem_sep

/-- `roProjFn i B` lies in `roCarrier Q` for every `B ∈ roCarrier P`. -/
theorem roProjFn_mem_ro (i : CompleteEmbedding Q P) (hB : B ∈ roCarrier P) :
    roProjFn i B ∈ roCarrier Q := by
  obtain ⟨hBm, hBsub, hBne, -⟩ := mem_roCarrier.mp hB
  have hT := TransitiveModel.trans (M := M.carrier)
  have hN := TransitiveModel.nonempty (M := M.carrier)
  have hmem : roProjFn i B ∈ M.carrier := by
    have hdef : Definable1 M.carrier fun q ↦
        ∀ q' ∈ Q.P, Q.Le q' q →
          ∃ b ∈ B, ∃ c ∈ P.P, ZFSet.pair q' c ∈ i.fn ∧ P.Compat c b :=
      (DefinablePred.ball_const hT Q.P_mem
        ((Q.delta0_le 0 1).toDefinable.imp
          (DefinablePred.bex_const hT hBm
            (DefinablePred.bex_const hT P.P_mem
              ((Delta0Pred.pair_mem_const hT hN i.fn_mem 2 0).toDefinable.and
                ((def_compat_tools P).reindex fun | 0 => 0 | _ => 1)))))).of_iff fun _ _ ↦ by
        simp only [envCons_zero, envCons_succ, Function.comp_apply]
    have heq : roProjFn i B = ZFSet.sep (fun q ↦
        ∀ q' ∈ Q.P, Q.Le q' q →
          ∃ b ∈ B, ∃ c ∈ P.P, ZFSet.pair q' c ∈ i.fn ∧ P.Compat c b) Q.P := by
      ext q; rw [mem_roProjFn, ZFSet.mem_sep]
      refine and_congr_right fun _ ↦ forall₂_congr fun q' hq' ↦ imp_congr_right fun _ ↦
        exists_congr fun b ↦ and_congr_right fun _ ↦
        ⟨fun hc ↦ ⟨apply i.fn q', i.apply_mem_P hq', graph_of_isFunc i.isFunc hq', hc⟩,
          fun ⟨c, _, hqc, hc⟩ ↦ (apply_eq_of_mem (isFunction_of_isFunc i.isFunc) hqc).symm ▸ hc⟩
    rw [heq]; exact sep_mem_of_definable hdef Q.P_mem
  have hreg : IsRegular Q (roProjFn i B) := by
    intro q hq h
    refine (mem_roProjFn i).mpr ⟨hq, fun q' hq' hq'q ↦ ?_⟩
    obtain ⟨a, ha, s, hs, hsq', hsa⟩ := h q' hq' hq'q
    obtain ⟨b, hb, r, hr, hrs, hrb⟩ := ((mem_roProjFn i).mp ha).2 s hs hsa
    exact ⟨b, hb, r, hr, hrs.trans (i.mono s hs q' hq' hsq'), hrb⟩
  have hne : roProjFn i B ≠ ∅ := by
    obtain ⟨p, hpB⟩ := exists_mem_of_ne_empty hBne
    obtain ⟨q, hqQ, hred⟩ := i.reduction p (hBsub hpB)
    exact fun h ↦ ZFSet.notMem_empty q (h ▸ (mem_roProjFn i).mpr
      ⟨hqQ, fun q' hq' hq'q ↦ ⟨p, hpB, hred q' hq' hq'q⟩⟩)
  exact mem_roCarrier.mpr ⟨hmem, ZFSet.sep_subset, hne, hreg⟩

/-- Internal function graph of the regular-open projection `roPoset P → roPoset Q`. -/
def roProjGraph (i : CompleteEmbedding Q P) : ZFSet.{u} :=
  ZFSet.pairSep (fun B A ↦ A = roProjFn i B) (roCarrier P) (roCarrier Q)

/-- Every complete embedding `i : Q → P` induces an exact forcing projection
from `roPoset P` onto `roPoset Q`. -/
theorem hasProjection_roProj (i : CompleteEmbedding Q P) :
    HasProjection (roPoset Q) (roPoset P) (roProjGraph i) := by
  have hT := TransitiveModel.trans (M := M.carrier)
  have hN := TransitiveModel.nonempty (M := M.carrier)
  have hdef : Definable2 M.carrier fun B A ↦ A = roProjFn i B := by
    have h : Definable2 M.carrier fun B A ↦ ∀ q ∈ M.carrier,
        q ∈ A ↔ q ∈ Q.P ∧ ∀ q' ∈ Q.P, Q.Le q' q →
          ∃ b ∈ B, ∃ c ∈ P.P, ZFSet.pair q' c ∈ i.fn ∧ P.Compat c b :=
      (DefinablePred.all
        ((DefinablePred.mem hN 0 2).iff
          ((DefinablePred.mem_const Q.P_mem 0).and
            (DefinablePred.ball_const hT Q.P_mem
              ((Q.delta0_le 0 1).toDefinable.imp
                (DefinablePred.bex hT 2
                  (DefinablePred.bex_const hT P.P_mem
                    ((Delta0Pred.pair_mem_const hT hN i.fn_mem 2 0).toDefinable.and
                      ((def_compat_tools P).reindex fun | 0 => 0 | _ => 1))))))))).of_iff
        fun _ _ ↦ by simp only [envCons_zero, envCons_succ, Function.comp_apply]
    refine h.of_iff fun ρ hρ ↦ ?_
    have hiff {q' b : ZFSet.{u}} (hq' : q' ∈ Q.P) :
        P.Compat (apply i.fn q') b ↔ ∃ c ∈ P.P, ZFSet.pair q' c ∈ i.fn ∧ P.Compat c b :=
      ⟨fun hc ↦ ⟨apply i.fn q', i.apply_mem_P hq', graph_of_isFunc i.isFunc hq', hc⟩,
        fun ⟨c, _, hqc, hc⟩ ↦ (apply_eq_of_mem (isFunction_of_isFunc i.isFunc) hqc).symm ▸ hc⟩
    constructor
    · intro hall; refine ZFSet.ext fun q ↦ ?_
      by_cases hqM : q ∈ M.carrier
      · refine (hall q hqM).trans ?_; rw [mem_roProjFn]
        exact and_congr_right fun _ ↦ forall₂_congr fun q' hq' ↦ imp_congr_right fun _ ↦
          exists_congr fun b ↦ and_congr_right fun _ ↦ (hiff hq').symm
      · exact ⟨fun hqA ↦ (hqM (hT (hρ 1) hqA)).elim,
          fun hqR ↦ (hqM (hT Q.P_mem ((mem_roProjFn i).mp hqR).1)).elim⟩
    · intro heq q _
      rw [show ρ 1 = roProjFn i (ρ 0) from heq, mem_roProjFn]
      exact and_congr_right fun _ ↦ forall₂_congr fun q' hq' ↦ imp_congr_right fun _ ↦
        exists_congr fun b ↦ and_congr_right fun _ ↦ hiff hq'
  have hmem : roProjGraph i ∈ M.carrier :=
    pairSep_mem hdef (roCarrier_mem P) (roCarrier_mem Q)
  have hfunc : ZFSet.IsFunc (roCarrier P) (roCarrier Q) (roProjGraph i) :=
    ⟨pairSep_subset_prod, fun B hB ↦
      ⟨roProjFn i B, pair_mem_pairSep_iff.mpr ⟨hB, roProjFn_mem_ro i hB, rfl⟩,
        fun _ hA ↦ (pair_mem_pairSep_iff.mp hA).2.2⟩⟩
  have happ {B : ZFSet.{u}} (hB : B ∈ roCarrier P) : apply (roProjGraph i) B = roProjFn i B :=
    apply_eq_of_mem (isFunction_of_isFunc hfunc)
      (pair_mem_pairSep_iff.mpr ⟨hB, roProjFn_mem_ro i hB, rfl⟩)
  refine ⟨hmem, hfunc, ?_, ?_, ?_, ?_⟩
  · change apply (roProjGraph i) P.P = Q.P
    rw [happ (top_mem_roCarrier P)]
    exact ZFSet.ext fun q ↦ by
      rw [mem_roProjFn]
      exact ⟨And.left, fun hq ↦ ⟨hq, fun q' hq' _ ↦
        ⟨apply i.fn q', i.apply_mem_P hq', compat_refl_tools P (i.apply_mem_P hq')⟩⟩⟩
  · intro B₁ hB₁ B₂ hB₂ hle
    rw [happ hB₁, happ hB₂]
    refine roPoset_le.mpr ⟨roProjFn_mem_ro i hB₁, roProjFn_mem_ro i hB₂, fun q hq ↦ ?_⟩
    obtain ⟨hqQ, hr⟩ := (mem_roProjFn i).mp hq
    refine (mem_roProjFn i).mpr ⟨hqQ, fun q' hq' hq'q ↦ ?_⟩
    obtain ⟨b, hb, hc⟩ := hr q' hq' hq'q
    exact ⟨b, (roPoset_le.mp hle).2.2 hb, hc⟩
  · intro A hA
    obtain ⟨hAm, hAsub, hAne, hAreg⟩ := mem_roCarrier.mp hA
    let B := roClose P (ZFSet.sep (fun p ↦ ∃ a ∈ A, ZFSet.pair a p ∈ i.fn) P.P)
    have hSm : ZFSet.sep (fun p ↦ ∃ a ∈ A, ZFSet.pair a p ∈ i.fn) P.P ∈ M.carrier :=
      sep_mem_of_definable
        ((DefinablePred.bex_const hT hAm
          (Delta0Pred.pair_mem_const hT hN i.fn_mem 0 1).toDefinable).of_iff fun _ _ ↦ by
          simp only [envCons_zero, envCons_succ]) P.P_mem
    obtain ⟨a₀, ha₀A⟩ := exists_mem_of_ne_empty hAne
    have hB : B ∈ roCarrier P := roClose_mem_ro hSm
      ⟨apply i.fn a₀, i.apply_mem_P (hAsub ha₀A),
        ZFSet.mem_sep.mpr ⟨i.apply_mem_P (hAsub ha₀A), a₀, ha₀A,
          graph_of_isFunc i.isFunc (hAsub ha₀A)⟩⟩
    refine ⟨B, hB, ?_⟩
    rw [happ hB]; ext q; rw [mem_roProjFn]
    constructor
    · rintro ⟨hqQ, hr⟩
      refine hAreg q hqQ fun q' hq' hq'q ↦ ?_
      obtain ⟨b, hbB, s, hs, hsq', hsb⟩ := hr q' hq' hq'q
      obtain ⟨p, hpS, t, ht, hts, htp⟩ := (mem_roClose.mp hbB).2 s hs hsb
      obtain ⟨-, a, haA, hpa⟩ := ZFSet.mem_sep.mp hpS
      have hpeq : p = apply i.fn a := (apply_eq_of_mem (isFunction_of_isFunc i.isFunc) hpa).symm
      refine ⟨a, haA, ?_⟩
      by_contra hinc
      exact i.incompat q' hq' a (hAsub haA) hinc ⟨t, ht, hts.trans hsq', hpeq ▸ htp⟩
    · intro hqA
      refine ⟨hAsub hqA, fun q' hq' hq'q ↦ ?_⟩
      exact ⟨apply i.fn q',
        mem_roClose_of_mem (i.apply_mem_P hq')
          (ZFSet.mem_sep.mpr ⟨i.apply_mem_P hq', q', hAreg.down hqA hq' hq'q,
            graph_of_isFunc i.isFunc hq'⟩),
        compat_refl_tools P (i.apply_mem_P hq')⟩
  · intro B hB A hA hle
    rw [happ hB] at hle
    have hAsub := (roPoset_le.mp hle).2.2
    obtain ⟨q, hqA⟩ := ro_nonempty hA
    have hqQ := (mem_roCarrier.mp hA).2.1 hqA
    obtain ⟨b, hbB, p₀, hp₀, hp₀q, hp₀b⟩ :=
      ((mem_roProjFn i).mp (hAsub hqA)).2 q hqQ (Q.le_refl q hqQ)
    have hC := roCone_mem_ro hp₀
    refine ⟨roCone P p₀, hC,
      roPoset_le.mpr ⟨hC, hB, roCone_sub_of_mem hB (ro_down hB hbB hp₀b)⟩, ?_⟩
    rw [happ hC]
    refine roPoset_le.mpr ⟨roProjFn_mem_ro i hC, hA, fun q' hq' ↦ ?_⟩
    obtain ⟨hq'Q, hr⟩ := (mem_roProjFn i).mp hq'
    refine (mem_roCarrier.mp hA).2.2.2 q' hq'Q fun q'' hq'' hq''q' ↦ ?_
    obtain ⟨c, hc, s, hs, hsq'', hsc⟩ := hr q'' hq'' hq''q'
    obtain ⟨d, hd, t, ht, hts, htd⟩ := (mem_roClose.mp hc).2 s hs hsc
    obtain rfl := ZFSet.mem_singleton.mp hd
    refine ⟨q, hqA, ?_⟩
    by_contra hinc
    exact i.incompat q'' hq'' q hqQ hinc ⟨t, ht, hts.trans hsq'', htd.trans hp₀q⟩

/-- Evaluation of `roProjGraph i` on `B ∈ roCarrier P`. -/
theorem roProjGraph_apply (i : CompleteEmbedding Q P) (hB : B ∈ roCarrier P) :
    apply (roProjGraph i) B = roProjFn i B :=
  apply_eq_of_mem (isFunction_of_isFunc (hasProjection_roProj i).func)
    (pair_mem_pairSep_iff.mpr ⟨hB, roProjFn_mem_ro i hB, rfl⟩)

/-- The adjoint right-padding embedding `(roPoset Q).P → (roPoset P).P` induced
by a complete embedding `i : Q → P`. -/
def roEmbedFn (i : CompleteEmbedding Q P) (A : ZFSet.{u}) : ZFSet.{u} :=
  roClose P (ZFSet.sep (fun p ↦ ∃ a ∈ A, ZFSet.pair a p ∈ i.fn) P.P)

/-- `roEmbedFn i A` lies in `roCarrier P`. -/
theorem roEmbedFn_mem_ro (i : CompleteEmbedding Q P) (hA : A ∈ roCarrier Q) :
    roEmbedFn i A ∈ roCarrier P := by
  have hT := TransitiveModel.trans (M := M.carrier)
  have hN := TransitiveModel.nonempty (M := M.carrier)
  obtain ⟨hAm, hAsub, hAne, -⟩ := mem_roCarrier.mp hA
  have hSm : ZFSet.sep (fun p ↦ ∃ a ∈ A, ZFSet.pair a p ∈ i.fn) P.P ∈ M.carrier :=
    sep_mem_of_definable
      ((DefinablePred.bex_const hT hAm
        (Delta0Pred.pair_mem_const hT hN i.fn_mem 0 1).toDefinable).of_iff fun _ _ ↦ by
        simp only [envCons_zero, envCons_succ]) P.P_mem
  obtain ⟨a₀, ha₀A⟩ := exists_mem_of_ne_empty hAne
  exact roClose_mem_ro hSm
    ⟨apply i.fn a₀, i.apply_mem_P (hAsub ha₀A),
      ZFSet.mem_sep.mpr ⟨i.apply_mem_P (hAsub ha₀A), a₀, ha₀A,
        graph_of_isFunc i.isFunc (hAsub ha₀A)⟩⟩

/-- Exact retraction: `roProjFn i (roEmbedFn i A) = A`. -/
theorem roProjFn_roEmbedFn (i : CompleteEmbedding Q P) (hA : A ∈ roCarrier Q) :
    roProjFn i (roEmbedFn i A) = A := by
  have hAsub := (mem_roCarrier.mp hA).2.1
  have hAreg := (mem_roCarrier.mp hA).2.2.2
  ext q; rw [mem_roProjFn]
  constructor
  · rintro ⟨hqQ, hr⟩
    refine hAreg q hqQ fun q' hq' hq'q ↦ ?_
    obtain ⟨b, hbB, s, hs, hsq', hsb⟩ := hr q' hq' hq'q
    obtain ⟨p, hpS, t, ht, hts, htp⟩ := (mem_roClose.mp hbB).2 s hs hsb
    obtain ⟨-, a, haA, hpa⟩ := ZFSet.mem_sep.mp hpS
    have hpeq : p = apply i.fn a := (apply_eq_of_mem (isFunction_of_isFunc i.isFunc) hpa).symm
    refine ⟨a, haA, ?_⟩
    by_contra hinc
    exact i.incompat q' hq' a (hAsub haA) hinc ⟨t, ht, hts.trans hsq', hpeq ▸ htp⟩
  · intro hqA
    refine ⟨hAsub hqA, fun q' hq' hq'q ↦ ?_⟩
    exact ⟨apply i.fn q',
      mem_roClose_of_mem (i.apply_mem_P hq')
        (ZFSet.mem_sep.mpr ⟨i.apply_mem_P hq', q', hAreg.down hqA hq' hq'q,
          graph_of_isFunc i.isFunc hq'⟩),
      compat_refl_tools P (i.apply_mem_P hq')⟩

/-- Exact Galois adjunction: `roProjFn i B ⊆ A ↔ B ⊆ roEmbedFn i A`. -/
theorem ro_pull_cone_iff (i : CompleteEmbedding Q P)
    (hB : B ∈ roCarrier P) (hA : A ∈ roCarrier Q) :
    roProjFn i B ⊆ A ↔ B ⊆ roEmbedFn i A := by
  constructor
  · intro hsub p hpB
    have hBsub := (mem_roCarrier.mp hB).2.1
    refine mem_roClose.mpr ⟨hBsub hpB, fun p' hp' hp'p ↦ ?_⟩
    have hp'B := ro_down hB hpB hp'p
    obtain ⟨q, hqQ, hred⟩ := i.reduction p' hp'
    have hqP : q ∈ roProjFn i B :=
      (mem_roProjFn i).mpr ⟨hqQ, fun q' hq' hq'q ↦ ⟨p', hp'B, hred q' hq' hq'q⟩⟩
    exact ⟨apply i.fn q,
      ZFSet.mem_sep.mpr ⟨i.apply_mem_P hqQ, q, hsub hqP, graph_of_isFunc i.isFunc hqQ⟩,
      (hred q hqQ (Q.le_refl q hqQ)).symm⟩
  · intro hsub q hq
    have hq' := (mem_roProjFn i).mp hq
    rw [← roProjFn_roEmbedFn i hA]
    exact (mem_roProjFn i).mpr ⟨hq'.1, fun q' hq'Q hq'q ↦
      let ⟨b, hbB, hc⟩ := hq'.2 q' hq'Q hq'q; ⟨b, hsub hbB, hc⟩⟩

/-- Coherent composition of `roEmbedFn` along commuting complete embeddings. -/
theorem roEmbedFn_comp {i₁ : CompleteEmbedding P Q} {i₂ : CompleteEmbedding Q R}
    {i₁₂ : CompleteEmbedding P R}
    (hcomp : ∀ p ∈ P.P, apply i₁₂.fn p = apply i₂.fn (apply i₁.fn p))
    (hA : A ∈ roCarrier P) :
    roEmbedFn i₁₂ A = roEmbedFn i₂ (roEmbedFn i₁ A) := by
  have h12 := roEmbedFn_mem_ro i₁₂ hA
  have hAsub := (mem_roCarrier.mp hA).2.1
  refine ZFSet.ext fun r ↦ ⟨fun hr ↦ ?_, fun hr ↦ ?_⟩
  · refine roClose_mono (fun x hx ↦ ?_) hr
    obtain ⟨hxR, a, haA, hxa⟩ := ZFSet.mem_sep.mp hx
    have hxeq : x = apply i₂.fn (apply i₁.fn a) :=
      (apply_eq_of_mem (isFunction_of_isFunc i₁₂.isFunc) hxa).symm.trans (hcomp a (hAsub haA))
    exact ZFSet.mem_sep.mpr ⟨hxR, apply i₁.fn a,
      mem_roClose_of_mem (i₁.apply_mem_P (hAsub haA))
        (ZFSet.mem_sep.mpr ⟨i₁.apply_mem_P (hAsub haA), a, haA,
          graph_of_isFunc i₁.isFunc (hAsub haA)⟩),
      hxeq ▸ graph_of_isFunc i₂.isFunc (i₁.apply_mem_P (hAsub haA))⟩
  · refine (mem_roCarrier.mp h12).2.2.2 r (roClose_sub hr) fun r' hr' hr'r ↦ ?_
    obtain ⟨b, hbS, s, hs, hsr', hsb⟩ := (mem_roClose.mp hr).2 r' hr' hr'r
    obtain ⟨-, q, hqE, hbq⟩ := ZFSet.mem_sep.mp hbS
    have hbeq : b = apply i₂.fn q := (apply_eq_of_mem (isFunction_of_isFunc i₂.isFunc) hbq).symm
    obtain ⟨s₀, hs₀, hred⟩ := i₂.reduction s hs
    have hcs₀q : Q.Compat s₀ q := by
      by_contra hinc
      obtain ⟨u, hu, hus₀, hus⟩ := hred s₀ hs₀ (Q.le_refl s₀ hs₀)
      exact i₂.incompat s₀ hs₀ q (roClose_sub hqE) hinc
        ⟨u, hu, hus₀, hus.trans (hbeq ▸ hsb)⟩
    obtain ⟨s', hs', hs's₀, hs'q⟩ := hcs₀q
    obtain ⟨c, hcS, t, ht, hts', htc⟩ := (mem_roClose.mp hqE).2 s' hs' hs'q
    obtain ⟨-, a, haA, hca⟩ := ZFSet.mem_sep.mp hcS
    have hceq : c = apply i₁.fn a := (apply_eq_of_mem (isFunction_of_isFunc i₁.isFunc) hca).symm
    obtain ⟨u, hu, hut, hus⟩ := hred t ht (hts'.trans hs's₀)
    have hle_a : R.Le u (apply i₁₂.fn a) := by
      rw [hcomp a (hAsub haA)]
      exact hut.trans (i₂.mono t ht (apply i₁.fn a) (i₁.apply_mem_P (hAsub haA)) (hceq ▸ htc))
    exact ⟨apply i₁₂.fn a,
      mem_roClose_of_mem (i₁₂.apply_mem_P (hAsub haA))
        (ZFSet.mem_sep.mpr ⟨i₁₂.apply_mem_P (hAsub haA), a, haA,
          graph_of_isFunc i₁₂.isFunc (hAsub haA)⟩),
      u, hu, hus.trans hsr', hle_a⟩

/-- Every `roPoset P`-generic filter pulls back via `roPreFilter P` to a `P`-generic
filter with `roFilter P (roPreFilter P H) = H`. -/
theorem roPreFilter_generic_core (hH : IsGeneric (roPoset P) H) :
    ∃ _hG : IsGeneric P (roPreFilter P H), roFilter P (roPreFilter P H) = H := by
  have hT := TransitiveModel.trans (M := M.carrier)
  have hN := TransitiveModel.nonempty (M := M.carrier)
  have hfilt : IsFilter P (roPreFilter P H) := by
    refine ⟨fun _ h ↦ h.1, ⟨P.one_mem_P, ?_⟩, ?_, ?_⟩
    · have heq : roCone P P.one = P.P := ZFSet.ext fun x ↦ by
        rw [mem_roCone]
        exact ⟨And.left, fun hx ↦ ⟨hx, fun x' hx' _ ↦
          ⟨x', hx', P.le_refl x' hx', P.le_one x' hx'⟩⟩⟩
      exact heq.symm ▸ hH.one_mem
    · intro p q ⟨hpP, hpH⟩ hqP hpq
      exact ⟨hqP, hH.upward hpH (roCone_mem_ro hqP)
        (roPoset_le.mpr ⟨roCone_mem_ro hpP, roCone_mem_ro hqP, roCone_mono hpq⟩)⟩
    · intro p q ⟨hpP, hpH⟩ ⟨hqP, hqH⟩
      obtain ⟨A, hAH, hAp, hAq⟩ := hH.directed hpH hqH
      have hA := hH.subset hAH
      have hpm := hT P.P_mem hpP; have hqm := hT P.P_mem hqP
      have hAm := hT (roCarrier_mem P) hA
      let D := ZFSet.sep (fun B ↦ (∃ r ∈ P.P, B = roCone P r ∧ P.Le r p ∧ P.Le r q) ∨
        ¬ (roPoset P).Compat B A) (roCarrier P)
      have hDm : D ∈ M.carrier := by
        have hd : Definable1 M.carrier fun B ↦
            (∃ r ∈ P.P, B = roCone P r ∧ P.Le r p ∧ P.Le r q) ∨ ¬ (roPoset P).Compat B A :=
          ((DefinablePred.bex_const hT P.P_mem
            ((def_roCone_eq P).and
              (((def_le_right P hpm).and (def_le_right P hqm)).reindex
                fun | 0 => 0 | m => m))).or
            (def_compat_right (roPoset P) hAm).not).of_iff fun _ _ ↦ by
            simp only [envCons_zero, envCons_succ, Function.comp_apply]
        exact sep_mem_of_definable hd (roCarrier_mem P)
      have hDd : (roPoset P).IsDense D := fun B hB ↦ by
        by_cases hc : (roPoset P).Compat B A
        · obtain ⟨C, hC, hCB, hCA⟩ := hc
          obtain ⟨x, hxC⟩ := ro_nonempty hC
          have hxP := (mem_roCarrier.mp hC).2.1 hxC
          have hxp : x ∈ roCone P p := (roPoset_le.mp hAp).2.2 ((roPoset_le.mp hCA).2.2 hxC)
          have hxq : x ∈ roCone P q := (roPoset_le.mp hAq).2.2 ((roPoset_le.mp hCA).2.2 hxC)
          obtain ⟨a, ha, x₁, hx₁, hx₁x, hx₁a⟩ := (mem_roClose.mp hxp).2 x hxP (P.le_refl x hxP)
          obtain rfl := ZFSet.mem_singleton.mp ha
          obtain ⟨b, hb, x₂, hx₂, hx₂x₁, hx₂b⟩ := (mem_roClose.mp hxq).2 x₁ hx₁ hx₁x
          obtain rfl := ZFSet.mem_singleton.mp hb
          exact ⟨roCone P x₂,
            ZFSet.mem_sep.mpr ⟨roCone_mem_ro hx₂,
              .inl ⟨x₂, hx₂, rfl, hx₂x₁.trans hx₁a, hx₂b⟩⟩,
            roPoset_le.mpr ⟨roCone_mem_ro hx₂, hB,
              roCone_sub_of_mem hB
                ((roPoset_le.mp hCB).2.2 (ro_down hC hxC (hx₂x₁.trans hx₁x)))⟩⟩
        · exact ⟨B, ZFSet.mem_sep.mpr ⟨hB, .inr hc⟩, (roPoset P).le_refl B hB⟩
      obtain ⟨B, hBH, hBD⟩ := hH.meets_dense D hDm hDd
      rcases (ZFSet.mem_sep.mp hBD).2 with ⟨r, hrP, rfl, hrp, hrq⟩ | hinc
      · exact ⟨r, ⟨hrP, hBH⟩, hrp, hrq⟩
      · obtain ⟨C, hCH, hCB, hCA⟩ := hH.directed hBH hAH
        exact (hinc ⟨C, hH.subset hCH, hCB, hCA⟩).elim
  have hG : IsGeneric P (roPreFilter P H) := by
    refine ⟨hfilt, fun D hDm hDd ↦ ?_⟩
    let E := ZFSet.sep (fun A ↦ ∃ p ∈ D, p ∈ P.P ∧ A = roCone P p) (roCarrier P)
    have hEm : E ∈ M.carrier :=
      sep_mem_of_definable
        ((DefinablePred.bex_const hT hDm
          ((DefinablePred.mem_const P.P_mem 0).and (def_roCone_eq P))).of_iff fun _ _ ↦ by
          simp only [envCons_zero, envCons_succ]) (roCarrier_mem P)
    have hEd : (roPoset P).IsDense E := fun A hA ↦ by
      obtain ⟨q, hqA⟩ := ro_nonempty hA
      have hqP := (mem_roCarrier.mp hA).2.1 hqA
      obtain ⟨p, hpD, hpq⟩ := hDd q hqP
      have hpP := hpq.mem_left
      exact ⟨roCone P p, ZFSet.mem_sep.mpr ⟨roCone_mem_ro hpP, p, hpD, hpP, rfl⟩,
        roPoset_le.mpr ⟨roCone_mem_ro hpP, hA, roCone_sub_of_mem hA (ro_down hA hqA hpq)⟩⟩
    obtain ⟨A, hAH, hAE⟩ := hH.meets_dense E hEm hEd
    obtain ⟨-, p, hpD, hpP, rfl⟩ := ZFSet.mem_sep.mp hAE
    exact ⟨p, ⟨hpP, hAH⟩, hpD⟩
  have hro : roFilter P (roPreFilter P H) = H := by
    ext A; constructor
    · rintro ⟨hA, p, ⟨hpP, hpH⟩, hpA⟩
      exact hH.upward hpH hA ((roCone_le_iff_mem hpP hA).mpr hpA)
    · intro hAH
      have hA := hH.subset hAH
      have hAm := hT (roCarrier_mem P) hA
      let E := ZFSet.sep (fun B ↦ (∃ p ∈ A, B = roCone P p) ∨ ¬ (roPoset P).Compat B A)
        (roCarrier P)
      have hEm : E ∈ M.carrier :=
        sep_mem_of_definable
          (((DefinablePred.bex_const hT hAm (def_roCone_eq P)).or
            (def_compat_right (roPoset P) hAm).not).of_iff fun _ _ ↦ by
            simp only [envCons_zero, envCons_succ]) (roCarrier_mem P)
      have hEd : (roPoset P).IsDense E := fun B hB ↦ by
        by_cases hc : (roPoset P).Compat B A
        · obtain ⟨C, hC, hCB, hCA⟩ := hc
          obtain ⟨p, hpC⟩ := ro_nonempty hC
          have hpP := (mem_roCarrier.mp hC).2.1 hpC
          exact ⟨roCone P p,
            ZFSet.mem_sep.mpr ⟨roCone_mem_ro hpP, .inl ⟨p, (roPoset_le.mp hCA).2.2 hpC, rfl⟩⟩,
            roPoset_le.mpr ⟨roCone_mem_ro hpP, hB,
              roCone_sub_of_mem hB ((roPoset_le.mp hCB).2.2 hpC)⟩⟩
        · exact ⟨B, ZFSet.mem_sep.mpr ⟨hB, .inr hc⟩, (roPoset P).le_refl B hB⟩
      obtain ⟨B, hBH, hBE⟩ := hH.meets_dense E hEm hEd
      rcases (ZFSet.mem_sep.mp hBE).2 with ⟨p, hpA, rfl⟩ | hinc
      · exact ⟨hA, p, ⟨(mem_roCarrier.mp hA).2.1 hpA, hBH⟩, hpA⟩
      · obtain ⟨C, hCH, hCB, hCA⟩ := hH.directed hBH hAH
        exact (hinc ⟨C, hH.subset hCH, hCB, hCA⟩).elim
  exact ⟨hG, hro⟩

/-- `projImage` along `roProjGraph i` equals `roFilter Q` of `i.preimage`. -/
theorem roProjImage_eq_roFilter_preimage (i : CompleteEmbedding Q P)
    (hH : IsGeneric (roPoset P) H) :
    projImage (roPoset Q) (roProjGraph i) H = roFilter Q (i.preimage (roPreFilter P H)) := by
  obtain ⟨hG, hro⟩ := roPreFilter_generic_core hH
  ext A; constructor
  · rintro ⟨hA, B, hBH, hle⟩
    rw [roProjGraph_apply i (hH.subset hBH)] at hle
    obtain ⟨hBro, p₀, hp₀G, hp₀B⟩ := (hro.symm ▸ hBH : B ∈ roFilter P (roPreFilter P H))
    have hT := TransitiveModel.trans (M := M.carrier)
    have hN := TransitiveModel.nonempty (M := M.carrier)
    have hpm := hT P.P_mem (hG.subset hp₀G)
    have hRm := (mem_roCarrier.mp (roProjFn_mem_ro i hBro)).1
    have hdef : Definable1 M.carrier fun r ↦
        (∃ q ∈ roProjFn i B, P.Le r (apply i.fn q)) ∨ ¬ P.Compat r p₀ := by
      have h1 : Definable1 M.carrier fun r ↦
          (∃ q ∈ roProjFn i B, ∃ c ∈ P.P, ZFSet.pair q c ∈ i.fn ∧ P.Le r c) ∨
          ¬ P.Compat r p₀ :=
        ((DefinablePred.bex_const hT hRm
          (DefinablePred.bex_const hT P.P_mem
            ((Delta0Pred.pair_mem_const hT hN i.fn_mem 1 0).toDefinable.and
              (P.delta0_le 2 0).toDefinable))).or
          (def_compat_right P hpm).not).of_iff fun _ _ ↦ by
          simp only [envCons_zero, envCons_succ]
      exact h1.of_iff fun _ _ ↦ or_congr_left (exists_congr fun q ↦ and_congr_right fun hq ↦ by
        have hqQ := ((mem_roProjFn i).mp hq).1
        exact ⟨fun ⟨_, _, hqc, hr⟩ ↦
            (apply_eq_of_mem (isFunction_of_isFunc i.isFunc) hqc).symm ▸ hr,
          fun hr ↦ ⟨apply i.fn q, i.apply_mem_P hqQ, graph_of_isFunc i.isFunc hqQ, hr⟩⟩)
    have hd : P.IsDense (ZFSet.sep (fun r ↦
        (∃ q ∈ roProjFn i B, P.Le r (apply i.fn q)) ∨ ¬ P.Compat r p₀) P.P) := by
      intro r hr
      by_cases hc : P.Compat r p₀
      · obtain ⟨w, hw, hwr, hwp₀⟩ := hc
        have hwB := ro_down hBro hp₀B hwp₀
        obtain ⟨q₀, hq₀, hred⟩ := i.reduction w hw
        have hq₀R : q₀ ∈ roProjFn i B := (mem_roProjFn i).mpr ⟨hq₀, fun q' hq' hq'q ↦
          let ⟨u, hu, huq', huw⟩ := hred q' hq' hq'q; ⟨w, hwB, u, hu, huq', huw⟩⟩
        obtain ⟨u, hu, huq₀, huw⟩ := hred q₀ hq₀ (Q.le_refl q₀ hq₀)
        exact ⟨u, ZFSet.mem_sep.mpr ⟨hu, .inl ⟨q₀, hq₀R, huq₀⟩⟩, huw.trans hwr⟩
      · exact ⟨r, ZFSet.mem_sep.mpr ⟨hr, .inr hc⟩, P.le_refl r hr⟩
    obtain ⟨r, hrG, hrE⟩ := hG.meets_dense _ (sep_mem_of_definable hdef P.P_mem) hd
    rcases (ZFSet.mem_sep.mp hrE).2 with ⟨q, hqR, hrq⟩ | hinc
    · have hqQ := ((mem_roProjFn i).mp hqR).1
      exact ⟨hA, q, ⟨hqQ, hG.upward hrG (i.apply_mem_P hqQ) hrq⟩, (roPoset_le.mp hle).2.2 hqR⟩
    · obtain ⟨w, hwG, hwr, hwp₀⟩ := hG.directed hrG hp₀G
      exact (hinc ⟨w, hG.subset hwG, hwr, hwp₀⟩).elim
  · rintro ⟨hA, q, ⟨hqQ, hqG⟩, hqA⟩
    have hiqP := i.apply_mem_P hqQ
    refine ⟨hA, roCone P (apply i.fn q), hqG.2, ?_⟩
    rw [roProjGraph_apply i (roCone_mem_ro hiqP)]
    refine roPoset_le.mpr ⟨roProjFn_mem_ro i (roCone_mem_ro hiqP), hA, fun q' hq' ↦ ?_⟩
    obtain ⟨hq'Q, hden⟩ := (mem_roProjFn i).mp hq'
    refine (mem_roCarrier.mp hA).2.2.2 q' hq'Q fun q'' hq'' hq''q' ↦ ?_
    obtain ⟨b, hbC, s, hs, hsq'', hsb⟩ := hden q'' hq'' hq''q'
    obtain ⟨a, ha, t, ht, hts, hta⟩ := (mem_roClose.mp hbC).2 s hs hsb
    obtain rfl := ZFSet.mem_singleton.mp ha
    refine ⟨q, hqA, ?_⟩
    by_contra hinc
    exact i.incompat q'' hq'' q hqQ hinc ⟨t, ht, hts.trans hsq'', hta⟩

/-- `roProjGraph i` commutes with `roFilter` and `CompleteEmbedding.preimage`. -/
theorem roNorm_proj_comm (i : CompleteEmbedding Q P) {G : Set ZFSet.{u}} (hG : IsGeneric P G) :
    projImage (roPoset Q) (roProjGraph i) (roFilter P G) = roFilter Q (i.preimage G) := by
  have _ := roFilter_isGeneric hG
  have h := roProjImage_eq_roFilter_preimage i (roFilter_isGeneric hG)
  rwa [roPreFilter_roFilter_eq hG] at h

end RegularOpenProj

/-! ### 5. Pulling `roPoset P`-names back to `P`-names -/

section UnroName

variable {M : CTM.{u}}

/-- Pull a `roPoset P`-name `τ` back to a `P`-name by replacing every
condition `A ∈ roCarrier P` with all `p ∈ A`. -/
noncomputable def unroName (P : ForcingPoset M.carrier) (τ : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sUnion (ZFSet.range fun pr :
      ZFSet.sep (fun z ↦ ∃ σ ∈ dom τ, ∃ A ∈ roCarrier P, z = ZFSet.pair σ A) τ ↦
    let σ := ZFSet.sUnion (ZFSet.sep (fun σ' ↦ ∃ A ∈ roCarrier P, pr.val = ZFSet.pair σ' A)
      (dom τ))
    let A := ZFSet.sUnion (ZFSet.sep (fun A' ↦ ∃ σ' ∈ dom τ, pr.val = ZFSet.pair σ' A')
      (roCarrier P))
    ZFSet.prod {unroName P σ} A)
termination_by τ.rank
decreasing_by
  have hp := pr.property
  obtain ⟨_, σ', hσ'dom, A', hA'ro, hpeq⟩ := ZFSet.mem_sep.mp hp
  have heq : ZFSet.sUnion
      (ZFSet.sep (fun s ↦ ∃ A ∈ roCarrier P, pr.val = ZFSet.pair s A) (dom τ)) = σ' := by
    have hsep : ZFSet.sep (fun s ↦ ∃ A ∈ roCarrier P, pr.val = ZFSet.pair s A) (dom τ) = {σ'} := by
      ext s; rw [ZFSet.mem_sep, ZFSet.mem_singleton]
      exact ⟨fun ⟨_, A, _, hp'⟩ ↦ (ZFSet.pair_inj.mp (hp'.symm.trans hpeq)).1,
        fun h ↦ h ▸ ⟨hσ'dom, A', hA'ro, hpeq⟩⟩
    rw [hsep, ZFSet.sUnion_singleton]
  rw [heq]
  exact rank_lt_of_mem_dom hσ'dom

/-- Exact membership characterization of `unroName P τ`. -/
theorem mem_unroName (P : ForcingPoset M.carrier) {τ z : ZFSet.{u}} :
    z ∈ unroName P τ ↔
      ∃ σ A p, ZFSet.pair σ A ∈ τ ∧ A ∈ roCarrier P ∧ p ∈ A ∧
        z = ZFSet.pair (unroName P σ) p := by
  rw [unroName, ZFSet.mem_sUnion]
  constructor
  · rintro ⟨B, hB, hzB⟩
    obtain ⟨⟨pr, hpr⟩, rfl⟩ := ZFSet.mem_range.mp hB
    obtain ⟨hprτ, σ, hσdom, A, hAro, hpeq⟩ := ZFSet.mem_sep.mp hpr
    have hσeq : ZFSet.sUnion
        (ZFSet.sep (fun σ' ↦ ∃ A' ∈ roCarrier P, pr = ZFSet.pair σ' A') (dom τ)) = σ := by
      have hsep : ZFSet.sep (fun σ' ↦ ∃ A' ∈ roCarrier P, pr = ZFSet.pair σ' A') (dom τ) = {σ} := by
        ext σ'; rw [ZFSet.mem_sep, ZFSet.mem_singleton]
        exact ⟨fun ⟨_, A', _, hp'⟩ ↦ (ZFSet.pair_inj.mp (hp'.symm.trans hpeq)).1,
          fun h ↦ h ▸ ⟨hσdom, A, hAro, hpeq⟩⟩
      rw [hsep, ZFSet.sUnion_singleton]
    have hAeq : ZFSet.sUnion
        (ZFSet.sep (fun A' ↦ ∃ σ' ∈ dom τ, pr = ZFSet.pair σ' A') (roCarrier P)) = A := by
      have hsep : ZFSet.sep (fun A' ↦ ∃ σ' ∈ dom τ, pr = ZFSet.pair σ' A') (roCarrier P) = {A} := by
        ext A'; rw [ZFSet.mem_sep, ZFSet.mem_singleton]
        exact ⟨fun ⟨_, σ', _, hp'⟩ ↦ (ZFSet.pair_inj.mp (hp'.symm.trans hpeq)).2,
          fun h ↦ h ▸ ⟨hAro, σ, hσdom, hpeq⟩⟩
      rw [hsep, ZFSet.sUnion_singleton]
    dsimp only at hzB
    rw [hσeq, hAeq] at hzB
    obtain ⟨w, hw, p, hpA, rfl⟩ := ZFSet.mem_prod.mp hzB
    rw [ZFSet.mem_singleton] at hw; subst hw
    exact ⟨σ, A, p, hpeq ▸ hprτ, hAro, hpA, rfl⟩
  · rintro ⟨σ, A, p, hσA, hAro, hpA, rfl⟩
    have hσdom : σ ∈ dom τ := mem_dom.mpr ⟨A, hσA⟩
    have hpr : ZFSet.pair σ A ∈
        ZFSet.sep (fun z ↦ ∃ σ' ∈ dom τ, ∃ A' ∈ roCarrier P, z = ZFSet.pair σ' A') τ :=
      ZFSet.mem_sep.mpr ⟨hσA, σ, hσdom, A, hAro, rfl⟩
    have hσeq : ZFSet.sUnion
        (ZFSet.sep (fun σ' ↦ ∃ A' ∈ roCarrier P, ZFSet.pair σ A = ZFSet.pair σ' A') (dom τ)) =
        σ := by
      have hsep : ZFSet.sep
          (fun σ' ↦ ∃ A' ∈ roCarrier P, ZFSet.pair σ A = ZFSet.pair σ' A') (dom τ) = {σ} := by
        ext σ'; rw [ZFSet.mem_sep, ZFSet.mem_singleton]
        exact ⟨fun ⟨_, A', _, hp'⟩ ↦ (ZFSet.pair_inj.mp hp').1.symm,
          fun h ↦ h.symm ▸ ⟨hσdom, A, hAro, rfl⟩⟩
      rw [hsep, ZFSet.sUnion_singleton]
    have hAeq : ZFSet.sUnion
        (ZFSet.sep (fun A' ↦ ∃ σ' ∈ dom τ, ZFSet.pair σ A = ZFSet.pair σ' A') (roCarrier P)) =
        A := by
      have hsep : ZFSet.sep
          (fun A' ↦ ∃ σ' ∈ dom τ, ZFSet.pair σ A = ZFSet.pair σ' A') (roCarrier P) = {A} := by
        ext A'; rw [ZFSet.mem_sep, ZFSet.mem_singleton]
        exact ⟨fun ⟨_, σ', _, hp'⟩ ↦ (ZFSet.pair_inj.mp hp').2.symm,
          fun h ↦ h.symm ▸ ⟨hAro, σ, hσdom, rfl⟩⟩
      rw [hsep, ZFSet.sUnion_singleton]
    refine ⟨ZFSet.prod {unroName P σ} A, ZFSet.mem_range.mpr ⟨⟨ZFSet.pair σ A, hpr⟩, by
        dsimp only; rw [hσeq, hAeq]⟩,
      ZFSet.pair_mem_prod.mpr ⟨ZFSet.mem_singleton.mpr rfl, hpA⟩⟩

/-- `unroName P τ` is a valid `IsName P.P`. -/
theorem unroName_isName (P : ForcingPoset M.carrier) {τ : ZFSet.{u}}
    (hτ : IsName (roPoset P).P τ) : IsName P.P (unroName P τ) := by
  induction hr : τ.rank using WellFoundedLT.induction generalizing τ with
  | ind α ih =>
    refine isName_iff.mpr fun z hz ↦ ?_
    obtain ⟨σ, A, p, hσA, hAro, hpA, rfl⟩ := (mem_unroName P).mp hz
    obtain ⟨_, _, hpair, -, hσn⟩ := isName_iff.mp hτ (ZFSet.pair σ A) hσA
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpair
    have hlt : σ.rank < α := hr ▸ rank_lt_of_mem_dom (mem_dom.mpr ⟨A, hσA⟩)
    exact ⟨unroName P σ, p, rfl, (mem_roCarrier.mp hAro).2.1 hpA, ih σ.rank hlt hσn rfl⟩

/-- Finite-depth approximation table for `unroName P` inside `M.carrier`. -/
private def IsUnroApprox (P : ForcingPoset M.carrier) (F : ZFSet.{u}) : Prop :=
  IsFunction F ∧
  (∀ x ∈ dom F, ∀ σ ∈ dom x, σ ∈ dom F) ∧
  (∀ x ∈ dom F, ∀ z, z ∈ apply F x ↔
    ∃ σ ∈ dom x, ∃ A ∈ roCarrier P, ∃ p ∈ A,
      ZFSet.pair σ A ∈ x ∧ z = ZFSet.pair (apply F σ) p)

private theorem definable1_isUnroApprox (P : ForcingPoset M.carrier) :
    Definable1 M.carrier (IsUnroApprox P) := by
  have hT := TransitiveModel.trans (M := M.carrier)
  have hN := TransitiveModel.nonempty (M := M.carrier)
  have hdm : ∀ {a f : ZFSet.{u}}, f ∈ M.carrier →
      ((∃ b ∈ M.carrier, ZFSet.pair a b ∈ f) ↔ a ∈ dom f) := fun {a f} hf ↦ by
    rw [mem_dom]
    exact ⟨fun ⟨b, _, hb⟩ ↦ ⟨b, hb⟩,
      fun ⟨b, hb⟩ ↦ ⟨b, hT (ran_mem hf) (mem_ran.mpr ⟨a, hb⟩), hb⟩⟩
  have hfn_d : Definable1 M.carrier IsFunction :=
    ((DefinablePred.ball hT 0
      (DefinablePred.ex (DefinablePred.ex (Delta0Pred.isPair hT hN 1 0 2).toDefinable))).and
      (DefinablePred.all (DefinablePred.all (DefinablePred.all
        (((Delta0Pred.pair_mem hT hN 2 1 3).toDefinable.and
          (Delta0Pred.pair_mem hT hN 2 0 3).toDefinable).imp
          (DefinablePred.eq hN 1 0)))))).of_iff fun ρ hρ ↦ by
      simp only [envCons_zero, envCons_succ]
      constructor
      · rintro ⟨h1, h2⟩
        exact ⟨fun pr hpr ↦ let ⟨a, _, b, _, he⟩ := h1 pr hpr; ⟨a, b, he⟩,
          fun a b₁ b₂ h₁ h₂ ↦ h2 a (hT (dom_mem (hρ 0)) (mem_dom.mpr ⟨b₁, h₁⟩))
            b₁ (hT (ran_mem (hρ 0)) (mem_ran.mpr ⟨a, h₁⟩))
            b₂ (hT (ran_mem (hρ 0)) (mem_ran.mpr ⟨a, h₂⟩)) ⟨h₁, h₂⟩⟩
      · rintro ⟨h1, h2⟩
        exact ⟨fun pr hpr ↦ by
            obtain ⟨a, b, rfl⟩ := h1 pr hpr
            exact ⟨a, hT (dom_mem (hρ 0)) (mem_dom.mpr ⟨b, hpr⟩),
              b, hT (ran_mem (hρ 0)) (mem_ran.mpr ⟨a, hpr⟩), rfl⟩,
          fun a _ b₁ _ b₂ _ h₁₂ ↦ h2 a b₁ b₂ h₁₂.1 h₁₂.2⟩
  have hdom_d : Definable1 M.carrier (fun F ↦ ∀ x ∈ dom F, ∀ σ ∈ dom x, σ ∈ dom F) :=
    (DefinablePred.all
      ((DefinablePred.ex (Delta0Pred.pair_mem hT hN 1 0 2).toDefinable).imp
        (DefinablePred.all
          ((DefinablePred.ex (Delta0Pred.pair_mem hT hN 1 0 2).toDefinable).imp
            (DefinablePred.ex (Delta0Pred.pair_mem hT hN 1 0 3).toDefinable))))).of_iff
      fun ρ hρ ↦ by
        simp only [envCons_zero, envCons_succ]
        exact ⟨fun h x hx σ hσ ↦ (hdm (hρ 0)).mp (h x (hT (dom_mem (hρ 0)) hx)
            ((hdm (hρ 0)).mpr hx) σ (hT (dom_mem (hT (dom_mem (hρ 0)) hx)) hσ)
            ((hdm (hT (dom_mem (hρ 0)) hx)).mpr hσ)),
          fun h x hxm hx σ hσm hσ ↦ (hdm (hρ 0)).mpr
            (h x ((hdm (hρ 0)).mp hx) σ ((hdm hxm).mp hσ))⟩
  have happ_d : Definable1 M.carrier (fun F ↦ IsFunction F →
      ∀ x ∈ dom F, ∀ z ∈ M.carrier, z ∈ apply F x ↔
        ∃ σ ∈ dom x, ∃ A ∈ roCarrier P, ∃ p ∈ A,
          ZFSet.pair σ A ∈ x ∧ z = ZFSet.pair (apply F σ) p) := by
    have hval_d (xi fi zi : ℕ) : DefinablePred M.carrier fun ρ ↦
        ∃ v ∈ M.carrier, (ZFSet.pair (ρ xi) v ∈ ρ fi ∨
          (¬ ∃ y ∈ M.carrier, ZFSet.pair (ρ xi) y ∈ ρ fi) ∧ v = ∅) ∧ ρ zi ∈ v :=
      DefinablePred.ex
        (((Delta0Pred.pair_mem hT hN (xi + 1) 0 (fi + 1)).toDefinable.or
          (((DefinablePred.ex
            (Delta0Pred.pair_mem hT hN (xi + 2) 0 (fi + 2)).toDefinable).not).and
            (DefinablePred.eq_const (empty_mem M.carrier) 0))).and
          (DefinablePred.mem hN (zi + 1) 0))
    have hval_iff {ρ : ℕ → ZFSet.{u}} (hρ : ∀ i, ρ i ∈ M.carrier) (xi fi zi : ℕ)
        (hfn : IsFunction (ρ fi)) :
        (∃ v ∈ M.carrier, (ZFSet.pair (ρ xi) v ∈ ρ fi ∨
          (¬ ∃ y ∈ M.carrier, ZFSet.pair (ρ xi) y ∈ ρ fi) ∧ v = ∅) ∧ ρ zi ∈ v) ↔
        ρ zi ∈ apply (ρ fi) (ρ xi) := by
      constructor
      · rintro ⟨v, _, hp | ⟨hnd, rfl⟩, hmem⟩
        · rwa [apply_eq_of_mem hfn hp]
        · exact (ZFSet.notMem_empty _ hmem).elim
      · intro hmem
        by_cases hdx : ρ xi ∈ dom (ρ fi)
        · have hp := pair_apply_mem hfn hdx
          exact ⟨apply (ρ fi) (ρ xi), apply_mem (hρ fi) (hρ xi), .inl hp, hmem⟩
        · rw [apply_eq_empty_of_notMem_dom hdx] at hmem
          exact (ZFSet.notMem_empty _ hmem).elim
    have hu_eq_d : DefinablePred M.carrier fun ρ ↦
        -- `0=u, 1=p, 2=A, 3=σ, 4=z, 5=x, 6=F`
        ZFSet.pair (ρ 3) (ρ 0) ∈ ρ 6 ∨
          (¬ ∃ y ∈ M.carrier, ZFSet.pair (ρ 3) y ∈ ρ 6) ∧ ρ 0 = ∅ :=
      (Delta0Pred.pair_mem hT hN 3 0 6).toDefinable.or
        (((DefinablePred.ex (Delta0Pred.pair_mem hT hN 4 0 7).toDefinable).not).and
          (DefinablePred.eq_const (empty_mem M.carrier) 0))
    have hu_iff {ρ : ℕ → ZFSet.{u}} (hρ : ∀ i, ρ i ∈ M.carrier) (hfn : IsFunction (ρ 6)) :
        (ZFSet.pair (ρ 3) (ρ 0) ∈ ρ 6 ∨
          (¬ ∃ y ∈ M.carrier, ZFSet.pair (ρ 3) y ∈ ρ 6) ∧ ρ 0 = ∅) ↔
        ρ 0 = apply (ρ 6) (ρ 3) := by
      constructor
      · rintro (hp | ⟨hnd, he⟩)
        · exact (apply_eq_of_mem hfn hp).symm
        · rw [he, apply_eq_empty_of_notMem_dom (fun hd ↦ hnd ((hdm (hρ 6)).mpr hd))]
      · intro he
        by_cases hd : ρ 3 ∈ dom (ρ 6)
        · exact .inl (he ▸ pair_apply_mem hfn hd)
        · exact .inr ⟨fun h ↦ hd ((hdm (hρ 6)).mp h),
            he.trans (apply_eq_empty_of_notMem_dom hd)⟩
    have hraw : Definable1 M.carrier fun F ↦
        ∀ x ∈ M.carrier, (∃ y ∈ M.carrier, ZFSet.pair x y ∈ F) →
          ∀ z ∈ M.carrier,
            (∃ v ∈ M.carrier, (ZFSet.pair x v ∈ F ∨
              (¬ ∃ y ∈ M.carrier, ZFSet.pair x y ∈ F) ∧ v = ∅) ∧ z ∈ v) ↔
            ∃ σ ∈ M.carrier, (∃ y ∈ M.carrier, ZFSet.pair σ y ∈ x) ∧
              ∃ A ∈ roCarrier P, ∃ p ∈ A, ZFSet.pair σ A ∈ x ∧
                ∃ u ∈ M.carrier,
                  (ZFSet.pair σ u ∈ F ∨
                    (¬ ∃ y ∈ M.carrier, ZFSet.pair σ y ∈ F) ∧ u = ∅) ∧
                  z = ZFSet.pair u p :=
      (DefinablePred.all
        ((DefinablePred.ex (Delta0Pred.pair_mem hT hN 1 0 2).toDefinable).imp
          (DefinablePred.all
            ((hval_d 1 2 0).iff
              (DefinablePred.ex
                ((DefinablePred.ex (Delta0Pred.pair_mem hT hN 1 0 3).toDefinable).and
                  (DefinablePred.bex_const hT (roCarrier_mem P)
                    (DefinablePred.bex hT 0
                      ((Delta0Pred.pair_mem hT hN 2 1 4).toDefinable.and
                        (DefinablePred.ex
                          (hu_eq_d.and (Delta0Pred.isPair hT hN 0 1 4).toDefinable))))))))))).of_iff
        fun _ _ ↦ by
          simp only [envCons_zero, envCons_succ]
    refine (hfn_d.imp hraw).of_iff fun ρ hρ ↦ imp_congr_right fun hfn ↦ ?_
    constructor
    · intro hall x hx z hz
      have hxm := hT (dom_mem (hρ 0)) hx
      have h := hall x hxm ((hdm (hρ 0)).mpr hx) z hz
      have hl := hval_iff (ρ := envCons z (envCons x ρ))
        (fun i ↦ by rcases i with _ | _ | _ <;> first | exact hz | exact hxm | exact hρ _) 1 2 0 hfn
      simp only [envCons_zero, envCons_succ] at hl
      rw [hl] at h
      refine h.trans (exists_congr fun σ ↦
        ⟨fun ⟨hσm, hdσ, A, hAro, p, hpA, hσA, u, hum, hu, hz'⟩ ↦ ?_,
         fun ⟨hσd, A, hAro, p, hpA, hσA, hz'⟩ ↦ ?_⟩)
      · have hpm := hT (hT (roCarrier_mem P) hAro) hpA
        have hAm := hT (roCarrier_mem P) hAro
        have hu' := (hu_iff (ρ := envCons u (envCons p (envCons A (envCons σ
          (envCons z (envCons x ρ))))))
          (fun i ↦ by rcases i with _ | _ | _ | _ | _ | _ | _ <;>
            first | exact hum | exact hpm | exact hAm | exact hσm | exact hz | exact hxm
                  | exact hρ _) hfn).mp hu
        simp only [envCons_zero, envCons_succ] at hu'
        exact ⟨(hdm hxm).mp hdσ, A, hAro, p, hpA, hσA, hu' ▸ hz'⟩
      · have hσm := hT (dom_mem hxm) hσd
        have hAm := hT (roCarrier_mem P) hAro
        have hpm := hT hAm hpA
        have hum := apply_mem (hρ 0) hσm
        refine ⟨hσm, (hdm hxm).mpr hσd, A, hAro, p, hpA, hσA, apply (ρ 0) σ, hum, ?_, hz'⟩
        exact (hu_iff (ρ := envCons (apply (ρ 0) σ) (envCons p (envCons A (envCons σ
          (envCons z (envCons x ρ))))))
          (fun i ↦ by rcases i with _ | _ | _ | _ | _ | _ | _ <;>
            first | exact hum | exact hpm | exact hAm | exact hσm | exact hz | exact hxm
                  | exact hρ _) hfn).mpr rfl
    · intro hall x hxm hd z hz
      have hx := (hdm (hρ 0)).mp hd
      have hl := hval_iff (ρ := envCons z (envCons x ρ))
        (fun i ↦ by rcases i with _ | _ | _ <;> first | exact hz | exact hxm | exact hρ _) 1 2 0 hfn
      simp only [envCons_zero, envCons_succ] at hl
      rw [hl]
      refine (hall x hx z hz).trans (exists_congr fun σ ↦
        ⟨fun ⟨hσd, A, hAro, p, hpA, hσA, hz'⟩ ↦ ?_,
         fun ⟨hσm, hdσ, A, hAro, p, hpA, hσA, u, hum, hu, hz'⟩ ↦ ?_⟩)
      · have hσm := hT (dom_mem hxm) hσd
        have hAm := hT (roCarrier_mem P) hAro
        have hpm := hT hAm hpA
        have hum := apply_mem (hρ 0) hσm
        refine ⟨hσm, (hdm hxm).mpr hσd, A, hAro, p, hpA, hσA, apply (ρ 0) σ, hum, ?_, hz'⟩
        exact (hu_iff (ρ := envCons (apply (ρ 0) σ) (envCons p (envCons A (envCons σ
          (envCons z (envCons x ρ))))))
          (fun i ↦ by rcases i with _ | _ | _ | _ | _ | _ | _ <;>
            first | exact hum | exact hpm | exact hAm | exact hσm | exact hz | exact hxm
                  | exact hρ _) hfn).mpr rfl
      · have hAm := hT (roCarrier_mem P) hAro
        have hpm := hT hAm hpA
        have hu' := (hu_iff (ρ := envCons u (envCons p (envCons A (envCons σ
          (envCons z (envCons x ρ))))))
          (fun i ↦ by rcases i with _ | _ | _ | _ | _ | _ | _ <;>
            first | exact hum | exact hpm | exact hAm | exact hσm | exact hz | exact hxm
                  | exact hρ _) hfn).mp hu
        simp only [envCons_zero, envCons_succ] at hu'
        exact ⟨(hdm hxm).mp hdσ, A, hAro, p, hpA, hσA, hu' ▸ hz'⟩
  exact (hfn_d.and (hdom_d.and happ_d)).of_iff fun ρ hρ ↦ by
    change (IsFunction (ρ 0) ∧ _ ∧ (IsFunction (ρ 0) → _)) ↔ IsUnroApprox P (ρ 0)
    refine and_congr_right fun hfn ↦ and_congr_right fun _ ↦ ?_
    simp only [hfn, true_imp_iff]
    refine forall₂_congr fun x hx ↦ ?_
    have hxm := hT (dom_mem (hρ 0)) hx
    have haxm := apply_mem (hρ 0) hxm
    constructor
    · intro hall z
      by_cases hz : z ∈ M.carrier
      · exact hall z hz
      · refine ⟨fun h ↦ (hz (hT haxm h)).elim, ?_⟩
        rintro ⟨σ, hσd, A, hAro, p, hpA, -, rfl⟩
        exact (hz (pair_mem (apply_mem (hρ 0) (hT (dom_mem hxm) hσd))
          (hT (hT (roCarrier_mem P) hAro) hpA))).elim
    · exact fun hall z _ ↦ hall z

/-- `unroName P τ` belongs to `M.carrier` whenever `τ ∈ M.carrier`. -/
theorem unroName_mem (P : ForcingPoset M.carrier) {τ : ZFSet.{u}} (hτM : τ ∈ M.carrier) :
    unroName P τ ∈ M.carrier := by
  have hT := TransitiveModel.trans (M := M.carrier)
  have hN := TransitiveModel.nonempty (M := M.carrier)
  have hAgree : ∀ F, IsUnroApprox P F → ∀ x ∈ dom F, apply F x = unroName P x := by
    intro F hF x hx
    induction hr : x.rank using WellFoundedLT.induction generalizing x with
    | ind α ih =>
      ext z; rw [hF.2.2 x hx z, mem_unroName P]
      constructor
      · rintro ⟨σ, hσd, A, hAro, p, hpA, hσA, rfl⟩
        rw [ih σ.rank (hr ▸ rank_lt_of_mem_dom hσd) σ (hF.2.1 x hx σ hσd) rfl]
        exact ⟨σ, A, p, hσA, hAro, hpA, rfl⟩
      · rintro ⟨σ, A, p, hσA, hAro, hpA, rfl⟩
        have hσd : σ ∈ dom x := mem_dom.mpr ⟨A, hσA⟩
        rw [← ih σ.rank (hr ▸ rank_lt_of_mem_dom hσd) σ (hF.2.1 x hx σ hσd) rfl]
        exact ⟨σ, hσd, A, hAro, p, hpA, hσA, rfl⟩
  have hAD := definable1_isUnroApprox P
  suffices hEx : ∀ x ∈ M.carrier, ∃ F ∈ M.carrier, IsUnroApprox P F ∧ x ∈ dom F by
    obtain ⟨F, hFM, hF, hd⟩ := hEx τ hτM
    rw [← hAgree F hF τ hd]; exact apply_mem hFM hτM
  intro x hxM
  induction hr : x.rank using WellFoundedLT.induction generalizing x with
  | ind α ih =>
    have hPDef : Definable2 M.carrier fun σ F ↦ IsUnroApprox P F ∧ σ ∈ dom F :=
      ((hAD.reindex fun | 0 => 1 | m => m).and
        (DefinablePred.ex (Delta0Pred.pair_mem hT hN 1 0 2).toDefinable)).of_iff fun ρ hρ ↦ by
        simp only [envCons_zero, envCons_succ, Function.comp_apply, mem_dom]
        exact and_congr_right fun _ ↦
          ⟨fun ⟨b, _, hb⟩ ↦ ⟨b, hb⟩,
            fun ⟨b, hb⟩ ↦ ⟨b, hT (ran_mem (hρ 1)) (mem_ran.mpr ⟨ρ 0, hb⟩), hb⟩⟩
    obtain ⟨B, hBM, hB⟩ := collection_of_definable hPDef (dom_mem hxM)
      fun σ hσ ↦ ih σ.rank (hr ▸ rank_lt_of_mem_dom hσ) σ (hT (dom_mem hxM) hσ) rfl
    let B' := ZFSet.sep (IsUnroApprox P) B
    have hB'M : B' ∈ M.carrier := sep_mem_of_definable hAD hBM
    let F₀ := ZFSet.sUnion B'
    have hF₀M : F₀ ∈ M.carrier := sUnion_mem hB'M
    have hF₀fn : IsFunction F₀ := by
      refine ⟨fun p hp ↦ ?_, fun a b₁ b₂ h₁ h₂ ↦ ?_⟩
      · obtain ⟨F, hFB', hpF⟩ := ZFSet.mem_sUnion.mp hp
        exact (ZFSet.mem_sep.mp hFB').2.1.1 p hpF
      · obtain ⟨F₁, hF₁, hp₁⟩ := ZFSet.mem_sUnion.mp h₁
        obtain ⟨F₂, hF₂, hp₂⟩ := ZFSet.mem_sUnion.mp h₂
        rw [← apply_eq_of_mem (ZFSet.mem_sep.mp hF₁).2.1 hp₁,
            ← apply_eq_of_mem (ZFSet.mem_sep.mp hF₂).2.1 hp₂,
            hAgree F₁ (ZFSet.mem_sep.mp hF₁).2 a (mem_dom.mpr ⟨b₁, hp₁⟩),
            hAgree F₂ (ZFSet.mem_sep.mp hF₂).2 a (mem_dom.mpr ⟨b₂, hp₂⟩)]
    have hdom_sub : ∀ F ∈ B', dom F ⊆ dom F₀ := fun F hFB' a ha ↦ by
      obtain ⟨b, hb⟩ := mem_dom.mp ha
      exact mem_dom.mpr ⟨b, ZFSet.mem_sUnion.mpr ⟨F, hFB', hb⟩⟩
    have hdom_x : ∀ σ ∈ dom x, σ ∈ dom F₀ := fun σ hσ ↦ by
      obtain ⟨F, hFB, hFa, hσF⟩ := hB σ hσ
      exact hdom_sub F (ZFSet.mem_sep.mpr ⟨hFB, hFa⟩) hσF
    have hF₀_app : ∀ a ∈ dom F₀, apply F₀ a = unroName P a := fun a ha ↦ by
      obtain ⟨b, hb⟩ := mem_dom.mp ha
      obtain ⟨F, hFB', hbF⟩ := ZFSet.mem_sUnion.mp hb
      have hFa := (ZFSet.mem_sep.mp hFB').2
      rw [apply_eq_of_mem hF₀fn hb, ← apply_eq_of_mem hFa.1 hbF,
        hAgree F hFa a (mem_dom.mpr ⟨b, hbF⟩)]
    by_cases hxF : x ∈ dom F₀
    · refine ⟨F₀, hF₀M, ⟨hF₀fn, ?_, ?_⟩, hxF⟩
      · intro a ha σ hσ
        obtain ⟨b, hb⟩ := mem_dom.mp ha
        obtain ⟨F, hFB', hbF⟩ := ZFSet.mem_sUnion.mp hb
        exact hdom_sub F hFB' ((ZFSet.mem_sep.mp hFB').2.2.1 a (mem_dom.mpr ⟨b, hbF⟩) σ hσ)
      · intro a ha z
        rw [hF₀_app a ha, mem_unroName P]
        constructor
        · rintro ⟨σ, A, p, hσA, hAro, hpA, rfl⟩
          have hσd : σ ∈ dom a := mem_dom.mpr ⟨A, hσA⟩
          have hσF : σ ∈ dom F₀ := by
            obtain ⟨b, hb⟩ := mem_dom.mp ha
            obtain ⟨F, hFB', hbF⟩ := ZFSet.mem_sUnion.mp hb
            exact hdom_sub F hFB' ((ZFSet.mem_sep.mp hFB').2.2.1 a (mem_dom.mpr ⟨b, hbF⟩) σ hσd)
          exact ⟨σ, hσd, A, hAro, p, hpA, hσA, by rw [hF₀_app σ hσF]⟩
        · rintro ⟨σ, hσd, A, hAro, p, hpA, hσA, rfl⟩
          have hσF : σ ∈ dom F₀ := by
            obtain ⟨b, hb⟩ := mem_dom.mp ha
            obtain ⟨F, hFB', hbF⟩ := ZFSet.mem_sUnion.mp hb
            exact hdom_sub F hFB' ((ZFSet.mem_sep.mp hFB').2.2.1 a (mem_dom.mpr ⟨b, hbF⟩) σ hσd)
          exact ⟨σ, A, p, hσA, hAro, hpA, by rw [hF₀_app σ hσF]⟩
    · let val_x := ZFSet.sep (fun z ↦ ∃ σ ∈ dom x, ∃ A ∈ roCarrier P, ∃ p ∈ A,
          ZFSet.pair σ A ∈ x ∧ z = ZFSet.pair (apply F₀ σ) p)
        (ZFSet.prod (ran F₀) P.P)
      have hvx_m : val_x ∈ M.carrier := by
        have hdef_z : Definable1 M.carrier fun z ↦ ∃ σ ∈ dom x, ∃ A ∈ roCarrier P, ∃ p ∈ A,
            ZFSet.pair σ A ∈ x ∧ z = ZFSet.pair (apply F₀ σ) p :=
          (DefinablePred.bex_const hT (dom_mem hxM)
            (DefinablePred.bex_const hT (roCarrier_mem P)
              (DefinablePred.bex hT 0
                ((Delta0Pred.pair_mem_const hT hN hxM 2 1).toDefinable.and
                  (DefinablePred.ex
                    (((def_apply_fn_eq hF₀M hF₀fn).reindex fun | 0 => 0 | _ => 3).and
                      (Delta0Pred.isPair hT hN 0 1 4).toDefinable)))))).of_iff fun _ _ ↦ by
            simp only [envCons_zero, envCons_succ, Function.comp_apply]
            refine exists_congr fun σ ↦ and_congr_right fun hσd ↦
              exists_congr fun A ↦ and_congr_right fun _ ↦
                exists_congr fun p ↦ and_congr_right fun _ ↦ and_congr_right fun _ ↦ ?_
            exact ⟨fun ⟨_, _, hu, he⟩ ↦ hu ▸ he,
              fun he ↦ ⟨apply F₀ σ, apply_mem hF₀M (hT (dom_mem hxM) hσd), rfl, he⟩⟩
        exact sep_mem_of_definable hdef_z (prod_mem (ran_mem hF₀M) P.P_mem)
      let F₁ := insert (ZFSet.pair x val_x) F₀
      have hF₁m : F₁ ∈ M.carrier := insert_mem (pair_mem hxM hvx_m) hF₀M
      have hF₁fn : IsFunction F₁ := by
        refine ⟨fun p hp ↦ (ZFSet.mem_insert_iff.mp hp).elim
            (fun h ↦ h ▸ ⟨x, val_x, rfl⟩) (hF₀fn.1 p),
          fun a b₁ b₂ h₁ h₂ ↦ ?_⟩
        rcases ZFSet.mem_insert_iff.mp h₁ with h₁ | h₁ <;>
        rcases ZFSet.mem_insert_iff.mp h₂ with h₂ | h₂
        · exact (ZFSet.pair_inj.mp h₁).2.trans (ZFSet.pair_inj.mp h₂).2.symm
        · exact (hxF (mem_dom.mpr ⟨b₂, (ZFSet.pair_inj.mp h₁).1 ▸ h₂⟩)).elim
        · exact (hxF (mem_dom.mpr ⟨b₁, (ZFSet.pair_inj.mp h₂).1 ▸ h₁⟩)).elim
        · exact hF₀fn.2 a b₁ b₂ h₁ h₂
      have hF₁_app_old : ∀ a ∈ dom F₀, apply F₁ a = apply F₀ a := fun a ha ↦
        apply_eq_of_mem hF₁fn (ZFSet.mem_insert_of_mem _ (pair_apply_mem hF₀fn ha))
      have hF₁_app_x : apply F₁ x = val_x :=
        apply_eq_of_mem hF₁fn (ZFSet.mem_insert _ _)
      refine ⟨F₁, hF₁m, ⟨hF₁fn, ?_, ?_⟩, mem_dom.mpr ⟨val_x, ZFSet.mem_insert _ _⟩⟩
      · intro a ha σ hσ
        obtain ⟨b, hb⟩ := mem_dom.mp ha
        rcases ZFSet.mem_insert_iff.mp hb with hb | hb
        · rw [(ZFSet.pair_inj.mp hb).1] at hσ
          obtain ⟨c, hc⟩ := mem_dom.mp (hdom_x σ hσ)
          exact mem_dom.mpr ⟨c, ZFSet.mem_insert_of_mem _ hc⟩
        · obtain ⟨F, hFB', hbF⟩ := ZFSet.mem_sUnion.mp hb
          obtain ⟨c, hc⟩ := mem_dom.mp (hdom_sub F hFB'
            ((ZFSet.mem_sep.mp hFB').2.2.1 a (mem_dom.mpr ⟨b, hbF⟩) σ hσ))
          exact mem_dom.mpr ⟨c, ZFSet.mem_insert_of_mem _ hc⟩
      · intro a ha z
        obtain ⟨b, hb⟩ := mem_dom.mp ha
        rcases ZFSet.mem_insert_iff.mp hb with hb | hb
        · have hax : a = x := (ZFSet.pair_inj.mp hb).1
          subst hax; rw [hF₁_app_x, ZFSet.mem_sep]
          constructor
          · rintro ⟨-, σ, hσd, A, hAro, p, hpA, hσA, rfl⟩
            exact ⟨σ, hσd, A, hAro, p, hpA, hσA, by rw [hF₁_app_old σ (hdom_x σ hσd)]⟩
          · rintro ⟨σ, hσd, A, hAro, p, hpA, hσA, rfl⟩
            have hσF := hdom_x σ hσd
            rw [hF₁_app_old σ hσF]
            exact ⟨ZFSet.pair_mem_prod.mpr ⟨mem_ran.mpr ⟨σ, pair_apply_mem hF₀fn hσF⟩,
              (mem_roCarrier.mp hAro).2.1 hpA⟩, σ, hσd, A, hAro, p, hpA, hσA, rfl⟩
        · have haF₀ : a ∈ dom F₀ := mem_dom.mpr ⟨b, hb⟩
          rw [hF₁_app_old a haF₀, hF₀_app a haF₀, mem_unroName P]
          constructor
          · rintro ⟨σ, A, p, hσA, hAro, hpA, rfl⟩
            have hσd : σ ∈ dom a := mem_dom.mpr ⟨A, hσA⟩
            have hσF₀ : σ ∈ dom F₀ := by
              obtain ⟨F, hFB', hbF⟩ := ZFSet.mem_sUnion.mp hb
              exact hdom_sub F hFB' ((ZFSet.mem_sep.mp hFB').2.2.1 a (mem_dom.mpr ⟨b, hbF⟩) σ hσd)
            exact ⟨σ, hσd, A, hAro, p, hpA, hσA, by rw [hF₁_app_old σ hσF₀, hF₀_app σ hσF₀]⟩
          · rintro ⟨σ, hσd, A, hAro, p, hpA, hσA, rfl⟩
            have hσF₀ : σ ∈ dom F₀ := by
              obtain ⟨F, hFB', hbF⟩ := ZFSet.mem_sUnion.mp hb
              exact hdom_sub F hFB' ((ZFSet.mem_sep.mp hFB').2.2.1 a (mem_dom.mpr ⟨b, hbF⟩) σ hσd)
            exact ⟨σ, A, p, hσA, hAro, hpA, by rw [hF₁_app_old σ hσF₀, hF₀_app σ hσF₀]⟩

/-- Generic evaluation agrees identically along `roFilter P`. -/
theorem val_unroName (P : ForcingPoset M.carrier) {G : Set ZFSet.{u}} (_hG : IsGeneric P G)
    {τ : ZFSet.{u}} (hτ : IsName (roPoset P).P τ) :
    val G (unroName P τ) = val (roFilter P G) τ := by
  induction hr : τ.rank using WellFoundedLT.induction generalizing τ with
  | ind α ih =>
    ext x; rw [Forcing.mem_val, Forcing.mem_val]
    constructor
    · rintro ⟨w, p, hwp, hpG, rfl⟩
      obtain ⟨σ, A, p', hσA, hAro, hp'A, hpair⟩ := (mem_unroName P).mp hwp
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpair
      obtain ⟨_, _, hpe, -, hσn⟩ := isName_iff.mp hτ (ZFSet.pair σ A) hσA
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpe
      have hlt : σ.rank < α := hr ▸ rank_lt_of_mem_dom (mem_dom.mpr ⟨A, hσA⟩)
      exact ⟨σ, A, hσA, ⟨hAro, p, hpG, hp'A⟩, (ih σ.rank hlt hσn rfl).symm⟩
    · rintro ⟨σ, A, hσA, ⟨hAro, p, hpG, hpA⟩, rfl⟩
      obtain ⟨_, _, hpe, -, hσn⟩ := isName_iff.mp hτ (ZFSet.pair σ A) hσA
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpe
      have hlt : σ.rank < α := hr ▸ rank_lt_of_mem_dom (mem_dom.mpr ⟨A, hσA⟩)
      exact ⟨unroName P σ, p, (mem_unroName P).mpr ⟨σ, A, p, hσA, hAro, hpA, rfl⟩,
        hpG, ih σ.rank hlt hσn rfl⟩

/-- Any `P`-generic filter yields a `roPoset P`-generic filter with identical extension. -/
theorem ro_generic_of {P : ForcingPoset M.carrier} {G : Set ZFSet.{u}} (hG : IsGeneric P G) :
    ∃ hH : IsGeneric (roPoset P) (roFilter P G),
      (M.extend (roPoset P) hH).carrier = (M.extend P hG).carrier := by
  have hH := roFilter_isGeneric hG
  refine ⟨hH, Set.Subset.antisymm ?_ ?_⟩
  · rintro x ⟨τ, hτM, hτN, rfl⟩
    exact ⟨unroName P τ, unroName_mem P hτM, unroName_isName P hτN,
      val_unroName P hG hτN⟩
  · rintro x ⟨τ, hτM, hτN, rfl⟩
    let i := roConeEmbed P
    have hpre : i.preimage (roFilter P G) = G := by
      have heq : i.preimage (roFilter P G) = roPreFilter P (roFilter P G) :=
        Set.ext fun p ↦ and_congr_right fun hp ↦ by rw [apply_roConeEmbed P hp]
      rw [heq, roPreFilter_roFilter_eq hG]
    exact ⟨i.mapName τ, i.mapName_mem hτM, i.isName_mapName hτN, by
      rw [i.val_mapName (G := roFilter P G) hτN, hpre]⟩

/-- Every `roPoset P`-generic filter pulls back via `roPreFilter P` to a `P`-generic
filter with `roFilter P (roPreFilter P H) = H` and identical generic extension carrier. -/
theorem roPreFilter_generic {P : ForcingPoset M.carrier} {H : Set ZFSet.{u}}
    (hH : IsGeneric (roPoset P) H) :
    ∃ hG : IsGeneric P (roPreFilter P H),
      roFilter P (roPreFilter P H) = H ∧
      (M.extend (roPoset P) hH).carrier = (M.extend P hG).carrier := by
  obtain ⟨hG, hro⟩ := roPreFilter_generic_core hH
  obtain ⟨hH', hEq⟩ := ro_generic_of hG
  have hcast : ∀ {F₁ F₂ : Set ZFSet.{u}} (h : F₁ = F₂)
      (h₁ : IsGeneric (roPoset P) F₁) (h₂ : IsGeneric (roPoset P) F₂),
      (M.extend (roPoset P) h₁).carrier = (M.extend (roPoset P) h₂).carrier := by
    intro _ _ h _ _; subst h; rfl
  exact ⟨hG, hro, (hcast hro.symm hH hH').trans hEq⟩

end UnroName

/-! ### 6. Top-element normalization `normPoset P` and equivalence with `roPoset P` -/

section NormPoset

variable {M : CTM.{u}} {P : ForcingPoset M.carrier}

/-- Elementwise encoding `p ↦ if p = one then ∅ else {p}` sending `one` to `∅`. -/
def normElem (one p : ZFSet.{u}) : ZFSet.{u} :=
  have := Classical.propDecidable (p = one)
  if p = one then ∅ else {p}

/-- `normElem one` is injective on all sets. -/
theorem normElem_inj {one p q : ZFSet.{u}} (h : normElem one p = normElem one q) : p = q := by
  unfold normElem at h
  by_cases hp : p = one <;> by_cases hq : q = one
  · exact hp.trans hq.symm
  · simp only [hp, hq, ↓reduceIte] at h
    exact (ZFSet.notMem_empty q (h.symm ▸ ZFSet.mem_singleton.mpr rfl)).elim
  · simp only [hp, hq, ↓reduceIte] at h
    exact (ZFSet.notMem_empty p (h ▸ ZFSet.mem_singleton.mpr rfl)).elim
  · simp only [hp, hq, ↓reduceIte] at h
    exact ZFSet.singleton_injective h

/-- Decode `normElem one p` back to `p`. -/
def unnormElem (one x : ZFSet.{u}) : ZFSet.{u} :=
  have := Classical.propDecidable (x = ∅)
  if x = ∅ then one else ZFSet.sUnion x

/-- `unnormElem` is a left inverse of `normElem`. -/
theorem unnormElem_normElem (one p : ZFSet.{u}) : unnormElem one (normElem one p) = p := by
  unfold normElem unnormElem
  by_cases hp : p = one
  · simp [hp]
  · have hne : ({p} : ZFSet.{u}) ≠ ∅ := fun h ↦
      ZFSet.notMem_empty p (h ▸ ZFSet.mem_singleton.mpr rfl)
    simp only [hp, hne, ↓reduceIte]
    ext z; rw [ZFSet.mem_sUnion]
    exact ⟨fun ⟨y, hy, hz⟩ ↦ (ZFSet.mem_singleton.mp hy) ▸ hz,
      fun hz ↦ ⟨p, ZFSet.mem_singleton.mpr rfl, hz⟩⟩

/-- Normalized domain `{ normElem P.one p | p ∈ P.P }`. -/
def normDom (P : ForcingPoset M.carrier) : ZFSet.{u} :=
  ZFSet.sep (fun x ↦ x = ∅ ∨ ∃ p ∈ P.P, p ≠ P.one ∧ x = {p})
    (insert ∅ (ZFSet.powerset P.P))

/-- Membership in `normDom P`. -/
theorem mem_normDom {x : ZFSet.{u}} :
    x ∈ normDom P ↔ ∃ p ∈ P.P, x = normElem P.one p := by
  rw [normDom, ZFSet.mem_sep]
  constructor
  · rintro ⟨_, rfl | ⟨p, hp, hne, rfl⟩⟩
    · exact ⟨P.one, P.one_mem_P, by simp [normElem]⟩
    · exact ⟨p, hp, by simp [normElem, hne]⟩
  · rintro ⟨p, hp, rfl⟩
    by_cases h : p = P.one
    · simp only [normElem, h, ↓reduceIte]
      exact ⟨ZFSet.mem_insert _ _, .inl trivial⟩
    · simp only [normElem, h, ↓reduceIte]
      exact ⟨ZFSet.mem_insert_of_mem _ (ZFSet.mem_powerset.mpr fun _ hz ↦
        (ZFSet.mem_singleton.mp hz) ▸ hp), .inr ⟨p, hp, h, rfl⟩⟩

/-- Definability of `(x, p) ↦ x = normElem one p` inside `M.carrier`. -/
theorem def_normElem_eq {one : ZFSet.{u}} (hone : one ∈ M.carrier) :
    Definable2 M.carrier fun x p ↦ x = normElem one p := by
  have hN := TransitiveModel.nonempty (M := M.carrier)
  have hT := TransitiveModel.trans (M := M.carrier)
  have hsing : Definable2 M.carrier fun x p ↦ ∀ z ∈ M.carrier, z ∈ x ↔ z = p :=
    (DefinablePred.all ((DefinablePred.mem hN 0 1).iff (DefinablePred.eq hN 0 2))).of_iff
      fun _ _ ↦ by simp only [envCons_zero, envCons_succ]
  have hd : Definable2 M.carrier fun x p ↦
      (p = one ∧ x = ∅) ∨ (p ≠ one ∧ ∀ z ∈ M.carrier, z ∈ x ↔ z = p) :=
    ((DefinablePred.eq_const hone 1).and (DefinablePred.eq_const (empty_mem M.carrier) 0)).or
      ((DefinablePred.eq_const hone 1).not.and hsing)
  exact hd.of_iff fun ρ hρ ↦ by
    have hs_iff : (∀ z ∈ M.carrier, z ∈ ρ 0 ↔ z = ρ 1) ↔ ρ 0 = {ρ 1} := by
      constructor
      · intro h; refine ZFSet.ext fun z ↦ ?_
        by_cases hz : z ∈ M.carrier
        · rw [ZFSet.mem_singleton]; exact h z hz
        · exact ⟨fun hm ↦ (hz (hT (hρ 0) hm)).elim,
            fun hm ↦ (hz ((ZFSet.mem_singleton.mp hm) ▸ hρ 1)).elim⟩
      · intro he z _; rw [he, ZFSet.mem_singleton]
    dsimp only; rw [hs_iff]
    unfold normElem; split_ifs with h <;> simp [h]

/-- `normDom P` belongs to `M.carrier`. -/
theorem normDom_mem (P : ForcingPoset M.carrier) : normDom P ∈ M.carrier := by
  have hT := TransitiveModel.trans (M := M.carrier)
  have hne := def_normElem_eq P.one_mem
  have heq : normDom P = ZFSet.sep (fun x ↦ ∃ p ∈ P.P, x = normElem P.one p)
      (insert ∅ (powersetIn M.carrier P.P)) := by
    ext x; rw [mem_normDom, ZFSet.mem_sep]
    constructor
    · rintro ⟨p, hp, rfl⟩
      by_cases h : p = P.one
      · exact ⟨by simp only [normElem, h, ↓reduceIte]; exact ZFSet.mem_insert _ _,
          p, hp, by simp [normElem, h]⟩
      · refine ⟨ZFSet.mem_insert_of_mem _ ((mem_powersetIn P.P_mem).mpr ?_), p, hp, rfl⟩
        simp only [normElem, h, ↓reduceIte]
        exact ⟨singleton_mem (hT P.P_mem hp), fun _ hz ↦ (ZFSet.mem_singleton.mp hz) ▸ hp⟩
    · exact And.right
  rw [heq]
  exact sep_mem_of_definable
    ((DefinablePred.bex_const hT P.P_mem (hne.reindex fun | 0 => 1 | _ => 0)).of_iff fun _ _ ↦ by
      simp only [envCons_zero, envCons_succ, Function.comp_apply])
    (insert_mem (empty_mem M.carrier) (powersetIn_mem P.P_mem))

/-- Order-isomorphic copy of `P` with top element `∅`. -/
def normPoset (P : ForcingPoset M.carrier) : ForcingPoset M.carrier where
  P := normDom P
  le := ZFSet.pairSep (fun x y ↦
    ∃ p ∈ P.P, ∃ q ∈ P.P, x = normElem P.one p ∧ y = normElem P.one q ∧ P.Le p q)
    (normDom P) (normDom P)
  one := ∅
  P_mem := normDom_mem P
  le_mem := by
    have hT := TransitiveModel.trans (M := M.carrier)
    have hne := def_normElem_eq P.one_mem
    have hd : Definable2 M.carrier fun x y ↦
        ∃ p ∈ P.P, ∃ q ∈ P.P, x = normElem P.one p ∧ y = normElem P.one q ∧ P.Le p q :=
      (DefinablePred.bex_const hT P.P_mem
        (DefinablePred.bex_const hT P.P_mem
          ((hne.reindex fun | 0 => 2 | _ => 1).and
            ((hne.reindex fun | 0 => 3 | _ => 0).and
              (P.delta0_le 1 0).toDefinable)))).of_iff fun _ _ ↦ by
        simp only [envCons_zero, envCons_succ, Function.comp_apply]
    exact pairSep_mem hd (normDom_mem P) (normDom_mem P)
  one_mem := empty_mem M.carrier
  one_mem_P := mem_normDom.mpr ⟨P.one, P.one_mem_P, by simp [normElem]⟩
  le_subset := pairSep_subset_prod
  le_refl := fun x hx ↦ by
    obtain ⟨p, hp, rfl⟩ := mem_normDom.mp hx
    exact pair_mem_pairSep_iff.mpr ⟨hx, hx, p, hp, p, hp, rfl, rfl, P.le_refl p hp⟩
  le_trans := fun x y z hxy hyz ↦ by
    obtain ⟨hx, _, p₁, hp₁, q₁, hq₁, rfl, he₁, hl₁⟩ := pair_mem_pairSep_iff.mp hxy
    obtain ⟨_, hz, p₂, hp₂, q₂, hq₂, he₂, rfl, hl₂⟩ := pair_mem_pairSep_iff.mp hyz
    have hqp : q₁ = p₂ := normElem_inj (he₁.symm.trans he₂)
    subst hqp
    exact pair_mem_pairSep_iff.mpr ⟨hx, hz, p₁, hp₁, q₂, hq₂, rfl, rfl, hl₁.trans hl₂⟩
  le_one := fun x hx ↦ by
    obtain ⟨p, hp, rfl⟩ := mem_normDom.mp hx
    exact pair_mem_pairSep_iff.mpr
      ⟨hx, mem_normDom.mpr ⟨P.one, P.one_mem_P, by simp [normElem]⟩,
        p, hp, P.one, P.one_mem_P, rfl, by simp [normElem], P.le_one p hp⟩

/-- `(normPoset P).one = ∅`. -/
theorem normPoset_one (P : ForcingPoset M.carrier) : (normPoset P).one = ∅ := rfl

/-- Ordering in `normPoset P` mirrors `P.Le`. -/
theorem normPoset_le {p q : ZFSet.{u}} (hp : p ∈ P.P) (hq : q ∈ P.P) :
    (normPoset P).Le (normElem P.one p) (normElem P.one q) ↔ P.Le p q := by
  constructor
  · intro h
    obtain ⟨_, _, p', _, q', _, h1, h2, hle⟩ := pair_mem_pairSep_iff.mp h
    rw [normElem_inj h1, normElem_inj h2]; exact hle
  · intro h
    exact pair_mem_pairSep_iff.mpr
      ⟨mem_normDom.mpr ⟨p, hp, rfl⟩, mem_normDom.mpr ⟨q, hq, rfl⟩, p, hp, q, hq, rfl, rfl, h⟩

/-- Compatibility in `normPoset P` mirrors `P.Compat`. -/
theorem normPoset_compat {p q : ZFSet.{u}} (hp : p ∈ P.P) (hq : q ∈ P.P) :
    (normPoset P).Compat (normElem P.one p) (normElem P.one q) ↔ P.Compat p q := by
  constructor
  · rintro ⟨w, hw, hwp, hwq⟩
    obtain ⟨r, hr, rfl⟩ := mem_normDom.mp hw
    exact ⟨r, hr, (normPoset_le hr hp).mp hwp, (normPoset_le hr hq).mp hwq⟩
  · rintro ⟨r, hr, hrp, hrq⟩
    exact ⟨normElem P.one r, mem_normDom.mpr ⟨r, hr, rfl⟩,
      (normPoset_le hr hp).mpr hrp, (normPoset_le hr hq).mpr hrq⟩

/-- `HasCCC` transfers to `normPoset P`. -/
theorem normPoset_ccc (hc : HasCCC M.carrier P) : HasCCC M.carrier (normPoset P) := by
  intro A hA hanti
  have hT := TransitiveModel.trans (M := M.carrier)
  have hne := def_normElem_eq P.one_mem
  have hS_m : ZFSet.sep (fun p ↦ normElem P.one p ∈ A) P.P ∈ M.carrier :=
    sep_mem_of_definable
      ((DefinablePred.bex_const hT hA hne).of_iff fun ρ _ ↦ by
        simp only [envCons_zero, envCons_succ]
        exact ⟨fun ⟨_, hx, he⟩ ↦ he ▸ hx, fun hx ↦ ⟨normElem P.one (ρ 0), hx, rfl⟩⟩) P.P_mem
  have hS_cnt := hc _ hS_m
    ⟨fun _ h ↦ (ZFSet.mem_sep.mp h).1, fun p hp q hq hne' hcomp ↦
      hanti.2 _ (ZFSet.mem_sep.mp hp).2 _ (ZFSet.mem_sep.mp hq).2
        (fun he ↦ hne' (normElem_inj he))
        ((normPoset_compat (ZFSet.mem_sep.mp hp).1 (ZFSet.mem_sep.mp hq).1).mpr hcomp)⟩
  let g := ZFSet.pairSep (fun x p ↦ x = normElem P.one p) A
    (ZFSet.sep (fun p ↦ normElem P.one p ∈ A) P.P)
  have hg_m : g ∈ M.carrier := pairSep_mem hne hA hS_m
  have hg_inj : IsInjection A (ZFSet.sep (fun p ↦ normElem P.one p ∈ A) P.P) g := by
    refine ⟨⟨pairSep_subset_prod, fun x hx ↦ ?_⟩, fun x₁ _ x₂ _ p _ h1 h2 ↦ ?_⟩
    · obtain ⟨p, hp, rfl⟩ := mem_normDom.mp (hanti.1 hx)
      exact ⟨p, pair_mem_pairSep_iff.mpr ⟨hx, ZFSet.mem_sep.mpr ⟨hp, hx⟩, rfl⟩,
        fun _ hq ↦ normElem_inj (pair_mem_pairSep_iff.mp hq).2.2.symm⟩
    · exact (pair_mem_pairSep_iff.mp h1).2.2.trans (pair_mem_pairSep_iff.mp h2).2.2.symm
  exact hasInjectionIn_trans hA hS_m omega_mem ⟨g, hg_m, hg_inj⟩ hS_cnt

/-- Push a filter from `P` forward to `normPoset P`. -/
def normFilter (P : ForcingPoset M.carrier) (G : Set ZFSet.{u}) : Set ZFSet.{u} :=
  { x | ∃ p ∈ G, x = normElem P.one p }

/-- Pull a filter from `normPoset P` back to `P`. -/
def unnormFilter (P : ForcingPoset M.carrier) (H : Set ZFSet.{u}) : Set ZFSet.{u} :=
  { p ∈ P.P | normElem P.one p ∈ H }

/-- `normFilter P G` is generic for `normPoset P` whenever `G` is generic for `P`. -/
theorem normFilter_generic {G : Set ZFSet.{u}} (hG : IsGeneric P G) :
    IsGeneric (normPoset P) (normFilter P G) := by
  refine ⟨⟨?_, ?_, ?_, ?_⟩, ?_⟩
  · rintro _ ⟨p, hp, rfl⟩; exact mem_normDom.mpr ⟨p, hG.subset hp, rfl⟩
  · exact ⟨P.one, hG.one_mem, by simp [normElem, normPoset_one]⟩
  · rintro _ _ ⟨p, hp, rfl⟩ hy hle
    obtain ⟨q, hq, rfl⟩ := mem_normDom.mp hy
    exact ⟨q, hG.upward hp hq ((normPoset_le (hG.subset hp) hq).mp hle), rfl⟩
  · rintro _ _ ⟨p, hp, rfl⟩ ⟨q, hq, rfl⟩
    obtain ⟨r, hr, hrp, hrq⟩ := hG.directed hp hq
    exact ⟨normElem P.one r, ⟨r, hr, rfl⟩,
      (normPoset_le (hG.subset hr) (hG.subset hp)).mpr hrp,
      (normPoset_le (hG.subset hr) (hG.subset hq)).mpr hrq⟩
  · intro D hDm hDd
    have hT := TransitiveModel.trans (M := M.carrier)
    have hne := def_normElem_eq P.one_mem
    let D₀ := ZFSet.sep (fun p ↦ normElem P.one p ∈ D) P.P
    have hD₀m : D₀ ∈ M.carrier :=
      sep_mem_of_definable
        ((DefinablePred.bex_const hT hDm hne).of_iff fun ρ _ ↦ by
          simp only [envCons_zero, envCons_succ]
          exact ⟨fun ⟨_, hx, he⟩ ↦ he ▸ hx, fun hx ↦ ⟨normElem P.one (ρ 0), hx, rfl⟩⟩) P.P_mem
    have hD₀d : P.IsDense D₀ := fun p hp ↦ by
      obtain ⟨x, hxD, hxp⟩ := hDd (normElem P.one p) (mem_normDom.mpr ⟨p, hp, rfl⟩)
      obtain ⟨q, hq, rfl⟩ := mem_normDom.mp hxp.mem_left
      exact ⟨q, ZFSet.mem_sep.mpr ⟨hq, hxD⟩, (normPoset_le hq hp).mp hxp⟩
    obtain ⟨p, hpG, hpD⟩ := hG.meets_dense D₀ hD₀m hD₀d
    exact ⟨normElem P.one p, ⟨p, hpG, rfl⟩, (ZFSet.mem_sep.mp hpD).2⟩

/-- `unnormFilter P H` is generic for `P` whenever `H` is generic for `normPoset P`. -/
theorem unnormFilter_generic {H : Set ZFSet.{u}} (hH : IsGeneric (normPoset P) H) :
    IsGeneric P (unnormFilter P H) := by
  refine ⟨⟨fun _ h ↦ h.1, ⟨P.one_mem_P, by simpa [normElem, normPoset_one] using hH.one_mem⟩,
    ?_, ?_⟩, ?_⟩
  · intro p q hp hq hle
    exact ⟨hq, hH.upward hp.2 (mem_normDom.mpr ⟨q, hq, rfl⟩)
      ((normPoset_le hp.1 hq).mpr hle)⟩
  · intro p q hp hq
    obtain ⟨w, hw, hwp, hwq⟩ := hH.directed hp.2 hq.2
    obtain ⟨r, hr, rfl⟩ := mem_normDom.mp (hH.subset hw)
    exact ⟨r, ⟨hr, hw⟩, (normPoset_le hr hp.1).mp hwp, (normPoset_le hr hq.1).mp hwq⟩
  · intro D hDm hDd
    have hT := TransitiveModel.trans (M := M.carrier)
    have hne := def_normElem_eq P.one_mem
    let D' := ZFSet.sep (fun x ↦ ∃ p ∈ D, x = normElem P.one p) (normPoset P).P
    have hD'm : D' ∈ M.carrier :=
      sep_mem_of_definable
        ((DefinablePred.bex_const hT hDm
          (hne.reindex fun | 0 => 1 | _ => 0)).of_iff fun _ _ ↦ by
          simp only [envCons_zero, envCons_succ, Function.comp_apply]) (normDom_mem P)
    have hD'd : (normPoset P).IsDense D' := fun x hx ↦ by
      obtain ⟨p, hp, rfl⟩ := mem_normDom.mp hx
      obtain ⟨q, hqD, hqp⟩ := hDd p hp
      exact ⟨normElem P.one q, ZFSet.mem_sep.mpr ⟨mem_normDom.mpr ⟨q, hqp.mem_left, rfl⟩,
        q, hqD, rfl⟩, (normPoset_le hqp.mem_left hp).mpr hqp⟩
    obtain ⟨x, hxH, hxD⟩ := hH.meets_dense D' hD'm hD'd
    obtain ⟨_, p, hpD, rfl⟩ := ZFSet.mem_sep.mp hxD
    have hpP : p ∈ P.P := by
      obtain ⟨q, hq, heq⟩ := mem_normDom.mp (hH.subset hxH)
      exact normElem_inj heq ▸ hq
    exact ⟨p, ⟨hpP, hxH⟩, hpD⟩

/-- Round-trip `normFilter P (unnormFilter P H) = H`. -/
theorem normFilter_unnormFilter {H : Set ZFSet.{u}} (hH : IsGeneric (normPoset P) H) :
    normFilter P (unnormFilter P H) = H := by
  ext x; constructor
  · rintro ⟨p, ⟨_, hpH⟩, rfl⟩; exact hpH
  · intro hxH
    obtain ⟨p, hp, rfl⟩ := mem_normDom.mp (hH.subset hxH)
    exact ⟨p, ⟨hp, hxH⟩, rfl⟩

/-- Round-trip `unnormFilter P (normFilter P G) = G`. -/
theorem unnormFilter_normFilter {G : Set ZFSet.{u}} (hG : IsGeneric P G) :
    unnormFilter P (normFilter P G) = G := by
  ext p; constructor
  · rintro ⟨_, q, hqG, heq⟩; exact (normElem_inj heq) ▸ hqG
  · intro hpG; exact ⟨hG.subset hpG, p, hpG, rfl⟩

/-- Canonical `CompleteEmbedding P (normPoset P)`. -/
def normEmbed (P : ForcingPoset M.carrier) : CompleteEmbedding P (normPoset P) :=
  let fn := ZFSet.pairSep (fun p x ↦ x = normElem P.one p) P.P (normDom P)
  have hfn_m : fn ∈ M.carrier :=
    pairSep_mem (((def_normElem_eq P.one_mem).reindex fun | 0 => 1 | _ => 0).of_iff fun _ _ ↦ by
      simp only [Function.comp_apply]) P.P_mem (normDom_mem P)
  have hfn_f : ZFSet.IsFunc P.P (normDom P) fn :=
    ⟨pairSep_subset_prod, fun p hp ↦
      ⟨normElem P.one p, pair_mem_pairSep_iff.mpr ⟨hp, mem_normDom.mpr ⟨p, hp, rfl⟩, rfl⟩,
        fun _ h ↦ (pair_mem_pairSep_iff.mp h).2.2⟩⟩
  have hfn_app : ∀ {p}, p ∈ P.P → apply fn p = normElem P.one p := fun {p} hp ↦
    apply_eq_of_mem (isFunction_of_isFunc hfn_f)
      (pair_mem_pairSep_iff.mpr ⟨hp, mem_normDom.mpr ⟨p, hp, rfl⟩, rfl⟩)
  { fn := fn
    fn_mem := hfn_m
    isFunc := hfn_f
    map_one := by rw [hfn_app P.one_mem_P]; simp [normElem, normPoset_one]
    mono := fun p hp q hq hle ↦ by
      rw [hfn_app hp, hfn_app hq]; exact (normPoset_le hp hq).mpr hle
    incompat := fun p hp q hq hinc hc ↦ by
      rw [hfn_app hp, hfn_app hq] at hc
      exact hinc ((normPoset_compat hp hq).mp hc)
    reduction := fun x hx ↦ by
      obtain ⟨p, hp, rfl⟩ := mem_normDom.mp hx
      refine ⟨p, hp, fun q hq hqp ↦ ?_⟩
      rw [hfn_app hq]
      exact ⟨normElem P.one q, mem_normDom.mpr ⟨q, hq, rfl⟩,
        (normPoset P).le_refl _ (mem_normDom.mpr ⟨q, hq, rfl⟩),
        (normPoset_le hq hp).mpr hqp⟩ }

/-- Canonical `CompleteEmbedding (normPoset P) P`. -/
def unnormEmbed (P : ForcingPoset M.carrier) : CompleteEmbedding (normPoset P) P :=
  let fn := ZFSet.pairSep (fun x p ↦ x = normElem P.one p) (normDom P) P.P
  have hfn_m : fn ∈ M.carrier :=
    pairSep_mem (def_normElem_eq P.one_mem) (normDom_mem P) P.P_mem
  have hfn_f : ZFSet.IsFunc (normDom P) P.P fn :=
    ⟨pairSep_subset_prod, fun x hx ↦ by
      obtain ⟨p, hp, rfl⟩ := mem_normDom.mp hx
      exact ⟨p, pair_mem_pairSep_iff.mpr ⟨hx, hp, rfl⟩,
        fun _ h ↦ normElem_inj (pair_mem_pairSep_iff.mp h).2.2.symm⟩⟩
  have hfn_app : ∀ {p}, p ∈ P.P → apply fn (normElem P.one p) = p := fun {p} hp ↦
    apply_eq_of_mem (isFunction_of_isFunc hfn_f)
      (pair_mem_pairSep_iff.mpr ⟨mem_normDom.mpr ⟨p, hp, rfl⟩, hp, rfl⟩)
  { fn := fn
    fn_mem := hfn_m
    isFunc := hfn_f
    map_one := by
      have : (normPoset P).one = normElem P.one P.one := by simp [normElem, normPoset_one]
      rw [this, hfn_app P.one_mem_P]
    mono := fun x hx y hy hle ↦ by
      obtain ⟨p, hp, rfl⟩ := mem_normDom.mp hx
      obtain ⟨q, hq, rfl⟩ := mem_normDom.mp hy
      rw [hfn_app hp, hfn_app hq]; exact (normPoset_le hp hq).mp hle
    incompat := fun x hx y hy hinc hc ↦ by
      obtain ⟨p, hp, rfl⟩ := mem_normDom.mp hx
      obtain ⟨q, hq, rfl⟩ := mem_normDom.mp hy
      rw [hfn_app hp, hfn_app hq] at hc
      exact hinc ((normPoset_compat hp hq).mpr hc)
    reduction := fun p hp ↦
      ⟨normElem P.one p, mem_normDom.mpr ⟨p, hp, rfl⟩, fun y hy hle ↦ by
        obtain ⟨q, hq, rfl⟩ := mem_normDom.mp hy
        rw [hfn_app hq]
        exact ⟨q, hq, P.le_refl q hq, (normPoset_le hq hp).mp hle⟩⟩ }

/-- Canonical `ForcingOrderIso P (normPoset P)`. -/
def normIso (P : ForcingPoset M.carrier) : ForcingOrderIso P (normPoset P) where
  toEmb := normEmbed P
  invEmb := unnormEmbed P
  left_inv := fun p hp ↦ by
    have h1 : apply (normEmbed P).fn p = normElem P.one p :=
      apply_eq_of_mem (isFunction_of_isFunc (normEmbed P).isFunc)
        (pair_mem_pairSep_iff.mpr ⟨hp, mem_normDom.mpr ⟨p, hp, rfl⟩, rfl⟩)
    rw [h1]
    exact apply_eq_of_mem (isFunction_of_isFunc (unnormEmbed P).isFunc)
      (pair_mem_pairSep_iff.mpr ⟨mem_normDom.mpr ⟨p, hp, rfl⟩, hp, rfl⟩)
  right_inv := fun x hx ↦ by
    obtain ⟨p, hp, rfl⟩ := mem_normDom.mp hx
    have h1 : apply (unnormEmbed P).fn (normElem P.one p) = p :=
      apply_eq_of_mem (isFunction_of_isFunc (unnormEmbed P).isFunc)
        (pair_mem_pairSep_iff.mpr ⟨hx, hp, rfl⟩)
    rw [h1]
    exact apply_eq_of_mem (isFunction_of_isFunc (normEmbed P).isFunc)
      (pair_mem_pairSep_iff.mpr ⟨hp, hx, rfl⟩)

/-- Carrier equality between `P` and `normPoset P` generic extensions. -/
theorem extend_normFilter_eq (P : ForcingPoset M.carrier) {G : Set ZFSet.{u}}
    (hG : IsGeneric P G) :
    (M.extend (normPoset P) (normFilter_generic hG)).carrier = (M.extend P hG).carrier := by
  have heq : (normIso P).pushFilter G = normFilter P G := by
    ext x; constructor
    · rintro ⟨hx, hp⟩
      obtain ⟨p, hpP, rfl⟩ := mem_normDom.mp hx
      have h1 : apply (unnormEmbed P).fn (normElem P.one p) = p :=
        apply_eq_of_mem (isFunction_of_isFunc (unnormEmbed P).isFunc)
          (pair_mem_pairSep_iff.mpr ⟨hx, hpP, rfl⟩)
      exact ⟨p, h1 ▸ hp, rfl⟩
    · rintro ⟨p, hpG, rfl⟩
      have hx : normElem P.one p ∈ normDom P := mem_normDom.mpr ⟨p, hG.subset hpG, rfl⟩
      have h1 : apply (unnormEmbed P).fn (normElem P.one p) = p :=
        apply_eq_of_mem (isFunction_of_isFunc (unnormEmbed P).isFunc)
          (pair_mem_pairSep_iff.mpr ⟨hx, hG.subset hpG, rfl⟩)
      exact ⟨hx, h1.symm ▸ hpG⟩
  have hcast : ∀ {F₁ F₂ : Set ZFSet.{u}} (h : F₁ = F₂)
      (h₁ : IsGeneric (normPoset P) F₁) (h₂ : IsGeneric (normPoset P) F₂),
      (M.extend (normPoset P) h₁).carrier = (M.extend (normPoset P) h₂).carrier := by
    intro _ _ h _ _; subst h; rfl
  exact (hcast heq.symm (normFilter_generic hG) ((normIso P).pushFilter_generic hG)).trans
    ((normIso P).extend_pushFilter_eq hG)

/-- Forward map from a `normPoset P`-generic to a `roPoset P`-generic with
identical generic extension carrier. -/
theorem ro_generic_of_norm {G : Set ZFSet.{u}} (hG : IsGeneric (normPoset P) G) :
    ∃ hH : IsGeneric (roPoset P) (roFilter P (unnormFilter P G)),
      (M.extend (roPoset P) hH).carrier = (M.extend (normPoset P) hG).carrier := by
  have hGu : IsGeneric P (unnormFilter P G) := unnormFilter_generic hG
  obtain ⟨hH, hEq⟩ := ro_generic_of hGu
  have hcast : ∀ {F₁ F₂ : Set ZFSet.{u}} (h : F₁ = F₂)
      (h₁ : IsGeneric (normPoset P) F₁) (h₂ : IsGeneric (normPoset P) F₂),
      (M.extend (normPoset P) h₁).carrier = (M.extend (normPoset P) h₂).carrier := by
    intro _ _ h _ _; subst h; rfl
  have hEq2 := (extend_normFilter_eq P hGu).symm.trans
    (hcast (normFilter_unnormFilter hG) (normFilter_generic hGu) hG)
  exact ⟨hH, hEq.trans hEq2⟩

/-- Backward map from a `roPoset P`-generic to a `normPoset P`-generic with
identical generic extension carrier. -/
theorem norm_generic_of_ro {H : Set ZFSet.{u}} (hH : IsGeneric (roPoset P) H) :
    ∃ hG : IsGeneric (normPoset P) (normFilter P (roPreFilter P H)),
      (M.extend (normPoset P) hG).carrier = (M.extend (roPoset P) hH).carrier := by
  obtain ⟨hGu, -, hEq⟩ := roPreFilter_generic hH
  have hG : IsGeneric (normPoset P) (normFilter P (roPreFilter P H)) := normFilter_generic hGu
  exact ⟨hG, (extend_normFilter_eq P hGu).trans hEq.symm⟩

end NormPoset

/-! ### 7. Dense-map regular-open isomorphism and projection commutativity -/

section RoDenseMap

variable {M : CTM.{u}} {P Q : ForcingPoset M.carrier}

set_option linter.longDeclaration false in
/-- Construct `ForcingOrderIso (roPoset P) (roPoset Q)` from any `M.carrier`-definable
map `f : P.P → (roPoset Q).P` that is monotone, reflects compatibility, and has dense
range in `roPoset Q`. -/
@[nolint defsWithUnderscore]
def roIso_of_dense_roMap {f : ZFSet.{u}}
    (hf_m : f ∈ M.carrier) (hf_f : ZFSet.IsFunc P.P (roPoset Q).P f)
    (hmono : ∀ p ∈ P.P, ∀ p' ∈ P.P, P.Le p p' →
      (roPoset Q).Le (apply f p) (apply f p'))
    (hincompat : ∀ p ∈ P.P, ∀ p' ∈ P.P,
      (roPoset Q).Compat (apply f p) (apply f p') → P.Compat p p')
    (hdense : ∀ B ∈ (roPoset Q).P, ∃ p ∈ P.P, (roPoset Q).Le (apply f p) B) :
    ForcingOrderIso (roPoset P) (roPoset Q) := by
  have hT := TransitiveModel.trans (M := M.carrier)
  have hN := TransitiveModel.nonempty (M := M.carrier)
  have hffn : IsFunction f := isFunction_of_isFunc hf_f
  let toRaw (A : ZFSet.{u}) : ZFSet.{u} :=
    roClose Q (ZFSet.sep (fun q ↦ ∃ p ∈ A, q ∈ apply f p) Q.P)
  let invRaw (B : ZFSet.{u}) : ZFSet.{u} :=
    ZFSet.sep (fun p ↦ (roPoset Q).Le (apply f p) B) P.P
  have hto_sub_m : ∀ A ∈ (roPoset P).P,
      ZFSet.sep (fun q ↦ ∃ p ∈ A, q ∈ apply f p) Q.P ∈ M.carrier := fun A hA ↦
    sep_mem_of_definable
      ((DefinablePred.bex_const hT (hT (roPoset P).P_mem hA)
        ((def_mem_apply_fn hf_m hffn).reindex fun | 0 => 1 | _ => 0)).of_iff fun _ _ ↦ by
        simp only [envCons_zero, envCons_succ, Function.comp_apply]) Q.P_mem
  have hto_ro : ∀ A ∈ (roPoset P).P, toRaw A ∈ (roPoset Q).P := fun A hA ↦ by
    obtain ⟨p₀, hp₀A⟩ := ro_nonempty hA
    have hp₀P := (mem_roCarrier.mp hA).2.1 hp₀A
    have hfp₀ := apply_mem_codomain hf_f hp₀P
    obtain ⟨q₀, hq₀⟩ := ro_nonempty hfp₀
    have hq₀Q := (mem_roCarrier.mp hfp₀).2.1 hq₀
    exact roClose_mem_ro (hto_sub_m A hA) ⟨q₀, hq₀Q, ZFSet.mem_sep.mpr ⟨hq₀Q, p₀, hp₀A, hq₀⟩⟩
  have hinv_m : ∀ B ∈ (roPoset Q).P, invRaw B ∈ M.carrier := fun B hB ↦ by
    have hBm := hT (roPoset Q).P_mem hB
    have hd : Definable1 M.carrier fun p ↦ (roPoset Q).Le (apply f p) B :=
      (DefinablePred.ex
        (((def_apply_fn_eq hf_m hffn).reindex fun | 0 => 0 | _ => 1).and
          (def_le_right (roPoset Q) hBm))).of_iff fun ρ hρ ↦ by
        simp only [envCons_zero, envCons_succ, Function.comp_apply]
        exact ⟨fun ⟨_, _, he, hl⟩ ↦ he ▸ hl,
          fun hl ↦ ⟨apply f (ρ 0), apply_mem hf_m (hρ 0), rfl, hl⟩⟩
    exact sep_mem_of_definable hd P.P_mem
  have hinv_ro : ∀ B ∈ (roPoset Q).P, invRaw B ∈ (roPoset P).P := fun B hB ↦ by
    obtain ⟨p₀, hp₀P, hfp₀B⟩ := hdense B hB
    have hp₀_in : p₀ ∈ invRaw B := ZFSet.mem_sep.mpr ⟨hp₀P, hfp₀B⟩
    refine mem_roCarrier.mpr ⟨hinv_m B hB, ZFSet.sep_subset,
      fun he ↦ ZFSet.notMem_empty p₀ (he ▸ hp₀_in), fun p hp hden ↦ ?_⟩
    refine ZFSet.mem_sep.mpr ⟨hp, ?_⟩
    have hfp := apply_mem_codomain hf_f hp
    refine roPoset_le.mpr ⟨hfp, hB, fun q hq ↦ ?_⟩
    have hqQ := (mem_roCarrier.mp hfp).2.1 hq
    refine (mem_roCarrier.mp hB).2.2.2 q hqQ fun q' hq' hq'q ↦ ?_
    have hq'fp : q' ∈ apply f p := ro_down hfp hq hq'q
    have hC_sub : roCone Q q' ⊆ apply f p :=
      (roPoset_le.mp ((roCone_le_iff_mem hq' hfp).mpr hq'fp)).2.2
    obtain ⟨p₁, hp₁, hfp₁_sub⟩ := hdense (roCone Q q') (roCone_mem_ro hq')
    have hcomp_f : (roPoset Q).Compat (apply f p) (apply f p₁) :=
      ⟨apply f p₁, apply_mem_codomain hf_f hp₁,
        roPoset_le.mpr ⟨apply_mem_codomain hf_f hp₁, hfp,
          fun _ hz ↦ hC_sub ((roPoset_le.mp hfp₁_sub).2.2 hz)⟩,
        (roPoset Q).le_refl _ (apply_mem_codomain hf_f hp₁)⟩
    obtain ⟨p₂, hp₂, hp₂p, hp₂p₁⟩ := hincompat p hp p₁ hp₁ hcomp_f
    obtain ⟨p₃, hp₃, w, hw, hwp₂, hwp₃⟩ := hden p₂ hp₂ hp₂p
    have hfw_B := (hmono w hw p₃ (ZFSet.mem_sep.mp hp₃).1 hwp₃).trans (ZFSet.mem_sep.mp hp₃).2
    have hfw_C := (hmono w hw p₁ hp₁ (hwp₂.trans hp₂p₁)).trans hfp₁_sub
    obtain ⟨r, hr⟩ := ro_nonempty (apply_mem_codomain hf_f hw)
    obtain ⟨hrQ, hden_q'⟩ := mem_roCone.mp ((roPoset_le.mp hfw_C).2.2 hr)
    obtain ⟨u, hu, hur, huq'⟩ := hden_q' r hrQ (Q.le_refl r hrQ)
    exact ⟨r, (roPoset_le.mp hfw_B).2.2 hr, u, hu, huq', hur⟩
  let toFn := ZFSet.pairSep (fun A B ↦ B = toRaw A) (roPoset P).P (roPoset Q).P
  let invFn := ZFSet.pairSep (fun B A ↦ A = invRaw B) (roPoset Q).P (roPoset P).P
  have hto_fn_m : toFn ∈ M.carrier := by
    have hraw : Definable2 M.carrier fun A B ↦ B = toRaw A := by
      have hd : Definable2 M.carrier fun A B ↦
          ∀ q ∈ M.carrier, q ∈ B ↔ q ∈ Q.P ∧ ∀ q' ∈ Q.P, Q.Le q' q →
            ∃ r ∈ Q.P, (∃ p ∈ A, r ∈ apply f p) ∧ Q.Compat q' r :=
        (DefinablePred.all
          ((DefinablePred.mem hN 0 2).iff
            ((DefinablePred.mem_const Q.P_mem 0).and
              (DefinablePred.ball_const hT Q.P_mem
                ((Q.delta0_le 0 1).toDefinable.imp
                  (DefinablePred.bex_const hT Q.P_mem
                    ((DefinablePred.bex hT 3
                      ((def_mem_apply_fn hf_m hffn).reindex fun | 0 => 1 | _ => 0)).and
                      ((def_compat_tools Q).reindex fun | 0 => 1 | _ => 0)))))))).of_iff
          fun _ _ ↦ by simp only [envCons_zero, envCons_succ, Function.comp_apply]
      exact hd.of_iff fun ρ hρ ↦ by
        have hsm : ZFSet.sep (fun q ↦ ∃ p ∈ ρ 0, q ∈ apply f p) Q.P ∈ M.carrier :=
          sep_mem_of_definable
            ((DefinablePred.bex_const hT (hρ 0)
              ((def_mem_apply_fn hf_m hffn).reindex fun | 0 => 1 | _ => 0)).of_iff fun _ _ ↦ by
              simp only [envCons_zero, envCons_succ, Function.comp_apply]) Q.P_mem
        have htm : toRaw (ρ 0) ∈ M.carrier := roClose_mem hsm
        have hiff : ∀ q, q ∈ toRaw (ρ 0) ↔ q ∈ Q.P ∧ ∀ q' ∈ Q.P, Q.Le q' q →
            ∃ r ∈ Q.P, (∃ p ∈ ρ 0, r ∈ apply f p) ∧ Q.Compat q' r := fun q ↦ by
          rw [mem_roClose]
          exact and_congr_right fun _ ↦ forall₂_congr fun _ _ ↦ imp_congr_right fun _ ↦
            exists_congr fun _ ↦ by rw [ZFSet.mem_sep]; tauto
        constructor
        · intro hall; refine ZFSet.ext fun q ↦ ?_
          by_cases hq : q ∈ M.carrier
          · exact (hall q hq).trans (hiff q).symm
          · exact ⟨fun h ↦ (hq (hT (hρ 1) h)).elim, fun h ↦ (hq (hT htm h)).elim⟩
        · intro he q _; rw [he]; exact hiff q
    exact pairSep_mem hraw (roPoset P).P_mem (roPoset Q).P_mem
  have hinv_fn_m : invFn ∈ M.carrier := by
    have hraw : Definable2 M.carrier fun B A ↦ A = invRaw B := by
      have hd : Definable2 M.carrier fun B A ↦
          ∀ p ∈ M.carrier, p ∈ A ↔ p ∈ P.P ∧ (roPoset Q).Le (apply f p) B :=
        (DefinablePred.all
          ((DefinablePred.mem hN 0 2).iff
            ((DefinablePred.mem_const P.P_mem 0).and
              (DefinablePred.ex
                (((def_apply_fn_eq hf_m hffn).reindex fun | 0 => 0 | _ => 1).and
                  ((roPoset Q).delta0_le 0 2).toDefinable))))).of_iff fun _ hρ ↦ by
          simp only [envCons_zero, envCons_succ, Function.comp_apply]
          refine forall₂_congr fun p hp ↦ iff_congr Iff.rfl (and_congr_right fun _ ↦ ?_)
          exact ⟨fun ⟨_, _, he, hl⟩ ↦ he ▸ hl,
            fun hl ↦ ⟨apply f p, apply_mem hf_m hp, rfl, hl⟩⟩
      exact hd.of_iff fun ρ hρ ↦ by
        have him : invRaw (ρ 0) ∈ M.carrier := by
          have hd' : Definable1 M.carrier fun p ↦ (roPoset Q).Le (apply f p) (ρ 0) :=
            (DefinablePred.ex
              (((def_apply_fn_eq hf_m hffn).reindex fun | 0 => 0 | _ => 1).and
                (def_le_right (roPoset Q) (hρ 0)))).of_iff fun σ hσ ↦ by
              simp only [envCons_zero, envCons_succ, Function.comp_apply]
              exact ⟨fun ⟨_, _, he, hl⟩ ↦ he ▸ hl,
                fun hl ↦ ⟨apply f (σ 0), apply_mem hf_m (hσ 0), rfl, hl⟩⟩
          exact sep_mem_of_definable hd' P.P_mem
        constructor
        · intro hall; refine ZFSet.ext fun p ↦ ?_
          by_cases hp : p ∈ M.carrier
          · exact (hall p hp).trans
              (ZFSet.mem_sep (p := fun p ↦ (roPoset Q).Le (apply f p) (ρ 0))).symm
          · exact ⟨fun h ↦ (hp (hT (hρ 1) h)).elim, fun h ↦ (hp (hT him h)).elim⟩
        · intro he p _; rw [he]
          exact ZFSet.mem_sep (p := fun p ↦ (roPoset Q).Le (apply f p) (ρ 0))
    exact pairSep_mem hraw (roPoset Q).P_mem (roPoset P).P_mem
  have hto_f : ZFSet.IsFunc (roPoset P).P (roPoset Q).P toFn :=
    ⟨pairSep_subset_prod, fun A hA ↦
      ⟨toRaw A, pair_mem_pairSep_iff.mpr ⟨hA, hto_ro A hA, rfl⟩,
        fun _ h ↦ (pair_mem_pairSep_iff.mp h).2.2⟩⟩
  have hinv_f : ZFSet.IsFunc (roPoset Q).P (roPoset P).P invFn :=
    ⟨pairSep_subset_prod, fun B hB ↦
      ⟨invRaw B, pair_mem_pairSep_iff.mpr ⟨hB, hinv_ro B hB, rfl⟩,
        fun _ h ↦ (pair_mem_pairSep_iff.mp h).2.2⟩⟩
  have hto_app : ∀ A ∈ (roPoset P).P, apply toFn A = toRaw A := fun A hA ↦
    apply_eq_of_mem (isFunction_of_isFunc hto_f) (pair_mem_pairSep_iff.mpr ⟨hA, hto_ro A hA, rfl⟩)
  have hinv_app : ∀ B ∈ (roPoset Q).P, apply invFn B = invRaw B := fun B hB ↦
    apply_eq_of_mem (isFunction_of_isFunc hinv_f)
      (pair_mem_pairSep_iff.mpr ⟨hB, hinv_ro B hB, rfl⟩)
  have hli : ∀ A ∈ (roPoset P).P, invRaw (toRaw A) = A := fun A hA ↦ by
    obtain ⟨_, hAsub, _, hAreg⟩ := mem_roCarrier.mp hA
    refine ZFSet.ext fun p ↦ ⟨fun hp ↦ ?_, fun hp ↦ ?_⟩
    · obtain ⟨hpP, hfp_sub⟩ := ZFSet.mem_sep.mp hp
      have hfp_sub' := (roPoset_le.mp hfp_sub).2.2
      refine hAreg p hpP fun p' hp' hp'p ↦ ?_
      have hfp' := apply_mem_codomain hf_f hp'
      have hfp'_sub : apply f p' ⊆ toRaw A :=
        ((roPoset_le.mp (hmono p' hp' p hpP hp'p)).2.2).trans hfp_sub'
      obtain ⟨q, hq⟩ := ro_nonempty hfp'
      have hqQ := (mem_roCarrier.mp hfp').2.1 hq
      obtain ⟨r, hr_sep, w, hw, hwq, hwr⟩ :=
        (mem_roClose.mp (hfp'_sub hq)).2 q hqQ (Q.le_refl q hqQ)
      obtain ⟨_, p'', hp''A, hrp''⟩ := ZFSet.mem_sep.mp hr_sep
      have hcomp_f : (roPoset Q).Compat (apply f p') (apply f p'') :=
        ⟨roCone Q w, roCone_mem_ro hw,
          (roCone_le_iff_mem hw hfp').mpr (ro_down hfp' hq hwq),
          (roCone_le_iff_mem hw (apply_mem_codomain hf_f (hAsub hp''A))).mpr
            (ro_down (apply_mem_codomain hf_f (hAsub hp''A)) hrp'' hwr)⟩
      exact ⟨p'', hp''A, hincompat p' hp' p'' (hAsub hp''A) hcomp_f⟩
    · have hpP := hAsub hp
      refine ZFSet.mem_sep.mpr ⟨hpP,
        roPoset_le.mpr ⟨apply_mem_codomain hf_f hpP, hto_ro A hA, fun q hq ↦
          mem_roClose_of_mem ((mem_roCarrier.mp (apply_mem_codomain hf_f hpP)).2.1 hq)
            (ZFSet.mem_sep.mpr
              ⟨(mem_roCarrier.mp (apply_mem_codomain hf_f hpP)).2.1 hq, p, hp, hq⟩)⟩⟩
  have hri : ∀ B ∈ (roPoset Q).P, toRaw (invRaw B) = B := fun B hB ↦ by
    obtain ⟨_, hBsub, _, hBreg⟩ := mem_roCarrier.mp hB
    refine ZFSet.ext fun q ↦ ⟨fun hq ↦ ?_, fun hq ↦ ?_⟩
    · obtain ⟨hqQ, hden⟩ := mem_roClose.mp hq
      refine hBreg q hqQ fun q' hq' hq'q ↦ ?_
      obtain ⟨r, hr_sep, w, hw, hwq', hwr⟩ := hden q' hq' hq'q
      obtain ⟨_, p, hpI, hrp⟩ := ZFSet.mem_sep.mp hr_sep
      exact ⟨r, (roPoset_le.mp (ZFSet.mem_sep.mp hpI).2).2.2 hrp, w, hw, hwq', hwr⟩
    · have hqQ := hBsub hq
      refine mem_roClose.mpr ⟨hqQ, fun q' hq' hq'q ↦ ?_⟩
      have hCB : (roPoset Q).Le (roCone Q q') B :=
        (roCone_le_iff_mem hq' hB).mpr (ro_down hB hq hq'q)
      obtain ⟨p, hp, hfpC⟩ := hdense (roCone Q q') (roCone_mem_ro hq')
      have hpI : p ∈ invRaw B := ZFSet.mem_sep.mpr ⟨hp, hfpC.trans hCB⟩
      obtain ⟨r, hr⟩ := ro_nonempty (apply_mem_codomain hf_f hp)
      obtain ⟨hrQ, hden_q'⟩ := mem_roCone.mp ((roPoset_le.mp hfpC).2.2 hr)
      exact ⟨r, ZFSet.mem_sep.mpr ⟨hrQ, p, hpI, hr⟩, (hden_q' r hrQ (Q.le_refl r hrQ)).symm⟩
  exact ForcingOrderIso.ofMutual hto_fn_m hinv_fn_m hto_f hinv_f
    (by
      rw [hto_app _ (roPoset P).one_mem_P]
      exact ZFSet.ext fun q ↦ ⟨fun hq ↦ (mem_roClose.mp hq).1, fun hq ↦
        mem_roClose.mpr ⟨hq, fun q' hq' _ ↦ by
          obtain ⟨p, hp, hfp⟩ := hdense (roCone Q q') (roCone_mem_ro hq')
          obtain ⟨r, hr⟩ := ro_nonempty (apply_mem_codomain hf_f hp)
          obtain ⟨hrQ, hden_q'⟩ := mem_roCone.mp ((roPoset_le.mp hfp).2.2 hr)
          exact ⟨r, ZFSet.mem_sep.mpr ⟨hrQ, p, hp, hr⟩,
            (hden_q' r hrQ (Q.le_refl r hrQ)).symm⟩⟩⟩)
    (by
      rw [hinv_app _ (roPoset Q).one_mem_P]
      exact ZFSet.ext fun p ↦ ⟨fun hp ↦ (ZFSet.mem_sep.mp hp).1, fun hp ↦
        ZFSet.mem_sep.mpr ⟨hp, (roPoset Q).le_one _ (apply_mem_codomain hf_f hp)⟩⟩)
    (fun A₁ hA₁ A₂ hA₂ hle ↦ by
      rw [hto_app A₁ hA₁, hto_app A₂ hA₂]
      refine roPoset_le.mpr ⟨hto_ro A₁ hA₁, hto_ro A₂ hA₂, fun q hq ↦ ?_⟩
      obtain ⟨hqQ, hden⟩ := mem_roClose.mp hq
      exact mem_roClose.mpr ⟨hqQ, fun q' hq' hq'q ↦ by
        obtain ⟨r, hr, hc⟩ := hden q' hq' hq'q
        obtain ⟨hrQ, p, hp, hrp⟩ := ZFSet.mem_sep.mp hr
        exact ⟨r, ZFSet.mem_sep.mpr ⟨hrQ, p, (roPoset_le.mp hle).2.2 hp, hrp⟩, hc⟩⟩)
    (fun B₁ hB₁ B₂ hB₂ hle ↦ by
      rw [hinv_app B₁ hB₁, hinv_app B₂ hB₂]
      refine roPoset_le.mpr ⟨hinv_ro B₁ hB₁, hinv_ro B₂ hB₂, fun p hp ↦ ?_⟩
      obtain ⟨hpP, hfp⟩ := ZFSet.mem_sep.mp hp
      exact ZFSet.mem_sep.mpr ⟨hpP, hfp.trans hle⟩)
    (fun A hA ↦ by rw [hto_app A hA, hinv_app _ (hto_ro A hA), hli A hA])
    (fun B hB ↦ by rw [hinv_app B hB, hto_app _ (hinv_ro B hB), hri B hB])

/-- Regular-open isomorphism `roPoset (roPoset P) ≃ roPoset P`. -/
def roIdemIso (P : ForcingPoset M.carrier) :
    ForcingOrderIso (roPoset (roPoset P)) (roPoset P) := by
  let toFn := ZFSet.pairSep (fun A B ↦ B = A) (roPoset P).P (roPoset P).P
  have hto_m : toFn ∈ M.carrier :=
    pairSep_mem ((DefinablePred.eq (TransitiveModel.nonempty (M := M.carrier)) 1 0).of_iff
      fun _ _ ↦ Iff.rfl) (roPoset P).P_mem (roPoset P).P_mem
  have hto_f : ZFSet.IsFunc (roPoset P).P (roPoset P).P toFn :=
    ⟨pairSep_subset_prod, fun A hA ↦
      ⟨A, pair_mem_pairSep_iff.mpr ⟨hA, hA, rfl⟩, fun _ h ↦ (pair_mem_pairSep_iff.mp h).2.2⟩⟩
  have hto_app : ∀ A ∈ (roPoset P).P, apply toFn A = A := fun A hA ↦
    apply_eq_of_mem (isFunction_of_isFunc hto_f) (pair_mem_pairSep_iff.mpr ⟨hA, hA, rfl⟩)
  exact roIso_of_dense_roMap (P := roPoset P) (Q := P) hto_m hto_f
    (fun A hA B hB hle ↦ by rw [hto_app A hA, hto_app B hB]; exact hle)
    (fun A hA B hB hcomp ↦ by rw [hto_app A hA, hto_app B hB] at hcomp; exact hcomp)
    (fun B hB ↦ ⟨B, hB, by rw [hto_app B hB]; exact (roPoset P).le_refl B hB⟩)

/-- For two `ForcingOrderIso`s built by `roIso_of_dense_roMap` from dense maps
`f₀ : P₀ → RO(Q₀)` and `f₁ : P₁ → RO(Q₁)`, compatibility equivalence with
`embP : P₀ → P₁` and `embQ : Q₀ → Q₁` implies strict commutativity of the
regular-open projections. -/
theorem roIso_hforget_comm {P₀ P₁ Q₀ Q₁ : ForcingPoset M.carrier}
    (embP : CompleteEmbedding P₀ P₁) (embQ : CompleteEmbedding Q₀ Q₁)
    {f₀ f₁ : ZFSet.{u}}
    (hf₀_m : f₀ ∈ M.carrier) (hf₀_f : ZFSet.IsFunc P₀.P (roPoset Q₀).P f₀)
    (hmono₀ : ∀ p ∈ P₀.P, ∀ p' ∈ P₀.P, P₀.Le p p' →
      (roPoset Q₀).Le (apply f₀ p) (apply f₀ p'))
    (hinc₀ : ∀ p ∈ P₀.P, ∀ p' ∈ P₀.P,
      (roPoset Q₀).Compat (apply f₀ p) (apply f₀ p') → P₀.Compat p p')
    (hden₀ : ∀ B ∈ (roPoset Q₀).P, ∃ p ∈ P₀.P, (roPoset Q₀).Le (apply f₀ p) B)
    (hf₁_m : f₁ ∈ M.carrier) (hf₁_f : ZFSet.IsFunc P₁.P (roPoset Q₁).P f₁)
    (hmono₁ : ∀ p ∈ P₁.P, ∀ p' ∈ P₁.P, P₁.Le p p' →
      (roPoset Q₁).Le (apply f₁ p) (apply f₁ p'))
    (hinc₁ : ∀ p ∈ P₁.P, ∀ p' ∈ P₁.P,
      (roPoset Q₁).Compat (apply f₁ p) (apply f₁ p') → P₁.Compat p p')
    (hden₁ : ∀ B ∈ (roPoset Q₁).P, ∃ p ∈ P₁.P, (roPoset Q₁).Le (apply f₁ p) B)
    (hcompat : ∀ p ∈ P₀.P, ∀ q ∈ P₁.P,
      (∃ a ∈ apply f₀ p, ∃ b ∈ apply f₁ q, Q₁.Compat (apply embQ.fn a) b) ↔
        P₁.Compat (apply embP.fn p) q) :
    let e₀ := (roIso_of_dense_roMap hf₀_m hf₀_f hmono₀ hinc₀ hden₀).symm
    let e₁ := (roIso_of_dense_roMap hf₁_m hf₁_f hmono₁ hinc₁ hden₁).symm
    ∀ A ∈ (roPoset P₁).P,
      apply (roProjGraph embP) A =
        apply e₀.toEmb.fn (apply (roProjGraph embQ) (apply e₁.invEmb.fn A)) := by
  intro e₀ e₁ A hA
  have hT := TransitiveModel.trans (M := M.carrier)
  have hto_app_raw : ∀ {R S : ForcingPoset M.carrier} {f : ZFSet.{u}}
      (hf_m : f ∈ M.carrier) (hf_f : ZFSet.IsFunc R.P (roPoset S).P f)
      (hmono : ∀ p ∈ R.P, ∀ p' ∈ R.P, R.Le p p' → (roPoset S).Le (apply f p) (apply f p'))
      (hinc : ∀ p ∈ R.P, ∀ p' ∈ R.P,
        (roPoset S).Compat (apply f p) (apply f p') → R.Compat p p')
      (hden : ∀ B ∈ (roPoset S).P, ∃ p ∈ R.P, (roPoset S).Le (apply f p) B)
      {C : ZFSet.{u}}, C ∈ (roPoset R).P →
      apply (roIso_of_dense_roMap hf_m hf_f hmono hinc hden).toEmb.fn C =
        roClose S (ZFSet.sep (fun q ↦ ∃ p ∈ C, q ∈ apply f p) S.P) := by
    intro R S f hf_m hf_f hmono hinc hden C hC
    exact apply_eq_of_mem
      (isFunction_of_isFunc (roIso_of_dense_roMap hf_m hf_f hmono hinc hden).toEmb.isFunc)
      (pair_mem_pairSep_iff.mpr ⟨hC, by
        obtain ⟨p₀, hp₀⟩ := ro_nonempty hC
        have hp₀R := (mem_roCarrier.mp hC).2.1 hp₀
        obtain ⟨q₀, hq₀⟩ := ro_nonempty (apply_mem_codomain hf_f hp₀R)
        have hq₀S := (mem_roCarrier.mp (apply_mem_codomain hf_f hp₀R)).2.1 hq₀
        have hsm : ZFSet.sep (fun q ↦ ∃ p ∈ C, q ∈ apply f p) S.P ∈ M.carrier :=
          sep_mem_of_definable
            ((DefinablePred.bex_const hT (hT (roPoset R).P_mem hC)
              ((def_mem_apply_fn hf_m (isFunction_of_isFunc hf_f)).reindex
                fun | 0 => 1 | _ => 0)).of_iff fun _ _ ↦ by
              simp only [envCons_zero, envCons_succ, Function.comp_apply]) S.P_mem
        exact roClose_mem_ro hsm ⟨q₀, hq₀S, ZFSet.mem_sep.mpr ⟨hq₀S, p₀, hp₀, hq₀⟩⟩, rfl⟩)
  have hinv_app_raw : ∀ {R S : ForcingPoset M.carrier} {f : ZFSet.{u}}
      (hf_m : f ∈ M.carrier) (hf_f : ZFSet.IsFunc R.P (roPoset S).P f)
      (hmono : ∀ p ∈ R.P, ∀ p' ∈ R.P, R.Le p p' → (roPoset S).Le (apply f p) (apply f p'))
      (hinc : ∀ p ∈ R.P, ∀ p' ∈ R.P,
        (roPoset S).Compat (apply f p) (apply f p') → R.Compat p p')
      (hden : ∀ B ∈ (roPoset S).P, ∃ p ∈ R.P, (roPoset S).Le (apply f p) B)
      {B : ZFSet.{u}}, B ∈ (roPoset S).P →
      apply (roIso_of_dense_roMap hf_m hf_f hmono hinc hden).invEmb.fn B =
        ZFSet.sep (fun p ↦ (roPoset S).Le (apply f p) B) R.P := by
    intro R S f hf_m hf_f hmono hinc hden B hB
    refine apply_eq_of_mem
      (isFunction_of_isFunc (roIso_of_dense_roMap hf_m hf_f hmono hinc hden).invEmb.isFunc)
      (pair_mem_pairSep_iff.mpr ⟨hB, ?_, rfl⟩)
    obtain ⟨p₀, hp₀, hfp₀⟩ := hden B hB
    have hBm := hT (roPoset S).P_mem hB
    have hm : ZFSet.sep (fun p ↦ (roPoset S).Le (apply f p) B) R.P ∈ M.carrier :=
      sep_mem_of_definable
        ((DefinablePred.ex
          (((def_apply_fn_eq hf_m (isFunction_of_isFunc hf_f)).reindex
            fun | 0 => 0 | _ => 1).and (def_le_right (roPoset S) hBm))).of_iff fun ρ hρ ↦ by
          simp only [envCons_zero, envCons_succ, Function.comp_apply]
          exact ⟨fun ⟨_, _, he, hl⟩ ↦ he ▸ hl,
            fun hl ↦ ⟨apply f (ρ 0), apply_mem hf_m (hρ 0), rfl, hl⟩⟩) R.P_mem
    refine mem_roCarrier.mpr ⟨hm, ZFSet.sep_subset,
      fun he ↦ ZFSet.notMem_empty p₀ (he ▸ ZFSet.mem_sep.mpr ⟨hp₀, hfp₀⟩), fun p hp hden' ↦ ?_⟩
    refine ZFSet.mem_sep.mpr ⟨hp, roPoset_le.mpr ⟨apply_mem_codomain hf_f hp, hB, fun q hq ↦ ?_⟩⟩
    have hqS := (mem_roCarrier.mp (apply_mem_codomain hf_f hp)).2.1 hq
    refine (mem_roCarrier.mp hB).2.2.2 q hqS fun q' hq' hq'q ↦ ?_
    have hq'fp := ro_down (apply_mem_codomain hf_f hp) hq hq'q
    have hC_sub := (roPoset_le.mp ((roCone_le_iff_mem hq' (apply_mem_codomain hf_f hp)).mpr
      hq'fp)).2.2
    obtain ⟨p₁, hp₁, hfp₁⟩ := hden (roCone S q') (roCone_mem_ro hq')
    obtain ⟨p₂, hp₂, hp₂p, hp₂p₁⟩ := hinc p hp p₁ hp₁
      ⟨apply f p₁, apply_mem_codomain hf_f hp₁,
        roPoset_le.mpr ⟨apply_mem_codomain hf_f hp₁, apply_mem_codomain hf_f hp,
          fun _ hz ↦ hC_sub ((roPoset_le.mp hfp₁).2.2 hz)⟩,
        (roPoset S).le_refl _ (apply_mem_codomain hf_f hp₁)⟩
    obtain ⟨p₃, hp₃, w, hw, hwp₂, hwp₃⟩ := hden' p₂ hp₂ hp₂p
    have hfwB := (hmono w hw p₃ (ZFSet.mem_sep.mp hp₃).1 hwp₃).trans (ZFSet.mem_sep.mp hp₃).2
    have hfwC := (hmono w hw p₁ hp₁ (hwp₂.trans hp₂p₁)).trans hfp₁
    obtain ⟨r, hr⟩ := ro_nonempty (apply_mem_codomain hf_f hw)
    obtain ⟨hrS, hdq'⟩ := mem_roCone.mp ((roPoset_le.mp hfwC).2.2 hr)
    obtain ⟨u, hu, hur, huq'⟩ := hdq' r hrS (S.le_refl r hrS)
    exact ⟨r, (roPoset_le.mp hfwB).2.2 hr, u, hu, huq', hur⟩
  have h1 := hto_app_raw hf₁_m hf₁_f hmono₁ hinc₁ hden₁ hA
  have hB1 : apply e₁.invEmb.fn A ∈ (roPoset Q₁).P := e₁.invEmb.apply_mem_P hA
  have h2 := roProjGraph_apply embQ hB1
  have h3 := hinv_app_raw hf₀_m hf₀_f hmono₀ hinc₀ hden₀ (roProjFn_mem_ro embQ hB1)
  have h4 := roProjGraph_apply embP hA
  change apply (roProjGraph embP) A =
    apply e₀.toEmb.fn (apply (roProjGraph embQ) (apply e₁.invEmb.fn A))
  rw [h4, h2]
  change roProjFn embP A =
    apply (roIso_of_dense_roMap hf₀_m hf₀_f hmono₀ hinc₀ hden₀).invEmb.fn
      (roProjFn embQ (apply e₁.invEmb.fn A))
  rw [h3]
  have he1' : apply e₁.invEmb.fn A =
      roClose Q₁ (ZFSet.sep (fun q ↦ ∃ p ∈ A, q ∈ apply f₁ p) Q₁.P) := h1
  rw [he1']
  refine ZFSet.ext fun p ↦ ?_
  rw [mem_roProjFn embP, ZFSet.mem_sep]
  refine and_congr_right fun hp ↦ ?_
  rw [roPoset_le]
  have hfp := apply_mem_codomain hf₀_f hp
  have hR := roProjFn_mem_ro embQ (he1' ▸ hB1)
  simp only [hR, true_and]
  constructor
  · intro hall
    refine ⟨hfp, fun a ha ↦ ?_⟩
    have haQ := (mem_roCarrier.mp hfp).2.1 ha
    refine (mem_roProjFn embQ).mpr ⟨haQ, fun a' ha' ha'a ↦ ?_⟩
    have ha'f := ro_down hfp ha ha'a
    obtain ⟨p', hp', hfp'⟩ := hden₀ (roCone Q₀ a') (roCone_mem_ro ha')
    have hcomp0 : (roPoset Q₀).Compat (apply f₀ p) (apply f₀ p') :=
      ⟨apply f₀ p', apply_mem_codomain hf₀_f hp',
        hfp'.trans ((roCone_le_iff_mem ha' hfp).mpr ha'f),
        (roPoset Q₀).le_refl _ (apply_mem_codomain hf₀_f hp')⟩
    obtain ⟨p'', hp'', hp''p, hp''p'⟩ := hinc₀ p hp p' hp' hcomp0
    obtain ⟨q, hqA, hcomp1⟩ := hall p'' hp'' hp''p
    have hqP₁ := (mem_roCarrier.mp hA).2.1 hqA
    obtain ⟨c, hc, b, hb, w, hw, hwc, hwb⟩ := (hcompat p'' hp'' q hqP₁).mpr hcomp1
    obtain ⟨hcQ, hdc⟩ := mem_roCone.mp
      ((roPoset_le.mp ((hmono₀ p'' hp'' p' hp' hp''p').trans hfp')).2.2 hc)
    have hbm : b ∈ roClose Q₁ (ZFSet.sep (fun r ↦ ∃ s ∈ A, r ∈ apply f₁ s) Q₁.P) :=
      mem_roClose_of_mem ((mem_roCarrier.mp (apply_mem_codomain hf₁_f hqP₁)).2.1 hb)
        (ZFSet.mem_sep.mpr ⟨(mem_roCarrier.mp (apply_mem_codomain hf₁_f hqP₁)).2.1 hb, q, hqA, hb⟩)
    obtain ⟨s, hs, hred⟩ := embQ.reduction w hw
    have hsc : Q₀.Compat s c := by
      by_contra hnc
      obtain ⟨v, hv, hvs, hvw⟩ := hred s hs (Q₀.le_refl s hs)
      exact embQ.incompat s hs c hcQ hnc ⟨v, hv, hvs, hvw.trans hwc⟩
    obtain ⟨c', hc', hc's, hc'c⟩ := hsc
    obtain ⟨t, ht, htc', hta'⟩ := hdc c' hc' hc'c
    obtain ⟨r, hr, hrt, hrw⟩ := hred t ht (htc'.trans hc's)
    exact ⟨b, hbm, r, hr, hrt.trans (embQ.mono t ht a' ha' hta'), hrw.trans hwb⟩
  · intro hsub p' hp' hp'p
    obtain ⟨a, ha⟩ := ro_nonempty (apply_mem_codomain hf₀_f hp')
    have ha' : a ∈ apply f₀ p := (roPoset_le.mp (hmono₀ p' hp' p hp hp'p)).2.2 ha
    have haQ := (mem_roCarrier.mp (apply_mem_codomain hf₀_f hp')).2.1 ha
    obtain ⟨b, hb, w, hw, hwa, hwb⟩ :=
      ((mem_roProjFn embQ).mp (hsub.2 ha')).2 a haQ (Q₀.le_refl a haQ)
    obtain ⟨r, hr_sep, z, hz, hzw, hzr⟩ := (mem_roClose.mp hb).2 w hw hwb
    obtain ⟨_, q, hqA, hrq⟩ := ZFSet.mem_sep.mp hr_sep
    have hqP₁ := (mem_roCarrier.mp hA).2.1 hqA
    exact ⟨q, hqA, (hcompat p' hp' q hqP₁).mp
      ⟨a, ha, z, ro_down (apply_mem_codomain hf₁_f hqP₁) hrq hzr, z, hz,
        hzw.trans hwa, Q₁.le_refl z hz⟩⟩

end RoDenseMap

end TopologyByExample.Forcing.Tools
