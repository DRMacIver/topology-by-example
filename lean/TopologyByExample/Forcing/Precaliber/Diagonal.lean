/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Precaliber.Uniform
import TopologyByExample.Forcing.Sacks.Luzin
import TopologyByExample.Forcing.Internal.Selector
import TopologyByExample.Forcing.LindelofCones.Syntax

/-!
# Diagonal choice for `ℵ₁` families in a transitive model

Every transitive model `M` contains injections `β → ω` for all `β < ω₁` at once, and `ω₁`
different subsets of `ω` (`exists_coordinates`). If `M` has no ccc complexes, they give a
diagonal form of the uniform choice of values (`exists_diagonal`): if for at most `ℵ₁` indices
`ξ` sets `A ξ ⊆ ω` are given such that at each place `i` any finitely many have a common value,
then there is a function `φ` such that for every `ξ` the value `φ i` is good for `ξ` at all
but finitely many places. This contains the statements `𝔟 > ℵ₁` and `𝔭 > ℵ₁`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.CccPrecaliber

open Forcing Forcing.TransitiveModel Forcing.FilterMiller

variable {M : Set ZFSet.{u}} [TransitiveModel M]

/-- Enumerations of all countable ordinals and different sets of natural numbers for all
countable ordinals. -/
theorem exists_coordinates : ∃ (ev : ZFSet.{u} → ZFSet.{u} → ℕ) (r : ZFSet.{u} → Set ℕ),
    Definable3 M (fun n x y ↦ de ℕ n = ev x y) ∧ Definable2 M (fun x n ↦ de ℕ n ∈ r x) ∧
    (∀ β ∈ aleph1In M, ∀ α ∈ β, ∀ α' ∈ β, ev β α = ev β α' → α = α') ∧
    ∀ β ∈ aleph1In M, ∀ γ ∈ aleph1In M, r β = r γ → β = γ := by
  have h1 : aleph1In M ∈ M := aleph1In_mem
  have hO := isOrdinal_aleph1In (M := M)
  have hPM := powersetIn_mem (M := M) (prod_mem h1 omega_mem)
  have hinj : Definable2 M (fun β f ↦ IsInjection β ZFSet.omega f) := by
    have h : DefinablePred M (fun ρ ↦ ∃ w ∈ M, w = ZFSet.omega ∧ IsInjection (ρ 0) w (ρ 1)) :=
      .ex' (.and (DefinablePred.eq_const omega_mem 0)
        (TopologyByExample.Forcing.PureDelta0.isInjection 1 0 2).toDefinablePred)
    exact h.of_iff fun ρ _ ↦ ⟨fun ⟨_, _, h, h'⟩ ↦ h ▸ h', fun h ↦ ⟨_, omega_mem, rfl, h⟩⟩
  obtain ⟨e, he, hef, hei⟩ := exists_selector_of_definable h1 hPM hinj fun β hβ ↦ by
    obtain ⟨f, hf, hfi⟩ := isCountableIn_of_mem_aleph1In hβ
    refine ⟨f, (mem_powersetIn (prod_mem h1 omega_mem)).mpr ⟨hf, fun z hz ↦ ?_⟩, hfi⟩
    obtain ⟨x, hx, y, hy, rfl⟩ := ZFSet.mem_prod.mp (hfi.1.1 hz)
    exact ZFSet.pair_mem_prod.mpr ⟨hO.isTransitive _ hβ hx, hy⟩
  obtain ⟨g, hg, hgf, hgi⟩ := hasInjectionIn_aleph1_of_not_isCountableIn
    (powersetIn_mem omega_mem) (not_isCountableIn_powersetIn_omega (M := M))
  have hefn := isFunction_of_isFunc hef
  have hgfn := isFunction_of_isFunc hgf
  let V (x y : ZFSet.{u}) (n : ℕ) : Prop :=
    ∃ f ∈ powersetIn M (ZFSet.prod (aleph1In M) ZFSet.omega),
    ZFSet.pair x f ∈ e ∧ ∃ z ∈ (ZFSet.omega : ZFSet.{u}), de ℕ z = n ∧ ZFSet.pair y z ∈ f
  have hp : ∀ β ∈ aleph1In M, ZFSet.pair β (apply e β) ∈ e := fun β hβ ↦
    pair_apply_mem hefn ((dom_eq_of_isFunc hef).symm ▸ hβ)
  have hq : ∀ β ∈ aleph1In M, ZFSet.pair β (apply g β) ∈ g := fun β hβ ↦
    pair_apply_mem hgfn ((dom_eq_of_isFunc hgf).symm ▸ hβ)
  let r (x : ZFSet.{u}) : Set ℕ := {n | ∃ a ∈ powersetIn M ZFSet.omega, ZFSet.pair x a ∈ g ∧
    ∃ z ∈ (ZFSet.omega : ZFSet.{u}), de ℕ z = n ∧ z ∈ a}
  have hP' := powersetIn_mem (M := M) (omega_mem (M := M))
  refine ⟨fun x y ↦ sInf {n | V x y n}, r, ?_, ?_, ?_, ?_⟩
  · have h : FilterMiller.Term M (fun ρ ↦ sInf {n | V (ρ 0) (ρ 1) n}) := term_sInf (by tvdef)
    exact h
  · have h : DefinablePred M (fun ρ ↦ ∃ a ∈ powersetIn M ZFSet.omega, ZFSet.pair (ρ 0) a ∈ g ∧
        ∃ z ∈ (ZFSet.omega : ZFSet.{u}), de ℕ z = de ℕ (ρ 1) ∧ z ∈ a) := by tvdef
    exact h
  · intro β hβ α hα α' hα' h
    have hfi := hei β hβ
    have key {α : ZFSet.{u}} (hα : α ∈ β) :
        ZFSet.pair α (zfNat (sInf {n | V β α n})) ∈ apply e β := by
      have hne : {n | V β α n}.Nonempty := by
        obtain ⟨z, hz, -⟩ := hfi.1.2 α hα
        exact ⟨de ℕ z, _, apply_mem_codomain hef hβ, hp β hβ, z,
          (ZFSet.pair_mem_prod.mp (hfi.1.1 hz)).2, rfl, hz⟩
      obtain ⟨f, -, hf, z, hz, hzn, hzf⟩ := Nat.sInf_mem hne
      rw [← hzn, ← apply_eq_of_mem hefn hf] at *
      exact (zfNat_nt hz).symm ▸ hzf
    have h : sInf {n | V β α n} = sInf {n | V β α' n} := h
    exact hfi.2 _ hα _ hα' _ (zfNat_mem_omega _) (key hα) (h ▸ key hα')
  · intro β hβ γ hγ h
    have hm {β : ZFSet.{u}} (hβ : β ∈ aleph1In M) (n : ℕ) : n ∈ r β ↔ zfNat n ∈ apply g β := by
      constructor
      · rintro ⟨a, -, ha, z, hz, rfl, hza⟩
        rw [apply_eq_of_mem hgfn ha]
        exact (zfNat_nt hz).symm ▸ hza
      · exact fun h ↦ ⟨_, apply_mem_codomain hgf hβ, hq β hβ, _, zfNat_mem_omega n, nt_zfNat n, h⟩
    have hsub {β : ZFSet.{u}} (hβ : β ∈ aleph1In M) :=
      ((mem_powersetIn omega_mem).mp (apply_mem_codomain hgf hβ)).2
    have he : apply g β = apply g γ := by
      ext z
      constructor
      · intro hz
        obtain ⟨n, rfl⟩ := mem_omega_iff.mp (hsub hβ hz)
        exact (hm hγ n).mp (h ▸ (hm hβ n).mpr hz)
      · intro hz
        obtain ⟨n, rfl⟩ := mem_omega_iff.mp (hsub hγ hz)
        exact (hm hβ n).mp (h ▸ (hm hγ n).mpr hz)
    exact hgi _ hβ _ hγ _ (apply_mem_codomain hgf hβ) (hq β hβ) (he ▸ hq γ hγ)

/-- One function which is good for all but finitely many places for each of `ℵ₁` families of
sets with the finite intersection property. -/
theorem exists_diagonal (hM : ¬ ExistsCccComplexIn M) {Ξ : ZFSet.{u}} (hΞ : Ξ ∈ M)
    (hΞi : HasInjectionIn M Ξ (aleph1In M)) {A : ZFSet.{u} → Set ℕ}
    (hA : Definable2 M (fun x n ↦ de ℕ n ∈ A x))
    (hfin : ∀ F ∈ b3FinSubsetsIn M Ξ, ∀ i, ∃ v, ∀ ξ ∈ F, Nat.pair i v ∈ A ξ) :
    ∃ φ : ℕ → ℕ, Definable2 M (fun v i ↦ de ℕ v = φ (de ℕ i)) ∧
      ∀ ξ ∈ Ξ, ∃ i₀, ∀ i ≥ i₀, Nat.pair i (φ i) ∈ A ξ := by
  have h1 : aleph1In M ∈ M := aleph1In_mem
  obtain ⟨ev, -, hev, -, hevi, -⟩ := exists_coordinates (M := M)
  obtain ⟨h, hh, hhf, hhi⟩ := hΞi
  have hhfn := isFunction_of_isFunc hhf
  let R (β : ZFSet.{u}) : Set ℕ := {c | ∀ ξ ∈ Ξ, ∀ ζ ∈ β, ZFSet.pair ξ ζ ∈ h → ∀ i v,
    c = Nat.pair i v → ev β ζ ≤ i → c ∈ A ξ}
  have hR : Definable2 M (fun x n ↦ de ℕ n ∈ R x) := by
    have h : DefinablePred M (fun ρ ↦ ∀ ξ ∈ Ξ, ∀ ζ ∈ ρ 0, ZFSet.pair ξ ζ ∈ h → ∀ i v,
        de ℕ (ρ 1) = Nat.pair i v → ev (ρ 0) ζ ≤ i → de ℕ (ρ 1) ∈ A ξ) := by
      tvdef [mixed (Q := fun x n ↦ n ∈ A x) hA, natFun₂ hev]
    exact h
  obtain ⟨X, hX, hX₁, hXu, hXR⟩ := exists_uniform hM h1 not_isCountableIn_aleph1In hR (by
      intro F hF i
      have hF₁ := ((mem_b3FinSubsetsIn h1).mp hF).2.1
      have hT : {ξ | ξ ∈ Ξ ∧ ∃ β ∈ F, ∃ ζ ∈ β, ZFSet.pair ξ ζ ∈ h ∧ ev β ζ ≤ i}.Finite := by
        refine ((finite_of_mem_fin h1 hF).biUnion (t := fun β ↦
          {ξ | ξ ∈ Ξ ∧ ∃ ζ ∈ β, ZFSet.pair ξ ζ ∈ h ∧ ev β ζ ≤ i}) fun β hβ ↦ ?_).subset ?_
        · refine CohenSymmetry.finite_relation (Set.finite_le_nat i)
            (fun n ξ ↦ ξ ∈ Ξ ∧ ∃ ζ ∈ β, ZFSet.pair ξ ζ ∈ h ∧ ev β ζ = n) ?_ ?_
          · rintro n - ξ ξ' ⟨hξ, ζ, hζ, hp, hn⟩ ⟨hξ', ζ', hζ', hp', hn'⟩
            obtain rfl := hevi β (hF₁ hβ) ζ hζ ζ' hζ' (hn.trans hn'.symm)
            exact hhi _ hξ _ hξ' _ (ZFSet.pair_mem_prod.mp (hhf.1 hp)).2 hp hp'
          · rintro ξ ⟨hξ, ζ, hζ, hp, hn⟩
            exact ⟨_, hn, hξ, ζ, hζ, hp, rfl⟩
        · rintro ξ ⟨hξ, β, hβ, h⟩
          exact Set.mem_biUnion hβ ⟨hξ, h⟩
      obtain ⟨T, hT', hTm⟩ := exists_finite_mem hΞ hT.toFinset fun ξ hξ ↦
        (hT.mem_toFinset.mp hξ).1
      obtain ⟨v, hv⟩ := hfin T hT' i
      refine ⟨v, fun β hβ ξ hξ ζ hζ hp i' v' he hle ↦ hv ξ ?_⟩
      obtain ⟨rfl, rfl⟩ := Nat.pair_eq_pair.mp he
      exact (hTm ξ).mpr (hT.mem_toFinset.mpr ⟨hξ, β, hβ, ζ, hζ, hp, hle⟩))
  let φ (i : ℕ) : ℕ := sInf {v | ∀ β ∈ X, Nat.pair i v ∈ R β}
  have hφ (i : ℕ) : ∀ β ∈ X, Nat.pair i (φ i) ∈ R β :=
    Nat.sInf_mem (s := {v | ∀ β ∈ X, Nat.pair i v ∈ R β}) (hXR i)
  refine ⟨φ, ?_, fun ξ hξ ↦ ?_⟩
  · have h : FilterMiller.Term M (fun ρ ↦ sInf {v | ∀ β ∈ X, Nat.pair (de ℕ (ρ 0)) v ∈ R β}) :=
      term_sInf (by tvdef [mixed (Q := fun x n ↦ n ∈ R x) hR])
    exact h
  · have hζ := apply_mem_codomain hhf hξ
    have hp := pair_apply_mem hhfn ((dom_eq_of_isFunc hhf).symm ▸ hξ)
    have hs := singleton_mem (trans h1 hζ)
    obtain ⟨β, hβ, hβζ⟩ := exists_mem_above hX hXu hX₁ hs
      (fun z hz ↦ ZFSet.mem_singleton.mp hz ▸ hζ)
      (isCountableIn_of_finite hs ((Set.finite_singleton _).subset fun z hz ↦
        ZFSet.mem_singleton.mp hz))
    exact ⟨ev β (apply h ξ), fun i hi ↦ hφ i β hβ ξ hξ _
      (hβζ _ (ZFSet.mem_singleton.mpr rfl)) hp i _ rfl hi⟩

end TopologyByExample.CccPrecaliber
