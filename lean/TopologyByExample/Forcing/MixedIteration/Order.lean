/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Definability.Uniform
public import TopologyByExample.Forcing.IndependentSplitting.GenericBook
import TopologyByExample.Forcing.FormulaMeta.Lib
import TopologyByExample.Forcing.FormulaMeta.Parameters

/-!
# Specifying the next iterand pointwise

A formula saying which pairs of ordinals belong to the next order determines
an iteration rule. The existence of a name follows by separation.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u


namespace TopologyByExample.Forcing.Book

open TransitiveModel TreePoset FSFrame IndependentSplitting

/-- Specify a relation by a uniform predicate of a parameter, the stage, the
generic filter so far, the domain, and the two points to compare. -/
theorem followable_order {M : CTM.{u}} {c : ZFSet.{u}} (hc : c ∈ M.carrier)
    (R : ∀ (V : Set ZFSet.{u}) [TransitiveModel V],
      ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop)
    (hR : Uniform fun V _ ρ ↦ R V (ρ 0) (ρ 1) (ρ 2) (ρ 3) (ρ 4) (ρ 5)) :
    Rule.Followable (M := M) fun B _ F β hβ ↦
      ∀ G, ∀ hG : IsGeneric (B.poset (B.index_lt hβ)) G, ∀ i ∈ aleph1In M.carrier,
        ∀ j ∈ aleph1In M.carrier, ZFSet.pair i j ∈ B.listed (B.index_lt hβ) F G ↔
          R (M.extend _ hG).carrier c β (genericSet (B.poset (B.index_lt hβ)) G)
            (aleph1In M.carrier) i j := by
  have hu : Uniform.{u} fun V _ ρ ↦ ∀ i ∈ ρ 2, ∀ j ∈ ρ 2, ZFSet.pair i j ∈ ρ 0 ↔
      R V (pairSnd (ρ 3)) (pairFst (ρ 3)) (ρ 1) (ρ 2) i j := by
    unfold pairSnd pairFst
    uform_auto [hR]
  obtain ⟨φ, hφ⟩ := hu
  have spec (B : Book M) (β) (hβ : β ∈ aleph2In M.carrier) G
      (hg : IsGeneric (B.poset (B.index_lt hβ)) G) (S) (hs : S ∈ (M.extend _ hg).carrier) :
      Realize (M.extend _ hg).carrier φ (stageEnv S (genericSet (B.poset (B.index_lt hβ)) G)
          (aleph1In M.carrier) (ZFSet.pair β c)) ↔
        ∀ i ∈ aleph1In M.carrier, ∀ j ∈ aleph1In M.carrier, ZFSet.pair i j ∈ S ↔
          R (M.extend _ hg).carrier c β (genericSet (B.poset (B.index_lt hβ)) G)
            (aleph1In M.carrier) i j := by
    have hm : M.carrier ⊆ (M.extend _ hg).carrier := subset_genericExtension _ hg.one_mem
    have h := hφ (M.extend _ hg).carrier (stageEnv S (genericSet (B.poset (B.index_lt hβ)) G)
      (aleph1In M.carrier) (ZFSet.pair β c)) fun
      | 0 => hs
      | 1 => genericSet_mem_genericExtension _ hg.toIsFilter
      | 2 => hm aleph1In_mem
      | _ + 3 => hm (pair_mem (trans aleph2In_mem hβ) hc)
    simpa only [stageEnv, envCons_zero, envCons_succ, pairFst_pair, pairSnd_pair] using h
  refine (followable_filter (Φ := fun V ρ ↦ Realize V φ ρ)
    ⟨φ, fun _ _ _ _ ↦ Iff.rfl⟩ hc ?_).congr fun B _ _ F hF β hβ ↦ ?_
  · intro B β hβ G hg
    have hm : M.carrier ⊆ (M.extend _ hg).carrier := subset_genericExtension _ hg.one_mem
    have ho := hm (aleph1In_mem (M := M.carrier))
    have hd : Definable2 (M.extend _ hg).carrier (R (M.extend _ hg).carrier c β
        (genericSet (B.poset (B.index_lt hβ)) G) (aleph1In M.carrier)) := by
      unfold Definable2
      zfparams [hm hc, hm (trans aleph2In_mem hβ),
        genericSet_mem_genericExtension _ hg.toIsFilter, ho] using [hR]
    have hs := pairSep_mem hd ho ho
    refine ⟨_, hs, ?_, (spec B β hβ G hg _ hs).mpr fun _ hi _ hj ↦
      pair_mem_pairSep.trans ((and_iff_right hi).trans (and_iff_right hj))⟩
    intro x hx
    obtain ⟨a, ha, b, hb, rfl, -⟩ := ZFSet.mem_pairSep.mp hx
    exact ZFSet.pair_mem_prod.mpr ⟨ha, hb⟩
  exact forall₂_congr fun G hg ↦ spec B β hβ G hg _ (B.listed_mem (B.index_lt hβ) hF hg)

end TopologyByExample.Forcing.Book
