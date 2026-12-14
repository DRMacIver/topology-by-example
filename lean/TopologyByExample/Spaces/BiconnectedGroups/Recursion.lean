/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Spaces.BiconnectedGroups.Traces
public import Mathlib.LinearAlgebra.Finsupp.LinearCombination
public import Mathlib.SetTheory.Cardinal.Finsupp
public import Mathlib.Topology.Algebra.Module.Basic
public import Mathlib.Topology.Algebra.Group.Basic

/-!
# Adjoining points of separating sets

Starting from a sequence of generators, we add one new generator at each stage
of a recursion of length continuum. A choice of signs in the free coordinates
lets us prescribe the behaviour of every new vector, up to countably many
exceptional coordinates.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Function Cardinal

namespace TopologyByExample.BiconnectedGroups

variable {X : Type} [TopologicalSpace X] [AddCommGroup X] [Module ℚ X]

/-- The current group of points. -/
abbrev Space (X : Type) [AddCommGroup X] [Module ℚ X] := Submodule ℚ (Coordinate → X)

/-- The candidate point avoids all unwanted occurrences of the level set. -/
def Fresh (f : X → ℝ) (H : Space X) (i : Coordinate) (x : X) : Prop :=
  ∀ y ∈ H, ∀ q : ℚ, q ≠ 0 → f (q • x + y i) ≠ 0

/-- The geometric extension conditions. They concern a single cut in a countable
subproduct and one free coordinate at a time. -/
structure Supply (f : X → ℝ) (d : ℕ → Coordinate → X) : Prop where
  /-- Values can be chosen freely on an open set at all unrestricted coordinates. -/
  free : ∀ (H : Space X), #H < 𝔠 → ∀ i, ∀ U : Set X, IsOpen U → U.Nonempty →
    ∃ x ∈ U, Fresh f H i x
  /-- A cut missing the group admits a fresh point on its essential coordinates. -/
  cut : ∀ (H : Space X), #H < 𝔠 → (∀ n, d n ∈ H) →
    ∀ C : Cut Coordinate X, (∀ x ∈ H, x ∈ C.left ∨ x ∈ C.right) →
      ∃ x, x ∉ C.left ∧ x ∉ C.right ∧ ∀ i ∈ C.essential, Fresh f H i (x i)

/-- An affine condition on a single new vector. -/
abbrev Instruction (H : Space X) := {q : ℚ // q ≠ 0} × H

omit [TopologicalSpace X] in
private theorem code_exists {H : Space X} (hH : #H < 𝔠) :
    Nonempty (Instruction H ↪ ℝ) := by
  change #(Instruction H) ≤ #ℝ
  rw [mk_real, Instruction, mk_prod, lift_id, lift_id]
  exact (mul_lt_of_lt aleph0_lt_continuum.le
    ((mk_le_aleph0).trans_lt aleph0_lt_continuum) hH).le

private theorem prescribed {f : X → ℝ} [IsTopologicalAddGroup X] [ContinuousConstSMul ℚ X]
    (hf : Continuous f) (hs : ∀ b, ∃ x, Sign b (f x))
    {H : Space X} (i : Coordinate) (a : Stage) (code : Instruction H ↪ ℝ) :
    ∃ U : Set X, IsOpen U ∧ U.Nonempty ∧ ∀ x ∈ U, ∀ c : Instruction H, ∀ b,
      wish i a = some (code c, b) → Sign b (f (c.1.val • x + c.2.val i)) := by
  by_cases h : ∃ c : Instruction H, ∃ b, wish i a = some (code c, b)
  · obtain ⟨c, b, hc⟩ := h
    let g : X → X := fun x ↦ c.1.val • x + c.2.val i
    have hg : Continuous g := (continuous_id.const_smul _).add continuous_const
    refine ⟨{x | Sign b (f (g x))}, ?_, ?_, ?_⟩
    · cases b
      · exact isOpen_lt (hf.comp hg) continuous_const
      · exact isOpen_lt continuous_const (hf.comp hg)
    · obtain ⟨z, hz⟩ := hs b
      refine ⟨(c.1.val)⁻¹ • (z - c.2.val i), ?_⟩
      simpa only [mem_ofPred_eq, g, smul_inv_smul₀ c.1.prop, sub_add_cancel] using hz
    · intro x hx c' b' h'
      obtain ⟨he, rfl⟩ := Prod.mk.inj (Option.some.inj (hc.symm.trans h'))
      obtain rfl := code.injective he
      exact hx
  exact ⟨univ, isOpen_univ, univ_nonempty, fun _ _ c b hw ↦ (h ⟨c, b, hw⟩).elim⟩

/-- Meeting a prescribed cut at stage a, while respecting all requests for stage a. -/
theorem Supply.extend [IsTopologicalAddGroup X] [ContinuousConstSMul ℚ X]
    {f : X → ℝ} {d : ℕ → Coordinate → X}
    (h : Supply f d) (hd : DenseRange d) (hf : Continuous f)
    (hs : ∀ b, ∃ x, Sign b (f x)) (H : Space X) (hH : #H < 𝔠) (hdH : ∀ n, d n ∈ H)
    (a : Stage) (C : Cut Coordinate X) :
    ∃ x, (∀ i, Fresh f H i (x i)) ∧
      (∀ y ∈ H, ∀ q : ℚ, q ≠ 0 → ∃ r, Honours f (q • x + y) a r) ∧
      ((∃ z ∈ H, z ∉ C.left ∧ z ∉ C.right) ∨ (x ∉ C.left ∧ x ∉ C.right)) := by
  classical
  obtain ⟨code⟩ := code_exists hH
  choose U hopen hne hreq using fun i ↦ prescribed hf hs i a code
  choose p hp hpf using fun i ↦ h.free H hH i (U i) (hopen i) (hne i)
  have hhon (x : Coordinate → X) (he : ∀ i ∉ C.essential, x i = p i) :
      ∀ y ∈ H, ∀ q : ℚ, q ≠ 0 → ∃ r, Honours f (q • x + y) a r := by
    intro y hy q hq
    let c : Instruction H := (⟨q, hq⟩, ⟨y, hy⟩)
    refine ⟨code c, C.essential, C.essential_countable hd, ?_⟩
    intro i hi b hb
    change Sign b (f (q • x i + y i))
    rw [he i hi]
    exact hreq i _ (hp i) c b hb
  by_cases hhit : ∃ z ∈ H, z ∉ C.left ∧ z ∉ C.right
  · exact ⟨p, hpf, hhon p fun _ _ ↦ rfl, Or.inl hhit⟩
  have hmiss : ∀ z ∈ H, z ∈ C.left ∨ z ∈ C.right := by
    intro z hz
    by_contra! hn
    exact hhit ⟨z, hz, hn⟩
  obtain ⟨z, hz, hz', hzf⟩ := h.cut H hH hdH C hmiss
  let x (i : Coordinate) := if i ∈ C.essential then z i else p i
  have he : EqOn x z C.essential := fun _ hi ↦ ite_eq_left hi
  refine ⟨x, ?_, hhon x fun _ hi ↦ ite_eq_right hi, Or.inr
    ⟨fun hx ↦ hz (C.left_mem hx he), fun hx ↦ hz' (C.swap.left_mem hx ?_)⟩⟩
  · intro i
    by_cases hi : i ∈ C.essential
    · rw [he hi]
      exact hzf i hi
    · simpa [x, hi] using hpf i
  · rintro i ⟨v, hv, u, hu, he'⟩
    exact he ⟨u, hu, v, hv, fun j hj ↦ (he' j hj).symm⟩

/-- The vectors produced before stage a. -/
def prior (d : ℕ → Coordinate → X) (a : Stage) (p : ∀ b, b < a → Coordinate → X) :
    Space X := Submodule.span ℚ (range d ∪ range fun b : Iio a ↦ p b b.prop)

omit [TopologicalSpace X] in
/-- Every initial group has size strictly less than the continuum. -/
theorem prior_small (d : ℕ → Coordinate → X) (a : Stage)
    (p : ∀ b, b < a → Coordinate → X) : #(prior d a p) < 𝔠 := by
  let u := Sum.elim d (fun b : Iio a ↦ p b b.prop)
  have he : prior d a p = LinearMap.range (Finsupp.linearCombination ℚ u) := by
    rw [Finsupp.range_linearCombination]
    simp [prior, u, Set.Sum.elim_range]
  rw [he]
  change #(range (Finsupp.linearCombination ℚ u)) < 𝔠
  refine mk_range_le.trans_lt ?_
  rw [mk_finsupp_lift_of_infinite, lift_id, lift_id, mk_sum, lift_id, lift_id]
  exact max_lt (add_lt_of_lt aleph0_lt_continuum.le
    (by simpa using aleph0_lt_continuum) (BernsteinRecursion.cardinal_initial _))
    (mk_le_aleph0.trans_lt aleph0_lt_continuum)

/-- Density at a boundary graph over the distinguished coordinate, together with
arbitrary open conditions on all other coordinates of the same or a higher level. -/
def WallDense (f : X → ℝ) (d : ℕ → Coordinate → X) (m : Coordinate → ℕ) : Prop :=
  ∀ i (J : Set Coordinate), i ∉ J → (∀ j ∈ J, m i ≤ m j) →
    ∀ U : Set X, IsOpen U → (∃ p ∈ U, f p = 0) →
    ∀ V : Set (J → X), IsOpen V → V.Nonempty →
      ∃ n, d n i ∈ U ∧ f (d n i) = 0 ∧ (fun j : J ↦ d n j.val) ∈ V

end TopologyByExample.BiconnectedGroups
