/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Banach.Frechet.Paths
public import TopologyByExample.Theorems.Banach.Frechet.Stages

/-!
# Approximating a product projection by homeomorphisms

The error may depend on the point in the target. In particular we can
control distance simultaneously in several metrics inducing the topology.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set

namespace TopologyByExample.Banach

/-- Approximation by homeomorphisms to within every open neighbourhood
of the diagonal of the target. -/
def IsNearHomeomorphism {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]
    (f : X → Y) : Prop :=
  ∀ U : Set (Y × Y), IsOpen U → (∀ y, (y, y) ∈ U) →
    ∃ h : X ≃ₜ Y, ∀ x, (f x, h x) ∈ U

namespace Frechet.Control

variable {U : Set (Lines × Lines)} (c : Control U)

/-- The homeomorphism selected by the leading coordinates of the point. -/
def chosen (x : Lines) : Lines × Lines ≃ₜ Lines :=
  path (c.stage x) (c.param (c.stage x) x)

theorem chosen_eq {x y : Lines} (h : prefixOf (c.stage x) y = prefixOf (c.stage x) x) :
    c.chosen y = c.chosen x := by
  obtain ⟨hs, hp⟩ := c.stage_of_prefix_eq h
  rw [chosen, chosen, hs, hp]

theorem continuous_chosen :
    Continuous fun u : Lines × Lines ↦ c.chosen u.1 u := by
  refine (c.locallyFinite_piece.preimage_continuous continuous_fst).continuous
    (by rw [← preimage_iUnion, pieces_cover, preimage_univ])
    (fun i ↦ (c.isClosed_piece i).preimage continuous_fst) fun n ↦ ?_
  refine ((continuous_path n).comp
    (((c.continuous_param n).comp continuous_fst).prodMk continuous_id)).continuousOn.congr ?_
  intro u hu
  exact congrArg (fun e : Lines × Lines ≃ₜ Lines ↦ e u)
    (c.glue path path_end (show u.1 ∈ c.piece n from hu))

theorem continuous_chosen_symm :
    Continuous fun x : Lines ↦ (c.chosen x).symm x := by
  refine c.locallyFinite_piece.continuous c.pieces_cover c.isClosed_piece fun n ↦ ?_
  refine ((continuous_path_symm n).comp
    ((c.continuous_param n).prodMk continuous_id)).continuousOn.congr ?_
  intro x hx
  exact congrArg (fun e : Lines × Lines ≃ₜ Lines ↦ e.symm x) (c.glue path path_end hx)

theorem prefix_chosen (u : Lines × Lines) :
    prefixOf (c.stage u.1) (c.chosen u.1 u) = prefixOf (c.stage u.1) u.1 :=
  funext fun i ↦ path_prefix _ _ u i.isLt

theorem prefix_chosen_symm (x : Lines) :
    prefixOf (c.stage x) ((c.chosen x).symm x).1 = prefixOf (c.stage x) x :=
  funext fun i ↦ path_symm_prefix _ _ x i.isLt

/-- A controlled approximation to the first projection. The same rule
selects the inverse, since the path preserves the controlling prefix. -/
def approximation : Lines × Lines ≃ₜ Lines where
  toFun u := c.chosen u.1 u
  invFun x := (c.chosen x).symm x
  left_inv u := by
    change (c.chosen (c.chosen u.1 u)).symm (c.chosen u.1 u) = u
    rw [c.chosen_eq (c.prefix_chosen u), Homeomorph.symm_apply_apply]
  right_inv x := by
    change c.chosen ((c.chosen x).symm x).1 ((c.chosen x).symm x) = x
    rw [c.chosen_eq (c.prefix_chosen_symm x), Homeomorph.apply_symm_apply]
  continuous_toFun := c.continuous_chosen
  continuous_invFun := c.continuous_chosen_symm

theorem close_approximation (u : Lines × Lines) : (u.1, c.approximation u) ∈ U :=
  c.close _ _ _ (zero_lt_one.trans_le (c.stage_le u.1)) (c.prefix_chosen u)

end Frechet.Control

open Frechet

/-- The projection of a product of two copies of the countable real power
is a near-homeomorphism. -/
theorem isNearHomeomorphism_fst_lines : IsNearHomeomorphism (@Prod.fst Lines Lines) := by
  intro U ho hd
  obtain ⟨c⟩ := Control.nonempty ho hd
  exact ⟨c.approximation, c.close_approximation⟩

/-- Project along a factor homeomorphic to the countable real power. -/
theorem isNearHomeomorphism_fst {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]
    (e : X ≃ₜ Lines) (f : Y ≃ₜ Lines) : IsNearHomeomorphism (@Prod.fst X Y) := by
  intro U ho hd
  let g : Lines × Lines → X × X := fun p ↦ (e.symm p.1, e.symm p.2)
  obtain ⟨h, hh⟩ := isNearHomeomorphism_fst_lines (g ⁻¹' U)
    (ho.preimage (by unfold g; fun_prop)) (fun y ↦ hd (e.symm y))
  refine ⟨((e.prodCongr f).trans h).trans e.symm, fun x ↦ ?_⟩
  have hx : (e.symm (e x.1), e.symm (h (e x.1, f x.2))) ∈ U := hh (e x.1, f x.2)
  rw [Homeomorph.symm_apply_apply] at hx
  exact hx

end TopologyByExample.Banach
