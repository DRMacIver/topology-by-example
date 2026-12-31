/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.FiveLetters.Powers
public import TopologyByExample.Spaces.FiveLetters.Bundle
public import TopologyByExample.Spaces.Octagon.SurfaceCharts

/-!
# The fibre of the bundle

The ten surface factors give a closed twenty-dimensional manifold
of Euler characteristic 1024. Its product cell dimensions are
invariant under monodromy.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.FiveLetters

open CWComplexes CWOctagon

/-- Number the ten triples. -/
def numbering : Fin 10 ≃ Triple := (Fintype.equivFinOfCardEq card_triple).symm

/-- Reindex the product by triples. -/
def reindex : (Fin 10 → Surface) ≃ₜ Fibre :=
  Homeomorph.piCongrLeft (Y := fun _ ↦ Surface) numbering

/-- Dimension of a product cell. -/
def degree (y : Fibre) : ℕ := ∑ s : Triple, Surface.degree (y s)

theorem fibre_paved : Paved degree := by
  have h := (power_paved Surface.paved 10).homeo reindex
  have he : (fun y : Fin 10 → Surface ↦ ∑ i, Surface.degree (y i)) ∘ reindex.symm = degree :=
    funext fun y ↦ numbering.sum_comp (fun s ↦ Surface.degree (y s))
  rwa [he] at h

theorem degree_invariant (g : BaseGroup) (y : Fibre) : degree (g • y) = degree y := by
  unfold degree
  rw [← Equiv.sum_comp (blocks (action g))]
  simp only [fibre_smul, change_degree]

theorem fibre_euler : HasEuler Fibre 1024 := by
  have := Surface.cw
  exact HasEulerOver.of_homeomorph reindex.symm (power_euler Surface.euler 10)

theorem fibre_chart (y : Fibre) : Chart 20 y := by
  obtain ⟨z, rfl⟩ := reindex.surjective y
  exact (power_chart Surface.chart 10 z).map reindex

end TopologyByExample.FiveLetters
