/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.TightModel.LevelTests

/-!
# Classifying cones for a relation on tuples

An obstruction is a finite family excluding the closure of
the relation throughout a cone. At one level every node either
has an obstruction or admits none at any extension.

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

variable {F H J C d e v w : ZFSet.{u}}

/-- Membership in the sequential closure of a fibre. -/
def Reached (W A t x : ZFSet.{u}) :=
  x ∈ D.hull W (D.tuples W) (D.fibre W A t)

/-- Definability of membership in this closure. -/
theorem reached_def (hw : W ∈ V) : Definable3 V (D.Reached W) := by
  have hy : D.tuples W ∈ V := funsIn_mem hw D.names
  have hp := powersetIn_mem hy
  unfold Reached hull Spans fibre
  simp only [ZFSet.mem_sep]
  zfdef [D.closed_def hw]

/-- A finite obstruction at t. -/
def Blocks (W A t J : ZFSet.{u}) :=
  ∀ s ∈ D.T, t ⊆ s → ∀ x ∈ D.tuples W, Passes J s x → ¬ D.Reached W A s x

/-- The node has a finite obstruction. -/
def Negative (W H A t : ZFSet.{u}) :=
  ∃ J ∈ b3FinSubsetsIn V H, D.Blocks W A t J

/-- The node and its successors all lack obstructions. -/
def Positive (W H A t : ZFSet.{u}) :=
  ∀ s ∈ D.T, t ⊆ s → ¬ D.Negative W H A s

/-- Persistence of obstructions. -/
theorem negative_up (ht : D.Negative W H A t) (hts : t ⊆ s) : D.Negative W H A s := by
  obtain ⟨J, hj, h⟩ := ht
  exact ⟨J, hj, fun d hd hsd ↦ h d hd fun _ h ↦ hsd (hts h)⟩

/-- Persistence of positivity. -/
theorem positive_up (ht : D.Positive W H A t) (hts : t ⊆ s) : D.Positive W H A s :=
  fun d hd hsd ↦ ht d hd fun _ h ↦ hsd (hts h)

/-- Positivity is definable uniformly in the relation. -/
theorem positive_def (hw : W ∈ V) (hh : H ∈ V) : Definable2 V (D.Positive W H) := by
  have ht := D.tree
  have hy : D.tuples W ∈ V := funsIn_mem hw D.names
  have hf := b3FinSubsetsIn_mem hh
  unfold Positive Negative Blocks Passes
  zfdef [D.reached_def hw]

/-- A countable level and one obstruction on each negative cone of that level. -/
theorem classify (hw : W ∈ V) (hh : H ∈ V) (ha : A ∈ V) :
    ∃ δ ∈ aleph1In V, ∃ f ∈ V, ZFSet.IsFunc (level D.T δ) (b3FinSubsetsIn V H) f ∧
      ∀ t ∈ level D.T δ, D.Positive W H A t ∨ D.Blocks W A t (apply f t) := by
  have ht := D.tree
  have hy : D.tuples W ∈ V := funsIn_mem hw D.names
  have hf := b3FinSubsetsIn_mem hh
  have hd : Definable1 V (fun t ↦ D.Positive W H A t ∨ D.Negative W H A t) := by
    unfold Negative Blocks Passes
    zfdef [D.reached_def hw, D.positive_def hw hh]
  obtain ⟨δ, hδ, h⟩ := D.souslin.exists_level ht hd (by
    intro t _ s _ hts h
    exact h.imp (fun hp ↦ D.positive_up hp hts) (fun hn ↦ D.negative_up hn hts)) (by
    intro t ht
    by_cases hp : D.Positive W H A t
    · exact ⟨t, ht, fun _ h ↦ h, .inl hp⟩
    unfold Positive at hp
    push Not at hp
    obtain ⟨s, hs, hts, hn⟩ := hp
    exact ⟨s, hs, hts, .inr hn⟩)
  have he : Definable2 V (fun t J ↦ D.Positive W H A t ∨ D.Blocks W A t J) := by
    unfold Blocks Passes
    zfdef [D.reached_def hw, D.positive_def hw hh]
  obtain ⟨f, hm, hF, hsel⟩ := Singular.select_rel (level_mem ht hδ) hf he (by
    intro t ht
    obtain ⟨ht, het⟩ := ZFSet.mem_sep.mp ht
    rcases h _ ht (by rw [het]) with hp | ⟨J, hj, hn⟩
    · exact ⟨∅, (mem_finSubsetsIn_iff hh).mpr ⟨ZFSet.empty_subset _,
        (Set.finite_empty.subset fun _ h ↦ (ZFSet.notMem_empty _ h).elim)⟩, .inl hp⟩
    exact ⟨J, hj, .inr hn⟩)
  exact ⟨δ, hδ, f, hm, hF, fun _ ht ↦ hsel _ _ (CohenSymmetry.graph hF ht)⟩

end Chart

end TopologyByExample.Forcing.LevelSelection
