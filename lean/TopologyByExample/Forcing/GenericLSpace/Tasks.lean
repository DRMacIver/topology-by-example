/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.GenericLSpace.Reading
public import TopologyByExample.Forcing.GenericLSpace.TreeReflect
import TopologyByExample.Forcing.CompactLSpaces.Transfer
import TopologyByExample.Forcing.PartitionForcing.Definability
import TopologyByExample.Forcing.Precaliber.Toolkit
import TopologyByExample.Forcing.MixedIteration.Basic
import TopologyByExample.Forcing.QSetIteration.SeparatingPoset

/-!
# Lists of tasks and exhaustions

The pairs of a countable ordinal and a finite set of smaller ordinals can be listed in type `ω₁`,
and each countable ordinal is the union of an increasing sequence of finite sets. Both facts hold in
each transitive model, and the lists keep their properties in extensions with the same `ω₁`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.GenericLSpace

open TransitiveModel Runs PPointLimit TreePoset PartitionTight SubOstaszewski
  TopologyByExample.Forcing.CompactLSpaces

variable {V W : Set ZFSet.{u}} [TransitiveModel V] [TransitiveModel W] {A F p e a : ZFSet.{u}}

theorem finPart_mono (hVW : V ⊆ W) (h1 : aleph1In W = aleph1In V)
    (h : FinPart V (aleph1In V) ZFSet.omega a) : FinPart W (aleph1In W) ZFSet.omega a := by
  obtain ⟨h, n, hn, f, hf, hi⟩ := h
  exact ⟨h1 ▸ h, n, hn, f, hVW hf, hi⟩

theorem finPart_ground (h1 : aleph1In W = aleph1In V) (ha : a ∈ W)
    (h : FinPart W (aleph1In W) ZFSet.omega a) :
    a ∈ V ∧ FinPart V (aleph1In V) ZFSet.omega a := by
  have h := finSets_congr h1 ▸ (finPart_iff ha).mp h
  have haV := trans finSets_mem h
  exact ⟨haV, (finPart_iff haV).mpr h⟩

/-- Lists of tasks keep their properties in extensions with the same `ω₁`. -/
theorem IsTasks.mono (h : IsTasks V A p) (hVW : V ⊆ W) (h1 : aleph1In W = aleph1In V) :
    IsTasks W A p where
  exists_index d hd a ha hf hs := by
    obtain ⟨haV, hf⟩ := finPart_ground h1 ha hf
    rw [h1] at hd ⊢
    exact h.exists_index d hd a haV hf hs
  unique := h.unique
  total ξ hξ := by
    obtain ⟨d, hd, a, ha, hf, hp⟩ := h.total ξ (h1 ▸ hξ)
    exact ⟨d, h1 ▸ hd, a, ha, finPart_mono hVW h1 hf, hp⟩
  late_index := by rw [h1]; exact h.late_index
  late_level := by rw [h1]; exact h.late_level

/-- Exhaustions keep their properties in extensions with the same `ω₁`. -/
theorem IsExhaustion.mono_model (h : IsExhaustion V F e) (h1 : aleph1In W = aleph1In V) :
    IsExhaustion W F e where
  mono := h.mono
  cover c hc hf := by
    obtain ⟨hcV, hf⟩ := finPart_ground h1 hc hf
    exact h.cover c hcV hf
  le := h.le
  finite := h.finite

/-- Each countable ordinal has an exhaustion. -/
theorem exists_exhaustion (he : e ∈ aleph1In V) : ∃ F ∈ V, IsExhaustion V F e := by
  have hE := (isLimitOrdinal_aleph1In (M := V)).2.2 e he
  have hEV := trans aleph1In_mem hE
  have hω := omega_mem (M := V)
  obtain ⟨i, hi, hif, hinj⟩ := isCountableIn_of_mem_aleph1In hE
  have hF {m x : ZFSet.{u}} : ZFSet.pair m x ∈ ZFSet.pairSep
      (fun m x ↦ ∃ k ∈ m, ZFSet.pair x k ∈ i) ZFSet.omega (insert e e) ↔
        m ∈ ZFSet.omega ∧ x ∈ insert e e ∧ ∃ k ∈ m, ZFSet.pair x k ∈ i := by
    rw [Filling.pair_mem_pairSep]
  refine ⟨_, pairSep_mem (P := fun m x ↦ ∃ k ∈ m, ZFSet.pair x k ∈ i)
    (by zfdef) hω hEV, ⟨fun m _ m' hm' hs x hx ↦ ?_, fun c hcV hc ↦ ?_, fun m _ x hx ↦ ?_,
      fun m hm ↦ ?_⟩⟩
  · obtain ⟨-, hx, k, hk, h⟩ := hF.mp hx
    exact hF.mpr ⟨hm', hx, k, hs hk, h⟩
  · have hf := (mem_finSets.mp ((finPart_iff hcV).mp hc)).2
    have h (x) (hx : x ∈ insert e e) : ∃ k : ℕ, ZFSet.pair x (zfNat k) ∈ i := by
      obtain ⟨k, hk, -⟩ := hif.2 x hx
      obtain ⟨k, rfl⟩ := mem_omega_iff.mp (ZFSet.pair_mem_prod.mp (hif.1 hk)).2
      exact ⟨k, hk⟩
    choose! g hg using h
    obtain ⟨N, hN⟩ := (hf.image g).bddAbove
    refine ⟨_, zfNat_mem_omega (N + 1), fun x hx hxe ↦ hF.mpr ⟨zfNat_mem_omega _, ?_, _,
      zfNat_mem_iff.mpr (Nat.lt_succ_of_le (hN ⟨x, hx, rfl⟩)), hg x ?_⟩⟩ <;>
    exact ZFSet.mem_insert_iff.mpr hxe.symm
  · exact (ZFSet.mem_insert_iff.mp (hF.mp hx).2.1).symm
  · obtain ⟨m, rfl⟩ := mem_omega_iff.mp hm
    have h (k : ℕ) : {x | x ∈ insert e e ∧ ZFSet.pair x (zfNat k) ∈ i}.Finite :=
      Set.Subsingleton.finite fun x hx y hy ↦
        hinj x hx.1 y hy.1 _ (zfNat_mem_omega k) hx.2 hy.2
    refine ((Set.finite_lt_nat m).biUnion fun k _ ↦ h k).subset fun x hx ↦ ?_
    obtain ⟨-, hx, k, hk, hxk⟩ := hF.mp hx
    obtain ⟨k, rfl⟩ := mem_omega_iff.mp (ZFSet.pair_mem_prod.mp (hif.1 hxk)).2
    exact Set.mem_biUnion (zfNat_mem_iff.mp hk) ⟨hx, hxk⟩

/-- Every transitive model has a list of tasks. -/
theorem exists_tasks : ∃ p ∈ V, IsTasks V (finSets V) p := by
  have hW := aleph1In_mem (M := V)
  have hc := isCardinalIn_aleph1In (M := V)
  have hω : ZFSet.omega.{u} ⊆ aleph1In V := omega_subset_aleph1In
  have hF := finSets_mem (N := V)
  have hT := prod_mem hW hF
  have hoW := isOrdinal_aleph1In (M := V)
  have hFi : HasInjectionIn V (finSets V) (aleph1In V) :=
    b3_hasInjectionIn_finSubsetsIn hW hW hc hω (hasInjectionIn_refl hW)
  obtain ⟨h, hh, hhf, hinj⟩ := hasInjectionIn_prod_of_bounds hW hc hω hW hF
    (hasInjectionIn_refl hW) hFi
  have hhn := isFunction_of_isFunc hhf
  let R (ξ d a : ZFSet.{u}) : Prop := (∀ x ∈ a, x ∈ d) ∧ ZFSet.pair (ZFSet.pair d a) ξ ∈ h
  let p := ZFSet.sep (fun z ↦ ∃ ξ ∈ aleph1In V, ∃ d ∈ aleph1In V, ∃ a ∈ finSets V,
    z = ZFSet.pair ξ (ZFSet.pair d a) ∧ (R ξ d a ∨
      (∀ d' ∈ aleph1In V, ∀ a' ∈ finSets V, ¬ R ξ d' a') ∧ d = ξ ∧ ∀ x ∈ a, x ≠ x))
        (ZFSet.prod (aleph1In V) (ZFSet.prod (aleph1In V) (finSets V)))
  have hp {ξ d a : ZFSet.{u}} : Tr p ξ d a ↔ ξ ∈ aleph1In V ∧ d ∈ aleph1In V ∧ a ∈ finSets V ∧
      (R ξ d a ∨ (∀ d' ∈ aleph1In V, ∀ a' ∈ finSets V, ¬ R ξ d' a') ∧ d = ξ ∧ ∀ x ∈ a, x ≠ x) := by
    refine ZFSet.mem_sep.trans ⟨?_, fun ⟨h1, h2, h3, h4⟩ ↦ ⟨ZFSet.pair_mem_prod.mpr ⟨h1,
      ZFSet.pair_mem_prod.mpr ⟨h2, h3⟩⟩, _, h1, _, h2, _, h3, rfl, h4⟩⟩
    rintro ⟨-, _, h1, _, h2, _, h3, he, h4⟩
    obtain ⟨rfl, he'⟩ := ZFSet.pair_inj.mp he
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he'
    exact ⟨h1, h2, h3, h4⟩
  have hRu {ξ d a d' a' : ZFSet.{u}} (h1 : R ξ d a) (h2 : R ξ d' a') : d = d' ∧ a = a' := by
    have h3 := ZFSet.pair_mem_prod.mp (hhf.1 h1.2)
    exact ZFSet.pair_inj.mp (hinj _ h3.1 _ (ZFSet.pair_mem_prod.mp (hhf.1 h2.2)).1 _ h3.2
      h1.2 h2.2)
  have hempty {a : ZFSet.{u}} (ha : ∀ x ∈ a, x ≠ x) : a = ∅ :=
    (ZFSet.eq_empty a).mpr fun x hx ↦ ha x hx rfl
  have hem : (∅ : ZFSet.{u}) ∈ finSets V :=
    mem_finSets.mpr ⟨fun x hx ↦ (ZFSet.notMem_empty x hx).elim, by simp⟩
  have hmodel (γ : ZFSet.{u}) (hγ : γ ∈ aleph1In V) : ∃ θ K, Model V θ K ∧ h ∈ K ∧
      γ ∈ Model.height V K ∧ finSets V ∈ K ∧
        ZFSet.prod (aleph1In V) (finSets V) ∈ K := by
    obtain ⟨θ, K, hK, hl⟩ := exists_model_list (V := V)
      [h, γ, finSets V, ZFSet.prod (aleph1In V) (finSets V)]
      (by simp [hh, hF, hT, trans hW hγ])
    exact ⟨θ, K, hK, hl _ (by simp), mem_height (hl _ (by simp)) hγ, hl _ (by simp),
      hl _ (by simp)⟩
  refine ⟨p, sep_mem_of_definable (by zfdef) (prod_mem hW hT), ⟨fun d hd a ha hf hs ↦ ?_,
    fun ξ d a d' a' h1 h2 ↦ ?_, fun ξ hξ ↦ ?_, fun β hβ ↦ ?_, fun γ hγ ↦ ?_⟩⟩
  · have haF := (finPart_iff ha).mp hf
    obtain ⟨ξ, hξ, -⟩ := hhf.2 _ (ZFSet.pair_mem_prod.mpr ⟨hd, haF⟩)
    have hξW := (ZFSet.pair_mem_prod.mp (hhf.1 hξ)).2
    exact ⟨haF, ξ, hξW, hp.mpr ⟨hξW, hd, haF, .inl ⟨hs, hξ⟩⟩⟩
  · obtain ⟨-, hd, ha, h1⟩ := hp.mp h1
    obtain ⟨-, hd', ha', h2⟩ := hp.mp h2
    rcases h1 with h1 | ⟨h1, rfl, h3⟩
    · rcases h2 with h2 | ⟨h2, -⟩
      exacts [hRu h1 h2, (h2 _ hd _ ha h1).elim]
    · rcases h2 with h2 | ⟨-, rfl, h4⟩
      exacts [(h1 _ hd' _ ha' h2).elim, ⟨rfl, (hempty h3).trans (hempty h4).symm⟩]
  · by_cases hR : ∃ d ∈ aleph1In V, ∃ a ∈ finSets V, R ξ d a
    · obtain ⟨d, hd, a, ha, hR⟩ := hR
      exact ⟨d, hd, a, ha, (finPart_iff (trans hF ha)).mpr ha, hp.mpr ⟨hξ, hd, ha, .inl hR⟩⟩
    · push Not at hR
      exact ⟨ξ, hξ, ∅, hem, (finPart_iff (trans hF hem)).mpr hem, hp.mpr ⟨hξ, hξ, hem,
        .inr ⟨hR, rfl, fun x hx ↦ (ZFSet.notMem_empty x hx).elim⟩⟩⟩
  · obtain ⟨θ, K, hK, hhK, hβK, hFK, hTK⟩ := hmodel β hβ
    have hoK := hoW.mem hK.height_mem
    refine ⟨_, hK.height_mem, fun d hd hKd ξ hξ a hpa ↦ ?_⟩
    by_contra hβξ
    have hξK : ξ ∈ Model.height V K := by
      rcases (hoW.mem hξ).mem_trichotomous (hoW.mem hβ) with h1 | rfl | h1
      exacts [hoK.isTransitive.mem_trans h1 hβK, hβK, (hβξ h1).elim]
    suffices hdK : d ∈ Model.height V K from
      ZFSet.mem_irrefl _ (hoK.isTransitive.mem_trans hKd hdK)
    obtain ⟨-, -, ha, hR | ⟨-, rfl, -⟩⟩ := hp.mp hpa
    · have hξK := (ZFSet.mem_inter.mp hξK).1
      have hne : ∃ a, a ∈ K := ⟨_, hhK⟩
      obtain ⟨q, hq, hqK⟩ := hK.pick (sep_mem_model hK hTK
        (R := fun q ↦ ZFSet.pair q ξ ∈ h) (by bdef hne))
          ⟨_, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hd, ha⟩, hR.2⟩⟩
      obtain ⟨hqT, hqξ⟩ := ZFSet.mem_sep.mp hqK
      obtain rfl := hinj _ hqT _ (ZFSet.pair_mem_prod.mpr ⟨hd, ha⟩) _ hξ hqξ hR.2
      exact mem_height (hK.unpair hq).1 hd
    · exact hξK
  · obtain ⟨θ, K, hK, hhK, hγK, hFK, hTK⟩ := hmodel γ hγ
    have hoK := hoW.mem hK.height_mem
    refine ⟨_, hK.height_mem, fun ξ hξ hKξ d hd a hpa ↦ ?_⟩
    by_contra hγd
    have hdK : d ∈ Model.height V K := by
      rcases (hoW.mem hd).mem_trichotomous (hoW.mem hγ) with h1 | rfl | h1
      exacts [hoK.isTransitive.mem_trans h1 hγK, hγK, (hγd h1).elim]
    suffices hξK : ξ ∈ Model.height V K from
      ZFSet.mem_irrefl _ (hoK.isTransitive.mem_trans hKξ hξK)
    obtain ⟨-, -, ha, hR | ⟨-, rfl, -⟩⟩ := hp.mp hpa
    · have haK : a ∈ K := hK.finite_mem hhK (mem_finSets.mp ha).2 fun x hx ↦
        (ZFSet.mem_inter.mp (hoK.isTransitive.mem_trans (hR.1 x hx) hdK)).1
      have hqK := hK.pair (ZFSet.mem_inter.mp hdK).1 haK
      have hWK := hK.aleph1 hhK
      have hne : ∃ a, a ∈ K := ⟨_, hhK⟩
      obtain ⟨η, hη, hηK⟩ := hK.pick (sep_mem_model hK hWK
        (R := fun η ↦ ZFSet.pair (ZFSet.pair d a) η ∈ h) (by
          generalize ZFSet.pair d a = q at hqK
          bdef hne)) ⟨_, ZFSet.mem_sep.mpr ⟨hξ, hR.2⟩⟩
      obtain ⟨hηW, hηh⟩ := ZFSet.mem_sep.mp hηK
      obtain rfl := hhn.2 _ _ _ hηh hR.2
      exact mem_height hη hξ
    · exact hdK

end TopologyByExample.Forcing.GenericLSpace
