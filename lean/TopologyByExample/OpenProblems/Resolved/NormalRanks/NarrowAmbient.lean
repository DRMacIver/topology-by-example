/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.NormalRanks.NarrowBasic
public import TopologyByExample.Forcing.Ambient.Ordinals
public import TopologyByExample.OpenProblems.Resolved.NormalRanks.Principle

/-!
# The small-set principle in the universe of sets

Read the ordinals and subsets in the internal principle using the
order isomorphism with the elements of a von Neumann ordinal.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing.Narrow

open ZFSet TransitiveModel

open scoped Cardinal

private abbrev V := (Set.univ : Set ZFSet.{0})
private abbrev μ := Cardinal.aleph (Ordinal.omega0 : Ordinal.{0})
private abbrev succOrd := (Order.succ μ).ord

private theorem width_univ : width V = μ.ord.toZFSet := by
  rw [width, alephOmegaIn_univ, μ, Cardinal.ord_aleph]

private theorem height_univ : height V = succOrd.toZFSet := by
  rw [height, cardSuccIn_univ, width_univ, Ordinal.card_toZFSet, Cardinal.card_ord]

private theorem gch_iff :
    HasInjectionIn V (powersetIn V (width V)) (height V) ↔ 2 ^ μ = Order.succ μ := by
  rw [hasInjectionIn_univ_iff, powersetIn_univ, ZFSet.card_powerset, width_univ,
    height_univ, succOrd, Ordinal.card_toZFSet, Cardinal.card_ord, Ordinal.card_toZFSet,
    Cardinal.card_ord]
  exact ⟨fun h ↦ h.antisymm (Order.succ_le_of_lt (Cardinal.cantor μ)), fun h ↦ h.le⟩

private theorem small_univ {s : ZFSet.{0}} : Small V s ↔ s.card < μ := by
  rw [Small, width_univ]
  constructor
  · rintro ⟨i, hi, hinj⟩
    obtain ⟨o, ho, rfl⟩ := Ordinal.mem_toZFSet_iff.mp hi
    rw [hasInjectionIn_univ_iff, Ordinal.card_toZFSet] at hinj
    exact hinj.trans_lt (Cardinal.lt_ord.mp ho)
  intro hs
  refine ⟨s.card.ord.toZFSet, Ordinal.toZFSet_mem_toZFSet_iff.mpr
    (Cardinal.lt_ord.mpr (by rwa [Cardinal.card_ord])), ?_⟩
  rw [hasInjectionIn_univ_iff, Ordinal.card_toZFSet, Cardinal.card_ord]

private theorem hits_univ {o : Ordinal.{0}} {p : ZFSet.{0}} {F : o.ToType → Set o.ToType}
    (hf : ∀ a, apply p (toZFSetOrderIso o a) = setEquivSubset o (F a)) (δ : o.ToType) :
    Hits V p (toZFSetOrderIso o δ) ↔ ∃ A : Set o.ToType,
      A ⊆ Set.Iio δ ∧ (∀ γ < δ, ∃ β ∈ A, γ ≤ β) ∧ (∀ β ∈ A, ∀ γ ∈ A, γ < β → γ ∈ F β) := by
  have hsub := (isOrdinal_toZFSet o).subset_of_mem (toZFSetOrderIso o δ).property
  constructor
  · rintro ⟨S, _, hs, hc, he⟩
    let A := (setEquivSubset o).symm ⟨S, hs.trans hsub⟩
    have ha : (setEquivSubset o A : ZFSet.{0}) = S :=
      congrArg Subtype.val ((setEquivSubset o).apply_symm_apply _)
    have mem (a) : a ∈ A ↔ (toZFSetOrderIso o a : ZFSet.{0}) ∈ S := by
      rw [← ha, toZFSetOrderIso_mem_setEquivSubset_iff]
    refine ⟨A, fun a h ↦ toZFSetOrderIso_mem_iff.mp (hs ((mem a).mp h)),
      fun γ hγ ↦ ?_, fun β hβ γ hγ hlt ↦ ?_⟩
    · obtain ⟨b, hb, h⟩ := hc _ (toZFSetOrderIso_mem_iff.mpr hγ)
      obtain ⟨β, rfl⟩ := exists_toZFSetOrderIso_eq (hsub (hs hb))
      exact ⟨β, (mem β).mpr hb, toZFSetOrderIso_subset_iff.mp h⟩
    have h := he _ ((mem β).mp hβ) _ ((mem γ).mp hγ) (toZFSetOrderIso_mem_iff.mpr hlt)
    rwa [hf, toZFSetOrderIso_mem_setEquivSubset_iff] at h
  rintro ⟨A, hA, hc, he⟩
  refine ⟨setEquivSubset o A, Set.mem_univ _, fun z hz ↦ ?_, fun z hz ↦ ?_,
    fun b hb a ha hab ↦ ?_⟩
  · obtain ⟨β, hβ, rfl⟩ := mem_setEquivSubset.mp hz
    exact toZFSetOrderIso_mem_iff.mpr (hA hβ)
  · obtain ⟨γ, rfl⟩ := exists_toZFSetOrderIso_eq (hsub hz)
    obtain ⟨β, hβ, h⟩ := hc γ (toZFSetOrderIso_mem_iff.mp hz)
    exact ⟨_, toZFSetOrderIso_mem_setEquivSubset_iff.mpr hβ, toZFSetOrderIso_subset_iff.mpr h⟩
  obtain ⟨β, hβ, rfl⟩ := mem_setEquivSubset.mp hb
  obtain ⟨γ, hγ, rfl⟩ := mem_setEquivSubset.mp ha
  rw [hf, toZFSetOrderIso_mem_setEquivSubset_iff]
  exact he β hβ γ hγ (toZFSetOrderIso_mem_iff.mp hab)

theorem inModel_univ_iff : InModel (Set.univ : Set ZFSet.{0}) ↔ Principle := by
  unfold InModel Principle
  dsimp only
  apply and_congr gch_iff
  rw [height_univ, powersetIn_univ]
  constructor
  · rintro ⟨p, _, hu, hp⟩
    let F (a : succOrd.ToType) := (setEquivSubset succOrd).symm
      ⟨apply p (toZFSetOrderIso succOrd a), mem_powerset.mp
        (apply_mem_codomain hu (toZFSetOrderIso succOrd a).property)⟩
    have hf (a) : apply p (toZFSetOrderIso succOrd a) = setEquivSubset succOrd (F a) := by
      symm
      exact congrArg Subtype.val ((setEquivSubset succOrd).apply_symm_apply _)
    refine ⟨F, fun a ↦ ?_, fun a ↦ (hits_univ hf a).mp
      (hp _ (toZFSetOrderIso succOrd a).property).2⟩
    have hs := small_univ.mp (hp _ (toZFSetOrderIso succOrd a).property).1
    rwa [hf, card_setEquivSubset] at hs
  rintro ⟨F, hs, hc⟩
  let f (x : succOrd.toZFSet) : ZFSet.{0} :=
    setEquivSubset succOrd (F ((toZFSetOrderIso succOrd).symm x))
  have hf (a) : apply (funGraph _ f) (toZFSetOrderIso succOrd a) =
      setEquivSubset succOrd (F a) := by
    rw [apply_funGraph f (toZFSetOrderIso succOrd a).property]
    simp only [f, Subtype.coe_eta, OrderIso.symm_apply_apply]
  refine ⟨funGraph _ f, Set.mem_univ _,
    isFunc_funGraph fun _ ↦ mem_powerset.mpr (setEquivSubset _ _).property, fun δ hδ ↦ ?_⟩
  obtain ⟨a, rfl⟩ := exists_toZFSetOrderIso_eq hδ
  refine ⟨?_, (hits_univ hf a).mpr (hc a)⟩
  rw [small_univ, hf, card_setEquivSubset]
  exact hs a

end TopologyByExample.Forcing.Narrow
