/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.LongHitting.Closure
import TopologyByExample.Forcing.MillerModels.SparseHitting

/-!
# Hitting subfamilies below the bounding number

Choose a closed stage and intersect the family with its old reals. This intersection need
not be present in the stage. Its members catch all the sequences there and hence all the
sequences in the final extension.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.LongHitting

open Forcing Forcing.TransitiveModel

open Forcing.RowHitting Forcing.ProperPreservation Forcing.MillerReflect

namespace Schedule

variable {M : CTM.{u}} {B α H : ZFSet.{u}} (s : Schedule M B)
  {G : Set ZFSet.{u}} (hG : IsGeneric s.poset G)

/-- At a stage of uncountable cofinality every sequence code appears strictly earlier. -/
private theorem earlier_code (hα : α ∈ (frame M).L)
    (hc : CountablyBounded (M.extend _ hG).carrier α)
    {D : ZFSet.{u}} (hD : D ∈ (s.model hG hα).carrier) (hs : D ⊆ pairs) :
    ∃ β ∈ α, D ∈ (frame M).level G β := by
  let I := frame M
  have hsub : M.carrier ⊆ (M.extend _ hG).carrier := subset_genericExtension _ hG.one_mem
  have hlim := isLimitOrdinal_of_countablyBounded (I.L_ord.mem hα)
    (hsub (trans I.L_mem hα)) hc
  have hw := omega_mem (M := M.carrier)
  have hcnt := isCountableIn_prod hw hw isCountableIn_omega isCountableIn_omega
  obtain ⟨β, hβ, _, h⟩ := I.no_new_limit (hb := s.mem) (hbf := s.func)
    (ZFSet.mem_insert_of_mem _ hα) (s.before _ hα) hlim.2.1 hlim.2.2 hw subset_rfl
    (fun K hK hi hs ↦ hc K (hsub hK) hs (hi.in_larger_model hsub))
    (s.generic hG hα) (prod_mem hw hw) hcnt hD hs
  have hβ' := I.L_ord.isTransitive.mem_trans hβ hα
  change D ∈ I.level (I.res G α) β at h
  refine ⟨β, hβ, ?_⟩
  unfold FSFrame.level at h ⊢
  rwa [I.res_res (ZFSet.mem_insert_of_mem _ hβ') (ZFSet.mem_insert_of_mem _ hα)
    (hlim.1.isTransitive _ hβ)] at h

private theorem catching (hp : HasInjectionIn M.carrier
    (powersetIn M.carrier (aleph1In M.carrier)) (aleph2In M.carrier))
    (hH : H ∈ (M.extend _ hG).carrier) (hi : ∀ X ∈ H, IsInfiniteSubOmega X)
    (hh : OmegaHittingIn (M.extend _ hG).carrier H) :
    ∃ α, ∃ hα : α ∈ (frame M).L,
      CatchesRows (s.model hG hα).carrier ZFSet.omega tailRows
        (H ∩ powersetIn (s.model hG hα).carrier ZFSet.omega) := by
  obtain ⟨α, hα, hc, hit⟩ := s.closure hG hp hH hi (omegaHittingIn_iff_catchesRows.mp hh)
  refine ⟨α, hα, fun D hD hs ↦ ?_⟩
  have hd := inter_mem hD (show pairs ∈ (s.model hG hα).carrier from prod_mem omega_mem omega_mem)
  have hsub : D ∩ pairs ⊆ pairs := fun _ h ↦ (ZFSet.mem_inter.mp h).2
  obtain ⟨β, hβ, hdβ⟩ := s.earlier_code hG hα hc hd hsub
  obtain ⟨X, hX, hXα, hm⟩ := hit β hβ _ hdβ hsub fun n hn m hm ↦ by
    obtain ⟨i, hi, hmi, hni⟩ := hs n hn m hm
    exact ⟨i, hi, hmi, ZFSet.mem_inter.mpr ⟨hni, ZFSet.pair_mem_prod.mpr ⟨hn, hi⟩⟩⟩
  refine ⟨X, ZFSet.mem_inter.mpr ⟨hX, (mem_powersetIn omega_mem).mpr ⟨hXα, (hi X hX).1⟩⟩,
    fun n hn ↦ ?_⟩
  obtain ⟨i, hi, hni, hiX⟩ := hm n hn
  exact ⟨i, hi, (ZFSet.mem_inter.mp hni).1, hiX⟩

/-- The selected subfamily is `ω`-hitting and has size at most `ℵ₂`. -/
theorem small (hp : HasInjectionIn M.carrier
    (powersetIn M.carrier (aleph1In M.carrier)) (aleph2In M.carrier))
    (hH : H ∈ (M.extend _ hG).carrier) (hi : ∀ X ∈ H, IsInfiniteSubOmega X)
    (hh : OmegaHittingIn (M.extend _ hG).carrier H) :
    let V := (M.extend _ hG).carrier
    ∃ K ∈ V, K ⊆ H ∧ HasInjectionIn V K (aleph2In V) ∧ OmegaHittingIn V K := by
  obtain ⟨α, hα, hk⟩ := s.catching hG hp hH hi hh
  let R := powersetIn (s.model hG hα).carrier ZFSet.omega
  have hsub := s.subset hG hα
  have hR : R ∈ (M.extend _ hG).carrier := hsub (powersetIn_mem omega_mem)
  have hK := inter_mem hH hR
  have hs : H ∩ R ⊆ R := fun _ h ↦ (ZFSet.mem_inter.mp h).2
  have hri := s.early_bound hG hp hα
  refine ⟨_, hK, fun _ h ↦ (ZFSet.mem_inter.mp h).1, ?_, s.transfer hG hα hri hs hk⟩
  rw [ccc_aleph2In_eq M _ s.ccc hG]
  exact hasInjectionIn_trans hK hR ((s.extension hG hα).subset_model aleph2In_mem |> hsub)
    (hasInjectionIn_of_subset hK hs) (hri.in_larger_model hsub)

/-- The long avoiding iteration gives hitting subfamilies smaller than `𝔟`. -/
theorem hittingBelowBounding (hp : HasInjectionIn M.carrier
    (powersetIn M.carrier (aleph1In M.carrier)) (aleph2In M.carrier)) :
    HittingBelowBoundingIn (M.extend _ hG).carrier := by
  intro H hH hi hh
  obtain ⟨K, hK, hs, hk, hit⟩ := s.small hG hp hH hi hh
  exact ⟨K, hK, hs, fun F hF hu hin ↦ (s.bounds hG).1 F hF hu
    (hasInjectionIn_trans hF hK aleph2In_mem hin hk), hit.hittingIn⟩

end Schedule

end TopologyByExample.LongHitting
