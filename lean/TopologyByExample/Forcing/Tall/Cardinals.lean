/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cardinals.Countable
public import TopologyByExample.Forcing.Cardinals.Injection
public import TopologyByExample.Forcing.CompactnessFails.WideBook
public import TopologyByExample.Forcing.CompactnessFails.WideLevels
import TopologyByExample.Forcing.AddOmegaTwo.ChainCondition
import TopologyByExample.Forcing.Definability.Choice
import TopologyByExample.Forcing.PaddedMartin.Power
import TopologyByExample.Forcing.SplittingCompacta.LargeCohen

/-!
# An iteration of length ω₃ on orders of size ℵ₂

Under GCH the set of names for binary relations on ω₂ has size at most ℵ₃.
List each name cofinally often. Counting nice names also bounds the final
power of ℵ₂ by ℵ₃.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.Tall

open TransitiveModel

/-- The width and length of the iteration. -/
def frame (N : Set ZFSet.{u}) [TransitiveModel N] : FSFrame N :=
  .allPreorders (W := aleph2In N) (L := aleph3In N) aleph2In_mem aleph3In_mem isOrdinal_aleph3In
    (omega_subset_alephNatIn 2 ZFSet.omega_zero)

instance (N : Set ZFSet.{u}) [TransitiveModel N] : (frame N).AllPreorders :=
  ⟨id⟩

variable {N : Set ZFSet.{u}} [TransitiveModel N]

theorem limit : IsLimitOrdinal (aleph3In N) :=
  isLimitOrdinal_of_isCardinalIn aleph3In_mem isCardinalIn_aleph3In (omega_subset_alephNatIn 3)

theorem bound (K : ZFSet.{u}) (hK : K ∈ N) (hi : HasInjectionIn N K (aleph2In N))
    (hs : K ⊆ aleph3In N) : ∃ γ ∈ aleph3In N, K ⊆ γ := by
  obtain ⟨hr, hw⟩ := isRegularCardinalIn_cardSuccIn (aleph2In_mem (M := N))
    isCardinalIn_aleph2In (omega_subset_alephNatIn 2)
  obtain ⟨γ, hγ, h⟩ := exists_bound_lt_of_regular aleph3In_mem hr hw hK hs
    ⟨_, mem_cardSuccIn_of_isOrdinal aleph2In_mem isOrdinal_aleph2In, hi⟩
  exact ⟨γ, hγ, fun _ hx ↦ h _ hx⟩

theorem conds_le :
    HasInjectionIn N ((frame N).conds (frame N).L) (aleph3In N) := by
  have h₂₃ : aleph2In N ∈ aleph3In N :=
    mem_cardSuccIn_of_isOrdinal aleph2In_mem isOrdinal_aleph2In
  exact hasInjectionIn_finPartialFunsIn aleph3In_mem aleph2In_mem aleph3In_mem
    isCardinalIn_aleph3In (omega_subset_alephNatIn 3) (hasInjectionIn_refl aleph3In_mem)
    (hasInjectionIn_of_subset aleph2In_mem (isOrdinal_aleph3In.isTransitive _ h₂₃))

/-- The bound at `ℵ₂` suffices even if the continuum hypothesis fails. -/
theorem names_le_of_power (hp : HasInjectionIn N (powersetIn N (aleph2In N)) (aleph3In N)) :
    HasInjectionIn N (frame N).names (aleph3In N) := by
  let I := frame N
  have h₁ : aleph1In N ∈ N := aleph1In_mem
  have h₂ : aleph2In N ∈ N := aleph2In_mem
  have h₃ : aleph3In N ∈ N := aleph3In_mem
  have hD := I.conds_mem I.L_mem
  have hc := cntSubsetsIn_mem hD
  have h₂₂ := prod_mem h₂ h₂
  have hpow {A : ZFSet.{u}} := PaddedMartin.sequences (A := A) hp
  have hsmall : HasInjectionIn N (smallSubsetsIn N (I.conds I.L)) (aleph3In N) :=
    hasInjectionIn_smallSubsetsIn h₃ isCardinalIn_aleph3In (omega_subset_alephNatIn 3)
      (hpow h₁ (hasInjectionIn_of_subset h₁
        (isOrdinal_aleph2In.isTransitive _ aleph1In_mem_aleph2In))) hD conds_le
  have hi : HasInjectionIn N (cntSubsetsIn N (I.conds I.L)) (aleph3In N) := by
    refine hasInjectionIn_trans hc (smallSubsetsIn_mem hD) h₃
      (hasInjectionIn_of_subset hc ?_) hsmall
    intro A hA
    obtain ⟨hA, hs, ha⟩ := (mem_cntSubsetsIn hD).mp hA
    exact (mem_smallSubsetsIn hD).mpr ⟨hA, hs, hasInjectionIn_trans hA omega_mem h₁ ha
      (hasInjectionIn_of_subset omega_mem omega_subset_aleph1In)⟩
  exact hasInjectionIn_trans I.names_mem (funsIn_mem h₂₂ h₃) h₃
    (hasInjectionIn_funsIn_of_codomain h₂₂ hc h₃ hi)
    (hpow h₂₂ (hasInjectionIn_card_prod_self h₂ isCardinalIn_aleph2In (omega_subset_alephNatIn 2)))

theorem names_le (hGCH : GCHIn N) : HasInjectionIn N (frame N).names (aleph3In N) :=
  names_le_of_power (hGCH _ aleph2In_mem isCardinalIn_aleph2In (omega_subset_alephNatIn 2))

/-- A listing of the relation names in which each name occurs cofinally often. -/
theorem listing_of_card (I : FSFrame N) (hc : IsCardinalIn N I.L) (hw : ZFSet.omega ⊆ I.L)
    (hi : HasInjectionIn N I.names I.L) :
    ∃ raw ∈ N, ZFSet.IsFunc I.L I.names raw ∧
      ∀ F ∈ I.names, ∀ β ∈ I.L, ∃ α ∈ I.L, β ∈ α ∧ apply raw α = F := by
  have hL := I.L_mem
  have hX := I.names_mem
  have hXL := prod_mem hX hL
  have hLL := prod_mem hL hL
  have hXL' := hasInjectionIn_trans hXL hLL hL
    (hasInjectionIn_prod_map hX hL hL hL hi (hasInjectionIn_refl hL))
    (hasInjectionIn_card_prod_self hL hc hw)
  obtain ⟨f, hf, hff, hfs⟩ := hasSurjectionIn_of_hasInjectionIn hXL hL
    (ZFSet.pair_mem_prod.mpr ⟨I.empty_nice, hw ZFSet.omega_zero⟩) hXL'
  let U (α F : ZFSet.{u}) := ∃ δ ∈ I.L, ZFSet.pair α (ZFSet.pair F δ) ∈ f
  have hU : Definable2 N U := by zfdef
  obtain ⟨raw, hr, hrf, hrs⟩ := exists_selector_of_definable hL hX hU fun α hα ↦ by
    obtain ⟨z, hz, -⟩ := hff.2 α hα
    obtain ⟨F, hF, δ, hδ, rfl⟩ := ZFSet.mem_prod.mp (ZFSet.pair_mem_prod.mp (hff.1 hz)).2
    exact ⟨F, hF, δ, hδ, hz⟩
  refine ⟨raw, hr, hrf, fun F hF β hβ ↦ ?_⟩
  have hFN := trans hX hF
  have hβN := trans hL hβ
  by_contra hn
  refine hc.2 _ ((isLimitOrdinal_of_isCardinalIn hL hc hw).2.2 _ hβ)
    (hasInjectionIn_of_selector hL (insert_mem hβN hβN)
      (P := fun δ α ↦ ZFSet.pair α (ZFSet.pair F δ) ∈ f) (by zfdef) ?_ ?_)
  · intro δ hδ
    obtain ⟨α, hα, h⟩ := hfs _ (ZFSet.pair_mem_prod.mpr ⟨hF, hδ⟩)
    refine ⟨α, ?_, h⟩
    rcases (I.L_ord.mem hα).mem_trichotomous (I.L_ord.mem hβ) with hlt | rfl | hgt
    · exact ZFSet.mem_insert_of_mem _ hlt
    · exact ZFSet.mem_insert _ _
    obtain ⟨δ', -, h'⟩ := hrs α hα
    exact (hn ⟨α, hα, hgt, (ZFSet.pair_inj.mp ((isFunction_of_isFunc hff).2 _ _ _ h' h)).1⟩).elim
  · intro δ _ δ' _ α _ h h'
    exact (ZFSet.pair_inj.mp ((isFunction_of_isFunc hff).2 _ _ _ h h')).2

theorem listing (hGCH : GCHIn N) :
    ∃ raw ∈ N, ZFSet.IsFunc (frame N).L (frame N).names raw ∧
      ∀ F ∈ (frame N).names, ∀ β ∈ (frame N).L, ∃ α ∈ (frame N).L, β ∈ α ∧ apply raw α = F :=
  listing_of_card (frame N) isCardinalIn_aleph3In (omega_subset_alephNatIn 3) (names_le hGCH)

/-- A ccc extension of the indicated size keeps the power of ℵ₂ bounded by ℵ₃. -/
theorem power {M : CTM.{u}} (hGCH : GCHIn M.carrier) {P : ForcingPoset M.carrier}
    (hc : HasCCC M.carrier P) (hi : HasInjectionIn M.carrier P.P (aleph3In M.carrier))
    {G : Set ZFSet.{u}} (hG : IsGeneric P G) :
    HasInjectionIn (M.extend P hG).carrier
      (powersetIn (M.extend P hG).carrier (aleph2In (M.extend P hG).carrier))
      (aleph3In (M.extend P hG).carrier) := by
  have h₂ : aleph2In M.carrier ∈ M.carrier := aleph2In_mem
  have h₃ : aleph3In M.carrier ∈ M.carrier := aleph3In_mem
  have hp {A : ZFSet.{u}} := SplittingCompacta.hasInjectionIn_funsIn_cardSuccIn (A := A)
    hGCH h₂
    isCardinalIn_aleph2In (omega_subset_alephNatIn 2)
  have hA := hasInjectionIn_antichains_of_countable_power h₃ isCardinalIn_aleph3In
    (omega_subset_alephNatIn 3) (hp omega_mem
      (hasInjectionIn_of_subset omega_mem (omega_subset_alephNatIn 2))) P hc hi
  have hF := funsIn_mem h₂ (antichainsIn_mem P)
  obtain ⟨f, hf, hfi⟩ := hasInjectionIn_trans hF (funsIn_mem h₂ h₃) h₃
    (hasInjectionIn_funsIn_of_codomain h₂ (antichainsIn_mem P) h₃ hA)
    (hp h₂ (hasInjectionIn_refl h₂))
  have hs : M.carrier ⊆ (M.extend P hG).carrier := subset_genericExtension P hG.one_mem
  change HasInjectionIn _ _ (cardSuccIn _ (aleph2In _))
  rw [ccc_aleph2In_eq M P hc hG, ccc_cardSuccIn_eq M P hc hG h₂ isCardinalIn_aleph2In]
  exact hasInjectionIn_trans (powersetIn_mem (hs h₂)) (hs hF) (hs h₃)
    (ccc_powersetIn_injects_funsIn_antichains M P hG h₂) ⟨f, hs hf, hfi⟩

end TopologyByExample.Forcing.Tall
