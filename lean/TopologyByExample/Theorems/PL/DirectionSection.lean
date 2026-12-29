/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PL.Directions
public import Mathlib.Topology.Order.Compact
public import Mathlib.Topology.Instances.Real.Lemmas

/-!
# Compact sections of cones of chain weights

Nonnegativity, the support condition and comparability of positive
coordinates are closed conditions. Bounding the total mass bounds every
coordinate.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology TopologyByExample.McCord

namespace TopologyByExample.PL.Directions

variable {P : Type*} [PartialOrder P] {s : Set P}

/-- All nonzero weights lie in the specified subset. -/
def Over (x : Directions s) (t : Set P) : Prop := ∀ ⦃i⦄, 0 < x.wt i → i ∈ t

theorem isClosed_over (t : Set P) : IsClosed {x : Directions s | x.Over t} := by
  refine isClosed_of_closure_subset fun x hx i hi ↦ ?_
  by_contra hn
  have hs : {y : Directions s | y.Over t} ⊆ {y | y.wt i ≤ 0} :=
    fun _ hy ↦ not_lt.mp fun hp ↦ hn (hy hp)
  exact hi.not_ge (closure_minimal hs (isClosed_le (continuous_wt _) continuous_const) hx)

theorem isClosedEmbedding_wt : IsClosedEmbedding (wt : Directions s → (P → ℝ)) := by
  let S := {w : P → ℝ | ChainMass w ∧ ∀ ⦃i⦄, 0 < w i → i ∈ s}
  suffices hs : IsClosed S from hs.isClosedEmbedding_subtypeVal
  refine isClosed_of_closure_subset fun w hw ↦ ⟨⟨fun i ↦ ?_, fun i j hi hj ↦ ?_⟩, ?_⟩
  · have h : S ⊆ {f | 0 ≤ f i} := fun _ hf ↦ hf.1.nonneg _
    exact closure_minimal h (isClosed_le continuous_const (continuous_apply _)) hw
  · by_contra hn
    have h : S ⊆ {f | 0 < f i ∧ 0 < f j}ᶜ :=
      fun _ hf hh ↦ hn (hf.1.comparable hh.1 hh.2)
    have ho : IsOpen {f : P → ℝ | 0 < f i ∧ 0 < f j} :=
      (isOpen_lt continuous_const (continuous_apply _)).inter
        (isOpen_lt continuous_const (continuous_apply _))
    exact closure_minimal h ho.isClosed_compl hw ⟨hi, hj⟩
  · intro i hi
    by_contra hn
    have h : S ⊆ {f | f i ≤ 0} := fun _ hf ↦ not_lt.mp fun h ↦ hn (hf.2 h)
    exact hi.not_ge (closure_minimal h (isClosed_le (continuous_apply _) continuous_const) hw)

variable [Fintype P]

theorem isCompact_mass_le (r : ℝ) : IsCompact {x : Directions s | x.mass ≤ r} := by
  have hc := isClosedEmbedding_wt (s := s) |>.isCompact_preimage
    (isCompact_Icc (a := (0 : P → ℝ)) (b := fun _ ↦ r))
  exact hc.of_isClosed_subset (isClosed_le continuous_mass continuous_const)
    fun x hx ↦ ⟨x.nonneg, fun i ↦ (x.wt_le_mass i).trans hx⟩

/-- Chain weights of total mass one. -/
def level (s : Set P) : Set (Directions s) := {x | x.mass = 1}

instance (s : Set P) : CompactSpace (level s) :=
  isCompact_iff_compactSpace.mp ((isCompact_mass_le 1).of_isClosed_subset
    (isClosed_eq continuous_mass continuous_const) fun _ h ↦ le_of_eq h)

/-- A subspace of the unit section supported on a second set. -/
def part (s t : Set P) : Set (level s) := {x | x.val.Over t}

instance (s t : Set P) : CompactSpace (part s t) :=
  isCompact_iff_compactSpace.mp
    (((isClosed_over (s := s) t).preimage continuous_subtypeVal).isCompact)

theorem level_mass (x : level s) : x.val.mass = 1 := x.property

/-- Project radially onto the unit section. -/
def project (x : Directions s) (h : 0 < x.mass) : level s :=
  ⟨x.scale _ (inv_nonneg.mpr h.le),
    show (x.scale _ (inv_nonneg.mpr h.le)).mass = 1 by
      rw [mass_scale, inv_mul_cancel₀ h.ne']⟩

theorem project_wt (x : Directions s) (h : 0 < x.mass) (i : P) :
    (x.project h).val.wt i = x.mass⁻¹ * x.wt i := rfl

theorem scale_project (x : Directions s) (h : 0 < x.mass) :
    (x.project h).val.scale x.mass h.le = x := by
  ext i
  rw [scale_wt, project_wt, mul_inv_cancel_left₀ h.ne']

theorem project_scale (x : level s) {a : ℝ} (ha : 0 < a)
    (h : 0 < (x.val.scale a ha.le).mass) : (x.val.scale a ha.le).project h = x := by
  apply Subtype.ext
  ext i
  rw [project_wt, mass_scale, level_mass, mul_one, scale_wt, inv_mul_cancel_left₀ ha.ne']

theorem continuous_project {Z : Type*} [TopologicalSpace Z] {x : Z → Directions s}
    (hx : Continuous x) (h : ∀ z, 0 < (x z).mass) :
    Continuous fun z ↦ (x z).project (h z) :=
  Continuous.subtype_mk (continuous_scale
    ((continuous_mass.comp hx).inv₀ fun z ↦ (h z).ne') hx fun z ↦ inv_nonneg.mpr (h z).le) _

end TopologyByExample.PL.Directions
