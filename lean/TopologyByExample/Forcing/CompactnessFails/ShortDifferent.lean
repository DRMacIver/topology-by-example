/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CompactnessFails.DifferentPoset
public import TopologyByExample.Forcing.CompactnessFails.DifferentStrings
public import TopologyByExample.Forcing.CompactnessFails.LongFamily
public import TopologyByExample.Forcing.CompactnessFails.ShortHechler
public import TopologyByExample.Forcing.CompactnessFails.WideUnbounded
import TopologyByExample.Forcing.Examples.CardinalInjectionHelpers
import TopologyByExample.Forcing.Examples.NSVGammaNDefs
import TopologyByExample.Forcing.Examples.SigmaCentredPart2Base
import TopologyByExample.Forcing.Layer024
import TopologyByExample.Forcing.MillerModels.Models
import TopologyByExample.Forcing.Universe.Borel
import TopologyByExample.Forcing.Universe.Partition
import TopologyByExample.Forcing.Universe.Splitting
import all TopologyByExample.Forcing.ConvergenceModels.TowerFamilyModels
import all TopologyByExample.Forcing.Universe.Realised

/-!
# Large tower families with `non(ℳ) = cov(ℳ) = 𝔟 = ℵ₁ < 𝔡`

Iterate eventually different forcing with finite supports in `ω₁` steps over a model of
`𝔱 = 𝔠 = 2^ℵ₁ = ℵ₂`. The reals added at the successor stages show that `non(ℳ)` and `cov(ℳ)` are
`ℵ₁`. An increasing unbounded family of length `ω₂` of the first model remains unbounded, so `𝔡` is
not `ℵ₁`. The tower families of the first model remain.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.CompactnessFails

open TransitiveModel UniverseProfile TowerFamily CanjarIteration

/-- **The short iteration of eventually different forcing.** Over a model of `𝔠 = 2^ℵ₁ = ℵ₂` with an
increasing unbounded family of length `ω₂` there is a ccc extension which is the union of `ω₁`
levels, in which each level has a Cohen real over it and a dense set of finite sequences which
avoids its points. The family remains unbounded, and Souslin trees of the first model remain
Souslin trees. -/
theorem exists_short_different (M : CTM.{u}) (hc : ContinuumEqAleph2In M.carrier)
    (hp : PowerAleph1EqContinuumIn M.carrier) {B : ZFSet.{u}} (hB : B ∈ M.carrier)
    (hu : Unbounded M.carrier (aleph2In M.carrier) B) (hinc : Increasing (aleph2In M.carrier) B)
    (hdown : ∀ ξ n v w, w ∈ v → ZFSet.pair ξ (ZFSet.pair n v) ∈ B →
      ZFSet.pair ξ (ZFSet.pair n w) ∈ B) :
    ∃ (P : ForcingPoset M.carrier) (G : Set ZFSet.{u}) (hG : IsGeneric P G)
      (V : ZFSet.{u} → Set ZFSet.{u}), HasCCC M.carrier P ∧
      HasInjectionIn M.carrier P.P (aleph2In M.carrier) ∧
      (∀ W ∈ M.carrier, IsBinarySouslinTreeIn M.carrier W →
        IsBinarySouslinTreeIn (M.extend P hG).carrier W) ∧
      IsLevels M.carrier (M.extend P hG).carrier V ∧
      (∀ β ∈ aleph1In (M.extend P hG).carrier, ∃ x ∈ (M.extend P hG).carrier,
        x ⊆ rndBinSeqs ∧ Avoids (V β) x) ∧
      (∀ β ∈ aleph1In (M.extend P hG).carrier, ∃ c ∈ cantorRealsIn (M.extend P hG).carrier,
        ∀ T ∈ V β, IsNowhereDenseTree T → ¬ InTreeBody c T) ∧
      Unbounded (M.extend P hG).carrier (aleph2In M.carrier) B := by
  let I := Frame.short M.carrier
  have hL : I.L = aleph1In M.carrier := rfl
  have hW : I.W = aleph2In M.carrier := rfl
  have hLi := ZFSet.mem_insert I.L I.L
  have hpow := hasInjectionIn_trans (powersetIn_mem aleph1In_mem) (powersetIn_mem omega_mem)
    aleph2In_mem hp hc.2
  have hbound (P : ForcingPoset M.carrier) (hP : HasCCC M.carrier P) (G : Set ZFSet.{u})
      (hG : IsGeneric P G) : ∀ K ∈ (M.extend _ hG).carrier,
        IsCountableIn (M.extend _ hG).carrier K → K ⊆ I.W → ∃ β ∈ I.W, K ⊆ β := by
    rw [hW, ← ccc_aleph2In_eq M P hP hG]
    exact fun K hK hKc hKs ↦ exists_bound_of_hasInjectionIn_aleph1_aleph2 hK hKs
      (hasInjectionIn_trans hK omega_mem aleph1In_mem hKc
        (hasInjectionIn_of_subset omega_mem (omega_subset_alephNatIn 1)))
  obtain ⟨book, hb, hbf, h⟩ := I.exists_different_book hB fun book hb hbf α hα hP K hK hKu ↦ by
    have h := (ccc_aleph2_poset_pow1To2_of_pow1To2 M _ hP
      (Frame.hasInjectionIn_conds_short (ZFSet.mem_insert_of_mem _ hα)) hpow hK).1
    have hsub : M.carrier ⊆ (M.extend _ hK).carrier := subset_genericExtension _ hK.one_mem
    rw [ccc_aleph2In_eq M _ hP hK] at h
    exact Different.exists_stage (hsub I.W_mem) (omega_subset_alephNatIn 2)
      ((hasInjectionIn_card_prod_self aleph2In_mem isCardinalIn_aleph2In
        (omega_subset_alephNatIn 2)).in_larger_model hsub) h (hsub hB) (hbound _ hP K hK) hinc hKu
      hdown
  have hccc := h.ccc hLi
  have hub := Frame.IsDifferentBook.unbounded I hb hbf h hB
    (omega_subset_alephNatIn 1 ZFSet.omega_zero)
    (isLimitOrdinal_aleph2In (M := M.carrier)).2.2 isOrdinal_aleph2In
    (fun α hα G hG ↦ hbound _ (h.ccc hα) G hG) hinc hu
  obtain ⟨G, hG, -⟩ := exists_generic M (I.poset book hb hbf I.L hLi) (ForcingPoset.one_mem_P _)
  have hreal {β : ZFSet.{u}} (hβ : β ∈ I.L) :
      (∃ x ∈ (M.extend _ hG).carrier, x ⊆ rndBinSeqs ∧ Avoids (I.level G β) x) ∧
      ∃ c ∈ cantorRealsIn (M.extend _ hG).carrier, ∀ T ∈ I.level G β, IsNowhereDenseTree T →
        ¬ InTreeBody c T := by
    have hs : insert β β ∈ I.L := (isLimitOrdinal_aleph1In (M := M.carrier)).2.2 β hβ
    have hsi := ZFSet.mem_insert_of_mem I.L hs
    have hβi := ZFSet.mem_insert_of_mem I.L hβ
    have hK := I.iter_generic_restrict hb hbf hLi hsi (I.stage_subset hsi) hG
    have hK' := I.iter_generic_restrict hb hbf hLi hβi (I.stage_subset hβi) hG
    have hr : I.res (I.res G (insert β β)) β = I.res G β := by
      ext p
      exact ⟨fun h ↦ ⟨h.1.1, h.2⟩, fun h ↦ ⟨⟨h.1, I.conds_mono (trans I.L_mem hβ)
        (trans I.L_mem hs) (fun _ h ↦ ZFSet.mem_insert_of_mem _ h) h.2⟩, h.2⟩⟩
    have hK'' : IsGeneric (I.before hb hbf hβ) (I.res (I.res G (insert β β)) β) := hr ▸ hK'
    have hsub : (M.extend _ hK).carrier ⊆ (M.extend _ hG).carrier :=
      I.extend_subset hb hbf hLi hsi (I.stage_subset hsi) hK hG rfl
    have hlev : (M.extend _ hK'').carrier = I.level G β := by
      change genericExtension _ _ _ = genericExtension _ _ _
      rw [hr]
      rfl
    obtain ⟨hgood, -, hstage⟩ := h β hβ
    have hst := hstage _ hK'' (hub β hβi _ hK'')
    obtain ⟨H, hH, hHO, hdir, hgen⟩ := I.stage_generic (hβ := hβ) (hα := hsi) hgood hK hK''
    have hMK : M.carrier ⊆ (M.extend _ hK'').carrier := subset_genericExtension _ hK''.one_mem
    have hR := I.eval_mem_ext (N := (M.extend _ hK'').carrier) hMK (apply_mem_codomain hbf hβ)
      (genericSet_mem_genericExtension _ hK''.toIsFilter)
    have hNK : (M.extend _ hK'').carrier ⊆ (M.extend _ hK).carrier :=
      I.extend_subset hb hbf hsi hβi (fun _ h ↦ ZFSet.mem_insert_of_mem _ h) hK'' hK rfl
    have hgs : GenericSet (M.extend _ hK'').carrier (M.extend _ hK).carrier I.W _ H :=
      ⟨hH, hHO, hdir, hgen⟩
    obtain ⟨x, hx, hxs, hxa⟩ := hst.exists_strings (hMK I.W_mem) hR hNK hgs
    obtain ⟨c, hc, hcT⟩ := hst.exists_cohen (hMK I.W_mem) hR hNK hgs
    obtain ⟨hcN, hcf⟩ := mem_cantorRealsIn.mp hc
    exact ⟨⟨x, hsub hx, hxs, hlev ▸ hxa⟩, c, mem_cantorRealsIn.mpr ⟨hsub hcN, hcf⟩,
      fun T hT ↦ hcT T (hlev ▸ hT)⟩
  have h1 : aleph1In (M.extend _ hG).carrier = I.L := ccc_aleph1In_eq M _ hccc hG
  refine ⟨_, G, hG, I.level G, hccc, Frame.hasInjectionIn_conds_short hLi, fun W hW hWT ↦ ?_,
    I.isLevels hb hbf hL (fun α hα ↦ h.ccc hα) hG, ?_, ?_, hub I.L hLi G hG⟩
  · exact b3_prod_souslinTreePoset_hasCCC_preserves_binarySouslinTree M _ hW hWT
      (h.prod_ccc (b3SouslinTreePoset_hasCCC W hW hWT) hLi) hG
  · rw [h1]
    exact fun β hβ ↦ (hreal hβ).1
  · rw [h1]
    exact fun β hβ ↦ (hreal hβ).2

/-- `𝔟 = non(ℳ) = cov(ℳ) = ℵ₁ < 𝔡`, with no partition of the Cantor space into `ℵ₁` closed sets,
`2^ℵ₁ = 𝔠 = ℵ₂`, a Souslin tree, no uncountable `Q`-set and a large tower family. -/
theorem realised_different_towerFamily :
    ∃ N : CTM.{u}, (withTree false true false true false false false false).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ LargeTowerFamilyIn N.carrier := by
  obtain ⟨M, ⟨W, hW, hWT, hN⟩, hc, hp, hMA, hCH, -, hbM⟩ :=
    exists_ctm_sigmaCentred_souslinPair.{u}
  obtain ⟨B, hB, hu, hinc, hdown, T, hTM, hTf, hBT⟩ := exists_long_family hbM hc.2
  obtain ⟨P, G, hG, V, hP, hs, hT, hV, hx, hr, hu'⟩ :=
    exists_short_different M hc hp hB hu hinc hdown
  have hsub : M.carrier ⊆ (M.extend P hG).carrier := subset_genericExtension P hG.one_mem
  obtain ⟨hc', hp'⟩ := continuum_of_ccc M P hP hs hc hp hG
  have h2 := ccc_aleph2In_eq M P hP hG
  have hd : ¬ DominatingNumberEqAleph1In (M.extend P hG).carrier := by
    refine not_dominatingNumberEqAleph1In_of_family (hsub hB) (T := T) (h2 ▸ hu') (h2 ▸ hinc)
      (fun ξ hξ ↦ ?_) fun ξ n v h ↦ (hBT ξ n v h).2
    obtain ⟨h, h'⟩ := mem_omegaFunsIn.mp (apply_mem_codomain hTf (h2 ▸ hξ))
    exact mem_omegaFunsIn.mpr ⟨hsub h, h'⟩
  have hC := not_closedPartitionIn_of_not_dominatingNumberEqAleph1In hd
  have hM := hV.meagreUniformityEqAleph1In hr
  have hcov := hV.meagreCoveringEqAleph1In hx
  have hb := meagreUniformityEqAleph1In_implies_boundingNumberEqAleph1In hM
  have hB' := not_borelIn_of_boundingNumberEqAleph1In hb
  have h0 := continuumEqAleph2In_implies_not_chIn hc'
  have h1 := meagreUniformityEqAleph1In_implies_splittingNumberEqAleph1In hM
  obtain ⟨N, hMN, h⟩ := exists_treeStep_of_pair (M.extend P hG)
    (s := true) (b := false) (d := true) (c := false) (n := false) (B := false) (P := false)
    (by constructor <;> simp [withTree, *])
    (hN _ hsub (ccc_aleph1In_eq M P hP hG) (hT W hW hWT)) (by simp) (by simp)
  have hcN := hMN.lastStep.continuumEqAleph2In hc'
  exact ⟨N, h, hcN, ((keepsCardinals_of_ccc M P hP hG).trans hMN.keepsCardinals).largeTowerFamilyIn
    (towerNumberEqContinuumIn_of_martin hMA) hCH hcN.2⟩

end TopologyByExample.Forcing.CompactnessFails
