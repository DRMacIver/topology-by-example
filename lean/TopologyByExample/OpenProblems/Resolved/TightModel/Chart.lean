/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.TightModel.Respond

/-!
# Convergence tests for names of points

Use positive labels for membership in a basic open. The two
universal tests express convergence on a whole cone without a
uniform bound on rates of convergence across branches.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.LevelSelection

open TransitiveModel TreePromises TreePromises.IdealRead Requests

variable {V : Set ZFSet.{u}} [TransitiveModel V]

/-- Incidences for the evaluations of the point names. The members of
Y are ground codes, not necessarily distinct after evaluation. -/
structure Chart (V : Set ZFSet.{u}) [TransitiveModel V] where
  /-- A tree of conditions. -/
  T : ZFSet.{u}
  /-- Codes for points. -/
  Y : ZFSet.{u}
  /-- Indices of the basic neighbourhoods. -/
  I : ZFSet.{u}
  /-- Membership labels on the tree. -/
  R : ZFSet.{u}
  /-- The tree is internal. -/
  tree : T ∈ V
  /-- The set of codes is internal. -/
  names : Y ∈ V
  /-- The set of indices is internal. -/
  opens : I ∈ V
  /-- The table of membership labels is internal. -/
  incidences : R ∈ V
  /-- The tree is Souslin. -/
  souslin : IsBinarySouslinTreeIn V T
  /-- The labels persist above a node. -/
  up : ∀ t ∈ T, ∀ s ∈ T, t ⊆ s → ∀ i ∈ I, ∀ x ∈ Y,
    ZFSet.pair t (ZFSet.pair i x) ∈ R → ZFSet.pair s (ZFSet.pair i x) ∈ R

namespace Chart

variable (D : Chart V) {M : CTM.{u}} (E : Chart M.carrier)
  {A B X Y L U W T R I f g a b x y z i j k m n p q r s t α β δ θ K : ZFSet.{u}}
  {G : Set ZFSet.{u}}

/-- The partial order of nodes. -/
abbrev poset := b3SouslinTreePoset D.T D.tree D.souslin

/-- A label at s records membership of x in the open with index i. -/
def Hit (x s i : ZFSet.{u}) := ZFSet.pair s (ZFSet.pair i x) ∈ D.R

/-- The kth term of f has a positive label. -/
def AtIndex (f i s k : ZFSet.{u}) := ∃ y ∈ D.Y, ZFSet.pair k y ∈ f ∧ D.Hit y s i

/-- The evaluations of f are eventually in the open on the whole cone,
along the infinite set of indices B. -/
def Inside (f B s i : ZFSet.{u}) :=
  ∃ m ∈ ZFSet.omega, Answers D.T B (fun _ k ↦ m ∈ k) (D.AtIndex f i) s

/-- Convergence to x on every branch through s. -/
def Tends (f B x s : ZFSet.{u}) :=
  Answers D.T D.I (D.Hit x) (D.Inside f B) s

/-- A fixed name for a limit exists on the given cone. -/
def HasLimit (f s B : ZFSet.{u}) := ∃ x ∈ D.Y, D.Tends f B x s

/-- Eventual membership is definable. -/
theorem inside_def (hf : f ∈ V) : Definable3 V (D.Inside f) := by
  have ht := D.tree
  have hy := D.names
  have hr := D.incidences
  unfold Inside Answers AtIndex Hit
  zfdef

/-- Convergence is definable with free index set, limit and cone. -/
theorem tends_def (hf : f ∈ V) : Definable3 V (D.Tends f) := by
  have ht := D.tree
  have hi := D.opens
  have hr := D.incidences
  unfold Tends Answers Hit
  zfdef [D.inside_def hf]

/-- The test admitting a limit is definable. -/
theorem limit_def (hf : f ∈ V) : Definable2 V (D.HasLimit f) := by
  have hy := D.names
  unfold HasLimit
  zfdef [D.tends_def hf]

/-- Eventual membership persists above a node. -/
theorem inside_up (hst : s ⊆ t) (h : D.Inside f B s i) : D.Inside f B t i := by
  obtain ⟨n, hn, h⟩ := h
  exact ⟨n, hn, fun r hr htr ↦ h r hr fun _ h ↦ htr (hst h)⟩

/-- The neighbourhood test persists under thinning modulo finite. -/
theorem inside_thin (ha : Indices.Long A) (h : AlmostSub A B)
    (hi : D.Inside f B t i) : D.Inside f A t i := by
  obtain ⟨n, hn, hh⟩ := hi
  obtain ⟨m, hm, he⟩ := Indices.beyond ha h
  have hu := union_mem_of_isOrdinal isOrdinal_omega hn hm
  refine ⟨_, hu, fun r hr htr k hk huk ↦ ?_⟩
  have ho := isOrdinal_omega.mem (ha.1 hk)
  exact hh r hr htr k (he k hk ((isOrdinal_omega.mem hm).mem_of_subset_of_mem ho
    (fun _ h ↦ ZFSet.mem_union.mpr (.inr h)) huk))
    ((isOrdinal_omega.mem hn).mem_of_subset_of_mem ho (fun _ h ↦ ZFSet.mem_union.mpr (.inl h)) huk)

/-- Convergence persists under thinning modulo finite. -/
theorem tends_thin (ha : Indices.Long A) (h : AlmostSub A B)
    (ht : D.Tends f B x s) : D.Tends f A x s := by
  intro t ht' hst i hi hi'
  obtain ⟨r, hr, htr, hh⟩ := ht t ht' hst i hi hi'
  exact ⟨r, hr, htr, D.inside_thin ha h hh⟩

end Chart

end TopologyByExample.Forcing.LevelSelection
