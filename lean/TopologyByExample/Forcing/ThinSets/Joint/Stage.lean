/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.ProperIteration.AddTop
public import TopologyByExample.Forcing.ThinSets.Step
import TopologyByExample.Forcing.PartitionForcing.SmallSets
import TopologyByExample.Forcing.ThinSets.Joint.Fibre
import TopologyByExample.Forcing.ThinSets.Sentence

/-!
# Adding thin sets for all old relations

On a fixed uncountable set of reals, take the sum of the P-ideals of thin
sets for all the admissible relations. Each index consists of hereditarily
countable elements. Thus the forcing has paired masters and each section of
the generic union gives an uncountable thin set.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

universe u

namespace TopologyByExample.Forcing.ThinSets.Joint

open TransitiveModel FormulaMeta ProperIteration RowHitting FarRelationRows.Joint

variable {V : Set ZFSet.{u}} [TransitiveModel V] {X R : ZFSet.{u}}

/-- The relations on the given family satisfying the thin set hypotheses. -/
@[expose] def relations (V : Set ZFSet.{u}) [TransitiveModel V] (X : ZFSet.{u}) :=
  ZFSet.sep (Admits V X) (powersetIn V (ZFSet.prod X X))

theorem mem_relations (hX : X ∈ V) :
    R ∈ relations V X ↔ R ∈ V ∧ R ⊆ ZFSet.prod X X ∧ Admits V X R := by
  rw [relations, ZFSet.mem_sep, mem_powersetIn (prod_mem hX hX), and_assoc]

theorem relations_mem (hX : X ∈ V) : relations V X ∈ V := by
  refine sep_mem_of_definable ?_ (powersetIn_mem (prod_mem hX hX))
  exact ((uniform_toDefinablePred uniform_admits V).spec hX).of_iff fun _ _ ↦ Iff.rfl

private def family (hX : X ∈ V) : IdealFamily V (relations V X) X where
  index := relations_mem hX
  space := hX
  I := ideal V X
  definable := by
    have ht := finSubsetsIn_mem hX
    have hc := cntSubsetsIn_mem hX
    simp only [ideal, ZFSet.mem_sep, Thin]
    zfdef
  valid _ h := by
    obtain ⟨hR, -, ha⟩ := (mem_relations hX).mp h
    exact isPIdeal hX hR ha.upper

/-- A single totally proper poset with the isomorphism condition adds an
uncountable thin set for every admissible relation on `X` in the ground model. -/
theorem exists_stagePoset (N : CTM.{u}) (hX : X ∈ N.carrier) (hs : X ⊆ realsIn N.carrier)
    (hu : ¬ IsCountableIn N.carrier X) :
    ∃ Q : ForcingPoset N.carrier, Q.one = ∅ ∧ IsPicIn N.carrier Q ∧
      TotallyProper N.carrier Q ∧ ∀ R ∈ N.carrier, R ⊆ ZFSet.prod X X →
        Admits N.carrier X R →
          ∀ G (hG : IsGeneric Q G), HasThinSet (N.extend Q hG).carrier X R := by
  let S := family hX
  have hc : X ⊆ heredCardLtIn N.carrier (aleph1In N.carrier) :=
    fun _ hx ↦ PartitionForcing.real_mem_heredCardLtIn (hs hx)
  have hm := S.hasPairedMasters hc fun R hR z hz ↦ by
    obtain ⟨i, hi, x, hx, rfl⟩ := ZFSet.mem_prod.mp (((mem_relations hX).mp hR).2.1 hz)
    exact pair_mem_heredCardLtIn aleph1In_mem isRegularCardinalIn_aleph1In omega_mem_aleph1In
      (hc hi) (hc hx)
  have he : ∅ ∉ S.isPIdeal.poset.P := fun h ↦ pair_ne_empty _ _ (eq_cond h).symm
  refine ⟨addTop _ he, rfl, isPicIn_addTop hm.isPicIn, totallyProper_addTop hm.totallyProper,
    fun R hR hr ha G hG ↦ ?_⟩
  obtain ⟨H, hH, hEq⟩ := exists_generic_of_addTop hG
  rw [hEq]
  obtain ⟨b, hb, hbs, hbu, h⟩ := S.exists_fibre hm.isPicIn.proper
    ((mem_relations hX).mpr ⟨hR, hr, ha⟩) hu (ha.orthogonal hX) hH
  refine hasThinSet_of_orthogonal (subset_genericExtension _ hH.one_mem) hX hR hb hbs hbu
    fun A hA hAs h' ↦ ?_
  exact mem_finSubsetsIn_of_subset hX (h _ hA hAs h') fun _ hx ↦
    ZFSet.mem_inter.mpr (ZFSet.mem_inter.mp hx).symm

end TopologyByExample.Forcing.ThinSets.Joint
