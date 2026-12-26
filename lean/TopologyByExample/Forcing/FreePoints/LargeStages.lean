/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.PartitionForcing.Different.Nice
import TopologyByExample.Forcing.PartitionForcing.Iterate
import TopologyByExample.Forcing.PPoint.LimitMaster
import all TopologyByExample.Forcing.SuppliedRates.Large

/-!
# A large regular cardinal for all iterands with small names

Consider an iteration of length `ω₂` in which the names of the conditions of the iterands are small.
Then there is a regular cardinal which stays regular at all stages, and which is larger than the
second power sets of all iterands. No common bound for the iterands is needed: their conditions are
the values of small names, and the names of the sets of such values are bounded in the ground model.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.SuppliedRates

open TransitiveModel PartitionForcing PartitionForcing.Different ProperIteration

variable {M : CTM.{u}} {P : ForcingPoset M.carrier} {G : Set ZFSet.{u}}

/-- The conditions of an iterand are values of the names of conditions. -/
private theorem subset_val_names (Q : ForcedPosetData M P) (hG : IsGeneric P G) :
    (Q.eval hG).P ⊆ val G (ZFSet.prod Q.B {P.one}) := by
  intro y hy
  obtain ⟨τ, hτ, hτn, hv⟩ : y ∈ (M.extend _ hG).carrier := trans (Q.eval hG).P_mem hy
  obtain ⟨a, ha, haf⟩ := (truth_mem hG hτ Q.Q_P_mem hτn Q.Q_P_name).mp
    (by rw [hv, ← Q.eval_P hG]; exact hy)
  obtain ⟨σ, hσ, hσe⟩ := Q.B_full a (hG.subset ha) τ hτ hτn haf
  exact (mem_val_prod hG).mpr ⟨σ, hσ, (((truth_eq hG (trans Q.B_mem hσ) hτ (Q.B_names _ hσ)
    hτn).mpr ⟨a, ha, hσe⟩).trans hv).symm⟩

/-- The names of the subsets of a set, given by a set of names. -/
private noncomputable def powName (M : CTM.{u}) (E B : ZFSet.{u}) : ZFSet.{u} :=
  powersetIn M.carrier (ZFSet.prod E B)

private theorem powName_mem {E B : ZFSet.{u}} (hE : E ∈ M.carrier) (hB : B ∈ M.carrier) :
    powName M E B ∈ M.carrier := powersetIn_mem (prod_mem hE hB)

private theorem powName_mono {E E' B B' : ZFSet.{u}} (hE : E ∈ M.carrier) (hE' : E' ∈ M.carrier)
    (hB : B ∈ M.carrier) (hB' : B' ∈ M.carrier) (h : E ⊆ E') (h' : B ⊆ B') :
    powName M E B ⊆ powName M E' B' := by
  intro x hx
  obtain ⟨hx, hs⟩ := (mem_powersetIn (prod_mem hE hB)).mp hx
  refine (mem_powersetIn (prod_mem hE' hB')).mpr ⟨hx, fun z hz ↦ ?_⟩
  obtain ⟨a, ha, b, hb, rfl⟩ := ZFSet.mem_prod.mp (hs hz)
  exact ZFSet.pair_mem_prod.mpr ⟨h ha, h' hb⟩

private theorem isName_powName {E : ZFSet.{u}} (hE : E ∈ M.carrier) (hn : ∀ σ ∈ E, IsName P.P σ) :
    ∀ σ ∈ powName M E P.P, IsName P.P σ := fun σ hσ ↦ isName_iff.mpr fun z hz ↦ by
  obtain ⟨τ, hτ, p, hp, rfl⟩ := ZFSet.mem_prod.mp
    (((mem_powersetIn (prod_mem hE P.P_mem)).mp hσ).2 hz)
  exact ⟨_, p, rfl, hp, hn τ hτ⟩

/-- **A large regular cardinal for an iteration with small names.** It stays regular at all stages,
a given set `x` of the ground model belongs to `H(l)`, and at all stages the second power set of the
iterand belongs to `H(l)`. -/
theorem exists_large_stages (S : CSIterSpec M (aleph2In M.carrier))
    (hcc : HasAleph2CC M.carrier (csIterPoset M S (ZFSet.mem_insert _ _)))
    (hB : ∀ γ, ∀ P : ForcingPoset M.carrier, HasAleph2CC M.carrier P →
      P.P ⊆ PartitionForcing.Small M.carrier →
        S.stageB γ P.P P.le ⊆ PartitionForcing.Small M.carrier)
    {x : ZFSet.{u}} (hx : x ∈ M.carrier) :
    ∃ l ∈ M.carrier, IsRegularCardinalIn M.carrier l ∧ aleph1In M.carrier ∈ l ∧
      x ∈ heredCardLtIn M.carrier l ∧
        (∀ β (hβ : β ∈ insert (aleph2In M.carrier) (aleph2In M.carrier)) G
          (hG : IsGeneric (csIterPoset M S hβ) G),
            IsRegularCardinalIn (M.extend _ hG).carrier l) ∧
        ∀ γ (hγ : γ ∈ aleph2In M.carrier) K
          (hK : IsGeneric (csIterPoset M S (ZFSet.mem_insert_of_mem _ hγ)) K),
            powersetIn (M.extend _ hK).carrier (powersetIn (M.extend _ hK).carrier
              ((csIterStageQ M S hγ).eval hK).P) ∈ heredCardLtIn (M.extend _ hK).carrier l := by
  have hκ := ZFSet.mem_insert (aleph2In M.carrier) (aleph2In M.carrier)
  have hPκ := (csIterPoset M S hκ).P_mem
  have hs := PartitionForcing.small_mem (V := M.carrier)
  have hN1 := powName_mem hs hPκ
  have hE := powName_mem hN1 hPκ
  obtain ⟨l, hl, hr, h1, hH⟩ := exists_regular_uncountable_cardinal_with (M := M.carrier)
    (insert_mem hx (insert_mem hE (singleton_mem hPκ)))
  have hHt := heredCardLtIn_isTransitive hl hr.1
  have hω : ZFSet.omega ∈ l := hr.1.1.isTransitive.mem_trans omega_mem_aleph1In h1
  have hsub {β : ZFSet.{u}} (hβ : β ∈ insert (aleph2In M.carrier) (aleph2In M.carrier)) :
      (csIterPoset M S hβ).P ⊆ (csIterPoset M S hκ).P :=
    csIterP_mono S (csIter_mem_M S hβ) (csIter_mem_M S hκ) (csIter_subset_kappa S hβ)
  have hPl {β : ZFSet.{u}} (hβ : β ∈ insert (aleph2In M.carrier) (aleph2In M.carrier)) :
      (csIterPoset M S hβ).P ∈ heredCardLtIn M.carrier l :=
    subset_mem_heredCardLtIn_of_mem hl hr.1 (csIterPoset M S hβ).P_mem
      (hHt.mem_trans (ZFSet.mem_insert_of_mem _
        (ZFSet.mem_insert_of_mem _ (ZFSet.mem_singleton.mpr rfl))) hH) (hsub hβ)
  have hreg {β : ZFSet.{u}} (hβ : β ∈ insert (aleph2In M.carrier) (aleph2In M.carrier))
      {G : Set ZFSet.{u}} (hG : IsGeneric (csIterPoset M S hβ) G) :
      IsRegularCardinalIn (M.extend _ hG).carrier l :=
    isRegularCardinalIn_of_mem_heredCardLtIn M _ hl hr hω (hPl hβ) hG
  refine ⟨l, hl, hr, h1, hHt.mem_trans (ZFSet.mem_insert _ _) hH, fun β hβ G hG ↦ hreg hβ hG,
    fun γ hγ K hK ↦ ?_⟩
  have hβ := ZFSet.mem_insert_of_mem (aleph2In M.carrier) hγ
  let Pγ := csIterPoset M S hβ
  let Q := csIterStageQ M S hγ
  have hQB : Q.B ⊆ PartitionForcing.Small M.carrier := by
    rw [csIterStageQ_B]
    exact hB γ Pγ (csIter_stage_hasAleph2CC S hcc _) (small_conditions_of_stage S hcc hB _ _)
  have hn1 := isName_powName Q.B_mem Q.B_names
  have hm1 := powName_mem Q.B_mem Pγ.P_mem
  have hm2 := powName_mem hm1 Pγ.P_mem
  have hpow : val K (ZFSet.prod (powName M (powName M Q.B Pγ.P) Pγ.P) {Pγ.one}) ∈
      heredCardLtIn (M.extend _ hK).carrier l := by
    refine val_mem_heredCardLtIn M _ hl hr hω (hPl hβ) hK (prod_mem_heredCardLtIn hl hr hω ?_ ?_)
      (isName_prod (isName_powName hm1 hn1))
    · exact subset_mem_heredCardLtIn_of_mem hl hr.1 hm2
        (hHt.mem_trans (ZFSet.mem_insert_of_mem _ (ZFSet.mem_insert _ _)) hH)
        (powName_mono hm1 hN1 Pγ.P_mem hPκ
          (powName_mono Q.B_mem hs Pγ.P_mem hPκ hQB (hsub hβ)) (hsub hβ))
    · exact singleton_mem_heredCardLtIn hl hr hω (empty_mem_heredCardLtIn hl hr.1 hω)
  have hv := (val_power hK hm1 hn1).trans (congrArg _ (val_power hK Q.B_mem Q.B_names))
  have hA : val K (ZFSet.prod Q.B {Pγ.one}) ∈ (M.extend _ hK).carrier :=
    ⟨_, prod_mem Q.B_mem (singleton_mem Pγ.one_mem), isName_prod Q.B_names, rfl⟩
  have hQ1 := (Q.eval hK).P_mem
  have hQ2 := powersetIn_mem hQ1
  refine subset_mem_heredCardLtIn_of_mem (subset_genericExtension _ hK.one_mem hl) (hreg hβ hK).1
    (powersetIn_mem hQ2) (hv ▸ hpow) fun Y hY ↦ ?_
  obtain ⟨hY, hYs⟩ := (mem_powersetIn hQ2).mp hY
  refine (mem_powersetIn (powersetIn_mem hA)).mpr ⟨hY, fun X hX ↦ ?_⟩
  obtain ⟨hX, hXs⟩ := (mem_powersetIn hQ1).mp (hYs hX)
  exact (mem_powersetIn hA).mpr ⟨hX, hXs.trans (subset_val_names Q hK)⟩

end TopologyByExample.Forcing.SuppliedRates
