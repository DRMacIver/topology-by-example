/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointCubical.Points

/-!
# Local models aligned with a fine grid

On a compact family of reference points, sufficiently fine meshes
give charts valid several steps around each point, centred at grid
levels in every active coordinate.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.FixedPointIndex.Cubical

open Metric Set Filter
open scoped Topology

variable {X : Type*} [MetricSpace X] {π : X → Pt} {x y z : X}
  {a b c : Pt} {r t : ℝ} {S T : Set X}

variable {h : ℝ} {u : Dir → Prop} {d : Dir} {i : Axis}

/-- The coordinates used by this model are grid levels. -/
def Aligned (h : ℝ) (a : Pt) (u : Dir → Prop) : Prop :=
  ∀ i, Active u i → Line h (a i)

/-- One local model works on the indicated set. -/
def Describes (π : X → Pt) (S U : Set X) (a : Pt) (u : Dir → Prop) : Prop :=
  ∀ y ∈ U, Model π S y (fun d ↦ u (refineDir (dir a (π y)) d))

/-- A local model aligned with the grid and valid through a few adjacent cells. -/
def AlignedAt (π : X → Pt) (S : Set X) (h : ℝ) (x : X) : Prop :=
  ∃ a u, Aligned h a u ∧ Describes π S (ball x (8 * h)) a u

/-- The working compactum has room for a collar. -/
def Padded (T S : Set X) (h : ℝ) : Prop := ∀ x ∈ S, ball x (4 * h) ⊆ T

theorem padded_fine (hs : IsCompact S) (ht : S ⊆ interior T) :
    ∀ᶠ h in fine, Padded T S h := by
  obtain ⟨r, hr, he⟩ := hs.exists_thickening_subset_open isOpen_interior ht
  filter_upwards [eventually_small (show 0 < r / 4 by positivity)] with h hh x hx y hy
  apply interior_subset (he _)
  exact mem_thickening_iff.mpr ⟨x, hx, by rw [mem_ball] at hy; linarith [hh.2.2]⟩

theorem Model.aligned (hp : Sheet π) (hx : Model π S x u) (hl : ∀ i, Active u i → Level (π x i)) :
    ∃ U ∈ 𝓝 x, ∀ᶠ h in fine, ∀ y ∈ U, AlignedAt π S h y := by
  obtain ⟨r, hr, hs⟩ := Metric.eventually_nhds_iff.mp (hx.restrict hp)
  have he : ∀ᶠ h in fine, Aligned h (π x) u := by
    apply eventually_all.mpr
    intro i
    by_cases hi : Active u i
    · exact (eventually_line (hl i hi)).mono fun _ ha _ ↦ ha
    exact Eventually.of_forall fun _ ha ↦ (hi ha).elim
  refine ⟨ball x (r / 2), ball_mem_nhds _ (half_pos hr), ?_⟩
  filter_upwards [eventually_small (show 0 < r / 16 by positivity), he] with h hh ha y hy
  refine ⟨_, _, ha, fun z hz ↦ hs ?_⟩
  rw [mem_ball] at hy hz
  linarith [dist_triangle z y x, hh.2.2]

theorem aligned_on (hp : Sheet π) (ht : IsCompact T)
    (hm : ∀ x ∈ T, ∃ u, Model π S x u ∧ ∀ i, Active u i → Level (π x i)) :
    ∀ᶠ h in fine, ∀ x ∈ T, AlignedAt π S h x := by
  refine ht.induction_on (p := fun A ↦ ∀ᶠ h in fine, ∀ x ∈ A, AlignedAt π S h x)
    (Eventually.of_forall (by simp)) ?_ ?_ ?_
  · intro A B hab hb
    exact hb.mono fun _ h x hx ↦ h x (hab hx)
  · intro A B ha hb
    exact (ha.and hb).mono fun _ h x hx ↦ hx.elim (h.1 x) (h.2 x)
  intro x hx
  obtain ⟨u, hu, hv⟩ := hm x hx
  obtain ⟨U, hU, ht'⟩ := hu.aligned hp hv
  exact ⟨U, mem_nhdsWithin_of_mem_nhds hU, ht'⟩

theorem Orthogonal.aligned (hs : Orthogonal π S) (hp : Sheet π) (ht : IsCompact T) :
    ∀ᶠ h in fine, ∀ x ∈ T, AlignedAt π S h x :=
  aligned_on hp ht fun x _ ↦ ⟨_, hs.model x, fun _ hi ↦ hs.level hi⟩

end TopologyByExample.FixedPointIndex.Cubical
