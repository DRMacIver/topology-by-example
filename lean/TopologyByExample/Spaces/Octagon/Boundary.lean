/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.Octagon.Spine
public import TopologyByExample.Spaces.Octagon.Thirds

/-!
# Attaching the surface to the spine

Both graph copies map to the central graph. Follow each annulus down
its spoke to its core, wind around that core, and return along the same
spoke. The two radial bands use opposite height coordinates.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology
open scoped unitInterval ContinuousMap

namespace TopologyByExample.CWOctagon

open Bridge Thirds

variable {X : Type} [TopologicalSpace X]

/-- A family of maps on the cylinders of a disjoint union. -/
def bands {ι : Type} {A : ι → Type} [∀ i, TopologicalSpace (A i)]
    (f : ∀ i, C(I × A i, X)) : C(I × (Σ i, A i), X) :=
  ⟨fun z ↦ f z.2.1 (z.1, z.2.2), continuous_prod_sigma fun i ↦ (f i).continuous⟩

namespace Surface

/-- Build a map out of the surface from maps on the two graphs and three annuli. -/
def assemble (l r : C(Theta, X)) (u : Fin 3 → C(I × Turn, X))
    (h₀ : ∀ i x, u i (0, x) = l (gamma i x)) (h₁ : ∀ i x, u i (1, x) = r (gamma i x)) :
    C(Surface, X) :=
  desc attach attach l r (bands u) (fun p ↦ h₀ p.1 p.2) (fun p ↦ h₁ p.1 p.2)

theorem assemble_line {l r : C(Theta, X)} {u : Fin 3 → C(I × Turn, X)}
    {h₀ : ∀ i x, u i (0, x) = l (gamma i x)} {h₁ : ∀ i x, u i (1, x) = r (gamma i x)}
    (i : Fin 3) (t : I) (x : Turn) :
    assemble l r u h₀ h₁ (line attach attach t ⟨i, x⟩) = u i (t, x) := by
  erw [assemble, desc_line]
  rfl

end Surface

namespace Spine

variable (p : Fin 3 → ℕ) (q : Fin 3 → ℤ)

/-- The middle band winds q turns along its core. -/
def winding (i : Fin 3) : C(I × Turn, Spine p) :=
  ⟨fun z ↦ core p i (wind (p i) z.2 + turnPath (q i) z.1), by fun_prop⟩

theorem winding_zero (i : Fin 3) (x : Turn) :
    spoke p i (1, x) = winding p q i (0, x) := by
  simp [winding]

theorem winding_one (i : Fin 3) (x : Turn) :
    spoke p i (1, x) = winding p q i (1, x) := by
  simp [winding]

/-- Fold the two collar bands together, with the prescribed winding in between. -/
def annulus (i : Fin 3) : C(I × Turn, Spine p) :=
  paste (spoke p i) (winding p q i) (spoke p i) (winding_zero p q i) (winding_one p q i)

theorem annulus_zero (i : Fin 3) (x : Turn) : annulus p q i (0, x) = graph p (gamma i x) := by
  rw [← lower_zero, annulus, paste_lower, spoke_zero]

theorem annulus_one (i : Fin 3) (x : Turn) : annulus p q i (1, x) = graph p (gamma i x) := by
  rw [← upper_zero, annulus, paste_upper, spoke_zero]

/-- The map whose mapping cylinder is the page. -/
def boundary : C(Surface, Spine p) :=
  Surface.assemble (graph p) (graph p) (annulus p q) (annulus_zero p q) (annulus_one p q)

@[simp] theorem boundary_left (x : Theta) : boundary p q (left x) = graph p x := rfl
@[simp] theorem boundary_right (x : Theta) : boundary p q (right x) = graph p x := rfl

theorem boundary_line (i : Fin 3) (t : I) (x : Turn) :
    boundary p q (line attach attach t ⟨i, x⟩) = annulus p q i (t, x) :=
  Surface.assemble_line _ _ _

@[simp] theorem boundary_lower (i : Fin 3) (t : I) (x : Turn) :
    boundary p q (line attach attach (lower t) ⟨i, x⟩) = spoke p i (t, x) := by
  rw [boundary_line, annulus, paste_lower]

@[simp] theorem boundary_upper (i : Fin 3) (t : I) (x : Turn) :
    boundary p q (line attach attach (upper t) ⟨i, x⟩) = spoke p i (t, x) := by
  rw [boundary_line, annulus, paste_upper]

@[simp] theorem boundary_central (i : Fin 3) (t : I) (x : Turn) :
    boundary p q (line attach attach (central t) ⟨i, x⟩) =
      core p i (wind (p i) x + turnPath (q i) t) := by
  rw [boundary_line, annulus, paste_central]
  rfl

theorem degree_spoke (i : Fin 3) (t : I) (x : Turn) :
    degree p (spoke p i (t, x)) ≤ 1 + circleLevel x := by
  have h (a : Cuffs) : cuffLevel (powers p a) ≤ cuffLevel a := wind_level _ _
  have ht : Tile.intervalLevel t ≤ 1 := by unfold Tile.intervalLevel; split <;> decide
  exact (level_line (fun a ↦ (attach_level a).le) h t ⟨i, x⟩).trans (Nat.add_le_add_right ht _)

theorem degree_boundary (x : Surface) : degree p (boundary p q x) ≤ Surface.degree x := by
  rcases x with _ | _ | ⟨t, i, x⟩
  · exact le_rfl
  · exact le_rfl
  change degree p (boundary p q _) ≤ 1 + circleLevel x
  rw [← line_mid]
  rcases cases_time t.val with ⟨s, hs⟩ | ⟨s, hs⟩ | ⟨s, hs⟩
  · rw [hs, boundary_lower]
    exact degree_spoke _ _ _ _
  · rw [hs, boundary_central]
    exact (circle_level_le _).trans (Nat.le_add_right _ _)
  rw [hs, boundary_upper]
  exact degree_spoke _ _ _ _

theorem boundary_belt (i : Fin 3) :
    hmap (boundary p q) 1 (Surface.belt i) = (p i : ℤ) • e p i := by
  rw [Surface.belt, ← hmap_comp]
  exact graph_alpha _ _

end Spine

end TopologyByExample.CWOctagon
