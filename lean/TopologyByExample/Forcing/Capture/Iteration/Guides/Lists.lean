/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Iteration.Guides.Coherent

/-!
# List constraints on each level

Read an array at the common level of the scheduled task. A list solution
there gives the same list at the original level, since every departure
from the projected limits lifts to a departure on the higher level.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureGuides

open TransitiveModel

open Capture.Trace

variable {V : Set ZFSet.{u}} [TransitiveModel V]
variable {S X B Ω π I α β γ D C U A g b z t l k : ZFSet.{u}} {P : (ZFSet.{u} → Prop) → Prop}

open PartitionForcing

variable {M : Set ZFSet.{u}} [TransitiveModel M] {e d j x : ZFSet.{u}}
  {a c : ℕ → ℕ}

/-- Pullback identifies array entries. -/
theorem Pull.entry_iff (h : Pull S π β α e d) (hs : Domain S) (hz : z ∈ S)
    (hl : l ∈ ZFSet.omega) (hj : j ∈ ZFSet.omega) (hx : x ∈ ZFSet.omega) :
    entry d z l j x ↔ entry e z (down π β α l) j x :=
  h _ (hs.pair hz (hs.pair (hs.nat hj) (hs.nat hx))) l hl

/-- A legal array pulls back to a legal array. -/
theorem Pull.matrix (h : Pull S π β α e d) (hS : Domain S) (T : Levels V Ω π)
    (hβ : β ∈ Ω) (hα : α ∈ Ω) (he : α ⊆ β) (hd : d ∈ B) (hm : Matrix S B a e) :
    Matrix S B a d where
  test := hd
  bound _ hz _ hl n _ hx h' := hm.bound _ hz _ (T.letter hβ hα he hl) n _ hx
    ((h.entry_iff hS hz hl (zfNat_mem_omega _) hx).mp h')
  unique _ hz _ hl _ hj _ hx _ hy h' h'' := hm.unique _ hz _ (T.letter hβ hα he hl) _ hj _ hx _ hy
    ((h.entry_iff hS hz hl hj hx).mp h') ((h.entry_iff hS hz hl hj hy).mp h'')

namespace Context

variable (K : Context V S X B Ω π P I)
include K

/-- A requirement on a lifted test implies the corresponding large-set
assertion at the original level. -/
theorem large_pull (hα : α ∈ Ω) (hβ : β ∈ Ω) (he : α ⊆ β) (hp : Pull S π β α e d)
    (hg : g ∈ B) (hc : ZFSet.pair β g ∈ C) (hz : z ∈ S) (hr : Requires S g (row d z)) :
    Large (filterAt V S B Ω π C α) (row e z) := by
  obtain ⟨u, hu, hh⟩ := hr
  exact K.large hα ⟨β, hβ, he, g, hg, hc, u, hu,
    fun l hl h ↦ (hp _ hz l hl).mp (hh l hl h)⟩

/-- A list task solved at the common level yields the requested list. -/
theorem list_of_task (hα : α ∈ Ω) (hβ : β ∈ Ω) (he : α ⊆ β)
    (hp : Pull S π β α e d) (hγ : Width V c γ)
    (ht : ListedAt V S B β (ZFSet.pair γ d) C) :
    ∃ L, Slim V ZFSet.omega c L ∧ ∀ z ∈ S,
      Large (filterAt V S B Ω π C α) (Listed (filterAt V S B Ω π C α) e L z) := by
  obtain ⟨g, hg, hC, γ', -, d', -, eq, L, hL, hl, hh⟩ := ht
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp eq
  refine ⟨L, (sized_iff hγ hL).mp hl, fun z hz ↦ K.large hα ⟨β, hβ, he, g, hg, hC, ?_⟩⟩
  obtain ⟨u, hu, hr⟩ := hh z hz
  refine ⟨u, hu, fun l hl ha j hj x hx h ↦ ?_⟩
  have hd := (hp.entry_iff K.frame.alg.toDomain hz hl hj hx).mpr h
  have hn := K.frame.alg.nat
  exact (hr l hl ha j hj x hx hd).imp id fun hv ↦ K.large_pull hα hβ he hp hg hC
    (K.frame.alg.pair hz (K.frame.alg.pair (hn hj) (hn hx))) hv

/-- Uniform lists work at every level. -/
theorem lists (hmv : M ⊆ V) (ha : AddsLists M V S B P)
    (hc : Complete V S B Ω π P C) (hα : α ∈ Ω) :
    Lists M V S B (filterAt V S B Ω π C α) := by
  intro c hc' a hb e hm
  obtain ⟨γ, hγ⟩ := hc'.code
  have hγ' := hγ.mono hmv
  have hγB := K.stored.pairs K.frame.alg hγ'.mem hγ'.func.1
  obtain ⟨β, hβ, he, d, hd, hp, hh⟩ := hc.prepare _ hα _ hγB _ hm.test
  have ht := hp.matrix K.frame.alg.toDomain K.levels hβ hα he hd hm
  have hl := list_dense K.frame K.stored K.positive K.presents ha hc' hγ' hb ht
  exact K.list_of_task hα hβ he hp hγ' (hh (K.canList hβ hl))

end Context

end TopologyByExample.Forcing.CaptureGuides
