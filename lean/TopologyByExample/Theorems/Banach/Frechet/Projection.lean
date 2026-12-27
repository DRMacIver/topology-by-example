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

variable {A E : Type*} [MetricSpace A] [MetricSpace E] [AddCommGroup E] [Module ℝ E]
  [IsTopologicalAddGroup E] [ContinuousSMul ℝ E]
  {U : Set ((A × (ℕ → E)) × A × (ℕ → E))} (c : Control U)

local notation "Seqs" => (ℕ → E)

/-- Interleave the two streams while keeping the metric parameter fixed. -/
def paramPath (n : ℕ) (t : ℝ) : (A × Seqs) × Seqs ≃ₜ A × Seqs :=
  (Homeomorph.prodAssoc ..).trans ((Homeomorph.refl _).prodCongr (path n t))

theorem paramPath_end (n : ℕ) : paramPath (A := A) (E := E) n 1 = paramPath (n + 1) 0 := by
  simp only [paramPath, path_end]

theorem continuous_paramPath (n : ℕ) :
    Continuous fun p : ℝ × (A × Seqs) × Seqs ↦ paramPath n p.1 p.2 :=
  (continuous_fst.comp (continuous_fst.comp continuous_snd)).prodMk
    ((continuous_path n).comp (continuous_fst.prodMk
      ((continuous_snd.comp (continuous_fst.comp continuous_snd)).prodMk
        (continuous_snd.comp continuous_snd))))

theorem continuous_paramPath_symm (n : ℕ) :
    Continuous fun p : ℝ × A × Seqs ↦ (paramPath n p.1).symm p.2 := by
  have hc : Continuous fun p : ℝ × A × Seqs ↦ (path n p.1).symm p.2.2 :=
    (continuous_path_symm n).comp (continuous_fst.prodMk (continuous_snd.comp continuous_snd))
  exact ((continuous_fst.comp continuous_snd).prodMk hc.fst).prodMk hc.snd

/-- The homeomorphism selected by the leading coordinates of the point. -/
def chosen (x : A × Seqs) : (A × Seqs) × Seqs ≃ₜ A × Seqs :=
  paramPath (c.stage x) (c.param (c.stage x) x)

theorem chosen_eq {x y : A × Seqs} (h : prefixOf (c.stage x) y = prefixOf (c.stage x) x) :
    c.chosen y = c.chosen x := by
  obtain ⟨hs, hp⟩ := c.stage_of_prefix_eq h
  rw [chosen, chosen, hs, hp]

theorem continuous_chosen :
    Continuous fun u : (A × Seqs) × Seqs ↦ c.chosen u.1 u := by
  refine (c.locallyFinite_piece.preimage_continuous continuous_fst).continuous
    (by rw [← preimage_iUnion, pieces_cover, preimage_univ])
    (fun i ↦ (c.isClosed_piece i).preimage continuous_fst) fun n ↦ ?_
  refine ((continuous_paramPath n).comp
    (((c.continuous_param n).comp continuous_fst).prodMk continuous_id)).continuousOn.congr ?_
  intro u hu
  exact congrArg (fun e : (A × Seqs) × Seqs ≃ₜ A × Seqs ↦ e u)
    (c.glue paramPath paramPath_end (show u.1 ∈ c.piece n from hu))

theorem continuous_chosen_symm :
    Continuous fun x : A × Seqs ↦ (c.chosen x).symm x := by
  refine c.locallyFinite_piece.continuous c.pieces_cover c.isClosed_piece fun n ↦ ?_
  refine ((continuous_paramPath_symm n).comp
    ((c.continuous_param n).prodMk continuous_id)).continuousOn.congr ?_
  intro x hx
  exact congrArg (fun e : (A × Seqs) × Seqs ≃ₜ A × Seqs ↦ e.symm x)
    (c.glue paramPath paramPath_end hx)

theorem prefix_chosen (u : (A × Seqs) × Seqs) :
    prefixOf (c.stage u.1) (c.chosen u.1 u) = prefixOf (c.stage u.1) u.1 :=
  Prod.ext rfl <| funext fun i ↦ path_prefix _ _ (u.1.2, u.2) i.isLt

theorem prefix_chosen_symm (x : A × Seqs) :
    prefixOf (c.stage x) ((c.chosen x).symm x).1 = prefixOf (c.stage x) x :=
  Prod.ext rfl <| funext fun i ↦ path_symm_prefix _ _ x.2 i.isLt

/-- A controlled approximation to the first projection. The same rule
selects the inverse, since the path preserves the controlling prefix. -/
def approximation : (A × Seqs) × Seqs ≃ₜ A × Seqs where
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

theorem close_approximation (u : (A × Seqs) × Seqs) : (u.1, c.approximation u) ∈ U :=
  c.close _ _ _ (zero_lt_one.trans_le (c.stage_le u.1)) (c.prefix_chosen u)

end Frechet.Control

open Frechet

/-- The projection forgetting a sequence-valued factor can be approximated
by homeomorphisms when a second copy remains. -/
theorem isNearHomeomorphism_fst_sequences (A E : Type*) [MetricSpace A] [MetricSpace E]
    [AddCommGroup E] [Module ℝ E] [IsTopologicalAddGroup E] [ContinuousSMul ℝ E] :
    IsNearHomeomorphism (@Prod.fst (A × (ℕ → E)) (ℕ → E)) := by
  intro U ho hd
  obtain ⟨c⟩ := Control.nonempty ho hd
  exact ⟨c.approximation, c.close_approximation⟩

/-- The approximation of the projection may depend on a metric parameter. -/
theorem isNearHomeomorphism_fst_param (A : Type*) [MetricSpace A] :
    IsNearHomeomorphism (@Prod.fst (A × Lines) Lines) :=
  isNearHomeomorphism_fst_sequences A ℝ

/-- Project away a copy of the countable real power when another such
factor remains. -/
theorem isNearHomeomorphism_fst_factor {A X Y : Type*} [MetricSpace A]
    [TopologicalSpace X] [TopologicalSpace Y] (e : X ≃ₜ A × Lines) (f : Y ≃ₜ Lines) :
    IsNearHomeomorphism (@Prod.fst X Y) := by
  intro U ho hd
  let g : (A × Lines) × A × Lines → X × X := fun p ↦ (e.symm p.1, e.symm p.2)
  obtain ⟨h, hh⟩ := isNearHomeomorphism_fst_param A (g ⁻¹' U)
    (ho.preimage (by unfold g; fun_prop)) (fun y ↦ hd (e.symm y))
  refine ⟨((e.prodCongr f).trans h).trans e.symm, fun x ↦ ?_⟩
  have hx : (e.symm (e x.1), e.symm (h (e x.1, f x.2))) ∈ U := hh (e x.1, f x.2)
  rw [Homeomorph.symm_apply_apply] at hx
  exact hx

/-- Project along a factor homeomorphic to the countable real power. -/
theorem isNearHomeomorphism_fst {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]
    (e : X ≃ₜ Lines) (f : Y ≃ₜ Lines) : IsNearHomeomorphism (@Prod.fst X Y) :=
  isNearHomeomorphism_fst_factor (e.trans (Homeomorph.uniqueProd Unit Lines).symm) f

/-- The projection of a product of two copies of the countable real power
is a near-homeomorphism. -/
theorem isNearHomeomorphism_fst_lines : IsNearHomeomorphism (@Prod.fst Lines Lines) :=
  isNearHomeomorphism_fst (.refl _) (.refl _)

end TopologyByExample.Banach
