/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.TightModel.Gate

/-!
# The actual upper rows as input to finite reflection

The high entries are indexed by the tokens themselves. The
projected row depends only on the height within a condition.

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

variable {A₀ : Deck V} {S : D.Filters} {u₀ : ZFSet.{u}}

/-- Entries above a cut. -/
def upper (A₀ : Deck V) (q α : ZFSet.{u}) := {i | i ∈ q ∧ ¬ A₀.ht i ⊆ α}

/-- Row projected along the original source. -/
def along (A₀ : Deck V) (α d i : ZFSet.{u}) :=
  D.view (level D.T α) (restrict d (A₀.ht i)) (line (A₀.label i))

/-- The common source for all the upper entries. -/
structure Run (A₀ : Deck V) (q e α w d : ZFSet.{u}) : Prop extends D.Cut A₀ q e α w where
  /-- The tree is closed under prefix substitution. -/
  merging : Merging D.T
  /-- The labels have the required interpretation. -/
  display : D.Display A₀
  /-- The source extends the node on the level of the model. -/
  source : d ∈ D.T
  /-- Inclusion of the initial segment. -/
  path : w ⊆ d
  /-- It reaches all the heights in the list. -/
  long : ∀ i ∈ q, A₀.ht i ⊆ dom d

namespace Run

variable {D} (U₀ : D.Run A₀ q e α w d)
include U₀

/-- The common cut is a countable ordinal. -/
theorem small : α ∈ aleph1In V :=
  isOrdinal_aleph1In.isTransitive _ (A₀.countable _ (A₀.entry U₀.list U₀.centre)) U₀.low

/-- The upper entries are at least as high as the centre. -/
theorem high (hi : i ∈ upper A₀ q α) : A₀.ht e ⊆ A₀.ht i :=
  (U₀.gap i hi.1).resolve_left hi.2

/-- The height of a high entry strictly exceeds the cut. -/
theorem above (hi : i ∈ upper A₀ q α) : α ∈ A₀.ht i := U₀.high hi U₀.low

/-- A high entry is a token. -/
theorem entry (hi : i ∈ upper A₀ q α) : i ∈ A₀.X := A₀.entry U₀.list hi.1

/-- The original source reaches every required coordinate. -/
theorem at_level (hi : i ∈ q) : restrict d (A₀.ht i) ∈ level D.T (A₀.ht i) :=
  D.prefix_level U₀.source (A₀.countable _ (A₀.entry U₀.list hi)) (U₀.long i hi)

/-- The projected value is in the row space at the cut. -/
theorem row (hi : i ∈ upper A₀ q α) : D.along A₀ α d i ∈ D.rows α :=
  D.view_row U₀.merging U₀.small ((A₀.ordinal (U₀.entry hi)).isTransitive _ (U₀.above hi))
    (U₀.at_level hi.1) (U₀.display.row i (U₀.entry hi))

/-- Equal heights give the same projection. -/
theorem same (hi : i ∈ upper A₀ q α) (hj : j ∈ upper A₀ q α) (he : A₀.ht i = A₀.ht j) :
    D.along A₀ α d i = D.along A₀ α d j := by
  have hl : A₀.label i = A₀.label j :=
    A₀.agree _ (U₀.entry hi) _ (U₀.entry hj) (A₀.fits U₀.list hi.1 _ hj.1) he
  unfold along
  rw [he, hl]

/-- Translate the whole source and its initial segments in parallel. -/
theorem translate (hc : c ∈ level D.T α)
    (hv : v ∈ level D.T β) (h : α ∈ β) (hvd : v ⊆ d) :
    replacePrefix c d ∈ D.T ∧ replacePrefix c v ⊆ replacePrefix c d := by
  obtain ⟨hc, hce⟩ := ZFSet.mem_sep.mp hc
  have ho := isOrdinal_aleph1In.mem (D.ht_level hv)
  obtain ⟨hv, hve⟩ := ZFSet.mem_sep.mp hv
  have hl : dom c ⊆ dom v := by rw [hce, hve]; exact ho.isTransitive _ h
  exact ⟨(D.bare U₀.merging).shifted hc U₀.source (fun _ h ↦ dom_sub hvd (hl h)),
    (D.bare U₀.merging).shift_mono hv U₀.source hvd hc hl⟩

end Run

end Chart

end TopologyByExample.Forcing.LevelSelection
