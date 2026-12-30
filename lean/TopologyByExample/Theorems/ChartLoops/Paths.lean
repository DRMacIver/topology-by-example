/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ChartLoops.Cover
public import Mathlib.Topology.Subpath

/-!
# Paths confined to one chart or to an overlap

Along an overlap with any earlier chart the entire path lies on one
side. On either side one can propagate an equality by subdivision into
paths in earlier charts.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology

namespace TopologyByExample.ChartLoops

open scoped unitInterval

variable {X : Type} [TopologicalSpace X]

/-- Restrict a path to a subspace containing its entire image. -/
def restrictPath {x y : X} (p : Path x y) {U : Set X} (hp : ∀ t, p t ∈ U) :
    Path (⟨x, by simpa using hp 0⟩ : U) ⟨y, by simpa using hp 1⟩ :=
  ⟨⟨fun t ↦ ⟨p t, hp t⟩, p.continuous.subtype_mk _⟩, Subtype.ext p.source, Subtype.ext p.target⟩

/-- A subinterval of a path in a chart gives a path in that chart. -/
theorem subpath_mem {x y : X} (p : Path x y) {a b : I} (hab : a ≤ b) {V : Set X}
    (h : ∀ t ∈ Icc a b, p t ∈ V) : ∀ t, p.subpath a b t ∈ V := by
  rw [← range_subset_iff, Path.range_subpath_of_le _ _ _ hab]
  exact image_subset_iff.mpr h

namespace Cover

variable {ι : Type} [LinearOrder ι] (C : Cover X ι)

/-- Parallel paths contained in one chart are homotopic. -/
theorem parallel (i : WithBot ι) {x y : X} (p q : Path x y)
    (hp : ∀ t, p t ∈ C.U i) (hq : ∀ t, q t ∈ C.U i) : p.Homotopic q := by
  have := C.contractible i
  exact (SimplyConnectedSpace.paths_homotopic (restrictPath p hp) (restrictPath q hq)).map
    (⟨Subtype.val, continuous_subtypeVal⟩ : C(C.U i, X))

/-- A path in an overlap stays on a single side. -/
theorem one_side {i : ι} {j : WithBot ι} (hj : j < i) {x y : X} (p : Path x y)
    (hi : ∀ t, p t ∈ C.U i) (hp : ∀ t, p t ∈ C.U j) : ∃ b, ∀ t, p t ∈ C.side i b := by
  have h : range p ⊆ C.side i false ∪ C.side i true :=
    range_subset_iff.mpr fun t ↦ C.split hj (hp t) (hi t)
  rcases (isPreconnected_range p.continuous).subset_or_subset (C.open_side i false)
      (C.open_side i true) (C.disjoint i) h with hl | hr
  · exact ⟨false, range_subset_iff.mp hl⟩
  exact ⟨true, range_subset_iff.mp hr⟩

/-- A property propagating along paths inside earlier charts
propagates from the anchor across the entire side. -/
theorem propagate (i : ι) (b : Bool) (P : X → Prop) (h : P (C.anchor i b))
    (step : ∀ (j : WithBot ι), j < i → ∀ {x y : X} (p : Path x y),
      (∀ t, p t ∈ C.side i b) → (∀ t, p t ∈ C.U j) → P x → P y)
    {z : X} (hz : z ∈ C.side i b) : P z := by
  obtain ⟨p, hp⟩ := C.join_side hz
  let J := Set.Iio (i : WithBot ι)
  have hc (s : I) : ∃ j : J, p s ∈ C.U j.val := by
    obtain ⟨j, hj, he⟩ := (C.of_side (hp s)).2
    exact ⟨⟨j, hj⟩, he⟩
  obtain ⟨t, ht, hm, ⟨n, hn⟩, hi⟩ :=
    exists_monotone_Icc_subset_open_cover_unitInterval (c := fun j : J ↦ p ⁻¹' C.U j.val)
      (fun j ↦ (C.isOpen j.val).preimage p.continuous) (fun s _ ↦ mem_iUnion.mpr (hc s))
  have aux (k : ℕ) : P (p (t k)) := by
    induction k with
    | zero => rwa [ht, p.source]
    | succ k ih =>
      obtain ⟨j, hj⟩ := hi k
      exact step j.val j.property (p.subpath _ _)
        (subpath_mem p (hm (Nat.le_succ k)) (fun _ _ ↦ hp _))
        (subpath_mem p (hm (Nat.le_succ k)) (fun _ ht ↦ hj ht)) ih
  simpa only [hn n le_rfl, p.target] using aux n

end Cover

end TopologyByExample.ChartLoops
