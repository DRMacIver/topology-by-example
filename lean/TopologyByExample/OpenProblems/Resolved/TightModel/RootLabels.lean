/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.TightModel.ArraySyntax

/-!
# Labelling the tagged tokens

First install the label and height functions with the identity
relation on tokens. The array comparison will supply the full
compatibility relation.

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

namespace Kit

variable (B : Kit V)

/-- Graph of the label assignment. -/
def heads (t : ZFSet.{u}) :=
  Chart.relation (B.tagged t) B.L fun x l ↦ l = lab (right x)

/-- Graph of the height assignment. -/
def heights := Chart.relation B.L (aleph1In V) fun l δ ↦ δ = left l

/-- The assigned labels form a ground set. -/
theorem heads_mem (ht : t ∈ V) : B.heads t ∈ V := by
  apply Chart.relation_mem (B.tagged_mem ht) B.labels
  zfdef [lab_def (V := V), snd_def (V := V)]
  exact fun _ ha ↦ (closed ha).2

/-- The heights are internal. -/
theorem heights_mem : B.heights ∈ V :=
  Chart.relation_mem B.labels aleph1In_mem (by zfdef [fst_def (V := V)])

/-- Recover the label. -/
theorem head_eq (hx : x ∈ B.tagged t) : apply (B.heads t) x = lab (right x) := by
  have hf : ZFSet.IsFunc (B.tagged t) B.L (B.heads t) :=
    Chart.relation_func fun _ h ↦ B.label (B.read h).1
  exact (Chart.mem_relation.mp (CohenSymmetry.graph hf hx)).2.2

/-- Recover the ordinal. -/
theorem height_eq (hl : l ∈ B.L) : apply B.heights l = left l := by
  have hf : ZFSet.IsFunc B.L (aleph1In V) B.heights := Chart.relation_func B.count
  exact (Chart.mem_relation.mp (CohenSymmetry.graph hf hl)).2.2

/-- The labels and tests before supplying links between distinct tokens. -/
def base (ht : t ∈ V) : Deck V where
  X := B.tokens t
  C := idFunc (B.tokens t)
  L := B.heads t
  H := B.heights
  W := B.W
  entries := B.tokens_mem ht
  pairs := idFunc_mem (B.tokens_mem ht)
  labels := B.heads_mem ht
  levels := B.heights_mem
  tests := B.tests
  self _ hx := pair_mem_idFunc.mpr ⟨hx, rfl⟩
  swap x y h := by
    obtain ⟨hx, rfl⟩ := pair_mem_idFunc.mp h
    exact pair_mem_idFunc.mpr ⟨hx, rfl⟩
  agree _ _ _ _ h _ := congrArg _ (pair_mem_idFunc.mp h).2
  countable x hx := by
    have hl := B.label (B.decode hx).1
    rw [B.head_eq (ZFSet.mem_sep.mp hx).1, B.height_eq hl]
    exact B.count _ hl

/-- The children of a token. -/
def Kid (t x y : ZFSet.{u}) := right x ∈ B.raw ∧ y ∈ B.tagged t ∧
  B.J.Kid B.alphabet (right x) (right y)

/-- Agreement of tagged arrays. -/
def Agree (δ x y : ZFSet.{u}) :=
  (right x ∈ B.raw ↔ right y ∈ B.raw) ∧ B.Same δ (right x) (right y)

/-- Definability of the child relation. -/
theorem kid_def (ht : t ∈ V) : Definable2 V (B.Kid t) := by
  have hr := B.raw_mem
  have ha := B.tagged_mem ht
  unfold Kid
  zfdef [B.J.def_kid B.letters, snd_def (V := V)]
  all_goals exact fun _ ha ↦ (closed ha).2

/-- Definability of agreement on tagged arrays. -/
theorem agree_def : Definable3 V B.Agree := by
  have hr := B.raw_mem
  unfold Agree
  zfdef [B.same_def, snd_def (V := V)]
  all_goals exact fun _ ha ↦ (closed ha).2

/-- The array comparisons on the labelled token set. -/
def arrays (ht : t ∈ V) : Arrays (B.base ht) where
  bound x := apply B.b ((B.base ht).label x)
  kids x := {y | B.Kid t x y}
  same := B.Agree
  equiv δ := ⟨fun x ↦ ⟨Iff.rfl, (B.equiv δ).refl _⟩,
    fun h ↦ ⟨h.1.symm, (B.equiv δ).symm h.2⟩,
    fun h h' ↦ ⟨h.1.trans h'.1, (B.equiv δ).trans h.2 h'.2⟩⟩
  drop h he := ⟨he.1, B.drop h he.2⟩
  unique h := congrArg _ h
  children := by
    intro δ x y he a ha
    have hy := he.1.mp ha.1
    obtain ⟨b, hb, hs⟩ := B.children hy he.2 ha.2.2
    refine ⟨ZFSet.pair t b, ⟨hy, B.tag t hb.1, ?_⟩, ?_⟩
    · rwa [right_pair]
    unfold Agree
    rw [right_pair]
    exact ⟨iff_of_true ha.2.2.1 hb.1, hs⟩

end Kit

end TopologyByExample.Forcing.LevelSelection
