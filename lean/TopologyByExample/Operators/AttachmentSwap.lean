/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Operators.ArclessAttachmentBase
import Mathlib.Topology.Homeomorph.Lemmas

/-!
# Swapping two identical attached copies

When two leaves have the same root and attachment point, transposing their coordinates
preserves the attachment equations. This involution of the ambient product therefore
restricts to a homeomorphism of the attachment. It moves every nonroot point of either
of the two copies.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

namespace TopologyByExample.ArclessAttachment

/-- Two identical pointed copies attached at the same point prevent rigidity. -/
public theorem not_rigid_of_repeat {X T : Type*} [TopologicalSpace X] [TopologicalSpace T]
    [Nontrivial T] (d : ℕ → X) (r : ℕ → T) {n m : ℕ} (hne : n ≠ m)
    (hd : d n = d m) (hr : r n = r m) : ¬RigidSpace (Space d r) := by
  let σ := Equiv.swap n m
  have hs (i : ℕ) : d (σ i) = d i ∧ r (σ i) = r i := by
    by_cases hi : i = n
    · rw [hi, show σ n = m from Equiv.swap_apply_left n m]
      exact ⟨hd.symm, hr.symm⟩
    by_cases hj : i = m
    · rw [hj, show σ m = n from Equiv.swap_apply_right n m]
      exact ⟨hd, hr⟩
    rw [show σ i = i from Equiv.swap_apply_of_ne_of_ne hi hj]
    exact ⟨rfl, rfl⟩
  let F : X × (ℕ → T) ≃ₜ X × (ℕ → T) :=
    (Homeomorph.refl X).prodCongr (Homeomorph.piCongrLeft (Y := fun _ ↦ T) σ).symm
  have hF (z : X × (ℕ → T)) : F (F z) = z :=
    Prod.ext rfl (funext fun i ↦ congrArg z.2 (Equiv.swap_apply_self n m i))
  have hg (z : X × (ℕ → T)) (hz : Good d r z) : Good d r (F z) := by
    intro i hi
    obtain ⟨hx, hy⟩ := hz (σ i) (fun he ↦ hi (he.trans (hs i).2))
    exact ⟨hx.trans (hs i).1, fun j hj ↦ (hy (σ j) (σ.injective.ne hj)).trans (hs j).2⟩
  have hiff (z : X × (ℕ → T)) : Good d r z ↔ Good d r (F z) :=
    ⟨hg z, fun hz ↦ hF z ▸ hg (F z) hz⟩
  intro h
  obtain ⟨t, ht⟩ := exists_ne (r n)
  have he := congrArg (fun e : Space d r ≃ₜ Space d r ↦ (e (leaf d r n t)).val.2 n)
    (h.out (F.subtype hiff))
  change (leaf d r n t).val.2 (Equiv.swap n m n) = (leaf d r n t).val.2 n at he
  rw [Equiv.swap_apply_left, leaf_other d r hne.symm, leaf_self, ← hr] at he
  exact ht he.symm

end TopologyByExample.ArclessAttachment
