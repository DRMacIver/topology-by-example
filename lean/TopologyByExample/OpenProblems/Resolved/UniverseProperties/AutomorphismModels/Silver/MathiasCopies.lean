/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.JointProfiles.TowerSteps
public import TopologyByExample.Forcing.ProperIteration.Iterands
public import TopologyByExample.Forcing.ProperModels.Reals
public import TopologyByExample.Forcing.TrivialInPowerRows.Escape
public import TopologyByExample.Forcing.UnseparatedSteps.StepFamily
public import TopologyByExample.Forcing.FarRelationRows.AtStages
import all TopologyByExample.Forcing.Mathias.Basic
import TopologyByExample.Forcing.CoherentTree.Truth
import TopologyByExample.Forcing.Examples.PFADefs
import all TopologyByExample.Forcing.Examples.PFADefs
import TopologyByExample.Forcing.MixedIteration.Basic
import TopologyByExample.Forcing.PartitionForcing.Definability
import TopologyByExample.Forcing.ProperModels.TraceReflect
import TopologyByExample.Forcing.FarRelationRows.TreePosets
import TopologyByExample.OpenProblems.Resolved.UniverseProperties.AutomorphismModels.Silver.MathiasEscape

/-!
# Copies of Mathias forcing

Mathias forcing is given by bounded formulas with the parameter `ω`, so it belongs to all suitable
submodels which contain a copy of it (`inSubmodels_mathias`). If a poset belongs to all these
submodels and preserves the sets which meet every row of a relation `e` in the submodel, then its
copies do the same (`rowPreservingFor_of_isCopy`). By pure decision Mathias forcing preserves the
rows with two members which code the subsets of `ω`. Hence all its copies preserve them.

The property of adding an unsplit set and the property of keeping towers also pass to copies.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.FarQSetRows

open TransitiveModel ProperIteration FarRelationRows RowHitting PPointLimit CanjarIteration Mathias
open PartitionTight
open NamedOrder (IsCopy)
open TrivialInPowerRows (Digits mathiasPoset_keepsEscape)

section Copies

variable {V : Set ZFSet.{u}} [TransitiveModel V] {R Q : ForcingPoset V} {π e p : ZFSet.{u}}

/-- **Copies preserve the same sets.** If the poset belongs to all suitable submodels which contain
the copy, and it preserves the sets which meet the rows of `e`, then the copy preserves them. -/
theorem rowPreservingFor_of_isCopy (C : IsCopy R Q π) (hd : InSubmodels R Q)
    (hQ : RowPreservingFor V Q e) : RowPreservingFor V R e := by
  intro θ N H T hθ hr h1 hs hn hP hle he hme hH hit hT hTP
  have hm : Model V θ N := ⟨hθ, hr, h1, hn⟩
  obtain ⟨hP', hle'⟩ := hd θ N hm hs hP hle
  obtain ⟨π, hπ, C⟩ := C.exists_mem_submodel hm hP hle hP' hle'
  have hne : ∃ x, x ∈ N := ⟨_, hπ⟩
  have hω := elemSubmodel_omega_mem hθ hr hm.omega hn.2.2 hne
  obtain ⟨S, hS, hgen, hpre⟩ := hQ hθ hr h1
    (powerset_mem_of_copy C hθ hr hm.omega hs (hn.2.2.1 hP')) hn hP' hle' he hme hH hit
      (C.map_mem_submodel hm hπ hP' hTP hT) (C.map_mem hTP)
  obtain ⟨a, ha, rfl⟩ := C.onto S hS.mem_left
  refine ⟨a, (C.le_iff a ha T hTP).mpr hS, C.isNGenericIn hm hπ hP' ha hgen, fun D hD hDt r hr ↦ ?_⟩
  obtain ⟨q, hq, w, hw, h1, h2⟩ := hpre _ (sep_mem_model hm (prod_mem_submodel hm hP' hω)
    (R := fun z ↦ ∃ q ∈ Q.P, ∃ i ∈ ZFSet.omega.{u}, z = ZFSet.pair q i ∧ ∃ a ∈ R.P,
      ZFSet.pair a q ∈ π ∧ ZFSet.pair a i ∈ D) (by bdef hne)) (fun q hq m hmω ↦ by
      obtain ⟨b, hb, rfl⟩ := C.onto q hq
      obtain ⟨i, hi, hie, d, hd, hdb, hdi⟩ := hDt b hb m hmω
      exact ⟨i, hi, hie, _, C.map_mem hd, (C.le_iff d hd b hb).mp hdb, ZFSet.mem_sep.mpr
        ⟨ZFSet.pair_mem_prod.mpr ⟨C.map_mem hd, hi⟩, _, C.map_mem hd, i, hi, rfl, d, hd,
          (C.pair_iff hd).mpr rfl, hdi⟩⟩) _ ((C.le_iff r hr.mem_left a ha).mp hr)
  obtain ⟨-, i, hiH, hqi⟩ := ZFSet.mem_sep.mp hq
  obtain ⟨-, q', -, i', -, h, d, hd, hdq, hdi⟩ := ZFSet.mem_sep.mp hqi
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h
  have he := (C.pair_iff hd).mp hdq
  obtain ⟨v, hv, rfl⟩ := C.onto w hw
  exact ⟨d, ZFSet.mem_sep.mpr ⟨hd, i, hiH, hdi⟩, v, hv, (C.le_iff v hv r hr.mem_left).mpr h1,
    (C.le_iff v hv d hd).mpr (he.symm ▸ h2)⟩

/-- **Mathias forcing** belongs to all suitable submodels which contain a copy of it. -/
theorem inSubmodels_mathias (C : IsCopy R (mathiasPoset V) π) : InSubmodels R (mathiasPoset V) := by
  intro θ N hm hs hP _
  have hωN : ZFSet.omega.{u} ∈ N :=
    elemSubmodel_omega_mem hm.mem hm.regular hm.omega hm.elem.2.2 ⟨_, hP⟩
  have hFN : finSeqs ZFSet.omega.{u} ∈ N :=
    elemSubmodel_finSeqs_mem hm.mem hm.regular hm.omega hm.elem.2.2 hωN hωN
  have hFV : finSeqs ZFSet.omega.{u} ∈ V := finSeqs_mem_of_mem omega_mem
  have hH := C.carrier_mem_hered hm hs fun T hT ↦ subset_mem_heredCardLtIn_of_mem hm.mem
    hm.regular.1 (trans (ForcingPoset.P_mem _) hT) (hm.elem.2.2.1 hFN)
      ((mem_powersetIn hFV).mp (ZFSet.mem_sep.mp (show T ∈ mathiasP V from hT)).1).2
  have hQN : (mathiasPoset V).P ∈ N := by
    refine mem_submodel_of_def hm hH ((PureDelta0.subset 0 1).and
      (PureDelta0.bex 1 (delta0_codeOn 1 0 3)))
      (ρ := fun | 0 => finSeqs ZFSet.omega | _ => ZFSet.omega) (fun i ↦ ?_) fun T hT ↦ ?_
    · rcases i with _ | i
      exacts [hFN, hωN]
    · change T ∈ mathiasP V ↔ _
      rw [mathiasP, ZFSet.mem_sep, mem_powersetIn hFV, and_iff_right hT]
      rfl
  refine ⟨hQN, ?_⟩
  let S := ZFSet.prod (mathiasPoset V).P (mathiasPoset V).P
  have hprod : S ∈ N := prod_mem_submodel hm hQN hQN
  refine mem_submodel_of_def hm (subset_mem_heredCardLtIn_of_mem hm.mem hm.regular.1
    (ForcingPoset.le_mem _) (hm.elem.2.2.1 hprod) (ForcingPoset.le_subset _))
    ((PureDelta0.mem 0 3).and (PureDelta0.bex_pair 0 (delta0_orderOn 1 0 3 4)))
    (ρ := fun | 0 => finSeqs ZFSet.omega | 1 => ZFSet.omega | _ => S) (fun i ↦ ?_) fun T _ ↦ ?_
  · rcases i with _ | _ | i
    exacts [hFN, hωN, hprod]
  · change T ∈ mathiasLe V ↔ _
    rw [mathiasLe, ZFSet.mem_sep]
    rfl

/-- The rows of a coding are given by two injections with disjoint ranges. -/
theorem exists_digits (hp : IsCoding p) : ∃ c₀ c₁, Digits c₀ c₁ ∧ pairRows p = c₀ ∪ c₁ := by
  have h0 := empty_mem_zfNat_two.{u}
  have h1 := one_mem_zfNat_two.{u}
  let c (d : ZFSet.{u}) := ZFSet.pairSep (fun m i ↦ ZFSet.pair (ZFSet.pair m d) i ∈ p)
    ZFSet.omega ZFSet.omega
  have hm {d m i : ZFSet.{u}} (hd : d ∈ zfNat.{u} 2) :
      ZFSet.pair m i ∈ c d ↔ ZFSet.pair (ZFSet.pair m d) i ∈ p := by
    refine Filling.pair_mem_pairSep.trans ⟨fun h ↦ h.2.2, fun h ↦ ?_⟩
    obtain ⟨hmd, hi⟩ := ZFSet.pair_mem_prod.mp (hp.1.1 h)
    exact ⟨(ZFSet.pair_mem_prod.mp hmd).1, hi, h⟩
  have hinj {d : ZFSet.{u}} (hd : d ∈ zfNat.{u} 2) :
      IsInjection ZFSet.omega ZFSet.omega (c d) := by
    refine ⟨⟨fun z hz ↦ ?_, fun m hmω ↦ ?_⟩, fun m _ m' _ i _ h h' ↦
      (hp.inj ((hm hd).mp h) ((hm hd).mp h')).1⟩
    · obtain ⟨m, hm, i, hi, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
      exact ZFSet.pair_mem_prod.mpr ⟨hm, hi⟩
    · obtain ⟨i, -, h⟩ := hp.exists_code hmω hd
      exact ⟨i, (hm hd).mpr h, fun j hj ↦
        (isFunction_of_isFunc hp.1).2 _ _ _ ((hm hd).mp hj) h⟩
  refine ⟨c ∅, c (zfNat 1), ⟨hinj h0, hinj h1, fun m m' i h h' ↦ ?_⟩, ?_⟩
  · have := (hp.inj ((hm h0).mp h) ((hm h1).mp h')).2
    exact ZFSet.notMem_empty ∅ (this.symm.subset (show ∅ ∈ zfNat.{u} 1 from ZFSet.mem_insert _ _))
  · ext z
    refine ⟨fun hz ↦ ?_, fun hz ↦ ?_⟩
    · obtain ⟨m, -, i, -, rfl, d, hd, h⟩ := ZFSet.mem_pairSep.mp hz
      rcases mem_zfNat_two_iff.mp hd with rfl | rfl
      exacts [ZFSet.mem_union.mpr (.inl ((hm h0).mpr h)),
        ZFSet.mem_union.mpr (.inr ((hm h1).mpr h))]
    · rcases ZFSet.mem_union.mp hz with hz | hz <;>
        obtain ⟨m, hmω, i, hi, rfl, h⟩ := ZFSet.mem_pairSep.mp hz
      exacts [ZFSet.mem_pairSep.mpr ⟨m, hmω, i, hi, rfl, _, h0, h⟩,
        ZFSet.mem_pairSep.mpr ⟨m, hmω, i, hi, rfl, _, h1, h⟩]

/-- All copies of Mathias forcing preserve the rows of a coding. -/
theorem rowPreservingFor_mathias_copy (hp : IsCoding p) (C : IsCopy R (mathiasPoset V) π) :
    RowPreservingFor V R (pairRows p) := by
  obtain ⟨c₀, c₁, hc, he⟩ := exists_digits hp
  exact rowPreservingFor_of_isCopy C (inSubmodels_mathias C)
    (he ▸ mathiasPoset_keepsEscape c₀ c₁ hc)

end Copies

/-! ### Properties of the extension -/

/-- Keeping towers passes to copies. -/
theorem passesToCopies_keepsTowers : PassesToCopies.{u} KeepsTowers := by
  intro N R Q π C h T hT ht hf H hH
  obtain ⟨H', hH', he⟩ := C.exists_extend hH
  exact fun A hA ↦ h T hT ht hf H' hH' A (he ▸ hA)

/-- An unsplit set is added by each copy. -/
theorem passesToCopies_addsUnsplit : PassesToCopies.{u} AddsUnsplit := by
  intro N R Q π C h H hH
  obtain ⟨H', hH', he⟩ := C.exists_extend hH
  obtain ⟨A, hA, h⟩ := h H' hH'
  exact ⟨A, he ▸ hA, h⟩

variable {M : CTM.{u}}

/-- All copies of the Mathias iterands preserve the rows of a coding. -/
theorem supplies_mathias_copiesHave {p : ZFSet.{u}} (hp : IsCoding p) :
    Supplies (mathiasIterSpec M)
      (CopiesHave fun N Q ↦ RowPreservingFor N.carrier Q (pairRows p)) :=
  supplies_mathias.mono fun _ _ h _ _ C ↦ by
    subst h
    exact rowPreservingFor_mathias_copy hp C

/-- The conditions of the Mathias iterands are small. -/
theorem supplies_mathias_small :
    Supplies (mathiasIterSpec M) fun N Q ↦ Q.P ⊆ PartitionForcing.Small N.carrier :=
  supplies_mathias.mono fun N _ h x hx ↦ by
    subst h
    have hF : finSeqs ZFSet.omega.{u} ∈ N.carrier := finSeqs_mem_of_mem omega_mem
    exact subset_mem_heredCardLtIn_of_mem aleph2In_mem isCardinalIn_aleph2In
      (trans (ForcingPoset.P_mem _) hx) (finSeqs_mem_heredCardLtIn aleph2In_mem
        PartitionForcing.aleph2_regular PartitionForcing.omega_mem_aleph2
          PartitionForcing.omega_small)
        ((mem_powersetIn hF).mp (ZFSet.mem_sep.mp (show x ∈ mathiasP N.carrier from hx)).1).2

end TopologyByExample.Forcing.FarQSetRows
