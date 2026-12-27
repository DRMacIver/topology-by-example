/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.HoehnCopies.Drawing
import Mathlib.Tactic.Linarith

/-!
# Recovering the thread and its address

A point of the plane in the limiting drawing determines its entire
address. At each level the error test bounds every earlier projection
distance. Thus the point determines every coordinate of the thread too.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology

namespace TopologyByExample.HoehnCopies

namespace Tower

variable (A : Tower)

theorem earlier {i n : ℕ} (h : i ≤ n) (x y : Model A.pick) :
    dist (proj A.pick i x) (proj A.pick i y) ≤
      (A.stage n).test.fn (proj A.pick n x, proj A.pick n y) := by
  induction n, h using Nat.le_induction with
  | base => exact (A.stage i).test.bound _ _
  | succ n _ ih =>
    rw [(A.next n).test, Test.step]
    refine le_trans ?_ (le_max_right _ _)
    dsimp only
    rw [fold_proj, fold_proj]
    exact ih

theorem agree {p q : A.Domain} (h : A.draw p = A.draw q) (n : ℕ) :
    address n p.1 = address n q.1 ∧
      (A.stage n).test.fn (proj A.pick n p.2, proj A.pick n q.2) < mesh n := by
  have hp := A.bound p n
  rw [dist_comm, h] at hp
  have hh : dist (A.center n p) (A.center n q) ≤ 2 * (A.stage n).radius :=
    (dist_triangle _ _ _).trans ((add_le_add hp (A.bound q n)).trans (by rw [two_mul]))
  exact (A.stage n).control _ _ _ _ hh

theorem injective_draw : Injective A.draw := by
  intro p q h
  apply Prod.ext
  · exact funext fun n ↦ congrFun (A.agree h (n + 1)).1 (Fin.last n)
  · apply Subtype.ext
    funext i
    change proj A.pick i p.2 = proj A.pick i q.2
    by_contra he
    obtain ⟨N, hn⟩ := mesh_small (dist_pos.mpr he)
    have h₁ := A.earlier (le_max_left i N) p.2 q.2
    have h₂ := (A.agree h (max i N)).2
    linarith [hn _ (le_max_right i N), mesh_pos (max i N)]

/-- The complete product embeds in the plane. -/
theorem embedding : IsEmbedding A.draw :=
  (A.continuous_draw.isClosedEmbedding A.injective_draw).isEmbedding

end Tower

/-- A choice of folds whose inverse limit embeds together with a Cantor factor. -/
theorem product_embedding :
    ∃ a : ℕ → ℕ, ∃ e : (ℕ → Bool) × Model a → Plane, IsEmbedding e := by
  obtain ⟨A⟩ := tower_exists
  exact ⟨A.pick, A.draw, A.embedding⟩

end TopologyByExample.HoehnCopies
