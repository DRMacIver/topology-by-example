/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.ProperIteration.Stages
import TopologyByExample.Forcing.MixedIteration.Souslin
import all TopologyByExample.Forcing.Examples.MartinAxiomConsequences

/-!
# Destroying Souslin trees in a countable support iteration

Over a model of the continuum hypothesis, let the iterands of a countable support iteration of
length `ω₂` satisfy the isomorphism condition. A Souslin tree of the last model is coded by a
relation on `ω₁`, so it belongs to an earlier model, where it is also a Souslin tree. If cofinally
many iterands destroy all Souslin trees of the models over which they are forced, then the last
model has none.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.ProperIteration

open TransitiveModel

/-- No Souslin tree of the model is a Souslin tree in a generic extension by the poset. -/
def DestroysSouslinTrees (N : CTM.{u}) (Q : ForcingPoset N.carrier) : Prop :=
  ∀ H (hH : IsGeneric Q H), ∀ T ∈ N.carrier, IsBinarySouslinTreeIn N.carrier T →
    ¬ IsBinarySouslinTreeIn (N.extend Q hH).carrier T

variable {M : CTM.{u}}

/-- The iterand at stage `β` destroys the Souslin trees of every model of that stage. -/
def DestroysSouslinTreesAt {κ : ZFSet.{u}} (spec : CSIterSpec M κ) (β : ZFSet.{u}) : Prop :=
  ∀ (hβ : β ∈ κ) K (hK : IsGeneric (csIterPoset M spec (ZFSet.mem_insert_of_mem _ hβ)) K),
    DestroysSouslinTrees (M.extend _ hK) ((csIterStageQ M spec hβ).eval hK)

section CHStages

variable {spec : CSIterSpec M (aleph2In M.carrier)} {G : Set ZFSet.{u}}
  (hAll : CHStages spec) (hG : IsGeneric (csIterPoset M spec (ZFSet.mem_insert _ _)) G)

include hAll

/-- A Souslin tree of the last model is a Souslin tree in the models of all late enough stages. -/
theorem CHStages.exists_stage_souslinTree {T : ZFSet.{u}} (hTN : T ∈ (M.extend _ hG).carrier)
    (hT : IsBinarySouslinTreeIn (M.extend _ hG).carrier T) :
    ∃ β ∈ aleph2In M.carrier, ∀ (α : ZFSet.{u}) (hα : α ∈ aleph2In M.carrier), β ⊆ α →
      T ∈ (M.extend _ (generic_upTo hG hα)).carrier ∧
      IsBinarySouslinTreeIn (M.extend _ (generic_upTo hG hα)).carrier T := by
  let N := (M.extend _ hG).carrier
  have hNT : TransitiveModel N := (M.extend _ hG).model
  let w := aleph1In M.carrier
  have hw : w ∈ M.carrier := aleph1In_mem
  have hsN : M.carrier ⊆ N := subset_genericExtension _ hG.one_mem
  have h1 : aleph1In N = w := hAll.alephNatIn_eq hG 1
  have h2w : zfNat.{u} 2 ⊆ w := fun x hx ↦ omega_subset_aleph1In
    (isOrdinal_omega.isTransitive _ (zfNat_mem_omega 2) hx)
  have hdd : ZFSet.prod w (zfNat 2) ∈ M.carrier :=
    prod_mem hw (trans omega_mem (zfNat_mem_omega 2))
  -- code the entries of the nodes by countable ordinals
  obtain ⟨c, hc, hcf, hci⟩ : HasInjectionIn M.carrier (ZFSet.prod w (zfNat 2)) w :=
    hasInjectionIn_trans hdd (prod_mem hw hw) hw
      (hasInjectionIn_of_subset hdd fun z hz ↦ by
        obtain ⟨a, ha, b, hb, rfl⟩ := ZFSet.mem_prod.mp hz
        exact ZFSet.pair_mem_prod.mpr ⟨ha, h2w hb⟩)
      (hasInjectionIn_card_prod_self hw isCardinalIn_aleph1In omega_subset_aleph1In)
  obtain ⟨h0, hTi⟩ := souslinTree_empty_and_inj hTN hT
  obtain ⟨π, hπ, hπf, hπs⟩ := hasSurjectionIn_of_hasInjectionIn hTN aleph1In_mem h0 hTi
  rw [h1] at hπf hπs
  have hπi := isFunction_of_isFunc hπf
  have hTw {t : ZFSet.{u}} (ht : t ∈ T) : t ⊆ ZFSet.prod w (zfNat 2) := fun z hz ↦ by
    obtain ⟨α, hα, htf⟩ := hT.1 t ht
    obtain ⟨a, ha, b, hb, rfl⟩ := ZFSet.mem_prod.mp (htf.1 hz)
    exact ZFSet.pair_mem_prod.mpr ⟨
      isOrdinal_aleph1In.isTransitive _ (show α ∈ w from h1 ▸ hα) ha, hb⟩
  let R (ξ η : ZFSet.{u}) := ∃ t ∈ T, ZFSet.pair ξ t ∈ π ∧ ∃ z ∈ t, ZFSet.pair z η ∈ c
  have hR : Definable2 N R :=
    ((PureDelta0.bex 2 ((PureDelta0.pair_mem 1 0 4).and (PureDelta0.bex 0
      (PureDelta0.pair_mem 0 3 6)))).toDefinable2 (M := N) [T, π, c]
      (by simp [show T ∈ N from hTN, show π ∈ N from hπ, hsN hc])).of_iff fun _ _ ↦ Iff.rfl
  let X := ZFSet.pairSep R w w
  have hXmem {ξ η : ZFSet.{u}} : ZFSet.pair ξ η ∈ X ↔ ξ ∈ w ∧ η ∈ w ∧ R ξ η := by
    rw [ZFSet.mem_pairSep]
    exact ⟨fun ⟨a, ha, b, hb, he, h⟩ ↦ by
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
      exact ⟨ha, hb, h⟩, fun ⟨ha, hb, h⟩ ↦ ⟨ξ, ha, η, hb, rfl, h⟩⟩
  obtain ⟨β, hβ, hβX⟩ := exists_stage_of_subset hAll.aleph2CC hG (prod_mem hw hw)
    (hasInjectionIn_card_prod_self hw isCardinalIn_aleph1In omega_subset_aleph1In)
    (pairSep_mem (M := N) hR (hsN hw) (hsN hw)) fun z hz ↦ by
      obtain ⟨a, ha, b, hb, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
      exact ZFSet.pair_mem_prod.mpr ⟨ha, hb⟩
  refine ⟨β, hβ, fun α hα hβα ↦ ?_⟩
  have hK := generic_upTo hG hα
  let K := (M.extend _ hK).carrier
  have hKT : TransitiveModel K := (M.extend _ hK).model
  have hsK : M.carrier ⊆ K := subset_genericExtension _ hK.one_mem
  have hKN : K ⊆ N := upTo_subset hG hα
  have hXK : X ∈ K := hβX α hα hβα
  -- recover the nodes from their codes
  let S (t ξ : ZFSet.{u}) := ∀ z ∈ ZFSet.prod w (zfNat 2),
    z ∈ t ↔ ∃ η ∈ w, ZFSet.pair z η ∈ c ∧ ZFSet.pair ξ η ∈ X
  have hnode {ξ t z : ZFSet.{u}} (ht : ZFSet.pair ξ t ∈ π) (hz : z ∈ ZFSet.prod w (zfNat 2)) :
      z ∈ t ↔ ∃ η ∈ w, ZFSet.pair z η ∈ c ∧ ZFSet.pair ξ η ∈ X := by
    obtain ⟨hξ, htT⟩ := ZFSet.pair_mem_prod.mp (hπf.1 ht)
    constructor
    · intro hzt
      obtain ⟨η, hη, -⟩ := hcf.2 z hz
      have hηw := (ZFSet.pair_mem_prod.mp (hcf.1 hη)).2
      exact ⟨η, hηw, hη, hXmem.mpr ⟨hξ, hηw, t, htT, ht, z, hzt, hη⟩⟩
    · rintro ⟨η, hηw, hη, h⟩
      obtain ⟨-, -, t', ht'T, ht', z', hz', hη'⟩ := hXmem.mp h
      obtain rfl := hπi.2 _ _ _ ht ht'
      exact hci z hz z' (hTw ht'T hz') η hηw hη hη' ▸ hz'
  have hTK : T ∈ K := by
    have hpow := powersetIn_mem (M := K) (hsK hdd)
    have he : T = ZFSet.sep (fun t ↦ ∃ ξ ∈ w, S t ξ)
        (powersetIn K (ZFSet.prod w (zfNat 2))) := by
      ext t
      rw [ZFSet.mem_sep, mem_powersetIn (hsK hdd)]
      constructor
      · intro ht
        obtain ⟨ξ, hξ, hξt⟩ := hπs t ht
        have hn := fun z hz ↦ hnode (z := z) hξt hz
        refine ⟨⟨?_, hTw ht⟩, ξ, hξ, hn⟩
        have he : t = ZFSet.sep (fun z ↦ ∃ η ∈ w, ZFSet.pair z η ∈ c ∧ ZFSet.pair ξ η ∈ X)
            (ZFSet.prod w (zfNat 2)) := ZFSet.ext fun z ↦ by
          rw [ZFSet.mem_sep]
          exact ⟨fun h ↦ ⟨hTw ht h, (hn z (hTw ht h)).mp h⟩, fun h ↦ (hn z h.1).mpr h.2⟩
        rw [he]
        exact sep_mem_of_definable (((PureDelta0.bex 1 ((PureDelta0.pair_mem 1 0 3).and
          (PureDelta0.pair_mem 4 0 5))).toDefinable1 (M := K) [w, c, ξ, X]
          (by simp [hsK hw, hsK hc, hsK (trans hw hξ), hXK])).of_iff fun _ _ ↦ Iff.rfl) (hsK hdd)
      · rintro ⟨⟨-, ht⟩, ξ, hξ, h⟩
        obtain ⟨t', ht', -⟩ := hπf.2 ξ hξ
        have ht'T := (ZFSet.pair_mem_prod.mp (hπf.1 ht')).2
        have : t = t' := ZFSet.ext fun z ↦
          ⟨fun hz ↦ (hnode ht' (ht hz)).mpr ((h z (ht hz)).mp hz),
            fun hz ↦ (h z (hTw ht'T hz)).mpr ((hnode ht' (hTw ht'T hz)).mp hz)⟩
        exact this ▸ ht'T
    rw [he]
    have hS : PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦ ∃ ξ ∈ ρ 1, ∀ z ∈ ρ 2, z ∈ ρ 0 ↔
        ∃ η ∈ ρ 1, ZFSet.pair z η ∈ ρ 3 ∧ ZFSet.pair ξ η ∈ ρ 4) :=
      PureDelta0.bex 1 (PureDelta0.ball 3 ((PureDelta0.mem 0 2).iff (PureDelta0.bex 3
        ((PureDelta0.pair_mem 1 0 6).and (PureDelta0.pair_mem 2 0 7)))))
    exact sep_mem_of_definable ((hS.toDefinable1 (M := K) [w, ZFSet.prod w (zfNat 2), c, X]
      (by simp [hsK hw, hsK hdd, hsK hc, hXK])).of_iff fun _ _ ↦ Iff.rfl) hpow
  have h1K : aleph1In K = w := iter_aleph1 hAll.proper (ZFSet.mem_insert_of_mem _ hα) hK
  exact ⟨hTK, IsBinarySouslinTreeIn.anti hKN (h1.trans h1K.symm) hT⟩

/-- If cofinally many iterands destroy all Souslin trees of their models, then the last model has
no Souslin tree. -/
theorem CHStages.not_existsBinarySouslinTreeIn
    (hd : ∀ α ∈ aleph2In M.carrier, ∃ β ∈ aleph2In M.carrier, α ⊆ β ∧
      DestroysSouslinTreesAt spec β) :
    ¬ ExistsBinarySouslinTreeIn (M.extend _ hG).carrier := by
  rintro ⟨T, hTN, hT⟩
  obtain ⟨α, hα, h⟩ := hAll.exists_stage_souslinTree hG hTN hT
  obtain ⟨β, hβ, hαβ, hdβ⟩ := hd α hα
  obtain ⟨hTK, hTS⟩ := h β hβ hαβ
  have hK := generic_upTo hG hβ
  obtain ⟨H, hH, hsub⟩ := exists_step hG hβ
  have : TransitiveModel (M.extend _ hK).carrier := (M.extend _ hK).model
  have : TransitiveModel ((M.extend _ hK).extend _ hH).carrier :=
    ((M.extend _ hK).extend _ hH).model
  have h1 := proper_preserves_aleph1 (M.extend _ hK) _ (hAll.proper β hβ _ hK) hH
  have h2 := iter_aleph1 hAll.proper (ZFSet.mem_insert_of_mem _ hβ) hK
  have h3 := iter_aleph1 hAll.proper (ZFSet.mem_insert _ _) hG
  exact hdβ hβ _ hK H hH T hTK hTS
    (IsBinarySouslinTreeIn.anti hsub (h3.trans (h1.trans h2).symm) hT)

end CHStages

section AllPic

variable {spec : CSIterSpec M (aleph2In M.carrier)} {G : Set ZFSet.{u}}
  (hAll : AllPic spec) (hCH : CHIn M.carrier)
  (hG : IsGeneric (csIterPoset M spec (ZFSet.mem_insert _ _)) G)

include hAll hCH

/-- A Souslin tree of the last model is a Souslin tree in the models of all late enough stages. -/
theorem AllPic.exists_stage_souslinTree {T : ZFSet.{u}} (hTN : T ∈ (M.extend _ hG).carrier)
    (hT : IsBinarySouslinTreeIn (M.extend _ hG).carrier T) :
    ∃ β ∈ aleph2In M.carrier, ∀ (α : ZFSet.{u}) (hα : α ∈ aleph2In M.carrier), β ⊆ α →
      T ∈ (M.extend _ (generic_upTo hG hα)).carrier ∧
      IsBinarySouslinTreeIn (M.extend _ (generic_upTo hG hα)).carrier T :=
  (hAll.chStages hCH).exists_stage_souslinTree hG hTN hT

/-- If cofinally many iterands destroy all Souslin trees of their models, then the last model has
no Souslin tree. -/
theorem AllPic.not_existsBinarySouslinTreeIn
    (hd : ∀ α ∈ aleph2In M.carrier, ∃ β ∈ aleph2In M.carrier, α ⊆ β ∧
      DestroysSouslinTreesAt spec β) :
    ¬ ExistsBinarySouslinTreeIn (M.extend _ hG).carrier :=
  (hAll.chStages hCH).not_existsBinarySouslinTreeIn hG hd

end AllPic

end TopologyByExample.Forcing.ProperIteration
