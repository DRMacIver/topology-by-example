/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Combinatorics.Pseudointersection
public import TopologyByExample.Forcing.MartinAxiom.Approximation
import TopologyByExample.Forcing.Cardinals.InfiniteSets

/-!
# Pseudointersections from Martin's axiom

The Mathias–Prikry poset of a family of subsets of `ω` is σ-centred. If the family has the strong
finite intersection property, then a filter on the poset which meets enough dense sets gives an
infinite pseudointersection.

* `exists_pseudointersection_of_hasFiltersFor`: the pseudointersection.
* `MartinAxiomAleph1SigmaCentredIn.not_towerNumberEqAleph1In`: Martin's axiom at `ℵ₁` for σ-centred
  posets implies `𝔱 > ℵ₁`.
* `martinAxiomSigmaCentredIn_implies_pseudoIntersectionNumberEqContinuumIn`: Martin's axiom for
  σ-centred posets implies `𝔭 = 𝔠`.

This file was written by Gemini (Google's AI model), Codex (OpenAI's AI model) and Claude
(Anthropic's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel

variable {M : Set ZFSet.{u}} [TransitiveModel M]

/-- The Mathias–Prikry poset `𝕄(ℱ)` for a family `ℱ ∈ M` of subsets of `ω`. Conditions are pairs
`(s, F)` with `s ∈ [ω]^{<ω}` and `F ∈ [ℱ]^{<ω}`, ordered by `(s₁, F₁) ≤ (s₂, F₂)` iff `s₂ ⊆ s₁`,
`F₂ ⊆ F₁`, and every `n ∈ s₁ \ s₂` lies in `⋂ F₂`. -/
def mathiasPrikryPoset (M : Set ZFSet.{u}) [TransitiveModel M] (ℱ : ZFSet.{u}) (hℱM : ℱ ∈ M) :
    ForcingPoset M :=
  finitePromisePoset (finSubsetsIn_mem omega_mem) ((mem_finSubsetsIn omega_mem).mpr
    ⟨empty_mem M, ZFSet.empty_subset _, isFiniteIn_empty⟩) hℱM (E := fun n X ↦ n ∈ X) (by zfdef)

theorem mathiasPrikryPoset_le_iff {ℱ : ZFSet.{u}} (hℱM : ℱ ∈ M) (s₁ F₁ s₂ F₂ : ZFSet.{u}) :
    (mathiasPrikryPoset M ℱ hℱM).Le (ZFSet.pair s₁ F₁) (ZFSet.pair s₂ F₂) ↔
      s₁ ∈ finSubsetsIn M ZFSet.omega ∧ F₁ ∈ finSubsetsIn M ℱ ∧
      s₂ ∈ finSubsetsIn M ZFSet.omega ∧ F₂ ∈ finSubsetsIn M ℱ ∧
      s₂ ⊆ s₁ ∧ F₂ ⊆ F₁ ∧ ∀ n ∈ s₁, n ∉ s₂ → ∀ X ∈ F₂, n ∈ X :=
  finitePromisePoset_le_iff

/-- The Mathias–Prikry poset is `σ`-centred in `M`. -/
theorem mathiasPrikryPoset_isSigmaCentred {ℱ : ZFSet.{u}} (hℱM : ℱ ∈ M) :
    IsSigmaCentredIn M (mathiasPrikryPoset M ℱ hℱM) :=
  finitePromisePoset_isSigmaCentred isCountableIn_finSubsetsIn_omega

/-- If each family of dense sets of the Mathias–Prikry poset of `ℱ` which has the size of `ℱ × ω`
is met by a filter and `ℱ` has the strong finite intersection property, then `ℱ` has an infinite
pseudointersection. -/
theorem exists_pseudointersection_of_hasFiltersFor {ℱ W : ZFSet.{u}} {hℱ : ℱ ∈ M}
    (h : HasFiltersFor M (mathiasPrikryPoset M ℱ hℱ) W) (hW : W ∈ M)
    (hi : HasInjectionIn M (ZFSet.prod ℱ ZFSet.omega) W) (hs : HasSFIPIn M ℱ) :
    ∃ X ∈ powersetIn M ZFSet.omega, IsInfiniteSubOmega X ∧ ∀ A ∈ ℱ, AlmostSubset X A := by
  have hω := omega_mem (M := M)
  obtain ⟨X, hX, hXs, hXi, hXℱ⟩ := exists_promise_union h hW hω hi
    ((ZFSet.eq_empty_or_nonempty ℱ).resolve_left hs.2.1) ⟨_, ZFSet.omega_zero⟩
    (R := fun N s ↦ ∃ n ∈ s, N ∈ n) (by zfdef) fun s hsω F hF N hN ↦ by
      obtain ⟨hsM, hss, hsf⟩ := (mem_finSubsetsIn hω).mp hsω
      obtain ⟨hFM, hFs, hFf⟩ := (mem_finSubsetsIn hℱ).mp hF
      obtain ⟨n, hn, hNn, hnF⟩ : ∃ n ∈ ZFSet.omega, N ∈ n ∧ ∀ X ∈ F, n ∈ X := by
        rcases F.eq_empty_or_nonempty with rfl | ⟨X, hX⟩
        · exact ⟨_, ZFSet.omega_succ hN, ZFSet.mem_insert _ _, fun X h ↦
            (ZFSet.notMem_empty X h).elim⟩
        · exact hs.2.2 F hFM hFs (fun h ↦ ZFSet.notMem_empty X (h ▸ hX)) hFf N hN
      have hnM := trans hω hn
      refine ⟨insert n s, (mem_finSubsetsIn hω).mpr ⟨insert_mem hnM hsM, fun x hx ↦
        (ZFSet.mem_insert_iff.mp hx).elim (· ▸ hn) (hss ·), isFiniteIn_insert hnM hsM hsf⟩,
        fun _ h ↦ ZFSet.mem_insert_of_mem _ h, fun z hz hzs X hX ↦ ?_, n, ZFSet.mem_insert _ _, hNn⟩
      exact (ZFSet.mem_insert_iff.mp hz).elim (· ▸ hnF X hX) fun h ↦ (hzs h).elim
  have hXω : X ⊆ ZFSet.omega := fun x hx ↦
    have ⟨s, hs, hxs, _⟩ := hXs x hx x hx
    ((mem_finSubsetsIn hω).mp hs).2.1 hxs
  refine ⟨X, (mem_powersetIn hω).mpr ⟨hX, hXω⟩, ⟨hXω, fun N hN ↦ ?_⟩, fun A hA ↦ ?_⟩
  · obtain ⟨s, -, hsX, n, hn, hNn⟩ := hXi N hN
    exact ⟨n, hsX hn, hNn⟩
  · obtain ⟨s, hs, hsA⟩ := hXℱ A hA
    obtain ⟨N, hN, hsN⟩ := finSubset_omega_bounded hs
    exact ⟨N, hN, fun n hn hNn ↦ hsA n hn fun h ↦ ZFSet.mem_asymm hNn (hsN n h)⟩

/-- Let `κ` be an infinite cardinal such that filters meet any `κ` dense sets of a σ-centred poset
of size at most `κ`. Then any family of `κ` subsets of `ω` with the strong finite intersection
property has an infinite pseudointersection. -/
theorem exists_pseudointersection_of_sigmaCentred {κ ℱ : ZFSet.{u}} (hκ : κ ∈ M)
    (hκc : IsCardinalIn M κ) (hωκ : ZFSet.omega ⊆ κ) (h : ∀ Q : ForcingPoset M,
      IsSigmaCentredIn M Q → HasInjectionIn M Q.P κ → HasFiltersFor M Q κ)
    (hℱ : ℱ ∈ M) (hi : HasInjectionIn M ℱ κ) (hs : HasSFIPIn M ℱ) :
    ∃ X ∈ powersetIn M ZFSet.omega, IsInfiniteSubOmega X ∧ ∀ A ∈ ℱ, AlmostSubset X A :=
  exists_pseudointersection_of_hasFiltersFor (hℱ := hℱ) (h _ (mathiasPrikryPoset_isSigmaCentred hℱ)
    (hasInjectionIn_finitePromisePoset hκ hκc hωκ isCountableIn_finSubsetsIn_omega hi)) hκ
    (hasInjectionIn_prod_of_bounds hκ hκc hωκ hℱ omega_mem hi
      (hasInjectionIn_of_subset omega_mem hωκ)) hs

/-- Under the same assumption there is no tower of length `κ`. -/
theorem not_isTowerIn_of_sigmaCentred {κ T : ZFSet.{u}} (hκ : κ ∈ M)
    (hκc : IsCardinalIn M κ) (hωκ : ZFSet.omega ⊆ κ) (h : ∀ Q : ForcingPoset M,
      IsSigmaCentredIn M Q → HasInjectionIn M Q.P κ → HasFiltersFor M Q κ)
    (hTM : T ∈ M) : ¬ IsTowerIn M κ T := fun hT ↦
  hT.not_exists_pseudointersection (exists_pseudointersection_of_sigmaCentred hκ hκc hωκ h
    (ran_mem hTM) (hasInjectionIn_ran_of_func hκ hTM hT.2.1)
    (hT.hasSFIPIn ⟨_, hωκ ZFSet.omega_zero⟩))

/-- Martin's axiom at `ℵ₁` for `σ`-centred posets implies `𝔱 > ℵ₁`. -/
theorem MartinAxiomAleph1SigmaCentredIn.not_towerNumberEqAleph1In
    (h : MartinAxiomAleph1SigmaCentredIn M) : ¬ TowerNumberEqAleph1In M := fun ⟨_, hTM, hT⟩ ↦
  not_isTowerIn_of_sigmaCentred aleph1In_mem isCardinalIn_aleph1In omega_subset_aleph1In h hTM hT

/-- Martin's axiom at `ℵ₁` implies `𝔱 > ℵ₁`. -/
theorem martinAxiomAleph1In_implies_not_towerNumberEqAleph1In (hMA : MartinAxiomAleph1In M) :
    ¬ TowerNumberEqAleph1In M :=
  hMA.sigmaCentred.not_towerNumberEqAleph1In

/-- Martin's axiom for `σ`-centred posets implies `𝔭 = 𝔠`. -/
theorem martinAxiomSigmaCentredIn_implies_pseudoIntersectionNumberEqContinuumIn
    (hMA : MartinAxiomSigmaCentredIn M) : PseudoIntersectionNumberEqContinuumIn M := by
  intro κ hκ hκo hκc ℱ hℱ hi hs
  have hω := omega_mem (M := M)
  have hW := prod_mem hℱ hω
  refine exists_pseudointersection_of_hasFiltersFor (hℱ := hℱ) (hMA.hasFiltersFor
    (mathiasPrikryPoset_isSigmaCentred hℱ) hW fun h ↦ ?_) hW (hasInjectionIn_refl hW) hs
  have hP := powersetIn_mem hω
  by_cases hωκ : ZFSet.omega ⊆ κ
  · exact hκc (hasInjectionIn_trans hP hW hκ h (hasInjectionIn_prod_of_infinite hκ
      (hasInjectionIn_of_subset hω hωκ) hℱ hω hi (hasInjectionIn_of_subset hω hωκ)))
  · have hκω : κ ⊆ ZFSet.omega := by
      rcases ZFSet.IsOrdinal.mem_trichotomous hκo isOrdinal_omega with h | rfl | h
      · exact isOrdinal_omega.isTransitive _ h
      · exact fun _ h ↦ h
      · exact (hωκ (hκo.isTransitive _ h)).elim
    exact not_isCountableIn_powersetIn_omega (isCountableIn_of_hasInjectionIn hP hW h
      (isCountableIn_prod hℱ hω (hasInjectionIn_trans hℱ hκ hω hi
        (hasInjectionIn_of_subset hκ hκω)) (hasInjectionIn_refl hω)))

end TopologyByExample.Forcing
