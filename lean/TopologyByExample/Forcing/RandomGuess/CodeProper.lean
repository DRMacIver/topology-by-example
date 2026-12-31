/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.FilterMiller.Param
public import TopologyByExample.Forcing.RandomGuess.CodeNames
public import TopologyByExample.Forcing.RandomGuess.CodeSouslin

/-!
# The forcing which codes a set is proper

The forcing which codes a set of countable ordinals of the ground model is proper, and it has the
properness isomorphism condition.

This file was written by Claude (Anthropic's AI model) and refactored by Codex
(OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.RandomGuess

open TransitiveModel PartitionForcing PartitionTight CreatureQSet PPointLimit Encodable IsGround
open ProperIteration PartitionForcing.Different

variable {V W : Set ZFSet.{u}} [TransitiveModel V] [TransitiveModel W] {ι r θ N Y : ZFSet.{u}}
  {U : ZFSet.{u} → Set ℕ} {Q : ForcingPoset W} {κ : Type*} {x : κ → ℕ → Bool} {Z : Set κ}

/-- A property attained by restrictions to long nodes is predense below the fusion. -/
theorem compatible_of_fusion (hP : IsCodes V W x Z Q.P)
    (hle : ∀ p q, Q.Le p q ↔ p ∈ Q.P ∧ q ∈ Q.P ∧ p ⊆ q) {G : Set ℕ}
    {A : ZFSet.{u} → Prop} (h : ∃ m, ∀ t ∈ treeOf G, m ≤ t.length →
      ∃ F ∈ reals N, natSet F ∈ Q.P ∧ A (natSet F) ∧ restrict (treeOf G) t ⊆ treeOf F)
    {p : ZFSet.{u}} (hp : Q.Le p (natSet G)) : ∃ a ∈ N, A a ∧ Q.Compat p a := by
  obtain ⟨hpP, -, hpG⟩ := (hle _ _).mp hp
  obtain ⟨R, rfl⟩ := exists_natSet (hP.omega p hpP)
  have hRG := subset_of_natSet hpG
  obtain ⟨m, hm⟩ := h
  have hRc := ((hP.mem R).mp hpP).2.2
  obtain ⟨t, ht, -, hl⟩ := hRc.exists_length hRc.root m
  obtain ⟨F, hF, hFP, hFA, hs⟩ := hm t (hRG ht) hl
  have hcut := hP.cut_mem hpP ht
  exact ⟨_, hF, hFA, _, hcut, (hle _ _).mpr ⟨hcut, hpP, natSet_mono (cut_subset R t)⟩,
    (hle _ _).mpr ⟨hcut, hFP, natSet_mono (cut_subset_of hP hpP hRG ht hs)⟩⟩

/-- A condition whose restrictions to long nodes lie in the dense sets of the submodel is
generic. -/
theorem generic_of_fusion (hP : IsCodes V W x Z Q.P)
    (hle : ∀ p q, Q.Le p q ↔ p ∈ Q.P ∧ q ∈ Q.P ∧ p ⊆ q) {G : Set ℕ} (hG : natSet G ∈ Q.P)
    (h : ∀ D ∈ N, D ⊆ Q.P → Q.IsDense D → ∃ m, ∀ t ∈ treeOf G, m ≤ t.length →
      ∃ F ∈ reals N, natSet F ∈ D ∧ restrict (treeOf G) t ⊆ treeOf F) :
    IsNGenericIn W Q N (natSet G) := by
  refine ⟨hG, fun D hD hDP hd p hp ↦ ?_⟩
  obtain ⟨a, ha, haD, hc⟩ := compatible_of_fusion hP hle (N := N) (A := fun a ↦ a ∈ D) (by
    obtain ⟨m, hm⟩ := h D hD hDP hd
    refine ⟨m, fun t ht hl ↦ ?_⟩
    obtain ⟨F, hF, hFD, hs⟩ := hm t ht hl
    exact ⟨F, hF, hDP hFD, hFD, hs⟩) hp
  exact ⟨a, ZFSet.mem_inter.mpr ⟨haD, ha⟩, hc⟩

/-- All sets in a countable submodel are listed by a function in the model. -/
theorem exists_listing (hm : ArithModel W θ N) : ∃ e ∈ W, IsFunction e ∧
    (∀ k : ℕ, ∃ D ∈ N, ZFSet.pair (zfNat k) D ∈ e) ∧
      ∀ D ∈ N, ∃ k : ℕ, ZFSet.pair (zfNat k) D ∈ e := by
  exact exists_listing_of hm.model.elem.1 hm.model.elem.2.1 hm.prim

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

/-- **Generic conditions with additional requirements.** For each member `D` of the submodel,
the step must meet `A D` together with any definable dense set in the submodel. The relation
`A` itself need only be definable in the ambient model. -/
theorem exists_generic_meeting (h : IsGround V ι r U) (hc : Catching V W U)
    (hm : ArithModel W θ N) (hr : r ∈ N) (h1 : aleph1In V ∈ N) (hPV : powersetIn V ZFSet.omega ∈ N)
    (hY : Y ∈ W) (hP : IsCodes V W (points V U) (indices V Y) Q.P)
    (hle : ∀ p q, Q.Le p q ↔ p ∈ Q.P ∧ q ∈ Q.P ∧ p ⊆ q) (hPN : Q.P ∈ N) (hLN : Q.le ∈ N)
    {A : ZFSet.{u} → ZFSet.{u} → Prop} (hA : Definable2 W A)
    (hstep : ∀ {S z z' f e e' b}, Lists V W N Q.P (points V U) (indices V Y) S z z' f e e' b →
      ∀ k s, CodeCarries V Q.P S z f b k s → ∀ D ∈ N, ∀ K : ZFSet.{u} → Prop,
        BDef N (fun ρ ↦ K (ρ 1)) → (∀ p ∈ Q.P, ∃ p' ∈ Q.P, p' ⊆ p ∧ K p') →
          ∃ c a u, StepTo V Q.P S z z' f e b k s c a u ∧ K (natSet (row b c)) ∧
            A D (natSet (row b c)))
    {p : ZFSet.{u}} (hp : p ∈ Q.P) (hpN : p ∈ N) :
    ∃ q, Q.Le q p ∧ IsNGenericIn W Q N q ∧
      ∀ D ∈ N, ∀ y, Q.Le y q → ∃ a ∈ N, A D a ∧ Q.Compat y a := by
  have hne := hm.nonempty
  have hPW := hm.model.trans hPN
  have hLW := hm.model.trans hLN
  obtain ⟨l, hl, hlf, hlN, hls⟩ := exists_listing hm
  let R (k F : ZFSet.{u}) : Prop := ∀ D ∈ N, ZFSet.pair k D ∈ l →
    (D ⊆ Q.P → Q.IsDense D → F ∈ D) ∧ A D F
  have hNW : N ∈ W := hm.model.elem.1
  have hR : Definable2 W R := by
    unfold R ForcingPoset.IsDense ForcingPoset.Le
    zfdef [hA]
  obtain ⟨G₀, rfl⟩ := exists_natSet (hP.omega p hp)
  obtain ⟨G, -, hGP, hGG, hk⟩ := exists_fusion_of_steps h hc hm hr h1 hPV hY hP hPN
    (R := fun k F ↦ R (zfNat k) (natSet F)) (fun b hb ↦ ar_definable hR hb) (by
      intro S z z' f e e' b hL j k s hs
      obtain ⟨D, hD, hjD⟩ := hlN j
      obtain ⟨K, hK, hd, ht⟩ : ∃ K : ZFSet.{u} → Prop, BDef N (fun ρ ↦ K (ρ 1)) ∧
          (∀ p ∈ Q.P, ∃ p' ∈ Q.P, p' ⊆ p ∧ K p') ∧
          (∀ p, K p → D ⊆ Q.P → Q.IsDense D → p ∈ D) := by
        by_cases hd : D ⊆ Q.P ∧ Q.IsDense D
        · refine ⟨fun p ↦ p ∈ D, by bdef hne, fun p hp ↦ ?_, fun _ h _ _ ↦ h⟩
          obtain ⟨d, hdD, hdp⟩ := hd.2 p hp
          exact ⟨d, hd.1 hdD, ((hle _ _).mp hdp).2.2, hdD⟩
        · exact ⟨fun p ↦ p = p, by bdef hne, fun p hp ↦ ⟨p, hp, fun _ h ↦ h, rfl⟩,
            fun _ _ h₁ h₂ ↦ (hd ⟨h₁, h₂⟩).elim⟩
      obtain ⟨c, a, u, hcu, hκ, h₂⟩ := hstep hL k s hs D hD K hK hd
      refine ⟨c, a, u, hcu, fun D' _ hjD' ↦ ?_⟩
      obtain rfl := hlf.2 _ _ _ hjD hjD'
      exact ⟨ht _ hκ, h₂⟩) hpN hp
  refine ⟨_, (hle _ _).mpr ⟨hGP, hp, natSet_mono hGG⟩, ⟨hGP, fun D hD hDP hd y hy ↦ ?_⟩,
    fun D hD y hy ↦ ?_⟩
  · obtain ⟨k, hkD⟩ := hls D hD
    obtain ⟨a, ha, hR, hc⟩ := compatible_of_fusion hP hle (A := R (zfNat k)) (hk k) hy
    exact ⟨_, ZFSet.mem_inter.mpr ⟨(hR D hD hkD).1 hDP hd, ha⟩, hc⟩
  · obtain ⟨k, hkD⟩ := hls D hD
    obtain ⟨a, ha, hR, hc⟩ := compatible_of_fusion hP hle (A := R (zfNat k)) (hk k) hy
    exact ⟨a, ha, (hR D hD hkD).2, hc⟩

/-- **There are generic conditions for submodels which contain the parameters.** -/
theorem exists_generic_condition (h : IsGround V ι r U) (hc : Catching V W U)
    (hm : ArithModel W θ N) (hr : r ∈ N) (h1 : aleph1In V ∈ N) (hPV : powersetIn V ZFSet.omega ∈ N)
    (hY : Y ∈ W) (hP : IsCodes V W (points V U) (indices V Y) Q.P)
    (hle : ∀ p q, Q.Le p q ↔ p ∈ Q.P ∧ q ∈ Q.P ∧ p ⊆ q) (hPN : Q.P ∈ N) (hLN : Q.le ∈ N)
    {p : ZFSet.{u}} (hp : p ∈ Q.P) (hpN : p ∈ N) : ∃ q, Q.Le q p ∧ IsNGenericIn W Q N q := by
  obtain ⟨q, hq, hg, -⟩ := exists_generic_meeting h hc hm hr h1 hPV hY hP hle hPN hLN
    (A := fun _ a ↦ a = a) (by zfdef) (by
      intro S z z' f e e' b hL k s hs D hD K hK hd
      obtain ⟨c, a, u, hcu, ht⟩ := hs.exists_stepTo hm hP hPN hPV hL hK hd
      exact ⟨c, a, u, hcu, ht, rfl⟩) hp hpN
  exact ⟨q, hq, hg⟩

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
