/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.PPoint.LimitRelations
public import TopologyByExample.Forcing.PPoint.Proper
import TopologyByExample.Forcing.PPoint.Diagonal
import TopologyByExample.Forcing.Internal.Selector

/-!
# Diagonalization in an intermediate extension

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.PPointLimit

variable {M : CTM.{u}} {Q : ForcingPoset M.carrier}
  {G : Set ZFSet.{u}} {I U : ZFSet.{u}}

/-- Choose witnesses in the extension to an internal ground relation whose
first argument runs through the generic. -/
theorem generic_choice (hG : IsGeneric Q G) (hi : I ∈ M.carrier) (hu : U ∈ M.carrier)
    {R : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop} (hr : Definable3 M.carrier R)
    (hh : ∀ i ∈ I, ∃ t ∈ G, ∃ C ∈ U, R t i C) :
    ∃ f ∈ (M.extend _ hG).carrier, ZFSet.IsFunc I U f ∧
      ∀ i ∈ I, ∃ t ∈ G, R t i (apply f i) := by
  have ht := M.model.trans
  have he := TransitiveModel.nonempty (M := M.carrier)
  let A (t x) := ∃ i ∈ I, ∃ C ∈ U, x = ZFSet.pair i C ∧ R t i C
  have ha : Definable2 M.carrier A :=
    DefinablePred.bex_const ht hi (DefinablePred.bex_const ht hu
      ((Delta0Pred.isPair ht he 1 0 3).toDefinable.and
        (hr.reindex (fun | 0 => 2 | 1 => 1 | _ => 0))))
  let T := ZFSet.pairSep A Q.P (ZFSet.prod I U)
  have hprod := TransitiveModel.prod_mem hi hu
  have hT : T ∈ M.carrier := TransitiveModel.pairSep_mem ha Q.P_mem hprod
  let N := (M.extend _ hG).carrier
  have hΓ : genericSet Q G ∈ N := genericSet_mem_genericExtension Q hG.toIsFilter
  have hsub : M.carrier ⊆ N := subset_genericExtension _ hG.one_mem
  have hn := TransitiveModel.trans (M := N)
  have he' := TransitiveModel.nonempty (M := N)
  let B (i C) := ∃ t ∈ genericSet Q G, ∃ x ∈ ZFSet.prod I U,
    x = ZFSet.pair i C ∧ ZFSet.pair t x ∈ T
  have hb : Definable2 N B :=
    (Delta0Pred.bex_const hn hΓ (Delta0Pred.bex_const hn (hsub hprod)
      ((Delta0Pred.isPair hn he' 2 3 0).and
        (Delta0Pred.pair_mem_const hn he' (hsub hT) 1 0)))).toDefinable
  obtain ⟨f, hf, hF, hfb⟩ := exists_selector_of_definable (hsub hi) (hsub hu) hb
    fun i h ↦ by
      obtain ⟨t, htG, C, hc, hh⟩ := hh i h
      have hx := ZFSet.pair_mem_prod.mpr ⟨h, hc⟩
      exact ⟨C, hc, t, (mem_genericSet hG.subset).mpr htG, _, hx, rfl,
        ZFSet.mem_pairSep.mpr ⟨_, hG.subset htG, _, hx, rfl, i, h, C, hc, rfl, hh⟩⟩
  refine ⟨f, hf, hF, fun i h ↦ ?_⟩
  obtain ⟨t, ht, _, _, rfl, h⟩ := hfb i h
  obtain ⟨_, _, _, _, htx, j, _, C, _, hx, h⟩ := ZFSet.mem_pairSep.mp h
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp htx
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hx
  exact ⟨_, (mem_genericSet hG.subset).mp ht, h⟩

/-- Choose a ground member whose tails work for arbitrarily large
indices in the intermediate extension. -/
theorem generic_diagonal (hG : IsGeneric Q G) (hu : IsPPointIn M.carrier U)
    (hp : IsProperIn M.carrier Q) (hg : Generates (M.extend _ hG).carrier U)
    {R : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop} (hr : Definable3 M.carrier R)
    (hmono : ∀ t ∈ G, ∀ i ∈ ZFSet.omega, ∀ C ∈ U, R t i C → ∀ B, B ⊆ C → R t i B)
    (hh : ∀ i ∈ ZFSet.omega, ∃ t ∈ G, ∃ C ∈ U, R t i C) :
    ∃ Y ∈ U, ∀ n ∈ ZFSet.omega, ∃ t ∈ G, ∃ m ∈ ZFSet.omega, n ⊆ m ∧ R t m (Y \ m) := by
  obtain ⟨f, hf, hF, hR⟩ := generic_choice hG TransitiveModel.omega_mem hu.mem hr hh
  have hv := hu.extend hp hG hg
  let N := (M.extend _ hG).carrier
  have hsub : M.carrier ⊆ N := subset_genericExtension _ hG.one_mem
  have hF' : ZFSet.IsFunc ZFSet.omega (generatedPPoint N U) f := by
    refine ⟨fun p hp ↦ ?_, hF.2⟩
    obtain ⟨i, hi, C, hc, rfl⟩ := ZFSet.mem_prod.mp (hF.1 hp)
    exact ZFSet.pair_mem_prod.mpr ⟨hi, mem_generatedPPoint.mpr
      ⟨hsub (hu.mem_model hc), hu.subset hc, C, hc, fun _ h ↦ h⟩⟩
  obtain ⟨Z, hz, hs⟩ := hv.diagonal hf hF'
  obtain ⟨-, -, Y, hy, hyz⟩ := mem_generatedPPoint.mp hz
  refine ⟨Y, hy, fun n hn ↦ ?_⟩
  obtain ⟨m, hm, hnm, hmz⟩ := hs n hn
  obtain ⟨t, ht, h⟩ := hR m hm
  refine ⟨t, ht, m, hm, hnm, hmono t ht m hm _ (apply_mem_codomain hF hm) h _ ?_⟩
  intro i hi
  obtain ⟨hi, him⟩ := ZFSet.mem_sdiff.mp hi
  apply hmz _ (hyz hi)
  rcases ZFSet.IsOrdinal.mem_trichotomous (isOrdinal_omega.mem hm)
      (isOrdinal_omega.mem (hu.subset hy hi)) with h | rfl | h
  · exact (isOrdinal_omega.mem (hu.subset hy hi)).isTransitive _ h
  · exact fun _ h ↦ h
  exact (him h).elim

end TopologyByExample.Forcing.PPointLimit
