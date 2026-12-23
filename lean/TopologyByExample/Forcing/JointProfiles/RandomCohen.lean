/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.RandomExtension.Borel
public import TopologyByExample.Forcing.RandomSouslin.Bounding.Models
public import TopologyByExample.Forcing.JointProfiles.Values
import TopologyByExample.Forcing.Examples.CohenAndRandomTheory
import TopologyByExample.Forcing.Examples.CountablyClosedAndCardinals
import TopologyByExample.Forcing.Examples.ModelProfiles
import TopologyByExample.Forcing.RandomExtension.Partition
import TopologyByExample.Forcing.RandomSouslin.StrongLimit
import TopologyByExample.Forcing.SouslinExtension.Models
import TopologyByExample.Forcing.Universe.Borel
import TopologyByExample.Forcing.Universe.Partition
import TopologyByExample.Forcing.Universe.Splitting
import all TopologyByExample.Forcing.RandomExtension.Borel
import all TopologyByExample.Forcing.RandomExtension.Model
import all TopologyByExample.Forcing.RandomSouslin.Models

/-!
# Cohen and random extensions with their profiles

Add `ℵ₂` Cohen reals to a ground model, or `ℵ₂` random reals to a ground model, to a Cohen
extension, to a model of `𝔟 > ℵ₁`, or to a model of a form of Martin's axiom. The theorems give the
model before the last extension, the generic filter and the final model together, so that further
principles which hold in such extensions can be added to the profile. In all these models `𝔠 = ℵ₂`.

To obtain `2^ℵ₁ > 𝔠` over a model of Martin's axiom, one adds `κ` random reals, where `κ` is a
strong limit cardinal of cofinality `ω₁`. There `𝔠 > ℵ₂`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel UniverseProfile CanjarIteration

/-- The poset adding `ℵ₂` Cohen reals to `M`. -/
noncomputable abbrev cohenAleph2 (M : CTM.{u}) : ForcingPoset M.carrier :=
  cohenPoset M.carrier (aleph2In M.carrier) aleph2In_mem

/-- The poset adding `ℵ₂` Cohen reals has size at most `ℵ₂`. -/
theorem cohenAleph2_card_le (M : CTM.{u}) :
    HasInjectionIn M.carrier (cohenAleph2 M).P (aleph2In M.carrier) :=
  hasInjectionIn_cohenPoset_card aleph2In_mem isCardinalIn_aleph2In (omega_subset_alephNatIn 2)

/-- The extension of a ground model by `ℵ₂` Cohen reals is a base for a further extension. -/
theorem IsGround.treeBase_cohen {power : Bool} {M : CTM.{u}} (hM : IsGround M.carrier power)
    {G : Set ZFSet.{u}} (hG : IsGeneric (cohenAleph2 M) G) :
    TreeBase (M.extend _ hG).carrier power :=
  hM.treeBase_of_ccc (cohenPoset_hasCCC aleph2In_mem)
    (cohenAleph2_card_le M) hG
    (cohenPoset_aleph2_continuumEqAleph2_of_ch M hM.ch hG) fun _ hT hTS ↦
      cohenPoset_preserves_binarySouslinTree M aleph2In_mem hG hT hTS

/-- **The Cohen model with its profile.** The model `N` is obtained by a last step from the
extension of `M` by `ℵ₂` Cohen reals. -/
theorem exists_cohen_tree (power : Bool) :
    ∃ (M : CTM.{u}) (G : Set ZFSet.{u}) (hG : IsGeneric (cohenAleph2 M) G) (N : CTM.{u}),
      IsGround M.carrier power ∧ ContinuumEqAleph2In (M.extend _ hG).carrier ∧
      LastStep (M.extend _ hG) N ∧
      (withTree power true false true true false false false).Holds N.carrier := by
  obtain ⟨M, hM⟩ := exists_isGround.{u} power
  obtain ⟨G, hG, -⟩ := exists_generic M (cohenAleph2 M) (cohenAleph2 M).one_mem_P
  have hCH := hM.ch
  have hc := cohenPoset_aleph2_continuumEqAleph2_of_ch M hCH hG
  have hs := cohenPoset_preserves_splitting_aleph1 M hCH aleph2In_mem hG
  have hb := cohenPoset_preserves_boundingNumberEqAleph1 M hCH aleph2In_mem hG
  have hd := cohenPoset_aleph2_not_dominatingNumberEqAleph1In M hG
  have hcov := cohenPoset_not_meagreCoveringEqAleph1In M aleph2In_mem
    not_hasInjectionIn_aleph2In_aleph1In hG
  have hn := cohenPoset_meagreUniformityEqAleph1In M aleph2In_mem
    (isOrdinal_aleph2In.isTransitive _ aleph1In_mem_aleph2In) hG
  obtain ⟨N, hN, h⟩ := hM.exists_withTree_of_ccc (cohenPoset_hasCCC aleph2In_mem)
    (cohenAleph2_card_le M) hG hc
    (fun _ hT hTS ↦ cohenPoset_preserves_binarySouslinTree M aleph2In_mem hG hT hTS)
    (.of_large (iff_of_true rfl hs) (iff_of_false Bool.false_ne_true (not_not_intro hb))
      (iff_of_true rfl hcov) (iff_of_false Bool.false_ne_true (not_not_intro hn)) hd
      (not_borelIn_of_boundingNumberEqAleph1In hb)) (by simp) (by simp)
  exact ⟨M, G, hG, N, hM, hc, hN, h⟩

/-- **The random model with its profile.** The model `N` is obtained by a last step from the
extension of `M` by `ℵ₂` random reals. -/
theorem exists_random_tree (power : Bool) :
    ∃ (M : CTM.{u}) (G : Set ZFSet.{u}) (hG : IsGeneric (randomAleph2 M) G) (N : CTM.{u}),
      IsGround M.carrier power ∧ RandomProfile (M.extend _ hG) ∧ LastStep (M.extend _ hG) N ∧
      (withTree power true false false false true false true).Holds N.carrier := by
  obtain ⟨M, hM⟩ := exists_isGround.{u} power
  obtain ⟨G, hG, -⟩ := exists_generic M (randomAleph2 M) (randomAleph2 M).one_mem_P
  have hd := chIn_implies_dominatingNumberEqAleph1In hM.ch
  have hb := dominatingNumberEqAleph1In_implies_boundingNumberEqAleph1In hd
  have hf := Bool.false_ne_true
  obtain ⟨hR, N, hN, h⟩ := hM.treeBase.exists_withTree_of_random (continuum_le_of_ch hM.ch) hG
    (iff_of_false hf (not_not_intro hb)) (iff_of_false hf (not_not_intro hd))
    (not_borelIn_of_boundingNumberEqAleph1In
      ((randomPoset_boundingNumberEqAleph1In_iff M _ _ hG).mpr hb))
    (iff_of_true rfl (randomAleph2_closedPartitionIn M hG hM.ch)) (by simp)
  exact ⟨M, G, hG, N, hM, hR, hN, h⟩

/-- **Random reals over Cohen reals, with the profile.** The model `N` is obtained by a last step
from the extension of `M` by `ℵ₂` Cohen reals and then `ℵ₂` random reals. -/
theorem exists_random_cohen_tree (power : Bool) :
    ∃ (M : CTM.{u}) (G : Set ZFSet.{u}) (hG : IsGeneric (cohenAleph2 M) G)
      (H : Set ZFSet.{u}) (hH : IsGeneric (randomAleph2 (M.extend _ hG)) H) (N : CTM.{u}),
      IsGround M.carrier power ∧ ContinuumEqAleph2In (M.extend _ hG).carrier ∧
      RandomProfile ((M.extend _ hG).extend _ hH) ∧ LastStep ((M.extend _ hG).extend _ hH) N ∧
      (withTree power true false true false true false false).Holds N.carrier := by
  obtain ⟨M, hM⟩ := exists_isGround.{u} power
  obtain ⟨G, hG, -⟩ := exists_generic M (cohenAleph2 M) (cohenAleph2 M).one_mem_P
  obtain ⟨H, hH, -⟩ := exists_generic (M.extend _ hG) (randomAleph2 (M.extend _ hG))
    (randomAleph2 (M.extend _ hG)).one_mem_P
  have hc := cohenPoset_aleph2_continuumEqAleph2_of_ch M hM.ch hG
  have hb := cohenPoset_preserves_boundingNumberEqAleph1 M hM.ch aleph2In_mem hG
  have hd := cohenPoset_aleph2_not_dominatingNumberEqAleph1In M hG
  obtain ⟨hR, N, hN, h⟩ := (hM.treeBase_cohen hG).exists_withTree_of_random (P := false) hc.2 hH
    (iff_of_false Bool.false_ne_true (not_not_intro hb)) (iff_of_true rfl hd)
    (not_borelIn_of_boundingNumberEqAleph1In
      ((randomPoset_boundingNumberEqAleph1In_iff _ _ _ hH).mpr hb))
    (iff_of_false Bool.false_ne_true (not_closedPartitionIn_of_not_dominatingNumberEqAleph1In
      (mt (randomPoset_dominatingNumberEqAleph1In_iff _ _ _ hH).mp hd))) (by simp)
  exact ⟨M, G, hG, H, hH, N, hM, hc, hR, hN, h⟩

/-- There are bases with `𝔠 = ℵ₂`, in which `𝔟 > ℵ₁` and Borel's conjecture fails. -/
theorem exists_treeBase_large_bounding (power : Bool) : ∃ V : CTM.{u}, TreeBase V.carrier power ∧
    ContinuumEqAleph2In V.carrier ∧ ¬ BoundingNumberEqAleph1In V.carrier ∧
    ¬ BorelIn V.carrier := by
  cases power
  · obtain ⟨V, hW, hc, hp, hMA, hCH, -, hb⟩ := exists_ctm_sigmaCentred_souslinPair.{u}
    exact ⟨V, ⟨iff_of_false Bool.false_ne_true (not_not_intro (hc.power_iff.mpr hp)), fun _ ↦ hW,
      hW.imp fun _ h ↦ ⟨h.1, h.2.1⟩⟩, hc, hb, not_borelIn_of_not_meagreCoveringEqAleph1In
        (martinAxiomSigmaCentredIn_implies_not_meagreCoveringEqAleph1In hMA hCH)⟩
  · obtain ⟨V, hS, -, hb, hc, hp, hX⟩ := exists_ctm_model7b_predicts.{u}
    exact ⟨V, ⟨iff_of_true rfl (mt hc.power_iff.mp hp), fun h ↦ (Bool.false_ne_true h.symm).elim,
      hS⟩, hc, hb, BorelIn.not_borelIn_of_exists_predicts hX⟩

/-- **Random reals over a model of `𝔟 > ℵ₁`, with the profile.** The model `N` is obtained by a last
step from the extension of `V` by `ℵ₂` random reals. -/
theorem exists_random_bounding_tree (power : Bool) :
    ∃ (V : CTM.{u}) (G : Set ZFSet.{u}) (hG : IsGeneric (randomAleph2 V) G) (N : CTM.{u}),
      TreeBase V.carrier power ∧ ContinuumEqAleph2In V.carrier ∧
      ¬ BoundingNumberEqAleph1In V.carrier ∧ RandomProfile (V.extend _ hG) ∧
      LastStep (V.extend _ hG) N ∧
      (withTree power true true true false true false false).Holds N.carrier := by
  obtain ⟨V, hV, hc, hb, hB⟩ := exists_treeBase_large_bounding.{u} power
  obtain ⟨G, hG, -⟩ := exists_generic V (randomAleph2 V) (randomAleph2 V).one_mem_P
  have hd := mt dominatingNumberEqAleph1In_implies_boundingNumberEqAleph1In hb
  obtain ⟨hR, N, hN, h⟩ := hV.exists_withTree_of_random (P := false) hc.2 hG (iff_of_true rfl hb)
    (iff_of_true rfl hd) (randomPoset_not_borelIn V _ _ hG hB)
    (iff_of_false Bool.false_ne_true (not_closedPartitionIn_of_not_dominatingNumberEqAleph1In
      (mt (randomPoset_dominatingNumberEqAleph1In_iff V _ _ hG).mp hd))) (by simp)
  exact ⟨V, G, hG, N, hV, hc, hb, hR, hN, h⟩

/-! ### Random reals over models of Martin's axiom -/

/-- The invariants after adding random reals to a model of Martin's axiom. -/
theorem InvariantValues.of_randomMartin {N : CTM.{u}} (h : RandomMartinProfile N) :
    InvariantValues N.carrier true true true false true false false := by
  obtain ⟨hs, hb, hn, hc, hB, -, -⟩ := h
  exact .of_large (iff_of_true rfl hs) (iff_of_true rfl hb)
    (iff_of_false Bool.false_ne_true (not_not_intro hc)) (iff_of_true rfl hn)
    (mt dominatingNumberEqAleph1In_implies_boundingNumberEqAleph1In hb) hB

/-- The invariants after adding random reals to a model of a restricted form of Martin's axiom. -/
theorem InvariantValues.of_randomKeeping {N : CTM.{u}} (h : RandomKeepingProfile N) :
    InvariantValues N.carrier true false true false true false false :=
  .of_large (iff_of_true rfl h.splitting)
    (iff_of_false Bool.false_ne_true (not_not_intro h.bounding))
    (iff_of_false Bool.false_ne_true (not_not_intro h.covering)) (iff_of_true rfl h.uniformity)
    h.dominating (not_borelIn_of_boundingNumberEqAleph1In h.bounding)

/-- **Random reals over a model of Martin's axiom, with the profile.** -/
theorem exists_random_martin :
    ∃ (V : CTM.{u}) (G : Set ZFSet.{u}) (hG : IsGeneric (randomAleph2 V) G),
      MartinAxiomAleph1In V.carrier ∧ ContinuumEqAleph2In V.carrier ∧
      ContinuumEqAleph2In (V.extend _ hG).carrier ∧
      (withoutTree false true true true false true false false).Holds (V.extend _ hG).carrier := by
  obtain ⟨V, -, hc, -, -, -, hp, -, -, -, -, -, -, hMA⟩ := exists_ctm_model4_ma_aleph1_profile.{u}
  obtain ⟨G, hG, -⟩ := exists_generic V (randomAleph2 V) (randomAleph2 V).one_mem_P
  have h := randomPoset_martinProfile V aleph2In_mem isOrdinal_aleph2In
    (omega_subset_alephNatIn 2) (fun _ h ↦ h) hMA hG
  have hcG := randomAleph2_continuum V hG hc.2
  exact ⟨V, G, hG, hMA, hc, hcG, (InvariantValues.of_randomMartin h).holds_withoutTree
    (continuumEqAleph2In_implies_not_chIn hcG) (iff_of_false Bool.false_ne_true
      (not_not_intro ((randomAleph2_power_iff V hG hc.2).mpr (hc.power_iff.mpr hp))))
    h.souslin h.qSet⟩

/-- **Random reals over a model of a restricted form of Martin's axiom, with the profile.** The
axiom concerns the posets which keep an increasing family of `ℵ₁` functions unbounded. -/
theorem exists_random_keeping :
    ∃ (V : CTM.{u}) (G : Set ZFSet.{u}) (hG : IsGeneric (randomAleph2 V) G),
      (∃ B ∈ V.carrier, Increasing (aleph1In V.carrier) B ∧
        Unbounded V.carrier (aleph1In V.carrier) B ∧ KeepingMartinAxiomIn V.carrier B) ∧
      BoundingNumberEqAleph1In V.carrier ∧ ¬ MeagreCoveringEqAleph1In V.carrier ∧
      ContinuumEqAleph2In V.carrier ∧ ContinuumEqAleph2In (V.extend _ hG).carrier ∧
      (withoutTree false true false true false true false false).Holds (V.extend _ hG).carrier := by
  obtain ⟨V, ⟨B, hB, hinc, hu, hMA⟩, hb, hC, hc, hp⟩ := exists_ctm_keepingMartinAxiom.{u}
  obtain ⟨G, hG, -⟩ := exists_generic V (randomAleph2 V) (randomAleph2 V).one_mem_P
  have h := randomPoset_keepingProfile V aleph2In_mem isOrdinal_aleph2In
    (omega_subset_alephNatIn 2) (fun _ h ↦ h) hB hinc hu hMA hb hC hG
  have hcG := randomAleph2_continuum V hG hc.2
  exact ⟨V, G, hG, ⟨B, hB, hinc, hu, hMA⟩, hb, hC, hc, hcG,
    (InvariantValues.of_randomKeeping h).holds_withoutTree
      (continuumEqAleph2In_implies_not_chIn hcG) (iff_of_false Bool.false_ne_true
        (not_not_intro ((randomAleph2_power_iff V hG hc.2).mpr hp))) h.souslin h.qSet⟩

/-- Over a model of `2^ℵ₁ ≤ ℵ₂` there is a cardinal `κ > ℵ₂` such that adding `κ` random reals gives
a model of `ℵ₂ < 𝔠 < 2^ℵ₁`. -/
theorem exists_random_continuumGt (V : CTM.{u}) (hp : HasInjectionIn V.carrier
    (powersetIn V.carrier (aleph1In V.carrier)) (aleph2In V.carrier)) :
    ∃ (κ : ZFSet.{u}) (hκ : κ ∈ V.carrier) (hω : ZFSet.omega ⊆ κ),
      IsCardinalIn V.carrier κ ∧ aleph2In V.carrier ∈ κ ∧
      ∀ G (hG : IsGeneric (randomPoset V.carrier κ hκ hω) G),
        ContinuumGtAleph2In (V.extend _ hG).carrier ∧
        ¬ PowerAleph1EqContinuumIn (V.extend _ hG).carrier := by
  obtain ⟨κ, hκ, hcard, h2, hF, hc, t, ht, htf, htd, htc, hts⟩ := exists_strong_limit V.carrier
  have hω : ZFSet.omega ⊆ κ := fun _ h ↦ h2 (omega_subset_alephNatIn 2 h)
  have h2κ : aleph2In V.carrier ∈ κ := by
    refine (ZFSet.IsOrdinal.subset_iff_eq_or_mem isOrdinal_aleph2In hcard.1).mp h2 |>.resolve_left
      fun h ↦ ?_
    have hshort : IsShortUnionIn V.carrier (aleph1In V.carrier) κ t := by
      refine ⟨htf, htd, htc, fun ξ θ h ↦ ?_⟩
      obtain ⟨θ', hθ', hcθ, hθθ, hsub⟩ := hts ξ θ h
      exact ⟨fun x hx ↦ hsub (hcθ.1.isTransitive _ hθθ hx), fun hi ↦ hcθ.2 θ hθθ
        (hasInjectionIn_trans hθ' hκ (trans hθ' hθθ) (hasInjectionIn_of_subset hθ' hsub) hi)⟩
    subst h
    exact hshort.not_hasInjectionIn_funsIn aleph1In_mem hκ ht (hasInjectionIn_aleph1_aleph2 hp)
  refine ⟨κ, hκ, hω, hcard, h2κ, fun G hG ↦
    ⟨fun h ↦ ?_, not_power_of_short_union V hκ hcard hω hF hc ht htf htd htc hts hG⟩⟩
  have hccc : HasCCC V.carrier (randomPoset V.carrier κ hκ hω) := randomPoset_hasCCC hκ hω
  refine (ccc_preserves_cardinals V _ hccc hG hκ hcard).2 _ h2κ ?_
  rw [← ccc_aleph2In_eq V _ hccc hG]
  exact hasInjectionIn_trans (subset_genericExtension _ hG.one_mem hκ) (powersetIn_mem omega_mem)
    aleph2In_mem (randomPoset_adds_kappa_reals V hκ hω
      (hasInjectionIn_infinite_ord_prod_omega hκ hcard.1 hω) hG) h

/-- **Many random reals over a model of Martin's axiom, with the profile.** Here `𝔠 > ℵ₂`. -/
theorem exists_random_martin_power :
    ∃ (V : CTM.{u}) (κ : ZFSet.{u}) (hκ : κ ∈ V.carrier) (hω : ZFSet.omega ⊆ κ)
      (G : Set ZFSet.{u}) (hG : IsGeneric (randomPoset V.carrier κ hκ hω) G),
      MartinAxiomAleph1In V.carrier ∧ ContinuumEqAleph2In V.carrier ∧
      IsCardinalIn V.carrier κ ∧ aleph2In V.carrier ∈ κ ∧
      ContinuumGtAleph2In (V.extend _ hG).carrier ∧
      (withoutTree true true true true false true false false).Holds (V.extend _ hG).carrier := by
  obtain ⟨V, -, hc, -, -, -, hp, -, -, -, -, -, -, hMA⟩ := exists_ctm_model4_ma_aleph1_profile.{u}
  obtain ⟨κ, hκ, hω, hcard, h2, H⟩ := exists_random_continuumGt V (hc.power_iff.mpr hp)
  obtain ⟨G, hG, -⟩ := exists_generic V (randomPoset V.carrier κ hκ hω)
    (ForcingPoset.one_mem_P _)
  obtain ⟨hgt, hpG⟩ := H G hG
  have h := randomPoset_martinProfile V hκ hcard.1 hω (hcard.1.isTransitive _ h2) hMA hG
  exact ⟨V, κ, hκ, hω, G, hG, hMA, hc, hcard, h2, hgt,
    (InvariantValues.of_randomMartin h).holds_withoutTree
      (fun hCH ↦ chIn_implies_not_continuumGtAleph2In hCH hgt) (iff_of_true rfl hpG)
      h.souslin h.qSet⟩

/-- **Many random reals over a model of a restricted form of Martin's axiom, with the profile.**
Here `𝔠 > ℵ₂`. -/
theorem exists_random_keeping_power :
    ∃ (V : CTM.{u}) (κ : ZFSet.{u}) (hκ : κ ∈ V.carrier) (hω : ZFSet.omega ⊆ κ)
      (G : Set ZFSet.{u}) (hG : IsGeneric (randomPoset V.carrier κ hκ hω) G),
      (∃ B ∈ V.carrier, Increasing (aleph1In V.carrier) B ∧
        Unbounded V.carrier (aleph1In V.carrier) B ∧ KeepingMartinAxiomIn V.carrier B) ∧
      BoundingNumberEqAleph1In V.carrier ∧ ¬ MeagreCoveringEqAleph1In V.carrier ∧
      ContinuumEqAleph2In V.carrier ∧ IsCardinalIn V.carrier κ ∧ aleph2In V.carrier ∈ κ ∧
      ContinuumGtAleph2In (V.extend _ hG).carrier ∧
      (withoutTree true true false true false true false false).Holds (V.extend _ hG).carrier := by
  obtain ⟨V, ⟨B, hB, hinc, hu, hMA⟩, hb, hC, hc, hp⟩ := exists_ctm_keepingMartinAxiom.{u}
  obtain ⟨κ, hκ, hω, hcard, h2, H⟩ := exists_random_continuumGt V hp
  obtain ⟨G, hG, -⟩ := exists_generic V (randomPoset V.carrier κ hκ hω)
    (ForcingPoset.one_mem_P _)
  obtain ⟨hgt, hpG⟩ := H G hG
  have h := randomPoset_keepingProfile V hκ hcard.1 hω (hcard.1.isTransitive _ h2) hB hinc hu hMA
    hb hC hG
  exact ⟨V, κ, hκ, hω, G, hG, ⟨B, hB, hinc, hu, hMA⟩, hb, hC, hc, hcard, h2, hgt,
    (InvariantValues.of_randomKeeping h).holds_withoutTree
      (fun hCH ↦ chIn_implies_not_continuumGtAleph2In hCH hgt) (iff_of_true rfl hpG)
      h.souslin h.qSet⟩

end TopologyByExample.Forcing
