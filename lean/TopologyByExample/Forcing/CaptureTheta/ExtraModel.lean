/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CaptureTheta.WideLimit

/-!
# Factorization of forcing projections and product lifting

We prove the two-step factorization theorem for any forcing projection
`HasProjection P Q g` (in particular `Θ_{i, n} → P_i` in
`notes/forcing/eight-models/extensions.md`):

1. `projImage P g H`: the upward closure `{ p ∈ P.P | ∃ q ∈ H, P.Le (apply g q) p }`
   of the image of a `Q`-generic filter `H`.
2. `projImage_generic`: `projImage P g H` is `P`-generic over `M`.
3. `HasProjection.lift_model`: lifts `HasProjection P Q g` along any
   transitive extension `M.carrier ⊆ W.carrier`.
4. `prodLeftGraph`, `hasProjection_prod_left`: pairing `HasProjection P Q g`
   with any forcing poset `R` gives a forcing projection
   `b3ProdPoset Q R → b3ProdPoset P R`.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureTheta

open TransitiveModel CaptureVertices CaptureStart CaptureWide

variable {M N : CTM.{u}} {H : Set ZFSet.{u}}
  {P Q R : ForcingPoset M.carrier} {g : ZFSet.{u}} {p q r : ZFSet.{u}}

/-- The upward closure of the image of a `Q`-filter under `g : Q.P → P.P`. -/
def projImage (P : ForcingPoset M.carrier) (g : ZFSet.{u}) (H : Set ZFSet.{u}) :
    Set ZFSet.{u} :=
  { p ∈ P.P | ∃ q ∈ H, P.Le (apply g q) p }

/-- Every `Q`-generic filter projects along `HasProjection P Q g` to a `P`-generic
filter over `M`. -/
theorem projImage_generic (hπ : HasProjection P Q g) (hH : IsGeneric Q H) :
    IsGeneric P (projImage P g H) := by
  have hfilt : IsFilter P (projImage P g H) := by
    refine ⟨fun _ h ↦ h.1,
      ⟨P.one_mem_P, Q.one, hH.one_mem, hπ.map_one.symm ▸ P.le_refl P.one P.one_mem_P⟩,
      ?_, ?_⟩
    · intro a b ha hbp hab
      obtain ⟨_, q, hqH, hqa⟩ := ha
      exact ⟨hbp, q, hqH, hqa.trans hab⟩
    · intro a b ha hb
      obtain ⟨_, q₁, hq₁, hq₁a⟩ := ha
      obtain ⟨_, q₂, hq₂, hq₂b⟩ := hb
      obtain ⟨q, hqH, hqq₁, hqq₂⟩ := hH.directed hq₁ hq₂
      have hqQ := hH.subset hqH
      refine ⟨apply g q, ⟨apply_mem_codomain hπ.func hqQ, q, hqH,
        P.le_refl _ (apply_mem_codomain hπ.func hqQ)⟩, ?_, ?_⟩
      · exact (hπ.mono q hqQ q₁ (hH.subset hq₁) hqq₁).trans hq₁a
      · exact (hπ.mono q hqQ q₂ (hH.subset hq₂) hqq₂).trans hq₂b
  refine ⟨hfilt, fun D hDM hDD ↦ ?_⟩
  let D' := ZFSet.sep (fun q ↦ ∃ p ∈ D, P.Le (apply g q) p) Q.P
  have hgm := hπ.mem
  have hD'M : D' ∈ M.carrier := sep_mem_of_definable
    (by zfdef [CapturePatterns.le_def P, def_app, app_mem]) Q.P_mem
  have hD'_dense : Q.IsDense D' := by
    intro q hqQ
    obtain ⟨p, hpD, hpq⟩ := hDD (apply g q) (apply_mem_codomain hπ.func hqQ)
    obtain ⟨q', hq'Q, hq'q, hq'p⟩ := hπ.lift q hqQ p hpq.mem_left hpq
    exact ⟨q', ZFSet.mem_sep.mpr ⟨hq'Q, p, hpD, hq'p⟩, hq'q⟩
  obtain ⟨q, hqH, hqD'⟩ := hH.meets_dense D' hD'M hD'_dense
  obtain ⟨-, p, hpD, hqp⟩ := ZFSet.mem_sep.mp hqD'
  exact ⟨p, ⟨hqp.mem_right, q, hqH, hqp⟩, hpD⟩

/-- Every element of `H` projects into `projImage P g H`. -/
theorem apply_mem_projImage (hπ : HasProjection P Q g) (hH : IsGeneric Q H)
    {q : ZFSet.{u}} (hq : q ∈ H) : apply g q ∈ projImage P g H :=
  ⟨apply_mem_codomain hπ.func (hH.subset hq), q, hq,
    P.le_refl _ (apply_mem_codomain hπ.func (hH.subset hq))⟩

/-- `H` is contained in `quotientCarrier P Q g (projImage P g H)`. -/
theorem subset_quotientCarrier_projImage (hπ : HasProjection P Q g) (hH : IsGeneric Q H) :
    H ⊆ quotientCarrier P Q g (projImage P g H) :=
  fun _ hq ↦ (mem_quotientCarrier (hπ := hπ) (projImage_generic hπ hH)).mpr
    ⟨hH.subset hq, apply_mem_projImage hπ hH hq⟩

/-- Lifting a forcing projection to any larger transitive model `N ⊇ M`. -/
theorem HasProjection.lift_model (hπ : HasProjection P Q g) (hsub : M.carrier ⊆ N.carrier) :
    HasProjection (P.lift hsub) (Q.lift hsub) g :=
  ⟨hsub hπ.mem, hπ.func, hπ.map_one, hπ.mono, hπ.onto, hπ.lift⟩

/-- Lifting a forcing projection along a `ClosedOver` extension preserves `HasCCC`. -/
theorem HasProjection.closed_ccc (hπ : HasProjection P Q g) (hclosed : ClosedOver M N)
    (hQ : HasCCC M.carrier Q) :
    HasCCC N.carrier (P.lift hclosed.fixed.sub) :=
  hasCCC_of_projection (hπ.lift_model hclosed.fixed.sub) (hclosed.ccc hQ)

/-- Helper unfolding the ordering of `b3ProdPoset`. -/
private theorem b3_le_iff {A B : ForcingPoset M.carrier} {p₁ q₁ p₂ q₂ : ZFSet.{u}} :
    (b3ProdPoset A B).Le (ZFSet.pair p₁ q₁) (ZFSet.pair p₂ q₂) ↔
      p₁ ∈ A.P ∧ q₁ ∈ B.P ∧ p₂ ∈ A.P ∧ q₂ ∈ B.P ∧
        A.Le p₁ p₂ ∧ B.Le q₁ q₂ := by
  change ZFSet.pair (ZFSet.pair p₁ q₁) (ZFSet.pair p₂ q₂) ∈ (b3ProdPoset A B).le ↔ _
  rw [b3ProdPoset, ZFSet.mem_sep]
  constructor
  · rintro ⟨-, a₁, ha₁, b₁, hb₁, a₂, ha₂, b₂, hb₂, heq, h1, h2⟩
    obtain ⟨he₁, he₂⟩ := ZFSet.pair_inj.mp heq
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he₁
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he₂
    exact ⟨ha₁, hb₁, ha₂, hb₂, h1, h2⟩
  · rintro ⟨h1, h2, h3, h4, hl1, hl2⟩
    exact ⟨ZFSet.pair_mem_prod.mpr
      ⟨ZFSet.pair_mem_prod.mpr ⟨h1, h2⟩, ZFSet.pair_mem_prod.mpr ⟨h3, h4⟩⟩,
      p₁, h1, q₁, h2, p₂, h3, q₂, h4, rfl, hl1, hl2⟩

/-- Graph of the left-factor projection `b3ProdPoset Q R → b3ProdPoset P R`. -/
def prodLeftGraph (P Q R : ForcingPoset M.carrier) (g : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.pairSep (fun x y ↦ ∃ q ∈ Q.P, ∃ r ∈ R.P,
    x = ZFSet.pair q r ∧ y = ZFSet.pair (apply g q) r)
    (b3ProdPoset Q R).P (b3ProdPoset P R).P

/-- Pairing a forcing projection `Q → P` with a second poset `R` yields a
forcing projection `b3ProdPoset Q R → b3ProdPoset P R`. -/
theorem hasProjection_prod_left (hπ : HasProjection P Q g) (R : ForcingPoset M.carrier) :
    HasProjection (b3ProdPoset P R) (b3ProdPoset Q R) (prodLeftGraph P Q R g) := by
  have hQm := Q.P_mem
  have hRm := R.P_mem
  have hgm := hπ.mem
  have hmem : prodLeftGraph P Q R g ∈ M.carrier :=
    pairSep_mem (by zfdef [def_app, app_mem]) (b3ProdPoset Q R).P_mem (b3ProdPoset P R).P_mem
  have hfunc : ZFSet.IsFunc (b3ProdPoset Q R).P (b3ProdPoset P R).P (prodLeftGraph P Q R g) := by
    refine ⟨Filling.pairSep_subset, fun x hx ↦ ?_⟩
    obtain ⟨q, hq, r, hr, rfl⟩ := ZFSet.mem_prod.mp hx
    have hval := ZFSet.pair_mem_prod.mpr ⟨apply_mem_codomain hπ.func hq, hr⟩
    refine ⟨ZFSet.pair (apply g q) r,
      Filling.pair_mem_pairSep.mpr ⟨hx, hval, q, hq, r, hr, rfl, rfl⟩, fun y hy ↦ ?_⟩
    obtain ⟨-, -, q', -, r', -, heq, hy'⟩ := Filling.pair_mem_pairSep.mp hy
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp heq
    exact hy'
  have happ {q r : ZFSet.{u}} (hq : q ∈ Q.P) (hr : r ∈ R.P) :
      apply (prodLeftGraph P Q R g) (ZFSet.pair q r) = ZFSet.pair (apply g q) r :=
    apply_eq_of_mem (isFunction_of_isFunc hfunc)
      (Filling.pair_mem_pairSep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hq, hr⟩,
        ZFSet.pair_mem_prod.mpr ⟨apply_mem_codomain hπ.func hq, hr⟩,
        q, hq, r, hr, rfl, rfl⟩)
  refine ⟨hmem, hfunc, ?_, ?_, ?_, ?_⟩
  · change apply (prodLeftGraph P Q R g) (ZFSet.pair Q.one R.one) = ZFSet.pair P.one R.one
    rw [happ Q.one_mem_P R.one_mem_P, hπ.map_one]
  · intro x hx y hy hle
    obtain ⟨q₁, hq₁, r₁, hr₁, rfl⟩ := ZFSet.mem_prod.mp hx
    obtain ⟨q₂, hq₂, r₂, hr₂, rfl⟩ := ZFSet.mem_prod.mp hy
    rw [happ hq₁ hr₁, happ hq₂ hr₂]
    obtain ⟨-, -, -, -, hl1, hl2⟩ := b3_le_iff.mp hle
    exact b3_le_iff.mpr ⟨apply_mem_codomain hπ.func hq₁, hr₁,
      apply_mem_codomain hπ.func hq₂, hr₂, hπ.mono q₁ hq₁ q₂ hq₂ hl1, hl2⟩
  · intro z hz
    obtain ⟨p, hp, r, hr, rfl⟩ := ZFSet.mem_prod.mp hz
    obtain ⟨q, hq, hqp⟩ := hπ.onto p hp
    exact ⟨ZFSet.pair q r, ZFSet.pair_mem_prod.mpr ⟨hq, hr⟩, by rw [happ hq hr, hqp]⟩
  · intro x hx z hz hle
    obtain ⟨q, hq, r, hr, rfl⟩ := ZFSet.mem_prod.mp hx
    obtain ⟨p, hp, r', hr', rfl⟩ := ZFSet.mem_prod.mp hz
    rw [happ hq hr] at hle
    obtain ⟨-, -, -, -, hlp, hlr⟩ := b3_le_iff.mp hle
    obtain ⟨q', hq', hq'q, hq'p⟩ := hπ.lift q hq p hp hlp
    refine ⟨ZFSet.pair q' r', ZFSet.pair_mem_prod.mpr ⟨hq', hr'⟩,
      b3_le_iff.mpr ⟨hq', hr', hq, hr, hq'q, hlr⟩, ?_⟩
    rw [happ hq' hr']
    exact b3_le_iff.mpr ⟨apply_mem_codomain hπ.func hq', hr', hp, hr', hq'p, R.le_refl r' hr'⟩

end TopologyByExample.Forcing.CaptureTheta
