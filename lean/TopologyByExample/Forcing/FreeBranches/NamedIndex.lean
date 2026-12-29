/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.FreeBranches.TagFormula
public import TopologyByExample.Forcing.FreeBranches.NamedTags
import TopologyByExample.Forcing.LadderRows.Poset
import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# An index for each name

Collect the tags which give the correct answers for the same name
in every generic extension. The correctness test is definable in
the ground model by the forcing theorem.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

universe u

namespace TopologyByExample.Forcing.FreeBranches

open TransitiveModel TreePoset FarRelationRows

variable {M : CTM.{u}} {P : ForcingPoset M.carrier} {i : ZFSet.{u}}

local notation "W" => aleph1In M.carrier
local notation "F" => finSubsetsIn M.carrier W
local notation "HC" => heredCardLtIn M.carrier W

/-- Interpret a certificate for one order. -/
theorem forcesIndex_iff (he : P.P = W) (ho : P.one = ∅) (hi : i ∈ M.carrier) :
    ForcesIndex M.carrier W F P.le i ↔ ∀ G, ∀ hg : IsGeneric P G,
      ∃ S ∈ (M.extend _ hg).carrier, FreePoset.Thin (M.extend _ hg).carrier S ∧
        Codes (decodes (genericSet P G)) W F S i := by
  let e := envCons (gDot P.P P.one) (envCons (check P.one W)
    (envCons (check P.one F) fun _ ↦ check P.one i))
  have hm (n) : e n ∈ M.carrier := by
    rcases n with _ | _ | _ | _
    exacts [gDot_mem P, check_mem P.one_mem aleph1In_mem,
      check_mem P.one_mem (finSubsetsIn_mem aleph1In_mem), check_mem P.one_mem hi]
  have hn (n) : IsName P.P (e n) := by
    rcases n with _ | _ | _ | _
    · exact isName_gDot P.one_mem_P
    all_goals exact isName_check P.one_mem_P _
  refine Iff.trans ?_ ((uniform_namedIndex.forced_top_iff hm hn).trans ?_)
  · unfold e
    rw [he, ho]
    rfl
  refine forall₂_congr fun G hg ↦ ?_
  simp only [Function.comp_def, e, envCons_zero, envCons_succ, val_gDot hg.toIsFilter,
    val_check hg.one_mem]

private theorem definable_test (τ : P.Name) :
    Definable1 M.carrier fun z ↦ ∀ G, ∀ hg : IsGeneric P G,
      Tag (decodes (genericSet P G)) W F (τ.eval hg) z := by
  let e (z) := envCons (gDot P.P P.one) (envCons (check P.one W)
    (envCons (check P.one F) (envCons τ.code fun _ ↦ check P.one z)))
  have hw := aleph1In_mem (M := M.carrier)
  have hf := finSubsetsIn_mem hw
  have h : Definable1 M.carrier fun z ↦
      uniform_namedTag.Forced M.carrier P.P P.le P.one (e z) :=
    uniform_namedTag.forced_def (.const P.P_mem) (.const P.le_mem) (.const P.one_mem)
      (.cons (.const (gDot_mem P)) (.cons (.const (check_mem P.one_mem hw))
        (.cons (.const (check_mem P.one_mem hf)) (.cons (.const τ.mem)
          (.last (.check P.one_mem (.var 0)))))))
  refine h.of_iff fun ρ hρ ↦ ?_
  let z := ρ 0
  have hz := hρ 0
  have hm (n) : e z n ∈ M.carrier := by
    rcases n with _ | _ | _ | _ | _
    exacts [gDot_mem P, check_mem P.one_mem hw, check_mem P.one_mem hf, τ.mem,
      check_mem P.one_mem hz]
  have hn (n) : IsName P.P (e z n) := by
    rcases n with _ | _ | _ | _ | _
    · exact isName_gDot P.one_mem_P
    case succ.succ.succ.zero => exact τ.isName
    all_goals exact isName_check P.one_mem_P _
  refine (uniform_namedTag.forced_top_iff hm hn).trans (forall₂_congr fun G hg ↦ ?_)
  simp only [Function.comp_def, e, envCons_zero, envCons_succ, val_gDot hg.toIsFilter,
    val_check hg.one_mem, ForcingPoset.Name.eval, z]

/-- An index consisting of all correct tags for one name. -/
theorem named_index (he : P.P = W) (ho : P.one = ∅) (hp : HasCCC M.carrier P) (τ : P.Name)
    (ht : ∀ G, ∀ hg : IsGeneric P G, FreePoset.Thin (M.extend _ hg).carrier (τ.eval hg)) :
    ∃ i ∈ M.carrier, i ⊆ HC ∧ (∀ z ∈ i, Prefix P.le z) ∧
      ForcesIndex M.carrier W F P.le i ∧ ∀ G, ∀ hg : IsGeneric P G,
        Codes (decodes (genericSet P G)) W F (τ.eval hg) i := by
  have ht' := definable_test τ
  have hl := P.le_mem
  let i := ZFSet.sep (fun z ↦ Prefix P.le z ∧ ∀ G, ∀ hg : IsGeneric P G,
    Tag (decodes (genericSet P G)) W F (τ.eval hg) z) HC
  have hi : i ∈ M.carrier := by
    refine sep_mem_of_definable ?_ (heredCardLtIn_mem aleph1In_mem)
    unfold Prefix
    zfdef [ht', definable_fst (V := M.carrier), definable_snd (V := M.carrier)] <;>
      first | exact fun _ h ↦ fst_mem h | exact fun _ h ↦ snd_mem h
  have hh (G) (hg : IsGeneric P G) : Codes (decodes (genericSet P G)) W F (τ.eval hg) i := by
    refine ⟨fun z hz ↦ (ZFSet.mem_sep.mp hz).2.2 G hg, fun x hx ↦ ?_⟩
    obtain ⟨z, hz, rfl, hl, h⟩ := named_tag he hp τ ht hx
    exact ⟨_, ZFSet.mem_sep.mpr ⟨hz, hl, h⟩, rfl⟩
  exact ⟨i, hi, ZFSet.sep_subset, fun _ h ↦ (ZFSet.mem_sep.mp h).2.1,
    (forcesIndex_iff he ho hi).mpr (fun G hg ↦ ⟨_, (ht G hg).mem, ht G hg, hh G hg⟩), hh⟩

end TopologyByExample.Forcing.FreeBranches
