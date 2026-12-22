/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Bridge.SmallHitting
public import TopologyByExample.Forcing.LaverHitting.ReflectTests
public import TopologyByExample.Forcing.LaverHitting.ReflectTrace

/-!
# Reflection of ω-hitting families in the Laver iteration

Each relation on ω with unbounded rows needs one member of the family
hitting every row. Reflect this requirement using the increasing traces
of a name for the family, then form the trace in the reflected stage.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel LaverReflect

namespace LaverReflect

private def UnboundedRows (D : ZFSet.{u}) : Prop :=
  ∀ n ∈ ZFSet.omega, ∀ m ∈ ZFSet.omega,
    ∃ i ∈ ZFSet.omega, m ∈ i ∧ ZFSet.pair n i ∈ D

private def Hits (D B : ZFSet.{u}) : Prop :=
  ∀ n ∈ ZFSet.omega, ∀ m ∈ ZFSet.omega,
    ∃ i ∈ ZFSet.omega, m ∈ i ∧ ZFSet.pair n i ∈ D ∧ i ∈ B

variable {N : Set ZFSet.{u}} [TransitiveModel N]

private theorem rows_def : Definable1 N UnboundedRows := by
  open PureDelta0 in
    exact (ball 0 (ball 1 (bex 2 ((mem 1 0).and (pair_mem 2 0 4))))).toDefinablePred.spec omega_mem

private theorem hits_def : Definable2 N Hits := by
  open PureDelta0 in
    exact (ball 0 (ball 1 (bex 2
      ((mem 1 0).and ((pair_mem 2 0 4).and (mem 0 5)))))).toDefinablePred.spec omega_mem

private def Test (N : Set ZFSet.{u}) [TransitiveModel N] (P : ZFSet.{u} → ZFSet.{u} → Prop)
    (D α : ZFSet.{u}) : Prop :=
  UnboundedRows D → ∃ B ∈ powersetIn N ZFSet.omega, Hits D B ∧ P B α

private theorem test_def {P : ZFSet.{u} → ZFSet.{u} → Prop} (hp : Definable2 N P) :
    Definable2 N (Test N P) :=
  (rows_def (N := N)).imp (DefinablePred.bex_const trans (powersetIn_mem omega_mem)
    (((hits_def (N := N)).reindex (fun | 0 => 1 | _ => 0)).and
      (hp.reindex (fun | 0 => 0 | _ => 2))))

end LaverReflect

/-- Each ω-hitting family of infinite subsets of ω in the final Laver
extension has a subfamily in an initial extension which is ω-hitting there. -/
theorem laverReflect_hitting (M : CTM.{u}) (hCH : CHIn M.carrier)
    {G : Set ZFSet.{u}} (hG : IsGeneric (laverIterPoset M) G) {H : ZFSet.{u}}
    (hH : H ∈ (M.extend _ hG).carrier)
    (hi : ∀ B ∈ H, IsInfiniteSubOmega B) (hh : OmegaHittingIn (M.extend _ hG).carrier H) :
    ∃ α, ∃ hα : α ∈ aleph2In M.carrier,
      ∃ E ∈ (laverReflectStage M hG hα).carrier, E ⊆ H ∧
        OmegaHittingIn (laverReflectStage M hG hα).carrier E := by
  let N := (finalModel M hG).carrier
  have : TransitiveModel N := (finalModel M hG).model
  have hHN : H ∈ N := hH
  obtain ⟨σ, hs, hn, rfl⟩ := hH
  let T := LaverReflect.Test N (Trace M G σ)
  have hd : Definable2 N T := LaverReflect.test_def (trace_def M hG hs)
  let Z := ZFSet.prod ZFSet.omega.{u} ZFSet.omega
  have h (D) (hD : D ∈ powersetIn N Z) : ∃ β ∈ aleph2In M.carrier, T D β := by
    by_cases hr : UnboundedRows D
    · obtain ⟨B, hb, hit⟩ := hh D ((mem_powersetIn (prod_mem omega_mem omega_mem)).mp hD).1 hr
      have hB : B ∈ powersetIn N ZFSet.omega :=
        (mem_powersetIn omega_mem).mpr ⟨trans hHN hb, (hi B hb).1⟩
      obtain ⟨β, hβ, ht⟩ := trace_eventually M hG hCH hs hn hb hB
      exact ⟨β, hβ, fun _ ↦ ⟨B, hB, hit, ht⟩⟩
    · exact ⟨_, aleph1In_mem_aleph2In, fun hr' ↦ (hr hr').elim⟩
  obtain ⟨α, hα, _, ht⟩ := LaverReflect.reflect M hG hCH (prod_mem omega_mem omega_mem)
    hasInjectionIn_omega_prod_omega hd h (by
      intro D _ β γ hsub hb hr
      obtain ⟨B, hB, hit, he⟩ := hb hr
      exact ⟨B, hB, hit, Trace.mono M he hsub⟩)
  have he := trace_early_def M hG hα hs
  refine ⟨α, hα, _, sep_mem_of_definable he (powersetIn_mem omega_mem), fun B hb ↦ ?_,
    fun D hD hr ↦ ?_⟩
  · obtain ⟨hB, ht⟩ := ZFSet.mem_sep.mp hb
    exact (trace_sound M hG hα hs hn ht ((mem_powersetIn omega_mem).mp hB).2).1
  · have hD' : D ∩ Z ∈ powersetIn (laverReflectStage M hG hα).carrier Z :=
      (mem_powersetIn (prod_mem omega_mem omega_mem)).mpr
        ⟨inter_mem hD (prod_mem omega_mem omega_mem), fun _ h ↦ (ZFSet.mem_inter.mp h).2⟩
    have hr' : UnboundedRows (D ∩ Z) := by
      intro n hn m hm
      obtain ⟨i, hω, hmi, hmem⟩ := hr n hn m hm
      exact ⟨i, hω, hmi, ZFSet.mem_inter.mpr ⟨hmem, ZFSet.pair_mem_prod.mpr ⟨hn, hω⟩⟩⟩
    obtain ⟨B, hB, hit, hw⟩ := ht _ hD' hr'
    have hsub := ((mem_powersetIn omega_mem).mp hB).2
    have hBm := (trace_sound M hG hα hs hn hw hsub).2
    refine ⟨B, ZFSet.mem_sep.mpr ⟨(mem_powersetIn omega_mem).mpr ⟨hBm, hsub⟩, hw⟩, ?_⟩
    intro n hn m hm
    obtain ⟨i, hω, hmi, hi, hb⟩ := hit n hn m hm
    exact ⟨i, hω, hmi, (ZFSet.mem_inter.mp hi).1, hb⟩

end TopologyByExample.Forcing
