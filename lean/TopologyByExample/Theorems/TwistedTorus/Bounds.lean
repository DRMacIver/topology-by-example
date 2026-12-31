/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.TwistedTorus.Columns

/-!
# Disjointness of product interiors and dimension on frontiers

Once the base parameter lies in an open cell, the choice of lift
eliminates all deck ambiguity except an integral translation. If the
parameter is on the frontier, at least one of the two dimensions drops,
even if the fibre coordinates are permuted.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.TwistedTorus

open Set Topology Metric

variable {Γ U X ι : Type} [Group Γ] [TopologicalSpace U] [TopologicalSpace X]
  [MulAction Γ U] [CWComplex (univ : Set X)] [Fintype ι] {p : U → X}
  (ρ : Γ →* Equiv.Perm ι) (hp : IsQuotientCoveringMap p Γ)

private theorem lift_interior {i j : Index X ι} {x : Fin (dim i) → ℝ} {y : Fin (dim j) → ℝ}
    (hx : x ∈ ball 0 1) (hy : y ∈ ball 0 1) (he : param ρ hp i x = param ρ hp j y) :
    i.1 = j.1 ∧ (liftCell hp i x).1 = (liftCell hp j y).1 ∧
      ∃ n : Lattice ι, embed n + (liftCell hp i x).2 = (liftCell hp j y).2 := by
  obtain ⟨g, hg⟩ := (q_eq ρ).mp he.symm
  rw [affine_smul] at hg
  have hb := congrArg Prod.fst hg
  have hv := congrArg Prod.snd hg
  change g.right • (liftCell hp i x).1 = (liftCell hp j y).1 at hb
  change embed g.left.toAdd + permute (ρ g.right) (liftCell hp i x).2 =
    (liftCell hp j y).2 at hv
  obtain ⟨heq, h₁⟩ := base_unique hp ((split_open i x).mp hx).1 ((split_open j y).mp hy).1 hb
  rw [h₁, one_smul] at hb
  rw [h₁, map_one, permute_one] at hv
  exact ⟨heq, hb, _, hv⟩

theorem param_same (i j : Index X ι) (x : Fin (dim i) → ℝ) (y : Fin (dim j) → ℝ)
    (hx : x ∈ ball 0 1) (hy : y ∈ ball 0 1) (he : param ρ hp i x = param ρ hp j y) : i = j := by
  obtain ⟨hb, -, n, hn⟩ := lift_interior ρ hp hx hy he
  exact Prod.ext hb (fibre_same ((split_open i x).mp hx).2 ((split_open j y).mp hy).2 hn)

theorem param_inj (i : Index X ι) : InjOn (param ρ hp i) (ball 0 1) := by
  intro x hx y hy he
  obtain ⟨-, hb, n, hn⟩ := lift_interior ρ hp hx hy he
  obtain ⟨hx₁, hx₂⟩ := (split_open i x).mp hx
  obtain ⟨hy₁, hy₂⟩ := (split_open i y).mp hy
  exact (split i).injective (Prod.ext (base_inj hp hx₁ hy₁ hb) (fibre_inj hx₂ hy₂ hn))

theorem param_lower [T2Space X] (i j : Index X ι) (x : Fin (dim i) → ℝ)
    (y : Fin (dim j) → ℝ) (hx : x ∈ sphere 0 1) (hy : y ∈ ball 0 1)
    (he : param ρ hp i x = param ρ hp j y) : dim j < dim i := by
  obtain ⟨hx₁, hx₂⟩ := (split_closed i x).mp (sphere_subset_closedBall hx)
  obtain ⟨hy₁, hy₂⟩ := (split_open j y).mp hy
  obtain ⟨g, hg⟩ := (q_eq ρ).mp he.symm
  have hb : g.right • baseMap hp i.1 (split i x).1 = baseMap hp j.1 (split j y).1 :=
    congrArg Prod.fst hg
  have hv : embed g.left.toAdd + permute (ρ g.right) (fibreMap i.2 (split i x).2) =
      fibreMap j.2 (split j y).2 := congrArg Prod.snd hg
  have hdim := fibre_height hy₂
  rw [← hv, height_translate] at hdim
  obtain ⟨h₁, b⟩ := base_bound hp hx₁ hy₁ hb
  obtain ⟨h₂, c⟩ := fibre_bound hx₂
  rw [hdim] at h₂ c
  unfold dim
  by_contra! h
  have hin := (split_open i x).mpr ⟨b (by omega), c (by omega)⟩
  exact (mem_ball.mp hin).ne (mem_sphere.mp hx)

end TopologyByExample.TwistedTorus
