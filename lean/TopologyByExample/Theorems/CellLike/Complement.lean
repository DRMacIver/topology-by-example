/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CellLike.Blocks

/-!
# Adapted bases in products of classifying spaces

A basis of a graded subspace and a basis of a complement give
a system of simple generators. Either family separately therefore
has independent square-free products.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open CategoryTheory CategoryTheory.ConcreteCategory Simplicial Function

namespace TopologyByExample.CellLike

open MonoidalCategory CartesianMonoidalCategory

namespace Generators.Block

variable {P : Generators} {X : SSet.{0}} {I : Type*} {n : ℕ}
  (U V : P.Block)

/-- A graded complement. -/
def other : P.Block :=
  ⟨fun p ↦ (U.part p).exists_isCompl.choose⟩

theorem isCompl (p : ℕ) : IsCompl (U.part p) (U.other.part p) :=
  (U.part p).exists_isCompl.choose_spec

/-- The chosen basis in the classifying product. -/
abbrev classes := U.family P.universal

theorem classes_independent (n : ℕ) : U.classes.Independent n :=
  U.independent _ (P.universal_injective _)

theorem classes_finite : U.classes.LocallyFinite := U.family_finite _

theorem codes_basis (hp : P.Starts 1) {W : Family P.space I}
    (h : ∀ n, W.span n = U.classes.span n) (hw : ∀ n, W.Independent n)
    (hc : ∀ n, IsCompl (V.part n) (U.part n)) :
    (V.classes.simple.times W.simple).Basis := by
  apply Family.simple_of_joint
  apply free_basis hp
  · intro p
    rw [Family.span_joint, h, classes, U.span, V.span, ← Submodule.map_sup,
      (hc p).sup_eq_top, Submodule.map_top]
  · intro p
    apply Family.joint_independent _ _ (V.classes_independent _) (hw p)
    rw [h, classes, U.span, V.span]
    exact Submodule.disjoint_map (P.universal_injective _) (hc p).disjoint

theorem adapted_basis (hp : P.Starts 1) :
    (U.other.classes.simple.times U.classes.simple).Basis :=
  U.codes_basis U.other hp (fun _ ↦ rfl) U.classes_independent
    (fun p ↦ (U.isCompl p).symm)

theorem simple_independent (hp : P.Starts 1) {W : Family P.space I}
    (h : ∀ n, W.span n = U.classes.span n) (hw : ∀ n, W.Independent n) (n : ℕ) :
    W.simple.Independent n := by
  let e : Finset I ↪ Finset U.other.Index × Finset I :=
    ⟨fun s ↦ (∅, s), fun _ _ he ↦ congrArg Prod.snd he⟩
  have hb := U.codes_basis U.other hp h hw (fun p ↦ (U.isCompl p).symm)
  refine Family.map_independent e ?_ ?_ (hb.independent n)
  · intro i
    change U.other.classes.simple.deg ∅ + W.simple.deg i = W.simple.deg i
    rw [Family.simple_deg_empty, zero_add]
  · intro i
    change U.other.classes.simple.val ∅ * W.simple.val i = W.simple.val i
    rw [Family.simple_val_empty, one_mul]

end Generators.Block

end TopologyByExample.CellLike
