/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.TightModel.ReportOutput
import all TopologyByExample.Forcing.SouslinPair.Coherent
import all TopologyByExample.Forcing.CoherentTree.Branches

/-!
# Reading the rows on a branch

Use the same restriction operation for master coordinates,
projected entries and the final discrete set.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.LevelSelection

open TransitiveModel TreePromises TreePromises.IdealRead Requests

variable {V : Set ZFSet.{u}} [TransitiveModel V]

namespace Chart

variable (D : Chart V) {M : CTM.{u}} (E : Chart M.carrier)
  {A B X Y L U W T R I f g a b x y z i j k m n p q r s t α β δ θ K : ZFSet.{u}}
  {G : Set ZFSet.{u}}

open CoherentTree SouslinPair BranchLadder

variable {F H J C d e v w : ZFSet.{u}}

open PPointLimit ProperIteration ENS PartitionTight Parts

variable {P Z l c γ τ : ZFSet.{u}}

/-- Restricting to the domain of an initial segment recovers it. -/
theorem restrict_eq (ht : t ∈ D.T) (hw : w ∈ level D.T δ) (hwt : w ⊆ t) :
    restrict t δ = w := by
  obtain ⟨hw', rfl⟩ := ZFSet.mem_sep.mp hw
  have hf := TreePoset.tree_isFunction D.souslin ht
  apply ZFSet.ext
  intro x
  constructor
  · intro h
    obtain ⟨hx, a, ha, b, rfl⟩ := mem_restrict.mp h
    obtain ⟨c, hc⟩ := mem_dom.mp ha
    have he := (apply_eq_of_mem hf hx).symm.trans (apply_eq_of_mem hf (hwt hc))
    rwa [he]
  intro h
  obtain ⟨i, _, b, _, rfl⟩ := (bin_of_mem D.souslin hw').cases h
  exact pair_mem_restrict.mpr ⟨hwt h, mem_dom.mpr ⟨b, h⟩⟩

/-- A restriction to a shorter height is a node on that level. -/
theorem prefix_level (ht : t ∈ D.T) (ha : α ∈ aleph1In V) (hle : α ⊆ dom t) :
    restrict t α ∈ level D.T α := by
  obtain ⟨w, hw, he, hwt⟩ := TreePoset.exists_restrict D.souslin ht ha hle
  have hw' : w ∈ level D.T α := ZFSet.mem_sep.mpr ⟨hw, he⟩
  rwa [D.restrict_eq ht hw' hwt]

/-- Extend past the heights of finitely many tokens. -/
theorem past (A : Deck V) (hq : q ∈ A.lists) (ht : t ∈ D.T) :
    ∃ d ∈ D.T, t ⊆ d ∧ ∀ x ∈ q, A.ht x ⊆ dom d := by
  have h (s : Set ZFSet.{u}) (hf : s.Finite) (hs : ∀ x ∈ s, x ∈ q) :
      ∃ d ∈ D.T, t ⊆ d ∧ ∀ x ∈ s, A.ht x ⊆ dom d := by
    induction s, hf using Set.Finite.induction_on with
    | empty => exact ⟨t, ht, fun _ h ↦ h, fun _ h ↦ (Set.notMem_empty _ h).elim⟩
    | @insert x s _ _ ih =>
      obtain ⟨d, hd, htd, hh⟩ := ih fun _ h ↦ hs _ (Set.mem_insert_of_mem _ h)
      obtain ⟨e, he, hde, w, hw, hwe⟩ := D.longer hd
        (A.countable _ (A.entry hq (hs x (Set.mem_insert _ _))))
      refine ⟨e, he, fun _ h ↦ hde (htd h), fun i hi ↦ ?_⟩
      rcases Set.mem_insert_iff.mp hi with rfl | hi
      · have he : dom w = A.ht i := (ZFSet.mem_sep.mp hw).2
        exact he ▸ dom_sub hwe
      exact fun _ h ↦ dom_sub hde (hh i hi h)
  exact h _ (A.mem_lists.mp hq).2.1 fun _ h ↦ h

/-- The point name on a source at the indicated height of a label. -/
def value (l d : ZFSet.{u}) := apply (line l) (restrict d (left l))

/-- The geometric information on a deck used to impose the finite
neighbourhood test on a single row of a shorter level. -/
structure Display (A : Deck V) : Prop where
  /-- Heights are the first components. -/
  height : ∀ i ∈ A.X, A.ht i = left (A.label i)
  /-- Each label has a node in the tree. -/
  node : ∀ i ∈ A.X, point (A.label i) ∈ D.T
  /-- That node reaches the height of the token. -/
  long : ∀ i ∈ A.X, A.ht i ⊆ dom (point (A.label i))
  /-- Each label has an actual row on its own level. -/
  row : ∀ i ∈ A.X, line (A.label i) ∈ D.rows (A.ht i)
  /-- An old test asks whether the point can meet a basic open. -/
  test : ∀ a ∈ A.X, ∀ e ∈ A.X, A.ht e ⊆ A.ht a → ∃ k ∈ D.I,
    ∀ i ∈ A.X, A.ht i ⊆ A.ht e → (A.Pass a e i ↔
      ¬ D.Miss (point (A.label a)) (value (A.label i) (point (A.label a))) k)

end Chart

end TopologyByExample.Forcing.LevelSelection
