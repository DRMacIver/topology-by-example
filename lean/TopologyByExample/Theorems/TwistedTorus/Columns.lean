/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.TwistedTorus.BaseCells
public import TopologyByExample.Theorems.TwistedTorus.FibreCells
public import TopologyByExample.Theorems.TwistedTorus.Orbit

/-!
# Product disks over the lifted base cells

The maximum norm makes the unit disk in a sum of dimensions the
product of the two unit disks. Combine a chosen lifted base disk
with a lifted cube slice and then project to the bundle.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.TwistedTorus

open Set Topology Metric

/-- A base cell and a fibre-cell label. -/
abbrev Index (X ι : Type) [TopologicalSpace X] [CWComplex (univ : Set X)] [Fintype ι] :=
  BaseCell X × Label ι

variable {Γ U X ι : Type} [Group Γ] [TopologicalSpace U] [TopologicalSpace X]
  [MulAction Γ U] [CWComplex (univ : Set X)] [Fintype ι] {p : U → X}

/-- Dimension of the product cell. -/
def dim (i : Index X ι) : ℕ := i.1.1 + fibreDim i.2

/-- Split disk coordinates into base and fibre coordinates. -/
def split (i : Index X ι) :
    (Fin (dim i) → ℝ) ≃ᵢ (Fin i.1.1 → ℝ) × (Fin (fibreDim i.2) → ℝ) :=
  (Fin.appendIsometry _ _).symm

private theorem split_dist (i : Index X ι) (x : Fin (dim i) → ℝ) :
    dist x 0 = max (dist (split i x).1 0) (dist (split i x).2 0) := by
  rw [← (split i).dist_eq x 0, Prod.dist_eq]
  rfl

theorem split_open (i : Index X ι) (x : Fin (dim i) → ℝ) :
    x ∈ ball 0 1 ↔ (split i x).1 ∈ ball 0 1 ∧ (split i x).2 ∈ ball 0 1 := by
  simp only [mem_ball, split_dist, max_lt_iff]

theorem split_closed (i : Index X ι) (x : Fin (dim i) → ℝ) :
    x ∈ closedBall 0 1 ↔
      (split i x).1 ∈ closedBall 0 1 ∧ (split i x).2 ∈ closedBall 0 1 := by
  simp only [mem_closedBall, split_dist, max_le_iff]

variable (ρ : Γ →* Equiv.Perm ι) (hp : IsQuotientCoveringMap p Γ)

/-- Lift of a product cell. -/
def liftCell (i : Index X ι) (x : Fin (dim i) → ℝ) : U × Plane ι :=
  (baseMap hp i.1 (split i x).1, fibreMap i.2 (split i x).2)

/-- Characteristic map of a product cell. -/
def param (i : Index X ι) : (Fin (dim i) → ℝ) → Bundle ρ U := q ρ ∘ liftCell hp i

theorem param_cont (i : Index X ι) : ContinuousOn (param ρ hp i) (closedBall 0 1) := by
  have hs := (split i).continuous
  refine (q_continuous ρ).comp_continuousOn (ContinuousOn.prodMk ?_ ?_)
  · exact (base_cont hp i.1).comp hs.fst.continuousOn fun x hx ↦ ((split_closed i x).mp hx).1
  · exact ((fibre_cont i.2).comp hs.snd).continuousOn

theorem param_onto (z : Bundle ρ U) :
    ∃ i x, x ∈ ball 0 1 ∧ param ρ hp i x = z := by
  obtain ⟨⟨u, v⟩, rfl⟩ := q_surjective ρ z
  obtain ⟨b, x, hx, g, hg⟩ := base_onto hp u
  obtain ⟨c, y, hy, n, hn⟩ := fibre_onto (permute (ρ g) v)
  let i : Index X ι := (b, c)
  refine ⟨i, (split i).symm (x, y), ?_, ?_⟩
  · rw [split_open, IsometryEquiv.apply_symm_apply]
    exact ⟨hx, hy⟩
  · simp only [param, Function.comp_apply, liftCell, IsometryEquiv.apply_symm_apply]
    exact (q_eq ρ).mpr ⟨⟨Multiplicative.ofAdd n, g⟩, Prod.ext hg hn⟩

end TopologyByExample.TwistedTorus
