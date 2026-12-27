/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Crosswalk.AssertDecl
public import TopologyByExample.Forcing.SmallSplitting.Model
public import TopologyByExample.Forcing.SmallSplitting.Power
public import TopologyByExample.Forcing.Tall.Cohen
import TopologyByExample.Forcing.AddOmegaTwo.ChainCondition
import TopologyByExample.Forcing.PaddedMartin.Power

/-!
# Orders of size ℵ₁ in an iteration of length ω₃

Assume that `2^ℵ₂ = ℵ₃` in the ground model. The iteration gives Martin's axiom at ℵ₁.
Each family of at most ℵ₂ reals lies in an earlier extension, so a later real splits all
its infinite members. This gives `𝔯 = 𝔠 = 2^ℵ₂ = ℵ₃`.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.Tall

open TransitiveModel

/-- Every family of at most ℵ₂ infinite sets of integers can be split. -/
def SplitsSmall (N : Set ZFSet.{u}) [TransitiveModel N] : Prop :=
  ∀ F ∈ N, HasInjectionIn N F (aleph2In N) → (∀ Y ∈ F, Y ⊆ ZFSet.omega) →
    ∃ X ∈ powersetIn N ZFSet.omega, ∀ Y ∈ F, IsInfiniteSubOmega Y →
      IsInfiniteSubOmega (Y ∩ X) ∧ IsInfiniteSubOmega (Y \ X)

variable {N : Set ZFSet.{u}} [TransitiveModel N]

/-- The whole power set of ω cannot be split in this sense. -/
theorem SplitsSmall.large (h : SplitsSmall N) : ContinuumGtAleph2In N := by
  intro hi
  have hw := omega_mem (M := N)
  obtain ⟨X, hX, ht⟩ := h _ (powersetIn_mem hw) hi fun _ h ↦ ((mem_powersetIn hw).mp h).2
  have hwi : IsInfiniteSubOmega (ZFSet.omega : ZFSet.{u}) :=
    ⟨subset_rfl, fun n hn ↦ ⟨_, ZFSet.omega_succ hn, ZFSet.mem_insert _ _⟩⟩
  have hxi : IsInfiniteSubOmega X := by
    have hh := (ht _ ((mem_powersetIn hw).mpr ⟨hw, subset_rfl⟩) hwi).1
    refine ⟨((mem_powersetIn hw).mp hX).2, fun n hn ↦ ?_⟩
    obtain ⟨m, hm, hnm⟩ := hh.2 n hn
    exact ⟨m, (ZFSet.mem_inter.mp hm).2, hnm⟩
  obtain ⟨m, hm, -⟩ := (ht X hX hxi).2.2 _ ZFSet.omega_zero
  exact (ZFSet.mem_sdiff.mp hm).2 (ZFSet.mem_sdiff.mp hm).1

/-- Width ω₁ and length ω₃. -/
noncomputable def narrow (N : Set ZFSet.{u}) [TransitiveModel N] : FSFrame N :=
  .allPreorders (W := aleph1In N) (L := aleph3In N) aleph1In_mem aleph3In_mem isOrdinal_aleph3In
    (omega_subset_aleph1In ZFSet.omega_zero)

instance (N : Set ZFSet.{u}) [TransitiveModel N] : (narrow N).AllPreorders :=
  ⟨id⟩

variable {M : CTM.{u}}

theorem narrow_long : Long (narrow M.carrier) :=
  ⟨limit, isCardinalIn_aleph1In, omega_subset_aleph1In, fun K hK hi ↦ bound K hK
    (hasInjectionIn_trans hK aleph1In_mem aleph2In_mem hi
      (hasInjectionIn_of_subset aleph1In_mem (isOrdinal_aleph2In.isTransitive _
        aleph1In_mem_aleph2In)))⟩

theorem narrow_conds :
    HasInjectionIn N ((narrow N).conds (narrow N).L) (aleph3In N) :=
  PaddedMartin.conds_le (I := narrow N) (hasInjectionIn_of_subset aleph1In_mem
    (isOrdinal_aleph3In.isTransitive _ (alephNatIn_mem_of_lt (m := 1) (n := 3) (by decide))))
    (hasInjectionIn_refl aleph3In_mem) (ZFSet.mem_insert _ _)

/-- In a model of `2^ℵ₂ = ℵ₃`, the iteration has at most ℵ₃ possible relation names. -/
theorem narrow_names (hp : HasInjectionIn N (powersetIn N (aleph2In N)) (aleph3In N)) :
    HasInjectionIn N (narrow N).names (aleph3In N) := by
  let I := narrow N
  have h₁ := aleph1In_mem (M := N)
  have h₂ := aleph2In_mem (M := N)
  have h₃ := aleph3In_mem (M := N)
  have hD := I.conds_mem I.L_mem
  have hc := cntSubsetsIn_mem hD
  have h₁₁ := prod_mem h₁ h₁
  have h₁₂ := hasInjectionIn_of_subset h₁ (isOrdinal_aleph2In.isTransitive _ aleph1In_mem_aleph2In)
  have hsmall : HasInjectionIn N (smallSubsetsIn N (I.conds I.L)) (aleph3In N) :=
    hasInjectionIn_smallSubsetsIn h₃ isCardinalIn_aleph3In (omega_subset_alephNatIn 3)
      (PaddedMartin.sequences hp h₁ h₁₂) hD narrow_conds
  have hi : HasInjectionIn N (cntSubsetsIn N (I.conds I.L)) (aleph3In N) := by
    refine hasInjectionIn_trans hc (smallSubsetsIn_mem hD) h₃
      (hasInjectionIn_of_subset hc ?_) hsmall
    intro A hA
    obtain ⟨hA, hs, ha⟩ := (mem_cntSubsetsIn hD).mp hA
    exact (mem_smallSubsetsIn hD).mpr ⟨hA, hs, hasInjectionIn_trans hA omega_mem h₁ ha
      (hasInjectionIn_of_subset omega_mem omega_subset_aleph1In)⟩
  exact hasInjectionIn_trans I.names_mem (funsIn_mem h₁₁ h₃) h₃
    (hasInjectionIn_funsIn_of_codomain h₁₁ hc h₃ hi)
    (PaddedMartin.sequences hp h₁₁ (hasInjectionIn_trans h₁₁ h₁ h₂
      (hasInjectionIn_card_prod_self h₁ isCardinalIn_aleph1In omega_subset_aleph1In) h₁₂))

variable {I : FSFrame M.carrier} {book raw : ZFSet.{u}}
  {hb : book ∈ M.carrier} {hbf : ZFSet.IsFunc I.L I.names book} {G : Set ZFSet.{u}}

/-- At length ω₃, a new splitting real beyond each stage splits any ℵ₂ given sets. -/
theorem splitsSmall_of_stages (hL : I.L = aleph3In M.carrier)
    (hc : HasCCC M.carrier (I.poset book hb hbf I.L (ZFSet.mem_insert _ _)))
    (hG : IsGeneric (I.poset book hb hbf I.L (ZFSet.mem_insert _ _)) G)
    (hsplit : ∀ β, ∀ hβ : β ∈ I.L,
      ∃ X ∈ powersetIn (M.extend _ hG).carrier ZFSet.omega, ∀ Y ∈ (M.extend _
        (I.isGeneric_stage hb hbf hβ hG)).carrier, IsInfiniteSubOmega Y →
          IsInfiniteSubOmega (Y ∩ X) ∧ IsInfiniteSubOmega (Y \ X)) :
    SplitsSmall (M.extend _ hG).carrier := by
  intro F hF hi hs
  have h₂ := aleph2In_mem (M := M.carrier)
  have hw := omega_mem (M := M.carrier)
  have hW := omega_subset_alephNatIn (M := M.carrier) 2
  have hlim : IsLimitOrdinal I.L := hL ▸ limit
  have hsub : M.carrier ⊆ (M.extend _ hG).carrier := subset_genericExtension _ hG.one_mem
  rw [ccc_aleph2In_eq M _ hc hG] at hi
  obtain ⟨f, hf, hff, hfi⟩ := hi
  have h₂N := hsub h₂
  let C := ZFSet.pairSep (fun i n ↦ ∃ Y ∈ F, ZFSet.pair Y i ∈ f ∧ n ∈ Y)
    (aleph2In M.carrier) ZFSet.omega
  have hC : C ∈ (M.extend _ hG).carrier := pairSep_mem (by zfdef) h₂N omega_mem
  have hCs : C ⊆ ZFSet.prod (aleph2In M.carrier) ZFSet.omega := by
    intro z hz
    obtain ⟨i, hi, n, hn, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
    exact ZFSet.pair_mem_prod.mpr ⟨hi, hn⟩
  obtain ⟨β, hβ, hK, hCK⟩ := I.no_new_limit (hb := hb) (hbf := hbf) (ZFSet.mem_insert _ _) hc
    hlim.2.1 hlim.2.2 h₂ hW (fun A hA hi ha ↦ by
      obtain ⟨γ, hγ, h⟩ := bound A hA hi (hL ▸ ha)
      exact ⟨γ, hL ▸ hγ, h⟩) hG (prod_mem h₂ hw)
    (hasInjectionIn_trans (prod_mem h₂ hw) (prod_mem h₂ h₂) h₂
      (hasInjectionIn_prod_map h₂ hw h₂ h₂ (hasInjectionIn_refl h₂)
        (hasInjectionIn_of_subset hw hW))
      (hasInjectionIn_card_prod_self h₂ isCardinalIn_aleph2In hW)) hC hCs
  obtain ⟨X, hX, h⟩ := hsplit β hβ
  refine ⟨X, hX, fun Y hY ↦ h Y ?_⟩
  obtain ⟨i, hyi, -⟩ := hff.2 Y hY
  have hi := (ZFSet.pair_mem_prod.mp (hff.1 hyi)).2
  have hiK : i ∈ (M.extend _ hK).carrier := subset_genericExtension _ hK.one_mem (trans h₂ hi)
  have he : Y = ZFSet.sep (fun n ↦ ZFSet.pair i n ∈ C) ZFSet.omega := by
    ext n
    rw [ZFSet.mem_sep]
    refine ⟨fun hn ↦ ⟨hs Y hY hn, ZFSet.mem_pairSep.mpr
      ⟨i, hi, n, hs Y hY hn, rfl, Y, hY, hyi, hn⟩⟩, fun h ↦ ?_⟩
    obtain ⟨i', -, n', -, he, Z, hZ, hzi, hn⟩ := ZFSet.mem_pairSep.mp h.2
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    exact hfi Z hZ Y hY i hi hzi hyi ▸ hn
  rw [he]
  exact sep_mem_of_definable (by zfdef) omega_mem

/-- A ccc extension of size at most ℵ₃ preserves the bound on the power of ℵ₂. -/
theorem preserve_power
    (hp : HasInjectionIn M.carrier (powersetIn M.carrier (aleph2In M.carrier))
      (aleph3In M.carrier))
    {P : ForcingPoset M.carrier} (hc : HasCCC M.carrier P)
    (hi : HasInjectionIn M.carrier P.P (aleph3In M.carrier)) (hG : IsGeneric P G) :
    HasInjectionIn (M.extend _ hG).carrier
      (powersetIn (M.extend _ hG).carrier (aleph2In (M.extend _ hG).carrier))
      (aleph3In (M.extend _ hG).carrier) := by
  change HasInjectionIn _ _ (cardSuccIn _ (aleph2In _))
  rw [ccc_aleph2In_eq M _ hc hG, ccc_cardSuccIn_eq M _ hc hG
    aleph2In_mem isCardinalIn_aleph2In]
  have hi := PaddedMartin.power_le hp hc hi hG
  rw [ccc_aleph2In_eq M _ hc hG] at hi
  exact hi

/-- Cardinal arithmetic in a model where families of size at most ℵ₂ can be split. -/
theorem SplitsSmall.values (hsplit : SplitsSmall N)
    (hpow : HasInjectionIn N (powersetIn N (aleph2In N)) (aleph3In N)) :
    ContinuumEqAleph3In N ∧ PowerAleph2LeContinuumIn N ∧ SplitsSmall N := by
  have h₂ := aleph2In_mem (M := N)
  have h₃ := aleph3In_mem (M := N)
  have hw := omega_mem (M := N)
  have hc := hasInjectionIn_cardSuccIn_of_not_hasInjectionIn (powersetIn_mem hw) h₂ hsplit.large
  exact ⟨⟨hc, hasInjectionIn_trans (powersetIn_mem hw) (powersetIn_mem h₂) h₃
      (hasInjectionIn_powersetIn_of_hasInjectionIn hw h₂
        (hasInjectionIn_of_subset hw (omega_subset_alephNatIn 2))) hpow⟩,
    hasInjectionIn_trans (powersetIn_mem h₂) h₃ (powersetIn_mem hw) hpow hc, hsplit⟩

/-- The cardinal consequences of the narrow iteration. -/
theorem narrow_values
    (hp : HasInjectionIn M.carrier (powersetIn M.carrier (aleph2In M.carrier))
      (aleph3In M.carrier))
    {hbf : ZFSet.IsFunc (narrow M.carrier).L (narrow M.carrier).names book}
    (h : Book (narrow M.carrier) hb hbf raw)
    (hhit : ∀ F ∈ (narrow M.carrier).names, ∀ β ∈ (narrow M.carrier).L,
      ∃ α ∈ (narrow M.carrier).L, β ∈ α ∧ apply raw α = F)
    (hG : IsGeneric ((narrow M.carrier).poset book hb hbf
      (narrow M.carrier).L (ZFSet.mem_insert _ _)) G) :
    MartinAxiomAleph1In (M.extend _ hG).carrier ∧
      ¬ TowerNumberEqAleph1In (M.extend _ hG).carrier ∧
      ContinuumEqAleph3In (M.extend _ hG).carrier ∧
      PowerAleph2LeContinuumIn (M.extend _ hG).carrier ∧
      SplitsSmall (M.extend _ hG).carrier := by
  have hma : MartinAxiomAleph1In (M.extend _ hG).carrier := by
    apply Rows.martin
    rw [ccc_aleph1In_eq M _ h.ccc hG]
    exact h.rowsAt narrow_long hhit hG
  have hsplit := splitsSmall_of_stages rfl h.ccc hG fun _ hβ ↦
    h.splits_stage narrow_long hhit hG hβ
  exact ⟨hma, martinAxiomAleph1In_implies_not_towerNumberEqAleph1In hma,
    hsplit.values (preserve_power hp h.ccc narrow_conds hG)⟩

/-- A bookkeeping sequence suitable for the narrow iteration. -/
theorem exists_narrow (M : CTM.{u})
    (hp : HasInjectionIn M.carrier (powersetIn M.carrier (aleph2In M.carrier))
      (aleph3In M.carrier)) :
    ∃ (book : ZFSet.{u}) (hb : book ∈ M.carrier)
      (hbf : ZFSet.IsFunc (narrow M.carrier).L (narrow M.carrier).names book),
      ∃ raw, Book (narrow M.carrier) hb hbf raw ∧
        ∀ F ∈ (narrow M.carrier).names, ∀ β ∈ (narrow M.carrier).L,
          ∃ α ∈ (narrow M.carrier).L, β ∈ α ∧ apply raw α = F := by
  let I := narrow M.carrier
  obtain ⟨raw, hr, hrf, hhit⟩ := listing_of_card I isCardinalIn_aleph3In
    (omega_subset_alephNatIn 3) (narrow_names hp)
  obtain ⟨book, hb, hbf, h⟩ := exists_book I hr hrf
  exact ⟨book, hb, hbf, raw, h, hhit⟩

assert_standard_axioms exists_narrow
assert_standard_axioms narrow_values

end TopologyByExample.Forcing.Tall
