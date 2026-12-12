/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.Presentation.Graph
public import TopologyByExample.OpenProblems.Solutions.Presentation.Cells
public import TopologyByExample.OpenProblems.Solutions.Presentation.ConeHomology

/-!
# An acyclic two-relator complex

Write a and b for the two petals and put c = b⁻¹a. We impose a² = b³ = c⁵.
The two relators have exponent vectors (2, −3) and (−3, 5), of determinant
one. Hence the map from the bouquet of relations to the bouquet of generators
is an integral homology equivalence and its mapping cone is acyclic.

This file was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

@[expose] public noncomputable section

open Set Filter Topology
open scoped unitInterval

namespace TopologyByExample.Presentation



namespace Five

/-- Read the two words in the bouquet. -/
def word : Bool → Path o o
  | false =>
    let a := petalLoop false
    let b := petalLoop true
    (a.trans a).trans ((b.trans b).trans b).symm
  | true =>
    let a := petalLoop false
    let c := (petalLoop true).symm.trans a
    (a.trans a).trans ((((c.trans c).trans c).trans c).trans c).symm

/-- The attaching map with the two prescribed relators. -/
def attaching : C(Bouquet Bool, Bouquet Bool) := relatorMap word

/-- The compact presentation complex. -/
abbrev Space := MapCone attaching

private theorem ab_trans (a b : Path o o) :
    loopAb (a.trans b) = loopAb b * loopAb a := by
  unfold loopAb
  rw [Path.Homotopic.Quotient.mk_trans, ← map_mul]
  rfl

private theorem ab_inv (a : Path o o) : loopAb a.symm = (loopAb a)⁻¹ := by
  unfold loopAb
  rw [Path.Homotopic.Quotient.mk_symm, ← map_inv]
  rfl

/-- The attaching map induces an isomorphism in every positive degree. -/
theorem attaching_bijective (n : ℕ) (hn : 1 ≤ n) :
    Function.Bijective (singularHomologyMap ℤ attaching n) := by
  refine relatorMap_bijective_pair word ?_ ?_ n hn
  · simp only [word, ab_trans, ab_inv]
    apply Additive.ofMul.injective
    simp
    abel
  · simp only [word, ab_trans, ab_inv]
    apply Additive.ofMul.injective
    simp
    abel

/-- This presentation complex is acyclic over the integers. -/
theorem acyclic : AcyclicSpace Space := MapCone.acyclic attaching attaching_bijective

/-- Compactness of the presentation complex. -/
theorem compact : CompactSpace Space := mapCone_compactSpace attaching

/-- The presentation gives a CW structure. -/
theorem cw : CWComplexSpace Space := mapCone_cwComplexSpace attaching (relatorMap_center word)

/-- Read the two relators simultaneously starting at all five vertices. -/
def lifted : Bool → Walk tip
  | false => (generator false).first (generator true)
  | true => (generator false).second (generator true)

/-- Each lifted relation projects to the corresponding word and exhausts the five labels. -/
theorem lifts (j : Bool) : Lifts (lifted j) (word j) := by
  have a := lifts_generator false
  have b := lifts_generator true
  have c := b.rev.seq a
  cases j
  · exact (a.seq a).seq ((b.seq b).seq b).rev
  · exact (a.seq a).seq ((((c.seq c).seq c).seq c).seq c).rev

/-- Both relators act trivially on the five labels. -/
theorem closes (j : Bool) (i : Fin 5) : (lifted j).perm i = i := by
  cases j <;> fin_cases i <;> rfl

/-- The third word moves the initial label. -/
theorem moves : ((generator true).rev.seq (generator false)).perm 0 ≠ 0 := by
  change (1 : Fin 5) ≠ 0
  decide

end Five

end TopologyByExample.Presentation
