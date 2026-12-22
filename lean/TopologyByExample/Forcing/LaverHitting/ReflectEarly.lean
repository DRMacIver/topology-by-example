/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.LaverHitting.StageBound
public import TopologyByExample.Forcing.Miller.ReflectCodes

/-!
# Detecting initial Laver extensions by the supports of names

Use the codes for subsets of ground sets from the Miller reflection argument.
Membership of a subset in an initial extension is definable in the final
extension by requiring a code supported on the initial segment.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.LaverReflect

open TransitiveModel MillerReflect

variable (M : CTM.{u}) {G : Set ZFSet.{u}} (hG : IsGeneric (laverIterPoset M) G)
    {Z x σ α β p : ZFSet.{u}}

/-- All the conditions in a code have support contained in the indicated stage. -/
def Early (Z σ β : ZFSet.{u}) : Prop :=
  ∀ t ∈ dom (check (laverIterPoset M).one Z), ∀ p ∈ (laverIterPoset M).P,
    ZFSet.pair t p ∈ σ → ∀ i ∈ dom p, i ∈ β

/-- This predicate is definable even in the full extension. -/
theorem early_def (hz : Z ∈ M.carrier) : Definable2 (finalModel M hG).carrier (Early M Z) :=
  DefinablePred.ball_const trans (ground_subset M hG
    (dom_mem (check_mem (laverIterPoset M).one_mem hz)))
    (DefinablePred.ball_const trans (ground_subset M hG (laverIterPoset M).P_mem)
      ((PureDelta0.pair_mem 1 0 2).toDefinablePred.imp
        (PureDelta0.ball_dom 0 (PureDelta0.mem 0 4)).toDefinablePred))

/-- An early code remains early at all larger stages. -/
theorem Early.mono (he : Early M Z σ β) (h : β ⊆ α) : Early M Z σ α :=
  fun t ht p hp hy _ hi ↦ h (he t ht p hp hy _ hi)

/-- A set is read by an early code. -/
def Appears (G : Set ZFSet.{u}) (Z x β : ZFSet.{u}) : Prop :=
  ∃ σ ∈ codes (laverIterPoset M) Z, val G σ = x ∧ Early M Z σ β

/-- The stage at which a set first appears can be tested in the full model. -/
theorem appears_def (hz : Z ∈ M.carrier) :
    Definable2 (finalModel M hG).carrier (Appears M G Z) := by
  have he := code_eval_def (laverIterPoset M) hG
    (N := (finalModel M hG).carrier) (fun _ h ↦ h) hz
  refine (DefinablePred.bex_const trans
    (ground_subset M hG (codes_mem (laverIterPoset M) hz))
    ((he.reindex (fun | 0 => 0 | _ => 1)).and
      ((early_def M hG hz).reindex (fun | 0 => 0 | _ => 2)))).of_iff fun ρ _ ↦ ?_
  exact ⟨fun ⟨σ, hs, ⟨_, he⟩, hn⟩ ↦ ⟨σ, hs, he, hn⟩,
    fun ⟨σ, hs, he, hn⟩ ↦ ⟨σ, hs, ⟨hs, he⟩, hn⟩⟩

/-- Appearing at an early stage implies appearing later. -/
theorem Appears.mono (ha : Appears M G Z x β) (h : β ⊆ α) : Appears M G Z x α := by
  obtain ⟨σ, hs, he, hn⟩ := ha
  exact ⟨σ, hs, he, Early.mono M hn h⟩

/-- Initial segment poset. -/
abbrev poset (hβ : β ∈ aleph2In M.carrier) :=
  csIterPoset M (laverIterSpec M) (ZFSet.mem_insert_of_mem _ hβ)

/-- Genericity of the restriction of the full filter. -/
abbrev stageGeneric (hβ : β ∈ aleph2In M.carrier) :=
  laverStageGeneric_isGeneric M (ZFSet.mem_insert_of_mem _ hβ) hG

/-- Ground sets belong to every stage. -/
theorem ground_stage (hβ : β ∈ aleph2In M.carrier) :
    M.carrier ⊆ (laverReflectStage M hG hβ).carrier :=
  subset_genericExtension (poset M hβ) (stageGeneric M hG hβ).one_mem

/-- Membership in the early poset amounts to a support bound. -/
theorem poset_iff (hβ : β ∈ aleph2In M.carrier) :
    p ∈ (poset M hβ).P ↔ p ∈ (laverIterPoset M).P ∧ dom p ⊆ β := by
  constructor
  · intro hp
    exact ⟨csIterP_mono (laverIterSpec M) (trans aleph2In_mem hβ) aleph2In_mem
      (isOrdinal_aleph2In.isTransitive _ hβ) hp,
      ((mem_csIterP (laverIterSpec M) (ZFSet.mem_insert_of_mem _ hβ)).mp hp).2.2.1⟩
  · rintro ⟨hp, hsub⟩
    have hh := (mem_csIterP (laverIterSpec M) (ZFSet.mem_insert _ _)).mp hp
    have hr : restrict p β = p := by
      ext z
      rw [mem_restrict]
      refine ⟨fun h ↦ h.1, fun hz ↦ ?_⟩
      obtain ⟨γ, v, he⟩ := hh.2.1.1 z hz
      exact ⟨hz, γ, hsub (mem_dom.mpr ⟨v, he ▸ hz⟩), v, he⟩
    exact hr ▸ csIterP_restrict_mem (laverIterSpec M) (isOrdinal_aleph2In.mem hβ)
      (trans aleph2In_mem hβ) aleph2In_mem hp

/-- Early codes are precisely the codes for the initial segment. -/
theorem code_iff (hβ : β ∈ aleph2In M.carrier) (hz : Z ∈ M.carrier) :
    σ ∈ codes (poset M hβ) Z ↔ σ ∈ codes (laverIterPoset M) Z ∧ Early M Z σ β := by
  rw [mem_codes _ hz, mem_codes _ hz]
  constructor
  · rintro ⟨hs, hsub⟩
    refine ⟨⟨hs, fun y hy ↦ ?_⟩, fun t _ p _ he _ hi ↦
      ((poset_iff M hβ).mp (ZFSet.pair_mem_prod.mp (hsub he)).2).2 hi⟩
    obtain ⟨t, ht, p, hp, rfl⟩ := ZFSet.mem_prod.mp (hsub hy)
    exact ZFSet.pair_mem_prod.mpr ⟨ht, ((poset_iff M hβ).mp hp).1⟩
  · rintro ⟨⟨hs, hsub⟩, he⟩
    refine ⟨hs, fun y hy ↦ ?_⟩
    obtain ⟨t, ht, p, hp, rfl⟩ := ZFSet.mem_prod.mp (hsub hy)
    exact ZFSet.pair_mem_prod.mpr ⟨ht, (poset_iff M hβ).mpr ⟨hp, fun _ hi ↦ he t ht p hp hy _ hi⟩⟩

include hG in
/-- Early codes have the same interpretation in the full generic. -/
theorem early_val (hβ : β ∈ aleph2In M.carrier) (hz : Z ∈ M.carrier)
    (hs : σ ∈ codes (poset M hβ) Z) :
    val (laverStageGeneric M (ZFSet.mem_insert_of_mem _ hβ) G) σ = val G σ := by
  ext z
  rw [bit _ (stageGeneric M hG hβ).one_mem hz hs,
    bit _ hG.one_mem hz ((code_iff M hβ hz).mp hs).1]
  exact ⟨fun ⟨p, hp, he⟩ ↦ ⟨p, hp.2, he⟩, fun ⟨p, hp, he⟩ ↦ ⟨p,
    ⟨(ZFSet.pair_mem_prod.mp (((mem_codes _ hz).mp hs).2 he)).2, hp⟩, he⟩⟩

/-- For subsets of a ground set the code test detects membership in
the corresponding extension. -/
theorem appears_iff (hβ : β ∈ aleph2In M.carrier) (hz : Z ∈ M.carrier)
    (hsub : x ⊆ Z) : Appears M G Z x β ↔ x ∈ (laverReflectStage M hG hβ).carrier := by
  constructor
  · rintro ⟨σ, hs, he, hn⟩
    have hσ := (code_iff M hβ hz).mpr ⟨hs, hn⟩
    exact ⟨_, trans (codes_mem _ hz) hσ, code_name _ hz hσ, (early_val M hG hβ hz hσ).trans he⟩
  · intro hx
    obtain ⟨σ, hs, he⟩ := exists_code _ (stageGeneric M hG hβ) hz hx hsub
    exact ⟨_, ((code_iff M hβ hz).mp hs).1, (early_val M hG hβ hz hs).symm.trans he,
      ((code_iff M hβ hz).mp hs).2⟩

end TopologyByExample.Forcing.LaverReflect
