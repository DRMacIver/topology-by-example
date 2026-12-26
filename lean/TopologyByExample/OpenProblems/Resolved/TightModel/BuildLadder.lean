/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.TightModel.ClubChoice

/-!
# The ladder of bounds of an ideal name

The internal table reads the preliminary choices at the last club
predecessor. All bounds are accepted by their own nodes, and every
member of the ideal on a generic branch is eventually covered.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.TreePromises

open TransitiveModel CohenSymmetry StationaryIdeal

namespace IdealRead

variable {V : Set ZFSet.{u}} [TransitiveModel V]
  {A B L U X Y S J R T D f g t s r i j k b a p Ω δ α β γ : ZFSet.{u}}

open TreeTrace

namespace Schedule

variable {D : Data V} {C : ZFSet.{u}} (h : Schedule D f g C)

/-- Record membership in the choice at the last club predecessor. -/
def table (D : Data V) (g C : ZFSet.{u}) :=
  ZFSet.pairSep (fun t i ↦ ∃ s ∈ D.T, Last C t s ∧
    ∃ A ∈ pool V, ZFSet.pair s A ∈ g ∧ i ∈ A) D.T (aleph1In V)

include h

/-- The table belongs to the model. -/
theorem mem_table : table D g C ∈ V := by
  have ht := D.tree
  have hc := h.cuts
  have hg := h.mem
  have hp : pool V ∈ V := pool_mem
  exact pairSep_mem (by unfold Last; zfdef) ht aleph1In_mem

/-- Read the table at any given last club predecessor. -/
theorem read (ht : t ∈ D.T) (hs : s ∈ D.T) (hl : Last C t s) (hi : i ∈ aleph1In V) :
    ZFSet.pair t i ∈ table D g C ↔ i ∈ apply g s := by
  constructor
  · intro hx
    obtain ⟨-, -, r, -, hr, A, -, ha, hi⟩ := TreePoset.pair_mem_sep.mp hx
    have he : r = s := ZFSet.ext fun _ ↦ ⟨fun h ↦ last_mono ht (fun _ h ↦ h) hr hl h,
      fun h ↦ last_mono ht (fun _ h ↦ h) hl hr h⟩
    rw [← he, apply_eq_of_mem (isFunction_of_isFunc h.func) ha]
    exact hi
  exact fun hx ↦ TreePoset.pair_mem_sep.mpr ⟨ht, hi, s, hs, hl, _, apply_mem_codomain h.func hs,
    graph h.func hs, hx⟩

/-- The data required by the promise forcing. -/
def ladder : BranchLadder V where
  T := D.T
  X := D.X
  A := table D g C
  tree := D.tree
  points := D.points
  graph := h.mem_table
  souslin := D.souslin
  merging := D.merging
  sub := D.sub
  below := by
    intro t ht i hi hx
    obtain ⟨s, hs, hl⟩ := h.last ht
    exact BranchLadder.dom_sub hl.1 ((h.good _ _ (graph h.func hs)).1
      ((h.read ht hs hl hi).mp hx))
  inc := by
    intro t ht r hr htr
    obtain ⟨s, hs, ht'⟩ := h.last ht
    obtain ⟨b, hb, hr'⟩ := h.last hr
    apply (h.grow hs hb hr'.2.1 (last_mono hr htr ht' hr')).subset
    rintro i ⟨hi, hx, hn⟩
    exact ⟨(h.read ht hs ht' hi).mp hx, fun h' ↦ hn ((h.read hr hb hr' hi).mpr h')⟩

/-- Exact interpretation of the resulting bounds. -/
theorem bound_eq (ht : t ∈ D.T) (hs : s ∈ D.T) (hl : Last C t s) :
    h.ladder.bound t = apply g s := by
  ext i
  rw [BranchLadder.bound, ZFSet.mem_sep]
  refine ⟨fun hx ↦ (h.read ht hs hl hx.1).mp hx.2, fun hi ↦ ?_⟩
  have hi' := ((mem_cntSubsetsIn aleph1In_mem).mp (apply_mem_codomain h.func hs)).2.1 hi
  exact ⟨hi', (h.read ht hs hl hi').mpr hi⟩

/-- The bound at any node is accepted on its cone. -/
theorem accepted (ht : t ∈ D.T) :
    h.ladder.bound t ∈ pool V ∧ D.Accept t (h.ladder.bound t) := by
  obtain ⟨s, hs, hl⟩ := h.last ht
  rw [h.bound_eq ht hs hl]
  exact ⟨apply_mem_codomain h.func hs, D.accept_mono hl.1 (h.good _ _ (graph h.func hs)).2.1⟩

/-- At a club level every accepted early set is covered up to finitely many points. -/
theorem covers (ht : t ∈ D.T) (hc : dom t ∈ C) (ha : A ∈ pool V) (he : D.Early f t A) :
    AlmostSub A (h.ladder.bound t) := by
  rw [h.bound_eq ht ht ⟨fun _ h ↦ h, hc, fun _ _ h ↦ h⟩]
  exact (h.good _ _ (graph h.func ht)).2.2 _ ha he

end Schedule

end IdealRead

end TopologyByExample.Forcing.TreePromises
