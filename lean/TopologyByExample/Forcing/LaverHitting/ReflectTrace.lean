/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.LaverHitting.ReflectContinuity

/-!
# Traces of families of reals in the Laver iteration

For one ground name σ, record in the ground model which conditions force
membership of a code in σ. An initial extension sees the part of this relation
supported below its stage. The resulting increasing traces cover all reals in
the value of σ. This specialises the Miller trace argument to one name.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.LaverReflect

open TransitiveModel MillerReflect

variable (M : CTM.{u}) {G : Set ZFSet.{u}} (hG : IsGeneric (laverIterPoset M) G)
  {σ a α β : ZFSet.{u}}

/-- The ground relation between conditions and codes recording forced membership in σ. -/
def witnesses (σ : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.pairSep (fun p τ ↦ ForcesMem (laverIterPoset M) p τ σ)
    (laverIterPoset M).P (codes (laverIterPoset M) ZFSet.omega)

private theorem witnesses_mem (hs : σ ∈ M.carrier) : witnesses M σ ∈ M.carrier := by
  have hd : Definable2 M.carrier (fun p τ ↦ ForcesMem (laverIterPoset M) p τ σ) :=
    ((definable3_forcesMem (laverIterPoset M)).reindex (fun | 0 => 1 | 1 => 2 | _ => 0)).spec hs
  exact pairSep_mem hd (laverIterPoset M).P_mem (codes_mem _ omega_mem)

/-- A real read by an early code, with membership certified by an early condition. -/
def Trace (G : Set ZFSet.{u}) (σ a β : ZFSet.{u}) : Prop :=
  ∃ τ ∈ codes (laverIterPoset M) ZFSet.omega, val G τ = a ∧ Early M ZFSet.omega τ β ∧
    ∃ p ∈ G, dom p ⊆ β ∧ ZFSet.pair p τ ∈ witnesses M σ

/-- Enlarging the stage preserves witnessed membership. -/
theorem Trace.mono (ht : Trace M G σ a β) (hs : β ⊆ α) : Trace M G σ a α := by
  obtain ⟨τ, hτ, he, hn, p, hp, hd, hw⟩ := ht
  exact ⟨τ, hτ, he, Early.mono M hn hs, p, hp, fun _ h ↦ hs (hd h), hw⟩

/-- The final model can test when a real belongs to the trace. -/
theorem trace_def (hs : σ ∈ M.carrier) :
    Definable2 (finalModel M hG).carrier (Trace M G σ) := by
  have he := code_eval_def (laverIterPoset M) hG
    (N := (finalModel M hG).carrier) (fun _ h ↦ h) omega_mem
  have hw := ground_subset M hG (witnesses_mem M hs)
  have hK : genericSet (laverIterPoset M) G ∈ (finalModel M hG).carrier :=
    genericSet_mem_genericExtension _ hG.toIsFilter
  refine (DefinablePred.bex_const trans
    (ground_subset M hG (codes_mem (laverIterPoset M) omega_mem))
    (he.and (((early_def M hG omega_mem).reindex (fun | 0 => 0 | _ => 2)).and
      (DefinablePred.bex_const trans hK
        ((PureDelta0.ball_dom 0 (PureDelta0.mem 0 4)).toDefinablePred.and
          (Delta0Pred.pair_mem_const trans nonempty hw 0 1).toDefinable))))).of_iff fun _ _ ↦ ?_
  exact ⟨fun ⟨τ, hτ, ⟨_, he⟩, hn, p, hp, hd, hw⟩ ↦
    ⟨τ, hτ, he, hn, p, (mem_genericSet hG.subset).mp hp, fun _ h ↦ hd _ h, hw⟩,
    fun ⟨τ, hτ, he, hn, p, hp, hd, hw⟩ ↦
      ⟨τ, hτ, ⟨hτ, he⟩, hn, p, (mem_genericSet hG.subset).mpr hp, fun _ h ↦ hd h, hw⟩⟩

/-- Every real in the family belongs to the trace at some proper stage. -/
theorem trace_eventually (hCH : CHIn M.carrier) (hs : σ ∈ M.carrier)
    (hn : IsName (laverIterPoset M).P σ) (ha : a ∈ val G σ)
    (has : a ∈ powersetIn (finalModel M hG).carrier ZFSet.omega) :
    ∃ α ∈ aleph2In M.carrier, Trace M G σ a α := by
  obtain ⟨ham, hsub⟩ := (mem_powersetIn omega_mem).mp has
  obtain ⟨β, hb, τ, ht, he, hearly⟩ := appears M hG hCH omega_mem
    (hasInjectionIn_refl omega_mem) ham hsub
  rw [← he] at ha
  obtain ⟨p, hp, hw⟩ := (truth_mem hG (trans (codes_mem _ omega_mem) ht) hs
    (code_name _ omega_mem ht) hn).mp ha
  have hc := countablyBounded_of_regular (ground_subset M hG aleph2In_mem) (regular M hG hCH)
    (isOrdinal_aleph2In.isTransitive _ aleph1In_mem_aleph2In omega_mem_aleph1In)
  obtain ⟨γ, hg, hd⟩ := bounded_support M hG hc (hG.subset hp)
    ((mem_csIterP (laverIterSpec M) (ZFSet.mem_insert _ _)).mp (hG.subset hp)).2.2.1
  have hh : ZFSet.pair p τ ∈ witnesses M σ :=
    ZFSet.mem_pairSep.mpr ⟨p, hG.subset hp, τ, ht, rfl, hw⟩
  rcases (isOrdinal_aleph2In.mem hb).mem_trichotomous (isOrdinal_aleph2In.mem hg) with
    hl | rfl | hl
  · exact ⟨γ, hg, τ, ht, he, Early.mono M hearly ((isOrdinal_aleph2In.mem hg).isTransitive _ hl),
      p, hp, hd, hh⟩
  · exact ⟨β, hb, τ, ht, he, hearly, p, hp, hd, hh⟩
  · exact ⟨β, hb, τ, ht, he, hearly, p, hp,
      fun _ h ↦ (isOrdinal_aleph2In.mem hb).isTransitive _ hl (hd h), hh⟩

/-- A trace member belongs to the actual family and to the indicated stage. -/
theorem trace_sound (hβ : β ∈ aleph2In M.carrier) (hs : σ ∈ M.carrier)
    (hn : IsName (laverIterPoset M).P σ) (ht : Trace M G σ a β) (has : a ⊆ ZFSet.omega) :
    a ∈ val G σ ∧ a ∈ (laverReflectStage M hG hβ).carrier := by
  obtain ⟨τ, hτ, rfl, he, p, hp, _, hw⟩ := ht
  obtain ⟨q, -, ρ, -, heq, hf⟩ := ZFSet.mem_pairSep.mp hw
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp heq
  exact ⟨(truth_mem hG (trans (codes_mem _ omega_mem) hτ) hs
    (code_name _ omega_mem hτ) hn).mpr ⟨_, hp, hf⟩,
    (appears_iff M hG hβ omega_mem has).mp ⟨_, hτ, rfl, he⟩⟩

/-- The initial model can define its own trace using just the restricted generic. -/
theorem trace_early_def (hβ : β ∈ aleph2In M.carrier) (hs : σ ∈ M.carrier) :
    Definable1 (laverReflectStage M hG hβ).carrier (fun a ↦ Trace M G σ a β) := by
  let N := (laverReflectStage M hG hβ).carrier
  have : TransitiveModel N := (laverReflectStage M hG hβ).model
  have hk := stageGeneric M hG hβ
  have hK : genericSet (poset M hβ) (laverStageGeneric M (ZFSet.mem_insert_of_mem _ hβ) G) ∈ N :=
    genericSet_mem_genericExtension _ hk.toIsFilter
  have he := code_eval_def (poset M hβ) hk (N := N) (fun _ h ↦ h) omega_mem
  have hw := ground_stage M hG hβ (witnesses_mem M hs)
  refine (DefinablePred.bex_const trans (ground_stage M hG hβ (codes_mem (poset M hβ) omega_mem))
    (he.and (DefinablePred.bex_const trans hK
      (Delta0Pred.pair_mem_const trans nonempty hw 0 1).toDefinable))).of_iff fun _ _ ↦ ?_
  constructor
  · rintro ⟨τ, ht, ⟨_, he⟩, p, hp, hw⟩
    obtain ⟨ht', hearly⟩ := (code_iff M hβ omega_mem).mp ht
    obtain ⟨hp', hpG⟩ := (mem_genericSet hk.subset).mp hp
    exact ⟨τ, ht', (early_val M hG hβ omega_mem ht).symm.trans he, hearly, p, hpG,
      ((poset_iff M hβ).mp hp').2, hw⟩
  · rintro ⟨τ, ht, he, hearly, p, hp, hd, hw⟩
    have ht' := (code_iff M hβ omega_mem).mpr ⟨ht, hearly⟩
    exact ⟨τ, ht', ⟨ht', (early_val M hG hβ omega_mem ht').trans he⟩,
      p, (mem_genericSet hk.subset).mpr ⟨(poset_iff M hβ).mpr ⟨hG.subset hp, hd⟩, hp⟩, hw⟩

end TopologyByExample.Forcing.LaverReflect
