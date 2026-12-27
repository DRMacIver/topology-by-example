/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cardinals.Regular
public import TopologyByExample.Forcing.Extension.Decisions
import TopologyByExample.Forcing.Definability.Choice
import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# The `κ`-chain condition

A poset has the `κ`-chain condition in a model if each of its antichains there is smaller than `κ`.
The countable chain condition is the case `κ = ω₁`.

* `exists_antichain_hasInjectionIn`: if the members of `X` are related to conditions, and members of
  `X` which are related to compatible conditions are equal, then `X` injects into an antichain.
* `hasKappaCC_approx`: every function from `a` to `b` in the extension is covered by a function of
  the ground model whose values are subsets of `b` smaller than `κ`.
* `hasKappaCC_preserves_cardinals_ge`: if `κ` is regular and uncountable, then the cardinals from
  `κ` on remain cardinals in the extension.
* `hasKappaCC_cardSuccIn_eq`: successor cardinals from `κ` on do not change.

This file was written by Gemini (Google's AI model) and Claude (Anthropic's AI model) working under
the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel

/-- A forcing poset `poset` in `M` has the `κ`-chain condition (`κ`-cc) if every antichain `A ∈ M`
of `poset` has size `< κ` inside `M` (`∃ μ ∈ κ, HasInjectionIn M A μ`). -/
def HasKappaCC (M : Set ZFSet.{u}) [TransitiveModel M] (poset : ForcingPoset M)
    (κ : ZFSet.{u}) : Prop :=
  ∀ A ∈ M, poset.IsAntichain A → ∃ μ ∈ κ, HasInjectionIn M A μ

/-- For `κ = ℵ₂^M`, `HasKappaCC M poset (aleph2In M)` is equivalent to every antichain `A ∈ M`
having size `≤ ℵ₁^M` (`HasInjectionIn M A (aleph1In M)`). -/
theorem hasKappaCC_aleph2In_iff {M : Set ZFSet.{u}} [TransitiveModel M]
    (poset : ForcingPoset M) :
    HasKappaCC M poset (aleph2In M) ↔
      ∀ A ∈ M, poset.IsAntichain A → HasInjectionIn M A (aleph1In M) := by
  constructor
  · intro hcc A hAM hAnti
    obtain ⟨μ, hμ2, hAμ⟩ := hcc A hAM hAnti
    exact hasInjectionIn_trans hAM (TransitiveModel.trans aleph2In_mem hμ2) aleph1In_mem hAμ
      (hasInjectionIn_of_mem_cardSuccIn aleph1In_mem hμ2)
  · intro hcc A hAM hAnti
    exact ⟨aleph1In M, aleph1In_mem_aleph2In, hcc A hAM hAnti⟩

/-- Let each member of `X` be related to some condition, and let members of `X` related to
compatible conditions be equal. Then `X` injects into an antichain. -/
theorem exists_antichain_hasInjectionIn {M : Set ZFSet.{u}} [TransitiveModel M]
    (poset : ForcingPoset M) {X : ZFSet.{u}} (hX : X ∈ M) {R : ZFSet.{u} → ZFSet.{u} → Prop}
    (hR : Definable2 M R) (h : ∀ x ∈ X, ∃ p ∈ poset.P, R x p)
    (hu : ∀ x ∈ X, ∀ y ∈ X, ∀ p ∈ poset.P, ∀ q ∈ poset.P, R x p → R y q →
      poset.Compat p q → x = y) : ∃ A ∈ M, poset.IsAntichain A ∧ HasInjectionIn M X A := by
  obtain ⟨g, hg, hgn, hgR⟩ := exists_selector_of_definable hX poset.P_mem hR h
  have hgf := isFunction_of_isFunc hgn
  have hd := dom_eq_of_isFunc hgn
  have hP {x : ZFSet.{u}} (hx : x ∈ X) := apply_mem_codomain hgn hx
  have he {x y : ZFSet.{u}} (hx : x ∈ X) (hy : y ∈ X) (hc : poset.Compat (apply g x) (apply g y)) :
      x = y := hu x hx y hy _ (hP hx) _ (hP hy) (hgR x hx) (hgR y hy) hc
  refine ⟨ran g, ran_mem hg, ⟨fun p hp ↦ ?_, fun p hp q hq hpq hc ↦ ?_⟩, g, hg,
    isInjection_of_apply_inj (hd ▸ hgf.isFunc_dom_ran) fun x hx y hy h ↦
      he hx hy (h ▸ .refl (hP hx))⟩
  · obtain ⟨x, hx, rfl⟩ := (mem_ran_iff hgf).mp hp
    exact hP (hd ▸ hx)
  · obtain ⟨x, hx, rfl⟩ := (mem_ran_iff hgf).mp hp
    obtain ⟨y, hy, rfl⟩ := (mem_ran_iff hgf).mp hq
    exact hpq (congrArg _ (he (hd ▸ hx) (hd ▸ hy) hc))

/-- **`κ`-cc Approximation Lemma**: every function `f : a → b` in `M[G]` (for `a, b ∈ M`) is
covered by a function `F ∈ M` assigning to each `x ∈ a` a subset `apply F x ⊆ b` of size `< κ` in
`M` containing `apply f x`. -/
theorem hasKappaCC_approx (M : CTM.{u}) (poset : ForcingPoset M.carrier)
    {κ : ZFSet.{u}} (hκM : κ ∈ M.carrier) (hKcc : HasKappaCC M.carrier poset κ)
    {G : Set ZFSet.{u}} (hG : IsGeneric poset G)
    {a b f : ZFSet.{u}} (ha : a ∈ M.carrier) (hb : b ∈ M.carrier)
    (hfMG : f ∈ genericExtension M.carrier poset.P G) (hfFunc : ZFSet.IsFunc a b f) :
    ∃ F ∈ M.carrier, IsFunction F ∧ dom F = a ∧
      (∀ x ∈ a, apply F x ⊆ b ∧ ∃ δ ∈ κ, HasInjectionIn M.carrier (apply F x) δ) ∧
      (∀ x ∈ a, apply f x ∈ apply F x) := by
  have hab := prod_mem ha hb
  obtain ⟨E, hE, hmono, hfE⟩ := exists_decisions M poset hG hfMG hab
  -- `D p x y` says that `p` decides the value at `x` to be `y`
  let D (p x y : ZFSet.{u}) := ZFSet.pair p (ZFSet.pair x y) ∈ E ∧
    ∀ q ∈ poset.P, poset.Le q p → ∀ y' ∈ b, ZFSet.pair q (ZFSet.pair x y') ∈ E → y' = y
  have hle := definable_le poset
  have hP := poset.P_mem
  obtain ⟨F, hF, hFn, hFe⟩ := exists_selector_of_definable (B := powersetIn M.carrier b)
    (P := fun x s ↦ ∀ y ∈ b, y ∈ s ↔ ∃ p ∈ poset.P, D p x y) ha (powersetIn_mem hb)
    (by zfdef [hle]) fun x hx ↦ by
      have hxM := trans ha hx
      refine ⟨ZFSet.sep (fun y ↦ ∃ p ∈ poset.P, D p x y) b, (mem_powersetIn hb).mpr
        ⟨sep_mem_of_definable (by zfdef [hle]) hb, ZFSet.sep_subset⟩, fun y hy ↦ ?_⟩
      rw [ZFSet.mem_sep, and_iff_right hy]
  have hFb {x : ZFSet.{u}} (hx : x ∈ a) := (mem_powersetIn hb).mp (apply_mem_codomain hFn hx)
  refine ⟨F, hF, isFunction_of_isFunc hFn, dom_eq_of_isFunc hFn, fun x hx ↦ ⟨(hFb hx).2, ?_⟩,
    fun x hx ↦ ?_⟩
  · have hxM := trans ha hx
    obtain ⟨A, hA, hAa, hi⟩ := exists_antichain_hasInjectionIn poset (hFb hx).1
      (R := fun y p ↦ D p x y) (by zfdef [hle])
      (fun y hy ↦ (hFe x hx y ((hFb hx).2 hy)).mp hy) fun y hy y' hy' p _ q _ h h' ⟨r, hr, hp, hq⟩ ↦
        h'.2 r hr hq y ((hFb hx).2 hy) (hmono p r _ hp h.1)
    obtain ⟨μ, hμ, h⟩ := hKcc A hA hAa
    exact ⟨μ, hμ, hasInjectionIn_trans (hFb hx).1 hA (trans hκM hμ) hi h⟩
  · -- densely many conditions decide the value or force a value other than `f x`
    have hxM := trans ha hx
    have hy := apply_mem_codomain hfFunc hx
    have hyM := trans hb hy
    have hfx := pair_apply_mem (isFunction_of_isFunc hfFunc) (dom_eq_of_isFunc hfFunc ▸ hx)
    obtain ⟨r, hr, hrD, -⟩ := hG.meets_definable_denseBelow hG.one_mem
      (Q := fun r ↦ (∀ q ∈ poset.P, poset.Le q r → ∀ y' ∈ b, ZFSet.pair q (ZFSet.pair x y') ∈ E →
        y' = apply f x) ∨ ∃ y' ∈ b, y' ≠ apply f x ∧ ZFSet.pair r (ZFSet.pair x y') ∈ E)
      (by generalize apply f x = y at hyM; zfdef [hle]) fun q hq _ ↦ by
        by_cases h : ∃ r ∈ poset.P, poset.Le r q ∧ ∃ y' ∈ b, y' ≠ apply f x ∧
          ZFSet.pair r (ZFSet.pair x y') ∈ E
        · obtain ⟨r, hr, hrq, h⟩ := h
          exact ⟨r, hr, hrq, .inr h⟩
        · exact ⟨q, hq, .refl hq, .inl fun r hr hrq y' hy' h' ↦ by_contra fun hne ↦
            h ⟨r, hr, hrq, y', hy', hne, h'⟩⟩
    have hrD := hrD.resolve_right fun ⟨y', hy', hne, h⟩ ↦ hne
      ((isFunction_of_isFunc hfFunc).2 _ _ _
        ((hfE _ (ZFSet.pair_mem_prod.mpr ⟨hx, hy'⟩)).mpr ⟨r, hr, h⟩) hfx)
    obtain ⟨p, hp, hpE⟩ := (hfE _ (ZFSet.pair_mem_prod.mpr ⟨hx, hy⟩)).mp hfx
    obtain ⟨q, hq, hqr, hqp⟩ := hG.directed hr hp
    exact (hFe x hx _ hy).mpr ⟨q, hG.subset hq, hmono p q _ hqp hpE, fun q' hq' hle ↦
      hrD q' hq' (hle.trans hqr)⟩

/-- **`κ`-cc Preserves All Cardinals `≥ κ`**: if `κ` is regular uncountable in `M` and `poset` has
the `κ`-cc in `M`, then every cardinal `θ ≥ κ` of `M` remains a cardinal in `M[G]`. -/
theorem hasKappaCC_preserves_cardinals_ge (M : CTM.{u}) (poset : ForcingPoset M.carrier)
    {κ θ : ZFSet.{u}} (hκM : κ ∈ M.carrier) (hκReg : IsRegularCardinalIn M.carrier κ)
    (hWκ : ZFSet.omega.{u} ∈ κ) (hKcc : HasKappaCC M.carrier poset κ)
    {G : Set ZFSet.{u}} (hG : IsGeneric poset G)
    (hθM : θ ∈ M.carrier) (hθCard : IsCardinalIn M.carrier θ) (hκθ : κ ⊆ θ) :
    IsCardinalIn (M.extend poset hG).carrier θ := by
  have hMN : M.carrier ⊆ (M.extend poset hG).carrier := subset_genericExtension poset hG.one_mem
  have hκo := hκReg.1.1
  refine ⟨hθCard.1, fun α hα hinj ↦ ?_⟩
  have hαM := trans hθM hα
  have hαo := hθCard.1.mem hα
  obtain ⟨g, hg, hgn, hgs⟩ := hasSurjectionIn_of_hasInjectionIn (hMN hθM) (hMN hαM) hα hinj
  obtain ⟨F, hF, hFn, hFd, hFb, hFg⟩ := hasKappaCC_approx M poset hκM hKcc hG hαM hθM hg hgn
  -- the values of `F` cover `θ`
  have hU := sUnion_mem (ran_mem hF)
  have hθU : θ ⊆ ZFSet.sUnion (ran F) := fun β hβ ↦ by
    obtain ⟨ξ, hξ, h⟩ := hgs β hβ
    exact ZFSet.mem_sUnion.mpr ⟨_, (mem_ran_iff hFn).mpr ⟨ξ, hFd ▸ hξ, rfl⟩,
      apply_eq_of_mem (isFunction_of_isFunc hgn) h ▸ hFg ξ hξ⟩
  have hθi := hasInjectionIn_of_subset hθM hθU
  rcases hαo.mem_trichotomous hκo with h | h
  · -- a union of fewer than `κ` sets smaller than `κ` is smaller than `κ`
    obtain ⟨μ, hμ, hi⟩ := hasInjectionIn_sUnion_lt_of_regular hκM hκReg hWκ (ran_mem hF)
      ⟨α, h, hFd ▸ hasInjectionIn_ran_dom hF hFn⟩ fun x hx ↦ by
        obtain ⟨ξ, hξ, rfl⟩ := (mem_ran_iff hFn).mp hx
        exact (hFb ξ (hFd ▸ hξ)).2
    exact hθCard.2 μ (hκθ hμ) (hasInjectionIn_trans hθM hU (trans hκM hμ) hθi hi)
  · have hκα : κ ⊆ α := h.elim (fun h ↦ h ▸ subset_rfl) (hαo.isTransitive _)
    have hω := hasInjectionIn_of_subset (M := M.carrier) omega_mem
      ((hκo.isTransitive _ hWκ).trans hκα)
    refine hθCard.2 α hα (hasInjectionIn_trans hθM hU hαM hθi (hasInjectionIn_trans hU
      (prod_mem (ran_mem hF) hαM) hαM (hasInjectionIn_sUnion_prod (ran_mem hF) hαM fun x hx ↦ ?_)
      (hasInjectionIn_prod_of_infinite hαM hω (ran_mem hF) hαM
        (hFd ▸ hasInjectionIn_ran_dom hF hFn) (hasInjectionIn_refl hαM))))
    obtain ⟨ξ, hξ, rfl⟩ := (mem_ran_iff hFn).mp hx
    obtain ⟨hs, δ, hδ, hi⟩ := hFb ξ (hFd ▸ hξ)
    have hδM := trans hκM hδ
    exact hasInjectionIn_trans (trans (ran_mem hF) hx) hδM hαM hi
      (hasInjectionIn_of_subset hδM (hαo.isTransitive _ (hκα hδ)))

/-- If `poset` has the `κ`-chain condition for a regular uncountable cardinal `κ`, then the
cardinal successor of `θ` is the same in the extension, provided that it is at least `κ`. -/
theorem hasKappaCC_cardSuccIn_eq (M : CTM.{u}) (poset : ForcingPoset M.carrier)
    {κ θ : ZFSet.{u}} (hκM : κ ∈ M.carrier) (hκReg : IsRegularCardinalIn M.carrier κ)
    (hWκ : ZFSet.omega.{u} ∈ κ) (hKcc : HasKappaCC M.carrier poset κ)
    {G : Set ZFSet.{u}} (hG : IsGeneric poset G) (hθM : θ ∈ M.carrier) (hθ : ZFSet.IsOrdinal θ)
    (hκθ : κ ⊆ cardSuccIn M.carrier θ) :
    cardSuccIn (M.extend poset hG).carrier θ = cardSuccIn M.carrier θ :=
  cardSuccIn_eq_of_subset (N := (M.extend poset hG).carrier)
    (subset_genericExtension poset hG.one_mem) hθM
    ((hasKappaCC_preserves_cardinals_ge M poset hκM hκReg hWκ hKcc hG (cardSuccIn_mem hθM)
      (isCardinalIn_cardSuccIn hθM) hκθ).2 θ (mem_cardSuccIn_of_isOrdinal hθM hθ))

/-- A poset of size at most `μ` has the `μ⁺`-chain condition. -/
theorem hasKappaCC_of_size {M : Set ZFSet.{u}} [TransitiveModel M] (poset : ForcingPoset M)
    {μ : ZFSet.{u}} (hμM : μ ∈ M) (hμ : ZFSet.IsOrdinal μ) (hPμ : HasInjectionIn M poset.P μ) :
    HasKappaCC M poset (cardSuccIn M μ) := fun _ hA ha ↦
  ⟨μ, mem_cardSuccIn_of_isOrdinal hμM hμ, hasInjectionIn_trans hA poset.P_mem hμM
    (hasInjectionIn_of_subset hA ha.1) hPμ⟩

/-- Any forcing poset `poset` in `M` with `|poset.P| ≤ μ` (for an infinite cardinal `μ` in `M`)
preserves every cardinal `lam > μ` of `M`. -/
theorem small_poset_preserves_cardinals_gt (M : CTM.{u}) (poset : ForcingPoset M.carrier)
    {μ : ZFSet.{u}} (hμM : μ ∈ M.carrier) (hμCard : IsCardinalIn M.carrier μ)
    (hWμ : ZFSet.omega.{u} ⊆ μ) (hPμ : HasInjectionIn M.carrier poset.P μ)
    {G : Set ZFSet.{u}} (hG : IsGeneric poset G)
    {lam : ZFSet.{u}} (hlamM : lam ∈ M.carrier) (hlamCard : IsCardinalIn M.carrier lam)
    (hμlt : μ ∈ lam) :
    IsCardinalIn (M.extend poset hG).carrier lam := by
  obtain ⟨hreg, hω⟩ := isRegularCardinalIn_cardSuccIn hμM hμCard hWμ
  refine hasKappaCC_preserves_cardinals_ge M poset (cardSuccIn_mem hμM) hreg hω
    (hasKappaCC_of_size poset hμM hμCard.1 hPμ) hG hlamM hlamCard ?_
  rcases hreg.1.1.mem_trichotomous hlamCard.1 with h | rfl | h
  exacts [hlamCard.1.isTransitive _ h, subset_rfl,
    (hlamCard.2 μ hμlt (hasInjectionIn_of_mem_cardSuccIn hμM h)).elim]

end TopologyByExample.Forcing
