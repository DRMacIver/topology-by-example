/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.TightModel.Satisfied

/-!
# Finite intersections of tests for insertion

At a given coordinate it suffices to ask for a positive label on
some extension of the given node. This condition passes from a
simultaneous limit to all sufficiently late terms.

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

/-- A definable predicate that passes to sufficiently late terms. -/
structure Near (W : ZFSet.{u}) (P : ZFSet.{u} → Prop) : Prop where
  /-- A ground predicate. -/
  formula : Definable1 V P
  /-- Sequential openness with respect to simultaneous limits. -/
  eventually : ∀ f ∈ D.strings W, ∀ B ∈ Indices.pool V, ∀ z ∈ D.tuples W,
    D.Joint W f B z → P z → ∃ n ∈ ZFSet.omega, ∀ k ∈ B, n ∈ k → P (apply f k)

/-- A test at one coordinate is sequentially open. -/
theorem near_hit (hw : W ∈ V) (hv : v ∈ W) (ht : t ∈ D.T) (hi : i ∈ D.I) :
    D.Near W (fun z ↦ ¬ D.Miss t (apply z v) i) := by
  constructor
  · have hT := D.tree
    have hR := D.incidences
    have h₁ := trans hw hv
    have h₂ := trans D.tree ht
    have h₃ := trans D.opens hi
    unfold Miss Hit
    zfdef [Deck.def_apply (V := V)]
    exact fun _ ha _ hb ↦ apply_mem ha hb
  intro f _ B hb z _ h hz
  unfold Miss at hz
  push Not at hz
  obtain ⟨s, hs, hts, hy⟩ := hz
  obtain ⟨g, hg, hp, hl⟩ := h _ hv
  obtain ⟨n, hn, he⟩ := D.hit_terms hg hl hs hi hy
  refine ⟨n, hn, fun k hk hnk hm ↦ he k hk hnk ?_⟩
  rw [hp _ ((Indices.mem_pool.mp hb).2.1 hk)]
  exact D.miss_up hm hts

/-- Finite intersections preserve sequential openness. -/
theorem near_all {ι : Type*} {A : Set ι} (ha : A.Finite)
    {P : ι → ZFSet.{u} → Prop} (h : ∀ i ∈ A, D.Near W (P i)) :
    D.Near W (fun z ↦ ∀ i ∈ A, P i z) := by
  induction A, ha using Set.Finite.induction_on with
  | empty =>
    simp only [Set.notMem_empty, false_implies]
    exact ⟨by zfdef, fun _ _ _ _ _ _ _ _ ↦ ⟨_, ZFSet.omega_zero, fun _ _ _ _ ↦ trivial⟩⟩
  | @insert i A _ _ ih =>
    have hx := h _ (Set.mem_insert i A)
    have hy := ih fun _ h' ↦ h _ (Set.mem_insert_of_mem _ h')
    simp only [Set.forall_mem_insert]
    refine ⟨?_, ?_⟩
    · exact hx.formula.and hy.formula
    intro f hf B hb z hz hl hp
    obtain ⟨m, hm, h₁⟩ := hx.eventually f hf B hb z hz hl hp.1
    obtain ⟨n, hn, h₂⟩ := hy.eventually f hf B hb z hz hl hp.2
    refine ⟨_, union_mem_of_isOrdinal isOrdinal_omega hm hn, fun k hk hmk ↦ ?_⟩
    have ho := isOrdinal_omega.mem ((Indices.mem_pool.mp hb).2.1 hk)
    exact ⟨h₁ k hk ((isOrdinal_omega.mem hm).mem_of_subset_of_mem ho
        (fun _ h ↦ ZFSet.mem_union.mpr (.inl h)) hmk),
      h₂ k hk ((isOrdinal_omega.mem hn).mem_of_subset_of_mem ho
        (fun _ h ↦ ZFSet.mem_union.mpr (.inr h)) hmk)⟩

/-- A passing limit has a passing term satisfying any eventual requirement. -/
theorem near_term {P Q : ZFSet.{u} → Prop} (h : D.Near W P)
    (hf : f ∈ D.strings W) (hb : B ∈ Indices.pool V) (hz : z ∈ D.tuples W)
    (hl : D.Joint W f B z) (hp : P z)
    (he : ∃ n ∈ ZFSet.omega, ∀ k ∈ B, n ∈ k → Q (apply f k)) :
    ∃ k ∈ B, P (apply f k) ∧ Q (apply f k) := by
  obtain ⟨n, hn, h₁⟩ := h.eventually f hf B hb z hz hl hp
  obtain ⟨m, hm, h₂⟩ := he
  have ha := (Indices.mem_pool.mp hb).2
  obtain ⟨k, hk, hmk⟩ := ha.2 _ (union_mem_of_isOrdinal isOrdinal_omega hn hm)
  have ho := isOrdinal_omega.mem (ha.1 hk)
  exact ⟨k, hk, h₁ k hk ((isOrdinal_omega.mem hn).mem_of_subset_of_mem ho
      (fun _ h ↦ ZFSet.mem_union.mpr (.inl h)) hmk),
    h₂ k hk ((isOrdinal_omega.mem hm).mem_of_subset_of_mem ho
      (fun _ h ↦ ZFSet.mem_union.mpr (.inr h)) hmk)⟩

end Chart

end TopologyByExample.Forcing.LevelSelection
