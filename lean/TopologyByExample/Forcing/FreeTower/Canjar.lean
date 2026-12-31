/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Crosswalk.AssertDecl
public import TopologyByExample.Forcing.FreeTower.Profile
import TopologyByExample.Forcing.CanjarIteration.Cardinals
import TopologyByExample.Forcing.CanjarIteration.Ground
import TopologyByExample.Forcing.CanjarQSet.Iteration
import TopologyByExample.Forcing.CanjarQSet.TrivialLabels
import TopologyByExample.Forcing.FilledTowers.Unbounded
import TopologyByExample.Forcing.FreeTower.Catching
import TopologyByExample.Forcing.SouslinFree.Ground

/-!
# A permutation tower and large splitting at small bounding

An increasing family of sets below graphs remains unbounded. At a Canjar stage
use preservation with the empty label. At a tower or free set stage use the
equivalent catching property for each tail of the columns. Thus the conditional
requirement at the Canjar stages is always active, and these stages add unsplit sets.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.FreeTower

open TransitiveModel CanjarIteration CanjarQSet UniverseProfile

variable {M : CTM.{u}} {B : Book M} {D : MixedTower.Code.{u}} {A U : ZFSet.{u}}

private def canjar (U : ZFSet.{u}) : Book.Rule M := fun B _ F _ hα ↦
  ∀ K, ∀ hK : IsGeneric (B.poset (B.index_lt hα)) K,
    Unbounded (M.extend _ hK).carrier (aleph1In M.carrier) U →
      Stage (M.extend _ hK).carrier (aleph1In M.carrier) ZFSet.omega rndBinSeqs U
        (B.listed (B.index_lt hα) F K)

private theorem followable_canjar (hc : CHIn M.carrier) (hu : U ∈ M.carrier)
    (hd : ∀ ξ n v w, w ∈ v → ZFSet.pair ξ (ZFSet.pair n v) ∈ U →
      ZFSet.pair ξ (ZFSet.pair n w) ∈ U) : (canjar (M := M) U).Followable := by
  refine (Book.followable_has pure_stageProperty
    (pair_mem omega_mem (pair_mem rndBinSeqs_mem hu))
    (fun B _ hα _ hK ↦ exists_stageProperty M hc hu hd B.mem B.func hα hK)).congr ?_
  exact fun B _ _ F _ α hα ↦ forall₂_congr fun K hK ↦
    stageProperty_iff rndBinSeqs_mem (B.subset_ext (B.index_lt hα) hK hu)

private theorem unbounded (h : Ground M A D) (ht : MixedTower.IsTower D B)
    (hs : Stages B D A (canjar U) (canjar U)) (hu : U ∈ M.carrier)
    (hb : Unbounded M.carrier (aleph1In M.carrier) U)
    (hi : Increasing (aleph1In M.carrier) U)
    (hd : ∀ ξ n v w, w ∈ v → ZFSet.pair ξ (ZFSet.pair n v) ∈ U →
      ZFSet.pair ξ (ZFSet.pair n w) ∈ U)
    {α : ZFSet.{u}} (hα : B.Index α) {G : Set ZFSet.{u}} (hG : IsGeneric (B.poset hα) G) :
    Unbounded (M.extend _ hG).carrier (aleph1In M.carrier) U := by
  have hz := singleton_mem (empty_mem M.carrier)
  have hw := omega_mem (M := M.carrier)
  have h0 : ∅ ∈ ({∅} : ZFSet.{u}) := ZFSet.mem_singleton.mpr rfl
  refine (labelledUnbounded_of_succ hz hw ZFSet.omega_zero countable_questions hu hi
    ?_ (hb.labelled hw) _ hα G hG).unbounded h0 ZFSet.omega_zero
  intro β hβ hg ih G hG
  by_cases hu' : Uses B (canjar U) hβ
  · have hk := Book.res_generic (B.index_succ hβ) (B.index_lt hβ)
      (fun _ h ↦ ZFSet.mem_insert_of_mem _ h) hG
    have hm : M.carrier ⊆ (M.extend _ hk).carrier := B.subset_ext _ hk
    have hR := B.listed_mem (B.index_lt hβ) (B.name_mem hβ) hk
    have hk' : CanjarIteration.KeepsFamily (M.extend _ hk).carrier (aleph1In M.carrier)
        (B.rel hβ (B.res G β)) (aleph1In M.carrier) U :=
      (hu'.choose_spec.2 _ hk ((ih β _ (fun _ x ↦ x) _ hk).unbounded h0 ZFSet.omega_zero)).keep
    obtain ⟨hrefl, -, htr⟩ :=
      (fsIter_isPreorder_iff M B.mem B.func (B.index_lt hβ) (B.name_mem hβ)).mp hg.1 _ hk
    exact unbounded_succ hz hw hu hβ hg hG hk (hk'.labelled (hm aleph1In_mem) (hm hw) hR hrefl htr)
  refine .of_catches_extend hz hw hu _ hG fun k hk ↦ ?_
  exact catches_step h.ok h.full ht hu (starts_mem hk) (fun _ he ↦ subset_of_mem_starts he)
    (MixedTower.spined_starts hd) hβ hg
    (fun hn ↦ (hs β hβ hn).resolve_right fun h' ↦ hu' (or_self_iff.mp h'))
    (fun γ hγ hγβ K hK ↦ (ih γ hγ hγβ K hK).catches_extend hz hw ZFSet.omega_zero hu hi hk) hG

/-- **Cell 3, with a strict power gap and no Souslin trees.** -/
theorem exists_canjar : ∃ N : CTM.{u},
    (withoutTree true false false true true true false false).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ FreeOrBoundedIn N.carrier ∧
      NontrivialAutomorphismIn N.carrier := by
  obtain ⟨M, A, D, h⟩ := exists_ground.{u}
  obtain ⟨U, hu, hb, hi, hd, T, hT, hTf, hUT⟩ := exists_family h.ch
  have hr := followable_canjar h.ch hu hd
  obtain ⟨B, ht, hf, hl, -, hs⟩ :=
    exists_schedule h.ch h.mem h.lists h.available h.ok h.stages hr hr
  have hk {α} (hα : B.Index α) {G} (hG : IsGeneric (B.poset hα) G) :=
    unbounded h ht hs hu hb hi hd hα hG
  have hc {β} {hβ : β ∈ aleph2In M.carrier} (hu' : Uses B (canjar U) hβ)
      (K) (hK : IsGeneric (B.poset (B.index_lt hβ)) K) :=
    hu'.choose_spec.2 K hK (hk (B.index_lt hβ) hK)
  have hg : ∀ α, ∀ hα : α ∈ aleph2In M.carrier, Uses B (canjar U) hα → B.Good α :=
    fun _ hα hu' ↦ (stageGood M B.mem B.func hα (hc hu')).choose
  refine h.exists_profile false false ht hf (hs.good h.ok ht hg hg) fun G hG ↦ ?_
  have hbd := CanjarIteration.boundingNumberEqAleph1In (K := (M.extend _ hG).carrier)
    (B.subset_ext B.index_top hG)
    (B.aleph1_stage B.index_top hG) (hk B.index_top hG) hT hTf hUT
  refine ⟨iff_of_false Bool.false_ne_true ?_, iff_of_false Bool.false_ne_true (not_not_intro hbd)⟩
  refine (not_splitting_and_not_meagreCovering_of_cofinal M B.mem B.func
    (B := U) (fun γ hγ ↦ ?_) hG).1
  obtain ⟨α, hα, hγα, hu'⟩ := hl γ hγ
  exact ⟨α, hα, (isOrdinal_aleph2In.mem hα).isTransitive _ hγα, hc hu'⟩

assert_standard_axioms exists_canjar

end TopologyByExample.Forcing.FreeTower
