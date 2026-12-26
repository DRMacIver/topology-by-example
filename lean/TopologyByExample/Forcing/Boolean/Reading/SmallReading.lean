/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Boolean.Reading.RelationBound
import TopologyByExample.Forcing.Internal.HTheta
import TopologyByExample.Forcing.Examples.KappaCCPreservation

/-!
# Reading small sets at a successor chain condition

If antichains have size at most an infinite ground cardinal μ, a new
subset of a ground set of size at most μ admits a ground cover and
a ground reading relation with the same bound. Only an injection of
the new set into the old ordinal μ is needed. The argument applies
even when the forcing collapses μ.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.IsGeneric

open TransitiveModel

variable {M : CTM.{u}} {P : ForcingPoset M.carrier} {G : Set ZFSet.{u}}
  {μ X A B : ZFSet.{u}}

/-- A small subset of a ground set has a small cover in the ground model. -/
theorem ground_cover (hg : IsGeneric P G)
    (hm : μ ∈ M.carrier) (hc : IsCardinalIn M.carrier μ) (hw : ZFSet.omega ⊆ μ)
    (hcc : ∀ C ∈ M.carrier, P.IsAntichain C → HasInjectionIn M.carrier C μ)
    (hx : X ∈ M.carrier) (ha : A ∈ (M.extend _ hg).carrier) (hs : A ⊆ X)
    (hb : HasInjectionIn (M.extend _ hg).carrier A μ) :
    ∃ Y ∈ M.carrier, Y ⊆ X ∧ A ⊆ Y ∧ HasInjectionIn M.carrier Y μ := by
  rcases ZFSet.eq_empty_or_nonempty A with rfl | ⟨a, ha'⟩
  · exact ⟨∅, empty_mem _, ZFSet.empty_subset _, ZFSet.empty_subset _,
      hasInjectionIn_of_subset (empty_mem _) (ZFSet.empty_subset _)⟩
  have hv : M.carrier ⊆ (M.extend _ hg).carrier := subset_genericExtension _ hg.one_mem
  obtain ⟨f, hf, hfa, honto⟩ := hasSurjectionIn_of_hasInjectionIn ha (hv hm) ha' hb
  have hfx : ZFSet.IsFunc μ X f := by
    refine ⟨fun z hz ↦ ?_, hfa.2⟩
    obtain ⟨i, hi, x, hx, rfl⟩ := ZFSet.mem_prod.mp (hfa.1 hz)
    exact ZFSet.pair_mem_prod.mpr ⟨hi, hs hx⟩
  have hκ : HasKappaCC M.carrier P (cardSuccIn M.carrier μ) :=
    fun C hC ht ↦ ⟨μ, mem_cardSuccIn_of_isOrdinal hm hc.1, hcc C hC ht⟩
  obtain ⟨b, hb, hbf, hd, hsmall, hcov⟩ :=
    hasKappaCC_approx M P (cardSuccIn_mem hm) hκ hg hm hx hf hfx
  have hr {i} (hi : i ∈ μ) : apply b i ∈ ran b :=
    mem_ran.mpr ⟨_, pair_apply_mem hbf (hd.symm ▸ hi)⟩
  refine ⟨_, sUnion_mem (ran_mem hb), ?_, ?_,
    hasInjectionIn_sUnion_of_indexed_card hm hc hw hm (hasInjectionIn_refl hm) hb hbf hd ?_⟩
  · intro x h
    obtain ⟨Y, hy, hxy⟩ := ZFSet.mem_sUnion.mp h
    obtain ⟨i, hi⟩ := mem_ran.mp hy
    have hi' : i ∈ μ := hd ▸ mem_dom.mpr ⟨_, hi⟩
    exact (hsmall i hi').1 ((apply_eq_of_mem hbf hi).symm ▸ hxy)
  · intro x h
    obtain ⟨i, hi, hx⟩ := honto x h
    exact ZFSet.mem_sUnion.mpr ⟨_, hr hi, apply_eq_of_mem (isFunction_of_isFunc hfa) hx ▸ hcov i hi⟩
  intro i hi
  obtain ⟨δ, hδ, h⟩ := (hsmall i hi).2
  exact hasInjectionIn_trans (trans (ran_mem hb) (hr hi)) (trans (cardSuccIn_mem hm) hδ) hm
    h (hasInjectionIn_of_mem_cardSuccIn hm hδ)

/-- A nice name on the cover gives a relation with the same size bound.
It is read on the original set of labels. -/
theorem read_small (hg : IsGeneric P G)
    (hm : μ ∈ M.carrier) (hc : IsCardinalIn M.carrier μ) (hw : ZFSet.omega ⊆ μ)
    (hcc : ∀ C ∈ M.carrier, P.IsAntichain C → HasInjectionIn M.carrier C μ)
    (hx : X ∈ M.carrier) (ha : A ∈ (M.extend _ hg).carrier) (hs : A ⊆ X)
    (hb : HasInjectionIn (M.extend _ hg).carrier A μ) :
    ∃ R ∈ M.carrier, R ⊆ ZFSet.prod P.P X ∧ HasInjectionIn M.carrier R μ ∧
      P.readRelation G X R = A := by
  obtain ⟨Y, hy, hyx, hay, hys⟩ := hg.ground_cover hm hc hw hcc hx ha hs hb
  obtain ⟨τ, rfl⟩ := (ForcingPoset.Name.mem_extension_iff hg).mp ha
  obtain ⟨a, he⟩ := τ.exists_nice hy
  refine ⟨a.relation, a.relation_mem, ?_, a.relation_bound hm hc hw hcc hys, ?_⟩
  · intro z hz
    obtain ⟨p, hp, x, hx, rfl⟩ := ZFSet.mem_prod.mp (a.relation_subset hz)
    exact ZFSet.pair_mem_prod.mpr ⟨hp, hyx hx⟩
  refine Eq.trans ?_ ((a.eval_asName hg).symm.trans
    ((he G hg).trans (ZFSet.inter_eq_right_of_subset hay)))
  ext x
  rw [ForcingPoset.mem_readRelation hg.subset, ForcingPoset.mem_readRelation hg.subset]
  exact ⟨fun ⟨_, p, hp, h⟩ ↦ ⟨(a.mem_relation.mp h).1, p, hp, h⟩,
    fun h ↦ ⟨hyx h.1, h.2⟩⟩

end TopologyByExample.Forcing.IsGeneric
