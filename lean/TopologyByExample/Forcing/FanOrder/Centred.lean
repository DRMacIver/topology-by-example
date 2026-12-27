/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.FanOrder.Basic
public import TopologyByExample.Forcing.MixedIteration.Basic
public import TopologyByExample.Forcing.PartitionForcing.Different.Wide
public import TopologyByExample.Forcing.Laver.Decision
public import TopologyByExample.Forcing.Preservation.SouslinProduct
public import TopologyByExample.Forcing.ProperIteration.Iterands

/-!
# The chain condition and tree preservation for ultrafilter Laver forcing

The conditions with a given stem form a centred set. This cover witnesses the
countable chain condition internally and gives preservation of Souslin trees.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureFan

open TransitiveModel ProperIteration PartitionForcing.Different

variable {V : Set ZFSet.{u}} [TransitiveModel V] {s U : ZFSet.{u}} {M : CTM.{u}}

namespace System

variable (F : System V)

private theorem finite_inter (hs : s ∈ finSeqs ZFSet.omega.{u}) {D : Set ZFSet.{u}}
    (hD : D.Finite) (h : ∀ T ∈ D, T ∈ F.poset.P ∧ F.Stem T s) :
    ∃ S ∈ F.poset.P, F.Stem S s ∧ ∀ T ∈ D, S ⊆ T := by
  induction D, hD using Set.Finite.induction_on with
  | empty =>
    obtain ⟨hle, ht⟩ := F.stem_full.cone F.poset.one_mem_P hs
      (fun _ h ↦ (ZFSet.notMem_empty _ h).elim)
    exact ⟨_, (F.le_iff.mp hle).1, ht, fun _ h ↦ h.elim⟩
  | @insert T D _ _ ih =>
    obtain ⟨hT, ht⟩ := h T (Set.mem_insert _ _)
    obtain ⟨S, hS, hss, hsub⟩ := ih fun X hx ↦ h X (Set.mem_insert_of_mem _ hx)
    obtain ⟨hST, hst⟩ := hss.inter hS ht hT
    refine ⟨_, hST, hst, fun X hx _ hy ↦ ?_⟩
    rcases hx with rfl | hx
    · exact (ZFSet.mem_inter.mp hy).2
    exact hsub X hx (ZFSet.mem_inter.mp hy).1

/-- The stem fibres give an internal countable cover by centred sets. -/
theorem isSigmaCentred : IsSigmaCentredIn V F.poset := by
  have hp := F.poset.P_mem
  have hf : finSeqs ZFSet.omega.{u} ∈ V := finSeqs_mem_of_mem omega_mem
  let C (s : ZFSet.{u}) := ZFSet.sep (fun T ↦ F.Stem T s) F.poset.P
  let g := ZFSet.pairSep (fun s X ↦ ∀ T ∈ F.poset.P, T ∈ X ↔ F.Stem T s)
    (finSeqs ZFSet.omega) (powersetIn V F.poset.P)
  have hg : g ∈ V := pairSep_mem (by zfdef [F.definable_stem]) hf (powersetIn_mem hp)
  have hpair (s X : ZFSet.{u}) : ZFSet.pair s X ∈ g ↔ s ∈ finSeqs ZFSet.omega ∧ X = C s := by
    dsimp only [g]
    rw [pair_mem_pairSep, mem_powersetIn hp]
    constructor
    · rintro ⟨hs, ⟨-, hX⟩, hx⟩
      exact ⟨hs, ZFSet.ext fun T ↦ ⟨fun h ↦ ZFSet.mem_sep.mpr ⟨hX h, (hx T (hX h)).mp h⟩,
        fun h ↦ (hx T (ZFSet.mem_sep.mp h).1).mpr (ZFSet.mem_sep.mp h).2⟩⟩
    · rintro ⟨hs, rfl⟩
      have hsV := trans hf hs
      exact ⟨hs, ⟨sep_mem_of_definable (by zfdef [F.definable_stem]) hp, ZFSet.sep_subset⟩,
        fun _ h ↦ ZFSet.mem_sep.trans (and_iff_right h)⟩
  have hgf : ZFSet.IsFunc (finSeqs ZFSet.omega) (powersetIn V F.poset.P) g :=
    ⟨Filling.pairSep_subset, fun s hs ↦ ⟨C s, (hpair _ _).mpr ⟨hs, rfl⟩,
      fun X hX ↦ ((hpair _ _).mp hX).2⟩⟩
  refine ⟨ran g, ran_mem hg, isCountableIn_of_hasInjectionIn (ran_mem hg) hf
    (hasInjectionIn_ran_of_func hf hg hgf) isCountableIn_finSeqs_omega, ?_, ?_⟩
  · intro X hX
    obtain ⟨s, hsX⟩ := mem_ran.mp hX
    obtain ⟨hs, rfl⟩ := (hpair _ _).mp hsX
    refine ⟨ZFSet.sep_subset, fun D _ hD hd ↦ ?_⟩
    obtain ⟨S, hS, -, hsub⟩ := F.finite_inter hs hd.finite fun _ h ↦ ZFSet.mem_sep.mp (hD h)
    exact ⟨S, hS, fun T hT ↦ F.le_iff.mpr ⟨hS, (ZFSet.mem_sep.mp (hD hT)).1, hsub T hT⟩⟩
  · intro T hT
    obtain ⟨ht, s, hs⟩ := F.mem_poset.mp hT
    exact ⟨C s, mem_ran.mpr ⟨s, (hpair _ _).mpr ⟨ht.2.1 hs.1, rfl⟩⟩,
      ZFSet.mem_sep.mpr ⟨hT, hs⟩⟩

/-- Ultrafilter Laver forcing is proper. -/
theorem isProperIn : IsProperIn V F.poset :=
  isProperIn_of_hasCCC _ (isSigmaCentredIn_implies_hasCCC _ F.isSigmaCentred)

/-- Ultrafilter Laver forcing satisfies the proper isomorphism condition. -/
theorem isPicIn : IsPicIn V F.poset :=
  isPicIn_of_finSeqs F.isProperIn fun _ h ↦ (F.mem_poset.mp h).1.2.1

/-- Ultrafilter Laver forcing preserves normal binary Souslin trees. -/
theorem preservesSouslin (F : System M.carrier) : PreservesSouslin M F.poset :=
  fun _ hG T hT ht ↦ prod_souslinTreePoset_hasCCC_preserves_binarySouslinTree M _ hT ht
    (prod_hasCCC_of_sigmaCentred _ _ F.isSigmaCentred (souslinTreePoset_hasCCC T hT ht)) hG

end System

/-- The forcing for a fixed filter is σ-centred. -/
theorem isSigmaCentred (hu : U ∈ V) (h : Narrow.IsUltra V U) :
    IsSigmaCentredIn V (poset hu h) := (const hu h).isSigmaCentred

/-- The forcing for a fixed filter is proper. -/
theorem isProperIn (hu : U ∈ V) (h : Narrow.IsUltra V U) :
    IsProperIn V (poset hu h) := (const hu h).isProperIn

/-- The forcing for a fixed filter satisfies the proper isomorphism condition. -/
theorem isPicIn (hu : U ∈ V) (h : Narrow.IsUltra V U) :
    IsPicIn V (poset hu h) := (const hu h).isPicIn

/-- The forcing for a fixed filter preserves normal binary Souslin trees. -/
theorem preservesSouslin (hu : U ∈ M.carrier) (h : Narrow.IsUltra M.carrier U) :
    PreservesSouslin M (poset hu h) := System.preservesSouslin (const hu h)

end TopologyByExample.Forcing.CaptureFan
