/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cardinals.Cardinality
public import TopologyByExample.Forcing.Cardinals.Hessenberg

/-!
# Regular cardinals in a model

Regular cardinals of a transitive model. A union of at most `μ` sets of size at most `μ` has size at
most `μ`; therefore successor cardinals, in particular `ω₁`, are regular. Small unions of small sets
are small, and small subsets of a regular cardinal are bounded.

This file was written by Gemini (Google's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

variable {M : Set ZFSet.{u}} [TransitiveModel M]

/-- If `a` injects into an infinite cardinal `μ ∈ M`, `F ∈ M` is a function on `a`, and every
`apply F x` (`x ∈ a`) injects into `μ`, then `⋃₀ (ran F)` injects into `μ` inside `M`. -/
theorem hasInjectionIn_sUnion_of_indexed_card {μ a F : ZFSet.{u}}
    (hμM : μ ∈ M) (hμCard : IsCardinalIn M μ) (hWμ : ZFSet.omega.{u} ⊆ μ)
    (haM : a ∈ M) (haμ : HasInjectionIn M a μ)
    (hFM : F ∈ M) (hFFn : IsFunction F) (hFdom : dom F = a)
    (hmem : ∀ x ∈ a, HasInjectionIn M (apply F x) μ) :
    HasInjectionIn M (ZFSet.sUnion (ran F)) μ := by
  have hTrans := TransitiveModel.trans (M := M)
  have hNe := TransitiveModel.nonempty (M := M)
  let U := ZFSet.sUnion (ran F)
  have hUM : U ∈ M := TransitiveModel.sUnion_mem (ran_mem hFM)
  let P := TransitiveModel.powersetIn M (ZFSet.prod U μ)
  have hPM : P ∈ M := TransitiveModel.powersetIn_mem (TransitiveModel.prod_mem hUM hμM)
  obtain ⟨γ, hγM, hγOrd, e, heM, heFunc, heSurj⟩ := TransitiveModel.choice hPM
  obtain ⟨ea, heaM, heaInj⟩ := haμ
  -- For each `y ∈ U`, map `y` to `(ea(x), g_x(y)) ∈ μ × μ` where:
  -- `x ∈ a` minimizes `ea(x)` among `x ∈ a` with `y ∈ apply F x`, and
  -- `g_x` is the `e`-least injection `apply F x ↪ μ`.
  let h := ZFSet.sep (fun p =>
    ∃ y ∈ U, ∃ u ∈ μ, ∃ v ∈ μ, p = ZFSet.pair y (ZFSet.pair u v) ∧
      ∃ x ∈ a, ∃ s ∈ ran F, ZFSet.pair x s ∈ F ∧ y ∈ s ∧ ZFSet.pair x u ∈ ea ∧
        (∀ x' ∈ a, ∀ s' ∈ ran F, ZFSet.pair x' s' ∈ F → y ∈ s' →
          ∀ u' ∈ u, ZFSet.pair x' u' ∉ ea) ∧
        (∃ ξ ∈ γ, ∃ g ∈ P, ZFSet.pair ξ g ∈ e ∧ IsInjection s μ g ∧ ZFSet.pair y v ∈ g ∧
          ∀ η ∈ ξ, ∀ g' ∈ P, ZFSet.pair η g' ∈ e → ¬ IsInjection s μ g'))
    (ZFSet.prod U (ZFSet.prod μ μ))
  have hhM : h ∈ M := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        -- `0=p, 1=U, 2=μ, 3=a, 4=F, 5=ea, 6=γ, 7=P, 8=e`
        ∃ y ∈ ρ 1, ∃ u ∈ ρ 2, ∃ v ∈ ρ 2, ρ 0 = ZFSet.pair y (ZFSet.pair u v) ∧
          ∃ x ∈ ρ 3, ∃ s ∈ ran (ρ 4), ZFSet.pair x s ∈ ρ 4 ∧ y ∈ s ∧ ZFSet.pair x u ∈ ρ 5 ∧
            (∀ x' ∈ ρ 3, ∀ s' ∈ ran (ρ 4), ZFSet.pair x' s' ∈ ρ 4 → y ∈ s' →
              ∀ u' ∈ u, ZFSet.pair x' u' ∉ ρ 5) ∧
            (∃ ξ ∈ ρ 6, ∃ g ∈ ρ 7, ZFSet.pair ξ g ∈ ρ 8 ∧
              (ZFSet.IsFunc s (ρ 2) g ∧
                ∀ z₁ ∈ s, ∀ z₂ ∈ s, ∀ w ∈ ρ 2,
                  ZFSet.pair z₁ w ∈ g → ZFSet.pair z₂ w ∈ g → z₁ = z₂) ∧
              ZFSet.pair y v ∈ g ∧
              ∀ η ∈ ξ, ∀ g' ∈ ρ 7, ZFSet.pair η g' ∈ ρ 8 →
                ¬ (ZFSet.IsFunc s (ρ 2) g' ∧
                  ∀ z₁ ∈ s, ∀ z₂ ∈ s, ∀ w ∈ ρ 2,
                    ZFSet.pair z₁ w ∈ g' → ZFSet.pair z₂ w ∈ g' → z₁ = z₂))) := by
      have hInj (sIdx μIdx gIdx : ℕ) : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
          ZFSet.IsFunc (ρ sIdx) (ρ μIdx) (ρ gIdx) ∧
          ∀ z₁ ∈ ρ sIdx, ∀ z₂ ∈ ρ sIdx, ∀ w ∈ ρ μIdx,
            ZFSet.pair z₁ w ∈ ρ gIdx → ZFSet.pair z₂ w ∈ ρ gIdx → z₁ = z₂) :=
        (PureDelta0.isFunc sIdx μIdx gIdx).and
          (PureDelta0.ball sIdx (PureDelta0.ball (sIdx + 1) (PureDelta0.ball (μIdx + 2)
            ((PureDelta0.pair_mem 2 0 (gIdx + 3)).imp
              ((PureDelta0.pair_mem 1 0 (gIdx + 3)).imp (PureDelta0.eq 2 1))))))
      -- Indices inside `bex 1 (y)` (+1), `bex 3 (u)` (+2), `bex 4 (v)` (+3):
      -- `0=v, 1=u, 2=y, 3=p, 4=U, 5=μ, 6=a, 7=F, 8=ea, 9=γ, 10=P, 11=e`
      -- Inside `bex 6 (x)` (+4), `bex_ran 8 (s)` (+5):
      -- `0=s, 1=x, 2=v, 3=u, 4=y, 5=p, 6=U, 7=μ, 8=a, 9=F, 10=ea, 11=γ, 12=P, 13=e`
      have hMinU := PureDelta0.ball 8 (PureDelta0.ball_ran 10
        ((PureDelta0.pair_mem 1 0 11).imp
          ((PureDelta0.mem 6 0).imp
            (PureDelta0.ball 5 (PureDelta0.pair_mem 2 0 13).not))))
      -- Inside `bex 11 (ξ)` (+6), `bex 13 (g)` (+7):
      -- `0=g, 1=ξ, 2=s, 3=x, 4=v, 5=u, 6=y, 7=p, 8=U, 9=μ, 10=a, 11=F, 12=ea, 13=γ, 14=P, 15=e`
      have hMinG := PureDelta0.ball 1 (PureDelta0.ball 15
        ((PureDelta0.pair_mem 1 0 17).imp (hInj 4 11 0).not))
      have hExG := PureDelta0.bex 11 (PureDelta0.bex 13
        ((PureDelta0.pair_mem 1 0 15).and
          ((hInj 2 9 0).and ((PureDelta0.pair_mem 6 4 0).and hMinG))))
      have hPairYUV : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
          ρ 3 = ZFSet.pair (ρ 2) (ZFSet.pair (ρ 1) (ρ 0))) :=
        (PureDelta0.bex_pair 3 ((PureDelta0.eq 1 4).and (PureDelta0.isPair 3 2 0))).of_iff fun ρ =>
          ⟨fun ⟨a, b, hEq, h1, h2⟩ => by
            simp only [envCons_zero, envCons_succ] at h1 h2; rw [h1, h2] at hEq; exact hEq,
           fun hEq => ⟨ρ 2, ZFSet.pair (ρ 1) (ρ 0), hEq, rfl, rfl⟩⟩
      exact PureDelta0.bex 1 (PureDelta0.bex 3 (PureDelta0.bex 4
        (hPairYUV.and (PureDelta0.bex 6 (PureDelta0.bex_ran 8
          ((PureDelta0.pair_mem 1 0 9).and
            ((PureDelta0.mem 4 0).and
              ((PureDelta0.pair_mem 1 3 10).and (hMinU.and hExG)))))))))
    have hD1 := hRaw.toDefinable1 (M := M) [U, μ, a, F, ea, γ, P, e] (fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl <;> assumption)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ,
        IsInjection]) (TransitiveModel.prod_mem hUM (TransitiveModel.prod_mem hμM hμM))
  have hhmem : ∀ y u v, ZFSet.pair y (ZFSet.pair u v) ∈ h ↔
      y ∈ U ∧ u ∈ μ ∧ v ∈ μ ∧
      ∃ x ∈ a, ∃ s ∈ ran F, ZFSet.pair x s ∈ F ∧ y ∈ s ∧ ZFSet.pair x u ∈ ea ∧
        (∀ x' ∈ a, ∀ s' ∈ ran F, ZFSet.pair x' s' ∈ F → y ∈ s' →
          ∀ u' ∈ u, ZFSet.pair x' u' ∉ ea) ∧
        (∃ ξ ∈ γ, ∃ g ∈ P, ZFSet.pair ξ g ∈ e ∧ IsInjection s μ g ∧ ZFSet.pair y v ∈ g ∧
          ∀ η ∈ ξ, ∀ g' ∈ P, ZFSet.pair η g' ∈ e → ¬ IsInjection s μ g') := by
    intro y u v
    simp only [h, ZFSet.mem_sep, ZFSet.pair_mem_prod]
    constructor
    · rintro ⟨⟨hyU, huμ, hvμ⟩, y', _, u', _, v', _, hp, rest⟩
      obtain ⟨rfl, hp2⟩ := ZFSet.pair_inj.mp hp
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp2
      exact ⟨hyU, huμ, hvμ, rest⟩
    · rintro ⟨hyU, huμ, hvμ, rest⟩
      exact ⟨⟨hyU, huμ, hvμ⟩, y, hyU, u, huμ, v, hvμ, rfl, rest⟩
  have hInjProd : HasInjectionIn M U (ZFSet.prod μ μ) := by
    refine ⟨h, hhM, ⟨ZFSet.sep_subset, fun y hyU => ?_⟩, fun y₁ _ y₂ _ uv _ h1 h2 => ?_⟩
    · obtain ⟨s₀, hs₀ran, hys₀⟩ := ZFSet.mem_sUnion.mp hyU
      obtain ⟨x₀, hx₀s₀⟩ := mem_ran.mp hs₀ran
      have hx₀a : x₀ ∈ a := hFdom ▸ mem_dom.mpr ⟨s₀, hx₀s₀⟩
      obtain ⟨u₀, hx₀u₀, _⟩ := heaInj.1.2 x₀ hx₀a
      have hu₀μ : u₀ ∈ μ := (ZFSet.pair_mem_prod.mp (heaInj.1.1 hx₀u₀)).2
      let Su : Set Ordinal.{u} :=
        { rk | ∃ u ∈ μ, rk = u.rank ∧ ∃ x ∈ a, ∃ s ∈ ran F,
          ZFSet.pair x s ∈ F ∧ y ∈ s ∧ ZFSet.pair x u ∈ ea }
      obtain ⟨u, huμ, hurk, x, hxa, s, hsran, hxs, hys, hxu⟩ :=
        WellFounded.min_mem (wellFounded_lt (α := Ordinal.{u})) Su
          ⟨u₀.rank, u₀, hu₀μ, rfl, x₀, hx₀a, s₀, hs₀ran, hx₀s₀, hys₀, hx₀u₀⟩
      have hMinU : ∀ x' ∈ a, ∀ s' ∈ ran F, ZFSet.pair x' s' ∈ F → y ∈ s' →
          ∀ u' ∈ u, ZFSet.pair x' u' ∉ ea := fun x' hx' s' hs' hx's' hys' u' hu' hx'u' =>
        WellFounded.not_lt_min (wellFounded_lt (α := Ordinal.{u})) Su
          ⟨u', hμCard.1.isTransitive _ huμ hu', rfl, x', hx', s', hs', hx's', hys', hx'u'⟩
          (hurk ▸ ZFSet.rank_lt_of_mem hu')
      have hsEq : s = apply F x := (apply_eq_of_mem hFFn hxs).symm
      obtain ⟨g₀, hg₀M, hg₀Inj⟩ := hmem x hxa
      rw [← hsEq] at hg₀Inj
      have hg₀P : g₀ ∈ P := (TransitiveModel.mem_powersetIn (TransitiveModel.prod_mem hUM hμM)).mpr
        ⟨hg₀M, fun pr hpr => by
          obtain ⟨z, hzs, w, hwμ, rfl⟩ := ZFSet.mem_prod.mp (hg₀Inj.1.1 hpr)
          exact ZFSet.pair_mem_prod.mpr ⟨ZFSet.mem_sUnion.mpr ⟨s, hsran, hzs⟩, hwμ⟩⟩
      obtain ⟨ξ₀, hξ₀γ, hξ₀g₀⟩ := heSurj g₀ hg₀P
      let Sξ : Set Ordinal.{u} :=
        { rk | ∃ ξ ∈ γ, rk = ξ.rank ∧ ∃ g ∈ P, ZFSet.pair ξ g ∈ e ∧ IsInjection s μ g }
      obtain ⟨ξ, hξγ, hξrk, g, hgP, hξg, hgInj⟩ :=
        WellFounded.min_mem (wellFounded_lt (α := Ordinal.{u})) Sξ
          ⟨ξ₀.rank, ξ₀, hξ₀γ, rfl, g₀, hg₀P, hξ₀g₀, hg₀Inj⟩
      have hMinG : ∀ η ∈ ξ, ∀ g' ∈ P, ZFSet.pair η g' ∈ e → ¬ IsInjection s μ g' :=
        fun η hη g' hg' hηg' hg'Inj =>
          WellFounded.not_lt_min (wellFounded_lt (α := Ordinal.{u})) Sξ
            ⟨η, hγOrd.isTransitive _ hξγ hη, rfl, g', hg', hηg', hg'Inj⟩
            (hξrk ▸ ZFSet.rank_lt_of_mem hη)
      obtain ⟨v, hyv, _⟩ := hgInj.1.2 y hys
      have hvμ : v ∈ μ := (ZFSet.pair_mem_prod.mp (hgInj.1.1 hyv)).2
      refine ⟨ZFSet.pair u v, (hhmem y u v).mpr ⟨hyU, huμ, hvμ, x, hxa, s, hsran, hxs, hys,
        hxu, hMinU, ξ, hξγ, g, hgP, hξg, hgInj, hyv, hMinG⟩, fun uv' huv' => ?_⟩
      obtain ⟨u', hu'μ, v', hv'μ, rfl⟩ := ZFSet.mem_prod.mp (ZFSet.pair_mem_prod.mp
        (ZFSet.sep_subset huv')).2
      obtain ⟨_, _, _, x', hx'a, s', hs'ran, hx's', hys', hx'u', hMinU',
        ξ', hξ'γ, g', hg'P, hξ'g', hg'Inj, hyv', hMinG'⟩ := (hhmem y u' v').mp huv'
      have huEq : u' = u := by
        rcases ZFSet.IsOrdinal.mem_trichotomous (hμCard.1.mem hu'μ) (hμCard.1.mem huμ) with
          hlt | heq | hgt
        · exact (hMinU x' hx'a s' hs'ran hx's' hys' u' hlt hx'u').elim
        · exact heq
        · exact (hMinU' x hxa s hsran hxs hys u hgt hxu).elim
      subst u'
      have hxEq : x' = x := heaInj.2 x' hx'a x hxa u huμ hx'u' hxu
      subst x'
      have hsEq' : s' = s := hFFn.2 x s' s hx's' hxs
      subst s'
      have hξEq : ξ' = ξ := by
        rcases ZFSet.IsOrdinal.mem_trichotomous (hγOrd.mem hξ'γ) (hγOrd.mem hξγ) with
          hlt | heq | hgt
        · exact (hMinG ξ' hlt g' hg'P hξ'g' hg'Inj).elim
        · exact heq
        · exact (hMinG' ξ hgt g hgP hξg hgInj).elim
      subst ξ'
      have hgEq : g' = g := (isFunction_of_isFunc heFunc).2 ξ g' g hξ'g' hξg
      subst g'
      have hvEq : v' = v := (isFunction_of_isFunc hgInj.1).2 y v' v hyv' hyv
      rw [hvEq]
    · obtain ⟨u, huμ, v, hvμ, rfl⟩ := ZFSet.mem_prod.mp (ZFSet.pair_mem_prod.mp
        (ZFSet.sep_subset h1)).2
      obtain ⟨_, _, _, x₁, hx₁a, s₁, _, hx₁s₁, hy₁s₁, hx₁u, _,
        ξ₁, hξ₁γ, g₁, hg₁P, hξ₁g₁, hg₁Inj, hy₁v, hMinG₁⟩ := (hhmem y₁ u v).mp h1
      obtain ⟨_, _, _, x₂, hx₂a, s₂, _, hx₂s₂, hy₂s₂, hx₂u, _,
        ξ₂, hξ₂γ, g₂, hg₂P, hξ₂g₂, hg₂Inj, hy₂v, hMinG₂⟩ := (hhmem y₂ u v).mp h2
      have hxEq : x₁ = x₂ := heaInj.2 x₁ hx₁a x₂ hx₂a u huμ hx₁u hx₂u
      subst hxEq
      have hsEq : s₁ = s₂ := hFFn.2 x₁ s₁ s₂ hx₁s₁ hx₂s₂
      subst hsEq
      have hξEq : ξ₁ = ξ₂ := by
        rcases ZFSet.IsOrdinal.mem_trichotomous (hγOrd.mem hξ₁γ) (hγOrd.mem hξ₂γ) with
          hlt | heq | hgt
        · exact (hMinG₂ ξ₁ hlt g₁ hg₁P hξ₁g₁ hg₁Inj).elim
        · exact heq
        · exact (hMinG₁ ξ₂ hgt g₂ hg₂P hξ₂g₂ hg₂Inj).elim
      subst hξEq
      have hgEq : g₁ = g₂ := (isFunction_of_isFunc heFunc).2 ξ₁ g₁ g₂ hξ₁g₁ hξ₂g₂
      subst hgEq
      exact hg₁Inj.2 y₁ hy₁s₁ y₂ hy₂s₂ v hvμ hy₁v hy₂v
  exact hasInjectionIn_trans hUM (TransitiveModel.prod_mem hμM hμM) hμM hInjProd
    (hasInjectionIn_card_prod_self hμM hμCard hWμ)

/-- An infinite cardinal `θ` is **regular** inside `M` if every function `f : α → θ` in `M` with
`α ∈ θ` is strictly bounded below `θ`. -/
def IsRegularCardinalIn (M : Set ZFSet.{u}) (θ : ZFSet.{u}) : Prop :=
  IsCardinalIn M θ ∧ ZFSet.omega.{u} ⊆ θ ∧
  ∀ α ∈ θ, ∀ f ∈ M, ZFSet.IsFunc α θ f → ∃ β ∈ θ, ∀ ξ ∈ α, apply f ξ ∈ β

/-- For every infinite cardinal `μ ∈ M`, its cardinal successor `cardSuccIn M μ` is a regular
uncountable cardinal in `M`. -/
theorem isRegularCardinalIn_cardSuccIn {μ : ZFSet.{u}} (hμM : μ ∈ M)
    (hμCard : IsCardinalIn M μ) (hWμ : ZFSet.omega.{u} ⊆ μ) :
    IsRegularCardinalIn M (cardSuccIn M μ) ∧ ZFSet.omega.{u} ∈ cardSuccIn M μ := by
  let θ := cardSuccIn M μ
  have hθM : θ ∈ M := cardSuccIn_mem hμM
  have hθCard : IsCardinalIn M θ := isCardinalIn_cardSuccIn hμM
  have hμθ : μ ∈ θ := mem_cardSuccIn_of_isOrdinal hμM hμCard.1
  have hWθMem : ZFSet.omega.{u} ∈ θ := by
    rcases ZFSet.IsOrdinal.mem_trichotomous isOrdinal_omega hμCard.1 with hlt | heq | hgt
    · exact hθCard.1.isTransitive.mem_trans hlt hμθ
    · exact heq ▸ hμθ
    · exact (ZFSet.mem_irrefl _ (hWμ hgt)).elim
  have hWθ : ZFSet.omega.{u} ⊆ θ := hθCard.1.isTransitive _ hWθMem
  have hθLim : IsLimitOrdinal θ := isLimitOrdinal_of_isCardinalIn hθM hθCard hWθ
  refine ⟨⟨hθCard, hWθ, fun α hα f hfM hfFunc => ?_⟩, hWθMem⟩
  have hαM : α ∈ M := TransitiveModel.trans hθM hα
  have hαμ : HasInjectionIn M α μ := hasInjectionIn_of_mem_cardSuccIn hμM hα
  let U := ZFSet.sUnion (ran f)
  have hUM : U ∈ M := TransitiveModel.sUnion_mem (ran_mem hfM)
  have hUOrd : ZFSet.IsOrdinal U := isOrdinal_sUnion fun γ hγ => by
    obtain ⟨ξ, hξγ⟩ := mem_ran.mp hγ
    exact hθCard.1.mem (ZFSet.pair_mem_prod.mp (hfFunc.1 hξγ)).2
  have hUμ : HasInjectionIn M U μ :=
    hasInjectionIn_sUnion_of_indexed_card hμM hμCard hWμ hαM hαμ hfM
      (isFunction_of_isFunc hfFunc) (dom_eq_of_isFunc hfFunc) fun ξ hξ =>
      hasInjectionIn_of_mem_cardSuccIn hμM (apply_mem_codomain hfFunc hξ)
  have hUθ : U ∈ θ := by
    rcases ZFSet.IsOrdinal.mem_trichotomous hUOrd hθCard.1 with hlt | heq | hgt
    · exact hlt
    · exfalso
      apply not_hasInjectionIn_cardSuccIn hμM
      change HasInjectionIn M θ μ
      rw [← heq]; exact hUμ
    · exact (not_hasInjectionIn_cardSuccIn hμM
        (hasInjectionIn_trans hθM hUM hμM
          (hasInjectionIn_of_subset hθM (hUOrd.isTransitive _ hgt)) hUμ)).elim
  refine ⟨insert U U, hθLim.2.2 U hUθ, fun ξ hξ => ?_⟩
  have hγθ : apply f ξ ∈ θ := apply_mem_codomain hfFunc hξ
  have hγSubU : apply f ξ ⊆ U := fun z hz =>
    ZFSet.mem_sUnion.mpr ⟨apply f ξ, mem_ran.mpr
      ⟨ξ, pair_apply_mem (isFunction_of_isFunc hfFunc) ((dom_eq_of_isFunc hfFunc).symm ▸ hξ)⟩, hz⟩
  rcases ZFSet.IsOrdinal.mem_trichotomous (hθCard.1.mem hγθ) hUOrd with hlt | heq | hgt
  · exact ZFSet.mem_insert_of_mem _ hlt
  · exact heq ▸ ZFSet.mem_insert _ _
  · exact (ZFSet.mem_irrefl U (hγSubU hgt)).elim

/-- `ω₁^M` is a regular uncountable cardinal in `M`. -/
theorem isRegularCardinalIn_aleph1In : IsRegularCardinalIn M (aleph1In M) :=
  (isRegularCardinalIn_cardSuccIn TransitiveModel.omega_mem (isCardinalIn_alephNatIn 0)
    (fun _ h => h)).1

/-- For any regular uncountable cardinal `θ ∈ M`, if `a ∈ M` has size `< θ` and every `x ∈ a`
has size `< θ`, then `⋃₀ a` has size `< θ`. -/
theorem hasInjectionIn_sUnion_lt_of_regular {θ a : ZFSet.{u}}
    (hθM : θ ∈ M) (hθReg : IsRegularCardinalIn M θ) (hWθ : ZFSet.omega.{u} ∈ θ)
    (haM : a ∈ M) (haLt : ∃ κ ∈ θ, HasInjectionIn M a κ)
    (hmemLt : ∀ x ∈ a, ∃ κ ∈ θ, HasInjectionIn M x κ) :
    ∃ κ ∈ θ, HasInjectionIn M (ZFSet.sUnion a) κ := by
  have hTrans := TransitiveModel.trans (M := M)
  have hNe := TransitiveModel.nonempty (M := M)
  rcases ZFSet.eq_empty_or_nonempty a with rfl | ⟨x₀, hx₀⟩
  · rw [ZFSet.sUnion_empty]
    exact ⟨ZFSet.omega, hWθ, hasInjectionIn_of_subset (TransitiveModel.empty_mem M)
      (ZFSet.empty_subset _)⟩
  · obtain ⟨α, hαθ, haα⟩ := haLt
    have hαM := hTrans hθM hαθ
    obtain ⟨g, hgM, hgFunc, hgSurj⟩ := hasSurjectionIn_of_hasInjectionIn haM hαM hx₀ haα
    -- Define `f : α → θ` sending `ξ ↦ cardIn M (apply g ξ)`.
    have hCDef := definable2_cardIn (M := M)
    let f := ZFSet.sep (fun p => ∃ ξ ∈ α, ∃ x ∈ a, ZFSet.pair ξ x ∈ g ∧
        ∃ κ ∈ θ, κ = cardIn M x ∧ p = ZFSet.pair ξ κ) (ZFSet.prod α θ)
    have hfM : f ∈ M := by
      have hP : Definable1 M (fun p => ∃ ξ ∈ α, ∃ x ∈ a, ZFSet.pair ξ x ∈ g ∧
          ∃ κ ∈ θ, κ = cardIn M x ∧ p = ZFSet.pair ξ κ) :=
        (DefinablePred.bex_const hTrans hαM
          (DefinablePred.bex_const hTrans haM
            ((Delta0Pred.pair_mem_const hTrans hNe hgM 1 0).toDefinable.and
              (DefinablePred.bex_const hTrans hθM
                ((hCDef.reindex (fun | 0 => 1 | 1 => 0 | n => n)).and
                  (Delta0Pred.isPair hTrans hNe 2 0 3).toDefinable))))).of_iff fun _ _ => by
          simp only [Function.comp_apply, envCons_zero, envCons_succ]
      exact TransitiveModel.sep_mem_of_definable hP (TransitiveModel.prod_mem hαM hθM)
    have hfFunc : ZFSet.IsFunc α θ f := by
      refine ⟨ZFSet.sep_subset, fun ξ hξ => ?_⟩
      obtain ⟨x, hξx, _⟩ := hgFunc.2 ξ hξ
      have hxa : x ∈ a := (ZFSet.pair_mem_prod.mp (hgFunc.1 hξx)).2
      have hκθ : cardIn M x ∈ θ :=
        (cardIn_mem_iff (hTrans haM hxa) hθM hθReg.1.1).mpr (hmemLt x hxa)
      refine ⟨cardIn M x, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hξ, hκθ⟩,
        ξ, hξ, x, hxa, hξx, cardIn M x, hκθ, rfl, rfl⟩, fun κ' hκ' => ?_⟩
      obtain ⟨_, ξ', _, x', _, hξ'x', _, _, rfl, hp⟩ := ZFSet.mem_sep.mp hκ'
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
      rw [(isFunction_of_isFunc hgFunc).2 ξ x' x hξ'x' hξx]
    obtain ⟨β, hβθ, hβBd⟩ := hθReg.2.2 α hαθ f hfM hfFunc
    -- Take `γ = ω ∪ α ∪ β ∈ θ`, then `μ = cardIn M γ ∈ θ` is an infinite cardinal `< θ`!
    have hγOrd : ZFSet.IsOrdinal (ZFSet.omega.{u} ∪ α ∪ β) :=
      isOrdinal_union (isOrdinal_union isOrdinal_omega (hθReg.1.1.mem hαθ)) (hθReg.1.1.mem hβθ)
    have hγθ : ZFSet.omega.{u} ∪ α ∪ β ∈ θ :=
      union_mem_of_isOrdinal hθReg.1.1 (union_mem_of_isOrdinal hθReg.1.1 hWθ hαθ) hβθ
    have hγM : ZFSet.omega.{u} ∪ α ∪ β ∈ M := hTrans hθM hγθ
    let μ := cardIn M (ZFSet.omega.{u} ∪ α ∪ β)
    have hμM : μ ∈ M := cardIn_mem hγM
    have hμCard : IsCardinalIn M μ := isCardinalIn_cardIn hγM
    have hμSubγ : μ ⊆ ZFSet.omega.{u} ∪ α ∪ β :=
      cardIn_le_of_hasInjectionIn hγM hγM hγOrd (hasInjectionIn_refl hγM)
    have hμθ : μ ∈ θ := by
      rcases ZFSet.IsOrdinal.mem_trichotomous hμCard.1 hγOrd with hlt | heq | hgt
      · exact hθReg.1.1.isTransitive.mem_trans hlt hγθ
      · exact heq ▸ hγθ
      · exact (ZFSet.mem_irrefl _ (hμSubγ hgt)).elim
    have hWSubγ : ZFSet.omega.{u} ⊆ ZFSet.omega.{u} ∪ α ∪ β := fun z hz =>
      ZFSet.mem_union.mpr (Or.inl (ZFSet.mem_union.mpr (Or.inl hz)))
    have hWμ : ZFSet.omega.{u} ⊆ μ := by
      rcases ZFSet.IsOrdinal.mem_trichotomous isOrdinal_omega hμCard.1 with hlt | heq | hgt
      · exact hμCard.1.isTransitive _ hlt
      · exact heq ▸ fun _ h => h
      · exfalso
        have hWInjμ : HasInjectionIn M ZFSet.omega.{u} μ :=
          hasInjectionIn_trans TransitiveModel.omega_mem hγM hμM
            (hasInjectionIn_of_subset TransitiveModel.omega_mem hWSubγ) (hasInjectionIn_cardIn hγM)
        exact (isCardinalIn_alephNatIn 0).2 μ hgt hWInjμ
    have hγμ : HasInjectionIn M (ZFSet.omega.{u} ∪ α ∪ β) μ := hasInjectionIn_cardIn hγM
    have hαμ : HasInjectionIn M α μ :=
      hasInjectionIn_trans hαM hγM hμM (hasInjectionIn_of_subset hαM fun z hz =>
        ZFSet.mem_union.mpr (Or.inl (ZFSet.mem_union.mpr (Or.inr hz)))) hγμ
    have hβM : β ∈ M := hTrans hθM hβθ
    have hβμ : HasInjectionIn M β μ :=
      hasInjectionIn_trans hβM hγM hμM (hasInjectionIn_of_subset hβM fun z hz =>
        ZFSet.mem_union.mpr (Or.inr hz)) hγμ
    have hRanG : ran g = a := by
      ext x; rw [mem_ran]
      exact ⟨fun ⟨ξ, hξx⟩ => (ZFSet.pair_mem_prod.mp (hgFunc.1 hξx)).2,
        fun hx => let ⟨ξ, _, hξx⟩ := hgSurj x hx; ⟨ξ, hξx⟩⟩
    refine ⟨μ, hμθ, hRanG ▸ hasInjectionIn_sUnion_of_indexed_card hμM hμCard hWμ hαM hαμ hgM
      (isFunction_of_isFunc hgFunc) (dom_eq_of_isFunc hgFunc) fun ξ hξ => ?_⟩
    have hxa : apply g ξ ∈ a := apply_mem_codomain hgFunc hξ
    have hxM : apply g ξ ∈ M := hTrans haM hxa
    have hfx : apply f ξ = cardIn M (apply g ξ) := by
      have hξx : ZFSet.pair ξ (apply g ξ) ∈ g :=
        pair_apply_mem (isFunction_of_isFunc hgFunc) ((dom_eq_of_isFunc hgFunc).symm ▸ hξ)
      have hκθ : cardIn M (apply g ξ) ∈ θ :=
        (cardIn_mem_iff hxM hθM hθReg.1.1).mpr (hmemLt _ hxa)
      exact apply_eq_of_mem (isFunction_of_isFunc hfFunc)
        (ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hξ, hκθ⟩, ξ, hξ, apply g ξ, hxa, hξx,
          cardIn M (apply g ξ), hκθ, rfl, rfl⟩)
    have hCβ : cardIn M (apply g ξ) ∈ β := hfx ▸ hβBd ξ hξ
    exact hasInjectionIn_trans hxM (cardIn_mem hxM) hμM (hasInjectionIn_cardIn hxM)
      (hasInjectionIn_trans (cardIn_mem hxM) hβM hμM
        (hasInjectionIn_of_subset (cardIn_mem hxM) ((hθReg.1.1.mem hβθ).isTransitive _ hCβ)) hβμ)

/-- Helper: if `a ∈ M`, `a ⊆ θ` (`θ` regular cardinal in `M`), and `|a|^M < θ`, then `a` is
strictly bounded below `θ`. -/
theorem exists_bound_lt_of_regular {M : Set ZFSet.{u}} [TransitiveModel M]
    {θ a : ZFSet.{u}} (hθM : θ ∈ M) (hθReg : IsRegularCardinalIn M θ)
    (hWθ : ZFSet.omega.{u} ∈ θ) (haM : a ∈ M) (haSub : a ⊆ θ)
    (haLt : ∃ κ ∈ θ, HasInjectionIn M a κ) :
    ∃ β ∈ θ, ∀ x ∈ a, x ∈ β := by
  rcases ZFSet.eq_empty_or_nonempty a with rfl | ⟨x₀, hx₀⟩
  · exact ⟨∅, hθReg.1.1.isTransitive _ hWθ ZFSet.omega_zero,
      fun _ h => (ZFSet.notMem_empty _ h).elim⟩
  · obtain ⟨κ, hκθ, haκ⟩ := haLt
    have hκM := TransitiveModel.trans hθM hκθ
    obtain ⟨f, hfM, hfFunc, hfSurj⟩ := hasSurjectionIn_of_hasInjectionIn haM hκM hx₀ haκ
    have hfTheta : ZFSet.IsFunc κ θ f :=
      ⟨fun pr hpr => by
        obtain ⟨ξ, hξ, x, hx, rfl⟩ := ZFSet.mem_prod.mp (hfFunc.1 hpr)
        exact ZFSet.pair_mem_prod.mpr ⟨hξ, haSub hx⟩, hfFunc.2⟩
    obtain ⟨β, hβθ, hβBd⟩ := hθReg.2.2 κ hκθ f hfM hfTheta
    refine ⟨β, hβθ, fun x hx => ?_⟩
    obtain ⟨ξ, hξκ, hξx⟩ := hfSurj x hx
    have hxEq : x = apply f ξ := (apply_eq_of_mem (isFunction_of_isFunc hfFunc) hξx).symm
    exact hxEq ▸ hβBd ξ hξκ

end TopologyByExample.Forcing
