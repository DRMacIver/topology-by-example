/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Signs.Small.JointPositions
public import TopologyByExample.Forcing.Capture.Signs.Small.Relabel

/-!
# Charts of germs for a joint field

Use the comparison tables to label the variables selected at each
letter. The list includes the old natural variables, so it has an
injective enumeration. One measurable substitution now takes every
output variable to its representative at the given letter.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureSmall

open Filter TransitiveModel Capture.Trace Language Walsh Germ

/-- Labelling data for a filter on the configuration alphabet. -/
structure JointStation (V : Set ZFSet.{u}) [TransitiveModel V] (S X B U k : ZFSet.{u}) where
  /-- Ambient configuration space. -/
  frame : Frame V S X B
  /-- The parameters and tests belong to the model. -/
  stored : Stored V S B
  /-- Filter interpreting the internal guide. -/
  letters : LetterFilter U S
  /-- Decisions of measurable sets and limits. -/
  decisions : (language frame).Decides letters.filter
  /-- The tag for new variables. -/
  tag : k ∈ S
  /-- Table of germ comparisons. -/
  E : ZFSet.{u}
  /-- Table of constant tests. -/
  Q : ZFSet.{u}
  /-- Numbering of arrays. -/
  s : ZFSet.{u}
  /-- Assignment of vertices. -/
  w : ZFSet.{u}
  /-- Selected transversals. -/
  c : ZFSet.{u}
  /-- The tables give the correct comparisons. -/
  tables : TablesOn V S B S U E Q
  /-- Labels are defined from the arrays, rankings and tables. -/
  book : Catalogue V S X B (arraysOn S B S) E Q s w c

namespace JointStation

variable {V : Set ZFSet.{u}} [TransitiveModel V] {S X B U k f x y t z v b u : ZFSet.{u}}
  {F : ZFSet.{u} → ZFSet.{u} → ℕ → Series ℕ} (p : JointStation V S X B U k)

/-- The label of a configuration germ. -/
def Label (f x y : ZFSet.{u}) :=
  Tagged S (arraysOn S B S) p.E p.Q p.s p.w p.c k f x y

/-- The label is determined uniquely in the configuration space. -/
theorem unique (hf : f ∈ arraysOn S B S) (hx : x ∈ S) :
    ∃! y, y ∈ S ∧ p.Label f x y :=
  p.book.tagged p.frame p.tag hf hx

/-- An array representing the labels of all selected positions. -/
theorem labelled (hf : f ∈ arraysOn S B S) :
    ∃ b, Array S B b ∧ ∀ t ∈ S, ∀ j, p.Label f (joinArg t j) (seq b t j) := by
  have a := p.frame.alg
  have hh := p.book.graph_test p.frame p.stored p.tag hf
  let R (t i y : ZFSet.{u}) := p.Label f (ZFSet.pair t i) y
  have hl : Listing S B R := by
    refine ⟨?_, fun _ ht _ hi ↦ p.unique hf (a.pair ht (a.nat hi))⟩
    unfold R Label
    trace_def a [hh]
  obtain ⟨b, hb, he⟩ := array_of_listing a p.frame.naturals hl
  exact ⟨_, hb, fun _ ht j ↦ he _ ht _ (zfNat_mem_omega j)⟩

/-- One chart presents an output basis, its selected representatives and their labels. -/
structure Chart (v f b u : ZFSet.{u}) (F : ZFSet.{u} → ZFSet.{u} → ℕ → Series ℕ) : Prop where
  /-- The input basis. -/
  input : Full S B v
  /-- Arithmetic description of the joint field. -/
  field : (language p.frame).Expansion fun w _ ↦ F (unpack w).1 (unpack w).2
  /-- The common array of selected variables. -/
  array : f ∈ arraysOn S B S
  /-- Each entry is the indicated variable on the input basis. -/
  selected : ∀ t ∈ S, ∀ z ∈ S, ∀ j, atLetter f (joinArg t j) z = seq v t (chosen F t z j)
  /-- The label of each selected variable. -/
  labels : ∀ t ∈ S, ∀ j, p.Label f (joinArg t j) (seq b t j)
  /-- The output lists all labels without repetition. -/
  output : Enumerates S B b u

/-- Each arithmetic joint field admits a chart in the given station. -/
theorem chart (hv : Full S B v)
    (h : (language p.frame).Expansion fun w _ ↦ F (unpack w).1 (unpack w).2) :
    ∃ f b u, p.Chart v f b u F := by
  let := numerical p.frame p.stored
  obtain ⟨f, hf, hp⟩ := joint_positions (G := chosen F) hv.toArray (chosen_code (F := F) h)
  obtain ⟨b, hb, he⟩ := p.labelled hf
  have hn : IncludesNaturals S b := by
    intro t ht n
    obtain ⟨i, hi⟩ := hv.includes t ht n
    let j := Nat.pair 0 i
    have hx := arg_mem p.frame.alg ht j
    have hy := p.frame.alg.nat (zfNat_mem_omega n)
    have hh : ∀ᶠ z in p.letters.filter, atLetter f (joinArg t j) z = zfNat n := by
      filter_upwards [p.letters.support] with z hz
      rw [hp t ht z hz, chosen, show j = Nat.pair 0 i from rfl, selectVar_basic]
      exact hi
    have hf' := (p.tables.fixed_iff p.letters hf hx hy).mpr hh
    exact ⟨j, (p.unique hf hx).unique ⟨hb.seq_mem ht _, he t ht j⟩ ⟨hy, .inl hf'⟩⟩
  obtain ⟨u, hu⟩ := exists_full p.frame p.stored hb hn
  exact ⟨f, b, u, hv, h, hf, hp, he, hu⟩

namespace Chart

variable {p} (h : p.Chart v f b u F)

include h

theorem joint : (language p.frame).JointField F (substitute F b u) := by
  let := numerical p.frame p.stored
  exact joint_field h.field h.output

theorem at_substitute (ht : t ∈ S) (hz : z ∈ S) (i : ℕ) :
    atLetter f (joinArg t (source b u t i)) z = seq v t (substitute F b u t z i) :=
  h.selected t ht z hz _

theorem at_output (ht : t ∈ S) (i : ℕ) :
    p.Label f (joinArg t (source b u t i)) (seq u t i) := by
  rw [← h.output.at_source ht i]
  exact h.labels t ht _

/-- All labels are old variables or carry the fresh tag. -/
theorem pool (ht : t ∈ S) {T : ZFSet.{u} → Prop} (hv : ∀ i, T (seq v t i))
    (hk : ∀ y, HasTag k y → T y) (i : ℕ) : T (seq u t i) := by
  rcases h.at_output ht i with hc | ⟨-, hm⟩
  · have hh := (p.tables.fixed_iff p.letters h.array (arg_mem p.frame.alg ht _)
      (h.output.seq_mem ht _)).mp hc
    obtain ⟨z, he, hz⟩ := (hh.and p.letters.support).exists
    rw [← he, h.at_substitute ht hz]
    exact hv _
  exact hk _ hm.hasTag

end Chart

end JointStation

end TopologyByExample.Forcing.CaptureSmall
