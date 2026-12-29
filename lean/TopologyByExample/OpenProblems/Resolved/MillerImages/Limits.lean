/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.NearCoherence
import all TopologyByExample.OpenProblems.Resolved.NearCoherence
import Mathlib.SetTheory.Cardinal.Pigeonhole

/-!
# Common limits in Miller's model

By near coherence, every free ultrafilter has a common nonprincipal
finite-to-one image with one fixed ultrafilter. The sequences of principal
ultrafilters obtained from these maps yield a cover by continuum many
cluster sets. In a family larger than the continuum, uncountably many
members share one such image.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Resolved.MillerImages

open Set Filter Topology Cardinal Function SelectionPrinciples

open PearlTopologyProceedings1

private abbrev R := BetaNatRemainder

private abbrev Maps := {f : ℕ → ℕ // Tendsto f cofinite cofinite}

private theorem maps_small : #Maps ≤ 𝔠 :=
  (mk_set_le {f : ℕ → ℕ | Tendsto f cofinite cofinite}).trans_eq (by simp)

private noncomputable def target (f : Maps) : R :=
  ⟨(hyperfilter ℕ).map f.val, f.property.mono_left hyperfilter_le_cofinite⟩

private theorem share (h : MillerPrinciples) (p : R) :
    ∃ f : Maps, p.val.map f.val = (target f).val := by
  obtain ⟨f, ht, he⟩ := NearCoherence.coherent h.1 h.2.1 p.val (hyperfilter ℕ)
    p.property hyperfilter_le_cofinite
  exact ⟨⟨f, ht⟩, he⟩

private theorem limit_of_eq {p : R} {f : Maps} (he : p.val.map f.val = (target f).val) :
    Tendsto (fun n => pure (f.val n)) p.val (𝓝 (target f).val) ∧
      ∀ᶠ n in (p.val : Filter ℕ), pure (f.val n) ≠ (target f).val := by
  constructor
  · have ht := (Ultrafilter.tendsto_pure_self (p.val.map f.val)).comp
      (show Tendsto f.val (p.val : Filter ℕ) (p.val.map f.val : Filter ℕ) from le_rfl)
    rw [he] at ht
    exact ht
  · refine Eventually.of_forall fun n heq => ?_
    have hn : ({f.val n} : Set ℕ) ∈ (target f).val := by rw [← heq]; simp
    exact Ultrafilter.compl_notMem_iff.mpr hn
      ((target f).property (finite_singleton _).compl_mem_cofinite)

/-- The principal sequences along common projections give a small cluster cover. -/
public theorem not_op3734 (h : MillerPrinciples) :
    ¬ PearlA08BetaNatNotUnionFewerThanTwoPowCClusterSets := by
  let C (f : Maps) := {p : R |
    Tendsto (fun n => pure (f.val n)) p.val (𝓝 (target f).val) ∧
    ∀ᶠ n in (p.val : Filter ℕ), pure (f.val n) ≠ (target f).val}
  intro hx
  apply hx (range C) _ ((mk_range_le.trans maps_small).trans_lt (cantor _))
  · refine eq_univ_of_forall fun p => ?_
    obtain ⟨f, he⟩ := share h p
    exact mem_sUnion.mpr ⟨C f, mem_range_self f, limit_of_eq he⟩
  · rintro _ ⟨f, rfl⟩
    exact ⟨target f, fun n => pure (f.val n), rfl⟩

private theorem common (h : MillerPrinciples) {D : Set R} (hd : #D = 2 ^ 𝔠) :
    ∃ f : Maps, ∀ C : Set R, C.Countable →
      ∃ p ∈ D \ C, p.val.map f.val = (target f).val := by
  choose g hg using fun p : D => share h p.val
  have hbig : 𝔠 < #D := (cantor _).trans_eq hd.symm
  have : Uncountable D := aleph0_lt_mk_iff.mp (aleph0_lt_continuum.trans hbig)
  obtain ⟨f, hf⟩ := exists_uncountable_fiber g (maps_small.trans_lt hbig)
  refine ⟨f, fun C hc => ?_⟩
  by_contra! hn
  have hsub : g ⁻¹' {f} ⊆ (Subtype.val : D → R) ⁻¹' C := by
    intro p hp
    have he : g p = f := hp
    have hmap := hg p
    rw [he] at hmap
    exact by_contra fun h' => hn p.val ⟨p.property, h'⟩ hmap
  exact not_countable (((hc.preimage Subtype.val_injective).mono hsub).to_subtype)

/-- Two members of a proposed family have a common nontrivial limit. -/
public theorem not_op4274 (h : MillerPrinciples) :
    ¬ PearlP10TwoPowCUltrafiltersDisjointLimitSets := by
  rintro ⟨D, hd, hlim⟩
  obtain ⟨f, hf⟩ := common h hd
  obtain ⟨p, hp, he⟩ := hf ∅ countable_empty
  obtain ⟨q, hq, he'⟩ := hf {p} (countable_singleton _)
  exact hlim p hp.1 q hq.1 (Ne.symm hq.2) _ _ _ _
    (limit_of_eq he).1 (limit_of_eq he).2 (limit_of_eq he').1 (limit_of_eq he').2 rfl

/-- Even the singleton consisting of a common image defeats countable isolation. -/
public theorem not_op4275 (h : MillerPrinciples) :
    ¬ PearlP11WeakPPointsCountableClosureIsolation := by
  rintro ⟨D, hd, -, hiso⟩
  obtain ⟨f, hf⟩ := common h hd
  obtain ⟨p, hp, he⟩ := hf ∅ countable_empty
  let x := target f
  have hs : x ∈ closure ({x} : Set R) := subset_closure (mem_singleton _)
  obtain ⟨C, -, hc, hno⟩ := hiso {x} x (countable_singleton _)
    (singleton_subset_iff.mpr (mem_iUnion₂.mpr ⟨p, hp.1, f.val, he⟩)) hs
  obtain ⟨q, hq, he'⟩ := hf C hc
  exact hno {x} (countable_singleton _)
    (singleton_subset_iff.mpr (mem_iUnion₂.mpr ⟨q, hq, f.val, he'⟩)) hs

end TopologyByExample.OpenProblems.Resolved.MillerImages
