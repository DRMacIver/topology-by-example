/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Cardinals.SparseTwin002
import TopologyByExample.Crosswalk.AssertDecl
public import TopologyByExample.Spaces.NovakSpace

/-!
# Varying the choices in Novák's construction

Keep the enumeration fixed and allow every legal selection of accumulation
points. The extent of the square and that of the countable power are
considered together for the same selection.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Cardinal Set

namespace TopologyByExample.Cardinals.Standard

open NovakSpace NovakAccumulation

/-- The allowed point choices, expressed in terms of the full sequence. -/
def NovakSelection (f : NovakRecursion.Index κ → Ultrafilter ℕ) : Prop :=
  Function.Injective f ∧ (∀ a, f a ∈ eligible (enumeration a)) ∧
    Disjoint (range f) (NovakInvolution.extension '' range f)

/-- The extent pair realised by a common legal selection in Novák's construction. -/
def AdmitsNovakExtents (square power : Cardinal.{0}) : Prop :=
  ∃ f, NovakSelection f ∧
    let X := ↥(principals ∪ range f)
    extent (X × X) = square ∧ extent (ℕ → X) = power

/-- The point choices used for Novák's space are legal. -/
theorem novakSelection_chosen : NovakSelection chosen :=
  ⟨NovakRecursion.points_injective κ aleph0_lt_kappa.le NovakInvolution.extension
    (fun a ↦ eligible (enumeration a)) (fun a ↦ (cardinal_eligible (enumeration a)).ge),
    chosen_mem, selected_disjoint_image⟩

/-- In particular the invariants of the specified example constitute one admissible pair. -/
theorem admits_novakExtents :
    AdmitsNovakExtents (extent (Carrier × Carrier)) (extent (ℕ → Carrier)) :=
  ⟨chosen, novakSelection_chosen, rfl, rfl⟩

assert_standard_axioms admits_novakExtents

end TopologyByExample.Cardinals.Standard
