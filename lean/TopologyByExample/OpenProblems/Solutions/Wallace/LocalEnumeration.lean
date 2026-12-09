/-
Copyright (c) 2026 Juliane Trianon Fraga, Vinicius de Oliveira Rodrigues, Lucas Wiman.
All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Juliane Trianon Fraga, Vinicius de Oliveira Rodrigues, Lucas Wiman
-/
module

public import Mathlib.Data.Finsupp.Encodable
public import TopologyByExample.OpenProblems.Solutions.Wallace.ConcreteClosure

/-!
# Enumeration of a countable local free group

## Provenance

Adapted from the Lean companion of J. T. Fraga and V. de O. Rodrigues, *The Wallace problem and
countably compact torsion-free Abelian groups in ZFC* (arXiv:2608.17317, preprint), repository
https://github.com/vo-rodrigues/wallace-problem-zfc-paper,
commit `23756864de1f14e272dafb070b97fcdc7cbc75c5`,
file `lean/Wallace/LocalEnumeration.lean`, released under the Apache License 2.0.
Changes: ported from Lean 4.30 and Mathlib `v4.30.0` to this repository's pinned Lean and
Mathlib and to the module system; namespace `Wallace` moved to `TopologyByExample.Wallace`;
`letI` replaced by `have` for propositional instances in proofs; an import of
`Mathlib.Data.Finsupp.Encodable` added (upstream had it through `import Mathlib`); no statement
changed.

The upstream file was generated with assistance from OpenAI Codex (powered by the GPT-5.6 Sol
model) under the direction of J. T. Fraga and V. de O. Rodrigues. This port was made by Claude
(Anthropic's AI model) working under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.Wallace
namespace ConcreteClosure

noncomputable section

open TriangularPreprocess

variable (N : ℕ → ℕ) (hN : ∀ l, 0 < N l) (M : ℕ → ℕ)

/-- The free Abelian group on a countable coordinate closure is countable. -/
theorem localFreeGroup_countable (x : ContinuumFreeGroup) :
    Countable (closure N hN M x →₀ ℤ) := by
  have : Countable (closure N hN M x) := (closure_countable N hN M x).to_subtype
  infer_instance

/-- A fixed surjective enumeration of every local free group. -/
def groupEnumeration (x : ContinuumFreeGroup) :
    ℕ → (closure N hN M x →₀ ℤ) := by
  letI : Countable (closure N hN M x) := (closure_countable N hN M x).to_subtype
  exact Classical.choose (exists_surjective_nat (closure N hN M x →₀ ℤ))

theorem groupEnumeration_surjective (x : ContinuumFreeGroup) :
    Function.Surjective (groupEnumeration N hN M x) := by
  have : Countable (closure N hN M x) := (closure_countable N hN M x).to_subtype
  exact Classical.choose_spec (exists_surjective_nat (closure N hN M x →₀ ℤ))

end

end ConcreteClosure
end TopologyByExample.Wallace
