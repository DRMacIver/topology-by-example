/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.Spaces.ContactRigid.EscapingSpace
public import TopologyByExample.Spaces.ContactRigid.Groups.ProjectiveProfile
public import TopologyByExample.Spaces.ContactRigid.Groups.TorsionAction
import TopologyByExample.Spaces.ContactRigid.Action
import TopologyByExample.Spaces.ContactRigid.Groups.AffineEscape
import TopologyByExample.Spaces.ContactRigid.Groups.ProjectiveEscape

/-!
# Affine and projective groups as sparse actions

The affine group of a countable infinite field acts on the field, and the projective group of a
countable algebraically closed field of characteristic not two acts on the projective line.
Both actions are doubly transitive, sparse and escaping. Translations have infinite order in
characteristic zero, and move every point of the affine line. In the escaping contact topologies of
these actions composition of homeomorphisms is discontinuous, because translations would make
addition on the affine line continuous.

This file was written by Codex (OpenAI's GPT-6 model) working under the direction
of Evgenii Pavlov.

Reorganised as a library module by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set

namespace TopologyByExample

open ContactRigid

instance : Countable (AlgebraicClosure ℚ) := ProjectiveAction.countable_field

instance : Countable TorsionAction.F := TorsionAction.countable_field

instance : NeZero (2 : TorsionAction.F) := TorsionAction.two_ne

namespace AffineProfile

variable {K : Type} [Field K]

/-- The affine group of a countably infinite field. -/
instance escaping [Countable K] [Infinite K] : EscapingAction (affine K) K where
  countable_group := inferInstance
  countable_points := inferInstance
  transitive := of_two two
  sparse := ⟨univ, infinite_univ, fun g hg ↦ (finite_fixed g hg).subset fun _ hx ↦ hx.2⟩
  escapes := ⟨0, escape⟩

/-- In characteristic zero the translation by one has infinite order. -/
theorem infinite_order [CharZero K] : ∃ g : affine K, ∀ n : ℕ, 0 < n → g ^ n ≠ 1 := by
  refine ⟨motion 1 1 one_ne_zero, fun n hn he ↦ ?_⟩
  have hi (m : ℕ) : motion (1 : K) 1 one_ne_zero ^ m • (0 : K) = m := by
    induction m with
    | zero => rw [pow_zero, one_smul, Nat.cast_zero]
    | succ m ih =>
      rw [pow_succ', mul_smul, ih, Nat.cast_succ]
      change 1 * (m : K) + 1 = _
      rw [one_mul]
  have h := hi n
  rw [he, one_smul] at h
  exact hn.ne (Nat.cast_eq_zero.mp h.symm).symm

/-- The translation by one moves every point. -/
theorem free_element : ∃ g : affine K, ∀ x : K, g • x ≠ x := by
  refine ⟨motion 1 1 one_ne_zero, fun x hx ↦ ?_⟩
  change 1 * x + 1 = x at hx
  rw [one_mul] at hx
  exact one_ne_zero (add_left_cancel (hx.trans (add_zero x).symm))

/-- In the escaping contact topology of the affine line, composition of homeomorphisms is
discontinuous. Otherwise addition on the affine line would be continuous. -/
theorem escaping_not_continuous_comp [Countable K] [Infinite K] :
    ¬ (let : TopologicalSpace (EscapingContact (affine K) K ≃ₜ EscapingContact (affine K) K) :=
        compactOpenHomeoTopology (EscapingContact (affine K) K)
      Continuous (fun p : (EscapingContact (affine K) K ≃ₜ EscapingContact (affine K) K) ×
        (EscapingContact (affine K) K ≃ₜ EscapingContact (affine K) K) ↦ p.1.trans p.2)) :=
  @not_continuous_comp K _ (inferInstance : TopologicalSpace (EscapingContact (affine K) K))
    (EscapingContact.realises (G := affine K) (X := K)).continuous_smul _
    (inferInstance : T2Space (EscapingContact (affine K) K))
    (inferInstance : PreconnectedSpace (EscapingContact (affine K) K))
    EscapingContact.finite_of_isCompact

/-- The homeomorphisms of the escaping contact topology of the affine line do not form a
topological group, since continuous composition would make addition continuous. -/
theorem escaping_not_compactOpen [Countable K] [Infinite K] :
    ¬ CompactOpenHomeoGroup (EscapingContact (affine K) K) :=
  @negative K _ (inferInstance : TopologicalSpace (EscapingContact (affine K) K))
    (EscapingContact.realises (G := affine K) (X := K)).continuous_smul _
    (inferInstance : T2Space (EscapingContact (affine K) K))
    (inferInstance : PreconnectedSpace (EscapingContact (affine K) K))
    EscapingContact.finite_of_isCompact

end AffineProfile

namespace ProjectiveAction

variable {K : Type} [Field K]

/-- The projective permutations of a line over a countable algebraically closed field. -/
instance escaping [Countable K] [IsAlgClosed K] [NeZero (2 : K)] :
    EscapingAction (projective K) (Option K) where
  countable_group := inferInstance
  countable_points := inferInstance
  transitive := of_two two
  sparse := ⟨univ, infinite_univ, fun g hg ↦ (finite_fixed g hg).subset fun _ hx ↦ hx.2⟩
  escapes := ⟨none, ProjectiveMixed.move⟩

/-- In characteristic zero the translation by one has infinite order. -/
theorem infinite_order [CharZero K] : ∃ g : projective K, ∀ n : ℕ, 0 < n → g ^ n ≠ 1 := by
  refine ⟨lin 1 1 one_ne_zero, fun n hn he ↦ ?_⟩
  have hi (m : ℕ) : lin (1 : K) 1 one_ne_zero ^ m • some (0 : K) = some (m : K) := by
    induction m with
    | zero => rw [pow_zero, one_smul, Nat.cast_zero]
    | succ m ih =>
      rw [pow_succ', mul_smul, ih, Nat.cast_succ]
      change some (1 * (m : K) + 1) = _
      rw [one_mul]
  have h := hi n
  rw [he, one_smul] at h
  exact hn.ne (Nat.cast_eq_zero.mp (Option.some.inj h).symm).symm

/-- Projective permutations over an algebraically closed field act doubly transitively, each has a
fixed point, and no nonidentity one has infinitely many. -/
theorem line_facts [IsAlgClosed K] [NeZero (2 : K)] :
    (∀ x y u v : Option K, x ≠ y → u ≠ v → ∃ g : projective K, g • x = u ∧ g • y = v) ∧
    (∀ g : projective K, ∃ x : Option K, g • x = x) ∧
    ∀ g : projective K, g ≠ 1 → {x : Option K | g • x = x}.Finite :=
  ⟨two, fixed, finite_fixed⟩

/-- In the escaping contact topology of the projective line, composition of homeomorphisms is
discontinuous. Otherwise addition on the affine line would be continuous. -/
theorem escaping_not_continuous_comp [Countable K] [IsAlgClosed K] [NeZero (2 : K)] :
    ¬ (let : TopologicalSpace (EscapingContact (projective K) (Option K) ≃ₜ
          EscapingContact (projective K) (Option K)) :=
        compactOpenHomeoTopology (EscapingContact (projective K) (Option K))
      Continuous (fun p : (EscapingContact (projective K) (Option K) ≃ₜ
          EscapingContact (projective K) (Option K)) ×
        (EscapingContact (projective K) (Option K) ≃ₜ
          EscapingContact (projective K) (Option K)) ↦ p.1.trans p.2)) :=
  @not_continuous_comp K _
    (inferInstance : TopologicalSpace (EscapingContact (projective K) (Option K)))
    (EscapingContact.realises (G := projective K) (X := Option K)).continuous_smul _
    (inferInstance : T2Space (EscapingContact (projective K) (Option K)))
    (inferInstance : PreconnectedSpace (EscapingContact (projective K) (Option K)))
    EscapingContact.finite_of_isCompact

/-- The homeomorphisms of the escaping contact topology of the projective line do not form a
topological group, since continuous composition would make addition continuous. -/
theorem escaping_not_compactOpen [Countable K] [IsAlgClosed K] [NeZero (2 : K)] :
    ¬ CompactOpenHomeoGroup (EscapingContact (projective K) (Option K)) :=
  @negative K _ (inferInstance : TopologicalSpace (EscapingContact (projective K) (Option K)))
    (EscapingContact.realises (G := projective K) (X := Option K)).continuous_smul _
    (inferInstance : T2Space (EscapingContact (projective K) (Option K)))
    (inferInstance : PreconnectedSpace (EscapingContact (projective K) (Option K)))
    EscapingContact.finite_of_isCompact

end ProjectiveAction

end TopologyByExample
