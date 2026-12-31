/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.LaverBlocks.Preserved
import TopologyByExample.Forcing.HechlerIteration.Step
import TopologyByExample.Forcing.ProperIteration.Iterands

/-!
# Reflecting tests for an arbitrary relation on the integers

Apply reflection to the relation between sequences of tests and the stages
at which the family is known to have a member meeting each test. This is
the argument for ω-hitting families with the cofinite tails replaced by
the rows of the relation.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.LaverBlocks

open TransitiveModel IndexedRows StageReflect ProperIteration Hechler
open RowHitting (MeetsAll)

variable {V : Set ZFSet.{u}} [TransitiveModel V]
  {M : CTM.{u}} {S : CSIterSpec M (aleph2In M.carrier)} {G : Set ZFSet.{u}}
  {e F D C : ZFSet.{u}}

/-- If X is a sequence of tests, some set of codes in V meets every test and satisfies P at α. -/
private def Request (V : Set ZFSet.{u}) [TransitiveModel V] (e : ZFSet.{u})
    (P : ZFSet.{u} → ZFSet.{u} → Prop) (X α : ZFSet.{u}) : Prop :=
  Sequence ZFSet.omega ZFSet.omega e X →
    ∃ B ∈ powersetIn V ZFSet.omega, MeetsAll ZFSet.omega X B ∧ P B α

private theorem def_request (he : e ∈ V) {P : ZFSet.{u} → ZFSet.{u} → Prop}
    (hp : Definable2 V P) : Definable2 V (Request V e P) := by
  have hx : Definable1 V (Sequence ZFSet.omega ZFSet.omega e) :=
    ((def_sequence 0 0 1 2).toDefinablePred.spec omega_mem).spec he
  have hb : Definable2 V (MeetsAll ZFSet.omega) :=
    (def_meetsAll 0 1 2).toDefinablePred.spec omega_mem
  exact hx.imp (DefinablePred.bex_const trans (powersetIn_mem omega_mem)
    ((hb.reindex (fun | 0 => 1 | _ => 0)).and (hp.reindex (fun | 0 => 0 | _ => 2))))

/-- Reflect the family and the fact that it catches the rows, leaving the
relation itself fixed in the ground model. -/
theorem reflect_rows (hAll : AllPic S) (hCH : CHIn M.carrier) (hG : IsGeneric (full S) G)
    (he : e ∈ M.carrier) (hf : F ∈ (finalModel hG).carrier)
    (hs : ∀ B ∈ F, B ⊆ ZFSet.omega)
    (hr : CatchesRows (finalModel hG).carrier ZFSet.omega ZFSet.omega e F) :
    ∃ α, ∃ ha : α ∈ aleph2In M.carrier, ∃ E ∈ (stage hG ha).carrier,
      E ⊆ F ∧ CatchesRows (stage hG ha).carrier ZFSet.omega ZFSet.omega e E := by
  let V := (finalModel hG).carrier
  let Z := ZFSet.prod ZFSet.omega.{u} ZFSet.omega
  have hz : Z ∈ V := prod_mem omega_mem omega_mem
  have hf' := hf
  obtain ⟨σ, hσ, hn, rfl⟩ := hf
  let R := Request V e (Trace S G σ)
  have hd : Definable2 V R := def_request (ground_subset hG he) (trace_def hG hσ)
  have h (X) (hX : X ∈ powersetIn V Z) : ∃ β ∈ aleph2In M.carrier, R X β := by
    by_cases ht : Sequence ZFSet.omega ZFSet.omega e X
    · obtain ⟨B, hb, hit⟩ := hr X ((mem_powersetIn hz).mp hX).1 ht
      have hB : B ∈ powersetIn V ZFSet.omega :=
        (mem_powersetIn omega_mem).mpr ⟨trans hf' hb, hs B hb⟩
      obtain ⟨β, hβ, hw⟩ := trace_eventually hG hAll hCH hσ hn hb hB
      exact ⟨β, hβ, fun _ ↦ ⟨B, hB, hit, hw⟩⟩
    exact ⟨_, aleph1In_mem_aleph2In, fun h' ↦ (ht h').elim⟩
  obtain ⟨α, ha, _, ht⟩ := reflect hG hAll hCH (prod_mem omega_mem omega_mem)
    hasInjectionIn_omega_prod_omega hd h (by
      intro X _ β γ hsub hx hseq
      obtain ⟨B, hB, hit, hw⟩ := hx hseq
      exact ⟨B, hB, hit, Trace.mono hw hsub⟩)
  refine ⟨α, ha, _, sep_mem_of_definable (trace_early_def hG ha hσ)
    (powersetIn_mem omega_mem), fun B hb ↦ ?_, fun X hx hseq ↦ ?_⟩
  · obtain ⟨hB, hw⟩ := ZFSet.mem_sep.mp hb
    exact (trace_sound hG ha hσ hn hw ((mem_powersetIn omega_mem).mp hB).2).1
  have hx' : X ∩ Z ∈ powersetIn (stage hG ha).carrier Z :=
    (mem_powersetIn (prod_mem omega_mem omega_mem)).mpr
      ⟨inter_mem hx (prod_mem omega_mem omega_mem), fun _ h ↦ (ZFSet.mem_inter.mp h).2⟩
  have hseq' : Sequence ZFSet.omega ZFSet.omega e (X ∩ Z) := by
    intro n hn m hm
    obtain ⟨i, hi, he, hxi⟩ := hseq n hn m hm
    exact ⟨i, hi, he, ZFSet.mem_inter.mpr ⟨hxi, ZFSet.pair_mem_prod.mpr ⟨hn, hi⟩⟩⟩
  obtain ⟨B, hB, hit, hw⟩ := ht _ hx' hseq'
  have hsub := ((mem_powersetIn omega_mem).mp hB).2
  have hBm := (trace_sound hG ha hσ hn hw hsub).2
  refine ⟨B, ZFSet.mem_sep.mpr ⟨(mem_powersetIn omega_mem).mpr ⟨hBm, hsub⟩, hw⟩, ?_⟩
  intro n hn
  obtain ⟨i, hi, hx, hb⟩ := hit n hn
  exact ⟨i, hi, (ZFSet.mem_inter.mp hx).1, hb⟩

/-- In the Laver model any family of sets closed under admissible unions and
catching all tests on blocks has a subfamily of size at most ℵ₁ catching all
such tests. -/
theorem small_catching (hCH : CHIn M.carrier)
    (hG : IsGeneric (full (laverIterSpec M)) G) (hd : D ∈ M.carrier) (hc : C ∈ M.carrier)
    (h : Blocks D) (hi : IsInjection D ZFSet.omega C)
    (hf : F ∈ (finalModel hG).carrier) (hs : ∀ B ∈ F, B ⊆ ZFSet.omega)
    (hj : ∀ B ∈ F, Joins D (decode D C B))
    (hr : CatchesRows (finalModel hG).carrier ZFSet.omega ZFSet.omega (rows D C) F) :
    ∃ E ∈ (finalModel hG).carrier, E ⊆ F ∧
      HasInjectionIn (finalModel hG).carrier E (aleph1In (finalModel hG).carrier) ∧
      CatchesRows (finalModel hG).carrier ZFSet.omega ZFSet.omega (rows D C) E := by
  obtain ⟨α, ha, E, hE, he, ht⟩ :=
    reflect_rows allPic_laver hCH hG (rows_mem hd hc) hf hs hr
  have hE' := stage_subset hG ha hE
  have hsub : E ⊆ powersetIn (stage hG ha).carrier ZFSet.omega := fun B hb ↦
    (mem_powersetIn omega_mem).mpr ⟨trans hE hb, hs B (he hb)⟩
  have hP := stage_subset hG ha (powersetIn_mem omega_mem)
  exact ⟨E, hE', he, hasInjectionIn_trans hE' hP aleph1In_mem
    (hasInjectionIn_of_subset hE' hsub)
    (small hG allPic_laver hCH ha omega_mem isCountableIn_omega),
    preserved hG ha hd hc h hi hE (fun B hb ↦ hj B (he hb)) ht⟩

end TopologyByExample.Forcing.LaverBlocks
