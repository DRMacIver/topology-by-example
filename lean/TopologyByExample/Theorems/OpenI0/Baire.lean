/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module


public import TopologyByExample.Theorems.OpenI0.Data
import Mathlib.Topology.Baire.LocallyCompactRegular

/-!
# Uniform number of terms on a cylinder

Baire category yields fixed bounds on the number and size of coefficients.
The open set it gives allows arbitrary variation outside finitely many
coordinates. The same argument later localizes the positions of the atoms.


This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

open Filter Set Topology

namespace TopologyByExample.OpenI0

noncomputable section


open Metric

variable {E : Set ℤ} {m : ℕ} {K : ℝ} {P : Set (Fin m → Circle)}

theorem Raw.interior (h : Raw E) :
    ∃ m : ℕ, ∃ K ≥ (0 : ℝ), (_root_.interior (good E m K univ)).Nonempty := by
  let G (i : ℕ × ℕ) := good E i.1 i.2 univ
  have : CompactSpace Disk := isCompact_iff_compactSpace.mp (isCompact_closedBall _ _)
  have : Nonempty Disk := ⟨0, disk_mem (by simp)⟩
  have hall : ⋃ i, G i = univ := by
    refine eq_univ_of_forall fun f ↦ ?_
    obtain ⟨k, c, z, he⟩ := h (fun n ↦ (f n).val) (fun n ↦ norm_of_disk (f n))
      (1 / 8) (by norm_num)
    obtain ⟨d, hd⟩ := exists_nat_gt (∑ i, ‖c i‖)
    have hc (i) : ‖c i‖ ≤ d :=
      (Finset.single_le_sum (f := fun j ↦ ‖c j‖) (fun _ _ ↦ norm_nonneg _)
        (Finset.mem_univ i)).trans hd.le
    exact mem_iUnion.mpr ⟨(k, d), c, hc, z, mem_univ _, he⟩
  obtain ⟨i, hi⟩ := nonempty_interior_of_iUnion_of_closed
    (f := G) (fun i ↦ good_closed isClosed_univ) hall
  exact ⟨i.1, i.2, Nat.cast_nonneg _, hi⟩

theorem finite_coordinates (hn : (interior (good E m K P)).Nonempty) :
    ∃ F : Finset E, ∃ g : E → Disk,
      ∀ f : E → Disk, (∀ n ∈ F, f n = g n) → f ∈ good E m K P := by
  obtain ⟨g, hg⟩ := hn
  obtain ⟨F, U, hu, hs⟩ := isOpen_pi_iff.mp isOpen_interior _ hg
  refine ⟨F, g, fun f hf ↦ interior_subset (hs ?_)⟩
  intro n hn
  rw [hf n hn]
  exact (hu n hn).2

end
end TopologyByExample.OpenI0
