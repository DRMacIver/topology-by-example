/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Miller.ReflectTrace
public import TopologyByExample.Forcing.Miller.ReflectTests
public import TopologyByExample.Forcing.Miller.GroupingIntervals

/-!
# Reflecting tests by finite intervals

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.MillerReflect

open TransitiveModel MillerGrouping

/-- The bounded version of the interval test. -/
private def Hits (f a : ZFSet.{u}) : Prop :=
  ∀ k ∈ ZFSet.omega, ∃ n ∈ ZFSet.omega, k ⊆ n ∧ ∀ v ∈ ZFSet.omega,
    ZFSet.pair n v ∈ f → ∀ i ∈ ZFSet.omega, n ⊆ i → i ⊆ v → i ∈ a

/-- The two tests agree on functions. -/
private theorem hits_iff {f a : ZFSet.{u}} (hf : ZFSet.IsFunc ZFSet.omega ZFSet.omega f) :
    Hits f a ↔ Intervals f a := by
  constructor
  · intro h k hk
    obtain ⟨n, hn, hkn, hh⟩ := h k hk
    exact ⟨n, hn, hkn, hh _ (apply_mem_codomain hf hn)
      (pair_apply_mem (isFunction_of_isFunc hf) ((dom_eq_of_isFunc hf).symm ▸ hn))⟩
  · intro h k hk
    obtain ⟨n, hn, hkn, hh⟩ := h k hk
    exact ⟨n, hn, hkn, fun _ _ hmem ↦ apply_eq_of_mem (isFunction_of_isFunc hf) hmem ▸ hh⟩

private theorem hits_def {N : Set ZFSet.{u}} [TransitiveModel N] : Definable2 N Hits := by
  open PureDelta0 in
    exact ((ball 0 (bex 1 ((subset 1 0).and (ball 2
      ((pair_mem 1 0 4).imp (ball 3
        ((subset 2 0).imp ((subset 0 1).imp (mem 0 6))))))))).toDefinablePred.spec omega_mem)

variable (M : CTM.{u}) {G : Set ZFSet.{u}} (hG : IsGeneric (millerIterPoset M) G)
    {C D S σ f : ZFSet.{u}}

/-- A small family of names to which the interval hypothesis applies. -/
def GoodNames (N : Set ZFSet.{u}) [TransitiveModel N] (G : Set ZFSet.{u}) (C S : ZFSet.{u}) :=
  ∀ σ ∈ S, σ ∈ C ∧ IsName (millerIterPoset M).P σ ∧
    val G σ ⊆ powersetIn N ZFSet.omega ∧
    ∀ f ∈ omegaFunsIn N, ∃ a ∈ val G σ, Intervals f a

private def Good (N : Set ZFSet.{u}) [TransitiveModel N] (G : Set ZFSet.{u})
    (C f σ α : ZFSet.{u}) :=
  ∃ a ∈ powersetIn N ZFSet.omega, Hits f a ∧ Trace M G C σ a α


private theorem good_def (hc : C ∈ M.carrier) :
    Definable3 (finalModel M hG).carrier (Good M (finalModel M hG).carrier G C) :=
  DefinablePred.bex_const trans (powersetIn_mem omega_mem)
    (((hits_def (N := (finalModel M hG).carrier)).reindex (fun | 0 => 1 | _ => 0)).and
      ((trace_def M hG hc).reindex (fun | 0 => 2 | 1 => 0 | _ => 3)))

/-- All the interval tests on functions in one initial extension have
witnesses whose membership in the family is forced by the early generic. -/
theorem reflect_names (hCH : CHIn M.carrier) (hc : C ∈ M.carrier)
    (hs : S ∈ (finalModel M hG).carrier)
    (hsmall : HasInjectionIn (finalModel M hG).carrier S (aleph1In (finalModel M hG).carrier))
    (hgood : GoodNames M (finalModel M hG).carrier G C S) :
    ∃ α, ∃ hα : α ∈ aleph2In M.carrier, ∀ σ ∈ S,
      ∀ f ∈ omegaFunsIn (millerReflectStage M hG hα).carrier,
        ∃ a ∈ powersetIn (millerReflectStage M hG hα).carrier ZFSet.omega,
          Intervals f a ∧ Trace M G C σ a α := by
  let N := (finalModel M hG).carrier
  have : TransitiveModel N := (finalModel M hG).model
  let T f α := f ∈ omegaFunsIn N → ∀ σ ∈ S, Good M N G C f σ α
  have hd : Definable2 N T := (DefinablePred.mem_const omegaFunsIn_mem 0).imp
    (DefinablePred.ball_const trans hs ((good_def M hG hc).reindex
      (fun | 0 => 1 | 1 => 0 | _ => 2)))
  have hh (f : ZFSet.{u}) (_ : f ∈ powersetIn N (ZFSet.prod ZFSet.omega ZFSet.omega)) :
      ∃ α ∈ aleph2In M.carrier, T f α := by
    by_cases hf : f ∈ omegaFunsIn N
    · have hex (σ) (hσ : σ ∈ S) : ∃ α ∈ aleph2In M.carrier, Good M N G C f σ α := by
        obtain ⟨hσc, hn, hsub, hint⟩ := hgood σ hσ
        obtain ⟨a, ha, hi⟩ := hint f hf
        obtain ⟨α, hα, ht⟩ := trace_eventually M hG hCH hc hσc hn ha (hsub ha)
        exact ⟨α, hα, a, hsub ha, (hits_iff (mem_omegaFunsIn.mp hf).2).mpr hi, ht⟩
      have hdf : Definable2 N (Good M N G C f) :=
        (good_def M hG hc).spec (mem_omegaFunsIn.mp hf).1
      obtain ⟨α, hα, h⟩ := uniform M hG hCH hs hsmall hdf hex
        (fun _ _ _ _ h ⟨a, ha, hi, ht⟩ ↦ ⟨a, ha, hi, Trace.mono M ht h⟩)
      exact ⟨α, hα, fun _ ↦ h⟩
    · exact ⟨_, aleph1In_mem_aleph2In, fun h ↦ (hf h).elim⟩
  obtain ⟨α, hα, _, ht⟩ := reflect M hG hCH (prod_mem omega_mem omega_mem)
    hasInjectionIn_omega_prod_omega hd hh (by
      intro f _ β γ hsub hb hf σ hσ
      obtain ⟨a, ha, hi, h⟩ := hb hf σ hσ
      exact ⟨a, ha, hi, Trace.mono M h hsub⟩)
  refine ⟨α, hα, fun σ hσ f hf ↦ ?_⟩
  obtain ⟨hfm, hff⟩ := mem_omegaFunsIn.mp hf
  obtain ⟨a, ha, hi, he⟩ := ht f
    ((mem_powersetIn (prod_mem omega_mem omega_mem)).mpr ⟨hfm, hff.1⟩)
    (mem_omegaFunsIn.mpr ⟨stage_subset M hG hα hfm, hff⟩) σ hσ
  have hs := ((mem_powersetIn omega_mem).mp ha).2
  have ham := (trace_sound M hG hα hc (hgood σ hσ).1 (hgood σ hσ).2.1 he hs).2
  exact ⟨a, (mem_powersetIn omega_mem).mpr ⟨ham, hs⟩, (hits_iff hff).mp hi, he⟩

end TopologyByExample.Forcing.MillerReflect
