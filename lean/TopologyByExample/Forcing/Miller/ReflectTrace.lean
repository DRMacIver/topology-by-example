/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Miller.ReflectContinuity
public import TopologyByExample.Forcing.Miller.ReflectGround

/-!
# Ground information about early values in a family

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.MillerReflect

open TransitiveModel

variable (M : CTM.{u}) {G : Set ZFSet.{u}} (hG : IsGeneric (millerIterPoset M) G)
    {C σ a α β p : ZFSet.{u}}

/-- A code for a set of naturals forced to be in a member of a
fixed ground set of names. -/
def Witness (C p τ σ : ZFSet.{u}) :=
  p ∈ (millerIterPoset M).P ∧ τ ∈ codes (millerIterPoset M) ZFSet.omega ∧
    σ ∈ C ∧ ForcesMem (millerIterPoset M) p τ σ

theorem witness_def {N : Set ZFSet.{u}} [TransitiveModel N] (h : M.carrier ⊆ N)
    (hc : C ∈ M.carrier) : Definable3 N (Witness M C) :=
  lift_def h (millerIterPoset M).P_mem (codes_mem _ omega_mem) hc
    (definable3_forcesMem (millerIterPoset M))

/-- In the full extension, τ reads a and the early portion of the generic
has already forced the membership of τ in σ. -/
def Trace (G : Set ZFSet.{u}) (C σ a β : ZFSet.{u}) :=
  ∃ τ ∈ codes (millerIterPoset M) ZFSet.omega, val G τ = a ∧ Early M ZFSet.omega τ β ∧
    ∃ p ∈ G, dom p ⊆ β ∧ Witness M C p τ σ

/-- Monotonicity of witnessed membership. -/
theorem Trace.mono (ht : Trace M G C σ a β) (hs : β ⊆ α) : Trace M G C σ a α := by
  obtain ⟨τ, hτ, he, hn, p, hp, hd, hw⟩ := ht
  exact ⟨τ, hτ, he, Early.mono M hn hs, p, hp, fun _ h ↦ hs (hd h), hw⟩

/-- Witnessed membership is definable inside the full extension. -/
theorem trace_def (hc : C ∈ M.carrier) :
    Definable3 (finalModel M hG).carrier (Trace M G C) := by
  have he := code_eval_def (millerIterPoset M) hG
    (N := (finalModel M hG).carrier) (fun _ h ↦ h) omega_mem
  have hm := witness_def M (ground_subset M hG) hc
  have hK : genericSet (millerIterPoset M) G ∈ (finalModel M hG).carrier :=
    genericSet_mem_genericExtension _ hG.toIsFilter
  refine (DefinablePred.bex_const trans
    (ground_subset M hG (codes_mem (millerIterPoset M) omega_mem))
    ((he.reindex (fun | 0 => 0 | _ => 2)).and
      (((early_def M hG omega_mem).reindex (fun | 0 => 0 | _ => 3)).and
        (DefinablePred.bex_const trans hK
          ((PureDelta0.ball_dom 0 (PureDelta0.mem 0 5)).toDefinablePred.and
            (hm.reindex (fun | 0 => 0 | 1 => 1 | _ => 2))))))).of_iff fun _ _ ↦ ?_
  exact ⟨fun ⟨τ, hτ, ⟨_, he⟩, hn, p, hp, hd, hw⟩ ↦
    ⟨τ, hτ, he, hn, p, (mem_genericSet hG.subset).mp hp, fun _ h ↦ hd _ h, hw⟩,
    fun ⟨τ, hτ, he, hn, p, hp, hd, hw⟩ ↦
      ⟨τ, hτ, ⟨hτ, he⟩, hn, p, (mem_genericSet hG.subset).mpr hp, fun _ h ↦ hd h, hw⟩⟩


/-- Every actual membership has a witness by some stage. -/
theorem trace_eventually (hCH : CHIn M.carrier) (hc : C ∈ M.carrier) (hs : σ ∈ C)
    (hn : IsName (millerIterPoset M).P σ) (ha : a ∈ val G σ)
    (has : a ∈ powersetIn (finalModel M hG).carrier ZFSet.omega) :
    ∃ α ∈ aleph2In M.carrier, Trace M G C σ a α := by
  obtain ⟨ham, hsub⟩ := (mem_powersetIn omega_mem).mp has
  obtain ⟨β, hb, τ, ht, he, hearly⟩ := appears M hG hCH omega_mem
    (hasInjectionIn_refl omega_mem) ham hsub
  rw [← he] at ha
  obtain ⟨p, hp, hw⟩ := (truth_mem hG (trans (codes_mem _ omega_mem) ht) (trans hc hs)
    (code_name _ omega_mem ht) hn).mp ha
  have hc' := countablyBounded_of_regular (ground_subset M hG aleph2In_mem) (regular M hG hCH)
    (isOrdinal_aleph2In.isTransitive _ aleph1In_mem_aleph2In omega_mem_aleph1In)
  obtain ⟨γ, hg, hd⟩ := bounded_support M hG hc' (hG.subset hp)
    ((mem_csIterP (millerIterSpec M) (ZFSet.mem_insert _ _)).mp (hG.subset hp)).2.2.1
  have hh : Witness M C p τ σ := ⟨hG.subset hp, ht, hs, hw⟩
  rcases (isOrdinal_aleph2In.mem hb).mem_trichotomous (isOrdinal_aleph2In.mem hg) with
    hl | rfl | hl
  · exact ⟨γ, hg, τ, ht, he, Early.mono M hearly ((isOrdinal_aleph2In.mem hg).isTransitive _ hl),
      p, hp, hd, hh⟩
  · exact ⟨β, hb, τ, ht, he, hearly, p, hp, hd, hh⟩
  · exact ⟨β, hb, τ, ht, he, hearly, p, hp,
      fun _ h ↦ (isOrdinal_aleph2In.mem hb).isTransitive _ hl (hd h), hh⟩

/-- Each witnessed set is in the family and belongs to the early stage. -/
theorem trace_sound (hβ : β ∈ aleph2In M.carrier) (hc : C ∈ M.carrier) (hs : σ ∈ C)
    (hn : IsName (millerIterPoset M).P σ) (ht : Trace M G C σ a β) (has : a ⊆ ZFSet.omega) :
    a ∈ val G σ ∧ a ∈ (millerReflectStage M hG hβ).carrier := by
  obtain ⟨τ, hτ, rfl, he, p, hp, _, hw⟩ := ht
  exact ⟨(truth_mem hG (trans (codes_mem _ omega_mem) hτ) (trans hc hs)
    (code_name _ omega_mem hτ) hn).mpr ⟨p, hp, hw.2.2.2⟩,
    (appears_iff M hG hβ omega_mem has).mp ⟨τ, hτ, rfl, he⟩⟩

/-- For a fixed ground name, witnessed membership is also definable
inside the indicated early extension. -/
theorem trace_early_def (hβ : β ∈ aleph2In M.carrier) (hc : C ∈ M.carrier) (hs : σ ∈ C) :
    Definable1 (millerReflectStage M hG hβ).carrier (fun a ↦ Trace M G C σ a β) := by
  let N := (millerReflectStage M hG hβ).carrier
  have : TransitiveModel N := (millerReflectStage M hG hβ).model
  have hk := stageGeneric M hG hβ
  have hK : genericSet (poset M hβ) {p | p ∈ (poset M hβ).P ∧ p ∈ G} ∈ N :=
    genericSet_mem_genericExtension _ hk.toIsFilter
  have he := code_eval_def (poset M hβ) hk (N := N) (fun _ h ↦ h) omega_mem
  have hm := witness_def M (ground_stage M hG hβ) hc
  have hw : Definable2 N (fun p τ ↦ Witness M C p τ σ) :=
    (hm.reindex (fun | 0 => 1 | 1 => 2 | _ => 0)).spec (ground_stage M hG hβ (trans hc hs))
  refine (DefinablePred.bex_const trans (ground_stage M hG hβ (codes_mem (poset M hβ) omega_mem))
    (he.and (DefinablePred.bex_const trans hK hw))).of_iff fun ρ _ ↦ ?_
  constructor
  · rintro ⟨τ, ht, ⟨_, he⟩, p, hp, hw⟩
    obtain ⟨ht', hearly⟩ := (code_iff M hβ omega_mem).mp ht
    obtain ⟨hp', hpG⟩ := (mem_genericSet hk.subset).mp hp
    exact ⟨τ, ht', (early_val M hG hβ omega_mem ht).symm.trans he, hearly, p, hpG,
      ((poset_iff M hβ).mp hp').2, hw⟩
  · rintro ⟨τ, ht, he, hearly, p, hp, hd, hw⟩
    have ht' := (code_iff M hβ omega_mem).mpr ⟨ht, hearly⟩
    exact ⟨τ, ht', ⟨ht', (early_val M hG hβ omega_mem ht').trans he⟩,
      p, (mem_genericSet hk.subset).mpr ⟨(poset_iff M hβ).mpr ⟨hw.1, hd⟩, hp⟩, hw⟩

end TopologyByExample.Forcing.MillerReflect
