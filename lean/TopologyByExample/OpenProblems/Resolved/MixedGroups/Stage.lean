/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.MixedGroups.Deletion
public import TopologyByExample.Spaces.Wallace.LocalFusion

/-!
# A fusion schedule for arbitrary abelian groups

Guard all earlier blocks, including the deleted elements. The number of
deletions in a block is allowed to depend on the exponent of its sequence.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Function Topology

namespace TopologyByExample.OpenProblems.Resolved.MixedGroups

open Wallace Wallace.FiniteCombinatorics Wallace.FusionSchedule Wallace.LocalFusion

variable {G : Type} [AddCommGroup G] [DecidableEq G]

/-- The hypotheses on the fresh block, parametrized by the exponent. -/
def Good (m l : ℕ) (X : Finset G) : Prop :=
  if m = 0 then BoundedIndependent (stageIndependenceBound l) X
  else Direct X ∧ ∀ x ∈ X, m • x = 0

theorem one_step {m l : ℕ} {A X : Finset G} (hA : A.card ≤ protectedBound l)
    (hc : X.card ≤ blockSize l) (hg : Good m l X) (old : G →+ UnitAddCircle) :
    ∃ (Y : Finset G) (next : G →+ UnitAddCircle),
      Y ⊆ X ∧ (X \ Y).card ≤ protectedBound l * max 1 m ∧
      (∀ a ∈ A, dist (old a) (next a) ≤ stageError l) ∧
      (∀ y ∈ Y, ‖next y‖ ≤ stageError l) := by
  unfold Good at hg
  split at hg
  · rename_i h
    obtain ⟨Y, hY, hdel, hfree⟩ := bounded_deletion (protectedBound l)
      (kroneckerBound l) A X hA hg
    have hsize := card_union_le_tupleLengthBound hA ((Finset.card_le_card hY).trans hc)
    obtain ⟨next, ho, hn⟩ := exists_character_fusion_stage (one_le_kroneckerBound l)
      hfree old (kroneckerBound_spec l _ hsize)
    refine ⟨Y, next, hY, by simpa [h] using hdel.trans hA, ?_, fun y hy ↦ (hn y hy).le⟩
    intro a ha
    rw [dist_comm, dist_eq_norm]
    exact (ho a ha).le
  · rename_i h
    obtain ⟨Y, hY, hdel, hfree⟩ := torsion_deletion (Nat.pos_of_ne_zero h) A X hg.1 hg.2
    obtain ⟨next, ho, hn⟩ := exact_extension hfree old
    refine ⟨Y, next, hY, hdel.trans (Nat.mul_le_mul hA (le_max_right _ _)), ?_, ?_⟩
    · intro a ha
      rw [ho a ha, dist_self]
      exact (stageError_pos l).le
    · intro y hy
      rw [hn y hy, norm_zero]
      exact (stageError_pos l).le


omit [DecidableEq G] in
/-- Some multiple of a detecting character starts far enough from zero. -/
theorem initial_character {x : G} (hx : x ≠ 0) :
    ∃ χ : G →+ UnitAddCircle, (1 : ℝ) / 32 < ‖χ x‖ := by
  obtain ⟨ψ, hψ⟩ := exists_unit_character_apply_ne_zero hx
  let r := ((AddCircle.equivIoc 1 (-(1 / 2 : ℝ))) (ψ x)).val
  have hr : (r : UnitAddCircle) = ψ x := AddCircle.coe_equivIoc
  have hr0 : 0 < |r| := abs_pos.mpr (fun h ↦ hψ (by rw [← hr, h]; rfl))
  have hrhalf : |r| ≤ (1 : ℝ) / 2 := by
    obtain ⟨h₁, h₂⟩ := ((AddCircle.equivIoc 1 (-(1 / 2 : ℝ))) (ψ x)).property
    change _ < r at h₁
    change r ≤ _ at h₂
    exact abs_le.mpr ⟨h₁.le, by linarith⟩
  by_cases h : (1 : ℝ) / 32 < |r|
  · use ψ
    rw [← hr, (AddCircle.norm_coe_eq_abs_iff _ one_ne_zero).mpr (by simpa using hrhalf)]
    exact h
  let n := ⌈(1 / 8) / |r|⌉₊
  have hlo : (1 : ℝ) / 8 ≤ n * |r| := (div_le_iff₀ hr0).mp (Nat.le_ceil _)
  have hup : (n : ℝ) * |r| ≤ 1 / 2 := by
    have ht : (n : ℝ) < (1 / 8) / |r| + 1 := Nat.ceil_lt_add_one (by positivity)
    have := mul_lt_mul_of_pos_right ht hr0
    rw [add_mul, div_mul_cancel₀ _ hr0.ne', one_mul] at this
    linarith
  refine ⟨n • ψ, ?_⟩
  rw [AddMonoidHom.smul_apply, ← hr, ← AddCircle.coe_nsmul, nsmul_eq_mul,
    (AddCircle.norm_coe_eq_abs_iff _ one_ne_zero).mpr (by simpa [abs_mul] using hup),
    abs_mul, Nat.abs_cast]
  linarith

/-- Solve a countable family of compatible block requirements. -/
theorem run [Countable G] {x : G} (hx : x ≠ 0)
    (m : ℕ → ℕ) (X : ℕ → Finset G) (hc : ∀ l, (X l).card ≤ blockSize l)
    (hg : ∀ l, Good (m l) l (X l)) :
    ∃ R : FusionRun G, R.limitCharacter x ≠ 0 ∧
      ∀ l, (X l \ R.retained l).card ≤ protectedBound l * max 1 (m l) := by
  obtain ⟨χ, hχ⟩ := initial_character hx
  obtain ⟨e, he⟩ := exists_surjective_nat G
  let past (l : ℕ) := (Finset.range l).biUnion X
  have hpast (l : ℕ) : (past l).card ≤ accumulatedSize l := by
    rw [← sum_blockSize]
    exact Finset.card_biUnion_le.trans (Finset.sum_le_sum fun i _ ↦ hc i)
  let A (l : ℕ) := stageGuard e x l ⟨χ, past l, hpast l⟩
  have hA (l : ℕ) : (A l).card ≤ protectedBound l := stageGuard_card_le e x l _
  choose Y f hY hd ho hn using fun l ↦ one_step (hA l) (hc l) (hg l)
  let φ : ℕ → G →+ UnitAddCircle := Nat.rec χ f
  let R : FusionRun G := {
    character := φ
    guardSet := A
    retained := fun l ↦ Y l (φ l)
    eventually_protected := by
      intro y
      obtain ⟨n, rfl⟩ := he y
      filter_upwards [eventually_ge_atTop n] with l hl
      exact Finset.mem_union_right _ (Finset.mem_image.mpr
        ⟨n, Finset.mem_range.mpr (Nat.lt_succ_of_le hl), rfl⟩)
    protected_step := fun l ↦ ho l (φ l)
    retained_at_stage := fun l ↦ hn l (φ l)
    retained_protected := by
      intro l g h k hlk
      exact Finset.mem_union_left _ (Finset.mem_union_left _ (Finset.mem_biUnion.mpr
        ⟨l, Finset.mem_range.mpr hlk, hY l (φ l) h⟩)) }
  refine ⟨R, ?_, fun l ↦ hd l (φ l)⟩
  intro hz
  have he := R.dist_limitCharacter_le_initial x fun l ↦
    Finset.mem_union_left _ (Finset.mem_union_right _ (Finset.mem_singleton_self _))
  rw [hz, dist_zero_right, tsum_stageError] at he
  exact hχ.not_ge he

end TopologyByExample.OpenProblems.Resolved.MixedGroups
