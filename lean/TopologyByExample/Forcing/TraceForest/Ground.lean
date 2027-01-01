/-
Copyright (c) 2026 David R. MacIver, 2027 Vinicius de Oliveira Rodrigues. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver, Vinicius de Oliveira Rodrigues
-/
module

public import TopologyByExample.Forcing.TraceForest.Covered
public import TopologyByExample.Forcing.FreeBook.Stages
import TopologyByExample.Forcing.TraceForest.DomFormula
import TopologyByExample.Forcing.FreeBranches.Diamond
import TopologyByExample.Forcing.FreeBranches.Preparation
import TopologyByExample.Forcing.FarRelationRows.NoTree
import TopologyByExample.Forcing.ProperIteration.Alternate
public import TopologyByExample.Forcing.JointProfiles.GroundChoice

/-!
# Preparation of the common restricted forests

Alternate the simultaneous embedding order with the dominating order.
The first one handles every early table for each ccc order. Any later
dominating step provides bounds even after applying this ccc order.
Countable closure and the isomorphism condition leave CH and the strict
power gap available for the final finite support iteration.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
The extension was written by Codex (OpenAI's AI model) working under the direction of
Vinicius de Oliveira Rodrigues.
-/

public noncomputable section

universe u

namespace TopologyByExample.Forcing.TraceForest

open TransitiveModel

open ProperIteration StageReflect

/-- At each stage a restricted forest is available for all the designated
tables, regardless of the preceding finite support iteration. -/
@[expose] def Available (N : CTM.{u}) (D : ZFSet.{u}) : Prop :=
  ∀ (B : Book N) α (hα : α ∈ aleph2In N.carrier) G (hg : IsGeneric (B.poset (B.index_lt hα)) G),
    Covered (N.extend _ hg).carrier (apply D α) (genericSet (B.poset (B.index_lt hα)) G)

/-- The hypotheses of the finite support construction. -/
structure Ground (N : CTM.{u}) (D : ZFSet.{u}) : Prop where
  ch : CHIn N.carrier
  large : ¬ HasInjectionIn N.carrier (powersetIn N.carrier (aleph1In N.carrier))
    (aleph2In N.carrier)
  mem : D ∈ N.carrier
  lists : FreeBook.Lists N D
  available : Available N D

variable {M : CTM.{u}} {H : Set ZFSet.{u}}

private theorem bound {A B : CSIterSpec M (aleph2In M.carrier)}
    (ha : AllPic (alternate A B)) (hd : Supplies B Dom.AddsBound)
    (hh : IsGeneric (full (alternate A B)) H) {β : ZFSet.{u}} (hβ : β ∈ aleph2In M.carrier) :
    let N := stage hh hβ
    let W := aleph1In N.carrier
    ∃ F ∈ (finalModel hh).carrier, ZFSet.IsFunc W W F ∧
      ∀ f ∈ funsIn N.carrier W W, Faster W F f := by
  obtain ⟨γ, hγ, hβγ, he⟩ := (exists_even_odd hβ).2
  have hs := isLimitOrdinal_aleph2In.2.2 _ hγ
  obtain ⟨G, hg, hG⟩ := FarRelationRows.exists_split_upTo hh hγ hs
  have hn : Dom.AddsBound (stage hh hγ)
      ((csIterStageQ M (alternate A B) hγ).eval (generic_upTo hh hγ)) :=
    mix_of_notMem _ hd hγ he (generic_upTo hh hγ)
  obtain ⟨F, hm, hf, hb⟩ := hn G hg
  have hw : aleph1In (stage hh hγ).carrier = aleph1In (stage hh hβ).carrier :=
    (iter_aleph1 ha.proper _ (generic_upTo hh hγ)).trans
      (iter_aleph1 ha.proper _ (generic_upTo hh hβ)).symm
  rw [hw] at hf hb
  refine ⟨F, stage_subset hh hs (hG.symm ▸ hm), hf, fun f h ↦ hb _ ?_⟩
  obtain ⟨hm', hf'⟩ := (mem_funsIn aleph1In_mem aleph1In_mem).mp h
  exact (mem_funsIn (hw ▸ aleph1In_mem (M := (stage hh hγ).carrier))
    (hw ▸ aleph1In_mem (M := (stage hh hγ).carrier))).mpr
    ⟨FarRelationRows.stage_mono hh hβ hγ hβγ hm', hf'⟩

private theorem available {A B : CSIterSpec M (aleph2In M.carrier)}
    (hCH : CHIn M.carrier) (ha : AllPic (alternate A B))
    (hc : Supplies (alternate A B) fun N Q ↦ IsCountablyClosedIn N.carrier Q)
    (hp : Supplies A FreeBook.Prepares) (hd : Supplies B Dom.AddsBound)
    (hh : IsGeneric (full (alternate A B)) H) :
    ∃ D ∈ (finalModel hh).carrier, FreeBook.Lists (finalModel hh) D ∧
      Available (finalModel hh) D := by
  obtain ⟨D, hm, hl, h⟩ := FreeBook.prepared_early hCH ha hc hh fun α hα ↦ by
    obtain ⟨β, hβ, hαβ, he⟩ := (exists_even_odd hα).1
    exact ⟨β, hβ, hαβ, mix_of_mem _ hp hβ he (generic_upTo hh hβ)⟩
  refine ⟨D, hm, hl, fun T α hα G hg ↦ ?_⟩
  have hcc := fsIter_hasCCC _ T.mem T.func α (T.index_lt hα)
  obtain ⟨β, hβ, hh'⟩ := h α hα (T.poset (T.index_lt hα)) rfl hcc G hg
  obtain ⟨F, hF, hf, hb⟩ := bound ha hd hh hβ
  have hw : aleph1In (finalModel hh).carrier = aleph1In M.carrier :=
    ha.alephNatIn_eq hCH hh 1
  exact covered hh' (fun _ ↦ mem_genericSet hg.subset)
    ((ccc_aleph1In_eq (finalModel hh) (T.poset (T.index_lt hα)) hcc hg).trans
      (hw.trans (iter_aleph1 ha.proper _ (generic_upTo hh hβ)).symm))
    (subset_genericExtension _ hg.one_mem hF) hf hb

/-- Prepare the common forests by countably closed forcing over a specified model. -/
theorem exists_ground_over (M : CTM.{u}) (hM : IsGround M.carrier true)
    (hC : HasDefinableChoice M.carrier) :
    ∃ (Q : ForcingPoset M.carrier) (G : Set ZFSet.{u}) (hg : IsGeneric Q G),
      IsCountablyClosedIn M.carrier Q ∧ ∃ D, Ground (M.extend _ hg) D := by
  obtain ⟨A, hA, hc, hp⟩ := FreeBranches.preparation (M := M) hC
  obtain ⟨B, hB, ht, hd⟩ := Dom.supplies (M := M) hC
  obtain ⟨G, hg, -⟩ := exists_generic M (full (alternate A B)) (full (alternate A B)).one_mem_P
  have ha := allPic_alternate hA hB
  have hcl : Supplies (alternate A B) fun N Q ↦ IsCountablyClosedIn N.carrier Q :=
    supplies_mix _ hc ht
  obtain ⟨D, hm, hl, hv⟩ := available hM.ch ha hcl hp hd hg
  have hc := hcl.countablyClosed (ZFSet.mem_insert _ _)
  exact ⟨_, G, hg, hc, D, countablyClosed_preserves_chIn M _ hc hg hM.ch,
    ha.not_powerset_aleph1_le hM.ch hg (hM.large rfl), hm, hl, hv⟩

/-- The preparations of the common forests preserve diamond. -/
theorem exists_ground_diamond : ∃ N : CTM.{u}, ∃ D, Ground N D ∧ DiamondIn N.carrier := by
  obtain ⟨M, hM, hC⟩ := exists_isGround_choice.{u}
  obtain ⟨_, _, hg, hc, D, hD⟩ := exists_ground_over M hM hC
  exact ⟨_, D, hD, hc.preserves_diamond hg hM.diamond⟩

theorem exists_ground : ∃ N : CTM.{u}, ∃ D, Ground N D := by
  obtain ⟨N, D, h, -⟩ := exists_ground_diamond.{u}
  exact ⟨N, D, h⟩

end TopologyByExample.Forcing.TraceForest
