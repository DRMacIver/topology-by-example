/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Signs.Projections.AlphabetLimits
public import TopologyByExample.Forcing.Capture.Signs.Projections.Basis
public import TopologyByExample.Forcing.Capture.Signs.Names.JointTables
public import TopologyByExample.Forcing.Capture.Signs.Names.Tagged
public import TopologyByExample.Forcing.Capture.Signs.Projections.VariableList

/-!
# Stations over a configuration alphabet

A joint station consists of a filter on the configuration alphabet, the tables which compare
germs along that filter, and the labels of germs defined from these tables. Every germ has
exactly one label.

A row is good for a station if the signs of the selected variables are eventually the signs of
their labels, and the values of the diffuse fields in the earlier tables tend to zero.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureSmall

open Filter TransitiveModel Capture.Trace Language Walsh Germ Program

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

variable {V : Set ZFSet.{u}} [TransitiveModel V] {S X B U k A W Z e f x y t v : ZFSet.{u}}
  {d n : ℕ} {C : ℝ} (p : JointStation V S X B U k)

/-- The label of a configuration germ. -/
def Label (f x y : ZFSet.{u}) :=
  Tagged S (arraysOn S B S) p.E p.Q p.s p.w p.c k f x y

/-- The label is determined uniquely in the configuration space. -/
theorem unique (hf : f ∈ arraysOn S B S) (hx : x ∈ S) :
    ∃! y, y ∈ S ∧ p.Label f x y :=
  p.book.tagged p.frame p.tag hf hx

/-- One column of a stored residual field. -/
def column (e t : ZFSet.{u}) (n : ℕ) (z : ZFSet.{u}) :=
  series e (joinArg (ZFSet.pair t z) n)

/-- The two families of row requirements, restricted to the available tests. -/
structure Good (A W Z : ZFSet.{u}) : Prop where
  /-- Signs agree for variables read from an available countable basis. -/
  agrees : ∀ v ∈ A, Basis S B W v → ∀ t ∈ S, ∀ f ∈ A, f ∈ arraysOn S B S →
    ∀ x ∈ S, (∀ z ∈ S, atLetter f x z ∈ Set.range (seq v t)) →
    ∀ y ∈ S, p.Label f x y → ∀ᶠ z in p.letters.filter, atLetter f x z ∈ Z ↔ y ∈ Z
  /-- Diffuse fields from the earlier tables have vanishing evaluation. -/
  vanishes : ∀ v ∈ A, Basis S B W v → ∀ e ∈ A, ∀ t ∈ S, ∀ n d C,
    (∀ᶠ z in p.letters.filter, Weight (column e t n z) d C) →
    Diffuse p.letters.filter (column e t n) →
    ∀ ε > 0, ∀ᶠ z in p.letters.filter, |value (column e t n z) (signs Z v t)| < ε

variable {p}

/-- Only the values on the configuration space matter to the row. -/
theorem Good.vanishes_of_eq (hg : p.Good A W Z) (hv : v ∈ A) (hb : Basis S B W v)
    (he : e ∈ A) (ht : t ∈ S) {R : ZFSet.{u} → Series ℕ}
    (hr : ∀ z ∈ S, column e t n z = R z)
    (hw : ∀ᶠ z in p.letters.filter, Weight (R z) d C) (hd : Diffuse p.letters.filter R) :
    ∀ ε > 0, ∀ᶠ z in p.letters.filter, |value (R z) (signs Z v t)| < ε := by
  have hh := hg.vanishes v hv hb e he t ht n d C (by
    filter_upwards [p.letters.support, hw] with z hz h
    rwa [hr z hz]) (by
    intro ε hε
    filter_upwards [p.letters.support, hd ε hε] with z hz h
    rwa [hr z hz])
  intro ε hε
  filter_upwards [p.letters.support, hh ε hε] with z hz h
  rwa [← hr z hz]

end JointStation

end TopologyByExample.Forcing.CaptureSmall
