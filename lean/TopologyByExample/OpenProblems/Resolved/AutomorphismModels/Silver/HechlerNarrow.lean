/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.JointProfiles.Profiles
public import TopologyByExample.OpenProblems.Resolved.UniverseProperties.TrivialityPrinciple
import TopologyByExample.Crosswalk.AssertDecl
import TopologyByExample.Forcing.HechlerIteration.Poset
import TopologyByExample.Forcing.HittingRows.Models
import TopologyByExample.Forcing.JointProfiles.Iterations
import TopologyByExample.Forcing.JointProfiles.Values
import TopologyByExample.Forcing.MixedIteration.Basic
import TopologyByExample.Forcing.PartitionPromise.SouslinFree
import TopologyByExample.Forcing.ProperModels.Assembly
import TopologyByExample.Forcing.ProperPreservation.NarrowTests
import TopologyByExample.Forcing.ProperPreservation.SplittingSteps
import TopologyByExample.Forcing.Universe.Borel
import TopologyByExample.Forcing.Universe.Splitting
import TopologyByExample.OpenProblems.Resolved.AutomorphismModels.Silver.Iterand

/-!
# Trivial automorphisms with Hechler forcing and with narrow sets

Add Hechler forcing to the iteration of Silver forcing and Cohen forcing. Then `𝔰 = ℵ₁` and
`𝔟 = cov(ℳ) = non(ℳ) = 𝔠 = ℵ₂` in the last model. If the forcing with narrow sets is added instead,
then `𝔰 = 𝔟 = ℵ₁` and `cov(ℳ) = non(ℳ) = 𝔠 = ℵ₂`. Both posets are `σ`-linked, so each automorphism
of the subsets of `ω` modulo finite sets is induced by a relation with finite rows. In each case
there are models with and without Souslin trees, and with each value of `2^ℵ₁ > 𝔠`.

* `exists_hechler_noTree_automorphismsInduced`, `exists_hechler_tree_automorphismsInduced`.
* `exists_narrow_noTree_automorphismsInduced`, `exists_narrow_tree_automorphismsInduced`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.TrivialInPowerRows

open TransitiveModel ProperIteration ProperPreservation PartitionPromise
open TrivialGluing Silver RowHitting LaverHitting Hechler

/-- Hechler forcing keeps escaping pairs. -/
private theorem supplies_hechler_keepsEscape {M : CTM.{u}} {κ : ZFSet.{u}} (hκ : κ ∈ M.carrier)
    (ho : ZFSet.IsOrdinal κ) :
    Supplies (hechlerSpec M hκ ho) fun N Q ↦ KeepsEscape N.carrier Q :=
  (hechlerBounded M _ _).supplies hκ ho fun _ hN ↦ by
    obtain ⟨e, he, hc⟩ := exists_isCopy_hechler _ _ hN
    exact (sigmaLinkedIn_of_isSigmaCentredIn (hc.isSigmaCentredIn rfl rfl he)).keepsEscape

/-- The forcing with narrow sets keeps escaping pairs. -/
private theorem supplies_narrow_keepsEscape {M : CTM.{u}} {κ : ZFSet.{u}} (hκ : κ ∈ M.carrier)
    (ho : ZFSet.IsOrdinal κ) :
    Supplies (narrowSpec M hκ ho) fun N Q ↦ KeepsEscape N.carrier Q :=
  (narrowBounded M (levels_binCode_mem M)).supplies hκ ho fun N hN ↦ by
    have hL := levels_binCode_mem M
    have hF : FS.{u} ∈ N.carrier := FS_mem
    have hP := ((narrowBounded M hL).poset hN).P_mem
    obtain ⟨f, hf, hff, hfi⟩ := isCountableIn_finSeqs_omega (M := N.carrier)
    let C := ZFSet.pairSep (fun x n ↦ ∃ s ∈ FS.{u}, HasStem s x ∧ ZFSet.pair s n ∈ f)
      ((narrowBounded M hL).poset hN).P ZFSet.omega
    have hm {x n : ZFSet.{u}} (h : ZFSet.pair x n ∈ C) :
        ∃ s ∈ FS.{u}, HasStem s x ∧ ZFSet.pair s n ∈ f := by
      obtain ⟨x', -, n', -, he, h⟩ := ZFSet.mem_pairSep.mp h
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
      exact h
    refine SigmaLinkedIn.keepsEscape ⟨C, pairSep_mem (by unfold HasStem; zfdef) hP omega_mem,
      fun x hx ↦ ?_, fun n hn x hx y hy hxn hyn ↦ ?_⟩
    · obtain ⟨s, hs, Y, -, hY, rfl⟩ := exists_narrow hL hN hx
      obtain ⟨n, hsn, -⟩ := hff.2 s hs
      have hn := (ZFSet.pair_mem_prod.mp (hff.1 hsn)).2
      exact ⟨n, hn, ZFSet.mem_pairSep.mpr ⟨_, hx, n, hn, rfl, s, hs, hasStem_union hY.1, hsn⟩⟩
    · obtain ⟨r, hr, hrx, hrn⟩ := hm hxn
      obtain ⟨r', hr', hry, hrn'⟩ := hm hyn
      obtain rfl := hfi r hr r' hr' n hn hrn hrn'
      obtain ⟨s, hs, Y, hYV, hY, rfl⟩ := exists_narrow hL hN hx
      obtain ⟨t, ht, Z, hZV, hZ, rfl⟩ := exists_narrow hL hN hy
      obtain rfl := HasStem.unique hr hs hrx (hasStem_union hY.1)
      obtain rfl := HasStem.unique hs ht hry (hasStem_union hZ.1)
      have hU := union_mem hYV hZV
      have hz := narrow_mem hL hN hs hU (hY.union hZ)
      exact ⟨_, hz, (narrow_le hL hN hs hs hU hYV (hY.union hZ) hY).mpr ⟨fun _ h ↦ h,
          fun _ h ↦ ZFSet.mem_union.mpr (.inl h), fun _ _ _ _ h ↦ h⟩,
        (narrow_le hL hN hs hs hU hZV (hY.union hZ) hZ).mpr ⟨fun _ h ↦ h,
          fun _ h ↦ ZFSet.mem_union.mpr (.inr h), fun _ _ _ _ h ↦ h⟩⟩

/-- The values which Hechler forcing gives. -/
private theorem givesValues_hechler {C : Iterands.{u}}
    (hC : ∀ M, Supplies (C M) fun N Q ↦ RowPreserving N.carrier Q) :
    GivesValues cohens (fun M ↦ hechlerSpec M aleph2In_mem isOrdinal_aleph2In) C
      true true true true true false false := by
  intro M T hT hCH _ hAll G hG
  have hAr := supplies_cohen_rowPreserving M aleph2In_mem isOrdinal_aleph2In
  have hD := supplies_limitMix (Φ := fun N Q ↦ RowPreservingFor N.carrier Q tailRows)
    (supplies_mix hT (hAr.mono fun _ _ h ↦ h tailRows)
      (supplies_silver_rowPreserving.mono fun _ _ h ↦ h tailRows))
    (supplies_hechler_rowPreservingFor aleph2In_mem isOrdinal_aleph2In)
  have hs := csIter_splittingNumberEqAleph1In hCH hAll.proper isLimitOrdinal_aleph2In.2.2
    (fun γ hγ K hK ↦ alternate_stage (Φ := fun N Q ↦ RowPreservingFor N.carrier Q tailRows) hD
      ((hC M).mono fun _ _ h ↦ h tailRows) hγ hK) (ZFSet.mem_insert _ _) hG
  have hcov := hAll.not_meagreCovering hCH hG
    (supplies_hechler_addsCohen M _ _).cofinally_nonlimit
  have hb := hAll.not_bounding hCH hG (supplies_hechler_addsDominating M _ _).cofinally_nonlimit
  exact .of_large (iff_of_true rfl hs) (iff_of_true rfl hb) (iff_of_true rfl hcov)
    (iff_of_true rfl (mt meagreUniformityEqAleph1In_implies_boundingNumberEqAleph1In hb))
    (mt dominatingNumberEqAleph1In_implies_boundingNumberEqAleph1In hb)
    (not_borelIn_of_not_meagreCoveringEqAleph1In hcov)

/-- The values which the forcing with narrow sets gives. -/
private theorem givesValues_narrow {C : Iterands.{u}}
    (hC : ∀ M, Supplies (C M) fun N Q ↦ RowPreserving N.carrier Q) :
    GivesValues cohens (fun M ↦ narrowSpec M aleph2In_mem isOrdinal_aleph2In) C
      true false true true true false false := by
  intro M T hT hCH _ hAll G hG
  obtain ⟨p, hpM, hp⟩ := exists_tripleCode (V := M.carrier)
  have hAr := supplies_cohen_rowPreserving M aleph2In_mem isOrdinal_aleph2In
  let Φ : ∀ N : CTM.{u}, ForcingPoset N.carrier → Prop := fun N Q ↦
    RowPreservingOn N.carrier Q (intervalRows p) (shrinking p)
  have hD : Supplies _ Φ := supplies_limitMix
    (supplies_mix hT (hAr.mono fun _ _ h ↦ RowPreservingFor.on (h (intervalRows p)))
      (supplies_silver_rowPreserving.mono fun _ _ h ↦ RowPreservingFor.on (h (intervalRows p))))
    (supplies_narrow_rowPreservingOn M aleph2In_mem isOrdinal_aleph2In hpM hp)
  obtain ⟨hb, hs⟩ := csIter_bounding_splitting hCH hAll.proper isLimitOrdinal_aleph2In.2.2 hpM hp
    (fun γ hγ K hK ↦ alternate_stage (Φ := Φ) hD
      ((hC M).mono fun _ _ h ↦ RowPreservingFor.on (h (intervalRows p))) hγ hK)
    (ZFSet.mem_insert _ _) hG
  have hcov := hAll.not_meagreCovering hCH hG
    (supplies_narrow_addsCohen M _ _).cofinally_nonlimit
  have hn := hAll.not_meagreUniformity hCH hG
    (supplies_narrow_makesMeagre M _ _).cofinally_nonlimit
  exact .of_large (iff_of_true rfl hs) (iff_of_false Bool.false_ne_true (not_not_intro hb))
    (iff_of_true rfl hcov) (iff_of_true rfl hn)
    (mt dominatingNumberEqAleph1In_implies_meagreCoveringEqAleph1In hcov)
    (not_borelIn_of_boundingNumberEqAleph1In hb)

/-- A model of `𝔰 = ℵ₁` and `𝔟 = cov(ℳ) = non(ℳ) = 𝔠 = ℵ₂`, with either value of `2^ℵ₁ > 𝔠`,
without Souslin trees, in which each automorphism of the subsets of `ω` modulo finite sets is
induced by a relation with finite rows. -/
theorem exists_hechler_noTree_automorphismsInduced (power : Bool) : ∃ N : CTM.{u},
    (UniverseProfile.withoutTree power true true true true true false false).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ AutomorphismsInducedIn N.carrier :=
  exists_noTree_of_iterand isCatcher_cohen
    (givesValues_hechler fun _ ↦ supplies_treePoset_rowPreserving _ _)
    (fun M ↦ supplies_hechler_isPicIn M _ _)
    (fun _ ↦ supplies_hechler_keepsEscape _ _) (fun M ↦ supplies_hechler_addsReal M _ _) power

/-- A model of `𝔰 = ℵ₁` and `𝔟 = cov(ℳ) = non(ℳ) = 𝔠 = ℵ₂`, with either value of `2^ℵ₁ > 𝔠`,
with a Souslin tree and without uncountable `Q`-sets, in which each automorphism of the subsets of
`ω` modulo finite sets is induced by a relation with finite rows. -/
theorem exists_hechler_tree_automorphismsInduced (power : Bool) : ∃ N : CTM.{u},
    (UniverseProfile.withTree power true true true true true false false).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ AutomorphismsInducedIn N.carrier :=
  exists_tree_of_iterand isCatcher_cohen
    (givesValues_hechler fun M ↦ supplies_cohen_rowPreserving M _ _)
    (fun M ↦ supplies_hechler_isPicIn M _ _)
    (fun _ ↦ supplies_hechler_keepsEscape _ _)
    (fun _ ↦ supplies_hechler_preservesSouslin _ _) power

/-- A model of `𝔰 = 𝔟 = ℵ₁` and `cov(ℳ) = non(ℳ) = 𝔠 = ℵ₂`, with either value of `2^ℵ₁ > 𝔠`,
without Souslin trees, in which each automorphism of the subsets of `ω` modulo finite sets is
induced by a relation with finite rows. -/
theorem exists_narrow_noTree_automorphismsInduced (power : Bool) : ∃ N : CTM.{u},
    (UniverseProfile.withoutTree power true false true true true false false).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ AutomorphismsInducedIn N.carrier :=
  exists_noTree_of_iterand isCatcher_cohen
    (givesValues_narrow fun _ ↦ supplies_treePoset_rowPreserving _ _)
    (fun M ↦ supplies_narrow_isPicIn M _ _)
    (fun _ ↦ supplies_narrow_keepsEscape _ _) (fun M ↦ supplies_narrow_addsReal M _ _) power

/-- A model of `𝔰 = 𝔟 = ℵ₁` and `cov(ℳ) = non(ℳ) = 𝔠 = ℵ₂`, with either value of `2^ℵ₁ > 𝔠`,
with a Souslin tree and without uncountable `Q`-sets, in which each automorphism of the subsets of
`ω` modulo finite sets is induced by a relation with finite rows. -/
theorem exists_narrow_tree_automorphismsInduced (power : Bool) : ∃ N : CTM.{u},
    (UniverseProfile.withTree power true false true true true false false).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ AutomorphismsInducedIn N.carrier :=
  exists_tree_of_iterand isCatcher_cohen
    (givesValues_narrow fun M ↦ supplies_cohen_rowPreserving M _ _)
    (fun M ↦ supplies_narrow_isPicIn M _ _)
    (fun _ ↦ supplies_narrow_keepsEscape _ _)
    (fun M ↦ supplies_narrow_preservesSouslin M _ _) power

assert_standard_axioms exists_hechler_noTree_automorphismsInduced
assert_standard_axioms exists_hechler_tree_automorphismsInduced
assert_standard_axioms exists_narrow_noTree_automorphismsInduced
assert_standard_axioms exists_narrow_tree_automorphismsInduced

end TopologyByExample.Forcing.TrivialInPowerRows
