/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cardinals.Alephs
public import TopologyByExample.Forcing.Forces.Semantic
public import TopologyByExample.Forcing.Preservation.KappaCC

/-!
# The countable chain condition

A forcing poset has the countable chain condition in a model if all its antichains there are
countable; this is the `ω₁`-chain condition. Forcing with such a poset preserves all cardinals, and
so `ω₁`, `ω₂` and the cardinals `ℵ_n` and `ℵ_ω` do not change. Every function of the extension is
covered by a function of the ground model with countable values.

This file was written by Gemini (Google's AI model) and Claude (Anthropic's AI model) working under
the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel

/-- A forcing poset `poset` in `M` has the **countable chain condition (ccc)** if every
antichain `A ∈ M` of `poset` is countable in `M`. -/
def HasCCC (M : Set ZFSet.{u}) [TransitiveModel M] (poset : ForcingPoset M) : Prop :=
  ∀ A ∈ M, poset.IsAntichain A → IsCountableIn M A

/-- The countable chain condition is the `ω₁`-chain condition. -/
theorem HasCCC.hasKappaCC {M : Set ZFSet.{u}} [TransitiveModel M] {poset : ForcingPoset M}
    (h : HasCCC M poset) : HasKappaCC M poset (aleph1In M) :=
  fun A hA ha ↦ ⟨ZFSet.omega, omega_mem_aleph1In, h A hA ha⟩

/-- **CCC Countable Approximation Lemma:** if `poset` has the ccc in `M : CTM`, `G` is
`M`-generic, `a, b ∈ M`, and `f ∈ M[G]` is a function `a → b`, then there exists `F ∈ M`
with `dom F = a` assigning to each `x ∈ a` a set `apply F x ⊆ b` countable in `M` with
`apply f x ∈ apply F x`. -/
theorem ccc_countable_approx (M : CTM.{u}) (poset : ForcingPoset M.carrier)
    (hccc : HasCCC M.carrier poset) {G : Set ZFSet.{u}} (hG : IsGeneric poset G)
    {a b f : ZFSet.{u}} (ha : a ∈ M.carrier) (hb : b ∈ M.carrier)
    (hfMG : f ∈ genericExtension M.carrier poset.P G) (hfFunc : ZFSet.IsFunc a b f) :
    ∃ F ∈ M.carrier, IsFunction F ∧ dom F = a ∧
      (∀ x ∈ a, apply F x ⊆ b ∧ IsCountableIn M.carrier (apply F x)) ∧
      (∀ x ∈ a, apply f x ∈ apply F x) := by
  obtain ⟨F, hF, hFn, hd, hb, hc⟩ := hasKappaCC_approx M poset aleph1In_mem hccc.hasKappaCC hG ha hb
    hfMG hfFunc
  refine ⟨F, hF, hFn, hd, fun x hx ↦ (hb x hx).imp_right fun ⟨δ, hδ, h⟩ ↦ ?_, hc⟩
  have hx := trans (ran_mem hF) ((mem_ran_iff hFn).mpr ⟨x, hd ▸ hx, rfl⟩)
  exact hasInjectionIn_trans hx (trans aleph1In_mem hδ) omega_mem h
    (isCountableIn_of_mem_aleph1In hδ)

/-- **CCC Preserves All Cardinals:** if `poset` has the ccc in `M : CTM` and `G` is `M`-generic,
then every cardinal `κ ∈ M` remains a cardinal in `M[G]`. -/
theorem ccc_preserves_cardinals (M : CTM.{u}) (poset : ForcingPoset M.carrier)
    (hccc : HasCCC M.carrier poset) {G : Set ZFSet.{u}} (hG : IsGeneric poset G)
    {κ : ZFSet.{u}} (hκM : κ ∈ M.carrier) (hκ : IsCardinalIn M.carrier κ) :
    IsCardinalIn (M.extend poset hG).carrier κ := by
  have h1 := isOrdinal_aleph1In (M := M.carrier)
  rcases hκ.1.mem_trichotomous h1 with h | h
  · -- a countable cardinal is a natural number or `ω`
    rcases hκ.1.mem_trichotomous isOrdinal_omega with h' | rfl | h'
    · obtain ⟨n, rfl⟩ := mem_omega_iff.mp h'
      exact isCardinalIn_zfNat n
    · exact isCardinalIn_omega
    · exact (hκ.2 _ h' (isCountableIn_of_mem_aleph1In h)).elim
  · exact hasKappaCC_preserves_cardinals_ge M poset aleph1In_mem isRegularCardinalIn_aleph1In
      omega_mem_aleph1In hccc.hasKappaCC hG hκM hκ
      (h.elim (fun h ↦ h ▸ subset_rfl) (hκ.1.isTransitive _))

/-- A ccc forcing does not change the cardinal successors of the ground model. -/
theorem ccc_cardSuccIn_eq (M : CTM.{u}) (poset : ForcingPoset M.carrier)
    (hccc : HasCCC M.carrier poset) {G : Set ZFSet.{u}} (hG : IsGeneric poset G) {κ : ZFSet.{u}}
    (hκM : κ ∈ M.carrier) (hκCard : IsCardinalIn M.carrier κ) :
    cardSuccIn (M.extend poset hG).carrier κ = cardSuccIn M.carrier κ :=
  cardSuccIn_eq_of_subset (N := (M.extend poset hG).carrier)
    (subset_genericExtension poset hG.one_mem) hκM ((ccc_preserves_cardinals M poset hccc hG
      (cardSuccIn_mem hκM) (isCardinalIn_cardSuccIn hκM)).2 κ
        (mem_cardSuccIn_of_isOrdinal hκM hκCard.1))

/-- CCC forcing preserves every finite aleph `ℵ_n`. -/
theorem ccc_alephNatIn_eq (M : CTM.{u}) (poset : ForcingPoset M.carrier)
    (hccc : HasCCC M.carrier poset) {G : Set ZFSet.{u}} (hG : IsGeneric poset G) (n : ℕ) :
    alephNatIn (M.extend poset hG).carrier n = alephNatIn M.carrier n :=
  alephNatIn_eq_of_subset (N := (M.extend poset hG).carrier)
    (subset_genericExtension poset hG.one_mem) (fun n ↦
    ccc_preserves_cardinals M poset hccc hG (alephNatIn_mem (n + 1))
      (isCardinalIn_alephNatIn (n + 1))) n

/-- CCC forcing preserves `ω₁^M`. -/
theorem ccc_aleph1In_eq (M : CTM.{u}) (poset : ForcingPoset M.carrier)
    (hccc : HasCCC M.carrier poset) {G : Set ZFSet.{u}} (hG : IsGeneric poset G) :
    aleph1In (M.extend poset hG).carrier = aleph1In M.carrier :=
  ccc_alephNatIn_eq M poset hccc hG 1

/-- CCC forcing preserves `ω₂^M`. -/
theorem ccc_aleph2In_eq (M : CTM.{u}) (poset : ForcingPoset M.carrier)
    (hccc : HasCCC M.carrier poset) {G : Set ZFSet.{u}} (hG : IsGeneric poset G) :
    aleph2In (M.extend poset hG).carrier = aleph2In M.carrier :=
  ccc_alephNatIn_eq M poset hccc hG 2

/-- CCC forcing preserves `ℵ_ω`. -/
theorem ccc_alephOmegaIn_eq (M : CTM.{u}) (poset : ForcingPoset M.carrier)
    (hccc : HasCCC M.carrier poset) {G : Set ZFSet.{u}} (hG : IsGeneric poset G) :
    alephOmegaIn (M.extend poset hG).carrier = alephOmegaIn M.carrier :=
  alephOmegaIn_eq_of_alephNatIn (ccc_alephNatIn_eq M poset hccc hG)

/-- In a transitive model, a subset of `ω₁` is unbounded if and only if it is uncountable. -/
theorem unbounded_aleph1_iff_not_isCountableIn {N : Set ZFSet.{u}} [TransitiveModel N]
    {A : ZFSet.{u}} (hA : A ∈ N) (hAs : A ⊆ aleph1In N) :
    (∀ γ ∈ aleph1In N, ∃ ξ ∈ A, γ ∈ ξ) ↔ ¬ IsCountableIn N A := by
  have h1 := isOrdinal_aleph1In (M := N)
  refine ⟨fun h hc ↦ ?_, fun h γ hγ ↦ by_contra fun hno ↦ h ?_⟩
  · obtain ⟨β, hβ, hb⟩ := exists_bound_lt_of_regular aleph1In_mem isRegularCardinalIn_aleph1In
      omega_mem_aleph1In hA hAs ⟨_, omega_mem_aleph1In, hc⟩
    obtain ⟨ξ, hξ, h'⟩ := h β hβ
    exact ZFSet.mem_asymm h' (hb ξ hξ)
  · have hγM := trans aleph1In_mem hγ
    refine isCountableIn_of_subset hA (insert_mem hγM hγM) (fun ξ hξ ↦ ?_)
      (isCountableIn_insert hγM hγM (isCountableIn_of_mem_aleph1In hγ))
    rcases (h1.mem (hAs hξ)).mem_trichotomous (h1.mem hγ) with h | rfl | h
    exacts [ZFSet.mem_insert_of_mem _ h, ZFSet.mem_insert _ _, (hno ⟨ξ, hξ, h⟩).elim]

/-- If `A ⊆ ω₁^M` is unbounded in `ω₁^M` and `HasCCC M P_α`, then
`A` is uncountable in `M[K]`; conversely if `A ∈ M[K]` is uncountable and `A ⊆ ω₁^M`, it is
unbounded in `ω₁^M`. -/
theorem unbounded_aleph1_iff_not_isCountableIn_ext (M : CTM.{u})
    (poset : ForcingPoset M.carrier) (hCCC : HasCCC M.carrier poset)
    {K : Set ZFSet.{u}} (hK : IsGeneric poset K) {A : ZFSet.{u}}
    (hAM : A ∈ (M.extend poset hK).carrier) (hASub : A ⊆ aleph1In M.carrier) :
    (∀ γ ∈ aleph1In M.carrier, ∃ ξ ∈ A, γ ∈ ξ) ↔
      ¬ IsCountableIn (M.extend poset hK).carrier A := by
  have h := ccc_aleph1In_eq M poset hCCC hK
  exact h ▸ unbounded_aleph1_iff_not_isCountableIn hAM (h.symm ▸ hASub)

end TopologyByExample.Forcing
