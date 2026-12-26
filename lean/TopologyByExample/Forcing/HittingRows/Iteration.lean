/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.ConvergenceModels.StageReflect
public import TopologyByExample.Forcing.ProperModels.Assembly
public import TopologyByExample.Forcing.ProperPreservation.SplittingSteps
import TopologyByExample.Forcing.HechlerIteration.Step
import TopologyByExample.Forcing.MixedIteration.Basic

/-!
# Small `ω`-hitting subfamilies in countable support iterations

Consider a countable support iteration of length `ω₂` over a model of CH whose iterands satisfy the
isomorphism condition and preserve the sets which meet all infinite sets of a countable elementary
submodel. Then in the last model every `ω`-hitting family of infinite subsets of `ω` has an
`ω`-hitting subfamily of size at most `ℵ₁`. For a given family, the members forced into it at a
suitable early stage form an `ω`-hitting family of that stage, and this family stays `ω`-hitting.
The iterands may be Laver forcing or Hechler forcing, in alternation with the poset destroying
Souslin trees.

The argument is the one for the Laver model written by Codex (OpenAI's AI model) under the
direction of David R. MacIver, stated for all iterations of this kind.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel RowHitting ProperIteration ProperPreservation StageReflect
  Hechler

section Rows

variable {V : Set ZFSet.{u}} [TransitiveModel V] {F : ZFSet.{u}}

/-- A family is `ω`-hitting if and only if for each sequence of infinite sets some member meets all
sets of the sequence. -/
theorem omegaHittingIn_iff_catchesRows :
    OmegaHittingIn V F ↔ CatchesRows V ZFSet.omega tailRows F := by
  constructor
  · intro h D hD hs
    obtain ⟨B, hB, hit⟩ := h D hD fun n hn m hm ↦ by
      obtain ⟨i, hi, hmi, hni⟩ := hs n hn m hm
      exact ⟨i, hi, (mem_tailRows.mp hmi).2.2, hni⟩
    refine ⟨B, hB, fun n hn ↦ ?_⟩
    obtain ⟨i, hi, -, h⟩ := hit n hn ∅ ZFSet.omega_zero
    exact ⟨i, hi, h⟩
  · intro h D hD hs
    have hω : ZFSet.omega.{u} ∈ V := omega_mem
    obtain ⟨p, hp, hpi⟩ := isCountableIn_prod hω hω isCountableIn_omega isCountableIn_omega
    -- The sets of the new sequence are the tails of the given sets.
    let D' := ZFSet.pairSep (fun k i ↦ ∀ n ∈ ZFSet.omega.{u}, ∀ m ∈ ZFSet.omega.{u},
      ZFSet.pair (ZFSet.pair n m) k ∈ p → m ∈ i ∧ ZFSet.pair n i ∈ D) ZFSet.omega ZFSet.omega
    have hD' : D' ∈ V := pairSep_mem (by zfdef) hω hω
    obtain ⟨B, hB, hit⟩ := h D' hD' fun k hk j hj ↦ by
      by_cases hc : ∃ n ∈ ZFSet.omega.{u}, ∃ m ∈ ZFSet.omega.{u},
          ZFSet.pair (ZFSet.pair n m) k ∈ p
      · obtain ⟨n, hn, m, hm, hnm⟩ := hc
        obtain ⟨i, hi, hmi, hni⟩ := hs n hn _ (omega_union hj hm)
        refine ⟨i, hi, mem_tailRows.mpr ⟨hj, hi, mem_of_subset_of_mem hj hi
          (fun _ h ↦ ZFSet.mem_union.mpr (.inl h)) hmi⟩, Filling.pair_mem_pairSep.mpr
          ⟨hk, hi, fun n' hn' m' hm' h' ↦ ?_⟩⟩
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp (hpi.2 _ (ZFSet.pair_mem_prod.mpr ⟨hn, hm⟩) _
          (ZFSet.pair_mem_prod.mpr ⟨hn', hm'⟩) k hk hnm h')
        exact ⟨mem_of_subset_of_mem hm hi (fun _ h ↦ ZFSet.mem_union.mpr (.inr h)) hmi, hni⟩
      · exact ⟨_, ZFSet.omega_succ hj, mem_tailRows.mpr ⟨hj, ZFSet.omega_succ hj,
          ZFSet.mem_insert _ _⟩, Filling.pair_mem_pairSep.mpr ⟨hk, ZFSet.omega_succ hj,
          fun n hn m hm h' ↦ (hc ⟨n, hn, m, hm, h'⟩).elim⟩⟩
    refine ⟨B, hB, fun n hn m hm ↦ ?_⟩
    obtain ⟨k, hk, -⟩ := hpi.1.2 _ (ZFSet.pair_mem_prod.mpr ⟨hn, hm⟩)
    obtain ⟨i, hi, hki, hiB⟩ := hit k (ZFSet.pair_mem_prod.mp (hpi.1.1 hk)).2
    obtain ⟨hmi, hni⟩ := (Filling.pair_mem_pairSep.mp hki).2.2 n hn m hm hk
    exact ⟨i, hi, hmi, hni, hiB⟩

end Rows

section Reflection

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

variable {M : CTM.{u}} {S : CSIterSpec M (aleph2In M.carrier)} {G : Set ZFSet.{u}}

/-- Each `ω`-hitting family of infinite subsets of `ω` in the last model has a subfamily which
belongs to the model of a stage and is `ω`-hitting there. -/
theorem StageReflect.reflect_omegaHitting (hAll : AllPic S) (hCH : CHIn M.carrier)
    (hG : IsGeneric (full S) G) {H : ZFSet.{u}} (hH : H ∈ (finalModel hG).carrier)
    (hi : ∀ B ∈ H, IsInfiniteSubOmega B) (hh : OmegaHittingIn (finalModel hG).carrier H) :
    ∃ α, ∃ hα : α ∈ aleph2In M.carrier, ∃ E ∈ (stage hG hα).carrier,
      E ⊆ H ∧ OmegaHittingIn (stage hG hα).carrier E := by
  let N := (finalModel hG).carrier
  have hHN : H ∈ N := hH
  have hωω : ZFSet.prod ZFSet.omega.{u} ZFSet.omega ∈ N := prod_mem omega_mem omega_mem
  obtain ⟨σ, hs, hn, rfl⟩ := hH
  let T := Test N (Trace S G σ)
  have hd : Definable2 N T := test_def (trace_def hG hs)
  let Z := ZFSet.prod ZFSet.omega.{u} ZFSet.omega
  have h (D) (hD : D ∈ powersetIn N Z) : ∃ β ∈ aleph2In M.carrier, T D β := by
    by_cases hr : UnboundedRows D
    · obtain ⟨B, hb, hit⟩ := hh D ((mem_powersetIn hωω).mp hD).1 hr
      have hB : B ∈ powersetIn N ZFSet.omega :=
        (mem_powersetIn omega_mem).mpr ⟨trans hHN hb, (hi B hb).1⟩
      obtain ⟨β, hβ, ht⟩ := trace_eventually hG hAll hCH hs hn hb hB
      exact ⟨β, hβ, fun _ ↦ ⟨B, hB, hit, ht⟩⟩
    · exact ⟨_, aleph1In_mem_aleph2In, fun hr' ↦ (hr hr').elim⟩
  obtain ⟨α, hα, _, ht⟩ := reflect hG hAll hCH (prod_mem omega_mem omega_mem)
    hasInjectionIn_omega_prod_omega hd h (by
      intro D _ β γ hsub hb hr
      obtain ⟨B, hB, hit, he⟩ := hb hr
      exact ⟨B, hB, hit, Trace.mono he hsub⟩)
  have he := trace_early_def hG hα hs
  refine ⟨α, hα, _, sep_mem_of_definable he (powersetIn_mem omega_mem), fun B hb ↦ ?_,
    fun D hD hr ↦ ?_⟩
  · obtain ⟨hB, ht⟩ := ZFSet.mem_sep.mp hb
    exact (trace_sound hG hα hs hn ht ((mem_powersetIn omega_mem).mp hB).2).1
  · have hD' : D ∩ Z ∈ powersetIn (stage hG hα).carrier Z :=
      (mem_powersetIn (prod_mem omega_mem omega_mem)).mpr
        ⟨inter_mem hD (prod_mem omega_mem omega_mem), fun _ h ↦ (ZFSet.mem_inter.mp h).2⟩
    have hr' : UnboundedRows (D ∩ Z) := by
      intro n hn m hm
      obtain ⟨i, hω, hmi, hmem⟩ := hr n hn m hm
      exact ⟨i, hω, hmi, ZFSet.mem_inter.mpr ⟨hmem, ZFSet.pair_mem_prod.mpr ⟨hn, hω⟩⟩⟩
    obtain ⟨B, hB, hit, hw⟩ := ht _ hD' hr'
    have hsub := ((mem_powersetIn omega_mem).mp hB).2
    have hBm := (trace_sound hG hα hs hn hw hsub).2
    refine ⟨B, ZFSet.mem_sep.mpr ⟨(mem_powersetIn omega_mem).mpr ⟨hBm, hsub⟩, hw⟩, ?_⟩
    intro n hn m hm
    obtain ⟨i, hω, hmi, hi, hb⟩ := hit n hn m hm
    exact ⟨i, hω, hmi, (ZFSet.mem_inter.mp hi).1, hb⟩

end Reflection

section Iteration

variable {M : CTM.{u}} {S A : CSIterSpec M (aleph2In M.carrier)} {G : Set ZFSet.{u}}

/-- **Small `ω`-hitting subfamilies in countable support iterations.** Let every iterand satisfy
the isomorphism condition and preserve the sets which meet all infinite sets of a countable model.
Then in the extension of a model of CH every `ω`-hitting family has an `ω`-hitting subfamily of
size at most `ℵ₁`. -/
theorem ProperIteration.AllPic.smallHittingIn (hAll : AllPic S) (hCH : CHIn M.carrier)
    (hrow : ∀ γ (hγ : γ ∈ aleph2In M.carrier) K
      (hK : IsGeneric (LaverHitting.Successor.stage S hγ) K),
      RowPreservingFor (M.extend _ hK).carrier ((csIterStageQ M S hγ).eval hK) tailRows)
    (hG : IsGeneric (csIterPoset M S (ZFSet.mem_insert _ _)) G) :
    SmallHittingIn (M.extend _ hG).carrier := by
  intro H hm hi hh
  obtain ⟨α, ha, E, hmE, hs, ht⟩ := reflect_omegaHitting hAll hCH hG hm hi hh
  have hE := stage_subset hG ha hmE
  have hsub : E ⊆ powersetIn (stage hG ha).carrier ZFSet.omega := fun b hb ↦
    (mem_powersetIn omega_mem).mpr ⟨trans hmE hb, (hi b (hs hb)).1⟩
  have hP := stage_subset hG ha (powersetIn_mem omega_mem)
  refine ⟨E, hE, hs, hasInjectionIn_trans hE hP aleph1In_mem (hasInjectionIn_of_subset hE hsub)
    (small hG hAll hCH ha omega_mem isCountableIn_omega), ?_⟩
  exact omegaHittingIn_iff_catchesRows.mpr
    (CatchesRows.preserved hAll.proper isLimitOrdinal_aleph2In.2.2 tailRows_mem
      nonemptyRows_tailRows hrow (ZFSet.mem_insert_of_mem _ ha) (ZFSet.mem_insert _ _)
      (isOrdinal_aleph2In.isTransitive _ ha) hG hmE (omegaHittingIn_iff_catchesRows.mp ht))

/-- Alternate an iterand which preserves the sets meeting all infinite sets of a countable model
with the poset destroying Souslin trees. Then every `ω`-hitting family of the last model has an
`ω`-hitting subfamily of size at most `ℵ₁`. -/
theorem souslinFree_smallHittingIn (hCH : CHIn M.carrier)
    (hA : Supplies A fun N Q ↦ IsPicIn N.carrier Q)
    (hrow : Supplies A fun N Q ↦ RowPreservingFor N.carrier Q tailRows)
    (hG : IsGeneric (csIterPoset M (souslinFree A) (ZFSet.mem_insert _ _)) G) :
    SmallHittingIn (M.extend _ hG).carrier := by
  refine (allPic_souslinFree hA).smallHittingIn hCH (fun γ hγ K hK ↦ ?_) hG
  by_cases he : γ ∈ evens (aleph2In M.carrier)
  · exact mix_of_mem (evens_mem aleph2In_mem) hrow hγ he hK
  · exact mix_of_notMem (evens_mem aleph2In_mem) ((supplies_treePoset_rowPreserving _ _).mono
      fun _ _ h ↦ h tailRows) hγ he hK

end Iteration

end TopologyByExample.Forcing
