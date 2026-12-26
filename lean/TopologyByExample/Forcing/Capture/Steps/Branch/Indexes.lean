/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Steps.Branch.Record

/-!
# Definable tests for a table of region names

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureBranch

open TransitiveModel

open CaptureGuides

open CaptureIteration CapturePatterns CaptureVertices
open TreePoset (ctbl ctbl_mem mem_ctbl)
open RandomGuess (checks checks_mem mem_checks)

variable {V W : Set ZFSet.{u}} [TransitiveModel V] [TransitiveModel W]
variable {M : CTM.{u}} {P : ForcingPoset M.carrier} {G : Set ZFSet.{u}}
variable {Ω π α β γ η ξ k l a b n B C D E F X Y U R S T p q r x y z f m t L J c i j A : ZFSet.{u}}

/-- The large pool as a function of the prefix condition set. -/
theorem pool_def : Definable2 V fun B A ↦ B = pool V A := by
  refine CaptureTraces.definable_op₁ _ (fun _ h ↦ pool_mem h) ?_
  have hc := checks_mem (empty_mem V) (nodes_mem aleph1In_mem)
  have hd : Definable2 V fun b A ↦ b ⊆ ZFSet.prod (checks ∅ (nodes (aleph1In V))) A := by
    zfdef [def_product, product_mem]
  exact hd.of_iff fun _ h ↦ ((mem_powersetIn (prod_mem hc (h 1))).trans
    (and_iff_right (h 0))).symm

/-- The small labels as a function of the prefix condition set. -/
theorem labels_def : Definable2 V fun B A ↦ B = labels V A := by
  refine CaptureTraces.definable_op₁ _ (fun _ h ↦ labels_mem h) ?_
  have hc := checks_mem (empty_mem V) (nodes_mem aleph1In_mem)
  have hd : Definable2 V fun b A ↦ b ⊆ ZFSet.prod (checks ∅ (nodes (aleph1In V))) A ∧
      IsCountableIn V b := by
    unfold IsCountableIn HasInjectionIn IsInjection
    zfdef [def_product, product_mem]
  exact hd.of_iff fun _ h ↦ ((mem_ctbl (prod_mem hc (h 1))).trans
    (and_iff_right (h 0))).symm

/-- The small labels are internal. -/
theorem labels_internal : ∀ A ∈ V, labels V A ∈ V := fun _ h ↦ labels_mem h

/-- The large pool is internal. -/
theorem pool_internal : ∀ A ∈ V, pool V A ∈ V := fun _ h ↦ pool_mem h

/-- Definable terms may be substituted into the label interpretation test. -/
theorem uses_term {a b c d e f : (ℕ → ZFSet.{u}) → ZFSet.{u}}
    (ha : DefTerm V a) (hb : DefTerm V b) (hc : DefTerm V c) (hd : DefTerm V d)
    (he : DefTerm V e) (hf : DefTerm V f) :
    DefinablePred V fun ρ ↦ Uses V (a ρ) (b ρ) (c ρ) (d ρ) (e ρ) (f ρ) :=
  meansTest.forced_term ha hb (.const (empty_mem _)) hf hc (check_term hd) he

/-- A table of names, giving at every index at least one entry for
each possible label. -/
def Indexes (V : Set ZFSet.{u}) [TransitiveModel V] (A l U X : ZFSet.{u}) :=
  ZFSet.IsFunc (entries V true) (pool V A) X ∧
  (∀ η ∈ aleph1In V, ∀ ξ ∈ aleph1In V, GoodAt V A l U η (apply X (ZFSet.pair η ξ))) ∧
  ∀ η ∈ aleph1In V, ∀ c ∈ labels V A, ∃ ξ ∈ aleph1In V,
    Uses V A l U η c (apply X (ZFSet.pair η ξ))

/-- The recognition test for this table is definable. -/
theorem indexes_def : Def4 V (Indexes V) := by
  have he := entries_mem (V := V) true
  have ho := aleph1In_mem (M := V)
  unfold Indexes
  bookdef [pool_def, pool_internal, labels_def, labels_internal, good_def (V := V),
    def_app, app_mem]
  refine uses_term ?_ ?_ ?_ ?_ ?_ ?_ <;> zfdef [def_app, app_mem]

/-- A table over a prefix, with its record name. -/
structure Table (P : ForcingPoset M.carrier) (U X : ZFSet.{u}) : Prop where
  /-- The name for the record of projection maps and guides. -/
  tree : TreeName P U
  /-- The table belongs to the ground model. -/
  mem : X ∈ M.carrier
  /-- The table includes interpretations for all labels. -/
  indexes : Indexes M.carrier P.P P.le U X


end TopologyByExample.Forcing.CaptureBranch
