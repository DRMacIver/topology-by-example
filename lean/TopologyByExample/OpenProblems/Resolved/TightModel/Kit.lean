/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.TightModel.Parts

/-!
# Labels and tables for the level selection order

All labels in the array are compared literally. For a table we
compare only those bits visible through a specified cut.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.LevelSelection

open TransitiveModel PPointLimit ProperIteration PartitionTight ENS
variable {V : Set ZFSet.{u}} [TransitiveModel V]
  {A B X Y U W T R I f g a b x y z i j k m n p q r s t α β δ θ K : ZFSet.{u}}
variable {h l c d e v w γ L E F : ZFSet.{u}}

open Parts

/-- Ingredients for a presentation by countable arrays. The first
component of a label is its height. -/
structure Kit (V : Set ZFSet.{u}) [TransitiveModel V] where
  /-- The slot indexing. -/
  J : Slots V
  /-- The label space. -/
  L : ZFSet.{u}
  /-- The table codes. -/
  U : ZFSet.{u}
  /-- Bound on a label. -/
  b : ZFSet.{u}
  /-- Tests at triples of labels. -/
  W : ZFSet.{u}
  /-- Permitted labels. -/
  good : ZFSet.{u}
  /-- A label passes a table. -/
  pass : ZFSet.{u} → ZFSet.{u} → Prop
  /-- Table comparison. -/
  rel : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop
  /-- The label space is internal. -/
  labels : L ∈ V
  /-- The codes form a set in the model. -/
  codes : U ∈ V
  /-- The bounds are internal. -/
  bounds : b ∈ V
  /-- Tests belong to the model. -/
  tests : W ∈ V
  /-- Permitted labels form a set in the model. -/
  allowed : good ∈ V
  /-- Heights are countable. -/
  count : ∀ l ∈ L, left l ∈ aleph1In V
  /-- Bounds are countable ordinals and include the height. -/
  limit : ZFSet.IsFunc L (aleph1In V) b
  /-- The height does not exceed the bound. -/
  high : ∀ l ∈ L, left l ⊆ apply b l
  /-- Definability of the pass test. -/
  def_pass : Definable2 V pass
  /-- Definability of trace agreement. -/
  def_rel : Definable3 V rel
  /-- Trace agreement is an equivalence. -/
  eqv : ∀ δ, Equivalence (rel δ)
  /-- Monotonicity of traces. -/
  mono : ∀ {α δ p q}, α ⊆ δ → rel δ p q → rel α p q
  /-- A table can be replaced by another with the same visible data. -/
  change : ∀ {l p q}, l ∈ L → rel (left l) p q → pass l p → pass l q

namespace Kit

variable (B : Kit V)

/-- The alphabet of individual entries. -/
abbrev alphabet := ZFSet.prod B.L B.U

/-- All untagged arrays. -/
abbrev raw := Slots.raw V B.alphabet

/-- The alphabet is internal. -/
theorem letters : B.alphabet ∈ V := prod_mem B.labels B.codes

/-- The arrays form a ground set. -/
theorem raw_mem : B.raw ∈ V := funsIn_mem omega_mem B.letters

/-- The label at one entry. -/
abbrev lab (x : ZFSet.{u}) := left (apply x ∅)

/-- The root table of an array. -/
abbrev tab (x : ZFSet.{u}) := right (apply x ∅)

/-- The values at each coordinate are letters. -/
theorem letter (hx : x ∈ B.raw) (hn : n ∈ ZFSet.omega) : apply x n ∈ B.alphabet :=
  apply_mem_codomain (Slots.func B.letters hx) hn

/-- The label of any array belongs to the label space. -/
theorem label (hx : x ∈ B.raw) : lab x ∈ B.L :=
  (of_prod (B.letter hx ZFSet.omega_zero)).1

/-- The root table belongs to the space of codes. -/
theorem table (hx : x ∈ B.raw) : tab x ∈ B.U :=
  (of_prod (B.letter hx ZFSet.omega_zero)).2.1

/-- Agreement at every position. -/
def Same (δ x y : ZFSet.{u}) := ∀ n ∈ ZFSet.omega,
  left (apply x n) = left (apply y n) ∧ B.rel δ (right (apply x n)) (right (apply y n))

/-- The relation on arrays is an equivalence. -/
theorem equiv (δ : ZFSet.{u}) : Equivalence (B.Same δ) :=
  ⟨fun _ _ _ ↦ ⟨rfl, (B.eqv δ).refl _⟩,
    fun h n hn ↦ ⟨(h n hn).1.symm, (B.eqv δ).symm (h n hn).2⟩,
    fun h h' n hn ↦ ⟨(h n hn).1.trans (h' n hn).1, (B.eqv δ).trans (h n hn).2 (h' n hn).2⟩⟩

/-- Agreement drops to an earlier cut. -/
theorem drop (h : α ⊆ δ) (he : B.Same δ x y) : B.Same α x y :=
  fun n hn ↦ ⟨(he n hn).1, B.mono h (he n hn).2⟩

/-- Children at the same position agree through the cut. -/
theorem children (hy : y ∈ B.raw) (he : B.Same δ x y)
    (hk : B.J.Kid B.alphabet x a) : ∃ b, B.J.Kid B.alphabet y b ∧ B.Same δ a b := by
  obtain ⟨_, n, hn, h⟩ := hk
  obtain ⟨b, hb, h'⟩ := B.J.child B.letters hy hn
  refine ⟨b, ⟨hb, n, hn, h'⟩, fun k hk ↦ ?_⟩
  rw [h k hk, h' k hk]
  exact he _ (B.J.coord hn hk)

/-- An admissible label meeting the demands of the children. -/
def Valid (x : ZFSet.{u}) := lab x ∈ B.good ∧
  ∀ a ∈ B.raw, B.J.Kid B.alphabet x a → B.pass (lab x) (tab a)

/-- Agreement through any sufficient cut preserves validity. -/
theorem admit (hx : x ∈ B.raw) (hv : B.Valid x) (hd : δ ∈ aleph1In V)
    (hl : apply B.b (lab x) ∈ δ) (he : B.Same δ x y) : B.Valid y := by
  have hlab : lab x = lab y := (he ∅ ZFSet.omega_zero).1
  unfold Valid
  rw [← hlab]
  refine ⟨hv.1, fun a _ hk ↦ ?_⟩
  obtain ⟨b, hb, hs⟩ := B.children hx ((B.equiv _).symm he) hk
  have hsub : left (lab x) ⊆ δ := fun _ h ↦ (isOrdinal_aleph1In.mem hd).isTransitive _ hl
    (B.high _ (B.label hx) h)
  exact B.change (B.label hx) (B.mono hsub (((B.equiv _).symm hs) ∅ ZFSet.omega_zero).2)
    (hv.2 b hb.1 hb)

end Kit

end TopologyByExample.Forcing.LevelSelection
