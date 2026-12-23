/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.ProperTreeAxiom.ChainFar
import TopologyByExample.Forcing.PartitionForcing.Definability
import TopologyByExample.Forcing.ProperTreeAxiom.Names
import TopologyByExample.Forcing.ProperTreeAxiom.Souslin
import TopologyByExample.Forcing.SymmetricSystems.Decide
import TopologyByExample.Forcing.SymmetricSystems.FreeSequence
import TopologyByExample.Forcing.TreeIteration.SouslinDistributive

/-!
# The forcing with finite chains adds a free sequence

Let `R` be a splitting relation of being far in a model in which no tower has length `ω₁`, let `T`
be a Souslin tree, and let `U` be a generic filter for the poset of infinite sets modulo finite
sets. If the extension by `U` has no free sequence for `R`, then in this extension there is a
proper poset which keeps the Souslin tree and adds a free sequence for `R`.

* `FarPoints.hasFreeSequenceOver`: the free sequence is read off from the levels of the chain.
* `exists_poset_of_far`: the theorem, also when the first extension has a free sequence.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.FiniteChains

open Forcing TransitiveModel IndependentSplitting SymmetricSystems

/-- There is an increasing sequence of levels of length `ω₁`. -/
theorem exists_increasing_levels {N : CTM.{u}} {E : ChainSys N.carrier} {G : Set ZFSet.{u}}
    (hG : IsGeneric (chainPoset E) G) : ∃ d ∈ (N.extend _ hG).carrier,
      ZFSet.IsFunc (aleph1In N.carrier) (aleph1In N.carrier) d ∧
      (∀ ξ ∈ aleph1In N.carrier, ∃ i, IsLevel E G (apply d ξ) i) ∧
      ∀ η ∈ aleph1In N.carrier, ∀ ξ ∈ η, apply d ξ ∈ apply d η := by
  have h1 := chainPoset_aleph1In_eq hG
  obtain ⟨L, hL, hLi⟩ := exists_levels hG
  have hω₁ := aleph1In_mem (M := (N.extend _ hG).carrier)
  rw [← h1]
  have hPN : E.Pt ∈ (N.extend _ hG).carrier := subset_genericExtension _ hG.one_mem E.Pt_mem
  let I := ZFSet.sep (fun α ↦ ∃ i ∈ E.Pt, ZFSet.pair α i ∈ L)
    (aleph1In (N.extend _ hG).carrier)
  have hI : I ∈ (N.extend _ hG).carrier := sep_mem_of_definable (by zfdef) hω₁
  have hIi {α : ZFSet.{u}} : α ∈ I ↔ ∃ i, IsLevel E G α i :=
    ZFSet.mem_sep.trans ⟨fun ⟨_, i, _, h⟩ ↦ ⟨i, (hLi _ _).mp h⟩,
      fun ⟨i, h⟩ ↦ ⟨h1 ▸ h.level_mem, i, h.point_mem, (hLi _ _).mpr h⟩⟩
  have hI1 : I ⊆ aleph1In (N.extend _ hG).carrier := ZFSet.sep_subset
  let R := ZFSet.sep (fun z ↦ ∃ α ∈ I, ∃ β ∈ I, z = ZFSet.pair α β ∧ α ∈ β) (ZFSet.prod I I)
  have hR : R ∈ (N.extend _ hG).carrier := sep_mem_of_definable (by zfdef) (prod_mem hI hI)
  have hRi {α β : ZFSet.{u}} : ZFSet.pair α β ∈ R ↔ (α ∈ I ∧ β ∈ I) ∧ α ∈ β := by
    refine ZFSet.mem_sep.trans ⟨?_, fun ⟨h, h'⟩ ↦ ⟨ZFSet.pair_mem_prod.mpr h, α, h.1, β, h.2,
      rfl, h'⟩⟩
    rintro ⟨-, α, hα, β, hβ, he, h⟩
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    exact ⟨⟨hα, hβ⟩, h⟩
  obtain ⟨d, hd, hdf, h⟩ := exists_chain hI hR fun α hα g hg hgf _ ↦ by
    obtain ⟨β, hβ, h⟩ := exists_countable_bound (trans hω₁ hα) (isCountableIn_of_mem_aleph1In hα)
      (R := fun ξ γ ↦ ZFSet.pair ξ γ ∈ g) (by zfdef) fun ξ hξ ↦
        ⟨_, hI1 (apply_mem_codomain hgf hξ), pair_apply_mem (isFunction_of_isFunc hgf)
          ((dom_eq_of_isFunc hgf).symm ▸ hξ)⟩
    obtain ⟨y, i, hy, hβy⟩ := exists_level hG (h1 ▸ hβ)
    refine ⟨y, hIi.mpr ⟨i, hy⟩, fun ξ hξ ↦ hRi.mpr ⟨⟨apply_mem_codomain hgf hξ,
      hIi.mpr ⟨i, hy⟩⟩, ?_⟩⟩
    obtain ⟨γ, hγ, h⟩ := h ξ hξ
    rw [apply_eq_of_mem (isFunction_of_isFunc hgf) h]
    exact (isOrdinal_aleph1In.mem hy.level_mem).isTransitive _ hβy hγ
  refine ⟨d, hd, ⟨fun z hz ↦ ?_, hdf.2⟩, fun ξ hξ ↦ hIi.mp (apply_mem_codomain hdf hξ),
    fun η hη ξ hξ ↦ (hRi.mp (h η hη ξ hξ)).2⟩
  obtain ⟨a, ha, b, hb, rfl⟩ := ZFSet.mem_prod.mp (hdf.1 hz)
  exact ZFSet.pair_mem_prod.mpr ⟨ha, hI1 hb⟩

/-- **The forcing with finite chains adds a free sequence.** -/
theorem FarPoints.hasFreeSequenceOver {M : CTM.{u}} (Q : FarPoints M.carrier) {N : CTM.{u}}
    (hMN : M.carrier ⊆ N.carrier) (h1 : aleph1In N.carrier = aleph1In M.carrier)
    {E : ChainSys N.carrier} {X : ZFSet.{u}}
    (hPt : E.Pt = Q.Pt)
    (hX : ZFSet.IsFunc Q.Pt (powersetIn M.carrier ZFSet.omega) X)
    (hB : ZFSet.IsFunc Q.Pt (infs M.carrier) E.nb)
    (hR : ∀ j ∈ Q.Pt, ZFSet.pair (ZFSet.omega \ apply X j) (apply E.nb j) ∈ Q.R)
    (hinn : ∀ i j, ZFSet.pair i j ∈ E.inn → Q.Off (apply X j) i)
    (hok : ∀ b i, ZFSet.pair b i ∈ E.ok → b ∈ i)
    {G : Set ZFSet.{u}} (hG : IsGeneric (chainPoset E) G) :
    HasFreeSequenceOver M.carrier (N.extend _ hG).carrier Q.R := by
  have hsub : M.carrier ⊆ (N.extend _ hG).carrier :=
    hMN.trans (subset_genericExtension _ hG.one_mem)
  obtain ⟨L, hL, hLi⟩ := exists_levels hG
  obtain ⟨d, hd, hdf, hdl, hdi⟩ := exists_increasing_levels hG
  rw [h1] at hdf hdl hdi
  have hω₁ := hsub (aleph1In_mem (M := M.carrier))
  have hP := hsub (powersetIn_mem (omega_mem (M := M.carrier)))
  have hRM := hsub Q.R_mem
  have hP2 := hsub Q.Pt_mem
  have hdp {ξ : ZFSet.{u}} (hξ : ξ ∈ aleph1In M.carrier) : ZFSet.pair ξ (apply d ξ) ∈ d :=
    pair_apply_mem (isFunction_of_isFunc hdf) ((dom_eq_of_isFunc hdf).symm ▸ hξ)
  -- the pairs of sets for a level
  let P (δ A C : ZFSet.{u}) := ZFSet.pair A C ∈ Q.R ∧ ∀ α ∈ aleph1In M.carrier,
    ∀ i ∈ Q.Pt, ZFSet.pair α i ∈ L →
      (α ⊆ δ → A ∈ i) ∧ (δ ∈ α → C ∈ i)
  have hex (ξ) (hξ : ξ ∈ aleph1In M.carrier) : ∃ A ∈ powersetIn M.carrier ZFSet.omega,
      ∃ C ∈ powersetIn M.carrier ZFSet.omega, ∃ δ ∈ aleph1In M.carrier,
        ZFSet.pair ξ δ ∈ d ∧ P δ A C := by
    obtain ⟨j, hj⟩ := hdl ξ hξ
    obtain ⟨s, hs, hne, hs1, h⟩ := hj.exists_finite hG
    obtain ⟨A, hA, C, hC, hAC, h'⟩ := Q.exists_pair hX hB hR hs hne (hPt ▸ hs1)
    refine ⟨A, hA, C, hC, _, apply_mem_codomain hdf hξ, hdp hξ, hAC, fun α _ i hi hαi ↦ ?_⟩
    have hl := (hLi _ _).mp hαi
    refine ⟨fun hα ↦ (h' i hi).1 ?_,
      fun hα ↦ (h' i hi).2 fun x hx ↦ hok _ _ ((h α i hl).2 hα x hx)⟩
    obtain ⟨x, hx, hix⟩ := (h α i hl).1 hα
    exact ⟨x, hx, hinn _ _ hix⟩
  obtain ⟨a, ha, haf, has⟩ := exists_selector_of_definable hω₁ hP (P := fun ξ A ↦
    ∃ C ∈ powersetIn M.carrier ZFSet.omega, ∃ δ ∈ aleph1In M.carrier, ZFSet.pair ξ δ ∈ d ∧ P δ A C)
      (by zfdef) hex
  have hap {ξ : ZFSet.{u}} (hξ : ξ ∈ aleph1In M.carrier) : ZFSet.pair ξ (apply a ξ) ∈ a :=
    pair_apply_mem (isFunction_of_isFunc haf) ((dom_eq_of_isFunc haf).symm ▸ hξ)
  obtain ⟨c, hc, hcf, hcs⟩ := exists_selector_of_definable hω₁ hP (P := fun ξ C ↦
    ∃ A ∈ powersetIn M.carrier ZFSet.omega, ZFSet.pair ξ A ∈ a ∧
      ∃ δ ∈ aleph1In M.carrier, ZFSet.pair ξ δ ∈ d ∧ P δ A C) (by zfdef) fun ξ hξ ↦
        let ⟨C, hC, h⟩ := has ξ hξ
        ⟨C, hC, _, apply_mem_codomain haf hξ, hap hξ, h⟩
  have hfin (ξ) (hξ : ξ ∈ aleph1In M.carrier) : P (apply d ξ) (apply a ξ) (apply c ξ) := by
    obtain ⟨A, -, hA, δ, -, hδ, h⟩ := hcs ξ hξ
    rwa [apply_eq_of_mem (isFunction_of_isFunc haf) hA,
      apply_eq_of_mem (isFunction_of_isFunc hdf) hδ]
  refine ⟨a, ha, c, hc, Q.isFreeSequenceOn haf hcf (fun ξ hξ ↦ (hfin ξ hξ).1) fun η hη ↦ ?_⟩
  have hη' := isLimitOrdinal_aleph1In.2.2 η hη
  obtain ⟨i, hi⟩ := hdl _ hη'
  have hi1 : i ∈ Q.Pt := hPt ▸ hi.point_mem
  have hdη := apply_mem_codomain hdf hη'
  have ho {ξ : ZFSet.{u}} (hξ : ξ ∈ aleph1In M.carrier) := isOrdinal_aleph1In.mem hξ
  refine ⟨i, hi1, fun ξ hξ ↦ ?_⟩
  obtain ⟨-, h⟩ := hfin ξ hξ
  obtain ⟨h, h'⟩ := h _ hdη i hi1 ((hLi _ _).mpr hi)
  refine ⟨fun hs ↦ h' (hdi _ hη' ξ (ZFSet.mem_insert_iff.mpr ?_)),
    fun hs ↦ h ?_⟩
  · rcases (ho hξ).mem_trichotomous (ho hη) with h | h | h
    exacts [.inr h, .inl h, (ZFSet.mem_irrefl _ (hs h)).elim]
  · rcases (ho hη').mem_trichotomous (ho hξ) with h | h | h
    · exact (ho (apply_mem_codomain hdf hξ)).isTransitive _ (hdi _ hξ _ h)
    · exact h ▸ subset_rfl
    · rcases ZFSet.mem_insert_iff.mp h with rfl | h
      exacts [(ZFSet.mem_irrefl _ hs).elim, (ZFSet.mem_asymm h hs).elim]

/-- **The forcing for a relation of being far.** Let `R` be a splitting relation of being far in a
model without towers of length `ω₁`, and let `T` be a Souslin tree. In each extension by the poset
of infinite sets modulo finite sets there is a proper poset which keeps the Souslin tree and forces
a free sequence for `R`. -/
theorem exists_poset_of_far {M : CTM.{u}} (ht : ¬ TowerNumberEqAleph1In M.carrier)
    {R T : ZFSet.{u}} (hRM : R ∈ M.carrier)
    (hf : IsFarOn ZFSet.omega (powersetIn M.carrier ZFSet.omega) R)
    (hs : IsSplittingFarOn ZFSet.omega (powersetIn M.carrier ZFSet.omega) R)
    (hTM : T ∈ M.carrier) (hT : IsBinarySouslinTreeIn M.carrier T)
    (hT1 : HasInjectionIn M.carrier T (aleph1In M.carrier))
    {U : Set ZFSet.{u}} (hU : IsGeneric (infPoset M.carrier) U) :
    ∃ P : ForcingPoset (M.extend _ hU).carrier, IsProperIn (M.extend _ hU).carrier P ∧
      ∀ G (hG : IsGeneric P G),
        IsBinarySouslinTreeIn ((M.extend _ hU).extend _ hG).carrier T ∧
          HasFreeSequenceOver M.carrier ((M.extend _ hU).extend _ hG).carrier R := by
  have hsub : M.carrier ⊆ (M.extend _ hU).carrier := subset_genericExtension _ hU.one_mem
  have hT' := countablyClosed_preserves_souslin_tree M _ infPoset_isCountablyClosed hU hTM hT
  obtain ⟨Q, rfl⟩ := exists_farPoints hRM hf hs
  have h1 := countablyClosed_aleph1In_eq M _ infPoset_isCountablyClosed hU
  by_cases hno : HasFreeSequenceOver M.carrier (M.extend _ hU).carrier Q.R
  · obtain ⟨P, hP, -, -, hPp⟩ := exists_trivial_poset (M.extend _ hU)
    refine ⟨P, hPp, fun G hG ↦ ⟨?_, hno.mono hsub (subset_genericExtension _ hG.one_mem)
      fun _ h ↦ h⟩⟩
    have hs : (M.extend _ hU).carrier ⊆ ((M.extend _ hU).extend P hG).carrier :=
      subset_genericExtension _ hG.one_mem
    exact (holds_souslinF_iff (N := ((M.extend _ hU).extend P hG).carrier) (hs (hsub hTM))).mp
      (keeps_of_trivial _ P hP ((holds_souslinF_iff (hsub hTM)).mpr hT') G hG)
  obtain ⟨D, hS, hPt, X, -, hX, hB, hR, hinn, hok⟩ :=
    Q.exists_chainData hU ht hno hTM hT1 (hsub hTM) hT'
  obtain ⟨E, rfl⟩ := D.exists_sys
  exact ⟨chainPoset E, chainPoset_isProperIn E, fun G hG ↦
    ⟨chainPoset_keeps_souslin (hsub hTM) hT' hS hG,
      Q.hasFreeSequenceOver hsub h1 hPt hX hB hR hinn hok hG⟩⟩

end TopologyByExample.FiniteChains
