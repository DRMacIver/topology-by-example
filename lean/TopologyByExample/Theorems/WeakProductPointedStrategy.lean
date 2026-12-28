/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.WeakProductSchedule

/-!
# Proximal play with a prescribed distinguished limit

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.WeakProduct

namespace Games

variable {Y : Type} [t : TopologicalSpace Y]

/-- A strategy which forces convergence to p whenever p itself is
a common point of the balls. -/
def Preserves (p : Y) (D : (n : ℕ) → (Fin n → Y) → Set (Y × Y)) : Prop :=
  ∀ s : ℕ → Y, (∀ n, (s n, s (n + 1)) ∈ D n (past s n)) →
    ∀ z, (∀ n, (s n, z) ∈ D n (past s n)) →
      ∃ y, Tendsto s atTop (𝓝 y) ∧ (z = p → y = p)

theorem pointed (p : Y) (h : ProximalSpace Y) :
    ∃ u : UniformSpace Y, u.toTopologicalSpace = t ∧
      ∃ D : (n : ℕ) → (Fin n → Y) → Set (Y × Y),
        (∀ n s, D n s ∈ @uniformity Y u) ∧ Preserves p D := by
  obtain ⟨U, hu, hw⟩ := (ProximalSpace.wSpace (h := h)).out p
  obtain ⟨u, he, D, hd, hz⟩ := h.out
  subst t
  let V (n : ℕ) (a : Fin n → Y) := {q : Y × Y | q.2 = p → q.1 ∈ U n a}
  have hv (n a) : V n a ∈ uniformity Y := by
    obtain ⟨E, hm, hs⟩ := mem_comap.mp
      (show U n a ∈ (uniformity Y).comap (Prod.mk p) by
        rw [← nhds_eq_comap_uniformity]
        exact hu n a)
    refine mem_of_superset (show Prod.swap ⁻¹' E ∈ uniformity Y from symm_le_uniformity hm) ?_
    rintro ⟨x, y⟩ hxy hy
    change y = p at hy
    subst y
    exact hs hxy
  refine ⟨u, rfl, fun n a ↦ D n a ∩ V n a, fun _ _ ↦ inter_mem (hd _ _) (hv _ _), ?_⟩
  intro s hs z hsz
  by_cases he : z = p
  · exact ⟨p, hw s (fun n ↦ (hsz n).2 he), fun _ ↦ rfl⟩
  obtain ⟨y, hy⟩ := hz s (fun n ↦ (hs n).1) z (fun n ↦ (hsz n).1)
  exact ⟨y, hy, fun h ↦ (he h).elim⟩

end Games

end TopologyByExample.WeakProduct
