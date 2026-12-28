/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cardinals.Unions

/-!
# Regular cardinals in a model

Regular cardinals of a transitive model. Successor cardinals, in particular `ω₁`, are regular.
Small unions of small sets are small, and small subsets of a regular cardinal are bounded.

This file was written by Gemini (Google's AI model) and Claude (Anthropic's AI model) working under
the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel

variable {M : Set ZFSet.{u}} [TransitiveModel M]

/-- An infinite cardinal `θ` is **regular** inside `M` if every function `f : α → θ` in `M` with
`α ∈ θ` is strictly bounded below `θ`. -/
def IsRegularCardinalIn (M : Set ZFSet.{u}) (θ : ZFSet.{u}) : Prop :=
  IsCardinalIn M θ ∧ ZFSet.omega.{u} ⊆ θ ∧
  ∀ α ∈ θ, ∀ f ∈ M, ZFSet.IsFunc α θ f → ∃ β ∈ θ, ∀ ξ ∈ α, apply f ξ ∈ β

/-- `κ` is a regular uncountable cardinal inside `M`. -/
def IsRegularUncountableIn (M : Set ZFSet.{u}) (κ : ZFSet.{u}) : Prop :=
  IsRegularCardinalIn M κ ∧ ZFSet.omega.{u} ∈ κ

/-- For every infinite cardinal `μ ∈ M`, its cardinal successor `cardSuccIn M μ` is a regular
uncountable cardinal in `M`. -/
theorem isRegularCardinalIn_cardSuccIn {μ : ZFSet.{u}} (hμM : μ ∈ M)
    (hμCard : IsCardinalIn M μ) (hWμ : ZFSet.omega.{u} ⊆ μ) :
    IsRegularCardinalIn M (cardSuccIn M μ) ∧ ZFSet.omega.{u} ∈ cardSuccIn M μ := by
  have hθM := cardSuccIn_mem hμM
  have hθ := isCardinalIn_cardSuccIn hμM
  have hω : ZFSet.omega.{u} ∈ cardSuccIn M μ :=
    (mem_cardSuccIn_iff hμM omega_mem isOrdinal_omega).mpr (hasInjectionIn_of_subset omega_mem hWμ)
  have hl := hθ.1.isTransitive _ hω
  refine ⟨⟨hθ, hl, fun α hα f hf hfn ↦ ?_⟩, hω⟩
  have ho {ξ : ZFSet.{u}} (hξ : ξ ∈ α) := hθ.1.mem (apply_mem_codomain hfn hξ)
  have hd := dom_eq_of_isFunc hfn
  have hU : ZFSet.IsOrdinal (ZFSet.sUnion (ran f)) := isOrdinal_sUnion fun γ hγ ↦ by
    obtain ⟨ξ, h⟩ := mem_ran.mp hγ
    exact hθ.1.mem (ZFSet.pair_mem_prod.mp (hfn.1 h)).2
  refine ⟨_, (isLimitOrdinal_of_isCardinalIn hθM hθ hl).2.2 _
    ((mem_cardSuccIn_iff hμM (sUnion_mem (ran_mem hf)) hU).mpr
      (hasInjectionIn_sUnion_of_indexed_card hμM hμCard hWμ (trans hθM hα)
        (hasInjectionIn_of_mem_cardSuccIn hμM hα) hf (isFunction_of_isFunc hfn) hd
        fun ξ hξ ↦ hasInjectionIn_of_mem_cardSuccIn hμM (apply_mem_codomain hfn hξ))),
    fun ξ hξ ↦ ZFSet.mem_insert_iff.mpr (((ho hξ).subset_iff_eq_or_mem hU).mp fun z hz ↦
      ZFSet.mem_sUnion.mpr ⟨_, mem_ran.mpr ⟨ξ, pair_apply_mem (isFunction_of_isFunc hfn)
        (hd.symm ▸ hξ)⟩, hz⟩)⟩

/-- `ω₁^M` is a regular uncountable cardinal in `M`. -/
theorem isRegularCardinalIn_aleph1In : IsRegularCardinalIn M (aleph1In M) :=
  (isRegularCardinalIn_cardSuccIn TransitiveModel.omega_mem (isCardinalIn_alephNatIn 0)
    (fun _ h => h)).1

/-- In every transitive model `M`, `ω₁^M` is a regular uncountable cardinal. -/
theorem isRegularUncountableIn_aleph1In : IsRegularUncountableIn M (aleph1In M) :=
  ⟨isRegularCardinalIn_aleph1In, omega_mem_aleph1In⟩

/-- The cardinals `ℵ_n` with `n ≥ 1` are regular and uncountable. -/
theorem isRegularCardinalIn_alephNatIn (n : ℕ) :
    IsRegularCardinalIn M (alephNatIn M (n + 1)) ∧ ZFSet.omega ∈ alephNatIn M (n + 1) :=
  isRegularCardinalIn_cardSuccIn (alephNatIn_mem n) (isCardinalIn_alephNatIn n)
    (omega_subset_alephNatIn n)

/-- If `a ∈ M`, `a ⊆ θ` (`θ` regular cardinal in `M`), and `|a|^M < θ`, then `a` is
strictly bounded below `θ`. -/
theorem exists_bound_lt_of_regular {θ a : ZFSet.{u}} (hθM : θ ∈ M) (hθReg : IsRegularCardinalIn M θ)
    (hWθ : ZFSet.omega.{u} ∈ θ) (haM : a ∈ M) (haSub : a ⊆ θ)
    (haLt : ∃ κ ∈ θ, HasInjectionIn M a κ) :
    ∃ β ∈ θ, ∀ x ∈ a, x ∈ β := by
  obtain rfl | ⟨x₀, hx₀⟩ := ZFSet.eq_empty_or_nonempty a
  · exact ⟨_, hWθ, fun _ h ↦ (ZFSet.notMem_empty _ h).elim⟩
  obtain ⟨κ, hκθ, haκ⟩ := haLt
  obtain ⟨f, hfM, hfFunc, hfSurj⟩ := hasSurjectionIn_of_hasInjectionIn haM (trans hθM hκθ) hx₀ haκ
  obtain ⟨β, hβθ, hβ⟩ := hθReg.2.2 κ hκθ f hfM ⟨fun pr hpr ↦ by
    obtain ⟨ξ, hξ, x, hx, rfl⟩ := ZFSet.mem_prod.mp (hfFunc.1 hpr)
    exact ZFSet.pair_mem_prod.mpr ⟨hξ, haSub hx⟩, hfFunc.2⟩
  refine ⟨β, hβθ, fun x hx ↦ ?_⟩
  obtain ⟨ξ, hξκ, hξx⟩ := hfSurj x hx
  exact apply_eq_of_mem (isFunction_of_isFunc hfFunc) hξx ▸ hβ ξ hξκ

/-- For any regular uncountable cardinal `θ ∈ M`, if `a ∈ M` has size `< θ` and every `x ∈ a`
has size `< θ`, then `⋃₀ a` has size `< θ`. -/
theorem hasInjectionIn_sUnion_lt_of_regular {θ a : ZFSet.{u}}
    (hθM : θ ∈ M) (hθReg : IsRegularCardinalIn M θ) (hWθ : ZFSet.omega.{u} ∈ θ)
    (haM : a ∈ M) (haLt : ∃ κ ∈ θ, HasInjectionIn M a κ)
    (hmemLt : ∀ x ∈ a, ∃ κ ∈ θ, HasInjectionIn M x κ) :
    ∃ κ ∈ θ, HasInjectionIn M (ZFSet.sUnion a) κ := by
  have ho := hθReg.1.1
  have hx {x : ZFSet.{u}} (h : x ∈ a) := trans haM h
  -- the cardinals of the members of `a` are bounded
  obtain ⟨F, hF, hFn, hd, hv⟩ := mkFuncIn_mem haM (fun x h ↦ cardIn_mem (hx h)) definable2_cardIn
  obtain ⟨α, hα, haα⟩ := haLt
  have hαM := trans hθM hα
  obtain ⟨β, hβ, hb⟩ := exists_bound_lt_of_regular hθM hθReg hWθ (ran_mem hF) (fun y hy ↦ by
      obtain ⟨x, h⟩ := mem_ran.mp hy
      have hxa : x ∈ a := hd ▸ mem_dom.mpr ⟨y, h⟩
      rw [← apply_eq_of_mem hFn h, hv x hxa]
      exact (cardIn_mem_iff (hx hxa) hθM ho).mpr (hmemLt x hxa))
    ⟨α, hα, hasInjectionIn_trans (ran_mem hF) haM hαM
      (hasInjectionIn_ran_of_func haM hF (hd ▸ hFn.isFunc_dom_ran)) haα⟩
  -- take an infinite cardinal above that bound and above the size of `a`
  have hn := union_mem_of_isOrdinal ho (union_mem_of_isOrdinal ho hWθ hα) hβ
  have hnM := trans hθM hn
  obtain ⟨μ, hμ, hμM, hc, hωμ, hnμ⟩ := exists_infinite_cardinal_mem hθM ho hn fun z hz ↦ by
    simp [hz]
  have hsub {x : ZFSet.{u}} (h : x ⊆ ZFSet.omega ∪ α ∪ β) (hxM : x ∈ M) : HasInjectionIn M x μ :=
    hasInjectionIn_trans hxM hnM hμM (hasInjectionIn_of_subset hxM h) hnμ
  refine ⟨μ, hμ, hasInjectionIn_sUnion_of_card haM hμM hc hωμ
    (hasInjectionIn_trans haM hαM hμM haα (hsub (fun z hz ↦ by simp [hz]) hαM)) fun x h ↦
      hasInjectionIn_trans (hx h) (cardIn_mem (hx h)) hμM (hasInjectionIn_cardIn (hx h))
        (hsub (fun z hz ↦ ZFSet.mem_union.mpr (.inr ((ho.mem hβ).mem_trans hz (hv x h ▸
          hb _ (mem_ran.mpr ⟨x, pair_apply_mem hFn (hd.symm ▸ h)⟩))))) (cardIn_mem (hx h)))⟩


/-- Regularity of `ω₂^M`: every subset `S ⊆ ω₂^M` in `M` of size `≤ ℵ₁^M` is bounded below
`ω₂^M`. -/
theorem exists_bound_of_hasInjectionIn_aleph1_aleph2 {S : ZFSet.{u}} (hSM : S ∈ M)
    (hSSub : S ⊆ aleph2In M) (hSInj : HasInjectionIn M S (aleph1In M)) :
    ∃ β ∈ aleph2In M, S ⊆ β :=
  have h := isRegularCardinalIn_cardSuccIn aleph1In_mem isCardinalIn_aleph1In omega_subset_aleph1In
  exists_bound_lt_of_regular aleph2In_mem h.1 h.2 hSM hSSub ⟨_, aleph1In_mem_aleph2In, hSInj⟩

end TopologyByExample.Forcing
