/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.SeedDiagonal.Steps

/-!
# Simultaneously meeting the external tasks and testing seed codes

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.SeedDiagonal

open BernsteinRecursion Cardinal

variable {G : Type} [AddCommGroup G]

variable {A : Index → Set G} {R : Index → AddSubgroup G → Set G}
  {d : ℕ → G} {p q : Index → Entry G} {a : Index}

theorem prior_congr (h : ∀ i < a, p i = q i) : prior d p a = prior d q a := by
  have he : (fun i ↦ (p i).1) '' Iio a = (fun i ↦ (q i).1) '' Iio a :=
    Set.EqOn.image_eq fun i hi ↦ congrArg Prod.fst (h i hi)
  unfold prior spanAt BooleanLipham.rows
  rw [he]

omit [AddCommGroup G] in
theorem bans_congr (h : ∀ i < a, p i = q i) : bans p a = bans q a := by
  ext y
  exact exists_congr fun i ↦ and_congr_right fun hi ↦ by rw [h i hi]

/-- A pair `(j,k)` tests the sequence numbered `k` in the subgroup before
stage `j`, once that subgroup is available. -/
def lookup (d : ℕ → G) (p : Index → Entry G) (a : Index) : Job → ℕ → G
  | .inl _ => 0
  | .inr (j, k) => if j < a then sequence (prior d p j) k else 0

theorem lookup_congr (h : ∀ i < a, p i = q i) (t : Job) :
    lookup d p a t = lookup d q a t := by
  rcases t with r | ⟨j,k⟩
  · rfl
  · simp only [lookup]
    split
    · rename_i hj
      rw [prior_congr (d := d) (a := j) (fun i hi ↦ h i (hi.trans hj))]
    · rfl

variable [TopologicalSpace G]

/-- Choices meeting the requirements at every stage. -/
def Run (d : ℕ → G) (A : Index → Set G) (R : Index → AddSubgroup G → Set G)
    (t : Index → Job) (p : Index → Entry G) : Prop :=
  ∀ a, Step A R a (t a) (prior d p a) (bans p a) (value d (lookup d p a (t a))) (p a)

/-- Later requirements never influence an earlier choice. -/
theorem run_exists (h : Tolerant A R) (d : ℕ → G) (t : Index → Job) :
    ∃ p, Run d A R t p := by
  let fill (a : Index) (r : ∀ b, b < a → Entry G) (b : Index) :=
    if h : b < a then r b h else (0, none)
  have ex (a : Index) (r : ∀ b, b < a → Entry G) :=
    step_exists h a (t a) (prior d (fill a r) a) (bans (fill a r) a)
      (value d (lookup d (fill a r) a (t a))) (prior_small _ _ _) (bans_small _ _)
  let p : Index → Entry G := wellFounded_lt.fix fun a r ↦ (ex a r).choose
  refine ⟨p, fun a ↦ ?_⟩
  have hp : p a = (ex a fun b _ ↦ p b).choose := by
    unfold p
    rw [WellFounded.fix_eq]
  have he : ∀ i < a, fill a (fun b _ ↦ p b) i = p i := by
    intro i hi
    simp [fill, hi]
  have hs := (ex a fun b _ ↦ p b).choose_spec
  rw [← hp, prior_congr he, bans_congr he, lookup_congr he] at hs
  exact hs

end TopologyByExample.SeedDiagonal
