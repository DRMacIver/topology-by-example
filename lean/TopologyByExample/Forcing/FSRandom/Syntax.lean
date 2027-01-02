/-
Copyright (c) 2026 Vinicius de Oliveira Rodrigues. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Vinicius de Oliveira Rodrigues
-/
module

public import TopologyByExample.Forcing.FSRandom.Names

/-!
# Definability of random tree forcing

The domain of a stage is a definable term in its index. Applying the definition of
`FSInA` to this term shows that forced membership of a node in a tree is definable
uniformly in the stage, the order, the name and the condition. The tree and inclusion
predicates then follow by composition. This also handles the name indexed by a
variable in an enumeration, since application is a definable term.

This file was written by Codex (OpenAI's AI model) under the direction of
Vinicius de Oliveira Rodrigues.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel

variable {M : Set ZFSet.{u}} [TransitiveModel M]
variable {P α l τ p f e ξ η s : (ℕ → ZFSet.{u}) → ZFSet.{u}}

/-- The level, the number of copies and the injection can all vary in the model. -/
theorem definable_fsRndIsLevelInj : Definable3 M fsRndIsLevelInj := by
  have hB : rndBinSeqs.{u} ∈ M := rndBinSeqs_mem
  unfold fsRndIsLevelInj IsInjection rndLevel
  zfdef

/-- A condition forces the target nodes of a level injection into the named tree
by forcing membership of each node separately. -/
theorem definable_fsRndInjInTree (hP : DefTerm M P) (hl : DefTerm M l)
    (hτ : DefTerm M τ) (hp : DefTerm M p) (hf : DefTerm M f) :
    DefinablePred M fun ρ ↦ fsRndInjInTree (P ρ) (l ρ) (τ ρ) (p ρ) (f ρ) := by
  have hB := DefTerm.const (rndBinSeqs_mem (M := M))
  unfold fsRndInjInTree
  exact .ball' hf (.bex' hB (.bex' (.const omega_mem) (.bex' hB (.and
    (.eq' (.var 3) (.pair (.var 2) (.pair (.var 1) (.var 0))))
    (definable_fsInA (hP.lift 4) (hl.lift 4) (hτ.lift 4) (hp.lift 4) (.var 0))))))

/-- Restrictions and immediate successors are definable terms, so the prefix
and extension tests are definable over the model. -/
theorem definable_fsRndPrunes (hP : DefTerm M P) (hl : DefTerm M l)
    (hτ : DefTerm M τ) (hp : DefTerm M p) :
    DefinablePred M fun ρ ↦ fsRndPrunes (P ρ) (l ρ) (τ ρ) (p ρ) := by
  unfold fsRndPrunes
  refine .ball' (.const rndBinSeqs_mem) (.imp
    (definable_fsInA hP.shift hl.shift hτ.shift hp.shift (.var 0)) (.and ?_ ?_))
  · exact .ball' (.const omega_mem) (.imp (.subset' (.var 0) (.dom (.var 1)))
      (.bex' (hP.lift 2) (.and (.mem' (.pair (.var 0) (hp.lift 3)) (hl.lift 3))
        (definable_fsInA (hP.lift 3) (hl.lift 3) (hτ.lift 3) (.var 0)
          (.restrict (.var 2) (.var 1))))))
  · exact .bex' hP.shift (.and (.mem' (.pair (.var 0) (hp.lift 2)) (hl.lift 2))
      (.bex' (.zfNat 2) (definable_fsInA (hP.lift 3) (hl.lift 3) (hτ.lift 3) (.var 1)
        (.insert (.pair (.dom (.var 2)) (.var 0)) (.var 2)))))

/-- The clauses say that the tree contains the root, is pruned and has positive measure. -/
theorem definable_fsRndTreeGood (hα : DefTerm M α) (hl : DefTerm M l)
    (hτ : DefTerm M τ) (hp : DefTerm M p) :
    DefinablePred M fun ρ ↦ fsRndTreeGood M (α ρ) (l ρ) (τ ρ) (p ρ) := by
  have hP := defTerm_fsDomain hα
  have hω := DefTerm.const (omega_mem (M := M))
  unfold fsRndTreeGood
  refine .and (definable_fsInA hP hl hτ hp (.const (empty_mem M))) (.and ?_ ?_)
  · exact .ball' hP (.imp (.mem' (.pair (.var 0) hp.shift) hl.shift)
      (definable_fsRndPrunes hP.shift hl.shift hτ.shift (.var 0)))
  · refine .ball' hP (.imp (.mem' (.pair (.var 0) hp.shift) hl.shift)
      (.bex' hP.shift (.and (.mem' (.pair (.var 0) (.var 1)) (hl.lift 2))
        (.bex' hω (.ball' hω (.ball' (hP.lift 4) (.imp
          (.mem' (.pair (.var 0) (.var 3)) (hl.lift 5))
          (.bex' (hP.lift 5) (.and (.mem' (.pair (.var 0) (.var 1)) (hl.lift 6))
            (.bex' (.const fsRndFinInjSet_mem) (.and ?_ ?_)))))))))))
    · exact definable_fsRndIsLevelInj.app (.var 4) (.var 3) (.var 0)
    · exact definable_fsRndInjInTree (hP.lift 7) (hl.lift 7) (hτ.lift 7) (.var 1) (.var 0)

/-- Definability of forced membership in the effective tree, including the case
where an invalid name is replaced by the full tree. -/
theorem definable_fsRndEffMem (hα : DefTerm M α) (hl : DefTerm M l) (he : DefTerm M e)
    (hp : DefTerm M p) (hξ : DefTerm M ξ) (hs : DefTerm M s) :
    DefinablePred M fun ρ ↦ fsRndEffMem M (α ρ) (l ρ) (e ρ) (p ρ) (ξ ρ) (s ρ) := by
  have hP := defTerm_fsDomain hα
  have hτ := DefTerm.apply he hξ
  unfold fsRndEffMem
  refine .ball' hP (.imp (.mem' (.pair (.var 0) hp.shift) hl.shift)
    (.bex' hP.shift (.and (.mem' (.pair (.var 0) (.var 1)) (hl.lift 2))
      (.or (.eq' (hξ.lift 2) (.const (empty_mem M))) (.or ?_ (.and ?_ ?_))))))
  · exact .ball' (hP.lift 2) (.imp (.mem' (.pair (.var 0) (.var 1)) (hl.lift 3))
      (.not (definable_fsRndTreeGood (hα.lift 3) (hl.lift 3) (hτ.lift 3) (.var 0))))
  · exact definable_fsRndTreeGood (hα.lift 2) (hl.lift 2) (hτ.lift 2) (.var 0)
  · exact definable_fsInA (hP.lift 2) (hl.lift 2) (hτ.lift 2) (.var 0) (hs.lift 2)

/-- Inclusion of effective trees is tested on all nodes at all stronger conditions. -/
theorem definable_fsRndEffSub (hα : DefTerm M α) (hl : DefTerm M l) (he : DefTerm M e)
    (hp : DefTerm M p) (hξ : DefTerm M ξ) (hη : DefTerm M η) :
    DefinablePred M fun ρ ↦ fsRndEffSub M (α ρ) (l ρ) (e ρ) (p ρ) (ξ ρ) (η ρ) := by
  unfold fsRndEffSub
  refine .ball' (.const rndBinSeqs_mem) (.ball' (defTerm_fsDomain hα.shift)
    (.imp (.mem' (.pair (.var 0) (hp.lift 2)) (hl.lift 2)) (.imp ?_ ?_)))
  · exact definable_fsRndEffMem (hα.lift 2) (hl.lift 2) (he.lift 2) (.var 0) (hξ.lift 2) (.var 1)
  · exact definable_fsRndEffMem (hα.lift 2) (hl.lift 2) (he.lift 2) (.var 0) (hη.lift 2) (.var 1)

end TopologyByExample.Forcing
