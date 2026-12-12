/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Solutions.TreeLike.NaturalExtension

/-!
# Hereditary indecomposability from nesting under iterates

The projection argument in P. Minc, *A hereditarily indecomposable tree-like continuum
without the fixed point property*, Proposition 2.9, can be separated from the geometry
of the arcs. To detect two incomparable intersecting subcontinua it suffices to project
them to a common level. It then suffices to rule out their realization as images of
intersecting subcontinua under a suitable iterate of the bonding map.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

open Set Function Topology TopologicalSpace
open TopologyByExample.TreeLike

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0502

open Opit1GeneralContinuaAlgCp

variable {X : Type} [TopologicalSpace X]

/-- It suffices to check that intersecting subcontinua are nested. -/
theorem hereditary_of_nested (hX : IsContinuum X)
    (h : ∀ A B : Set X, IsCompact A → IsConnected A → IsCompact B → IsConnected B →
      (A ∩ B).Nonempty → A ⊆ B ∨ B ⊆ A) : IsHereditarilyIndecomposable X := by
  have : T2Space X := hX.2.2.2
  refine ⟨hX, fun K hc hk hn => ⟨⟨nontrivial_coe_sort.mpr hn, isCompact_iff_compactSpace.mp hc,
    isConnected_iff_connectedSpace.mp hk, inferInstance⟩, ?_⟩⟩
  rintro ⟨_, A, B, ha, hca, na, hb, hcb, nb, hab⟩
  have : ConnectedSpace K := isConnected_iff_connectedSpace.mp hk
  obtain ⟨z, -, hz⟩ := isPreconnected_closed_iff.mp isPreconnected_univ A B
    ha.isClosed hb.isClosed hab.ge (by simpa using hca.nonempty) (by simpa using hcb.nonempty)
  have au : A ⊆ B ∨ B ⊆ A := by
    have hi := h _ _ (ha.image continuous_subtypeVal)
      (hca.image _ continuous_subtypeVal.continuousOn)
      (hb.image continuous_subtypeVal) (hcb.image _ continuous_subtypeVal.continuousOn)
      ⟨z.val, mem_image_of_mem _ hz.1, mem_image_of_mem _ hz.2⟩
    simpa only [image_subset_image_iff Subtype.val_injective] using hi
  rcases au with h | h
  · exact nb ((union_eq_self_of_subset_left h).symm.trans hab)
  · exact na ((union_eq_self_of_subset_right h).symm.trans hab)

variable (f : C(X, X))

/-- Points outside a closed set are separated from it at every sufficiently late level. -/
theorem separate_projection {A : Set (natExt f)} (ha : IsClosed A) {x : natExt f} (hx : x ∉ A) :
    ∃ n, ∀ k ≥ n, proj f k x ∉ proj f k '' A := by
  obtain ⟨n, U, ho, hu, hs⟩ := exists_projection_nhds (X := fun _ => X) (constSys f)
    ha.isOpen_compl (show x ∈ Aᶜ from hx)
  refine ⟨n, fun k hk => ?_⟩
  obtain ⟨V, -, he⟩ := exists_open_preimage_projection (X := fun _ => X) (constSys f) hk ho
  rw [he] at hu hs
  rintro ⟨y, hy, hyx⟩
  exact hs (show proj f k y ∈ V from hyx.symm ▸ (show proj f k x ∈ V from hu)) hy

/-- A projection factors through any later level. -/
theorem image_iterate_projection (A : Set (natExt f)) (k n : ℕ) :
    f^[n] '' (proj f (k + n) '' A) = proj f k '' A := by
  rw [image_image]
  suffices ∀ x, f^[n] (proj f (k+n) x) = proj f k x from by simp [this]
  intro x
  induction n with
  | zero => rfl
  | succ n ih =>
    rw [iterate_succ_apply, ← Nat.add_assoc, proj_succ, ih]

/-- The pair lifts to intersecting subcontinua through every iterate. -/
def CanLift (A B : Set X) : Prop :=
  ∀ n : ℕ, ∃ C D : Set X, IsCompact C ∧ IsConnected C ∧ IsCompact D ∧ IsConnected D ∧
    (C ∩ D).Nonempty ∧ f^[n] '' C = A ∧ f^[n] '' D = B

/-- Nesting for pairs with lifts which themselves lift through every iterate.
The two successive lifting steps allow us first to shrink the height span and
then to test nesting of the projected intervals. -/
def NestedImages : Prop :=
  ∀ A B : Set X, IsCompact A → IsCompact B →
    (∀ n : ℕ, ∃ C D : Set X, IsCompact C ∧ IsConnected C ∧ IsCompact D ∧ IsConnected D ∧
      (C ∩ D).Nonempty ∧ CanLift f C D ∧ f^[n] '' C = A ∧ f^[n] '' D = B) → A ⊆ B ∨ B ⊆ A

/-- The criterion gives hereditary indecomposability of the natural extension. -/
theorem hereditary_natExt (hc : IsContinuum (natExt f)) (hn : NestedImages f) :
    IsHereditarilyIndecomposable (natExt f) := by
  have : T2Space (natExt f) := hc.2.2.2
  apply hereditary_of_nested hc
  rintro A B ha hca hb hcb ⟨z, hz, hz'⟩
  by_contra! h
  obtain ⟨x, hx, hx'⟩ := not_subset.mp h.1
  obtain ⟨y, hy, hy'⟩ := not_subset.mp h.2
  obtain ⟨m, hm⟩ := separate_projection f hb.isClosed hx'
  obtain ⟨n, hnn⟩ := separate_projection f ha.isClosed hy'
  let k := max m n
  have ov (j : ℕ) : (proj f j '' A ∩ proj f j '' B).Nonempty :=
    ⟨_, mem_image_of_mem _ hz, mem_image_of_mem _ hz'⟩
  have can (j : ℕ) : CanLift f (proj f j '' A) (proj f j '' B) := fun i =>
    ⟨_, _, ha.image (proj f (j+i)).continuous, hca.image _ (proj f (j+i)).continuous.continuousOn,
      hb.image (proj f (j+i)).continuous, hcb.image _ (proj f (j+i)).continuous.continuousOn, ov _,
      image_iterate_projection f A j i, image_iterate_projection f B j i⟩
  have H := hn _ _ (ha.image (proj f k).continuous) (hb.image (proj f k).continuous) fun i =>
    ⟨_, _, ha.image (proj f (k+i)).continuous, hca.image _ (proj f (k+i)).continuous.continuousOn,
      hb.image (proj f (k+i)).continuous, hcb.image _ (proj f (k+i)).continuous.continuousOn, ov _,
      can _, image_iterate_projection f A k i, image_iterate_projection f B k i⟩
  rcases H with h | h
  · exact hm k (le_max_left _ _) (h (mem_image_of_mem _ hx))
  · exact hnn k (le_max_right _ _) (h (mem_image_of_mem _ hy))

end TopologyByExample.OpenProblems.Solutions.TbeOp0502
