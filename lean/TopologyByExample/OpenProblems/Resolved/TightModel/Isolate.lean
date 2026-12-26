/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.TightModel.InitialOpen

/-!
# Isolation at successor positions

The labels which have an immediate predecessor in the
selection are unbounded. At any such label intersect the
two neighbourhoods supplied by the prefix and tail arguments.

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

/-- A successor position in the set of labels. -/
def Follows (L y : ZFSet.{u}) := ∃ e ∈ L, left e ∈ left y ∧
  ∀ x ∈ L, left x ∈ left y → left x ⊆ left e

/-- Definability of the successor positions. -/
theorem next_def (hl : L ∈ V) : Definable1 V (Follows L) := by
  unfold Follows
  zfdef [Kit.fst_def (V := V)]
  all_goals exact fun _ ha ↦ (closed ha).1

namespace Through

variable {E} {P₁ : E.Selection} {H₀ : Set ZFSet.{u}} (U₀ : E.Through P₁ G H₀)
include U₀

/-- Every selected label has a successor. -/
theorem successor (he : e ∈ P₁.chosen G) :
    ∃ y ∈ P₁.chosen G, left e ∈ left y ∧ Follows (P₁.chosen G) y := by
  obtain ⟨y, hy, hey, -⟩ := U₀.cofinal _ (P₁.small he)
  generalize h : left y = δ at *
  induction δ using ZFSet.inductionOn generalizing y with
  | h δ ih =>
    subst δ
    by_cases h : ∃ x ∈ P₁.chosen G, left x ∈ left y ∧ left e ∈ left x
    · obtain ⟨x, hx, hxy, hex⟩ := h
      exact ih _ hxy x hx rfl hex
    refine ⟨y, hy, hey, e, he, hey, fun x hx hxy ↦ ?_⟩
    have ho := isOrdinal_aleph1In.mem (P₁.small he)
    rcases (isOrdinal_aleph1In.mem (P₁.small hx)).mem_trichotomous ho with hl | h' | hg
    · exact ho.isTransitive _ hl
    · rw [h']
    exact (h ⟨x, hx, hxy, hg⟩).elim

/-- Successor positions are unbounded. -/
theorem unbounded (hα : α ∈ aleph1In M.carrier) :
    ∃ y ∈ P₁.chosen G, α ∈ left y ∧ Follows (P₁.chosen G) y := by
  obtain ⟨e, he, h, _⟩ := U₀.cofinal _ hα
  obtain ⟨y, hy, hey, hn⟩ := U₀.successor he
  exact ⟨y, hy, (isOrdinal_aleph1In.mem (P₁.small hy)).isTransitive _ hey h, hn⟩

/-- A basic neighbourhood of a successor value contains no other
selected value. -/
theorem isolate (hy : y ∈ P₁.chosen G) (hn : Follows (P₁.chosen G) y) :
    ∃ k ∈ E.I, E.Member H₀ (E.seen H₀ y) k ∧
      ∀ x ∈ P₁.chosen G, E.Member H₀ (E.seen H₀ x) k → x = y := by
  have hg := U₀.lists
  have hh := U₀.tree
  obtain ⟨e, he, hey, hp⟩ := hn
  obtain ⟨j, hj, hjy, hj'⟩ := U₀.omit_prefix he hy hey
  obtain ⟨a, ha, hya, haH⟩ := U₀.cofinal _ (P₁.small hy)
  obtain ⟨hi, _⟩ := P₁.choices.indices (P₁.typed ha) (P₁.typed hy)
  have hiy : E.Member H₀ (E.seen H₀ y) (P₁.choices.focus a y) :=
    ⟨_, haH, (P₁.at_pair hg hh ha hy hya haH).2.2.1⟩
  obtain ⟨k, hk, hky, hk'⟩ := U₀.refines _ (E.seen_mem hh (P₁.typed hy)) _ hi _ hj hiy hjy
  refine ⟨k, hk, hky, fun x hx hxk ↦ ?_⟩
  have hv := E.seen_mem hh (P₁.typed hx)
  obtain ⟨hxi, hxj⟩ := hk' _ hv hxk
  rcases (isOrdinal_aleph1In.mem (P₁.small hx)).mem_trichotomous
      (isOrdinal_aleph1In.mem (P₁.small hy)) with h | h | h
  · exact (hj' x hx (hp x hx h) hxj).elim
  · exact P₁.unique hg hx hy h
  obtain ⟨_, _, hm, hs⟩ := P₁.later hg hh ha hy hya haH hx h
  exact (hs _ hv hxi hm).elim

end Through

end Chart

end TopologyByExample.Forcing.LevelSelection
