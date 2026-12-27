/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Forcing.Cardinals.PowersUnderCH
public import TopologyByExample.Forcing.Combinatorics.ClosingChain
public import TopologyByExample.Forcing.Definability.PureToDefinable
public import TopologyByExample.Forcing.Iteration.CS.Aleph2CC
public import TopologyByExample.Forcing.Iteration.CS.Cofinal
public import TopologyByExample.Forcing.Iteration.CS.ExtensionProperty
public import TopologyByExample.Forcing.Iteration.CS.KappaCC
public import TopologyByExample.Forcing.Iteration.CS.LimitStep
public import TopologyByExample.Forcing.Iteration.CS.Poset
public import TopologyByExample.Forcing.Iteration.CS.Proper
public import TopologyByExample.Forcing.Iteration.CS.Recursion
public import TopologyByExample.Forcing.Iteration.CS.Reflect
public import TopologyByExample.Forcing.Iteration.CS.Restrict
public import TopologyByExample.Forcing.Iteration.CS.SubmodelNames
public import TopologyByExample.Forcing.Iteration.CS.Successor
public import TopologyByExample.Forcing.Iteration.MixNames
public import TopologyByExample.Forcing.Iteration.TwoStep.CanonicalNames
public import TopologyByExample.Forcing.Iteration.TwoStep.Generic
public import TopologyByExample.Forcing.Iteration.TwoStep.Poset
public import TopologyByExample.Forcing.Iteration.TwoStep.Proper
public import TopologyByExample.Forcing.PPoint.LimitReflect
public import TopologyByExample.Forcing.Preservation.KappaCC
public import TopologyByExample.Forcing.Proper.GenericSubmodel
public import TopologyByExample.Forcing.Proper.GenericSubmodelIso
public import TopologyByExample.Forcing.Proper.HThetaExtension
public import TopologyByExample.Forcing.Proper.HThetaTruth
public import TopologyByExample.Forcing.Proper.IsomorphicSubmodels
public import TopologyByExample.Forcing.Proper.SkolemHullFamily
public import TopologyByExample.OpenProblems.Resolved.TightModel.MasterFilter
public import TopologyByExample.OpenProblems.Resolved.TightModel.PrefixMaster

/-!
# Extending a prefix master through a proper iteration

The Shelah extension lemma applied to a check name forces the original
condition into the generic. Pass to a common refinement to recover an
actual inequality.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.TightIteration

open TransitiveModel ProperIteration

variable {V : Set ZFSet.{u}} [TransitiveModel V] {M : CTM.{u}} {P : ForcingPoset M.carrier}
  {A B C L f κ σ τ r p q i j X Y : ZFSet.{u}} {G : Set ZFSet.{u}}

open ENS PartitionTight PPointLimit TreePromises

variable {θ K D R z δ S W₀ : ZFSet.{u}} {W : Set ZFSet.{u}} [TransitiveModel W]

namespace Prefix

variable {β : ZFSet.{u}} {I : CSIterSpec M κ} {hβ : β ∈ insert κ κ}

/-- Full-length forcing. -/
abbrev full (I : CSIterSpec M κ) := csIterPoset M I (ZFSet.mem_insert _ _)

/-- A master below the restriction lifts to a master below the given condition.
Any further strengthening still extends the prefix master. -/
theorem lift_master (hp : CSIterAllProper M I)
    (H : Model M.carrier θ K) (hpow : powersetIn M.carrier (full I).P ∈ K)
    (hP : (full I).P ∈ K) (hl : (full I).le ∈ K) (hb : β ∈ K)
    (hq : q ∈ (full I).P) (hck : check (csIterPoset M I hβ).one q ∈ K)
    (hr : (csIterPoset M I hβ).Le r (restrict q β))
    (hm : IsNGenericIn M.carrier (csIterPoset M I hβ) K r) :
    ∃ t, (full I).Le t q ∧ (full I).Le t r ∧ IsNGenericIn M.carrier (full I) K t := by
  let A := csIterPoset M I hβ
  have hκ := ZFSet.mem_insert κ κ
  have hs := csIter_subset_kappa I hβ
  have hn := isName_check A.one_mem_P q
  have hf : CSIterForcesMemP M I hβ hκ r (check A.one q) := by
    intro J hj hjr
    rw [val_check hj.one_mem]
    exact ⟨hq, hj.upward hjr hr.mem_right hr⟩
  obtain ⟨t, ht, he, htK, hle⟩ := csIter_shelah_extension I hp hκ
    H.mem H.regular H.large (H.elem.2.2.1 hpow) H.elem hP hl hβ hs hb
    hr.mem_left hm hck hn hf
  have htr := csIter_le_restrict_self I hβ hκ hs ht
  rw [he] at htr
  obtain ⟨J, hj, htj⟩ := exists_generic M (full I) ht
  have hqj := csIter_forces_mem_G_of_coord_le I hβ hκ hs ht (H.trans hck) hn
    (he.symm ▸ hf) hle hj htj
  rw [val_check (csIter_generic_restrict I hβ hκ hs hj).one_mem] at hqj
  obtain ⟨v, _, hvt, hvq⟩ := hj.directed htj hqj
  exact ⟨v, hvq, hvt.trans htr, master_mono htK hvt⟩

/-- The prefix filter. -/
abbrev before (I : CSIterSpec M κ) (hβ : β ∈ insert κ κ) (G : Set ZFSet.{u}) :=
  {p | p ∈ (csIterPoset M I hβ).P ∧ p ∈ G}

/-- The restriction of a generic condition belongs to the prefix filter. -/
theorem restrict_mem (hg : IsGeneric (full I) G) (hq : q ∈ G) :
    restrict q β ∈ before I hβ G := by
  have h := csIter_le_restrict_self I hβ (ZFSet.mem_insert _ _)
    (csIter_subset_kappa I hβ) (hg.subset hq)
  exact ⟨(csIter_le_restrict I hβ (ZFSet.mem_insert _ _) (.refl (hg.subset hq))).mem_left,
    hg.upward hq h.mem_right h⟩

/-- Genericity of the prefix filter. -/
theorem generic (hg : IsGeneric (full I) G) (hβ : β ∈ insert κ κ) :
    IsGeneric (csIterPoset M I hβ) (before I hβ G) :=
  csIter_generic_restrict I hβ (ZFSet.mem_insert _ _) (csIter_subset_kappa I hβ) hg

end Prefix

end TopologyByExample.Forcing.TightIteration
