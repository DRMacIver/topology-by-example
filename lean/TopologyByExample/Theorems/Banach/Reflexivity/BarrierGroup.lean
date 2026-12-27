/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Banach.Reflexivity.StableGroup
public import TopologyByExample.Theorems.Banach.Reflexivity.BarrierTree
public import TopologyByExample.Theorems.Banach.Reflexivity.BarrierBlock

/-!
# A stable normed group obstructing a sequence test

Given closed prefix conditions with no infinite solution, build a
complete separable stable group in which no homomorphism can send
all finite isometric sup blocks to passing sequences. The well-founded
induction uses a real coordinate at the current node and an ℓ² sum of
the spaces already constructed at the children.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Multiplicative TopologicalSpace

namespace TopologyByExample.Banach.SequenceTest

variable {G : Type*} [Group G] {E F : Type*} [NormedAddCommGroup E] [NormedAddCommGroup F]
  {P : ℕ → Set (ℕ → G)} {c : ℝ}

/-- Every finite isometric additive sup block gives a sequence passing
the corresponding test. -/
def Passes (P : ℕ → Set (ℕ → G)) (c : ℝ) (φ : Multiplicative E →* G) : Prop :=
  ∀ (n : ℕ) (f : Block n →+ E), (∀ x, ‖f x‖ = ‖x‖) →
    (fun i ↦ φ (ofAdd (f (stepVector c n i)))) ∈ P n

/-- Passing all tests is inherited by norm-preserving additive maps. -/
theorem Passes.comp {φ : Multiplicative E →* G} (h : Passes P c φ) (f : F →+ E)
    (hf : ∀ x, ‖f x‖ = ‖x‖) : Passes P c (φ.comp (AddMonoidHom.toMultiplicative f)) := by
  intro n g hg
  exact h n (f.comp g) fun x ↦ (hf (g x)).trans (hg x)

variable [MetricSpace G] [SeparableSpace G] [CompleteSpace G]

/-- At each node there is a stable group forbidding extension of the
approximated prefix to a homomorphism that passes all tests. -/
theorem Barrier.exists_at (h : Barrier P) (c : ℝ) (s : ℕ × ℕ) :
    ∃ E : StableGroup, ∀ φ : Multiplicative (Block s.1 × E.Carrier) →* G,
      Near s (fun i ↦ φ (ofAdd (stepVector c s.1 i, 0))) → ¬Passes P c φ := by
  classical
  induction s using h.wellFounded.induction with
  | h s ih =>
    let J := {j : ℕ // Child P (s.1 + 1, j) s}
    choose E hE using fun j : J ↦ ih (s.1 + 1, j.val) j.property
    let F := fun j : J ↦ (E j).Carrier
    refine ⟨StableGroup.real.prod (StableGroup.sum₂ E), ?_⟩
    intro φ hs hall
    let u := advance s.1 (lp F 2)
    let x (i : ℕ) := φ (ofAdd (u (stepVector c (s.1 + 1) i)))
    have hx : x ∈ P (s.1 + 1) := hall _ u norm_advance
    have hs' : Near s x := by
      intro i hi
      unfold x u
      rw [advance_stepVector c hi]
      exact hs i hi
    obtain ⟨j, hj⟩ := exists_near x (s.1 + 1)
    let t : J := ⟨j, rfl, x, hx, hj, hs'⟩
    let b := branch s.1 F t
    refine hE t (φ.comp (AddMonoidHom.toMultiplicative b)) ?_ (hall.comp b norm_branch)
    intro i hi
    change dist (φ (ofAdd (branch s.1 F t (stepVector c (s.1 + 1) i, 0)))) _ ≤ _
    rw [branch_zero]
    exact hj i hi

/-- A single barrier has a complete separable stable obstruction. -/
theorem Barrier.exists_group (h : Barrier P) (c : ℝ) :
    ∃ E : StableGroup, ∀ φ : Multiplicative E.Carrier →* G, ¬Passes P c φ := by
  obtain ⟨E, hE⟩ := h.exists_at c (0, 0)
  refine ⟨E, fun φ hφ ↦ ?_⟩
  let f : Block 0 × E.Carrier →+ E.Carrier := AddMonoidHom.snd _ _
  have hf (x : Block 0 × E.Carrier) : ‖f x‖ = ‖x‖ := by
    change ‖x.2‖ = max ‖x.1‖ ‖x.2‖
    rw [Subsingleton.elim x.1 0, norm_zero, max_eq_right (norm_nonneg _)]
  exact hE _ (fun i hi ↦ False.elim (Nat.not_lt_zero i hi)) (hφ.comp f hf)

/-- Countably many barriers admit a common complete separable stable obstruction. -/
theorem exists_group_forall {ι : Type} [Countable ι] {P : ι → ℕ → Set (ℕ → G)}
    (h : ∀ i, Barrier (P i)) (c : ι → ℝ) :
    ∃ E : StableGroup, ∀ φ : Multiplicative E.Carrier →* G, ∀ i, ¬Passes (P i) (c i) φ := by
  classical
  choose E hE using fun i ↦ (h i).exists_group (c i)
  refine ⟨StableGroup.sum₂ E, fun φ i hp ↦ ?_⟩
  exact hE i _ (hp.comp (lp.singleAddMonoidHom (E := fun j ↦ (E j).Carrier) 2 i)
    (lp.norm_single (E := fun j ↦ (E j).Carrier) (p := 2) (by norm_num) i))

end TopologyByExample.Banach.SequenceTest
