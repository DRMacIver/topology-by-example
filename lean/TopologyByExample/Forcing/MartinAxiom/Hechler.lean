/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Combinatorics.Axioms
public import TopologyByExample.Forcing.Combinatorics.BoundingNumber
public import TopologyByExample.Forcing.Model.PairingNaturals
public import TopologyByExample.Forcing.MartinAxiom.Approximation
import TopologyByExample.Forcing.Cardinals.Unions

/-!
# Martin's axiom and the bounding number

Hechler forcing for a family of functions on `ω` adds a function which eventually dominates each
member of the family. A condition is a finite partial function on `ω` with a finite subset of the
family, and new values of the partial function are above the values of the functions in the finite
subset. The poset is σ-centred, so Martin's axiom at `ℵ₁` for σ-centred posets implies `𝔟 > ℵ₁`.

This file was written by Gemini (Google's AI model) and Claude (Anthropic's AI model) working under
the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel

variable {M : Set ZFSet.{u}} [TransitiveModel M]

/-- A finite set of elements of `ω` is bounded. -/
private theorem exists_omega_bound (M : Set ZFSet.{u}) [TransitiveModel M] {K : Set ZFSet.{u}}
    (hK : K.Finite) (h : ∀ x ∈ K, x ∈ ZFSet.omega) : ∃ y ∈ ZFSet.omega, ∀ x ∈ K, x ∈ y := by
  have hω := omega_mem (M := M)
  obtain ⟨b, hb, hbf, hbK⟩ := exists_isFiniteIn_of_finite hK fun x hx ↦ trans hω (h x hx)
  obtain ⟨y, hy, hby⟩ := finSubset_omega_bounded
    ((mem_finSubsetsIn hω).mpr ⟨hb, fun x hx ↦ h x ((hbK x).mp hx), hbf⟩)
  exact ⟨y, hy, fun x hx ↦ hby x ((hbK x).mpr hx)⟩

/-- Martin's axiom at `ℵ₁` for `σ`-centred posets implies `𝔟 > ℵ₁`. -/
theorem ma_aleph1_sigmaCentred_implies_not_boundingNumberEqAleph1In
    (hMA : MartinAxiomAleph1SigmaCentredIn M) : ¬ BoundingNumberEqAleph1In M := by
  rintro ⟨ℱ, hℱ, hi, hℱs, hunb⟩
  have hω := omega_mem (M := M)
  have hωω := prod_mem hω hω
  have h1 := aleph1In_mem (M := M)
  let S := ZFSet.sep (fun s ↦ ∀ n ∈ ZFSet.omega, ∀ y ∈ ZFSet.omega, ∀ y' ∈ ZFSet.omega,
    ZFSet.pair n y ∈ s → ZFSet.pair n y' ∈ s → y = y') (finSubsetsIn M (ZFSet.prod ZFSet.omega
      ZFSet.omega))
  have hS : S ∈ M := sep_mem_of_definable (by zfdef) (finSubsetsIn_mem hωω)
  have hmem {s : ZFSet.{u}} : s ∈ S ↔ (s ∈ M ∧ s ⊆ ZFSet.prod ZFSet.omega ZFSet.omega ∧
      IsFiniteIn M s) ∧ ∀ n ∈ ZFSet.omega, ∀ y ∈ ZFSet.omega, ∀ y' ∈ ZFSet.omega,
        ZFSet.pair n y ∈ s → ZFSet.pair n y' ∈ s → y = y' :=
    ZFSet.mem_sep.trans (and_congr_left' (mem_finSubsetsIn hωω))
  have hSc : IsCountableIn M S := isCountableIn_of_hasInjectionIn hS (finSubsetsIn_mem hωω)
    (hasInjectionIn_of_subset hS ZFSet.sep_subset) (isCountableIn_finSubsetsIn hωω
      (isCountableIn_prod hω hω (hasInjectionIn_refl hω) (hasInjectionIn_refl hω)))
  have h0 : ∅ ∈ S := hmem.mpr ⟨⟨empty_mem M, ZFSet.empty_subset _, isFiniteIn_empty⟩,
    fun _ _ _ _ _ _ h ↦ (ZFSet.notMem_empty _ h).elim⟩
  have hE : Definable2 M fun z f ↦ ∀ n ∈ ZFSet.omega, ∀ y ∈ ZFSet.omega,
      z = ZFSet.pair n y → apply f n ∈ y := by zfdef
  have hfun {f n : ZFSet.{u}} (hf : f ∈ ℱ) (hn : n ∈ ZFSet.omega) : apply f n ∈ ZFSet.omega :=
    apply_mem_codomain (mem_omegaFunsIn.mp (hℱs hf)).2 hn
  obtain ⟨G, hG, hGs, hGt, hGℱ⟩ := exists_promise_union (hS := hS) (h0 := h0) (hℱ := hℱ) (hE := hE)
    (hMA _ (finitePromisePoset_isSigmaCentred hSc) (hasInjectionIn_finitePromisePoset h1
      isCardinalIn_aleph1In omega_subset_aleph1In hSc hi)) h1 hω
    (hasInjectionIn_prod_of_bounds h1 isCardinalIn_aleph1In omega_subset_aleph1In hℱ hω hi
      (hasInjectionIn_of_subset hω omega_subset_aleph1In))
    ((hunb _ (mem_omegaFunsIn.mpr ⟨idFunc_mem hω, (isBijection_idFunc _).2.1⟩)).imp fun _ h ↦ h.1)
    ⟨_, ZFSet.omega_zero⟩ (R := fun n s ↦ ∃ y ∈ ZFSet.omega, ZFSet.pair n y ∈ s) (by zfdef)
    fun s hs F hF n hn ↦ by
      by_cases hns : ∃ y ∈ ZFSet.omega, ZFSet.pair n y ∈ s
      · exact ⟨s, hs, fun _ h ↦ h, fun _ h h' ↦ (h' h).elim, hns⟩
      obtain ⟨⟨hsM, hss, hsf⟩, hsu⟩ := hmem.mp hs
      obtain ⟨-, hFs, hFf⟩ := (mem_finSubsetsIn hℱ).mp hF
      obtain ⟨y, hy, hFy⟩ := exists_omega_bound M (hFf.finite.image (apply · n))
        (by rintro _ ⟨f, hf, rfl⟩; exact hfun (hFs hf) hn)
      have hp := pair_mem (trans hω hn) (trans hω hy)
      have hnew {m z : ZFSet.{u}} (hz : z ∈ ZFSet.omega)
          (h : ZFSet.pair m z ∈ insert (ZFSet.pair n y) s) :
          m = n ∧ z = y ∨ m ≠ n ∧ ZFSet.pair m z ∈ s := by
        rcases ZFSet.mem_insert_iff.mp h with h | h
        · exact .inl (ZFSet.pair_inj.mp h)
        · exact .inr ⟨fun e ↦ hns ⟨z, hz, e ▸ h⟩, h⟩
      refine ⟨insert (ZFSet.pair n y) s, hmem.mpr ⟨⟨insert_mem hp hsM, fun x hx ↦
        (ZFSet.mem_insert_iff.mp hx).elim (· ▸ ZFSet.pair_mem_prod.mpr ⟨hn, hy⟩) (hss ·),
        isFiniteIn_insert hp hsM hsf⟩, fun m hm z hz z' hz' h h' ↦ ?_⟩,
        fun _ h ↦ ZFSet.mem_insert_of_mem _ h, fun z hz hzs f hf m _ v _ e ↦ ?_,
        y, hy, ZFSet.mem_insert _ _⟩
      · rcases hnew hz h with ⟨rfl, rfl⟩ | ⟨hne, h⟩ <;>
          rcases hnew hz' h' with ⟨e, rfl⟩ | ⟨hne', h'⟩
        · rfl
        · exact (hne' rfl).elim
        · exact (hne e).elim
        · exact hsu m hm z hz z' hz' h h'
      · have hz := (ZFSet.mem_insert_iff.mp hz).resolve_right hzs
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp (e.symm.trans hz)
        exact hFy _ ⟨f, hf, rfl⟩
  have hGf : ZFSet.IsFunc ZFSet.omega ZFSet.omega G := by
    refine ⟨fun z hz ↦ ?_, fun n hn ↦ ?_⟩
    · obtain ⟨s, hs, hzs, -⟩ := hGs z hz z hz
      exact (hmem.mp hs).1.2.1 hzs
    · obtain ⟨s, hs, hsG, y, hy, hys⟩ := hGt n hn
      refine ⟨y, hsG hys, fun y' hy' ↦ ?_⟩
      obtain ⟨t, ht, h, h', -⟩ := hGs _ (hsG hys) _ hy'
      exact (hmem.mp ht).2 n hn y' (ZFSet.pair_mem_prod.mp ((hmem.mp ht).1.2.1 h')).2 y hy h' h
  obtain ⟨f, hf, hfG⟩ := hunb G (mem_omegaFunsIn.mpr ⟨hG, hGf⟩)
  obtain ⟨s, hs, hsf⟩ := hGℱ f hf
  obtain ⟨⟨-, hss, hsfin⟩, -⟩ := hmem.mp hs
  obtain ⟨N, hN, hsN⟩ := exists_omega_bound M (finite_dom hsfin.finite) fun n hn ↦
    have ⟨_, h⟩ := mem_dom.mp hn
    (ZFSet.pair_mem_prod.mp (hss h)).1
  refine hfG ⟨N, hN, fun n hn hNn ↦ ?_⟩
  have hGn := apply_mem_codomain hGf hn
  exact (isOrdinal_omega.mem hGn).isTransitive _ (hsf _ (pair_apply_mem (isFunction_of_isFunc hGf)
    ((dom_eq_of_isFunc hGf).symm ▸ hn)) (fun h ↦ ZFSet.mem_irrefl n (hNn (hsN n
      (mem_dom.mpr ⟨_, h⟩)))) n hn _ hGn rfl)

/-- Martin's axiom at `ℵ₁` implies `𝔟 > ℵ₁`. -/
theorem martinAxiomAleph1In_implies_not_boundingNumberEqAleph1In
    (hMA : MartinAxiomAleph1In M) : ¬ BoundingNumberEqAleph1In M :=
  ma_aleph1_sigmaCentred_implies_not_boundingNumberEqAleph1In hMA.sigmaCentred

/-- Martin's axiom at `ℵ₁` for `σ`-centred posets contradicts `CH`. -/
theorem MartinAxiomAleph1SigmaCentredIn.not_chIn (hMA : MartinAxiomAleph1SigmaCentredIn M) :
    ¬ CHIn M := fun h ↦
  ma_aleph1_sigmaCentred_implies_not_boundingNumberEqAleph1In hMA
    (chIn_implies_boundingNumberEqAleph1In h)

end TopologyByExample.Forcing
