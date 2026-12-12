/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp0284.Conditions

/-!
# Kunen ideal symmetries

Transport patterns by coordinate permutations and individual bit bijections.
The inverse action lifts refinements even with nonunique pattern descriptions.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

open Set Filter Topology
open TopologyByExample.OpenProblems.EncyclopediaAndHandbook

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0284

namespace Pattern

variable (σ : Equiv.Perm ℕ) (b : ℕ → Equiv.Perm Bool)

/-- Coordinate permutation followed by bit relabeling. -/
private def act (x : X) : X := fun k ↦ b k (x (σ k))

/-- Inverse action on a binary word. -/
private def back (x : X) : X := fun k ↦ (b (σ.symm k)).symm (x (σ.symm k))

private theorem back_act (x : X) : back σ b (act σ b x) = x := by
  ext k
  simp [act, back]

private theorem act_back (x : X) : act σ b (back σ b x) = x := by
  ext k
  simp [act, back]

private def pull (p : Pattern) : Pattern where
  stem := p.stem.image σ
  bits := back σ b p.bits
  I := p.I
  block i := (p.block i).image σ
  word i := back σ b (p.word i)
  pos i := (p.pos i).image _
  sep _ _ h := (Finset.disjoint_image σ.injective).2 (p.sep h)
  free i := (Finset.disjoint_image σ.injective).2 (p.free i)
  grow n := by
    simp only [Finset.card_image_of_injective _ σ.injective]
    exact p.grow n

private theorem pull_iff (p : Pattern) (x : X) :
    x ∈ (pull σ b p).body ↔ act σ b x ∈ p.body := by
  have he (y : X) (i : ℕ) : x (σ i) = back σ b y (σ i) ↔ act σ b x i = y i := by
    simp only [back, act, Equiv.symm_apply_apply, Equiv.eq_symm_apply]
  constructor
  · rintro ⟨hs, hb⟩
    refine ⟨fun i hi ↦ (he _ _).1 (hs _ (Finset.mem_image_of_mem _ hi)), ?_⟩
    intro i
    obtain ⟨k, hk, hn⟩ := hb i
    obtain ⟨j, hj, rfl⟩ := Finset.mem_image.1 hk
    exact ⟨j, hj, mt (he _ _).2 hn⟩
  · rintro ⟨hs, hb⟩
    constructor
    · intro k hk
      obtain ⟨j, hj, rfl⟩ := Finset.mem_image.1 hk
      exact (he _ _).2 (hs _ hj)
    · intro i
      obtain ⟨j, hj, hn⟩ := hb i
      exact ⟨σ j, Finset.mem_image_of_mem _ hj, mt (he _ _).1 hn⟩

/-- Pulling small sets back along the action preserves smallness. -/
private theorem invariant (A : Set X) (ha : A ∈ system.small) :
    act σ b ⁻¹' A ∈ system.small := by
  let u := pull σ.symm (fun k ↦ (b (σ.symm k)).symm)
  have hu (p : Pattern) (x : X) : x ∈ (u p).body ↔ back σ b x ∈ p.body :=
    pull_iff _ _ p x
  refine system.small_preimage (continuous_pi fun k ↦
    (continuous_of_discreteTopology (f := b k)).comp (continuous_apply (σ k))) u ?_ ?_ ?_ ha
  · intro p q h x hx
    exact (hu p x).2 (h ((hu q x).1 hx))
  · intro p q h
    refine ⟨pull σ b q, ?_, ?_⟩
    · intro x hx
      have hy := (hu p _).1 (h ((pull_iff σ b q x).1 hx))
      rwa [back_act] at hy
    · intro x hx
      have hy := (pull_iff σ b q _).1 ((hu _ x).1 hx)
      rwa [act_back] at hy
  · intro p x hx
    apply (hu p _).2
    rwa [back_act]

/-- Coordinate-permutation invariance in preimage form. -/
theorem permute (A : Set X) (ha : A ∈ system.small) :
    {x : X | x ∘ σ ∈ A} ∈ system.small :=
  invariant σ (fun _ ↦ Equiv.refl Bool) A ha

/-- Translation invariance in preimage form. -/
theorem translate (y : X) (A : Set X) (ha : A ∈ system.small) :
    {x : X | (fun i ↦ xor (x i) (y i)) ∈ A} ∈ system.small := by
  let c (i : ℕ) (a : Bool) := xor a (y i)
  have inv (i : ℕ) : Function.Involutive (c i) := by
    intro a
    simp [c]
  exact invariant (Equiv.refl ℕ) (fun i ↦ ⟨c i, c i, inv i, inv i⟩) A ha

end Pattern

end TopologyByExample.OpenProblems.Solutions.TbeOp0284
