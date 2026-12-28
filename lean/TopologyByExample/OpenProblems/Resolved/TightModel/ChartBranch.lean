/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.TightModel.Chart

/-!
# Reading sequential convergence along a branch

Eventual membership and convergence can be tested in the ground
model and recovered on a generic branch. This is the truth lemma
for the two nested universal requirements.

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

/-- Membership in an open on the specified branch. -/
def Member (G : Set ZFSet.{u}) (x i : ZFSet.{u}) :=
  ∃ s ∈ G, D.Hit x s i

/-- The points evaluated on G are eventually in this basic set along B. -/
def Tail (G : Set ZFSet.{u}) (f B i : ZFSet.{u}) :=
  ∃ m ∈ ZFSet.omega, ∀ k ∈ B, m ∈ k → ∃ y ∈ D.Y, ZFSet.pair k y ∈ f ∧ D.Member G y i

/-- Ordinary convergence of the evaluations, tested on the indexed opens. -/
def Along (G : Set ZFSet.{u}) (f B x : ZFSet.{u}) :=
  ∀ i ∈ D.I, D.Member G x i → D.Tail G f B i

/-- Labelling the kth term is definable. -/
theorem atIndex_def (hf : f ∈ V) (hi : i ∈ D.I) : Definable2 V (D.AtIndex f i) := by
  have hy := D.names
  have hv := trans D.opens hi
  have hr := D.incidences
  unfold AtIndex Hit
  zfdef

/-- Positive labels on the kth term persist. -/
theorem atIndex_up (hi : i ∈ D.I) (hs : s ∈ D.T) (ht : t ∈ D.T)
    (hst : s ⊆ t) (h : D.AtIndex f i s k) : D.AtIndex f i t k := by
  obtain ⟨y, hy, he, hh⟩ := h
  exact ⟨y, hy, he, D.up s hs t ht hst _ hi _ hy hh⟩

variable (hg : IsGeneric E.poset G)
include hg

/-- A ground eventual membership test and eventual membership after
evaluation give the same answer on G. -/
theorem tail_iff (hf : f ∈ M.carrier) (hb : B ∈ M.carrier) (hi : i ∈ E.I) :
    E.Tail G f B i ↔ ∃ s ∈ G, E.Inside f B s i := by
  constructor
  · rintro ⟨m, hm, hh⟩
    have hv : m ∈ M.carrier := trans omega_mem hm
    have hs : Solved B (fun _ k ↦ m ∈ k) (E.AtIndex f i) G := by
      intro t _ k hk hmk
      obtain ⟨y, hy, he, s, hs, hh⟩ := hh k hk hmk
      exact ⟨s, hs, y, hy, he, hh⟩
    obtain ⟨s, hs, ha⟩ := responds E.tree E.souslin hg hb (by zfdef) (E.atIndex_def hf hi)
      (fun _ ht _ hs hts _ _ ↦ E.atIndex_up hi ht hs hts) hs
    exact ⟨s, hs, m, hm, ha⟩
  rintro ⟨s, hs, m, hm, hh⟩
  refine ⟨m, hm, fun k hk hmk ↦ ?_⟩
  obtain ⟨t, ht, y, hy, he, hh⟩ := solved E.tree E.souslin hg hb (E.atIndex_def hf hi)
    (fun _ _ _ _ _ _ _ h ↦ h) hs hh _ hs k hk hmk
  exact ⟨y, hy, he, t, ht, hh⟩

/-- Convergence on the branch has a single ground witness on a cone. -/
theorem along_iff (hf : f ∈ M.carrier) (hb : B ∈ M.carrier) (hx : x ∈ E.Y) :
    E.Along G f B x ↔ ∃ s ∈ G, E.Tends f B x s := by
  have hp : Definable2 M.carrier (E.Hit x) := by
    have hr := E.incidences
    have hv := trans E.names hx
    unfold Hit
    zfdef
  have hd : Definable2 M.carrier (E.Inside f B) := by zfdef [E.inside_def hf]
  constructor
  · intro h
    apply responds E.tree E.souslin hg E.opens hp hd
      (fun _ _ _ _ h _ _ ↦ E.inside_up h)
    intro t ht i hi hti
    exact (E.tail_iff hg hf hb hi).mp (h i hi ⟨t, ht, hti⟩)
  rintro ⟨s, hs, h⟩ i hi ⟨t, ht, hti⟩
  exact (E.tail_iff hg hf hb hi).mpr
    (solved E.tree E.souslin hg E.opens hd
      (fun t ht s hs hts i hi ↦ E.up t ht s hs hts i hi x hx) hs h t ht i hi hti)

end Chart

end TopologyByExample.Forcing.LevelSelection
