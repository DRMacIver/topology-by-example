/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.WeakMoreCoordinates
public import TopologyByExample.Spaces.WeakMoreSlots

/-!
# Faithful reindexing on equal-activity coordinates

The permutation acts on tuples by precomposition. Single changes separate
different permutations.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.WeakProduct.Switch

namespace Coordinates

variable {I D G : Type} {L : Set I} (c : Coordinates L D) [One G]

/-- Precompose a tuple by the extended permutation. -/
def rearrange (e : Equiv.Perm D) (x : Mixed G L) : Mixed G L :=
  ⟨x.val ∘ c.extend e, ((supp_finite x).preimage (c.extend e).injective.injOn).subset
    fun i hi he ↦ hi (he.trans (c.same_base e i))⟩

theorem undo (e : Equiv.Perm D) : Function.LeftInverse
    (c.rearrange (G := G) e.symm) (c.rearrange e) := by
  intro x
  exact Subtype.ext (funext fun i ↦ congrArg x.val ((c.extend e).apply_symm_apply i))

variable [TopologicalSpace G]

theorem continuous_rearrange (e : Equiv.Perm D) :
    Continuous (c.rearrange (G := G) e) :=
  (continuous_pi fun i ↦ continuous_coord (b := base G L) (c.extend e i)).subtype_mk _

variable (G) in
/-- The homeomorphism induced by reindexing. -/
def perm (e : Equiv.Perm D) : Mixed G L ≃ₜ Mixed G L where
  toFun := c.rearrange e
  invFun := c.rearrange e.symm
  left_inv := c.undo e
  right_inv := c.undo e.symm
  continuous_toFun := c.continuous_rearrange e
  continuous_invFun := c.continuous_rearrange e.symm

theorem perm_at (e : Equiv.Perm D) (x : Mixed G L) (p : D) :
    (c.perm G e x).val (c.index p) = x.val (c.index (e p)) :=
  congrArg x.val (c.on_index e p)

theorem perm_off (e : Equiv.Perm D) (x : Mixed G L) {i : I} (h : i ∉ range c.index) :
    (c.perm G e x).val i = x.val i := congrArg x.val (c.off_range e h)

theorem perm_moved (e : Equiv.Perm D) (x : Mixed G L) (p : D) :
    c.perm G e x ∈ moved G L (c.index p) ↔ x ∈ moved G L (c.index (e p)) := by
  change active _ ≠ _ ↔ active _ ≠ _
  rw [c.perm_at, c.same p (e p)]

theorem perm_injective : Function.Injective (c.perm G) := by
  intro e f hef
  ext p
  let hf := finite_singleton (c.index (e p))
  have hm : c.perm G e (flipped G L hf) ∈ moved G L (c.index p) :=
    (c.perm_moved _ _ _).mpr ((flipped_moved hf).mpr (mem_singleton _))
  rw [hef, c.perm_moved, flipped_moved] at hm
  exact c.index.injective (mem_singleton_iff.mp hm).symm

theorem perm_refl : c.perm G (Equiv.refl D) = Homeomorph.refl _ := by
  apply Homeomorph.ext
  intro x
  apply Subtype.ext
  funext i
  by_cases hi : i ∈ range c.index
  · obtain ⟨p, rfl⟩ := hi
    exact c.perm_at _ _ _
  exact c.perm_off _ _ hi

theorem perm_trans (e f : Equiv.Perm D) :
    (c.perm G e).trans (c.perm G f) = c.perm G (f.trans e) := by
  apply Homeomorph.ext
  intro x
  apply Subtype.ext
  funext i
  change (c.perm G f (c.perm G e x)).val i = _
  by_cases hi : i ∈ range c.index
  · obtain ⟨p, rfl⟩ := hi
    rw [c.perm_at, c.perm_at, c.perm_at]
    rfl
  rw [c.perm_off _ _ hi, c.perm_off _ _ hi, c.perm_off _ _ hi]

end Coordinates

end TopologyByExample.WeakProduct.Switch
