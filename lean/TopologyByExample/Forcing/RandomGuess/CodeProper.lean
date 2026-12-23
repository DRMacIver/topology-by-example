/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.RandomGuess.CodeFusion
public import TopologyByExample.Forcing.RandomGuess.CodeSouslin
public import TopologyByExample.Forcing.FilterMiller.Param
public import TopologyByExample.Forcing.ProperIteration.Pic

/-!
# The forcing which codes a set is proper

The forcing which codes a set of countable ordinals of the ground model is proper, and it has the
properness isomorphism condition.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.RandomGuess

open TransitiveModel PartitionForcing PartitionTight CreatureQSet PPointLimit Encodable IsGround
open ProperIteration PartitionForcing.Different

variable {V W : Set ZFSet.{u}} [TransitiveModel V] [TransitiveModel W] {ι r θ N Y : ZFSet.{u}}
  {U : ZFSet.{u} → Set ℕ} {Q : ForcingPoset W} {κ : Type*} {x : κ → ℕ → Bool} {Z : Set κ}

/-- A condition whose restrictions to long nodes lie in the dense sets of the submodel is
generic. -/
theorem generic_of_fusion (hP : IsCodes V W x Z Q.P)
    (hle : ∀ p q, Q.Le p q ↔ p ∈ Q.P ∧ q ∈ Q.P ∧ p ⊆ q) {G : Set ℕ} (hG : natSet G ∈ Q.P)
    (h : ∀ D ∈ N, D ⊆ Q.P → Q.IsDense D → ∃ m, ∀ t ∈ treeOf G, m ≤ t.length →
      ∃ F ∈ reals N, natSet F ∈ D ∧ restrict (treeOf G) t ⊆ treeOf F) :
    IsNGenericIn W Q N (natSet G) := by
  refine ⟨hG, fun D hD hDP hd p hp ↦ ?_⟩
  obtain ⟨hpP, -, hpG⟩ := (hle _ _).mp hp
  obtain ⟨R, rfl⟩ := exists_natSet (hP.omega p hpP)
  have hRG : treeOf R ⊆ treeOf G := fun s hs ↦
    zfNat_mem_natSet.mp (hpG (zfNat_mem_natSet.mpr hs))
  obtain ⟨m, hm⟩ := h D hD hDP hd
  have hRc := ((hP.mem R).mp hpP).2.2
  obtain ⟨t, ht, -, hl⟩ := hRc.exists_length hRc.root m
  obtain ⟨F, hF, hFD, hs⟩ := hm t (hRG ht) hl
  obtain ⟨R', hR', hRt⟩ := hP.exists_restrict hpP ht
  have hsub {F' : Set ℕ} (h' : treeOf R' ⊆ treeOf F') : natSet.{u} R' ⊆ natSet F' := fun y hy ↦ by
    obtain ⟨n, rfl⟩ := mem_omega_iff.mp (natSet_subset _ hy)
    have hn := zfNat_mem_natSet.mp hy
    obtain ⟨s, rfl⟩ := ((hP.mem R').mp hR').2.1 n hn
    exact zfNat_mem_natSet.mpr (h' hn)
  refine ⟨_, ZFSet.mem_inter.mpr ⟨hFD, hF⟩, _, hR', (hle _ _).mpr ⟨hR', hpP, hsub ?_⟩,
    (hle _ _).mpr ⟨hR', hDP hFD, hsub ?_⟩⟩
  · exact hRt ▸ restrict_subset
  · exact hRt ▸ fun s hs' ↦ hs ⟨hRG hs'.1, hs'.2⟩

/-- All sets in a countable submodel are listed by a function in the model. -/
theorem exists_listing (hm : ArithModel W θ N) : ∃ e ∈ W, IsFunction e ∧
    (∀ k : ℕ, ∃ D ∈ N, ZFSet.pair (zfNat k) D ∈ e) ∧
      ∀ D ∈ N, ∃ k : ℕ, ZFSet.pair (zfNat k) D ∈ e := by
  obtain ⟨hN, hc, -⟩ := hm.model.elem
  rcases (isCountableIn_iff_empty_or_surj hN).mp hc with rfl | ⟨e, he, hef, hes⟩
  · exact (ZFSet.notMem_empty _ hm.prim).elim
  have hf := isFunction_of_isFunc hef
  refine ⟨e, he, hf, fun k ↦ ?_, fun D hD ↦ ?_⟩
  · have h := pair_apply_mem hf (a := zfNat k) (by
      rw [dom_eq_of_isFunc hef]
      exact zfNat_mem_omega k)
    exact ⟨_, (ZFSet.pair_mem_prod.mp (hef.1 h)).2, h⟩
  · obtain ⟨n, hn, h⟩ := hes D hD
    obtain ⟨k, rfl⟩ := mem_omega_iff.mp hn
    exact ⟨k, h⟩

/-- The parameters which are used in the fusion belong to the submodel. -/
theorem exists_fusion_param (h : IsGround V ι r U) : ∃ c ∈ V, ∀ (W : Set ZFSet.{u})
    [TransitiveModel W] (θ N : ZFSet.{u}), Model W θ N → c ∈ N → ArithModel W θ N ∧ r ∈ N ∧
      aleph1In V ∈ N ∧ powersetIn V ZFSet.omega ∈ N := by
  refine ⟨ZFSet.pair (ZFSet.pair primSet r) (ZFSet.pair (aleph1In V) (powersetIn V ZFSet.omega)),
    pair_mem (pair_mem primSet_mem h.mem) (pair_mem aleph1In_mem (powersetIn_mem omega_mem)),
    fun W _ θ N hm hc ↦ ?_⟩
  have hp {x y} (h : ZFSet.pair x y ∈ N) := elemSubmodel_pair_proj_mem hm.mem hm.regular
    hm.elem.2.2 h
  obtain ⟨h1, h2⟩ := hp hc
  exact ⟨⟨hm, (hp h1).1⟩, (hp h1).2, (hp h2).1, (hp h2).2⟩

/-- **There are generic conditions for submodels which contain the parameters.** -/
theorem exists_generic_condition (h : IsGround V ι r U) (hc : Catching V W U)
    (hm : ArithModel W θ N) (hr : r ∈ N) (h1 : aleph1In V ∈ N) (hPV : powersetIn V ZFSet.omega ∈ N)
    (hY : Y ∈ W) (hP : IsCodes V W (points V U) (indices V Y) Q.P)
    (hle : ∀ p q, Q.Le p q ↔ p ∈ Q.P ∧ q ∈ Q.P ∧ p ⊆ q) (hPN : Q.P ∈ N) (hLN : Q.le ∈ N)
    {p : ZFSet.{u}} (hp : p ∈ Q.P) (hpN : p ∈ N) : ∃ q, Q.Le q p ∧ IsNGenericIn W Q N q := by
  have hne := hm.nonempty
  have hPW := hm.model.trans hPN
  have hLW := hm.model.trans hLN
  obtain ⟨e, he, hef, -, hes⟩ := exists_listing hm
  let R (k F : ZFSet.{u}) : Prop := ∀ D ∈ N, ZFSet.pair k D ∈ e → D ⊆ Q.P → Q.IsDense D → F ∈ D
  have hNW : N ∈ W := hm.model.elem.1
  have hR : Definable2 W R := by
    unfold R ForcingPoset.IsDense ForcingPoset.Le
    zfdef
  obtain ⟨G₀, rfl⟩ := exists_natSet (hP.omega p hp)
  obtain ⟨G, hG, hGP, hGG, hk⟩ := exists_fusion h hc hm hr h1 hPV hY hP hPN
    (R := fun k F ↦ R (zfNat k) (natSet F)) (fun b hb ↦ ar_definable hR hb) (fun k G hG hGP ↦ by
      by_cases hk : ∃ D ∈ N, ZFSet.pair (zfNat k) D ∈ e ∧ D ⊆ Q.P ∧ Q.IsDense D
      · obtain ⟨D, hD, hkD, hDP, hd⟩ := hk
        refine ⟨fun _ p ↦ p ∈ D, by bdef hne, fun i t ht ↦ hP.dense_restrict hGP
          (K := fun p ↦ p ∈ D) (fun p hp ↦ ?_) ht, fun i _ F _ hF D' _ hkD' _ _ ↦ ?_⟩
        · obtain ⟨d, hdD, hdp⟩ := hd p hp
          exact ⟨d, hDP hdD, ((hle _ _).mp hdp).2.2, hdD⟩
        · exact hef.2 _ _ _ hkD hkD' ▸ hF
      · exact ⟨fun i _ ↦ i = i, by bdef hne, fun i t ht ↦ hP.dense_restrict hGP
          (K := fun _ ↦ _) (fun p hp ↦ ⟨p, hp, fun _ h ↦ h, rfl⟩) ht,
          fun i _ F _ _ D hD h2 h3 h4 ↦ (hk ⟨D, hD, h2, h3, h4⟩).elim⟩) hpN hp
  refine ⟨_, (hle _ _).mpr ⟨hGP, hp, fun y hy ↦ ?_⟩, generic_of_fusion hP hle hGP
    fun D hD hDP hd ↦ ?_⟩
  · obtain ⟨n, rfl⟩ := mem_omega_iff.mp (natSet_subset _ hy)
    exact zfNat_mem_natSet.mpr (hGG (zfNat_mem_natSet.mp hy))
  · obtain ⟨k, hkD⟩ := hes D hD
    refine (hk k).imp fun m hm t ht hl ↦ ?_
    obtain ⟨F, hF, -, hFR, hs⟩ := hm t ht hl
    exact ⟨F, hF, hFR D hD hkD hDP hd, hs⟩

section

variable {M : CTM.{u}} (h : IsGround V ι r U) (hVM : V ⊆ M.carrier) (hY : Y ∈ M.carrier)

/-- **The forcing which codes a set is proper.** -/
theorem isProperIn_codePoset : IsProperIn M.carrier (codePoset h hVM hY) := by
  by_cases hc : Catching V M.carrier U
  · obtain ⟨c, hcV, hcN⟩ := exists_fusion_param h
    refine FilterMiller.isProperIn_of_param (hVM hcV) fun θ N hm hPN hLN hc' p hp hpN ↦ ?_
    obtain ⟨hm, hr, h1, hPV⟩ := hcN M.carrier θ N hm hc'
    obtain ⟨q, hq, hg⟩ := exists_generic_condition h hc hm hr h1 hPV hY
      (isCodes_codePoset h hVM hY hc) (fun _ _ ↦ codePoset_le h hVM hY) hPN hLN hp hpN
    exact ⟨q, hg.1, hq, hg⟩
  · -- there is only one condition
    intro θ _ _ _ _ N hN _ _ p hp hpN
    refine ⟨p, hp, (codePoset h hVM hY).le_refl p hp, hp, fun D hD hDP hd q hq ↦ ?_⟩
    obtain ⟨d, hdD, hdp⟩ := hd p hp
    have h1 {p} := mem_codePoset_of_not h hVM hY hc (p := p)
    have hqP := ((codePoset_le h hVM hY).mp hq).1
    obtain rfl := (h1.mp (hDP hdD)).trans (h1.mp hp).symm
    obtain rfl := (h1.mp hqP).trans (h1.mp hp).symm
    exact ⟨_, ZFSet.mem_inter.mpr ⟨hdD, hpN⟩, _, hp, hq, hq⟩

/-- **The forcing which codes a set has the properness isomorphism condition.** -/
theorem isPicIn_codePoset : IsPicIn M.carrier (codePoset h hVM hY) := by
  refine isPicIn_of_countable (isProperIn_codePoset h hVM hY) fun p hp ↦ ?_
  refine subset_mem_heredCardLtIn_of_mem aleph1In_mem isCardinalIn_aleph1In
    (trans (codePoset h hVM hY).P_mem hp) (omega_mem_heredCardLtIn aleph1In_mem
      isCardinalIn_aleph1In omega_mem_aleph1In) ?_
  obtain ⟨-, rfl | ⟨-, T, rfl, -⟩⟩ := mem_conds.mp hp
  exacts [natSet_subset _, natSet_subset _]

/-- **Souslin trees remain Souslin after coding a set of ordinals**, if the model has the catching
property. -/
theorem preservesSouslin_codePoset (hc : Catching V M.carrier U) :
    PreservesSouslin M (codePoset h hVM hY) :=
  preservesSouslin_codePoset_of_isProper h hVM hY hc (isProperIn_codePoset h hVM hY)

end

end TopologyByExample.Forcing.RandomGuess
