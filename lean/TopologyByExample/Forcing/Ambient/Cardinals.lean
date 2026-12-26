/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import Mathlib.SetTheory.Cardinal.Continuum
public import TopologyByExample.Forcing.Cardinals.Alephs

/-!
# Cardinals of the universe as cardinals of a model

The class of all sets is a transitive model. The file computes its internal notions: injections
between sets are inequalities of cardinals, countable means countable, and the cardinals `ℵ_n` and
`ℵ_ω` of the model are the von Neumann ordinals of Mathlib's alephs.

This file was written by Claude (Anthropic's AI model) working under the direction of Lucas Wiman
(lucaswiman).
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

open scoped Cardinal Ordinal

/-! ### Power sets, injections and countability -/

/-- The power set computed in the universe is the power set. -/
theorem powersetIn_univ (x : ZFSet.{u}) :
    TransitiveModel.powersetIn (Set.univ : Set ZFSet.{u}) x = ZFSet.powerset x := by
  ext y
  rw [TransitiveModel.mem_powersetIn (Set.mem_univ x), ZFSet.mem_powerset]
  exact ⟨fun h => h.2, fun h => ⟨Set.mem_univ y, h⟩⟩

theorem mem_powersetIn_univ {x y : ZFSet.{u}} :
    y ∈ TransitiveModel.powersetIn (Set.univ : Set ZFSet.{u}) x ↔ y ⊆ x := by
  rw [powersetIn_univ, ZFSet.mem_powerset]

/-- An injection coded by a `ZFSet` gives an inequality of cardinals. -/
theorem card_le_of_isInjection {a b f : ZFSet.{u}} (hf : IsInjection a b f) :
    ZFSet.card a ≤ ZFSet.card b := by
  classical
  have hfun := hf.1.2
  let g : a → b := fun x =>
    ⟨Classical.choose (hfun x.val x.property).exists,
      (ZFSet.pair_mem_prod.mp (hf.1.1 (Classical.choose_spec (hfun x.val x.property).exists))).2⟩
  have hg : Function.Injective g := by
    intro x₁ x₂ h
    have h₁ := Classical.choose_spec (hfun x₁.val x₁.property).exists
    have h₂ := Classical.choose_spec (hfun x₂.val x₂.property).exists
    have hv : Classical.choose (hfun x₁.val x₁.property).exists =
        Classical.choose (hfun x₂.val x₂.property).exists := congrArg Subtype.val h
    rw [hv] at h₁
    exact Subtype.ext
      (hf.2 _ x₁.property _ x₂.property _ (ZFSet.pair_mem_prod.mp (hf.1.1 h₂)).2 h₁ h₂)
  have := Cardinal.mk_le_of_injective hg
  rwa [ZFSet.cardinalMk_coe_sort, ZFSet.cardinalMk_coe_sort, Cardinal.lift_le] at this

/-- An inequality of cardinals gives an injection coded by a `ZFSet`. -/
theorem isInjection_of_card_le {a b : ZFSet.{u}} (h : ZFSet.card a ≤ ZFSet.card b) :
    ∃ f, IsInjection a b f := by
  classical
  have h' : #a ≤ #b := by
    rw [ZFSet.cardinalMk_coe_sort, ZFSet.cardinalMk_coe_sort, Cardinal.lift_le]; exact h
  obtain ⟨e⟩ := h'
  refine ⟨ZFSet.range (fun x : a => ZFSet.pair x.val (e x).val), ⟨⟨?_, ?_⟩, ?_⟩⟩
  · intro p hp
    obtain ⟨x, rfl⟩ := ZFSet.mem_range.mp hp
    exact ZFSet.pair_mem_prod.mpr ⟨x.property, (e x).property⟩
  · intro z hz
    refine ⟨(e ⟨z, hz⟩).val, ZFSet.mem_range.mpr ⟨⟨z, hz⟩, rfl⟩, ?_⟩
    intro w hw
    obtain ⟨x, hx⟩ := ZFSet.mem_range.mp hw
    obtain ⟨h1, h2⟩ := ZFSet.pair_inj.mp hx
    subst h1; rw [← h2]
  · intro x₁ _ x₂ _ y _ h₁ h₂
    obtain ⟨z₁, hz₁⟩ := ZFSet.mem_range.mp h₁
    obtain ⟨z₂, hz₂⟩ := ZFSet.mem_range.mp h₂
    obtain ⟨e₁, f₁⟩ := ZFSet.pair_inj.mp hz₁
    obtain ⟨e₂, f₂⟩ := ZFSet.pair_inj.mp hz₂
    have : z₁ = z₂ := e.injective (Subtype.ext (f₁.trans f₂.symm))
    rw [← e₁, ← e₂, this]

/-- In the universe, `a` injects into `b` iff `card a ≤ card b`. -/
theorem hasInjectionIn_univ_iff {a b : ZFSet.{u}} :
    HasInjectionIn (Set.univ : Set ZFSet.{u}) a b ↔ ZFSet.card a ≤ ZFSet.card b :=
  ⟨fun ⟨_, _, hf⟩ => card_le_of_isInjection hf,
    fun h => let ⟨f, hf⟩ := isInjection_of_card_le h; ⟨f, Set.mem_univ f, hf⟩⟩

/-- The von Neumann `ω` is the `ZFSet` of the ordinal `ω`. -/
theorem omega0_toZFSet' : (ω : Ordinal.{u}).toZFSet = ZFSet.omega.{u} := omega0_toZFSet_eq_omega

theorem card_omega : ZFSet.card ZFSet.omega.{u} = ℵ₀ := by
  rw [← omega0_toZFSet', Ordinal.card_toZFSet, Ordinal.card_omega0]

/-- In the universe, `a` is countable iff `card a ≤ ℵ₀`. -/
theorem isCountableIn_univ_iff {a : ZFSet.{u}} :
    IsCountableIn (Set.univ : Set ZFSet.{u}) a ↔ ZFSet.card a ≤ ℵ₀ := by
  rw [IsCountableIn, hasInjectionIn_univ_iff, card_omega]

/-- `card 𝒫(ω) = 𝔠`. -/
theorem card_powerset_omega :
    ZFSet.card (ZFSet.powerset ZFSet.omega.{u}) = Cardinal.continuum.{u} := by
  rw [ZFSet.card_powerset, card_omega, Cardinal.two_power_aleph0]

/-! ### Alephs -/

/-- The cardinal successor computed in the universe is the initial ordinal of `succ (card a)`. -/
theorem cardSuccIn_univ (a : ZFSet.{u}) :
    cardSuccIn (Set.univ : Set ZFSet.{u}) a = (Order.succ (ZFSet.card a)).ord.toZFSet := by
  symm
  refine eq_cardSuccIn_of_char (Set.mem_univ a) (ZFSet.isOrdinal_toZFSet _) ?_ ?_
  · rw [hasInjectionIn_univ_iff, Ordinal.card_toZFSet, Cardinal.card_ord, not_le]
    exact Order.lt_succ _
  · intro α hα
    obtain ⟨o, ho, rfl⟩ := Ordinal.mem_toZFSet_iff.mp hα
    rw [hasInjectionIn_univ_iff, Ordinal.card_toZFSet]
    exact Order.lt_succ_iff.mp (Cardinal.lt_ord.mp ho)

/-- `ℵ_n` computed in the universe is the von Neumann `ω_n`. -/
theorem alephNatIn_univ (n : ℕ) :
    alephNatIn (Set.univ : Set ZFSet.{u}) n = (ω_ (n : Ordinal.{u})).toZFSet := by
  induction n with
  | zero => rw [alephNatIn_zero, Nat.cast_zero, Ordinal.omega_zero, omega0_toZFSet']
  | succ n ih =>
    rw [alephNatIn, ih, cardSuccIn_univ, Ordinal.card_toZFSet, Ordinal.card_omega,
      Cardinal.succ_aleph, Cardinal.ord_aleph, Nat.cast_succ]

theorem card_alephNatIn_univ (n : ℕ) :
    ZFSet.card (alephNatIn (Set.univ : Set ZFSet.{u}) n) = ℵ_ (n : Ordinal.{u}) := by
  rw [alephNatIn_univ, Ordinal.card_toZFSet, Ordinal.card_omega]

/-- `ω₁` computed in the universe is the von Neumann `ω₁`. -/
theorem aleph1In_univ :
    aleph1In (Set.univ : Set ZFSet.{u}) = (Ordinal.omega.{u} 1).toZFSet := by
  rw [← alephNatIn_one, alephNatIn_univ, Nat.cast_one]

/-- `ω₂` computed in the universe is the von Neumann `ω₂`. -/
theorem aleph2In_univ :
    aleph2In (Set.univ : Set ZFSet.{u}) = (Ordinal.omega.{u} 2).toZFSet := by
  rw [← alephNatIn_two, alephNatIn_univ, Nat.cast_ofNat]

theorem card_aleph1In_univ :
    ZFSet.card (aleph1In (Set.univ : Set ZFSet.{u})) = Cardinal.aleph 1 := by
  rw [aleph1In_univ, Ordinal.card_toZFSet, Ordinal.card_omega]

theorem card_aleph2In_univ :
    ZFSet.card (aleph2In (Set.univ : Set ZFSet.{u})) = Cardinal.aleph 2 := by
  rw [aleph2In_univ, Ordinal.card_toZFSet, Ordinal.card_omega]

/-- `ℵ_ω` computed in the universe is the von Neumann `ω_ω`. -/
theorem alephOmegaIn_univ :
    alephOmegaIn (Set.univ : Set ZFSet.{u}) = (ω_ (ω : Ordinal.{u})).toZFSet := by
  ext x
  rw [mem_alephOmegaIn_iff, Ordinal.mem_toZFSet_iff,
    ← Ordinal.apply_omega0_of_isNormal Ordinal.isNormal_omega]
  simp_rw [alephNatIn_univ, Ordinal.mem_toZFSet_iff]
  constructor
  · rintro ⟨n, a, ha, rfl⟩
    exact ⟨a, ha.trans_le (Ordinal.le_iSup (fun n : ℕ => ω_ (n : Ordinal.{u})) n), rfl⟩
  · rintro ⟨a, ha, rfl⟩
    obtain ⟨n, hn⟩ := Ordinal.lt_iSup_iff.mp ha
    exact ⟨n, a, hn, rfl⟩

theorem card_alephOmegaIn_univ :
    ZFSet.card (alephOmegaIn (Set.univ : Set ZFSet.{u})) = ℵ_ (ω : Ordinal.{u}) := by
  rw [alephOmegaIn_univ, Ordinal.card_toZFSet, Ordinal.card_omega]

end TopologyByExample.Forcing
