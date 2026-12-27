/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CellLike.LimitSubset
public import TopologyByExample.Theorems.CellLike.PairedLimits
public import TopologyByExample.Theorems.CellLike.SliceContraction

/-!
# Two projections of a closed relation between the limits

At each stage the prescribed partners of either kind of point
form a closed nonempty set, and these sets are compatible with
bonds. The sections of the relation on the limits are therefore
nonempty on both sides.
This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open scoped unitInterval
open Function

namespace TopologyByExample.CellLike

open Set SequentialInverseLimit Topology TopologicalSpace Poly

namespace Paired

variable {m : ℕ} (D : Paired m)

/-- Coordinatewise relation between two threads. -/
def Related (x : D.X) (y : D.Y) : Prop :=
  ∀ i, Near (x.val i).val (y.val i)

theorem closed_related : IsClosed {z : D.X × D.Y | D.Related z.1 z.2} := by
  simp only [Related, ofPred_forall]
  exact isClosed_iInter fun i ↦ Near.closed
    (continuous_subtypeVal.comp ((projection D.b i).continuous.comp continuous_fst))
    ((projection D.a i).continuous.comp continuous_snd)

theorem exists_full (x : D.X) : ∃ y : D.Y, D.Related x y := by
  let S := fun i ↦ {p : D.Full i | Near (x.val i).val p}
  have hc (i) : IsClosed (S i) := Near.closed continuous_const continuous_id
  have he (i) : (S i).Nonempty := ⟨_, Near.refl _⟩
  have hm (i) : MapsTo (D.a i) (S (i + 1)) (S i) := by
    intro y hy
    change Near (x.val i).val (D.a i y)
    rw [← x.property i]
    exact (D.small i).maps (min_le_left _ _) y (x := x.val (i + 1)) hy
  exact Inverse.nonempty_threads D.a hc he hm

/-- The closed subsets of the skeletal stages associated to a full thread. -/
def sections (y : D.Y) (i : ℕ) : Set (D.Low i) := Poly.slice (y.val i)

theorem closed_sections (y : D.Y) (i : ℕ) : IsClosed (D.sections y i) :=
  closed_slice _

theorem map_sections (y : D.Y) (i : ℕ) :
    MapsTo (D.b i) (D.sections y (i + 1)) (D.sections y i) := by
  unfold sections
  rw [← y.property i]
  exact (D.small i).maps (min_le_left _ _) _

theorem exists_low (y : D.Y) : ∃ x : D.X, D.Related x y :=
  Inverse.nonempty_threads D.b (D.closed_sections y)
    (fun _ ↦ nonempty_slice _) (D.map_sections y)

theorem contracts_sections (y : D.Y) (i : ℕ) :
    ContractsWithin (fun x : D.sections y (i + 1) ↦ D.b i x.val) (D.sections y i) := by
  unfold sections
  rw [← y.property i]
  exact (D.small i).contracts (min_le_left _ _) _

end Paired

end TopologyByExample.CellLike
