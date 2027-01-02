/-
Copyright (c) 2027 Vinicius de Oliveira Rodrigues. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Vinicius de Oliveira Rodrigues
-/
module

public import TopologyByExample.Forcing.ForestSystems.DoubleSystem
public import TopologyByExample.Forcing.ForestSystems.DoubleMoves
public import TopologyByExample.Forcing.ForestSystems.ForestGeneric
public import TopologyByExample.Forcing.ForestSystems.ForestMirrors
public import TopologyByExample.Forcing.ForestSystems.SystemDomain
import TopologyByExample.Crosswalk.AssertDecl
import TopologyByExample.Forcing.ProperIteration.Guarded

/-!
# The proper isomorphism condition for all Souslin trees at once

This file was written by Codex (OpenAI's AI model) working under the direction of
Vinicius de Oliveira Rodrigues.
-/

public section

universe u

namespace TopologyByExample.Forcing.CompactLSpaces

open TransitiveModel CccPrecaliber PPointLimit

variable {V : Set ZFSet.{u}} [TransitiveModel V] {T R p q h E F a b x y : ZFSet.{u}} {j : ℕ}

open ProperIteration RowHitting

/-- If the forest is empty its only system is the trivial one. -/
theorem forest_single (he : ¬ ∃ x, x ∈ forestNodes V) :
    ∀ p ∈ (forestPoset V).P, p = (forestPoset V).one := by
  intro p hp
  have hs := ((mem_conds forestNodes_mem).mp hp).2
  have eq {j E a} (hn : Nd p j E a) : E = ∅ ∧ a = ∅ := by
    have hne : ∀ x ∈ E, False := fun x hx ↦ he ⟨x, hs.sub hn hx⟩
    constructor
    · ext x
      exact iff_of_false (hne x) (ZFSet.notMem_empty x)
    · ext x
      exact iff_of_false (fun hx ↦ hne x (hs.mem hn hx)) (ZFSet.notMem_empty x)
  change p = oneSys
  ext z
  constructor
  · intro hz
    obtain ⟨j, E, a, rfl⟩ := hs.shape z hz
    exact nd_oneSys.mpr (eq hz)
  · intro hz
    have ho : IsSys (forestNodes V) (forestOrder V) oneSys := isSys_oneSys
    obtain ⟨j, E, a, rfl⟩ := ho.shape z hz
    obtain ⟨rfl, rfl⟩ := nd_oneSys.mp hz
    obtain ⟨F, b, hn⟩ := hs.exists_nd j
    obtain ⟨rfl, rfl⟩ := eq hn
    exact hn

theorem forest_isProperIn : IsProperIn V (forestPoset V) := by
  by_cases hn : ∃ x, x ∈ forestNodes V
  · exact isProperIn_sysPoset isThinTree_forest hn
  · exact (totallyProper_of_subsingleton (Q := forestPoset V) fun p hp q hq ↦
      (forest_single hn p hp).trans (forest_single hn q hq).symm).isProperIn


/-- The forest step has the proper isomorphism condition, even when there are more
Souslin trees than reals. -/
theorem forest_isPicIn : IsPicIn V (forestPoset V) := by
  intro θ K₁ K₂ h H hpow hP hL hfix _ p hp hpK
  by_cases hn : ∃ x, x ∈ forestNodes V
  · have ht := isThinTree_forest (V := V)
    obtain ⟨r, hr, hrp, hg, hd⟩ := exists_generic_sysPoset_with_domain ht hn H.model₁ hpow
      hP hL hpK hp
    have hm := mirrors_forest H hP hfix hd fun x hx hxK ↦
      exists_system_of_inDom_submodel ht.mem H.model₁ hP hr hxK ((hd x).mpr ⟨hx, hxK⟩)
    obtain ⟨hrV, hs⟩ := (mem_conds ht.mem).mp hr
    obtain ⟨q, hqV, d⟩ := hm.exists_double ht.mem hs hrV H.map_mem
    have hq := (mem_conds ht.mem).mpr ⟨hqV, d.isSys ht hs hm⟩
    have hqr : (forestPoset V).Le q r := sysPoset_le.mpr ⟨hq, hr, d.below ht hs hm⟩
    exact ⟨q, hqr.trans hrp, ⟨hq, fun D hD hsub hdense s hsq ↦
      hg.2 D hD hsub hdense s (hsq.trans hqr)⟩, moves_of_double ht hs hm d hd H hP hfix⟩
  · obtain ⟨q, -, hqp, hg⟩ := forest_isProperIn θ H.mem H.regular H.large hpow K₁ H.left
      hP hL p hp hpK
    refine ⟨q, hqp, hg, fun a ha haP v _ hv ↦ ?_⟩
    have ha' : apply h a ∈ (forestPoset V).P := hfix ▸ (H.mem_iff ha hP).mp haP
    rwa [(forest_single hn _ ha').trans (forest_single hn _ haP).symm]

assert_standard_axioms forest_isPicIn
assert_standard_axioms forest_isProperIn

end TopologyByExample.Forcing.CompactLSpaces
