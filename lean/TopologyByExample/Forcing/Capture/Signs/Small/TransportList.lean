/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Signs.Small.StationSigns

/-!
# A basis of labels for one field

Enumerate the labels of the selected variable maps without
repetitions. Including every constant position ensures that the
output basis contains the input basis.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing.CaptureSmall

universe u

open TransitiveModel PartitionForcing Capture.Trace

variable {V : Set ZFSet.{u}} [TransitiveModel V] {S X B : ZFSet.{u}}

open Germ Program CaptureGuides Levels Filter Walsh

namespace Station

variable {α β U W f g x y z t a b u v j i l δ Z Y e : ZFSet.{u}}
  {F : ZFSet.{u} → ℕ → ℕ → Series ℕ} {d : ℕ} {C : ℝ}
  (p : Station V S X B)


/-- A list of labels of the specified arrays of variables. -/
def Labelled (f b : ZFSet.{u}) :=
  ∀ t ∈ S, ∀ j, p.Label f (joinArg t j) (seq b t j)

theorem labelled (hf : Array S B f) : ∃ b, Array S B b ∧ p.Labelled f b := by
  have a := p.frame.alg
  have hh := p.book.graph_test p.frame p.stored p.tag (p.avail hf)
  let R (t i z : ZFSet.{u}) := p.Label f (ZFSet.pair t i) z
  have hl : Listing S B R := by
    refine ⟨?_, fun t ht i hi ↦ p.unique hf (a.pair ht (a.nat hi))⟩
    unfold R Label key
    trace_def a [hh]
  obtain ⟨b, hb, he⟩ := array_of_listing a p.frame.naturals hl
  exact ⟨_, hb, fun t ht j ↦ he _ ht _ (zfNat_mem_omega j)⟩

/-- Presentation of the output basis. -/
structure Chart (v f b u : ZFSet.{u}) (F : ZFSet.{u} → ℕ → ℕ → Series ℕ) : Prop where
  /-- Input basis. -/
  input : Full S B v
  /-- Numerical field on that basis. -/
  field : (language p.frame).Expansion fun t _ (s : ℕ × ℕ) ↦ F t s.1 s.2
  /-- Position graph. -/
  array : Array S B f
  /-- The selected positions for every member of the field. -/
  selected : Positions S v f (Germ.select F)
  /-- Labels of the selected positions. -/
  labels : p.Labelled f b
  /-- The output basis lists exactly those labels. -/
  output : Enumerates S B b u

theorem chart (hv : Full S B v)
    (h : (language p.frame).Expansion fun t _ (s : ℕ × ℕ) ↦ F t s.1 s.2) :
    ∃ f b u, p.Chart v f b u F := by
  let := Language.numerical p.frame p.stored
  obtain ⟨f, hf, hp⟩ := positions (G := Germ.select F) p.frame.naturals hv.toArray
    (selections (F := F) h)
  obtain ⟨b, hb, he⟩ := p.labelled hf
  have hn : IncludesNaturals S b := by
    intro t ht n
    obtain ⟨i, hi⟩ := hv.includes t ht n
    let j := Nat.pair 0 i
    have hx := arg_mem p.frame.alg ht j
    have hy := p.frame.alg.nat (zfNat_mem_omega n)
    have hh : ∀ᶠ a in p.filter, seq f (joinArg t j) a = zfNat n := by
      refine .of_forall fun a ↦ ?_
      rw [hp t ht, Germ.select, selectVar_basic]
      exact hi
    exact ⟨j, (p.unique hf hx).unique ⟨hb.seq_mem ht _, he t ht j⟩
      ⟨hy, p.constant hf hx hy hh⟩⟩
  obtain ⟨u, hu⟩ := exists_full p.frame p.stored hb hn
  exact ⟨f, b, u, hv, h, hf, hp, he, hu⟩

/-- The substitution of each chosen representative. -/
def replace (F : ZFSet.{u} → ℕ → ℕ → Series ℕ) (b u t : ZFSet.{u}) (i j : ℕ) :=
  Germ.select F t i (source b u t j)

namespace Chart

open Language

variable {p} (h : p.Chart v f b u F)
include h

theorem replace_code :
    (language p.frame).Fn fun t _ (s : ℕ × ℕ) ↦ replace F b u t s.1 s.2 := by
  let := Language.numerical p.frame p.stored
  have h₁ := selections (F := F) h.field
  have h₂ := Enumerates.source_code (m := language p.frame) h.output
  exact h₁.comp (Simple.id.fst.fn.pair (h₂.pull Simple.id.snd))

theorem at_replace (ht : t ∈ S) (i j : ℕ) :
    seq f (joinArg t (source b u t j)) i = seq v t (replace F b u t i j) :=
  h.selected t ht i _

theorem at_output (ht : t ∈ S) (j : ℕ) :
    p.Label f (joinArg t (source b u t j)) (seq u t j) := by
  rw [← h.output.at_source ht j]
  exact h.labels t ht _

theorem pool (ht : t ∈ S) {T : ZFSet.{u} → Prop} (hv : ∀ i, T (seq v t i))
    (hk : ∀ z, HasTag p.k z → T z) (j : ℕ) : T (seq u t j) := by
  rcases h.at_output ht j with hc | ⟨-, hm⟩
  · obtain ⟨i, he⟩ := (p.fixed_spec h.array (arg_mem p.frame.alg ht _)
      (h.output.seq_mem ht _) hc).exists
    rw [← he, h.at_replace ht]
    exact hv _
  exact hk _ hm.hasTag

end Chart

end Station

end TopologyByExample.Forcing.CaptureSmall
