/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointCubical.Active
public import Mathlib.Data.Rat.Cast.Order

/-!
# Compact orthogonal sets with rational face levels

Each active locus is closed and carries a locally constant level.
Compactness therefore leaves only finitely many levels to align
when choosing a common mesh.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.FixedPointIndex.Cubical

open Metric Set Filter
open scoped Topology

variable {X : Type*} [MetricSpace X] {π : X → Pt} {x y z : X}
  {a b c : Pt} {r t : ℝ} {S T : Set X}

variable {u v : Dir → Prop} {d e : Dir} {i j : Axis}

/-- A rational number considered in the real coordinates. -/
def Level (a : ℝ) : Prop := ∃ q : ℚ, (q : ℝ) = a

/-- An orthogonal set with finitely many active levels. -/
structure Orthogonal (π : X → Pt) (S : Set X) : Prop where
  compact : IsCompact S
  model (x : X) : Model π S x (figure π S x)
  level ⦃x : X⦄ ⦃i : Axis⦄ : Active (figure π S x) i → Level (π x i)

/-- The points at which a given coordinate is relevant. -/
def locus (π : X → Pt) (S : Set X) (i : Axis) : Set X :=
  {x | Active (figure π S x) i}

/-- The levels occurring along one coordinate. -/
def levels (π : X → Pt) (S : Set X) (i : Axis) : Set ℝ :=
  (fun x ↦ π x i) '' locus π S i

theorem inactive_outside (hp : Sheet π) (hs : IsClosed S) (hx : x ∉ S) (i : Axis) :
    ¬Active (figure π S x) i := by
  rw [(Model.absent π hs hx).test hp]
  exact not_active _ _

theorem locus_subset (hp : Sheet π) (hs : IsClosed S) (i : Axis) : locus π S i ⊆ S :=
  fun _ hx ↦ by_contra fun hn ↦ inactive_outside hp hs hn i hx

theorem Orthogonal.mk_of_mem (hp : Sheet π) (hs : IsCompact S)
    (hm : ∀ x ∈ S, ∃ u, Model π S x u ∧ ∀ i, Active u i → Level (π x i)) :
    Orthogonal π S := by
  refine ⟨hs, fun x ↦ ?_, fun x i hi ↦ ?_⟩
  · by_cases hx : x ∈ S
    · obtain ⟨u, hu, -⟩ := hm x hx
      rw [hu.test hp]
      exact hu
    have hu := Model.absent π hs.isClosed hx
    rw [hu.test hp]
    exact hu
  obtain ⟨u, hu, hv⟩ := hm x (locus_subset hp hs.isClosed i hi)
  rw [hu.test hp] at hi
  exact hv _ hi

theorem Orthogonal.locus_compact (h : Orthogonal π S) (hp : Sheet π) (i : Axis) :
    IsCompact (locus π S i) := by
  apply h.compact.of_isClosed_subset _ (locus_subset hp h.compact.isClosed i)
  rw [← isOpen_compl_iff, isOpen_iff_mem_nhds]
  intro x hx
  exact ((h.model x).active hp).mono fun _ hy hi ↦ hx (hy i hi).1

theorem finite_local {Y : Type*} {f : X → Y} (hs : IsCompact S)
    (h : ∀ x ∈ S, ∀ᶠ y in 𝓝 x, y ∈ S → f y = f x) : (f '' S).Finite := by
  refine hs.induction_on (p := fun A ↦ (f '' A).Finite) (by simp)
    (fun _ _ hab ht ↦ ht.subset (image_mono hab)) ?_ ?_
  · intro A B ha hb
    rw [image_union]
    exact ha.union hb
  intro x hx
  refine ⟨{y | f y = f x}, ?_, (finite_singleton (f x)).subset ?_⟩
  · exact mem_nhdsWithin_iff_eventually.mpr (h x hx)
  rintro _ ⟨y, hy, rfl⟩
  exact hy

theorem Orthogonal.finite_levels (h : Orthogonal π S) (hp : Sheet π) (i : Axis) :
    (levels π S i).Finite :=
  finite_local (h.locus_compact hp i) fun x _ ↦
    ((h.model x).active hp).mono fun _ hy hi ↦ (hy i hi).2.symm

theorem Orthogonal.levels_level (h : Orthogonal π S) {a : ℝ} (ha : a ∈ levels π S i) :
    Level a := by
  obtain ⟨x, hx, rfl⟩ := ha
  exact h.level hx

end TopologyByExample.FixedPointIndex.Cubical
