/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cardinals.AlephOne
public import TopologyByExample.Forcing.MartinAxiom.Centred
import TopologyByExample.Forcing.Definability.Choice

/-!
# Martin's axiom inside a model

Martin's axiom for `ℵ₁` dense sets, for posets with the countable chain condition and for σ-centred
posets, and Martin's axiom for σ-centred posets and fewer than `𝔠` dense sets, stated in a
transitive model.

* `HasFiltersFor M Q W`: any family in `M` of dense sets of `Q` which injects into `W` is met by a
  filter in `M`.
* `HasFiltersFor.exists_filter`: the same for a family of dense sets given by a definable relation.
* `MartinAxiomAleph1In.sigmaCentred`: the axiom for posets with the countable chain condition
  implies the axiom for σ-centred posets.

This file was written by Gemini (Google's AI model) and Claude (Anthropic's AI model) working under
the direction of David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel

/-- Martin's Axiom at `ℵ₁` inside `M`: for every ccc forcing poset `poset` in `M` with
`|poset.P| ≤ ℵ₁^M` and every family `𝒟 ∈ M` of `≤ ℵ₁^M`-many dense subsets of `poset`, there
exists a filter `H ∈ M` on `poset` meeting every `D ∈ 𝒟`. -/
def MartinAxiomAleph1In (M : Set ZFSet.{u}) [TransitiveModel M] : Prop :=
  ∀ (poset : ForcingPoset M), HasCCC M poset → HasInjectionIn M poset.P (aleph1In M) →
    ∀ 𝒟 ∈ M, HasInjectionIn M 𝒟 (aleph1In M) → (∀ D ∈ 𝒟, poset.IsDense D) →
      ∃ H ∈ M, H ⊆ poset.P ∧ poset.one ∈ H ∧
        (∀ p ∈ H, ∀ q ∈ poset.P, poset.Le p q → q ∈ H) ∧
        (∀ p ∈ H, ∀ q ∈ H, ∃ r ∈ H, poset.Le r p ∧ poset.Le r q) ∧
        (∀ D ∈ 𝒟, ∃ p ∈ H, p ∈ D)

/-- Martin's Axiom at `ℵ₁` for `σ`-centred forcing posets of size `≤ ℵ₁` inside `M`. -/
def MartinAxiomAleph1SigmaCentredIn (M : Set ZFSet.{u}) [TransitiveModel M] : Prop :=
  ∀ (poset : ForcingPoset M), IsSigmaCentredIn M poset →
    HasInjectionIn M poset.P (aleph1In M) →
    ∀ 𝒟 ∈ M, HasInjectionIn M 𝒟 (aleph1In M) → (∀ D ∈ 𝒟, poset.IsDense D) →
      ∃ H ∈ M, H ⊆ poset.P ∧ poset.one ∈ H ∧
        (∀ p ∈ H, ∀ q ∈ poset.P, poset.Le p q → q ∈ H) ∧
        (∀ p ∈ H, ∀ q ∈ H, ∃ r ∈ H, poset.Le r p ∧ poset.Le r q) ∧
        (∀ D ∈ 𝒟, ∃ p ∈ H, p ∈ D)

/-- Martin's Axiom for `σ`-centred forcing posets (`MA(σ-centred)`) inside `M`: for every
`σ`-centred forcing poset `poset` in `M` and every family `𝒟 ∈ M` of `< 𝔠`-many dense sets,
there exists a filter `H ∈ M` on `poset` meeting every `D ∈ 𝒟`. -/
def MartinAxiomSigmaCentredIn (M : Set ZFSet.{u}) [TransitiveModel M] : Prop :=
  ∀ (poset : ForcingPoset M), IsSigmaCentredIn M poset →
    ∀ 𝒟 ∈ M, ¬ HasInjectionIn M (TransitiveModel.powersetIn M ZFSet.omega) 𝒟 →
      (∀ D ∈ 𝒟, poset.IsDense D) →
      ∃ H ∈ M, H ⊆ poset.P ∧ poset.one ∈ H ∧
        (∀ p ∈ H, ∀ q ∈ poset.P, poset.Le p q → q ∈ H) ∧
        (∀ p ∈ H, ∀ q ∈ H, ∃ r ∈ H, poset.Le r p ∧ poset.Le r q) ∧
        (∀ D ∈ 𝒟, ∃ p ∈ H, p ∈ D)

/-- Every family in `M` of dense sets of `Q` which injects into `W` is met by a filter in `M`. -/
def HasFiltersFor (M : Set ZFSet.{u}) [TransitiveModel M] (Q : ForcingPoset M) (W : ZFSet.{u}) :
    Prop :=
  ∀ 𝒟 ∈ M, HasInjectionIn M 𝒟 W → (∀ D ∈ 𝒟, Q.IsDense D) →
    ∃ H ∈ M, H ⊆ Q.P ∧ Q.one ∈ H ∧ (∀ p ∈ H, ∀ q ∈ Q.P, Q.Le p q → q ∈ H) ∧
      (∀ p ∈ H, ∀ q ∈ H, ∃ r ∈ H, Q.Le r p ∧ Q.Le r q) ∧ ∀ D ∈ 𝒟, ∃ p ∈ H, p ∈ D

variable {M : Set ZFSet.{u}} [TransitiveModel M] {Q : ForcingPoset M} {W : ZFSet.{u}}

/-- A directed set of conditions is contained in a filter. -/
theorem ForcingPoset.exists_filter_of_directed {A : ZFSet.{u}} (hA : A ∈ M) (hAP : A ⊆ Q.P)
    (hdir : ∀ p ∈ A, ∀ q ∈ A, ∃ r ∈ A, Q.Le r p ∧ Q.Le r q) :
    ∃ H ∈ M, H ⊆ Q.P ∧ Q.one ∈ H ∧ (∀ p ∈ H, ∀ q ∈ Q.P, Q.Le p q → q ∈ H) ∧
      (∀ p ∈ H, ∀ q ∈ H, ∃ r ∈ H, Q.Le r p ∧ Q.Le r q) ∧ A ⊆ H := by
  have hle := definable_le Q
  have h1 := Q.one_mem
  have hr := Q.le_refl _ Q.one_mem_P
  have hm {q : ZFSet.{u}} : q ∈ ZFSet.sep (fun q ↦ Q.Le Q.one q ∨ ∃ p ∈ A, Q.Le p q) Q.P ↔
      Q.Le Q.one q ∨ ∃ p ∈ A, Q.Le p q := ZFSet.mem_sep.trans (and_iff_right_of_imp fun h ↦
    h.elim (·.mem_right) fun ⟨_, _, h⟩ ↦ h.mem_right)
  refine ⟨_, sep_mem_of_definable (by zfdef [hle]) Q.P_mem, ZFSet.sep_subset, hm.mpr (.inl hr),
    fun p hp q _ hpq ↦ hm.mpr ((hm.mp hp).imp (Q.le_trans · hpq) fun ⟨r, hr, h⟩ ↦
      ⟨r, hr, h.trans hpq⟩),
    fun p hp q hq ↦ ?_, fun p hp ↦ hm.mpr (.inr ⟨p, hp, Q.le_refl p (hAP hp)⟩)⟩
  have htop {r x : ZFSet.{u}} (hr : r ∈ Q.P) (h : Q.Le Q.one x) : Q.Le r x :=
    Q.le_trans (Q.le_one r hr) h
  rcases hm.mp hp with h1 | ⟨a, ha, hap⟩ <;> rcases hm.mp hq with h2 | ⟨b, hb, hbq⟩
  · exact ⟨_, hm.mpr (.inl hr), h1, h2⟩
  · exact ⟨b, hm.mpr (.inr ⟨b, hb, Q.le_refl b (hAP hb)⟩), htop (hAP hb) h1, hbq⟩
  · exact ⟨a, hm.mpr (.inr ⟨a, ha, Q.le_refl a (hAP ha)⟩), hap, htop (hAP ha) h2⟩
  · obtain ⟨r, hr, h1, h2⟩ := hdir a ha b hb
    exact ⟨r, hm.mpr (.inr ⟨r, hr, Q.le_refl r (hAP hr)⟩), h1.trans hap, h2.trans hbq⟩

/-- A directed set which meets each member of a family is contained in such a filter. -/
theorem ForcingPoset.exists_filter_of_meets {A 𝒟 : ZFSet.{u}} (hA : A ∈ M) (hAP : A ⊆ Q.P)
    (hdir : ∀ p ∈ A, ∀ q ∈ A, ∃ r ∈ A, Q.Le r p ∧ Q.Le r q) (h : ∀ D ∈ 𝒟, ∃ p ∈ A, p ∈ D) :
    ∃ H ∈ M, H ⊆ Q.P ∧ Q.one ∈ H ∧ (∀ p ∈ H, ∀ q ∈ Q.P, Q.Le p q → q ∈ H) ∧
      (∀ p ∈ H, ∀ q ∈ H, ∃ r ∈ H, Q.Le r p ∧ Q.Le r q) ∧ ∀ D ∈ 𝒟, ∃ p ∈ H, p ∈ D :=
  have ⟨H, hH, h1, h2, h3, h4, hAH⟩ := Q.exists_filter_of_directed hA hAP hdir
  ⟨H, hH, h1, h2, h3, h4, fun D hD ↦ (h D hD).imp fun _ hp ↦ ⟨hAH hp.1, hp.2⟩⟩

/-- Martin's axiom at `ℵ₁` implies its version for `σ`-centred posets. -/
theorem MartinAxiomAleph1In.sigmaCentred (h : MartinAxiomAleph1In M) :
    MartinAxiomAleph1SigmaCentredIn M :=
  fun Q hQ ↦ h Q (isSigmaCentredIn_implies_hasCCC Q hQ)

/-- The axiom for `σ`-centred posets and fewer than `𝔠` dense sets gives filters for families of
any size below `𝔠`. -/
theorem MartinAxiomSigmaCentredIn.hasFiltersFor (h : MartinAxiomSigmaCentredIn M)
    (hQ : IsSigmaCentredIn M Q) (hW : W ∈ M)
    (hc : ¬ HasInjectionIn M (powersetIn M ZFSet.omega) W) : HasFiltersFor M Q W :=
  fun 𝒟 h𝒟 hi ↦ h Q hQ 𝒟 h𝒟 fun h' ↦
    hc (hasInjectionIn_trans (powersetIn_mem omega_mem) h𝒟 hW h' hi)

/-- Let `R` be a definable relation such that for each `i ∈ I` the conditions `q` with `R i q` are
dense. If `I` injects into `W`, then a filter contains such a condition for each `i ∈ I`. -/
theorem HasFiltersFor.exists_filter (h : HasFiltersFor M Q W) (hW : W ∈ M) {I : ZFSet.{u}}
    (hI : I ∈ M) (hi : HasInjectionIn M I W) {R : ZFSet.{u} → ZFSet.{u} → Prop}
    (hR : Definable2 M R) (hd : ∀ i ∈ I, ∀ p ∈ Q.P, ∃ q, Q.Le q p ∧ R i q) :
    ∃ H ∈ M, H ⊆ Q.P ∧ Q.one ∈ H ∧ (∀ p ∈ H, ∀ q ∈ Q.P, Q.Le p q → q ∈ H) ∧
      (∀ p ∈ H, ∀ q ∈ H, ∃ r ∈ H, Q.Le r p ∧ Q.Le r q) ∧ ∀ i ∈ I, ∃ p ∈ H, R i p := by
  have hP := Q.P_mem
  obtain ⟨F, hF, hFf, hFR⟩ := exists_selector_of_definable hI (powersetIn_mem hP)
    (P := fun i X ↦ X ⊆ Q.P ∧ ∀ p ∈ Q.P, p ∈ X ↔ R i p) (by zfdef [hR]) fun i hi ↦
      have hi := trans hI hi
      ⟨ZFSet.sep (R i) Q.P, (mem_powersetIn hP).mpr ⟨sep_mem_of_definable (by zfdef [hR]) hP,
        ZFSet.sep_subset⟩, ZFSet.sep_subset, fun p hp ↦ ZFSet.mem_sep.trans (and_iff_right hp)⟩
  obtain ⟨H, hH, hHP, h1, hu, hdir, hm⟩ := h (ran F) (ran_mem hF) (hasInjectionIn_trans
      (ran_mem hF) hI hW (hasInjectionIn_ran_of_func hI hF hFf) hi) fun D hD ↦ by
    obtain ⟨i, hiD⟩ := mem_ran.mp hD
    have hi := (ZFSet.pair_mem_prod.mp (hFf.1 hiD)).1
    obtain ⟨hs, hiff⟩ := apply_eq_of_mem (isFunction_of_isFunc hFf) hiD ▸ hFR i hi
    refine fun p hp ↦ ?_
    obtain ⟨q, hq, hiq⟩ := hd i hi p hp
    exact ⟨q, (hiff q hq.mem_left).mpr hiq, hq⟩
  refine ⟨H, hH, hHP, h1, hu, hdir, fun i hi ↦ ?_⟩
  obtain ⟨p, hp, hpF⟩ := hm (apply F i) (mem_ran.mpr ⟨i, pair_apply_mem
    (isFunction_of_isFunc hFf) ((dom_eq_of_isFunc hFf).symm ▸ hi)⟩)
  exact ⟨p, hp, ((hFR i hi).2 p (hHP hp)).mp hpF⟩

end TopologyByExample.Forcing
