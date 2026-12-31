/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.FlipPoints.Project
public import TopologyByExample.Forcing.CoinChains.Bits

/-!
# Opposite bits with a common trace

Take a chain in the iterand meeting all the dense sets of the second
submodel. The two lower bounds give joint filters over the same prefix.
Each dense set in the first submodel has a witness common to both filters.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

universe u

namespace TopologyByExample.Forcing.FlipPoints

open TransitiveModel CSIter PPointLimit NoNewReals

variable {M : CTM.{u}} {κ : ZFSet.{u}} {S : CSIterSpec M κ}
  {c b p K θ δ Y R : ZFSet.{u}} {hc : c ∈ κ} {hb : insert c c ∈ insert κ κ}
  {G H J J₁ J₂ : Set ZFSet.{u}}

open RandomGuess (IsLast join join_isGeneric)
open CoinChains (Bits)

variable {θ' N U : ZFSet.{u}} {H₁ H₂ : Set ZFSet.{u}} (hG : IsGeneric (before S hc) G)
  (hY : IsLast S hc hb Y) (hYM : Y ∈ M.carrier)

/-- Order at the new coordinate. -/
abbrev current := (csIterStageQ M S hc).eval hG

local notation "𝒬" => current hG
local notation "𝒫" => csIterPoset M S hb

include hY hYM

/-- The chain meeting dense sets in the second model gives a common
condition of both joint filters in each dense set of the first model. -/
theorem together (hK : Model M.carrier θ K) (hN : Model (M.extend _ hG).carrier θ' N)
    (hKN : K ⊆ N) (hsub : ∀ A ∈ K, ∀ x ∈ A, x ∈ N → x ∈ K)
    (hp : (𝒫).P ∈ N) (hl : (𝒫).le ∈ N) (hq : (𝒬).P ∈ N) (hlq : (𝒬).le ∈ N)
    (hy : val G Y ∈ N) (h₁ : IsGeneric 𝒬 H₁) (h₂ : IsGeneric 𝒬 H₂)
    (hu : U ⊆ (𝒬).P ∩ N) (hu₁ : ∀ x ∈ U, x ∈ H₁) (hu₂ : ∀ x ∈ U, x ∈ H₂)
    (hm : ∀ D ∈ N, D ⊆ (𝒬).P → (𝒬).IsDense D → ∃ x ∈ U, x ∈ D) :
    Together 𝒫 K (join S hb G H₁) (join S hb G H₂) := by
  refine ⟨join_isGeneric hG h₁ hY hYM, join_isGeneric hG h₂ hY hYM, ?_⟩
  intro D hD _ hd
  let R := Presents (𝒫).P (𝒫).le (𝒬).P (𝒬).le (val G Y)
  let B := ZFSet.sep (fun x ↦ ∃ r ∈ D, R x r) (𝒬).P
  have hdN := hKN hD
  have hbN : B ∈ N := hN.sep hq (.bex 1 (presents_def 3 4 5 6 7 1 0))
    [D, (𝒫).P, (𝒫).le, (𝒬).P, (𝒬).le, val G Y] (by simp [hdN, hp, hl, hq, hlq, hy])
    fun _ _ ↦ Iff.rfl
  obtain ⟨x, hx, hb'⟩ := hm B hbN ZFSet.sep_subset fun z hz ↦ by
    obtain ⟨y, hyz, hr⟩ := dense hG hY hYM (hK.trans hD) hd hz
    exact ⟨y, ZFSet.mem_sep.mpr ⟨hyz.mem_left, hr⟩, hyz⟩
  have hxN := (ZFSet.mem_inter.mp (hu hx)).2
  obtain ⟨r, hr, hrD, hpr⟩ := hN.witness (P := R x) hdN (presents_def 1 2 3 4 5 6 0)
    [(𝒫).P, (𝒫).le, (𝒬).P, (𝒬).le, val G Y, x] (by simp [hp, hl, hq, hlq, hy, hxN])
    (fun _ _ ↦ Iff.rfl) (ZFSet.mem_sep.mp hb').2
  exact ⟨r, hrD, hsub D hD r hrD hr, mem_join hG h₁ hY hYM (hu₁ x hx) hpr,
    mem_join hG h₂ hY hYM (hu₂ x hx) hpr⟩

include hG in
omit hY hYM in
/-- Evaluation of names from the prefix is unchanged. -/
theorem val_join {τ : ZFSet.{u}} (hτ : IsName (before S hc).P τ)
    (H : Set ZFSet.{u}) : val (join S hb G H) τ = val G τ := by
  have hi := ZFSet.mem_insert_of_mem κ hc
  apply val_eq_of_inter_eq _ hτ
  ext r
  constructor
  · rintro ⟨hr, h⟩
    obtain ⟨hp, hd⟩ := (mem_stage hi).mp h
    simpa only [restrict_self (spec_of hp).2.1 hd] using hr.2.1
  intro hr
  have h := hG.subset hr
  obtain ⟨hp, hd⟩ := (mem_stage hi).mp h
  refine ⟨⟨(mem_stage hb).mpr ⟨hp, fun _ hx ↦ ZFSet.mem_insert_of_mem _ (hd hx)⟩,
    by rwa [restrict_self (spec_of hp).2.1 hd], ?_⟩, h⟩
  exact fun h ↦ (ZFSet.mem_irrefl _ (hd h)).elim

/-- The first model can be smaller than the one in the prefix
extension. Their common height is where the two outcomes differ. -/
theorem split (hK : Model M.carrier θ K) (hN : Model (M.extend _ hG).carrier θ' N)
    (hKN : K ⊆ N) (hsub : ∀ A ∈ K, ∀ x ∈ A, x ∈ N → x ∈ K)
    (hp : (𝒫).P ∈ N) (hl : (𝒫).le ∈ N) (hq : (𝒬).P ∈ N) (hlq : (𝒬).le ∈ N)
    (hy : val G Y ∈ N) (hR : R ∈ N) (hbits : Bits 𝒬 R)
    (ht : p ∈ (𝒫).P) (htK : p ∈ K) (htG : restrict p c ∈ G)
    (hδ : δ = Model.height (M.extend _ hG).carrier N) :
    ∃ H₁ H₂, IsGeneric 𝒬 H₁ ∧ IsGeneric 𝒬 H₂ ∧
      Together 𝒫 K (join S hb G H₁) (join S hb G H₂) ∧
      p ∈ join S hb G H₁ ∧ p ∈ join S hb G H₂ ∧
      Hit (val G Y) R (join S hb G H₁) δ ∧ ¬ Hit (val G Y) R (join S hb G H₂) δ := by
  subst δ
  have hx : ∃ x ∈ (𝒬).P, x ∈ N ∧ (c ∈ dom p → val G (apply p c) = x) := by
    by_cases h : c ∈ dom p
    · have hval := (PartitionTight.last_le (hγ := hc) (hs := hb) hG
        ((𝒫).le_refl _ ht) h htG).2.mem_left
      obtain ⟨x, hx, hxp, hxy⟩ := hN.witness
        (P := fun x ↦ ZFSet.pair x p ∈ val G Y) hq (PureDelta0.pair_mem 0 1 2) [p, val G Y]
        (by simp [hKN htK, hy]) (fun _ _ ↦ Iff.rfl) ⟨_, hval, (hY.mem_iff hG).mpr
          ⟨ht, h, htG, rfl⟩⟩
      exact ⟨x, hxp, hx, fun _ ↦ ((hY.mem_iff hG).mp hxy).2.2.2⟩
    obtain ⟨x, hx, hxp⟩ := hN.pick hq ⟨_, (𝒬).one_mem_P⟩
    exact ⟨x, hxp, hx, fun h' ↦ (h h').elim⟩
  obtain ⟨x, hx, hxN, hv⟩ := hx
  obtain ⟨U, -, hu, hxu, -, -, hm, y, hy', z, hz, hle, hpos, hneg⟩ :=
    hbits.through hN hq hlq hR hx hxN
  obtain ⟨H₁, h₁, hyH⟩ := exists_generic (M.extend _ hG) 𝒬 hy'
  obtain ⟨H₂, h₂, hzH⟩ := exists_generic (M.extend _ hG) 𝒬 hz
  have ha (a) (h : a ∈ U) := h₁.upward hyH (ZFSet.mem_inter.mp (hu h)).1 (hle a h).1
  have hb' (a) (h : a ∈ U) := h₂.upward hzH (ZFSet.mem_inter.mp (hu h)).1 (hle a h).2
  exact ⟨H₁, H₂, h₁, h₂, together hG hY hYM hK hN hKN hsub hp hl hq hlq hy h₁ h₂ hu ha hb' hm,
    ⟨ht, htG, fun h ↦ (hv h).symm ▸ ha x hxu⟩, ⟨ht, htG, fun h ↦ (hv h).symm ▸ hb' x hxu⟩,
    (hit_join hG h₁ hY).mpr ⟨y, hyH, hpos⟩, fun h ↦ by
      obtain ⟨v, hv, hvδ⟩ := (hit_join hG h₂ hY).mp h
      exact hneg v (h₂.subset hv) hvδ (h₂.compat hzH hv)⟩

end TopologyByExample.Forcing.FlipPoints
